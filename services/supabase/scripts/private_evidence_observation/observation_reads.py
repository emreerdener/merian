"""Preparation-only bounded read transport; no mutation or restart entry point."""
import http.client
import hashlib
import json
import math
from pathlib import Path
import re
import socket
import signal
import threading
import time
import urllib.error
import urllib.request

TARGET = 'https://api.supabase.com/v1/projects/qlarqavoqhkuwzmevrmf/database/query'
LABELS = frozenset(('state', 'receipt', 'inventory'))
STATE_DIGEST = 'b16c22e19140c5b389608922d7059e6a73d3f53a9d93f2381e0a147c6867cfd2'
RECEIPT_PREFIX = "SELECT current_setting('transaction_read_only')='on' AS read_only,clock_timestamp() AS observed_at,coalesce(jsonb_agg(jsonb_build_object('status_code',status_code,'timed_out',timed_out,'error_msg',error_msg,'content',CASE WHEN octet_length(content)<=2048 THEN content ELSE NULL END,'created',created)),'[]') AS responses FROM net._http_response WHERE id="


class ObservationUnavailable(RuntimeError):
    pass


def state_sql():
    path = Path(__file__).with_name('observation_state.sql')
    if path.is_symlink():
        raise ObservationUnavailable('linked_state_query')
    raw = path.read_bytes()
    if hashlib.sha256(raw).hexdigest() != STATE_DIGEST:
        raise ObservationUnavailable('state_query_changed')
    return raw.decode()


def inventory_sql():
    path = Path(__file__).with_name('inventory.sql')
    if path.is_symlink():
        raise ObservationUnavailable('linked_inventory_query')
    raw = path.read_bytes()
    if hashlib.sha256(raw).hexdigest() != 'a6d11abd3077752304b84a8c8424ab294230dc5d77c6532394366dad908eff7b':
        raise ObservationUnavailable('inventory_query_changed')
    return raw.decode()


def receipt_sql(request_id):
    if type(request_id) is not int or not 0 < request_id < 2**63:
        raise ObservationUnavailable('invalid_request_id')
    return RECEIPT_PREFIX + str(request_id) + ';'


def approved_query(sql, label=None):
    if (label is None or label == 'inventory') and sql == inventory_sql():
        return
    if (label is None or label == 'state') and sql == state_sql():
        return
    match = re.fullmatch(re.escape(RECEIPT_PREFIX) + r'([1-9][0-9]{0,18});', sql)
    if (label is None or label == 'receipt') and match and int(match[1]) < 2**63:
        return
    raise ObservationUnavailable('unapproved_observation_query')


class NoRedirect(urllib.request.HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, newurl):
        raise ObservationUnavailable('redirect_refused')


def read_transport(token, sql, timeout):
    # Use the existing authorized management connection role: API read_only=True
    # denies the pinned health routine. PostgreSQL READ ONLY remains mandatory
    # and every result must independently attest its transaction mode.
    if type(timeout) not in (int, float) or not math.isfinite(timeout) or not 0 < timeout <= 20:
        raise ObservationUnavailable('invalid_read_timeout')
    approved_query(sql)
    statement = sql.strip().removesuffix(';')
    if not statement.startswith('SELECT ') or any(marker in statement for marker in (';', '--', '/*', '*/')):
        raise ObservationUnavailable('unreviewed_read_statement')
    payload = {'read_only': False, 'query': "BEGIN TRANSACTION READ ONLY; SET LOCAL statement_timeout='10s'; " + statement + '; ROLLBACK;'}
    request = urllib.request.Request(TARGET, data=json.dumps(payload).encode(), method='POST',
        headers={'Authorization': 'Bearer ' + token, 'Content-Type': 'application/json'})
    # socket timeout alone does not bound a slowly streaming response. The
    # attended operator is serial on the main thread; refuse any competing
    # real-time alarm rather than overwrite another owner's deadline.
    if threading.current_thread() is not threading.main_thread() or signal.getitimer(signal.ITIMER_REAL) != (0.0, 0.0):
        raise ObservationUnavailable('exclusive_main_thread_timer_required')
    def expired(signum, frame):
        raise TimeoutError('observation_read_deadline')
    previous = signal.signal(signal.SIGALRM, expired)
    try:
        signal.setitimer(signal.ITIMER_REAL, timeout)
        with urllib.request.build_opener(NoRedirect(), urllib.request.ProxyHandler({})).open(request, timeout=timeout) as response:
            raw = response.read(1048577)
    finally:
        signal.setitimer(signal.ITIMER_REAL, 0)
        signal.signal(signal.SIGALRM, previous)
    if len(raw) > 1048576:
        raise ObservationUnavailable('response_limit')
    rows = json.loads(raw)
    if not isinstance(rows, list) or len(rows) != 1 or not isinstance(rows[0], dict):
        raise ObservationUnavailable('response_cardinality')
    if rows[0].get('read_only') is not True:
        raise ObservationUnavailable('transaction_not_read_only')
    return rows


def transient(error):
    if isinstance(error, urllib.error.HTTPError):
        return error.code in (502, 503, 504)
    if isinstance(error, urllib.error.URLError):
        return isinstance(error.reason, (TimeoutError, socket.timeout, ConnectionResetError))
    return isinstance(error, (TimeoutError, socket.timeout, ConnectionResetError, http.client.RemoteDisconnected))


def read(token, sql, label, *, deadline, trace, clock=time.monotonic, sleep=time.sleep, transport=read_transport):
    """At most three reads and60seconds inside the caller's unchanged deadline.

    The caller must pass min(observation end, last valid observation+90seconds).
    This function never advances a heartbeat, validates a worker receipt, or
    retries any write. Transport success still requires the original semantic
    controls, accounting, receipt and canonical-settlement validation.
    """
    if label not in LABELS or type(deadline) not in (int, float) or not math.isfinite(deadline):
        raise ValueError('unknown_observation_label')
    approved_query(sql, label)
    start = clock()
    end = min(deadline, start + 60)
    for attempt in range(1, 4):
        remaining = end - clock()
        if remaining <= 0:
            raise ObservationUnavailable('read_deadline')
        try:
            result = transport(token, sql, min(20, remaining))
        except Exception as error:
            retryable = transient(error)
            trace.append({'label': label, 'attempt': attempt, 'elapsed': clock() - start,
                          'error_type': type(error).__name__, 'retryable': retryable,
                          'http_status': error.code if isinstance(error, urllib.error.HTTPError) else None})
            if not retryable:
                raise
            if attempt == 3 or clock() + 3 >= end:
                raise ObservationUnavailable('read_attempts_or_deadline') from None
            sleep(3)
        else:
            if clock() >= end:
                raise ObservationUnavailable('read_deadline')
            trace.append({'label': label, 'attempt': attempt, 'elapsed': clock() - start, 'transport_success': True})
            return result
    raise ObservationUnavailable('read_attempts_exhausted')
