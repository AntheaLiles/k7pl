<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Bootstrap evaluation of 26 December 2026 (reworded record)

This file restates, in English and in new wording, the evaluation « Bootstrap de K7PL sous tous ses
aspects : évaluation », dated 26 December 2026, which the author shared on 31 December 2026. Its author is
not recorded here. On 31 December 2026 the author asked that it be reworded and included (B-9,
[the answers](README.md#answers-of-the-author-31-december-2026)); the French text is no longer in this
file. The note as received has the SHA-256
`24482e444beda42b51c87ce97e0b91ed35ca230401f6311e4ecf836e8af9314d`; the archive holds it under two file
names.

The rewording keeps the note's structure, claims, counts and verdicts, and adds none. The claims are the
note's, not findings of this study. The text is not normative and records no decision. Its counts describe
the repository at its date; [the study](README.md#repository-facts-rechecked) rechecks them at the current
heads, and [its sources](README.md#sources) lists the works it names with their verified records.

---

## Scope and overall verdict

The note takes as the author's working hypothesis that earlier anchoring work is in place: the λ/μ/π triad
is named, the temporal modalities are tied to the modal μ-calculus, and the founding references are
entered. It asks three questions: can K7PL host DSLs the way Racket does with `#lang`; can the
formalisation in `spec/` be bootstrapped in K7PL; can K7PL be proved in itself. It then takes up the
related questions that complete the picture. Each verdict is read against the repository, the
specification, and the verified literature on language bootstrapping.

The overall verdict: no known system is bootstrapped in every respect. Every documented success bootstraps
layer by layer, each layer naming the trusted base it still relies on. Of the languages the note examines,
K7PL's sedimentation into layers fits that shape best.

## Starting point, as the note observed it

The ingredients are present in a disciplined form, and the text names their limits:

- universal S-expressions as the common syntax;
- hygienic macros whose interface is the germinal judgement lifted one level;
- grades bounded by a metavariable;
- layer delimiters that announce a fragment the type system checks;
- homoiconicity of syntax and macros, and a static syntax that rules out reflection at run time.

Chapter 5 refuses reader macros explicitly and gives its reasons (Hickey's island, the common grammar): no
`#lang`, no choice of language per file, no phase open to the program. The door it names for DSLs is
pattern languages written as library macros with a declared and checked interface; the `defmacro` wrappers
are not posed yet; qualified literals are settled in principle, not in content.

Hygiene is a lemma under review with a proof sketch. Graded hygiene is a proposed conjecture and is stated
not to follow from the shared name. Resugaring is a requirement without evidence.

Two internal inconsistencies must be settled before expansion can be bootstrapped:

1. the numbering of phases: macros in Phase 0 or Phase 1, a Phase 1.5 or no fractional phase, the solver
   loop at phases 5 and 6 or 7 and 8;
2. the effect regime of expansion: the empty effect in a sandbox, or a confinement that is optional and
   not imposed. The text does not flag this contradiction.

Sizes, as the note counted them:

- `lexicon/`: 14 K files, 528 lines. Two readers emit their own refusal codes and messages. The layer
  grammar is reduced to delimiters and atoms. A sublanguage of four lemmas has no layers, grades, effects
  or macros, and a partial `typeOf` knows two types. These are experimental executable artefacts with no
  encoded relation to the 49 normative constructors.
- `spec/`: 68 Lean files and about 153,000 words of Verso. One ordinary Lean file, the actual kernel, has
  298 lines and is the only importer of Mathlib. Of 84 qualified statements, 70 have a proof sketch as
  evidence, 13 have none and 1 rests on the literature; none has an established Lean proof. There are 14
  TikZ figures and a bibliography of 265 entries.
- The formal core: 7 of the 53 rules form a compilable fragment; parameters are not instantiated;
  contextual composition and effects have no laws; the budget is never consumed; there is no evaluator and
  no decidable checker. About 2,900 lines of formal Lean and 136 theorems stand against 153,000 words of
  prose.
- No compiler exists. The pipeline of chapter 6 and the external SMT solver are prose; the decidable
  fragment is not delimited; certificates are required at package boundaries but have no format.
- Tooling: about 45,000 lines (the Deno CI controller and its tests, CI scripts, Python), more than the
  language and its proofs together.
- Across 67 files, variants and English included, none of these terms occurs: bootstrap, self-hosting,
  metacircular, tower of languages, `#lang`, DSL, reification.

The note concludes that the specification neither prepares nor refuses a bootstrap: the subject is absent,
while its ingredients are present as constructions. That, it says, is when an evaluation is useful.

## Question 1. DSLs in the manner of Racket's `#lang`

Verdict: yes, and K7PL is better placed than Racket to do it without distorting the project, if one
criterion holds: every DSL goes through the germinal judgement. A DSL whose expansion escapes grades,
effects or layers distorts the project wherever it sits on the spectrum of integration; a DSL that declares
them extends it.

**What `#lang` gives Racket, and what it costs.** The note lists a reader separate from the expander,
expansion separate from execution, hygiene through Flatt's sets of scopes, a replaceable surface syntax,
Scribble as an internal demonstration, redefinable semantics (lazy Racket, FrTime), a type system as a
sibling language (Typed Racket), and boundaries guarded by contracts. The structural limit: writing a
language becomes cheap, keeping it alive remains the main cost. Each language needs its own editor support
and documentation; DSLs do not compose automatically; the expander is unverified code that runs at compile
time with the rights of the process. The hosted languages that live are those in the core distribution or
with an audience; many die with their only maintainer.

**What K7PL already has, and the decisive difference.** The three ingredients of `#lang` exist in a more
disciplined form: a common syntax, a hygienic expansion mechanism, and a fragment announced by a
delimiter. The difference is that macros are typed. Racket's expander is untyped code at expansion time; a
K7PL macro declares grades, types and effects, and its interface is checked. A K7PL `#lang` would be a
language delimiter above the layer delimiters: the module declares its language, the reader stays the
S-expression reader unless an extension is declared, and the DSL's expander is a set of typed and graded
macros that produce kernel terms, checked by the ordinary checker. Typing shrinks the trusted surface of
expansion but does not remove it: expansion is still computation at compile time, and its effect regime
must be settled (the second inconsistency above).

**Position by position.** K7PL already holds three positions on the spectrum: deep embedding for its own
constructions (the AST as an initial algebra indexed by scope); host with macros, for specialised
notations and wrappers; and, potentially, a standalone language through S-expressions and delimiters. The
choice is then made per DSL, not once for all:

- a domain DSL (construction constraints, business protocols): host with typed and graded macros that
  produce kernel terms and inherit the checker's metatheory. This is the recommended default.
- a DSL to analyse, optimise or verify as an object: deep embedding, with its own AST and several
  semantics; its metatheory has to be proved, and can be.
- a surface syntax for readers outside the language: its own reader. This is the costliest position,
  needs a whole tool chain, and as things stand contradicts chapter 5's refusal of reader macros.
  Qualified literals, settled in principle, are the bounded form of this opening; their content is not
  posed, and the decision lies there.

The `defmacro` wrappers, not yet posed, are the missing piece: they are the door for DSLs that the
specification itself names.

**Conditions under which DSLs do not distort K7PL**, which could be stated as criteria of the document:

1. expansion produces kernel terms, checked by the ordinary checker, never a side semantics;
2. grades, effects and layer are declared at the DSL's interface, as a macro declares its own;
3. graded hygiene holds. It is a conjecture today, so graded DSLs carry an explicit reservation until it is
   established;
4. editor information and documentation come with the definition of the language; otherwise Racket's cost
   is paid later;
5. the composition of DSLs is a question of its own, not assumed to be free. Ballantyne, King and Felleisen
   show where it rubs.

Under these five conditions, the note argues, DSLs extend K7PL: they are the form its promise of
intellectualisation takes, a platform of disciplined languages where Racket is a platform of free ones.

## Question 2. Bootstrapping the formalisation of `spec/` in K7PL

Verdict: conceivable in the long run, and even the project's natural final form, but not before K7PL has a
stable kernel, an elaborator, a module system and a renderer, that is, the minimal ecosystem. The
precedents give the exact shape: Lean with Verso, Racket with Scribble.

**What the precedents establish**, as the note reports them:

- Lean 4 is Lean reimplemented in Lean. Its whole front end is extensible because it is written in the
  language; the checking kernel in C++ is the residual base.
- Verso is the hosted documentation language: portable genres, full metaprogramming, its own documentation
  produced with Verso, a design inspired by Scribble.
- Scribble is Racket's precedent: its own reader, independent layers, several renderings.
- Coq is written in OCaml and Agda in Haskell. Not every proof assistant bootstraps, and those that do keep
  a doubled kernel.
- Never bootstrapped to the end: the trusted kernel as the final binary, always doubled by an independent
  or minimal implementation; the consistency of the theory, ruled out by Gödel; the hardware.

**What `spec/` is, and what a bootstrap would take over.** 68 files, 153,000 words of Verso prose, 84
qualified statements with no established Lean proof, a single ordinary code file, TikZ figures, a
bibliography and `SpecExt`. So the bootstrap would not translate proofs; it would change the genre of the
document. A documentation language hosted in K7PL would offer a specification genre in which definitions,
statements, obligations and evidence statuses are objects of the language, checked by its checker, with
examples elaborated by the real compiler, HTML and PDF output, and a CI that fails when a name or a status
changes. The current specification already shows what the genre is worth: its `state` and `evidence`
statuses, its taxonomy of maturity and its eleven commitments with their routes of discharge are the
semantics of that genre, written today as prose and Verso metadata. The bootstrap would make them
executable and checkable instead of declarative.

**Order and conditions.** The specification genre needs a front end, metaprogramming, modules, rendering
and editor information. It comes last as a system and first as a horizon: it presupposes everything else,
and it pays off at once in agreement between code and text. Two decisions belong to design time, not
later:

- the K7PL checking kernel keeps an independent reference implementation, in Lean or Rust, named as the
  residual base;
- the consistency of the theory is proved, if it is proved, in a system at least as strong, not in K7PL
  alone.

A valuable intermediate step comes before the full bootstrap: generate the normative tables (symbols,
constructors, rules) from one checked source, and make the prose that cites them a controlled view rather
than a copy. That is a bootstrap by data before the bootstrap by genre.

## Question 3. Proving K7PL in itself

Verdict: in the strong sense, no, and that is a theorem, not a limit of engineering. In the sense of
MetaCoq, yes: a real research programme, for which the layering supplies the natural hierarchy.

**The strong sense is ruled out.** By Gödel's second incompleteness theorem, a consistent theory that
interprets enough arithmetic does not prove its own consistency. Löb's theorem sharpens it: the reflection
instances a system proves are exactly those for statements it already proves. K7PL interprets far more
than enough arithmetic (layers, grades, deductive engine), so its internal consistency is out of reach, and
any wording that promised it would be false. No known system proves itself consistent, and none claims to:

- CakeML proves its compiler and its bootstrap in HOL4;
- CompCert proves semantic preservation in Coq, with extraction and the OCaml tool chain assumed;
- MetaCoq proves Coq's checker against its PCUIC specification, normalisation and canonicity excluded;
- Lean4Lean reimplements the Lean kernel in Lean and begins its metatheory, without completing it;
- seL4 proves its kernel against its abstract specification, with the compiler and the hardware assumed in
  the initial result.

**Three weak senses**, each conceivable, to keep apart in the specification:

1. *Correctness of the checker.* A type and grade checker written in K7PL is proved correct against the
   formal specification of the 53 rules, in Lean first, then in K7PL once its logic of properties allows
   it. Trust moves from a code base to a named theory, as MetaCoq puts it. The starting point bounds the
   work: 7 of 53 rules compilable, parameters not instantiated, no decidable checker. The formal
   specification of the rules, as an object one can prove things about, is the prerequisite, not the
   proof.
2. *Relative consistency by fragments.* Lean proves the consistency of pure layer 3, or K7PL proves that of
   a weaker fragment. The cartesian, affine and linear layering, with the polarity axis μ and ν, gives a
   hierarchy of fragments that other languages must build on purpose.
3. *Certificates.* An untrusted solver, elaborator and optimiser produce certificates that a minimal kernel
   checks, the LCF architecture. The solver's answer as a typed obligation and a typed hole already
   sketches it; the format of certificates is still to be named.

The wording to hold in the specification is relative and enumerated: correct with respect to which
specification, under which axioms, with which residual base.

## Related questions

**Reference compiler and interpreter.** Three levels, by rising cost:

- *simple self-hosting*: a K7PL compiler written in K7PL (layers 3 and 2 for the front end, layer 1 for
  strict resources), with a reproducible fixed point as its test. This is engineering and dogfooding; trust
  does not change.
- *hardened bootstrap*: diverse double compilation between the reference implementation and the K7PL one,
  comparing artefacts. It answers Thompson's attack directly, at moderate cost, with a real gain in trust.
- *verified bootstrap*: a compiler proved correct, in Lean first. This is research on the scale of CompCert
  and CakeML, whose exact scope must be stated: fragment, semantics, extraction, hardware.

K7PL's own argument: passes that declare grades, effects and budgets make part of their correctness
readable in the types before any proof. Starting point: no compiler, a pipeline in prose, a reference
interpreter assumed correct, the π-metalanguage route chosen, the debt open. The first level therefore
needs a compiler before it needs self-hosting.

**Constraint solver.** Fifth in the order of the ecosystem, once the logic of properties and the
certificates are stable. Today the SMT solver is external and in prose, the decidable fragment is not
delimited, no code calls a solver, and certificates are required without a format. The priority is not to
bootstrap the solver but to fix the certificate format and the kernel that checks it; under an LCF
architecture the solver can stay external and untrusted. A solver written in K7PL becomes interesting once
its theories (linear arithmetic, arrays, uninterpreted functions) are graded objects of the language.

**CI and tooling.** About 45,000 lines, more than the language and its proofs: this is where a bootstrap
pays back fastest in coherence and costs most in migration. The order the literature suggests: a build
and package system in K7PL first, with layer 2 for orchestration and task budgets as grades; a test engine
and the CI next, which are mechanical. The current assurance CI (register, classifier, impact surfaces) is
more demanding than the outside proposals received; a port must keep that bar instead of reinventing a
weaker one. A new trusted surface has to be named: package registry, artefact caches, provenance, that is,
Thompson's attack moved to the supply chain.

**Language server, editor, formatter, linter.** Third and fourth in the order, but decisive for DSLs: each
hosted language supplies its editor information from its definition onwards. A formatter rests on the
scope-indexed AST and on resugaring, whose limit the specification names: α-equivalence at the surface
cannot be derived from hygiene on the AST without an algebra of surface binding. Faithful pretty-printing
for an extensible syntax is a known open problem; Verso notes that colouring with regular expressions can
no longer find the keywords.

**Package manager and registry.** First, with the build system: immediate value and low risk, provided the
trust placed in the registry and the caches is named at design time, with provenance and reproducibility as
properties of the format rather than additions.

**Generated documentation.** Last as a system, first as a horizon (question 2). The specification genre in
K7PL is the final form of the documentation bootstrap; normative tables generated from one source are its
valuable intermediate step.

**Tests, oracles and model checking.** A test engine in K7PL is mechanical. Differential oracles (TLC for
the transition models, the reference interpreter for the compiler) must stay independent implementations:
they are worth having precisely because they are not bootstrapped in the same code, diverse double
compilation applied to oracles. An oracle bootstrapped inside the system it checks loses the diversity
that gives it value. Here, the note says, not bootstrapping is the right answer and should be stated as
such.

**Semantics and metalanguage.** The translation into the π metalanguage with join patterns is already a
partial semantic bootstrap: the language gives itself a constructed metalanguage and a named debt of
fidelity. The next step is the validation apparatus under Gorla's criteria and the definitions of
equivalence, a batch already identified. Beyond it, a metalanguage written and checked in K7PL, as an
instance of the psi-calculi, would inherit bisimilarity and congruence. Reflection stratified by phase and
by layer (typed reification during expansion and a journaled actor state, with no reification of
continuations or environments) is compatible with termination, resources and the static syntax. Smith's
criteria (a theory of self, causal connection, a point of view) are claimed for expansion and for the
journaled state, with the absorptions named. A complete reflective tower would contradict the three
founding choices and distort the project; stratified reflection extends it.

**The residual trusted base, which contains all the other questions.** Each bootstrapped stage names what
stays outside it: the doubled checking kernel, the consistency of the theory (proved elsewhere or assumed),
the chain that produces the kernel's binary, the registry and caches, the hardware. The note suggests the
specification keep this register as it keeps its eleven commitments: each bootstrap declared with its
residual base, its route of reduction, and what will never reduce. That, it argues, is the form of the
claim that cannot be attacked: not that everything is bootstrapped, but that each layer says what it holds
from itself and what it holds from elsewhere.

## Order, horizons and verdicts

The recommended order, read with the layers:

1. a build and package system in K7PL;
2. a test engine and the CI;
3. a language server, with information for each DSL from its definition;
4. a formatter and a linter on the indexed AST;
5. domain DSLs as typed and graded macros, with the wrappers posed;
6. a self-hosted compiler, then hardened by diverse double compilation;
7. a solver under certificates, the format first and the implementation after;
8. generated normative tables, then the specification genre in K7PL;
9. a checker proved correct against the rules, in Lean first;
10. relative consistency by fragments, layer 3 first.

Horizons: the first four are engineering as soon as a stable kernel exists; DSLs and the self-hosted
compiler belong to the development of the language itself; the specification genre, the verified compiler
and the proved checker are research, on the scale of Verso, CakeML and MetaCoq.

Verdicts by question:

- DSLs in the manner of `#lang`: yes, without distortion under the five conditions. K7PL is better placed
  than Racket because its macros are typed and graded; the permanent cost of the ecosystem must be
  budgeted.
- The formalisation of `spec/` in K7PL: yes in the long run, in the form of Lean with Verso and Racket with
  Scribble, with the external kernel and the assumed theory named at design time, and generated tables as
  the intermediate step.
- K7PL proved in itself: no in the strong sense (Gödel, Löb); yes in the three weak senses (correctness of
  the checker, relative consistency by fragments, certificates), with a relative wording and an enumerated
  base.

The note ends on this reading: K7PL's bootstrap is not a final state reached once, but a discipline by
layers. The sedimentation that structures the language also structures its bootstrap, each layer saying
what it holds from itself and what it holds from elsewhere.
