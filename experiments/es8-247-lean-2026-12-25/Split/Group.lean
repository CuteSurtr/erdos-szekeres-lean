import Split.Sound

/-!
# Faster checks of the tables of masks

The entries of one parent stand in a row and have the same conditions on heights and kinds, so a mask is checked once per parent.
The masks of the tags are checked along the trees; a subtree whose bits are all set needs one step.
-/

open ErdosSzekeres ErdosSzekeres.Omission ES301Rows ES8H3 TwoCase.Typed

namespace TwoCase.Split

/-- `covers` for a list in which every entry stands `c` times in a row. -/
def coversG {α : Type} (a : α → Bool) : List (α × ℕ) → ℕ → Bool
  | [], _ => true
  | x :: l, M => (!a x.1 || Nat.beq (Nat.mod M (Nat.pow 2 x.2)) (Nat.sub (Nat.pow 2 x.2) 1)) && coversG a l (Nat.div M (Nat.pow 2 x.2))

theorem coversG_spec {α : Type} {a : α → Bool} {l : List (α × ℕ)} {M : ℕ} (h : coversG a l M = true) {n : ℕ} {x : α}
    (hx : (l.flatMap fun x => List.replicate x.2 x.1)[n]? = some x) (ha : a x = true) : M.testBit n = true := by
  induction l generalizing M n with
  | nil => simp at hx
  | cons z l ih =>
    simp only [coversG, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true', Nat.beq_eq] at h
    rw [List.flatMap_cons, List.getElem?_append, List.length_replicate] at hx
    by_cases hn : n < z.2
    · rw [if_pos hn] at hx
      rw [List.getElem?_replicate, if_pos hn, Option.some.injEq] at hx
      subst hx
      have h1 : M % 2 ^ z.2 = 2 ^ z.2 - 1 := h.1.resolve_left (by simp [ha])
      have := Nat.testBit_mod_two_pow M z.2 n
      rw [h1, Nat.testBit_two_pow_sub_one] at this
      simpa [hn] using this.symm
    · rw [if_neg hn] at hx
      have := ih h.2 hx
      change (M / 2 ^ z.2).testBit (n - z.2) = true at this
      rw [Nat.testBit_div_two_pow] at this
      rwa [show n - z.2 + z.2 = n by omega] at this

theorem covers_of {α : Type} {a : α → Bool} {l : List α} {M : ℕ} (h : ∀ (n : ℕ) (x : α), l[n]? = some x → a x = true → M.testBit n = true) :
    covers a l M = true := by
  induction l generalizing M with
  | nil => rfl
  | cons z l ih =>
    simp only [covers, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true', Nat.beq_eq]
    refine ⟨?_, ih fun n x hx ha => ?_⟩
    · cases hz : a z
      · exact .inl rfl
      · have := h 0 z rfl hz
        rw [Nat.testBit_zero, decide_eq_true_eq] at this
        exact .inr this
    · have := h (n + 1) x (by simpa using hx) ha
      rwa [Nat.testBit_succ] at this

theorem covers_of_G {α : Type} {a : α → Bool} {l : List α} {p : List (α × ℕ)} {M : ℕ} (e : l = p.flatMap fun x => List.replicate x.2 x.1)
    (h : coversG a p M = true) : covers a l M = true :=
  covers_of fun _ _ hx ha => coversG_spec h (e ▸ hx) ha

def Sp.size : Sp → ℕ
  | .leaf => 1
  | .split _ a b => Nat.add a.size b.size

theorem Sp.size_eq (s : Sp) : s.tags.length = s.size := by
  induction s with
  | leaf => rfl
  | split g a b iha ihb => simp only [Sp.tags, List.length_append, List.length_map, iha, ihb]; rfl

/-- The half classes of the parents with the numbers of their entries. -/
def Stat.grp (E : Stat) (f g : Wide.Cls → HC × Wide.Cls) : List ((HC × Wide.Cls) × ℕ) :=
  (Wide.cl.zip E.T).map (fun x => (f x.1, x.2.size)) ++ (Wide.cl.zip E.T).map fun x => (g x.1, x.2.size)

theorem Stat.grp_eq (E : Stat) (f g : Wide.Cls → HC × Wide.Cls) :
    E.EL.map (fun e => f e.1) ++ E.EL.map (fun e => g e.1) = (E.grp f g).flatMap fun x => List.replicate x.2 x.1 := by
  have h (f : Wide.Cls → HC × Wide.Cls) : E.EL.map (fun e => f e.1) = (Wide.cl.zip E.T).flatMap fun x => List.replicate x.2.size (f x.1) := by
    simp only [Stat.EL, ents, List.map_flatMap, List.map_map]
    refine List.flatMap_congr fun x _ => ?_
    rw [← Sp.size_eq, ← List.map_const]
    rfl
  rw [h, h, Stat.grp, List.flatMap_append, List.flatMap_map, List.flatMap_map]

def tableG {α : Type} (a : ℕ → ℕ → α → Bool) (p : List (α × ℕ)) (T : List (List ℕ)) : Bool :=
  (List.range 5).all fun i => (List.range 7).all fun h => coversG (a i h) p (ent T i h)

theorem Stat.table (E : Stat) {a : ℕ → ℕ → HC × Wide.Cls → Bool} (f g : Wide.Cls → HC × Wide.Cls) {T : List (List ℕ)}
    (h : tableG a (E.grp f g) T = true) : tableOK a (E.EL.map (fun e => f e.1) ++ E.EL.map fun e => g e.1) T = true := by
  simp only [tableG, tableOK, List.all_eq_true] at h ⊢
  exact fun i hi j hj => covers_of_G (E.grp_eq f g) (h i hi j hj)

def kindsG (p : List ((HC × Wide.Cls) × ℕ)) (T : List ℕ) : Bool :=
  coversG (Wide.atomK .o) p (kmask T .o) && (coversG (Wide.atomK .K) p (kmask T .K) && (coversG (Wide.atomK .V) p (kmask T .V) &&
    coversG (Wide.atomK .L) p (kmask T .L)))

theorem Stat.kinds (E : Stat) (f g : Wide.Cls → HC × Wide.Cls) {T : List ℕ} (h : kindsG (E.grp f g) T = true) :
    Wide.kindsOK (E.EL.map (fun e => f e.1) ++ E.EL.map fun e => g e.1) T = true := by
  simp only [kindsG, Wide.kindsOK, Bool.and_eq_true] at h ⊢
  exact ⟨covers_of_G (E.grp_eq f g) h.1, covers_of_G (E.grp_eq f g) h.2.1, covers_of_G (E.grp_eq f g) h.2.2.1, covers_of_G (E.grp_eq f g) h.2.2.2⟩

/-! ### Masks of the tags -/

/-- `M` contains all leaves whose tags all satisfy `p`. -/
def Sp.cov (p : ℕ × Bool → Bool) : Sp → ℕ → Bool
  | .leaf, M => Nat.beq (Nat.mod M 2) 1
  | .split g a b, M => Nat.beq (Nat.mod M (Nat.pow 2 (Nat.add a.size b.size))) (Nat.sub (Nat.pow 2 (Nat.add a.size b.size)) 1) ||
      ((!p (g, false) || a.cov p M) && (!p (g, true) || b.cov p (Nat.div M (Nat.pow 2 a.size))))

theorem Sp.cov_spec {p : ℕ × Bool → Bool} {s : Sp} {M : ℕ} (h : s.cov p M = true) {n : ℕ} {l : Tags} (hl : s.tags[n]? = some l)
    (hp : l.all p = true) : M.testBit n = true := by
  induction s generalizing M n l with
  | leaf =>
    simp only [Sp.cov, Nat.beq_eq] at h
    have h : M % 2 = 1 := h
    cases n with
    | zero => simp [Nat.testBit_zero, h]
    | succ n => simp [Sp.tags] at hl
  | split g a b iha ihb =>
    simp only [Sp.cov, Bool.or_eq_true, Bool.and_eq_true, Bool.not_eq_true', Nat.beq_eq] at h
    rcases h with h | ⟨h1, h2⟩
    · have hn := (List.getElem?_eq_some_iff.mp hl).1
      rw [Sp.size_eq] at hn
      have hn : n < a.size + b.size := hn
      have h : M % 2 ^ (a.size + b.size) = 2 ^ (a.size + b.size) - 1 := h
      have := Nat.testBit_mod_two_pow M (a.size + b.size) n
      rw [h, Nat.testBit_two_pow_sub_one] at this
      simpa [hn] using this.symm
    · rw [Sp.tags, List.getElem?_append, List.length_map, Sp.size_eq] at hl
      by_cases hn : n < a.size
      · rw [if_pos hn, List.getElem?_map, Option.map_eq_some_iff] at hl
        obtain ⟨t, ht, rfl⟩ := hl
        rw [List.all_cons, Bool.and_eq_true] at hp
        exact iha (h1.resolve_left (by simp [hp.1])) ht hp.2
      · rw [if_neg hn, List.getElem?_map, Option.map_eq_some_iff] at hl
        obtain ⟨t, ht, rfl⟩ := hl
        rw [List.all_cons, Bool.and_eq_true] at hp
        have := ihb (h2.resolve_left (by simp [hp.1])) ht hp.2
        change (M / 2 ^ a.size).testBit (n - a.size) = true at this
        rw [Nat.testBit_div_two_pow] at this
        rwa [show n - a.size + a.size = n by omega] at this

def covT (p : ℕ × Bool → Bool) : List (Wide.Cls × Sp) → ℕ → Bool
  | [], _ => true
  | x :: l, M => x.2.cov p M && covT p l (Nat.div M (Nat.pow 2 x.2.size))

theorem covT_spec {p : ℕ × Bool → Bool} {L : List (Wide.Cls × Sp)} {M : ℕ} (h : covT p L M = true) {n : ℕ} {l : Tags}
    (hl : (L.flatMap fun x => x.2.tags)[n]? = some l) (hp : l.all p = true) : M.testBit n = true := by
  induction L generalizing M n with
  | nil => simp at hl
  | cons z L ih =>
    simp only [covT, Bool.and_eq_true] at h
    rw [List.flatMap_cons, List.getElem?_append, Sp.size_eq] at hl
    by_cases hn : n < z.2.size
    · rw [if_pos hn] at hl
      exact Sp.cov_spec h.1 hl hp
    · rw [if_neg hn] at hl
      have := ih h.2 hl
      change (M / 2 ^ z.2.size).testBit (n - z.2.size) = true at this
      rw [Nat.testBit_div_two_pow] at this
      rwa [show n - z.2.size + z.2.size = n by omega] at this

/-- The same for both halves of the half classes. -/
def Stat.covH (E : Stat) (p : Bool → ℕ × Bool → Bool) (M : ℕ) : Bool :=
  covT (p true) (Wide.cl.zip E.T) M && covT (p false) (Wide.cl.zip E.T) (Nat.div M (Nat.pow 2 E.N))

theorem Stat.covH_spec {E : Stat} (hN : E.EL.length = E.N) {p : Bool → ℕ × Bool → Bool} {M : ℕ} (h : E.covH p M = true) :
    covers (fun x : Bool × Tags => x.2.all (p x.1)) E.HT M = true := by
  refine covers_of fun n x hx hp => ?_
  simp only [Stat.covH, Bool.and_eq_true] at h
  have e : (Wide.cl.zip E.T).flatMap (fun x => x.2.tags) = E.EL.map fun e => e.2 := by
    simp only [Stat.EL, ents, List.map_flatMap, List.map_map]
    exact List.flatMap_congr fun x _ => (List.map_id _).symm
  rw [Stat.HT, List.getElem?_append, List.length_map, hN] at hx
  by_cases hn : n < E.N
  · rw [if_pos hn, List.getElem?_map, Option.map_eq_some_iff] at hx
    obtain ⟨t, ht, rfl⟩ := hx
    exact covT_spec h.1 (by rw [e, List.getElem?_map, ht]; rfl) hp
  · rw [if_neg hn, List.getElem?_map, Option.map_eq_some_iff] at hx
    obtain ⟨t, ht, rfl⟩ := hx
    have := covT_spec h.2 (by rw [e, List.getElem?_map, ht]; rfl) hp
    change (M / 2 ^ E.N).testBit (n - E.N) = true at this
    rw [Nat.testBit_div_two_pow] at this
    rwa [show n - E.N + E.N = n by omega] at this

def Stat.zG (E : Stat) (g : ℕ) : Bool :=
  E.covH (fun s y => !(Nat.beq y.1 g && ((E.Fs.getD g triv).fst == s)) || y.2 == true) (E.Z.getD g (0, 0, 0)).1 &&
    (E.covH (fun s y => !(Nat.beq y.1 g && ((E.Fs.getD g triv).fst == s)) || y.2 == false) (E.Z.getD g (0, 0, 0)).2.1 &&
      E.covH (fun s y => !(Nat.beq y.1 g && !((E.Fs.getD g triv).fst == s)) || !y.2) (E.Z.getD g (0, 0, 0)).2.2)

theorem Stat.ztab (E : Stat) (hN : E.EL.length = E.N) (h : (List.range E.Fs.length).all E.zG = true) :
    (List.range E.Fs.length).all (zok E.Fs E.Z E.HT) = true := by
  rw [List.all_eq_true] at h ⊢
  intro g hg
  have := h g hg
  simp only [Stat.zG, zok, Bool.and_eq_true] at this ⊢
  exact ⟨Stat.covH_spec hN this.1, Stat.covH_spec hN this.2.1, Stat.covH_spec hN this.2.2⟩

end TwoCase.Split

#print axioms TwoCase.Split.Stat.table
#print axioms TwoCase.Split.Stat.kinds
#print axioms TwoCase.Split.Stat.ztab
