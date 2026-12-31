<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# K7PL against modelling, proof and solving systems, matrix, 26 December 2026 (record)

This file keeps, as received, « K7PL contre les systèmes de modélisation, démonstration et résolution :
matrice et évaluation », dated 26 December 2026, which the author shared on 31 December 2026.
`wiki/lean4-coverage-and-watch.md` says it consolidates this matrix, without recording which version; the
version received has SHA-256 `1de89e06dcce4db6ee3ad897339be6794d18d71a439ba2d330d07fb9a4fb906d`.

The text is kept in French, its original language, and is not edited. It is not normative and records no decision. It was prepared for the author by a third-party assistant, as the author reports; its author is not recorded here.

**Its evaluations are not sources.** Its licence statements and cell ratings need a primary source at a
revision before any of them enters the wiki. It announces 105 components and lists 103. The reports it
draws on are not in the archive. [The study](README.md#stale-or-contradicted-points) lists what #350 has
since corrected.

---

# K7PL contre les systèmes de modélisation, démonstration et résolution : matrice et évaluation

Date : 26 décembre 2026. Objet : lister le plus exhaustivement les systèmes de modélisation, de démonstration et de résolution, les évaluer contre chaque composante de K7PL organisée par thématique, vérifier l'ancienne couverture Lean 4, K Framework, TLA+/TLC au regard du besoin réel dans le petit détail, et découvrir ce que les autres systèmes offrent. Matière : inventaire du besoin sur pièces, 105 composantes en 15 thématiques, et quatre rapports de systèmes vérifiés sur sources primaires, environ 86 000 mots, conservés dans le répertoire de recherche associé. État lu : main, ancienne couverture ; la migration Lean 4.36 et Veil est le contexte, pas l'état évalué.

## Vocabulaire et familles

Sept familles, sept objets différents. Assistants de preuve : démonstration interactive, noyau vérificateur petit ou non, théorèmes comme objets. Model checkers : exploration exhaustive ou symbolique d'états, contre-exemples, propriétés temporelles. Solveurs SMT et SAT : décision de formules dans des théories, arithmétique, tableaux, quantificateurs. Prouveurs automatiques : logique du premier ordre, recherche de preuve sans guidage. Cadres de sémantique : définir, exécuter et raisonner sur des sémantiques de langages. Langages de spécification : modéliser un système avant implémentation, raffinement. Systèmes spécialisés : une construction précise, grades, sessions, capacités, vérifiée par typage ou par logique dédiée. La confusion à éviter est de comparer ces familles sur une seule échelle : un model checker ne prouve pas un théorème paramétrique, un assistant de preuve n'explore pas 40 profils d'états, un solveur ne modélise pas un protocole. La matrice les compare donc composante par composante, là où leurs objets se recouvrent.

Légende des cellules. ● référence du domaine, sait mieux faire que les autres systèmes de la matrice. ○ sait faire, capacité réelle et outillée. ◐ partiel : encodage, conditionnel, borné, prototype, ou capacité exprimable sans outil. ✗ ne peut pas, raison structurelle énoncée dans l'évaluation détaillée. · hors objet, le système ne vise pas cette composante. Distinction tenue partout : exprimable dans le formalisme, outillé par un algorithme, certifié par un objet revérifiable par un noyau indépendant ; trois niveaux que les présentations de systèmes confondent souvent.

## Les lignes : composantes de K7PL par thématique

Quinze thématiques, 105 composantes inventoriées en détail dans le rapport du besoin ; les lignes de la matrice regroupent par besoin homogène, identifiants de l'inventaire en référence. Fondements F1 à F10 : jugement germinal, sédimentation, polarité μF et νF, SMCC et exponentielle graduée, adjonctions, conteneurs, récursion et copatrons, CBPV, paramétricité, confidentialité, coût. Grades G1 à G7 : semi-anneau, quadruplet, composition contextuelle sans lois au noyau, modes et zone sans précédent construit, coeffects et loi distributive nommée non posée, modalités graduées, fenêtre. Effets E1 à E5 : handlers comme catamorphismes, effets à portée et factorisation non établie, quantale, reprise comptée, journalisation et rejeu. Sessions S1 à S6 : implication linéaire et dualité, absence de blocage conditionnelle, asynchrone et boîtes aux lettres, partage de canal non traité, délégation et multipartite, réseau TLA01. Processus P1 à P12 : acteurs, jonctions, ordonnanceur et équité non définie sur les transitions, annulation R9, frontière étrangère, parallélisme, pipeline réactif, convergence CRDT, file SPSC, session Noise, métalangage π et jonctions, relation logique. Temporel T1 à T5 : modalités délai, permanence, éventualité sans raccord μ sur main, sûreté, vivacité, équité, famine sans logique de propriétés, horloge, débit, stuttering. Mémoire M1 à M8 : arènes, capacités et révocation, sûreté spatiale H1 non déchargée, niveaux physiques, modèles faibles sans appareil, Perceus contre sans RC non réconcilié, analyse amortie, destinations. Contraintes V1 à V6 : raffinements par SMT à fragment non délimité, types liquides, dépendance pragmatique, roues arithmétiques, retour du solveur sans modèle ni noyau d'insatisfiabilité, certificats exigés sans format. Déductif D1 à D4 : moteur monotone semi-naïf, stratification, point fixe borné, provenance. Sémantique O1 à O8 : petits pas sans LTS étiqueté, trace en ordre partiel, simulation partielle hors grades, préservation et progrès non démontrés, équivalences héritées non définies pour la source, fidélité de l'interpréteur, déterminisme, correspondance K, TLA+, Lean. Compilation C1 à C6 : pipeline en prose à numérotations incohérentes, élaboration, abaissement gradué en conjecture, backend MLIR et LLVM énoncé sans réalisation, Wasm, extraction et base de confiance non spécifiées comme chaîne. Macros X1 à X10 : AST indexé, hygiène en relecture, hygiène graduée en conjecture, anaphore, resucrage sans évidence, interface à grade par métavariable, s-expressions et refus codés, motifs, trains, régime d'effets d'expansion en contradiction interne. Documentation Doc1 à Doc5 : 84 énoncés qualifiés sans preuve Lean établie, bibliographie de 265 entrées, figures, tables normatives, rendu Verso. Tests Test1 à Test5 : propriétés, différentiel contre oracle, 22 contre-exemples négatifs, fixtures parser, unitaires. CI CI1 à CI6 : classifieur d'impact, audit d'axiomes exact-set sur 45 déclarations, licences et SBOM vérifié sans être produit, OSV sans écosystème Lean, cache et provenance, traçabilité.

État chiffré qui borne toute évaluation : noyau effectif 7 règles sur 53, 49 constructeurs, paramètres non instanciés ; environ 2 900 lignes de Lean formel, aucun sorry ; 18 modules TLA+, 44 configurations TLC, 40 profils, aucun théorème TLA+ ; K réduit à lexicon, 14 fichiers, 528 lignes, sous-langage de 4 lemmes, aucun rapport encodé aux 49 constructeurs ; solveur SMT en prose, aucun solveur invoqué dans le code ; aucun compilateur réalisé ; outillage environ 45 000 lignes. Le besoin est donc immense devant la couverture réalisée, et la question de la matrice n'est pas quel système remplace les trois actuels, mais quel système prend quelle composante, avec quelle évidence, et où le bas blesse dans les coutures.

## Matrice A1. Assistants de preuve à types dépendants et cadres logiques

| Besoin | Lean 4 | Rocq | Agda | Idris 2 | F* | Beluga | Twelf | NuPRL | Lambdapi | Metamath Zero |
|---|---|---|---|---|---|---|---|---|---|---|
| Fondements dépendants F | ● | ● | ● | ○ | ○ | ○ | ◐ | ○ | ◐ | ✗ |
| Coinduction, copatrons F7 | ◐ | ● | ○ | ◐ | ◐ | ◐ | ✗ | ◐ | ◐ | ✗ |
| Grades, coeffects, modes G | ◐ | ◐ | ◐ | ● | ◐ | ◐ | ✗ | ✗ | ● | ✗ |
| Effets et handlers E | ◐ | ○ | ◐ | ◐ | ● | ✗ | ✗ | ✗ | ◐ | ✗ |
| Sessions S | ◐ | ○ | ◐ | ◐ | ◐ | ✗ | ◐ | ✗ | ◐ | ✗ |
| Acteurs, jonctions P | ◐ | ◐ | ✗ | ✗ | ◐ | ✗ | ✗ | ✗ | ◐ | ✗ |
| Temporel, équité, μ T | ◐ | ◐ | ✗ | ✗ | ◐ | ✗ | ✗ | ✗ | ◐ | ✗ |
| Mémoire, arènes, capacités M | ◐ | ● | ✗ | ◐ | ● | ✗ | ✗ | ✗ | ◐ | ✗ |
| Raffinements et SMT V | ◐ | ◐ | ✗ | ✗ | ● | ✗ | ✗ | ○ | ◐ | ✗ |
| Moteur déductif D | ○ | ○ | ◐ | ◐ | ○ | ◐ | ● | ◐ | ◐ | ◐ |
| Sémantique, simulation O | ● | ● | ○ | ○ | ○ | ● | ● | ◐ | ◐ | ✗ |
| Compilation, extraction C | ○ | ○ | ◐ | ○ | ● | ✗ | ✗ | ○ | ✗ | ✗ |
| Macros, hygiène X | ● | ○ | ○ | ○ | ◐ | ◐ | ◐ | ◐ | ✗ | ✗ |
| Documentation qualifiée Doc | ● | ◐ | ◐ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ◐ |
| Tests et différentiel | ○ | ○ | ◐ | ○ | ○ | ✗ | ◐ | ✗ | ✗ | ◐ |
| Certificats, noyau minimal | ○ | ○ | ◐ | ✗ | ✗ | ◐ | ◐ | ✗ | ○ | ● |

## Matrice A2. HOL, premier ordre et vérification de programmes

| Besoin | Isabelle/HOL | HOL4 | HOL Light | PVS | ACL2 | Mizar | Dafny | Why3 | SPARK | Frama-C | Viper | Boogie |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Fondements F | ◐ | ◐ | ◐ | ○ | ◐ | ◐ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ |
| Coinduction F7 | ● | ○ | ◐ | ○ | ✗ | ✗ | ○ | ◐ | ✗ | ✗ | ◐ | ◐ |
| Grades, modes G | ◐ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ◐ | ✗ | ◐ | ◐ |
| Effets E | ◐ | ◐ | ✗ | ✗ | ✗ | ✗ | ◐ | ◐ | ◐ | ◐ | ◐ | ◐ |
| Sessions S | ◐ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ◐ | ◐ |
| Acteurs, concurrence P | ○ | ◐ | ✗ | ◐ | ✗ | ✗ | ◐ | ◐ | ◐ | ◐ | ● | ● |
| Temporel, μ T | ○ | ◐ | ✗ | ● | ✗ | ✗ | ◐ | ◐ | ✗ | ○ | ◐ | ◐ |
| Mémoire, aliasing M | ○ | ○ | ◐ | ◐ | ○ | ✗ | ○ | ○ | ● | ● | ● | ○ |
| Raffinements, SMT V | ○ | ◐ | ✗ | ○ | ○ | ✗ | ● | ● | ● | ● | ● | ● |
| Moteur déductif D | ○ | ○ | ◐ | ◐ | ● | ◐ | ◐ | ◐ | ✗ | ◐ | ✗ | ✗ |
| Sémantique O | ● | ● | ○ | ○ | ○ | ◐ | ◐ | ◐ | ✗ | ◐ | ◐ | ◐ |
| Compilation vérifiée C | ◐ | ● | ● | ✗ | ○ | ✗ | ○ | ○ | ○ | ◐ | ◐ | ◐ |
| Macros X | ○ | ◐ | ◐ | ✗ | ○ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ |
| Documentation Doc | ○ | ◐ | ✗ | ◐ | ◐ | ● | ◐ | ◐ | ○ | ○ | ◐ | ✗ |
| Tests | ○ | ○ | ◐ | ◐ | ● | ✗ | ○ | ○ | ○ | ○ | ◐ | ◐ |
| Certificats, noyau | ○ | ○ | ● | ✗ | ◐ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ |

## Matrice B. Model checkers et langages de spécification

| Besoin | TLC | TLAPS | Apalache | Quint | Veil | Spin | nuXmv | UPPAAL | mCRL2 | CADP | FDR4 | ProB | Alloy | Event-B |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Acteurs, protocoles P | ● | ◐ | ○ | ○ | ○ | ● | ○ | ○ | ○ | ○ | ○ | ○ | ◐ | ○ |
| Équité faible et forte T | ● | ✗ | ✗ | ◐ | ● | ◐ | ○ | ✗ | ● | ● | ✗ | ◐ | ✗ | ◐ |
| Vivacité T | ● | ✗ | ◐ | ◐ | ● | ○ | ○ | ◐ | ● | ● | ◐ | ◐ | ✗ | ◐ |
| Alternance μ T | ✗ | ✗ | ✗ | ✗ | ◐ | ✗ | ◐ | ✗ | ● | ● | ✗ | ✗ | ✗ | ✗ |
| Noms, mobilité, sessions S | ◐ | ◐ | ◐ | ◐ | ◐ | ◐ | ✗ | ✗ | ○ | ○ | ○ | ◐ | ◐ | ✗ |
| Raffinement | ◐ | ○ | ◐ | ◐ | ✗ | ✗ | ◐ | ◐ | ○ | ○ | ● | ○ | ✗ | ● |
| Arithmétique, tableaux | ◐ | ○ | ● | ○ | ○ | ◐ | ● | ◐ | ○ | ◐ | ✗ | ○ | ○ | ○ |
| Paramétrique, non borné | ✗ | ● | ◐ | ✗ | ● | ✗ | ○ | ✗ | ◐ | ◐ | ✗ | ◐ | ✗ | ● |
| Temps réel, stochastique | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ◐ | ● | ◐ | ◐ | ✗ | ✗ | ✗ | ✗ |
| Contre-exemples, traces | ● | ✗ | ○ | ○ | ○ | ● | ○ | ○ | ○ | ○ | ○ | ○ | ● | ◐ |
| Certificats revérifiables | ✗ | ◐ | ✗ | ✗ | ● | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ◐ |
| Sémantique de langage O | ◐ | ◐ | ✗ | ✗ | ◐ | ◐ | ✗ | ✗ | ○ | ○ | ○ | ◐ | ◐ | ✗ |
| Mémoire, capacités M | ◐ | ◐ | ◐ | ◐ | ○ | ◐ | ◐ | ✗ | ◐ | ◐ | ✗ | ◐ | ○ | ◐ |
| Documentation, énoncés Doc | ◐ | ◐ | ✗ | ○ | ◐ | ✗ | ✗ | ✗ | ◐ | ◐ | ✗ | ◐ | ◐ | ○ |

## Matrice C. Solveurs, prouveurs automatiques, cadres de sémantique et analyse de code

| Besoin | Z3 | cvc5 | Alt-Ergo | Yices 2 | Bitwuzla | Vampire | E | Prover9 | CBMC | KLEE | SeaHorn | Infer | Astrée | K | Redex | Ott | Lem | Sail |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Raffinements V, arithmétique | ● | ● | ○ | ○ | ○ | ◐ | ◐ | ◐ | ○ | ○ | ○ | ◐ | ○ | ◐ | ✗ | ✗ | ✗ | ✗ |
| Quantificateurs, tableaux | ● | ● | ◐ | ◐ | ◐ | ● | ● | ○ | ◐ | ◐ | ◐ | ✗ | ◐ | ◐ | ✗ | ✗ | ✗ | ✗ |
| Modèle et noyau unsat | ○ | ● | ◐ | ○ | ○ | ◐ | ◐ | ◐ | ○ | ○ | ◐ | ✗ | ✗ | ◐ | ○ | ✗ | ✗ | ✗ |
| Certificats fins | ✗ | ● | ✗ | ✗ | ✗ | ◐ | ◐ | ◐ | ✗ | ✗ | ◐ | ✗ | ✗ | ◐ | ✗ | ✗ | ✗ | ✗ |
| Sémantique exécutable O | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ◐ | ◐ | ◐ | ✗ | ✗ | ● | ● | ○ | ○ | ● |
| Équivalences, bisimulation O | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ◐ | ◐ | ✗ | ◐ | ◐ |
| Compilation de langage C | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ● | ✗ | ◐ | ◐ | ○ |
| Code émis, runtime M | ◐ | ◐ | ◐ | ◐ | ◐ | ✗ | ✗ | ✗ | ● | ● | ● | ● | ● | ◐ | ✗ | ✗ | ✗ | ○ |
| Acteurs, équité, μ P/T | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ◐ | ◐ | ✗ | ✗ | ✗ |
| Documentation source unique Doc | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ◐ | ◐ | ● | ● | ● |
| Tests, falsification | ◐ | ◐ | ✗ | ◐ | ◐ | ✗ | ✗ | ○ | ○ | ● | ◐ | ○ | ✗ | ○ | ● | ✗ | ✗ | ○ |

## Matrice D. Systèmes spécialisés par construction

| Besoin | Granule | Linear Haskell | Modes OCaml | ATS | Koka | Links | Scribble/mpstk | GV | Rust | Iris-Lean | Pony | Liquid Haskell | Creusot/Verus | Aeneas/Charon |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Grades, coeffects G | ● | ◐ | ○ | ◐ | ◐ | ◐ | ✗ | ◐ | ◐ | ◐ | ◐ | ✗ | ✗ | ◐ |
| Linéaire, affine L1/L2 | ○ | ● | ○ | ○ | ◐ | ○ | ◐ | ● | ○ | ○ | ○ | ✗ | ◐ | ○ |
| Effets, handlers E | ◐ | ✗ | ◐ | ✗ | ● | ○ | ✗ | ✗ | ✗ | ◐ | ◐ | ✗ | ✗ | ✗ |
| Sessions S | ✗ | ◐ | ✗ | ✗ | ✗ | ○ | ● | ● | ◐ | ◐ | ◐ | ✗ | ✗ | ✗ |
| Capacités, alias M | ◐ | ◐ | ● | ○ | ◐ | ◐ | ✗ | ◐ | ● | ● | ● | ✗ | ○ | ○ |
| Raffinements V | ◐ | ✗ | ✗ | ○ | ✗ | ✗ | ✗ | ✗ | ✗ | ◐ | ✗ | ● | ● | ○ |
| Acteurs, concurrence P | ✗ | ✗ | ✗ | ✗ | ◐ | ○ | ○ | ◐ | ◐ | ● | ● | ✗ | ○ | ◐ |
| Macros, hygiène X | ✗ | ◐ | ◐ | ◐ | ✗ | ✗ | ✗ | ✗ | ○ | ✗ | ✗ | ◐ | ✗ | ✗ |
| Preuves, certificats | ◐ | ✗ | ✗ | ◐ | ✗ | ✗ | ◐ | ◐ | ✗ | ● | ✗ | ◐ | ◐ | ○ |
| Compilation C | ◐ | ● | ● | ○ | ○ | ○ | ◐ | ◐ | ● | ✗ | ○ | ◐ | ◐ | ○ |

## Évaluation détaillée, système par système

### Assistants de preuve à types dépendants et cadres logiques

Lean 4. Sait faire : spécification dépendante, programmation, métaprogrammation hygiénique, documentation littéraire Verso couplée au noyau, écosystème vivant Mathlib et CSLib, audit d'axiomes, rejeu noyau. Sait mieux faire : l'union spécification, preuve, programme et documentation dans un seul écosystème, aucun autre système de la matrice ne la réunit. Ne peut pas : coinduction primitive, encodée par quotients et types coinductifs de bibliothèque ; logique de séparation concurrente mature, Iris-Lean en construction ; compilation vérifiée jusqu'au binaire ; grades, sessions, équité natifs, tout s'encode. Base de confiance : noyau C++ doublé par lake check et vérificateurs indépendants.

Rocq, anciennement Coq. Sait faire : coinduction primitive, Iris et logique de séparation concurrente de référence, arbres d'interaction ITree pour effets et concurrence, extraction OCaml, MetaCoq. Sait mieux faire : mémoire concurrente prouvée et effets modélisés en coinduction. Ne peut pas : documentation littéraire couplée au niveau Verso, métaprogrammation aussi intégrée que Lean, écosystème de documentation et de CI d'assurance comparable. Place pour K7PL : étalon et oracle de séparation concurrente, pas autorité de spécification, sauf à payer une double formalisation.

Agda. Sait faire : laboratoire de fondations, cubique, polarités, types dimensionnés, programmation dépendante pure. Sait mieux faire : expérimenter une fondation, par exemple polarité et gardedness pour l'axe μF et νF. Ne peut pas : automatisation de preuve à l'échelle, petit noyau de confiance comparable, réserve d'inconsistance des types dimensionnés signalée ; pas un système d'assurance pour 105 composantes.

Idris 2. Sait faire : quantité native 0, 1, ω sur chaque lieur, QTT, effacement réel à la compilation, dépendance composée avec quantité. Sait mieux faire : référence d'implantation pour L1 et pour l'effacement des grades. Ne peut pas : semi-anneau de grades général, figé à trois quantités ; affine natif ; décision et automatisation ; backend à ramasse-miettes, contraire à l'axe mémoire sans GC. Inspiration précise, pas dépendance.

F* et Pulse. Sait faire : dépendance, raffinements SMT, effets définissables par monades et Dijkstra, logique de séparation concurrente stratifiée Pulse, extraction C, Rust, OCaml. Sait mieux faire : la combinaison raffinement, effets et séparation concurrente dans un langage de programmation vérifié. Ne peut pas : petit noyau revérificateur, Z3 dans la base de confiance ; linéarité seulement par ressources de séparation ; Low* et Steel non maintenus. Oracle mémoire et concurrence crédible pour les arènes, avec base de confiance large nommée.

Beluga. Sait faire : théorie des types contextuelle modale, contextes explicites, syntaxe d'ordre supérieur avec liaison, Harpoon. Sait mieux faire : métathéorie de langages à lieurs, hygiène et substitution comme objets. Ne peut pas : modalité temporelle, sa modalité est contextuelle, distinction à écrire pour ne pas la confondre avec tes modalités ; pas d'écosystème d'assurance.

Twelf. Sait faire : LF, syntaxe d'ordre supérieur, totalité par modes, terminaison, couverture, mondes. Sait mieux faire : moteur déductif comme cadre logique, composante D lue comme logique. Ne peut pas : linéaire natif, LLF séparé ; développement actif ; version 1.4 de 2002. Littérature et précédent, pas outil vivant.

NuPRL. Sait faire : quotients, intersections et unions dépendantes, types partiels, extraction extensionnelle, raffinements. Sait mieux faire : fondation extensionnelle et types partiels, proches des raffinements et des singularités. Ne peut pas : cycle de versions public, écosystème ; RedPRL archivé en 2023. Précédent théorique.

Lambdapi et Dedukti. Sait faire : cadre d'interopérabilité unique de la matrice, import Rocq, Agda, HOL, SMT Alethe reconstruit, export Dedukti, Rocq, Lean depuis 4.0.0 ; théorie objet définissable par réécriture, seul lieu où la théorie graduée s'énonce comme théorie objet plutôt qu'encodage. Sait mieux faire : échange de preuves entre systèmes et définition de logiques. Ne peut pas : exécution, bibliothèque mathématique, conversion conditionnée à confluence et terminaison des règles utilisateur, à démontrer. Licence CeCILL 2.1 à confirmer sur fichier primaire avant embarquement, ta licence logicielle étant déjà CeCILL.

Metamath Zero. Sait faire : base de confiance minimale du lot, spécification lisible séparée du binaire de preuve non fiable, vérification linéaire. Sait mieux faire : forme exacte du certificat à la frontière de paquet, composante V6, spécification .mm0 lisible, preuve .mmb non fiable revérifiée. Ne peut pas : types dépendants natifs, premier ordre multi-sorté ; bootstrap binaire non clos dans les sources lues. Modèle de format, pas système de spécification.

### HOL, premier ordre et vérification de programmes

Isabelle/HOL. Sait faire : Sledgehammer vers prouveurs automatiques et SMT, Isar lisible, locales, codatatypes BNF et coinduction, AFP immense, nominal pour lieurs, model checkers vérifiés CAVA et LTL vers Büchi prouvé. Sait mieux faire : automatisation de preuve d'ordre supérieur et coinduction outillée. Ne peut pas : types dépendants, prix structurel de HOL ; documentation couplée au noyau au niveau Verso. Isabelle/ZF pour modèles ensemblistes, utile si une composante demande un modèle ensembliste de la sédimentation. Précédent méthodologique à porter en Lean plutôt qu'adoption.

HOL4. Sait faire : CakeML, compilation vérifiée jusqu'au code machine, bootstrap dans la logique. Sait mieux faire : la chaîne compilation vérifiée complète, référence pour ta composante C6. Ne peut pas : dépendance, écosystème de spécification moderne. Précédent d'architecture de confiance.

HOL Light. Sait faire : noyau LCF de 10 règles et 3 axiomes, export OpenTheory et hol2dk vers Dedukti, Lambdapi, Rocq, Candle jusqu'au code machine. Sait mieux faire : petitesse du noyau et exportabilité des preuves. Ne peut pas : automatisation et bibliothèques à l'échelle d'Isabelle ou Lean. Référence de noyau minimal et de format d'échange.

PVS. Sait faire : sous-types prédicatifs et obligations TCC générées, codatatypes, μ-calcul et CTL intégrés, Yices intégré, NASALib. Sait mieux faire : raffinements par sous-types avec obligations automatiques, et logique temporelle dans l'assistant, seul du lot avec ce couplage. Ne peut pas : petit noyau revérificateur ; piège documentaire, ancienne page SRI en GPL contre dépôt BSD-3, licence à lire sur le dépôt. Découverte réelle pour T et V, adoption improbable, précédent à étudier.

ACL2. Sait faire : exécution machine, logique du premier ordre exécutable, GL pour matériel, preuves par induction automatisées. Sait mieux faire : raisonner sur du code exécutable à grande échelle, moteur déductif exécutable. Ne peut pas : types dépendants, ordre supérieur natif. Précédent pour interpréteur de référence prouvé.

Mizar. Sait faire : documentation déclarative étalon, fondation Tarski-Grothendieck, types mous. Sait mieux faire : lisibilité et revue de preuves mathématiques. Ne peut pas : petit noyau, extraction, automatisation moderne. Étalon de documentation déclarative, à comparer à Verso sans l'adopter.

Dafny. Sait faire : contrats, cadres dynamiques, état fantôme, codonnées, coprédicats et co-lemmes par SMT, audit des échappatoires. Sait mieux faire : vérification de programmes impératifs par contrats avec coinduction SMT. Ne peut pas : types dépendants, certificats revérifiables ; Z3 dans la confiance. Référence pour contrats et état fantôme, oracle de code généré.

Why3. Sait faire : aiguillage multi-prouveurs, SMT, prouveurs automatiques, Rocq et Isabelle en repli, backend de SPARK, Frama-C, Creusot. Sait mieux faire : ne pas dépendre d'un seul solveur, exactement ton besoin si le retour du solveur devient multi-prouveurs. Ne peut pas : premier ordre polymorphe rang 1 seulement, aucun certificat unique. Candidat d'infrastructure si V devient multi-solveurs.

SPARK et GNATprove. Sait faire : langage de production avec preuve, ownership move, borrow, observe, affine restreint aux pointeurs, contrats exécutables, frontière SPARK_Mode. Sait mieux faire : preuve en production industrielle et frontière vérifié et non vérifié explicite, précédent pour ta frontière étrangère. Ne peut pas : dépendance, grades généraux ; GPL-3.0. Précédent de frontière et d'ownership, pas dépendance.

Frama-C et ACSL. Sait faire : C réel avec aliasing, coopération Eva, WP, E-ACSL sur la même spécification, Aoraï pour LTL. Sait mieux faire : valider du C émis avec aliasing réel. Ne peut pas : acteurs, sessions, grades ; LGPL-2.1. Place : validation du code C émis si backend C, rien d'autre.

Viper. Sait faire : permissions fractionnaires, prédicats récursifs, baguettes magiques, transfert de propriété entre threads, deux backends indépendants Silicon et Carbon. Sait mieux faire : logique de permissions et concurrence vérifiée par SMT. Ne peut pas : noyau revérificateur, TCB large. Oracle mémoire et concurrence pour arènes et capacités, deux backends comme diversification.

Boogie. Sait faire : langage intermédiaire de vérification neutre, format d'échange, Civl raffinement concurrent en couches à variables linéaires et movers. Sait mieux faire : raffinement concurrent en couches, écho direct de ta sédimentation appliquée à la concurrence. Ne peut pas : noyau, certificats. Précédent Civl à étudier pour P et raffinement.

### Model checkers et langages de spécification

TLA+ et TLC. Sait faire : exploration explicite d'états, équité faible et forte natives, vivacité, contre-exemples, 40 profils actuels. Sait mieux faire : falsification différentielle de protocoles à équité. Ne peut pas : certificat, théorème paramétrique, alternance μ. Vigilance : release reconstruite en place, épingler le SHA-256 du jar. Rôle tenu : oracle différentiel, jamais autorité.

TLAPS. Sait faire : sûreté paramétrique prouvée sur spécifications TLA+. Sait mieux faire : passer du borné TLC au paramétrique sans changer de spécification. Ne peut pas : raisonnement temporel outillé, ni équité ni vivacité portables dans l'outil. Trou net de la couverture actuelle si un profil demande une preuve paramétrique d'équité.

Apalache. Sait faire : model checking symbolique SMT, arithmétique et domaines symboliques en borné et inductif. Sait mieux faire : profils à données arithmétiques riches. Ne peut pas : ENABLED, WF, SF non supportés, exclu comme oracle d'équité. Complément borné arithmétique, pas remplaçant TLC.

Quint. Sait faire : ergonomie, typage, simulation, tests fondés sur modèle, backends Apalache et TLC, backend Veil depuis v0.35.0 absent de la documentation publique vérifiée. Sait mieux faire : écrire et simuler des spécifications TLA+ typées. Ne peut pas : garantie propre, tout dépend du backend. Outil d'écriture, pas autorité.

Veil. Sait faire : équité, vivacité et certificats Lean revérifiés par le noyau sous audit d'axiomes, seul système de la matrice joignant les trois ; Lace et Lasso certifiés selon prépublications des auteurs. Sait mieux faire : transformer un profil de transition en évidence certifiée dans Lean. Ne peut pas : raffinement clé en main, maturité, API mouvante, bugs de soundness du frontend déjà relevés, chiffres à re-mesurer sur tes profils. Rôle : autorité certifiée des transitions, sous oracle TLC obligatoire.

Spin. Sait faire : falsification explicite d'acteurs et protocoles, LTL, équité faible native, BSD-3. Sait mieux faire : trouver le contre-exemple d'un protocole d'acteurs. Ne peut pas : μ alterné, raffinement, équité forte propre. Oracle de falsification complémentaire si un profil résiste à TLC.

nuXmv. Sait faire : invariants prouvés sur arithmétique et tableaux non bornés par IC3ia et SMT, seul du lot. Sait mieux faire : sûreté paramétrique arithmétique. Ne peut pas : licence non commerciale sans redistribution, NuSMV LGPL en repli ; noms et mobilité absents. Découverte réelle, adoption bloquée par licence pour un projet CeCILL distribué.

UPPAAL. Sait faire : temps réel dense exact, stochastique SMC, seul du lot. Sait mieux faire : délais et horloges denses, tes modalités délai lues en temps réel. Ne peut pas : TCTL pauvre sans emboîtement, équité forte inexprimable. Pertinent seulement si délai devient horloge dense vérifiée, pas en l'état.

mCRL2. Sait faire : alternance μ native avec données, équité forte propre, processus avec données, licence Boost libre. Sait mieux faire : le pôle μ outillé, exactement l'absence structurante de la spec, logique de propriétés avec données. Ne peut pas : certificats revérifiables par noyau, sessions typées duales. Découverte majeure : oracle μ et équité à côté de TLC, ou étalon pour définir ta logique de propriétés.

CADP. Sait faire : alternance μ avec données, équité forte, vérification compositionnelle, boîtes à outils de processus. Sait mieux faire : compositionnalité à grande échelle. Ne peut pas : licence Inria académique et commerciale, pas libre pour distribution CeCILL sans accord. Étalon méthodologique, adoption conditionnée par licence.

FDR4. Sait faire : raffinement failures-divergences CSP de référence. Sait mieux faire : raffinement de processus avec divergence. Ne peut pas : équité, aveugle structurellement ; propriétaire, dernière version 2020. Précédent de raffinement, pas outil à adopter.

ProB. Sait faire : pont B, Event-B, CSP-M, TLA+ ensembliste, raffinement de données, animation, EPL. Sait mieux faire : animer et explorer des spécifications ensemblistes multi-formalismes. Ne peut pas : μ alterné, certificats. Outil d'exploration si Event-B entre.

Alloy. Sait faire : recherche de modèles relationnels bornés, contre-exemples de structure, arènes et capacités comme relations. Sait mieux faire : falsifier une structure de données, graphe de câblage, arènes. Ne peut pas : temporel, équité, non borné ; licence en transition à vérifier. Oracle structurel borné utile et bon marché.

Event-B et Rodin. Sait faire : raffinement de spécification par obligations de preuve, paramétrique. Sait mieux faire : raffinement système de bout en bout documenté. Ne peut pas : obligation d'absence d'interblocage non générée par défaut, piège relevé ; Atelier B propriétaire. Précédent de raffinement, adoption lourde.

PAT. Capacités larges sur le papier, licence non établie sur source primaire et dernière stable ancienne : à ne pas intégrer sans texte de licence. Écarté en l'état, dit explicitement.

### Solveurs, prouveurs automatiques, cadres de sémantique, analyse de code

Z3. Sait faire : théories larges, quantificateurs, tableaux, modèles, noyau d'insatisfiabilité. Sait mieux faire : couverture de théories et maturité. Ne peut pas : certificat fin revérifiable. Solveur de travail, pas autorité de certificat.

cvc5. Sait faire : mêmes théories, certificats fins CPC et Ethos, Alethe reconstruit par Carcara, seul SMT du périmètre à certificats fins ; LFSC retiré, trust égale certificat incomplet. Sait mieux faire : retour du solveur certifié, ta composante V5 et V6. Ne peut pas : build GPL possible selon dépendances, à épingler. Découverte majeure pour le retour typé : modèle, noyau, certificat fin existent, chez cvc5.

Alt-Ergo. Sait faire : arithmétique et tableaux en vérification de programmes, backend Why3. Ne peut pas : modèles non garantis avec quantificateurs, licence courante non commerciale. Backend Why3 seulement.

Yices 2 et Bitwuzla. Sait faire : SMT rapide, bit-vecteurs pour Bitwuzla, noyau unsat. Ne peut pas : certificat fin. Yices passé BSD en 2.8.0, licence à réépingler. Solveurs de diversification.

Vampire et E. Sait faire : logique du premier ordre automatique, quantificateurs, preuves produites. Sait mieux faire : obligations du premier ordre sans guidage, backend Sledgehammer et Why3. Ne peut pas : théories SMT riches, certificats noyau. GPL. Backends d'automatisation, pas autorité.

Prover9 et Mace4. Sait faire : premier ordre et recherche de contre-modèles finis. Sait mieux faire : falsifier une conjecture algébrique, lois de semi-anneau et de quantale. Ne peut pas : échelle industrielle. Oracle de contre-modèles pour G et E, bon marché et précis.

CBMC, KLEE, SeaHorn, Infer, Astrée. Sait faire, chacun son objet : décision bornée de code C, exploration symbolique, CHC et PDR, détection incrémentale à grande échelle, preuve d'absence d'erreurs d'exécution. Sait mieux faire : valider le code émis et le runtime. Ne peut pas : acteurs, jonctions, sessions, équité, μ alterné, mobilité, aucun des cinq. Place strictement en aval, code généré.

K Framework et KORE. Sait faire : sémantique opérationnelle exécutable, compilation de langage, matching μ-logic exprimant vivacité et alternance en principe, BSD-3. Sait mieux faire : sémantique exécutable et dérivation d'outils du langage. Ne peut pas : équité native, outil centré reachability, certificats en prototype de recherche ; dans ton dépôt, réduit à lexicon sans rapport aux 49 constructeurs, la couverture K actuelle est donc nominale, pas réelle. Rôle à redéfinir : soit sémantique exécutable complète des 49 constructeurs, soit sortie, l'état intermédiaire ne couvre rien.

PLT Redex. Sait faire : sémantique opérationnelle exécutable et falsification par génération aléatoire. Sait mieux faire : falsifier une sémantique et ses lemmes avant preuve. Ne peut pas : preuve, certificats. Oracle de falsification de O, complémentaire de la preuve Lean.

Ott, Lem, Sail. Sait faire : spécification unique exécutable, documentée et prouvable à grande échelle, Sail pour architectures processeur. Sait mieux faire : source unique générant sémantique, documentation et énoncés, ton besoin Doc et O réunis. Ne peut pas : aucun ne cible Lean. Recommandation : transposer le principe en Lean, genre spécification et tables générées, plutôt qu'adopter.

### Systèmes spécialisés

Granule. Sait faire : grades et coeffects comme modalité à semi-anneau, langage de recherche vivant. Sait mieux faire : référence directe de G, semi-anneau, coeffects, grades de ressource. Ne peut pas : couches, sessions, acteurs, écosystème d'assurance. Étalon théorique de G, licence à confirmer sur source primaire.

Linear Haskell et GHC. Sait faire : multiplicité linéaire dans un compilateur de production. Sait mieux faire : linéarité compilée à grande échelle. Ne peut pas : grades généraux, affine complet, preuve. Précédent d'implantation L1.

Modes OCaml et OxCaml. Sait faire : modes orthogonaux, localité, unicité, portabilité, inférables en production chez Jane Street. Sait mieux faire : modes comme discipline orthogonale inférée, écho de ta zone comme mode G4 sans précédent construit, précédent partiel trouvé. Ne peut pas : preuve, grades. LGPL avec exception, inspiration seulement.

ATS. Sait faire : types dépendants et linéaires, preuves comme programmes. Ne peut pas : écosystème, GPL, maintenance. Précédent historique.

Koka. Sait faire : effets algébriques typés compilés efficacement, handlers, reprise. Sait mieux faire : handlers compilés avec inférence d'effets. Ne peut pas : grades de ressource, sessions, preuve. Étalon d'implantation E.

Links. Sait faire : sessions, handlers, web. Risque documenté : linéarité et handlers multi-shot combinés de façon incorrecte, correction par linéarité de flot de contrôle, Tang et al. POPL 2024, cas binaire seulement. Sait mieux faire : montrer le piège exact de ta composition handlers et grades. GPL-3.0, inspiration et avertissement.

Scribble, νScr, mpstk. Sait faire : sessions multipartites, projection, vérification de contexte à la Scalas-Yoshida, mpstk avec mCRL2. Sait mieux faire : partage de canal et multipartite, ton S4 et S5 non traités. Ne peut pas : grades, couches ; licence mpstk non vérifiée sur source primaire. Voie minimale nommée : sessions binaires plus vérification de contexte via mpstk et mCRL2.

GV et famille. Sait faire : sessions linéaires par implication, dualité, absence de blocage sous acyclicité. Sait mieux faire : fondement de ton encodage S1. Ne peut pas : partage de canal, interdit par construction ; annulation à traiter séparément. Étalon théorique, déjà ta filiation.

Rust et borrow checker. Sait faire : ownership et emprunt vérifiés par typage en production, capacités d'envoyabilité. Sait mieux faire : discipline d'alias à grande échelle. Ne peut pas : preuve de correction du programme, grades, sessions natifs. Précédent M et frontière.

Iris et Iris-Lean. Sait faire : logique de séparation concurrente, invariants, protocoles, Iris-Lean dans Lean, Apache-2.0. Sait mieux faire : mémoire concurrente et capacités prouvées dans ton assistant d'autorité. Ne peut pas : maturité Iris-Lean à build épinglé Lean 4.36.0 près, à essayer. Candidat de réutilisation le plus direct du lot spécialisé.

Pony. Sait faire : capacités comme discipline d'alias et d'envoyabilité entre acteurs, acteurs natifs. Sait mieux faire : capacités et acteurs composés en langage de production. Ne peut pas : preuve, grades, sessions. Précédent P et M composés, licence à confirmer.

Liquid Haskell. Sait faire : raffinements SMT sur Haskell, types liquides. Sait mieux faire : raffinements inférés par abstraction prédicative. Ne peut pas : certificats, couches. Étalon V2, ta filiation revendiquée.

Creusot, Verus, Prusti. Sait faire : vérification de Rust, Creusot vers Why3, Verus vers Z3, Prusti vers Viper. Sait mieux faire : prouver du Rust réel. Ne peut pas : noyau revérificateur ; Creusot LGPL-2.1. Pertinent si une partie du runtime est en Rust vérifié.

Aeneas, Charon, hax. Sait faire : élimination fonctionnelle de la propriété Rust vers Lean, Rocq, F*, Apache-2.0. Sait mieux faire : pont Rust vérifié vers ton autorité Lean. Ne peut pas : tout Rust, sous-ensemble sûr. Candidats si voie Rust, inspiration sinon.

Nominal Isabelle et LNgen. Sait faire : lieurs, fraîcheur, α-équivalence outillés. Sait mieux faire : hygiène et fraîcheur comme objets vérifiés, ton X2. Précédents à porter en Lean. Aucun système Lang-n-compiler trouvé, LNgen traité comme voisin documenté d'Ott.

## Verdict sur l'ancienne couverture Lean 4, K, TLA+/TLC

La couverture se lit comme répartition de rôles, pas redondance, et deux des trois rôles sont tenus, le troisième est nominal. Lean 4 tient spécification, preuve et documentation, seul système réunissant les trois, choix confirmé par la matrice entière : aucun remplaçant ne couvre Doc, X et F ensemble. TLA+/TLC tient l'exploration différentielle des 40 profils, équité et vivacité natives, sans certificat, rôle d'oracle confirmé et à conserver même avec Veil. K ne tient rien dans l'état lu : lexicon, 528 lignes, sous-langage de 4 lemmes, aucun rapport encodé aux 49 constructeurs ; la sémantique exécutable, la fidélité de l'interpréteur O6 et la correspondance O8 ne sont couvertes par aucun des trois, et c'est le trou principal de l'ancienne couverture, avant tout débat d'outil.

Trous nommés, un par un, avec le système qui les bouche ou le constat qu'aucun ne les bouche. Logique de propriétés μ et équité définie T2 : mCRL2 et CADP seuls outillés avec données, mCRL2 libre ; PVS seul assistant avec μ intégré. Retour du solveur certifié V5 et V6 : cvc5 seul SMT à certificats fins, Metamath Zero forme du certificat de paquet. Coinduction et copatrons F7 : Rocq primitive, Isabelle BNF, Dafny par SMT ; Lean encodé. Séparation concurrente et arènes M : Iris-Lean dans Lean, F* Pulse, Viper en oracle. Quantité et effacement L1 : Idris 2 référence, semi-anneau figé. Grades au-delà de 0, 1, ω, coeffects, modes, loi distributive G : Granule étalon, modes OCaml précédent partiel, aucun système ne les compose avec couches, handlers et sessions, développement neuf confirmé. Handlers et ressources graduées E et G : piège Links documenté, correction binaire 2024, discipline à énoncer et prouver chez toi. Partage de canal et multipartite S4 et S5 : mpstk et mCRL2, Scribble, capacités Pony. Sûreté paramétrique arithmétique : nuXmv bloqué par licence, Apalache borné et sans équité, TLAPS sans temporel. Compilation vérifiée C6 : CakeML et Candle précédents, aucune chaîne Lean de bout en bout. Interopérabilité et théorie objet graduée : Lambdapi seul. Source unique sémantique et documentation O et Doc : Ott, Lem, Sail principe à transposer en Lean. Falsification de sémantique O : Redex. Contre-modèles algébriques G et E : Mace4. Structure bornée, arènes et câblage : Alloy. Temps réel dense : UPPAAL, seulement si délai devient horloge. Raffinement concurrent en couches : Civl dans Boogie, précédent direct de sédimentation concurrente. Frontière vérifié et non vérifié : SPARK_Mode précédent.

Ce qu'aucun système ne fait, et qui reste ton développement propre : composer couches cartésienne, affine, linéaire, grades à semi-anneau, coeffects, modes, handlers à reprise comptée, sessions par implication linéaire, acteurs et jonctions avec équité, modalités temporelles raccordées au μ, arènes et capacités, macros hygiéniques graduées, documentation qualifiée couplée au noyau. Chaque construction a un étalon dans la matrice ; la composition n'en a aucun. C'est à la fois le risque principal, les coutures sont là où le bas blesse, loi distributive non posée, factorisation des effets à portée non établie, préservation des sessions non démontrée, équité non définie, simulation hors grades, et la contribution potentielle, si les coutures sont énoncées et prouvées une par une.

Composition recommandée par les faits, chaque emprunt nommant sa base de confiance résiduelle. Autorité : Lean 4, spécification, preuve, documentation Verso, Veil pour transitions certifiées sous oracle TLC obligatoire. Oracles différentiels : TLC profils, mCRL2 μ et équité et vérification de contexte sessions, Redex falsification de sémantique, Alloy structures bornées, Mace4 contre-modèles algébriques. Solveur : cvc5 pour certificats fins, Z3 en diversification, Why3 si multi-prouveurs devient nécessaire, format de certificat à la Metamath Zero. Étalons à étudier sans adopter : Granule pour G, Idris 2 pour quantité et effacement, Koka pour handlers compilés, Links comme avertissement, Rocq et Iris pour séparation, CakeML et Candle pour compilation vérifiée, Ott, Lem, Sail pour source unique, Civl pour raffinement concurrent, SPARK pour frontière. Candidats d'adoption sous essai épinglé : Iris-Lean, mpstk avec mCRL2 en outil externe, Lambdapi pour échange de preuves et théorie objet si le besoin d'interopérabilité devient réel. Écartés avec raison : PAT licence non établie, CADP et nuXmv licences incompatibles avec distribution libre, FDR4 propriétaire et aveugle à l'équité, Twelf et RedPRL littérature, K en l'état nominal, à reconstruire en sémantique complète des 49 constructeurs ou à sortir de la couverture déclarée.

Limites de l'évaluation : vérification documentaire sur sources primaires au 26 décembre 2026, aucune installation ni build d'essai, licences et versions à réépingler avant adoption, cellules de matrice lues au niveau thématique, le détail composante par composante vit dans les quatre rapports de recherche. Aucun verdict d'adoption ne vaut sans build réel sur tes épinglages, Lean 4.36.0 en migration.
