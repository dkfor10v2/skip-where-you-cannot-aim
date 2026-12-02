import numpy as np
BIG=1e6
def count_chain(S,tot):            # #(k0..k3): S0[k0,k1]+S1[k1,k2]+S2[k2,k3] >= tot
    n=S[0].shape[0]; Bs=np.sort(S[2],axis=1); cnt=0
    for k2 in range(n):
        thr=(tot-1e-9-S[0]-S[1][:,k2][None,:]).ravel(); cnt+=int((n-np.searchsorted(Bs[k2],thr,side='left')).sum())
    return cnt
def count_cycle(S,tot):            # + S3[k3,k0]
    n=S[0].shape[0]; cnt=0; off=np.arange(n)[:,None]*BIG
    for k0 in range(n):
        b=S[2]+S[3][:,k0][None,:]                  # [k2,k3]
        bs=np.sort(b,axis=1)+off; flat=bs.ravel()
        a=S[0][k0][None,:]+S[1].T                  # [k2,k1]
        q=(tot-1e-9-a)+off                          # thresholds per (k2,k1)
        pos=np.searchsorted(flat,q.ravel(),side='left').reshape(n,n)
        cnt+=int(((np.arange(1,n+1)[:,None]*n)-pos).sum())
    return cnt
def list_cycle(S,thr,cap):         # all (k0..k3) with cycle score >= thr (up to cap)
    out=[]; n=S[0].shape[0]
    for k0 in range(n):
        a=S[0][k0][:,None]+S[1]                    # [k1,k2]
        b=S[2]+S[3][:,k0][None,:]                  # [k2,k3]
        k1s,k2s=np.nonzero(a+b.max(1)[None,:]>=thr-1e-9)
        if len(k1s)==0: continue
        m=(a[k1s,k2s][:,None]+b[k2s])>=thr-1e-9     # (pairs,256 k3); tolerance for summation-order rounding
        pi,k3s=np.nonzero(m)
        for t,k3 in zip(pi,k3s): out.append((k0,k1s[t],k2s[t],k3))
        if len(out)>cap: return None
    return out
