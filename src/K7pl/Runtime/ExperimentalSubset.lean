-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
--
-- SPDX-License-Identifier: CECILL-2.1

/-!
# Executable semantics of the experimental arithmetic subset

This module formalizes only the current K prototype fragment: integer and
Boolean literals, addition, integer comparison, and conditional selection.

It is not the operational semantics of the full 49-constructor K7PL core
grammar. Resource, trace, mailbox, effect, concurrency, and When rules remain
outside this subset.
-/

namespace K7pl.Runtime.ExperimentalSubset

/-- Expressions supported by the current executable K prototype. -/
inductive Expr where
  | integer (value : Int)
  | boolean (value : Bool)
  | add (left right : Expr)
  | lessThan (left right : Expr)
  | select (condition consequent alternative : Expr)
  deriving Repr, BEq, DecidableEq

/-- The two types in the current K subset. -/
inductive ValueType where
  | int
  | bool
  deriving Repr, BEq, DecidableEq

/-- A runtime value of the experimental subset. -/
inductive Value where
  | integer (value : Int)
  | boolean (value : Bool)
  deriving Repr, BEq, DecidableEq

/-- The typing judgment for the restricted expression language. -/
inductive HasType : Expr → ValueType → Prop where
  | intLit (n : Int) : HasType (.integer n) .int
  | boolLit (b : Bool) : HasType (.boolean b) .bool
  | add {left right : Expr} :
      HasType left .int → HasType right .int → HasType (.add left right) .int
  | lessThan {left right : Expr} :
      HasType left .int → HasType right .int → HasType (.lessThan left right) .bool
  | select {condition consequent alternative : Expr} {resultType : ValueType} :
      HasType condition .bool →
      HasType consequent resultType →
      HasType alternative resultType →
      HasType (.select condition consequent alternative) resultType

/-- Expressions that are already runtime values. -/
inductive IsValue : Expr → Prop where
  | integer (n : Int) : IsValue (.integer n)
  | boolean (b : Bool) : IsValue (.boolean b)

/-- A relational, left-to-right small-step semantics for the subset. -/
inductive Step : Expr → Expr → Prop where
  | addRoot (left right : Int) :
      Step (.add (.integer left) (.integer right)) (.integer (left + right))
  | addLeft {left left' right : Expr} :
      Step left left' → Step (.add left right) (.add left' right)
  | addRight (left : Int) {right right' : Expr} :
      Step right right' →
      Step (.add (.integer left) right) (.add (.integer left) right')
  | lessThanRoot (left right : Int) :
      Step (.lessThan (.integer left) (.integer right)) (.boolean (left < right))
  | lessThanLeft {left left' right : Expr} :
      Step left left' → Step (.lessThan left right) (.lessThan left' right)
  | lessThanRight (left : Int) {right right' : Expr} :
      Step right right' →
      Step (.lessThan (.integer left) right) (.lessThan (.integer left) right')
  | selectTrue {consequent alternative : Expr} :
      Step (.select (.boolean true) consequent alternative) consequent
  | selectFalse {consequent alternative : Expr} :
      Step (.select (.boolean false) consequent alternative) alternative
  | selectCondition {condition condition' consequent alternative : Expr} :
      Step condition condition' →
      Step (.select condition consequent alternative) (.select condition' consequent alternative)

/-- The executable deterministic successor function with left-to-right evaluation. -/
def successor? : Expr → Option Expr
  | .integer _ => none
  | .boolean _ => none
  | .add (.integer left) (.integer right) => some (.integer (left + right))
  | .add (.integer left) right =>
      (successor? right).map (fun right' => .add (.integer left) right')
  | .add left right =>
      (successor? left).map (fun left' => .add left' right)
  | .lessThan (.integer left) (.integer right) => some (.boolean (left < right))
  | .lessThan (.integer left) right =>
      (successor? right).map (fun right' => .lessThan (.integer left) right')
  | .lessThan left right =>
      (successor? left).map (fun left' => .lessThan left' right)
  | .select (.boolean true) consequent _ => some consequent
  | .select (.boolean false) _ alternative => some alternative
  | .select condition consequent alternative =>
      (successor? condition).map (fun condition' => .select condition' consequent alternative)

/--
Every relational small-step transition is produced by the executable successor.
This is completeness of the executable one-step function with respect to Step.
-/
theorem successor_complete {expression next : Expr}
    (step : Step expression next) : successor? expression = some next := by
  induction step with
  | addRoot left right => rfl
  | addLeft child ih =>
      cases child <;> simp_all [successor?]
  | addRight left child ih =>
      cases child <;> simp_all [successor?]
  | lessThanRoot left right => rfl
  | lessThanLeft child ih =>
      cases child <;> simp_all [successor?]
  | lessThanRight left child ih =>
      cases child <;> simp_all [successor?]
  | selectTrue => rfl
  | selectFalse => rfl
  | selectCondition child ih =>
      cases child <;> simp_all [successor?]

/-- The relational small-step semantics is deterministic on this subset. -/
theorem step_deterministic {expression first second : Expr}
    (firstStep : Step expression first) (secondStep : Step expression second) :
    first = second := by
  have firstResult := successor_complete firstStep
  have secondResult := successor_complete secondStep
  have sameResults : some first = some second := firstResult.symm.trans secondResult
  exact Option.some.inj sameResults

/-- The executable big-step evaluator for the restricted subset. -/
def evaluate : Expr → Option Value
  | .integer n => some (.integer n)
  | .boolean b => some (.boolean b)
  | .add left right =>
      match evaluate left, evaluate right with
      | some (.integer n), some (.integer m) => some (.integer (n + m))
      | _, _ => none
  | .lessThan left right =>
      match evaluate left, evaluate right with
      | some (.integer n), some (.integer m) => some (.boolean (n < m))
      | _, _ => none
  | .select condition consequent alternative =>
      match evaluate condition with
      | some (.boolean true) => evaluate consequent
      | some (.boolean false) => evaluate alternative
      | _ => none

/-- A relational big-step semantics used to validate the executable evaluator. -/
inductive Evaluates : Expr → Value → Prop where
  | intLit (n : Int) : Evaluates (.integer n) (.integer n)
  | boolLit (b : Bool) : Evaluates (.boolean b) (.boolean b)
  | add {left right : Expr} (n m : Int) :
      Evaluates left (.integer n) →
      Evaluates right (.integer m) →
      Evaluates (.add left right) (.integer (n + m))
  | lessThan {left right : Expr} (n m : Int) :
      Evaluates left (.integer n) →
      Evaluates right (.integer m) →
      Evaluates (.lessThan left right) (.boolean (n < m))
  | selectTrue {condition consequent alternative : Expr} {value : Value} :
      Evaluates condition (.boolean true) →
      Evaluates consequent value →
      Evaluates (.select condition consequent alternative) value
  | selectFalse {condition consequent alternative : Expr} {value : Value} :
      Evaluates condition (.boolean false) →
      Evaluates alternative value →
      Evaluates (.select condition consequent alternative) value

/-- Every successful executable evaluation is derivable in the big-step relation. -/
theorem evaluate_sound {expression : Expr} {value : Value}
    (result : evaluate expression = some value) : Evaluates expression value := by
  induction expression generalizing value with
  | integer n =>
      simp [evaluate] at result
      cases result
      exact .intLit n
  | boolean b =>
      simp [evaluate] at result
      cases result
      exact .boolLit b
  | add left right ihLeft ihRight =>
      cases leftResult : evaluate left with
      | none => simp [evaluate, leftResult] at result
      | some leftValue =>
          cases leftValue with
          | integer n =>
              cases rightResult : evaluate right with
              | none => simp [evaluate, leftResult, rightResult] at result
              | some rightValue =>
                  cases rightValue with
                  | integer m =>
                      simp [evaluate, leftResult, rightResult] at result
                      cases result
                      exact .add n m (ihLeft leftResult) (ihRight rightResult)
                  | boolean b => simp [evaluate, leftResult, rightResult] at result
          | boolean b => simp [evaluate, leftResult] at result
  | lessThan left right ihLeft ihRight =>
      cases leftResult : evaluate left with
      | none => simp [evaluate, leftResult] at result
      | some leftValue =>
          cases leftValue with
          | integer n =>
              cases rightResult : evaluate right with
              | none => simp [evaluate, leftResult, rightResult] at result
              | some rightValue =>
                  cases rightValue with
                  | integer m =>
                      simp [evaluate, leftResult, rightResult] at result
                      cases result
                      exact .lessThan n m (ihLeft leftResult) (ihRight rightResult)
                  | boolean b => simp [evaluate, leftResult, rightResult] at result
          | boolean b => simp [evaluate, leftResult] at result
  | select condition consequent alternative ihCondition ihConsequent ihAlternative =>
      cases conditionResult : evaluate condition with
      | none => simp [evaluate, conditionResult] at result
      | some conditionValue =>
          cases conditionValue with
          | integer n => simp [evaluate, conditionResult] at result
          | boolean b =>
              cases b with
              | true =>
                  have consequentResult : evaluate consequent = some value := by
                    simpa [evaluate, conditionResult] using result
                  exact .selectTrue (ihCondition conditionResult) (ihConsequent consequentResult)
              | false =>
                  have alternativeResult : evaluate alternative = some value := by
                    simpa [evaluate, conditionResult] using result
                  exact .selectFalse (ihCondition conditionResult) (ihAlternative alternativeResult)

/-- Every big-step evaluation is returned by the executable evaluator. -/
theorem evaluate_complete {expression : Expr} {value : Value}
    (derivation : Evaluates expression value) : evaluate expression = some value := by
  induction derivation with
  | intLit n => rfl
  | boolLit b => rfl
  | add n m left right ihLeft ihRight =>
      simp [evaluate, ihLeft, ihRight]
  | lessThan n m left right ihLeft ihRight =>
      simp [evaluate, ihLeft, ihRight]
  | selectTrue condition consequent ihCondition ihConsequent =>
      simp [evaluate, ihCondition, ihConsequent]
  | selectFalse condition alternative ihCondition ihAlternative =>
      simp [evaluate, ihCondition, ihAlternative]

/-- A typed integer value can only be an integer literal. -/
theorem valueIntOfTyped {expression : Expr}
    (typed : HasType expression .int) (value : IsValue expression) :
    ∃ n, expression = .integer n := by
  cases value with
  | integer n => exact ⟨n, rfl⟩
  | boolean b => cases typed

/-- A typed Boolean value can only be a Boolean literal. -/
theorem valueBoolOfTyped {expression : Expr}
    (typed : HasType expression .bool) (value : IsValue expression) :
    ∃ b, expression = .boolean b := by
  cases value with
  | integer n => cases typed
  | boolean b => exact ⟨b, rfl⟩

/-- One small-step transition preserves the type of a well-typed expression. -/
theorem preservation {expression next : Expr} {ty : ValueType}
    (typed : HasType expression ty) (step : Step expression next) :
    HasType next ty := by
  induction step generalizing ty with
  | addRoot n m =>
      cases typed with
      | add _ _ => exact .intLit (n + m)
  | addLeft step ih =>
      cases typed with
      | add left right => exact .add (ih left) right
  | addRight n step ih =>
      cases typed with
      | add _ right => exact .add (.intLit n) (ih right)
  | lessThanRoot n m =>
      cases typed with
      | lessThan _ _ => exact .boolLit (n < m)
  | lessThanLeft step ih =>
      cases typed with
      | lessThan left right => exact .lessThan (ih left) right
  | lessThanRight n step ih =>
      cases typed with
      | lessThan _ right => exact .lessThan (.intLit n) (ih right)
  | selectTrue =>
      cases typed with
      | select _ consequent _ => exact consequent
  | selectFalse =>
      cases typed with
      | select _ _ alternative => exact alternative
  | selectCondition step ih =>
      cases typed with
      | select condition consequent alternative =>
          exact .select (ih condition) consequent alternative

/-- Every well-typed expression is a value or admits a small-step transition. -/
theorem progress {expression : Expr} {ty : ValueType}
    (typed : HasType expression ty) :
    IsValue expression ∨ ∃ next, Step expression next := by
  revert ty typed
  induction expression with
  | integer n =>
      intro ty typed
      cases typed with
      | intLit => exact Or.inl (.integer n)
  | boolean b =>
      intro ty typed
      cases typed with
      | boolLit => exact Or.inl (.boolean b)
  | add left right ihLeft ihRight =>
      intro ty typed
      cases typed with
      | add leftTyped rightTyped =>
          rcases ihLeft leftTyped with leftValue | ⟨leftNext, leftStep⟩
          · rcases valueIntOfTyped leftTyped leftValue with ⟨n, rfl⟩
            rcases ihRight rightTyped with rightValue | ⟨rightNext, rightStep⟩
            · rcases valueIntOfTyped rightTyped rightValue with ⟨m, rfl⟩
              exact Or.inr ⟨.integer (n + m), .addRoot n m⟩
            · exact Or.inr ⟨.add (.integer n) rightNext, .addRight n rightStep⟩
          · exact Or.inr ⟨.add leftNext right, .addLeft leftStep⟩
  | lessThan left right ihLeft ihRight =>
      intro ty typed
      cases typed with
      | lessThan leftTyped rightTyped =>
          rcases ihLeft leftTyped with leftValue | ⟨leftNext, leftStep⟩
          · rcases valueIntOfTyped leftTyped leftValue with ⟨n, rfl⟩
            rcases ihRight rightTyped with rightValue | ⟨rightNext, rightStep⟩
            · rcases valueIntOfTyped rightTyped rightValue with ⟨m, rfl⟩
              exact Or.inr ⟨.boolean (n < m), .lessThanRoot n m⟩
            · exact Or.inr ⟨.lessThan (.integer n) rightNext, .lessThanRight n rightStep⟩
          · exact Or.inr ⟨.lessThan leftNext right, .lessThanLeft leftStep⟩
  | select condition consequent alternative ihCondition ihConsequent ihAlternative =>
      intro ty typed
      cases typed with
      | select conditionTyped consequentTyped alternativeTyped =>
          cases ihCondition conditionTyped with
          | inl conditionValue =>
              rcases valueBoolOfTyped conditionTyped conditionValue with ⟨b, rfl⟩
              cases b with
              | false => exact Or.inr ⟨alternative, .selectFalse⟩
              | true => exact Or.inr ⟨consequent, .selectTrue⟩
          | inr conditionStep =>
              rcases conditionStep with ⟨conditionNext, step⟩
              exact Or.inr ⟨.select conditionNext consequent alternative, .selectCondition step⟩

private theorem liftSuccessor {child source next : Expr} (wrap : Expr → Expr)
    (ih : ∀ {e}, successor? child = some e → Step child e)
    (lift : ∀ {e}, Step child e → Step source (wrap e))
    (h : (successor? child).map wrap = some next) : Step source next := by
  cases eq : successor? child with
  | none => simp [eq] at h
  | some e =>
      rw [eq] at h
      have same : wrap e = next := Option.some.inj h
      rw [← same]
      exact lift (ih eq)

/-- Every returned successor has a derivation, including on untyped inputs. -/
theorem successor_sound {expression next : Expr}
    (result : successor? expression = some next) : Step expression next := by
  induction expression generalizing next with
  | integer n => simp [successor?] at result
  | boolean b => simp [successor?] at result
  | add left right il ir =>
      cases left with
      | integer n =>
          cases right with
          | integer m =>
              simp [successor?] at result
              cases result
              exact .addRoot n m
          | _ => exact liftSuccessor (Expr.add (.integer n)) ir (Step.addRight n) result
      | _ => exact liftSuccessor (fun e => .add e right) il Step.addLeft result
  | lessThan left right il ir =>
      cases left with
      | integer n =>
          cases right with
          | integer m =>
              simp [successor?] at result
              cases result
              exact .lessThanRoot n m
          | _ => exact liftSuccessor (Expr.lessThan (.integer n)) ir (Step.lessThanRight n) result
      | _ => exact liftSuccessor (fun e => .lessThan e right) il Step.lessThanLeft result
  | select condition yes no ic _ _ =>
      cases condition with
      | boolean b =>
          cases b <;> simp [successor?] at result <;> cases result
          · exact .selectFalse
          · exact .selectTrue
      | _ => exact liftSuccessor (fun e => .select e yes no) ic Step.selectCondition result

/-- Agreement for the fixed left-to-right strategy, including stuck terms. -/
theorem successor_iff {e next : Expr} :
    successor? e = some next ↔ Step e next :=
  ⟨successor_sound, successor_complete⟩

/-- The typed corollary retained for clients of the first prototype. -/
theorem successor_sound_of_typed {expression next : Expr} {ty : ValueType}
    (_typed : HasType expression ty)
    (result : successor? expression = some next) :
    Step expression next := successor_sound result

/-- Partial classifier of the four K lexemes. A missing result denotes
an expression with no ground IntType or BoolType classification. -/
def classify? : Expr → Option ValueType
  | .integer _ => some .int
  | .boolean _ => some .bool
  | .add a b =>
      if classify? a = some .int ∧ classify? b = some .int then some .int else none
  | .lessThan a b =>
      if classify? a = some .int ∧ classify? b = some .int then some .bool else none
  | .select c a b =>
      if classify? c = some .bool ∧ classify? a = classify? b then classify? a else none

/-- A derivation in the fragment determines the classifier's answer. -/
theorem classify_complete {e : Expr} {ty : ValueType} (h : HasType e ty) :
    classify? e = some ty := by
  induction h with
  | intLit _ | boolLit _ => rfl
  | add _ _ il ir | lessThan _ _ il ir => simp [classify?, il, ir]
  | select _ _ _ ic ia ib =>
      simp [classify?, ic, ia, ib]

/--
The configuration envelope used by the normative sequential semantics is
`⟨c | μ | τ⟩`. Memory and trace are parameters here because
the arithmetic subset neither inspects nor updates either domain.
-/
structure Configuration (Memory : Type) (Trace : Type) where
  /-- Current expression being evaluated. -/
  computation : Expr
  /-- Abstract memory state carried unchanged by this pure subset. -/
  memory : Memory
  /-- Execution trace carried unchanged by this pure subset. -/
  trace : Trace
  deriving Repr, BEq, DecidableEq

/-- A pure configuration step lifts an expression step without changing state or trace. -/
inductive ConfigStep {Memory Trace : Type} :
    Configuration Memory Trace → Configuration Memory Trace → Prop where
  | pure (initial next : Expr) (memory : Memory) (trace : Trace)
      (step : Step initial next) :
      ConfigStep
        ⟨initial, memory, trace⟩
        ⟨next, memory, trace⟩

/-- Executable successor for the pure fragment of a complete configuration. -/
def configSuccessor? {Memory Trace : Type}
    (configuration : Configuration Memory Trace) :
    Option (Configuration Memory Trace) :=
  (successor? configuration.computation).map (fun next =>
    { configuration with computation := next })

/-- Every relational pure configuration step is produced by configSuccessor?. -/
theorem configSuccessor_complete {Memory Trace : Type}
    {initial next : Configuration Memory Trace}
    (step : ConfigStep initial next) :
    configSuccessor? initial = some next := by
  cases step with
  | pure expression nextExpression memory trace expressionStep =>
      simp [configSuccessor?, successor_complete expressionStep]

/-- A pure step preserves the arena state and execution trace. -/
theorem configStep_frame {Memory Trace : Type}
    {initial next : Configuration Memory Trace}
    (step : ConfigStep initial next) :
    next.memory = initial.memory ∧ next.trace = initial.trace := by
  cases step
  exact ⟨rfl, rfl⟩

/-- The lifted configuration relation is deterministic on this pure subset. -/
theorem configStep_deterministic {Memory Trace : Type}
    {initial first second : Configuration Memory Trace}
    (firstStep : ConfigStep initial first)
    (secondStep : ConfigStep initial second) :
    first = second := by
  have firstResult := configSuccessor_complete firstStep
  have secondResult := configSuccessor_complete secondStep
  have sameResults : some first = some second := firstResult.symm.trans secondResult
  exact Option.some.inj sameResults

/-- A sample expression from the current K example corpus. -/
def sample : Expr := .add (.integer 1) (.add (.integer 2) (.integer 3))

/-- The sample's first transition evaluates the right-hand addition. -/
theorem sample_first_step :
    Step sample (.add (.integer 1) (.integer 5)) :=
  .addRight 1 (.addRoot 2 3)

/-- The sample is well typed as an integer expression. -/
theorem sample_typed : HasType sample .int := by
  apply HasType.add
  · exact .intLit 1
  · exact .add (.intLit 2) (.intLit 3)

/-- The sample evaluates to six in the executable evaluator. -/
theorem sample_evaluates : evaluate sample = some (.integer 6) := by
  rfl

end K7pl.Runtime.ExperimentalSubset
