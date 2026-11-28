"""New-packet observation protocol; no credentials, SQL mutations or CLI."""
import importlib.util
import json
import os
import re
import signal
import threading
import math
from contextlib import contextmanager
from pathlib import Path
import time
import datetime

H = Path(__file__).resolve().parent
def load(name):
    spec = importlib.util.spec_from_file_location(name, H / (name + '.py'))
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module
reads = load('observation_reads')
receipt = load('receipt')


class Continuity:
    """One observation timeline, retained across complete qualification cycles.

    Wall time detects host suspension on clocks which stop during sleep.
    Monotonic time detects wall-clock corrections. Neither may excuse the other.
    Only an entire validated state/receipt batch advances the checkpoint.
    """
    def __init__(self, *, clock=time.monotonic, wall_clock=time.time):
        self.clock, self.wall_clock = clock, wall_clock
        self.last = (clock(), wall_clock())
        self.last_check = None

    def check(self, *, accept=False):
        current = (self.clock(), self.wall_clock())
        mono, wall = (current[i] - self.last[i] for i in range(2))
        receipt.need(all(math.isfinite(x) for x in (*current, mono, wall)), 'observation_clock_invalid')
        result = {'wall_started_at': datetime.datetime.fromtimestamp(self.last[1], datetime.timezone.utc).isoformat(),
                  'wall_finished_at': datetime.datetime.fromtimestamp(current[1], datetime.timezone.utc).isoformat(),
                  'wall_elapsed': wall, 'monotonic_elapsed': mono}
        self.last_check = result
        receipt.need(0 <= mono < 90 and 0 <= wall < 90, 'observation_gap')
        receipt.need(abs(mono - wall) <= 2, 'observation_clock_divergence')
        if accept:
            self.last = current
        return result


@contextmanager
def hard_window(seconds):
    """Bound an entire serial read-only drain/fence sequence, including bodies."""
    receipt.need(type(seconds) in (int,float) and math.isfinite(seconds)
                 and 0 < seconds <= 90, 'window_duration')
    receipt.need(threading.current_thread() is threading.main_thread()
                 and signal.getitimer(signal.ITIMER_REAL) == (0.0,0.0), 'exclusive_timer_required')
    def expired(signum, frame):
        raise TimeoutError('read_only_window_expired')
    previous=signal.signal(signal.SIGALRM,expired)
    try:
        signal.setitimer(signal.ITIMER_REAL,seconds)
        yield
    finally:
        signal.setitimer(signal.ITIMER_REAL,0)
        signal.signal(signal.SIGALRM,previous)


def send_once(marker, record, *, validate_approval, send, expected_ack):
    """Durably reserve one mutation attempt before handing control to transport.

    The new operator must supply an exact-source approval validator and a
    sanitized record containing its approval and rendered-query digests.
    Transport ambiguity retains the reservation; this function never retries.
    """
    required = {'target', 'candidate', 'action', 'approval_sha256', 'query_sha256',
                'sources_sha256', 'recorded_at'}
    receipt.need(isinstance(record, dict) and set(record) == required, 'marker_schema')
    receipt.need(record['target'] == 'qlarqavoqhkuwzmevrmf'
                 and record['action'] in ('rehearse', 'restart', 'protect'), 'marker_identity')
    receipt.need(isinstance(record['candidate'], str)
                 and re.fullmatch(r'[0-9a-f]{40}', record['candidate']), 'marker_candidate')
    for key in ('approval_sha256', 'query_sha256', 'sources_sha256'):
        receipt.need(isinstance(record[key], str)
                     and re.fullmatch(r'[0-9a-f]{64}', record[key]), 'marker_digest')
    receipt.timestamp(record['recorded_at'])
    # The callback must compare this exact record against the source-bound
    # authorization and rendered SQL. It must return True, not a truthy object.
    encoded = json.dumps(record, sort_keys=True)
    receipt.need(validate_approval(json.loads(encoded)) is True, 'approval_binding')
    record = json.loads(encoded)
    marker = Path(marker)
    fd = os.open(marker, os.O_WRONLY | os.O_CREAT | os.O_EXCL | os.O_NOFOLLOW, 0o600)
    with os.fdopen(fd, 'w') as stream:
        json.dump(record, stream, indent=2)
        stream.write('\n')
        stream.flush()
        os.fsync(stream.fileno())
    directory = os.open(marker.parent, os.O_RDONLY)
    try:
        os.fsync(directory)
    finally:
        os.close(directory)
    rows = send()
    receipt.need(isinstance(rows, list) and len(rows) == 1 and isinstance(rows[0], dict)
                 and set(rows[0]) == {expected_ack} and rows[0][expected_ack] is True,
                 'mutation_ack_ambiguous')


def observe(token, prior_success, initial, *, validate_state, project_state, trace,
            clock=time.monotonic, wall_clock=time.time, sleep=time.sleep, read=reads.read,
            continuity=None):
    """Same 300s qualification; shared 90s deadline for each complete read batch.

    validate_state must preserve enabled controls, catalog and accounting/health
    checks. project_state returns only the approved sanitized projection.
    Neither retries nor partial reads advance a canonical success/heartbeat.
    """
    started = clock()
    wall_started = wall_clock()
    continuity = continuity or Continuity(clock=clock, wall_clock=wall_clock)
    continuity.check()
    end = started + 300
    original = receipt.slot(initial['worker'])
    terminal = None
    while clock() < end:
        continuity.check()
        receipt.need(0 <= wall_clock() - wall_started < 300, 'bounded_qualification_incomplete')
        deadline = min(end, continuity.last[0] + 90)
        receipt.need(clock() < deadline, 'observation_gap')
        state_rows = read(token, reads.state_sql(), 'state', deadline=deadline, trace=trace)
        continuity.check()
        receipt.need(len(state_rows) == 1 and isinstance(state_rows[0], dict), 'state_cardinality')
        state = state_rows[0]
        validate_state(state)
        current = receipt.slot(state['worker'])
        if original is None and current is not None:
            original = current
        if original is not None and terminal is None:
            rows = read(token, reads.receipt_sql(original[0]), 'receipt', deadline=deadline, trace=trace)
            continuity.check()
            receipt.need(len(rows) == 1 and isinstance(rows[0], dict), 'receipt_cardinality')
            observation = rows[0]
            receipt.need(isinstance(observation.get('responses'), list), 'response_shape')
            if observation['responses']:
                terminal = receipt.parse(observation['responses'], original[1], observation['observed_at'])
                if prior_success is not None:
                    receipt.need(receipt.timestamp(terminal['created']) > receipt.timestamp(prior_success), 'stale_success')
        # A successful retry cannot make an over-budget batch acceptable.
        receipt.need(clock() < deadline, 'observation_gap')
        receipt.need(0 <= wall_clock() - wall_started < 300, 'bounded_qualification_incomplete')
        trace.append({'label': 'validated-observation', **continuity.check(accept=True)})
        if original is not None and terminal is not None and receipt.settled(state['worker'], original, terminal):
            return {'passed': True, 'receipt': terminal, 'canonical_settlement': True,
                    'projection': project_state(state), 'subsequent_pending': current is not None,
                    'real_object_deletion_qualified': False}
        remaining = end - clock()
        if remaining <= 0:
            break
        sleep(min(3, remaining))
    raise receipt.Invalid('bounded_qualification_incomplete')


def protective_pause(*, send_once, paused_readback, drain):
    """Keep a successful pause distinct from its later read/drain outcome.

    The caller supplies an approval-bound once-only write with a durable
    pre-send marker and its exact reviewed SQL. paused_readback must verify
    all three paused controls, preserved pending identity and accounting
    before returning its sanitized projection and fresh cutoff. This wrapper
    never retries that callback or clears any slot.
    """
    result = {'attempted': True, 'transaction_acknowledged': False,
              'controls_paused': False, 'positive_drain': False,
              'slot_or_effects_cleared': False}
    try:
        send_once()
        result['transaction_acknowledged'] = True
        projection, cutoff = paused_readback()
        result.update(controls_paused=True, projection=projection)
        result['sql_drain'] = drain(cutoff)
        result['positive_drain'] = True
    except Exception as error:
        # No response body or exception message enters durable evidence.
        result['failure_type'] = type(error).__name__
        result['failure_stage'] = ('send' if not result['transaction_acknowledged'] else
                                   'readback' if not result['controls_paused'] else 'drain')
    return result
