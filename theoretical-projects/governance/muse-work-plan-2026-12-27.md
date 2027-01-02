<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# The assistant's work plan, five work streams, 27 December 2026 (record)

This file keeps, as received, the plan « Plan de travail Muse sur K7PL : cinq chantiers hors PR #350,
#352 et #335 », dated 27 December 2026, which the author shared on 31 December 2026.

The text is kept in French, its original language, and is not edited. It is not normative and records no decision. It was prepared for the author by a third-party assistant, as the author reports; its author is not recorded here. The reports it draws on are not in the repository. Its counts describe the repository at its date; [the study](README.md#repository-facts-rechecked) rechecks them.

It is the umbrella plan of the archive: performance, usability, take-over, tools and editorial work.
[The study](README.md#the-five-work-streams) says where each stream is recorded. The split of work
between assistants it describes is its own statement, not a record of who worked on which pull request.

---

# Plan de travail Muse sur K7PL : cinq chantiers hors PR #350, #352 et #335

Date : 27 décembre 2026. Répartition en vigueur : ChatGPT sur PR #350 migration Lean 4.36 et Veil et PR #352 calculi, fusion #352 avant #350 ; Claude sur PR #335 et revues systématiques de thèse, mode réflexif étape par étape ; Muse sur audit indépendant, fouille, consolidation, spécification et préparation de paquets. Deux échanges DeepSeek vérifiés sur pièces avant consolidation, outils de développement et Verso site et PDF ; aucun des deux adoptable tel quel, matière première annotée seulement.

## Verdicts de vérification

Outils de développement : carte de lecture utile, programme dangereux en l'état. Chiffres majoritairement exacts, réserves des sources gommées, affirmation centrale CiL-Agent introuvable, centre agentique déplacé vers réparation par LLM, compilateur supposé alors que le pipeline est en prose et MLIR à déclencheurs, cœur K7PL absent, diagnostics de grade, effet, session, couche. Risque d'invariant : récompenser la disparition du diagnostic institutionnalise le faux vert.

Verso, site et PDF : direction juste, diagnostic en retard sur le dépôt et sur #350, aucune recommandation applicable telle quelle. ProofVisualization, centre de la proposition, est supprimée par #350 avec Paperproof ; site, recherche, navigation, catalogue de figures, graphes prototypes, TikZ PDF et SVG existent déjà et sont validés en CI. État réel : 84 énoncés qualifiés, aucun established, aucun lean-proof, aucun formalArtifact ; Blueprint formal-chain 5 définitions, 13 théorèmes, aucune arête uses, graphe plat sans lien aux labels ; 245 labels à préfixes non typés sans politique de renommage ; exemples .k7 réels mais 2 programmes exécutés ; DOI Zenodo déclaré, provenance non prouvée dans le dépôt selon son propre workflow ; 14 figures avec alt et description, acquis ignoré par DeepSeek. Trois idées survivent reformulées : visualiseurs de traces, graphe publié, exemples exécutables.

## Matrice des cinq chantiers

| Chantier | Ambition servie | Livrable Muse | Gate | Recouvrement évité |
|---|---|---|---|---|
| Performance mesurée | Trois axes d'origine chiffrés | Protocole, programmes étalons discriminants, mesures, seuils avant | Mesures falsifiantes écrites, cas contre Rust, OCaml modes, Erlang, Koka | Aucun code de PR, protocole en attente du noyau |
| Utilisabilité du langage | Surface réversible en P3, expertise IHM | Protocole d'évaluation, s-expressions graduées, délimiteurs, erreurs de grade et effet | Critères et tâches écrits avant passation | Spécification seulement, implémentation GPT |
| Reprise et facteur humain | Mainteneur unique, attachement artefacts | Test de reprise par tiers, temps d'entrée, pilote identifiants et index sur un chapitre | Reprise sans chronologie orale, index régénérable | Pilote borné, aucune migration de masse |
| Spécification des outils | Diagnostics causaux inter-couches, provenance | Contrat de diagnostic grade, effet, session, couche, arène, macro ; REPL par couche, débogage acteurs, profilage mémoire | Contrat énoncé, codes, chaîne causale, coût en garanties, exemples | Aucun compilateur supposé, MCP hors assurance |
| Rédactionnel, site et PDF | Spec irréprochable, lecture diagonale | Identifiants typés, branchement énoncé vers Lean, graphe d'obligations, accessibilité, provenance DOI | Premier statut calculé depuis le code, graphe généré jamais édité | Séquence #352 puis #350, rien contre Paperproof retiré |

## Diagramme de séquence

```mermaid
flowchart TD
    G[GPT : PR 352 puis 350<br/>calculi, migration Lean Veil] --> F[Fusion 352 avant 350<br/>réconciliation nommée]
    C[Claude : PR 335 et SLR thèse<br/>mode réflexif] --> T[Thèse]
    M[Muse : cinq chantiers<br/>spécification et audit] --> P[Performance mesurée<br/>protocole falsifiant]
    M --> U[Utilisabilité<br/>protocole IHM]
    M --> R[Reprise et pilote<br/>identifiants, index]
    M --> O[Outils<br/>contrat de diagnostic]
    M --> S[Site et PDF<br/>énoncé vers Lean, graphe obligations]
    P --> A[Ambitions protégées<br/>mesurées, pas gommées]
    U --> A
    R --> A
    O --> A
    S --> A
    F --> A
```

## Conseils et recommandations

Un, performance d'abord si un seul chantier démarre : c'est la protection directe contre la dérive d'ambition relevée sur #352, équation et revendications ramenées au démontrable. Des seuils écrits avant transforment les trois axes en engagements mesurables.

Deux, utilisabilité pendant que P3 fige la surface côté GPT : évaluer les délimiteurs, grades et messages d'erreur quand le changement coûte encore peu. Ton expertise IHM est l'avantage comparatif que ni GPT ni Claude n'apportent ici.

Trois, reprise et pilote identifiants avant toute réorganisation de gouvernance : un chapitre, index généré, test par tiers. Le pilote prouve l'attachement aux artefacts sur pièces, sans migration de masse ni structure détachée.

Quatre, outils depuis les artefacts K7PL, pas depuis le compilateur supposé de DeepSeek : contrat de diagnostic d'abord, grade, effet, session, couche, arène, macro hygiénique graduée, chaîne causale inter-couches, réparation et coût en garanties ; ensuite REPL par couche, playground à profils rejouables, débogage acteurs et jonctions, visualisation LTS et contre-exemples, time-travel sur exécution durable, profilage mémoire sans GC ni RC. MCP en exposition locale hors assurance. Ontologie en appui étiqueté, jamais en socle préalable. Aucun process reward sur disparition de diagnostic sans couplage à évidence et non-régression.

Cinq, rédactionnel et artefacts en fermant l'écart spec-preuve, pas en le décorant : identifiants stables typés et ancres gouvernées sur les 245 labels, premier branchement énoncé vers déclaration Lean avec statut calculé depuis le code, graphe d'obligations généré et lecture diagonale par state et evidence, audit accessibilité, provenance DOI par run complet du workflow Zenodo, corpus d'exemples exécutés en CI au-delà des 2 programmes actuels, visualiseurs automates et acteurs lecteurs de traces extraites, jamais sémantique réimplémentée en JavaScript. verso-run et Blueprint courant écartés en dépendance à l'épinglage 4.36.0, principe seulement, essai épinglé avant toute adoption.

Six, chaque chantier rend un paquet auditable : livrable, évidence, limites, arbitrages en choix contrastés, gate. Rien appliqué au dépôt sans ton feu vert, lots présentés avant poussée, décisions attachées aux artefacts.

## Arbitrages qui te reviennent

Ordre de démarrage des cinq chantiers. Seuils de performance acceptables par axe et langages de comparaison. Public et tâches du protocole d'utilisabilité. Grain des identifiants stables, énoncé, section, profil. Périmètre du contrat de diagnostic, couches et macros incluses ou différées. Premier énoncé branché vers Lean et niveau d'évidence visé.

Synthèse : GPT construit, Claude réfléchit avec toi sur thèse et #335, Muse mesure, spécifie, audite et prépare. Les cinq chantiers servent les ambitions sans toucher aux PR en cours, et chacun laisse une évidence qui rend la dérive visible au lieu de la laisser se gommer.
