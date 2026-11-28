"""Adversarial host-suspension and cross-cycle observation tests."""
import importlib.util
from pathlib import Path
import unittest

s = importlib.util.spec_from_file_location('protocol', Path(__file__).with_name('observation_protocol.py'))
p = importlib.util.module_from_spec(s); s.loader.exec_module(p)


class ContinuityTests(unittest.TestCase):
    def setUp(self):
        self.mono = 10.; self.wall = 1800000000.
        self.guard = p.Continuity(clock=lambda:self.mono, wall_clock=lambda:self.wall)

    def advance(self, mono, wall):
        self.mono += mono; self.wall += wall

    def test_normal_completed_batches_advance_together(self):
        self.advance(60, 60)
        record = self.guard.check(accept=True)
        self.assertEqual(record['wall_elapsed'],60)
        self.assertEqual(record['monotonic_elapsed'],60)
        self.advance(60,60); self.guard.check(accept=True)

    def test_lid_sleep_when_monotonic_stops(self):
        self.advance(1,966)
        with self.assertRaisesRegex(p.receipt.Invalid,'observation_gap'):self.guard.check(accept=True)
        self.assertEqual(self.guard.last,(10.,1800000000.))

    def test_sleep_when_monotonic_also_advances(self):
        self.advance(966,966)
        with self.assertRaises(p.receipt.Invalid):self.guard.check()

    def test_exact_ninety_seconds_is_not_acceptable(self):
        self.advance(90,90)
        with self.assertRaises(p.receipt.Invalid):self.guard.check(accept=True)

    def test_small_divergence_limit_preserved(self):
        self.advance(10,12); self.guard.check()
        self.advance(0,.01)
        with self.assertRaisesRegex(p.receipt.Invalid,'observation_clock_divergence'):self.guard.check()

    def test_wall_reversal_not_excused_by_monotonic(self):
        self.advance(1,-1)
        with self.assertRaises(p.receipt.Invalid):self.guard.check()

    def test_monotonic_reversal_not_excused_by_wall(self):
        self.advance(-1,1)
        with self.assertRaises(p.receipt.Invalid):self.guard.check()

    def test_invalid_clock_is_rejected(self):
        self.mono=float('nan')
        with self.assertRaises(p.receipt.Invalid):self.guard.check()

    def test_partial_reads_never_advance_checkpoint(self):
        self.advance(60,60); self.guard.check()
        self.advance(31,31)
        with self.assertRaises(p.receipt.Invalid):self.guard.check(accept=True)

    def test_gap_between_cycles_rejected_before_next_read(self):
        self.advance(30,30); self.guard.check(accept=True)
        self.advance(0,966)
        def forbidden(*args,**kwargs):self.fail('network read after unobserved suspension')
        with self.assertRaises(p.receipt.Invalid):
            p.observe('synthetic',None,{'worker':{}},validate_state=forbidden,project_state=forbidden,
                      trace=[],clock=lambda:self.mono,wall_clock=lambda:self.wall,
                      continuity=self.guard,read=forbidden)

    def test_sleep_during_read_rejected_before_state_validation(self):
        def read(*args,**kwargs):
            self.advance(1,966)
            return [{'worker':{}}]
        def forbidden(*args):self.fail('accepted state after host suspension')
        with self.assertRaises(p.receipt.Invalid):
            p.observe('synthetic',None,{'worker':{'pending_request_id':None,'pending_dispatch_id':None}},
                      validate_state=forbidden,project_state=forbidden,trace=[],
                      clock=lambda:self.mono,wall_clock=lambda:self.wall,continuity=self.guard,read=read)

if __name__=='__main__':unittest.main()
