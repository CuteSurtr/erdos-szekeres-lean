"""native.py: the native printers from the sources of the clone and the .olean files of the fresh build. bin/pmid, bin/n857print, bin/n66cube, bin/n66row"""
import os,subprocess as sp,sys,concurrent.futures as cf,hashlib
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__))); from clos import *
TC='/home/jay/.elan/toolchains/leanprover--lean4---v4.24.0/bin/'; N=V+'/native'; os.makedirs(N+'/bin',exist_ok=True); ENV={'HOME':os.environ['HOME'],'PATH':'/usr/bin:/bin','LEAN_PATH':V+'/olean'}
T={'pmid':(['MidH.Text','B5Text.Formulas'],V+'/tools/lean/PMid.lean'),'n857print':(['L13.Rows','L13.Tree','L13.Render'],V+'/src/L13/Print.lean'),
   'n66cube':(['EncB.Render','N66R15Enc.Print'],V+'/src/N66R15Enc/Main.lean'),'n66row':(['N66R15Enc.DataT','N66R15Enc.DataC'],V+'/src/N66R15Enc/RowMain.lean')}
W=[t for t in sys.argv[1:] or T]
mods=sorted({m for t in W for m in clos(T[t][0])[0]})
def c(name,src):
    r=os.path.realpath(src); rel=name.replace('.','/')+'.lean'; root=r[:-len(rel)-1] if r.endswith('/'+rel) else os.path.dirname(r)
    f=f'{N}/{name}.c'
    if os.path.exists(f[:-2]+'.o') and os.path.getmtime(f[:-2]+'.o')>max(os.path.getmtime(r),os.path.getmtime(f)): return f[:-2]+'.o'
    sp.run([TC+'lean','-j1','-R',root,'-c',f,r],env=ENV,check=True,stdout=sp.DEVNULL)
    big=os.path.getsize(f)>3e6; sp.run([TC+'leanc','-O0' if big else '-O2','-DNDEBUG','-c',f,'-o',f[:-2]+'.o'],check=True); return f[:-2]+'.o'
with cf.ThreadPoolExecutor(int(os.environ.get('J','6'))) as ex:
    ob=dict(zip(mods,ex.map(lambda m:c(m,path(m)),mods))); mn=dict(zip(W,ex.map(lambda t:c('main_'+t,T[t][1]),W)))
for t in W:
    sp.run([TC+'leanc','-o',f'{N}/bin/{t}',mn[t]]+[ob[m] for m in clos(T[t][0])[0]],check=True); print(t,hashlib.sha256(open(f'{N}/bin/{t}','rb').read()).hexdigest(),os.path.getsize(f'{N}/bin/{t}'))
