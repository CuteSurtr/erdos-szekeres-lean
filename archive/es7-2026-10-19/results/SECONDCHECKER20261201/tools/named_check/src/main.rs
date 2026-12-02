// named_check CONFIG [SLOW [only|skip FILE]]: calls the unmodified checker library on the declarations of an export file,
// prints the names of all declarations that it rejects (the stock program stops at the first one and does not always name
// it) and of those that take longer than SLOW seconds. With only/skip FILE (names, one per line) it checks only these
// declarations or all others. Used for the negative controls, for timings and to split a run with a high memory use.
use nanoda_lib::util::Config;
use std::collections::HashSet;
use std::panic::{catch_unwind, AssertUnwindSafe};
use std::path::Path;
use std::time::Instant;

fn main() {
    let a: Vec<String> = std::env::args().collect();
    let slow: f64 = a.get(2).map(|s| s.parse().unwrap()).unwrap_or(5.0);
    let only = a.get(3).map(|m| m == "only").unwrap_or(false);
    let list: HashSet<String> = a.get(4).map(|f| std::fs::read_to_string(f).unwrap().split_whitespace().map(|s| s.to_string()).collect()).unwrap_or_default();
    let filter = a.len() > 4;
    let cfg = Config::try_from(Path::new(&a[1])).unwrap_or_else(|e| { println!("config error: {e}"); std::process::exit(1) });
    let stack = cfg.stack_size_bytes;
    let t = std::thread::Builder::new().stack_size(stack).spawn(move || {
        let start = Instant::now();
        let (ef, _skipped) = match cfg.to_export_file() {
            Ok(x) => x,
            Err(e) => { println!("not read: {e}"); std::process::exit(1) }
        };
        println!("read {} declarations in {:.1} s", ef.declars.len(), start.elapsed().as_secs_f64());
        let (mut accepted, mut rejected, mut left) = (0usize, 0usize, 0usize);
        let mut found = HashSet::new();
        for (n, d) in ef.declars.iter() {
            if filter {
                let name = ef.with_ctx(|ctx| format!("{:?}", ctx.debug_print(*n)));
                let listed = list.contains(&name);
                if listed { found.insert(name); }
                if listed != only { left += 1; continue }
            }
            let t0 = Instant::now();
            let r = catch_unwind(AssertUnwindSafe(|| ef.check_declar(d)));
            let dt = t0.elapsed().as_secs_f64();
            if r.is_ok() && dt < slow { accepted += 1; continue }
            let name = ef.with_ctx(|ctx| format!("{:?}", ctx.debug_print(*n)));
            match r {
                Ok(()) => { accepted += 1; println!("slow {dt:.1} s: {name}") }
                Err(_) => { rejected += 1; println!("REJECTED {name}") }
            }
        }
        for x in list.difference(&found) { println!("listed name not in the file: {x}") }
        println!("accepted {accepted}, rejected {rejected}, not checked in this run {left}, {:.1} s", start.elapsed().as_secs_f64());
        if rejected > 0 { std::process::exit(101) }
    }).unwrap();
    if t.join().is_err() { println!("stopped outside a declaration check"); std::process::exit(102) }
}
