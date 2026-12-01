# How the formal proof goes

1 December 2026 (KST). This note describes the proof that Lean checks. It follows two working notes of 29 October 2026
(see the README), with one real difference: the notes obtain the extension from the classical localization theorem of
Las Vergnas, while here the chirotope axioms of the extension are verified directly and the localization is a corollary.

Notation. `[x y z]` is `χ x y z`, `x'` is `h x`, and `β(x, y) = [x y x']`. A family of signs is *balanced* if all of them are
zero or both signs occur (`Bal3`, `Bal4`). Throughout, `h h = 1` and `h` preserves all signs.

## 1. The axioms as orthogonality (`Chirotope3.orth4`, `Chirotope3.gp3`)

With alternation, axiom (B2) says that for all `a, b, w, x, y, z` the four signs
`[a b w][x y z]`, `-[a b x][w y z]`, `[a b y][w x z]`, `-[a b z][w x y]` are balanced: the cocircuit `[a b ·]` is orthogonal to
the dependence of `w, x, y, z`. With `a = z` this is the three-term relation at the pivot `a`.
`M` is acyclic if and only if for all `a, b, c, d` the signs `[b c d]`, `-[a c d]`, `[a b d]`, `-[a b c]` are balanced
(`acyclic_iff_bal4`). On a finite set this is equivalent to: every element lies in a nonnegative cocircuit (`Covector.lean`).

## 2. The four-element observation (`SignInvolution.obs`)

For `p, q` let `s = [p q p']` and `t = [p q q']`. Applying `h`, `[q p' q'] = [p' q' q] = t` and `[p p' q'] = [p' q' p] = s`. The
dependence of `p, q, p', q'` is therefore `(t, -s, t, -s)`. It is balanced, so `s = t`. Neither uniformity nor simplicity is used.
Consequences: `β(q, p) = -β(p, q)`, `[p p' q] = -β(p, q)`, `[p p' q'] = β(p, q)`.

## 3. The construction (`Extension.lean`)

Assume for now that `p` and `p'` are independent for every `p`. Put `[p q c] = β(p, q)`.

* *Contraction at an old element.* `[p x y]` with `c` among `x, y` is the old sign with `c` replaced by `p'`
  (`centerSign_sub`). So the three-term relations at old pivots are those of `M`.
* *The line lemma* (`side`). If `q` lies on the line `r s` then `q'` is on the same side of it as `r'`. If `β(q, r)` or
  `β(q, s)` is nonzero, this is orthogonality of `[r s ·]` with the dependence of `q, q', r, r'` or `q, q', s, s'`;
  otherwise all the points lie on the line `q q'`.
* *Three-term relation at `c`* (`pivot_center`): `β(p, q)β(r, s)`, `-β(p, r)β(q, s)`, `β(p, s)β(q, r)` are balanced. If
  `[q r s] = 0`, this is orthogonality of `[p p' ·]` with the dependence of `q', q, r, s` and the line lemma. If
  `[q r s] ≠ 0`, the four relations at the pivots `p, q, r, s` (with `p', q', r', s'`) imply it by a computation with signs
  (`pivot_signs`).
* *From three-term relations to (B2)* (`bal4_of_gp3`). Fix `a, b` and `w₁, …, w₄`. Put `bᵢ = [a b wᵢ]`, `αᵢⱼ = [a wᵢ wⱼ]`, and let
  `s` be the dependence of `w₁, …, w₄`. Every row of `α` is orthogonal to `s` (the relations at the pivots `wᵢ`), and the
  relations at the pivot `a` hold between `b` and `α`. The rank-two lemma (`orth_of_rank_two`) says that then `b` is orthogonal
  to `s`, unless `α = 0`: if not, one may assume `bᵢ sᵢ ≥ 0` for all `i`; the indices with `bᵢ sᵢ = +` are preordered by the signs
  `bᵢ bⱼ αᵢⱼ`, and the row of a minimal index, then every row, vanishes there, so `α = 0`. If `α = 0`, all the elements lie on
  one line through `a`; then the products vanish, by the three-term relations and the transitivity of parallelism.

## 4. Acyclicity (`center_bal4`)

The dependence of `c, x, y, z` is `([x y z], -β(y, z), β(x, z), -β(x, y))`. If `[x y z] = 0`, the line lemma gives `[y z x'] = β(y, z)`,
and the vector is, up to sign and order, the dependence of `x, y, z, x'`. Suppose `[x y z] = +` and the other three entries are
nonnegative. The dependences of `x, y, z` with `y'` and with `z'` give `[z x y'] = [x y z'] = +`; two three-term relations at `x`
then give `β(x, z) = β(x, y) = 0`, and `x, x'` would be parallel. The case `[x y z] = -` follows by exchanging `y` and `z`.

## 5. Uniqueness (`sign_of_fixed`)

Let `N` be an acyclic extension in which `h` fixes `c`. Invariance and alternation give `[c p p'] = 0`. Let `[p p' q] = γ ≠ 0`. The
three-term relation at `p` for `p', c, q, q'` gives `[p' c q] = -[p c q]`, so the dependence of `p, p', c, q` is
`(-v, -v, γ, 0)` with `v = [p c q]`, and acyclicity forces `v = γ`. If `[p p' q] = 0`, a three-term relation at `p` gives `[p c q] = 0`.
So `[p c q] = [p p' q]` whenever `p, p'` are independent: the new signs are those of section 3.

## 6. The general form (`General.lean`)

Suppose only that *some* `p` is independent of `p'`. If some `z` is parallel to `z'`, the positive parallel copy of `z` is an
acyclic extension in which `h` fixes the new element. It is the only one: all elements parallel to their images are parallel
to each other (`parallel_of_parallel`), and this applies to `z` and `c` in any such extension. The formula `[p q c] = β(p, q)` holds in
this case too. If *every* `p` is parallel to `p'`, uniqueness can fail; `identity_not_unique` is an example (the identity of a triangle).

## 7. Localization, invariance

`between`: `[x y p]`, `[x y p']`, `-[x y c]` are balanced; so `c` lies between `p` and `p'`. If `[x y p] = 0` this gives
`[x y p'] = [x y c]`, which is the localization `σ(X) = X(h p)` for a zero `p` of the cocircuit `X = [x y ·]`. A symmetry that commutes
with `h` preserves the formula.

## 8. The sign-count rule and groups (`SignCount.lean`, `Commuting.lean`, `Group.lean`; finite ground set)

By `between`, the contributions of `p` and `p'` to `|X⁺| - |X⁻|` add up to zero or to a number of the sign `σ(X)` (and to zero if
`σ(X) = 0`), and the pair of a zero of `X` contributes exactly `σ(X)`. Hence `σ(X) = sgn(|X⁺| - |X⁻|)`. The extension therefore
does not depend on the involution. If `h` and `k` are two nonidentity sign-preserving involutions of a simple `M` and `h p ≠ p`,
then `p`, `h p` and all images of `p` under `t = k h` lie on one line, on which `t` preserves a linear order; as `t` has finite
order, `t p = p`. Hence `h = k`. So a group of automorphisms which contains such an involution `h` centralizes it, and the
extension is the only one for the whole group.
