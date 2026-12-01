# The fixed centre of an involution of a rank-three oriented matroid, in Lean 4

1 December 2026 (KST).

## Result and label

Let `M` be an acyclic oriented matroid of rank three, given by a chirotope `χ`, and let `h` be an involution of its elements
that preserves `χ`. A *fixed extension* is an acyclic one-element extension `N = M ∪ {c}` for which `h`, extended by `h c = c`,
is an automorphism.

| # | Statement | Lean (file `Main.lean` unless noted) | Label |
|---|---|---|---|
| 1 | `M` uniform, `h` not the identity: there is exactly one fixed extension. It is simple; its only dependent triples with `c` are `c, p, h p`; `(p, h p, c)` is a signed circuit with signs `(+, +, -)`; its localization is `σ(X) = X(h p)` for any zero `p` of the cocircuit `X`; it is invariant under every automorphism commuting with `h`; it is not uniform | `canonical_center_of_uniform`, `existsUnique_of_uniform` | **Lean-checked** |
| 2 | `M` simple, `h` without fixed elements: the same, except that the dependent triples with `c` are described as follows: `c, p, q` are dependent exactly when `p, q, h p` are, and the lines of `M` through `c` are the `h`-invariant lines | `canonical_center_of_free`, `existsUnique_of_free` | **Lean-checked** |
| 3 | General form. `M` need not be simple and `h` may have fixed elements; it is enough that some `p` is independent of `h p`: exactly one fixed extension, `χ p q c = χ p q (h p)`, the same localization and invariance. (If `h` fixes `z`, the extension is the positive parallel copy of `z`.) Without normalizing the chirotope on the old elements the extension is unique up to sign | `existsUnique_of_moves`, `existsUnique_of_simple`, `IsFixedExtension.*`; for the parallel copy `SignInvolution.eq_parallelCopy` (`General.lean`) | **Lean-checked** |
| 4 | Even order. `M` simple, `g` preserves `χ`, `g^(2m) = 1`, `g^m ≠ 1`: exactly one acyclic extension in which `g` fixes `c` and preserves the signs; it is not uniform | `existsUnique_of_even_order` | **Lean-checked** |
| 5 | Finite ground set: the localization equals `sgn(\|X⁺\| - \|X⁻\|)` | `sign_count` (`SignCount.lean`) | **Lean-checked** |
| 6 | Finite simple acyclic `M`: at most one nonidentity involution preserves `χ`; a group of automorphisms that contains one has exactly one acyclic one-element extension in which all its elements fix `c`; the same if its sign-preserving subgroup has even order | `involution_unique`, `existsUnique_of_group`, `existsUnique_of_even_group` (`Group.lean`) | **Lean-checked** |
| 7 | Checks of the definitions. Planar point configurations (not all points on a line; coordinates in any linearly ordered commutative ring, for instance the real numbers) are acyclic chirotopes. If the point reflection at `o` induces `h` on such a configuration, the configuration with `o` added is a fixed extension; for a configuration of distinct points and `h` not the identity it is the only one. Acyclic is equivalent to "every element lies in a nonnegative cocircuit" (finite ground set). A variant of the uniform theorem (existence and uniqueness in item 1) for integer-valued sign functions, with definitions restated from a Lean file on a twelve-element example (see "Sources"): the extension must satisfy a stronger acyclicity (`IsAcyclic`: every four distinct elements have a dependence with both signs), and `h` must preserve all signs of the extension (reversing them is not allowed). Two examples satisfy the hypotheses (a square those of item 1, six points not in general position those of item 2). Uniqueness fails for the identity of a triangle and, under the hypotheses of item 3, it always fails if the extension need not be acyclic | `Planar.lean` (`planar_acyclic`, `planar_fixedExtension`, `planar_center`), `Covector.lean`, `IntegerForm.lean`, `IntegerBridge.lean`, `Examples.lean`, `PlanarInt.lean`, `Reorient.lean` | **Lean-checked** |

"Lean-checked" means: Lean 4.24.0 with Mathlib v4.24.0, and `#print axioms` shows only `propext`, `Classical.choice` and
`Quot.sound` for every audited declaration (`logs/axioms.log`). There is no `sorry`, no added axiom and no native evaluation.
No SAT result is used. `SignInvolution.eq_parallelCopy` (the remark in item 3) has no line of its own in `logs/axioms.log`; the
proof of `SignInvolution.exists_extension`, which has one, uses it, so its axioms are among those printed there.

**Not claimed.** No novelty and no priority: the localization formula is in the literature in the form of item 5 (according to
the working notes, Miyata, arXiv:1301.6451, version 1, 2013, for rotation groups of matroid polytopes), and the existence of
extensions from localizations is a classical theorem of Las Vergnas. The literature was not opened for this record: the
references to Miyata, to section 3.5 of *Oriented Matroids* and to Las Vergnas, here, in `PROOF.md` and in the comments of the
Lean files, come from the working notes or from general knowledge and are unverified. Nothing here was reviewed by a person. The
extension is an abstract oriented matroid: no statement says that it, or a prescribed realization of `M`, is or can be made
centrally symmetric.

**Not proved here.** The common-centre theorem for groups whose sign-preserving subgroup has odd order or is trivial
(rotations of odd order, reflections), the degree statement on the extension space, and the interval theorem for rotations: the
working notes derive them from further theorems, among them topological theorems on extension spaces, that are not formalized.
The equivalence of the chirotope axioms with the other axiom systems of oriented matroids is classical and not formalized (the
orthogonality form of (B2) and the cocircuit form of acyclicity are). The theorem of Las Vergnas is not formalized either; it is
not needed.

## Plain statement and Lean statement

| Plain | Lean |
|---|---|
| chirotope of rank three on `E` | `Chirotope3 E`: a function `χ : E → E → E → SignType` with (B0) `χ ≠ 0`, (B1) alternating, (B2) the exchange axiom, the usual axioms (Björner, Las Vergnas, Sturmfels, White, Ziegler, *Oriented Matroids*, section 3.5; reference not checked) |
| uniform | `Uniform`: `χ a b c ≠ 0` for distinct `a, b, c` |
| simple | `Simple`: any two distinct elements are independent (this excludes loops and parallel elements) |
| signed circuit | `IsCircuit`: a nonzero vector of the signs `χ b c d, -χ a c d, χ a b d, -χ a b c` at four distinct elements `a, b, c, d`, zero elsewhere |
| cocircuit | `IsCocircuit`: a nonzero vector `χ p q ·` |
| acyclic | `Acyclic`: no circuit has all its signs `≥ 0` |
| one-element extension `N = M ∪ {c}` of the same rank | a `Chirotope3 (Option E)` with `N.Extends M`: it agrees with `M` on the old elements; `none` is `c` |
| `h` preserves or reverses the chirotope | `M.Preserves h`, `M.Reverses h` |
| `h` extended by `h c = c` | `Equiv.optionCongr h` |
| fixed extension | `IsFixedExtension M h N` |
| exactly one | `∃!` |

```lean
theorem existsUnique_of_uniform (M : Chirotope3 E) (hu : M.Uniform) (ha : M.Acyclic)
    (h : Equiv.Perm E) (hinv : h * h = 1) (hne : h ≠ 1) (hpres : M.Preserves h) :
    ∃! N : Chirotope3 (Option E), IsFixedExtension M h N
theorem existsUnique_of_moves (M : Chirotope3 E) (ha : M.Acyclic) (h : Equiv.Perm E)
    (hinv : h * h = 1) (hm : ∃ p q, M.χ p (h p) q ≠ 0) (hpres : M.Preserves h) :
    ∃! N : Chirotope3 (Option E), IsFixedExtension M h N
```

Degenerate cases. `E` is an arbitrary type; finiteness is used only in items 5, 6 and in the cocircuit form of acyclicity. Two
elementary remarks, which are not Lean statements of this folder: a set with fewer than three elements carries no chirotope; with
exactly three elements there are no circuits, so every chirotope is acyclic, and no nonidentity involution preserves it (a
transposition reverses the signs). The identity is excluded by the hypotheses, and uniqueness can fail for it; this is a Lean
statement (`identity_not_unique`: a triangle). Parallel elements (for instance equal points of a planar configuration) are allowed
in the general form. A chirotope and its negative describe the same oriented matroid; extensions are normalized to agree with `M`,
and `IsFixedExtension.unique_up_to_sign` is the statement without this normalization.

## Files

| Path | Content |
|---|---|
| `lean/InvolutionCenter/Signs.lean` | sign algebra and the rank-two lemma |
| `lean/InvolutionCenter/Chirotope.lean` | all definitions of the statements; first consequences of the axioms |
| `lean/InvolutionCenter/Extension.lean` | the construction and the proof of (B0), (B1), (B2) for it |
| `lean/InvolutionCenter/Center.lean` | invariance, acyclicity, uniqueness, simplicity, circuits |
| `lean/InvolutionCenter/General.lean` | parallel elements, fixed elements, localization, even order |
| `lean/InvolutionCenter/Main.lean` | the statements for permutations, items 1 to 4 |
| `lean/InvolutionCenter/SignCount.lean`, `Commuting.lean`, `Group.lean` | items 5 and 6 |
| `lean/InvolutionCenter/Covector.lean`, `Planar.lean`, `Examples.lean`, `IntegerForm.lean`, `IntegerBridge.lean`, `PlanarInt.lean`, `Reorient.lean` | item 7 |
| `lean/InvolutionCenter/Audit.lean` | statements and axioms |
| `light/` | a check of ten of the files without Mathlib: a stand-in for `SignType` (same definitions) and a script |
| `tools/` | check, audit, replay, scan and control scripts; `brute.c`, the exhaustive check |
| `logs/` | output of the commands below |
| `PROOF.md` | how the proof goes, and where it differs from the working notes |

The folder is self-contained. It neither imports nor changes the Lean library of the repository.

Some comments in the Lean files are shorter than the statements and are to be read with item 7. The header of `IntegerForm.lean`
says "the same theorem" for what is the variant described there. The headers of `Planar.lean` and `PlanarInt.lean` and the comment
of `planar_fixedExtension` call the configuration with its centre the extension of the theorem; that it is the only fixed
extension is proved for distinct points and `h` not the identity (`planar_center`).

## Rebuild and check

With Lean 4.24.0 (`lean/lean-toolchain`) and a Lake project that has Mathlib v4.24.0 compiled:

```sh
MATHLIB_LEAN_PATH="$(cd /path/to/project && lake env printenv LEAN_PATH)" sh tools/check.sh OUT
```

(For the logs in this folder the list of the compiled package folders was given directly instead of calling `lake env`.) This
compiles the sixteen modules and prints and tests the axioms (about one minute, less than 1.6 GB of resident memory, most of it
memory-mapped Mathlib). Without Mathlib (about ten seconds, 0.5 GB; `Signs`, `Chirotope`, `Extension`, `Center`, `General`,
`Commuting`, `Reorient`, `Covector`, `IntegerForm`, `PlanarInt`):

```sh
sh light/check_light.sh OUT_LIGHT
python3 -I tools/negative_controls.py OUT_LIGHT SCRATCH lean
```

A second pass of the compiled modules through the kernel (module `Lean.Replay` of the Lean distribution; it is the same kernel,
not an independent checker). `LEAN_SYSROOT` must be the toolchain of Lean 4.24.0, otherwise the program looks for the default one:

```sh
MATHLIB_LEAN_PATH="$(cd /path/to/project && lake env printenv LEAN_PATH)" LEAN=/path/to/toolchain/bin/lean \
  LEAN_SYSROOT=/path/to/toolchain sh tools/replay.sh OUT
```

The scan and the exhaustive check:

```sh
python3 -I tools/scan.py .
cc -O2 -o brute tools/brute.c && ./brute
shasum -a 256 -c SHA256SUMS
```

## Controls

* `tools/negative_controls.py`: 17 changed definitions or statements are rejected by Lean, the unchanged files are accepted. (A
  rejection shows that the given proof does not prove the changed text; it does not show that the changed statement is false.)
* `tools/brute.c`, an exhaustive computation for small cases and not part of the proof, writes out the definitions in C,
  independently of Lean. It enumerates all sign functions on four to seven elements that are invariant under one of seven given
  involutions (with and without fixed elements) and, for the acyclic chirotopes among them, all `h`-invariant extensions by a new
  element that `h` fixes. In every case covered by the general form exactly one of these extensions is acyclic and the formula
  holds; in the enumerated cases where every `p` is parallel to `h p`, seven or more are. Without the acyclicity condition on the
  extension the program finds, in every case covered by the general form, exactly three (the centre, its reorientation and a loop
  are three). The orthogonality form of (B2) agreed with the verbatim axiom on all chirotopes found and on a sample of the other
  sign functions.
* The light check also passes with Lean 4.36.0 (`logs/light-4.36.log`).

## Sources

Two working notes of 29 October 2026, not part of the public repository: `canonical-involution-center.md` (SHA-256
`bdda8620c182d6ecde5967faa0bb8dffcc250b945ee532aa6ce4debb83a3cc18`) and `simple-involution-center.md`
(`187f3e526c8b72fb2a096fdc0ebbae4d52fdf7a76731b6f935ac91674a3f5e93`). Item 6 is the even-order case of a third note,
`rank-three-fixed-center-theorem.md` (`4a595e62be1d54fd71b6b6fff00e12bb185574bc47f082b3babdc52417fae55f`); instead of the
published classification of the symmetry groups that the note cites, the Lean proof uses the sign-count rule. Item 3 for
involutions with fixed elements or nonsimple `M` goes slightly beyond the notes.

At the public state `c397989e9` of the repository there is no statement or Lean file of the theorem for abstract oriented
matroids, and no general chirotope structure to reuse (the structure `D3.Chirotope` there has no exchange axiom). Already public
there (paths relative to `archive/es7-2026-10-19/results`), for real centrally symmetric point sets: the sign identity
`χ(c, p, q) = χ(h p, p, q)` and, in general position, the statement that the zero triples are exactly `{c, p, h p}`
(`C2ENC/proof.md`, Lemmas 2(b) and 3; both also in `C2C34/README.md` and `AUDIT3/reports/A8_completeness.md`, the identity also
in `C2SGN/README.md`), and Lean facts on half-turns (`SYMLEAN/SymmetricReduction.lean`: `center_not_mem_of_halfTurn`,
`halfTurn_facts`); for centrally symmetric signotopes: the same-side statement that if `r` and `h r` lie on one side of the line
`p q`, then so does `h p` (`C2SGN/midpoint/README.md`).

The definitions `IsChirotope`, `IsUniform`, `circuit` and `IsAcyclic` of `IntegerForm.lean` and `IntegerBridge.lean` are restated,
not imported, from a change set of 1 December 2026 (KST) on a twelve-element oriented matroid (`Minimal12`, not in `c397989e9` and
not in the compiled library used here; compared with its file `Summary.lean`, SHA-256
`1152b86ee5224ec76369bc48254e49fc4bb0b2d13a841853a9661b9e77cfa1ee`). Their text is the same (with `Int` for `ℤ`) except that
`IsAcyclic` is written without the vector `circuit`; `isAcyclic_iff_circuit` is the Lean-checked bridge.
