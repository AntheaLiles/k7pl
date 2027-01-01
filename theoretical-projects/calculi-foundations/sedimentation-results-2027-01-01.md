<!--
SPDX-FileCopyrightText: 2027 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Questions on the calculi settled by sedimentation, 1 January 2027 (research record)

On 1 January 2027 the author asked that the questions choosing between theories, provenances, references and
mechanisms be researched and compared instead of being put to them:

> « Il y a de nombreuses questions me demandant de faire des choix entre des théories, des provenances, des
> références et des mécanismes => toutes ces questions doivent faire l'objet d'un travail de recherche et de
> comparaison et suivre la méthodologie de sédimentation. »

This record applies the [working protocol](../sedimentation-protocol.md) to the CALC questions it takes (CALC-01 to
CALC-05, CALC-08 to CALC-10, CALC-12 to CALC-24) and to X-2 and X-3 of
[the exchange of 31 December](categories-automata-types-exchange-2026-12-31.md#questions-for-the-author). An
assistant did the research on 1 January 2027 in three parts, reading only. Each part is kept below as written, with
its headings moved down one level and local paths replaced by the commits they name.

The outcomes are positions reached by the protocol, not decisions. Each stays a dated position until the global lot
ratifies it (VOC-2026-10-26-002), and the author can reopen it with a note. A narrowed question goes back to the
author in its narrower form. Nothing in `spec/` changes, and nothing is proposed as a change to #352, which is
observed, not ratified.

Commits read: `main` `4e4a401e`; #352 `ee7cc707`; #356 `4dc3f279`; #361 `be9d1b43`; #335 `67aaf413`.

One reading of this branch differs from the third part: CALC-13 is recorded as watched, not narrowed. What is left
is the end page of one paper (243 in Crossref and OpenAlex, 242 on the author's page), a fact to read in the printed
volume (LNCS 1581), not a choice for the author.

## Contents

- [Part 1: the property logic, the temporal modalities and the figures](#part-1-the-property-logic-the-temporal-modalities-and-the-figures)
  (CALC-02 to CALC-05, CALC-15, CALC-16, CALC-22)
- [Part 2: sessions, actors, the pure fragment and the exchange](#part-2-sessions-actors-the-pure-fragment-and-the-exchange)
  (CALC-12, CALC-14, CALC-17 to CALC-21, CALC-23, CALC-24, X-2, X-3)
- [Part 3: references](#part-3-references) (CALC-01, CALC-08, CALC-09, CALC-10, CALC-13)

## Part 1: the property logic, the temporal modalities and the figures

### Sources checked

Every DOI below was resolved with OpenAlex (`resolve_references`, exact match on DOI or title). The last column says
how far the content was checked.

| Source | Identifier | Content checked |
|---|---|---|
| Kozen, « Results on the propositional μ-calculus », TCS 27(3), 1983, pp. 333–354 | 10.1016/0304-3975(82)90125-6 | Metadata only |
| Emerson and Clarke, « Characterizing correctness properties of parallel programs using fixpoints », ICALP 1980, LNCS 85, pp. 169–181 | 10.1007/3-540-10003-2_69 | Metadata and OpenAlex keywords (least and greatest fixpoint, inevitability, fair scheduling). Text not read |
| Pnueli, « The temporal logic of programs », FOCS 1977, pp. 46–57 | 10.1109/SFCS.1977.32 | Abstract |
| Emerson and Halpern, JACM 33(1), 1986, pp. 151–178 | 10.1145/4904.4999 | Metadata only |
| Emerson and Jutla, « Tree automata, mu-calculus and determinacy », FOCS 1991, pp. 368–377 | 10.1109/SFCS.1991.185392 | Abstract: « the propositional mu-calculus is equivalent in expressive power to finite automata on infinite trees » |
| Wilke, « Alternating tree automata, parity games, and modal μ-calculus », Bull. Belg. Math. Soc. Simon Stevin 8(2), 2001, pp. 359–391 | 10.36045/bbms/1102714178 | Metadata only. The URL #352 cites answered 401, and OpenAlex lists no open copy. Theorem numbers are taken from #352 and its Lean headers, not rechecked |
| Emerson, Jutla and Sistla, « On model checking for the μ-calculus and its fragments », TCS 258(1–2), 2001, pp. 491–522 | 10.1016/S0304-3975(00)00034-7 | Metadata only |
| Streett and Emerson, « An automata theoretic decision procedure for the propositional mu-calculus », Inf. Comput. 81, 1989 | 10.1016/0890-5401(89)90031-X | Metadata only |
| Janin and Walukiewicz, MFCS 1995, LNCS 969; CONCUR 1996, LNCS 1119, pp. 263–277 | 10.1007/3-540-60246-1_160; 10.1007/3-540-61604-7_60 | Metadata only |
| Dam, « CTL* and ECTL* as fragments of the modal μ-calculus », TCS 126(1), 1994, pp. 77–96 | 10.1016/0304-3975(94)90269-0 | Title and metadata. The alternation depth of the translation **was not checked**: the text could not be reached, and no abstract is indexed |
| Emerson and Lei, « Efficient model checking in fragments of the propositional mu-calculus », LICS 1986, pp. 267–278 | OpenAlex W42134522, no DOI | Metadata only |
| Cleaveland and Steffen, « A linear-time model-checking algorithm for the alternation-free modal mu-calculus », FMSD 2, 1993 | 10.1007/BF01383878 | Title |
| Bradfield, « The modal mu-calculus alternation hierarchy is strict », TCS 195(2), 1998 | 10.1016/S0304-3975(97)00217-X | Title |
| Carreiro, Facchini, Venema and Zanasi, « The Power of the Weak », ACM TOCL 21(2), 2020, art. 15 | 10.1145/3372392 | Introduction read on arXiv:1809.03896. The locator p. 15:15 is #352's and was not rechecked against the published pagination |
| Calude, Jain, Khoussainov, Li and Stephan, « Deciding parity games in quasipolynomial time », STOC 2017 | 10.1145/3055399.3055409 | Metadata only |
| Das, Hoffmann and Pfenning, « Parallel complexity analysis with temporal session types », PACMPL 2 (ICFP), art. 91, 2018 | 10.1145/3236786 | Text read on arXiv:1804.06013v1 (§3, §4.1, §4.3, §8) |
| Cave, Ferreira, Panangaden and Pientka, « Fair reactive programming », POPL 2014, pp. 361–372 | 10.1145/2535838.2535881 | Abstract |
| Bahr, Graulund and Møgelberg, « Diamonds are not forever », PACMPL 5 (POPL), 2021 | 10.1145/3434283 | Metadata. Its content is known here only from the early corpus record, not rechecked |
| Alur, Courcoubetis and Dill, « Model-checking in dense real-time », Inf. Comput. 104(1), 1993, pp. 2–34 | 10.1006/inco.1993.1024 | Metadata only |
| Lamport, « The temporal logic of actions », TOPLAS 16(3), 1994, pp. 872–923 | 10.1145/177492.177726 | Text read on the author's preprint (dated November 1993), §5.1 and §9.4 |
| Hillston, *A Compositional Approach to Performance Modelling*, CUP, 1996 | 10.1017/CBO9780511569951 | Metadata. The text was checked in the PhD thesis (Edinburgh, 1994) that OpenAlex links as the open copy: §3.3, p. 27, and §3.3.3, pp. 33–34. The book's pagination was not checked |
| Selinger, « A survey of graphical languages for monoidal categories », *New Structures for Physics*, LNP 813, pp. 289–355 | 10.1007/978-3-642-12821-9_4 | Text read on arXiv:0908.3347 (Thm 3.1, Caveat 3.2, Thm 3.12, §9). Crossref gives 2010 for both print and online; #352's entry carries 2011 (observed) |
| Joyal and Street, « The geometry of tensor calculus, I », Adv. Math. 88(1), 1991, pp. 55–112 | 10.1016/0001-8708(91)90003-P | Metadata only |
| Kelly and Laplaza, JPAA 19, 1980, pp. 193–213; Kelly and Mac Lane, JPAA 1, 1971 | 10.1016/0022-4049(80)90101-2; 10.1016/0022-4049(71)90013-2 | Metadata only |
| Delpeuch and Vicary, « Normalization for planar string diagrams… », LMCS 18(1:10), 2022 | 10.46298/lmcs-18(1:10)2022 | Metadata. #352's entry gives the arXiv version only, without this DOI (observed) |
| Caires and Cardelli, « A spatial logic for concurrency (part I) », Inf. Comput. 186(2), 2003 | 10.1016/S0890-5401(03)00137-8 | Metadata only |
| Caires and Lozes, « Elimination of quantifiers and undecidability in spatial logics for concurrency », TCS 358(2–3), 2006, pp. 293–314 | 10.1016/j.tcs.2006.01.020 | Metadata and keywords |
| Parrow, Borgström, Eriksson, Gutkovas and Weber, CONCUR 2015, LIPIcs 42, pp. 198–211 | 10.4230/LIPIcs.CONCUR.2015.198 | Metadata only |
| Dam, « Proof systems for π-calculus logics », 2003, pp. 145–212 | 10.1007/0-306-48088-3_4 | Crossref metadata |

Three quotations carry the most weight below. Each was checked in its text.

- Das, Hoffmann and Pfenning, §3 (arXiv v1, p. 1:9): « (delay ; P), which advances time by one unit », with the rule
  « proc(c, t, delay ; P) ↦ proc(c, t + 1, P) ».
- Same paper, §4.1: « ✸A is somewhat weaker than one might be used to from LTL [Pnueli 1977]. When restricted to a
  purely logical fragment, without unrestricted recursion, the usual meaning is fully restored ».
- Hillston, thesis §3.3.3, pp. 33–34: « The race condition has the effect of replacing non-deterministic branching
  (as in CCS) with probabilistic branching ». Also §3.3, p. 27: « the duration of an activity, an exponentially
  distributed random variable ».

Constraints used as postulates and axioms, all on `main`:

- P3: « aucune abstraction de K7PL ne dissimule un coût, ni de mémoire ni de temps » (`spec/Spec/C1/Postulates.lean:125`),
  and « annoncer la moyenne quand l'appelant a besoin du maximum est ce que P3 interdit » (`:276-277`).
- P4: logical replay; join choice « supprimée » by partition (`:163-185`).
- The sedimentation table and polarity axis: `spec/Spec/C1/GerminalAxiomatics.lean:827-853`, `:864-868`, `:871-878`.
  Line 877 reads « la couche 1 n'est ni $`\mu` ni $`\nu` ».
- The axis rule: « Une image qui ne vaut que sur un axe doit dire lequel » (`spec/Spec/C1/ReadingGuide.lean:178-183`).

---

#### CALC-02 — The property logic of chapter 6: a fact or a named obligation?

- **Kind.** Theory: the status of the μ-calculus anchoring of the property logic.
- **Property (step 1).** « The property logic of K7PL is a named fragment of Kozen's μ-calculus. Its syntax, its
  interpretation on the K7PL transition system, its alternation bound, and its treatment of name quantification and
  spatiality are fixed. » The layers are 1 and 2, whose executions carry interleaving, failures and journals. Layer 3
  properties reduce to termination. The axes are concurrency and polarity.
- **Candidates (step 2).**
  - *Fact*: the package's sentence « est un fragment nommé de ce calcul, alternance et quantification sur les noms
    tranchées à cet endroit » (#356 `triad-anchoring-review-package-2026-12-25.md:36`).
  - *Named obligation*: the package's own audit point, « si le fragment n'est pas encore décidé, la formulation « est
    un fragment nommé » doit passer en obligation nommée » (`:40`).
  - The host logic is Kozen 1983. The fragment options come from the literature: Hennessy–Milner, the alternation-free
    fragment, bounded alternation depth, the full calculus, the nominal and spatial extensions. They are compared
    under CALC-15.
- **Hypotheses (step 3).**
  - The fact candidate presupposes three things: a fixed labelled transition system, a selected fragment, and
    transfer of the source results to K7PL.
  - On #352, the transition system is a definition (`spec/Spec/C4/OperationalSemantics.lean:36`, `def:lts-k7pl`).
    Its execution policy is open (`wiki/calculi-foundations-execution-plan.md:157`).
  - The host logic is defined in C6 (`spec/Spec/C6/VerificationAndTestStrategies.lean:103-123`).
  - The fragment is not selected: « Deux portées demeurent à l'étude … Le choix reste ouvert » (`:332-335`), and « Ce
    précédent ne fixe pas le fragment retenu au chapitre 6 » (`spec/Spec/C1/GerminalAxiomatics.lean:866`).
- **Deposit and ascent (steps 4 and 5).**
  - The host logic is a meta-level logic over transition systems. It needs no structural rule from programs, so it
    deposits in no layer as a construct, and no ascent test applies to it.
  - The fragment must cover the transition systems of every layer it is applied to. The inclusion inverts on the
    concurrency axis (`ReadingGuide.lean:178-183`): layer 3 parallelism is deterministic, while layer 2 carries
    interleaving. A fragment that suffices for layer 3 behaviour therefore does not ascend to layer 2, where fairness
    is needed (CALC-15).
  - The fragment cannot be fixed from one layer and asserted for all of them. Axis: concurrency.
- **Prevalence (step 6).**
  - No postulate or axiom conflicts with either candidate.
  - What is demonstrated, on #352: Lean transcriptions of source results with their hypotheses recorded. These are
    Tarski, Lamport §5.3, Wilke's Theorems 1 and 3 and Lemmas 4 and 5, Hennessy–Milner, and an alternation-free
    separation on binary trees (`wiki/calculi-specification-evidence.md:21-99`). I read them but did not rebuild
    them. None instantiates K7PL. #352 itself says « Profile selection, runtime projection and fair-path transport
    remain open » (`wiki/calculi-foundations-execution-plan.md:162`).
  - The fact candidate would assert a selection that #352 records as not made. Its hypotheses are unmatched.
- **Evidence status (step 7).**
  - The host logic is a definition, in #352 C6.
  - The fragment is not yet a definition. The transfer of source results stays an obligation for every unmatched
    hypothesis.
- **Outcome (step 8).** **Settled: obligation**, settled by sedimentation at step 7, supported by step 6. The sentence
  may name Kozen's calculus as the host logic, which is a definition. It may not state the fragment as a fact until
  CALC-15 is answered.
- **Against #352.** It agrees in substance. C6:332-335 leaves the choice open, and C1:866 says the precedent does not
  fix the fragment. C1:856 (« Le μ-calcul propositionnel de Kozen donne la logique des propriétés ») names the host
  logic, not the fragment, and is consistent with this position.

#### CALC-03 — Tree automata and parity games: a stated link or a short pointer?

- **Kind.** Reference: which source states the formula ↔ automaton ↔ game result, and where it is cited.
- **Property (step 1).** The claim « points fixes de formules, automates d'arbres et jeux de parité sont trois
  présentations du même contenu, et le model checking du μ-calcul est équivalent à la résolution de jeux de parité »
  (#356 `triad-anchoring-review-package-2026-12-25.md:36`) must be supported by primary results, cited where used.
- **Candidates (step 2).**
  - *Stated link*: the theorems are stated with their hypotheses at the point of use.
    - Wilke 2001, Theorem 1 (formula → alternating tree automaton) and Theorem 3 (acceptance ↔ winning strategy in the
      parity game), as #352 states them (`spec/Spec/C6/VerificationAndTestStrategies.lean:271-315`).
    - Emerson and Jutla 1991, for expressive equivalence in both directions (abstract checked).
    - Janin and Walukiewicz 1995, automata for the μ-calculus.
    - Emerson, Jutla and Sistla 2001, model checking and its fragments (metadata only).
    - Streett and Emerson 1989, the automata-theoretic decision procedure.
  - *Short pointer*: one sentence with a key.
- **Hypotheses (step 3).**
  - Wilke Thm 1: positive formulas with negation on atoms. Thm 3: finite automaton, pointed Kripke structure; worlds
    may be infinite in number (`wiki/calculi-specification-evidence.md:99`).
  - « Three presentations of the same content » also needs the converse, automaton → formula (Emerson and Jutla
    1991).
  - « Model checking equivalent to parity games » needs reductions in both directions. Only one is transcribed on
    #352.
- **Working-hypothesis reading.** A reference is the primary source that states the exact result used, cited where it
  is used.
  - The result is used in C6 as the semantics of verification.
  - Chapter 1 uses nothing from it, so a link there would be a claim without a use.
  - The layer is that of the borrowed mechanism, the verification of layer 1 and 2 transition systems. Axis:
    concurrency.
- **Prevalence (step 6).**
  - No conflict.
  - What is transcribed on #352, with hypotheses recorded: Thm 1 by structural compilation, and Thm 3 with equation
    (69) (`proofs/Metatheory/WilkeCompiler.lean`, `Wilke.lean`). The Lean header gives pp. 381–382. I found no
    `sorry`, `admit`, `axiom` or `native_decide` in these files, and did not rebuild them.
  - The converse direction and the solver equivalence are not transcribed.
- **Evidence status (step 7).**
  - A literature result transcribed with its hypotheses matched, for abstract Kripke structures.
  - Not instantiated for K7PL: « Le résultat ne fournit ni stratégie calculée ni interprétation des chemins équitables
    du langage » (C6:315).
- **Outcome (step 8).** **Settled: stated link, at the point of use (chapter 6)**, settled by sedimentation through the
  reference working hypothesis.
  - The link states only the directions used: Wilke Thm 1 and Thm 3.
  - The full « trois présentations » claim is stated only if the converse is cited (Emerson and Jutla 1991) where it is
    used.
  - Chapter 1 needs neither. Whether it carries a pointer is a placement question and stays with the author.
- **Against #352.** It agrees. The link is stated in C6:271-330 with the directions used, and C1 carries no
  automata sentence.

#### CALC-04 — Permanence and eventuality as typed forms of ν and μ

- **Kind.** Theory: whether the type modalities □ and ◇ are the modal fixed points νZ.(p ∧ ○Z) and μZ.(p ∨ ○Z).
- **Property (step 1).** Under an interpretation from availability of values to state predicates, on discrete linear
  time, □ satisfies the greatest-fixed-point characterisation and ◇ the least. The layers are 1 and 2 for □ and ○,
  by `main` `spec/Spec/C3/TypingRules.lean:563-564` (« $`\Box` et $`\bigcirc` suffisent aux couches 1 et 2 »), and
  layer 2 transducers for ◇ (`spec/Spec/C4/SystemScale.lean:686-687`). Axis: polarity.
- **Candidates (step 2).**
  - (a) *Assumed correspondence of form*: on a single infinite path, G p ≡ νZ.(p ∧ XZ) and F p ≡ μZ.(p ∨ XZ). This
    fixed-point characterisation of temporal operators goes back to Emerson and Clarke 1980 (metadata and keywords
    checked) and to Kozen 1983.
  - (b) *Obligation of correspondence*: a semantic theorem for the K7PL modalities.
  - (c) Added from the literature: *definitional correspondence*, defining □ and ◇ as greatest and least
    fixed-point types over ○. Cave et al. 2014 define « a constructive variant of LTL with least fixed point and
    greatest fixed point operators in the spirit of the modal mu-calculus » and prove that strong normalisation yields
    the liveness properties derived from the types (abstract).
  - Provenance of the modalities themselves: Das, Hoffmann and Pfenning 2018. `main` attests the borrowing as « emprunt
    direct plutôt qu'analogique » (`SystemScale.lean:681-691`; the phrase is at `:690-691`).
- **Hypotheses (step 3).**
  - (a) needs discrete linear time with a successor, and an end-of-path convention. #352 shows that strong and weak
    next invert the two tests on finite paths (`C3/TypingRules.lean:515-521`; `proofs/Metatheory/FiniteModal.lean:27-60`).
  - In the source that K7PL borrows from, ◇ is **not** the LTL eventuality: « ✸A is somewhat weaker than one might be
    used to from LTL … When restricted to a purely logical fragment, without unrestricted recursion, the usual meaning
    is fully restored » (Das et al., §4.1).
  - (c) needs type formers μX.F and νX.F over ○, inside the layers where □ and ◇ live.
- **Deposit and ascent (steps 4 and 5).**
  - (c) would put a νF in layer 1 (□) and a μF in layer 2 (◇). The table puts μF in layer 3 and νF in layer 2, and
    says « la couche 1 n'est ni $`\mu` ni $`\nu` » (`GerminalAxiomatics.lean:871-878`). (c) cannot be deposited
    without revising that reading.
  - (a) deposits nowhere as a construct. It is a statement about the form of formulas and survives ascent on the
    resource axis.
  - On the polarity axis, the strong reading of ◇ needs the wait to be inductive, a μ inside layer 2, whose guarantee
    is productivity. Layer 2 admits infinite productive behaviour, so a wait postponed at every step is productive.
    #352 says the same of silent loops: « Une boucle silencieuse ne les satisfait pas par simple changement de couche »
    (#352 `GerminalAxiomatics.lean:1044`).
  - The early corpus asserted that K7PL's ◇ is the strong diamond because general recursion is excluded
    (`git show 93468086:docs/recherche/corpus.md`, lines 1074-1076). That does not follow for layer 2 as it stands.
  - *Interpretation*: the strong reading needs something that layer 2 does not supply by construction. Axis: polarity.
- **Prevalence (step 6).**
  - (c) contradicts the polarity reading of the axiomatics. Reviving it needs a revision of the axiomatics, which is
    the author's. (c) stays a comparison source for discharging (b).
  - (a) taken as *assumed*, with no obligation, transfers a result whose hypotheses are unmatched: availability to
    state predicates, the end-of-path convention, and the weak ◇ of the source. The protocol forbids that
    (`wiki/calculi-foundations-execution-plan.md:133-149` on #352).
  - (b) has no conflict.
  - What is demonstrated: only FiniteModal, on finite Boolean paths. #352 states that it « does not identify least and
    greatest fixed points on infinite or branching systems » (`wiki/calculi-specification-evidence.md:15`).
- **Evidence status (step 7).**
  - The fixed-point form on a single path is a literature result; its hypotheses are matched for state predicates
    only.
  - The K7PL correspondence is an argued assertion with unmatched hypotheses, and stays an obligation.
- **Outcome (step 8).** **Settled: obligation of correspondence**, settled by sedimentation at step 6. The form may be
  stated as an argued assertion, on discrete linear paths and with its end-of-path convention. The semantic link stays
  an obligation that names three unmatched hypotheses: the transport of availability, the convention, and the
  strength of ◇ in layer 2.
- **Against #352.** It agrees in substance: « leur rapprochement avec ces points fixes est une correspondance de forme.
  Le lien sémantique reste à établir » (#352 `C3/TypingRules.lean:512-514`). #352 does not name the weakness of ◇ in
  Das et al.; that hypothesis is added here.

#### CALC-05 — Delay as the next-step operator: bounded to step calendars?

- **Kind.** Mechanism: the domain on which ○ reads as « next ».
- **Property (step 1).** ○A means that A is available at the immediate successor instant. Layers 1 and 2, the
  calendars. Axis: effects (time).
- **Candidates (step 2).**
  - *Bounded*: ○ reads as next only on discrete step calendars.
  - *Unbounded*: the reading holds whatever the time domain.
  - Sources:
    - Das et al. §3: the delay « advances time by one unit », with t ↦ t + 1.
    - Pnueli 1977: temporal logic over discrete execution sequences (abstract).
    - Alur, Courcoubetis and Dill 1993: dense time (metadata only).
    - Lamport 1994 §5.1: « a specification Π should be invariant under stuttering ».
- **Hypotheses (step 3).**
  - « Next » needs an immediate successor. In a dense order there is none: between t and t′ > t lies (t + t′)/2. This
    is an elementary argued assertion, the same as #352's « En temps dense, aucun instant suivant ne se distingue »
    (C6:154).
  - Stuttering: a silent step that does not advance the clock breaks the identification of ○ with the transition
    system's X (#352 C6:139-140; Lamport §5.1).
- **Deposit and ascent (steps 4 and 5).**
  - ○ deposits in the discrete calendars of layers 1 and 2. On `main`, the type time is « l'ordre linéaire des
    instants », with a throughput of « un message par pas » (`SystemScale.lean:680-684`).
  - Physical time, the clock, is an injected resource that is journalled under P4 (`Postulates.lean:163-172`). It is
    not a type calendar.
  - The unbounded candidate would need a time domain that no layer defines, and on which « next » has no meaning.
  - On the effects axis the inclusion inverts (`ReadingGuide.lean:178-183`), so the image of ○ must name its axis.
- **Prevalence (step 6).**
  - No conflict for the bounded candidate.
  - The unbounded candidate fails at its own hypothesis.
  - Demonstrated on #352: a TCTL probe in dense time, where « next » is absent, with exact interval endpoints
    (`wiki/calculi-specification-evidence.md:895-915`).
- **Evidence status (step 7).**
  - The source's definition is a literature result with its hypotheses matched.
  - The link from ○ to X of the transition system is an obligation under stuttering.
  - The link from a step to a physical duration is an obligation (#352 C6:150).
- **Outcome (step 8).** **Settled: bounded** to discrete step calendars, settled by sedimentation at step 3 and
  confirmed at step 6.
- **Against #352.** It agrees: « Le délai $`\bigcirc` représente un pas suivant dans les calendriers discrets bornés
  des couches 1 et 2 ; il ne définit pas un modèle de temps continu » (#352 `C3/TypingRules.lean:522-524`; C6:149).
  - *Note on the word « bornés »*: `main` also describes calendars that are « pas bornable statiquement », where ◇
    takes over (`SystemScale.lean:686-687`). The step reading of ○ does not depend on whether a calendar is bounded.
    Whether « bornés » stays is a question of wording, for the author.

#### CALC-15 — Which fragment of the property logic, in which chapter?

- **Kind.** Theory: the fragment. The chapter follows from the reference rule. If the author wants it elsewhere, that
  is a placement question and stays with the author.
- **Property (step 1).** The least fragment that states, on the transition system of layers 1 and 2, the properties
  the specification names, with decidability on finite explicit graphs. Those properties are safety, global progress,
  response, starvation, and weak and strong fairness over step classes (#352 C6:125-255). Axes: concurrency and
  polarity.
- **Candidates (step 2).**
  - (i) Hennessy–Milner logic, without fixed points.
  - (ii) The alternation-free fragment. It contains CTL, and its model checking is linear (Cleaveland and Steffen
    1993, title).
  - (iii) Alternation depth ≤ 2: fairness and Büchi-type properties (Emerson and Lei 1986; Dam 1994). The depth bound
    was not checked in their texts.
  - (iv) The full propositional μ-calculus. Its hierarchy is strict (Bradfield 1998). Its model checking reduces to
    parity games (Wilke Thm 3; Emerson, Jutla and Sistla 2001), which are solvable in quasipolynomial time (Calude et
    al. 2017).
  - (v) Name quantification: π-μ (Dam 2003), or nominal modal logic (Parrow et al. 2015).
  - (vi) Spatial operators (Caires and Cardelli 2003).
  - Chapter: 4, where the transition system lives (`def:lts-k7pl`, #352 `C4/OperationalSemantics.lean:36`), or 6,
    where the logic is used for verification.
- **Hypotheses (step 3).** Facts I derived, as argued assertions:
  - (F1) A GF p is alternation-free on total structures. It is AG AF p = νX.(μY.(p ∨ ([*]Y ∧ ⟨*⟩⊤)) ∧ [*]X), and
    the inner μ does not mention X. *Universal* recurrence without fairness is within (ii).
  - (F2) E GF p = νX.μY.((p ∧ ⟨*⟩X) ∨ ⟨*⟩Y) puts X under μY. Carreiro et al. place it outside the alternation-free
    fragment on LTSs in general (#352 C6:183-185, p. 15:15). #352 transcribes a Lean separation on infinite binary
    trees (`proofs/Metatheory/AlternationFree.lean:123`, `:132`).
  - (F3) E FG q = μY.(νX.(q ∧ ⟨*⟩X) ∨ ⟨*⟩Y) is alternation-free.
  - (F4) « Every weakly fair path serves » has a negation containing E(GF T_a ∧ G¬served). As a schema this includes
    E GF T_a, so over arbitrary profiles it is outside (ii).
  - Consequence: (ii) suffices for safety, inevitability and universal recurrence. It does not suffice for
    fairness-conditioned liveness stated inside the logic. Lamport §9.4 records the opposite design choice: TLA does
    not express possibility properties, and that causes its authors « no concern ».
  - (i) cannot state safety on infinite runs.
  - (v) needs a permutation action, freshness and equivariance (#352 C6:337-342).
  - (vi) needs a decomposition of configurations that fixes how names, capabilities and messages in transit are
    shared. Caires and Lozes 2006 give undecidability for a spatial logic with composition and its adjunct (#352
    C6:350-355; content known from the keywords and #352's locators).
- **Deposit and ascent (steps 4 and 5).**
  - Fairness lives in layer 2, where interleaving and the scheduler are. « L'équité du planificateur … restent des
    hypothèses distinctes » (#352 C6:255).
  - *Hypothesis H-15a*, not in the literature: the polarity axis gives ν outside μ its natural shape. A productive
    layer 2 process (ν) whose every reaction terminates (μ, the layer 3 guarantee) is a νμ property, of depth 2.
  - (vi) would deposit on the resource axis, in layer 1: ⊗ read as separation, « la logique de séparation comme
    ciment » (`main` `Postulates.lean:280-285`). It does not ascend without a composition argument.
  - (v) concerns names created in layers 1 and 2 and adds nominal structure; it is not needed by any property now
    stated.
  - Ascent of (ii) from layer 3 to layer 2 fails on the concurrency axis for fairness-conditioned properties (F4).
- **Prevalence (step 6).**
  - No postulate decides. P3 does not govern the cost of compilation or verification (`main` `Postulates.lean:231-237`).
  - Demonstrated on #352: the recurrence formulas (`CarreiroRecurrence.lean`), the alternation-free separation, and a
    finite evaluator with exhaustive tests on three-state graphs (`wiki/calculi-specification-evidence.md:1756-1820`).
    Necessity on reachable K7PL profiles is open (`:1793`).
  - (i) is out: it cannot state safety.
  - (ii), (iii) and (iv) survive. On the preference to parameterise rather than add: (ii) with fairness moved into a
    fair-path semantics adds a second semantic device, while (iii) and (iv) keep one logic, with alternation depth as
    a recorded parameter. This is a preference, not a rule, so it ranks them and decides nothing.
  - (v) and (vi) are not in the base fragment. No concrete property needs (v) yet (trigger: item 7,
    `wiki/calculi-foundations-execution-plan.md:32` on #352). (vi) has unmatched composition and decidability
    hypotheses.
  - Chapter: under the reference hypothesis, the logic sits where it is used, in chapter 6, over the transition
    system of chapter 4.
- **Evidence status (step 7).**
  - F1 and F3 are elementary argued assertions.
  - F2 and F4 rest on a literature result with its hypotheses matched for general LTSs (Carreiro et al.), and on a
    Lean transcription on binary trees.
  - Necessity on K7PL profiles is an obligation.
- **Outcome (step 8).** **Narrowed.**
  - Chapter: 6 for the logic, with the transition system in 4.
  - Name quantification and spatiality are outside the base fragment, as separate extensions. Name quantification
    enters when a stated K7PL property quantifies over created names.
  - Residual question for the author: *Is scheduler fairness stated inside the property logic, or kept as an
    assumption on paths?*
    - (a) Inside: the full calculus as host, with alternation depth recorded per property; depth 2 is reached today.
    - (b) Inside, with a fixed bound: an alternation depth ≤ 2 fragment.
    - (c) Outside: an alternation-free fragment, with fairness as a fair-path semantics.
- **Against #352.** It agrees on the chapter, the open fragment, and the separate nominal and spatial targets (C6:332-355).
  #352 names only the full calculus and the alternation-free fragment (C6:333-335). The depth-2 option (b) and facts F1
  to F4 are added here.

#### CALC-16 — Per temporal modality, a guarantee or an estimate; PEPA joined or excluded?

- **Kind.** Mechanism, in two parts: the status of each modality, and PEPA as a model outside the language.
- **Property (step 1).**
  - Part 1: for each of ○, □ and ◇, does the type assert a deterministic guarantee, or does it estimate a rate?
    Layers 1 and 2. Axis: effects (time and cost).
  - Part 2: may a stochastic performance model be connected to the specification, and where?
- **Candidates (step 2).**
  - Guarantee: a deterministic calendar (Das et al., §3 and §4).
  - Estimate: exponential rates, PEPA (Hillston 1996; thesis §3.3).
  - For PEPA: joined as a separate estimation model, or excluded in writing. The wording of these options comes from
    the note, #356 `anchoring-by-calculus-2026-12-25.md:539`.
- **Hypotheses (step 3).**
  - PEPA durations are exponential (thesis, p. 27). The support is [0, ∞), so no exponential model yields a deadline.
    The #352 example gives P(T > 4) = 5e⁻⁴ ≈ 0.0916 for two phases at rate 1. I rechecked this: Erlang(2, r) has
    survival e^(−rd)(1 + rd) and mean 2/r.
  - The race « replac[es] non-deterministic branching (as in CCS) with probabilistic branching » (thesis,
    pp. 33–34).
- **Deposit and ascent (steps 4 and 5), and the working hypothesis for a mechanism outside the language.**
  - Part 1: ○ and □ deposit in the discrete calendars of layers 1 and 2. On `main`, « la seule borne de coût de la
    couche 2 est un débit déterministe » (`SystemScale.lean:676-677`). ◇ deposits where a calendar is not statically
    boundable, « l'inévitabilité sans l'échéance » (`:687`).
  - Part 2: PEPA has no layer. The author's invariants serve as constraints.
    - P3 forbids announcing a mean where a maximum is needed.
    - Under P4 the join choice is « supprimée », forced by partition (`Postulates.lean:182-185`). So the race
      semantics cannot be an execution semantics of K7PL.
    - As an external model of estimated performance, PEPA meets neither constraint, provided it is never presented as
      a bound.
- **Prevalence (step 6).**
  - Part 1: an estimate type would contradict P3 (`Postulates.lean:125`, `:276-277`). Estimates are out of the
    modalities. Per modality:
    - ○ guarantees one logical step. A physical duration needs the link from step to clock, an obligation (#352
      C6:150).
    - □ guarantees permanent availability.
    - ◇ is a qualitative guarantee without a deadline. It is neither a delay nor a rate. Its strength in layer 2 is
      the obligation of CALC-04.
  - Part 2:
    - « Joined as separate » is already the text of `main`: « il ne remplace ni l'analyse de couverture, ni la
      définition sémantique du motif, ni la preuve de raffinement » (`SystemScale.lean:452-455`).
    - It is demonstrated on #352 by an analytic estimate and a numerical check
      (`wiki/calculi-specification-evidence.md:909-913`).
    - « Excluded » demonstrates nothing, and would remove a citation from the normative text, which is the author's
      to change.
- **Evidence status (step 7).**
  - P3 is a postulate.
  - The PEPA computation is a tested property of an illustrative model, with uncalibrated rates. No runtime guarantee
    is inferred.
- **Outcome (step 8).** **Settled, both parts**, by sedimentation at step 6.
  - Part 1: **guarantee** for every modality: ○ a step, □ permanence, ◇ eventuality without deadline. No modality
    estimates a rate.
  - Part 2: PEPA is **joined**, as a separate estimation model outside the guarantee core, and excluded from the type
    modalities and the execution semantics.
- **Against #352.** It agrees: « Aucune de ces modalités ne donne de taux » (#352 C6:152), and « Ce calcul sert à
  comparer des performances. Une garantie d'échéance exige des bornes sur les durées » (#352 `SystemScale.lean:526`).
  It also agrees with `main`.

#### CALC-22 — The figures: illustration or diagrammatic calculus?

- **Kind.** Theory: whether a figure can carry proof weight as a term of a graphical language.
- **Property (step 1).** A figure proves an equation only if three conditions hold:
  1. it is a diagram of a graphical language whose coherence theorem covers the category concerned;
  2. K7PL's denotation lies in that category;
  3. the equality preserves the observation that matters.

  P1 places programs in a symmetric monoidal closed category (`main` `Postulates.lean:47-50`). The axes are resources
  and effects (the journal).
- **Candidates (step 2).**
  - *Illustration*: no proof weight.
  - *Calculus*: every figure is a diagram term.
  - *Per-figure calculus*, added: illustration by default, and a calculus where a named theorem applies.
  - Sources:
    - Joyal and Street 1991.
    - Selinger: Thm 3.1, planar monoidal, up to planar isotopy, with Caveat 3.2 (« only applies to planar isotopies
      where each intermediate diagram … remains progressive »); Thm 3.12, symmetric monoidal, up to isomorphism of
      diagrams.
    - Kelly and Laplaza 1980, compact closed.
    - Kelly and Mac Lane 1971, closed categories.
    - Delpeuch and Vicary 2022, decidable planar equivalence.
- **Hypotheses (step 3).**
  - Selinger's coherence theorems cover single-tensor notions, from monoidal to compact closed and traced. The closure
    [A ⊸ B] of a category that is not compact closed is not among them. §9 says multi-tensor languages are « beyond
    the scope » and need extra nodes.
  - By their alt texts, the 14 figures on `main` are automata, sequence diagrams, matrices, nested frames, trees, a
    pipeline and a categorical duality picture. None is presented as a string diagram with a coherence theorem
    (`grep '::::figure' spec/Spec` on `main`).
  - The author's decisions call them « illustration figures » (`main` `wiki/decisions.md:1912-1915`) and make the
    drawing authoritative over alt text (`:2077-2079`). The editorial rule reads « la prose ne porte pas seule ce
    qu'un schéma établit d'un coup d'œil » (`main` `spec/README.md:120-122`). Interpretation: this is a rule of
    presentation, not a proof status.
- **Deposit and ascent (steps 4 and 5).**
  - String diagrams for ⊗ deposit on the resource axis: disjoint resources in layer 1, the monoidal part of P1.
  - On ascent to journalled execution, the interchange law identifies the two orders of independent preparations,
    but the journal separates them. On #352: « Si chaque préparation écrit son nom, les journaux $`fg` et $`gf`
    diffèrent » (#352 `C4/UnderlyingProcessCalculus.lean:258`). There is a finite check over all 24 orders
    (`wiki/calculi-specification-evidence.md:455-458`).
  - P4 makes the journal the source of truth. Diagram equality therefore holds on the resource and denotation axis,
    not on the effects and concurrency axis, where the inclusion inverts (`ReadingGuide.lean:178-183`).
- **Prevalence (step 6).**
  - « Every figure a calculus » fails: most figures are not terms of a graphical language, and closure is not covered.
  - The journal observation is not preserved by isotopy. This is not a conflict with P4 itself, but equality under
    the journal is unmatched.
  - Illustration by default survives. A per-figure calculus survives where its hypotheses are matched. On #352 that
    is one figure, in the strict monoidal progressive fragment, with a scalar Eckmann–Hilton lemma in Lean
    (`proofs/Metatheory/StringDiagrams.lean:16`).
- **Evidence status (step 7).**
  - The coherence theorems are literature results, with hypotheses matched for the progressive planar case.
  - The execution reading is an obligation.
- **Outcome (step 8).** **Settled: illustration by default**, settled by sedimentation at step 6. A figure counts as a
  diagrammatic calculus only if all three hold:
  - it names its graphical language and cites the coherence theorem with its hypotheses matched;
  - it states the axis on which it holds, which is denotation, not the journal;
  - its execution reading is stated as an obligation.
- **Against #352.** It agrees: « Les figures illustrent le texte par défaut. La figure … porte un calcul équationnel
  dans un fragment monoïdal strict. Son interprétation comme exécution de K7PL reste ouverte » (#352
  `C4/UnderlyingProcessCalculus.lean:218-220`, with Joyal–Street and Selinger at `:250-254`).

---

### Who decides

- Nothing here changes a postulate or `spec/`.
- Two results touch the author's ground:
  - The definitional route of CALC-04 (candidate c) would need a revision of the polarity reading of the
    axiomatics, which is the author's.
  - Entering a fragment of CALC-15 into `spec/` is a normative change for the author.
- Nothing here settles anything for #350.

### Summary

| ID | outcome | option or position | deciding step | residual question |
|---|---|---|---|---|
| CALC-02 | Settled | Obligation. Kozen's calculus is the host logic, a definition; the fragment is not stated as a fact | 7, supported by 6 | — |
| CALC-03 | Settled | Stated link at the point of use (ch. 6), limited to the directions used (Wilke Thm 1, Thm 3); the converse cited only if claimed (Emerson–Jutla 1991) | reference working hypothesis | A pointer in ch. 1 is placement, for the author |
| CALC-04 | Settled | Obligation of correspondence; the form is an argued assertion on discrete paths; three unmatched hypotheses named, including Das et al.'s weak ◇ | 6 | — |
| CALC-05 | Settled | Bounded to discrete step calendars; step–clock and stuttering links are obligations | 3, confirmed at 6 | « bornés » is wording, for the author |
| CALC-15 | Narrowed | Chapter 6 over the transition system of ch. 4; names and spatiality outside the base; alternation open | 6 | Fairness inside the logic or on paths? (a) full calculus, depth recorded per property / (b) depth ≤ 2 fragment / (c) alternation-free with fair-path semantics |
| CALC-16 | Settled | Guarantee for ○, □ and ◇, no rate estimated; PEPA joined as a separate estimation model, outside types and execution | 6 (P3; PEPA demonstrated) | — |
| CALC-22 | Settled | Illustration by default; calculus only per figure, with theorem, axis and execution obligation | 6 | — |

Sources I could not check in their text:

- Wilke 2001: full text unavailable. Its theorem numbers rely on #352.
- Dam 1994 and Emerson and Lei 1986: the alternation-depth-2 content.
- Emerson, Jutla and Sistla 2001; Alur, Courcoubetis and Dill 1993; Kozen 1983; Emerson and Clarke 1980; Janin and
  Walukiewicz; Streett and Emerson; Bahr et al. 2021: content beyond metadata, abstract or keywords.
- Carreiro et al.: the published page 15:15.
- Hillston 1996: the book's pagination. The thesis text was used instead.

## Part 2: sessions, actors, the pure fragment and the exchange

Paths below are relative to the repository root. `spec/Spec/` is abbreviated to `Spec/` where the branch is named.

Every outcome below is a position reached by the protocol, not a decision. Each position that would change the text
of `spec/` (a sentence added, moved or corrected) is for the author to act on; none is proposed as an edit to #352.
Nothing here touches #350.

### Sources checked

Checked on 1 January 2027 against Crossref (`api.crossref.org/works/<doi>`), DataCite (`api.datacite.org`, for
LIPIcs and Cambridge technical-report DOIs) or OpenAlex. « Read » means I read the passage quoted; « metadata »
means only the bibliographic record was checked.

| Source | Identifier | Check | Content used |
|---|---|---|---|
| Church 1940, A formulation of the simple theory of types, JSL 5:56-68 | `10.2307/2266170` | Crossref | metadata |
| Reynolds 1974, Towards a theory of type structure, LNCS 19:408-425 | `10.1007/3-540-06859-7_148` | Crossref | metadata |
| Girard, Lafont, Taylor 1989, Proofs and Types | no DOI | OpenAlex (reviews W570316101, JSL review by Howard) | existence only; Girard's 1972 thesis not found in OpenAlex: **not checked** |
| Girard 1987, Linear logic, TCS 50:1-101 | `10.1016/0304-3975(87)90045-4` | Crossref | metadata |
| Abramsky 1993, Computational interpretations of linear logic, TCS 111:3-57 | `10.1016/0304-3975(93)90181-R` | Crossref | metadata |
| Bierman 1995, What is a categorical model of intuitionistic linear logic?, LNCS 902:78-93 | `10.1007/BFb0014046` | Crossref | metadata |
| Barr 1979, *-Autonomous Categories, LNM 752 | `10.1007/BFb0064579` | Crossref | metadata |
| Honda 1993, Types for dyadic interaction, LNCS 715:509-523 | `10.1007/3-540-57208-2_35` | Crossref | metadata |
| Honda, Vasconcelos, Kubo 1998, Language primitives…, LNCS 1381:122-138 | `10.1007/BFb0053567` | Crossref | metadata (content as quoted by #352, not read by me) |
| Caires, Pfenning 2010, Session Types as Intuitionistic Linear Propositions, LNCS 6269:222-236 | `10.1007/978-3-642-15375-4_16` | Crossref | metadata; characterised through Wadler 2012 (read) |
| Caires, Pfenning, Toninho 2016, MSCS 26:367-423 | `10.1017/S0960129514000218` | Crossref | metadata |
| Wadler 2012, Propositions as sessions, ICFP 2012:273-286 (JFP 24:384-418, 2014: `10.1017/S095679681400001X`) | `10.1145/2364527.2364568` | Crossref | read: abstract and §1 (author's PDF) |
| Jacobs 2022, A Self-Dual Distillation of Session Types, ECOOP 2022 | `10.4230/lipics.ecoop.2022.23` | DataCite (Crossref 404, the DOI is DataCite's) | read: abstract, §1-§4 headings |
| van den Heuvel, Pérez, Comparing session type systems derived from linear logic, JLAMP 142 (2025 issue) | `10.1016/j.jlamp.2024.101004` | Crossref | read: arXiv 2401.14763v3, abstract and §4.1 |
| Caires, Pérez 2017, Linearity, Control Effects, and Behavioral Types, LNCS 10201:229-259 | `10.1007/978-3-662-54434-1_9` | Crossref | metadata |
| Toninho, Yoshida 2018, Interconnectability of Session-Based Logical Processes, TOPLAS 40 | `10.1145/3242173` | Crossref | metadata |
| Marshall, Orchard 2022, Replicate, Reuse, Repeat…, EPTCS 356:1-11 | `10.4204/EPTCS.356.1` | Crossref | read: §§5.1-5.3, §6 (arXiv 2203.12875) |
| Marshall, Orchard 2024, Non-linear communication via graded modal session types, I&C 301:105234 | `10.1016/j.ic.2024.105234` | Crossref | read: Theorems 1-3, §11, « Theorem conjecture 1 » |
| Zalakain, Dardha 2021, π with Leftovers, LNCS 12719:157-174 | `10.1007/978-3-030-78089-0_9` | Crossref | metadata |
| Saffrich, Spaderna, Thiemann, Vasconcelos 2025, Borrowing from Session Types, PACMPL 9:3426-3453 | `10.1145/3763173` | Crossref, OpenAlex abstract | abstract |
| Caires, Toninho 2026, The Linear Session Abstract Machine, TOPLAS 48 | `10.1145/3819583` | Crossref | metadata |
| Plotkin, Pretnar 2009, Handlers of Algebraic Effects, LNCS 5502:80-94; LMCS 9(4:23) 2013 | `10.1007/978-3-642-00590-9_7`, `10.2168/LMCS-9(4:23)2013` | Crossref | metadata |
| de Vilhena, Pottier 2021, A separation logic for effect handlers, PACMPL 5 | `10.1145/3434314` | Crossref, OpenAlex abstract | abstract |
| Tang, Hillerström, Lindley, Morris 2024, Soundly Handling Linearity, PACMPL 8:1600-1628 | `10.1145/3632896` | Crossref, OpenAlex abstract | abstract |
| van Rooij, Krebbers 2025, Affect: An Affine Type and Effect System, PACMPL | `10.1145/3704841` | OpenAlex abstract | abstract |
| Tov, Pucella 2011, A theory of substructural types and control, OOPSLA (SIGPLAN Notices) | `10.1145/2076021.2048115` | OpenAlex abstract | abstract |
| Bruggeman, Waddell, Dybvig 1996, Representing control in the presence of one-shot continuations, PLDI:99-107 | `10.1145/231379.231395` | Crossref | metadata |
| Abadi, Cardelli, Curien, Lévy 1991, Explicit substitutions, JFP 1:375-416 | `10.1017/S0956796800000186` | Crossref, OpenAlex abstract | abstract |
| Melliès 1995, Typed λ-calculi with explicit substitutions may not terminate, LNCS 902:328-334 | `10.1007/BFb0014062` | Crossref | metadata; the counter-example read through Schack-Nielsen and Schürmann 2011 |
| Schack-Nielsen, Schürmann 2011, The λσ-calculus and strong normalization, ITU TR-2011-150 | no DOI | OpenAlex W4412285091 | read: abstract, §2, §4, §5 |
| Kesner 2009, A Theory of Explicit Substitutions with Safe and Full Composition, LMCS 5(3:1) | `10.2168/LMCS-5(3:1)2009` | Crossref, OpenAlex abstract | abstract |
| Fiore, Plotkin, Turi 1999, Abstract syntax and variable binding, LICS:193-202 | `10.1109/LICS.1999.782615` | Crossref | metadata |
| Lafont 1990, Interaction nets, POPL:95-108 | `10.1145/96709.96718` | Crossref | metadata |
| Lafont 1988, The linear abstract machine, TCS 59:157-180 | `10.1016/0304-3975(88)90100-4` | Crossref | metadata |
| Hasegawa 1995, Decomposing typed lambda calculus into a couple of categorical programming languages, LNCS 953:200-219 | `10.1007/3-540-60164-3_28` | Crossref | metadata; **content not read** |
| Lambek 1974, Functional completeness of cartesian categories | `10.1016/0003-4843(74)90003-5` | Crossref | metadata |
| Schönfinkel 1924, Math. Ann. 92:305-316; Curry 1930, Amer. J. Math. 52:509 | `10.1007/BF01448013`, `10.2307/2370619` | Crossref | metadata |
| Parrow, Victor 1998, The fusion calculus, LICS:176-185 | `10.1109/LICS.1998.705654` | Crossref, OpenAlex abstract | abstract |
| Jensen, Milner 2003, Bigraphs and transitions, POPL (SIGPLAN Notices 38:38-49) | `10.1145/640128.604135` | Crossref | metadata |
| Milner 2001, Bigraphical reactive systems: basic theory, TR-523 | `10.48456/tr-523` | DataCite | metadata |
| Milner 2009, The Space and Motion of Communicating Agents | `10.1017/CBO9780511626661` | Crossref | metadata |
| Abadi, Cardelli 1996, A Theory of Primitive Objects, I&C 125:78-102 | `10.1006/inco.1996.0024` | Crossref | metadata |
| Armstrong 2003, Making reliable distributed systems in the presence of software errors (thesis, KTH) | no DOI | OpenAlex W2138247393 | existence only; the PDF was not reachable: **content not read** |
| Armstrong 2007, A history of Erlang, HOPL III | `10.1145/1238844.1238850` | Crossref | metadata |
| Erlang/OTP 29.2.1 documentation, « Supervisor Behaviour » and « Processes » | `erlang.org/doc/system/sup_princ.html`, `…/ref_man_processes.html` | fetched 1 January 2027; **not checkable against Crossref/OpenAlex** | read: passages quoted |
| Cristian 1991, Understanding fault-tolerant distributed systems, CACM 34:56-78 | `10.1145/102792.102801` | Crossref, OpenAlex abstract | abstract only |
| Reinking, Xie, de Moura, Leijen 2021, Perceus, PLDI:96-111 | `10.1145/3453483.3454032` | Crossref, OpenAlex abstract | abstract |
| Boyland 2003, Checking Interference with Fractional Permissions, LNCS 2694:55-72 | `10.1007/3-540-44898-5_4` | Crossref | metadata |
| Tofte, Talpin 1997, Region-Based Memory Management, I&C 132:109-176 | `10.1006/inco.1996.2613` | Crossref | metadata |
| Clebsch et al. 2017, Orca, PACMPL 1 | `10.1145/3133896` | Crossref | metadata |

A literature search for a counted (graded) resumption of effect-handler continuations, beyond the one-shot /
multi-shot dichotomy, returned nothing in OpenAlex for six phrasings (« graded effect handlers continuation usage »,
« multi-shot continuations linear types effect handlers », « one-shot continuations affine types handlers »,
« quantitative types continuations resumption count », « graded coeffects effect handlers resumption »,
« substructural types continuations number of uses »). That is a bounded search, not a proof of absence.

---

#### CALC-12 — The « intuitionistic side » of the session genealogy: explicit or implicit?

- **Kind:** theory (which interpretation of linear logic K7PL's sessions sit in), with a reference part (which
  primary sources state it). Where the sentence goes in chapter 1 is a placement, left to the author (the triad
  package's Pièce 4, `calculi-foundations/triad-anchoring-review-package-2026-12-25.md:72` on #356).
- **Property (step 1):** the session fragment's typing must be read in one interpretation of linear logic,
  classical (one-sided, `*`-autonomous, CP) or intuitionistic (two-sided, rely-guarantee, πDILL/πILL), and the
  ground of that reading must be a property K7PL has. Layers: L1 and L2 (channel endpoints are linear resources of
  Δ, main `Spec/C3/ValueConstraints.lean:144`). Axis: resources (structural rules and the presence of a dualising
  negation).
- **Candidates (step 2):**
  - *Intuitionistic* (πDILL). Caires and Pfenning 2010 (Crossref, metadata). Its logic is characterised in Wadler
    2012, §1 (read): « Based on dual intuitionistic linear logic, πDILL uses two-sided sequents ».
  - *Classical* (CP). Wadler 2012, abstract (read): « this paper presents CP, a calculus in which propositions of
    classical linear logic correspond to session types » and GV with « a translation from GV into CP ».
  - The discriminating property: van den Heuvel and Pérez, abstract (read): « the locality principle (enforced by
    intuitionistic interpretations but not by classical ones) »; §4.1 (read): « Neither the intuitionistic nor
    the classical interpretation guarantee full-fledged locality through typing […] The intuitionistic
    interpretation guarantees locality for shared channels; in other words, πILL cannot type replicated receives
    on non-local channels. »
  - The encoding K7PL uses: Jacobs 2022 (DataCite; abstract read): λ̄ « is inspired by GV » and « strives to be
    minimal »; its paper does not place itself on the classical/intuitionistic divide (no occurrence found).
- **Hypotheses (step 3):** classical: a dualising object (`*`-autonomy, Barr 1979), involutive negation, full
  duality. Intuitionistic: a symmetric monoidal closed category with a linear exponential comonad (Bierman 1995,
  metadata), no negation; locality of shared channels only matters once channels are passed.
- **Deposit and ascent (steps 4, 5):** both sit in L1 on the resources axis (no contraction on endpoints). The
  classical reading needs a structure (a dualising object) that the ambient does not carry. Ascent to L2 forgets
  only linearity of the endpoint (affine, cancellable sessions, main `Spec/C3/TypingRules.lean:1375`); neither
  reading needs a retraction.
- **Prevalence (step 6):**
  - P1a (main `Spec/C1/Postulates.lean:64-65`): « _C_ est une SMCC ». Main `Spec/C3/ValueConstraints.lean:170-174`:
    « l'ambiante _C_ n'a besoin d'aucune négation. Elle reste une catégorie monoïdale symétrique close », and
    `:190-193` records the `*`-autonomy hypothesis as « Hypothèses abandonnées ». The classical reading would add a
    dualising object: an addition, where the intuitionistic reading is what P1a already gives. The intuitionistic
    reading is preferred by the last criterion of step 6 (parameterise rather than add); no postulate excludes the
    classical one outright.
  - Fact on main: the ground given in the text is the absence of delegation, `Spec/C3/ValueConstraints.lean:196-201`:
    « Cette absence de délégation situe par ailleurs K7PL sur le clivage […] Aucun message de K7PL ne transportant
    d'extrémité de canal, la localité y est satisfaite par construction : le langage se range du côté
    intuitionniste ». *Interpretation:* by van den Heuvel and Pérez §4.1, the classical/intuitionistic difference
    shows only on channels that have been received; with no channel ever received, locality holds in both readings,
    so the absence of delegation does not discriminate. The ground that does discriminate is P1a (no dualising
    object), and, if delegation is ever admitted (CALC-19), shared-channel locality.
  - The genealogy itself is mixed: the encoding follows GV through Jacobs, and GV's published logical
    correspondence is a translation into the classical CP (Wadler 2012). « L'encodage construit ici est de cette
    famille, côté intuitionniste » (package Pièce 4) attributes the side to the encoding's lineage; the sources
    attribute it to the interpretation K7PL retains, not to the encoding.
- **Evidence status (step 7):** literature results with their hypotheses matched for the criterion (locality, read)
  and for the categorical models (metadata). The claim « K7PL is on the intuitionistic side » is an argued assertion
  resting on P1a; it is not a formalised property. Main's own obligation (`:185-186`, type preservation of the
  encoding for K7PL's grammar) is untouched.
- **Outcome (step 8): Settled — explicit** (step 6: P1a gives the intuitionistic ambient; the classical reading
  adds a dualising object). The position carries a condition on the wording: the side is grounded in P1a (and
  in shared-channel locality if delegation is admitted), not in the absence of delegation, and not in the
  encoding's lineage, which passes through the classical CP. The wording is the author's.
- **Against #352:** agrees on « explicit ». #352 `Spec/C3/ValueConstraints.lean:213-214` separates « Caires et
  Pfenning en donnent une lecture intuitionniste » from « Wadler développe le rapprochement avec la logique linéaire
  classique », keeps the « ambiante sans négation » sentence (`:227-231`), and grounds the choice in shared-name
  locality (`:273`: « K7PL retient la lecture intuitionniste pour viser la localité structurelle des noms
  partagés »), with the limit from §4.1 stated at `:260-264`. This is consistent with the sources; #352 does not
  use the P1a ground.

#### CALC-14 — Which classical calculus is the reference of the pure fragment?

- **Kind:** theory, with a reference part (the calculus whose results are cited for L3).
- **Property (step 1):** the reference calculus of layer 3 is the one whose results (typing, strong normalisation,
  parametricity) transfer to L3 with the fewest hypotheses unmatched. Layer: L3, instance `eq:instance-L3`
  (Δ_ω, E = ∅, main `Spec/C1/GerminalAxiomatics.lean:747-780`). Axes: resources (structural rules) and polarity
  (μ in L3, main `:871-878`).
- **What L3 contains on main (facts):** value types with `!_r V`, `U_ε C`, `∃α.V`, `μα.V`, computation types with
  `∀α.C` and `να.C` (main `Spec/C3/TypeGrammar.lean:37-46`); rules Gen (`Λα.c`, `α ∉ fv(Δ)`) and Inst (`c[W]`)
  (main `Spec/C3/TypingRules.lean:1100-1102`), instantiation at value types, which include thunks of `∀` types;
  bidirectional typing that gives up complete Damas–Milner (main `Spec/C3/GradedSystem.lean:362-375`); termination
  of L3 is `thm:terminaison_couche_3`, under review (main `Spec/C2/AlgebrasCoalgebrasAndFixedPoints.lean:116-145`).
- **Candidates (step 2):**
  - *Simply typed λ-calculus*: Church 1940 (Crossref, metadata).
  - *System F*: Reynolds 1974 (Crossref, metadata); Girard's 1972 thesis (**not checked**, no record found);
    Girard, Lafont, Taylor 1989 (existence checked through reviews). #352 cites it at `Spec/C3/TypingRules.lean:1041-1063`
    (« Dans le système F (girardProofsTypes1989), §11.1 […] Gen et Inst en reprennent le schéma »).
  - *Girard's linear λ*: the option names no primary source. The logic is Girard 1987; a term calculus for it is
    Abramsky 1993 (both Crossref, metadata). I took these two as its sources.
- **Hypotheses (step 3):** STLC: contraction and weakening, no effect, no polymorphism, no recursive types,
  terminating. F: the same plus impredicative ∀; inductive types only by encoding. Linear λ: no contraction, no
  weakening (except under `!`), pure, terminating.
- **Deposit and ascent (steps 4, 5):** STLC and F deposit in L3 (cartesian, pure, terminating). The linear
  λ-calculus's *terms* use no rule L3 refuses and could sit there, but its *discipline and results* (each variable
  used once) are those of Δ_lin, i.e. L1 on the resources axis; cited as the reference of L3 it leaves L3's
  contraction and weakening without a counterpart. Ascent from L3 to L2 and L1 only forgets constraints
  (main `Spec/C1/GerminalAxiomatics.lean:820-821`); none of the three needs a retraction.
- **Prevalence (step 6):** no postulate or axiom conflict for any candidate. Compared by unmatched hypotheses:
  - STLC leaves ∀ (Gen/Inst), ∃, μ, ν, CBPV's `F`/`U` and grades unmatched; its results transfer only to the
    monomorphic, recursion-free sub-fragment after erasure of grades.
  - F matches ∀ and ∃ (Reynolds 1974) and contains STLC as its monomorphic instance; it leaves primitive μ/ν with
    folds and sizes, CBPV and grades unmatched (these are what `thm:terminaison_couche_3` must establish).
  - Linear λ leaves contraction and weakening, i.e. the defining rules of L3, unmatched, plus ∀ and μ.
  - Parameterise rather than add: F with ∀ absent *is* STLC, so citing F as the reference and STLC as its
    monomorphic instance is one reference parameterised, not two.
- **Evidence status (step 7):** literature results (strong normalisation of STLC and F) with hypotheses unmatched
  for L3 as a whole: an obligation, held on main by `thm:terminaison_couche_3` (under review). #352's Lean
  transcriptions concern STLC only (`wiki/calculi-specification-evidence.md:21-100` on #352: Loader, PLFA,
  Girard's SN proof for STLC).
- **Outcome (step 8): Settled — System F, with the simply typed calculus as its monomorphic instance** (step 6,
  by hypotheses left unmatched, then by parameterisation). Girard's linear λ is the reference for L1's usage
  discipline, not for the pure fragment.
- **Against #352:** partly agrees. #352 names F for Gen and Inst (`Spec/C3/TypingRules.lean:1041-1063`) but makes
  STLC « un point de comparaison après effacement des usages » for the monomorphic fragment
  (`Spec/C1/GerminalAxiomatics.lean:755-760`), and says extending it to quantification « demanderait un argument
  distinct ». The position here reverses the emphasis: F is the reference, STLC the instance where #352's
  transcriptions apply.

#### CALC-17 — Graded sessions after Marshall and Orchard: adopted, adapted or excluded; where the grade lives

- **Kind:** theory (placement of a grade in the session fragment). The word for grades (how they are written) is
  Q-FRM-205, left to the author (see the read-across below).
- **Property (step 1):** non-linear uses of sessions (reuse, replicated servers, multicast) must be typed by a
  grade without breaking the linearity of endpoints; the question is where the grade is carried: on the binding,
  on the channel, on the protocol or payload, or on the process. Layers: L1 (Δ_lin) and L2 (Δ_aff). Axes: resources
  and concurrency.
- **Candidates (step 2),** all from Marshall and Orchard 2022 (read) unless noted:
  - *Grade on the channel* (§5.1, p. 5): `forkNonLinear : ∀ {p : Protocol, s : Semiring, r : s} . {SingleAction p}
    ⇒ ((LChan p) [r] → ()) → (LChan (Dual p)) [r]`, sound only for single-action protocols: « a replicated channel
    which has more than a single action cannot be split off into many parallel uses, e.g., (ab)∗ | (ab)∗ ≢ (ab)∗ ».
  - *Grade on the server process* (§5.2, p. 6): `forkReplicate : ∀ {p : Protocol, n : Nat} . {ReceivePrefix p} ⇒
    (LChan p → ()) [0..n] → N n → Vec n ((LChan (Dual p)) [0..1])`, with the remark (p. 7): « In the intuitionistic
    linear logical propositions of Caires and Pfenning [4], this same idea is captured by a non-linear channel […]
    which yields a linear version when interacted with ».
  - *Grade on the payload* (§5.3, p. 7): `forkMulticast … {Sends p} ⇒ (Chan (Graded n p) → ()) → N n → Vec n (Chan
    (Dual p))`, « The non-linearity here is now on the payload values being sent ».
  - Status of these results: 2022 §6 (p. 8): « The next step would be to prove type safety »; 2024 (I&C, read):
    progress (Theorems 1, 2) and preservation (Theorem 3) proved for the call-by-value system with restricted
    promotion; deadlock freedom is « Theorem conjecture 1 » (§11).
  - Alternatives the literature adds: borrowing with an ordered context (Saffrich et al. 2025, abstract: « founded
    on ordered linear typing […] with an explicit operation for splitting ownership of channels »); leftover typing
    (Zalakain and Dardha 2021, metadata).
  - Main already places the grade (facts): `Spec/C1/GerminalAxiomatics.lean:151-173`, « Un canal est une ressource
    de Δ […] linéaire pour un point d'accès exclusif Chan(p), affine à contraction restreinte pour un point d'accès
    partagé SharedChan(p) » and « Un SharedChan(p) n'est pas une construction à part mais la même ressource à un grade
    admettant la contraction, et son image dans le métalangage est le service répliqué !x(y).P »; finite grades:
    « le grade fini n intervient dans une ré-invocation séquentielle » (`Spec/C4/OperationalSemantics.lean:1077-1078`)
    and « la ré-invocation d'un grade fini est le service répliqué n fois » (`Spec/C4/SystemScale.lean:531-532`).
- **Hypotheses (step 3):** §5.1 couples the usage grade to the protocol (`SingleAction p`). §5.2 needs a receive
  prefix and replicates the server in parallel. §5.3 needs `Sends p` and a new fork primitive. All three sit in a
  call-by-value Granule with promotion of channels restricted (2024, §4).
- **Deposit and ascent (steps 4, 5):** §5.2 and the payload grade deposit in L1/L2 as graded bindings: they use no
  contraction on an endpoint (each client gets a fresh `[0..1]` endpoint). §5.1 at a grade above one needs
  contraction on an endpoint carrying a protocol; it sits in no layer whose endpoints are linear or affine unless
  the protocol is a single action. Axis tested: resources.
- **Prevalence (step 6):**
  - §5.1 contradicts P2 as stated: usage is independent of the value constraint, « protocole de session » included,
    and the orthogonality « se qualifie en trois couplages nommés » (main `Spec/C1/Postulates.lean:75-92`);
    `SingleAction p` would be a fourth coupling. It also contradicts main's linear endpoints
    (`Spec/C3/ValueConstraints.lean:144`) and the single-producer ring (`Spec/C4/SystemScale.lean:536-537`: « La
    capacité d'écriture d'un canal est linéaire, de sorte qu'un anneau n'a qu'un producteur »). Adopting it would
    revise P2: the author's.
  - §5.2 is what main's text already says (grade on the binding of the access point or service; `ω` ↦ `!x(y).P`,
    finite `n` ↦ re-invocation). It is adapted, not adopted: main re-invokes sequentially where §5.2 spawns copies.
  - §5.3: a graded payload is already a value type (`!_r V`, main `Spec/C3/TypeGrammar.lean:37-46`) and can be the
    payload of a send; the multicast primitive is an addition. Parameterise rather than add keeps the payload
    grade and drops the primitive.
  - Demonstrated or transcribed: none of M&O's theorems transfers as such (CBV and restricted promotion against
    CBPV; buffered semantics; deadlock freedom only conjectured). #352 transcribes a bounded comparison
    (`wiki/calculi-specification-evidence.md:574-601` on #352, `proofs/Metatheory/GradedFork.lean`), not a transfer.
  - Observed tension on main: `Spec/C3/TypingRules.lean:1375` gives « un canal de diffusion un grade non
    contraint », a grade on the channel binding for broadcast; by §5.1 that is sound only for single-action
    protocols. Main's `SharedChan` is sound by construction only in the reading where the shared object is the
    access point whose image is `!x(y).P`.
  - Borrowing (Saffrich et al.) is a separate placement (an order on the context), left open by main
    `Spec/C3/GradedSystem.lean:427-432` (« ce document ne tranche pas »); M&O do not decide it and this card does not.
- **Evidence status (step 7):** definition (main's placement in C1) plus literature results with hypotheses
  unmatched. Obligations: type preservation and progress for graded access points in CBPV with sequential
  re-invocation; deadlock freedom (open in the literature too).
- **Outcome (step 8): Settled — adapted** (step 6: P2 excludes the channel grade; parameterisation keeps the payload
  grade without the multicast primitive). The grade lives on the binding in Δ of the access point or service
  (Caires–Pfenning shared channels, M&O §5.2), never on an endpoint carrying a multi-action protocol; payload grades
  are ordinary `!_r V`.
- **Against #352:** differs. #352 leaves placement open (« No grade placement has been adopted », evidence
  `:574-601`; `Spec/C3/GradedSystem.lean:480-509`). The position here settles it to the placement main's chapter 1
  already writes.
- **Read-across to Q-FRM-205 (#335):** the semantics puts usage on the binding, not in the protocol type. That is
  compatible with options A and C of Q-FRM-205 (properties on the binding) and with B only if the graded type is
  read as the binding's modality, not as part of the protocol. The writing stays the author's.

#### CALC-18 — Actors: define or exclude links, monitors, strategies and a fault model?

- **Kind:** mechanism (what the specification must define about failure and supervision). Where the restart
  policy is written (Q-FRM-209) is the word, left to the author.
- **Property (step 1):** a failure in L1 must be an event K7PL can journal and replay, and a restarted actor must
  reconstruct its logical state from the journal. Layer: L1 (and L2 for mailboxes). Axes: concurrency and effects.
- **Candidates (step 2):**
  - *Erlang/OTP* (documentation 29.2.1, fetched 1 January 2027, not checkable against Crossref/OpenAlex):
    « Links are bidirectional and there can only be one link between two processes »; « Monitors are
    unidirectional »; « A supervisor is responsible for starting, stopping, and monitoring its child processes »;
    strategies `one_for_one` (« only that process is restarted »), `one_for_all`, `rest_for_one`; « The
    supervisors have a built-in mechanism to limit the number of restarts which can occur in a given time
    interval »; « start defines the function call used to start the child process ». Armstrong 2003 (existence
    checked, content not read) and Armstrong 2007 (metadata) as designers' sources.
  - *Failure models*: Cristian 1991 (abstract: « basic concepts that can be used to explain the architecture of
    fault-tolerant distributed systems »; body not read).
  - *What main already defines* (facts): P4, `Spec/C1/Postulates.lean:163-172`: « En couche 1, il l'est modulo le
    journal et celui des défaillances, une machine pouvant tomber sans qu'aucun type ne l'en empêche » and « Le
    journal est la source de vérité pour la reconstruction logique de l'état »; `Spec/C3/TypingRules.lean:1529-1531`:
    « La défaillance ne se type pas. Elle se discipline, en trois temps qui existent déjà : le grade affine de la
    couche 2 autorise l'abandon, Try donne la portée de récupération, et la supervision du chapitre 4 en devient la
    politique »; `Spec/C4/OperationalSemantics.lean:220-221`: « la défaillance d'une portée de récupération est un pas
    de l'environnement […] sans défaire ce que le corps avait écrit »; `Spec/C4/SystemScale.lean:235-238`:
    heartbeats and restart policies as an option of a realisation, the progress hypotheses « explicitées dans le
    profil de déploiement »; `Spec/C5/InPractice.lean:129-130`: « un acteur redémarre à son dernier état connu ».
    Chapter 4 defines no links, monitors, strategies or restart limits (no occurrence found in `Spec/C4`).
- **Hypotheses (step 3):** OTP: restart re-applies the start function (restart from an initial state unless the
  child rebuilds it); asynchronous exit signals; links propagate termination both ways. K7PL: failure is an
  environment step, journaled; restart reconstructs from the journal and a snapshot.
- **Deposit and ascent:** mechanism outside the typed layers (failure « ne se type pas »); steps 4 and 5 are replaced
  by the author's invariants: P4 (journal of failures, reconstruction from the journal), the Try/abandon discipline
  of C3 and the recorded `daemon`/`summon` words (VOC-2026-11-04-006, #335 `wiki/questions.md:8605-8607`).
- **Prevalence (step 6):**
  - Excluding a fault model contradicts P4 (a journal « des défaillances » presupposes that a failure is a defined
    event) and main C3 `:1529-1531`, which hands the policy to a supervision chapter 4 does not yet define. Out.
  - OTP's restart, as is, restarts from the start function; P4 requires reconstruction from the journal. Adopted
    as is it contradicts a postulate; adapted (restart = reconstruction from journal and snapshot) it does not.
  - Monitors: a unidirectional failure notice is a message delivered to a mailbox after an environment step; it
    parameterises existing objects (mailbox, environment step) rather than adding a construct. Links: bidirectional
    propagation adds a termination rule between actors. Strategies and intensity: a policy over restarts, which P4
    needs journaled wherever it is decided.
  - Both placements of links/monitors/strategies survive: defined in the specification as parameters of supervision,
    or left to the deployment profile as main `:235-238` does, provided their decisions are journaled. Neither is
    demonstrated; no literature transfer applies (no K7PL proof, OTP's behaviour is documented, not proved).
- **Evidence status (step 7):** P4 and C3 are definitions/postulates; the failure step is « écrit, proposé »
  (main `Spec/C4/OperationalSemantics.lean:314-316`). Obligation: journal completeness under a failure during an
  emission (#352 `Spec/C4/ActorScale.lean:121` states the same gap).
- **Outcome (step 8): Narrowed.** The fault model is settled as « define » (step 6, P4). What remains for the author:
  *Links, monitors and restart strategies: (a) defined in the specification as parameters of supervision (a monitor
  is a failure notice in a mailbox; strategy and intensity on the orchestrator), all decisions journaled under P4;
  or (b) left to the deployment profile, the specification defining only the fault model and restart by
  reconstruction from the journal?*
- **Against #352:** consistent. #352 `Spec/C4/ActorScale.lean:111-113` states that P4 « exige cette reconstruction à
  partir du journal » and that the choice « reste à relier au modèle de panne de K7PL »; its exclusion (`:115`: « Le
  profil à deux clauses exclut les liens, moniteurs, arbres, stratégies et seuils de supervision ») is scoped to one
  profile, not to the language. A language-wide exclusion of the fault model would not survive step 6.
- **Read-across to Q-FRM-209 (#335):** the research does not choose between A (on the daemon), B (in a supervisor)
  and C (both). It constrains all three: restart means reconstruction from the journal, not a re-run of the start
  function, and the restart limit and strategy decisions must be journaled. Option (b) above keeps Q-FRM-209 a
  deployment-profile matter; option (a) makes its answer part of the specification.

#### CALC-19 — Delegation: an assumed absence or an open choice?

- **Kind:** theory (whether session endpoints may be transmitted).
- **Property (step 1):** either no message carries a session endpoint, with a criterion preserved by reduction, or an
  endpoint is transferred linearly, with unique ownership through transit, failure and replay. Layers: L1 and L2.
  Axes: resources and concurrency.
- **Candidates (step 2):**
  - *Delegation as primitive*: Honda, Vasconcelos and Kubo 1998 (Crossref, metadata; #352 reports their `Pass`,
    `Spec/C3/ValueConstraints.lean:209`: « Cette opération définit la délégation dans leur calcul »). In the
    linear-logic readings channel passing is native: output in πDILL and CP sends a channel (Wadler 2012, §1,
    read).
  - *Locality under delegation*: van den Heuvel and Pérez §4.1 (read): the intuitionistic reading forbids replicated
    receives on received channels, not simple receives.
  - *Absence*: no published source needed; a K7PL criterion on payloads.
- **Facts on main:** `Spec/C3/ValueConstraints.lean:192`: « K7PL n'ayant pas de délégation de session »; `:199-200`:
  « Aucun message de K7PL ne transportant d'extrémité de canal ». But `Spec/C3/TypingRules.lean:1380` puts
  `Chan S` among values, and Send (`:1405`) types its payload `v̄ : V̄` with `m[V̄] ⊑ E`, no restriction excluding
  `Chan S`. `Spec/C4/MetalanguageSortSystem.lean:466-467` and `:533-535` state that the session relation does not
  treat delegation. The absence is asserted, not enforced by main's rules.
- **Hypotheses (step 3):** exclusion: a payload-admissibility predicate over value types, recursive through pairs and
  sums; a value of type `U_ε C` can capture an endpoint without showing it in its type (*interpretation*, from the
  grammar at `Spec/C3/TypeGrammar.lean:37-46`), so the predicate must reach captured resources. Transfer: the
  linear split `Δ₁ + Δ₂` of Send already moves a linear payload; what is missing is ownership in transit, under
  failure (P4, L1) and replay.
- **Deposit and ascent (steps 4, 5):** both sit in L1/L2 on the resources axis; neither needs a retraction.
- **Prevalence (step 6):** no postulate conflict for either. Exclusion adds a premise to Send (an addition) and
  needs a preservation proof. Transfer adds nothing to the typing rule but adds transit and recovery semantics, and
  makes the intuitionistic reading load-bearing (locality of shared names, CALC-12). Demonstrated: neither for
  K7PL; the literature results on delegation (CP 2010, Wadler 2012, Jacobs 2022 with first-class channels) assume
  synchronous or failure-free settings, unmatched against K7PL's asynchronous mailboxes and failure journal.
- **Evidence status (step 7):** argued assertion on main, contradicted by main's own grammar; obligations on both
  sides.
- **Outcome (step 8): Narrowed.** « Assumed absence » does not survive as written, since main's rules do not exclude
  `Chan S` from payloads. Residual question: *(a) exclusion, with a payload criterion, captured resources included,
  to be proved preserved by reduction; or (b) controlled linear transfer, with ownership through transit, failure
  and replay to be established?* Until answered, the status is « open ».
- **Against #352:** agrees with #352's specification (`Spec/C3/ValueConstraints.lean:251-258`: « Le choix entre
  exclusion de la délégation et transfert linéaire contrôlé reste ouvert », with the same observation on `Chan S`
  and Send at `:253-255`). The roadmap tick (#352 `wiki/calculi-foundations-roadmap.md:404`, conditional « if that
  is the choice ») and « The author deferred delegation » (`:401`) are #352's records; I found no author statement
  on delegation in #335 `wiki/questions.md`, `decisions.md`, `research.md` or in #356 `calculi-foundations/`.

#### CALC-20 — Multiple continuations: the exclusion only, or graded resumption as a result too?

- **Kind:** theory.
- **Property (step 1):** a captured continuation is resumed at most as many times as the resources it captures
  allow, and the frame rule survives. Layers: L2 and L1 (effects and handlers live there; L3 has E = ∅). Axes:
  effects and resources.
- **Candidates (step 2):**
  - *Exclusion* (main `Spec/C1/GerminalAxiomatics.lean:290-303`, grounded in de Vilhena and Pottier 2021: « la règle
    de cadre n'y survit pas »). Supporting literature: Tang et al. 2024 (abstract): « effect handlers allow
    continuations to be discarded […] or invoked more than once […] This mismatch leads to soundness bugs », fixed by
    « control-flow linearity as a means to ensure that continuations are used in accordance with the linearity of any
    resources they capture »; van Rooij and Krebbers 2025 (abstract): « multi-shot effects break key rules of
    reasoning » and track one-shot use with affine types; Tov and Pucella 2011 (abstract): control effects « may
    delete or duplicate portions of the stack ».
  - *Graded resumption as a result*: the 25-Dec note's opportunity (`calculi-foundations/anchoring-by-calculus-2026-12-25.md:133`
    on #356): « La reprise graduée, un handler qui rejoue au plus n fois selon le grade […] l'énoncer comme telle
    transforme une exclusion en résultat ». No published source found (search above). #352 ran an original
    sequential-counter experiment (`tools/ci-controller/tests/graded_resumption_test.ts`; evidence `:1096-1132`),
    a test, not a proof, and states (`Spec/C1/GerminalAxiomatics.lean:319`) « Ce gestionnaire expérimental dépasse
    la frontière retenue dès qu'il reprend deux fois la même capture ».
- **Hypotheses (step 3):** a resumption count `n ≥ 2` needs contraction on the capture, and the captured environment
  scaled by `n`.
- **Deposit and ascent (steps 4, 5):** a capture bound affinely in L2 admits zero or one resumption (one-shot, the
  Affect discipline); in L1 exactly one. Two or more need contraction on a capture inside an effectful layer; L3
  admits contraction but has no effects. As a layer-level rule, `n ≥ 2` deposits nowhere. Through chapter 3's
  interval modalities (main `Spec/C1/GerminalAxiomatics.lean:858-862`) it could be written as a parameter, but only
  if the captured environment is at a grade that scales; that condition is unproved. Axis tested: resources.
- **Prevalence (step 6):** multi-shot resumption over exclusive resources contradicts the separation reading of P1
  (main `Spec/C1/Postulates.lean:279-283`: « cette lecture n'est pas ajoutée à P1 : elle en est la traduction
  directe »), through de Vilhena and Pottier. Graded resumption restricted to duplicable captures contradicts no
  postulate but contradicts chapter 1's exclusion as written (the author's text). Demonstrated: the exclusion's
  ground is published (de Vilhena–Pottier, Tang et al.); graded resumption has neither a proof nor a transcription.
- **Evidence status (step 7):** exclusion: argued assertion with literature matched (frame rule, control-flow
  linearity). Graded resumption: hypothesis; #352's test is a tested property of a TypeScript model, not of K7PL.
- **Outcome (step 8): Settled — exclusion only** (step 6: the « both » candidate has no demonstration, and stating
  an unproved rule as a result would turn a hypothesis into a claim). Graded resumption is recorded « à surveiller
  dans la littérature »; next trigger: a published typing rule for counted resumption with preservation under
  substitution, or a K7PL proof that a capture at grade `n` with its environment scaled by `n` preserves the frame
  rule.
- **Against #352:** agrees: #352 keeps the exclusion (`Spec/C1/GerminalAxiomatics.lean:300`) and labels its
  comparison « expérimental ».

#### CALC-21 — Conditional absences (combinatory logic, fusion, bigraphs, ς, κ): situate or state?

- **Kind:** reference (when a calculus is cited, and how).
- **Property (step 1):** a calculus enters the text where a K7PL claim uses one of its results (working hypothesis
  for references: « the primary source that states the exact result used, cited where it is used ») or where K7PL
  borrows an element from it (F-X1, F-L4; #361 `theoretical-projects/benchmark/README.md:678-702`). Otherwise at
  most its absence is stated, when a reader would expect it or a homonymy needs it.
- **Candidates (step 2):** per calculus, the 25-Dec note sets its own condition (#356
  `anchoring-by-calculus-2026-12-25.md`): κ `:187` « Nommer κ comme candidat exact du fragment premier ordre, ou dire
  en quoi les trains s'en écartent »; CL `:201` « Une phrase de situation si la compilation sans lieurs est
  revendiquée quelque part ; sinon, absence légitime et dite en note »; ς `:215` « Une phrase d'absence dite, avec la
  désambiguïsation des trois graphies »; fusion `:427` « Une phrase de contraste si le lieur unique est discuté ;
  sinon absence dite en note »; bigraphs `:469` « Une phrase de grille de lecture si la séparation arènes et canaux
  est présentée comme principe ; sinon absence dite ». Sources: Hasegawa 1995, Lambek 1974, Schönfinkel 1924,
  Curry 1930, Parrow–Victor 1998, Jensen–Milner 2003, Milner 2001/2009, Abadi–Cardelli 1996 (all Crossref or
  DataCite, metadata; Parrow–Victor abstract read).
- **Hypotheses and working-hypothesis reading (steps 3-5):** K7PL borrows no element from any of the five (no edge
  on #361; main cites none of them). So each enters only by a result used. Checking each condition on main:
  - κ: trains are layer-3 expressions (main `Spec/C5/UniversalSExpressions.lean:187`) and include modifiers taking
    functions as operands (`:201-202`, `[add fold div length]`), so they leave a first-order fragment. *Condition
    met* (the note's either-or is satisfied by saying how trains differ). Hasegawa's content is not read by me; the
    first-order characterisation of κ is the note's and #352's.
  - CL: main's point-free notation is surface notation elaborated into the named core (`Spec/C5/ElaborationTheorem.lean:24-28`);
    no compilation without binders is claimed. *Condition not met.*
  - fusion: main discusses no single binder; « fusion » is used in its generic sense. *Condition not met.*
  - bigraphs: main does not present a place/link separation as a principle. *Condition not met.*
  - ς: unconditional absence with the σ/Σ/ς disambiguation; main has no object calculus.
- **Prevalence (step 6):** no postulate or axiom is involved. Citing a calculus whose result is not used adds a
  citation without a use; the working hypothesis excludes it. Stating an absence is kept where the note's condition
  or a homonymy calls for it.
- **Evidence status (step 7):** reading of main (facts with locators); no literature result is transferred.
- **Outcome (step 8): Settled — per calculus, by the condition** (working hypothesis for references). On main: κ
  situate (say how trains differ); CL, fusion, bigraphs and ς state the absence (ς with the disambiguation).
  Where a text makes the triggering claim, as #352's does, situating follows.
- **Against #352:** agrees in the rule, not in every instance. #352 situates κ (`Spec/C5/SpecialisedNotations.lean:51-56`),
  CL and the categorical machine (`Spec/C6/VerificationAndTestStrategies.lean:62-67`), fusion
  (`Spec/C4/UnderlyingProcessCalculus.lean:360-364`, tied to its own renaming criterion at `:358`) and bigraphs
  (`Spec/C4/SystemScale.lean`), and states ς's absence with a contrast (`Spec/C5/SpecialisedNotations.lean:298-303`:
  « K7PL n'implémente pas ce calcul d'objets »). #352 added the claims that trigger situating (renaming criterion,
  reaction contexts, CAM comparison); on main those claims are absent, so main's text calls for stated absences for
  CL, fusion and bigraphs.

#### CALC-23 — Reference counting: where the static guarantee ends

- **Kind:** theory (memory reclamation in L1). The memory words (Q-FRM-204) are the author's.
- **Property (step 1):** a linear or graded resource in L1 is released at a point fixed by its type, with a
  worst-case memory bound and no hidden cost. Layer: L1. Axis: resources.
- **Candidates (step 2):**
  - *Reference counting where sharing is graded*: Perceus (Reinking et al. 2021, abstract): « Perceus emits precise
    reference counting instructions such that (cycle-free) programs are garbage free », formalised « in a linear
    resource calculus ». Main cites it in that role: `Spec/C6/WhatTheSolverReturns.lean:350-351`: « Le comptage de
    références, que la couche 1 emploie là où le partage est gradué ».
  - *Exclusion with static release*: destructors fixed by the type (main `Spec/C3/GradedSystem.lean:315-321`);
    fractional grades for sharing (main `Spec/C1/Postulates.lean:287-290`; Boyland 2003, metadata); regions and
    arenas released whole (Tofte and Talpin 1997, metadata; main `Spec/C4/MemoryModels.lean`).
- **Facts on main (an internal contradiction):** `Spec/C1/Introduction.lean:23`: « la sûreté de la mémoire sans
  ramasse-miettes ni comptage de références »; same in `Spec.lean:50-51` and the Conclusion; `Spec/C4/MemoryModels.lean:140-141`:
  « aucun de ses niveaux ne s'appuie sur un ramasse-miettes ou un comptage de références atomique » (only atomic
  counting excluded); `Spec/C6/WhatTheSolverReturns.lean:350-351` (RC employed by layer 1).
- **Hypotheses (step 3):** RC: a runtime count decides the release point; duplication is implemented by `dup`; counts
  shared across threads need atomic operations. Static release: the release point is a consumption point in the
  type, or an arena's end.
- **Deposit and ascent (steps 4, 5):** both sit in L1 (resources axis). RC needs no structural rule L1 refuses when
  grades bound sharing, so the layers do not decide between them; the postulates do.
- **Prevalence (step 6):**
  - P3, main `Spec/C1/Postulates.lean:135-137`: « Pile, tas et arènes sont des régimes explicites, choisis par des
    grades de ressource […] plutôt que délégués à un mécanisme implicite ». Main's reading of P3 in chapter 3,
    `Spec/C3/GradedSystem.lean:315-321`: the destructor's execution « est fixée par la structure du type et non par
    une politique d'exécution […] Seul le premier réalise P3 ». A runtime count decides release by execution, not
    by the type: RC contradicts P3 as main reads it. Out.
  - The introduction's requirement excludes RC outright (a design requirement, not a postulate). Exclusion agrees
    with P3, the Introduction, `Spec.lean` and the Conclusion; only C6 `:350-351` and the word « atomique » in C4
    `:141` dissent.
  - What exclusion leaves: a grade bounds uses; it does not count live pointers. Graded sharing in L1 then needs a
    static release point (recombination of fractions, the end of an arena, an explicit give-back). Unproved.
- **Evidence status (step 7):** P3 is a postulate; the destructor/finaliser distinction is an argued assertion with
  its source (Munch-Maccagnoni, cited at main `Spec/C3/GradedSystem.lean:320`). Obligation: a static release point for every graded sharing
  admitted in L1.
- **Outcome (step 8): Settled — exclude** (step 6, P3). The static guarantee ends at grade-bounded uses and
  type-fixed destructors; whatever a grade does not fix must be released by structure (fractions, arenas, explicit
  give-back), not by a count. Correcting main's contradictory sentences (C6 `:350-354`, C4 `:141`) is a change to
  `spec/`: the author's.
- **Against #352:** agrees. #352 `Spec/C6/WhatTheSolverReturns.lean:361-368`: « La couche 1 doit assurer le partage
  gradué sans ramasse-miettes ni comptage de références. Un grade borne des usages. Il ne recense pas les pointeurs
  encore vivants »; `Spec/C4/MemoryModels.lean:159`: « même local et non atomique ».
- **Read-across to Q-FRM-204 (#335):** exclusion is compatible with all three options (A explicit `free`, B drop at
  block end, C arenas given back whole); all three are static. It does not choose among them. The card's own
  objection to B (« an affine rule inside a linear layer ») is a point for the author under P3 and the layer
  instances, not decided here.

#### CALC-24 — Keep the « explanation by scope index » for avoiding the λσ defect?

- **Kind:** theory (what avoids Melliès's non-termination in K7PL's treatment of substitution).
- **Where the explanation lives (fact):** main never cites λσ or Melliès. The explanation is the 25-Dec note's:
  « La réponse existe, index de portée, mais le précédent n'est pas cité » and « Citer λσ et Melliès comme borne que
  la construction par index évite » (#356 `anchoring-by-calculus-2026-12-25.md:143-145`). Main's substitution is a
  metasubstitution on a scope-indexed AST (`Spec/C5/SpecialisedNotations.lean:206-230`, `thm:hygiene`, under review,
  proof sketch).
- **Property (step 1):** every reduction of K7PL's substitution machinery terminates on source terms that are
  strongly normalising. Layers: L3 for the core; the macro level (C5) for expansion. Axis: polarity (termination).
- **Candidates (step 2):**
  - *Keep*: the scope index explains the avoidance.
  - *Reformulate*: the avoidance comes from substitution not being reified in the core (a meta-level operation defined
    by structural recursion on the initial algebra of a binding signature, Fiore–Plotkin–Turi 1999, metadata); the
    scope index gives capture-freedom, a different property.
  - *Leave open*.
  - Literature: Abadi et al. 1991 (abstract: « substitutions are manipulated explicitly »); Melliès 1995 (metadata).
    Schack-Nielsen and Schürmann 2011 (read), §2: « Mellies showed in [Mel95] that the simply typed term
    λv.(λx.(λy.y)((λz.z)x))((λw.w)v) has an infinite reduction sequence in λσ »; their cure is a restriction of a
    congruence rule (« we show how to circumvent Mellies counter-example to strong normalization by a slight
    restriction of the congruence rules », abstract), and they keep « length-of-contexts as an intrinsic property of
    terms and substitutions » (§4) for confluence, not for termination. Kesner 2009 (abstract): a calculus with
    « full composition […] preservation of beta-strong normalisation ».
- **Hypotheses (step 3):** the counter-example needs reified substitutions with composition and an unrestricted
  congruence rule under closures; it occurs on a *typed* term, whose λσ derivation indexes terms and substitutions
  by contexts.
- **Deposit and ascent (steps 4, 5):** the core's metasubstitution is structural recursion, terminating by
  construction on finite trees; it belongs to L3's termination door. A reified, composable substitution would be a
  rewrite system whose termination is a separate obligation. No retraction involved.
- **Prevalence (step 6):** demonstrated against « keep »: the Melliès term is typed and its λσ reduction carries a
  context index (de Bruijn indices are a scope index), yet it loops; Schack-Nielsen and Schürmann keep context
  lengths intrinsic and still need the congruence restriction. #352 formalises the witness in Lean
  (`proofs/Metatheory/ExplicitLoop.lean:139-141` on #352, `fails_preservation : STLC.SN source ∧ ¬ Acc … (erase
  source)`; its term type is not scope-indexed; I read the file but did not run it). The index alone does not
  explain the avoidance. « Leave open » applies only to a future reified substitution, which main does not have.
- **Evidence status (step 7):** literature result with hypotheses matched (the counter-example's typed setting);
  #352's Lean statement is a formalised property on #352, not on main. `thm:hygiene` remains a proof sketch.
- **Outcome (step 8): Settled — reformulate** (step 6, by what is demonstrated). The core avoids Melliès's defect
  because substitution is not reified; the scope index makes capture inexpressible; any reified substitution
  (macro expansion with composable substitutions included) must prove simulation, confluence and preservation of
  strong normalisation separately, with λσ/Melliès as the bound and Kesner's λex as a published positive case.
- **Against #352:** agrees on the negative part (« Scope alone does not force the intended injection », evidence
  `:1059-1064`; `Spec/C5/SpecialisedNotations.lean:322`: « L'index de portée ne fournit pas cette mesure ») and on
  the obligation for reified substitutions (`:323`). #352 stops at « open »; the position here names the reason
  (non-reification), which #352 does not state.

#### X-2 — Lafont: interaction nets named as an inspiration, or Lafont categories only?

- **Kind:** provenance.
- **Property (step 1):** a provenance edge from interaction nets to K7PL holds only if a designer attests it (F-X1)
  and K7PL borrows an element from them (F-L4).
- **Candidates (step 2):** Lafont 1990, « Interaction nets », POPL (Crossref, metadata); Lafont categories as models
  of linear logic (main `Spec/C2/ExponentialComonadAndFragments.lean:43-46`, via Harington et al. 2025, and
  `:579-581`: « de sorte que _C_ n'est pas une catégorie de Lafont »); #356 `theory-sources.md:195` (row « Seely and
  Lafont categories », proposed).
- **Working-hypothesis reading:** the only attestation found is a third-party assistant's text kept in the exchange
  record (#356 `categories-automata-types-exchange-2026-12-31.md:358`, `:412`: « C'est la source conceptuelle
  directe de la composition sans cycles »), not a designer's; #361's genealogy has no interaction-net node (no
  occurrence in `theoretical-projects/benchmark/`). The mechanism it would bring, acyclic composition, is attributed
  on main to linear-logic composition (`Spec/C4/SystemScale.lean:246-252`, Toninho–Yoshida 2018: « Cette acyclicité
  n'est pas ajoutée par K7PL »), and the compiler's check is a topological sort (`Spec/C6/CompilationProcess.lean:73-76`).
  Neither F-X1 nor F-L4 holds. Lafont categories stay as what they are on main: a negative abstention.
- **Prevalence (step 6):** no postulate or axiom involved.
- **Evidence status (step 7):** facts with locators; Lafont 1990's content not read by me.
- **Outcome (step 8): Settled — Lafont categories only** (working hypothesis for provenances, F-X1 and F-L4 both
  unmet). It would reopen only if the author attested interaction nets *and* an element were borrowed from them.
- **Against #352:** agrees: #352 keeps the same two sentences (`Spec/C2/ExponentialComonadAndFragments.lean:48`,
  `:584`) and never names interaction nets.

#### X-3 — « Phase 2 » and « Phase 1.5 » in the same proof sketch on main: is #352's rewriting the reference?

- **Kind:** mechanism (which compiler pass checks acyclicity), split: the numbering to keep, and whether #352's text
  is the reference, are the author's word (merging or adopting #352 is not a research question; the author's
  31-December answers ask that #352 not be touched, #356 `calculi-foundations/README.md:214-227`).
- **Property (step 1):** the acyclicity of the wiring graph is established by one identified pass of the pipeline.
- **Facts on main:** two numberings coexist. The TikZ figure `figures/tikz/compilation-pipeline.tex:15-18`: « Phase 1 :
  Parse », « Phase 1.5 : ConfigAnalysis\\(acyclicité) », « Phase 2 : TypeCheck », « Phase 2.5 : Résolution de
  configuration ». The text: Phase 0 parsing (`Spec/C6/CompilationProcess.lean:61`), Phase 1 macros (`:63`),
  « Une passe de configuration (Phase 2) […] C'est aussi là que le tri topologique du graphe de câblage établit son
  acyclicité » (`:70-76`). The caption identifies them: « l'analyse de configuration en 1.5, qui comprend la
  vérification d'acyclicité » (`:36`). The proof sketch uses both (`Spec/C3/ValueConstraints.lean:285`, `:313`:
  Phase 2; `:292`, `:317`, `:319`: Phase 1.5), and so does chapter 4 (`Spec/C4/SystemScale.lean:375`, `:382`:
  Phase 1.5). A third referent: `Spec/C5.lean:50` puts a delimiter check « en Phase 1.5, après résolution des
  noms ». `Spec/C5/ElaborationTheorem.lean:31-32` says the figure « numérote ses onze étapes de 0 à 10 sans
  fraction », which matches the drawio source, not the TikZ figure.
- **Working-hypothesis reading (mechanism outside the typed layers):** the author's invariant is that the acyclicity
  check is a compile-time pass before typing (main `Spec/C4/SystemScale.lean:244-246`: « Le compilateur construit,
  en amont de toute exécution, le graphe de dépendances […] et le prouve acyclique »). Both numberings name the
  same pass; the C5 delimiter check is a different pass.
- **Prevalence (step 6):** no conflict; no candidate mechanism differs.
- **Evidence status (step 7):** definitions (pipeline description); the deadlock theorem itself remains under review
  with (Sim) unproved (main `Spec/C3/ValueConstraints.lean:317-320`).
- **Outcome (step 8): Settled for the mechanism** — « Phase 2 » (text) and « Phase 1.5 » (figure) are the same
  configuration pass; `C5.lean:50`'s « Phase 1.5 » is another check. Left to the author: which numbering is kept,
  and whether #352's rewriting is the reference.
- **Against #352:** agrees on the mechanism. #352 states that the figure's numbers « sont locaux au dessin »
  (`Spec/C6/CompilationProcess.lean:29-30`), maps « `ConfigAnalysis` (1.5) contrôle le câblage (2) » (`:60`),
  removes phase numbers from the deadlock sketch, and moves the delimiter check to phase 0 with « Ce contrôle se
  distingue du tri du graphe de câblage » (`Spec/C5.lean:46-48`).

---

### Summary

| ID | outcome | option or position | deciding step | residual question |
|---|---|---|---|---|
| CALC-12 | Settled | explicit; grounded in P1a (SMCC, no dualising object), not in the absence of delegation nor in the encoding's lineage | 6 (P1a; parameterise rather than add) | wording and placement in chapter 1 (author) |
| CALC-14 | Settled | System F as reference, simply typed λ as its monomorphic instance; linear λ is L1's reference, not L3's | 6 (unmatched hypotheses, then parameterisation) | — (L3 termination stays an obligation) |
| CALC-17 | Settled | adapted: grade on the binding of the access point or service (CP shared channels, M&O §5.2), payload grades as `!_r V`, channel grade (M&O §5.1) excluded | 6 (P2; parameterise rather than add) | borrowing (Saffrich) stays open on main; writing of grades is Q-FRM-205 |
| CALC-18 | Narrowed | fault model: define (P4); restart = reconstruction from journal | 6 (P4) | links, monitors, strategies: (a) defined as parameters of supervision, journaled; or (b) left to the deployment profile? |
| CALC-19 | Narrowed | « assumed absence » not enforced by main's rules (`Chan S` as payload); status open | 6 (no candidate excluded; both unproved) | (a) exclusion with a payload criterion preserved by reduction; or (b) controlled linear transfer through transit, failure and replay? |
| CALC-20 | Settled | exclusion only; graded resumption « à surveiller dans la littérature » | 6 (no demonstration for « both »; frame rule from P1) | — |
| CALC-21 | Settled | per calculus by the note's condition: κ situate; CL, fusion, bigraphs, ς state (ς with σ/Σ/ς) on main | working hypothesis for references | — |
| CALC-23 | Settled | exclude; guarantee ends at grade-bounded uses and type-fixed destructors | 6 (P3) | main's contradictory sentences (C6, C4 « atomique ») are for the author to correct; Q-FRM-204 unaffected in its choice |
| CALC-24 | Settled | reformulate: avoidance by non-reified substitution; index gives capture-freedom | 6 (demonstrated: typed, context-indexed counter-example) | — |
| X-2 | Settled | Lafont categories only | working hypothesis for provenances (F-X1, F-L4 unmet) | — |
| X-3 | Settled (mechanism) | « Phase 2 » and « Phase 1.5 » are the same configuration pass; C5's « Phase 1.5 » is another check | working hypothesis for mechanisms | which numbering to keep; whether #352 is the reference (author) |

## Part 3: references

### 0. Heads, rule and reading

**Heads read** (checked on 1 January 2027): `main` `4e4a401e`; #352 `ee7cc707`;
#356 `4dc3f279`; #361 `be9d1b43`; #335 `67aaf413`. Paths below are relative to the
repository root of the head named. `theory-sources.md` locates its mentions at #352 `36e0db34`
(`#356:theoretical-projects/theory-sources.md:16-17`); between `36e0db34` and `ee7cc707` only
`spec/Spec/C4/UnderlyingProcessCalculus.lean` changed (checked with `git diff --stat`), so those locators still
hold at `ee7cc707` outside that file.

**The rule.** Citation rule of 27 December 2026, `#356:wiki/decisions.md:847-863` (quoted as « A claim about a
language or a system cites its standard or norm where one exists, otherwise its reference scientific article or
book. » … « The levels, in order: standard or norm, reference article or book, versioned official manual, labelled
community or author specification, to establish. ») and `#356:theoretical-projects/theory-sources.md:28-33`.

**The working hypothesis for references**, `#356:theoretical-projects/sedimentation-protocol.md:98`: « A reference
is the primary source that states the exact result used, cited where it is used. » For provenances, `:96-97`:
« The edge holds when a designer attests it (F-X1) and K7PL borrows the element (F-L4). »

**Reading used throughout (interpretation).** The rule fixes the *level* of a source (norm, then article or book,
and so on). The working hypothesis fixes its *grain* (the exact result) and its *place* (the sentence that uses
it). Neither text names historical priority as a criterion. A question of the form « A, B or both » is therefore
answered sentence by sentence: a source enters where a sentence uses a result that source states, and only there.

**A pipeline fact that bears on several questions.** `scripts/biblio/biblio.py:10-11` (identical on `main` and
#352): « The full Zotero library (abstracts, local file paths, uncited entries) stays out of the repository; only
the bibliographic metadata of the works the specification cites is kept. » No orphan-entry check was found in CI
(searched in the earlier part of this work; not re-run today).

**Checks.** Every DOI below was fetched from `api.crossref.org` on 1 January 2027 and, where stated, from OpenAlex.
« Read » means the text (author copy or open version) was read; « record » means only the metadata was checked.

---

#### CALC-01 — How many citations in the triad text of chapter 1?

- Kind: reference (placement and number of citations).
- Property (step 1): each key stands at the sentence of chapter 1 that uses a result the source states; a result
  chapter 1 does not use is cited where it is used (chapters 2 to 6). The count follows from the uses; it is not
  a parameter.
- Candidates (step 2):
  1. « thirteen in three paragraphs ». Source: the package's piece 1,
     `#356:theoretical-projects/calculi-foundations/triad-anchoring-review-package-2026-12-25.md:34, 36, 38`.
     *Fact (counted):* those three paragraphs hold **18** `cite` commands over 18 keys (9 at `:34`, 6 at `:36`,
     3 at `:38`; 17 works if Milner–Parrow–Walker I and II count as one). The package's own figure, « la densité
     des citations, treize dans trois paragraphes » (`:40`, repeated `:339`), matches neither count.
  2. « the four founders, the rest at their sites ». Source: `:40`: « l'alternative est de ne citer au chapitre 1
     que Church, Milner-Parrow-Walker, Kozen et Girard, et de porter les autres citations aux pièces 4 ».
  3. (from the working hypothesis) no fixed list: cite in chapter 1 exactly the sources whose results chapter 1
     states, each at its sentence.
- Where each source's result is used (facts, #352 `ee7cc707`; `main` has no triad text and none of these keys
  except Fournet):

  | Key | Exact result used | #352 site(s) | `main` |
  |---|---|---|---|
  | `churchUnsolvableProblem1936` | effective definability by the λ-calculus: « L'ancrage du λ-calcul retient la définissabilité effective étudiée par Church en 1936. » | `C1/GerminalAxiomatics.lean:851-852` | not named |
  | `milnerCalculusMobileProcessesI1992`, `…II1992` | mobility of names; restriction binds a name | `C1/GerminalAxiomatics.lean:853-854`; `C4/UnderlyingProcessCalculus.lean:57-58` | π-calculus named without key, e.g. `C4/UnderlyingProcessCalculus.lean:26, 32, 35` |
  | `fournetReflexiveCHAMJoincalculus1996` | join patterns | `C1/GerminalAxiomatics.lean:855`; chapter 4 | cited, e.g. `C4/UnderlyingProcessCalculus.lean:36, 50` |
  | `kozenPropositionalMuCalculus1983` | the propositional μ-calculus as the logic of properties; ν/μ forms of permanence and eventuality | `C1/GerminalAxiomatics.lean:856`; `C3/TypingRules.lean:510-512`; `C6/VerificationAndTestStrategies.lean:108-109` | none |
  | `hennessyAlgebraicLaws1985` | « Sur des systèmes image-finis, l'équivalence logique caractérise la bisimilarité forte » | `C1/GerminalAxiomatics.lean:858-860`; `C4/UnderlyingProcessCalculus.lean:301-302` (« les théorèmes 2.1 et 2.2 de Hennessy et Milner ») | bisimilarity used without key, `C4/OperationalSemantics.lean:800, 832` |
  | `janinExpressiveCompleteness1996` | bisimulation-invariant MSO properties are μ-calculus-expressible | `C1/GerminalAxiomatics.lean:860-863` | none |
  | `damProofSystemsPiCalculus2003` | proof systems for π-calculus logics; decidability of closed assertions on finite-control agents | `C1/GerminalAxiomatics.lean:864-866`; `C6/VerificationAndTestStrategies.lean:344-345` | none |
  | `parigotLambdaMuCalculus1992` | λμ's μ binds a continuation name (disambiguation of μ) | `C1/GerminalAxiomatics.lean:871-872`; `:288` | none |
  | `girardLinearLogic1987` | the exponential permits weakening and contraction | `C2/ExponentialComonadAndFragments.lean:24`; `C3/GradedSystem.lean:24-25`; `C3/ValueConstraints.lean:189`; `C5/WhatAMacroDeclares.lean:48`; `C1/GerminalAxiomatics.lean:885` | named without key, `C2/ExponentialComonadAndFragments.lean:24` |
  | `levyCallByPushValue1999`, `moggiNotionsComputationMonads1991` | see CALC-09 | `C1:733`, `C3/TypingRules.lean:305-306`; Moggi `C1:539` | see CALC-09 |
  | `milnerFunctionsProcesses1992`, `hondaTypesDyadicInteraction1993`, `cairesSessionTypesIntuitionistic2010`, `wadlerPropositionsSessions2012` | lazy and call-by-value encodings; session types; their intuitionistic and classical readings; CP's AxCut | `C4/UnderlyingProcessCalculus.lean:517`; `C3/ValueConstraints.lean:206, 213, 214`; `C4/MetalanguageSortSystem.lean:370-371, 376` | session types used without these keys |
  | `plotkinAlgebraicOperations2003`, `plotkinHandlersAlgebraicEffects2009` | see CALC-08 | `C2/AlgebrasCoalgebrasAndFixedPoints.lean:547, 551-552` | see CALC-08 |

- Hypotheses (step 3): candidate 1 assumes a citation count is a design choice; candidate 2 assumes a fixed list
  of « founders »; candidate 3 assumes only the working hypothesis.
- Deposit and ascent (steps 4-5): not applicable; working-hypothesis reading for references. Each key goes to the
  sentence that uses its result.
- Prevalence (step 6): no postulate or axiom is involved. Candidate 1 fixes a number that no use determines, and
  its number is miscounted. Candidate 2's second half (« the rest at their sites ») is the working hypothesis;
  its first half (a closed list of four) is not: a chapter 1 sentence that *states* Janin–Walukiewicz or
  Hennessy–Milner is a use site of those results. Candidate 3 = candidate 2 without the closed list.
- Evidence status (step 7): counts are observed facts; the reading of the two texts is an interpretation. Whether
  chapter 1 should state the Hennessy–Milner, Janin–Walukiewicz and Dam results at all is a question of where a
  passage sits (the author's, CALC-07/CALC-11 kind), not a reference question.
- Outcome (step 8): **Settled** — option « the four founders, the rest at their sites », read as « each key at
  the sentence that uses its result », without the closed list of four. Deciding step: 6 (working hypothesis).
- Against #352: agrees. #352 cites 8 keys in `C1/GerminalAxiomatics.lean:851-866` (Church, MPW I, MPW II,
  Fournet, Kozen, Hennessy, Janin, Dam), each at a sentence that states the source's result, Parigot at `:872`,
  Girard at `:885`, and the others at their chapter 2-4 sites. Its first paragraph cites Fournet where the
  package's list had Girard; that follows the uses, not the list.

---

#### CALC-08 — Plotkin and Power: 2003 alone, or 2001 and 2003?

- Kind: reference.
- Property (step 1): the sentence that relates algebraic operations and generic effects cites the primary source
  that states that equivalence, at the level « reference article ».
- Candidates (step 2):
  1. Plotkin and Power, « Algebraic Operations and Generic Effects », *Applied Categorical Structures* 11(1),
     69-94, 2003, DOI 10.1023/a:1023064908962 (Crossref: volume 11, issue 1, pages 69-94, issued 2003-02).
     Read (author copy, Plotkin's publications page). Abstract: « In particular, we define the notion of generic
     effect and show that to give a generic effect is equivalent to giving an algebraic operation. » Its
     reference list gives the 2001 paper as « Semantics for Algebraic Operations (extended abstract) ».
  2. Plotkin and Power, « Semantics for Algebraic Operations », ENTCS 45, 332-345, DOI
     10.1016/s1571-0661(04)80970-8 (Crossref: issued 2001-11; OpenAlex W2026028037, 2001). Read as the author's
     « MFPS 17 Preliminary Version »: Theorem 5.2, then « This result shows that to give an algebraic operation
     is equivalent to giving a generic effect ». The published text was not read (ScienceDirect refused); an
     OpenAlex full-text match confirms « generic effect » in the published record.
  3. Literature-added, for the neighbouring sentence: Plotkin and Pretnar, « Handlers of Algebraic Effects »,
     ESOP 2009, LNCS 5502, 80-94, DOI 10.1007/978-3-642-00590-9_7 (key `plotkinHandlersAlgebraicEffects2009`; Crossref
     agrees with #352's record except the LNCS volume, absent from Crossref's chapter record). Read (author
     copy): « The handling construct … is interpreted using the homomorphism induced by the universal property of
     the free model. »
- Where used: #352 `C2/AlgebrasCoalgebrasAndFixedPoints.lean:547`: « Plotkin et Power relient opérations
  algébriques et effets génériques {cite "plotkinAlgebraicOperations2003"}[]. » `main`
  `C2/AlgebrasCoalgebrasAndFixedPoints.lean:602-604`, no key: « Exécuter un calcul avec ce gestionnaire est alors
  exactement le catamorphisme induit par cette algèbre : Plotkin et Power en donnent la formulation qui fonde
  cette lecture. » *Interpretation:* the result `main` uses there (handling = the morphism induced by the initial
  or free structure) is the one Plotkin–Pretnar 2009 states, not the 2001 or 2003 paper; #352 cites Pretnar for
  it at `:551-552`.
- Hypotheses (step 3): candidate 2 uses a category with finite products; candidate 1 enriches the setting and is
  the reviewed journal version. Both state the operations ↔ generic effects equivalence.
- Deposit and ascent (steps 4-5): working-hypothesis reading for references; no layer.
- Prevalence (step 6): no postulate or axiom involved. Both sources state the result; the rule's level « reference
  article » and the absence of any priority criterion select the journal version; the 2003 paper itself labels
  the 2001 paper an extended abstract. The 2001 paper would enter only at a sentence that claims priority or uses
  the non-enriched statement; no such sentence exists on either head.
- Evidence status (step 7): records checked in Crossref and OpenAlex; both texts read (author copies); the
  attribution of `main`'s handler sentence to Pretnar 2009 is an interpretation.
- Outcome (step 8): **Settled** — « 2003 ». Deciding step: 6 (working hypothesis and rule level).
- Against #352: agrees (2003 alone, ENTCS 2001 not entered). *Observation for the author, no change proposed:*
  #352 also cites `plotkinAdequacyLecture2001` at `C2/AlgebrasCoalgebrasAndFixedPoints.lean:545-546`
  (« Dans sa conférence à ETAPS, Plotkin pose la question de l'adéquation pour une signature algébrique »). Its
  record in #352's `wiki/references.json` is of type `online`, Plotkin alone, URL `etaps.org/2001/PROGRAM/PLOTKIN.html`.
  Under the rule a website only dates; a published paper with the lecture's title exists: Plotkin and Power,
  « Adequacy for Algebraic Effects », FoSSaCS 2001, LNCS, pp. 1-24, DOI 10.1007/3-540-45315-6_1 (Crossref;
  OpenAlex W1508489761, parent FoSSaCS 2001, held within ETAPS 2001). The ETAPS page gives the title « Adequacy for
  Algebraic Effects » and Plotkin as speaker. That the paper is the written form of the lecture is an inference
  from title and event, not checked further. This is not the « 2001 » of the question (which is the ENTCS paper).

---

#### CALC-09 — Levy: the paper, the book, or both?

- Kind: reference.
- Property (step 1): each sentence about call-by-push-value cites the primary source that states the result it
  uses.
- Candidates (step 2):
  1. Paper: Levy, « Call-by-Push-Value: A Subsuming Paradigm », TLCA'99, LNCS 1581, DOI 10.1007/3-540-48959-2_17
     (Crossref and OpenAlex: pages 228-243, 1999). The preprint's extracted text was unreadable (font encoding);
     title and record checked.
  2. Book: Levy, *Call-By-Push-Value: A Functional/Imperative Synthesis*, Semantics Structures in Computation 2,
     DOI 10.1007/978-94-007-0954-6 (Crossref: type book, issued 2003, publisher Springer Netherlands; OpenAlex
     W49202426, 2003). Springer's page: « © Kluwer Academic Publishers 2003 », hardcover ISBN 978-1-4020-1730-8
     published 30 November 2003. Record only.
  3. Literature-added: Levy, « Call-by-push-value: Decomposing call-by-value and call-by-name », *HOSC* 19(4),
     377-414, 2006, DOI 10.1007/s10990-006-0480-6 (Crossref and OpenAlex). Read (preprint): « We present the
     translations from CBN and CBV to CBPV. All these translations straightforwardly preserve denotational
     semantics. We also study their operational properties: simulation and full abstraction. » Levy's page calls
     it the « Expanded version of Call-by-push-value: a subsuming paradigm (Extended Abstract) ».
  4. Already on #352: Levy, « Adjunction models for call-by-push-value with stacks », *TAC* 14(5), 75-110, 2005
     (`levyAdjunctionModels2005`). Read: abstract « simple categorical semantics based on an adjunction between
     values and stacks ». Crossref holds a DOI for it, 10.70930/tac/e17sf9pc (TAC 14, 75-110, 2005), which
     #352's record does not carry.
- Where used (facts): #352 `C1/GerminalAxiomatics.lean:733` « L'appel par poussée de valeur distingue valeurs et
  calculs {cite "levyCallByPushValue1999"}[]. »; `C3/TypingRules.lean:306` « La séparation de Levy permet de
  passer une suspension comme valeur {cite "levyCallByPushValue1999"}[]. »; `C1/GerminalAxiomatics.lean:578-579`
  « Chez Levy, F ⊣ U relie valeurs et piles dans un modèle indexé par le contexte » (TAC 2005). `main`, no Levy
  key: `C1/GerminalAxiomatics.lean:557` (« K7PL retient l'appel par poussée de valeur »), `:561-562` (« Il sépare
  les valeurs des calculs et rend explicites la monade et la comonade ambiantes »), `:570-571` (« L'appel par
  poussée de valeur subsumant les deux, une architecture stratifiée peut n'en sacrifier aucune »), `:602-603`.
  `main` `wiki/bibliography-decisions.json:459-467` records the TLCA paper as « lue le 10 aout » and « La source
  du CBPV que c1 retient depuis le debut », and the thesis as « Non encore depouillee ».
- Hypotheses (step 3): the paper introduces the paradigm and its value/computation split; the book is the
  apparatus; HOSC 2006 carries the translations and their properties.
- Deposit and ascent (steps 4-5): working-hypothesis reading for references.
- Prevalence (step 6): no postulate or axiom involved. Every sentence on #352 uses the split and thunks-as-values,
  which the paper introduces; the adjunction sentence has its own source (TAC 2005). No sentence on either head
  uses a result stated only in the book. `main`'s subsumption sentence (`:570-571`, absent on #352) would use the
  subsumption result: the TLCA paper claims it in its title, HOSC 2006 carries the translations and their proofs
  of preservation; either is a paper, not the book.
- Evidence status (step 7): records checked; HOSC and TAC read; TLCA text not read (unreadable extraction),
  attribution of the split to it rests on its title, Levy's pages and `main`'s reading record.
- Outcome (step 8): **Settled** — « paper ». Deciding step: 6 (working hypothesis). Watch trigger: a sentence
  that uses a result proved only in the book (for example its stack or storage semantics) would bring the book
  in at that sentence.
- Against #352: agrees (TLCA paper; book not entered; TAC 2005 cited for the adjunction).

---

#### CALC-10 — Gorla and Walukiewicz entries now or with their own lot?

- Kind: reference.
- Property (step 1): a bibliography entry exists when and because a sentence cites it.
- Candidates (step 2):
  1. Gorla, « Towards a unified approach to encodability and separation results for process calculi »,
     *Information and Computation* 208(9), 1031-1053, 2010, DOI 10.1016/j.ic.2010.05.002 (Crossref; OpenAlex
     W2060992753). Record only; full text not indexed and not read, so « five criteria » is #352's statement.
  2. Walukiewicz, « Completeness of Kozen's Axiomatisation of the Propositional μ-Calculus », *Information and
     Computation* 157(1-2), 142-182, 2000, DOI 10.1006/inco.1999.2836 (Crossref; OpenAlex W2153364044). Record only.
- Where used: #352 `C4/UnderlyingProcessCalculus.lean:570` (« on distingue cinq critères de Gorla
  {cite "gorlaEncodability2010"}[] ») and `Conclusion.lean:64`. Walukiewicz 2000: no sentence on either head uses
  the completeness of Kozen's axiomatisation (searched « Walukiewicz », « axiomatis », « complétude » near Kozen;
  the only « Walukiewicz » on #352 is Janin–Walukiewicz 1996 at `C1/GerminalAxiomatics.lean:860`).
- Hypotheses (step 3): the package (`:333`) assumes an uncited entry « pouvant déclencher un contrôle d'orphelines
  si la CI en porte un ». Fact: the pipeline keeps only cited works (`scripts/biblio/biblio.py:10-11`).
- Deposit and ascent: working-hypothesis reading.
- Prevalence (step 6): Gorla's result is used now, so its entry is due now; Walukiewicz's is used nowhere, so an
  entry now would contradict the pipeline's stated scope.
- Evidence status (step 7): records checked; uses observed.
- Outcome (step 8): **Settled** — « now » for Gorla, « later » for Walukiewicz (with the lot whose sentence uses
  completeness). Deciding step: 6 (working hypothesis).
- Against #352: agrees (Gorla entered as `gorlaEncodability2010`, Walukiewicz not entered).

---

#### CALC-13 — The uncertain bibliographic fields (Levy, Girard, Wadler, Amadio–Dam, Plotkin–Power)

- Kind: reference (record fields).
- Property (step 1): each field of an entry matches the publisher's registered metadata (Crossref or OpenAlex);
  where the two disagree with the printed object, the divergence is stated, not resolved by guess.
- Candidates and checks (step 2), field by field. Package source: `triad-anchoring-review-package-2026-12-25.md:335`.

  | Field | Package | Check (1 January 2027) | #352 record | Position |
  |---|---|---|---|---|
  | Levy TLCA end page | « 228-242 retenues, 228-243 sur la page de l'auteur » | Crossref 228-243; OpenAlex 228-243; Springer book page « Pages 228-243 » for the chapter, next chapter « 243-257 » (Crossref too); Springer front matter TOC: Levy starts 228, Mikami–Akama 243. Levy's own page (pblevy.github.io/papers/) reads « LNCS volume 1581, pages 228-242, 1999 »; Plotkin–Power 2003's reference list gives « pp. 228–242 ». | 228--243 | **Unresolved**: registered metadata says 243, the author and the TOC chain say 242. Springer lists shared boundary pages elsewhere in the volume and not everywhere (e.g. 213-227 then 228). |
  | Levy book year | « 2003 selon la page de l'auteur … 2004 selon la citation du prix Alonzo Church 2025 » | Crossref issued 2003; OpenAlex 2003; Springer © 2003, hardcover 30 November 2003. Levy's own page reads « © Springer, 2004 ». The Church award citation was not checked. | book not entered | 2003 per registered metadata; moot while the book is not cited (CALC-09). |
  | Levy book series | « Semantic … selon la page de l'auteur, Semantics selon le prix Church » | Crossref has no series field. Springer: « Semantics Structures in Computation » (SECO, volume 2). Levy's page: « Semantic Structures in Computation ». | — | Publisher spelling « Semantics »; moot. |
  | Levy book ISBN | 1-4020-1730-8 | Springer: hardcover 978-1-4020-1730-8; Crossref lists 9789401037525 and 9789400709546 (softcover 2012, eBook) only | — | Hardcover ISBN matches Springer; moot. |
  | Girard pages | 1-101 vs 1-102 | Crossref TCS 50(1):1-101, 1987 | 1--101 | **1-101.** 1-102 has no support in the registered record. |
  | Wadler DOI | ICFP 10.1145/2364527.2364568 vs 2398856 | Crossref: proceedings-article, ICFP'12, 273-286, 2012-09-09, relation « is-identical-to » 10.1145/2398856.2364568 (SIGPLAN Notices 47(9), 273-286, 2012-10-15) | ICFP DOI, pp. 273--286 | **ICFP DOI**, consistent with the container the record names; both DOIs designate the same article. |
  | Amadio–Dam SICS R96:03 | not retained; title and ISSN diverge | Not in OpenAlex; DiVA returned 503; **not checkable**. Published version found: Amadio and Dam, « Toward a modal theory of types for the π-calculus », FTRTFT'96, LNCS, 347-365, DOI 10.1007/3-540-61648-9_50 (Crossref, ISBN 9783540616481). | not entered | Moot: no sentence on either head mentions Amadio. If one ever does, the rule's level selects the LNCS paper, not the report. |
  | Plotkin–Power ENTCS year | 2001, not 2002 | Crossref issued 2001-11; OpenAlex 2001 | not entered | **2001**; moot while not cited (CALC-08). |
  | Plotkin–Power ACS | — | Crossref ACS 11(1):69-94, issued 2003-02 | 11(1), 69--94 | agrees. |

  *Fact worth recording:* on 1 January 2027 the author's page gives the reverse of what the package attributes to
  it (pages 228-242 and year 2004), and the package's « 228-242 retenues » agrees with the author's page, not
  with Crossref. Whether the page changed after 25 December cannot be checked from here.
  *Also checked on #352's other package entries* (script comparison with Crossref): MPW I/II, Kozen, Hennessy,
  Milner 1992, Girard, Wadler, Dam, Plotkin–Power 2003, Moggi and Gorla agree; LNCS chapter records in Crossref
  carry no volume (Janin 1119, Honda 715, Caires 6269, Parigot 624, Pretnar 5502, Levy 1581): absence, not
  conflict; Church: Crossref gives only the start page « 345 »; Parigot: Crossref has no issued year.
- Hypotheses (step 3): registered metadata (Crossref) is the check the brief names; the printed page is the
  object it describes.
- Deposit and ascent: not applicable (record fields).
- Prevalence (step 6): Crossref/OpenAlex decide every field where they are unambiguous. One field in use (TLCA end
  page) is contradicted by the author's page and the printed TOC; no check available here reaches the printed
  page.
- Evidence status (step 7): records checked; Springer pages read; Levy's page read; printed TLCA page not seen.
- Outcome (step 8): **Narrowed.** Settled for Girard (1-101), Wadler (ICFP DOI), Plotkin–Power (2003 record;
  ENTCS year 2001), Levy book year, series and ISBN (moot while unused). Residual question for the author:
  *TLCA 1999 end page: (a) 228-243, as registered by the publisher in Crossref and OpenAlex; (b) 228-242, as on
  the author's page and implied by the printed table of contents; (c) whichever the printed volume shows, after
  a look at it.* Amadio–Dam report: not checkable, moot.
- Against #352: agrees on Girard, Wadler, Plotkin–Power; #352's TLCA pages (228--243) are the registered value,
  which is the residual question above. *Observation:* #352's `levyAdjunctionModels2005` lacks the Crossref DOI
  10.70930/tac/e17sf9pc; no change proposed.

### Sources that could not be checked

- Amadio and Dam, SICS report R96:03: not in OpenAlex; DiVA returned 503.
- TLCA 1999 end page: the printed page could not be seen; registered metadata (243) and the author's page (242)
  disagree. The TLCA preprint's extracted text was unreadable.
- Alonzo Church award 2025 citation (Levy book year 2004): not checked.
- ENTCS 45 published text (ScienceDirect 403); read as the author's preliminary version.
- Gorla 2010 text: not read; « five criteria » rests on #352's sentence.

### Summary

| ID | outcome | option or position | deciding step | residual question |
|---|---|---|---|---|
| CALC-01 | Settled | « the four founders, the rest at their sites », read as each key at the sentence that uses its result, without a closed list; agrees with #352 (8 keys in `C1:851-866`) | 6 | where chapter 1's Hennessy–Milner, Janin–Walukiewicz and Dam passages sit is the author's (passage placement) |
| CALC-08 | Settled | 2003 (ACS, journal version of the equivalence operations ↔ generic effects); agrees with #352 | 6 | — (observation: #352's `plotkinAdequacyLecture2001` is a website entry; a FoSSaCS 2001 paper exists) |
| CALC-09 | Settled | the paper (TLCA 1999); TAC 2005 already cited for F ⊣ U; book unused; agrees with #352 | 6 | — (watch: a sentence using a book-only result) |
| CALC-10 | Settled | Gorla now, Walukiewicz later; agrees with #352 | 6 | — |
| CALC-13 | Narrowed | Girard 1-101; Wadler ICFP DOI; Plotkin–Power 2003 record, ENTCS 2001; Levy book fields moot; Amadio–Dam not checkable and moot | 2 | TLCA end page: (a) 228-243 (Crossref, OpenAlex); (b) 228-242 (author's page, TOC); (c) per the printed volume |
