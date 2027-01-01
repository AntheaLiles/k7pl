<!--
SPDX-FileCopyrightText: 2027 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Questions settled by sedimentation, 1 January 2027 (research record)

On 1 January 2027 the author asked that the questions choosing between theories, provenances, references and
mechanisms be researched and compared instead of being put to them:

> « Il y a de nombreuses questions me demandant de faire des choix entre des théories, des provenances, des
> références et des mécanismes => toutes ces questions doivent faire l'objet d'un travail de recherche et de
> comparaison et suivre la méthodologie de sédimentation. »

This record applies the [working protocol of #356](https://github.com/AntheaLiles/k7pl/blob/4dc3f279/theoretical-projects/sedimentation-protocol.md) to the questions of this study that it takes: G-23, G-24. An assistant did
the research on 1 January 2027, reading only. Its report is kept below as written, restricted to this study.

The outcomes are positions reached by the protocol, not decisions. Each stays a dated position until the global lot
ratifies it (VOC-2026-10-26-002), and the author can reopen it with a note. A narrowed question goes back to the author
in its narrower form. Nothing in `spec/` changes.

Commits read: `main` `4e4a401e`; #352 `ee7cc707`; #356 `4dc3f279`; #360 `7a14a6da`; #350 branch at `dcd78272` (read, not changed). A locator `path:line` is on `main` unless
another commit is named; study files are cited relative to their study directory.

Conventions:

- *Fact*: observed in a file or a primary source, with its locator.
- *Interpretation*: a reading of facts.
- *Hypothesis*: a claim not yet checked.

Papers were checked on Crossref (title, authors, year, venue) and their abstracts on OpenAlex where quoted. A paper
whose content is not quoted was checked for existence only. Web pages of tools only date the state of an
implementation, under the citation rule of 27 December 2026.

### G-23 — `proof_wanted` against the existing obligations and the `evidence` field

- **Kind:** reference (what `proof_wanted` is) and mechanism (the convention for pending proofs). Adopting it in
  `src/` and the Batteries pin belong to #350; nothing here settles them.
- **Property (step 1):** a pending proof obligation must be recorded so that (i) no `sorry`, `admit`, new `axiom` or
  `native_decide` enters (`.claude/CLAUDE.md`, "Never introduce `sorry`, `admit`, a new `axiom` or
  `native_decide`."); (ii) a statement's status in `spec/` stays distinct from a Lean formalisation ("formally
  expressed" ≠ "proved"); (iii) the link from statement to Lean artefact is checked.
- **Candidates (step 2):**
  - *The existing obligations and `evidence`.* Facts: `tools/SpecExt/Theorem.lean:22-23` (« Evidence values
    distinguish `written-proof`, `proofsketch`, and `lean-proof`; the latter requires a `formalArtifact`
    identifier. »); allowed values `:101`; `:281-282` (`lean-proof` requires `formalArtifact`); `:289-290`
    (« formalArtifact is only valid with evidence := "lean-proof" »); the same rule in
    `scripts/spec_checks/statement_ontology.py:111-113`. The governance study counts 84 directives with no
    `lean-proof` and no `formalArtifact` (`theoretical-projects/governance/README.md:94` on #360).
  - *`proof_wanted`.* Fact: it is defined in **Batteries**, not Lean core (no occurrence in the Lean v4.34.0 or v4.36.0
    sources) and not Mathlib. `Mathlib/Init.lean` imports `Batteries.Util.ProofWanted` to make it available everywhere.
    Source read at `main`'s Batteries pin `f2effa3d803fda822b1f97b806c47cf2adfbcbc2` (identical to the GitHub raw file
    at that commit), `Batteries/Util/ProofWanted.lean`: each command « elaborates to a private placeholder `def name
    binders : ProofWanted T := ⟨⟩` » (lines 17-21); « Because the only un-filled pieces are opaque
    `DefWanted`/`ProofWanted` placeholders (never `axiom`/`sorry`), the whole construction is sound » (lines 48-50);
    `structure ProofWanted (α : Sort u) : Type` (line 63); emission `private def $name ... := ⟨⟩` (lines 565-571);
    its docstring says modifiers « are currently ignored » and that it « is expected to be deprecated in favour of
    `theorem_wanted` eventually ». The semantics are the same at #350's pin `b4b25a38`. History: until June 2026 the
    command elaborated its statement under `withoutModifyingEnv` with a temporary axiom and discarded it
    (Batteries `c44068fa`, 2025-10-22); changed by `95dcc827` (2026-06-01) and `c43d7789` (2026-06-14). In neither
    version did an axiom remain in the environment.
  - *Mathlib's `Wanted/` directory.* Fact: Mathlib commit `e76467f1ca` (2026-08-11), « feat: add new `Wanted`
    directory for proof_wanted. (#42284) ». `Wanted.lean` exists at `main`'s Mathlib pin `5ed29652`.
  - *Blueprint.* leanblueprint README (implementation): `leanblueprint checkdecls` checks « that every Lean
    declaration name that appear in the blueprint exist in the project ».
  - Repository fact: no `proof_wanted` or `theorem_wanted` in any `.lean` file on `main`, and none on #350.
- **Hypotheses (step 3):** `proof_wanted` lives in Lean and records a formalised statement without a proof; its
  placeholders are private, so a name resolves only within its file. `evidence` lives in Verso, is a statement's
  status in `spec/`, and has no value for "formalised, proof pending", because `formalArtifact` is allowed only
  with `lean-proof`.
- **Deposit and ascent:** outside the language (tooling). The constraints are the repository invariants above.
  The governance study records no author invariant on `proof_wanted`.
- **Prevalence (step 6):** `proof_wanted` does not break the rule against `sorry` or a new axiom at either pin. This
  was verified by reading the source at both pinned commits, not by compiling a test. The two candidates are at
  different levels and are complementary, not alternatives. Linking a `proof_wanted` from a statement would need a
  change to the evidence ontology (`tools/SpecExt/Theorem.lean`, `scripts/spec_checks/statement_ontology.py`). It
  would also need a name that resolves from outside the file, which a private placeholder does not give: an
  unmatched hypothesis. The command has changed within six months and is expected to be deprecated, a stability
  risk. Parameterise rather than add: extend the evidence vocabulary with a "formalised" value, rather than add
  a parallel register.
- **Evidence status (step 7):** facts read from pinned sources; no test run.
- **Outcome (step 8): Narrowed.** Residual question for the author (timing after #350):
  - (a) Only the existing obligations and the `evidence` field.
  - (b) After #350, allow `theorem_wanted` (or `proof_wanted`) in Lean for formalised, unproved statements, with a
    new `evidence` value in SpecExt that points to them.
  - (c) As (b), but kept in a separate `Wanted/` directory, as Mathlib does.
  Correction to the option's wording: it is Batteries' `proof_wanted`, not Lean's.
- **Against #352:** not relevant.

---

### G-24 — May the tool-maintained back-link be claimed as original?

- **Kind:** provenance and reference.
- **Property (step 1):** an originality claim needs a sourced search. The method forbids asserting nonexistence:
  « If the search is inconclusive, mark it « à surveiller dans la littérature ». Do not assert nonexistence [...] »
  (`wiki/calculi-foundations-execution-plan.md:148-149` on #352). The governance study itself lists "source the
  negative claim [...] or drop it" as FUTURE (`theoretical-projects/governance/README.md:166-167` on #360).
- **Candidates (step 2):** claim it (`artefact-attached-governance-2026-12-26.md:26` and `:56` on #360, « Aucun
  projet examiné ne maintient le lien retour artefact vers décisions gouvernantes par outillage »), or not. Prior art
  found:
  - Gotel and Finkelstein 1994, "An analysis of the requirements traceability problem", ICRE,
    doi:10.1109/icre.1994.292398 (Crossref; OpenAlex W2129559874).
  - Cleland-Huang, Gotel and Zisman (eds.) 2012, *Software and Systems Traceability*, Springer,
    doi:10.1007/978-1-4471-2239-5 (Crossref).
  - Browning and Adams 2014, "Doorstop: Text-Based Requirements Management Using Version Control", JSEA,
    doi:10.4236/jsea.2014.73020 (Crossref; full text read). Items are text files under version control, with links
    between them; the tool « can also validate the document hierarchy and provide warnings about common issues such
    as missing links »; « Validation of the document hierarchy and report generation was easily incorporated into
    the build process ».
  - Implementations (dated 2027-01-01): Sphinx-Needs 9.4.0, « Configuration » page: link types carry
    `incoming`/`outgoing` labels, and back links `<l>_back` are counted for each need type. Rust Compiler Development
    Guide, « Stability attributes »: « The issue field specifies the associated GitHub issue number. This field is
    required, and all unstable features should have an associated tracking issue. » That is a link from a
    declaration to its governing decision issue, enforced by the tool. leanblueprint `checkdecls` checks the
    statement-to-Lean links.
- **Hypotheses (step 3):** the study's claim is narrow: governance at the grain of a definition, theorem or
  specification line, with a back-link kept by tools. The precedents cover typed items with tool-checked links
  in both directions (Doorstop, Sphinx-Needs) and a tool-required link from an artefact to its decision issue
  (Rust). None of them was shown to cover the exact combination with Verso, Lean and `wiki/decisions.md`; that
  is neither established nor excluded.
- **Deposit:** the provenance working hypothesis (protocol lines 94-98). The mechanism is borrowed (F-L4 reading),
  and its sources are those above.
- **Prevalence (step 6):** the precedents found contradict the claim as worded. Only a combination could remain new,
  and no systematic search supports even that, so the method forbids claiming it.
- **Evidence status (step 7):** literature and dated implementations; no systematic review.
- **Outcome (step 8): Settled, "not".** Do not claim originality. Cite the precedents, and describe K7PL's version as
  an application and combination of them. Deciding steps: 2 (precedents found) and 6 (the method forbids asserting
  nonexistence).
- **Against #352:** agrees with #352's rule (`wiki/calculi-foundations-execution-plan.md:148-149` on #352); proposes no
  change to it.

## Sources not checked, and limits

- Not run: `proof_wanted` was checked by reading its source at both pins, not by compiling a test.
