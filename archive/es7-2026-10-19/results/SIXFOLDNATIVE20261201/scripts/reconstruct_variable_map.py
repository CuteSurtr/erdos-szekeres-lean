"""Discover the signed variable map from the forward encoder to the reflected backward encoder."""
from functools import cache
import importlib.util
from hashlib import sha256
from pathlib import Path
import sys

generator, output = map(Path, sys.argv[1:])
if sha256(generator.read_bytes()).hexdigest() != "4564e7f0ff1d3794917414002b4847cca6f0753420bd806af9d107f2a361bace":
    raise ValueError("Historical encoder source differs")
spec = importlib.util.spec_from_file_location("historical_a", generator)
gen = importlib.util.module_from_spec(spec)
spec.loader.exec_module(gen)
model = gen.Enc(6, 8, 11)
orientation = cache(model.o)
model.o = orientation
model.fam_order()
model.fam_angle()
model.fam_nest()
extra = len(model.Y)
mapping = {v: -(v-model.ntriplevars) for v in model.Y.values()}
def reflect(x, pivot=0):
    layer, sector = divmod(x, 6)
    return 6*layer + (-sector - int(layer>0) + int(pivot>0))%6

def signed_b(x):
    return x+extra if x>0 else x-extra

for triple, variable in model.tvar.items():
    mapping[variable] = -signed_b(orientation(*(reflect(x) for x in triple)))
next_a = next_b = model.nv
for i in range(11):
    pivot = 6*i
    points = range(pivot+1,66)
    possible = [(x,y) for x in points for y in points if x!=y and model.val(orientation(pivot,x,y)) is not False]
    successors = {x:[] for x in points}
    predecessors = {x:[] for x in points}
    for x,y in possible:
        successors[x].append(y)
        predecessors[y].append(x)
    a = {}
    b = {}
    for pair in possible:
        next_a += 1
        next_b += 1
        a[2,*pair] = next_a
        b[2,*pair] = next_b
    for level in range(2,6):
        for x,y in possible:
            if (level,x,y) in a:
                for z in successors[y]:
                    key = (level+1,y,z)
                    if x!=z and key not in a and model.val(orientation(x,y,z)) is not False:
                        next_a += 1
                        a[key]=next_a
        for y,z in possible:
            if (level,y,z) in b:
                for x in predecessors[y]:
                    key = (level+1,x,y)
                    if x!=z and key not in b and model.val(orientation(x,y,z)) is not False:
                        next_b += 1
                        b[key]=next_b
    for (level,x,y), v in a.items():
        mapping[v] = b[level,reflect(y,i),reflect(x,i)]
    print("layer",i,len(a),len(b),flush=True)
if next_a != 78059 or next_b != next_a or set(mapping)!=set(range(1,next_a+1)) or {abs(v) for v in mapping.values()}!=set(mapping):
    raise ValueError("Incomplete reflected variable permutation")
output.write_text("".join(str(mapping[x])+"\n" for x in range(1,next_a+1)))
print("map covers",len(mapping),"signed variables")

