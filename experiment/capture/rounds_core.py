"""Round localisation core with an exact linear-time DP implementation.

The scoring rule and admissible predecessor window are unchanged from the
initial kit.  Only the repeated ``argmax`` over overlapping windows is replaced
by a monotonic deque so large ``DELAY_BITS`` traces remain tractable.
"""
from collections import deque
import numpy as np
from scipy.signal import fftconvolve
from numpy.lib.stride_tricks import sliding_window_view as swv
def z(v, axis=-1): v = v - v.mean(axis, keepdims=True); return v / (np.linalg.norm(v, axis=axis, keepdims=True) + 1e-12)
def ncc(sig, tmpl):
    """Pearson-normalized sliding correlation without materializing windows."""
    sig = np.asarray(sig, dtype=float)
    tmpl = np.asarray(tmpl, dtype=float)
    width = len(tmpl)
    if width <= 0 or len(sig) < width:
        raise ValueError("template must be nonempty and no longer than signal")
    normalized_template = z(tmpl)
    numerator = fftconvolve(sig, normalized_template[::-1], mode="valid")
    cumulative = np.concatenate(([0.0], np.cumsum(sig, dtype=float)))
    cumulative_sq = np.concatenate(([0.0], np.cumsum(sig * sig, dtype=float)))
    window_sum = cumulative[width:] - cumulative[:-width]
    window_sq = cumulative_sq[width:] - cumulative_sq[:-width]
    centered_sq = np.maximum(window_sq - window_sum * window_sum / width, 0.0)
    return numerator / (np.sqrt(centered_sq) + 1e-12)
def smooth(c, k): return np.convolve(c, np.ones(k) / k, 'same') if k > 1 else c
def step1(t, ws, istep, r):
    """TBW21 step 1: best start i and round width w of r identical consecutive rounds."""
    best = (-2, None, None)
    for w in ws:
        n = len(t) - r * w
        if n <= 0: continue
        W = swv(t, w); I = np.arange(0, n, max(1, istep or w // 64))
        for ch in np.array_split(I, max(1, len(I) // 256)):
            seg = z(W[ch[:, None] + w * np.arange(r)[None, :]]); q = np.einsum('irw,iw->i', seg, z(seg.mean(1))) / r
            k = int(np.argmax(q))
            if q[k] > best[0]: best = (float(q[k]), int(ch[k]), w)
    return best
def subpeaks(sig, tmpl, w, i0, r):
    """TBW21 step 3: sub-peaks spaced by w around the expected round starts."""
    c = smooth(ncc(sig, tmpl), max(1, w // 32)); starts = []; tol = max(2, w // 10)
    for k in range(r):
        lo, hi = max(0, i0 + k * w - tol), min(len(c), i0 + k * w + tol + 1); starts.append(lo + int(np.argmax(c[lo:hi])))
    return starts
def place_rounds(sig, tmpl, w, r, max_gap=0.5):
    """Extension for random delays (not in TBW21): place all r rounds jointly by dynamic programming, consecutive
       starts separated by w - w/10 ... w + max_gap*w, maximising the summed smoothed correlation."""
    c = smooth(ncc(sig, tmpl), max(1, w // 32)); n = len(c); lo, hi = w - w // 10, w + int(max_gap * w)
    best = c.copy(); arg = np.zeros((r, n), np.int64)
    for k in range(1, r):
        nb = np.full(n, -np.inf)
        candidates = deque()
        for p in range(n):
            add = p - lo
            if add >= 0:
                # Keep equal values in arrival order: np.argmax selects the
                # earliest index, which preserves the initial implementation.
                while candidates and best[candidates[-1]] < best[add]:
                    candidates.pop()
                candidates.append(add)
            lower = p - hi
            while candidates and candidates[0] < lower:
                candidates.popleft()
            if candidates:
                j = candidates[0]
                nb[p] = best[j] + c[p]
                arg[k, p] = j
        best = nb
    p = int(np.argmax(best))
    if not np.isfinite(best[p]): return None
    starts = [p]
    for k in range(r - 1, 0, -1): p = int(arg[k, p]); starts.append(p)
    return starts[::-1]
def choose_phase(X, m0, i0, w, nphase=16):
    """Template phase for delayed traces: the one-round window of the profiled mean trace that matches best."""
    def score(phi):
        t = z(m0[i0 + phi:i0 + phi + w]); return np.mean([smooth(ncc(x, t), max(1, w // 32)).max() for x in X[:min(len(X), 10)]])
    return max([(k * w) // nphase for k in range(nphase)], key=score)
