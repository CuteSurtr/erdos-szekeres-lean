# Research history of the convex octagon bounds

The release proves **ES(8) ≤ 310** in Lean with standard axioms. It proves **ES(8) ≤ 300** and **ES(8) ≤ 287** from the same four families of externally certified SAT statements. The lower bound **ES(8) ≥ 65** has a separate geometric construction. The bounds **ES(8) ≤ 248** (24 December), **ES(8) ≤ 247** and **ES(8) ≤ 246** (both 25 December) were added after the release; their audit is still in progress. [Final310Compact.lean](../experiments/omission-compact-checker-2026-11-05/assembly/Final310Compact.lean), [Number.lean](../experiments/l13-formal-2026-12-17/L13/Number.lean), [Verdicts287.lean](../experiments/es8-287-lean-2026-12-21/ES8H3/Verdicts287.lean), [Number.lean](../ErdosSzekeres/LowerBound/Number.lean).

After rotation to distinct x-coordinates, deleting the leftmost root of a nonempty octagon-free set gives an ordered configuration with one fewer point, no 7-cap and no convex octagon. An upper bound Q there gives forcing size Q+2. For a configuration of at least two points, Schroeder’s minimum-slope partition gives a balanced part (no 7-cup, 7-cap or octagon) and a residual part (no 6-cap, octagon or junction). A junction ends a 6-cup and starts a 5-cap. [Projective transfer](../ErdosSzekeres/Omission/ProjectiveTransfer.lean), [partition](../ErdosSzekeres/Omission/Partition.lean).

Here ES(k) is the least forcing size for a convex k-gon in general position. N(8;a,b) bounds the size of an octagon-free ordered set with no a-cap and no b-cup. Dates below are dates of the mathematical or verification events. A cited public commit can be a later source snapshot. The first group records the paper trail for the literature. The repository’s present evidence for a weaker numerical consequence can differ from its original published proof. [Definitions.lean](../ErdosSzekeres/Definitions.lean), [Number.lean](../ErdosSzekeres/LowerBound/Number.lean), [RELATED_WORK_2026-10-14.md](../docs/RELATED_WORK_2026-10-14.md), [RESULTS.md](../RESULTS.md).

## How the historical groups relate to the paper

The paper numbers the proofs **Route 1 (310), Route 2 (300), Route 3 (287)**. Its historical groups are **G1**, unconditional omission through 310, **G2**, the November level-set and tree results through 302, **G3**, the December residual and word-deletion results for 301 and 300, and **G4**, reversal-lock counting for 287. Thus the three paper routes belong to G1, G3 and G4. G2 supplied the balanced budget-69 tree used in G3. The node budget, tree and Baek assumptions of G2 do not enter G4. The latter uses the minimum-slope partition locally to construct a balanced set inside exchange. [310 assembly](../experiments/omission-compact-checker-2026-11-05/assembly/Final310Compact.lean), [302 and 304 proof](../archive/es7-2026-10-19/results/FORMAL20261122/combined/REMAINS.md), [300 assembly](../experiments/l13-formal-2026-12-17/L13/Number.lean), [287 exchange](../experiments/es8-287-lean-2026-12-21/ES8H3/BalancedException.lean).

### 1935 · Classical upper bound

**Previous result.** Existence of a forcing size was the question. **New result.** ES(8) ≤ 925.

**Motivation.** Give a finite bound in the plane. **Main idea.** A sufficiently long ordered sequence contains a cup or a cap.

**What was new.** A binomial bound works for every polygon size. **Strategy.** Specialize the cups–caps theorem to eight.

**Compute.** Analytic proof. **Status.** Published literature. The general classical bound also has a library proof.

**Limitations.** This is a comparison value.

**Evidence and public commits.** [RELATED_WORK_2026-10-14.md](../docs/RELATED_WORK_2026-10-14.md), [Number.lean](../ErdosSzekeres/LowerBound/Number.lean). `8621eb159`.

### 1961 · Classical construction

**Previous result.** The forcing number had an upper bound. **New result.** ES(8) ≥ 65.

**Motivation.** Exhibit a large set that still avoids an octagon. **Main idea.** Separate two recursively constructed chains.

**What was new.** The lower bound is exponential in polygon size. **Strategy.** Construct 64 points in general position and exclude every convex octagon.

**Compute.** Constructive proof. A later library formalization checks the general construction. **Status.** Published literature, subsequently Lean-checked.

**Limitations.** The construction gives a lower bound.

**Evidence and public commits.** [Number.lean](../ErdosSzekeres/LowerBound/Number.lean), [RESULTS.md](../RESULTS.md). `7f0868fdb`.

### 1998 · Chung–Graham bound

**Previous result.** ES(8) ≤ 925. **New result.** ES(8) ≤ 924.

**Motivation.** Lower the classical upper bound. **Main idea.** Refine the binomial estimate.

**What was new.** One point is saved. **Strategy.** Apply the published general formula C(2n−4,n−2) at eight.

**Compute.** Analytic proof. **Status.** Published literature. The numerical inequality follows today from the unconditional 310 theorem.

**Limitations.** The historical reference is a literature result.

**Evidence and public commits.** [RELATED_WORK_2026-10-14.md](../docs/RELATED_WORK_2026-10-14.md). `8621eb159`.

### 1998 · Kleitman–Pachter bound

**Previous result.** The classical bound and the contemporary 924 refinement. **New result.** ES(8) ≤ 915.

**Motivation.** Improve the finite binomial estimate. **Main idea.** Subtract the linear correction 2n−7.

**What was new.** The correction grows with polygon size. **Strategy.** Specialize the recorded formula at eight.

**Compute.** Analytic proof. **Status.** Published literature. The numerical inequality follows today from 310.

**Limitations.** The year groups contemporary results without asserting an order of discovery.

**Evidence and public commits.** [RELATED_WORK_2026-10-14.md](../docs/RELATED_WORK_2026-10-14.md). `8621eb159`.

### 1998 · Tóth–Valtr bound

**Previous result.** The earlier binomial upper bounds. **New result.** ES(8) ≤ 464.

**Motivation.** Reduce the binomial term. **Main idea.** Use the general estimate C(2n−5,n−2)+2.

**What was new.** The estimate uses a smaller upper binomial index. **Strategy.** Evaluate the published formula at eight.

**Compute.** Analytic proof. **Status.** Published literature. The numerical inequality follows today from 310.

**Limitations.** This is the 1998 formula.

**Evidence and public commits.** [RELATED_WORK_2026-10-14.md](../docs/RELATED_WORK_2026-10-14.md). `8621eb159`.

### 2005 · Tóth–Valtr refinement

**Previous result.** ES(8) ≤ 464. **New result.** ES(8) ≤ 463.

**Motivation.** Tighten the previous estimate. **Main idea.** Keep the same binomial term.

**What was new.** The additive constant decreases by one. **Strategy.** Evaluate C(2n−5,n−2)+1 at eight.

**Compute.** Analytic proof. **Status.** Published literature. The numerical inequality follows today from 310.

**Limitations.** The cited result applies for n ≥ 5.

**Evidence and public commits.** [RELATED_WORK_2026-10-14.md](../docs/RELATED_WORK_2026-10-14.md). `8621eb159`.

### 2015 · Vlachos preprint

**Previous result.** ES(8) ≤ 463. **New result.** The preprint records ES(8) ≤ 414.

**Motivation.** Improve the finite cups–caps estimate. **Main idea.** Subtract and add the correction terms tabulated in the literature record.

**What was new.** The preprint gives a finite specialization as well as an asymptotic statement. **Strategy.** Evaluate the appendix formula at eight.

**Compute.** Analytic proof in the cited preprint. **Status.** Prior preprint. The numerical inequality follows today from 310.

**Limitations.** The later journal bound has different correction terms.

**Evidence and public commits.** [RELATED_WORK_2026-10-14.md](../docs/RELATED_WORK_2026-10-14.md). `8621eb159`.

### 2016 · Mojarrad–Vlachos bound

**Previous result.** The 463 journal bound and the 414 preprint bound. **New result.** ES(8) ≤ 408.

**Motivation.** Improve the published finite upper bound. **Main idea.** Refine the general cup–cap estimate.

**What was new.** A binomial subtraction improves the octagon specialization. **Strategy.** Evaluate C(11,6)−C(8,5)+2.

**Compute.** Analytic proof. **Status.** Published literature. The numerical inequality follows today from 310.

**Limitations.** The record identifies this as the best published comparison its authors found.

**Evidence and public commits.** [RELATED_WORK_2026-10-14.md](../docs/RELATED_WORK_2026-10-14.md), [README.md](../README.md). `8621eb159`.

### 2026-09-19 · Schroeder’s omission bound

**Previous result.** ES(8) ≤ 408 in the cited journal literature. **New result.** An unrefereed preprint records ES(8) ≤ 319.

**Motivation.** Exploit the finite structure of octagon-free configurations. **Main idea.** Use projective root deletion, a minimum-slope partition and missing ordered states.

**What was new.** Explicit catalogs and arithmetic certificates give balanced and residual bounds. **Strategy.** Combine 193 balanced points, 124 residual points and the two-point transfer.

**Compute.** The project replayed Schroeder’s Python octagon checker in October. **Status.** External preprint. The inequality follows today from 310. The original computation has its own trust boundary.

**Limitations.** The original Lean development used native evaluation. Attribution and license conditions travel with the adapted material.

The projective reduction goes back to Tóth and Valtr. Schroeder adapted it and introduced the omission method, the minimum-slope partition and the balanced and residual catalogues. After rotating to distinct x-coordinates, the construction takes the leftmost point as root. [Projective transfer](../ErdosSzekeres/Omission/ProjectiveTransfer.lean), [earlier literature](RELATED_WORK_2026-10-14.md), [source attribution](THIRD_PARTY.md).

**Evidence and public commits.** [schroeder-2026-10-05.json](../experiments/schroeder-2026-10-05.json), [THIRD_PARTY.md](../docs/THIRD_PARTY.md), [RELATED_WORK_2026-10-14.md](../docs/RELATED_WORK_2026-10-14.md). `e8d014f20`.

### 2026-10-04 · Suk’s asymptotic theorem in Lean

**Previous result.** Suk’s published proof for real point sets. **New result.** The maintained library proves the eventual bound ES(n) ≤ 2^(n + 6 n^(2/3) log₂ n).

**Motivation.** Connect the geometric proof to a precise forcing predicate. **Main idea.** Use support spikes, cups and caps, and chain–antichain extraction.

**What was new.** Kernel-checked bridges connect the combinatorics to real convex position. **Strategy.** Assemble the finite lemmas into Suk.theorem2016.

**Compute.** Library check and stored axiom audit. **Status.** Lean-checked.

**Limitations.** The eventual bound supplies no octagon estimate.

**Evidence and public commits.** [SUK.md](../docs/SUK.md), [axiom-audit-lower-bound-2026-10-11.txt](../docs/validation/axiom-audit-lower-bound-2026-10-11.txt). `b856425ce`.

### 2026-10-04 · Planar forcing definitions in Lean

**Previous result.** The geometric arguments used several informal formulations of convex position. **New result.** The library defines real planar points, general position, convex position, containment of a convex polygon and forcing.

**Motivation.** Give the asymptotic and finite proofs a common statement. **Main idea.** Use finite point sets with a common geometric definition.

**What was new.** The specialized numerical theorems refer to the same forcing predicate. **Strategy.** Build the geometry first, then state the forcing number and its consequences.

**Compute.** The maintained build and axiom audits are recorded separately. **Status.** Lean library foundations.

**Limitations.** A definition alone supplies no new numerical bound.

**Evidence and public commits.** [Definitions.lean](../ErdosSzekeres/Definitions.lean), [Number.lean](../ErdosSzekeres/LowerBound/Number.lean), [VALIDATION.md](../docs/VALIDATION.md). `07c94a2ac`.

### 2026-10-05 · HMPT’s asymptotic theorem in Lean

**Previous result.** Suk’s formalized bound and the published HMPT improvement. **New result.** The library proves the eventual exponent n+(8√2/3+ε)√(n log₂ n), for every ε>0.

**Motivation.** Formalize the improved real-plane growth estimate. **Main idea.** Count at two scales in a projective fan.

**What was new.** The two-scale counting and entropy arguments are connected in Lean. **Strategy.** Assemble the support, counting and analytic estimates in HMPT.theorem2020.

**Compute.** Library check and stored axiom audit. **Status.** Lean-checked.

**Limitations.** The threshold depends on ε.

**Evidence and public commits.** [HMPT.md](../docs/HMPT.md), [axiom-audit-lower-bound-2026-10-11.txt](../docs/validation/axiom-audit-lower-bound-2026-10-11.txt). `5aa2a3405`.

### 2026-10-05 · Mixed-cap counterexample

**Previous result.** A proposed strengthening would add two cap lengths in separated spikes. **New result.** A 22-point example refutes that strengthening.

**Motivation.** Decide whether the proposed gluing step was valid. **Main idea.** Choose explicit integer points with the required sign pattern.

**What was new.** The obstruction has a formal geometric witness. **Strategy.** Check the witness in Lean and separately with exact arithmetic.

**Compute.** 22 points and an exact replay. **Status.** Lean-checked.

**Limitations.** This concerns the proposed strengthening, not the published HMPT theorem.

**Evidence and public commits.** [MIXED_CAPS.md](../docs/MIXED_CAPS.md). `a5afa7262`.

### 2026-10-05 · First stronger omission trees

**Previous result.** The upstream catalogs gave the 319 certificate. **New result.** Candidate arithmetic exclusions for a 317 bound.

**Motivation.** Test whether the existing rows already force another hole on each side. **Main idea.** Search at balanced budget 59 and residual budget 30.

**What was new.** Both searches returned exact integer trees. **Strategy.** Replay each leaf certificate against the fixed row lists.

**Compute.** 9,862 balanced leaves and 145,474 residual leaves. **Status.** EXACT TREE for the arithmetic. A planar end theorem came later.

**Limitations.** The geometric transfer had yet to be joined to these trees.

**Evidence and public commits.** [RESEARCH.md](../docs/RESEARCH.md), [OMISSION.md](../docs/OMISSION.md), [DROPPED.tsv](../archive/DROPPED.tsv). `e8d014f20`, `ee560769f`.

### 2026-10-09 · Projective and omission geometry in Lean

**Previous result.** Strong arithmetic exclusions required a planar interpretation. **New result.** The projective transfer, partition and balanced/residual row interfaces are formalized.

**Motivation.** Turn a catalog exclusion into an octagon theorem. **Main idea.** Delete one root and partition the resulting ordered configuration.

**What was new.** Kernel proofs connect real geometry, catalog labels and population bounds. **Strategy.** Prove the transfers once and reuse them in finite assemblies.

**Compute.** The validation logs identify the geometric, projective and partition gates. **Status.** Lean-checked.

**Limitations.** This machinery needs separate population bounds to force an octagon.

**Evidence and public commits.** [ProjectiveTransfer.lean](../ErdosSzekeres/Omission/ProjectiveTransfer.lean), [Partition.lean](../ErdosSzekeres/Omission/Partition.lean), [PopulationBounds.lean](../ErdosSzekeres/Omission/PopulationBounds.lean), [VALIDATION.md](../docs/VALIDATION.md). `2585f43f9`, `8621eb159`.

### 2026-10-09 · Baek’s block capacity in Lean

**Previous result.** The omission model used a four-cap capacity. **New result.** A subset without a four-cap and a convex octagon has at most 22 points.

**Motivation.** Justify the demand imposed by block rows. **Main idea.** Transfer Baek’s ordered cups–caps statement to real convex polygons.

**What was new.** The geometry bridge exposes geometric_capacity22. **Strategy.** Use the capacity inside the residual row proofs.

**Compute.** Library and residual-geometry gates. **Status.** Lean-checked.

**Limitations.** The hypothesis excluding an octagon is required.

**Evidence and public commits.** [BaekGeometry.lean](../ErdosSzekeres/Omission/BaekGeometry.lean), [THIRD_PARTY.md](../docs/THIRD_PARTY.md), [VALIDATION.md](../docs/VALIDATION.md). `2585f43f9`.

### 2026-10-10 · First kernel-checked 317 bound

**Previous result.** The October 5 result was an arithmetic candidate. **New result.** ES(8) ≤ 317.

**Motivation.** Join the finite exclusions to their planar hypotheses. **Main idea.** Compress trees with rounded-cover cuts.

**What was new.** The 317 endpoint has a kernel-checked assembly. **Strategy.** Combine balanced budget 59 with residual budget 30.

**Compute.** 711 balanced leaves and 4,686 residual leaves. **Status.** Lean-checked, superseded.

**Limitations.** Some historical certificate files are retained in the history tag.

**Evidence and public commits.** [omission-global-assembly-2026-10-10](../experiments/omission-global-assembly-2026-10-10/README.md), [omission-cover-certificates-2026-10-10](../experiments/omission-cover-certificates-2026-10-10/README.md), [VALIDATION.md](../docs/VALIDATION.md). `4dbd288c6`.

### 2026-10-10 · Bound of 316

**Previous result.** ES(8) ≤ 317. **New result.** ES(8) ≤ 316.

**Motivation.** Increase the number of forced balanced holes. **Main idea.** Retain residual budget 30.

**What was new.** The balanced exclusion reaches budget 60. **Strategy.** Feed the two exclusions to the same geometric transfer.

**Compute.** 3,954 balanced leaves and 4,686 residual leaves. **Status.** Lean-checked, superseded.

**Limitations.** This is a separate final assembly.

**Evidence and public commits.** [omission-global-assembly-2026-10-10](../experiments/omission-global-assembly-2026-10-10/README.md), [omission-cover-certificates-2026-10-10](../experiments/omission-cover-certificates-2026-10-10/README.md). `02ee2227f`.

### 2026-10-10 · Bound of 315

**Previous result.** ES(8) ≤ 316. **New result.** ES(8) ≤ 315.

**Motivation.** Strengthen the balanced population again. **Main idea.** Fuse the budget-61 certificate.

**What was new.** 446 cuts augment the balanced row list. **Strategy.** Keep residual budget 30 and assemble the new balanced side.

**Compute.** 22,318 balanced leaves and 4,686 residual leaves. **Status.** Lean-checked, superseded.

**Limitations.** The large historical certificate bundle is outside the main snapshot.

**Evidence and public commits.** [omission-global-assembly-2026-10-10](../experiments/omission-global-assembly-2026-10-10/README.md), [omission-cover-certificates-2026-10-10](../experiments/omission-cover-certificates-2026-10-10/README.md). `415f2ab8b`.

### 2026-10-10 · Bound of 314

**Previous result.** ES(8) ≤ 315. **New result.** ES(8) ≤ 314.

**Motivation.** Reduce the residual population alongside the balanced bound. **Main idea.** Raise the residual exclusion to budget 31.

**What was new.** A fused residual certificate forces at most 122 residual points. **Strategy.** Combine the new residual gate with the balanced bound of 190.

**Compute.** 50,945 residual leaves and 3,929 bound inputs in the final gate. **Status.** Lean-checked, superseded.

**Limitations.** The record identifies the omitted historical bundles.

**Evidence and public commits.** [omission-global-assembly-2026-10-10](../experiments/omission-global-assembly-2026-10-10/README.md), [omission-cover-certificates-2026-10-10](../experiments/omission-cover-certificates-2026-10-10/README.md), [VALIDATION.md](../docs/VALIDATION.md). `7444c8e6f`.

### 2026-10-10 · Finite HMPT improvements and endpoint barrier

**Previous result.** The formal asymptotic theorem used a fixed entropy budget. **New result.** Sharper finite estimates and a kernel-checked limit on that budget.

**Motivation.** Determine whether the same optimization improves the leading constant. **Main idea.** Keep factorial savings and analyze the endpoint parameters.

**What was new.** The finite thresholds improve while the fixed-scale coefficient barrier is explicit. **Strategy.** Formalize the binomial refinement and the two parameter bounds.

**Compute.** Analytic Lean proofs with archived validation. **Status.** Lean-checked.

**Limitations.** The barrier is specific to this parametrization.

**Evidence and public commits.** [RESEARCH_2026-10-10.md](../docs/RESEARCH_2026-10-10.md), [EndpointBarrier.lean](../ErdosSzekeres/HMPT/EndpointBarrier.lean), [ParameterBarrier.lean](../ErdosSzekeres/HMPT/ParameterBarrier.lean). `63751aded`, `698383bfb`.

### 2026-10-11 · Lower bound in the maintained library

**Previous result.** The classical 64-point construction was known. **New result.** Lean proves ES(8) ≥ 65 and ES(n) ≥ 2^(n−2)+1 for n ≥ 3.

**Motivation.** Verify the lower endpoint for the same forcing predicate. **Main idea.** Recursively place two separated configurations.

**What was new.** The explicit construction, convexity bound and least-number statement are linked. **Strategy.** Specialize the general theorem at eight.

**Compute.** The public companion script prints 64 witness points. **Status.** Lean-checked.

**Limitations.** Searches for extensions of one witness do not determine the forcing number.

**Evidence and public commits.** [Number.lean](../ErdosSzekeres/LowerBound/Number.lean), [es8-lower-bound-search-2026-10-11](../experiments/es8-lower-bound-search-2026-10-11/README.md), [axiom-audit-lower-bound-2026-10-11.txt](../docs/validation/axiom-audit-lower-bound-2026-10-11.txt). `7f0868fdb`.

### 2026-10-12 · Bound of 313

**Previous result.** ES(8) ≤ 314. **New result.** ES(8) ≤ 313.

**Motivation.** A stronger residual certificate needed more geometric rows. **Main idea.** Use occupied state zero and coupled residual obstructions.

**What was new.** The 2,650-row system excludes residual budget 32. **Strategy.** Transfer the residual bound 121 with the balanced bound 190.

**Compute.** 437,579 leaves on the state-zero-occupied branch and 10,325 parts. **Status.** Lean-checked, superseded.

**Limitations.** The full tree includes one additional state-zero branch.

**Evidence and public commits.** [omission-final313-2026-10-11](../experiments/omission-final313-2026-10-11/README.md), [omission-residual32-bridge2650-2026-10-11](../experiments/omission-residual32-bridge2650-2026-10-11/README.md). `1639fdfb3`.

### 2026-10-14 · Bound of 312

**Previous result.** ES(8) ≤ 313. **New result.** ES(8) ≤ 312.

**Motivation.** Keep residual 121 and reduce the balanced bound. **Main idea.** Raise the balanced budget to 62.

**What was new.** The certificate gives a balanced maximum of 189. **Strategy.** Compile the partitioned tree and reuse the residual proof.

**Compute.** 93,988 leaves, 2,167 parts and about 58 CPU-hours. **Status.** Lean-checked, superseded.

**Limitations.** Some replay files are retained through the history tag.

**Evidence and public commits.** [omission-final312-2026-10-13](../experiments/omission-final312-2026-10-13/README.md), [omission-final313-2026-10-11](../experiments/omission-final313-2026-10-11/README.md). `117dc4c35`.

### 2026-10-19 · Bound of 311

**Previous result.** ES(8) ≤ 312. **New result.** ES(8) ≤ 311.

**Motivation.** Reach balanced budget 63 on the same catalog. **Main idea.** Use packed lookup when exporting certificate parts.

**What was new.** The balanced population drops to 188. **Strategy.** Compile the exported parts and join them to residual 121.

**Compute.** 782,437 leaves, 18,066 parts and about 175 CPU-hours for the balanced check. **Status.** Lean-checked, superseded.

**Limitations.** Per-part export used about 500 GB and motivated a smaller checker.

**Evidence and public commits.** [omission-final311-2026-10-14](../experiments/omission-final311-2026-10-14/README.md), [omission-fast-lookup-2026-10-17](../experiments/omission-fast-lookup-2026-10-17/README.md). `c019a542b`.

### 2026-11-01 · Reflection-symmetric heptagon maximum

**Previous result.** The earlier mirror route used externally checked formulas. **New result.** The largest heptagon-free reflection-symmetric sets have 32 points.

**Motivation.** Remove external inputs from the reflection case. **Main idea.** Split at the reflection axis and use Baek’s theorem.

**What was new.** Formalization of the mirror reduction. **Strategy.** Apply the geometric upper bound and the attained example.

**Compute.** Kernel proof with no SAT jobs. **Status.** Lean-checked.

**Limitations.** The symmetry assumption is essential.

**Evidence and public commits.** [mirror](../archive/es7-2026-10-19/results/SYMLEAN/mirror/README.md), [RESULTS.md](../RESULTS.md). `8621eb159`.

### 2026-11-01 · Reflection-symmetric octagon maximum

**Previous result.** The mirror calculation had separate certificate evidence. **New result.** The largest octagon-free reflection-symmetric sets have 46 points.

**Motivation.** Determine the exact mirror maximum. **Main idea.** Reduce the half-plane count to Baek’s 22-point bound.

**What was new.** The proof handles points on the axis and has a matching realization. **Strategy.** Join the mirror reduction with the checked 46-point example.

**Compute.** No SAT inputs for the geometric proof. **Status.** Lean-checked.

**Limitations.** The conclusion concerns reflection-symmetric sets.

**Evidence and public commits.** [mirror](../archive/es7-2026-10-19/results/SYMLEAN/mirror/README.md), [ES8SYM](../archive/es7-2026-10-19/results/ES8SYM/README.md), [RESULTS.md](../RESULTS.md). `8621eb159`.

### 2026-11-02 · Omission catalogue slack audit

**Previous result.** The historical omission bounds used independent balanced and residual catalogues. **New result.** The existing rows admit explicit witnesses at the recorded budgets.

**Motivation.** Distinguish an inadequate row set from insufficient search. **Main idea.** Check candidate occupancy vectors in exact integer arithmetic.

**What was new.** Explicit witnesses show what further row families would need to exclude. **Strategy.** Evaluate each witness against the published catalogue.

**Compute.** The public record supplies integer witnesses and a short checker. **Status.** Computed catalogue diagnostics.

**Limitations.** Feasible hole vectors need not come from real point sets.

**Evidence and public commits.** [ES8SLACK](../archive/es7-2026-10-19/results/ES8SLACK/README.md). `8621eb159`.

### 2026-11-03 · Sevenfold octagon maximum

**Previous result.** The unrestricted problem remained open. **New result.** The sevenfold octagon-free maximum is 64.

**Motivation.** Determine both ends of the sevenfold case. **Main idea.** A sevenfold orbit decomposition reduces the upper bound to one encoded contradiction.

**What was new.** The 64-point construction attains it. **Strategy.** Check encoder B, its refutation and the exact construction independently.

**Compute.** One certified encoder-B verdict. The Linux re-certification is dated 25 November. **Status.** Lean-checked modulo one certified verdict in the formal encoder-B route.

**Limitations.** The early certificate and the later formal encoder have distinct provenance.

**Evidence and public commits.** [C7UPPER](../archive/es7-2026-10-19/results/C7UPPER/README.md), [K8EXACT20261106](../archive/es7-2026-10-19/results/K8EXACT20261106/README.md), [RECERT20261125](../archive/es7-2026-10-19/results/RECERT20261125/README.md), [RESULTS.md](../RESULTS.md). `8621eb159`, `09e430d09`.

### 2026-11-04 · Convex layers of rotationally symmetric sets

**Previous result.** The symmetry arguments required a geometric description of each layer. **New result.** The layers under the hypotheses of the layer lemma are strictly nested regular polygons.

**Motivation.** Express rotational geometry by orbit data. **Main idea.** Show a convex layer is a single orbit under the stated avoidance condition.

**What was new.** The orbit and strict-nesting lemmas have kernel proofs. **Strategy.** Specialize the general lemma to the symmetric finite problems.

**Compute.** Lean 4.24.0 build of the layer module. **Status.** Lean-checked.

**Limitations.** The lemma has general-position, symmetry and polygon-avoidance hypotheses.

**Evidence and public commits.** [LAYERLEAN](../archive/es7-2026-10-19/results/LAYERLEAN/README.md), [RESULTS.md](../RESULTS.md). `8621eb159`.

### 2026-11-05 · Sixfold octagon maximum

**Previous result.** The sixfold upper bound was recorded on 3 November. **New result.** The sixfold octagon-free maximum is 60.

**Motivation.** Match the upper bound with an actual point set. **Main idea.** Use nested hexagon orbits for the encoding and exhibit a 60-point realization.

**What was new.** The lower witness meets the certified upper bound. **Strategy.** Check the geometry, cube coverage and exact witness.

**Compute.** Encoder B uses 64 verdicts. The recovery checked 96 cubes across two encoders. **Status.** Lean-checked modulo 64 certified verdicts for the encoder-B upper bound.

**Limitations.** The independent native evaluation has additional computational trust.

**Evidence and public commits.** [C6UPPER](../archive/es7-2026-10-19/results/C6UPPER/README.md), [SIX60](../archive/es7-2026-10-19/results/SIX60/README.md), [RESULTS.md](../RESULTS.md). `8621eb159`, `54908d4ad`.

### 2026-11-06 · Compact replay of 311

**Previous result.** The October proof exported a large number of individual parts. **New result.** A second complete kernel check reproduced the same 311 bound using the compact checker.

**Motivation.** Make larger certificates practical to check. **Main idea.** Verify packed trees by reflection inside Lean.

**What was new.** The compact evaluator has a kernel-checked soundness theorem. **Strategy.** Replay the 311 balanced tree and the residual tree through the new checker.

**Compute.** About 10 CPU-hours and 6.5 GB of generated material. **Status.** Lean-checked, second check of 311.

**Limitations.** A second check of this certificate does not constitute human review.

**Evidence and public commits.** [omission-compact-checker-2026-11-05](../experiments/omission-compact-checker-2026-11-05/README.md), [Fast2.lean](../experiments/omission-compact-checker-2026-11-05/CompactChecker/Fast2.lean), [omission-final311-2026-10-14](../experiments/omission-final311-2026-10-14/README.md). `36b22c422`.

### 2026-11-10 · Unconditional bound of 310

**Previous result.** ES(8) ≤ 311 from balanced 188 and residual 121. **New result.** ES(8) ≤ 310 with no SAT hypothesis.

**Motivation.** Check balanced budget 64 at full size. **Main idea.** Distribute the search and replay the resulting chunks with the compact checker.

**What was new.** The proof establishes balanced 187 and reuses residual 121. **Strategy.** Apply the population transfer to 187+121+2.

**Compute.** 4,096 contexts, 7,048,218 balanced leaves and 36.7 CPU-hours of Lean for the balanced chunks, their root and `E310.Final`. **Status.** Lean-checked, strongest public unconditional bound here.

**Limitations.** The budget-64 context trees, result records and search metadata are held by the author. The selected 437,579-leaf residual certificate can be reconstructed from the public tree.

**Evidence and public commits.** [omission-compact-checker-2026-11-05](../experiments/omission-compact-checker-2026-11-05/README.md), [Final310Compact.lean](../experiments/omission-compact-checker-2026-11-05/assembly/Final310Compact.lean), [final310-compact.json](../experiments/omission-compact-checker-2026-11-05/logs/es310/final310-compact.json), [RESULTS.md](../RESULTS.md). `408c08856`.

### 2026-11-12 · Seven explicit octagon-free constructions

**Previous result.** Separate symmetry searches had produced candidate coordinates. **New result.** Sixfold 60, sevenfold 64, half-turn 64, threefold 61, fivefold 56, fourfold 52 and mirror 46 are attained.

**Motivation.** Provide lower witnesses independent of the upper-bound encoders. **Main idea.** Verify explicit point sets by exact predicates.

**What was new.** These seven witnesses have separate kernel-checked theorems. **Strategy.** Check general position, symmetry and the exclusion of a convex octagon for each witness.

**Compute.** Seven exact finite configurations, kernel-checked on 11–12 November. The 60-point sixfold witness took 96 seconds in its recorded check. **Status.** Lean-checked explicit realizations.

**Limitations.** A witness proves attainment at its own size.

**Evidence and public commits.** [LEANLB20261111](../archive/es7-2026-10-19/results/LEANLB20261111/README.md), [ES8SYM](../archive/es7-2026-10-19/results/ES8SYM/README.md), [SIX60](../archive/es7-2026-10-19/results/SIX60/README.md), [K8EXACT20261106](../archive/es7-2026-10-19/results/K8EXACT20261106/README.md), [RESULTS.md](../RESULTS.md). `8621eb159`, `32b681e45`.

### 2026-11-13 · Cycle-row baseline for N(8;5,8)

**Previous result.** The 84-state catalogue permitted all states before geometric exclusions. **New result.** N(8;5,8) ≤ 71 under the written reduction.

**Motivation.** Test which exclusions followed from the cycle constraints alone. **Main idea.** At least 13 of 84 states must be holes.

**What was new.** The finite optimum gave a baseline for stronger certified row families. **Strategy.** Optimize the cycle-only model and compare the later 65 certificate.

**Compute.** 123 cycle rows, CP-SAT reported optimal in 3 seconds. **Status.** Computed baseline of the written model, superseded.

**Limitations.** The optimization log is weaker evidence than a proof certificate.

**Evidence and public commits.** [ETV5N20261113](../archive/es7-2026-10-19/results/ETV5N20261113/README.md), [THEORY310N20261113](../archive/es7-2026-10-19/results/THEORY310N20261113/README.md). `f758eb599`.

### 2026-11-13 · First certificate for N(8;5,8) ≤ 67

**Previous result.** The cycle-only model gave 71. **New result.** N(8;5,8) ≤ 67 in the written reduction.

**Motivation.** Certify more holes in the same 84-state model. **Main idea.** Exclude assignments with at most 16 holes.

**What was new.** The reduced row set fits one pseudo-Boolean CNF. **Strategy.** Check the monolithic refutation and its row justifications.

**Compute.** 12,863 rows. The arithmetic LRAT file was about 730 MB. **Status.** Certified finite input with written geometric soundness, superseded.

**Limitations.** The certificate verdict concerns a CNF.

**Evidence and public commits.** [ETV5N20261113](../archive/es7-2026-10-19/results/ETV5N20261113/README.md). `f758eb599`.

### 2026-11-13 · Fallback certificate for N(8;5,8) ≤ 66

**Previous result.** A 17-hole floor gave 67. **New result.** N(8;5,8) ≤ 66 in the written reduction.

**Motivation.** Raise the guaranteed number of holes by one. **Main idea.** Split the budget-17 formula into cases.

**What was new.** A stronger row subset remains sufficient for all cubes. **Strategy.** Certify cube coverage and refute every cube.

**Compute.** 95,277 rows and 32 cubes. **Status.** Certified finite inputs with written geometric soundness, superseded.

**Limitations.** This fallback plays no role in the final three proofs.

**Evidence and public commits.** [ETV5N20261113](../archive/es7-2026-10-19/results/ETV5N20261113/README.md). `f758eb599`.

### 2026-11-13 · Bound of 65 for N(8;5,8)

**Previous result.** The two fallback certificates gave 67 and 66. **New result.** N(8;5,8) ≤ 65 in the written reduction.

**Motivation.** Determine how far coupled rows improve the cycle-only limit. **Main idea.** Force 19 holes among 84 states.

**What was new.** Coupled cores and reusable templates justify a larger set of rows. **Strategy.** Compose 32 cube checks with the independent row certificates.

**Compute.** 115,249 selected rows, 428 cores, 299 templates and 32 arithmetic cubes. **Status.** Certified finite inputs with written geometric soundness.

**Limitations.** The original arithmetic proofs were subsequently deleted.

**Evidence and public commits.** [ETV5N20261113](../archive/es7-2026-10-19/results/ETV5N20261113/README.md). `f758eb599`.

### 2026-11-13 · First certified N(8;6,6) bound of 59

**Previous result.** The low-class argument required a finite capacity for a 70-state catalogue. **New result.** N(8;6,6) ≤ 59 under the written reduction.

**Motivation.** Certify a hole budget usable by the omission method. **Main idea.** Select enough valid rows to exclude ten or fewer holes.

**What was new.** A pseudo-Boolean encoding gave the first certificate in this series. **Strategy.** Refute the budget on the recorded row subset.

**Compute.** 3,052 selected rows. **Status.** Certified finite input with written geometric soundness, superseded.

**Limitations.** The later formal encoder certifies a different, stronger instance.

**Evidence and public commits.** [N66N20261113](../archive/es7-2026-10-19/results/N66N20261113/README.md), [THEORY310N20261113](../archive/es7-2026-10-19/results/THEORY310N20261113/README.md). `0ad8f6ee1`.

### 2026-11-13 · Bound of 58 for N(8;6,6)

**Previous result.** The first certificate gave 59. **New result.** N(8;6,6) ≤ 58 under the written reduction.

**Motivation.** Increase the low-class hole floor. **Main idea.** Use a lazy monolithic encoding with row hints.

**What was new.** The next budget was refuted without enumerating all geometric configurations. **Strategy.** Verify the emitted certificate against the encoded budget.

**Compute.** See the budget runs in the record. No separate aggregate CPU time is used here. **Status.** Certified finite input with written geometric soundness, superseded.

**Limitations.** The geometric reduction at this date was written.

**Evidence and public commits.** [N66N20261113](../archive/es7-2026-10-19/results/N66N20261113/README.md). `0ad8f6ee1`.

### 2026-11-13 · Bound of 57 for N(8;6,6)

**Previous result.** The 58 bound allowed 12 holes. **New result.** N(8;6,6) ≤ 57 under the written reduction.

**Motivation.** Make the three residual slices suffice for 309. **Main idea.** Refute a budget of 12 holes.

**What was new.** A 13-hole floor passes through the low-class inequality. **Strategy.** Use the lazy encoding with row hints and verify its proof.

**Compute.** One budget-12 monolithic certification, detailed in the record. **Status.** Certified finite input with written geometric soundness, superseded.

**Limitations.** The result is stronger today through the separate 54 proof.

**Evidence and public commits.** [N66N20261113](../archive/es7-2026-10-19/results/N66N20261113/README.md), [ES309N20261113](../archive/es7-2026-10-19/results/ES309N20261113/README.md). `0ad8f6ee1`.

### 2026-11-13 · Bound of 56 for N(8;6,6)

**Previous result.** The 57 bound allowed 13 holes. **New result.** N(8;6,6) ≤ 56 under the written reduction.

**Motivation.** Remove a residual slice and its coupled rows from 309. **Main idea.** Refute a budget of 13 holes.

**What was new.** The strengthened capacity supplies a 14-hole floor. **Strategy.** Certify the lazy monolithic CNF and substitute in the two-slice calculation.

**Compute.** One budget-13 monolithic certification, detailed in the record. **Status.** Certified finite input with written geometric soundness, superseded.

**Limitations.** The finite verdict and the historical written reduction have different scopes.

**Evidence and public commits.** [N66N20261113](../archive/es7-2026-10-19/results/N66N20261113/README.md), [VERIFY309N20261113](../archive/es7-2026-10-19/results/VERIFY309N20261113/README.md). `0ad8f6ee1`.

### 2026-11-13 · Bound of 309

**Previous result.** The unconditional result was 310. **New result.** ES(8) ≤ 309 under the historical omission argument.

**Motivation.** Reduce the residual allowance of 121. **Main idea.** The low class and nine Baek blocks force enough holes in complementary slices.

**What was new.** The ≤57 capacity gave three slices. The ≤56 revision on 14 November needed just two. **Strategy.** Keep balanced 187 and prove residual 120, then add the two transfer points.

**Compute.** Initially 578 coupled rows. The two-slice version uses the 2,650 base rows alone. **Status.** Originally written geometry, certified finite inputs and exact trees. The numerical result now follows from formal 302.

**Limitations.** The original slice searches were not themselves a complete Lean proof.

**Evidence and public commits.** [ES309N20261113](../archive/es7-2026-10-19/results/ES309N20261113/README.md), [VERIFY309N20261113](../archive/es7-2026-10-19/results/VERIFY309N20261113/README.md), [combined evidence](../archive/es7-2026-10-19/results/FORMAL20261122/combined/REMAINS.md). `0ad8f6ee1`, `54908d4ad`.

### 2026-11-13 · Geometric level-set rows and residual slice inequality

**Previous result.** The 310 bound counted holes independently in the two catalogues. **New result.** The low residual class obeys the N66 capacity and nine block rows imply at least 18 holes in the high class.

**Motivation.** Control how total holes split between two complementary levels. **Main idea.** A junction argument and minimum-chain lengths give the level-set exclusions. Sum the nine Baek rows with coverage multiplicity three.

**What was new.** Lemmas A and B describe the level classes. Lemma S converts the block coverage into a numerical slice restriction. **Strategy.** Combine the low-class bound with the high-class inequality before searching.

**Compute.** Nine existing block rows. Subsequent searches need fewer residual slices. **Status.** Originally written arguments. The numerical low and high inequalities have later Lean counterparts in the residual rows.

**Limitations.** The label applies to the formalized component implications. The original catalogue of written arguments has a broader scope.

**Evidence and public commits.** [THEORY310N20261113](../archive/es7-2026-10-19/results/THEORY310N20261113/README.md), [LO33N20261113](../archive/es7-2026-10-19/results/LO33N20261113/README.md), [RES117LEAN20261216](../archive/es7-2026-10-19/results/RES117LEAN20261216/README.md), [ES301ROWS20261216](../archive/es7-2026-10-19/results/ES301ROWS20261216/README.md). `f758eb599`, `29f6b4dd6`.

### 2026-11-14 · Bound of 308

**Previous result.** ES(8) ≤ 309 used residual 120. **New result.** ES(8) ≤ 308.

**Motivation.** Check the next residual budget. **Main idea.** Divide budget 34 into three admissible pairs of hole counts.

**What was new.** Coupled rows eliminate the remaining slice assignments. **Strategy.** Keep balanced 187 and obtain residual 119, then apply the transfer.

**Compute.** 1,020 coupled rows, three slices and about 32.7 million search nodes. **Status.** Originally written reduction, certified inputs and exact trees. The number follows from formal 302.

**Limitations.** Historical tree-checker agreement is distinct from a Lean replay.

**Evidence and public commits.** [budget34](../archive/es7-2026-10-19/results/LO33N20261113/budget34/README.md), [VERIFY308](../archive/es7-2026-10-19/results/LO33N20261113/budget34/VERIFY308/README.md), [combined evidence](../archive/es7-2026-10-19/results/FORMAL20261122/combined/REMAINS.md). `0ad8f6ee1`, `54908d4ad`.

### 2026-11-14 · Public repository snapshot

**Previous result.** The historical repository included large earlier certificate exports. **New result.** The compact snapshot indexes the older objects and records omissions.

**Motivation.** Keep the result records navigable while preserving historical provenance. **Main idea.** Use a path lookup table and a manifest of omitted files.

**What was new.** The reader can distinguish a missing export from an absent theorem. **Strategy.** Inspect the dropped-file manifest and historical public commits.

**Compute.** 22 omitted files total 530,263,452 bytes, about 505.7 MiB. **Status.** Computed archival inventory.

**Limitations.** A digest or preservation entry cannot replace missing proof bytes.

**Evidence and public commits.** [DROPPED.tsv](../archive/DROPPED.tsv), [LOOKUP.tsv](../archive/LOOKUP.tsv). `8621eb159`.

### 2026-11-15 · Certified saturation of 28 named order types

**Previous result.** Earlier insertion searches had only computed failures for selected 64-point sets. **New result.** For these 28 named 64-point order types, any general-position insertion into any realization forces an octagon through the added point.

**Motivation.** Determine whether these particular extremal examples admit a one-point extension. **Main idea.** A possible extension would satisfy an order-type-specific formula.

**What was new.** A separate encoder cross-check and an accepted refutation were obtained for each input. **Strategy.** Combine finite certificate checking with the written soundness proof for geometric extension.

**Compute.** 28 formulas and 28 accepted LRAT proofs. The record lists the sets, formula sizes, timing and digests. **Status.** Certified external finite inputs with a written geometric reduction.

**Limitations.** Only the listed order types are covered. The general lower bound is unchanged.

**Evidence and public commits.** [ABSAT8_INDEPENDENT.md](../archive/es7-2026-10-19/results/ROADMAP20261115/ABSAT8_INDEPENDENT.md), [es8-lower-bound-search-2026-10-11](../experiments/es8-lower-bound-search-2026-10-11/README.md). `0ad8f6ee1`.

### 2026-11-18 · Bound of 55 for N(8;6,6)

**Previous result.** The preceding 70-state bound was 56. **New result.** N(8;6,6) ≤ 55 under the historical reduction.

**Motivation.** Supply one more low-class hole to the 307 argument. **Main idea.** Cube the next level of the 70-state encoding.

**What was new.** A disjoint collection of level-14 cubes refutes the larger hole budget. **Strategy.** Check each cube and combine its coverage with the row conditions.

**Compute.** 132 level-14 cubes. **Status.** Certified finite inputs. A later partial formalization retained a parsing premise.

**Limitations.** The original cube proofs were deleted on 24 November.

**Evidence and public commits.** [N66N20261113](../archive/es7-2026-10-19/results/N66N20261113/README.md), [ES307N20261118](../archive/es7-2026-10-19/results/ES307N20261118/README.md). `0ad8f6ee1`.

### 2026-11-18 · Bound of 307

**Previous result.** ES(8) ≤ 308 used residual 119. **New result.** ES(8) ≤ 307.

**Motivation.** Lower residual capacity once more. **Main idea.** N(8;6,6) ≤ 55 forces three budget-35 residual slices.

**What was new.** The additional coupled rows close the hardest slice. **Strategy.** Keep balanced 187 and prove residual 118.

**Compute.** 1,990 coupled rows. The largest slice had 119,054,033 leaves. **Status.** Originally written reduction, certified inputs and exact trees. The number follows from formal 302.

**Limitations.** The historical level-14 proofs are unavailable.

**Evidence and public commits.** [ES307N20261118](../archive/es7-2026-10-19/results/ES307N20261118/README.md), [combined evidence](../archive/es7-2026-10-19/results/FORMAL20261122/combined/REMAINS.md). `0ad8f6ee1`, `54908d4ad`.

### 2026-11-19 · Attempted residual route to 306

**Previous result.** The attained result was 307. **New result.** A separate budget search aimed at 306 remained incomplete.

**Motivation.** Test whether the same residual refinement would scale. **Main idea.** Estimate the work for the next residual slices and a balanced alternative.

**What was new.** The obstruction led the project to strengthen the geometry instead. **Strategy.** Record the partial searches independently of the later 305 result.

**Compute.** The record gives partial slice counts and projected costs. **Status.** Experimental, abandoned as a standalone proof.

**Limitations.** 306 follows numerically from 305. This attempted proof did not establish it.

**Evidence and public commits.** [ES306N20261119](../archive/es7-2026-10-19/results/ES306N20261119/README.md). `2d1cb6baa`.

### 2026-11-19 · Bound of 305

**Previous result.** ES(8) ≤ 307. The attempted intermediate route remained open. **New result.** ES(8) ≤ 305.

**Motivation.** Reduce the balanced allowance without increasing the residual search. **Main idea.** Lemma Z applies the 70-state capacity to a distinguished balanced subfamily.

**What was new.** A new geometric row forces at least 15 holes in that subfamily. **Strategy.** Check balanced budget 66 for 185 and reuse residual 118.

**Compute.** 643,891 leaves. The record gives roughly 15 minutes for the tree computation. **Status.** Historical Lean composition with external tree and population inputs. The number follows from formal 302.

**Limitations.** The original composition took more premises than the later combined theorem.

In the paper’s one-based column notation, the distinguished 70-state class is Z = {f₁ ≤ 4, f₅ = 0}. The corresponding Lean tests are `f(0) ≤ 4` and `f(4) = 0`. A forbidden 6-cup would force f₁ ≥ 5, and a forbidden 6-cap would force f₅ ≥ 1. [Lemma Z](../archive/es7-2026-10-19/results/FORMAL20261122/comp-audit/src/LemmaZ.lean).

**Evidence and public commits.** [ES305N20261119](../archive/es7-2026-10-19/results/ES305N20261119/README.md), [combined evidence](../archive/es7-2026-10-19/results/FORMAL20261122/combined/REMAINS.md). `2d1cb6baa`, `54908d4ad`.

### 2026-11-19 · Bound of 304

**Previous result.** ES(8) ≤ 305 used balanced 185. **New result.** ES(8) ≤ 304.

**Motivation.** Extract another balanced point from Lemma Z. **Main idea.** Use the same geometric row at balanced budget 67.

**What was new.** The tree now gives balanced 184. **Strategy.** Combine 184 and residual 118. A later Lean replay closed the tree premise.

**Compute.** 10,941,091 leaves, roughly three hours for the original tree. **Status.** Formalized subsequently as Combined.es304_verdicts modulo 2,759 verdicts.

**Limitations.** The dated search and the later formal endpoint are different milestones.

**Evidence and public commits.** [ES304N20261119](../archive/es7-2026-10-19/results/ES304N20261119/README.md), [combined evidence](../archive/es7-2026-10-19/results/FORMAL20261122/combined/REMAINS.md). `2d1cb6baa`, `7c1562871`, `54908d4ad`.

### 2026-11-20 · External sector and lock bound of 294

**Previous result.** The omission and sector arguments were separate lines of work. **New result.** The SII MathRSI Team reported ES(8) ≤ 294 in an unreviewed working manuscript.

**Motivation.** Obtain a bound directly from geometric sectors. **Main idea.** Use a 126-row shifted sector budget, an exchange and one-direction lock packing.

**What was new.** This supplied the starting inequalities for the later reversal argument. **Strategy.** Count sectors and same-direction lock intervals.

**Compute.** The credited manuscript gives the written argument. No Lean replay is claimed for it. **Status.** External written result, unreviewed. Its numerical inequality follows separately from formal 287.

**Limitations.** The team and archive must be credited for the starting argument. The two-direction refinement has separate provenance.

**Evidence and public commits.** [es8-287-lean-2026-12-21](../experiments/es8-287-lean-2026-12-21/README.md), [THIRD_PARTY.md](../docs/THIRD_PARTY.md). `5f76befe7`.

### 2026-11-22 · Bound of 303

**Previous result.** ES(8) ≤ 304 used balanced 184. **New result.** ES(8) ≤ 303.

**Motivation.** Use both sides of the distinguished balanced class. **Main idea.** Add the reflected Lemma Z row to the budget-68 tree.

**What was new.** The two geometric rows reduce the balanced bound to 183. **Strategy.** Combine the balanced result with residual 118 and audit the input tree.

**Compute.** About 123.2 million leaves. **Status.** Historical conditional composition. The later evidence audit supports the numerical bound through formal 302.

**Limitations.** The tree file was deleted before independent review.

The reflected 70-state class Z* is {f₁ = 5, f₅ ≥ 1}, or `f(0) = 5` and `f(4) ≥ 1` with Lean indexing. It is disjoint from Z and closed under transpose. [Reflected row](../archive/es7-2026-10-19/results/FORMAL20261122/comp-audit/src/LemmaZStar.lean).

**Evidence and public commits.** [ES303N20261120](../archive/es7-2026-10-19/results/ES303N20261120/README.md), [combined evidence](../archive/es7-2026-10-19/results/FORMAL20261122/combined/REMAINS.md), [REVIEW.md](../REVIEW.md). `708f7c917`, `09e430d09`, `54908d4ad`.

### 2026-11-22 · Bound of 54 for N(8;6,6)

**Previous result.** The level-14 certification gave 55. **New result.** N(8;6,6) ≤ 54 modulo 734 recorded verdicts.

**Motivation.** Strengthen both distinguished balanced rows. **Main idea.** Prove soundness for the level-15 cube encoder and the row encoders.

**What was new.** The proof takes 105 cube leaves and 629 rows, including 421 templates and 208 cores. **Strategy.** Pass the cube and row clause-list UNSAT premises to `N66R15.n66_bound_54`. The public printer checks bind those clause lists to the certified files.

**Compute.** 105 cubes re-solved on 26 November in 36.5 solver plus 4.9 checker CPU-hours. The retained compressed proofs occupied 121 GB in the recovery record. **Status.** Lean-checked modulo 734 verdicts. All have recorded second checks.

**Limitations.** Eight cube leaves have identical CNF bytes. The full collection of LRAT payloads is held by the author. One shared six-clause formula and its proof survive in public Git history.

**Evidence and public commits.** [N66N20261113](../archive/es7-2026-10-19/results/N66N20261113/README.md), [Final.lean](../archive/es7-2026-10-19/results/FORMAL20261122/n66-l15-rows/lean/N66R15Geo/Final.lean), [resolve-20261126](../archive/es7-2026-10-19/results/N66N20261113/receipts/resolve-20261126/README.md), [verdicts.tsv](../experiments/l13-formal-2026-12-17/evidence/verdicts.tsv). `7c1562871`, `54908d4ad`, `39efab4b7`.

### 2026-11-24 · Bound of 302

**Previous result.** ES(8) ≤ 303 had relied on an unaudited historical tree. **New result.** ES(8) ≤ 302.

**Motivation.** Use the stronger 54 capacity to shrink balanced budget 69. **Main idea.** Lemma Z and its reflection require 16 holes. The balanced tree gives 182.

**What was new.** A certified and later formalized residual population of 118 completes the sum. **Strategy.** Replay the balanced certificate and compose 182+118+2.

**Compute.** 43,967,444 balanced leaves, 32,953 generated balanced modules and about 245 CPU-hours for that replay. **Status.** Combined.es302_verdicts is Lean-checked modulo 2,759 certified verdicts.

**Limitations.** The generated balanced chunk sources were deleted following acceptance. The public archive retains the checks and regeneration manifest.

The 32,618 assembled context files contain 87,902,270 subtree nodes. Including the 32,617 nodes joining the contexts gives 87,934,887 total nodes and 43,967,444 leaves. Occupying state 0 fixes the hole variable x₀ = 0. The certificate leaves state 1 free even though geometry also fixes it for configurations with at least two points. The balanced tree is held by the author. Its 18 parts occupy 34,337,781,760 bytes within a four-tar, 46-part collection of 85.90 GB. [Finite tree checks](../archive/es7-2026-10-19/results/ES302N20261124/README.md), [part inventory](../archive/es7-2026-10-19/results/CLEANUP20261126/trees-upload/NOTES.md), [kernel join](../archive/es7-2026-10-19/results/FORMAL20261122/fv302/joins/Final.lean).

**Evidence and public commits.** [ES302N20261124](../archive/es7-2026-10-19/results/ES302N20261124/README.md), [fv302](../archive/es7-2026-10-19/results/FORMAL20261122/fv302/README.md), [combined evidence](../archive/es7-2026-10-19/results/FORMAL20261122/combined/REMAINS.md). `fb2c03376`, `c8e052d39`, `54908d4ad`.

### 2026-11-25 · Second checks for coupled row certificates

**Previous result.** The first checker had accepted the N66 and residual row proofs. **New result.** A Lean-core checker also accepted the 629 N66 rows and 2,025 residual rows.

**Motivation.** Check the saved proof inputs with a distinct implementation. **Main idea.** Use the Lean-core LRAT checker on the same formulas and proof files.

**What was new.** The independent implementation covered both row families. **Strategy.** Enumerate the saved pairs and record the checker outcomes.

**Compute.** 2,654 accepted assertions. The 2,653 timed jobs sum to 4,015.79 seconds elapsed, including 2,345.22 seconds for 628 N66 rows. Trimmed template 208 has a separate acceptance with no duration. The 6 GB unit recorded a 4.7 GB peak. **Status.** Externally certificate-verified by two implementations.

**Limitations.** Only the 629 N66 rows survive as inputs to the final 300 and 287 routes.

**Evidence and public commits.** [LEANLRAT20261125](../archive/es7-2026-10-19/results/LEANLRAT20261125/README.md). `ed3c11faa`.

### 2026-11-25 · Audit of November evidence and re-certifications

**Previous result.** Some historical proof files had been removed or lacked a second review. **New result.** The audit distinguished surviving inputs, recovered certificates and claims supported through later theorems.

**Motivation.** Identify which original calculations could still be checked. **Main idea.** Cross-check hashes, checker receipts and the date of each deletion.

**What was new.** Three recovered finite cases have a separate certification record. The 303 tree itself was unavailable. **Strategy.** Keep current numerical implications distinct from the original proof files.

**Compute.** The recovery archive records its per-job results. **Status.** Externally certificate-verified recovery runs, with separately documented limitations.

**Limitations.** No independent replay of the missing 303 tree is implied.

**Evidence and public commits.** [REVIEW.md](../REVIEW.md), [RECERT20261125](../archive/es7-2026-10-19/results/RECERT20261125/README.md). `09e430d09`.

### 2026-11-26 · Residual and balanced tree replays for 302

**Previous result.** The standalone searches and the written composition left separate proof obligations. **New result.** The balanced exclusion and six residual tree exclusions were kernel-checked.

**Motivation.** Remove exact-tree checkers from the final theorem premises. **Main idea.** Reflect tree arithmetic and join independently checked chunks.

**What was new.** The same balanced exclusion can be reused in the later 300 route. **Strategy.** Check balanced budget 69 and the six residual slices separately.

**Compute.** Six residual trees total about 127.9 million leaves. The largest alone has 119,054,033 leaves, 21,495 chunk files and about 335 CPU-hours. **Status.** Lean-checked finite arithmetic exclusions.

**Limitations.** Arithmetic exclusions alone do not prove geometric row validity.

**Evidence and public commits.** [fv302](../archive/es7-2026-10-19/results/FORMAL20261122/fv302/README.md), [res118](../archive/es7-2026-10-19/results/FORMAL20261122/res118/README.md), [res-slices-fv](../archive/es7-2026-10-19/results/FORMAL20261122/res-slices-fv/README.md), [REVIEW.md](../REVIEW.md). `c8e052d39`, `5962af2bd`.

### 2026-11-26 · Combined formal endpoints for 302 and 304

**Previous result.** The compositions still had geometric encoding and tree premises. **New result.** Combined.es302_verdicts and Combined.es304_verdicts close both bounds modulo 2,759 verdicts.

**Motivation.** Expose exactly the outside SAT inputs at the formal endpoints. **Main idea.** Join the level-15 encoders, budget trees and row soundness modules.

**What was new.** The six formal premises span three families with 105, 629 and 2,025 inputs. **Strategy.** Apply the combined theorems after joining the replayed modules.

**Compute.** The record counted 69,731 imported modules. **Status.** Lean-checked implications modulo 2,759 certified verdicts.

**Limitations.** The 2,025 residual rows belong to these historical endpoints.

**Evidence and public commits.** [combined evidence](../archive/es7-2026-10-19/results/FORMAL20261122/combined/REMAINS.md), [REVIEW.md](../REVIEW.md). `54908d4ad`.

### 2026-11-26 · Six explicit heptagon-free symmetry witnesses

**Previous result.** The combined symmetry maxima needed realizations matching their upper bounds. **New result.** There are heptagon-free examples of sizes 31, 28, 31, 30, 32 and 32 for threefold, fourfold, fivefold, sixfold, half-turn and mirror symmetry respectively.

**Motivation.** Check attainment independently of the upper-bound encoders. **Main idea.** Evaluate exact point coordinates and geometric predicates in Lean.

**What was new.** Six kernel theorems verify the lower witnesses used in the later combined classification. **Strategy.** Check general position, the specified symmetry and avoidance for each set.

**Compute.** Six finite kernel computations. The archive gives the per-instance build logs. **Status.** Lean-checked explicit realizations.

**Limitations.** These constructions certify lower witnesses for their own symmetry classes.

**Evidence and public commits.** [LEANLB7_20261126](../archive/es7-2026-10-19/results/LEANLB7_20261126/README.md), [RESULTS.md](../RESULTS.md). `b16b1cd44`.

### 2026-11-30 · Second checker for the 105 level-15 cubes

**Previous result.** Both implementations had checked the N66 rows. **New result.** All 105 N66 cube leaves also had a streaming checker verdict.

**Motivation.** Check large cube proofs within bounded memory. **Main idea.** Validate streamed LRAT against the reconstructed formulas.

**What was new.** The N66 capacity now had second-check coverage for both families. **Strategy.** Record the job table separately from the row run.

**Compute.** 9,215 seconds of summed elapsed time across 105 checks, with a 0.97 GiB peak RSS. **Status.** Externally certificate-verified by cake_lpr and the streaming lrats checker.

**Limitations.** The job count includes repeated CNF bytes.

**Evidence and public commits.** [stream](../archive/es7-2026-10-19/results/LEANLRAT20261125/stream/README.md), [resolve-20261126](../archive/es7-2026-10-19/results/N66N20261113/receipts/resolve-20261126/README.md). `39efab4b7`.

### 2026-11-30 · Fourfold heptagon classification with one verdict

**Previous result.** The fourfold proof had a finite encoder with a checker verdict. **New result.** The fourfold maximum of 28 had a formal conditional upper proof.

**Motivation.** Link a fourfold SAT calculation to point geometry. **Main idea.** Check soundness for the fourfold case.

**What was new.** The only external arithmetic input in this historical proof was a single refutation. **Strategy.** Join the reduction to the certified instance and lower witness.

**Compute.** One certified formula. **Status.** Historical Lean implication with one certified verdict, superseded by the kernel proof.

**Limitations.** The current proof of the numerical result is unconditional.

**Evidence and public commits.** [FOURLEAN20261216](../archive/es7-2026-10-19/results/FOURLEAN20261216/README.md), [RESULTS.md](../RESULTS.md). `f7a811781`, `e425f26ab`.

### 2026-12-01 · Threefold heptagon maximum

**Previous result.** Earlier runs used a different encoder. **New result.** The threefold heptagon-free maximum is 31.

**Motivation.** Give the threefold case a formal geometric route. **Main idea.** Use the threefold reduction and a new encoder.

**What was new.** The new formulas have retained proof records and a second checker. **Strategy.** Combine the geometric upper and the attained lower value.

**Compute.** 387 certified verdicts. **Status.** Lean-checked subject to the stated certified verdicts.

**Limitations.** The externally checked verdicts remain theorem premises.

**Evidence and public commits.** [THMA20261201](../archive/es7-2026-10-19/results/THMA20261201/README.md), [RESULTS.md](../RESULTS.md). `32b681e45`.

### 2026-12-01 · Half-turn heptagon maximum

**Previous result.** Earlier runs used a different encoder. **New result.** The half-turn heptagon-free maximum is 32.

**Motivation.** Give the half-turn upper bound a formal route. **Main idea.** Use central symmetry to reduce the search.

**What was new.** The formal encoder exposes the exact instance family. **Strategy.** Check the upper implication and use the explicit example.

**Compute.** 2,345 certified verdicts. **Status.** Lean-checked subject to the stated certified verdicts.

**Limitations.** The older 2,385-run evidence is separate.

**Evidence and public commits.** [THMA20261201](../archive/es7-2026-10-19/results/THMA20261201/README.md), [RESULTS.md](../RESULTS.md). `32b681e45`.

### 2026-12-01 · Fivefold heptagon maximum

**Previous result.** The fivefold formalization still used one external verdict. **New result.** The fivefold maximum of 31 has a proof without SAT hypotheses.

**Motivation.** Remove the last external input from this symmetry case. **Main idea.** Check a pure-RUP refutation by kernel reduction.

**What was new.** The certificate becomes part of the checked proof. **Strategy.** Join the kernel calculation to the geometric reduction.

**Compute.** 25 proof modules and about 25 CPU-minutes in the record. **Status.** Lean-checked without external SAT assumptions.

**Limitations.** The theorem concerns fivefold symmetry.

**Evidence and public commits.** [FIVELEAN20261201](../archive/es7-2026-10-19/results/FIVELEAN20261201/README.md), [RESULTS.md](../RESULTS.md). `32b681e45`.

### 2026-12-01 · General symmetry theorem for heptagons

**Previous result.** The first combined proof had 2,733 external verdicts. **New result.** Every set of at least 33 points admitting a nonidentity affine symmetry contains a convex heptagon.

**Motivation.** Unify the nonidentity symmetry classes. **Main idea.** Reduce the affine action to the elementary symmetry cases.

**What was new.** The kernel fivefold proof removes one external verdict. **Strategy.** Assemble the formal reduction with the threefold and half-turn implications.

**Compute.** 2,732 verdicts, comprising 387 and 2,345. **Status.** Lean-checked subject to the stated certified verdicts.

**Limitations.** The sharp examples with 32 points have separate kernel proofs.

**Evidence and public commits.** [THMA20261201](../archive/es7-2026-10-19/results/THMA20261201/README.md), [FIVELEAN20261201](../archive/es7-2026-10-19/results/FIVELEAN20261201/README.md), [RESULTS.md](../RESULTS.md). `32b681e45`.

### 2026-12-01 · General reflection reduction

**Previous result.** The explicit mirror cases had been proved separately. **New result.** The mirror extremum is expressed by the appropriate half-plane capacity for even and odd polygon sizes.

**Motivation.** Explain the reflection step uniformly. **Main idea.** Separate axis points, reflect one half and prove a matching realization.

**What was new.** The identity is parameterized by the polygon size. **Strategy.** Use the two parity-specific constructions in the public theorem.

**Compute.** The archive lists separate proof modules and axiom reports. **Status.** Lean-checked without external SAT assumptions.

**Limitations.** This structural theorem does not assign numerical values to unresolved capacities.

**Evidence and public commits.** [MIRRORGEN20261201](../archive/es7-2026-10-19/results/MIRRORGEN20261201/README.md), [RESULTS.md](../RESULTS.md). `32b681e45`.

### 2026-12-01 · Point-relative splits in heptagon-free sets

**Previous result.** The structural statement had a written formulation. **New result.** A heptagon-free set of at least 33 points has the stated unbalanced nontrivial point-relative splits.

**Motivation.** Describe how a large such set can split. **Main idea.** One side is a convex chain of at most six points. The other side has at least 27 and satisfies the recorded chain exclusion.

**What was new.** The existence and shape assertions are separately formalized. **Strategy.** Apply the projective split geometry and cardinal estimates of the record.

**Compute.** The record gives the module builds and final axiom audit. **Status.** Lean-checked without external SAT assumptions.

**Limitations.** This is a structural statement about heptagon-free sets.

**Evidence and public commits.** [SPLITLEAN20261201](../archive/es7-2026-10-19/results/SPLITLEAN20261201/README.md), [RESULTS.md](../RESULTS.md). `32b681e45`.

### 2026-12-01 · Centrally symmetric constructions

**Previous result.** Individual constructions had been available at selected sizes. **New result.** Centrally symmetric sets of 2^(k−2) points avoiding a convex k-gon exist for k ≥ 3 except k = 4.

**Motivation.** Find one construction valid over the stated range. **Main idea.** Use the recursive geometric construction and its symmetry.

**What was new.** The construction and avoidance proof run for arbitrary admissible k. **Strategy.** Prove the recurrence and its cardinal, position and symmetry properties.

**Compute.** 61 modules in the archived package. **Status.** Lean-checked without external SAT assumptions.

**Limitations.** The record excludes k = 4.

**Evidence and public commits.** [CENTRALLEAN20261201](../archive/es7-2026-10-19/results/CENTRALLEAN20261201/README.md), [RESULTS.md](../RESULTS.md). `32b681e45`.

### 2026-12-01 · Minimal threefold nonrealizable example

**Previous result.** A candidate abstract orientation structure required a realizability argument. **New result.** There is a minimal nonrealizable 12-element oriented matroid with free threefold symmetry and no abstract convex heptagon.

**Motivation.** Distinguish abstract witnesses from planar point sets. **Main idea.** Prove nonrealizability and verify its proper restrictions.

**What was new.** A complete formal certificate covers the minimality conditions. **Strategy.** Check its orientation data and the obstruction.

**Compute.** The recorded check took about 64 seconds. **Status.** Lean-checked without external SAT assumptions.

**Limitations.** This is an abstract example.

**Evidence and public commits.** [MIN12LEAN20261201](../archive/es7-2026-10-19/results/MIN12LEAN20261201/README.md), [RESULTS.md](../RESULTS.md). `32b681e45`.

### 2026-12-01 · Symmetric realizations at the classical lower size

**Previous result.** Only individual constructions were previously available in the record. **New result.** For k = 3, 4, 5, 6, 8 there are (k−1)-fold sets of 2^(k−2) points avoiding a convex k-gon.

**Motivation.** Certify the listed examples. **Main idea.** Check explicit symmetric coordinates and convex-position predicates.

**What was new.** The upper and lower symmetries are verified by exact arithmetic. **Strategy.** Check each finite realization in the kernel.

**Compute.** The shared symmetric-sets package records about 19 CPU-minutes. **Status.** Lean-checked without external SAT assumptions.

**Limitations.** This is a finite list of k values.

**Evidence and public commits.** [SYMSETSLEAN20261201](../archive/es7-2026-10-19/results/SYMSETSLEAN20261201/README.md), [RESULTS.md](../RESULTS.md). `32b681e45`.

### 2026-12-01 · Fivefold hexagon-free order types

**Previous result.** An earlier published list contained 46 examples. **New result.** At least 49 distinct order types occur for fivefold 16-point sets without a convex hexagon.

**Motivation.** Check the size of the published list. **Main idea.** Verify both avoidance and inequivalence of exact realizations.

**What was new.** All 49 examples are pairwise distinct even allowing reflection. **Strategy.** Compute their predicates and type invariants in Lean.

**Compute.** 49 realizations in the symmetric-sets package. **Status.** Lean-checked without external SAT assumptions.

**Limitations.** This gives a lower bound on the number of types.

**Evidence and public commits.** [SYMSETSLEAN20261201](../archive/es7-2026-10-19/results/SYMSETSLEAN20261201/README.md), [RESULTS.md](../RESULTS.md). `32b681e45`.

### 2026-12-01 · Cardinality rule for maximal rotational symmetry

**Previous result.** The finite examples did not explain cardinal compatibility. **New result.** For order m = k−1, size 2^(k−2) is arithmetically possible exactly for the stated powers of two, odd primes or odd base-two Fermat pseudoprimes.

**Motivation.** Identify candidate rotation orders without a geometric search. **Main idea.** Use orbit sizes and a divisibility criterion.

**What was new.** The classification is proved as an equivalence. **Strategy.** Separate the arithmetic criterion from geometric attainment.

**Compute.** 68 modules in the archived proof. **Status.** Lean-checked without external SAT assumptions.

**Limitations.** Admissible cardinality alone does not construct a set.

**Evidence and public commits.** [SIZERULELEAN20261201](../archive/es7-2026-10-19/results/SIZERULELEAN20261201/README.md), [RESULTS.md](../RESULTS.md). `32b681e45`.

### 2026-12-01 · Catalan family of rotational examples

**Previous result.** Earlier checks covered individual odd rotation orders. **New result.** For m = 2h+1 and h ≥ 1 there are m·(Cat(h+1)−Cat(h))+1 points with m-fold symmetry and no convex (m+1)-gon.

**Motivation.** Extend explicit examples into a single construction. **Main idea.** Use a cyclic construction counted by Catalan differences.

**What was new.** The avoidance argument and exact cardinality hold for every h in the range. **Strategy.** Check the recursive construction symbolically.

**Compute.** 24 modules in the public record. **Status.** Lean-checked without external SAT assumptions.

**Limitations.** The record makes no priority claim.

**Evidence and public commits.** [CATALANLEAN20261201](../archive/es7-2026-10-19/results/CATALANLEAN20261201/README.md), [RESULTS.md](../RESULTS.md). `32b681e45`.

### 2026-12-01 · Chord orientation on nested regular layers

**Previous result.** Orientation information had depended on the specific construction. **New result.** A phase rule determines the chord signs covered by the nested-layer theorem.

**Motivation.** Replace repeated checks by a geometric rule. **Main idea.** Express orientations of triples with two points from one layer in phase coordinates.

**What was new.** The geometric lemma is available in Lean. **Strategy.** Apply the permitted chord and phase hypotheses.

**Compute.** Three modules in the record. **Status.** Lean-checked without external SAT assumptions.

**Limitations.** Generated SAT clause families have separate evidence.

**Evidence and public commits.** [CHORDLEAN20261201](../archive/es7-2026-10-19/results/CHORDLEAN20261201/README.md), [RESULTS.md](../RESULTS.md). `32b681e45`.

### 2026-12-01 · Two-layer threshold with reduced offset

**Previous result.** Using the raw angular offset gave an incorrect symmetric formula. **New result.** For m ≥ 4 the exact radius-ratio threshold is cos(π/m+δ)/cos(π/m), with δ the reduced offset.

**Motivation.** Identify which offsets allow m+1 points in convex position. **Main idea.** Use the smaller of the two cyclic offsets.

**What was new.** The strict threshold and both implications are formalized. **Strategy.** Reduce to a representative angular sector and prove the inequality there.

**Compute.** 13 modules in the record. **Status.** Lean-checked without external SAT assumptions.

**Limitations.** The formula has a stated range m ≥ 4.

**Evidence and public commits.** [TWOLAYERLEAN20261201](../archive/es7-2026-10-19/results/TWOLAYERLEAN20261201/README.md), [RESULTS.md](../RESULTS.md). `32b681e45`.

### 2026-12-01 · Fourfold abstract model obstruction

**Previous result.** A rerun produced a 56-point abstract model. **New result.** The tested rerun model is not realizable by points.

**Motivation.** Check whether the computed orientation data describe real geometry. **Main idea.** Extract an exact geometric contradiction from its signs.

**What was new.** The particular model is identified in the proof record. **Strategy.** Formalize and check the obstruction.

**Compute.** Nine modules in the archive. **Status.** Lean-checked without external SAT assumptions.

**Limitations.** The historical original model was not the input to this proof.

**Evidence and public commits.** [MODEL56LEAN20261201](../archive/es7-2026-10-19/results/MODEL56LEAN20261201/README.md), [RESULTS.md](../RESULTS.md). `32b681e45`.

### 2026-12-01 · Rotated clusters at regular octagon vertices

**Previous result.** An exact obstruction had been stated in the cluster construction. **New result.** Sufficiently small rotated copies of a generic cluster of at least 16 points at the eight vertices contain a convex nonagon under the recorded general-position and direction hypotheses.

**Motivation.** Determine a limitation of this construction. **Main idea.** Follow an orientation pattern through small rotations.

**What was new.** The quantified small-scale geometric assertion has a kernel proof. **Strategy.** Check the hypotheses and construct the forced polygon.

**Compute.** The archive records the formal files and replay. **Status.** Lean-checked without external SAT assumptions.

**Limitations.** The hypotheses specify the cluster and the permitted directions.

**Evidence and public commits.** [CLUSTER8LEAN20261201](../archive/es7-2026-10-19/results/CLUSTER8LEAN20261201/README.md). `32b681e45`.

### 2026-12-01 · Threefold external-orbit capacity

**Previous result.** General symmetry reductions left a local two-orbit question. **New result.** For incomparable threefold orbits in a heptagon-free set, at most eight orbits lie in their joint hull outside both individual triangles.

**Motivation.** Control how many further orbits the pair can cover. **Main idea.** Use the convex geometry of two incomparable three-point orbits.

**What was new.** The relative-hull bound and its hypotheses have a formal statement. **Strategy.** Apply the archived external_orbits_centre theorem.

**Compute.** Peak memory for a recorded Lean process was 4.5 GiB. **Status.** Lean-checked in the public companion record.

**Limitations.** The public companion commit carries the source outside the release tree.

**Evidence and public commits.** `c33a39a36:archive/es7-2026-10-19/results/CAPCAPACITY20261201/README.md`. `c33a39a36`.

### 2026-12-01 · Unconditional capacity of 64 for N(8;6,6)

**Previous result.** The stronger bound of 54 required external verdicts. **New result.** N(8;6,6) ≤ 64 with no SAT premises.

**Motivation.** Identify the capacity guaranteed by the geometry alone in this proof. **Main idea.** Show that at least six of the seventy distinguished states are holes.

**What was new.** The result has a standard-axiom proof independent of the certificate archive. **Strategy.** Apply OmissionN66Partial.n66_bound_64.

**Compute.** The companion record supplies the axiom output and build details. **Status.** Lean-checked in the public companion record.

**Limitations.** This is weaker numerically than the conditional bound of 54.

**Evidence and public commits.** `c33a39a36:archive/es7-2026-10-19/results/N66PARTIAL20261201/README.md`. `c33a39a36`.

### 2026-12-01 · Native sixfold certificate replay

**Previous result.** Encoder B gave a standard-axiom implication from 64 verdicts. **New result.** A separate sixfold computation rechecked refutations by compiled native evaluation.

**Motivation.** Compare the trust boundaries of two checks of the same symmetry case. **Main idea.** Check the finite certificates with native_decide.

**What was new.** The final proof records Lean.ofReduceBool and Lean.trustCompiler in its axiom output. **Strategy.** Keep its external computation separate from the standard-axiom geometric implication.

**Compute.** 24 native leaf theorems are listed in the build table. **Status.** Computational certificate replay by compiled native code, outside the unconditional kernel class.

**Limitations.** The standard classification of the sixfold upper bound continues to use the encoder-B implication.

**Evidence and public commits.** `c33a39a36:archive/es7-2026-10-19/results/SIXFOLDNATIVE20261201/README.md`, [RESULTS.md](../RESULTS.md). `c33a39a36`.

### 2026-12-02 · Eightfold monotone-window obstruction

**Previous result.** A broader window claim needed correction. **New result.** An eightfold 128-point set avoiding a convex nonagon has no weakly monotone phase run on layers 3–13 or the 12-layer windows starting at 1–4.

**Motivation.** Isolate which windows the encoded contradiction actually covers. **Main idea.** Translate each allowed monotone window into an encoder-B case.

**What was new.** The corrected statement names its starting layers explicitly. **Strategy.** Join the phase geometry to the finite verdicts.

**Compute.** 38 certified verdicts. **Status.** Lean-checked subject to the stated certified verdicts.

**Limitations.** The window beginning at the outermost layer is outside the theorem.

**Evidence and public commits.** [OCT9LEAN20261201](../archive/es7-2026-10-19/results/OCT9LEAN20261201/README.md), [RESULTS.md](../RESULTS.md). `32b681e45`.

### 2026-12-16 · Level-12 capacity for N(8;5,7)

**Previous result.** The residual-118 route used 2,025 coupled row verdicts. **New result.** N(8;5,7) ≤ 43 modulo 2,460 verdicts.

**Motivation.** Replace those residual rows by explicit geometric inequalities. **Main idea.** Use a diagonal, 56-state encoding of the restricted class.

**What was new.** The encoder and its exact printed cube and row instances have formal soundness proofs. **Strategy.** Derive the capacity from the refutations of both families.

**Compute.** 96 cube and 2,364 row verdicts. **Status.** Lean-checked modulo 2,460 certified verdicts, superseded by level 13.

**Limitations.** The checker receipts are external to the kernel implication.

**Evidence and public commits.** [ES301N20261216](../archive/es7-2026-10-19/results/ES301N20261216/README.md), [N857LEAN20261216](../archive/es7-2026-10-19/results/N857LEAN20261216/README.md). `925307098`, `29f6b4dd6`.

### 2026-12-16 · Geometric rows for the 301 residual proof

**Previous result.** The earlier residual proof had used a coupled-row catalogue. **New result.** Ten elementary row inequalities were proved for the residual catalogue under their stated capacity premises.

**Motivation.** Give a geometric explanation for deductions formerly supplied by SAT. **Main idea.** Split distinguished classes into parts admitting existing capacities.

**What was new.** Separate base geometry from the numerical N66 and N857 hypotheses. **Strategy.** Prove the row inequalities and pass only those required to the residual certificate.

**Compute.** The record lists the checked source modules and audits. **Status.** Kernel-checked structural implications with explicit geometric premises.

**Limitations.** Numerical capacity inputs require their own evidence.

Use one-based column heights f₁,…,f₄, corresponding to Lean indices 0,…,3. The invariant f₁ = 6 implies f₂ = 6. Lo* = {f₁ ≤ 5, f₄ ≥ 1} has 70 states. R5a = {f₁ = 5}, R5b = {f₁ ≤ 5, f₄ = 0} and R5c = {f₁ ≥ 5, f₄ ≥ 1} have 56 each. The upper class F is the disjoint union of R5a and {f₁ = 6}. Its occupied points are bounded by C+22 using Baek’s boundary bound. This removes the former N(8;5,8) capacity from the 301 residual argument. [Row definitions and supports](../archive/es7-2026-10-19/results/ES301ROWS20261216/README.md).

**Evidence and public commits.** [ES301ROWS20261216](../archive/es7-2026-10-19/results/ES301ROWS20261216/README.md), [RES117LEAN20261216](../archive/es7-2026-10-19/results/RES117LEAN20261216/README.md). `29f6b4dd6`.

### 2026-12-16 · Residual budget 36 and the 301 composition

**Previous result.** 302 used balanced 182 and residual 118. **New result.** The archived components give ES(8) ≤ 301 modulo 3,194 verdicts.

**Motivation.** Replace the residual allowance by 117. **Main idea.** Check the arithmetic tree against the 2,650 base rows and geometric capacity rows.

**What was new.** The residual side no longer needs the 2,025 coupled residual certificates. **Strategy.** Compose balanced 182, residual 117 and the root transfer using the two published bridges.

**Compute.** 208,118 leaves, 41 chunks. The input count is 734 plus 2,460. **Status.** Lean-checked components under SAT hypotheses. The record presents the final join in parts.

**Limitations.** There is no single archived end theorem with all text hypotheses and that exact 301 conclusion.

The certificate uses 2,650 base rows and six elementary capacity rows. Its 128 context subtrees have 416,108 nodes and 208,118 leaves. There are zero external residual coupled-row verdicts. The 301 components still require 734 N66 and 2,460 level-12 verdicts for the two capacities. [Residual exclusion and geometric bridge](../archive/es7-2026-10-19/results/RES117LEAN20261216/README.md), [capacity endpoint](../archive/es7-2026-10-19/results/N857LEAN20261216/README.md).

**Evidence and public commits.** [RES117LEAN20261216](../archive/es7-2026-10-19/results/RES117LEAN20261216/README.md), [N857LEAN20261216](../archive/es7-2026-10-19/results/N857LEAN20261216/README.md), [ES301N20261216](../archive/es7-2026-10-19/results/ES301N20261216/README.md). `925307098`, `29f6b4dd6`.

### 2026-12-16 · Residual budget 37

**Previous result.** The level-12 residual tree established a conditional population cap of 117. **New result.** The finite budget-37 arithmetic exclusion was kernel-checked.

**Motivation.** Reach a residual population of 116 when the necessary capacities are available. **Main idea.** Reflect a partitioned arithmetic tree against the base and extra rows.

**What was new.** The finite exclusion has no SAT premise. Its application to geometry has separate validity assumptions. **Strategy.** Join the chunk theorems and apply the residual bridge with N66Bound 54 and N857Bound 42.

**Compute.** 521,403 leaves in the tree, 365 modules and 4,624.37 seconds of summed elapsed time (1.28 h) in the sequential build log. **Status.** Unconditional Lean arithmetic theorem. Its geometric application appears in the 300 route.

**Limitations.** This does not supply either restricted geometric capacity.

The arithmetic exclusion has no hypotheses. `Res116.forces_300` requires all four geometric inputs: `BalancedBound 182`, `Base2650Valid`, `N66Bound 54` and `N857Bound 42`. [Theorem declarations](../archive/es7-2026-10-19/results/RES116LEAN20261216/src/Res116/Main.lean), [build timings](../archive/es7-2026-10-19/results/RES116LEAN20261216/logs/build.tsv).

**Evidence and public commits.** [RES116LEAN20261216](../archive/es7-2026-10-19/results/RES116LEAN20261216/README.md), [l13-formal-2026-12-17](../experiments/l13-formal-2026-12-17/README.md). `29f6b4dd6`.

### 2026-12-16 · Logical bridge for a Lean-core LRAT acceptance

**Previous result.** The earlier SAT compositions assumed UNSAT of exact text. **New result.** A successful Lean-core check implies the corresponding semantic UNSAT statement under the bridge conditions.

**Motivation.** Name precisely what a successful second check can supply. **Main idea.** Pass from the parsed input and LRAT acceptance to the abstract predicate.

**What was new.** The Lean proof separates checker semantics from claims about external executions. **Strategy.** Apply the bridge to a supplied acceptance hypothesis.

**Compute.** The public record contains four source modules. **Status.** Kernel-checked checker-soundness bridge.

**Limitations.** This bridge does not verify the execution of cake_lpr or certify every stored text.

**Evidence and public commits.** [E3LEAN20261216](../archive/es7-2026-10-19/results/E3LEAN20261216/README.md), [l13-formal-2026-12-17](../experiments/l13-formal-2026-12-17/README.md). `29f6b4dd6`.

### 2026-12-16 · Fourfold heptagon maximum without SAT

**Previous result.** The fourfold proof took one external verdict. **New result.** The fourfold heptagon-free maximum is 28 with no SAT input.

**Motivation.** Close the remaining fourfold hypothesis. **Main idea.** Check a pure-RUP refutation directly in the kernel.

**What was new.** A pure Mathlib isometry theorem also covers an arbitrary centre. **Strategy.** Compose the kernel check and geometric theorem.

**Compute.** 40,777 proof steps. **Status.** Lean-checked without external SAT assumptions.

**Limitations.** The fourfold case is only one part of the symmetry classification.

**Evidence and public commits.** [FOURLEAN20261216](../archive/es7-2026-10-19/results/FOURLEAN20261216/README.md), [RESULTS.md](../RESULTS.md). `e425f26ab`.

### 2026-12-16 · Combined heptagon symmetry maxima

**Previous result.** The earlier combined statement retained the fourfold verdict. **New result.** The maxima are 31 for threefold, 28 for fourfold, 31 for fivefold, 30 for sixfold, 32 for half-turn and 32 for mirror symmetry.

**Motivation.** Give one theorem with the precise remaining inputs. **Main idea.** Use unconditional fourfold, fivefold and mirror arguments alongside the other cases.

**What was new.** The combined classification needs only the threefold and half-turn verdicts. **Strategy.** Join the upper cases to matching certified-by-kernel realizations.

**Compute.** 2,732 certified verdicts. **Status.** Lean-checked subject to the stated certified verdicts.

**Limitations.** Individual unconditional cases have stronger labels than the combined theorem.

**Evidence and public commits.** [FOURLEAN20261216](../archive/es7-2026-10-19/results/FOURLEAN20261216/README.md), [ROWC7LEAN20261201](../archive/es7-2026-10-19/results/ROWC7LEAN20261201/README.md), [RESULTS.md](../RESULTS.md). `e425f26ab`.

### 2026-12-17 · Level-13 capacity for N(8;5,7)

**Previous result.** The previous certified capacity was 43. **New result.** N(8;5,7) ≤ 42 modulo 4,451 verdicts.

**Motivation.** Supply a capacity sufficient for residual 116 and the later sector proof. **Main idea.** Increase the diagonal encoding level and bind the geometric proof to printed formulas.

**What was new.** Both exact emitted text families enter the Lean implication. **Strategy.** Apply L13.n857_of_verdicts through the encoder soundness proof.

**Compute.** 416 cubes and 4,035 coupled rows. Their CNF fingerprints appear in the public ledger. **Status.** Lean-checked modulo 4,451 certified verdicts. The record reports a streaming second check.

**Limitations.** The level-13 LRAT payloads and raw second-check logs are held by the author; the paper supplement has one receipt row per job. Public binding records match all 4,451 CNF digests and compare the 416 cube texts directly. The paper's receipt table identifies `lrats` and its digest for every job; the paper reports a later direct check of the 4,035 row texts from records held by the author.

**Evidence and public commits.** [l13-formal-2026-12-17](../experiments/l13-formal-2026-12-17/README.md), [Verdicts.lean](../experiments/l13-formal-2026-12-17/L13/Verdicts.lean), [verdicts.tsv](../experiments/l13-formal-2026-12-17/evidence/verdicts.tsv). `e00f27110`.

### 2026-12-17 · Ferrers word deletion and the short residual proof

**Previous result.** A 521,403-leaf tree gave the arithmetic part of residual 116. **New result.** L13.ShortResidual.residual_of_n857 bounds the residual population by ⌊9C/4⌋+22 from N857Bound C.

**Motivation.** Remove the residual search tree from the proof of 300. **Main idea.** Double-count word restrictions over nine slots, then bound the boundary class by Baek’s 22.

**What was new.** At C = 42 the residual side needs only the N857 capacity. **Strategy.** Check the slot bound, the boundary bound and the population sum in Lean.

**Compute.** The alternative is a short geometry proof with no residual-tree replay. **Status.** Kernel-checked implication from a geometric capacity.

**Limitations.** The balanced budget-69 tree is still needed for 300.

For f₁ ≤ 5 (Lean column 0), remove the common initial D of the ten-letter word. Its nine-letter suffix has four R and five D steps. Every fibre sharing one R in a prescribed position fits a 3 × 5 box and has at most C points when N(8;5,7) ≤ C. Counting the four memberships per owner gives 4·|{f₁ ≤ 5}| ≤ 9C. For f₁ = 6 the boundary class has at most 22 points by Baek. The short residual theorem therefore needs only the 4,451 level-13 verdicts to instantiate C = 42. [Ferrers proof](../experiments/l13-formal-2026-12-17/L13/Ferrers.lean), [short theorem](../experiments/l13-formal-2026-12-17/L13/ShortResidual.lean).

**Evidence and public commits.** [l13-formal-2026-12-17](../experiments/l13-formal-2026-12-17/README.md), [ShortResidual.lean](../experiments/l13-formal-2026-12-17/L13/ShortResidual.lean), [WordDeletion.lean](../experiments/l13-formal-2026-12-17/L13/WordDeletion.lean), [BaekGeometry.lean](../ErdosSzekeres/Omission/BaekGeometry.lean). `e00f27110`.

### 2026-12-17 · Bound of 300

**Previous result.** The preceding level-12 composition gave ES(8) ≤ 301. **New result.** ES(8) ≤ 300 modulo 5,185 certified verdicts.

**Motivation.** Combine the stronger capacity with the already checked balanced budget. **Main idea.** Keep balanced 182 and use residual 116, giving 182+116+2.

**What was new.** Both the tree route and the short word-deletion route have formal text endpoints. **Strategy.** Apply L13.esNumber_eight_le_300_of_texts or L13.esNumber_eight_le_300_short_of_texts.

**Compute.** The recorded L13.Final compile took 3,089.46 seconds. The end check imported 38,753 modules. **Status.** Lean-checked modulo four families totalling 5,185 certified verdicts.

**Limitations.** The balanced budget-69 tree is held by the author. Its deleted chunk sources must be regenerated. The 19 December check separately replayed 38,683 of 38,754 closure modules. The numerical check audited 6,582,118 transitive constants and replayed 548 declarations from the 37 new L13 modules. The full SAT proof collection is held by the author. The counting proof gave 287 four days later.

**Evidence and public commits.** [l13-formal-2026-12-17](../experiments/l13-formal-2026-12-17/README.md), [Number.lean](../experiments/l13-formal-2026-12-17/L13/Number.lean), [verdicts.tsv](../experiments/l13-formal-2026-12-17/evidence/verdicts.tsv), [fv302](../archive/es7-2026-10-19/results/FORMAL20261122/fv302/README.md). `e00f27110`, `0d0242703`.

### 2026-12-17 · Crossed residual word proof and equality witness

**Previous result.** The short residual proof used a slot average and a boundary bound. **New result.** A crossed word argument reproduces the same residual bound and describes equality at 116.

**Motivation.** Determine what equality would require in the short estimate. **Main idea.** Compare owner sections using simultaneous deletion and conditional column information.

**What was new.** L13.WordOwners.Residual.crossed_residual and its rigidity refinement expose the equality case. **Strategy.** Check the two section counts and inspect the assumptions of the rigidity theorem.

**Compute.** The source record lists kernel replays for the word and mask components. **Status.** Kernel-checked structural implications.

**Limitations.** A rigidity witness is not a new octagon bound.

The crossed estimate is ⌊(12C+77)/5⌋. At the recorded input C = 42 it gives 116. Equality at that size forces DD = 54, DR = 40 and RR = 22. [Crossed-fibre theorem and rigidity](../experiments/l13-formal-2026-12-17/L13/Crossed.lean).

**Evidence and public commits.** [l13-formal-2026-12-17](../experiments/l13-formal-2026-12-17/README.md), [Crossed.lean](../experiments/l13-formal-2026-12-17/L13/Crossed.lean). `e00f27110`.

### 2026-12-21 · Deletion from the 54 capacity

**Previous result.** The classical N(8;6,7) capacity used in the sector argument is 126. **New result.** N(8;6,7) ≤ 97 under N(8;6,6) ≤ 54.

**Motivation.** Test what one SAT-backed capacity can supply. **Main idea.** Delete prescribed letters of five-slot words and double-count survivors.

**What was new.** The bound is ⌊9u/5⌋ for N66Bound u. **Strategy.** Apply ES8H3.n67_of_n66 to u = 54.

**Compute.** The instantiated input is the 734-entry N66 family. **Status.** Lean-checked modulo 734 certified verdicts at the stated parameters.

**Limitations.** The alternative stronger deletion uses a different capacity.

**Evidence and public commits.** [es8-287-lean-2026-12-21](../experiments/es8-287-lean-2026-12-21/README.md), [Verdicts287.lean](../experiments/es8-287-lean-2026-12-21/ES8H3/Verdicts287.lean), [Final.lean](../archive/es7-2026-10-19/results/FORMAL20261122/n66-l15-rows/lean/N66R15Geo/Final.lean). `e00f27110`.

### 2026-12-21 · Deletion from the 42 capacity

**Previous result.** The N66-only specialization gives 97. **New result.** N(8;6,7) ≤ 94 under N(8;5,7) ≤ 42.

**Motivation.** Improve the capacity in the sector budget. **Main idea.** Delete prescribed letters across nine words and average the resulting sizes.

**What was new.** The sharpened formula is ⌊9C/4⌋. **Strategy.** Apply ES8H3.n67_of_n857 to C = 42.

**Compute.** The instantiated input is the 4,451-entry level-13 family. **Status.** Lean-checked modulo 4,451 certified verdicts at the stated parameters.

**Limitations.** The deletion theorem itself is a geometric implication.

**Evidence and public commits.** [es8-287-lean-2026-12-21](../experiments/es8-287-lean-2026-12-21/README.md), [N67.lean](../experiments/es8-287-lean-2026-12-21/ES8H3/N67.lean), [WordDeletion.lean](../experiments/l13-formal-2026-12-17/L13/WordDeletion.lean), [verdicts.tsv](../experiments/l13-formal-2026-12-17/evidence/verdicts.tsv). `e00f27110`.

### 2026-12-21 · Zero-SAT counting variant at 326

**Previous result.** Classical restricted capacities were available without SAT. **New result.** ES(8) ≤ 326 with no SAT premises.

**Motivation.** Measure the force of the counting proof with classical inputs. **Main idea.** Use the two-direction lock estimate with capacities 70 and 126.

**What was new.** The same Lean chain gives an unconditional endpoint. **Strategy.** Apply ES8H3.esNumber_326_zero_sat.

**Compute.** No SAT jobs. This is a specialization of the seven-module counting package. **Status.** Unconditional kernel-checked theorem, numerically weaker than 310.

**Limitations.** This is a variant of the counting method.

**Evidence and public commits.** [es8-287-lean-2026-12-21](../experiments/es8-287-lean-2026-12-21/README.md), [Verdicts287.lean](../experiments/es8-287-lean-2026-12-21/ES8H3/Verdicts287.lean). `e00f27110`.

### 2026-12-21 · One-capacity counting variant at 289

**Previous result.** The zero-SAT specialization gave 326. **New result.** ES(8) ≤ 289 modulo 734 verdicts.

**Motivation.** Isolate the contribution of the N66 capacity. **Main idea.** Use u = 54 and derive the second capacity from it by deletion.

**What was new.** The 4,451 level-13 inputs drop out of this specialization. **Strategy.** Combine N66R15.n66_bound_54 with ES8H3.esNumber_289_of_n66_54.

**Compute.** 105 cube leaves and 629 N66 rows. **Status.** Lean-checked modulo the 734 certified N66 verdicts.

**Limitations.** The theorem named here accepts the geometric capacity. The direct `ES8H3.forces_289_of_n66_texts` endpoint uses 734 entries with 727 distinct CNFs. The proof shared by eight leaves is public at `1f084cc62`.

**Evidence and public commits.** [es8-287-lean-2026-12-21](../experiments/es8-287-lean-2026-12-21/README.md), [Verdicts287.lean](../experiments/es8-287-lean-2026-12-21/ES8H3/Verdicts287.lean), [Final.lean](../archive/es7-2026-10-19/results/FORMAL20261122/n66-l15-rows/lean/N66R15Geo/Final.lean). `e00f27110`.

### 2026-12-21 · Sector counting variant at 288

**Previous result.** The two finite capacities 54 and 42 were available. **New result.** ES(8) ≤ 288 modulo the four verdict families.

**Motivation.** Record the sector-deficit consequence before the last lock refinement. **Main idea.** Use the 126 shifted rows and exact sector-deficit arithmetic.

**What was new.** The sector theorem yields the public 288 endpoint from both capacities. **Strategy.** Apply ES8H3.esNumber_eight_le_288_of_bounds.

**Compute.** The same 5,185 recorded verdicts support the instantiated capacities. **Status.** Lean-checked conditional implication.

**Limitations.** This endpoint precedes the final reversal-lock estimate in the proof.

**Evidence and public commits.** [es8-287-lean-2026-12-21](../experiments/es8-287-lean-2026-12-21/README.md), [SectorDeficit.lean](../experiments/es8-287-lean-2026-12-21/ES8H3/SectorDeficit.lean), [verdicts.tsv](../experiments/l13-formal-2026-12-17/evidence/verdicts.tsv). `e00f27110`.

### 2026-12-21 · Two-direction lock bound of 287

**Previous result.** The credited one-direction manuscript gave 294. The formal sector variant gives 288. **New result.** ES(8) ≤ 287 modulo 5,185 certified verdicts.

**Motivation.** Control collisions in both directions and remove the balanced-tree dependence. **Main idea.** Combine a sector budget and its horizontal reflection with exchange and disjoint lock intervals.

**What was new.** The result is 177n ≤ 28959 + 195u + 118T. At u = 54 and T = 94 this gives n ≤ 285 after root deletion. **Strategy.** Apply the projective transfer to the asymmetric population bound. The minimum-slope partition is used inside exchange only.

**Compute.** The seven new modules compile in 42.30 seconds with imports prebuilt (build record of 23 December). Kernel replay checked 847 declarations on 21 December and, after two conditional corollaries that are not results were removed on 23 December, 845 declarations, zero skipped. **Status.** Lean-checked modulo the same four certified verdict families as 300.

**Limitations.** There is no balanced or residual search tree and no Baek step in this proof. The seven-module timing excludes building imported dependencies and running the audit. The `_of_texts` implication uses external UNSAT premises. The alternative `ES8H3.esNumber_287_of_leanLrat` needs in-memory core-check witnesses for the level-13 families. None of the 5,185 recorded proofs was replayed in the kernel. The complete corpus is held by the author, with one 112-byte CNF and 68-byte proof shared by eight N66 leaves available at `1f084cc62`. Independent human review and refereeing remain outstanding.

The inputs are upper bounds N(8;6,6) ≤ u = 54, N(8;5,7) ≤ C = 42 and N(8;6,7) ≤ T = ⌊9C/4⌋ = 94. For each distinct lock q take its latest owner s_q in that direction’s ordering. The open intervals (s_q,q) are pairwise disjoint and each contains at least five points. Their forward and reflected unions W and W′ are disjoint. The count bypasses the balanced/residual population sum, the 3,131 balanced rows, 2,650 residual rows, both omission trees and Baek. The seven-module measurement of 23 December peaked at 3,706,648 KiB (3.53 GiB). [Packing](../experiments/es8-287-lean-2026-12-21/ES8H3/LockDisjoint.lean), [resource record](../experiments/es8-287-lean-2026-12-21/evidence/build.txt).

**Evidence and public commits.** [es8-287-lean-2026-12-21](../experiments/es8-287-lean-2026-12-21/README.md), [BalancedException.lean](../experiments/es8-287-lean-2026-12-21/ES8H3/BalancedException.lean), [LockDisjoint.lean](../experiments/es8-287-lean-2026-12-21/ES8H3/LockDisjoint.lean), [Verdicts287.lean](../experiments/es8-287-lean-2026-12-21/ES8H3/Verdicts287.lean), [verdicts.tsv](../experiments/l13-formal-2026-12-17/evidence/verdicts.tsv). `e00f27110`, `5f76befe7`, `0d0242703`.

### 2026-12-23 · Public release and input-file repair

**Previous result.** The 300 and 287 milestones had been recorded in December. **New result.** The public branch contains the endpoints, the verdict ledger, credit and the level-15 encoder data file.

**Motivation.** Make the recorded proof obligations and source layout inspectable. **Main idea.** Release text-level endpoints and an ordered verdict inventory, then restore the include_str input.

**What was new.** The patch restores the checked-in data needed to compile the level-15 encoder from source. **Strategy.** Compare the audit manifests, source hashes and the commit introducing the missing file.

**Compute.** 5,185 ledger entries, 5,178 distinct CNFs. Eight N66 cube leaves share one CNF. **Status.** Public certificate and source-identity record. The two geometric endpoints retain class B.

**Limitations.** The release provides identities and receipts. Git history preserves one shared formula and proof. Replaying the entire ledger requires additional proof payloads held by the author and the missing cube descriptors or original CNFs.

**Evidence and public commits.** [es8-287-lean-2026-12-21](../experiments/es8-287-lean-2026-12-21/README.md), [l13-formal-2026-12-17](../experiments/l13-formal-2026-12-17/README.md), [verdicts.tsv](../experiments/l13-formal-2026-12-17/evidence/verdicts.tsv), [rows_used15.txt](../archive/es7-2026-10-19/results/FORMAL20261122/n66-level15/lean/N66E15/data/rows_used15.txt). `e00f27110`, `5f76befe7`, `0d0242703`.

### 2026-12-24 · Linear-programming bound of 248

**Previous result.** The counting argument gave 287. **New result.** ES(8) ≤ 248 modulo 5,466 certified verdicts, the 5,185 of 287 and 281 new ones.

**Main idea.** Every point gets a word from its longest caps and cups. Deleting classes of edges leaves such a labelled system, so every proved capacity of a family of words gives many linear inequalities. A linear-programming certificate combines 4,539 inequalities on the words with the capacity 54 and the bound of five on the lock points and gives at most 246 points after root deletion.

**Status.** Lean-checked modulo certified verdicts, class B. On 25 December all 281 new proofs also passed a second checker proved sound in Lean. The paper does not contain this bound.

**Limitations.** The audit is still in progress; the [status page](../experiments/es8-248-lean-2026-12-24/STATUS.md) lists the open points. Nobody outside the project has reviewed it. The proof files are held by the author.

**Evidence and public commits.** [es8-248-lean-2026-12-24](../experiments/es8-248-lean-2026-12-24/README.md). `0f505e97d`.

### 2026-12-25 · Split classes of edges give 247

**Previous result.** The certificate for 248. **New result.** ES(8) ≤ 247 modulo 5,509 certified verdicts, the 5,466 of 248 and 43 new ones.

**Main idea.** A fact about the two ends of an edge says what the word of one end implies for the word of the other end, for some facts under a condition on the edge. One such fact is proved in Lean without a SAT verdict and 43 follow from small unsatisfiable formulas. They split the 345 classes of edges into 2,274, so a choice of classes deletes points more precisely. The words of the last two points are known and are used too. The certificate combines 4,349 inequalities on the words and gives at most 245 points after root deletion.

**Status.** Lean-checked modulo certified verdicts, class B. Both checkers accepted the 43 new proofs. The paper does not contain this bound.

**Limitations.** The audit is still in progress; the [status page](../experiments/es8-247-lean-2026-12-25/STATUS.md) lists the open points. Nobody outside the project has reviewed it. The proof files are held by the author.

**Evidence and public commits.** [es8-247-lean-2026-12-25](../experiments/es8-247-lean-2026-12-25/README.md). `0acd3f8de`; its pages were corrected in `9cce22681`.

### 2026-12-25 · Middle windows give 246

**Previous result.** The certificate for 247. **New result.** ES(8) ≤ 246 modulo 5,917 certified verdicts, the 5,509 of 247 and 408 new ones.

**Main idea.** A middle window is a family of 50 words. Each of six such windows holds at most 27 points if the labels of the edges obey a rule on slopes, and all systems in the count obey it. The bound of 27 follows from one Boolean formula, divided into 408 cases. The split classes and the words of the last two points are those of 247. A new certificate combines 3,510 inequalities on the words, 170 of them with one of the six windows, and gives at most 244 points after root deletion.

**Status.** Lean-checked modulo certified verdicts, class B. Both checkers accepted the 408 new proofs. The paper does not contain this bound.

**Limitations.** The audit is still in progress; the [status page](../experiments/es8-246-lean-2026-12-25/STATUS.md) lists the open points. Nobody outside the project has reviewed it. The proof files are held by the author.

**Evidence and public commits.** [es8-246-lean-2026-12-25](../experiments/es8-246-lean-2026-12-25/README.md). `b1d5fa114`.

## Chronological table

| Date | Milestone | Evidence |
| --- | --- | --- |
| 1935 | Classical upper bound | [RELATED_WORK_2026-10-14.md](../docs/RELATED_WORK_2026-10-14.md) |
| 1961 | Classical construction | [Number.lean](../ErdosSzekeres/LowerBound/Number.lean) |
| 1998 | Chung–Graham bound | [RELATED_WORK_2026-10-14.md](../docs/RELATED_WORK_2026-10-14.md) |
| 1998 | Kleitman–Pachter bound | [RELATED_WORK_2026-10-14.md](../docs/RELATED_WORK_2026-10-14.md) |
| 1998 | Tóth–Valtr bound | [RELATED_WORK_2026-10-14.md](../docs/RELATED_WORK_2026-10-14.md) |
| 2005 | Tóth–Valtr refinement | [RELATED_WORK_2026-10-14.md](../docs/RELATED_WORK_2026-10-14.md) |
| 2015 | Vlachos preprint | [RELATED_WORK_2026-10-14.md](../docs/RELATED_WORK_2026-10-14.md) |
| 2016 | Mojarrad–Vlachos bound | [RELATED_WORK_2026-10-14.md](../docs/RELATED_WORK_2026-10-14.md) |
| 2026-09-19 | Schroeder’s omission bound | [schroeder-2026-10-05.json](../experiments/schroeder-2026-10-05.json) |
| 2026-10-04 | Suk’s asymptotic theorem in Lean | [SUK.md](../docs/SUK.md) |
| 2026-10-04 | Planar forcing definitions in Lean | [Definitions.lean](../ErdosSzekeres/Definitions.lean) |
| 2026-10-05 | HMPT’s asymptotic theorem in Lean | [HMPT.md](../docs/HMPT.md) |
| 2026-10-05 | Mixed-cap counterexample | [MIXED_CAPS.md](../docs/MIXED_CAPS.md) |
| 2026-10-05 | First stronger omission trees | [RESEARCH.md](../docs/RESEARCH.md) |
| 2026-10-09 | Projective and omission geometry in Lean | [ProjectiveTransfer.lean](../ErdosSzekeres/Omission/ProjectiveTransfer.lean) |
| 2026-10-09 | Baek’s block capacity in Lean | [BaekGeometry.lean](../ErdosSzekeres/Omission/BaekGeometry.lean) |
| 2026-10-10 | First kernel-checked 317 bound | [omission-global-assembly-2026-10-10](../experiments/omission-global-assembly-2026-10-10/README.md) |
| 2026-10-10 | Bound of 316 | [omission-global-assembly-2026-10-10](../experiments/omission-global-assembly-2026-10-10/README.md) |
| 2026-10-10 | Bound of 315 | [omission-global-assembly-2026-10-10](../experiments/omission-global-assembly-2026-10-10/README.md) |
| 2026-10-10 | Bound of 314 | [omission-global-assembly-2026-10-10](../experiments/omission-global-assembly-2026-10-10/README.md) |
| 2026-10-10 | Finite HMPT improvements and endpoint barrier | [RESEARCH_2026-10-10.md](../docs/RESEARCH_2026-10-10.md) |
| 2026-10-11 | Lower bound in the maintained library | [Number.lean](../ErdosSzekeres/LowerBound/Number.lean) |
| 2026-10-12 | Bound of 313 | [omission-final313-2026-10-11](../experiments/omission-final313-2026-10-11/README.md) |
| 2026-10-14 | Bound of 312 | [omission-final312-2026-10-13](../experiments/omission-final312-2026-10-13/README.md) |
| 2026-10-19 | Bound of 311 | [omission-final311-2026-10-14](../experiments/omission-final311-2026-10-14/README.md) |
| 2026-11-01 | Reflection-symmetric heptagon maximum | [mirror](../archive/es7-2026-10-19/results/SYMLEAN/mirror/README.md) |
| 2026-11-01 | Reflection-symmetric octagon maximum | [mirror](../archive/es7-2026-10-19/results/SYMLEAN/mirror/README.md) |
| 2026-11-02 | Omission catalogue slack audit | [ES8SLACK](../archive/es7-2026-10-19/results/ES8SLACK/README.md) |
| 2026-11-03 | Sevenfold octagon maximum | [C7UPPER](../archive/es7-2026-10-19/results/C7UPPER/README.md) |
| 2026-11-04 | Convex layers of rotationally symmetric sets | [LAYERLEAN](../archive/es7-2026-10-19/results/LAYERLEAN/README.md) |
| 2026-11-05 | Sixfold octagon maximum | [C6UPPER](../archive/es7-2026-10-19/results/C6UPPER/README.md) |
| 2026-11-06 | Compact replay of 311 | [omission-compact-checker-2026-11-05](../experiments/omission-compact-checker-2026-11-05/README.md) |
| 2026-11-10 | Unconditional bound of 310 | [omission-compact-checker-2026-11-05](../experiments/omission-compact-checker-2026-11-05/README.md) |
| 2026-11-12 | Seven explicit octagon-free constructions | [LEANLB20261111](../archive/es7-2026-10-19/results/LEANLB20261111/README.md) |
| 2026-11-13 | Cycle-row baseline for N(8;5,8) | [ETV5N20261113](../archive/es7-2026-10-19/results/ETV5N20261113/README.md) |
| 2026-11-13 | First certificate for N(8;5,8) ≤ 67 | [ETV5N20261113](../archive/es7-2026-10-19/results/ETV5N20261113/README.md) |
| 2026-11-13 | Fallback certificate for N(8;5,8) ≤ 66 | [ETV5N20261113](../archive/es7-2026-10-19/results/ETV5N20261113/README.md) |
| 2026-11-13 | Bound of 65 for N(8;5,8) | [ETV5N20261113](../archive/es7-2026-10-19/results/ETV5N20261113/README.md) |
| 2026-11-13 | First certified N(8;6,6) bound of 59 | [N66N20261113](../archive/es7-2026-10-19/results/N66N20261113/README.md) |
| 2026-11-13 | Bound of 58 for N(8;6,6) | [N66N20261113](../archive/es7-2026-10-19/results/N66N20261113/README.md) |
| 2026-11-13 | Bound of 57 for N(8;6,6) | [N66N20261113](../archive/es7-2026-10-19/results/N66N20261113/README.md) |
| 2026-11-13 | Bound of 56 for N(8;6,6) | [N66N20261113](../archive/es7-2026-10-19/results/N66N20261113/README.md) |
| 2026-11-13 | Bound of 309 | [ES309N20261113](../archive/es7-2026-10-19/results/ES309N20261113/README.md) |
| 2026-11-13 | Geometric level-set rows and residual slice inequality | [THEORY310N20261113](../archive/es7-2026-10-19/results/THEORY310N20261113/README.md) |
| 2026-11-14 | Bound of 308 | [budget34](../archive/es7-2026-10-19/results/LO33N20261113/budget34/README.md) |
| 2026-11-14 | Public repository snapshot | [DROPPED.tsv](../archive/DROPPED.tsv) |
| 2026-11-15 | Certified saturation of 28 named order types | [ABSAT8_INDEPENDENT.md](../archive/es7-2026-10-19/results/ROADMAP20261115/ABSAT8_INDEPENDENT.md) |
| 2026-11-18 | Bound of 55 for N(8;6,6) | [N66N20261113](../archive/es7-2026-10-19/results/N66N20261113/README.md) |
| 2026-11-18 | Bound of 307 | [ES307N20261118](../archive/es7-2026-10-19/results/ES307N20261118/README.md) |
| 2026-11-19 | Attempted residual route to 306 | [ES306N20261119](../archive/es7-2026-10-19/results/ES306N20261119/README.md) |
| 2026-11-19 | Bound of 305 | [ES305N20261119](../archive/es7-2026-10-19/results/ES305N20261119/README.md) |
| 2026-11-19 | Bound of 304 | [ES304N20261119](../archive/es7-2026-10-19/results/ES304N20261119/README.md) |
| 2026-11-20 | External sector and lock bound of 294 | [es8-287-lean-2026-12-21](../experiments/es8-287-lean-2026-12-21/README.md) |
| 2026-11-22 | Bound of 303 | [ES303N20261120](../archive/es7-2026-10-19/results/ES303N20261120/README.md) |
| 2026-11-22 | Bound of 54 for N(8;6,6) | [N66N20261113](../archive/es7-2026-10-19/results/N66N20261113/README.md) |
| 2026-11-24 | Bound of 302 | [ES302N20261124](../archive/es7-2026-10-19/results/ES302N20261124/README.md) |
| 2026-11-25 | Second checks for coupled row certificates | [LEANLRAT20261125](../archive/es7-2026-10-19/results/LEANLRAT20261125/README.md) |
| 2026-11-25 | Audit of November evidence and re-certifications | [REVIEW.md](../REVIEW.md) |
| 2026-11-26 | Residual and balanced tree replays for 302 | [fv302](../archive/es7-2026-10-19/results/FORMAL20261122/fv302/README.md) |
| 2026-11-26 | Combined formal endpoints for 302 and 304 | [combined evidence](../archive/es7-2026-10-19/results/FORMAL20261122/combined/REMAINS.md) |
| 2026-11-26 | Six explicit heptagon-free symmetry witnesses | [LEANLB7_20261126](../archive/es7-2026-10-19/results/LEANLB7_20261126/README.md) |
| 2026-11-30 | Second checker for the 105 level-15 cubes | [stream](../archive/es7-2026-10-19/results/LEANLRAT20261125/stream/README.md) |
| 2026-11-30 | Fourfold heptagon classification with one verdict | [FOURLEAN20261216](../archive/es7-2026-10-19/results/FOURLEAN20261216/README.md) |
| 2026-12-01 | Threefold heptagon maximum | [THMA20261201](../archive/es7-2026-10-19/results/THMA20261201/README.md) |
| 2026-12-01 | Half-turn heptagon maximum | [THMA20261201](../archive/es7-2026-10-19/results/THMA20261201/README.md) |
| 2026-12-01 | Fivefold heptagon maximum | [FIVELEAN20261201](../archive/es7-2026-10-19/results/FIVELEAN20261201/README.md) |
| 2026-12-01 | General symmetry theorem for heptagons | [THMA20261201](../archive/es7-2026-10-19/results/THMA20261201/README.md) |
| 2026-12-01 | General reflection reduction | [MIRRORGEN20261201](../archive/es7-2026-10-19/results/MIRRORGEN20261201/README.md) |
| 2026-12-01 | Point-relative splits in heptagon-free sets | [SPLITLEAN20261201](../archive/es7-2026-10-19/results/SPLITLEAN20261201/README.md) |
| 2026-12-01 | Centrally symmetric constructions | [CENTRALLEAN20261201](../archive/es7-2026-10-19/results/CENTRALLEAN20261201/README.md) |
| 2026-12-01 | Minimal threefold nonrealizable example | [MIN12LEAN20261201](../archive/es7-2026-10-19/results/MIN12LEAN20261201/README.md) |
| 2026-12-01 | Symmetric realizations at the classical lower size | [SYMSETSLEAN20261201](../archive/es7-2026-10-19/results/SYMSETSLEAN20261201/README.md) |
| 2026-12-01 | Fivefold hexagon-free order types | [SYMSETSLEAN20261201](../archive/es7-2026-10-19/results/SYMSETSLEAN20261201/README.md) |
| 2026-12-01 | Cardinality rule for maximal rotational symmetry | [SIZERULELEAN20261201](../archive/es7-2026-10-19/results/SIZERULELEAN20261201/README.md) |
| 2026-12-01 | Catalan family of rotational examples | [CATALANLEAN20261201](../archive/es7-2026-10-19/results/CATALANLEAN20261201/README.md) |
| 2026-12-01 | Chord orientation on nested regular layers | [CHORDLEAN20261201](../archive/es7-2026-10-19/results/CHORDLEAN20261201/README.md) |
| 2026-12-01 | Two-layer threshold with reduced offset | [TWOLAYERLEAN20261201](../archive/es7-2026-10-19/results/TWOLAYERLEAN20261201/README.md) |
| 2026-12-01 | Fourfold abstract model obstruction | [MODEL56LEAN20261201](../archive/es7-2026-10-19/results/MODEL56LEAN20261201/README.md) |
| 2026-12-01 | Rotated clusters at regular octagon vertices | [CLUSTER8LEAN20261201](../archive/es7-2026-10-19/results/CLUSTER8LEAN20261201/README.md) |
| 2026-12-01 | Threefold external-orbit capacity | `c33a39a36:archive/es7-2026-10-19/results/CAPCAPACITY20261201/README.md` |
| 2026-12-01 | Unconditional capacity of 64 for N(8;6,6) | `c33a39a36:archive/es7-2026-10-19/results/N66PARTIAL20261201/README.md` |
| 2026-12-01 | Native sixfold certificate replay | `c33a39a36:archive/es7-2026-10-19/results/SIXFOLDNATIVE20261201/README.md` |
| 2026-12-02 | Eightfold monotone-window obstruction | [OCT9LEAN20261201](../archive/es7-2026-10-19/results/OCT9LEAN20261201/README.md) |
| 2026-12-16 | Level-12 capacity for N(8;5,7) | [ES301N20261216](../archive/es7-2026-10-19/results/ES301N20261216/README.md) |
| 2026-12-16 | Geometric rows for the 301 residual proof | [ES301ROWS20261216](../archive/es7-2026-10-19/results/ES301ROWS20261216/README.md) |
| 2026-12-16 | Residual budget 36 and the 301 composition | [RES117LEAN20261216](../archive/es7-2026-10-19/results/RES117LEAN20261216/README.md) |
| 2026-12-16 | Residual budget 37 | [RES116LEAN20261216](../archive/es7-2026-10-19/results/RES116LEAN20261216/README.md) |
| 2026-12-16 | Logical bridge for a Lean-core LRAT acceptance | [E3LEAN20261216](../archive/es7-2026-10-19/results/E3LEAN20261216/README.md) |
| 2026-12-16 | Fourfold heptagon maximum without SAT | [FOURLEAN20261216](../archive/es7-2026-10-19/results/FOURLEAN20261216/README.md) |
| 2026-12-16 | Combined heptagon symmetry maxima | [FOURLEAN20261216](../archive/es7-2026-10-19/results/FOURLEAN20261216/README.md) |
| 2026-12-17 | Level-13 capacity for N(8;5,7) | [l13-formal-2026-12-17](../experiments/l13-formal-2026-12-17/README.md) |
| 2026-12-17 | Ferrers word deletion and the short residual proof | [l13-formal-2026-12-17](../experiments/l13-formal-2026-12-17/README.md) |
| 2026-12-17 | Bound of 300 | [l13-formal-2026-12-17](../experiments/l13-formal-2026-12-17/README.md) |
| 2026-12-17 | Crossed residual word proof and equality witness | [l13-formal-2026-12-17](../experiments/l13-formal-2026-12-17/README.md) |
| 2026-12-21 | Deletion from the 54 capacity | [es8-287-lean-2026-12-21](../experiments/es8-287-lean-2026-12-21/README.md) |
| 2026-12-21 | Deletion from the 42 capacity | [es8-287-lean-2026-12-21](../experiments/es8-287-lean-2026-12-21/README.md) |
| 2026-12-21 | Zero-SAT counting variant at 326 | [es8-287-lean-2026-12-21](../experiments/es8-287-lean-2026-12-21/README.md) |
| 2026-12-21 | One-capacity counting variant at 289 | [es8-287-lean-2026-12-21](../experiments/es8-287-lean-2026-12-21/README.md) |
| 2026-12-21 | Sector counting variant at 288 | [es8-287-lean-2026-12-21](../experiments/es8-287-lean-2026-12-21/README.md) |
| 2026-12-21 | Two-direction lock bound of 287 | [es8-287-lean-2026-12-21](../experiments/es8-287-lean-2026-12-21/README.md) |
| 2026-12-23 | Public release and input-file repair | [es8-287-lean-2026-12-21](../experiments/es8-287-lean-2026-12-21/README.md) |
| 2026-12-24 | Linear-programming bound of 248 | [es8-248-lean-2026-12-24](../experiments/es8-248-lean-2026-12-24/README.md) |
| 2026-12-25 | Split classes of edges give 247 | [es8-247-lean-2026-12-25](../experiments/es8-247-lean-2026-12-25/README.md) |
| 2026-12-25 | Middle windows give 246 | [es8-246-lean-2026-12-25](../experiments/es8-246-lean-2026-12-25/README.md) |

## Logical dependencies of the final theorems

Chronology is not dependency. The dates above do not encode any arrows between the final theorems. [Final310Compact.lean](../experiments/omission-compact-checker-2026-11-05/assembly/Final310Compact.lean), [Number.lean](../experiments/l13-formal-2026-12-17/L13/Number.lean), [Verdicts287.lean](../experiments/es8-287-lean-2026-12-21/ES8H3/Verdicts287.lean).

```mermaid
flowchart TD
    Geo["Projective root deletion"] --> Omit["Minimum-slope population split"]
    Omit --> Balanced310["Balanced 187 from budget 64"]
    BC["3,131 balanced rows"] --> Balanced310
    Omit --> Residual310["Residual 121 from budget 32"]
    RC["2,650 residual rows"] --> Residual310
    Baek["Baek capacity 22"] -->|48 block rows| Residual310
    Balanced310 --> End310["ES(8) ≤ 310 · no SAT inputs"]
    Residual310 --> End310
    N66["105 cube leaves + 629 rows"] --> U["N(8;6,6) ≤ 54"]
    N857["416 cubes + 4,035 rows"] --> C["N(8;5,7) ≤ 42"]
    Omit --> Bal300["Balanced 182 from budget 69"]
    BC -->|plus two distinguished rows| Bal300
    U --> Bal300
    C --> Res300["Word deletion and Baek 22 give residual 116"]
    Baek --> Res300
    Omit --> Res300
    Bal300 --> End300["ES(8) ≤ 300 · 5,185 verdicts"]
    Res300 --> End300
    C --> T["Deletion gives N(8;6,7) ≤ 94"]
    U --> Count["Sector budget, exchange and reflected lock packing"]
    T --> Count
    Part["Minimum-slope partition inside exchange"] --> Count
    Count --> Asym["At most 285 after root deletion"]
    Asym --> End287["ES(8) ≤ 287 · same 5,185 verdicts"]
    Geo --> End287
```

The minimum-slope partition supplies the population split for the omission proofs. Its use in the 287 proof is local to exchange. The proof of 287 has no balanced or residual search tree and no Baek requirement. [Partition.lean](../ErdosSzekeres/Omission/Partition.lean), [BalancedException.lean](../experiments/es8-287-lean-2026-12-21/ES8H3/BalancedException.lean), [Verdicts287.lean](../experiments/es8-287-lean-2026-12-21/ES8H3/Verdicts287.lean).
