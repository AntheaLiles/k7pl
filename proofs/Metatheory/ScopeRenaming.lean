-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.PrefixDelivery
import Metatheory.ParallelMatching

/-!
# Uniform transport through a stack of restrictions

Van Glabbeek, Observation 1 and its use in Lemma 9, pp. 4–6,
https://trustworthy.systems/publications/full_text/vanGlabbeek_18.pdf#page=4.
Local scoped bookkeeping: an injection that fixes the outer interface
transports every body, even if communication consumes a name's last use.
-/

namespace K7PL.Proofs.Metatheory.Boudol

open Proc

variable {N M L : Type}

namespace Restrictions

theorem embed_injective (d : Restrictions M N) : Function.Injective d.embed := by
  induction d with
  | empty => exact fun _ _ h => h
  | bind _ ih => exact fun _ _ h => Option.some.inj (ih h)

private theorem discard_many (d : Restrictions M N) (t : Proc N) :
    Cong true (d.wrap (d.weaken t)) t := by
  induction d with
  | empty => exact .refl _
  | bind _ ih => exact .trans (.hideCtx (ih _)) (discard _)

private def Transport (d : Restrictions M N) (e : Restrictions L N) :=
  ∀ (f : L → M), Function.Injective f → (∀ a, f (e.embed a) = d.embed a) →
    ∀ v, Cong true (d.wrap (rename f v)) (e.wrap v)

private theorem inner_transport (d : Restrictions M N) (e : Restrictions L N)
    (ih : Transport d e) : Transport d e.inner := by
  intro f inj same v
  let g := f ∘ some
  have fix (a : N) : g (e.embed a) = d.embed a := by
    rw [← same,inner_embed]
    rfl
  have bd (a : N) : d.embed a ≠ f none := by
    rw [← same,inner_embed]
    intro h
    cases inj h
  have fresh : ¬ Free (some (f none)) (rename (Option.map g) v) := by
    intro h
    obtain ⟨_ | a,eq,_⟩ := free_origin _ _ _ h
    · cases eq
    · cases inj (Option.some.inj eq)
  have lift := rebind_private d _ bd _ fresh
  rw [rename_comp,show plug (f none) ∘ Option.map g = f by funext a; cases a <;> rfl] at lift
  rw [inner_wrap]
  exact .trans lift (ih g (fun _ _ h => Option.some.inj (inj h)) fix (hide v))

theorem transport (d : Restrictions M N) (e : Restrictions L N)
    (f : L → M) (inj : Function.Injective f) (same : ∀ a, f (e.embed a) = d.embed a)
    (v : Proc L) : Cong true (d.wrap (rename f v)) (e.wrap v) := by
  have base : Transport d .empty := by
    intro k _ h t
    have eq : k = d.embed := funext h
    rw [eq,← weaken_eq]
    exact discard_many d t
  exact from_inside e (fun {_} k => Transport d k) base
    (fun k h => inner_transport d k h) f inj same v

end Restrictions

#print axioms Restrictions.embed_injective
#print axioms Restrictions.transport

end K7PL.Proofs.Metatheory.Boudol
