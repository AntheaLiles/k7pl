-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.ParallelOccurrences

/-!
# The two outcomes of an aligned private peak

Van Glabbeek, Lemma 9, pp. 5–6, https://arxiv.org/pdf/1802.09182#page=6.
Both pairs are selected on one parallel tree inside the private binder.
The proof constructs the residual square rather than assuming disjoint
components. Finding such a presentation across arbitrary structural
derivations is a separate premise, especially for replication.
-/

namespace K7PL.Proofs.Metatheory.Boudol

open Proc

variable {N M : Type}

private theorem separate_scope (p : Proc (Option M)) (v : Proc M) :
    Cong true (hide (par p (rename some v))) (par (hide p) v) :=
  .trans (.hideCtx (.comm _ _)) (.trans (.extrude v p) (.comm _ _))

private theorem exchange_parts (a b u : Proc M) :
    Cong true (par a (par b u)) (par b (par a u)) :=
  .trans (.assoc _ _ _) (.trans (.parCtx (.comm _ _) (.refl _)) (.symm (.assoc _ _ _)))

private theorem private_result (y : M) (r : Proc (Option M)) (v : Proc M) :
    Cong true (hide (after (some y) (rename (Option.map some) r) (rename some v)))
      (par (rename (plug y) r) v) := by
  rw [← rename_after]
  exact .trans (discard _) (.parCtx (.trans (.comm _ _) (.unit _)) (.refl _))

theorem shared_peak (c : Frame M N) (y : M) (r : Proc (Option M))
    {s u v : Proc (Option M)} {x z : Option M} {h : Proc (Option (Option M))}
    (priv : Select none (some y) (rename (Option.map some) r) s u)
    (fresh : ¬ Free none u) (other : Select x z h s v) :
    let p := c.fill (hide s)
    let q := c.fill (hide (after (some y) (rename (Option.map some) r) u))
    let t := c.fill (hide (after z h v))
    Cong true q t ∨ Separate p q t := by
  by_cases eq : none = x
  · subst x
    obtain ⟨rfl,rfl,rfl⟩ := priv.same fresh other
    exact .inl (.refl _)
  obtain ⟨w,i,j⟩ := priv.distinct other eq
  obtain ⟨a,rfl⟩ := factor_names u some (by
    rintro (_ | k) hk
    · exact False.elim (fresh hk)
    · exact ⟨k,rfl⟩)
  obtain ⟨b,e,step⟩ := lower_neighbour (.refl _) i.step
  refine .inr ⟨M,c,isolated y r,rename (plug y) r,a,b,.fire _ _,step,?_,?_,?_⟩
  · exact c.congr (.trans (.hideCtx priv.expose) (separate_scope _ _))
  · exact c.congr (.symm (private_result y r a))
  · apply c.congr
    apply Cong.symm
    apply Cong.trans (.hideCtx (.parCtx (.refl _) j.expose))
    apply Cong.trans (.hideCtx (exchange_parts _ _ _))
    have split := separate_scope (pair none (some y) (rename (Option.map some) r)) b
    rw [e] at split
    exact split

/-- Alignment asks only for prefix positions and endpoint congruences.
It does not include a commuting square, nor decide the subject comparison. -/
def Shared (p q t : Proc N) :=
  ∃ (M : Type) (c : Frame M N) (y : M) (r : Proc (Option M)) (s u v : Proc (Option M))
    (x z : Option M) (h : Proc (Option (Option M))),
    Select none (some y) (rename (Option.map some) r) s u ∧ ¬ Free none u ∧
    Select x z h s v ∧ Cong true p (c.fill (hide s)) ∧
    Cong true (c.fill (hide (after (some y) (rename (Option.map some) r) u))) q ∧
    Cong true (c.fill (hide (after z h v))) t

theorem shared_outcome {p q t : Proc N} (joint : Shared p q t) :
    Cong true q t ∨ Separate p q t := by
  obtain ⟨M,c,y,r,s,u,v,x,z,h,i,f,j,l,k,g⟩ := joint
  rcases shared_peak c y r i f j with same | diff
  · exact .inl (.trans (.symm k) (.trans same g))
  · obtain ⟨L,d,a,b,w,e,priv,step,start,left,right⟩ := diff
    exact .inr ⟨L,d,a,b,w,e,priv,step,.trans l start,.trans left k,.trans right g⟩

theorem commute_shared (joint : ∀ {p q t : Proc N}, Inert p q → Step true p t → Shared p q t) :
    InertPaths.Commutes (move true) (hiddenMove (N := N)) := by
  intro a b f i s neq
  obtain ⟨p,q,rfl,rfl,h⟩ := i
  obtain ⟨r,rfl⟩ := Quotient.exists_rep f
  rcases shared_outcome (joint h ((move_iff true).mp s)) with same | diff
  · exact False.elim (neq (Quotient.sound (Cong.symm same)))
  · obtain ⟨_,_,v,step,priv⟩ := separate_square diff
    exact ⟨cls true v,(move_iff true).mpr step,hidden_iff.mpr priv⟩

#print axioms shared_peak
#print axioms shared_outcome
#print axioms commute_shared

end K7PL.Proofs.Metatheory.Boudol
