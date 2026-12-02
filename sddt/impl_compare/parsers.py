import os, sys; _d = os.path.dirname(os.path.abspath(__file__)); sys.path[:0] = [_d, os.path.join(_d, '..'), os.path.join(_d, '..', '..', 'attack')]
import re,ast
OPS={ast.BitXor:'xor',ast.BitAnd:'and',ast.BitOr:'or'}
def three_addr(dst,expr,prog,tmp):
    """decompose python-compatible expression into single-operator instructions; last one writes dst"""
    def emit(n):
        if isinstance(n,ast.Name): return n.id
        if isinstance(n,ast.Constant): return None
        if isinstance(n,ast.UnaryOp): a=emit(n.operand); t=f'_t{tmp[0]}'; tmp[0]+=1; prog.append(['not',t,[a]]); return t
        if isinstance(n,ast.BinOp):
            a=emit(n.left); b=emit(n.right)
            if b is None: return a          # 'x ^ 1' constant dropped (NOT moved to key schedule)
            t=f'_t{tmp[0]}'; tmp[0]+=1; prog.append([OPS[type(n.op)],t,[a,b]]); return t
        raise ValueError(ast.dump(n))
    tree=ast.parse(expr,mode='eval').body
    if isinstance(tree,ast.Name): prog.append(['mov',dst,[tree.id]]); return
    n0=len(prog); r=emit(tree)
    if len(prog)==n0: prog.append(['mov',dst,[r]]); return
    prog[-1][1]=dst
def slp(path):
    prog=[];tmp=[0]
    for l in open(path):
        l=l.strip().rstrip(';')
        if '=' not in l: continue
        d,e=[s.strip() for s in l.split('=',1)]
        three_addr(d,e,prog,tmp)
    return [tuple(p) for p in prog]
def fix_c(path):
    src=open(path).read(); body=src[src.index('void sbox(uint32_t* state)'):]
    body=body[body.index('{')+1:body.index('\n}')]
    prog=[];tmp=[0]
    for l in body.split('\n'):
        l=l.split('//')[0].strip().rstrip(';')
        if not l or l.startswith('uint32_t') or l.startswith('t6,') or l.startswith('t13,'): continue
        l=re.sub(r'state\[(\d)\]',r's\1',l)
        m=re.match(r'(\w+)\s*([\^&|])=\s*(.+)',l)
        if m: d,op,e=m.groups(); three_addr(d,f'{d} {op} ({e})',prog,tmp); continue
        d,e=[s.strip() for s in l.split('=',1)]; three_addr(d,e,prog,tmp)
    return [tuple(p) for p in prog]
def arm_block(path,start_pat,end_pat,occurrence=0):
    L=open(path).read().split('\n'); hits=[i for i,l in enumerate(L) if start_pat in l]
    s=hits[occurrence]; e=next(i for i in range(s,len(L)) if end_pat in L[i])
    prog=[]
    for l in L[s:e]:
        l=l.split('//')[0].strip()
        if not l: continue
        ins,args=l.split(None,1); ins=ins.split('.')[0]; a=[x.strip() for x in re.split(r',(?![^\[]*\])',args)]
        if ins in ('eor','and','orr','bic'):
            op={'eor':'xor','and':'and','orr':'or','bic':'bic'}[ins]
            if len(a)==2: a=[a[0],a[0],a[1]]
            prog.append((op,a[0],[a[1],a[2]]))
        elif ins=='mvn': prog.append(('not',a[0],[a[1]]))
        elif ins=='mov': prog.append(('mov',a[0],[a[1]]))
        elif ins=='ldr': prog.append(('ldr',a[0],['M'+a[1].replace(' ','')]))
        elif ins=='str': prog.append(('str','M'+a[1].replace(' ',''),[a[0]]))
        else: raise ValueError(l)
    return prog
def ks_macro(path,top='sbox'):
    txt=open(path).read().replace('\\\n','\n')
    macros={}
    for m in re.finditer(r'@define\s+(\w+)\(([^)]*)\)\s*\n(.*?)(?=\n@define|\Z)',txt,re.S):
        name,params,body=m.groups(); macros[name]=([p.strip() for p in params.split(',')],body)
    prog=[]
    def expand(name,args):
        params,body=macros[name]; env=dict(zip(params,args))
        for st in body.split(';'):
            st=st.strip()
            if not st: continue
            m=re.match(r'(\w+)\((.*)\)$',st,re.S)
            if m and m.group(1) in macros:
                expand(m.group(1),[env.get(a.strip(),a.strip()) for a in m.group(2).split(',')]); continue
            m=re.match(r'(\w+)\s*([\^&|])=\s*(\w+)$',st)
            if m:
                d,op,s=m.groups(); d=env.get(d,d); s=env.get(s,s)
                prog.append(({'^':'xor','&':'and','|':'or'}[op],d,[d,s])); continue
            m=re.match(r'(\w+)\s*=\s*(\w+)$',st)
            if m: d,s=m.groups(); prog.append(('mov',env.get(d,d),[env.get(s,s)])); continue
            if st.startswith('#') or st.startswith('//'): continue
            raise ValueError(repr(st))
    params,_=macros[top]; expand(top,params)
    return prog,params
