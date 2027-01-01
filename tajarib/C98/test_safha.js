// طبقةُ الحساب في الصفحة = جدولا Lean صفًّا صفًّا
const fs=require('fs'),h=fs.readFileSync('safha/qalib.html','utf8'),src=h.split('/*HISAB*/')[1],{judge,hirasa}=new Function(src+';return{judge,hirasa}')();
const V={conflict:'C',blocked:'R',missing:'P',eligible:'L'},J=fs.readFileSync('lean/jadwal.txt','utf8').trim().split('\n'),K=fs.readFileSync('lean/jadwal_hirasa.txt','utf8').trim().split('\n');
const sg=(n,s)=>[...Array(n).keys()].map(i=>(s>>i)&1?1:-1);let q=0,d=0;
for(const[n,m]of[[1,1],[1,2],[1,3],[2,1],[2,2],[2,3],[3,1],[3,2]])for(let s=0;s<2**n;s++)for(let c=0;c<4**(n*m);c++){const g=sg(n,s),r=judge(g,g.map((_,i)=>[...Array(m).keys()].map(j=>Math.floor(c/4**(i*m+j))%4)));if(V[r.v]+r.st.map(x=>x==='ناقص'?1:0).join('')!==J[q++])d++}
let q2=0,d2=0;const SETS=[1,2,3,4,5,6,7].map(m=>[0,1,2].filter(k=>(m>>k)&1));
for(const[n,m]of[[1,1],[1,2],[1,3],[2,1],[2,2],[3,1]])for(let s=0;s<2**n;s++)for(let c=0;c<7**(n*m);c++){const g=sg(n,s),o=hirasa(g,g.map((_,i)=>[...Array(m).keys()].map(j=>SETS[Math.floor(c/7**(i*m+j))%7])));const w=o===null?'-':o.startsWith('missing')?'P'+o.slice(7):V[o]+'0'.repeat(n);if(w!==K[q2++])d2++}
console.log('الحكم: صفوف',q,J.length,'خلاف',d,'| الحراسة: صفوف',q2,K.length,'خلاف',d2);if(d||d2||q!==J.length||q2!==K.length)process.exit(1);
