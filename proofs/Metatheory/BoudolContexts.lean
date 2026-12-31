-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.ProcessReduction

/-!
# Compositionality for the scoped Boudol translation

Van Glabbeek, Definition 2(1), §§3 and 4.1, https://arxiv.org/pdf/1802.09182#page=3.
A hole has a name scope and an explicit map into its occurrence scope.
This covers binding an argument under input or restriction. The two
fresh names for each prefix are introduced by Option, not by inspecting
the argument. Target syntax admits only bare messages. The list of
hole occurrences preserves multiplicity, including the linear case.
No correspondence with a particular string-based fresh-name policy is assumed.
-/

namespace K7PL.Proofs.Metatheory.Boudol

namespace Contexts

inductive Source {H : Type} (scope : H → Type) : Type → Type 1 where
  | hole {N : Type} (i : H) (f : scope i → N) : Source scope N
  | zero {N : Type} : Source scope N
  | success {N : Type} : Source scope N
  | send {N : Type} (x y : N) : Source scope N → Source scope N
  | recv {N : Type} (x : N) : Source scope (Option N) → Source scope N
  | par {N : Type} : Source scope N → Source scope N → Source scope N
  | hide {N : Type} : Source scope (Option N) → Source scope N
  | rep {N : Type} : Source scope N → Source scope N

inductive Target {H : Type} (scope : H → Type) : Type → Type 1 where
  | hole {N : Type} (i : H) (f : scope i → N) : Target scope N
  | zero {N : Type} : Target scope N
  | success {N : Type} : Target scope N
  | message {N : Type} (x y : N) : Target scope N
  | recv {N : Type} (x : N) : Target scope (Option N) → Target scope N
  | par {N : Type} : Target scope N → Target scope N → Target scope N
  | hide {N : Type} : Target scope (Option N) → Target scope N
  | rep {N : Type} : Target scope N → Target scope N

variable {H N M : Type} {scope : H → Type}

abbrev Args (s : H → Type) := ∀ i, Proc (s i)

def Source.fill {N : Type} : Source scope N → Args scope → Proc N
  | .hole i f, a => rename f (a i)
  | .zero, _ => .zero
  | .success, _ => .success
  | .send x y p, a => .send x y (p.fill a)
  | .recv x p, a => .recv x (p.fill a)
  | .par p q, a => .par (p.fill a) (q.fill a)
  | .hide p, a => .hide (p.fill a)
  | .rep p, a => .rep (p.fill a)

def Target.fill {N : Type} : Target scope N → Args scope → Proc N
  | .hole i f, a => rename f (a i)
  | .zero, _ => .zero
  | .success, _ => .success
  | .message x y, _ => .send x y .zero
  | .recv x p, a => .recv x (p.fill a)
  | .par p q, a => .par (p.fill a) (q.fill a)
  | .hide p, a => .hide (p.fill a)
  | .rep p, a => .rep (p.fill a)

def Source.holes {N : Type} : Source scope N → List H
  | .hole i _ => [i]
  | .send _ _ p | .recv _ p | .hide p | .rep p => p.holes
  | .par p q => p.holes ++ q.holes
  | _ => []

def Target.holes {N : Type} : Target scope N → List H
  | .hole i _ => [i]
  | .recv _ p | .hide p | .rep p => p.holes
  | .par p q => p.holes ++ q.holes
  | _ => []

def Target.map {N M : Type} : Target scope N → (N → M) → Target scope M
  | .hole i g, f => .hole i (f ∘ g)
  | .zero, _ => .zero
  | .success, _ => .success
  | .message x y, f => .message (f x) (f y)
  | .recv x p, f => .recv (f x) (p.map (Option.map f))
  | .par p q, f => .par (p.map f) (q.map f)
  | .hide p, f => .hide (p.map (Option.map f))
  | .rep p, f => .rep (p.map f)

theorem Target.map_fill (c : Target scope N) (f : N → M) (a : Args scope) :
    (c.map f).fill a = rename f (c.fill a) := by
  induction c generalizing M <;> simp_all only [map,fill,rename,rename_comp]

theorem Target.map_holes (c : Target scope N) (f : N → M) :
    (c.map f).holes = c.holes := by
  induction c generalizing M <;> simp_all only [map,holes]

def translate {N : Type} : Source scope N → Target scope N
  | .hole i f => .hole i f
  | .zero => .zero
  | .success => .success
  | .send x y p =>
    .hide (.par (.message (some x) none)
      (.recv none (.par (.message none (some (some y)))
        ((translate p).map (fun z => some (some z))))))
  | .recv x p =>
    .recv x (.hide (.par (.message (some none) none)
      (.recv none ((translate p).map (Option.map (fun z => some (some z)))))))
  | .par p q => .par (translate p) (translate q)
  | .hide p => .hide (translate p)
  | .rep p => .rep (translate p)

theorem same_holes (c : Source scope N) : (translate c).holes = c.holes := by
  induction c <;> simp_all only [translate,Source.holes,Target.holes,Target.map_holes,List.nil_append]

theorem fill_translation (c : Source scope N) (a : Args scope) :
    (translate c).fill (fun i => encode (a i)) = encode (c.fill a) := by
  induction c <;> simp_all only [translate,Source.fill,Target.fill,Target.map_fill,encode,encode_rename]

theorem compositional (c : Source scope N) :
    ∃ d : Target scope N, d.holes = c.holes ∧
      ∀ a : Args scope, d.fill (fun i => encode (a i)) = encode (c.fill a) :=
  ⟨translate c,same_holes c,fill_translation c⟩

#print axioms same_holes
#print axioms fill_translation
#print axioms compositional

end Contexts
end K7PL.Proofs.Metatheory.Boudol
