"""Locate AES rounds in power traces, following Trautmann et al., "Semi-automatic locating of cryptographic
   operations in side-channel traces", TCHES 2022(1) (TBW21), Section 2:
     step 1  for every start i and round width w, average the r consecutive segments of width w into a candidate
             round template and score it by its mean Pearson correlation with the r segments; take the best (i, w)
     step 2  the CO template is the segment of length r*w starting at the best i
     step 3  correlate the trace with the round template, smooth it with a moving average, and take the sub-peaks
             spaced by w around the expected positions as the round starts
   AES-128 has r = 9 identical full rounds.  When the final round also produces
   a strong template match, --detect-count 10 --target-round 9 keeps R10 as a
   boundary and selects the ninth placement as semantic R9.
   Extension (not in TBW21, which does not handle random delays): with --template rounds_ref.json, the round template
   and width come from a delay-free profiling run, and every round is searched in a window after the previous one
   (variable gaps), so random delays between rounds are tolerated.
   usage:  profiling     python3 locate_rounds.py traces_none.npy --out rounds_none.json [--fig rounds.pdf]
           with delays   python3 locate_rounds.py traces_between.npy --template rounds_none.json --per-trace --out rounds_between.json"""
import json, argparse, numpy as np
from numpy.lib.stride_tricks import sliding_window_view as swv
ap = argparse.ArgumentParser(); ap.add_argument('traces'); ap.add_argument('--r', type=int, default=9)
ap.add_argument('--wmin', type=int); ap.add_argument('--wmax', type=int); ap.add_argument('--istep', type=int, default=0)
ap.add_argument('--template'); ap.add_argument('--max-gap', type=float, default=0.5, help='maximum extra gap between rounds, in units of w')
ap.add_argument('--phase', type=int, help='fix the template phase (default: chosen from the data)'); ap.add_argument('--per-trace', action='store_true'); ap.add_argument('--ref-len', type=int, default=32)
ap.add_argument('--detect-count', type=int, help='number of round-like blocks to place (use 10 to retain the AES final-round boundary)')
ap.add_argument('--target-round', type=int, help='one-based semantic round to report as the target (default: --r)')
ap.add_argument('--fig'); ap.add_argument('--out', default='rounds.json'); a = ap.parse_args()
X = np.load(a.traces).astype(float); r = a.r
detect_count = a.detect_count if a.detect_count is not None else r
target_round = a.target_round if a.target_round is not None else r
if detect_count < r: ap.error('--detect-count must be at least --r')
if not 1 <= target_round <= detect_count: ap.error('--target-round must be within the detected block count')
target_index = target_round - 1
from rounds_core import z, ncc, smooth, step1 as _step1, subpeaks as _sub, place_rounds, choose_phase
step1 = lambda t, ws, istep: _step1(t, ws, istep, r)
subpeaks = lambda sig, tmpl, w, i0: _sub(sig, tmpl, w, i0, r)
sequential = lambda sig, tmpl, w: place_rounds(sig, tmpl, w, r, a.max_gap)
res = {}
if a.template is None:
    m = X.mean(0); d = m - m.mean(); L = len(d)
    if a.wmin is None:                                                       # coarse width range from the autocorrelation
        ac = np.correlate(d, d, 'full')[L - 1:] / np.arange(L, 0, -1); lo, hi = L // (3 * r), L // r; w0 = lo + int(np.argmax(ac[lo:hi]))
        a.wmin, a.wmax = int(w0 * 0.9), int(w0 * 1.1)
    q, i0, w = step1(m, range(a.wmin, a.wmax + 1, max(1, (a.wmax - a.wmin) // 40)), a.istep)        # coarse
    q, i0, w = step1(m, range(max(2, w - 3), w + 4), 1)                                            # fine
    lo_i = max(0, i0 - w // 8)
    tmpl = z(swv(m, w)[i0 + w * np.arange(r)].mean(0))                                             # round template (step 1)
    if detect_count == r:
        detected = subpeaks(m, tmpl, w, i0)
        per = [subpeaks(x, tmpl, w, i0) for x in X] if a.per_trace else None
    else:
        detected = place_rounds(m, tmpl, w, detect_count, a.max_gap)
        if detected is None: raise RuntimeError('could not place requested round-like blocks')
        per = [place_rounds(x, tmpl, w, detect_count, a.max_gap) for x in X] if a.per_trace else None
        if per is not None and any(s is None for s in per): raise RuntimeError('per-trace block placement failed')
    starts = detected[:r]
    res.update(similarity=q, round_width=w, co_start=i0, co_template_len=r * w, round_starts=starts,
               detected_round_starts=detected, target_round=target_round, target_round_start=detected[target_index],
               round9_start=detected[target_index] if target_round == 9 else None,
               round_template=tmpl.round(6).tolist(), mean_trace=m.round(6).tolist(), sad_reference=m[detected[target_index]:detected[target_index] + a.ref_len].round(6).tolist())
    if detect_count >= 10: res['round10_start'] = detected[9]
    if per is not None:
        res['round_starts_per_trace'] = [s[:r] for s in per]
        res['detected_round_starts_per_trace'] = per
        res['target_round_start_per_trace'] = [s[target_index] for s in per]
        if target_round == 9: res['round9_start_per_trace'] = [s[target_index] for s in per]
        if detect_count >= 10: res['round10_start_per_trace'] = [s[9] for s in per]
    sig_plot = m
else:
    ref = json.load(open(a.template)); w = ref['round_width']; m0 = np.array(ref['mean_trace']); i0 = ref['co_start']
    # choose the template phase: with delays between rounds, a template that straddles a round boundary matches poorly,
    # so try 16 cyclic phases of the profiled round and keep the one with the highest mean peak correlation
    phi = a.phase if a.phase is not None else choose_phase(X, m0, i0, w); tmpl = z(m0[i0 + phi:i0 + phi + w])
    per = [place_rounds(x, tmpl, w, detect_count, a.max_gap) for x in X]
    res.update(round_width=w, template_phase=phi, target_round=target_round,
               target_round_start_per_trace=[None if s is None else s[target_index] for s in per],
               round9_start_per_trace=[None if s is None else s[target_index] for s in per] if target_round == 9 else None,
               round_starts_per_trace=[None if s is None else s[:r] for s in per], detected_round_starts_per_trace=per)
    if detect_count >= 10: res['round10_start_per_trace'] = [None if s is None else s[9] for s in per]
    v = np.array([s[target_index] for s in per if s is not None])
    res['round9_jitter_samples'] = {'min': int(v.min()), 'max': int(v.max()), 'std': float(v.std())}
    sig_plot = X[0]; starts = per[0] or []
json.dump(res, open(a.out, 'w'), indent=1)
print({k: v for k, v in res.items() if k in ('similarity', 'round_width', 'round_starts', 'round9_start', 'round9_jitter_samples')})
if a.fig:
    import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
    fig, ax = plt.subplots(figsize=(7, 1.8)); ax.plot(sig_plot, lw=0.4, color='#34495e')
    for k, s in enumerate(starts): ax.axvline(s, color='#c0392b' if k == target_index else 'gray', lw=0.8, ls='-' if k == target_index else ':')
    ax.set_xlabel('Sample'); ax.set_ylabel('Power'); fig.tight_layout(pad=0.3); fig.savefig(a.fig)
