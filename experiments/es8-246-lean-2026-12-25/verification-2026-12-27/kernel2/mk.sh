# compile the programs: native binaries of both versions
cd /home/jay/research/data/verify246-20261227/kernel2
A=~/.elan/toolchains/leanprover--lean4---v4.24.0/bin; B=~/.elan/toolchains/leanprover--lean4---v4.33.1/bin
one() { local d=$1 L=$2; shift 2; for m in "$@"; do LEAN_PATH=$d taskset -c 23 $L/lean -o $d/$m.olean -c $d/$m.c $m.lean 2>&1 || return 1; taskset -c 23 $L/leanc -O3 -c -o $d/$m.o $d/$m.c || return 1; done; }
(one b24 $A Parse Export Back && taskset -c 23 $A/leanc -rdynamic -o b24/export b24/Export.o && taskset -c 23 $A/leanc -rdynamic -o b24/back b24/Back.o b24/Parse.o) &
(one b33 $B Parse Check && taskset -c 23 $B/leanc -rdynamic -o b33/check b33/Check.o b33/Parse.o) &
wait; ls -la b24 b33
