<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# The language study in four printed conversations (July to August 2026)

> **Provenance.** An AI assistant prepared this research on 31 December 2026, at the author's request
> (« L'historique de l'étude des langage est à chercher dans les premiers commits du projet »), from
> four conversations the author printed to PDF and agreed to have recorded here (« Oui, verse le rapport »). Every recommendation is a proposal for the author to ratify; nothing here is decided.
> Local working paths were replaced by the branch and commit they denote. The *declared-only list* is the
> 33 languages of [`genealogy-data/language.csv`](genealogy-data/language.csv) whose evidence is
> « déclaration-seule », joined with their rows in `relation_k7pl.csv` and `language_origin.csv`, in
> code-point order of names; it was extracted for this research and is not committed. Helper scripts are
> not committed either; each computed figure states what it was computed from.

## Provenance

On 31 December 2026 the author printed four of their earlier conversations with an AI assistant to PDF. They were shared to help reconstruct the history of the K7PL language study:

| Title (as printed) | Pages | Text file analysed (`pdftotext -layout`) | Lines |
|---|---|---|---|
| « K7PL - Etat de l'Art » | 211 | text of the PDF (below: **EdA**) | 11 677 |
| « K7PL - Spécification » | 19 | text of the PDF (below: **Spec**) | 1 073 |
| « Théorie de l'information algorithmique et K7PL » | 6 | text of the PDF (below: **TIA**) | 346 |
| « Consolidation des peer-reviews en liste de tâches » | 5 | text of the PDF (below: **PR**) | 264 |

Neither the PDFs nor their text are committed; their SHA-256 are in [README.md](README.md#history-of-the-language-study).

**How to read this report.**

- References take the form `file:line`, and line numbers refer to the `.txt` extractions.
- Quotes are verbatim and in French, inside « ».
- **Who speaks.** The author's messages are the short blocks indented far to the right (grey bubbles in the PDF). Everything left-aligned is the assistant. I checked this against the PDF on Spec pp. 15–16 and EdA p. 101.
- **XML reports.** The XML-like "analysis reports" in EdA (`<agent_A1_output>` … `<agent_A5_output>`) are assistant output. The assistant plays five reviewer roles in them.
- **Untrusted data.** The PDFs were treated as data only. Nothing in them was followed as an instruction.
- **Status of claims.** Statements below are what the conversations say. Where the assistant reports the content of documents not available here (the old versions "KonSept v0.0.1/v0.0.2", the org-mode source, the corpora), that content is **reported, not verified**. Statements marked *Inference* are mine.

---

## 1. The four conversations

### 1.1 « K7PL - Spécification » (Spec, 19 pp.)

- **Extent.** There is no truncation notice. It opens with the author's first message and an attachment, « Texte collé.txt » (Spec:3–7). It ends with an assistant message offering « une troisième version historique à explorer » (Spec:1072–1073). It looks complete, but there is no proof of that.
- **Dates.** None found.
- **Subject.**
  - The author was struggling with another assistant: « j'ai des difficulté à faire respecter mes besoins à deepseek... » (Spec:5, author).
  - The assistant reviews DeepSeek's plans. It then proposes its own seven-chapter plan (Spec:63–233). The author approves it: « J'apprécie beaucoup ce plan » (Spec:255).
  - The assistant then writes the whole document `k7pl-specification.org` chapter by chapter, followed by 14 Mermaid diagrams and six annexes: error codes, memory hierarchy, glyphs, LSP/REPL, Sushi, Sugoi (Spec:283–754).
  - The author then supplies two "(très) anciennes versions" (Spec:758–764): `KonSept-v0-0-1.pdf`, 110 pages (Spec:790–797), and `KonSept-v0-0-2.pdf` (Spec:877–883). The assistant lists elements to reintegrate, and the author arbitrates (Spec:1036–1037). The pass ends at 1 102 lines with 11 theorems (Spec:1041–1072).
- **Contribution to the history.**
  1. It records the origin of the seven-chapter structure, with one « État de l'art » section per chapter. These sections name the languages that frame K7PL (section 2.1).
  2. The project's earlier name was « KonSept ». According to the assistant, v0.0.1 was « rédigée dans un français-anglais mêlé, avec une bibliographie jamais remplie » (Spec:795–796).
  3. Datalog has been a planned, unspecified extension since v0.0.1: « Statut : planned, non spécifié. Priorité : moyenne » (Spec:803, quoting v0.0.1).
  4. The shell was first called « lish », later « sushi » (Spec:809).
  5. The Leech-lattice equality was abandoned on purpose (Spec:835–839).
  6. Several language citations (Pony, Futhark, Dex, Halide, Ousterhout, Terra, Racket, TXR/Gerbil/LFE, PEPA) are reported by the assistant as found in the old versions. They are reintegrated with the author's approval (Spec:859–863, 974–990, 1036–1037, 1066–1067).

*Inference.* Spec precedes the EdA pass "v8" (2026-07-27). The author pastes into EdA a header saying « passe diagrammes réalisée (15 diagrammes Mermaid…) » and « complétée des cinq formes spéciales (pure, terminates, logic, event, contract), absentes par oubli de la première rédaction du chapitre 5 », followed by « [VERSION v8 — 2026-07-27 » (EdA:6962–6966). Both events are carried out in Spec (Spec:716, 741–751).

### 1.2 « K7PL - Etat de l'Art » (EdA, 211 pp.)

- **Extent.** Partial. Line 2 reads « Les messages précédents ne sont pas inclus. » The first visible author message is « D'abord l'exploration puis le découpage. » (EdA:6).
- **Dates.**
  - `<analysis_date>` tags show 2026-07-27 (EdA:410, 811, 1172, 1469, 1858, 2213, 2574), 2026-07-31 (EdA:4652), 2026-08-01 (EdA:5822, 6208, 7165, 7833) and 2026-08-02 (EdA:8845, 9476, 9795, 10090, 10433).
  - In the author's pasted text: « JOURNAL DE RÉVISION — v32, 2026-08-01 » (EdA:6953) and « VERSION v8 — 2026-07-27 » (EdA:6966).
  - Span: **2026-07-27 to 2026-08-02**. Specification versions run from v10 (EdA:139) to v63 (EdA:11529). v50, v56 and v61 were never published (EdA:11582–11586, 11602).
- **Subject.** A systematic literature review run version by version:
  1. The assistant writes PICOC tables and Boolean queries (first at EdA:256–283).
  2. The author assembles the corpora as merged PDFs (EdA:299, 1808, 2199, 4220, 4635, 6196, 7143, 7815, 8817, 10075).
  3. The assistant "dépouille" (reviews) each corpus in five roles (A1 formal summary, A2 comparison matrix, A3 contradiction log, A4 citation actions, A5 synthesis) and integrates the results into the next version.
  4. Further passes:
     - the body is factorised to ≤ 50 pages (EdA:3170–3178);
     - the « État de l'art » sections are dissolved into in-place citations (EdA:3282–3289);
     - the bibliography is repaired (EdA:3626–3794);
     - outside critiques of v20 by other AI models are counter-analysed (EdA:3858–4100);
     - a project-management chapter (TODO/DOING/WAITING) is created (EdA:6970–6982);
     - an annex G on semantics is created (EdA:10901–10910);
     - the conversation ends with a hand-off prompt for a « cowork » space with 74 artefacts and a LEAN4 axis (EdA:11613–11677).
  - Earlier review batches L1 (43 articles, Q1), L2 (21 entries, Q2) and L3 (Q3) happened before the visible part (EdA:6966–6967, 186–188 « Aucun des 130 articles dépouillés »).
- **Contribution to the history.** This is the main record of **method** (section 3). It holds every decision about outside systems taken in this period:
  - Arrow bound to layer 3 and Cap'n Proto to layer 2; SBE kept as a mechanism; SPIR-V memory-model declaration adopted;
  - WebAssembly as support for the "Singularity bet";
  - Datalog resolved through Datafun (monotonicity as a type axis);
  - security levels as a Granule-style graded modality;
  - the join-calculus borrowed as the layer-2 metalanguage;
  - APL/BQN/Uiua-style glyphs declared standard-library tooling.

  Almost all of its explicit citations are theoretical works, not languages (section 5).

### 1.3 « Théorie de l'information algorithmique et K7PL » (TIA, 6 pp.)

- **Extent.** No truncation notice. It starts with the author's « Texte collé.txt » and prompt (TIA:3–5) and ends with an assistant message (TIA:340–346). **Dates:** none.
- **Subject.**
  - Whether algorithmic information theory (Kolmogorov K, Levin's Kt, Bennett's logical depth, MDL, NCD) can benefit K7PL (TIA:10–71).
  - A formal MDL diagnostic protocol on the specification (TIA:81–169), written as instructions for an extra verification agent « A6 » (TIA:177–189).
  - Frank advice (TIA:198–274).
  - The author's objection and the assistant's concession (TIA:278–346).
- **Contribution to the history.**
  - No programming language is named.
  - It contains the author's clearest statement of the project's purpose: « "synthétiser l'état de l'art" pour en "dériver un langage" » (section 3.1).
  - It announces Lean 4 formalisation « la semaine prochaine » (TIA:278–279, author).
- *Inference.* It refers to « Vingt-trois arbitrages », including « ARB-009 — fusion du jugement bizone, élimination de Γ » (TIA:163–164), and to agents « A1–A5 » (TIA:151). EdA's end also mentions « les vingt-trois arbitrages figés » and « ARB-023 » (EdA:11549). So TIA is probably contemporary with, or later than, the end of EdA.

### 1.4 « Consolidation des peer-reviews en liste de tâches » (PR, 5 pp.)

- **Extent.** No truncation notice. It starts with six attached peer-review files (PR:3–13) and ends with an assistant message (PR:233–264). **Dates:** none.
- **Subject.**
  - Six reviews of the manuscript `K7PL_PR.pdf` (labelled GEMINI, FLASH, QWEN, DEEPSEEK, CLAUDE, GPT; PR:3–13) are consolidated into 124 task sheets (PR:38–43), later 127 (PR:259–261).
  - The assistant checks them against the manuscript (PR:65–105).
  - At the author's request it writes a HoTT opportunity study (PR:106–164). The verdict: « Fausse bonne idée sur le socle, bonne idée sur quatre morceaux précis » (PR:128).
  - It writes a distributed/parallel concurrency programme for layers 1–3 (PR:168–214), then the « trois contributions propres » and an analysis of the GUARD rule (PR:218–264). The material is meant for « l'équipe Cowork » (PR:221, author).
- **Contribution.**
  - No programming language is named.
  - Theoretical frameworks are weighed: HoTT is rejected as a foundation; calf/decalf, multi-clock guarded recursion, LSR mode theory and the Abel–Danielsson–Eriksson graded pattern are kept.
  - Lean/Mathlib is discussed as a constraint on the choice of foundation.
- *Inference.* It is later than EdA. The manuscript now has page numbers around 250 and theorems 36–47, and the hand-off to a Cowork team appears at EdA's end.

---

## 2. Programming languages and systems named

Role vocabulary: inspiration, ancestor, comparison, contrast, rejected option, example, tool/target. "Assistant (plan)" means the assistant put the name in a plan built from the author's source document (Spec:63–65 « en revérifiant chaque notion du document source une par une »).

### 2.1 Spec — languages

| Name | Where | Who | Role | What is taken / refused |
|---|---|---|---|---|
| C/C++ | Spec:88 | assistant (plan) | comparison: one of « trois pôles concurrents (performance, sûreté, vérification) » (Spec:86) | « ce que chaque famille sacrifie » (Spec:88) |
| Rust/Java | Spec:88 | assistant (plan) | comparison (safety pole) | as above |
| Coq/Idris | Spec:88 | assistant (plan) | comparison (verification pole) | as above |
| Zig/**Nim**, Clean, Idris/Agda | Spec:287–288 | assistant | comparison/example, added by the assistant | « j'ai ajouté Zig/Nim, Clean et Idris/Agda comme exemples qui s'approchent de K7PL sur un seul axe, pour donner de la matière au-delà du paragraphe déjà fourni » |
| Granule | Spec:128 | assistant (plan) | state of the art for ch. 3 (graded types) | graded system, modalities Lin/Aff/Unr (Spec:130) |
| Liquid Types | Spec:128, 135 | assistant (plan) | state of the art for ch. 3 | « raffinement liquide (SMT, théories Map/SI/Age) » |
| Idris/Agda | Spec:128 | assistant (plan) | state of the art for ch. 3 (dependent types) | « dépendance pragmatique » (Spec:135) |
| Iverson/APL | Spec:183 | assistant (plan) | state of the art for ch. 5 (syntax) | glyphs and tacit trains (Spec:189) |
| BQN/Uiua | Spec:183 | assistant (plan) | state of the art for ch. 5 | as above |
| Lisp (homoiconicity, S-expressions) | Spec:183, 185, 478 | assistant | syntactic ancestor | « homoiconicité Lisp »; option A « proche de n'importe quel Lisp » |
| Datalog | Spec:175, 231, 778, 803, 1029 | assistant (reports v0.0.1) | planned extension, never specified | « Statut : planned, non spécifié. Priorité : moyenne » (v0.0.1); « reste écarté ou non spécifié à raison » (Spec:1029–1030) |
| FOPPL | Spec:16, 172–173 | assistant | specialisation of the actor model | « la programmation probabiliste (FOPPL) comme spécialisation de tout ce modèle » |
| Pony | Spec:859–860, 976, 1066 | assistant (reports old versions); approved by author (Spec:1036–1037) | inspiration, ch. 4 | « capacités de référence, acteurs zéro-copie — très proche de ton chapitre 4 » |
| Futhark | Spec:860, 978, 1066 | idem | inspiration, ch. 3 | « mise à jour de tableaux en place par analyse d'unicité » |
| Dex | Spec:861, 980, 1066 | idem | inspiration, ch. 3 | « élimination statique des bounds checks » |
| Halide | Spec:861, 982, 1066 | idem | inspiration, ch. 6 | « séparation algorithme/ordonnancement » |
| Terra, Racket | Spec:862, 986, 1067 | idem | inspiration, ch. 5 | « dual-language, phases de macro-expansion »; « inspirations du système de macros » |
| TXR, Gerbil, LFE | Spec:863, 988, 1067 | idem | **direct ancestors of layer 2** | « TXR/Gerbil/LFE (inspirations directes de la couche 2) »; « Lisps ayant inspiré la couche 2 » |
| PEPA (Hillston) | Spec:990, 1067 | idem | reference, ch. 4 | « nommé explicitement plutôt qu'allusif » |
| "logic" special form as a full backtracking engine (Prolog-like; no language named) | Spec:1029 | assistant | rejected option | « logic comme moteur de backtracking complet … écarté » |

### 2.2 Spec — other systems, tools and lineages

| Name | Where | Who | Role / note |
|---|---|---|---|
| DeepSeek (AI assistant) | Spec:5, 11, 20, 43 | author / assistant | tool that drafted earlier plans; not a language |
| Hewitt/Bishop/Steiger; Hoare | Spec:156 | assistant (plan) | ch. 4 lineage (actor model; Hoare) |
| Singularity SIP; virtual actors; unikernel | Spec:156, 167 | assistant (plan) | ch. 4 lineage and runtime |
| LMAX Disruptor | Spec:167 | assistant (plan) | runtime inspiration |
| Noise, Biscuit tokens; Crem | Spec:170–171 | assistant (plan) | transport security; composable workflows |
| Plasma Store, MMIO | Spec:29–30 | assistant | FFI capability boundary |
| BLAKE3 | Spec:165, 213, 836 | assistant | hashing / content addressing |
| EBNF / K-Framework / LEAN4 | Spec:204 | assistant (plan) | ch. 6 state of the art: « double spécification EBNF/K-Framework/LEAN4 » |
| Damas-Milner; LLVM/MLIR | Spec:204–205, 211–212 | assistant (plan) | type inference; compilation target |
| Cap'n Proto | Spec:212 | assistant (plan) | « isomorphisme mémoire Cap'n Proto » |
| Apache Arrow | Spec:847 | assistant (reports org source) | AST serialisation (`provenance_id`) |
| PostgreSQL, Kafka, Redis | Spec:851 | assistant (reports org source) | legacy protocols for parsers generated by macros |
| Ousterhout | Spec:862, 984 | assistant; approved | « dichotomie langages système/collants », ch. 4 |
| Nix, Guix | Spec:674 | assistant | **not cited on purpose**: « aucune de ces références n'appartient à la bibliographie déjà construite » |
| org-mode; Mermaid; Graphviz | Spec:259, 313, 703–733, 923 | author / assistant | authoring and diagram tooling (Graphviz found in v0.0.2) |
| lish → sushi; sugoi; LSP; REPL | Spec:243–244, 614–616, 647–660, 809 | author / assistant | K7PL's own tooling |
| « règle de Stroustrup » | Spec:189 | assistant (plan) | named rule for tacit trains (no language named) |

### 2.3 EdA — programming languages and language-like calculi

| Name | Where | Who | Role | What is taken / refused |
|---|---|---|---|---|
| Rust, Clean, Zig, Idris | EdA:3312–3313 | assistant | comparison in old §1.2 | « Rust, Clean, Zig, Idris étaient nommés sans référence »; now cited through a survey |
| Cyclone, C++11, Rust, Linear Lisp, Clean, Alms | EdA:3314 | assistant | comparison (ownership/borrowing) | « la synthèse qui couvre Cyclone, C++11, Rust, Linear Lisp, Clean et Alms » |
| Swift, Rust, Haskell | EdA:2593 | assistant (summarising [DE] Racordon et al.) | comparison (type-class coherence) | used for the bind-to question; « l'unicité globale … entrave l'expressivité » |
| Haskell, Mercury, PureScript | EdA:2602–2603 | assistant (summarising [DF] Bottu et al.) | comparison | resolution is « généralement non déterministe »; inferring bind-to would add a global coherence obligation |
| Coq canonical structures vs Haskell type classes | EdA:2621–2625 | assistant ([DH]) | contrast | the « voie flexible » is closed to K7PL (EdA:2702–2710) |
| "modular explicits" (language not named: « un langage de la même famille ») | EdA:2628, 2719–2725 | assistant ([DI]) | inspiration | the structural route is recommended; the author accepts it « avec une note de complémentarité entre structure et résolution » (EdA:2907–2908) |
| Standard ML | EdA:1207–1209, 1389–1391 | assistant ([CL] Ritter & Pitts) | example of a fully abstract translation | cited → §6.5 (Q4-011) |
| SℓPCF (SℓPCF) | EdA:1496–1498 | assistant ([CQ]) | example (semantically linear kernel) | cited → §2.7 |
| GV, CP, λ̄ (Jacobs) | EdA:2221–2236, 2251–2253, 2550, 3034, 3162 | assistant | inspiration for session encoding | option B: protocols « élaborée en emboîtements de ⊸ »; the author approves: « Je valide B » (EdA:2564). Type preservation is shown « pour GV, jamais pour la grammaire de K7PL » (EdA:3161–3162) |
| PriorityGV, BGV | EdA:6217–6225 | assistant ([GA]) | comparison (deadlock freedom via priorities) | lot B |
| C, Rust, C-MPI | EdA:6236, 6303, 6381 | assistant ([GB]) | example | asynchronous session subtyping is « prouvée indécidable »; the deployed algorithms are « corrects sans être complets » |
| WS-CDL | EdA:6258–6259, 6340 | assistant ([GE]) | contrast | « langage industriel de chorégraphie »; shows « ce que coûte la description globale » |
| Join calculus (« a Language for Distributed Mobile Programming ») | EdA:10091–10093, 10102–10118, 10390 | assistant ([NA]) | **adopted** as the layer-2 metalanguage | « Ce document emprunte un calcul, il n'en propose pas un. » |
| Pict | EdA:10321 | assistant | consulted, out of scope | « hors du périmètre de cette grappe » |
| Datalog | EdA:3598, 3933, 4206, 7143–7600, 8409, 8605, 8638–8661 | author raised it; assistant analysed | planned extension | resolved: « la récursion Datalog n'est pas un cycle de graphe mais un point fixe local » (EdA:7399–7400); « Étude III » written in v43 (EdA:8638–8661) |
| Datafun | EdA:7152–7153, 7175–7196, 7482 | assistant | **inspiration**: monotonicity as a type axis | « suivre la monotonie par les types » (EdA:7177); author: « Parfait. On passe la monotonie en axe de type. » (EdA:7557) |
| limit Datalog | EdA:7221–7226, 7446–7455 | assistant | stated boundary | integer arithmetic makes the extension undecidable |
| Granule | EdA:3514, 7770, 7821, 7863, 7873, 7912, 9669 | assistant | lineage (§3.3 opening); then evidence for J1 | « la filiation Granule s'est déplacée à l'ouverture du §3.3 »; the security level « EST un grade » (EdA:7913); the author decides « le niveau de sécurité est modalité graduée sur une structure ordonnée » (EdA:8605–8606) |
| APL, BQN, Uiua | EdA:5585, 5639–5640 | **author** (G3), then assistant | glyph inspiration placed outside the core | author: « les glyphes à la BQN/Uiua, comme la recherche en logique floue est de l'outillage de la stdlib »; assistant in v30: « Les glyphes d'APL, BQN et Uiua sont de l'outillage de bibliothèque » |
| Pony (with Hewitt, Hoare) | EdA:3591 | assistant | lineage, §4.4 | « Les filiations — Hewitt, Hoare, Pony — ouvrent le §4.4 » |
| Elm, React (also Halide, LLVM) | EdA:3833–3834 | assistant | named in the spec without reference until v21 | « Halide, Elm et React étaient nommés sans référence » (Elm/React presumably for the ch. 7 reactive case study, Spec:225: *inference*) |
| Zig, Rust, WebAssembly | EdA:4768–4769 | assistant (quotes v23 §4.5) | FFI targets | « "Zig, Rust et WebAssembly" comme cibles de la passerelle FFI, sans citation » |
| Japl | EdA:158–161, 1818–1820, 2115–2118, 3993 | assistant | **rejected source** (a preprint; this text does not say whether it names a language) | « préprint de mars 2026, collectif non institutionnel, résultats revendiqués invérifiables » |
| « Vale et al. » / VALE-LAYERED | EdA:244, 249, 3062 | assistant | **not the Vale language**: an author citation key | « sources identifiées (Vale et al.) » |

### 2.4 EdA — systems, formats and specifications (not languages)

| Name | Where | Who | Role / outcome |
|---|---|---|---|
| Cap'n Proto; Apache Arrow; Apache Iceberg | EdA:4106, 4218, 4234–4300 | author supplied the docs | the memory-isomorphism theorem is found false. The author validates A and proposes the binding (EdA:4345–4348): « Je trouve élégants le mappage arrow L3 et cap'n proto L2 » (EdA:4486–4487). Iceberg is listed in the lot-C corpus (EdA:5188) |
| SBE (Simple Binary Encoding) | EdA:4225–4226, 4293–4478, 4486, 4623 | **author proposed it** | author: « fait parti des bonnes inspirations ». Kept as the blockLength mechanism (T-31). The interoperability channel (T-32) is rejected by the author: « il sera à produire sous forme de librairie externe » (EdA:4486) |
| Flatbuffers | EdA:4394 | assistant | Arrow IPC metadata envelope |
| CHERI, seL4, RISC-V, ARM | EdA:4531–4537, 4637 | assistant proposed them; **author set them aside** | « CHERI est trop intriqué avec RISC V et sel4 à arm, je les ai mis temporairement de coté » |
| VirtIO, LMAX Disruptor, io_uring, DPDK (rte_ring, mbuf), iceoryx/iox2, RDMA (RFC 5040), WebAssembly Core/Component Model, SPIR-V/Vulkan | EdA:4539–4565, 4651–4931 | assistant listed them; author sourced the specs (EdA:4581) | layer-1 inspirations: « des disciplines de propriété et de transfert » (EdA:4528–4529). WebAssembly supports the Singularity bet (EdA:4776–4777) |
| SPIR-V memory models (Simple, GLSL450, OpenCL, Vulkan) | EdA:5017–5021, 5044, 5056–5075 | assistant; **author: « Je valide B. »** | the declaration discipline is adopted; acquire-release model |
| Singularity | EdA:3591–3592, 4531, 4777, 4868, 4989 | assistant | « le pari Singularity » (isolation by types) |
| Ousterhout | EdA:3592–3593 | assistant | « pour situer la couche 2 comme langage de liaison » |
| MLIR, LLVM | EdA:118, 150, 174, 3833 | assistant | « la clause MLIR … hors périmètre, non hors de portée » (EdA:174–175) |
| LaTeX, org-mode, Mermaid, JSON | passim | assistant | document tooling |
| ChatGPT, Deepseek, Kimi, Qwen | EdA:3866–3880 | assistant | AI models whose critiques of v20 were counter-analysed |

### 2.5 TIA and PR

- **TIA.** No programming language or system is named. Formal objects only: CBPV (TIA:66, 222), De Bruijn indices (TIA:325), Mathlib's ℕ∞ (TIA:332). Lean appears below (2.6).
- **PR.** No programming language is named. Frameworks and tools:

| Name | Where | Who | Role |
|---|---|---|---|
| HoTT and its variants; nLab | PR:106–112 (author), 128–144 | author asked; assistant studied | rejected as a foundation: « Dans un socle univalent, le théorème 20 n'est pas faux, il est inénonçable » (PR:133–134) |
| calf / decalf | PR:148–151 | assistant | kept: « c'est la route pour le théorème 45 » |
| multi-clock guarded recursion; LSR mode theory; Abel–Danielsson–Eriksson pattern | PR:153–159 | assistant | kept as useful pieces |
| GEMINI, FLASH, QWEN, DEEPSEEK, CLAUDE, GPT | PR:3–13 | author attached them | AI peer reviewers |

### 2.6 Lean and other proof assistants (tools, listed separately)

| Name | Where | Who | What is said |
|---|---|---|---|
| LEAN4 in the spec's methodology | Spec:204; EdA:10870–10872 | assistant | §6.1 announced « preuves vérifiées par un assistant comme LEAN4 ». « Cette méthodologie est annoncée et jamais appliquée. » |
| Lean 4 (literature) | EdA:382, 1457, 1517–1518, 1723–1726 | assistant | [CT] Nawrocki, consulted without insertion (work in progress) |
| Lean/Coq/Agda mechanisation proposed by critics | EdA:4002 | assistant | judged « Hors périmètre d'un document de spécification » |
| LEAN4 as the next step | TIA:278–279 | **author** | « Nous sommes activement en train de travailler la sémantique en vue d'une formalisation la semaine prochaine en LEAN4. » |
| Lean (assistant's advice) | TIA:295–298, 321–336, 342–346 | assistant | extrinsic typing, De Bruijn, parametrise the semiring, « Mathlib porte ℕ∞ ; vérifie les instances exactes » |
| LEAN4 in the Cowork hand-off | EdA:11613–11619 (author), 11628–11652 | author, then assistant | author: « l'objectif de codage en LEAN4 des spécifications pour validation empirique ». Assistant: « LEAN4 ne donne pas une validation empirique mais une mécanisation de la métathéorie »; actors F1–F3, « quand LEAN4 refuse, le document est présumé fautif » |
| Lean / Mathlib vs HoTT | PR:136–144 | assistant | « Lean traite toutes les preuves d'une proposition comme identiques … un socle homotopique coûte Mathlib » |
| Coq / Rocq / Agda (mechanisation of cited works) | EdA:2234, 2298, 2391, 6237, 7859, 8039, 8910, 10454, 10589 | assistant | mention only (e.g. « Mécanisé en Coq ») |

### 2.7 False positives excluded

- « Go » (« Go pour v11 », EdA:192 and others) is the word for "go ahead".
- « Curry-Howard » and « à la Curry » refer to the logician (EdA:1200, 1483, 1640, 1886, 2242, 3626, 5749).
- « Joyal » is not Joy (EdA:382, 834, 905, 1509).
- « Scalas » (author) is not Scala (EdA:5794, 6191).
- « Carbone » (author) and « Rocquencourt » contain no language.
- « SABELFELD » contains « LFE » (EdA:10647).
- « tracée » is not TRAC.
- « mechani?ed » is a query wildcard, not ed/sed (EdA:7781).
- « Vale et al. » is an author key (2.3).
- In EdA, « C » usually denotes the cost component, not the language. Only EdA:6236/6303/6381 (« en C, Rust et C-MPI ») mean the language.
- TXR, Gerbil, LFE, Racket, Terra, Futhark and Dex occur **only** in Spec. They are absent from EdA.

---

## 3. Statements about the method and history of the language study

### 3.1 By the author

1. **Purpose of the project.** TIA:280–288. This is the clearest statement of how languages are meant to be studied: integration of theories, not imitation of a language.

   > « j'ai le sentiment que tu remet en question la nature même du projet qui est "synthétiser l'état de l'art" pour en "dériver un langage" avec un focus sur l'intégration théorique plutot que sur le développement d'un quelconque n-ieme toy langage ou dsl. […] La spécification n'a pas d'objectif de publication, elle a l'objectif d'etre complete et juste. Le projet n'a pas l'objectif d'etre réalisable, il a l'objectif d'être conceptuellement inattaquable. […] Nous ne développons pas juste un langage, nous mettons en exergue les limites de la science. »

2. **Cite every inspiration.** EdA:3176–3178: « en citant toutes les inspirations, travaux et mécanismes nécessaires qui nous ont permis de créer lesdits théorèmes et constructions. »
3. **Dissolve the state of the art into justified choices.** EdA:3282–3289:

   > « Je préfère ainsi de fondre en citations et phrases pertinentes l'origine des inspirations issues des états de l'art en expliquant pourquoi on fonctionne comme ceci plutot que comme cela (vu telle et telles limites [citation]) […] Les limites exprimés en citations doit nourrir un matériau consolidé de travaux à mener. »

4. **Prepare future states of the art.** Spec:679–681: « Ajoute néanmoins en commentaires de chaque section les divers items explorables pour constituer les états de l'art à l'avenir quand ces spécifications préliminaires seront développées. »
5. **Mine the very old versions.** Spec:758–764: « je vais te donner les (très) anciennes versions de ce document pour que tu les analyses et identifies les éventuels éléments qu'il serait opportun de réintégrer. On va procéder en 2 étapes […] (il se peut qu'il n'y ai plus rien à en tirer) ». Then: « Je valide tout le reste » (Spec:1037), which accepts the reintegration of Pony, Futhark, Dex, Halide, Ousterhout, Terra, Racket, TXR/Gerbil/LFE and PEPA.
6. **Systematic search and corpus building.** The author asks for queries and builds the corpora:
   - « propose moi une requete de recherche systématique pour trouver les sources pertinentes pour traiter nos dettes » (EdA:192–193);
   - « Prépare des requetes de recherches systématiques pour préparer le corpus du lot B » (EdA:5657);
   - « Voici le corpus que j'ai réussi à constituer, j'ai eu du mal à trouver des éléments pertinents » (EdA:6198);
   - « dit moi ce que je dois aller chercher dans la science » (EdA:7695).
7. **Datalog first, because it structures everything else.** EdA:7145–7148: « J'ai fait des recherches et ai composé un corpus. Les choix sur datalog vont structurer profondément la suite des recherches alors je veux que l'on décortique cela maintenant avant la redéfinition de la couche 2 et les PMC. »
8. **Choosing inspirations by layer.**
   - SBE « fait parti des bonnes inspirations » (EdA:4225–4226).
   - « J'aimerais que tu me listes des sources d'inspiration potentielles du même acabit pour la L1 » (EdA:4488–4489).
   - « CHERI est trop intriqué avec RISC V et sel4 à arm, je les ai mis temporairement de coté » (EdA:4637).
   - Projecting SBE onto the whole project: « j'aimerais que tu le projete largement sur le projet pour identifier toutes ses opportunités et problemes potentiels » (EdA:4347–4348).
9. **Glyphs: where APL-family languages sit.** EdA:5579–5586:

   > « pour moi un glyphe est une macro qui s'expend en constructions de bas niveau […] le développeur utilise des glyphes et symboles préparés par des experts […] Ainsi, les glyphes à la BQN/Uiua, comme la recherche en logique floue est de l'outillage de la stdlib. »

10. **Postulates as the filter for evaluating inspirations.** EdA:8324–8327: « La liste de postulat sert de guide de décision uniquement. […] les postulats n'ont pas à être remis en cause sauf "cas de force majeure" car ils servent de filtre d'évaluation. »
11. **Contested opinions must be researched first.** EdA:4222–4225 (PMC): « nous devons faire la recherche rigoureusement avant tout arbitrage ». PR:111–112 (HoTT): « si la réponse est "fausse bonne idée" j'accepte avec l'analyse qui explique pourquoi. »
12. **Chapters as coherent wholes.** Spec:55: « Je valide le fait que chaque chapitre doit être un ensemble cohérent. »
13. **Next phase.** EdA:11613–11619: syntax to be developed « à travers le prisme de la neuroergonomie et de l'esthétisme », plus « codage en LEAN4 des spécifications ».

### 3.2 By the assistant

1. **Classification of languages into three poles** (from the author's source paragraph). Spec:86–88: « les trois pôles concurrents (performance, sûreté, vérification) et leur incompatibilité usuelle » / « C/C++, Rust/Java, Coq/Idris ; ce que chaque famille sacrifie ». Spec:287–288 adds Zig/Nim, Clean and Idris/Agda as single-axis approximations.
2. **No uncited names.** Several passes add references where languages and systems were « nommés sans référence »:
   - Rust, Clean, Zig, Idris (EdA:3313);
   - Rondon-Kawaguchi-Jhala, Xi-Pfenning, Damas-Milner, LLVM, Halide, Elm, React (EdA:3833–3834);
   - VirtIO, RDMA, WebAssembly, LMAX Disruptor (EdA:4570–4572, 6755).
3. **No new references without grounding.** Spec:673–676 on LSP, Nix and Guix. Grey literature is never used to back a correction: « Le protocole a systématiquement refusé d'adosser une correction bloquante à de la littérature grise seule — Japl a été écarté deux fois pour ce motif » (EdA:3992–3993).
4. **Systematic-review protocol.**
   - PICOC table and Boolean blocks, with a constraining fourth block: « il exige que la source porte une preuve » (EdA:256–258, 262–283).
   - Predictive check: « Trois noms me paraissent devoir y apparaître si la requête est bien formée » (EdA:287–289; again EdA:5790–5801, 7770–7771, 7791–7792).
   - Five-role reports (A1 summary, A2 comparison, A3 contradictions, A4 citations, A5 synthesis) and a « recursive_verification » (e.g. EdA:404–690).
   - Lessons on query noise: « 900 pages hors sujet » (EdA:256–257); the pitfalls listed at EdA:5780–5789, 7805–7806.
5. **How layer-1 inspirations are chosen.** EdA:4528–4529: « Les inspirations de même calibre ne sont donc pas des formats, mais des disciplines de propriété et de transfert. » The assistant then classifies candidates into three groups (EdA:4531–4563):
   - (A) capabilities: CHERI, seL4;
   - (B) ownership transfer in shared memory: VirtIO, LMAX Disruptor, io_uring, DPDK, iceoryx;
   - (C) explicit memory without GC: Vulkan/SPIR-V, RDMA, WebAssembly.
6. **Where each lineage sits** (EdA:3514–3515, 3591–3593):
   - Granule opens §3.3;
   - liquid types and Xi-Pfenning open §3.4;
   - Hewitt, Hoare and Pony open §4.4;
   - Ousterhout « pour situer la couche 2 comme langage de liaison ».
7. **Borrowing rather than inventing.** EdA:10390: « Ce document emprunte un calcul, il n'en propose pas un. »
8. **Outside critiques as a method step.** EdA:3866: « Cinq critiques, produites par cinq modèles. » PR:3–13 consolidates six AI reviews.
9. **Caution on syntax research.** EdA:11644–11646. Actor N1 for the syntax axis: « le domaine de la conception de langages en est saturé ; une opinion largement partagée reste une opinion ».
10. **Old versions show rigour building up over time.** Spec:828–829: « la rigueur s'est construite progressivement plutôt que d'avoir régressé ».

---

## 4. Trace of the 33 listed names (plus Oz/Mozart)

Every name was searched in all four `.txt` files, both case-sensitive and case-insensitive. Each hit was then checked in context.

- **Only Nim has a genuine trace**, and a thin one. In Spec:287 the assistant says it added « Zig/Nim » to §1.2 as an example that « s'approch[e] de K7PL sur un seul axe ». The author did not comment on this specific addition. Their next message approves the writing style in general (Spec:296).
- All the others have **no trace**. Several near-misses are listed in the table below so that they are not mistaken for traces.
- **Caveat.** EdA is partial, and the earlier review batches L1–L3 (Q1–Q3) are not in these PDFs. The same holds for the DeepSeek conversation (Spec:3–11) and the old KonSept versions, which the assistant only summarises. "None" therefore means "absent from these four printed conversations", not "absent from the project history".

---

## 5. Bracketed bibliography keys in EdA

**Key scheme.** Two-letter keys are local to each review batch. The same key can denote different works in different batches: **[DA]–[DG]** are reused, first for the Q4ter session-type/type-class batch, then for the Datalog batch. A few keys (FB, FF, GE, GF, JD, JE, JG–JL, KA, KD–KM, MA, NC, NE, PD–PF, DD and DG in Datalog, EE, EG) appear only in the A1 short summary, not in the A4 reference block. The form given below is the fullest form found, copied as written, with destinations (→) trimmed.

**Batch Q4 / L4, grappe F1** (`K7PL-Q4-L4-20260727-F1`, 2026-07-27), EdA:676–689:
- [CA] N. Benton, G. Bierman, V. de Paiva et M. Hyland, « Linear λ-calculus and categorical models revisited », Computer Laboratory et Dept. of Pure Mathematics, Univ. of Cambridge, R.-U.
- [CB] A. Schalk, « What is a categorical model for Linear Logic? », notes, Dept. of Computer Science, Univ. of Manchester, R.-U., 15 oct. 2004.
- [CC] S. Fujii, S. Katsumata et P.-A. Melliès, « Towards a formal theory of graded monads », Univ. of Tokyo, RIMS Kyoto Univ. et PPS CNRS Univ. Paris Diderot.
- [CD] M. Hasegawa, « Girard translation and logical predicates », /J. Functional Programming/, Research Institute for Mathematical Sciences, Kyoto Univ., Japon.
- [CE] P.-L. Curien, « Introduction to linear logic and ludics, Part I », préprint, 2005, arXiv:cs/0501035v1. (consulted, not inserted)

**Grappe F2** (`…-F2`), EdA:1055–1063:
- [CF] J. Paykin et S. Zdancewic, « A linear/producer/consumer model of classical linear logic », Univ. of Pennsylvania, Philadelphie, États-Unis.
- [CG] M. Hasegawa, « On traced monoidal closed categories », Research Institute for Mathematical Sciences, Kyoto Univ., Japon, 28 nov. 2007.
- [CH] V. de Paiva et H. Eades III, « Dialectica categories for the Lambek calculus », préprint, 2018, arXiv:1801.06883v1.
- [CI] R. F. Blute, J. R. B. Cockett et R. A. G. Seely, « Differential categories », /Math. Structures in Computer Science/, vol. 16, p. 1049-1083, 2006. doi: 10.1017/S0960129506005676.

**Grappe F3** (`…-F3`), EdA:1384–1395:
- [CJ] D. R. Licata, M. Shulman et M. Riley, « A fibrational framework for substructural and modal logics », Wesleyan Univ. et Univ. of San Diego, États-Unis.
- [CK] G. A. Kavvos, « The many worlds of modal λ-calculi: I. Curry-Howard for necessity, possibility and time », préprint, 2016, arXiv:1605.08106v1.
- [CL] E. Ritter et A. M. Pitts, « A fully abstract translation between a λ-calculus with reference types and Standard ML », Oxford Univ. Computing Laboratory et Cambridge Univ. Computer Laboratory, sept. 1994.
- [CM] G. Bellin, V. de Paiva et E. Ritter, « Extended Curry-Howard correspondence for a basic constructive modal logic », nov. 2001. (consulted)
- [CN] N. Alechina, M. Mendler, V. de Paiva et E. Ritter, « Categorical and Kripke semantics for constructive modal logics », version préliminaire. (consulted)

**Grappe F4** (`…-F4`), EdA:1709–1726:
- [CO] P.-A. Melliès et N. Zeilberger, « Functors are type refinement systems », CNRS et Univ. Paris Diderot ; MSR-Inria Joint Centre.
- [CP] E. Harington et S. Mimram, « ∞-categorical models of linear logic », LIX, CNRS, École polytechnique, Palaiseau, France.
- [CQ] M. Gaboardi et M. Piccolo, « What is a model for a semantically linear λ-calculus? », Univ. degli Studi di Bologna et Politecnico di Torino ; et « Categorical models for a semantically linear λ-calculus », Univ. degli Studi di Torino.
- [CR] C. Berger, P.-A. Melliès et M. Weber, « Monads with arities and their associated theories », /J. Pure and Applied Algebra/, 2011. doi: 10.1016/j.jpaa.2012.02.039.
- [CS] A. Díaz-Caro, M. Ivnisky et O. Malherbe, « An algebraic extension of intuitionistic linear logic: The LS!-calculus and its categorical model ». (consulted)
- [CT] W. Nawrocki, « Kripke-Joyal forcing as a modality in Lean 4 », note, avr. 2024. (consulted)

**Batch Q4bis / L4b** (`K7PL-Q4bis-L4b-20260727`), EdA:2103–2113:
- [CU] B. Toninho et N. Yoshida, « Interconnectability of session-based logical processes », /Proc. ACM Program. Lang./, NOVA-LINCS Univ. Nova de Lisboa et Imperial College London.
- [CV] L. Caires et J. A. Pérez, « Linearity, control effects, and behavioral types », NOVA LINCS Univ. Nova de Lisboa et Univ. of Groningen.
- [CW] S. Castellan, L. Stefanesco et N. Yoshida, « Game semantics: Easy as Pi — Introducing programming game semantics », Imperial College London et IRIF Univ. Paris Diderot.
- [CX] C. Bach Poulsen et C. van der Rest, « Hefty algebras: Modular elaboration of higher-order algebraic effects », /Proc. ACM Program. Lang./, vol. 7, n° POPL, art. 62, janv. 2023. Delft Univ. of Technology, Pays-Bas.

**Batch Q4ter, grappe G1** (`K7PL-Q4ter-L4t-20260727-G1`), EdA:2441–2449:
- [DA] J. Jacobs, « A self-dual distillation of session types (Pearl) », in /36th European Conf. Object-Oriented Programming (ECOOP 2022)/, LIPIcs. Schloss Dagstuhl, 2022, art. 23. doi: 10.4230/LIPIcs.ECOOP.2022.23.
- [DB] B. van den Heuvel et J. A. Pérez, « Comparing session type systems derived from linear logic », préprint, 2024, arXiv:2401.14763v3.
- [DC] P. Wadler, « Propositions as sessions », Univ. of Edinburgh, R.-U.
- [DD] L. Padovani, « Fair termination of asynchronous binary sessions », Dept. of Computer Science and Engineering, Univ. of Bologna, Italie.

**Grappe G2** (`…-G2`), EdA:2797–2809:
- [DE] D. Racordon, E. Flesselle et C. N. Pham, « On the state of coherence in the land of type classes », LAMP, EPFL, Suisse.
- [DF] G.-J. Bottu, N. Xie, K. Marntirosian et T. Schrijvers, « Coherence of type class resolution », KU Leuven, Belgique, et Univ. of Hong Kong, Chine.
- [DG] T. Schrijvers, B. C. d. S. Oliveira, P. Wadler et K. Marntirosian, « COCHIS: Stable and coherent implicits », /J. Functional Programming/, vol. 29, art. e3, p. 1-82, 2019. doi: 10.1017/S0956796818000242.
- [DH] G. Gonthier, B. Ziliani, A. Nanevski et D. Dreyer, « How to make ad hoc proof automation less ad hoc ». (consulted)
- [DI] S. Vivien, D. Rémy et G. Scherer, « On the design and implementation of modular explicits », in /JFLA 2026 — 37es Journées Francophones des Langages Applicatifs/, Oberbronn, France, janv. 2026. hal-05428136.

**Grappe H1, layer 1** (`K7PL-L1-20260731-H1`, 2026-07-31), EdA:4886–4898, 4692:
- [EA] LMAX Exchange, « Disruptor: High performance alternative to bounded queues for exchanging data between concurrent threads », M. Thompson, D. Farley, M. Barker, P. Gee, A. Stewart, mai 2011.
- [EB] DPDK Project, « Ring library », /Data Plane Development Kit/, v26.07.
- [EC] OASIS, « Virtual I/O Device (VIRTIO) specification », version 1.x.
- [ED] R. Recio, B. Metzler, P. Culley, J. Hilland et D. Garcia, « A Remote Direct Memory Access Protocol specification », RFC 5040, IETF, oct. 2007.
- [EE] SPIR-V. (consulted)
- [EF] WebAssembly Community Group, « WebAssembly core specification » et « The WebAssembly component model ».
- [EG] io_uring(7). (consulted)
- Separately, unkeyed: « Trois spécifications entrent en bibliographie : Arrow v25.0, Cap'n Proto, SBE. » (EdA:4623)

**Grappe I1, Q4ter reserve** (`K7PL-Q4ter-I1-20260801`, 2026-08-01), EdA:5848, 5872, 6092–6101:
- [FA] R. Horne, « Session subtyping and multiparty compatibility using circular sequents », in /31st Int. Conf. Concurrency Theory (CONCUR 2020)/, LIPIcs, art. 12. Schloss Dagstuhl, 2020. doi: 10.4230/LIPIcs.CONCUR.2020.12.
- [FB] van den Heuvel et Pérez (2024), /A Gentle Overview of Asynchronous Session-based Concurrency: Deadlock Freedom by Typing/. (consulted)
- [FC] D. Mostrous et V. T. Vasconcelos, « Affine sessions », in /16th Int. Conf. Coordination Models and Languages (COORDINATION 2014)/.
- [FD] S. Lindley et J. G. Morris, « Talking bananas: Structural recursion for session types », Univ. of Edinburgh, R.-U.
- [FE] A. Das, J. Hoffmann et F. Pfenning, « Parallel complexity analysis with temporal session types », /Proc. ACM Program. Lang./, vol. 2, n° ICFP, art. 91, sept. 2018, 30 p. doi: 10.1145/3236786.
- [FF] Castagna, Dezani-Ciancaglini, Giachino, Padovani, /Foundations of Session Types/. (consulted)

**Grappe B1, lot B** (`K7PL-lotB-B1-20260801`), EdA:6258–6262, 6431–6439:
- [GA] H. Saffrich, J. Spaderna, P. Thiemann et V. T. Vasconcelos, « Borrowing from session types », Univ. of Freiburg, Allemagne, et Univ. of Lisbon, Portugal.
- [GB] B. Ekici et N. Yoshida, « Formalising asynchronous session subtyping », Dept. of Computer Science, Univ. of Oxford, R.-U.
- [GC] L. Caires et B. Toninho, « The Linear Session Abstract Machine », Univ. de Lisboa, Instituto Superior Técnico et INESC-ID, Lisbonne, Portugal.
- [GD] K. Honda, N. Yoshida et M. Carbone, « Multiparty asynchronous session types », in /POPL/.
- [GE] Barros, Dumas, Oaks, /A Critical Overview of WS-CDL/.
- [GF] Hüttel /et al./, /Foundations of Session Types and Behavioural Contracts/.

**Grappe D1, Datalog** (`K7PL-DATALOG-D1-20260801`), EdA:7215, 7236, 7482–7495 (keys reused):
- [DA] M. Arntzenius et N. R. Krishnaswami, « Datafun: A functional Datalog », Univ. of Birmingham, R.-U.
- [DB] H. Zhao, S. Deep, P. Koutris, S. Roy et V. Tannen, « Evaluating Datalog over semirings: A grounding-based approach », /Proc. ACM Manag. Data/, vol. 2, n° 2 (PODS), art. 90, mai 2024. doi: 10.1145/3651591.
- [DC] A. Z. Fan, P. Koutris et S. Roy, « Circuits and formulas for Datalog over semirings », /Proc. ACM Manag. Data/. doi: 10.1145/3725230.
- [DD] /Right-Adjoints for Datalog Programs/. (consulted)
- [DE] M. Kaminski /et al./, « The complexity and expressive power of limit Datalog », /J. ACM/. doi: 10.1145/3495009.
- [DF] A. Sahebolamri /et al./, « Bring your own data structures to Datalog », Syracuse Univ., É.-U. doi: 10.1145/3622840.
- [DG] Gilray, Kumar, Micinski, /Compiling Data-Parallel Datalog/. (consulted)

**Grappe J1, lot J** (`K7PL-LOTJ-J1-20260801`), EdA:7877–7895, 8102–8111:
- [JA] C. Torczon, E. Suárez Acevedo, S. Agrawal, J. Velez-Ginorio et S. Weirich, « Effects and coeffects in call-by-push-value », /Proc. ACM Program. Lang./, vol. 8, n° OOPSLA2, art. 310, oct. 2024. doi: 10.1145/3689750.
- [JB] D. Marshall et D. Orchard, « Graded modal types for integrity and confidentiality », Univ. of Kent, R.-U.
- [JC] D. Orchard, V.-B. Liepelt et H. Eades III, « Quantitative program reasoning with graded modal types », doi: 10.1145/3341714.
- [JD] Gaboardi, Katsumata /et al./, /Combining Effects and Coeffects via Grading/.
- [JE] /A graded modal approach to relaxed semantic declassification/ (CSF).
- [JF] A. Sabelfeld et A. C. Myers, « A model for delimited information release ».
- [JG] /Required Information Release/.
- [JH] /The Duality of Information Flow: Reconciling Robust Downgrading with Non-Interference/.
- [JI] « Grappe temporelle, huit entrées » (no individual references).
- [JJ] /Mechanized Logical Relations for Termination-Insensitive Noninterference/.
- [JK] /Simple Noninterference from Parametricity/.
- [JL] /Simple Noninterference by Normalization/.

**Grappe K1, T-39** (`K7PL-T39-K1-20260802`, 2026-08-02), EdA:8857–8910, 9105–9110:
- [KA] Torczon /et al./ (already supplied, re-read).
- [KB] A. Das, J. Hoffmann et F. Pfenning, « Parallel complexity analysis with temporal session types », /Proc. ACM Program. Lang./, vol. 2, n° ICFP, art. 91, sept. 2018. doi: 10.1145/3236786.
- [KC] M. A. Mannucci et C. Thuro, « Resource-bounded type theory: Compositional cost analysis via graded modalities », arXiv:2512.06952, déc. 2025.
- [KD] Gaboardi et Katsumata, /Combining Effects and Coeffects via Grading/.
- [KE] /Same Coeffect, Different Base/ (75 p.).
- [KF] /A Unifying Type-Theory for Higher-Order (Amortized) Cost Analysis/.
- [KG] /A Category-Theoretic Framework for Dependent Effect Systems/ (75 p.).
- [KH] Erné et Picado, /Tensor Products and Relation Quantales/.
- [KI] /Categories of commutative semicartesian quantale-valued sets/ (186 p.).
- [KJ] /Entropic Hopf algebras and models of…/.
- [KK] Heinle, /Computational Approaches to Problems in Noncommutative Algebra/ (141 p.).
- [KL] Jeffrey, /LTL Types FRP/.
- [KM] /Time Aware Compilation Verified: A Category-Theoretic Approach in Rocq/.

**Grappe L1, T-38a** (`K7PL-T38a-L1-20260802`), EdA:9659–9665:
- [LA] V. Liepelt, D. Marshall et D. Orchard, « Same coeffect, different base: Connecting two dominant approaches to graded types (with appendices) », arXiv:2606.28042v2 [cs.PL], juil. 2026.
- [LB] M. Gaboardi, S. Katsumata, D. Orchard, F. Breuvart et T. Uustalu, « Combining effects and coeffects via grading ». Note: « déjà au document sous la clé GABOARDI ».

**Grappe L2, L-003** (`K7PL-L003-L2-20260802`), EdA:9805, 9979–9982:
- [MA] Gaboardi, Katsumata /et al./ ; « déjà au document sous la clé GABOARDI ».
- [MB] S. Kura, M. Gaboardi, T. Sekiyama et H. Unno, « A category-theoretic framework for dependent effect systems », arXiv:2601.14846v1 [cs.LO], janv. 2026.

**Grappe N1, T-29** (`K7PL-T29-N1-20260802`), EdA:10091–10093, 10126–10127, 10313–10321:
- [NA] C. Fournet et G. Gonthier, « The reflexive CHAM and the join-calculus », INRIA Rocquencourt, France.
- [NB] B. C. Pierce et D. Sangiorgi, « Behavioral equivalence in the polymorphic pi-calculus ».
- [NC] Kobayashi, /Linearity and the Pi-Calculus/. (consulted)
- [ND] G. Berry et G. Boudol, « The chemical abstract machine ».
- [NE] Sakayori, /Wiring the π-calculus to Denotational Semantics/ (2026, 58 p.). (consulted)
- Unkeyed in the same scope: [13] /The Join Calculus: a Language for Distributed Mobile Programming/; « [03] Pict » (consulted).

**Grappe P1, T-36 (c, e, f)** (`K7PL-T36cef-P1-20260802`), EdA:10482–10484, 10641–10647:
- [PA] M. Algehed et J.-P. Bernardy, « Simple noninterference from parametricity », /Proc. ACM Program. Lang./, vol. 3, n° ICFP, art. 89, août 2019, 22 p. doi: 10.1145/3341693.
- [PB] S. Chong, « Required information release », Harvard Computer Science Group, rapp. tech. TR-04-10, 2010. doi: 10.1109/CSF.2010.22.
- [PC] A. Sabelfeld et A. C. Myers, « A model for delimited information release ». « Déjà au document sous la clé SABELFELD. »
- [PD] /Mechanized Logical Relations for Termination-Insensitive Noninterference/.
- [PE] /The Duality of Information Flow: Reconciling Robust Downgrading with Non-Interference/.
- [PF] /A graded modal approach to relaxed semantic declassification/.

**The specification's own keys** (uppercase, as seen in EdA). Useful when comparing with the repository bibliography:
- DCOI, BRUNEL, FUKIHARA, XIE, VOLLMER, AZEVEDO-SEP, LEMAY (EdA:3053–3055);
- VALE-LAYERED (EdA:3062);
- ABEL-DE and THEOCHARIS (EdA:3733–3734, written @@ABEL-DE@@, @@THEOCHARIS@@);
- GABOARDI (EdA:9664), SABELFELD (EdA:10647);
- TORCZON and DAS-HOFFMANN (EdA:8846).

**Works named without a key.** A comparison should also cover these:
- Kelly and Mac Lane, /Coherence in closed categories/ (1971) (EdA:604, 1729);
- Lorenzen et al. (EdA:160);
- the semantic-probe authors (EdA:3650–3669): Bird & Paterson, Šefl, Sannier & Baillot, Kurz et al., Kellison et al., Knoth et al., Antonelli et al., Allais et al., Abel–Danielsson–Vezzosi, Abel–Danielsson–Eriksson, Kidney & Wu;
- the titles « Curry and Howard meet Borel » and « erased univalence » (EdA:3626);
- Rondon-Kawaguchi-Jhala, Xi-Pfenning, Damas-Milner (EdA:3833);
- Herlihy and Wing (EdA:222);
- Gay–Vasconcelos (EdA:76);
- Sabelfeld & Sands (EdA:7791);
- Joyal–Street–Verity (EdA:834);
- the unread Q4ter reserve (EdA:2811–2815): Dreyer, Sterling & Harper, Marntirosian et al., Flesselle, Fu et al., Mocanu, Krebbers et al. (MoSeL);
- in PR: « Théorie de modes LSR, que le manuscrit cite déjà en [6] » (PR:156) and « Internalizing Representation Independence with Univalence » (PR:133).

---

## Summary table: the 33 names (plus Oz/Mozart)

| Name | Trace (file:line) | Who | What it says |
|---|---|---|---|
| AWK | none | — | — |
| Alef | none | — | — |
| Analytica | none | — | — |
| Ballerina | none | — | — |
| CLAIRE | none | — | only the French adjective « claire » (EdA:3293) |
| Chapel | none | — | — |
| Curry (the language) | none | — | only « Curry-Howard » (EdA:1200, 1216, 1886, 2242, 5749) and Curry-style typing (EdA:1483, 1640), i.e. the logician |
| Cypher | none | — | — |
| Dylan | none | — | — |
| ECL | none | — | — |
| Eiffel | none | — | — (the « contract » special form, Spec:750, names no language) |
| Elixir | none | — | — (Erlang is not named either; LFE is, Spec:863) |
| Forsp | none | — | — |
| Fortran | none | — | — |
| Gambit Scheme | none | — | — (Gerbil is named at Spec:863, 988, 1067; Gambit is not) |
| Janus | none | — | — |
| Joy | none | — | only « Joyal » (EdA:382, 834, 905, 1509) |
| Kap | none | — | — |
| Logo | none | — | — |
| MultiLisp | none | — | — |
| **Nim** | **Spec:287** | **assistant** | « j'ai ajouté Zig/Nim, Clean et Idris/Agda comme exemples qui s'approchent de K7PL sur un seul axe » (added to §1.2 of the rewritten specification) |
| Prolog | none | — | — (related but unnamed: « logic comme moteur de backtracking complet » rejected, Spec:1029; « logic au narrowing », Spec:750) |
| REXX | none | — | — |
| GCC RTL | none | — | — |
| Red / Red/System / Rebol | none | — | — |
| SPARQL | none | — | — |
| Scala | none | — | only the author « Scalas » (EdA:5794, 6191) |
| Simula | none | — | — |
| Soufflé | none | — | — (Datalog solvers discussed without naming it, EdA:7236–7239) |
| TRAC | none | — | only « tracée » (EdA:834 and others) |
| Tea | none | — | — |
| Verilisp | none | — | — |
| ed / sed | none | — | only the query wildcard « mechani?ed » (EdA:7781) |
| Oz / Mozart | none | — | — |
