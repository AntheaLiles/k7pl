<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Lean 4 opportunities by line of need, and ecosystem watch, 26 December 2026 (record)

This file keeps, as received, « Opportunités Lean 4 par ligne de besoin, compatibilité PR #350 et veille
écosystème », dated 26 December 2026, which the author shared on 31 December 2026. It complements
[the matrix](systems-matrix-2026-12-26.md). `wiki/lean4-coverage-and-watch.md` says it consolidates this
study, without recording which version; the version received has SHA-256
`50fb07d395479b899a6e851834cfcc9fea7e85bae4f3ff84d5b1ef3743383298`.

The text is kept in French, its original language, and is not edited. It is not normative and records no decision. It was prepared for the author by a third-party assistant, as the author reports; its author is not recorded here.

Several of its facts about the toolchain are superseded at #350's head: the Veil tag, the lean-smt fork,
Loom and lean-auto as dependencies, Qq through Mathlib, the full CI run. [The study](README.md#stale-or-contradicted-points)
lists them.

---

# Opportunités Lean 4 par ligne de besoin, compatibilité PR #350 et veille écosystème

Date : 26 décembre 2026. Complément à la matrice des systèmes : pour chaque ligne de besoin de K7PL, l'opportunité en Lean 4 et son écosystème natif, compatible avec le plan de migration PR #350, puis la veille, roadmaps et conception d'un système automatisé de surveillance. Matière : quatre rapports vérifiés sur sources primaires le 26 décembre 2026, noyau et bibliothèques officielles au pin 4.36.0, écosystème communautaire 33 projets, contraintes du plan lues sur la branche en version courante, veille roadmaps. Aucun build d'essai exécuté : chaque adoption reste conditionnée à un build réel sur l'épinglage.

## Cadre de compatibilité PR #350

État de branche au 26 décembre : P0 à P2 clos, P3 et P4 entamés, tranche lecteur en couches et fragment pur livrés, audit grammatical 50 productions concrètes, 49 constructeurs chapitre 3 plus fix v chapitre 2, cardinalité production vers AST encore ouverte en P3, aucun run CI complet validant à date du checkpoint, P5 à P10 ouverts. Contraintes auxquelles chaque opportunité se conforme : toolchain Lean 4.36.0 seule supportée, trois workspaces montés ensemble, Mathlib, CSLib, Verso aux tags v4.36.0, verso-blueprint épinglé au commit 17844f7c, Veil par tag ou SHA, jamais de branche mouvante, build réel 4.36.0 exigé ; responsabilités canoniques, Verso documentation, lexicon lecteur, Lean syntaxe, typage, sémantique, CSLib socle LTS et automates, Veil transitions, ni K général ni bisimulation par défaut ni checker supplémentaire par défaut ; quatre niveaux de confiance, axiomes limités à propext, Classical.choice, Quot.sound, ni native_decide ni debug.skipKernelTC, cache séparé par confiance, lake check bac à sable jamais désactivé pour les workspaces secondaires, lake comparator différé ; licences CeCILL-2.1, CeCILL-C, CC-BY-4.0, CC0-1.0, tiers sous licence amont réelle jamais relicencié, licence non clarifiée ou copyleft réseau écartée comme dépendance ; CI fail-closed, gate agrégé bloquant, OSV redéfini sur non-Lean ; oracles K, TLC, lecteurs anciens jusqu'à parité mesurée, retraite sur critères jamais sur calendrier ; une phase active, réduction avant élargissement ; hors-périmètre compilateur, LSP autonome, playground, Strata, Dafny, extraction Rust, à déclencheurs datés.

Modèle d'accueil d'une opportunité, extrait du plan et généralisé : pilotes représentatifs, critères écrits avant l'essai, effort mesuré, repli nommé, couche d'adaptation à interface minimale, épinglage SHA ou tag, audit d'axiomes, veil.smt.trust false, égalité des nombres d'états avec TLC pour les transitions. Point de structure : V contraintes, D déductif et C compilation n'ont aucune phase dédiée ni gate propre dans le plan ; leurs opportunités entrent en essai borné rattaché à une phase active, jamais en phase nouvelle.

Corrections qui changent des décisions du plan, établies au pin. Un : depuis 4.29.0 chaque native_decide, decide +native, bv_decide crée son propre axiome, Lean.ofReduceBool n'est plus la forme ; l'audit d'axiomes exact-set est à réécrire en liste blanche. Deux : lake check --paranoid groupe six vérificateurs en 4.36, noyau Lean, leanchecker-paranoid, lean4lean, nanoda, con-leche, con-ron, sandbox Linux seulement ; retrait de nanoda et lean4lean du bundle dès 4.38.0-rc1, sortie à nommer dès l'adoption. Trois : fibrations Mathlib présentes, 8 fichiers 2024-2025, et quantales Mathlib présentes depuis 2024 avec résiduations, partiels renforcés pour F1, G4, E3. Quatre : pièges morts au tag, flottants Mathlib dépréciés sans remplacement, polyrith mort, serveur Sage éteint, linter Batteries unusedHavesSuffices en faux vert confirmé, ORGANISATION.md CSLib périmé annonçant Hoare, LTL, π, Boole sans code, BTL CSLib pas branching-time. Cinq : Veil a un tag v4.36.0 du 11 décembre 2026 en plus de main alignée ; sept issues de soundness du frontend revérifiées ouvertes, verdicts non certifiés falsifiables, certification échouant sans faux théorème. Six : crush exactement en 4.36.0 mais confiance solveur par défaut via axiome dédié vérifié dans le code, reconstruction forcée obligatoire ; fork lean-smt de la chaîne Veil en retard en 4.35.0, point explicite à trancher.

## Opportunités par ligne de besoin

### F. Fondements

Natif : socle catégorique Mathlib, SMCC, adjonctions, Yoneda, profoncteurs, fibrations, copy-discard, Dialectica ; ordre et points fixes, Knaster-Tarski, semi-anneaux ordonnés, quantales ; arithmétique et probabilité, rationnels positifs, PMF, Giry. Écosystème : PolyFun pour M-types et coalgèbres, tag v4.36.0, sous essai ; Iris-Lean sous essai tag v4.36.0 ; Lambdapi en cadre d'encodage comparatif, seule licence CeCILL-2.1 du lot, export Lean 4.0.0 jeune au niveau parseur, écarté en assurance ; Lean4Lean en métathéorie ; cslib-frontier écarté en dépendance, HEAD en 4.38.0-rc2 sans tag 4.36.0 final, à miner après audit module par module. Limites : coinduction propositionnelle seulement en natif, copatrons et données coinductives ouverts, décision inductifs non uniformes et coinduction à trancher en début de P4. Phase : P4 sémantique. Gate : build épinglé, audit d'axiomes liste blanche, couche d'adaptation CSLib et Mathlib à repli interne.

### G. Grades, coeffects, modes

Aucune opportunité Lean directe, confirmé par les deux fouilles : ni natif, ni écosystème. Appuis indirects : classes ordonnées et semi-anneaux Mathlib pour les lois algébriques, quantales pour E3 voisin, PolyFun et Iris-Lean comme patrons de propriété, crush et grind pour obligations arithmétiques encodées, ensemble grind grades sur modèle GrindAttrs. Loi distributive G5, composition contextuelle sans lois G3, zone comme mode G4 : développement propre, étalons Granule et modes OCaml hors Lean. Phase : P4, essai borné pour les fermeurs seulement. Gate : obligations de grades déchargées sans axiome hors liste blanche. Veille : annotations d'unicité du compilateur dans la roadmap FRO, signal indirect.

### E. Effets algébriques et handlers

Candidat principal PolyFun, adopter sous essai au tag v4.36.0 commit 528b3b1f, HEAD 4.37.0 écarté, repli monade libre CSLib FreeM ; essai PolyFun épinglé déjà prévu au plan sur effet réel. VCVio en principe et techniques de rejeu, dépendance écartée malgré tag v4.36.0. HITrees, Loom, Velvet en patrons, dépendances écartées, toolchains gelées 4.22 à 4.35. Quantales Mathlib pour E3, itération à raccorder à Kleene. Risque handlers composés avec ressources graduées traité par aucun projet : discipline de grade de continuation à énoncer et prouver chez toi. Phase : P4. Gate : effet réel L2 porté, factorisation des effets à portée mesurée, repli FreeM tenu prêt.

### S. Sessions

Aucune opportunité Lean directe. Natif : implication linéaire encodable, CLL CSLib avec élimination des coupures comme appui logique. Voie externe déjà nommée : mpstk et mCRL2 pour vérification de contexte, partage et multipartite. Développement propre par implication linéaire, préservation et absence de blocage à démontrer. Phase : P4 pour l'encodage, P5 et P6 pour les profils réseau. Gate : profil TLA01 rejoué en Veil sous oracle TLC, contexte vérifié en externe. Veille : π éventuel CSLib, déclencheur mécanique par diff d'imports à tag stable, jamais déclaratif.

### P. Processus, acteurs, jonctions

Veil adopter sous essai, tag v4.36.0 du 11 décembre 2026, Apache-2.0, sous oracle TLC obligatoire, veil.smt.trust false, print axioms systématique ; expérience Veil sur quatre pilotes représentatifs, ordonnancement équitable, convergence de réplicas, durée de vie et révocation de capacités, pipeline réactif, critères écrits avant, en entrée de P5. Lace comme composante de Veil, bug de soundness sur son chemin, égalité d'états TLC comme garde. Leslie en principe de raffinement avec stuttering, dépendance écartée, toolchain 4.27.0 et sorry résiduels. CSLib LTS, bisimilarité forte et faible avec up-to, simulation, traces, HML et Hennessy-Milner, CCS voisin, FLP, comme socle d'énoncés. Phase : P5 portage, P6 raffinement. Gate : égalité des nombres d'états par famille, asymétries stuttering et mises à jour simultanées normalisées dès les pilotes.

### T. Temporel, équité, vivacité, μ

Lasso adopter sous essai via Veil, SHA épinglé en 4.36.0, aucun tag, complétude finie seulement. Lentil en principe, HEAD 4.37.0 écarté. Prédicats coinductifs natifs pour énoncer bisimulation et modalités □ et ◇ sans les confondre avec νF données. Alternance μ avec données absente de Lean : mCRL2 oracle externe, logique de propriétés à définir chez toi, raccord permanence et éventualité à ν et μ modaux dans le lot d'ancrage. BTL CSLib pas branching-time, T2 reste entier. Phase : P5 et P6. Gate : équité faible et forte définies sur les transitions, profils d'équité rejoués Veil et TLC à égalité d'états.

### M. Mémoire, arènes, capacités

Iris-Lean adopter sous essai au tag v4.36.0, essai centré cohabitation d'import Mathlib, issue de notation connue ; séparation concurrente dans l'assistant d'autorité. Aeneas et Charon en principe de fonctionnalisation de l'ownership, dépendance écartée, backend déjà en 4.38.0-rc2. Natif : LCNF backend C efficace non vérifié, comptage de références imposé, annotation d'emprunt d'ABI sans effet logique, tension Perceus contre sans RC non résolue par l'écosystème. Mémoire faible et sans RC : rien de natif, développement propre, profils capacités en Veil pilote TLA07. Phase : P5 pilote capacités, P4 pour l'encodage. Gate : import Iris-Lean cohabitant, audit d'axiomes, profil révocation à égalité d'états.

### V. Contraintes et solveur

lean-smt adopter sous essai à SHA 4.36 figé, déjà dans la chaîne Veil, rejeu cvc5 vérifié par le noyau, théories étroites, bêta ; fork en retard 4.35.0 à trancher explicitement. crush adopter sous conditions strictes, HEAD exactement 4.36.0 par SHA sans tag, MIT, reconstruction forcée et audit d'axiomes étendu à son axiome de confiance. duper et LeanHammer tags v4.36.0 propres, preuve noyau. lean-auto en infrastructure, mode natif seulement, modes SMT et TPTP sans reconstruction écartés. Natif : omega, grind, cbv, bv_decide sous liste blanche, fragment SMT interne seulement, théories générales dehors ; contrats et vcgen expérimentaux en 4.36 et encore en 4.37, pilote épinglé seulement ; Float.Model IEEE sans charge utile NaN, roues arithmétiques V4 non bouchées. Retour certifié V5 : cvc5 certificats fins en externe, reconstruction Alethe en Lean en signal confirmé trois voies, lean-smt, crush reconstruct, contrôleur Logos aux notes cvc5, couverture partielle déclarée. Phase : essai borné rattaché P4 et P5, aucune phase dédiée. Gate : certificat vérifié par le noyau sur obligations V réelles, jamais confiance solveur par défaut.

### D. Moteur déductif

Ligne la mieux bouchée en natif pour le point fixe borné : ordre, Knaster-Tarski, semi-anneaux ordonnés, quantales Mathlib. duper et LeanHammer en décharge, lean-auto en infrastructure, Lambdapi en comparatif, Strata en principe. Moteur Datalog stratifié avec provenance absent de l'écosystème : développement propre, profils TLA13 en Veil. Phase : essai borné P4 et P5. Gate : terminaison par borne énoncée, provenance raccordée aux grades ou écart nommé.

### O. Sémantique opérationnelle et fidélité

PolyFun candidat principal pour sémantique et coalgèbres. CSLib LTS et bisimilarité comme socle d'équivalences énoncées, simulation avant à définir pour la source, critères de Gorla hors Lean. Strata et Strata-DDM en lecture de contrôle d'originalité du frontend, dépendance écartée, zéro release, hors-périmètre du plan à déclencheur. Langlib à miner pour PDA et CFG si besoin daté, licences mixtes par fichier. L* vérifié en principe de harnais différentiel, artefact non établi. k-rust, k2lean, kcore écartés en l'état, licence et toolchain racine absentes, deux bloquants. Cedar en patron, modèle prouvé plus différentiel massif, exactement 4.36.0 à HEAD. Phase : P3 frontend, P4 sémantique. Gate : cardinalité production vers AST fermée en P3, simulation énoncée avec bornes, différentiel contre oracle.

### C. Compilation

Aucun backend adoptable en 4.36.0, compilation hors-périmètre du plan à déclencheurs. Natif : LCNF backend C efficace non vérifié, annotations d'emprunt déclarables, cbv pour évaluation vérifiée par le noyau. VeIR en principe d'IR vérifiable par morceaux, vérification partielle, toolchain 4.38.0-rc2. lean-mlir dépendance écartée, sommeil, emprunter schéma peephole et garde print axioms. CompCert4Lean écarté, licence INRIA non commerciale incompatible CeCILL. Kraken en horizon. Phase : aucune, essai borné seulement si déclencheur daté atteint. Gate : déclencheur du plan, pas opportunité seule.

### X. Macros et hygiène

Natif : hygiène hôte et élaboration bouchées comme infrastructure, macros hygiéniques Lean, syntaxe extensible, LSP. Qq adopter sous essai au tag v4.36.0 si génération de termes réelle, sinon dépendance inutile. Hygiène graduée X3 et resucrage X5 : développement propre, aucun précédent écosystème. Flame écarté, mort depuis 2023. Lecteur et LSP autonome X7 : rien de natif clé en main, Lean Beam bêta depuis 4.36 en veille. Phase : P3 frontend. Gate : fixtures parser AST, spans, diagnostics exacts, régime d'effets d'expansion tranché.

### Doc. Documentation qualifiée

Verso autorité, verso-blueprint épinglé par commit sous politique state et evidence propre, complétude jamais lue comme maturité ; durcissement Verso et Blueprints promis par la roadmap FRO, Verso 4.38 en développement avec ruptures de genre, veille avant montée. Tables normatives générées depuis source unique en étape intermédiaire, principe Strata-DDM transposable en Lean. Aucune opportunité directe dans le lot écosystème. Phase : P8 et P9 documentation et licences. Gate : énoncés couplés au noyau ou statut explicite, bibliographie régénérée et vérifiée.

### Tests

Plausible natif pour Test1, générateurs contraints manuels. Specimen adopter sous essai par SHA en 4.36.0, génération de programmes bien formés depuis relations inductives, pas une preuve, fermeture et issues à mesurer. LSpec pilote borné, MIT, zéro dépendance, à porter depuis 4.34.1. Cedar patron différentiel, L* principe. Différentiel TLC et contre-exemples négatifs tenus par le plan, gate de non-vacuité. Phase : P5 à P7. Gate : génération mesurée sur grammaire réelle, 22 négatifs rejoués, non-vacuité démontrée.

### CI. Assurance et traçabilité

Seule ligne entière fermée par le natif : lake check --paranoid et liste blanche d'axiomes dès la PR, CI2 fermée, sortie nanoda nommée pour 4.38. Modules Lean, lake shake --add-downstream en 4.36, lint intégré, --wfail, linter.mathlibStandardSet en forme weak, lean-action en étapes explicites SHA épinglé et statuts assertés, jamais auto-config seule, mk_all, axiom-audit et lake-check opt-in faux par défaut. Lean4Lean adopter sous essai d'abord par lake check --paranoid, HEAD aligné 4.36.0, ni noyau vérifié ni indépendant au sens fort. Audit étendu à sorryAx et à l'axiome crush, réglages de confiance forcés en fichier unique. lean-lsp-mcp outil local hors assurance. SBOM et REUSE transitif CI3 : rien de natif, OSV sans écosystème Lean, périmètre non-Lean. Phase : P7 CI, paranoid dès maintenant. Gate : CI fail-closed, gate agrégé bloquant, cache séparé par confiance, binaires natifs épinglés par version et empreinte.

## Veille : roadmaps et déclencheurs

Fait structurant au 26 décembre 2026 : le décalage, pas une fonctionnalité. K7PL épingle 4.36.0 du 16 novembre 2026, stable 4.37.1, 4.38.0-rc2 le 19 décembre, nightly déjà 4.39.0 ; cadence mensuelle observée de juillet à décembre 2026, tout épinglage est périssable en un trimestre. La veille sert donc d'abord à décider les montées de toolchain, ensuite à ouvrir des opportunités.

Lean cœur : roadmap FRO septembre 2026 à février 2027 promet vérification intrinsèque complétée, durcissement Verso et Blueprints, rejeu externe routinier, annotations d'unicité du compilateur ; aucune promesse grades, sessions, μ, compilation vérifiée. Retrait lean4lean et nanoda du bundle dès 4.38.0-rc1, entrée nanoda sur 4.38 et au-delà en faux vert silencieux. Contrats et vcgen toujours expérimentaux en 4.37.0. Lean Beam bêta depuis 4.36. Déclencheurs : tag v4.38.0 final aligné Mathlib, CSLib, Verso ; sortie d'expérimental vcgen et contrats ; retour lean4lean et nanoda ou remplacement nommé.

Mathlib : roadmap Initiative octobre 2026 à mars 2027, migration des docstrings vers Verso, cache olean ; tags v4.37.1 et v4.38.0-rc2. CSLib : écart annonces et code comme fait principal, Hoare, LTL, π, Boole absents du code au tag v4.36.0 inventorié, ORGANISATION.md périmé ; déclencheur mécanique par diff d'imports à tag stable, jamais déclaratif. Verso 4.38 en développement avec ruptures de genre ; verso-blueprint sans tag, branches par version, épinglage commit. Veil, Lace, Lasso : release v4.36.0 du 11 décembre 2026, bugs de soundness ouverts, raffinement sans engagement daté, papiers Lace OOPSLA 2027 et Lasso TACAS 2027 acceptés ; déclencheur de relâchement TLC : fermeture des issues avec tests de régression, jamais calendrier.

Projets : tags propres 4.36.0 pour PolyFun, VCVio, Iris-Lean, duper, Qq ; HEAD aligné sans tag pour crush, Specimen, Lean4Lean ; en retard ou gelés Strata et Velvet 4.35.0, Loom 4.24.0, HITrees 4.22.0-rc2 ; backend Aeneas passé 4.38.0-rc2 entre le 24 et le 26 décembre, roadmap séparation unsafe et concurrence sans date ; Lambdapi export Lean nouveau en 4.0.0, stdlib exigeant un commit post-release ; k-rust bloqué licence et toolchain. Signal cvc5 et Alethe reconstruit en Lean confirmé trois voies, couverture partielle déclarée ; déclencheur : certificat vérifié par le noyau sur obligations V réelles de K7PL. Aucun projet ne couvre G ni S : veille sur signaux indirects, annotations d'unicité, π CSLib éventuel.

## Système automatisé de surveillance, conception sans activation

Sources machine-lisibles par projet : API GitHub releases, tags, commits du fichier lean-toolchain, issues numérotées suivies, fichiers de version et LICENSE lus à SHA épinglé, diff d'imports CSLib entre tags, Reservoir en source secondaire ; Zulip et blogs en signal faible, jamais déclencheurs. Registre de veille versionné dans le dépôt, schéma validé en CI, déclencheurs écrits en prédicats d'objets vérifiables, rapport comme vue générée jamais éditée à la main. Fréquences : hebdomadaire Veil et lean-smt pendant PR #350, mensuelle socle alignée sur la cadence Lean, trimestrielle projets lents ou gelés, événementielle avant montée de toolchain ou ouverture de phase. Classification double axe : ligne de besoin F à CI, et impact, toolchain, dépendance épinglée, opportunité, risque soundness, licence, bruit.

Critères d'essai épinglé en sept étapes, modèle d'accueil PR #350 : déclencheur sur objets vérifiables ; toolchain et licence lues au SHA ; phase active compatible, essai borné si V, D ou C ; critères écrits avant ; build réel, audit d'axiomes liste blanche, veil.smt.trust false, égalité d'états TLC selon la ligne ; effort mesuré ; réduction ou repli si gate échoué, jamais élargissement silencieux. Rapport périodique à la demande, aucune alerte poussée, aucune issue ni PR automatique, conformément à ton refus des alertes non sollicitées. Intégration Deno dans le contrôleur CI existant : module à classification pure testée sur fixtures, frontière réseau validée par schéma, permissions minimales en lecture seule, surfaces déclarées au registre de composants, jamais statut requis CI OK sans décision explicite. Limites et faux positifs nommés : RC prise pour stable, roadmap en avance sur le code, issue fermée sans régression, tag déplacé, licence des métadonnées contre fichier, source injoignable égale état inconnu fail-closed, jamais vert par absence.

Première étape proposable si tu la décides : registre initial reprenant cette watchlist, relevé manuel à l'ouverture de la phase suivante, automatisation ensuite seulement, après un cycle manuel qui prouve la classification. Aucune activation dans ce document.

## Synthèse

Par rendement compatible PR #350 : brancher lake check --paranoid et liste blanche d'axiomes dès la PR, seule ligne entière fermée ; modules, shake, lint, --wfail, lean-action explicite ; CSLib tag v4.36.0 autorité LTS et automates en sachant μ, LTL, π absents, mCRL2 et Veil gardent leurs rôles ; PolyFun essai E et O à repli FreeM ; Iris-Lean essai M ; lean-smt et crush reconstruit essai V sous audit étendu ; Specimen essai Tests ; Qq si génération réelle ; verso-blueprint Doc sous politique propre. Développement propre confirmé sans opportunité Lean : G grades et modes, S sessions, handlers comptés, logique μ outillée, mémoire faible et sans RC, hygiène graduée, compilation vérifiée. Veille comme discipline de montée de toolchain trimestrielle, déclencheurs sur objets, rapport à la demande. Chaque adoption reste conditionnée à build réel épinglé, audit d'axiomes et gate de phase ; aucune ne dispense de l'oracle TLC.
