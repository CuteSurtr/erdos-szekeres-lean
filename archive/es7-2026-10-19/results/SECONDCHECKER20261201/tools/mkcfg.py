"""mkcfg.py NAME...: configuration files cfg/NAME.json of the checker for targets/NAME.txt and targets/NAME-defs.txt."""
import json, os, sys
os.makedirs('cfg', exist_ok=True)
for name in sys.argv[1:]:
    L = open(f'targets/{name}.txt').read().split()
    if os.path.exists(f'targets/{name}-defs.txt'): L += open(f'targets/{name}-defs.txt').read().split()
    d = {'export_file_path': f'exp/{name}.ndjson', 'permitted_axioms': ['propext', 'Classical.choice', 'Quot.sound'],
         'unpermitted_axiom_hard_error': True, 'num_threads': 1, 'stack_size_bytes': 4294967296,
         'nat_extension': True, 'string_extension': True, 'pp_declars': L, 'unknown_pp_declar_hard_error': True,
         'pp_to_stdout': True, 'print_axioms': True, 'print_success_message': True}
    json.dump(d, open(f'cfg/{name}.json', 'w'), indent=1)
