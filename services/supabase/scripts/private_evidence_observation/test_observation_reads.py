import importlib.util
import json
from pathlib import Path
import socket
import signal
import threading
import time
import unittest
import urllib.error
from unittest.mock import Mock, patch

spec = importlib.util.spec_from_file_location('reads', Path(__file__).with_name('observation_reads.py'))
r = importlib.util.module_from_spec(spec)
spec.loader.exec_module(r)


class Clock:
    def __init__(self): self.value = 100
    def now(self): return self.value
    def sleep(self, seconds): self.value += seconds


class Tests(unittest.TestCase):
    def run_read(self, transport, deadline=190):
        clock = Clock()
        trace = []
        result = r.read('not-a-credential', r.state_sql(), 'state', deadline=deadline, trace=trace,
                        clock=clock.now, sleep=clock.sleep, transport=transport)
        return result, trace, clock

    def test_success_once(self):
        transport = Mock(return_value=[{'ok': True}])
        result, trace, _ = self.run_read(transport)
        self.assertEqual(result, [{'ok': True}]); self.assertEqual(transport.call_count, 1)
        self.assertEqual(trace[0]['attempt'], 1)

    def test_socket_timeout_then_success(self):
        transport = Mock(side_effect=[socket.timeout(), [{'ok': True}]])
        _, trace, clock = self.run_read(transport)
        self.assertEqual(transport.call_count, 2); self.assertEqual(clock.value, 103)
        self.assertEqual(trace[0]['error_type'], 'TimeoutError' if type(socket.timeout()).__name__ == 'TimeoutError' else 'timeout')

    def test_attempt_cap(self):
        transport = Mock(side_effect=TimeoutError())
        with self.assertRaises(r.ObservationUnavailable): self.run_read(transport)
        self.assertEqual(transport.call_count, 3)

    def test_parent_deadline_wins(self):
        transport = Mock(return_value=[])
        self.run_read(transport, 105)
        self.assertEqual(transport.call_args.args[2], 5)
        with self.assertRaises(r.ObservationUnavailable): self.run_read(transport, 100)
        self.assertEqual(transport.call_count, 1)

    def test_slow_success_rejected(self):
        clock = Clock()
        def transport(*args): clock.value += 61; return []
        with self.assertRaises(r.ObservationUnavailable):
            r.read('', r.state_sql(), 'state', deadline=190, trace=[], clock=clock.now, sleep=clock.sleep, transport=transport)

    def test_retry_budget_includes_sleep_and_attempt_time(self):
        clock = Clock(); timeouts = []
        def transport(_, __, timeout): timeouts.append(timeout); clock.value += timeout; raise TimeoutError()
        with self.assertRaises(r.ObservationUnavailable):
            r.read('', r.state_sql(), 'state', deadline=190, trace=[], clock=clock.now, sleep=clock.sleep, transport=transport)
        self.assertEqual(timeouts, [20, 20, 14]); self.assertEqual(clock.value, 160)

    def test_auth_semantic_and_json_errors_not_retried(self):
        errors = [ValueError('secret must not be recorded'), json.JSONDecodeError('bad', '', 0),
                  r.ObservationUnavailable('control_drift')]
        errors += [urllib.error.HTTPError('redacted', code, 'redacted', {}, None) for code in (400, 401, 403, 404, 429)]
        for error in errors:
            with self.subTest(kind=type(error).__name__):
                transport = Mock(side_effect=error)
                with self.assertRaises(type(error)): self.run_read(transport)
                self.assertEqual(transport.call_count, 1)

    def test_transient_management_gateway_errors(self):
        for code in (502, 503, 504):
            transport = Mock(side_effect=[urllib.error.HTTPError('redacted', code, 'redacted', {}, None), []])
            self.run_read(transport); self.assertEqual(transport.call_count, 2)

    def test_worker_failure_response_is_not_transport_retry(self):
        transport = Mock(return_value=[{'status_code': 503, 'timed_out': False}])
        result, _, _ = self.run_read(transport)
        self.assertEqual(result[0]['status_code'], 503); self.assertEqual(transport.call_count, 1)

    def test_url_timeout_only(self):
        self.assertTrue(r.transient(urllib.error.URLError(TimeoutError())))
        self.assertFalse(r.transient(urllib.error.URLError('certificate verification failed')))

    def test_no_secret_error_text_in_trace(self):
        trace = []; clock = Clock()
        with self.assertRaises(ValueError):
            r.read('secret', r.receipt_sql(1), 'receipt', deadline=190, trace=trace, clock=clock.now,
                   sleep=clock.sleep, transport=Mock(side_effect=ValueError('secret response')))
        self.assertNotIn('secret', json.dumps(trace))

    def test_only_read_only_payload_to_fixed_target(self):
        response = Mock(); response.__enter__ = Mock(return_value=response); response.__exit__ = Mock(return_value=False)
        response.read.return_value = b'[{"read_only":true}]'; opener = Mock(); opener.open.return_value = response
        with patch.object(r.urllib.request, 'build_opener', return_value=opener): r.read_transport('synthetic', r.state_sql(), 7)
        request = opener.open.call_args.args[0]; payload = json.loads(request.data)
        self.assertEqual(request.full_url, r.TARGET); self.assertIs(payload['read_only'], False)
        self.assertTrue(payload['query'].startswith('BEGIN TRANSACTION READ ONLY;'))
        self.assertTrue(payload['query'].endswith(' ROLLBACK;'))
        self.assertEqual(opener.open.call_args.kwargs['timeout'], 7)

    def test_unknown_label_never_sends(self):
        transport = Mock()
        with self.assertRaises(ValueError): r.read('', '', 'mutation', deadline=999, trace=[], transport=transport)
        transport.assert_not_called()

    def test_transaction_escape_and_nonselect_never_send(self):
        with patch.object(r.urllib.request, 'build_opener') as opener:
            for sql in ('COMMIT;', 'SELECT 1; COMMIT; DELETE FROM anything;', 'WITH x AS (DELETE FROM anything) SELECT 1;',
                        'SELECT 1 -- hidden', 'SELECT /* hidden */ 1', 'BEGIN; SELECT 1;'):
                with self.subTest(sql=sql), self.assertRaises(r.ObservationUnavailable):
                    r.read_transport('synthetic', sql, 5)
            opener.assert_not_called()

    def test_slow_body_is_interrupted_and_timer_restored(self):
        response = Mock(); response.__enter__ = Mock(return_value=response); response.__exit__ = Mock(return_value=False)
        response.read.side_effect = lambda _: time.sleep(1)
        opener = Mock(); opener.open.return_value = response
        previous = signal.getsignal(signal.SIGALRM)
        start = time.monotonic()
        with patch.object(r.urllib.request, 'build_opener', return_value=opener), self.assertRaises(TimeoutError):
            r.read_transport('synthetic', r.state_sql(), 0.02)
        self.assertLess(time.monotonic() - start, 0.5)
        self.assertEqual(signal.getitimer(signal.ITIMER_REAL), (0.0, 0.0))
        self.assertEqual(signal.getsignal(signal.SIGALRM), previous)
        response.__exit__.assert_called_once()

    def test_existing_timer_is_not_overwritten(self):
        with patch.object(r.signal, 'getitimer', return_value=(10, 0)), patch.object(r.signal, 'setitimer') as timer:
            with self.assertRaises(r.ObservationUnavailable): r.read_transport('synthetic', r.state_sql(), 5)
            timer.assert_not_called()

    def test_nonmain_thread_cannot_send(self):
        errors = []
        def worker():
            try: r.read_transport('synthetic', r.state_sql(), 5)
            except Exception as e: errors.append(e)
        with patch.object(r.urllib.request, 'build_opener') as opener:
            thread = threading.Thread(target=worker); thread.start(); thread.join()
            self.assertEqual(len(errors), 1); self.assertIsInstance(errors[0], r.ObservationUnavailable)
            opener.assert_not_called()

    def test_invalid_deadlines_and_timeouts_never_send(self):
        with patch.object(r.urllib.request, 'build_opener') as opener:
            for timeout in (0, -1, 21, float('nan'), float('inf'), True):
                with self.subTest(timeout=timeout), self.assertRaises(r.ObservationUnavailable):
                    r.read_transport('synthetic', r.state_sql(), timeout)
            opener.assert_not_called()
        for deadline in (float('nan'), float('inf'), True):
            transport = Mock()
            with self.assertRaises(ValueError):
                r.read('', r.state_sql(), 'state', deadline=deadline, trace=[], transport=transport)
            transport.assert_not_called()

    def test_unknown_and_volatile_queries_never_send(self):
        with patch.object(r.urllib.request, 'build_opener') as opener:
            for query in ('SELECT 1;', 'SELECT pg_sleep(10);', r.state_sql() + ' ', r.receipt_sql(1) + ' COMMIT;'):
                with self.subTest(query=query[:25]), self.assertRaises(r.ObservationUnavailable):
                    r.read_transport('synthetic', query, 5)
            opener.assert_not_called()

    def test_query_label_and_receipt_identity(self):
        r.approved_query(r.state_sql(), 'state'); r.approved_query(r.receipt_sql(1), 'receipt')
        for query, label in ((r.state_sql(), 'receipt'), (r.receipt_sql(1), 'state')):
            transport = Mock()
            with self.assertRaises(r.ObservationUnavailable):
                r.read('', query, label, deadline=999, trace=[], transport=transport)
            transport.assert_not_called()
        for request_id in (0, -1, 2**63, True, '1;COMMIT'):
            with self.assertRaises(r.ObservationUnavailable): r.receipt_sql(request_id)

    def test_state_digest_drift_never_sends(self):
        with patch.object(r.Path, 'read_bytes', return_value=b'SELECT pg_sleep(10);'), patch.object(r.urllib.request, 'build_opener') as opener:
            with self.assertRaises(r.ObservationUnavailable): r.read_transport('', 'SELECT pg_sleep(10);', 5)
            opener.assert_not_called()

    def test_redirect_is_refused(self):
        with self.assertRaises(r.ObservationUnavailable):
            r.NoRedirect().redirect_request(None, None, 302, '', {}, 'https://foreign.invalid')

    def test_bad_response_size_shape_and_json_are_rejected(self):
        for raw in (b'x' * 1048577, b'{}', b'[]', b'[{},{}]', b'[null]', b'not json', b'[{}]', b'[{"read_only":false}]'):
            response = Mock(); response.__enter__ = Mock(return_value=response); response.__exit__ = Mock(return_value=False)
            response.read.return_value = raw; opener = Mock(); opener.open.return_value = response
            with patch.object(r.urllib.request, 'build_opener', return_value=opener), self.assertRaises((r.ObservationUnavailable, json.JSONDecodeError)):
                r.read_transport('', r.state_sql(), 5)

    def test_receipt_label_uses_bound_template_and_requires_readonly(self):
        for proof in (True, False):
            response = Mock(); response.__enter__ = Mock(return_value=response); response.__exit__ = Mock(return_value=False)
            response.read.return_value = json.dumps([{'read_only': proof, 'responses': []}]).encode()
            opener = Mock(); opener.open.return_value = response
            with patch.object(r.urllib.request, 'build_opener', return_value=opener):
                if proof:
                    rows = r.read('synthetic', r.receipt_sql(123), 'receipt', deadline=time.monotonic()+5, trace=[])
                    self.assertEqual(rows, [{'read_only': True, 'responses': []}])
                else:
                    with self.assertRaises(r.ObservationUnavailable):
                        r.read('synthetic', r.receipt_sql(123), 'receipt', deadline=time.monotonic()+5, trace=[])
            self.assertEqual(opener.open.call_count, 1)
            query = json.loads(opener.open.call_args.args[0].data)['query']
            self.assertIn(r.receipt_sql(123), query)


if __name__ == '__main__': unittest.main()
