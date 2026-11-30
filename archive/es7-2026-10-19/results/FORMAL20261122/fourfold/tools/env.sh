# fourfold (30 Nov 2026): read-only LEAN_PATH over existing olean stores plus this directory's own output.
# std: toolchain + sevenfold's EncB/EncBO store (read-only) + this store. geo: the same plus the repository's Mathlib
# packages (read-only, Mathlib f897ebcf) and ENCBLEAN geo's vendored sources compiled here.
TC=/home/jay/.elan/toolchains/leanprover--lean4---v4.24.0
R=/home/jay/research/lean/erdos-szekeres-lean
W=/home/jay/research/data/formalize-20261122/fourfold
SV=/home/jay/research/data/formalize-20261122/sevenfold
LEAN=$TC/bin/lean
LP_STD="$TC/lib/lean:$W/olean:$SV/olean"
LP_GEO="$TC/lib/lean"
for p in aesop batteries importGraph LeanSearchClient mathlib plausible proofwidgets Qq; do LP_GEO="$LP_GEO:$R/.lake/packages/$p/.lake/build/lib/lean"; done
LP_GEO="$LP_GEO:$W/olean:$SV/olean"
