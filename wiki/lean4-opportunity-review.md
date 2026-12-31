<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Revue critique des études d’opportunité Lean 4

**Date de la revue :** 2026-12-25  
**Dépôt :** AntheaLiles/k7pl  
**Programme :** PR #350 — migration Lean 4.36 / écosystème Lean  
**État :** décision d’architecture et recommandations de programme ; P3/P4 restent ouverts.

## 1. Objet, méthode et règle de décision

Cette revue confronte quatre contributions générées par des agents (Gemini, Kimi, DeepSeek et Muse) à l’état observable du dépôt, de la PR #350, de la CI et des révisions amont effectivement consultées. Elle ne traite pas la convergence entre agents comme une preuve : une affirmation est retenue seulement si elle est corroborée par le code, la documentation versionnée, un résultat CI ou une source amont identifiable.

La destination stratégique est fixée : **K7PL doit migrer complètement vers Lean 4 et son écosystème.** K/KLean et TLC sont des références temporaires de comparaison et de migration ; ils ne constituent pas une architecture cible permanente. Cette décision n’implique pas que toute fonctionnalité soit exécutée dans le noyau Lean : le noyau Lean, les solveurs SMT, Veil, les bibliothèques Lean et les outils d’exécution peuvent garder des rôles distincts, à condition que leurs interfaces, versions et frontières de confiance soient explicités et que les garanties revendiquées soient justifiées.

Il faut distinguer :
- **fait observé** : directement confirmé dans un fichier, un tag, un dépôt amont ou un résultat CI ;
- **affirmation d’un auteur d’outil** : donnée publiée par le projet qui développe l’outil, à prendre comme information utile mais non comme validation indépendante ;
- **hypothèse de conception** : proposition qui doit être testée sur les modèles et les sémantiques de K7PL ;
- **décision de programme** : contrainte retenue pour organiser la migration.

### 1.1 Corpus audité

| Source | Contribution | Limite de provenance |
|---|---|---|
| Gemini — Refonte K7PL en Lean 4 | Cartographie CI, Lean, Veil, K/TLA, outillage d’édition et tranches verticales. | Le document ne fournit pas de métadonnées suffisantes pour identifier précisément le modèle et la révision de génération. |
| Kimi — kimi_review.pdf | Critique autonome de Gemini, revue des contradictions, proposition de jalons et de critères de décision. | Le prompt initial est inclus ; la version exacte du modèle n’est pas identifiée. L’extraction textuelle est dégradée par endroits, mais les pages PDF ont été contrôlées visuellement. |
| DeepSeek — deepseek_review.md | Critique centrée sur Core IR, typechecker, sémantique, frontières Veil/K, CI et gouvernance. | Pas de métadonnées de modèle, de date de génération ou de bibliographie indépendante dans le fichier. |
| Muse — Plan d’ensemble consolidé K7PL-MUSE.md | Synthèse architecturale et feuille de route P3–P10, avec dépendances, risques et gates. | Pas de citations ni de bibliographie permettant d’auditer directement ses affirmations factuelles. |

Empreintes SHA-256 des fichiers reçus :

- Gemini, Refonte K7PL En Lean 4.PDF : 9d3460d44e328f697276a6da9db9b80904ece34269e49fbe7a8adc9611cbc732
- Kimi, kimi_review.pdf : a824f41fd27cd28d3e936a685ab0957f5d7f666dec71e43e103c911accb3e2d9
- DeepSeek, deepseek_review.md : ebaeb3067ef68a175e0a65bf0d75dc2a79bd228f7165fff3747d051f6f0b1975
- Muse, Plan d'ensemble consolidé K7PL-MUSE.md : c02e9b4ce40adc8517e5c590d0d41c1e87c4881f4b239a56184c24cf16d200bb

Les fichiers transmis constituent le corpus primaire de cette revue. Les vérifications amont ci-dessous sont distinguées de leurs conclusions.

## 2. Conclusion exécutive

Les quatre contributions convergent sur une séparation utile des responsabilités : Lean définit les objets et les preuves de K7PL ; un outil de vérification de transitions peut traiter les modèles finis, protocoles et propriétés temporelles ; Verso porte la spécification normative ; les tests différentiels et génératifs servent à réfuter des erreurs, non à remplacer des preuves.

La convergence ne justifie toutefois pas l’expression « migrer K vers Veil ». La formulation correcte est : **migrer les responsabilités K7PL actuellement assurées par K vers des définitions et outils Lean**, puis retirer les chemins K/KLean actifs lorsque les gates de correspondance sont satisfaits. Veil est un candidat de l’écosystème Lean pour les responsabilités de vérification de transitions ; il ne remplace ni le parseur K7PL, ni son AST, ni l’élaboration, ni l’exécution du langage.

Les décisions structurantes sont donc :

1. La migration complète vers l’écosystème Lean est la cible non négociable.
2. Lean porte la définition canonique du langage : syntaxe abstraite, types, grades, effets, sémantique opérationnelle et relation de transition.
3. Le frontend de surface, l’exécution de référence, la vérification des systèmes de transitions et la publication documentaire sont des composants distincts, mais reliés à cette définition canonique.
4. Veil est adopté sur les responsabilités où ses capacités sont démontrées. S’il échoue aux pilotes ou ne peut pas préserver les sémantiques requises, le repli est un autre composant de l’écosystème Lean ou une solution Lean spécifique — **pas le maintien de TLC comme cible finale**.
5. Le Core IR réduit est un vertical slice initial, pas le périmètre final. La complétude finale porte sur toute la grammaire normative et les comportements K7PL maintenus.
6. K/KLean/TLC ne sont retirés qu’après tests différentiels, correspondance sémantique et assurance reproductible ; ils ne demeurent pas des moteurs maintenus après cutover.

## 3. Analyse par contribution

### 3.1 Gemini

**Apports retenus.** Le rapport distingue correctement les capacités de Veil des responsabilités d’un framework de langage. Il identifie le besoin de tranches verticales, la nécessité d’un interpréteur de référence, la prudence à avoir avec les benchmarks publiés par les auteurs de Veil, et la progression DSL Lean embarqué puis éventuellement frontend autonome. Il rappelle également que la preuve sur un IR ne démontre pas à elle seule la préservation du binaire produit par une chaîne C/LLVM/éditeur de liens.

**Réserves.** Le rapport est d’abord une cartographie d’outils, pas un plan de migration appuyé sur un inventaire exhaustif et des critères de sortie par fonctionnalité K7PL. Il utilise des affirmations sur les réglages par défaut de lean-action comme si elles étaient directement transposables à cette branche ; or la CI K7PL est explicitement configurée et plusieurs de ces contrôles y sont déjà implémentés. Le rapport recommande un lakefile.toml sans démontrer que ce format est requis : le dépôt utilise déjà lakefile.lean, format valide, et le changer n’apporte pas en soi de garantie supplémentaire. Sa description de Veil est utile mais tend parfois à transformer les capacités de l’outil en promesse de couverture des modèles K7PL.

**Arbitrage.** Retenir la séparation Core / frontend / runtime / transitions et l’ordre vertical. Ne pas adopter une conversion gratuite vers lakefile.toml, ni considérer les benchmarks Veil comme preuve de supériorité, ni réduire la cible à « Veil remplace TLC ».

### 3.2 Kimi

**Apports retenus.** Kimi formule les critiques méthodologiques les plus explicites : provenance des sources, distinction entre faits et hypothèses, absence de périmètre MVP et de registre de risques, fragilité d’une fondation CSLib non isolée, TCB du vérificateur de types, risques de cache et besoin de critères de sortie vérifiables. Il identifie utilement qu’un système de types déclaré et un vérificateur algorithmique ne sont pas interchangeables : leur relation doit être établie.

**Réserves.** Le seuil « deux modèles sur trois quasi push-button et cinq fois moins coûteux » est arbitraire, ne définit ni l’effort mesuré ni la nature du gain, et pourrait conduire à abandonner Veil sans rapport avec la cible de migration complète. La « parité à états isomorphes » est trop forte et mal définie comme critère général : deux encodages peuvent être corrects sans isomorphisme littéral, et des nombres égaux d’états ne prouvent pas une correspondance des transitions. La suggestion d’un portage Rocq/Agda comme sortie par défaut du problème du typechecker n’est pas nécessairement proportionnée et ne découle pas des éléments fournis. Enfin, plusieurs recommandations CI de Kimi sont déjà présentes dans le dépôt : un binaire de test séparé, lake test, lake lint, lake check sur le workspace racine et un audit d’axiomes sont câblés.

**Arbitrage.** Retenir l’exigence d’un ADR, la mesure explicite des pilotes, l’isolement de CSLib derrière une interface minimale, l’audit de la chaîne d’approvisionnement et la formalisation du typechecker. Remplacer les seuils arbitraires par des gates de correction non négociables, puis des mesures de coût/temps/mémoire et de maintenabilité documentées. Ne pas ajouter des contrôles déjà existants sans analyser leur périmètre effectif.

### 3.3 DeepSeek

**Apports retenus.** DeepSeek expose clairement le risque de confondre K Framework et K7PL : il ne faut pas réimplémenter le framework K général, mais les capacités réellement utilisées par K7PL. La séparation entre Core IR, sémantique, frontend, exécution et vérification de transitions est saine. Le rapport rappelle que Veil ne fournit pas à lui seul un parseur de langage, un serveur LSP, une CLI ou une sémantique runtime K7PL. Ses propositions d’audit des axiomes et de séparation entre code de preuve et tests sont utiles.

**Réserves.** La recommandation « ne pas migrer K » est trop ambiguë et, prise littéralement, contredit la cible décidée. La bonne nuance est : ne pas cloner K Framework ; migrer complètement K7PL hors de ses chemins K actifs. L’architecture proposée doit aussi éviter que le Core IR « minimal » reste indéfiniment limité à une dizaine de constructeurs. Le code K7PL devra couvrir toute la grammaire normative. Enfin, les recommandations lakefile.toml / séparation de cible / binaire de test sont en partie redondantes avec l’architecture actuelle.

**Arbitrage.** Retenir l’architecture en couches comme décomposition d’implémentation, avec une seule source sémantique canonique Lean. Ajouter une obligation explicite d’expansion du premier slice vers l’ensemble des productions normatives et des comportements maintenus.

### 3.4 Muse

**Apports retenus.** Muse propose le plan le plus directement intégrable : contrats d’AST et de spans, distinction lecteur lexical / parseur normatif, sémantique relationnelle et successeur exécutable, pilotes Veil, correspondances de raffinement, registre d’évidence machine et refonte fail-closed de la CI. Le traitement séparé des mises à jour simultanées, du stuttering et de l’équité faible/forte mérite d’être conservé. La distinction entre preuve non bornée, model checking fini, test runtime et conformité est essentielle.

**Erreurs et corrections nécessaires.**

- Le document annonce 49 constructeurs au total. La grammaire normative contient 50 productions concrètes : 13 formes de valeurs et 37 formes de calcul. Le nombre 49 est le sous-total gouverné par les règles C3 (13 valeurs, 36 calculs) ; la forme supplémentaire de point fixe est gouvernée séparément par l’équation C2 eq:regle-fix.
- Le texte affirme que Veil n’a pas de tag de version. Un tag et une release v4.36.0 existent, compatibles avec Lean 4.36.0 : le tag pointe sur d618dab314bf67d96f78e1ef226e9b2eb45f9080, publié le 11 décembre 2026. La release GitHub est indiquée comme mutable ; le programme doit épingler le SHA, pas se reposer sur le nom de tag.
- L’âge de sept semaines attribué à Veil mélange potentiellement âge du projet, âge de la branche majeure et âge d’une release : le dépôt existe depuis février 2025. Il faut dater précisément toute affirmation de maturité.
- La compatibilité Veil / Lean 4.36 est réelle, mais elle ne signifie pas que Veil est suffisamment fiable pour être adopté sans pilote. Des problèmes ont été reproduits sur le snapshot v4.36.0 : #256 concerne UPDR et des actions à type d’argument vide ; #257 concerne une déclaration @[veil] dépendant transitivement de sorryAx, avec un indicateur proofHasSorry erroné. La PR #260 qui propose une correction de ce dernier problème était encore ouverte lors de la revue. D’autres tickets (#214, #220, #226, #235, #236) signalent des problèmes de traduction SMT, de transition ou de résolution d’instances sur des révisions antérieures ; ils doivent être reproduits ou requalifiés sur le SHA retenu avant d’être traités comme bugs actuels. #256 ne démontre pas à lui seul qu’un faux théorème de sûreté est certifié : la tentative de certification décrite échoue ensuite. #257 est une anomalie de signalement d’une dépendance à sorryAx, pas une invalidation générale du noyau Lean.
- La description de CSLib est parfois trop restrictive. La version taguée v4.36.0 contient des LTS, simulations/bisimulations fortes et faibles, équivalences de traces, CCS et sa théorie comportementale, HML, automates déterministes/non déterministes, ε-automates, automates de Büchi et de Muller, une infrastructure de transducteurs incluant ε-transducteurs, calculs STLC et F<:, et logique linéaire classique. BTL y existe, mais BTL n’est pas LTL. En revanche, je n’ai pas trouvé de logique de Hoare ni de π-calcul dans cet arbre ; le répertoire Boole est explicitement un placeholder et les modules Mech restent partiels. CSLib main a depuis avancé vers Lean 4.38.0-rc2 : pour Lean 4.36, l’usage doit rester épinglé au tag/commit 22b39634cb3dc80d829683ad1f65c5680b722309, avec une couche d’adaptation.
- Le plan suggère que l’échec des pilotes Veil pourrait justifier de maintenir TLC comme moteur durable. Cela contredit la cible de migration complète. En cas d’échec, il faut rechercher une alternative Lean-native ou construire la capacité manquante dans l’écosystème Lean ; TLC reste l’oracle pendant la transition, pas l’architecture finale.
- Les artefacts de cache ne sont pas « des preuves pré-vérifiées » au sens d’une garantie de provenance. Ce sont des artefacts de build potentiellement issus de preuves élaborées ; il faut raisonner sur les clés, la provenance, l’isolement PR/main, les sources et le rejeu noyau. Aucun élément examiné ici ne démontre à lui seul une vulnérabilité actuelle d’empoisonnement du cache K7PL.
- La comparaison de nombres d’états et de transitions est un diagnostic utile, pas une preuve de raffinement. Elle doit être accompagnée d’une relation entre états initiaux, transitions et propriétés préservées.
- Les dépendances candidates telles que PolyFun, Iris-Lean ou d’autres outils doivent passer un essai réel sur Lean 4.36, un audit de licence et une revue de confiance avant d’être inscrites comme fondations.

**Arbitrage.** Muse fournit la meilleure ossature de programme, mais son plan doit être corrigé sur la cardinalité grammaticale, la version de Veil, les capacités réelles de CSLib, la portée des bugs Veil et surtout le maintien éventuel de TLC. Ses affirmations techniques ne peuvent pas être acceptées sans sources : le document ne contient pas de bibliographie ou de citations permettant de retrouver la provenance des assertions.

## 4. Vérification factuelle sur les révisions amont

### 4.1 Veil

Le dépôt Veil publie une release et un tag v4.36.0 compatibles avec Lean 4.36.0. Le SHA du tag est d618dab314bf67d96f78e1ef226e9b2eb45f9080. Le README décrit un vérificateur Lean pour systèmes de transitions, contrôles explicites et temporels, invariants et preuves ; il documente également des prérequis natifs (Clang/lld/libc++ sous Linux et solveur SMT). Il s’agit d’un outil de l’écosystème Lean, mais pas d’une preuve que tous les profils K7PL peuvent y être traduits fidèlement.

Points de vigilance vérifiés :
- [Veil #256 — UPDR / action à type vide](https://github.com/verse-lab/veil/issues/256) : reproduction rapportée sur main au SHA v4.36.0 avec Lean 4.36.0 ; le certificat échoue ensuite sur l’absence de valeur pour le type vide.
- [Veil #257 — dépendance transitive à sorryAx](https://github.com/verse-lab/veil/issues/257) et [PR #260](https://github.com/verse-lab/veil/pull/260) : anomalie de signalement du statut de preuve, avec correctif proposé mais non fusionné au moment de la revue.
- [Veil #220](https://github.com/verse-lab/veil/issues/220), [#226](https://github.com/verse-lab/veil/issues/226), [#214](https://github.com/verse-lab/veil/issues/214), [#235](https://github.com/verse-lab/veil/issues/235), [#236](https://github.com/verse-lab/veil/issues/236) : reproductions documentées sur des révisions antérieures ; statut actuel à revalider sur le SHA épinglé.

La conséquence n’est ni « rejeter Veil », ni « lui faire confiance ». Il faut l’évaluer sur un commit exact, avec un harnais qui contrôle les verdicts positifs et négatifs, les traces, les hypothèses, les bornes, le stuttering, les mises à jour simultanées et les conditions d’équité. La reconstruction noyau d’une preuve ne suffit pas si l’obligation générée ne correspond pas au système de transitions que K7PL voulait vérifier.

### 4.2 CSLib

Le tag CSLib v4.36.0 pointe sur 22b39634cb3dc80d829683ad1f65c5680b722309. Son arbre contient des composants directement pertinents pour les sémantiques relationnelles, LTS, simulation/bisimulation et automates, ainsi que CCS/HML, plusieurs classes d’automates et des fragments de calculs typés. Cela justifie un essai et une couche d’adaptation, pas une dépendance non encapsulée à toute son organisation interne.

La couverture n’est pas exhaustive : les composants absents, placeholders ou partiels doivent être construits dans K7PL ou faire l’objet d’une décision distincte. Ne pas présenter BTL comme LTL, Mech comme langage entièrement livré, ni le répertoire Boole comme un langage opérationnel.

## 5. Confrontation à l’état réel de K7PL et de la PR #350

### 5.1 État de la PR

Au contrôle du 25 décembre 2026, PR #350 est ouverte et en draft sur la branche plan/lean-4.36-veil-migration. Son HEAD est f2565eef96724f6ca041db23487c47f00c749361. P0, P1 et P2 sont clos selon les gates décrits dans la PR, avec la vérification complète #51822372152. P3 et P4 ont commencé, mais ne sont pas clos. P5 à P10 restent ouverts.

La description de la PR indique encore l’ancien HEAD 71189d82319e7714bcaa25ff9f2fab03f32aa976 dans son paragraphe de statut : cette référence doit être actualisée lorsque le programme sera consolidé.

### 5.2 P3 : ce qui existe et ce qui n’existe pas

Le dépôt contient maintenant :
- un lecteur de texte en couches dans src/K7pl/Frontend/LayeredText.lean, avec lecteurs arbre et flux, spans, tokens et diagnostics ;
- un schéma AST dans src/K7pl/Language/Syntax.lean qui déclare 13 constructeurs de valeurs et 37 constructeurs de calculs ;
- des tests d’instanciation / mapping de ces constructeurs ;
- lexicon/INVENTORY.md, qui classe les 14 sources K et leurs rôles.

Ce n’est pas encore un frontend complet : il n’y a pas de parseur dirigé par la grammaire normative qui transforme la surface en AST canonique, ni d’élaboration Surface-to-Core, ni de couverture par fichiers de fixtures de la grammaire et des rejets, ni de suite Plausible de propriétés et de tests différentiels complète. L’AST est un schéma de domaines, pas un parseur ou un vérificateur de types.

### 5.3 P4 : ce qui existe et ce qui n’existe pas

Le fichier src/K7pl/Runtime/ExperimentalSubset.lean formalise un fragment arithmétique/Booléen limité : littéraux, addition, comparaison et sélection conditionnelle. Il ne formalise pas encore les effets, l’arène mémoire, les ressources, les capacités, les traces, When, mailboxes ou la concurrence de K7PL. L’enveloppe générique Memory/Trace ne modélise pas ces domaines : elle les laisse paramétriques et inchangés.

Le fragment est un bon support de vertical slice, mais ne peut pas être décrit comme la sémantique opérationnelle K7PL. La correspondance avec le corpus d’exécution K reste à établir.

### 5.4 État CI observable

Le dernier run complet consulté, [CI #51839468446](https://github.com/AntheaLiles/k7pl/actions/runs/51839468446), est en échec sur le HEAD f2565eef. Les contrôles de sécurité, REUSE, OSV, les profils TLC, D01/R9, TikZ, le build du contrôleur et le workspace proofs ont réussi. Les échecs concernent notamment :
- le build Lean de l’AST, avec dérivations d’instances DecidableEq/BEq et déclarations mutuellement récursives non acceptées ;
- le fragment runtime, avec des objectifs simp sans progrès et des applications mal typées dans les preuves de progress/preservation ;
- le lecteur LayeredText, avec une erreur de syntaxe signalée autour de la ligne 440, suivie d’une erreur de déclaration signalée autour de readStream ;
- le build Verso de TypeGrammar.lean, avec des erreurs de parsing à plusieurs lignes ;
- un test d’intégrité historique dont l’empreinte attendue de TypeGrammar.lean n’a pas été mise à jour après modification de la source ;
- le rejeu noyau, les tests Python, le chemin K→KLean→Lean et le gate agrégé, qui échouent ou sont bloqués en conséquence.

Le message « declaration uses sorry » émis après une erreur de parsing dans LayeredText doit être diagnostiqué avant d’être interprété comme la présence d’un sorry source : l’inspection textuelle du fichier n’a pas trouvé de token sorry. Cette revue ne ferme donc pas le diagnostic du compilateur.

Le workflow actuel exécute déjà lake build, lake test, lake lint, lake check sur le workspace racine et un audit d’axiomes. Il est donc incorrect de présenter ces contrôles comme absents. En revanche, le workflow racine ci.yaml indique explicitement que le workflow « Formal semantics » n’appartient pas aux dépendances de ci-ok et que ses échecs ne bloquent pas le gate agrégé. Cette décision historique doit être corrigée avant le cutover : la vérification des modèles Lean/Veil et de leurs relations de raffinement doit devenir obligatoire.

## 6. Architecture cible retenue

| Sous-système | Responsabilité | Condition de confiance |
|---|---|---|
| Verso | Spécification normative et obligations | Les clauses sont reliées à des déclarations et preuves Lean ; Verso ne devient pas une seconde sémantique. |
| Frontend Lean | Lexing, spans, diagnostics, parseur de surface, AST, élaboration | Complétude sur la grammaire acceptée et comportement négatif différentiel avec les lecteurs de référence. |
| Core Lean | Types, grades, effets, capacités, règles de typage et invariants | Définitions relationnelles canoniques et audit d’axiomes ; le vérificateur algorithmique est prouvé correct par rapport au jugement relationnel. |
| Sémantique Lean | Configuration et relation de transition canonique | Le successeur et l’interpréteur exécutables sont reliés à la relation par des théorèmes d’adéquation. |
| Vérification des transitions | Veil ou alternative Lean-native retenue après pilote | Correspondance des états initiaux, transitions et propriétés ; équité et stuttering validés par famille. |
| Exécution de référence | Interpréteur Lean et CLI nécessaires aux usages maintenus | Tests différentiels sur le corpus ; ne pas revendiquer une preuve de compilation native. |
| Documentation/API | Verso et documentation API ciblée | Liens stables vers le code, les théorèmes, les tests, les modèles et l’évidence. |

La frontière de confiance doit séparer au moins : noyau Lean, solveur SMT, générateur/élaborateur Veil, exécution native C/C++, et artefacts de cache. Un résultat SMT brut est un indice, pas une preuve. Un théorème Lean qui dépend d’une obligation mal générée ne démontre pas la propriété intuitive du modèle : le sens de la relation vérifiée doit lui-même être audité.

Le typechecker est un point de confiance majeur. Il faut définir un jugement relationnel, une procédure algorithmique exécutable et les théorèmes qui les relient (soundness, et completeness si l’architecture la revendique). Éviter la fausse alternative « native_decide ou second assistant » : la décision du noyau, l’exécution contrôlée, l’audit d’axiomes et des tests différentiels ont des rôles distincts. Aucun choix de mécanisme ne doit masquer les hypothèses de terminaison ou les cas hors fragment.

## 7. Programme révisé à intégrer à P3–P10

Le programme reste découpé en P3–P10 ; il est réordonné autour d’un premier vertical slice sans réduire le périmètre final.

**Mise à jour pour la PR #350.** Les propositions P3 et P4 ci-dessous précèdent la délimitation du [plan de migration](lean-veil-migration.md). Les critères applicables portent sur les [lecteurs et lexèmes K existants](../lexicon/INVENTORY.md). La grammaire normative complète et la mise en œuvre générale du langage restent des travaux distincts.

### Proposition historique P3 — Frontend et grammaire complète

1. Geler l’inventaire normatif des tokens, productions, précédences, catégories, diagnostics et spans à partir de Verso et lexicon/.
2. Conserver séparément le lecteur en couches et le parseur de la grammaire normative : ils n’ont pas le même contrat.
3. Stabiliser le contrat AST partagé et les 50 productions (13 valeurs, 37 calculs), avec provenance C2/C3 ; inventorier aussi toutes les catégories de types et de sessions.
4. Construire un parseur Lean dirigé par cette grammaire, puis l’élaboration Surface-to-Core.
5. Porter les fixtures positives et négatives, les positions de source, les diagnostics et les refus ; générer des propriétés Plausible ; comparer avec les lecteurs K sur corpus figé.
6. Étendre le premier AST vers toutes les productions : la couverture d’un constructeur par un test d’inhabitation ne prouve ni le parsing, ni le typage, ni la sémantique.

**Gate :** parser et élaboration complets sur la grammaire retenue, cas négatifs et diagnostics conservés, différentiel documenté et aucune divergence non qualifiée.

### Proposition historique P4 — Sémantique et vérification du langage

1. Inventorier toutes les cellules K, règles, contextes, stratégies, effets, capacités, ressources, arènes, traces et protocoles actuellement utilisés.
2. Construire un Core IR initial réduit comme tranche verticale : expression, typage relationnel, vérificateur algorithmique, petites transitions, interpréteur, tests et premiers théorèmes.
3. Étendre ensuite le modèle à toutes les formes normatives et aux comportements K7PL maintenus ; le premier fragment n’est pas un critère d’achèvement.
4. Prouver l’accord du vérificateur avec le jugement relationnel, puis l’accord du successeur exécutable avec la relation petit pas.
5. Représenter les effets, l’état, les ressources, la propriété, les capacités, la concurrence et les traces conformément à la spécification ; aucune enveloppe paramétrique ne doit être présentée comme une modélisation de ces mécanismes.
6. Comparer les programmes et traces avec le corpus K. Retirer le runtime K seulement lorsque le différentiel et les preuves de correspondance sont acceptés.

**Gate :** Lean est la seule sémantique opérationnelle maintenue ; toutes les formes et comportements ciblés ont un statut explicite, l’interpréteur est relié à la relation et le corpus différentiel est accepté.

### P5 — Vérification des modèles dans l’écosystème Lean

1. Épingler Veil sur un SHA compatible Lean 4.36 et documenter les dépendances natives/SMT, options de confiance et version des solveurs.
2. Reproduire sur ce SHA les tickets qui touchent les garanties K7PL ; ne pas extrapoler à partir d’issues reproduites sur d’anciens commits.
3. Réaliser les quatre pilotes déjà retenus : équité/ordonnancement, convergence, durée de vie/révocation de capacités et pipeline réactif.
4. Vérifier initialisation, relation de transition, choix non déterministes, mises à jour simultanées, stuttering, équité faible/forte et portée de ses quantificateurs.
5. Comparer verdicts positifs et négatifs, traces, états et transitions, ressources et effort de migration. Les comptes d’états et de transitions sont des diagnostics, jamais une preuve d’équivalence.
6. Si Veil échoue, évaluer une autre solution Lean-native ou construire le composant de vérification requis dans l’écosystème Lean. TLC reste l’oracle temporaire et n’est pas conservé comme cible finale.
7. Porter toutes les 16 familles et 40 profils, 18 positifs et 22 négatifs, plus la disposition documentée des cas historiques D01/R9.

**Gate :** 40/40 profils avec le résultat attendu, traces et hypothèses validées, aucun écart de sémantique non expliqué, et outil de vérification final appartenant à l’écosystème Lean.

### P6 — Raffinement, conformité et argument d’assurance

Pour chaque famille, choisir et justifier une simulation avant/arrière, avec stuttering, une fonction de raffinement ou une bisimulation selon le type de propriétés visées. Prouver ou justifier les correspondances des états initiaux et des transitions, puis la préservation de sûreté/vivacité avec l’équité et le stuttering pertinents. Relier clauses Verso, déclarations et théorèmes Lean, modèles/propriétés, tests runtime et preuves CI par identifiants stables.

**Gate :** aucune propriété d’un modèle abstrait n’est revendiquée comme propriété du langage ou runtime concret sans relation explicitée et revue.

### P7 — CI/CD fail-closed

Réutiliser les contrôles déjà en place, les compléter et les rendre cohérents :
- conserver build, tests exécutables, lint, contrôle de complétude des modules, audit d’axiomes et lake check ; étendre l’assurance aux workspaces et surfaces indépendants ;
- ajouter comparator là où il fournit une comparaison d’énoncés utile, sans dupliquer mécaniquement ses fonctions ;
- intégrer parser, propriétés, différentiel, sémantique relationnelle/exécutable, modèles Lean, vérification de transitions et raffinement ;
- supprimer l’exclusion du workflow Formal semantics du gate agrégé ;
- échouer sur contrôle obligatoire ignoré, résultat manquant, chemin inconnu, evidence absente ou erreur du classifieur ;
- contrôler le cache par provenance, intégrité, clés, séparation PR/main et rebuild à froid ; ne pas traiter le cache comme une preuve ;
- épingler actions, toolchains, bibliothèques et solveurs ; distinguer dépendances Lean des dépendances Python/Deno/C dans SBOM et scans.

**Gate :** tous les contrôles obligatoires bloquent la fusion ; une défaillance volontaire de chaque garde-fou est testée et le release candidate est construit depuis un checkout propre.

### P8 — Documentation et gouvernance

Consolider les historiques append-only sans supprimer la provenance utile. Rendre un seul emplacement autoritatif pour l’état courant, les décisions, le vocabulaire, la couverture et les gates. Marquer explicitement comme historiques les notes P0/P1 périmées, qui contredisent les statuts actuels. Disposer la PR #335 sans perdre ses apports uniques.

**Gate :** documentation, code, registre, CI et état de PR concordent ; liens, historiques et décisions sont traçables.

### P9 — Licences, REUSE et chaîne d’approvisionnement

Conserver la politique actuelle par fonction de fichier et les licences amont des dépendances. Vérifier les licences réelles et la compatibilité des composants candidats avant intégration ; ne pas déclarer PolyFun, Iris-Lean ou tout autre candidat acquis avant un audit de version, API, licence et TCB.

**Gate :** REUSE, SBOM, licences tierces, toolchains et provenance correspondent à ce qui est réellement maintenu et distribué.

### P10 — Retrait et release

Retirer K/KLean et TLC des chemins actifs après les gates P3–P6, et supprimer leurs appels de CI/maintenance quand aucune responsabilité requise ne les utilise plus. Préserver sources, cas de test, contre-exemples et rapports historiques nécessaires comme archives immuables. Vérifier les PR/issues ouvertes et produire une release depuis un commit exact entièrement vérifié.

**Gate :** aucun chemin actif K/KLean/TLC requis ; tout le périmètre maintenu est assuré par Lean et son écosystème ; preuves reproductibles sur le commit de release.

## 8. Registre de risques révisé

| Risque | Impact | Réponse / déclencheur |
|---|---|---|
| Confondre couverture AST et grammaire/parser complet | Critique | Gate grammar-to-AST-to-elaboration sur toutes les productions et entrées négatives. |
| Définition relationnelle et exécuteur divergent | Critique | Théorèmes soundness/completeness adaptés, tests différentiels et contre-exemples. |
| Veil vérifie une obligation différente de la transition visée | Critique | Auditer l’encodage, les obligations générées et les relations ; un rejeu noyau seul ne suffit pas. |
| Régression ou défaut Veil sur une révision épinglée | Élevé / critique | Pilotes reproductibles sur SHA exact ; alternative Lean-native si les gates échouent. |
| Rupture d’API CSLib | Élevé | Adaptateur local, dépendance épinglée, couverture de l’interface et coût de portage borné. |
| Stuttering/équité/mises à jour simultanées mal traduits | Critique | Modèles de régression minimaux dédiés avant le portage des 40 profils. |
| CI sémantique non bloquante | Critique | P7 : dépendance explicite du gate agrégé à tous les contrôles formels requis. |
| Cache / supply chain mal maîtrisé | Élevé | Provenance, clés, frontières de confiance, rebuild à froid et kernel replay. |
| Expansion prématurée vers LSP autonome / MLIR / LLVM | Moyen | Hors gate de migration tant que runtime et sémantique ne sont pas stables. |
| Sous-estimation du système de types/effets/ressources | Critique | Inventaire normatif complet avant de réduire le scope ; premier slice non confondu avec la cible finale. |

## 9. Décisions : adopté, corrigé, rejeté ou conditionnel

| Sujet | Décision |
|---|---|
| Migration complète vers l’écosystème Lean | **Adoptée — cible non négociable.** |
| Réimplémenter K Framework en général | **Rejeté.** Migrer les responsabilités réellement utilisées par K7PL. |
| Core IR réduit | **Adopté comme premier slice**, jamais comme cible finale. |
| 49 constructeurs au total | **Rejeté.** 50 productions concrètes, dont 49 C3 + une C2. |
| Veil remplace tous les outils K/TLA par défaut | **Rejeté comme prémisse.** Veil reste candidat principal pour transitions ; pilote et audit obligatoires. |
| Garder TLC durablement si Veil échoue | **Rejeté comme cible finale.** Évaluer une alternative Lean-native ou construire le composant manquant. |
| Parité des seuls comptes d’états | **Rejetée comme preuve.** Diagnostic seulement, avec relation d’abstraction et propriété. |
| lakefile.toml obligatoire | **Rejeté.** Conserver lakefile.lean sauf besoin technique prouvé. |
| Ajouter lake test, lake check, axiom-audit comme s’ils étaient absents | **Rejeté.** Déjà partiellement présent ; étendre les surfaces effectivement couvertes. |
| CSLib comme dépendance globale non encapsulée | **Rejeté.** Révision v4.36 épinglée derrière un adaptateur local. |
| PolyFun / Iris-Lean et autres briques candidates | **Conditionnel.** Spikes Lean 4.36, qualité API, licence et confiance avant adoption. |
| LSP autonome et backend MLIR/LLVM dans le gate actuel | **Reportés.** Décisions distinctes après stabilisation du langage/runtime. |

## 10. Sources techniques versionnées

- [PR #350](https://github.com/AntheaLiles/k7pl/pull/350) — statut, phases et critères de migration.
- [CI #51839468446](https://github.com/AntheaLiles/k7pl/actions/runs/51839468446) — échec du HEAD f2565eef.
- [Veil tag v4.36.0](https://github.com/verse-lab/veil/tree/v4.36.0) et [commit du tag](https://github.com/verse-lab/veil/commit/d618dab314bf67d96f78e1ef226e9b2eb45f9080).
- [Veil README à v4.36.0](https://github.com/verse-lab/veil/blob/v4.36.0/README.md) — fonctionnalités et prérequis.
- [Veil issue #256](https://github.com/verse-lab/veil/issues/256), [#257](https://github.com/verse-lab/veil/issues/257), [PR #260](https://github.com/verse-lab/veil/pull/260), [#220](https://github.com/verse-lab/veil/issues/220), [#226](https://github.com/verse-lab/veil/issues/226), [#214](https://github.com/verse-lab/veil/issues/214), [#235](https://github.com/verse-lab/veil/issues/235), [#236](https://github.com/verse-lab/veil/issues/236).
- [CSLib tag v4.36.0](https://github.com/leanprover/cslib/tree/v4.36.0), [commit exact](https://github.com/leanprover/cslib/commit/22b39634cb3dc80d829683ad1f65c5680b722309), [LTS bisimulation](https://github.com/leanprover/cslib/blob/v4.36.0/Cslib/Foundations/Semantics/LTS/Bisimulation.lean), [CCS](https://github.com/leanprover/cslib/blob/v4.36.0/Cslib/Languages/CCS/Basic.lean), [HML](https://github.com/leanprover/cslib/blob/v4.36.0/Cslib/Logics/HML/Basic.lean), [BTL](https://github.com/leanprover/cslib/blob/v4.36.0/Cslib/Logics/BTL/Basic.lean), [epsilon transducers](https://github.com/leanprover/cslib/blob/v4.36.0/Cslib/Computability/Automata/NA/EpsilonTransducer.lean).
- [Lean 4.35 release notes](https://lean-lang.org/doc/reference/latest/releases/v4.35.0/) — disponibilité des commandes Lake check/comparator dans la génération Lean visée.

## 11. État de clôture de la revue

Cette revue valide l’intérêt de la trajectoire Lean-centred, mais **ne valide pas P3/P4** : la CI du HEAD examiné échoue. Elle transforme les études en décisions et gates ; elle ne remplace pas l’implémentation, les preuves, ni la revue de chaque traduction de modèle. Les phases P0–P2 restent closes sur leurs propres preuves ; P3/P4 restent ouvertes jusqu’à compilation et assurance sur un même HEAD.