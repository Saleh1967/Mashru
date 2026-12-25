"""أعدادُ نظريّة المقطِّع (hawkama/نظرية_المقطِّع.md) من جدول Lean عبر ثنائيّ hankel: الأزواجُ الحيّة (موضع، خانة)، والأقنعةُ المتمايزة،
ونصفُ القطر الطيفيّ لمصفوفة العدّ، ورتبةُ هانكل الحقيقيّة (بحسابٍ عدديّ بـnumpy؛ عدُّ أداةٍ بلا وسم، خارج البوّابة).
التشغيل: python3 -I scripts/nazar_muqatti.py
"""
import sys, numpy as np
import os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import hankel as H
for X in ("W","L","J"):
    mab,K,S=H.jadwal(X); A=H.ABJAD[X]; n=len(K)
    words=[k+[a] for k in K for a in range(A)]
    r=H.hukm_qanun(X,words); acc=[q for _,q in H.hukm_qanun(X,K)]
    cls=[s for s,_ in H.hukm_qanun(X,K)]; assert cls==list(range(n))
    T=[[r[c*A+a][0] for a in range(A)] for c in range(n)]
    # الميّت: صنفٌ لا يخرج منه إلى مقبول
    dead=[c for c in range(n) if all(T[c][a]==c for a in range(A)) and not acc[c]]
    d=dead[0] if dead else None
    live=sum(1 for c in range(n) for a in range(A) if T[c][a]!=d)
    masks=len({tuple(T[c][a]!=d for a in range(A)) for c in range(n) if c!=d})
    M=np.zeros((n,n)); 
    for c in range(n):
        for a in range(A): M[c][T[c][a]]+=1
    Ml=M.copy(); 
    if d is not None: Ml[d,:]=0; Ml[:,d]=0
    rho=max(abs(np.linalg.eigvals(Ml)))
    # رتبة هانكل الحقيقيّة: فضاءُ الأمام × فضاءُ الخلف
    Ma=[np.zeros((n,n)) for _ in range(A)]
    for c in range(n):
        for a in range(A): Ma[a][c][T[c][a]]=1
    def span(v0,step):
        B=[v0/np.linalg.norm(v0)]; q=[v0]
        while q:
            v=q.pop()
            for a in range(A):
                w=step(a,v); 
                for b in B: w=w-b*(b@w)
                if np.linalg.norm(w)>1e-8:
                    w=w/np.linalg.norm(w); B.append(w); q.append(w)
        return np.array(B)
    e0=np.zeros(n); e0[0]=1; f=np.array([1.0 if x else 0.0 for x in acc])
    Fw=span(e0,lambda a,v: v@Ma[a]); Bk=span(f,lambda a,v: Ma[a]@v)
    rank=np.linalg.matrix_rank(Fw@Bk.T,tol=1e-7)
    # مواضع الآلة بحسب آخر خانة: كم صنفًا حيًّا
    print(X,"asnaf",n,"mayyit",d,"azwaj_hayya",live,"min",(n-(1 if d is not None else 0))*A,"aqnia",masks,"rho",round(float(rho),4),"amam",len(Fw),"khalf",len(Bk),"rutba",int(rank))
