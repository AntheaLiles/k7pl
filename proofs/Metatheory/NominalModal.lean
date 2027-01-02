-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Init

/-!
# Nominal Hennessy–Milner logic

Parrow, Borgström, Eriksson, Gutkovas and Weber, CONCUR 2015, §3,
Definitions 1–5, Theorems 6 and 9 and Lemma 8, pp. 201–203.
https://doi.org/10.4230/LIPIcs.CONCUR.2015.198 (parrowModalNominal2015).

Conditional on the nominal operations below. We use representatives fresh for
a pair of states in the induction. In the converse only the responding state
has a freshness premise. Residual conversion is needed on the other side.
-/

namespace K7PL.Proofs.Metatheory.NominalModal

/-- A cardinal bound represented by an injection into the index type. -/
def Bounded (I K : Type) := ∃ e : I → K, ∀ i j, e i = e j → i = j

structure Frame where
  S : Type
  A : Type
  Test : Type
  N : Type
  G : Type
  K : Type
  F : Type 1
  states : Bounded S K
  permutations : Bounded G K
  one : G
  mul : G → G → G
  name : G → N → N
  state : G → S → S
  act : G → F → F
  support : S → List N
  bound : A → List N
  step : S → A → S → Prop
  test : S → Test → Prop
  sat : S → F → Prop
  atom : Test → F
  neg : F → F
  dia : A → F → F

namespace Frame
variable (M : Frame)

def Fix (p : M.S) (g : M.G) := ∀ n ∈ M.support p, M.name g n = n
def Fresh (a : M.A) (q : M.S) := ∀ n ∈ M.bound a, n ∉ M.support q
def Supported (p : M.S) (f : M.F) := ∀ g, M.Fix p g → M.act g f = f

/-- Closure of the set of conjuncts under every permutation fixing supp(p).
The index may change. In a group the reverse inclusion uses the inverse. -/
def Stable {I : Type} (p : M.S) (f : I → M.F) :=
  ∀ g, M.Fix p g → ∀ i, ∃ j, M.act g (f i) = f j

def Agree (p q : M.S) := ∀ f, M.sat p f ↔ M.sat q f

structure Bisim (R : M.S → M.S → Prop) : Prop where
  sym : ∀ {p q}, R p q → R q p
  static : ∀ {p q}, R p q → ∀ t, M.test p t → M.test q t
  sim : ∀ {p q}, R p q → ∀ a, M.Fresh a q →
    ∀ u, M.step p a u → ∃ v, M.step q a v ∧ R u v

def Similar (p q : M.S) := ∃ R, M.Bisim R ∧ R p q

/-- The nominal infrastructure used by the argument, stated independently
of logical equivalence and bisimulation. The last two fields expose the
alpha-conversion obligations for formulas and residuals separately. -/
structure Laws : Prop where
  idName : ∀ n, M.name M.one n = n
  idAct : ∀ f, M.act M.one f = f
  mulName : ∀ g h n, M.name (M.mul g h) n = M.name g (M.name h n)
  mulAct : ∀ g h f, M.act (M.mul g h) f = M.act g (M.act h f)
  fixed : ∀ p g, M.Fix p g → M.state g p = p
  equivariant : ∀ g p f, M.sat p f ↔ M.sat (M.state g p) (M.act g f)
  atomSat : ∀ p t, M.sat p (M.atom t) ↔ M.test p t
  negSat : ∀ p f, M.sat p (M.neg f) ↔ ¬ M.sat p f
  diaSat : ∀ p a f, M.Fresh a p →
    (M.sat p (M.dia a f) ↔ ∃ u, M.step p a u ∧ M.sat u f)
  meet : ∀ {I : Type}, Bounded I M.K → ∀ p (f : I → M.F), M.Stable p f →
    ∃ b, M.Supported p b ∧ ∀ q, M.sat q b ↔ ∀ i, M.sat q (f i)
  reopen : ∀ p q a f, ∃ g b, M.Fresh b p ∧ M.Fresh b q ∧
    M.dia a f = M.dia b (M.act g f)
  convert : ∀ p a u f, M.step p a u → ∃ g b, M.Fresh b p ∧
    M.step p b (M.state g u) ∧ M.dia a f = M.dia b (M.act g f)

/-- Structural induction over alpha classes. Every renamed body is smaller
than the diamond. The conjunction case only needs its satisfaction equation. -/
inductive Generated : M.F → Prop
  | atom (t) : Generated (M.atom t)
  | neg (f) : Generated f → Generated (M.neg f)
  | dia (a f) : (∀ g, Generated (M.act g f)) → Generated (M.dia a f)
  | conj {I : Type} (f : I → M.F) (b) :
      (∀ p, M.sat p b ↔ ∀ i, M.sat p (f i)) → (∀ i, Generated (f i)) → Generated b

variable {M} (L : M.Laws)
include L

/-- Theorem 6. The same fresh representative works in both directions. -/
theorem sound (generated : ∀ f, M.Generated f) {p q} (h : M.Similar p q) :
    M.Agree p q := by
  obtain ⟨R, r, hpq⟩ := h
  intro f
  have gen := generated f
  induction gen generalizing p q with
  | atom t =>
    rw [L.atomSat, L.atomSat]
    exact ⟨r.static hpq t, r.static (r.sym hpq) t⟩
  | neg f _ ih =>
    exact (L.negSat p f).trans ((not_congr (ih hpq)).trans (L.negSat q f).symm)
  | conj f b spec _ ih =>
    rw [spec, spec]
    exact ⟨fun h i => (ih i hpq).mp (h i), fun h i => (ih i hpq).mpr (h i)⟩
  | dia a f _ ih =>
    obtain ⟨g,b,bp,bq,e⟩ := L.reopen p q a f
    rw [e, L.diaSat _ _ _ bp, L.diaSat _ _ _ bq]
    constructor
    · rintro ⟨u,hu,fu⟩
      obtain ⟨v,hv,uv⟩ := r.sim hpq b bq u hu
      exact ⟨v,hv,(ih g uv).mp fu⟩
    · rintro ⟨v,hv,fv⟩
      obtain ⟨u,hu,vu⟩ := r.sim (r.sym hpq) b bp v hv
      exact ⟨u,hu,(ih g vu).mp fv⟩

omit L in
private theorem restrictIndex {I K : Type} (h : Bounded I K) (P : I → Prop) :
    Bounded (Subtype P) K := by
  obtain ⟨e,he⟩ := h
  exact ⟨fun i => e i.val, fun i j eq => Subtype.ext (he _ _ eq)⟩

private theorem orient {p q} (h : ¬ M.Agree p q) :
    ∃ f, M.sat p f ∧ ¬ M.sat q f := by
  apply Classical.byContradiction
  intro no
  apply h
  intro f
  constructor
  · intro hp
    exact Classical.byContradiction fun hn => no ⟨f,hp,hn⟩
  · intro hq
    exact Classical.byContradiction fun hn =>
      no ⟨M.neg f,(L.negSat _ _).mpr hn,fun hnq => (L.negSat _ _).mp hnq hq⟩

/-- Lemma 8. Conjoin the orbit under the pointwise stabilizer of p.
No common finite bound on the supports of the orbit members is used. -/
theorem distinguish {p q} (h : ¬ M.Agree p q) :
    ∃ b, M.Supported p b ∧ M.sat p b ∧ ¬ M.sat q b := by
  obtain ⟨f,hp,hq⟩ := orient L h
  let orbit := fun g : Subtype (M.Fix p) => M.act g.val f
  have stable : M.Stable p orbit := by
    intro g hg i
    have fixes : M.Fix p (M.mul g i.val) := by
      intro n hn
      rw [L.mulName, i.property n hn, hg n hn]
    exact ⟨⟨_,fixes⟩,(L.mulAct _ _ _).symm⟩
  obtain ⟨b,sb,spec⟩ := L.meet (restrictIndex M.permutations _) p orbit stable
  refine ⟨b,sb,(spec p).mpr ?_,?_⟩
  · intro i
    have e := (L.equivariant i.val p f).mp hp
    rw [L.fixed p i.val i.property] at e
    exact e
  · intro hb
    have e : M.sat q (M.act M.one f) :=
      (spec q).mp hb ⟨M.one,fun n _ => L.idName n⟩
    exact hq ((L.idAct f) ▸ e)

private theorem introduce {p a u f} (step : M.step p a u) (sat : M.sat u f) :
    M.sat p (M.dia a f) := by
  obtain ⟨g,b,bp,st,e⟩ := L.convert p a u f step
  rw [e, L.diaSat _ _ _ bp]
  exact ⟨_,st,(L.equivariant g u f).mp sat⟩

/-- Theorem 9. The second conjunction ranges over all matching successors,
including the empty family. Only the responding state must be fresh. -/
theorem complete {p q} (h : M.Agree p q) : M.Similar p q := by
  refine ⟨M.Agree,?_,h⟩
  constructor
  · exact fun hp f => (hp f).symm
  · intro x y he t ht
    exact (L.atomSat y t).mp ((he _).mp ((L.atomSat x t).mpr ht))
  · intro x y he a fresh u step
    apply Classical.byContradiction
    intro bad
    let V := Subtype (M.step y a)
    have sep (v : V) : ∃ f, M.Supported u f ∧ M.sat u f ∧ ¬ M.sat v.val f :=
      distinguish L fun eq => bad ⟨_,v.property,eq⟩
    let fs := fun v : V => Classical.choose (sep v)
    have hs (v : V) : M.Supported u (fs v) ∧ M.sat u (fs v) ∧ ¬ M.sat v.val (fs v) :=
      Classical.choose_spec (sep v)
    have stable : M.Stable u fs := fun g hg i => ⟨i,(hs i).1 g hg⟩
    obtain ⟨b,_,spec⟩ := L.meet (restrictIndex M.states _) u fs stable
    have ub := (spec u).mpr fun i => (hs i).2.1
    have yb := (he _).mp (introduce L step ub)
    obtain ⟨v,hv,sv⟩ := (L.diaSat y a b fresh).mp yb
    exact (hs ⟨v,hv⟩).2.2 ((spec v).mp sv ⟨v,hv⟩)

#print axioms sound
#print axioms distinguish
#print axioms complete

end Frame

/-- Name-indexed atoms A(n), represented by their index. A permutation acts
on the entire family by reindexing. A transposition suffices to refute
pointwise support. -/
def swap (a b x : Nat) := if x = a then b else if x = b then a else x

theorem support_control :
    (∀ a b j, ∃ i, swap a b i = j) ∧
    ¬ ∃ s : List Nat, ∀ a b, (∀ n ∈ s, swap a b n = n) → ∀ i, swap a b i = i := by
  constructor
  · intro a b j
    refine ⟨swap a b j,?_⟩
    by_cases h : a = b
    · subst b
      by_cases hj : j = a <;> simp [swap, hj]
    · by_cases ha : j = a
      · subst j
        simp [swap, Ne.symm h]
      · by_cases hb : j = b
        · subst j
          simp [swap, Ne.symm h]
        · simp [swap, ha, hb]
  rintro ⟨s,h⟩
  have above (xs : List Nat) : ∃ k, ∀ n ∈ xs, n < k := by
    induction xs with
    | nil => exact ⟨0,fun _ hn => False.elim (List.not_mem_nil hn)⟩
    | cons x xs ih =>
      obtain ⟨k,hk⟩ := ih
      refine ⟨k+x+1,?_⟩
      intro n hn
      rcases List.mem_cons.mp hn with rfl | hm
      · omega
      · have := hk n hm
        omega
  obtain ⟨k,hk⟩ := above s
  have fixed (n) (hn : n ∈ s) : swap k (k+1) n = n := by
    have := hk n hn
    simp [swap, show n ≠ k by omega, show n ≠ k+1 by omega]
  have e := h k (k+1) fixed k
  simp [swap] at e

#print axioms support_control

/- A two-state interpretation with trivial action and one transition.
Static tests all succeed. The empty matching image at false matters. -/
namespace Control

abbrev tiny : Frame where
  S := Bool
  A := Unit
  N := Nat
  Test := Unit
  K := Nat
  G := Unit
  F := ULift.{1} (Bool → Prop)
  states := ⟨fun b => if b then 1 else 0, by intro i j; cases i <;> cases j <;> decide⟩
  permutations := ⟨fun _ => 0, fun _ _ _ => rfl⟩
  one := ()
  mul _ _ := ()
  name _ := id
  state _ := id
  act _ := id
  support _ := []
  bound _ := []
  step p _ q := p = true ∧ q = false
  test _ _ := True
  sat p f := f.down p
  atom _ := .up fun _ => True
  neg f := .up fun p => ¬ f.down p
  dia _ f := .up fun p => ∃ q, (p = true ∧ q = false) ∧ f.down q

private theorem fresh (p : Bool) : tiny.Fresh () p :=
  fun _ hn => False.elim (List.not_mem_nil hn)

theorem laws : tiny.Laws where
  idName _ := rfl
  idAct _ := rfl
  mulName _ _ _ := rfl
  mulAct _ _ _ := rfl
  fixed _ _ _ := rfl
  equivariant _ _ _ := Iff.rfl
  atomSat _ _ := Iff.rfl
  negSat _ _ := Iff.rfl
  diaSat _ _ _ _ := Iff.rfl
  meet _ _ f _ := ⟨ULift.up fun p => ∀ i, tiny.sat p (f i),fun _ _ => rfl,fun _ => Iff.rfl⟩
  reopen p q _ _ := ⟨(),(),fresh p,fresh q,rfl⟩
  convert p _ _ _ h := ⟨(),(),fresh p,h,rfl⟩

private theorem generated (f : tiny.F) : tiny.Generated f := by
  let top := tiny.atom ()
  let d := tiny.dia () top
  have gt : tiny.Generated top := .atom ()
  have gd : tiny.Generated d := .dia () top fun _ => gt
  have eq (b : Bool) : tiny.sat b d ↔ b = true :=
    ⟨fun ⟨_,h,_⟩ => h.1,fun h => ⟨false,⟨h,rfl⟩,True.intro⟩⟩
  have represent (a : tiny.F) (ga : tiny.Generated a)
      (e : ∀ b : Bool, tiny.sat b f ↔ tiny.sat b a) : tiny.Generated f :=
    .conj (fun _ : Unit => a) f
      (fun p => ⟨fun h _ => (e p).mp h,fun h => (e p).mpr (h ())⟩) (fun _ => ga)
  by_cases ht : tiny.sat true f
  · by_cases hf : tiny.sat false f
    · apply represent top gt
      intro b
      exact ⟨fun _ => True.intro,fun _ => by cases b; exact hf; exact ht⟩
    · apply represent d gd
      intro b
      rw [eq]
      cases b
      · exact ⟨fun h => False.elim (hf h),fun h => False.elim (Bool.false_ne_true h)⟩
      · exact ⟨fun _ => rfl,fun _ => ht⟩
  · by_cases hf : tiny.sat false f
    · apply represent _ (.neg d gd)
      intro b
      rw [laws.negSat,eq]
      cases b
      · exact ⟨fun _ => Bool.false_ne_true,fun _ => hf⟩
      · exact ⟨fun h => False.elim (ht h),fun h => False.elim (h rfl)⟩
    · apply represent _ (.neg top gt)
      intro b
      rw [laws.negSat]
      have h : tiny.sat b top := True.intro
      cases b <;> simp_all only [not_true_eq_false]

theorem empty_image : ¬ tiny.Similar true false ∧ tiny.Similar false false := by
  refine ⟨?_, Frame.complete laws (fun _ => Iff.rfl)⟩
  intro h
  have s := Frame.sound laws generated h (tiny.dia () (tiny.atom ()))
  obtain ⟨_,e,_⟩ := s.mp ⟨false,⟨rfl,rfl⟩,True.intro⟩
  exact Bool.false_ne_true e.1

#print axioms empty_image
end Control
end K7PL.Proofs.Metatheory.NominalModal
