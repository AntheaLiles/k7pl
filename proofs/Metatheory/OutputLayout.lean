-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.SourceAllocation

/-!
# Active components of a translated plain source

Van Glabbeek, Lemma 7, pp. 4–5,
https://trustworthy.systems/publications/full_text/vanGlabbeek_18.pdf#page=4.
The local layout records which source output owns each auxiliary wait.
No replication body or guarded continuation is opened at this stage.
-/

namespace K7PL.Proofs.Metatheory.Boudol

open Proc Opening

variable {N M : Type} {s : M → Prop} {f : N → M}

def offer (x y : N) (a : Proc N) : Proc (Option N) :=
  par (send (some x) none zero) (senderWait y a)

def exposed (f : N → M) (x y : N) (a : Proc N) (z : M) :=
  par (send (f x) z zero) (recv z (rename (Option.map f) (sendBody y a)))

theorem encode_offer (x y : N) (a : Proc N) : encode (send x y a) = hide (offer x y a) := by
  simp only [offer,senderWait,encode,rename,rename_comp]
  rfl

theorem encode_reply (x : N) (b : Proc (Option N)) :
    encode (recv x b) = recv x (receiverReply b) := by
  simp only [encode,receiverReply,rename,rename_comp,Option.map_comp_map]
  rfl

theorem expose_offer (x y : N) (a : Proc N) (f : N → M) (z : M) :
    rename (plug z) (rename (Option.map f) (offer x y a)) = exposed f x y a z := by
  have e : Option.map (plug z) ∘ Option.map (Option.map f) ∘ Option.map some = Option.map f := by
    funext b; cases b <;> rfl
  change rename _ (rename _ (par _ (recv none (rename (Option.map some) (sendBody y a))))) = _
  simp only [rename,rename_comp,e,exposed,Option.map,plug]

inductive Layout (f : N → M) : (M → Prop) → Proc N → Proc M → Prop where
  | zero {s : M → Prop} : Layout f s zero zero
  | success {s : M → Prop} : Layout f s success success
  | rep {s : M → Prop} (p : Proc N) : Layout f s (rep p) (rep (rename f (encode p)))
  | input {s : M → Prop} (x : N) (b : Proc (Option N)) : Layout f s (recv x b) (recv (f x) (rename (Option.map f) (receiverReply b)))
  | output {s : M → Prop} (x y : N) (a : Proc N) (z : M) : s z → Layout f s (send x y a) (exposed f x y a z)
  | par {s l r : M → Prop} {p q : Proc N} {t u : Proc M} : Split s l r → Layout f l p t → Layout f r q u →
      Layout f s (par p q) (par t u)

private theorem open_send (x y : N) (a : Proc N) (t : Proc M)
    (h : Opens (some ∘ f) s (encode (send x y a)) (rename some t)) :
    Layout f s (send x y a) t := by
  rw [encode_offer] at h
  obtain ⟨z,u,k,v⟩ := h
  have e := (plain_iff (offer x y a) ⟨trivial,trivial⟩ _ _ _).mp v
  cases z with
  | none =>
    have free : Free none (offer x y a) := .inl (.inr (.inl rfl))
    exact False.elim (private_fresh t (e.symm ▸ free_image _ _ (put (some ∘ f) none) free))
  | some z =>
    have eq : put (some ∘ f) (some z) = some ∘ plug z ∘ Option.map f := by
      funext i; cases i <;> rfl
    rw [eq,← rename_comp,← rename_comp,expose_offer] at e
    rw [rename_injective _ (fun _ _ h => Option.some.inj h) e]
    exact .output _ _ _ _ (k.left z rfl)

theorem layout_of_opening (p : Proc N) (t : Proc M) (pl : Plain p)
    (h : Opens (some ∘ f) s (encode p) (rename some t)) : Layout f s p t := by
  have inj := rename_injective (some (α := M)) (fun _ _ k => Option.some.inj k)
  induction p generalizing s t M with
  | hide => exact False.elim pl
  | send => exact open_send _ _ _ _ h
  | par p q i j =>
    obtain ⟨l,r,u,v,k,a,b,e⟩ := h
    cases t <;> simp only [rename,reduceCtorEq,Proc.par.injEq] at e
    obtain ⟨rfl,rfl⟩ := e
    exact .par k (i _ pl.1 a inj) (j _ pl.2 b inj)
  | recv x b =>
    rw [encode_reply] at h
    have e := (plain_iff (recv x (receiverReply b)) trivial _ _ _).mp h
    rw [← rename_comp] at e
    rw [inj e]
    exact .input _ _
  | zero =>
    rw [inj (show rename some t = rename some zero from h)]
    exact .zero
  | success =>
    rw [inj (show rename some t = rename some success from h)]
    exact .success
  | rep p =>
    have e := (plain_iff (encode (rep p)) trivial _ _ _).mp h
    rw [← rename_comp] at e
    rw [inj e]
    exact .rep _

theorem avoid_map (f : N → M) (z : M) (off : ∀ i, f i ≠ z) (p : Proc N) :
    ¬ Free z (rename f p) := by
  intro h
  obtain ⟨i,e,_⟩ := free_origin _ _ _ h
  exact off i e

theorem avoid_lift (f : N → M) (z : M) (off : ∀ i, f i ≠ z) (p : Proc (Option N)) :
    ¬ Free (some z) (rename (Option.map f) p) := by
  apply avoid_map
  rintro (_ | i) h
  · cases h
  · exact off i (Option.some.inj h)

theorem Layout.avoid {p : Proc N} {t : Proc M} (h : Layout f s p t)
    (z : M) (off : ∀ i, f i ≠ z) (absent : ¬ s z) : ¬ Free z t := by
  induction h with
  | zero | success => exact id
  | rep => exact avoid_map f z off _
  | input =>
    rintro (e | k)
    · exact off _ e.symm
    · exact avoid_lift f z off _ k
  | output x y p w a =>
    rintro ((e | e | k) | e | k)
    · exact off _ e.symm
    · exact absent (e.symm ▸ a)
    · exact k
    · exact absent (e.symm ▸ a)
    · exact avoid_lift f z off _ k
  | par k _ _ i j =>
    exact fun h => h.elim (i (fun l => absent (k.left z l))) (j (fun r => absent (k.right z r)))

#print axioms encode_offer
#print axioms encode_reply
#print axioms expose_offer
#print axioms layout_of_opening
#print axioms Layout.avoid

end K7PL.Proofs.Metatheory.Boudol
