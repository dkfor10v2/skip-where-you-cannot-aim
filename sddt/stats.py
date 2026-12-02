import os, sys; sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'attack'))
import pickle,numpy as np
from circuits import SBOX,gmul
def fwht(a):
    a=a.copy(); h=1; n=a.shape[-1]
    while h<n:
        a=a.reshape(*a.shape[:-1],-1,2,h); x=a[...,0,:].copy(); y=a[...,1,:].copy(); a[...,0,:]=x+y; a[...,1,:]=x-y; a=a.reshape(*a.shape[:-3],n); h*=2
    return a
def rows_from_F(F):
    ok=~(F<0).any(axis=(1,2))                     # drop instructions whose skip never terminates
    F=F[ok]; R=F.shape[1]
    return np.array([np.bincount((SBOX[None,:]^F[i]).ravel(),minlength=256)/(R*256) for i in range(len(F))]),int((~ok).sum())
def pair_template(P):
    coef=[(2,1),(3,2),(1,3),(1,1)]; idx=np.array([[gmul(c0,d)*256+gmul(c1,d) for d in range(256)] for c0,c1 in coef])
    T=np.zeros(65536)
    for i in range(len(P)):
        W=np.ones(65536)
        for b in range(4):
            dd=np.zeros(65536); np.add.at(dd,idx[b],P[i]); W*=fwht(dd)
        T+=np.maximum(fwht(W)/65536,0)
    return T/len(P)
def h4_mc(P,nmc=3000000,seed=7,chunk=50000):
    # Monte-Carlo estimate of H(D_MC^(4)) = H of the column difference (MixColumns is a bijection): sample the skipped
    # instruction and four S-box output differences, and average -log2 of the mixture probability
    rng=np.random.default_rng(seed); M=len(P); cdf=np.cumsum(P,1); lp=[]
    for _ in range(nmc//chunk):
        i=rng.integers(M,size=chunk); u=rng.random((chunk,4))
        d=np.stack([np.minimum((u[:,b,None]>cdf[i]).sum(1),255) for b in range(4)],1)
        lp.append(np.log2(np.prod(P[:,d],axis=2).mean(0)))
    lp=np.concatenate(lp); return -lp.mean(), lp.std()/np.sqrt(len(lp))
def stats(F,nmc=3000000,seed=7):
    P,crash=rows_from_F(F); M=len(P); D=P.mean(0); H=lambda p:-(p[p>0]*np.log2(p[p>0])).sum()
    T=pair_template(P); nz=T.copy(); nz[0]=0; nz/=nz.sum(); m=nz>0
    info=(1-T[0])*np.sum(nz[m]*np.log2(nz[m]*65535))
    H4,se=h4_mc(P,nmc,seed)
    return dict(M=M,crash=crash,D0=D[0],HD=H(D),H4=H4,H4se=se,info=info,T=T,P=P)
if __name__=='__main__':
    # usage: python3 stats.py NAME F_NAME.pkl|template.npz   (Table III: M, D(0), H(D), H(D_MC^(4)), info, predicted N90)
    name,path=sys.argv[1],sys.argv[2]
    F=np.load(path)['F'].astype(np.int64) if path.endswith('.npz') else pickle.load(open(path,'rb'))[0]
    s=stats(F)
    REF_INFO,REF_N90=3.46,6          # SS16: measured N90 = 6 at 3.46 bits per injection (Fig. 2)
    print(f"{name:12s} M={s['M']:3d} crash={s['crash']} D(0)={s['D0']:.3f} H(D)={s['HD']:.2f} H(D4)={s['H4']:.2f}(+-{s['H4se']:.3f}) info={s['info']:.2f} predicted N90={REF_N90*REF_INFO/s['info']:.1f}")
