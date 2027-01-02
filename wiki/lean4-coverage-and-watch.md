<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# K7PL — couverture formelle Lean 4, outils et veille de l'écosystème

**Date de consolidation :** 2026-12-26  
**Périmètre :** PR #350, toolchain Lean 4.36.0, dépendances et outils de formalisation, modélisation, démonstration, test et assurance.  
**Statut :** document d'ingénierie et de décision ; il ne modifie pas la spécification normative.

## 1. Objet, méthode et statut des affirmations

Cette consolidation réunit la matrice comparative des systèmes, l'étude des opportunités Lean par besoin, le plan d'ensemble MUSE, la revue d'opportunité déjà présente dans le dépôt et l'état observable de la branche de migration. Les rapports détaillés de recherche mentionnés dans les synthèses ne sont pas tous présents dans le dépôt ni dans les fichiers récupérables de cette session ; je n'en revendique donc pas une relecture intégrale. Les synthèses transmises servent de registre d'hypothèses, et les faits techniques sensibles ont été recoupés ponctuellement avec les sources primaires, les pins du dépôt et les API GitHub. Aucun build local des dépendances candidates n'a été exécuté dans cette consolidation. Les conclusions sont classées en quatre catégories :

- **Fait de dépôt ou de source primaire** : contenu effectivement présent dans un fichier, une révision, un tag, un manifeste, un workflow ou une documentation amont.
- **Capacité démontrée par l'outil** : fonction documentée ou testée par son projet ; cela ne prouve pas encore son adéquation à K7PL.
- **Hypothèse d'intégration** : capacité supposée utilisable dans K7PL, à confirmer par un build et un pilote sur la révision épinglée.
- **Décision de programme** : rôle retenu, condition d'adoption, repli et phase responsable.

Les termes « couvert », « formalisé », « prouvé » et « vérifié » ne sont pas interchangeables. Chaque besoin doit être suivi selon cinq dimensions :

1. **Expressibilité** : le langage logique permet-il de formuler la propriété ?
2. **Formalisation** : une définition, une relation ou un énoncé K7PL existe-t-il ?
3. **Automatisation** : un outil exécute-t-il une procédure sur cette formalisation ?
4. **Vérification indépendante** : le résultat est-il contrôlé par le noyau Lean ou par un vérificateur indépendant ?
5. **Correspondance** : la formalisation correspond-elle à la spécification, au modèle et au comportement concret ?

Une capacité ne reçoit le statut « couverte » que si le périmètre, les hypothèses, les artefacts et les obligations de correspondance sont identifiés. Une tactique qui résout un objectif ne constitue pas à elle seule une couverture du besoin scientifique ou du composant de langage.

## 2. Réconciliation des inventaires et cardinalités

Trois inventaires distincts doivent être conservés. Ils ne mesurent pas la même chose.

### 2.1 Besoins du système

La matrice transmise annonce 105 composants répartis en 15 thèmes. Les plages d'identifiants communiquées donnent cependant :

| Thème | Identifiants | Nombre |
|---|---:|---:|
| F — Fondements | F1–F10 | 10 |
| G — Grades | G1–G7 | 7 |
| E — Effets | E1–E5 | 5 |
| S — Sessions | S1–S6 | 6 |
| P — Processus | P1–P12 | 12 |
| T — Temporel | T1–T5 | 5 |
| M — Mémoire | M1–M8 | 8 |
| V — Contraintes | V1–V6 | 6 |
| D — Déductif | D1–D4 | 4 |
| O — Sémantique | O1–O8 | 8 |
| C — Compilation | C1–C6 | 6 |
| X — Macros | X1–X10 | 10 |
| Doc — Documentation | Doc1–Doc5 | 5 |
| Test — Tests | Test1–Test5 | 5 |
| CI — Assurance | CI1–CI6 | 6 |
| **Total des plages** | | **103** |

L'écart de deux identifiants n'est pas résolu par les éléments disponibles. Les descriptions atomiques des 105 lignes ne sont pas toutes présentes dans le corpus accessible : cette consolidation ne prétend donc pas fournir une couverture ligne-par-ligne exhaustive des 105 composants. Il ne faut ni inventer deux besoins ni corriger arbitrairement le total. La matrice doit rester marquée « 103 identifiants recensés / 105 annoncés — rapprochement requis ». Le registre canonique de besoins devra fournir pour chaque ligne : identifiant stable, formulation atomique, clause normative, hypothèses, propriété attendue, statut de formalisation, outil, preuve, test, relation de correspondance et phase.

### 2.2 Grammaire et constructeurs

Le dépôt distingue désormais 50 productions concrètes de termes (13 formes de valeurs et 37 formes de calcul) et 49 règles de typage C3 (13 valeurs et 36 calculs), avec la forme supplémentaire fix introduite séparément par C2. Il ne faut donc pas comparer ces nombres comme s'ils décrivaient le même inventaire. Les deux formes let OneE et Split restent distinctes. P3 doit garder cette provenance et produire un contrôle automatique de la cardinalité productions → AST → règles de typage.

### 2.3 Modèles de transition

Le banc historique comprend 16 familles de modèles et 40 profils enregistrés, avec 18 résultats positifs et 22 résultats négatifs attendus, en plus de la disposition des cas historiques D01/R9. Cet inventaire est indépendant des 15 thèmes de besoins. Le succès d'un profil TLA ne démontre pas la formalisation du système de types, des grades ou de la grammaire.

## 3. Échelle de couverture à appliquer à chaque besoin

Chaque ligne du futur registre reçoit un statut distinct pour chaque dimension, plutôt qu'une pastille globale :

| Code | Signification | Preuve minimale |
|---|---|---|
| E0 | Non caractérisé | Besoin ou source insuffisamment défini. |
| E1 | Expressible | Encodage Lean possible, sans définition K7PL validée. |
| F1 | Formalisé | Définition, jugement, relation ou propriété présente dans un module identifié. |
| A1 | Automatisé | Procédure ou outil exécute la vérification sur un périmètre défini. |
| K1 | Vérifié par le noyau | Théorème accepté par Lean, axiomes et déclarations de confiance audités. |
| X1 | Vérifié par contrôleur externe | Export accepté par les contrôleurs effectivement activés ; leurs hypothèses et versions sont enregistrées. |
| T1 | Testé | Cas unitaires, propriétés générées ou différentiel exécutés ; cela reste une évidence empirique. |
| R1 | Correspondance établie | Relation de raffinement, simulation ou conformité démontrée entre deux niveaux identifiés. |

Un besoin peut être F1 sans A1, A1 sans K1, ou K1 sans R1. Le statut global est le minimum des obligations requises par la revendication formulée, jamais le maximum des outils disponibles. Les tests génératifs peuvent réfuter une propriété ; ils ne prouvent pas sa validité universelle. Le model checking exhaustif d'un domaine fini prouve un résultat sur ce domaine et ces hypothèses, pas un théorème paramétrique non borné.

## 4. Matrice de couverture par thème

La matrice ci-dessous décrit la couverture réelle et les responsabilités à construire. Les identifiants de sous-composants sont conservés ; l'affectation fine d'une sous-propriété à un identifiant individuel reste ouverte lorsque la source transmise ne donne pas cette correspondance.

| Thème / besoins recensés | Formalisation Lean disponible ou possible | Outils et rôle | Couverture réelle / lacune | Phase |
|---|---|---|---|---|
| **F1–F10 — Fondements** : jugements germinaux, sédimentation, polarité μF/νF, SMCC, exponentielle graduée, adjonctions, conteneurs, récursion/copatterns, CBPV, paramétricité, confidentialité et coût. | Lean permet définitions inductives, univers, relations, structures algébriques, théorèmes et preuves dépendantes. Mathlib fournit des briques catégoriques, ordonnées, algébriques, fibrées et des quantales ; CSLib fournit des structures de sémantique de calcul là où son code est réellement présent. | Mathlib = socle mathématique ; CSLib = adaptateur sémantique ciblé ; PolyFun = candidat pour M-types / coalgèbres et arbres d'interaction ; Iris-Lean = logique de ressources adjacente. | **Partiel.** Les briques abstraites ne constituent pas les constructions K7PL. Coinduction propositionnelle et bisimulation peuvent être encodées ; données coinductives, copatterns et exigences exactes sur les inductifs non uniformes doivent être tranchés en P4. Les théorèmes d'existence de l'écosystème ne prouvent pas les instances K7PL. | P4 |
| **G1–G7 — Grades, coeffects, modes** : semi-anneau, quadruplet, composition contextuelle, modes et zones, loi distributive, modalités graduées, fenêtre. | Les lois algébriques peuvent être exprimées sur des structures ordonnées et des semi-anneaux ; les quantales servent pour certaines structures de ressources. Les preuves de cohérence des grades et des contextes restent des théorèmes K7PL. | Mathlib pour les lois de base ; grind/omega pour fragments arithmétiques décidables ; Granule et OCaml Modes comme références externes, pas comme dépendances Lean. | **Développement propre.** Aucune bibliothèque Lean identifiée ne fournit le calcul gradué complet ni les lois de composition contextuelle requises. Une classe algébrique disponible ne prouve ni G3 ni G5. | P4 |
| **E1–E5 — Effets et handlers** : handlers comme catamorphismes, portée/scoping, factorisation, quantale, reprises comptées, journal/rejeu. | Relations de réduction, arbres d'interaction, monades libres, handlers et théorèmes de correction peuvent être définis dans Lean. | PolyFun est le candidat principal pour un pilote réel ; CSLib FreeM est le repli. Quantales Mathlib pour la partie algébrique. VCVio, HITrees et Velvet restent des références à lire. Loom est une dépendance transitive de Veil dans le [manifeste racine](../lake-manifest.json). | **Partiel / expérimental.** PolyFun offre des abstractions proches, pas la discipline de continuation graduée de K7PL. La composition des handlers avec ressources graduées, la factorisation et le rejeu déterministe exigent des définitions et preuves propres. | P4 |
| **S1–S6 — Sessions** : implication/dualité linéaire, absence de blocage conditionnelle, asynchronisme et mailboxes, partage de canaux, délégation et multipartite. | Les jugements de session et relations de dualité peuvent être définis en Lean. La logique linéaire peut être formalisée propositionnellement. | CSLib CLL est un appui logique ; mpstk, Scribble et mCRL2 sont des références externes pour projection et vérification de contextes. | **Encodable, non fourni.** Lean ne rend pas les valeurs linéaires par son système de types ordinaire. Une preuve dans une logique linéaire encodée n'implémente pas une discipline d'usage linéaire du runtime. Partage et multipartite sont des trous explicites. | P4–P6 |
| **P1–P12 — Processus** : acteurs, jonctions, ordonnanceur, équité, annulation, FFI, parallélisme, pipelines réactifs, CRDT, queues, Noise, calcul π/join et relations logiques. | Une configuration et une relation de transition peuvent être définies en Lean ; les propriétés de sûreté, déterminisme, progrès, équité et convergence peuvent être énoncées selon leur sémantique. | Veil pour les modèles de transitions et propriétés temporelles ; TLC comme oracle de migration ; CSLib LTS/simulation ; Iris-Lean pour ressources et invariants concurrents. | **Partiel.** Les verdicts du pilote TLA-03 ont été observés concordants avec TLC, mais l'exécution initiale n'avait pas désactivé explicitement la confiance SMT ; elle ne constitue pas une validation de reconstruction de preuves. Les douze sous-domaines restent à couvrir. Ordonnanceur, fairness, annulation, FFI, CRDT et queues ont des hypothèses distinctes. Veil n'est ni le parseur K7PL ni le runtime. | P4–P6 |
| **T1–T5 — Temporel** : délai, permanence, éventualité, équité, vivacité, μ, horloges, débit et stuttering. | Lean permet d'énoncer des propriétés temporelles par prédicats coinductifs et relations sur traces. Les preuves paramétriques exigent des théorèmes dédiés. | Veil/Lasso pour certaines vérifications temporelles ; CSLib pour les briques LTS disponibles ; mCRL2 comme oracle externe pour des fragments de logique μ-calculatoire. | **Partiel.** Une formule temporelle énonçable n'est pas automatiquement décidée. BTL de CSLib ne doit pas être confondu avec une logique branching-time complète ; alternance μ sur les systèmes de données reste à développer. Équité faible/forte doit être définie sur les transitions K7PL. | P5–P6 |
| **M1–M8 — Mémoire** : arènes, capacités, révocation, sûreté spatiale, niveaux physiques, mémoire faible, comptage de références, coût amorti et destinations. | Lean peut formaliser une machine mémoire abstraite, des permissions, invariants et théorèmes de conservation. | Iris-Lean candidat pour un pilote d'isolation/ressources ; Aeneas/Charon comme références de traduction ownership vers logique ; Veil pour durée de vie et révocation. | **Partiel / développement propre.** Iris-Lean n'est pas un modèle mémoire K7PL prêt à l'emploi. Les modèles faibles, sans RC, l'ABI et la révocation doivent être spécifiés. Le backend LCNF du compilateur Lean n'est pas une preuve de compilation K7PL. | P4–P5 |
| **V1–V6 — Contraintes / solveurs** : raffinements SMT, liquid types, dépendances, arithmétique, modèles et certificats. | Les obligations peuvent être représentées comme propositions Lean ; fragments arithmétiques et bit-vector peuvent être traités par les tactiques adaptées. | omega/grind pour arithmétique ; cvc5 comme solveur externe avec reconstruction de certificats à étudier ; lean-smt et crush comme pilotes strictement bornés. | **Partiel.** Un solveur peut trouver un modèle ou une preuve sans que son verdict soit dans la TCB acceptable. Les certificats doivent être reconstruits et vérifiés par le noyau. Aucun solveur n'est autorisé à devenir implicitement fiable. | P4–P5–P7 |
| **D1–D4 — Déductif** : moteur monotone, semi-naïf, stratification, points fixes bornés et provenance. | Ordres, points fixes et théorèmes de Knaster–Tarski fournissent une base pour formaliser des opérateurs monotones. | Mathlib pour les constructions d'ordre et de points fixes ; Veil pour les protocoles d'exécution associés si nécessaire. | **Fondations disponibles, moteur absent.** Aucun moteur Datalog stratifié avec provenance et intégration des grades n'est fourni par l'écosystème retenu. Il faut développer et prouver terminaison, correction et provenance. | Essais bornés P4–P5 |
| **O1–O8 — Sémantique** : petit pas, LTS étiqueté, traces, simulation, préservation/progrès, équivalences, fidélité de l'interpréteur et déterminisme. | Lean est l'autorité de définition et de preuve. Le dépôt possède un petit fragment relationnel et exécutable. | CSLib LTS, bisimulations et automates derrière adaptateur ; PolyFun pour interactions ; tests différentiels contre K. | **Très partiel.** Le fragment runtime arithmétique/Booléen ne représente pas la sémantique K7PL. Les correspondances de source à Core, Core à runtime et runtime à Veil restent à prouver. Une égalité de comptes d'états ne suffit pas. | P3–P6 |
| **C1–C6 — Compilation** : pipeline, élaboration, lowering gradué, IR, backend, Wasm, extraction et preuve de préservation. | Lean peut définir des IR et prouver des transformations. Son propre backend LCNF est un exemple d'infrastructure interne, pas un compilateur K7PL vérifié. | LCNF comme étude ; VeIR et MLIR comme inspirations non adoptées ; CakeML/Candle comme précédents de compilation vérifiée dans d'autres environnements. | **Non couvert comme produit.** Aucun backend K7PL ni preuve de préservation de compilation n'est à développer dans #350 sans déclencheur daté. Évaluation et interpréteur de référence précèdent le codegen. | Hors périmètre, déclencheur explicite |
| **X1–X10 — Macros** : AST indexé, hygiène, réécriture, anaphores, resugaring, interface des grades, refus, motifs, trains et régime d'effets d'expansion. | Lean fournit macros, syntaxe extensible, élaboration et hygiène de son propre langage. | Qq éventuellement pour génération de termes ; Lean LSP pour une surface embarquée ; nominal Isabelle/LNgen comme références théoriques. | **Partiel.** L'hygiène Lean hôte n'est pas la sémantique des macros K7PL. Hygiène graduée, resugaring et effets d'expansion sont des développements propres. Le régime d'expansion doit être normativement cohérent. | P3 |
| **Doc1–Doc5 — Documentation** : assertions qualifiées, bibliographie, figures normatives, Verso et rendu. | Verso peut porter les documents et exécuter des contrôles de rendu ; les énoncés Lean peuvent être liés aux pages par identifiants stables. | Verso + Blueprint épinglé ; génération des matrices depuis un registre canonique. | **Outil adopté, qualification incomplète.** Le rendu correct ne prouve pas les énoncés. Chaque assertion doit porter un statut et pointer vers une définition, un théorème, un test ou une hypothèse. | P8–P9 |
| **Test1–Test5 — Tests** : propriétés, générateurs, oracle différentiel, contre-exemples et fixtures. | Tests Lean, exemples de calcul et relations inductives peuvent servir de base à des générateurs. | Plausible comme bibliothèque de propriétés ; Specimen comme candidat pour générer à partir de relations ; harnais différentiel propre pour K/TLC/Veil. | **Partiel.** Le [manifeste racine](../lake-manifest.json) contient déjà Plausible comme dépendance transitive. Son utilisation directe reste à évaluer. Specimen doit être construit sur pin exact et mesuré. Les tests ne deviennent pas preuves. | P3–P7 |
| **CI1–CI6 — Assurance** : impact, axiomes, licence/SBOM, vulnérabilités, cache, traçabilité et reproductibilité. | Lake, Deno, Lean, contrôles de manifeste et schémas d'évidence sont déjà présents. | lake check, potentiellement lake check --paranoid ; axiom-audit ; scan lexical anti-proof-hole ; REUSE/SPDX/SBOM ; contrôleurs externes. | **Partiel et en évolution.** Le contrôle lexical anti-sorry a été ajouté mais son dernier run a échoué sur une permission Deno manquante. Le workflow actuel exécute lake check sans --paranoid. L'assurance doit être corrigée et validée avant revendication de fermeture. | P7 |

## 5. Rôle et conditions d'adoption des outils Lean

### 5.1 Lean 4.36.0 — autorité de définition et de preuve

Lean doit rester l'autorité pour la syntaxe abstraite, le typage, les grades, les effets, les relations opérationnelles et les théorèmes K7PL. Son noyau vérifie les termes de preuve ; il ne valide pas automatiquement la pertinence de l'énoncé, la fidélité de sa traduction ni le comportement d'un binaire externe.

Règles :
- les propriétés critiques sont des théorèmes, pas des commentaires ou des tests ;
- le typechecker algorithmique doit être relié au jugement relationnel par un théorème de sûreté ;
- les définitions exécutables doivent être reliées aux relations sémantiques ;
- les axiomes autorisés sont explicitement limités à propext, Classical.choice et Quot.sound ;
- les déclarations unsafe, les externs, les axiomes ajoutés et les tactiques à confiance native sont des surfaces de confiance auditées ;
- aucun sorry, admit, sorryAx, debug.skipKernelTC ni équivalent n'est admis dans les sources maintenues ou dans les preuves revendiquées.

### 5.2 Lake : contrôle du noyau et comparateur

Le workflow observé lance lake check sur le workspace racine, sans --paranoid. L'étape suivante est un pilote explicite de lake check --paranoid sous Linux avec Lean 4.36.0, puis une mesure de sa couverture sur les workspaces maintenus. Il ne faut pas confondre :
- le noyau Lean officiel ;
- les contrôleurs externes livrés dans la toolchain ;
- l'audit d'axiomes ;
- la preuve de correspondance des énoncés ;
- l'isolation du processus et de ses dépendances.

Le mode paranoid exige que les contrôleurs effectivement distribués acceptent l'export. Le rapport d'évidence doit nommer chaque contrôleur, version, verdict et erreur. Ce contrôle ne démontre pas l'indépendance statistique ou architecturale de tous les vérificateurs, et ne corrige pas un énoncé mal spécifié. La disponibilité des contrôleurs évolue : les notes de Lean 4.38.0-rc2 annoncent le retrait temporaire de lean4lean et nanoda du bundle paranoid ; cette évolution est un signal de veille, pas une raison de modifier la toolchain 4.36.0 de la PR.

**Frontière de confiance SMT vérifiée sur le pin Veil K7PL.** Dans `Veil/Base.lean` au commit `d7f140a3ceb4e979b7be5f22edca87b5e861e5cc`, `veil.smt.trust` est enregistré avec `defValue := true`. L'absence de réglage dans un modèle signifie donc que les résultats UNSAT du solveur sont crus. Tous les modèles K7PL doivent fixer explicitement `set_option veil.smt.trust false`. Le pilote TLA-03 initial ne le faisait pas ; ses résultats safety/liveness restent des verdicts observés, pas des preuves dont la reconstruction est établie. Le modèle, le script CI et le test de contrat imposent désormais ce réglage ; le nouveau run doit confirmer le comportement sur le même SHA Veil.

#### nanoda hors du rejeu racine (2026-12-31)

**Fait observé.** Depuis son passage à `lake check --paranoid` le 26 décembre, le job « Lake kernel replay (root workspace) » n'a jamais abouti. Le runner reçoit un signal d'arrêt deux à trois minutes après le lancement de nanoda, alors que `leanchecker-paranoid` et `lean4lean` ont déjà accepté l'export ([run 52032123460](https://github.com/AntheaLiles/k7pl/actions/runs/52032123460) sur `f33cf131`, [run 52931773843](https://github.com/AntheaLiles/k7pl/actions/runs/52931773843) sur la PR 335). Le noyau Lean intégré et l'audit d'axiomes, lancés après les vérificateurs externes, n'étaient donc plus atteints.

**Mesures (2026-12-31, Lean 4.36.0, `nanoda_bin` 0.4.17, machine de 4 CPU et 15 Gio).** L'export des cibles par défaut fait 1,26 Go : 21,9 millions de lignes, 280 078 déclarations selon `con-leche`.

| Essai | Résultat |
|---|---|
| nanoda, 4 threads (réglage imposé par Lake) | 13,1 Go au bout de 62 s, puis arrêt au plafond fixé |
| nanoda avec 40 Go de swap disque | plateau vers 25,8 Go ; inachevé après 15 min, 88 % d'attente disque |
| nanoda avec 28 Go de zram (lz4) | compression à 1,64 ; 93 % du temps CPU passé à compresser après 6 min |
| nanoda, 1 thread | 13,25 Go au bout de 218 s, en hausse |
| nanoda sur l'export du seul module `Lean` (746 Mo) | plus de 13 Go au bout de 52 s |
| export de `K7pl` seul | 1,08 Go : découper par cible ne passe pas sous le cœur de Lean |
| `con-leche` | accepte, 2,2 Go, 123 s |
| `con-ron` | accepte, 4,2 Go, 250 s |

Un runner Linux standard hébergé par GitHub pour un dépôt public dispose de 4 CPU et 16 Go de RAM ([GitHub Docs, runners hébergés](https://docs.github.com/en/actions/reference/runners/github-hosted-runners)). Le cache Mathlib accélère la compilation, pas la vérification, et aucun de ces vérificateurs n'est incrémental.

**Décision de l'autrice (2026-12-31).** Retirer nanoda seul du rejeu racine et le signaler par un avertissement dans le `README.md`. Le job exécute `lake check` (noyau Lean et audit d'axiomes) sous le sandbox de Lake. Les quatre autres vérificateurs livrés (`leanchecker-paranoid`, `lean4lean`, `con-leche`, `con-ron`) relisent ensuite un export produit par la moitié exportatrice de Lake (`LAKE_CHECK_EXPORT`), dans un sandbox `bubblewrap` qui reprend les montages de Lake. Tous restent bloquants.

**Veille pour le réintégrer au plus tôt.**

1. *Amont Lean.* Les notes de [Lean 4.38.0-rc2](https://lean-lang.org/doc/reference/latest/releases/v4.38.0/) ([PR lean4#16903](https://github.com/leanprover/lean4/pull/16903)) cessent temporairement de livrer `lean4lean` et nanoda, et `--paranoid` ne les lance plus, en attendant qu'ils suivent la refonte du noyau (#14977). La raison donnée n'est pas la mémoire. À suivre : leur retour dans le bundle d'une version publiée.
2. *Amont nanoda.* Le dépôt [`ammkrn/nanoda_lib`](https://github.com/ammkrn/nanoda_lib) suit des épuisements de mémoire sur de gros exports. Exemples, d'après leur seul titre (corps non lus) : [#44](https://github.com/ammkrn/nanoda_lib/issues/44), sur un export Mathlib de Lean 4.35 (fermé le 12 octobre 2026), et [#85](https://github.com/ammkrn/nanoda_lib/issues/85), sur une croissance au-delà de 100 Gio. Aucune note de version n'annonce de baisse de mémoire. À suivre : une version livrée avec la toolchain qui tienne dans 16 Go.
3. *Infrastructure (action humaine).* Une machine d'environ 32 Go ou plus : runner auto-hébergé, ou [larger runner](https://docs.github.com/en/actions/concepts/runners/larger-runners), réservé aux organisations en plan Team ou Enterprise Cloud et facturé même pour un dépôt public.

**Critère de réintégration.** Un passage complet de nanoda sur l'export racine, sur la machine du job, avec son pic mémoire consigné. On remet alors `lake check --paranoid`, on retire l'étape séparée et l'avertissement du `README.md`. La mesure est à refaire à chaque montée de toolchain (`bump-lean.yaml`).

### 5.3 Mathlib et CSLib

Mathlib est la bibliothèque mathématique générale, non le langage K7PL. Son apport est réel pour catégories, ordre, algèbre, quantales, fibrations et preuves arithmétiques. Toute utilisation doit être liée à une propriété K7PL identifiée.

CSLib v4.36.0 est épinglé dans le workspace racine. Les éléments utiles relevés dans le code comprennent des LTS, systèmes de réduction, simulation et bisimulation, équivalences de traces, HML, CCS, automates, lambda-calcul localement sans noms, logique linéaire classique, monade libre, chorégraphies Mech et résultats de type FLP. Les annonces de documentation ne remplacent pas le code : Hoare, LTL, π-calcul et Boole ne doivent pas être considérés comme fournis tant que leurs modules et théorèmes ne sont pas présents au tag. Une couche K7pl.Bridge.CSLib doit exposer une interface minimale, testée, afin de limiter le coût d'une restructuration amont. Le pin CSLib v4.36.0 est le commit 22b39634cb3dc80d829683ad1f65c5680b722309.

### 5.4 Veil 2.0

Veil est un candidat de vérification des systèmes de transitions, des invariants et de certaines propriétés temporelles. Il ne remplace ni la grammaire K7PL, ni l'AST, ni le système de types, ni la sémantique opérationnelle. Le pilote TLA-03 a produit les verdicts attendus, mais sa première exécution n'avait pas désactivé explicitement la confiance SMT : elle ne constitue donc pas encore une validation de reconstruction de preuves. Le portage des autres familles reste à réaliser.

La branche racine épingle actuellement le commit Veil d7f140a3ceb4e979b7be5f22edca87b5e861e5cc, daté du 25 décembre, compatible avec la toolchain 4.36.0 selon le registre de versions consulté. Ce commit n'est pas le tag v4.36.0 : celui-ci pointe sur d618dab314bf67d96f78e1ef226e9b2eb45f9080. Le pin SHA plus récent est immuable, mais l'ADR doit expliquer pourquoi il est préféré au tag et enregistrer son delta. Ne pas écrire « tag v4.36.0 » pour désigner le commit d7f140a.

Conditions de confiance :
- reconstruction SMT forcée et configuration veil.smt.trust false ;
- audit d'axiomes des théorèmes exportés ;
- profils négatifs obligatoires avec traces contrôlées ;
- comparaison TLC/Veil des verdicts, états et transitions, paramètres, hypothèses et traces ;
- test explicite des mises à jour simultanées, du stuttering, de l'équité faible/forte et de la portée des actions ;
- aucune retraite de TLC sur calendrier ou égalité de seuls nombres d'états.

**Registre de risques Veil observé le 26 décembre 2026.** Les sept tickets suivants sont encore ouverts dans le dépôt amont au moment de la vérification : [#214](https://github.com/verse-lab/veil/issues/214) (sélection « any action » avec type d'argument vide), [#220](https://github.com/verse-lab/veil/issues/220) (capture de quantificateur dans la traduction SMT), [#226](https://github.com/verse-lab/veil/issues/226) (preuve WP ne couvrant pas la relation de transition brute), [#235](https://github.com/verse-lab/veil/issues/235) (instance de typeclass tardive dans prédicat temporel), [#236](https://github.com/verse-lab/veil/issues/236) (argument d'action futur masquant l'enabledness), [#256](https://github.com/verse-lab/veil/issues/256) (UPDR et type d'argument vide) et [#257](https://github.com/verse-lab/veil/issues/257) (helper theorem avec sorry non reflété dans proofHasSorry). Les issues #256 et #257 indiquent une reproduction explicite sur le tag v4.36.0 au commit d618dab314bf67d96f78e1ef226e9b2eb45f9080. Pour les autres, les SHA de reproduction cités dans les tickets sont antérieurs ou distincts : leur statut ouvert est un signal de risque, pas la preuve que chaque reproduction est inchangée sur le pin K7PL d7f140a3. Le pilote de migration doit donc rejouer les reproductions pertinentes sur ce pin et conserver les résultats. Le PR amont [#264](https://github.com/verse-lab/veil/pull/264), ouvert le 26 décembre, ajoute des backends d'assemblage et des espaces de preuve Lace/Lasso ; il est hors du périmètre d'adoption tant que ses frontières de confiance, son intégration et ses preuves ne sont pas auditées.

Une égalité des nombres d'états est une condition de diagnostic, pas une preuve de relation entre les graphes. La validation doit au minimum vérifier les états initiaux, les transitions, les labels, les propriétés et les hypothèses de chaque abstraction.

### 5.5 PolyFun

PolyFun est un candidat pour interfaces polynomiales, monades libres, handlers, arbres d'interaction, machines explicites et relations de comportement. Son tag v4.36.0 doit être testé avec le manifeste réel de K7PL ; un tag compatible ne garantit pas la cohabitation des imports Mathlib/CSLib ni la pertinence des abstractions.

Pilote P4 obligatoire :
1. sélectionner un effet K7PL réel, pas un exemple artificiel ;
2. formaliser sa signature et son handler avec PolyFun ;
3. exprimer la même sémantique dans la relation K7PL ;
4. prouver ou tester la correspondance des deux ;
5. mesurer les lignes propres, la complexité des preuves, les dépendances, le temps de build et les axiomes ;
6. comparer au repli CSLib FreeM ;
7. adopter seulement si le gain est démontré et si les grades de continuation peuvent être exprimés sans contorsion.

### 5.6 Iris-Lean

Iris-Lean est une logique de séparation concurrente, pas un modèle de mémoire prêt à l'emploi. Le pilote M doit vérifier la cohabitation avec Mathlib, les imports, les axiomes et un invariant de ressource K7PL réellement nécessaire. Il ne doit pas devenir une dépendance générale avant qu'une propriété de M1–M8 soit formulée et qu'un coût d'intégration soit mesuré.

### 5.7 SMT, crush, cvc5 et certificats

- omega et grind sont les premiers outils pour les fragments arithmétiques qu'ils couvrent.
- decide est à distinguer de decide +native / native_decide.
- native_decide et bv_decide introduisent des axiomes liés au calcul natif et ne satisfont pas la politique noyau par défaut.
- crush reste un pilote conditionnel : la reconstruction doit être forcée, les axiomes introduits doivent être inspectés, et le comportement de la version épinglée doit être testé.
- lean-smt ne doit pas être cru sur parole. Un modèle, un unsat core ou un certificat ne devient une preuve K7PL qu'après une chaîne de reconstruction dont le dernier contrôle est accepté par le noyau.
- cvc5 est un candidat externe pour certificats fins ; le périmètre de théories, le format, la couverture de reconstruction et les licences transitives doivent être enregistrés.

Le statut « certificat disponible » n'est pas « certificat vérifié ». La couverture V5/V6 reste partielle jusqu'à un certificat réellement produit sur une obligation K7PL puis vérifié dans le workspace épinglé.

### 5.8 Tests, macros et documentation

Plausible est le candidat de test par propriétés ; Specimen mérite un essai seulement si sa génération dérivée couvre effectivement les relations grammaticales et sémantiques K7PL. Qq ne doit être ajouté que si une génération réelle de termes ou de preuves est démontrée. Les macros Lean fournissent une syntaxe embarquée et l'intégration LSP de Lean, mais elles ne résolvent pas automatiquement l'hygiène graduée, le resugaring ou un format de fichier autonome.

Verso demeure le système documentaire. La génération des tableaux de couverture depuis un registre versionné est préférable à une duplication manuelle. Le rendu Verso valide le rendu, pas la vérité des affirmations documentées.

## 6. Plan d'intégration révisé dans les phases P3–P10

Le plan reste séquentiel : une phase active à la fois. Les essais V, D et C restent bornés et rattachés à une phase active ; aucune nouvelle phase n'est créée pour eux.

**Périmètre retenu pour la PR #350.** Le [plan de migration](lean-veil-migration.md) limite P3 aux huit fichiers de syntaxe K et P4 aux quatre lexèmes exécutables. L’[inventaire](../lexicon/INVENTORY.md) précise les observations à comparer. Les deux propositions ci-dessous restent des pistes de recherche. Le parseur complet, l’élaboration et les essais PolyFun et Iris-Lean sont hors du périmètre de ces phases.

### Proposition historique P3 — Frontend, grammaire et élaboration

1. Fermer l'inventaire des tokens, classes lexicales, productions, précédences, formes contextuelles, diagnostics et refus.
2. Relier chaque production normative à un constructeur AST, un parseur, une règle d'élaboration, des fixtures positives/négatives et une source span.
3. Distinguer syntaxe universelle de surface, syntaxe canonique Core et Core après expansion/élaboration.
4. Préserver les spans UTF-8 en octets et les lignes/colonnes Unicode selon le contrat documenté.
5. Formaliser les frontières macro, expansion, hygiène, résolution des noms et validation des binders.
6. Ajouter les tests différentiels des lecteurs et les propriétés aller-retour ; Plausible seulement après un générateur de termes bien formés.
7. Maintenir ERR-TOP-001 comme diagnostic explicite tant que la tension normative sur les parenthèses en blocs carrés n'est pas résolue.
8. Ne pas déclarer P3 clos sur un arbre de délimiteurs : le parseur doit produire le Core AST et les diagnostics attendus.

**Gate P3 :** chaque production maintenue est soit mappée et testée, soit explicitement refusée avec diagnostic ; le pipeline surface → expansion → élaboration → Core est traçable et ses spans sont conservés.

### Proposition historique P4 — Sémantique, types, grades, effets et ressources

1. Établir l'inventaire des cellules K, règles, contextes, stratégies, side conditions et observables utilisés.
2. Définir les configurations Lean et une relation de petits pas canonique ; implémenter successor/evaluator et prouver leur cohérence.
3. Développer le typage relationnel et le vérificateur algorithmique avec théorème de sûreté.
4. Définir les grades, coeffects, modes, ressources et lois de composition comme objets K7PL ; Mathlib n'est qu'un socle algébrique.
5. Réaliser le pilote PolyFun contre FreeM sur un handler K7PL réel.
6. Réaliser un pilote Iris-Lean sur une propriété de mémoire précise.
7. Formaliser progression, préservation, déterminisme ou nondéterminisme selon les règles réellement définies ; ne pas postuler les théorèmes.
8. Exécuter le corpus K gelé contre le modèle Lean et conserver les divergences.

**Gate P4 :** la sémantique Lean est la définition opérationnelle canonique ; chaque procédure exécutable est reliée à la relation ; les obligations non démontrées sont nommées.

### P5 — Veil et modèles

1. Conserver le pilote TLA-03 comme point de référence reproductible.
2. Réaliser les trois autres pilotes prévus : TLA-15 convergence, TLA-07 durée de vie/révocation, TLA-12 pipeline réactif.
3. Définir avant chaque essai les hypothèses, bornes, fairness, états initiaux, actions, traces attendues et métriques.
4. Forcer la reconstruction de preuves et désactiver la confiance SMT par défaut.
5. Vérifier les sémantiques simultanées et le stuttering par modèles de régression dédiés.
6. Porter les 16 familles et 40 profils ; chaque résultat négatif doit produire la violation et la trace attendues.
7. Comparer les graphes et propriétés TLC/Veil ; toute divergence est expliquée ou le profil reste ouvert.

**Gate P5 :** couverture 40/40 et registre de divergence vide ou dispositionné ; aucune conclusion paramétrique ne dérive d'une exploration bornée.

### P6 — Raffinement et conformité

Pour chaque famille, choisir et justifier l'une des relations : fonction de raffinement, simulation avant, simulation arrière, simulation avec stuttering ou bisimulation. Prouver la correspondance des états initiaux et des transitions, puis les obligations de préservation de propriétés réellement nécessaires. La relation Lean ↔ Veil doit être distincte de la relation spécification ↔ Lean et de la conformité runtime ↔ Lean.

**Gate P6 :** aucune propriété d'un modèle abstrait n'est revendiquée comme propriété du langage ou du runtime sans relation explicite, preuve ou justification revue.

### P7 — Assurance CI et TCB

1. Corriger le contrôle lexical anti-proof-hole et exécuter la suite de tests dédiée.
2. Piloter lake check --paranoid sous Lean 4.36.0 et Linux ; comparer chaque contrôleur à l'export et consigner son verdict.
3. Étendre l'audit exact-set des axiomes aux déclarations critiques, aux tests et aux workspaces secondaires.
4. Auditer séparément les déclarations unsafe, extern, les options de confiance, les axiomes transitifs et les outils natifs.
5. Maintenir un job de build/tests séparé du job de vérification d'export ; ne pas confondre cache de compilation et preuve.
6. Séparer les caches par niveau de confiance et interdire la réutilisation d'artefacts non revérifiés dans les releases.
7. Faire échouer le gate agrégé sur job requis omis, inconnu, non exécuté ou résultat manquant.

**Gate P7 :** CI fail-closed ; aucun faux vert par omission ou option par défaut ; l'évidence est attachée au commit vérifié.

### P8 — Documentation et traçabilité

1. Ajouter le registre canonique des besoins et lier chaque ID aux clauses normatives, modules Lean, théorèmes, tests et profils de modèles.
2. Générer les matrices de couverture et les rapports de statut depuis les registres.
3. Distinguer assertion normative, définition, preuve, test, correspondance et hypothèse.
4. Auditer toutes les affirmations d'écosystème contre une version et une source primaire.
5. Maintenir les décisions et alternatives rejetées comme ADR.

### P9 — Licences et chaîne d'approvisionnement

Pour chaque candidat, enregistrer licence exacte, fichiers concernés, dépendances transitives, outils natifs, compilateurs, solveurs et obligations de redistribution. Ne jamais déduire la licence d'un nom de projet ni du seul badge Reservoir. Les candidats à licence non clarifiée ou incompatible restent hors dépendances.

### P10 — Cutover et release

Retirer K/KLean/TLC uniquement après passage des gates de remplacement et de correspondance. La release doit être reconstruite sur un checkout propre, avec tous les pins, preuves, profils, docs, SBOM, REUSE et attestations liés au même commit.

## 7. Veille automatique : conception, sans activation

La veille doit surveiller les inconnues, pas transformer des annonces en décisions. Elle ne doit envoyer aucune alerte, créer aucune issue et ouvrir aucune PR automatiquement. Le rapport est généré à la demande ; la collecte peut être périodique une fois le cycle manuel validé.

### 7.1 Registre versionné

Créer un registre versionné dans le dépôt, une entrée par projet ou signal. Champs minimaux :

~~~yaml
id: veil
name: Veil
role: transition-system-verifier
need_ids: [P1, P3, P7, T1, T2, T3, O2, O3]
decision: conditional-pilot
phase: P5
repository: https://github.com/verse-lab/veil
required_toolchain: leanprover/lean4:v4.36.0
pinned_revision: d7f140a3ceb4e979b7be5f22edca87b5e861e5cc
upstream_release_tag: v4.36.0
license: Apache-2.0
license_evidence: LICENSE-at-pinned-revision
trust_boundary: solver-reconstruction-required
fallback: TLC-during-migration; Lean-specific-model-checker-after-decision
triggers:
  - upstream-release-compatible-with-4.36
  - tracked-soundness-issue-closed-with-regression
  - pinned-revision-changes
  - toolchain-bump
last_verified: 2026-12-26
verification:
  build: not-repeated-in-this-consolidation
  axioms: required
  positive_negative_pilots: required
  differential_oracle: TLC
status: needs-revalidation
~~~

Le registre doit être validé par schéma. Les valeurs d'état doivent inclure au minimum: confirmed, conditional, rejected, unknown, stale. Une donnée inaccessible ou ambiguë devient unknown, jamais confirmed.

### 7.2 Sources et force probante

Ordre de priorité :

1. tags/releases Git signés, commits exacts, fichiers lean-toolchain, Lake manifests, code et fichiers LICENSE à SHA fixe ;
2. issues et pull requests numérotées, avec reproduction, test de régression, statut de merge et révision concernée ;
3. documentation officielle versionnée et notes de release ;
4. Reservoir comme index secondaire de compatibilité ;
5. Zulip, blogs et annonces comme signaux faibles uniquement.

Un tag compatible ne prouve pas un build dans K7PL. Une issue fermée ne prouve pas un correctif tant que le commit de correction et son test ne sont pas inspectés. Une roadmap ne prouve pas la disponibilité du code. Un fichier LICENSE ne suffit pas si des sous-répertoires ou dépendances ont des licences différentes.

### 7.3 Déclencheurs vérifiables

- **Toolchain** : modification du fichier lean-toolchain ou nouveau tag stable Lean ; déclenche une revue de compatibilité de tous les pins, pas une montée automatique.
- **Dépendance** : nouvelle release, nouveau tag compatible, changement de commit épinglé ou de manifeste ; déclenche build propre, licence, axiomes et tests du pilote.
- **Veil** : fermeture d'une issue de soundness suivie du commit et d'un test de régression ; déclenche reproduction sur le pin retenu et relecture du harnais. La fermeture seule ne suffit pas.
- **CSLib** : diff des imports/modules exportés entre tags stables, détection de renommage, suppression, placeholder remplacé ou API ajoutée ; déclenche test de l'adaptateur.
- **Solveur** : changement de format de certificat, couverture Alethe, version ou licence transitive ; déclenche test de reconstruction sur obligations V réelles.
- **Documentation** : changement de statut Verso/Blueprint, de format ou de dépendance ; déclenche build et contrôle des liens.
- **Licence** : modification du fichier LICENSE, SPDX, manifestes ou dépendances transitives ; déclenche revue humaine obligatoire.
- **Couverture** : nouvelle fonctionnalité ou nouveau besoin K7PL ; rattachement obligatoire à un ID, une phase, un outil et un critère d'acceptation.

### 7.4 Architecture Deno proposée

La veille s'intègre au contrôleur CI existant en lecture seule :

1. un collecteur récupère les métadonnées GitHub et les pages officielles autorisées ;
2. un normaliseur convertit les réponses dans un schéma stable ;
3. un classifieur pur, sans réseau, classe les changements à partir de fixtures ;
4. un évaluateur de déclencheurs compare l'état observé au registre versionné ;
5. un générateur produit un rapport Markdown/JSON daté avec preuves et inconnues ;
6. un validateur contrôle les liens, SHA, licences et cohérence des décisions.

Les permissions réseau restent dans la frontière du collecteur ; le classifieur n'a aucune permission réseau. Les actions GitHub utilisent des SHA immuables. Aucune écriture API n'est autorisée. Le rapport est un artefact, pas une source de vérité modifiée à la main.

### 7.5 Fréquences et politique de décision

- hebdomadaire pendant une phase active : Veil, lean-smt, dépendances critiques ;
- mensuelle : Lean, Mathlib, CSLib, Verso et dépendances de fondation ;
- trimestrielle : projets gelés, références, outils non adoptés ;
- événementielle : avant toute montée de toolchain ou ouverture d'une phase dépendante.

La première itération doit être manuelle sur un cycle complet. L'automatisation ne démarre qu'après comparaison entre le rapport manuel et le classement calculé. Aucun seuil de popularité, de stars ou de nombre de commits ne déclenche une adoption.

### 7.6 Faux positifs et états inconnus

Le système doit explicitement traiter :
- tag stable confondu avec compatibilité réelle ;
- release candidate confondue avec release ;
- roadmap en avance sur le code ;
- issue fermée sans test de régression ;
- tag déplacé ou commit non signé ;
- licence du dépôt différente d'une dépendance ou d'un sous-répertoire ;
- documentation périmée ;
- source inaccessible ;
- build réussi seul sans test ni audit ;
- API compilable mais sémantiquement inadaptée.

L'état unknown bloque une adoption, mais ne bloque pas la compilation du reste du dépôt. Le fail-closed s'applique à la décision d'adoption et à la CI requise, pas à l'existence d'un signal faible.

## 8. Sources primaires et points de veille consultés

- Lean 4.36.0 — release notes : https://lean-lang.org/doc/reference/latest/releases/v4.36.0/
- Lean — Lake check et comparator : https://lean-lang.org/doc/reference/latest/Build-Tools-and-Distribution/Lake/
- Lean — axiomes et confiance du calcul natif : https://lean-lang.org/doc/reference/latest/Axioms/
- Lean — documentation de bv_decide : https://lean-lang.org/doc/api/tactics.html
- Lean 4.38.0-rc2 — retrait annoncé de lean4lean et nanoda du bundle paranoid : https://lean-lang.org/doc/reference/latest/releases/v4.38.0/
- Veil — dépôt et documentation : https://github.com/verse-lab/veil
- Veil — tag v4.36.0 : https://github.com/verse-lab/veil/tree/v4.36.0
- CSLib — dépôt : https://github.com/leanprover/cslib
- CSLib — tag v4.36.0 : https://github.com/leanprover/cslib/tree/v4.36.0
- PolyFun — dépôt : https://github.com/Verified-zkEVM/PolyFun
- Iris-Lean — dépôt : https://github.com/leanprover-community/iris-lean
- Mathlib — dépôt et releases : https://github.com/leanprover-community/mathlib4

**Règle de fraîcheur :** cette liste est un relevé au 26 décembre 2026, pas une garantie permanente. La veille doit enregistrer le SHA consulté, la date, la source et le résultat du test local avant toute adoption.

## 9. Décisions retenues et décisions non prises

Décisions retenues :
- Lean reste l'autorité de définition et de preuve.
- Mathlib et CSLib sont des socles, pas des substituts à la formalisation K7PL.
- Veil est un vérificateur de transitions spécialisé ; TLC demeure oracle jusqu'aux gates.
- PolyFun et Iris-Lean sont des pilotes conditionnels, non des dépendances structurantes immédiates.
- Les solveurs SMT ne sont fiables qu'au niveau explicitement vérifié par reconstruction.
- Grades, sessions, handlers comptés, mémoire faible, hygiène graduée et logique μ complète sont des développements propres.
- Compilation, LSP autonome, playground, Strata, extraction Rust et nouvelles plateformes restent hors périmètre sans déclencheur explicite.
- La veille est d'abord manuelle, puis automatisée en lecture seule et sans alertes poussées.

Décisions non prises :
- résolution normative de ERR-TOP-001 ;
- rapprochement des 103 identifiants avec les 105 composants annoncés ;
- adoption finale de PolyFun, Iris-Lean, lean-smt, crush ou Specimen ;
- retrait de TLC ;
- choix d'une formalisation complète des données coinductives et des inductifs non uniformes ;
- choix final de la logique μ et des modèles mémoire faibles.

Aucune de ces inconnues ne doit être masquée par un statut « couvert » ou par un build vert.
