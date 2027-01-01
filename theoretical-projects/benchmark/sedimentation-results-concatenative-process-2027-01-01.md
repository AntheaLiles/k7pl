<!--
SPDX-FileCopyrightText: 2027 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Concatenative, process and actor family: questions settled by sedimentation (research record, 1 January 2027)

On 1 January 2027 the author asked that the questions choosing between theories, provenances, references and
mechanisms be researched and compared instead of being put to them:

> « Il y a de nombreuses questions me demandant de faire des choix entre des théories, des provenances, des
> références et des mécanismes => toutes ces questions doivent faire l'objet d'un travail de recherche et de
> comparaison et suivre la méthodologie de sédimentation. »

This record applies the [working protocol of #356](https://github.com/AntheaLiles/k7pl/blob/4dc3f279/theoretical-projects/sedimentation-protocol.md) to F-C1, F-C2, F-C4, the meaning part of F-C5, and F-C6 to F-C10. An assistant did the research on 1 January 2027, reading only; its report is
kept below as written, with local paths replaced by the commits they name.

The outcomes are positions reached by the protocol, not decisions. Each stays a dated position until the global lot
ratifies it (VOC-2026-10-26-002), and the author can reopen it with a note. A narrowed question goes back to the author
in its narrower form. Under F-X4 no correction of the genealogy data is applied before every family is answered: the
corrections below are proposals. Nothing in `spec/` changes. The family report it builds on is [language-family-concatenative-process-research-2026-12-31.md](language-family-concatenative-process-research-2026-12-31.md).

## Conventions

- Repository heads: main `4e4a401e`; #352 `ee7cc707`; #361 `be9d1b43` (family report, README and genealogy data under
  `theoretical-projects/benchmark/`); #335 `67aaf413` (branch `claude/lemma-lot-1`); early corpus
  `93468086:docs/recherche/corpus.md`.
- « Fam » is `#361:theoretical-projects/benchmark/language-family-concatenative-process-research-2026-12-31.md`.
  « Data » is `#361:theoretical-projects/benchmark/genealogy-data/`. « DF18 » and « DF1 » are the
  `declared-filiations-18-33` and `declared-filiations-1-17` reports in the same folder.
- The notes archive is not in a repository. It is cited as « notes, file:line ». The author is not named.
- Labels: **Fact** (read at a locator), **Interpretation** (my reading), **Hypothesis** (open to test). « Weak »
  marks a website or a repository, which sits below the citation rule (« norme ou article/livre de référence, jamais
  dépôt ou site seul »; a repository only dates an implementation).
- Working hypothesis for provenances (protocol, lines 94-98): « The edge holds when a designer attests it (F-X1) and
  K7PL borrows the element (F-L4). Its layer is the layer of the borrowed mechanism. » For « did X inspire K7PL »,
  F-X3 applies (`#361 README.md:665-666`: « Par la généalogie nous démontrions comment ces langages ont inspirés
  K7PL »), and the author's own testimony counts as the designer's attestation on the K7PL side.
- Layers, from main `spec/Spec/C1/GerminalAxiomatics.lean:827-853` (table `tab:sedimentation`): layer 3 cartesian,
  « Contraction et affaiblissement », μF, « Terminaison, référentialité »; layer 2 affine, « Affaiblissement seul »,
  νF, « Productivité, effets maîtrisés »; layer 1 linear, no structural rule, « Capabilités sous ⊗ », « Ressources
  uniques, supervision ».

---

### F-C1 — Is « acteur » a lineage?

- **Kind:** provenance.
- **Property (step 1):** an edge between two actor languages (Pony → Erlang, « parenté de modèle d'acteurs
  attestée », Data `language_origin.csv:124`) holds only if a designer attests the kinship (F-X1). An actor
  lineage would need a chain of such edges. The alternative is that each language reaches the actor model, a
  calculus node, by its own attested edge. The borrowed mechanism is the reaction to a message, read as a terminal
  coalgebra (main `C1/GerminalAxiomatics.lean:705-706`: « Un processus est un acteur, coalgèbre terminale d'un
  foncteur de comportement »). It belongs to layer 2 (νF). Axis: concurrency.
- **Candidates (step 2):**
  1. *No. The actor model stays a calculus node.* This is the author's choice of 27 Dec (notes,
     `k7pl-annexe-genealogie.md:13`): « Acteur et parallèle ne sont pas des filiations : ce sont, selon les cas, une
     feature de K7PL, familles acteurs et jonctions, sessions ou résilience, ou une propriété d'implémentation du
     langage source, BEAM pour LFE, Elixir et Erlang, canaux et goroutines pour Go, locales pour Chapel. » The
     designers attest edges from their language to the model:
     - Orca 2017 (Clebsch et al., OOPSLA, DOI 10.1145/3133896, OpenAlex W2762273594, author copy, full text
       grepped), §1: « Pony is an object-oriented programming language designed from the ground up to support
       lowlatency, highly concurrent applications written in the actor model of computation (Hewitt et al. 1973). »
     - Clebsch et al. 2015, « Deny Capabilities for Safe, Fast Actors » (AGERE!, DOI 10.1145/2824815.2824816,
       W2077987280, author copy, full text grepped), p. 1, cites « [3] G. Agha and C. Hewitt. Concurrent programming
       using actors » (1987).
     - Hewitt, Bishop and Steiger 1973 (IJCAI, W2131062488): checked in OpenAlex. Its text is quoted in Fam:112-115.
  2. *Yes. Actor languages are kin (Erlang, Pony).* Source: Data `language_origin.csv:124`. I checked it against
     the two papers it cites. Both set Erlang as a **contrast**:
     - Clebsch et al. 2015, p. 1: « A current trend in programming languages is to combine the actor-model [3] of
       concurrency with shared memory to eliminate the requirement to copy all messages between actors, as is done
       in languages such as Erlang [4]. »
     - Orca 2017, §1: « Alternatives such as Erlang and Java were considered but performance was felt to be
       inadequate for the former ».
     - The Erlang designer's own account of actors was not read: Armstrong, HOPL III 2007 (W2055483780, not open
       access), and Armstrong 2003, thesis (W2138247393; the download returned HTML).
- **Hypotheses (step 3):**
  - Option 1 needs only edges from a language to the calculus, each attested by that language's designers.
  - Option 2 needs a designer to attest a kinship between two languages, and K7PL to borrow the shared element
    through that kinship.
- **Working-hypothesis reading (in place of steps 4 and 5):**
  - *Fact.* K7PL's actor brick comes from the calculus:
    - main `C4/ActorScale.lean:24-26`: « Le modèle d'acteurs de Hewitt, Bishop et Steiger donne la brique : une
      entité dont le comportement se définit par la réaction à un message plutôt que par un état partagé »;
    - #352 `C4/ActorScale.lean:40-41`, from Thati, Ziaei and Agha: « Nous reprenons l'unicité du récepteur, la
      fraîcheur des créations et la persistance ».
  - *Fact.* What K7PL takes from Erlang is OTP and resilience, and it is only outside the spec: Data
    `relation_k7pl.csv:34` (« redémarrage au dernier état connu, send_after, grappes et livraison différée »,
    « hors-spec-seulement »).
  - *Fact.* What K7PL takes from Pony is zero-copy and reference capabilities (main `C4/ActorScale.lean:28-31`).
  - *Interpretation.* Neither borrowing passes through a Pony–Erlang kinship. The edge that carries the mechanism
    is language → actor model, in layer 2.
- **Prevalence (step 6):**
  - No postulate or axiom is touched by either option.
  - What is transcribed: designer texts support Pony → actor model (Orca; Deny Capabilities) and Pony → Erlang as a
    contrast (message copying).
  - Unmatched: option 2 has no designer attestation of kinship. Erlang → actor model is not attested in the
    sources I read.
  - Parameterise rather than add: retype row 124 with the A-G6 vocabulary (« contraste ») and open no « acteur »
    lineage.
- **Evidence status (step 7):** literature (designer papers, full text grepped); author choice of 27 Dec recorded
  in the notes. The author's reason, given at notes `k7pl-annexe-genealogie.md:3` (« une filiation acteur ou
  parallèle n'est pas pertinente comme filiation, car elle tient de l'implémentation du langage »), agrees.
- **Outcome (step 8):** **Settled, option 1** (the actor model stays a calculus node). Deciding step: 6, with
  F-X1. Proposed data changes, applied under F-X4 with the other families:
  - retype Pony → Erlang as « contraste attesté (copie des messages) »;
  - add Pony → modèle d'acteurs, « fondement théorique », sourced to Orca 2017 and Clebsch et al. 2015;
  - add Erlang → modèle d'acteurs only once a designer source is read.
- **Against #352:** agrees. #352 keeps the actor calculus (`C4/ActorScale.lean:24-41`) apart from Erlang and OTP
  (`:105-121`). Its profile « exclut les liens, moniteurs, arbres, stratégies et seuils de supervision » (`:115`).

### F-C2 — CSP: which state does the benchmark follow?

- **Kind:** provenance.
- **Property (step 1):** main `C4/ActorScale.lean:26-29` claims that Hoare's CSP gives « un canal typé dont
  l'alternance stricte d'émission et de réception fonde la dualité des protocoles du chapitre 3 et la
  synchronisation par anneaux verrou-libres ». The edge CSP → K7PL holds if K7PL borrows the CSP element (F-L4).
  - Layers: sessions are layer 1 (main `C3/ValueConstraints.lean:231`: « Un protocole se déclare en couche 1 »).
    Mailboxes and rings are at system scale.
  - Axis: concurrency.
- **Candidates (step 2):**
  1. *Contrast*, #352 `C4/ActorScale.lean:73-74`: « En K7PL, le dépôt en boîte et le retrait peuvent survenir à
     des instants distincts. Le rendez-vous ne justifie donc ni la dualité des sessions ni le transport par anneaux
     sans verrou. »
  2. *Filiation*: main `C4/ActorScale.lean:26-29`, quoted above.
  3. *Wait for #352 to be merged* (procedural).

  Primary source: Hoare 1978, « Communicating Sequential Processes », CACM 21(8) (DOI 10.1145/359576.359585,
  W4211008702), full text read.
  - §2: corresponding input and output commands are « executed simultaneously »: « The requirement of
    synchronization of input and output commands means that an implementation will have to delay whichever of the
    two commands happens to be ready first. »
  - §7.3, « Port Names »: named channels are discussed only as an alternative to naming processes.
  - §7.4, « Automatic Buffering »: « As an alternative to synchronization of input and output, it is often proposed
    that an outputting process should be allowed to proceed even when the inputting process is not yet ready to
    accept the output. … I have deliberately rejected this alternative ».
- **Hypotheses (step 3):**
  - CSP 1978: synchronous, unbuffered communication, addressed to named processes, with no typed channel.
  - The filiation needs K7PL to borrow either the rendezvous or the alternation as the ground of duality.
- **Working-hypothesis reading (in place of steps 4 and 5):**
  - *Fact.* K7PL derives duality from linear implication, not from a rendezvous:
    - main `C3/ValueConstraints.lean:163-165`: « La dualité tombe alors du retournement des arguments :
      τ₁ ⊸ τ₂ est dual de τ₂ ⊸ τ₁ »;
    - main `C1/GerminalAxiomatics.lean:706-707`: « Un canal est une session typée, dont la dualité se déduit du
      retournement des arguments de l'implication linéaire ».
  - *Fact.* K7PL's mailboxes are asynchronous (#352 `:73`). Asynchronous buffering is the alternative Hoare names
    and rejects in §7.4.
  - *Interpretation.* No CSP element is borrowed, so F-L4 fails for the filiation. The contrast is attested by
    CSP's own designer, since he states the buffered alternative and sets it aside.
  - CSP stays a calculus node through Go (Data `language_origin.csv:89`; Go FAQ, weak: « ideas from languages
    inspired by Tony Hoare's CSP, such as Newsqueak and Limbo (concurrency) »).
- **Prevalence (step 6):**
  - No postulate is in conflict.
  - Option 2 conflicts with main's own derivation of duality (C1:706-707, C3:163-165), which is stated in the spec.
  - Option 2's hypotheses are unmatched: rendezvous and typed channels.
  - Option 3 is procedural. Under F-X4 the rows are applied together after every family, so waiting changes
    nothing.
- **Evidence status (step 7):** literature result with hypotheses matched (Hoare 1978 read). The contrast is an
  argued assertion in #352.
- **Outcome (step 8):** **Settled, option 1 (contrast).** Deciding step: 6.
  - The CSP row of `relation_k7pl` (Fam:375, item 7) should read « contraste » and name the reading it follows.
  - The sentence at main `C4/ActorScale.lean:26-29` is specification text. Changing it is the **author's**.
  - *Interpretation.* The author's 27 Dec heading, which lists « CSP » among the « descendances attestées » (notes,
    `k7pl-annexe-genealogie.md:13`), names a family of languages (Newsqueak, Limbo, Go). It does not claim that K7PL
    borrows the rendezvous, so it is consistent with this outcome.
- **Against #352:** agrees.

### F-C4 — Which calculus names the trains of layer 3?

- **Kind:** theory. CALC-21, which asks whether κ is situated or stated, is separate and is not settled here.
- **Property (step 1):** the calculus that names layer-3 trains must satisfy four conditions, in layer 3, on the
  resources axis (polarity: pure):
  - be typed, with a fixed arity (main `C5/SpecialisedNotations.lean:43-49`: trains « selon l'arité de leurs
    mots »);
  - admit contraction and weakening, since a fork reads its argument twice (#352 `C5/SpecialisedNotations.lean:67`:
    « Les deux lectures de x utilisent la structure cartésienne de la couche 3 »);
  - be total, since layer 3 guarantees « Terminaison »;
  - be first-order for the train itself, with the modifiers on a separate side.
- **Candidates (step 2):**
  1. *κ-calculus*: Hasegawa 1995, « Decomposing typed lambda calculus into a couple of categorical programming
     languages », LNCS 953, pp. 200-219 (DOI 10.1007/3-540-60164-3_28, W1762925969). I checked the abstract on the
     author's page: « one of them provides a first-order programming style whereas the other does higher-order … we
     can decompose typed lambda calculus into them ». The body was not verified: the PDF text layer is garbled.
     #352 `C5/SpecialisedNotations.lean:51`: « Hasegawa distingue le calcul contextuel κ et le calcul fonctionnel ζ ».
  2. *Kerby's concatenative combinators*: « The Theory of Concatenative Combinators », tunes.org/~iepos/joy.html
     (« Completed June 19, 2002. Updated February 5, 2007. »). Weak (site only). Read:
     - « roughly speaking, a combinator is a program that duplicates, destroys, rearranges, or restructures items on
       the stack »;
     - the theory is « basically a subset of Joy in which programs are the _only_ kind of data »;
     - a system without destruction is « conservative »; one with « both these restrictions » (no duplication, no
       destruction) is « linear ».
  3. *Both.*

  Literature added (abstracts only, OpenAlex):
  - Kleffner 2017, « A foundation for typed concatenative languages » (DOI 10.17760/d20467250, W4319920391);
  - Stoddart and Knaggs 1993, « Type inference in stack based languages » (DOI 10.1007/bf01212404, W1999426543);
  - Andrade and Gualandi, SBLP 2024, « Converting Combinatory Logic to and from Concatenative Calculus »
    (DOI 10.5753/sblp.2024.3460, W4403427762), whose abstract says that first-order stack programs map to regular
    combinators.
- **Hypotheses (step 3):**
  - κ: simply typed and first-order. Abstracting a parameter x : C from f : A → B gives C × A → B (#352 C5:52). The
    product is cartesian under Proposition 3 (#352 C5:53-54). Termination is Hasegawa's Proposition 5, as named by
    #352; I did not verify it.
  - Kerby: untyped and higher-order (quotations are the only data), with duplication, destruction and application.
    *Interpretation (my derivation).* With `dup` and `i`, `[dup i] dup i` reduces to `[dup i] [dup i] i`, then back
    to `[dup i] dup i`. The conservative system (no destruction) therefore already diverges. The linear system has
    no `dup`. No affine system is named.
- **Deposit and ascent (steps 4 and 5), axis: resources.**
  - κ uses contraction and weakening through the product, which only layer 3 admits. It is typed and first-order,
    so it deposits in layer 3. Layer 3 is the top of the resource inclusion, so no ascent is needed.
  - Kerby's full and conservative systems use contraction and admit divergence, so they enter by no termination
    door. Step 4 sends such a candidate down to layer 2, but layer 2 refuses contraction. As a pure calculus they
    sit in no layer.
  - Kerby's linear system deposits in layer 1. It cannot write a fork, which needs `dup` (#352 C5:46: « Son arité
    seule ne donne aucun droit de copie »).
  - The stack reading (« il s'exécute de droite à gauche sur la pile », main C5:48-49) is an operational reading,
    not a calculus. Kerby stays a comparison for it.
- **Prevalence (step 6):**
  - Kerby as the name of layer 3 conflicts with layer 3's admission by termination (main `C1:827-853`).
  - What is formalised: #352 `proofs/Metatheory/ContextualCalculus.lean` instantiates κ in the function model. Its
    docstring says it « does not derive cartesianness in an arbitrary contextually complete category (Prop. 3),
    termination (Prop. 5), or correctness for a K7PL compiler ». I did not build it.
  - Unmatched hypotheses of κ, which stay obligations:
    - execution order on the stack;
    - the modifiers (the ζ side, #352 C5:56);
    - termination: #352 C5:78 says « Le calcul κ seul ne justifie ni cet abaissement ni la terminaison de
      l'ensemble de la couche 3 »;
    - equivalence with the full train language: #352 `wiki/calculi-foundations-roadmap.md:278` says « The
      equivalence of the complete L3 train language with κ is not established. »
  - Parameterise: κ names the first-order fragment, and no new calculus is added.
- **Evidence status (step 7):**
  - literature result with its hypotheses partly matched (I verified the abstract only);
  - a formalised and proved property in the function model only (#352);
  - a bounded test (#352 `wiki/calculi-specification-evidence.md:301-327`: « This is bounded evidence »);
  - no proof for K7PL's compiler.
- **Outcome (step 8):** **Settled, option 1 (κ).** Deciding step: 4. Kerby is kept as a comparison for the stack
  reading. A lead for that comparison is Andrade and Gualandi 2024.
- **Against #352:** agrees. #352 C5:49-56 names κ. Kerby does not appear there.

### F-C5 (meaning) — Is K7PL's « capabilité » an object capability, a linear token, or both?

- **Kind:** mechanism, split card.
  - Part taken: what the construct is.
  - Left elsewhere: which source to cite is settled in the [references record](sedimentation-results-references-2027-01-01.md#f-c5-source-part--dennis-and-van-horn-1966-miller-2006-or-both). The word « capabilité », and whether its gloss should
    carry the object-capability promise, stays with the **author**.
- **Property (step 1):** the meaning must fit what the spec fixes. Layer 1, with its cartesian image for reading.
  Axis: resources; effects for the transversal capabilities.
  - (i) main `Refs/GlossList.lean:86-88` (same text on #352): « Valeur de couche 1 qui autorise un accès et dont la
    détention est la seule voie vers cet accès, la perdre revenant à perdre le droit. »
  - (ii) main `C3/GradedSystem.lean:405-406`: a `WriteCap` « porte un grade linéaire strict, 𝒢=1 : sa duplication
    est exclue par l'absence de diagonale ».
  - (iii) `:410-412`: a `ReadCap` is « l'image, par le foncteur qui va du fragment linéaire au fragment cartésien,
    de la région gouvernée par la WriteCap ».
  - (iv) main `C1/Postulates.lean:292-298`: P3 and P4 « se déduisent de deux faits … l'absence de diagonale dans C,
    qui interdit de dupliquer une capacité, et l'unicité de son introduction ».
  - (v) main `C4/ActorScale.lean:87` (#352 `:205`): « `EntityRef` désigne une entité et sa durée de vie, sans
    conférer à lui seul un droit d'accès. »
  - (vi) main `C3/GradedSystem.lean:446-451`: transversal capabilities, `:requires [NetworkCap ClockCap]`, « la
    capacité n'est jamais qu'un grade porté par le type ».
- **Candidates (step 2):**
  1. *Object capability in Miller's sense.* Miller 2006, PhD thesis « Robust Composition » (W2157514610), read from
     the erights.org PDF:
     - p. 65: « A reference provides access to an object, indivisibly combining designation of the object, the
       permission to access it, and the means to access it. »
     - p. 20: « capabilities bundle designation with permission [Lev84] ».
     - p. 68: « only connectivity begets connectivity—all access must derive from previous access ».
     - The origin, Dennis and Van Horn 1966 (DOI 10.1145/365230.365252, W4249212548), was not read.
  2. *Linear resource token, or static capability.*
     - Crary, Walker and Morrisett, POPL 1999 (DOI 10.1145/292540.292564, W2038677544), and Walker, Crary and
       Morrisett, TOPLAS 2000 (DOI 10.1145/363911.363923, W2070111977). Both abstracts (OpenAlex): « The central
       novelty is the use of static capabilities to specify the permissibility of various operations, such as
       memory access and deallocation. In order to ensure capabilities are relinquished properly, the type system
       tracks aliasing information using a form of bounded quantification. » Bodies not read.
     - Van Strydonck, Piessens and Devriese 2019 (DOI 10.1145/3341688, W2966793605), abstract: « linear
       capabilities for which the hardware enforces that they cannot be copied ». Cited at #352
       `C6/WhatTheSolverReturns.lean:450`.
  3. *Both*, as Pony claims. Clebsch et al. 2015, p. 2: « The term object capabilities has been coined by Mark
     Miller … In our work, reference capabilities offer a partition of the operations into those which may read, or
     write the object, or pass the object on to a different actor … Pony is both an object capability and reference
     capability secure language. » Also: « A tag reference capability allows identity comparison and asynchronous
     method call, but does not allow reading from or writing to the reference. »

  Added by the literature, for transversal capabilities only: effects as capabilities, Brachthäuser et al. 2020
  (DOI 10.1145/3428194, W3107145433), cited at main `C1/GerminalAxiomatics.lean:602`. OpenAlex record checked; text
  not read.
- **Hypotheses (step 3):**
  1. References bundle designation and authority. They are freely copied (contraction) and passed in messages.
     Invoking one is an effect. Revocation goes through a caretaker (Miller §9.3).
  2. A capability is static and erased. A unique capability is never duplicated. It ranges over a region and is
     relinquished when the region is deallocated.
  3. Static qualifiers sit on otherwise copyable references: `iso` is unique, and `tag` designates without
     read/write authority. On top, the language has no ambient authority.
- **Deposit and ascent (steps 4 and 5), axis: resources.**
  - Candidate 1 needs contraction on the reference that carries authority. It cannot sit in layer 1, where the
    gloss puts capabilities, nor in layer 2 (affine). Layer 3 admits contraction but is pure, while invoking a
    reference is an effect. As a whole, candidate 1 deposits in no layer.
  - A unique static capability (candidate 2) uses no structural rule, so it deposits in layer 1. Its ascent to the
    cartesian fragment forgets linearity only, which is what (iii) says of `ReadCap`, so step 5 passes.
  - Candidate 3 splits: its reference-capability half behaves like candidate 2, its object-capability half like
    candidate 1.
- **Prevalence (step 6):**
  - Candidate 1, as the meaning of `WriteCap`, removes what P3 and P4 are derived from (Postulates:292-298), so it
    is out.
  - Its bundling of designation with authority also contradicts the definition of `EntityRef` (v). Interpretation:
    K7PL's split between designation and authority is closer to Pony's `tag` than to Miller.
  - Candidate 2 survives. It carries the one object-capability property the gloss states: holding is « la seule
    voie vers cet accès », which matches Miller's « only connectivity begets connectivity » and the absence of
    ambient authority. #352 `C4/ActorScale.lean:132` defines the term: « L'autorité ambiante concerne les droits
    disponibles sans transfert explicite ». Main `C4/MemoryModels.lean:24-37` situates Choudhury and Krishnaswami's
    « sans autorité ambiante » without adopting it.
  - Unmatched, and kept as obligations:
    - revocation, which main `C4/SystemScale.lean:647` keeps distinct (« Le retrait d'une capacité du contexte
      typé et la révocation d'un accès déjà accordé sont des obligations distinctes »);
    - the grade of the transversal capabilities (vi), which the spec does not state. Effects as capabilities is
      nearer to them than any of the three options.
  - Parameterise: nothing is added. The gloss is already candidate 2 plus the no-ambient-authority clause.
- **Evidence status (step 7):**
  - definition (the gloss);
  - argued assertion (the P3/P4 derivation; « Ce chapitre en retient l'obligation, non la preuve »,
    Postulates:298);
  - a bounded model-checked property on #352 (`C4/MemoryModels.lean:108-116`, TLC, two fibrilles and two cells);
  - literature for candidate 2 from abstracts only.
- **Outcome (step 8):** **Settled, option 2.** A K7PL capability is a linear, static resource token, and the
  language keeps the object-capability discipline of no ambient authority. It is not an object capability in
  Miller's sense, because designation is carried separately by `EntityRef` and the authority cannot be duplicated.
  Deciding step: 6. Two points go elsewhere:
  - Residual for the author (the word part of the card): should the gloss of « capabilité » say that it does not
    designate? (a) yes, name `EntityRef` as the designation; (b) no, leave the gloss as it is.
  - The grade of the transversal capabilities is a separate open obligation, not settled here.
- **Against #352:** agrees. #352 keeps the same gloss and grades, and adds « Une `WriteCap` borne l'autorité
  d'écriture. Cette borne seule admet zéro écriture » (`C3/GradedSystem.lean:546`). That sentence reads the
  capability as an authority token, not an obligation.

### F-C6 — The Simula semicoroutine trait (DF18 §28)

- **Kind:** provenance.
- **Property (step 1):** the edge Simula → K7PL holds if the author attests it and K7PL borrows the element; the
  question is which element. The borrowed mechanism is the `@:stream` of layer 2 (νF, productivity). Axis:
  concurrency, as a sequential transfer of control.
- **Candidates (step 2):** *validate* or *reject* the proposed trait (DF18:404-405): « class objects as
  quasi-parallel processes: call/detach semicoroutines and resume coroutines, sequenced on a simulated-time event
  list ».
  - Dahl and Hoare 1972, « Hierarchical Program Structures » (W1913831283), p. 186, as recorded in DF18:401-404 and
    not re-read by me: « the generated object remains subordinate to the main program, and for this reason is
    sometimes known as a Semicoroutine. »
  - Dahl and Nygaard 1966 (W2145459199), abstract: « quasi-parallel processing ».
  - Added by the literature for the word « asymétriques »: de Moura and Ierusalimschy 2009, « Revisiting
    coroutines », TOPLAS (DOI 10.1145/1462166.1462167, W2295885203), abstract: « we introduce the concept of full
    asymmetric coroutines ». Proposed beside Conway 1963 on #356 `theory-sources.md:250`.
- **Hypotheses (step 3):**
  - call/detach: a subordinate object returns control to its caller, with no symmetric resume. It is sequential.
  - Event list: sequencing in simulated time. Quasi-parallelism is a sequential interleaving.
- **Working-hypothesis reading (in place of steps 4 and 5):**
  - *Fact.* The designer's attestation is the author's 27 Dec declaration (notes, `k7pl-annexe-genealogie.md:13`):
    « filiation Simula, classes, objets, héritage, coroutines et simulation à événements discrets ».
  - *Fact.* The borrowed element is main `C4/LocalScale.lean:193` (#352 `:208`): « Les flux infinis de la couche 2
    (`@:stream`) sont des semicoroutines asymétriques ». Simula's term is used, and Simula is not cited.
  - *Interpretation.* The semicoroutine half meets both conditions, in layer 2.
  - The event-list half has only a partial counterpart (DF18:413-415: « Débit comme calendrier déclaré dans le
    type », coded partiel).
  - Quasi-parallelism is a contrast: K7PL's partial-order parallelism is coded « absent vérifié ».
- **Prevalence (step 6):**
  - No conflict.
  - Parameterise: validate the trait but locate it on the semicoroutine, rather than claim the event list as a
    borrowing.
- **Evidence status (step 7):** author declaration; the spec uses the term (definition level); literature
  (Dahl–Hoare recorded as read in DF18).
- **Outcome (step 8):** **Settled, validate, with the filiation located on the call/detach semicoroutine (layer
  2).** Deciding step: 6. The event list stays recorded as partial and quasi-parallelism as a contrast. The author's
  testimony can add the event list as an inspiration. Citing Simula, and for « asymétriques » de Moura and
  Ierusalimschy, at `C4/LocalScale.lean:193` is a spec change and is the **author's**. Choosing the key belongs to
  the references part of this research.
- **Against #352:** no conflict. #352 keeps the same sentence (`:208`) without a citation.

### F-C7 — Year of Joy, Forsp and Pony in the data

- **Kind:** reference.
- **Property (step 1):** the `year` column of Data `language.csv` must follow one convention. No layer applies;
  this is the working hypothesis for references.
- **Candidates (step 2):**
  1. the year of the reference publication;
  2. the year of the first public release or first appearance, with the event named when it is ambiguous.

  *Fact (my count over `language.csv` at `be9d1b43`, script `famc-dl/yearcheck.py` in the scratchpad):* 194 rows,
  74 of them dated. Of the 74:
  - 41 carry a year earlier than every year in their reference;
  - 20 name the event in words, for example « 1993 (conception), 1995 (diffusion) » for Ruby, « 2010 (annonce
    publique) » for Rust, « 2016 (diffusion publique) » for Gerbil. Only Pony, « 2015 (publication de
    référence) », names the reference publication;
  - 5 equal the reference year: APL, Forsp, Joy, Kap, Soufflé;
  - 3 are later: Chapel, J, K;
  - 5 have no year in their reference.

  Per language:
  - **Pony.** Facts from a read-only clone of the ponyc repository (weak): first commit 2012-11-09 (« initial »);
    tag `0.1.0` dated 2015-04-28. Reference: Clebsch et al. 2015 (AGERE!, W2077987280).
  - **Forsp.** Facts from the repository (weak): first commit 2024-06-03 (« initial commit »). The author's post is
    undated (DF1 §13).
  - **Joy.** Fact: « 2001 » is the year of the EuroForth paper, whose date (9 October 2001) disagrees with the
    conference (23-26 November 2001) (DF1 §17; Fam:372). OpenAlex has no record of the paper. The first public
    release is **not established**: the Wayback Machine was unreachable, and the mirror gives only 2003 revision
    dates.
- **Hypotheses (step 3):** option 1 makes the year repeat the reference column. Option 2 needs an event per row,
  named when there is a doubt.
- **Prevalence (step 6):** no postulate. Parameterise rather than add: the data already follows option 2 in most
  dated rows. Option 1 would re-date them or need a new column.
- **Evidence status (step 7):** a data count, reproducible with the script; repository dates (weak, and they date
  only an implementation).
- **Outcome (step 8):** **Settled, option 2.** Deciding step: 6. Proposed values, applied under F-X4:
  - Pony: « 2015 (diffusion publique, 0.1.0) ». Development since 2012 goes in `inconnus_restants`, because
    whether the repository was public in 2012 is not established. The reference column keeps the 2015 and 2017
    papers.
  - Forsp: « 2024 (dépôt public) ».
  - Joy: « 2001 (article EuroForth) », with « première diffusion non établie » in `inconnus_restants`.
- **Against #352:** not relevant.

### F-C8 — Pony → E and Pony → AmbientTalk

- **Kind:** provenance.
- **Property (step 1):** an edge between two languages of the data holds if their designers attest it (F-X1). The
  mechanism, capabilities combined with actors, sits in layers 1 and 2.
- **Candidates (step 2):** *keep*; *downgrade* to kinship by mechanism; *remove* unless a source is found.
  - *Fact.* Clebsch et al. 2015 and Orca 2017 (full text grepped) name neither E nor AmbientTalk (Fam:370,
    confirmed).
  - *Fact.* The Pony tutorial, object-capabilities page (ponylang.io, weak), says:
    - « Pony's capabilities-secure type system is based on the object-capability model. »
    - « Combining capabilities with the actor-model is a good start, and has been done before in languages such as
      E and Joule. »
  - It does not name AmbientTalk. No other source was found.
- **Hypotheses (step 3):**
  - Keeping the edge needs a designer to attest a « parenté de capacités ».
  - Downgrading needs a designer to acknowledge a shared mechanism without claiming descent.
  - Removing follows when there is no source.
- **Working-hypothesis reading:**
  - *Interpretation.* The Pony project acknowledges E as prior art for the same combination. That is a kinship by
    mechanism with no descent claimed.
  - AmbientTalk has no attestation.
  - Pony → capacités objet (`language_origin.csv:127`) is supported by the primary paper (Clebsch et al. 2015,
    quoted under F-C5).
- **Prevalence (step 6):**
  - No postulate.
  - « parenté de capacités attestée » overstates the cited papers: an unmatched hypothesis.
  - Parameterise: retype and re-source. Add no Joule row.
- **Evidence status (step 7):** website, weak, to be labelled « source faible étiquetée », the precedent cited at
  Fam:369 (Tea → Java).
- **Outcome (step 8):** **Settled, per edge.** Deciding step: 6.
  - Pony → E: option 2, downgrade to « parenté de mécanisme reconnue par le concepteur, sans filiation », sourced to
    the tutorial and labelled weak.
  - Pony → AmbientTalk: option 3, remove.
  - If a labelled weak source is not accepted, Pony → E falls to option 3 too. The precedent suggests it is
    accepted.
- **Against #352:** #352 names neither E nor AmbientTalk, so there is no conflict.

### F-C9 — Did Slap, colorForth, occam and Squeak inspire K7PL?

- **Kind:** provenance, reworded after F-X3 (`#361 README.md:754-755`).
- **Property (step 1):** a name enters as an inspiration if the author attests it, or the early corpus shows it,
  and K7PL borrows an element (F-X3, F-L4).
- **Candidates and evidence (step 2), per name:**
  - **colorForth.**
    - *Fact.* Author testimony, VOC-2026-10-28-004 (#335 `wiki/questions.md:2924`): « le type d'opération indique
      l'arité attendue, ce qui permet de colorer le graphème comme Uiua, BQN, FIXAPL, etc., mais aussi comme
      colorForth ».
    - *Fact.* The author's answer to Q-LEX-617 (`:3111-3127`), VOC-2026-10-28-013, is choice B: « words are
      coloured by role … read from their types … The colouring is a view of the editor ».
    - *Fact.* Decision log, `wiki/decisions.md:1294-1296`: « The editor colours each word by its role ».
    - *Fact.* Colouring appears in neither spec (grep on main and #352).
    - No primary source for colorForth was checked. Q-LEX-617 quotes Wikipedia.
  - **Slap.**
    - *Fact.* Early corpus, `93468086:docs/recherche/corpus.md`:
      - 5829: « SLAP — quelqu'un a construit NOTRE combinaison »;
      - 5837: « Ce sont exactement les cinq engagements de K7PL … Aucun autre système du dépouillement ne combine
        les cinq »;
      - 5847: « C'est un point d'ergonomie que le projet n'avait pas envisagé … Dire « `dup` exige un type
        copiable » plutôt que « violation de la contrainte de grade » … À verser à T-60 »;
      - 5866: « La question 13 reçoit donc sa septième réponse, et c'est la plus proche de nous »;
      - 6174: question 30, the verifier's messages, « comme Slap »;
      - 6226: T-61, reimplementability, « trois sources : … Slap ».
    - *Fact.* No Slap-derived element in the spec. Main's refusal codes word the linear case as « Point de session
      ou ressource `Lin T` abandonnée avant `end` » (`AnnexA/CapabilitiesAndMemory.lean:35-36`, `ERR-TYP-006`).
    - No external Slap source could be verified (Fam:257).
  - **occam.** *Fact.* `git log --all -S occam -i` first hits on 2026-12-31 (`40ff157b`), in a category list of the
    identities report (#361 `identities-keys-families-research-2026-12-31.md:924`). No hit at `93468086`. No
    borrowed element. Its only edge is third-party: « Occam and Erlang are two well known languages that stem from
    CSP » (Go FAQ, weak).
  - **Squeak** (Cardelli and Pike 1985, DOI 10.1145/325334.325238, W4246267024, an « uncertain » OpenAlex match,
    not read). *Fact.* Before 31 Dec, « Squeak » in the history is Smalltalk's (Ingalls 2020, `d0563c6f`).
    Cardelli and Pike's Squeak first appears in the 31 Dec research (`3b1441b2`). No borrowed element.
- **Hypotheses (step 3):** inspiration needs testimony or early evidence, plus an element K7PL borrows.
- **Working-hypothesis reading:**
  - colorForth: testimony and a borrowed element (the editor's colouring view), reading layer 3 trains.
    *Interpretation.* The scheme chosen is BQN's roles, so colorForth gave the principle that a word's colour
    carries its role. The free text should say so (A-G6).
  - Slap: the early corpus shows it used as design input (questions 13 and 30, T-60, T-61). The same entry also
    shows convergence: it was found after the five commitments existed. No borrowed element reached the spec.
  - occam and Squeak: neither evidence nor element.
- **Prevalence (step 6):**
  - No postulate.
  - Parameterise rather than add: occam and Squeak would enter only as antecedents of antecedents (CSP,
    Newsqueak), which tells nothing about how K7PL was inspired.
- **Evidence status (step 7):** author testimony and wiki decision (colorForth); early project record (Slap).
- **Outcome (step 8):** **Narrowed, « some ».** Deciding step: 6.
  - colorForth: yes, one inspiration row, layer 3 (reading).
  - occam and Squeak: no. The author's testimony can still add them.
  - Residual for the author: *Did Slap inspire K7PL?* (a) yes, as a design study (linear refusal wording, a mode
    declared per argument, reimplementability); (b) no, it is a convergent witness only, with no row.
- **Against #352:** #352 names none of the four.

### F-C10 — Concurrent Pascal; Pascal and Modula as origins of Go

- **Kind:** provenance. Supervision (Q-FRM-209) is not asked here.
- **Property (step 1):**
  - Concurrent Pascal enters if an attested edge carries an element K7PL borrows.
  - Go → Pascal and Go → Modula hold if Go's designers attest them (F-X1), and enter if they show how K7PL was
    inspired (F-X3).
- **Candidates (step 2):** *yes*; *no, the Algol/C lineage stays aside*.
  - Brinch Hansen 1975, Concurrent Pascal (DOI 10.1109/tse.1975.6312840, W2166780994): record only.
  - Hoare 1978 lists « processes and monitors (Concurrent Pascal [2]) » among earlier structuring methods. In §5 he
    writes: « This section shows how a monitor can be regarded as a process ».
  - The Go FAQ (weak): « Go is mostly in the C family (basic syntax), with significant input from the
    Pascal/Modula/Oberon family (declarations, packages), plus some ideas from languages inspired by Tony Hoare's
    CSP, such as Newsqueak and Limbo (concurrency). »
  - Wirth 1971, Pascal (W2792939069) and Wirth 1977, Modula (W1970712452): records only.
  - *Fact (Data).* Go's origins are « Alef; C; CSP de Hoare; Limbo; Newsqueak; Oberon » (`language.csv:147`).
    Oberon → Modula-2, Pascal and ALGOL (`language_origin.csv:28-30`). Pascal and Modula exist as antecedents.
  - *Fact.* The author's statement of 31 Dec (`#361 README.md:436`) leaves the Algol/C lineage aside.
- **Hypotheses (step 3):**
  - Concurrent Pascal: monitors over shared state.
  - Go's Pascal and Modula input: « declarations, packages ».
- **Working-hypothesis reading:**
  - *Fact.* There are no monitors in the main spec (grep). The « moniteurs » of #352 `C4:115` are Erlang's, and they
    are excluded. The actor brick is defined « plutôt que par un état partagé » (main C4:25).
  - *Fact.* K7PL's borrowings from Go are outside the spec (Data `relation_k7pl.csv:28`: raw strings, GC shape
    stenciling, initialisation order, `defer`).
  - *Hypothesis.* Go's package initialisation order, a precedent cited in Q-SPEC-604, could belong to the
    « packages » the FAQ credits to the Pascal/Modula/Oberon family. The FAQ does not say so.
- **Prevalence (step 6):**
  - Concurrent Pascal has no borrowed element.
  - Parameterise rather than add: re-source Go → Oberon to the FAQ and name the family in the free text (A-G6),
    instead of adding Go → Pascal and Go → Modula, which Oberon → Pascal and Oberon → Modula-2 already reach.
- **Evidence status (step 7):** website (weak); Concurrent Pascal checked as a record only.
- **Outcome (step 8):** **Settled, option 2 (no).** Deciding step: 6. The author's testimony can reopen it.
- **Against #352:** #352 mentions none of them.

---

## Summary

| ID | outcome | option or position | deciding step | residual question |
|---|---|---|---|---|
| F-C1 | Settled | 1: no lineage; actor model stays a calculus node; Pony → Erlang retyped as contrast; Pony → actor model added | 6 (F-X1) | — |
| F-C2 | Settled | 1: contrast (synchronous rendezvous, §7.4 rejects buffering; duality from ⊸) | 6 | Changing main `C4/ActorScale.lean:26-29` is the author's (spec) |
| F-C4 | Settled | 1: κ (Hasegawa), first-order fragment; Kerby a comparison for the stack reading | 4 | — (CALC-21 separate; obligations: order, modifiers/ζ, termination, equivalence) |
| F-C5 (meaning) | Settled | 2: linear static token, with no ambient authority; not a Miller object capability | 6 | Author (word): should the gloss say that it does not designate? (a) yes, name `EntityRef`; (b) no |
| F-C6 | Settled | validate, located on the call/detach semicoroutine (layer 2); event list partial, quasi-parallelism contrast | 6 | Citation at `C4/LocalScale.lean:193` is the author's (spec) |
| F-C7 | Settled | 2: first public appearance, event named; Pony « 2015 (diffusion publique, 0.1.0) », Forsp « 2024 (dépôt public) », Joy « 2001 (article EuroForth) » + unknown first release | 6 | — |
| F-C8 | Settled | E: 2 (downgrade, weak source labelled); AmbientTalk: 3 (remove) | 6 | — |
| F-C9 | Narrowed | some: colorForth yes; occam and Squeak no | 6 | Did Slap inspire K7PL? (a) yes, design study; (b) no, convergent witness only |
| F-C10 | Settled | 2: no; re-source Go → Oberon to the FAQ with the family named | 6 | — |

## Sources not checked

- Armstrong, HOPL III 2007 and the 2003 thesis: Erlang's designer's view of actors and CSP.
- Hasegawa 1995, body (abstract only; Propositions 3 to 5 not verified by me).
- Crary, Walker and Morrisett 1999 and 2000; Brachthäuser et al. 2020; Kleffner 2017; Andrade and Gualandi 2024:
  abstracts or records only.
- Dennis and Van Horn 1966; Brinch Hansen 1975; Wirth 1971 and 1977; Cardelli and Pike 1985; Pike 1990: records only.
- Dahl and Hoare 1972, p. 186: taken from DF18, not re-read.
- Joy's first public release (Wayback unreachable); a primary occam source; any Slap source; colorForth beyond
  Wikipedia; AmbientTalk's relation to E or Pony.
- Weak sources used and labelled: Go FAQ, Pony tutorial, Kerby's page, the ponyc and forsp repositories.
