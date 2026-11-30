import ErdosSzekeres.OmissionPacking

/-! A compact, read-only arithmetic checker for weighted omission trees.
The sign of a leaf is decided by exact natural-number arithmetic on packed
column loads. Its soundness applies to an arbitrary table of proved rows. -/

namespace ErdosSzekeres.OmissionReplay

open OmissionCertificates
open scoped BigOperators

/-- Assignments that satisfy the catalog, hole budget and two partial assignments. -/
def Excluded {n m : Nat} (support : Fin m → Finset (Fin n)) (demand : Fin m → Nat)
    (budget : Nat) (missing occupied : Finset (Fin n)) : Prop :=
  ¬ ∃ holes : Fin n → Nat, (∀ i, holes i ≤ 1) ∧
    (∀ r, demand r ≤ ∑ i ∈ support r, holes i) ∧ (∑ i, holes i) ≤ budget ∧
    (∀ i ∈ missing, holes i = 1) ∧ (∀ i ∈ occupied, holes i = 0)

def maskSet (n mask : Nat) : Finset (Fin n) :=
  Finset.univ.filter fun i => mask.testBit i.val

def setBit (mask i : Nat) := mask ||| 2 ^ i

@[simp] theorem maskSet_setBit {n : Nat} (mask : Nat) (i : Fin n) :
    maskSet n (setBit mask i.val) = insert i (maskSet n mask) := by
  ext j
  simp only [maskSet, setBit, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert,
    Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq, Fin.ext_iff]
  tauto

private theorem unpack_digit {n base : Nat} (coeff : Fin n → Nat)
    (hb : 0 < base) (bounded : ∀ i, coeff i < base) (i : Fin n) :
    pack base coeff / base ^ i.val % base = coeff i := by
  induction n with
  | zero => exact Fin.elim0 i
  | succ n ih =>
    refine Fin.cases ?_ (fun j => ?_) i
    · simp [pack_succ, Nat.add_mod, Nat.mod_eq_of_lt (bounded 0)]
    · rw [pack_succ, Fin.val_succ, pow_succ', ← Nat.div_div_eq_div_mul,
          Nat.add_mul_div_left _ _ hb, Nat.div_eq_of_lt (bounded 0), Nat.zero_add]
      exact ih _ (fun k => bounded k.succ) j

def column (bits packed i : Nat) : Nat := (packed >>> (bits * i)) % (2 ^ bits)

private theorem column_packed {n bits : Nat} (f : Fin n → Nat) (h : ∀ i, f i < 2 ^ bits)
    (i : Fin n) : column bits (pack (2 ^ bits) f) i = f i := by
  simpa only [column, Nat.shiftRight_eq_div_pow, ← Nat.pow_mul] using
    unpack_digit f (Nat.two_pow_pos _) h i

private theorem packed_columns {n m bits : Nat} (support : Fin m → Finset (Fin n))
    (code : Fin m → Nat) (entries : List (Fin m × Nat))
    (hcode : ∀ r, code r = rowCode (2 ^ bits) (support r))
    (hweight : sparseSum (fun _ => 1) entries < 2 ^ bits) :
    (fun i : Fin n => column bits (sparseSum code entries) i) =
      load (fun j : Fin entries.length => support (entries.get j).1) (fun j => (entries.get j).2) := by
  let loads := load (fun j : Fin entries.length => support (entries.get j).1) (fun j => (entries.get j).2)
  have hpack : sparseSum code entries = pack (2 ^ bits) loads := by
    rw [sparseSum_eq_sum, pack_load]; simp only [hcode]
  have bound : ∀ i, loads i < 2 ^ bits := by
    intro i
    apply lt_of_le_of_lt _ hweight
    rw [sparseSum_eq_sum]
    dsimp [loads,load]
    apply Finset.sum_le_sum
    intro j _
    split_ifs <;> simp
  funext i
  rw [hpack]
  exact column_packed loads bound i

def leaf {n m : Nat} (bits : Nat) (code demand : Fin m → Nat)
    (budget missing occupied capacity : Nat) (entries : List (Fin m × Nat)) : Bool :=
  let packed := sparseSum code entries
  let amount := fun i : Fin n => column bits packed i
  let cost := ∑ i : Fin n,
    if missing.testBit i.val then amount i else if occupied.testBit i.val then 0 else amount i - capacity
  decide (sparseSum (fun _ => 1) entries < 2 ^ bits ∧
    capacity * (budget - (maskSet n missing).card) + cost < sparseSum demand entries)

theorem leaf_sound {n m : Nat} (bits : Nat) (support : Fin m → Finset (Fin n))
    (code demand : Fin m → Nat) (budget missing occupied capacity : Nat) (entries : List (Fin m × Nat))
    (hcode : ∀ r, code r = rowCode (2 ^ bits) (support r))
    (h : leaf (n := n) bits code demand budget missing occupied capacity entries = true) :
    Excluded support demand budget (maskSet n missing) (maskSet n occupied) := by
  simp only [leaf, decide_eq_true_eq] at h
  let A := fun i : Fin n => column bits (sparseSum code entries) i
  apply sparse_conditioned_excludes support demand entries A _ _ _ _ (packed_columns support code entries hcode h.1)
  have cost :
      (∑ i : Fin n, if missing.testBit i.val then A i else if occupied.testBit i.val then 0 else A i - capacity) =
      (∑ i : Fin n, if i ∈ maskSet n missing ∪ maskSet n occupied then 0 else A i - capacity) +
        ∑ i ∈ maskSet n missing, A i := by
    simp only [maskSet, Finset.sum_filter, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    by_cases hm : missing.testBit i.val = true <;> by_cases ho : occupied.testBit i.val = true <;> simp [hm,ho]
  have hh := h.2
  change capacity * (budget - (maskSet n missing).card) +
    (∑ i : Fin n, if missing.testBit i.val then A i else if occupied.testBit i.val then 0 else A i - capacity) < _ at hh
  rw [cost, ← Nat.add_assoc] at hh
  exact hh

/-- Sixty-four 48-bit cells are packed into each arbitrary-precision natural.
A parser can only accept when its own comparisons and bounds checks succeed. -/
structure Tape where
  words : Nat
  chunks : Array Nat
  deriving Inhabited

def Tape.get (t : Tape) (j : Nat) : Nat :=
  (t.chunks[j / 64]! >>> (48 * (j % 64))) % (2 ^ 48)

def Tape.entries (t : Tape) (m offset count : Nat) : List (Fin m × Nat) :=
  (List.range count).filterMap fun j =>
    let x := t.get (offset+j)
    let r := x % 4096
    if h : r < m then some (⟨r,h⟩,x / 4096) else none

/-- The recursion budget bounds branch depth. A successful return gives the
first unused word so the second child starts exactly after the first. -/
def run {n m : Nat} (t : Tape) (bits : Nat) (code demand : Fin m → Nat) (budget : Nat) :
    Nat → Nat → Nat → Nat → Option Nat
  | 0, _, _, _ => none
  | depth+1, pos, missing, occupied =>
    if pos < t.words then
      let tag := t.get pos
      if tag % 2 = 1 then
        let v := tag / 2
        if v < n then
          match run (n := n) t bits code demand budget depth (pos+1) missing (setBit occupied v) with
          | none => none
          | some middle => run (n := n) t bits code demand budget depth middle (setBit missing v) occupied
        else none
      else
        let count := t.get (pos+1)
        let endPos := pos+2+count
        if endPos ≤ t.words ∧ leaf (n := n) bits code demand budget missing occupied (tag/2)
              (t.entries m (pos+2) count) = true then some endPos
        else none
    else none

theorem run_sound {n m : Nat} (t : Tape) (bits : Nat) (support : Fin m → Finset (Fin n))
    (code demand : Fin m → Nat) (budget : Nat) (hc : ∀ r, code r = rowCode (2 ^ bits) (support r))
    (depth pos missing occupied after : Nat)
    (h : run (n := n) t bits code demand budget depth pos missing occupied = some after) :
    Excluded support demand budget (maskSet n missing) (maskSet n occupied) := by
  induction depth generalizing pos missing occupied after with
  | zero => simp [run] at h
  | succ depth ih =>
    by_cases inbounds : pos < t.words
    · by_cases branch : t.get pos % 2 = 1
      · by_cases hv : t.get pos / 2 < n
        · let v : Fin n := ⟨t.get pos / 2, hv⟩
          cases hzero : run (n := n) t bits code demand budget depth (pos+1) missing
              (setBit occupied (t.get pos / 2)) with
          | none => simp [run, inbounds, branch, hv, hzero] at h
          | some middle =>
            simp only [run, if_pos inbounds, if_pos branch, if_pos hv, hzero] at h
            apply split_excludes support demand budget _ _ v
            · rw [← maskSet_setBit]
              exact ih _ _ _ _ hzero
            · rw [← maskSet_setBit]
              exact ih _ _ _ _ h
        · simp [run, inbounds, branch, hv] at h
      · simp only [run, if_pos inbounds, if_neg branch] at h
        split at h
        · rename_i passed
          exact leaf_sound bits support code demand budget _ _ _ _ hc passed.2
        · contradiction
    · simp [run, inbounds] at h


theorem combine {n m : Nat} (support : Fin m → Finset (Fin n)) (demand : Fin m → Nat)
    (budget missing occupied : Nat) (v : Fin n)
    (hz : Excluded support demand budget (maskSet n missing) (maskSet n (setBit occupied v)))
    (hm : Excluded support demand budget (maskSet n (setBit missing v)) (maskSet n occupied)) :
    Excluded support demand budget (maskSet n missing) (maskSet n occupied) := by
  apply split_excludes support demand budget _ _ v
  · simpa only [maskSet_setBit] using hz
  · simpa only [maskSet_setBit] using hm

@[simp] theorem maskSet_zero (n : Nat) : maskSet n 0 = ∅ := by
  ext i
  simp [maskSet]

@[simp] theorem maskSet_one (n : Nat) [NeZero n] : maskSet n 1 = {0} := by
  have e := maskSet_setBit 0 (0 : Fin n)
  simpa [setBit] using e

end ErdosSzekeres.OmissionReplay
