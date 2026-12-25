<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# K7PL — Fondations calculatoires et démonstrations

Date de référence : 2026-12-25  
Source : rapport « K7PL et les fondations des calculi, calcul par calcul » fourni pour cette PR.  
Périmètre : spécification formelle K7PL, ses sept chapitres, conclusion et annexe A, telle qu'analysée dans le rapport. Cette feuille de route conserve les statuts du rapport ; elle ne transforme pas une parenté en héritage démontré.

## Règle de traitement

- **Constitutif** : expliciter la filiation, le fragment, les propriétés héritées et les limites.
- **Voisin direct** : comparer précisément les constructions et borner l'analogie.
- **Contraste utile** : documenter le choix, l'exclusion ou la frontière.
- **Hors périmètre** : dire explicitement l'absence lorsqu'elle évite une attribution erronée.
- **Démonstration** : toute « opportunité » du rapport est un livrable à réaliser, pas une piste facultative. Chaque démonstration devra avoir un énoncé, un artefact minimal reproductible (preuve Lean, exécution, modèle, test ou exemple formel selon le sujet), un résultat attendu, les limites et une référence primaire. Une démonstration non mécanisable devra être un exemple analytique reproductible, pas une simple illustration.
- Ne jamais revendiquer un héritage, un encodage, une équivalence, une pleine abstraction, une décidabilité ou une préservation sans définition des relations et preuve correspondante.

## Priorité 1 — Les trois pôles

### λ-calcul — constitutif
- [ ] Nommer le calcul de référence du fragment pur (simplement typé, système F, ou autre choix justifié).
- [ ] Énoncer β-réduction, substitution sans capture et propriétés héritées (confluence, normalisation, sûreté) ; distinguer ce qui doit être redémontré sous gradation et concurrence.
- [x] Citer Church sur source primaire.
- [ ] **Démonstration à réaliser :** comparer égalités d'arbres de Lévy–Longo et Böhm et bisimilarité en forme normale avide de Lassen ; établir une définition et des exemples discriminants d'équivalence observationnelle pour la couche 3.

### π-calcul — constitutif
- [x] Citer Milner–Parrow–Walker (1992), parties I et II, et Milner (1992), _Functions as Processes_.
- [ ] Définir noms, restriction, communication, observation, barbe, contexte, congruence, LTS et bisimulation faible.
- [ ] Énoncer les critères de Gorla et évaluer séparément compositionnalité, invariance par noms, correspondance opérationnelle, réflexion de divergence et sensibilité au succès.
- [ ] Qualifier chaque propriété de la traduction K7PL→π : prouvée, conditionnelle, partielle ou ouverte ; ne pas appeler « encodage » ce qui n'en satisfait pas les critères.
- [ ] Raccorder les cinq notions d'égalité/équivalence du texte : rejeu, identité de Nerode graduée, équivalence comportementale polymorphe, relation logique de session et bisimilarité.
- [ ] **Démonstration à réaliser :** construire un petit encodage témoin constructeur par constructeur et un contre-exemple pour chaque critère non satisfait ; comparer les fragments π typés linéaires/asynchrones pertinents pour les bornes de partage de canal.

### μ-calcul modal — constitutif par fonction, absent par théorie
- [x] Ajouter l'ancrage de la triade λ/π/μ et distinguer μ modal, μF et μ de contrôle de Parigot.
- [ ] Distinguer explicitement le μ de récursion de protocole et le situer par rapport aux autres emplois.
- [ ] Raccorder délai à « suivant », permanence à νZ.φ et éventualité à μZ.φ ; situer LTL, CTL/CTL*, alternance, jeux de parité et automates.
- [ ] Définir sûreté, vivacité, famine et équité faible/forte sur les transitions ; trancher quantification sur noms, alternance et spatialité ; annoncer les bornes de décidabilité et le cas des états finis.
- [ ] **Démonstration à réaliser :** exprimer des propriétés K7PL représentatives en μ-calcul (et fragments LTL), produire modèle de transition, résultat de model checking et contre-exemples ; montrer une propriété exigeant une alternance supérieure.

## Calculi fonctionnels et de contrôle

### λ simplement typé et système F — voisin direct
- [ ] Situer la couche 3 face au λ simplement typé et à F ; préciser le rôle et les limites de la paramétricité de Reynolds.
- [ ] **Démonstration à réaliser :** exemple de paramétricité graduée et comparaison à la non-interférence séquentielle/concurrente.

### Logique linéaire et λ linéaire — constitutif
- [x] Citer Girard au chapitre 3.
- [ ] Généraliser aux autres pôles l'ancrage historique et les abstentions du chapitre 2 ; citer Girard au chapitre 5.
- [ ] **Démonstration à réaliser :** exemple complet propositions-as-sessions et traduction d'un terme/session dans le fragment linéaire gradué.

### λ gradué, coeffects et modes — constitutif
- [ ] Rétablir la généalogie des coeffects et de la logique linéaire graduée avant Granule ; garder la réserve sur la factorisation de la composition contextuelle.
- [ ] **Démonstration à réaliser :** cas où composition contextuelle, coût temporel et zone comme mode donnent un résultat distinct de Granule, plus cas où les opérateurs se confondent.

### Appel par poussée de valeur (CBPV) — constitutif
- [x] Citer Levy (1999) et Moggi (1991) aux occurrences correspondantes.
- [ ] Situer F ⊣ U, thunkabilité et rapport entre suspension et grades.
- [ ] **Démonstration à réaliser :** matrice d'exemples indiquant quelles suspensions sont licites pour quels grades.

### Effets algébriques et handlers — constitutif
- [x] Citer Plotkin–Power (2003) et Plotkin–Pretnar (2009).
- [ ] Citer Plotkin seul ; situer Eff, Koka, effets à portée et algèbres hefties ; documenter la condition de factorisation.
- [ ] **Démonstration à réaliser :** monoïde de transformateurs, formes normales, décidabilité et projections temporelles opposées, avec comparaison aux effets à portée.

### λμ et calculs de contrôle — contraste utile
- [ ] Désambiguïser les μ ; situer explicitement l'exclusion des continuations multiples face à λμ, λ̄μμ̃ et shift/reset.
- [ ] **Démonstration à réaliser :** handler avec reprise au plus n fois indexée par grade ; montrer ce que les systèmes classiques cités ne typent pas sous cette forme.

### Substitutions explicites, λσ — contraste utile
- [ ] Citer λσ et le contre-exemple de Melliès sur la normalisation ; expliquer pourquoi l'index de portée K7PL évite ce défaut ; désambiguïser σ, Σ et ς.
- [ ] **Démonstration à réaliser :** exemple de substitution/macros avec capture impossible par index, accompagné d'un invariant de normalisation pertinent.

### λ de ressources et λ différentiel — voisin direct
- [ ] Citer Boudol avant Ehrhard–Regnier ; comparer multi-ensembles de ressources, contraction graduée et somme de grades/termes.
- [ ] **Démonstration à réaliser :** dérivation différentielle d'un programme simple croisée avec budget/coût et sensibilité quantitative.

### Pattern calculus — voisin direct
- [ ] Distinguer motif de jonction, motif de filtrage et motif @ ; situer Jay et Jay–Kesner ; définir le prédicat d'appariement.
- [ ] **Démonstration à réaliser :** cas de confluence/déterminisme selon la discipline de motifs et la couverture exhaustive.

### κ-calcul — voisin direct
- [ ] Évaluer κ comme théorie du fragment premier ordre des trains concaténatifs ; dire précisément où K7PL s'en écarte.
- [ ] **Démonstration à réaliser :** compilation et égalité d'un fragment de trains sans abstraction d'ordre supérieur.

### Logique combinatoire — contraste utile
- [ ] Situer Schönfinkel, Curry et les combinateurs catégoriques si la compilation sans lieurs est revendiquée ; sinon déclarer l'absence.
- [ ] **Démonstration à réaliser :** compilation typée d'un fragment sans lieurs vers une machine abstraite, pour établir précisément la portée du précédent des combinateurs catégoriques dans la voie Wasm.

### ς-calcul d'objets — hors périmètre
- [ ] Dire explicitement que K7PL n'implémente pas le calcul d'objets d'Abadi–Cardelli ; opposer rangées/lentilles ; désambiguïser σ/Σ/ς.
- [ ] Pas d'opportunité directe à démontrer ; documenter les rangées graduées comme construction propre.

### Types Π et π-calcul — voisin direct
- [ ] Désambiguïser Π dépendant et π processus ; situer la dépendance pragmatique hors λΠ/cube, ses limites et ses mécanismes (solveur, raffinement, contexte annulé).
- [ ] **Démonstration à réaliser :** exemple de grade dépendant sous contexte annulé, avec frontière explicite de ce qui n'est pas un type dépendant général.

### Calcul de destinations et propriété — voisin direct
- [ ] Comparer Bagrel–Spiwack (âges, trous, preuve Coq) à K7PL (grades, arènes, obligations) ; situer capacités Pony.
- [ ] **Démonstration à réaliser :** unification expérimentale/formelle destination–grade sur un exemple d'écriture vers un trou.

### Datalog et calcul déductif à point fixe — voisin direct
- [ ] Ancrer le cas d'étude III dans Datalog ; situer fix monotone, semi-naïf, négation stratifiée (Apt–Blair–Walker) et provenance par semi-anneaux.
- [ ] **Démonstration à réaliser :** moteur déductif minimal, comparaison naïf/semi-naïf, cas stratifié et compte de provenance comparé au budget du solveur.

### Calcul de raffinement — voisin direct
- [ ] Nommer les trois raffinements K7PL et leur rapport ; évaluer Back/Morgan et le raffinement équitable ; distinguer le foncteur de raffinement catégorique.
- [ ] **Démonstration à réaliser :** exemple de traduction/simulation avec préservation d'une propriété d'équité et un contre-exemple en absence de prémisse.

### Diagrammes de cordes et calcul graphique — voisin direct
- [ ] Dire si les figures sont illustrations ou preuves ; citer Kelly–Laplaza, Joyal–Street et Selinger si un raisonnement diagrammatique est revendiqué.
- [ ] **Démonstration à réaliser :** preuve graphique d'une composition de motifs/sessions et vérification de cohérence.

### Calculs quantiques — hors périmètre
- [ ] Dire que la linéarité K7PL est classique et ne confère aucune ambition quantique ; distinguer image de non-clonage et sémantique quantique.
- [ ] Aucune démonstration directe.

## Calculi de processus et voisins

### Join-calcul — constitutif
- [ ] Citer Fournet–Gonthier ; expliciter le prix de la couverture exhaustive, le coût d'appariement et la localité ; distinguer réflexion join et homoiconicité macro.
- [ ] **Démonstration à réaliser :** exemple de jonction exhaustive, preuve/contrôle de déterminisme, mesure du coût d'appariement et comparaison avec join reçu.

### Psi-calculi — constitutif par instance revendiquée
- [ ] Établir la liste des conditions d'instance (vérifiée/en cours/ouverte) ; ne pas présenter l'instance comme acquise avant vérification.
- [ ] **Démonstration à réaliser :** instance minimale mécanisée et héritage effectif de bisimulation/congruence, ou contre-exemple à une condition manquante.

### Calculs de session — constitutif
- [x] Citer Honda (1993), Caires–Pfenning (2010) et Wadler (2012).
- [x] Situer l'encodage K7PL du côté intuitionniste, sans prétendre à préservation des types.
- [ ] Citer Honda–Vasconcelos–Kubo.
- [ ] Transformer la simulation requise pour l'absence de blocage en obligation prouvable ; conserver le contre-exemple cyclique.
- [ ] **Démonstration à réaliser :** fragment de sessions où absence d'interblocage est héritée par correspondance, plus exemple hors fragment où elle ne l'est pas.

### Sessions graduées — voisin direct
- [ ] Situer Marshall–Orchard et leftover typing ; décider si le partage gradué est repris, adapté ou écarté et où réside le grade.
- [ ] **Démonstration à réaliser :** protocole avec canal partagé et réplication bornée, comparé à Granule.

### Sessions multiparty et chorégraphies — contraste utile
- [ ] Distinguer chorégraphie/orchestration, types globaux/états globaux et les trois projections ; préciser ce que projection garantit et ce que dynamisme/défaillances empêchent ; garder la délégation explicitement hors périmètre si tel est le choix.
- [ ] **Démonstration à réaliser :** projection correcte d'un protocole statique K7PL et contre-exemple dynamique.

### CCS — voisin direct
- [ ] Nommer CCS, Hennessy–Milner et Park dans l'appareil d'équivalences ; distinguer bisimulation forte/faible et hypothèse d'image-finitude.
- [ ] **Démonstration à réaliser :** caractérisation modale d'un fragment image-fini et exemple de loi τ/contre-exemple de congruence.

### CSP — contraste utile
- [ ] Désambiguïser CSP processus et satisfaction de contraintes ; comparer rendez-vous/alphabet aux canaux de session, hiding et divergence aux restrictions CCS/π ; distinguer raffinement CSP des trois raffinements K7PL.
- [ ] **Démonstration à réaliser :** profil fini vérifié par raffinement/model checking et exemple traces/échecs/divergence.

### Calculs ambients — contraste utile
- [ ] Distinguer ambient, autorité ambiante et arène ; comparer frontière/co-capacités aux capacités et sortes K7PL ; dire si un analogue existe.
- [ ] **Démonstration à réaliser :** propriété d'isolation/franchissement de frontière sur un modèle K7PL, ou contre-exemple.

### Calcul de fusion — contraste utile
- [ ] Distinguer fusion de noms de Parrow–Victor de la fusion générique ; dire pourquoi l'identification globale est incompatible ou non avec localité/linéarité.
- [ ] **Démonstration à réaliser :** petit exemple comparant lieur unique/fusion globale et canaux K7PL, afin d'évaluer concrètement l'hyperéquivalence close par substitution face à la relation logique de session indexée par correspondance de noms.

### ρ-calculs — quatre homonymes, hors périmètre
- [ ] Ne pas attribuer une théorie transversale à ρ ; désambiguïser sous-calcul π de Niehren–Müller, réécriture Cirstea–Kirchner, ρ-cube et ρ réflexif dans les documents qui les citent.
- [ ] Pas de démonstration normative ; n'en produire une que si la réécriture de motifs devient normative.

### τ — action, pas calcul autonome
- [ ] Définir τ, divergence et équivalence faible dans l'appareil du π ; citer les lois τ CCS/fusion.
- [ ] **Démonstration à réaliser :** pas internes d'élaboration/tick rendus inobservables et vérification des lois τ correspondantes.

### Bigraphes — contraste utile
- [ ] Situer place graph/link graph, RPO et congruence dérivée ; distinguer grille de lecture et fondation d'exécution.
- [ ] **Démonstration à réaliser :** exemple où RPO dérive une équivalence de réécriture, avec limites explicites (concret/abstrait, appariement).

### Machine chimique (CHAM) — voisin direct
- [ ] Expliciter coût d'appariement comme ressource et localité comme propriété K7PL distincte de la chimie pure.
- [ ] **Démonstration à réaliser :** même jonction interprétée en CHAM et en modèle local K7PL, avec coût visible.

### Modèle d'acteurs — constitutif
- [ ] Séparer Hewitt/Agha du modèle industriel Erlang/OTP ; dire ce qui est repris de chacun ; définir ou écarter liens, moniteurs, stratégies, arbres de supervision, intensité de redémarrage, réception sélective et modèle de faute.
- [ ] Raccorder boîte aux lettres/rejeu à configurations et réceptionnistes d'Agha ; définir l'équité sur transitions.
- [ ] **Démonstration à réaliser :** encodage d'un acteur K7PL dans π asynchrone sous unicité/fraîcheur/persistance, avec clauses traduites et obligations de fidélité.

### Calcul nominal — voisin direct, méta-théorie
- [ ] Exposer support fini, fraîcheur, équivariance et abstraction nominale ; composer fraîcheur et linéarité ; comparer Pitts/nominal Isabelle aux index de portée.
- [ ] **Démonstration à réaliser :** exemple de nom frais consommé linéairement, capture impossible et preuve de l'invariant nominal/portée.

### Réseaux de Petri — voisin direct, modèle sémantique
- [ ] Borner l'analogie : marquage/tenseur contre boîte multi-ensemble ; jonction/tir atomique ; trace en ordre partiel contre pomsets/structures d'événements ; préciser l'absence de lieurs/noms frais dans Petri de base.
- [ ] **Démonstration à réaliser :** dépliage d'un exemple K7PL en structure d'événements et comparaison accessibilité/complexité.

### Calculs temporisés et stochastiques — voisin direct
- [ ] Distinguer TeCCS/TiCCS/TCCS, délai déterministe et taux exponentiel ; dire pour chaque modalité si elle garantit un délai ou estime un taux ; raccorder ou écarter PEPA.
- [ ] **Démonstration à réaliser :** automate temporisé/TCTL pour délai borné et modèle PEPA séparé pour estimation de performance.

### Calculs probabilistes de processus — contraste utile
- [ ] Maintenir la probabilité hors noyau de sûreté ; distinguer choix probabiliste interne et ordonnancement non déterministe.
- [ ] **Démonstration à réaliser :** exemple d'élection presque sûre sous tout ordonnanceur, clairement séparé des garanties déterministes.

## Synthèse transversale et livrables

- [ ] Énoncer les trois critères de sélection d'emprunt : congruence de l'équivalence, coût d'implémentation distribué, compatibilité affine/linéaire.
- [ ] Énoncer les rôles distincts : λ substrat, π cible/processus emprunté et borné, μ modal logique des propriétés ; nominal = méta-théorie, probabiliste = équivalence, Petri = modèle sémantique, chorégraphies = discipline de types/langage global, CHAM = format sémantique.
- [ ] Désambiguïser les homonymies : quatre μ ; Π/π ; σ/Σ/ς ; trois motifs ; CSP ; restriction CCS/π vs hiding CSP ; ambient/autorité/arène ; divergence CSP/λ ; taux/durée ; chorégraphie/orchestration et projections.
- [ ] Respecter l'ordre de priorité : (1) pôle μ et logique de propriétés ; (2) équivalences et validation de la traduction λ→π aux critères de Gorla ; (3) généalogie des fondateurs (Church, Milner π, Honda, Wadler, Plotkin–Pretnar, Levy, Girard, Kozen) ; (4) absences/contrastes, acteurs/OTP, arènes/ambients, raffinements, Datalog étude III, garantie/estimation.
- [ ] Pour chaque démonstration : référence primaire vérifiée, hypothèses, artefact/version, commande de reproduction, résultat attendu, preuve/test/counterexample, limites, statut et lien CI.
- [ ] Ne pas fusionner les statuts « hérité », « adapté », « analogue », « conjecturé », « démontré ».
- [ ] Ne pas présenter cette PR comme implémentation achevée : elle ouvre le programme de correction de la spécification et de démonstrations.

## Hors périmètre explicite
Aucune démonstration directe pour ς-calcul d'objets, calculs quantiques, logique combinatoire (sauf revendication de compilation sans lieurs), fusion de noms, ρ-calculs (sauf réécriture de motifs normative). Les absences doivent être dites et justifiées, non converties artificiellement en fonctionnalités K7PL.
