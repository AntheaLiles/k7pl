<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# K7PL — Plan d'exécution de la PR #352

Date de planification : 2026-12-25
Statut : plan proposé, aucune tâche d'exécution de ce document n'est autorisée à ce stade.
Référence de détail : [feuille de route calcul par calcul](calculi-foundations-roadmap.md).
Audit factuel des actions réellement requises : [audit documentaire probant L1–L7](calculi-foundations-evidence-audit.md).

## 1. Objet et règle de pilotage

Ce document transforme les tâches encore ouvertes de la feuille de route en lots
ordonnés par impact potentiel sur la spécification. Il ne modifie pas les statuts
épistémiques et ne vaut ni preuve, ni correction de la spécification, ni décision
d'architecture. Les 93 tâches ouvertes relevées dans la feuille de route sont
conservées comme inventaire détaillé. Le présent plan en fixe l'ordre, les
dépendances, les livrables et les critères de sortie.

L'ordre privilégie l'effet sur la sémantique et sur les revendications centrales
de K7PL, pas la facilité d'implémentation. Une tâche de documentation ne ferme
pas une obligation de démonstration. Toute opportunité du rapport reste une
démonstration obligatoire. Les tâches conditionnelles doivent d'abord produire
une décision explicite et motivée ; elles ne peuvent disparaître par simple
omission.

Chaque résultat reçoit un statut distinct : hérité, adapté, analogue, conjecturé,
conditionnel, démontré, réfuté ou hors périmètre. « Démontré » exige un énoncé,
des hypothèses, un artefact reproductible, un résultat observé et des limites.
Un test ou un model-checking borné ne devient pas une preuve générale.

## 2. Ordre global par impact

| Rang | Lot | Impact potentiel | Dépendances dominantes |
|---|---|---|---|
| 1 | L1 — Sémantique des transitions et logique de propriétés μ | Critique : détermine ce que K7PL peut spécifier et garantir | Sémantique opérationnelle, labels, états et transitions |
| 2 | L2 — Équivalences et traduction λ vers π | Critique : détermine la validité de l'emprunt du calcul de processus | L1, définitions de contexte et d'observation |
| 3 | L3 — Types, sessions, linéarité et calculs de processus constitutifs | Très élevé : détermine sûreté, absence de blocage et fidélité des protocoles | L1 et L2, règles de typage |
| 4 | L4 — Substrat fonctionnel, gradation, effets et contrôle | Très élevé : détermine la cohérence du noyau de calcul | Sémantique λ, grades, substitutions et handlers |
| 5 | L5 — Modèles concurrents, temporels et sémantiques voisins | Élevé : borne les garanties de concurrence, temps et faute | L1 à L3 |
| 6 | L6 — Calculs voisins, études de cas et démonstrations comparatives | Moyen à élevé : teste la portée des abstractions et les choix de conception | Lots précédents selon chaque étude |
| 7 | L7 — Frontières, exclusions, bibliographie et consolidation éditoriale | Structurant : évite les revendications indues et rend la spec défendable | Résultats stabilisés de L1 à L6 |

## 3. Lots d'exécution

### L1 — Sémantique des transitions et logique de propriétés μ

Objectif : définir le modèle de transition auquel se rapportent les propriétés
de sûreté, de vivacité, de famine et d'équité, puis déterminer le fragment logique
effectivement utilisé par K7PL.

Travaux :
- L1.1 Définir les configurations, états, labels d'action, transitions internes,
  transitions observables, états terminaux et divergence.
- L1.2 Définir observation, barbe, trace, contexte, bisimulation forte et faible,
  congruence et équivalence observationnelle. Distinguer les relations utilisées
  par la spec au lieu de les traiter comme synonymes.
- L1.3 Fixer la syntaxe du fragment μ : variables propositionnelles, connecteurs,
  modalités, points fixes μ/ν, positivité, environnements et sémantique.
- L1.4 Trancher et justifier quantification sur noms, alternance, spatialité et
  éventuels opérateurs de données. Délimiter les fragments LTL, CTL et CTL* utiles.
- L1.5 Définir sûreté, vivacité, famine, équité faible et équité forte sur les
  transitions. La justice doit être définie sur les événements activables et les
  exécutions, pas seulement nommée.
- L1.6 Raccorder le délai à l'opérateur suivant sur les seuls modèles discrets.
  Traiter séparément toute sémantique à temps dense ou continu.
- L1.7 Déterminer les bornes de décidabilité et les hypothèses de finitude.
  Situer alternance, automates d'arbres et jeux de parité sans inférer une
  équivalence de K7PL non établie.
- L1.8 Réaliser les démonstrations obligatoires : propriétés représentatives,
  modèles de transition, model-checking, contre-exemples et propriété exigeant
  une alternance supérieure.

Livrables : chapitre 6 corrigé ; glossaire formel des relations ; grammaire et
sémantique du fragment ; modèles et fichiers de vérification reproductibles ;
contre-exemples ; tableau des propriétés et hypothèses.

Critère de sortie : chaque propriété revendiquée possède une définition exacte,
un domaine d'interprétation, des hypothèses et une preuve ou un statut ouvert.
Les résultats bornés sont explicitement bornés. Les correspondances temporelles
de type ne sont pas déclarées théorèmes sans preuve.

### L2 — Équivalences et traduction λ vers π

Objectif : déterminer précisément ce que la traduction K7PL vers le π-calcul
préserve, réfléchit et observe.

Travaux :
- L2.1 Fixer le calcul λ de référence pour chaque couche : fragment pur,
  linéaire/affine et polymorphique éventuel. Justifier le choix entre λ simplement
  typé, système F ou fragment propre.
- L2.2 Définir β-réduction, substitution sans capture, évaluation et formes
  normales. Distinguer les propriétés classiques héritées de celles à établir
  sous gradation et concurrence.
- L2.3 Définir la syntaxe et la sémantique π effectivement ciblées : noms,
  restriction, communication, synchronie/asynchronie, LTS, observation,
  congruence et bisimulation faible.
- L2.4 Définir les cinq notions d'égalité/équivalence déjà employées dans K7PL :
  rejeu, identité de Nerode graduée, équivalence comportementale polymorphe,
  relation logique de session et bisimilarité. Établir leurs relations sans
  les fusionner.
- L2.5 Formaliser les critères de Gorla : compositionnalité, invariance par noms,
  correspondance opérationnelle, réflexion de divergence et sensibilité au succès.
  Évaluer chaque critère séparément et préciser les variantes retenues.
- L2.6 Produire un encodage témoin constructeur par constructeur. Pour chaque
  propriété non satisfaite, produire un contre-exemple minimal et qualifier
  l'encodage comme prouvé, conditionnel, partiel ou ouvert.
- L2.7 Démontrer les propriétés du fragment séquentiel : comparer les égalités
  de Böhm et de Lévy–Longo à la bisimilarité en forme normale avide de Lassen ;
  définir des exemples discriminants d'équivalence observationnelle.
- L2.8 Comparer les fragments π typés, linéaires et asynchrones pertinents pour
  le partage de canal et les coûts d'implémentation distribués.

Livrables : définitions d'équivalence ; tableau Gorla ; traduction formelle ;
preuves de correspondance ; contre-exemples ; exemples d'équivalence
observationnelle ; matrice des propriétés préservées.

Critère de sortie : aucune occurrence d'« encodage », de « plongement », de
« préservation » ou d'« équivalence » ne dépasse ce que les critères et les
preuves établissent.

### L3 — Types, sessions, linéarité et calculs de processus constitutifs

Objectif : établir les garanties que la spec attribue aux disciplines de ressources,
aux sessions et aux calculs de processus directement empruntés.

Travaux :
- L3.1 Construire une démonstration complète propositions-as-sessions et une
  traduction d'un terme/session dans le fragment linéaire gradué.
- L3.2 Transformer l'argument d'absence de blocage des sessions en obligation
  prouvable. Définir la simulation requise, conserver le contre-exemple cyclique
  et produire un cas positif et un cas hors fragment.
- L3.3 Comparer sessions graduées, leftover typing et partage de canal. Décider
  explicitement si le partage gradué est repris, adapté ou écarté.
- L3.4 Vérifier les conditions de l'instance psi-calcul revendiquée. Produire
  une instance minimale mécanisée et établir les propriétés effectivement héritées,
  ou un contre-exemple à une condition manquante.
- L3.5 Formaliser le join-calcul retenu : couverture exhaustive, localité,
  déterminisme, coût d'appariement et distinction entre réflexion join et
  homoiconicité des macros.
- L3.6 Démontrer une jonction exhaustive, contrôler le déterminisme, mesurer
  le coût d'appariement et comparer à join reçu.
- L3.7 Distinguer chorégraphie et orchestration, types globaux et états globaux,
  ainsi que les garanties des projections. Démontrer une projection statique
  correcte et un contre-exemple dynamique.

Livrables : preuves de typage et de progrès ; simulation ; exemples de blocage ;
instance psi ; démonstrateur join ; protocole multiparty et contre-exemple ;
tableau des garanties héritées.

Critère de sortie : les garanties d'absence de blocage, de progrès et de
préservation sont associées à des hypothèses explicites et à des preuves.
Une propriété d'un calcul source n'est pas transférée par analogie.

### L4 — Substrat fonctionnel, gradation, effets et contrôle

Objectif : stabiliser le noyau fonctionnel et les mécanismes de calcul qui
conditionnent l'interprétation des couches.

Travaux :
- L4.1 Situer la couche 3 face au λ simplement typé et au système F ; préciser
  la portée et les limites de la paramétricité de Reynolds.
- L4.2 Établir la généalogie des coeffects et des systèmes gradués. Définir
  composition contextuelle, coût temporel et zone comme mode ; démontrer
  un cas distinct de Granule et un cas de coïncidence.
- L4.3 Situer CBPV : adjonction F ⊣ U, thunkabilité et rapport entre suspension
  et grades. Produire la matrice des suspensions licites par grade.
- L4.4 Compléter la théorie des effets algébriques et handlers : Eff, Koka,
  effets à portée, algèbres hefties et condition de factorisation.
- L4.5 Démontrer le monoïde des transformateurs, les formes normales, la
  décidabilité revendiquée et les projections temporelles opposées.
- L4.6 Borner les calculs de contrôle : λμ, λ̄μμ̃, shift/reset et reprise des
  handlers. Démontrer un handler repris au plus n fois, indexé par un grade.
- L4.7 Analyser les substitutions explicites λσ, le contre-exemple de Melliès
  sur la normalisation et l'invariant de portée K7PL. Produire un exemple
  de substitution et de macro sans capture.
- L4.8 Comparer λ de ressources et λ différentiel : multi-ensembles,
  contraction graduée, somme de grades et termes. Démontrer un exemple
  différentiel lié au budget et à la sensibilité quantitative.
- L4.9 Distinguer motif de jonction, motif de filtrage et motif @. Définir
  l'appariement et démontrer les conditions de confluence, déterminisme
  et couverture exhaustive.
- L4.10 Évaluer le κ-calcul et compiler un fragment de trains concaténatifs
  sans abstraction d'ordre supérieur.
- L4.11 Évaluer la compilation sans lieurs par logique combinatoire et
  combinateurs catégoriques. Démontrer un fragment typé vers une machine
  abstraite ; expliciter le lien revendiqué avec la voie Wasm.
- L4.12 Désambiguïser Π dépendant et π processus. Démontrer un grade dépendant
  sous contexte annulé et délimiter explicitement l'absence de calcul λΠ général.

Livrables : définitions opérationnelles et de typage ; preuves ou contre-exemples ;
matrices de grades et de suspension ; programmes témoins ; comparaison aux
systèmes cités ; corrections des chapitres 1 à 5.

Critère de sortie : chaque mécanisme possède une sémantique cohérente avec
les règles de typage. Les propriétés classiques sont redémontrées lorsqu'elles
ne sont pas transportables sous les extensions de K7PL.

### L5 — Modèles concurrents, temporels et sémantiques voisins

Objectif : tester les frontières du modèle K7PL par comparaison avec les
formalismes concurrents qui structurent ses revendications.

Travaux :
- L5.1 Séparer modèle d'acteurs de Hewitt/Agha et modèle industriel Erlang/OTP.
  Définir ou écarter liens, moniteurs, supervision, redémarrage, réception
  sélective et modèle de faute.
- L5.2 Raccorder boîte aux lettres et rejeu aux configurations/réceptionnistes
  d'Agha. Définir l'équité sur transitions et réaliser l'encodage d'un acteur
  K7PL dans π asynchrone sous hypothèses explicites.
- L5.3 Exposer support fini, fraîcheur, équivariance et abstraction nominale.
  Démontrer un nom frais consommé linéairement, sans capture, avec invariant.
- L5.4 Borner l'analogie avec les réseaux de Petri : marquages, tenseur,
  jonction/tir atomique, ordre partiel, pomsets et structures d'événements.
  Produire un dépliage et comparer accessibilité et complexité.
- L5.5 Distinguer délai déterministe et taux exponentiel, TeCCS/TiCCS/TCCS
  et PEPA. Démontrer séparément un délai borné avec automate temporisé/TCTL
  et une estimation de performance PEPA.
- L5.6 Distinguer probabilité interne et non-déterminisme d'ordonnancement.
  Démontrer une élection presque sûre sous tout ordonnanceur, séparée
  des garanties déterministes.
- L5.7 Comparer CCS et CSP : bisimulation forte/faible, image-finitude,
  τ, rendez-vous, alphabet, hiding, divergence et raffinements.
  Produire les exemples de caractérisation modale et de traces/échecs/divergence.
- L5.8 Comparer ambient, autorité ambiante et arène. Démontrer une propriété
  d'isolation/franchissement de frontière ou produire un contre-exemple.
- L5.9 Distinguer fusion de noms de Parrow–Victor et fusion générique.
  Démontrer un exemple lieur unique/fusion globale et analyser localité,
  linéarité et hyperéquivalence.
- L5.10 Définir τ, divergence et équivalence faible ; rendre les pas internes
  d'élaboration/tick inobservables et vérifier les lois τ.
- L5.11 Situer bigraphes, place graph, link graph, RPO et congruence dérivée.
  Démontrer un exemple de dérivation d'équivalence de réécriture.
- L5.12 Comparer CHAM et modèle local K7PL sur une même jonction, avec coût
  d'appariement visible.

Livrables : modèles exécutables ; encodages ; mesures et contre-exemples ;
preuves nominales ; automates temporisés et modèles PEPA ; comparatifs CCS/CSP ;
corpus de tests des frontières de concurrence.

Critère de sortie : les garanties de concurrence, de temps, de probabilité,
de faute et d'isolation sont séparées. Aucun taux n'est présenté comme délai
garanti et aucun résultat probabiliste comme garantie déterministe.

### L6 — Calculs voisins, études de cas et démonstrations comparatives

Objectif : vérifier que les abstractions K7PL sont réellement distinctes des
formalismes voisins et que les études de cas reposent sur des bases explicites.

Travaux :
- L6.1 Comparer destinations/propriété : âges, trous, preuve Coq, grades,
  arènes, obligations et capacités Pony. Démontrer l'unification destination-grade
  sur une écriture vers un trou.
- L6.2 Ancrer l'étude de cas III dans Datalog. Situer point fixe monotone,
  évaluation semi-naïve, négation stratifiée et provenance par semi-anneaux.
  Construire un moteur minimal et comparer naïf/semi-naïf, cas stratifié
  et compte de provenance au budget du solveur.
- L6.3 Nommer les trois raffinements K7PL et leurs relations. Évaluer
  Back/Morgan et raffinement équitable ; distinguer raffinement catégorique.
  Démontrer une simulation préservant l'équité et un contre-exemple sans prémisse.
- L6.4 Déterminer si les diagrammes de cordes sont illustrations ou preuves.
  Si une preuve graphique est revendiquée, établir une composition de
  motifs/sessions et sa cohérence.
- L6.5 Comparer paramétricité graduée et non-interférence séquentielle/
  concurrente par un exemple discriminant.
- L6.6 Comparer la dérivation différentielle d'un programme simple au coût
  et au budget K7PL, si non traitée en L4.8.

Livrables : démonstrateurs des études de cas ; moteurs et scripts reproductibles ;
preuves de raffinement ; exemples diagrammatiques ; tableaux de différences
et de limites.

Critère de sortie : chaque étude de cas identifie son formalisme de référence,
ses hypothèses, ses mesures et ce qu'elle permet réellement de conclure.

### L7 — Frontières, exclusions, bibliographie et consolidation éditoriale

Objectif : supprimer les ambiguïtés restantes et aligner la prose sur les résultats
effectivement établis.

Travaux :
- L7.1 Désambiguïser les emplois de μ, Π/π, σ/Σ/ς, les motifs, CSP,
  restriction/hiding, ambient/autorité/arène, divergence, taux/durée et
  chorégraphie/orchestration.
- L7.2 Dire explicitement que K7PL n'implémente pas le ς-calcul d'objets
  d'Abadi–Cardelli ; distinguer rangées et lentilles ; documenter les rangées
  graduées comme construction propre.
- L7.3 Borner la linéarité comme discipline classique de ressource ; exclure
  toute revendication quantique sans sémantique quantique.
- L7.4 Distinguer les quatre homonymes ρ et ne pas leur attribuer une théorie
  transversale. Décider explicitement si la réécriture de motifs devient normative.
- L7.5 Documenter les absences de fusion, logique combinatoire et autres
  calculs hors périmètre. Une absence n'est pas une opportunité de démonstration.
- L7.6 Compléter et contrôler les références primaires pour chaque filiation.
  Vérifier clés, métadonnées, citations en contexte et absence d'entrées orphelines.
- L7.7 Réviser la prose : aucune formulation conditionnelle ne doit masquer
  une obligation ; aucune parenté ne doit être décrite comme héritage prouvé.
- L7.8 Mettre à jour la matrice de couverture calcul × chapitre × statut × preuve.
- L7.9 Vérifier les critères transversaux : congruence des équivalences,
  coût d'implémentation distribué et compatibilité affine/linéaire.
- L7.10 Publier le dossier de reproductibilité : versions, commandes, artefacts,
  résultats, contre-exemples, limites et liens CI.

Livrables : matrice de couverture complète ; bibliographie vérifiée ; glossaire ;
prose consolidée ; dossier de preuve et de reproductibilité.

Critère de sortie : chaque revendication de la spec est reliée à une source,
une définition et une preuve, ou explicitement marquée comme adaptée,
analogue, conjecturée, conditionnelle, réfutée ou hors périmètre.

## 4. Dépendances et règles d'ordonnancement

- L1 précède toute validation de propriétés, d'équité, de temporalité ou
  d'équivalence comportementale.
- L2 dépend des définitions d'observation, de congruence et de transition de L1.
- L3 dépend de L1 et L2 pour les preuves de progrès, de fidélité et de session.
- L4 peut avancer sur les définitions du noyau λ, mais ses revendications de
  préservation doivent attendre les relations de L1/L2.
- L5 dépend des sémantiques stables des lots L1 à L3 ; les comparaisons
  descriptives peuvent être préparées, mais aucune garantie ne peut être transférée.
- L6 est exécuté après stabilisation des formalismes qu'il compare.
- L7 est consolidé en continu pour les références, mais sa clôture intervient
  après L1 à L6.

Une tâche peut être préparée en parallèle si elle ne dépend pas d'une définition
ouverte. Elle ne peut être déclarée close avant la levée de ses dépendances.
Tout contre-exemple qui invalide une prémisse remonte au lot qui la porte.

## 5. Protocole commun de démonstration

Chaque démonstration doit fournir :
1. Identifiant stable et question précise.
2. Énoncé formel, domaine, hypothèses et conventions.
3. Référence primaire et justification de son emploi.
4. Artefact minimal : preuve Lean, modèle de transition, modèle TLC,
   programme, test différentiel ou exemple analytique reproductible.
5. Version des outils, commande exacte et données d'entrée.
6. Résultat attendu, résultat observé et statut.
7. Contre-exemple ou analyse des limites, y compris les hypothèses non satisfaites.
8. Lien vers les fichiers, commit et exécution CI.
9. Conséquence documentaire : phrase ajoutée, corrigée, restreinte ou retirée.

Une preuve Lean, un model-checking borné, un test d'exécution et une preuve
de raffinement sont des catégories distinctes. Les résultats ne sont pas
substituables les uns aux autres.

## 6. Garde-fous de réalisation

- Aucune tâche de ce plan n'est exécutée par son ajout à la PR.
- Aucun statut de la spec n'est changé sans artefact et revue du résultat.
- Les modifications de la spec sont réalisées par lots atomiques, après validation
  des définitions et des critères de sortie du lot correspondant.
- Les résultats négatifs sont conservés : un contre-exemple est un livrable,
  pas un échec à dissimuler.
- Les références sont vérifiées sur les sources primaires ; les notices
  bibliographiques ne servent pas de preuve d'une propriété mathématique.
- Les démonstrations destinées à l'architecture Lean cible sont coordonnées
  avec la PR #350 sans introduire K ou TLC comme dépendance pérenne.
- Chaque lot se termine par compilation, tests pertinents, revue du diff,
  mise à jour de la matrice et vérification CI.

## 7. Correspondance avec l'inventaire calcul par calcul

La feuille de route liée reste le registre exhaustif des tâches et des calculs.
La correspondance de pilotage est la suivante :

- L1 : μ-calcul modal, temporalité, logique de propriétés, CCS/Hennessy–Milner
  pour les relations modales et équivalences.
- L2 : λ-calcul, π-calcul, critères de Gorla, équivalences, logique combinatoire
  pour la compilation sans lieurs.
- L3 : logique linéaire, sessions dyadiques et graduées, psi-calculs,
  join-calcul, sessions multiparty et chorégraphies.
- L4 : λ simplement typé/F, coeffects et modes, CBPV, effets algébriques,
  λμ, λσ, λ différentiel, pattern calculus, κ, Π dépendant.
- L5 : acteurs/OTP, nominal, Petri, calculs temporisés et stochastiques,
  probabilistes, CCS, CSP, ambients, fusion, τ, bigraphes et CHAM.
- L6 : destinations/propriété, Datalog, raffinements, diagrammes de cordes,
  paramétricité et non-interférence.
- L7 : ς-calcul d'objets, calculs quantiques, ρ-calculs, absences et exclusions,
  homonymies, bibliographie et synthèse transversale.

Cette correspondance ne supprime aucune tâche de la feuille de route.
En cas de divergence, les tâches détaillées de l'inventaire sont conservées
et le plan est mis à jour par une modification explicite, jamais par omission.

## 8. État initial

- Plan d'exécution : rédigé, en attente de validation de l'auteur.
- Feuille de route détaillée : 93 tâches ouvertes relevées au moment de la planification.
- Lots L1 à L7 : non commencés.
- Aucune preuve ou correction supplémentaire n'est réputée réalisée.
- Prochaine action autorisée : revue et arbitrage du plan par l'auteur.
