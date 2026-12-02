"""Capture power traces of unglitched encryptions with the GPIO trigger (input of locate_rounds.py).
   usage: python3 profile_traces.py fw.hex traces.npy [--n 200] [--samples 30000]"""
import sys, argparse, numpy as np, hw
ap = argparse.ArgumentParser(); ap.add_argument('fw'); ap.add_argument('out'); ap.add_argument('--n', type=int, default=200); ap.add_argument('--samples', type=int, default=30000); a = ap.parse_args()
scope, target = hw.connect(a.fw); hw.use_gpio_trigger(scope); scope.adc.samples = a.samples
rng = np.random.default_rng(1); hw.set_key(target, rng.integers(0, 256, 16).astype(np.uint8)); T = []
for i in range(a.n):
    scope.arm(); hw.encrypt(target, rng.integers(0, 256, 16).astype(np.uint8))
    if scope.capture(): continue                                                    # timeout
    T.append(scope.get_last_trace())
np.save(a.out, np.array(T)); print('saved', len(T), 'traces')
