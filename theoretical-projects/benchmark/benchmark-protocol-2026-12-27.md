<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Benchmark protocol, 27 December 2026 (record)

This file keeps, as received, « K7PL, protocole de benchmark », dated 27 December 2026, which the author
shared on 31 December 2026. It sets out the full protocol, without thresholds, rankings or measures.

The text is kept in French, its original language, and is not edited. It is not normative and records no decision. It was prepared for the author by a third-party assistant, as the author reports; its author is not recorded here. The research reports and work files it draws on are not in the repository. It reads the specification at commit `915c6d6c` of #352 (27 December 2026), which #352 has since moved past; [the study](README.md#repository-facts-rechecked) rechecks what it says about the repository.

Read it with three warnings:

- **Its quotations of the specification are not verbatim.** A mechanical substitution replaced « O(1) »
  by « en temps constant », « P3 » by « le postulat visé » and « Phase 8 » by « la phase nommée »,
  which leaves « en en temps constant » and « la la phase nommée » in the text. Quote the specification,
  not this record.
- **The falsifications of the 80 constituents were drafted by the assistant**, and its tag
  « [Choix d'auteur] » also marks options the assistant proposed. No choice of the author on the
  benchmark is recorded in the repository.
- Two constituent names contain a vertical bar (« Δ ⊢ t : A | E », « {x : T | p} »), which breaks the
  Markdown table rows they are in.

---

# K7PL, protocole de benchmark

Statut : protocole complet prêt à auditer et à appliquer, rédigé le 27 décembre 2026, sans seuil numérique arrêté, sans classement de langages, sans mesure rapportée, les seuils et le choix final des langages restant en dernier selon l'ordre arrêté par Cyprien.

[Choix d'auteur] Ordre de construction : méthode d'abord, discriminants ensuite, seuils et langages en dernier, architecture du test avant comparateurs, comparaison menée par nous-mêmes sur des charges écrites et mesurées par nous.

## 1. Objet et assertion ultime

[Choix d'auteur] Le benchmark valide ou falsifie les objectifs projetés par la spécification de K7PL, assertion ultime de la spec sur tout ce qu'elle projette de résoudre, et non une position dans un classement de langages.

[Fait documenté] Les trois axes d'origine sont la performance bas niveau, native et parallèle, la sûreté de la mémoire sans ramasse-miettes ni comptage de références, et la résilience par exécution durable et isolation effective, la vérification formelle restant un moyen au service de ces axes et non un quatrième axe.

[Inférence] L'assertion ultime est la conjonction des trois axes tenus ensemble dans un seul langage, sur des charges communes, sans contournement hors langage qui déplacerait un axe vers une bibliothèque, un superviseur externe ou une discipline manuelle non déclarée.

[Choix d'auteur] Falsification globale : la conjonction tombe si un axe ne tient que par contournement hors langage, si la sûreté mémoire exige un collecteur ou un comptage non déclaré dans le régime mesuré, si la durabilité exige un journal applicatif hors du modèle, ou si le parallélisme natif exige de renoncer à l'isolation ou à la reprise sur la même charge.

[Inférence] Preuve formelle, vérification bornée et validation empirique restent trois natures distinctes : un benchmark ne prouve pas, une preuve ne mesure pas un coût, une vérification bornée ne vaut que dans ses bornes, et chaque discriminant du présent protocole déclare sa nature de validation.

## 2. Périmètre et non-objectifs

[Choix d'auteur] Périmètre : charges par axe, charges communes tenant les trois axes, discriminants dérivés des assertions de la spec et des lemmes constituants, comparateurs témoins à biais déclaré, campagne en phases avec critères de sortie.

[Choix d'auteur] Non-objectifs : aucun classement de langages, aucun score unique entre axes, aucune revendication de performance absolue avant fragment exécutable stabilisé, aucune équivalence de conjonction avec un comparateur, aucun seuil posé avant les discriminants.

[Fait documenté] La matrice de généalogie compte mille six cent cinquante-cinq cellules sur soixante-dix-sept langages et quatre-vingts lemmes, couvert trente et une, partiel huit cent cinquante-cinq, absent vérifié quatre cent neuf, inconnu deux cent neuf, non applicable cent cinquante et une, et aucun langage codé ne couvre la conjonction des trois axes.

[Inférence] L'annexe de généalogie présente d'où viennent les inspirations, lemme par lemme, et sert au choix raisonné des comparateurs d'ensemble ou locaux, jamais à un score de proximité converti en rang.


## 3. Architecture du dispositif

## Architecture en sept objets

L'architecture décompose le dispositif en sept objets distincts, chacun auditable et contestable indépendamment des autres, la chaîne se lisant de haut en bas comme production d'un chiffre et de bas en haut comme chaîne de contestation.

### Objet premier, la revendication

Chaque fiche de test porte une revendication falsifiable par axe, écrite avant exécution, avec hypothèse sur le mécanisme, métrique primaire unique, base de comparaison nommée, condition de falsification et mention explicite de ce que le test ne mesure pas, cette mention bornant la revendication autorisée par le résultat.

Le précédent qui ancre cet objet est double, Hoefler et Belli pour la base nommée, la justification de tout sous-ensemble rapporté et la documentation de tous les facteurs variables, et le chaos engineering décrit par Basiri et ses coauteurs pour l'hypothèse d'état stable formulée avant injection de faute et comparée à un groupe témoin non perturbé.

La limite du précédent est nette : aucun des deux ne dit quelle revendication un langage sans fragment exécutable stabilisé peut porter, donc les premières revendications porteront sur des mécanismes et des courbes prédites, pas sur un niveau de performance absolu.

Un test est discriminant quand une hypothèse précise sur le mécanisme visé prédit une courbe, un ordre ou une rupture, et quand le résultat contraire reste observable, un temps unique sur un programme unique confondant l'algorithme, le compilateur, l'allocateur, le placement mémoire, la fréquence du processeur et la qualité de l'implémentation de référence.

### Objet deuxième, la charge

La charge est un couple programme et entrées indissociable, caractérisé avant mesure sur les dimensions qui comptent pour l'axe, livré avec l'axe servi, le comportement visé, les candidats écartés et leurs raisons, une date de péremption et une revalidation périodique.

Les précédents sont Eeckhout, Vandierendonck et De Bosschere pour la couverture de l'espace de comportement par sélection raisonnée plutôt que commode, DaCapo et sa refonte Chopin pour la caractérisation multidimensionnelle sans score unique, PARSEC pour la caractérisation préalable des charges parallèles et SPLASH dans sa version corrigée pour la leçon inverse, une suite vieillit par ses hypothèses de synchronisation et un résultat sur une charge entachée de courses mesure le bogue.

La limite du précédent tient au domaine de K7PL, encore en construction : la représentativité des étalons relèvera longtemps d'un argument d'auteur explicite et révisable plutôt que d'une propriété mesurée, et cet argument fera partie de la fiche.

Toute réduction de charge déclare ce qu'elle préserve et ce qu'elle détruit par axe, car une charge mémoire raccourcie peut supprimer précisément le régime de pression qui discrimine les stratégies, et aucune technique de réduction ne satisfait à la fois représentativité, durée courte, utilisabilité et non-divulgation selon Van Ertvelde et Eeckhout.

### Objet troisième, le harnais

Le harnais exécute, répète, chronomètre, valide la sortie à chaque itération chronométrée, rend le résultat observable par un puits explicite contre l'élimination de code mort et conserve les données brutes avec les métadonnées machine en format versionné.

Les précédents sont DaCapo pour les rappels par itération et la validation de sortie, le Benchmarks Game pour la sortie attendue contrôlée avant mesure et les données brutes téléchargeables, la suite de tests de LLVM pour les sorties de référence avant les temps, MLPerf pour la séparation entre exécutions de performance et exécutions d'exactitude, et les harnais JMH, Criterion.rs, Google Benchmark et Go pour leurs puits explicites respectifs nommés Blackhole, black_box, DoNotOptimize et ClobberMemory, b.Loop.

La limite du précédent est l'instrumentation propre à K7PL : aucun harnais existant ne connaît les compteurs de la discipline mémoire sans ramasse-miettes ni comptage de références ni ceux de la reprise, copies forcées, destructions et octets de journal par opération utile, donc le harnais K7PL empruntera la discipline et écrira ses compteurs.

Adopter un harnais ne donne aucun protocole de publication, adopter une suite ne donne aucune règle de décision statistique et entrer dans un classement expose à une interprétation que le protocole sous-jacent ne soutient pas toujours, donc l'ordre d'emprunt défendable est protocole écrit d'abord, harnais ensuite, charges propres ensuite, classement jamais sans protocole qui le borne.

### Objet quatrième, le protocole d'exécution

Le protocole d'exécution fixe la hiérarchie des répétitions, invocations indépendantes et reconstructions d'abord, itérations internes ensuite, le traitement des phases, démarrage, transitoire et régime stable testés sur la série complète, l'hygiène d'environnement écrite, machine épinglée, ordre randomisé ou apparié, caches chauds ou purgés selon la question, et les balayages de variable qui traversent au moins un point de rupture attendu.

Les précédents sont Kalibera et Jones pour la hiérarchie des variances, Barrett et ses coauteurs ainsi qu'Antoch et ses coauteurs pour le régime non supposé, pyperf pour les processus frais et la calibration à durée cible, LNT et Google Benchmark pour l'hygiène d'environnement, BenchExec pour la purge des caches et l'exclusion de la première mesure, et les suites par axe pour les balayages en travailleurs, taille, grain, budget mémoire et longueur de journal.

La limite du précédent porte sur les constantes non maîtrisables, fréquence turbo, voisins de machine virtuelle et placement NUMA, qui seront déclarées comme limites dans la fiche quand la machine ne permet pas de les tenir, au lieu d'être passées sous silence.

### Objet cinquième, la statistique

La règle statistique est fixée avant mesure : estimateur déclaré par métrique selon la question, taille d'effet avec intervalle comme forme normale du résultat, ratios agrégés en moyenne géométrique ou médiane avec intervalle, temps absolus publiés, valeurs extrêmes comptées et montrées sans retrait, percentiles de latence jamais moyennés entre instances.

Les précédents sont Fleming et Wallace ainsi que Smith pour l'agrégation, Chen et Revels pour le choix d'estimateur en environnement bruyant, Criterion.rs, pyperf et benchstat pour la décision déclarée avant mesure, YCSB pour l'interdiction de moyenner des percentiles et la fusion d'histogrammes, et Dean et Barroso pour la queue de distribution comme phénomène.

La limite du précédent est le choix des constantes statistiques du protocole K7PL, seuil de bruit, niveau de confiance et statistique primaire par axe, qui relèvent d'un arbitrage d'auteur éclairé par ces précédents et non déduit d'eux, et les valeurs par défaut des harnais ne se reprennent pas sans justification propre.

### Objet sixième, la divulgation

Chaque chiffre publié porte sa version de protocole, sa configuration complète, ses réglages, ses constantes non maîtrisables, son niveau de répétabilité, de reproductibilité ou de réplicabilité atteint et son étiquette, résultat conforme, résultat dérivé ou résultat non vérifié, avec interdiction de comparaison croisée entre étiquettes.

Les précédents sont SPEC pour la divulgation obligatoire et la distinction entre configuration de base à mêmes réglages pour toutes les charges et configuration de pointe à réglages par charge divulgués, TPC pour le rapport complet et l'étiquetage des dérivés, MLPerf pour la version de protocole portée par chaque chiffre et l'étiquette non vérifiée, et Renaissance pour l'avertissement écrit sur les défauts, l'inventaire public de validation et de non-validation et la note d'impact performance des mises à jour de dépendances.

La limite du précédent est l'audit externe, hors de portée et hors de propos à cette échelle : la relecture croisée documentée avant publication tient lieu de contrôle, et son absence éventuelle se déclare au lieu de se compenser en silence.

### Objet septième, l'artefact

L'artefact de benchmark, sources, scripts, configuration, données brutes, analyse, graines et versions épinglées, est un livrable du protocole au même titre que les chiffres, versionné, à identifiant pérenne quand la publication l'exige et réexécutable par un tiers sans connaissance orale du dispositif.

Les précédents sont Collberg et Proebsting pour le coût de l'absence d'artefact, Hermann, Winter et Siegmund ainsi que Winter et ses coauteurs pour les critères de qualité, LNT pour le suivi longitudinal de régression sur machine stable plutôt que le classement, et les suites durables STREAM, NAS, DaCapo et Graph500 pour les règles d'exécution publiques, les classes de taille nommées et le format de sortie stable.

La limite du précédent est le coût de possession, qui fait partie de l'architecture : une suite que personne ne peut relancer, faute de machine, de graine, de version épinglée ou de temps, cesse de falsifier quoi que ce soit, donc le nombre de charges et de comparateurs se dimensionne sur le coût de possession réel d'un petit projet.

Le régime de vie du dispositif suit la boucle mesurer, expliquer, tester, améliorer, où un écart saillant sans explication testée bloque la revendication correspondante au lieu d'être publié tel quel, et où la suite d'étalons est elle-même testée comme un programme, cette boucle valant comme signal de méthode et non comme standard établi, sa source récente restant une prépublication sans relecture par les pairs vérifiable.

## Charges par axe et charges communes

### Charges de l'axe parallélisme bas niveau

La caractérisation préalable couvre ensembles de travail, localités, partages de données, synchronisations et trafics hors puce, à la manière de PARSEC, et chaque charge déclare le mécanisme qu'elle stresse avant tout temps publié.

Le balayage fait varier une variable à la fois, nombre de travailleurs à problème fixe, taille du problème à travail par travailleur fixe, taille de grain à travail total fixe, degré de partage des données, espacement des données chaudes, placement NUMA, asymétrie de charge entre travailleurs et taille de l'ensemble de travail au franchissement des niveaux de cache, chaque balayage traversant au moins un point de rupture attendu.

Les constantes tenues sont l'algorithme et la quantité de travail vérifiée par l'oracle, les données d'entrée et leur placement initial, la précision numérique, l'affinité et la distinction entre travailleurs physiques et logiques, la fréquence et la politique d'énergie quand la machine le permet, l'allocateur et les paramètres de gestion mémoire, la version du compilateur et ses options.

Le plafond de bande passante mémoire mesuré sur la même machine, à la manière de STREAM, borne l'interprétation des noyaux bornés par la mémoire, et les classes de taille nommées, à la manière des NAS Parallel Benchmarks, empêchent le problème de grandir en silence pendant un balayage en travailleurs.

### Charges de l'axe mémoire sans ramasse-miettes ni comptage de références

La caractérisation préalable couvre taux d'allocation, distribution des durées de vie, taux de survie à la phase, taille des objets, mutation de pointeurs, taille du vivant mesuré, degré de partage et de cycles dans le graphe d'objets et motif d'allocation et de libération produisant de la fragmentation.

Le balayage fait varier le budget mémoire en multiple du vivant, le taux d'allocation à travail utile constant, la distribution des durées de vie, la taille des objets, le taux de mutation de pointeurs, le partage entre travailleurs, le motif de fragmentation et la profondeur des structures libérées en cascade, le balayage du budget traversant la zone où la courbe temps et espace se courbe.

Les constantes tenues sont le travail utile vérifié par l'oracle, le volume total alloué, le vivant maximal mesuré et non supposé, la taille de page et la politique de pages transparentes quand elle est réglable, l'allocateur système et le nombre de travailleurs, sauf fiche d'interaction déclarée.

Les phases construire, parcourir et libérer sont chronométrées séparément, ce qui corrige le défaut documenté de GCBench, test de sanité pour développeurs de collecteurs qui construit des arbres sans les parcourir après construction, de sorte qu'un bon résultat de cette forme n'autorise aucune revendication sur le coût d'usage des données, la localité et le coût d'accès étant supprimés par construction.

L'absence de ramasse-miettes et de comptage de références ne donne aucun avantage de performance par principe : Blackburn, Cheng et McKinley montrent que les bénéfices de localité de l'allocation contiguë dominent souvent les coûts de collection des collecteurs générationnels face à l'absence de collection, et Hertz et Berger quantifient le compromis temps et espace en courbe, un point unique choisi librement pouvant inverser la conclusion entre les stratégies.

La revendication sans ramasse-miettes ni comptage de références se falsifie par trois prédictions séparément testables, absence de pause de collecte, absence de coût par mutation partagée et empreinte bornée par le vivant plus la fragmentation.

### Charges de l'axe résilience, exécution durable et isolation

La charge se décompose en charge utile et charge de fautes déclarées séparément, à la manière de Frisbee décrit par Nikolaidis et ses coauteurs, les fautes étant classées selon leur effet immédiat sur l'état du système et non seulement selon leur nature technique.

Le balayage fait varier le type de faute, arrêt brutal, arrêt propre, partition, délai, corruption et décalage d'horloge, l'instant d'injection dans le cycle de vie, avant acquittement, après acquittement et pendant la reprise, le taux et la durée des fautes, la taille de l'état et la longueur du journal au moment de la faute, la charge pendant la faute et le rayon d'impact, une unité isolée, un groupe ou un nœud.

Le balayage de la longueur du journal est le discriminant propre de l'exécution durable, car il sépare un coût de reprise constant d'un coût croissant avec l'historique, et le coût asynchrone différé entre dans le champ mesuré, à la manière de Speedometer, au lieu de s'arrêter à l'accusé de réception.

Les constantes tenues sont la charge et les invariants vérifiés par l'oracle, la sémantique d'acquittement déclarée, la politique de synchronisation sur disque, le facteur de réplication quand il existe, la stratégie et l'intensité de supervision avec leur fenêtre, la version du code et la graine quand la simulation est déterministe.

La sémantique d'acquittement est la constante la plus souvent tue : une écriture acquittée avant synchronisation peut être perdue sans violer une promesse faible, et la fiche nomme la promesse qu'elle vérifie, l'oracle externe jugeant l'historique observable par les clients et distinguant écriture acquittée, écriture perdue et écriture au sort inconnu, à la manière de Jepsen et de son vérificateur Elle.

Les voisins d'une unité fautive sont instrumentés, car un test d'isolation sans mesure du prix payé en copie, en empreinte par unité isolée et en dégradation des unités saines pendant la faute ne discrimine rien, leçon tirée du modèle d'acteurs de la machine virtuelle BEAM où l'isolation et la collecte par processus s'échangent contre la copie des messages, avec une exception comptée par références pour les grands binaires.

### Charges communes et interactions entre axes

La fiche commune, valable pour les trois axes, tient en neuf mentions : revendication visée, hypothèse sur le mécanisme, variable balayée et points de rupture attendus, constantes et constantes non maîtrisables, oracle de correction, métrique primaire, métriques de diagnostic, condition de falsification écrite avant l'exécution, coût de possession et date de péremption de la charge.

Deux contrôles négatifs protègent chaque axe : retirer le mécanisme visé, par exemple un seul travailleur, une allocation qui ne s'échappe pas ou une panne injectée hors charge, et vérifier que l'effet mesuré disparaît, puis conserver le mécanisme en dégradant volontairement un paramètre, granularité trop fine, budget mémoire trop petit ou journal trop long, et vérifier que la mesure réagit dans le sens prédit.

Les trois axes interagissent, une pause de collecte dégrade la latence de queue parallèle, la copie d'isolation consomme la bande passante mémoire, la journalisation de durabilité ajoute des écritures au chemin critique et la reprise après panne rejoue du travail qui alloue, donc un petit nombre de fiches d'interaction déclarées croise deux variables, par exemple pression mémoire et nombre de travailleurs ou longueur de journal et charge pendant la reprise, avec les mêmes mentions et le même oracle.

Le noyau d'abstractions comparable et les règles de portage se définissent avant tout code de comparaison, d'après Are We Fast Yet et Marr, Daloze et Mössenböck, en déclarant hors champ ce qui n'est pas comparé, le noyau K7PL devant couvrir parallélisme, allocation et libération, reprise et isolation là où le noyau objets et fermetures existant s'arrête.

## Métriques

### Règles communes aux métriques

Chaque fiche porte une métrique primaire unique qui porte le verdict, les métriques secondaires servant au diagnostic et non au verdict, ce qui empêche de choisir après coup la mesure qui flatte le résultat.

Les métriques non temporelles siègent au premier rang dans le même format que le temps, allocations, pic mémoire et latences de queue, car pour la mémoire sans ramasse-miettes ni comptage de références et pour la reprise après panne ces compteurs décideront avant le temps, ou contre lui.

Aucun score unique ne fusionne les trois axes, chaque axe gardant sa métrique primaire propre, et toute agrégation transversale ultérieure relèvera d'un choix d'auteur explicite avec pondérations publiées, jamais d'un défaut d'outil, Fleming et Wallace ayant établi que la moyenne arithmétique de résultats normalisés produit des conclusions incohérentes selon la normalisation choisie alors que la moyenne géométrique de ratios est invariante au choix de la référence.

### Métriques de l'axe parallélisme

Les métriques primaires candidates, une par fiche, sont le temps de résolution à travail fixe, le débit à latence bornée par un percentile déclaré, l'efficacité parallèle rapportée à ses deux bases, relative et absolue, la fraction du plafond de bande passante atteint pour les noyaux bornés par la mémoire et le débit normalisé par le travail réel pour les parcours irréguliers.

Les métriques de diagnostic sont l'utilisation processeur, le temps d'attente de synchronisation, les défauts de cache, la bande passante mesurée, le déséquilibre entre travailleurs rapporté en distribution et en percentile élevé plutôt qu'en moyenne, la fraction séquentielle expérimentale et l'énergie par unité de travail quand l'instrumentation existe.

Le débit se rapporte à percentile de latence fixé avec distribution publiée, car un débit moyen peut s'acheter par sacrifice de la latence de queue, et le temps séquentiel de référence accompagne toute accélération, car une base séquentielle lente ou un programme à un travailleur handicapé par le surcoût parallèle gonfle l'accélération sans rien mesurer du langage.

### Métriques de l'axe mémoire

Les métriques primaires candidates sont la courbe du temps en fonction du budget mémoire rapporté au vivant mesuré et son front de compromis, la latence applicative aux percentiles élevés sous pression mémoire, l'empreinte résidente rapportée au vivant et le délai de récupération entre la mort d'un objet et la réutilisation effective de sa mémoire.

La latence applicative est la métrique primaire et la pause du collecteur, quand un collecteur existe chez un témoin, une métrique de diagnostic, car les deux peuvent diverger quand le travail de collecte concurrence le programme, distinction établie par Cai, Blackburn, Bond et Maas.

Les métriques de diagnostic sont le débit d'allocation, la distribution des pauses, la fragmentation interne et externe rapportée séparément de l'empreinte, le nombre d'opérations de comptage par mutation quand un comptage existe, les défauts de page, le volume alloué mesuré contre l'élimination d'allocation par le compilateur et la localité mesurée par défauts de cache sur un parcours postérieur à la construction.

La mémoire virtuelle ou réservée ne se rapporte pas à la place de la mémoire résidente, le vivant ne se suppose pas, et la libération en cascade d'une structure profonde se mesure dans la fenêtre chronométrée avec sa distribution de latence, car le coût déterministe peut se concentrer en un pic qu'un collecteur amortirait.

### Métriques de l'axe résilience

Les métriques primaires candidates, une par fiche, sont les violations d'invariant comptées par l'oracle, le travail acquitté perdu, les effets externes dupliqués comptés par un témoin externe, le temps de reprise décomposé en détection, redémarrage, rejeu et rattrapage, et le débit utile avec la latence de queue pendant la faute rapportés à l'état stable témoin.

Le temps de reprise se mesure jusqu'au retour à l'état stable, débit et latence du témoin, et non jusqu'au premier signe de vie du processus redémarré, car un système rapide à redémarrer mais lent à rejouer et un système lent à détecter mais sans rejeu ont le même total et des remèdes opposés.

La taxe de résilience en régime sain complète le tableau, débit et latence sans faute avec journalisation et isolation actives, octets de journal par opération utile et amplification de reprise en octets relus par octet utile, rapportés au même programme sans ces mécanismes quand la désactivation est possible.

Les métriques de diagnostic sont le nombre de redémarrages et les escalades de supervision, le retard des files de messages, l'empreinte par unité isolée et le comportement de queue pendant l'incident par fenêtre courte, une moyenne sur longue fenêtre diluant l'indisponibilité.

## Protocole d'exécution

La répétition a une hiérarchie : Kalibera et Jones décomposent la variance en niveaux, entre invocations du processus, entre itérations dans une invocation et entre constructions du binaire, la variance entre invocations dominant souvent, de sorte que répéter des itérations dans un seul processus donne une précision illusoire et que le budget de répétition se dépense d'abord en invocations indépendantes et en reconstructions.

Aucun étalon ne suppose un régime établi : Georges, Buytaert et Eeckhout plaident pour quantifier séparément démarrage et régime établi avec intervalles de confiance, Barrett et ses coauteurs montrent par détection de points de changement que beaucoup de couples charge et machine virtuelle n'atteignent jamais un régime établi stable, et Antoch et ses coauteurs décrivent des segments de régime stable séparés par des changements brusques, donc l'existence et la stabilité du régime se testent sur la série temporelle complète publiée avec les résultats et un étalon sans régime stable se rapporte comme tel plutôt que résumé par une moyenne.

L'environnement est une variable et non un décor : Mytkowicz et ses coauteurs montrent que modifier un aspect apparemment anodin du dispositif, taille de l'environnement, ordre d'édition de liens, voire nom d'utilisateur Unix via l'alignement mémoire, peut déplacer les performances de façon substantielle et produire des conclusions fausses sans rien faire d'évidemment incorrect.

Tout facteur connu comme influent, alignement, disposition mémoire, variables d'environnement, placement, fréquence et voisinage, est enregistré dans l'artefact, puis randomisé, varié systématiquement ou apparié entre contrôle et traitement, jamais figé en silence, Curtsinger et Berger montrant avec STABILIZER la voie de la re-randomisation en cours d'exécution et Laaber, Scheuner et Leitner montrant que contrôle et traitement sur les mêmes instances en ordre randomisé rendent détectables des écarts que le bruit d'instance masquerait autrement.

Les chiffres de référence viennent de matériel caractérisé plutôt que d'instances anonymes, la calibration à durée cible évite de chronométrer du bruit d'horloge, et la validation de sortie à chaque itération chronométrée rend impossible le gain d'un programme faux, tronqué ou non durable contre un programme correct.

Le suivi longitudinal de régression sur machine stable prime sur la publication de classements, modèle LNT, base de comparaison Criterion.rs et comparaison pyperf, un petit projet gagnant plus à détecter ses propres régressions qu'à se classer contre des implémentations mûres sur des charges étrangères.

## Statistiques

L'estimateur se déclare par métrique selon la question, minimum pour le coût intrinsèque sans interférence, médiane et percentiles élevés pour le comportement vécu, Chen et Revels ayant montré comment le choix d'estimateur change la réponse en environnement bruyant, et Smith ayant montré que moyenne arithmétique des temps, moyenne harmonique des débits et moyenne géométrique des ratios ne répondent pas à la même question.

La taille d'effet avec intervalle est la forme normale du résultat, un verdict de significativité sans grandeur ne suffisant pas, avertissement porté par benchstat, et la règle de décision se fixe avant mesure à la manière de pyperf, de Criterion.rs et de benchstat, sans reprise de leurs constantes par défaut.

Les valeurs extrêmes sont comptées et montrées sans retrait, à la manière de pyperf et de Criterion.rs, la détection avec remédiation d'hyperfine restant une variante déclarée, car pour la résilience la queue de distribution est souvent le phénomène et non le bruit, Dean et Barroso ayant établi que les percentiles extrêmes de latence dominent l'expérience dès qu'une requête se déploie en éventail.

Les percentiles de latence ne se moyennent jamais entre instances, processus, machines ou reprises après panne, YCSB imposant la fusion d'histogrammes entre instances clientes, et les temps absolus accompagnent tout ratio agrégé en moyenne géométrique ou en médiane avec intervalle.

Georges, Buytaert et Eeckhout montrent que des méthodologies sans analyse statistique du non-déterminisme peuvent inverser les conclusions, et Hoefler et Belli comme van der Kouwe et ses coauteurs documentent la fréquence des fautes de benchmark en calcul parallèle et en sécurité des systèmes, donc la grille d'auto-audit publiée avec chaque campagne, base inadaptée, charge non représentative, paramètres favorisant un système et résultats sélectionnés, fait partie du dispositif et non de sa présentation.

## Divulgation et biais déclarés

La version de protocole est écrite avant la première mesure revendiquée et portée par chaque chiffre, d'après les rounds MLPerf et les versions TPC et SPEC, car un chiffre sans version de protocole devient incomparable dès que le protocole bouge, et le protocole bougera.

La distinction entre configuration de base à mêmes réglages pour toutes les charges et configuration de pointe à réglages par charge divulgués, d'après SPEC, rend l'ajustement au test visible, et l'interdiction de reconnaître le benchmark et d'optimiser sur les entrées, clauses SPEC et MLPerf, se reprend en remplaçant l'audit externe par une relecture croisée documentée.

La séparation entre résultat conforme, résultat dérivé et résultat non vérifié, avec étiquetage obligatoire et interdiction de comparaison croisée, d'après le Fair Use de TPC et la discipline de publication de MLPerf, protège les explorations rapides sans les laisser contaminer les revendications, et aucun chiffre maison ne se compare à une référence d'un autre protocole.

Le protocole définit ses propres termes, répétabilité à dispositif identique, reproductibilité par un tiers sur le même matériel et réplicabilité sur matériel différent, attache à chaque résultat le niveau effectivement atteint et juge l'artefact sur disponibilité durable, documentation, complétude, cohérence avec les revendications et réutilisabilité, Collberg et Proebsting ayant mesuré la rareté des résultats répétables sans artefacts partagés et constructibles.

L'impact performance possible de chaque mise à jour de dépendance et l'inventaire de validation charge par charge se documentent, à la manière des notes Renaissance et de la caractérisation DaCapo, car avec le compilateur, les oracles et les bibliothèques qui bougent, une dérive de chiffre sans note de cause devient vite ininterprétable, et les ruptures de série par transition d'outillage se notent avec versions, commits et format de données épinglés.

### Biais de ramasse-miettes et de comptage de références, déclaration obligatoire

Chaque système mesuré, K7PL compris, porte quatre mentions dans sa fiche : mécanisme de récupération exact, coût par mutation, régime de budget mémoire et maturité de l'implémentation, car l'étiquette ramasse-miettes ou comptage de références ne suffit pas à identifier un biais, Bacon, Cheng et Rajan ayant montré que traçage et comptage de références sont des duaux et que les collecteurs performants des deux familles sont des hybrides, comptage différé d'un côté et collecte générationnelle de l'autre.

La fiche nomme donc le mécanisme exact, traçage générationnel, traçage conservatif, collecte par processus, comptage différé, hybride à nurserie copiante et espace mature compté, barrières d'écriture ou de lecture, et le régime de budget auquel la mesure se fait, un système dit sans ramasse-miettes mais à comptage de références atomique portant un coût par mutation partagée qui apparaît dans l'analyse et non dans une note de bas de page.

Le contraste de sensibilité identifie le biais plutôt qu'un temps moyen : faire varier le taux de mutation de pointeurs et le partage entre travailleurs discrimine le comptage, auquel un traçage générationnel réagit différemment, et faire varier le budget mémoire discrimine le traçage, dont le coût suit la courbe temps et espace.

Les témoins entrent dans le dispositif comme témoins à biais identifié, chacun éclairant un mécanisme, et non comme entrées d'un classement : la question posée à un témoin est ce que son biais rend visible chez K7PL, jamais qui gagne, et deux régimes d'étalons nommés se distinguent, abstractions communes pour l'efficacité d'exécution et étalons idiomatiques par langage pour ce que chaque langage permet réellement, d'après Marr, Daloze et Mössenböck.

Dans le périmètre Lisp et Scheme-like examiné, deux témoins seulement sont sans ramasse-miettes ni comptage de références, à prix opposés : Carp, propriété et types linéaires avec compilation vers C, projet de recherche assumé sans concurrence supportée dans le langage, et Bone Lisp, régions explicites et valeurs immuables dans un interpréteur, prototype bêta à maintenance récente non vérifiée, témoins positifs extrêmes de l'axe mémoire dont le prix en expressivité et en maturité fait partie de la fiche.

LFE sur la machine virtuelle BEAM est le seul modèle de résilience intégrée fort du périmètre, supervision OTP, tas par processus, ramasse-miettes générationnel copiant par processus, comptage de références limité aux grands binaires et messages copiés entre processus, la durabilité restant applicative, et il sert de témoin de l'échange isolation contre copie sans que des résultats BEAM se reprennent comme résultats LFE ni que la durabilité absente du langage soit prêtée au témoin.

Clojure sur la machine virtuelle Java, Common Lisp sous SBCL, Guile, Racket, Chez Scheme, Gambit et CHICKEN Scheme, Janet et TXR Lisp portent chacun un ramasse-miettes traçant de nature différente, générationnel copiant, conservatif, par processus, hybride marquage et copie, ou collecte par continuation, et des biais de runtime distincts, compilation dynamique et échauffement, déclarations de type et niveau d'optimisation, options de construction décisives chez Gambit, code-octet chez Janet et TXR, leurs contrôles associés, démarrage et régime séparés, collecteur et tas publiés, octets alloués par opération et options de construction publiées avec chaque mesure, rendant le biais visible au lieu de le laisser décider du résultat.

OCaml porte un ramasse-miettes générationnel, mineur copiant par domaine et majeur partagé, des domaines parallèles à mémoire partagée, des statistiques fines du collecteur et, avec les modes affinité, unicité et localité, une allocation sur pile et une mise à jour en place réduisant les allocations à l'intérieur d'un régime à ramasse-miettes, donc OCaml à modes sert d'instrument pour quantifier la part d'allocation évitable d'une charge, rôle distinct du rôle de comparateur et déclaré comme tel, et non de preuve sur l'absence de ramasse-miettes.

Haskell sous GHC porte un ramasse-miettes générationnel copiant par défaut avec option de collecteur non déplaçant, une évaluation paresseuse déplaçant le coût vers les suspensions et le forçage, des fils légers sur capacités, le parallélisme pur par étincelles, la mémoire transactionnelle logicielle et des réglages du système d'exécution décisifs, tandis que Linear Haskell montre qu'une discipline d'usage unique et l'absence de collecteur sont deux propriétés distinctes, la linéarité y coexistant avec le runtime à ramasse-miettes de GHC, donc la fiche déclare séparément discipline d'usage et mécanisme de récupération et oppose variantes strictes et variantes paresseuses.

Aucun des comparateurs examinés ne fournit d'exécution durable intégrée, donc la résilience mesurée chez eux sera celle de processus, superviseurs, journaux et redémarrages ajoutés autour du langage, pas du langage seul, sauf à définir le discriminant pour inclure cette architecture, et quand un comparateur paie en expressivité, en verbosité ou en copies explicites forcées, la fiche le note comme coût non mesuré plutôt que de le passer sous silence.

Le contrôle commun proposé pour chaque témoin, à arbitrer et non arrêté ici, tient en une fiche par témoin : budgets mémoire rapportés à l'ensemble vivant mesuré plutôt qu'un tas par défaut unique, allocation par opération, résidence maximale, pauses et temps de collecte séparés du temps du programme quand le runtime les publie, démarrage et échauffement séparés du régime stable, et pour les témoins sans ramasse-miettes ni comptage, copies forcées, régions et destructions comptées avec la même granularité.

## Menaces à la validité

La menace de construction est l'écart entre la métrique et la revendication : pause du collecteur prise pour latence applicative, accélération sur base séquentielle lente prise pour efficacité du langage, temps de redémarrage isolé pris pour reprise, et la parade est la mention de ce que le test ne mesure pas jointe à la métrique primaire unique.

La menace de charge est la non-représentativité et le vieillissement : charge commode plutôt que couvrante, charge réduite ayant supprimé le régime discriminant, charge ancienne entachée de courses ou d'hypothèses de synchronisation périmées, et la parade est la caractérisation préalable, les candidats écartés motivés, la date de péremption et la revalidation.

La menace d'environnement est le facteur figé en silence, alignement, disposition mémoire, variables d'environnement, placement NUMA, affinité, fréquence, voisinage de machine virtuelle et allocateur système différent entre systèmes comparés, chacun pouvant dépasser l'effet mesuré, et la parade est l'enregistrement suivi de randomisation, de variation systématique ou d'appariement.

La menace statistique est la précision illusoire, itérations répétées dans un seul processus, régime établi supposé, échauffement écarté sans démonstration, moyenne arithmétique de ratios, percentiles moyennés, valeurs extrêmes retirées et sous-ensembles rapportés sans justification, et la parade est la hiérarchie des répétitions, la série complète publiée et la règle fixée avant mesure.

La menace d'ajustement au test est l'optimisation sur les entrées, la reconnaissance du benchmark dans les réglages, la configuration de pointe lue comme configuration de base et le programme jouet optimisé par des tiers pour la tâche, et la parade est la divulgation des réglages, l'interdiction de reconnaissance et la relecture croisée documentée.

La menace de correction est le programme faux, tronqué ou non durable qui gagne contre le programme correct, allocation éliminée par le compilateur, effet externe dupliqué invisible faute de clé d'idempotence, travail acquitté perdu sous promesse faible non déclarée et boucle de redémarrage masquant un bogue permanent, et la parade est la validation de sortie à chaque itération, l'oracle externe sur l'historique client et l'intensité de supervision déclarée.

La menace de transfert est la citation d'une famille de fiches pour une autre, simulation déterministe citée comme preuve de performance ou de temps réel, résultats d'une machine virtuelle prêtés au langage qui y tourne, durabilité applicative prêtée au langage et chiffres datés de collecteurs et de machines anciennes cités comme constantes, et la parade est la séparation nommée des familles et l'étiquette portée par chaque chiffre.

La menace de possession est la suite que personne ne peut relancer, charges vieillissantes, matrice d'implémentations ingérable, mainteneur unique, transitions d'outillage cassant les séries et dépendances changeant le code exécuté à source inchangée, et la parade est le dimensionnement sur le coût de possession réel, les versions épinglées et le retrait avec trace des étalons redondants ou trompeurs.

Les angles morts assumés bornent la matière : aucune méthodologie établie ne compare une discipline de propriété, de régions ou de grades aux stratégies de ramasse-miettes et de comptage de références à sûreté égale, aucune ne mesure au niveau langage la reprise d'un isolat, la durabilité d'un état et le coût de journalisation en régime normal, et aucun cadre vérifié ne dit comment rapporter un front de compromis entre axes couplés sans le réduire à un score unique, ces angles morts étant les endroits où le protocole K7PL produira une contribution méthodologique propre s'il les nomme et les instrumente.

## Anti-patrons

Le classement de programmes jouets lu comme classement de langages est refusé par le Benchmarks Game lui-même, qui se dit profondément inintéressé par cette interprétation, et critiqué par Marr et ses coauteurs pour des règles trop permissives et une variation trop grande pour fonder beaucoup de conclusions scientifiques, donc entrer K7PL dans un tel classement exposerait le projet à l'interprétation refusée, avec des programmes optimisés par des tiers pour la tâche, sans rapport avec les trois axes.

Les répétitions par défaut présentées comme protocole sont un anti-patron même quand l'outil est excellent : Renaissance limite ses défauts à une évaluation visuelle rapide dans sa documentation, Google Benchmark répète sans test de significativité intégré par défaut, et un chiffre unique sans dispersion produit par un défaut d'outil ne tranche rien.

Les chiffres publiés sans propriétés, versions, matériel ni échauffement reposent sur la confiance et non sur le dispositif, YCSB ne fournissant ni échauffement normatif ni divulgation imposée et OpenBenchmarking.org publiant des résultats déclaratifs sans audit ni vérification d'identité.

Le score unique précoce figerait des pondérations entre parallélisme, mémoire et résilience avant la définition des discriminants, ordre inverse de celui arrêté, là où DaCapo assume l'absence de score officiel avec une caractérisation multidimensionnelle.

Écarter l'échauffement et ne rapporter que le régime permanent, choix documenté d'Are We Fast Yet en pointe et de DaCapo en dernière itération, défendable dans leur question, ferait disparaître un coût que K7PL, en exécution durable et isolation, ne peut pas traiter comme négligeable par défaut, là où JetStream note le démarrage séparément et où le Benchmarks Game l'inclut.

Moyenner des percentiles de latence est explicitement averti comme fautif par YCSB, et le défaut guette toute agrégation de queues entre processus, machines ou reprises après panne.

Promettre beaucoup de charges, beaucoup de langages et un classement public reproduirait à petite échelle les trajectoires documentées de coût de possession, refonte longue de DaCapo, chantier multi-entreprises de JetStream, installations abandonnées chez Are We Fast Yet, mainteneur unique et état arrêté au Benchmarks Game, absence de version étiquetée durable chez Phoronix et YCSB malgré des commits.

Importer des suites et des seuils conçus pour d'autres questions, tas par défaut unique, point de budget mémoire choisi librement, étiquette de mécanisme tenant lieu d'identification du biais et discipline d'usage confondue avec absence de collecteur, mesurerait le biais des témoins au lieu de mesurer K7PL.

## 4. Discriminants et falsifications

## Conjonction des trois axes, épreuve première

L’assertion ultime de la spec est une conjonction, performance du bas niveau nativement et en parallèle, sûreté de la mémoire sans ramasse-miettes ni comptage de références, exécution durable et isolation effective, tenue dans un seul langage, et la spec dit cette conjonction nouvelle là où chaque exigence isolée ne l’est pas.

Mesurer chaque axe séparément laisse donc la conjonction non éprouvée, et le dispositif compte au moins une famille de charges communes tenant les trois axes ensemble, en plus des discriminants par axe qui suivent.

La falsification de la conjonction prend des formes nommées dès maintenant : un axe qui ne tient que par contournement hors langage, un ramasse-miettes réintroduit, un comptage de références généralisé là où l’absence est revendiquée, une perte de parallélisme sous les disciplines de mémoire ou de reprise, ou une reprise manuelle de l’état après défaillance.

L’absence de triangle de compromis se lit comme une hypothèse sur charges communes et non comme trois scores séparés additionnés, le discriminant étant le front conjoint des trois axes sous une même charge et la falsification étant un gain sur un axe payé par une perte structurelle sur un autre, à charge et périmètre égaux.

Les conjonctions deux à deux comptent comme discriminants intermédiaires obligatoires : performance et mémoire, où la mutation en place sous unicité se compare à la copie ; performance et résilience, où le rejeu et la supervision se mesurent sous charge parallèle ; mémoire et résilience, où le journal, les instantanés et la convergence se mesurent en empreinte, en pauses et en comptage résiduel.

Chaque conjonction deux à deux porte sa falsification propre, écrite avant mesure : copie imposée là où l’unicité est prouvée pour la première, parallélisme perdu dès que la reprise est active pour la deuxième, empreinte ou pause de journal sans borne annoncée pour la troisième.

## Assertions de conjonction et charges communes

Ces lignes portent la conjonction elle-même ou une conjonction partielle, et leur discriminant suppose une charge commune plutôt qu’une charge par axe.

| Assertion | Discriminant | Falsification écrite avant mesure | Nature de validation |
|---|---|---|---|
| « la performance du bas niveau, nativement et en parallèle ; la sûreté de la mémoire sans ramasse-miettes ni comptage de références » | un même corpus de programmes bas niveau, parallèles et résilients tient les trois exigences dans un seul langage, comparé aux variantes qui en sacrifient une. Comparateur, ensemble, les langages des trois pôles nommés aux postulats (Cyclone, C++11, Rust, Linear Lisp, Clean, Alms) | un axe ne tient que par contournement hors langage, ramasse-miettes, comptage de références ou perte de parallélisme | benchmark |
| « dans un seul langage et sans changer de paradigme, le niveau de rigueur payé localement » | faire varier localement le grade d'une liaison d'un programme témoin et mesurer ce qui change en coût, en rejets et en réécriture du reste du programme. Comparateur, local, le même programme réécrit dans le fragment voisin | changer de niveau de rigueur impose une réécriture globale ou un changement de paradigme | benchmark |
| « exigeant des motifs qu'ils soient deux à deux disjoints » | coût de sélection des motifs de jonction et taille du journal, le choix non déterministe étant supprimé plutôt que consigné. Comparateur, local, la variante journalisant le choix entre motifs | un surcoût de sélection ou un journal grossi par le choix supprimé, contre le prix nul annoncé | benchmark |
| « Ce qu'elle emploie (déduplication canonique, arènes linéaires contiguës, mémoire linéaire pour » | coût pire cas des mécanismes de couche 1, déduplication, arènes et mémoire linéaire, sous charge de protocoles et de pilotes. Comparateur, local, le tas à propriété amorti de couche 2 | un pic amorti en couche 1 ou une réallocation dans le chemin d'échéance stricte | benchmark |
| « l'arène est fixée au pire cas, calculé à la compilation, et chaque écriture y est en en temps constant » | latence d'écriture en arène selon le remplissage, et empreinte réservée contre empreinte consommée. Comparateur, local, une allocation payée à la manière de LFPL, famille nommée dans le texte | une écriture dont la latence croît avec le remplissage, ou une réservation pire cas sans rapport avec l'usage réel du corpus | benchmark |
| « une seule analyse de co-Kleisli au grade $`\omega` suffit au compilateur pour les deux » | temps et mémoire d'analyse d'aliasing du compilateur sur programmes mêlant partage de région et partage de canal. Comparateur, local, les deux analyses séparées, arènes par solveur et canaux par calcul de processus, nommées dans le texte | un coût d'analyse suivant la somme des deux analyses séparées, ou un alias manqué | benchmark |
| « toute exécution de couche 3 est un automate dont la mémoire se calcule avant l'exécution, jamais pendant » | écart entre mémoire calculée avant exécution et pic observé, allocations pendant exécution ; ensemble : pli et histomorphisme à accumulateur dynamique ; local nommé : Forth et Factor pour la lecture en pile | si le pic dépend d'une allocation non prévue par le calcul statique | preuve et benchmark |
| « Chaque `yield` n'est alors qu'un échange de pointeur de contexte en en temps constant (ni allocation, ni copie) » et « un flux qui ne termine jamais reste, à chaque pas, aussi borné en mémoire que le pli le plus fini » | temps par `yield`, allocations par pas et mémoire résidente sur flux long ; ensemble : flux par tampons ou par coroutines à pile | si le coût par pas ou la mémoire croît avec le nombre de pas déjà produits | benchmark |
| « le franchissement de la frontière entre couches coûte une transposition dès qu'une liste de structures est en jeu » et « Le zéro-copie de K7PL n'est de toute façon pas une propriété globale : il vaut sur les scalaires, et se paie sur les structures » | temps et octets déplacés de la transposition selon nombre d'éléments et de champs ; ensemble : disposition ligne et disposition colonne ; local nommé : Arrow et Cap'n Proto | si les structures traversent sans transposition dans le profil annoncé, ou si les scalaires paient aussi une transposition | benchmark |
| « La possibilité d'un transfert sans copie dépend de la correspondance entre la représentation et le journal ; elle n'est pas garantie pour toutes les représentations » et « une liste de structures peut nécessiter une transposition en $`O(n)` » | octets copiés au gel et à la réactivation selon format d'état ; ensemble : instantané par copie et instantané par transfert de segment | si le format colonnaire annoncé copie encore l'état entier | benchmark |
| « la productivité coinductive exige qu'un acteur ou un flux bien typé produise chaque observation en temps fini » mais « la productivité locale ne garantit ni que l'ordonnanceur sélectionne un acteur, ni que les messages deviennent observables » | délai maximal d'observation et famine d'acteurs sous charge, selon profil d'ordonnancement ; ensemble : ordonnanceurs sans équité déclarée | si un acteur productif reste indéfiniment non sélectionné sous le profil d'équité retenu | preuve et benchmark |
| Grammaire « à pile visible », « l'analyse est linéaire, où la vérification d'imbrication est décidable », l'analyseur « rend une forêt de tous les arbres valides », ambiguïté « qu'on peut voir et refuser » | temps et mémoire d'analyse contre taille du texte, ambiguïtés rapportées contre ambiguïtés tranchées en silence ; comparateur local : grammaire d'expressions d'analyse à choix priorisé, PEG nommé plus loin en le passage visé; borne interne : analyse linéaire | croissance superlinéaire de l'analyse ou lecture élue sans signal | Benchmark d'analyse, puis bornée |
| Descente MLIR puis LLVM, génération « directe dans le domaine de ce théorème », transposition « en O(n) » pour les listes de structures, purge des blocs de spécification, binaire adressé par condensat, « la dépendance ne se rompt jamais silencieusement » | coût de transposition contre taille, blocs de spécification présents dans le binaire, ruptures de dépendance silencieuses ; comparateur local : MLIR, LLVM, Arrow, Cap'n Proto; borne interne : O(n), scalaires primitifs pour la génération directe, égalité syntaxique canonique seulement | transposition superlinéaire ou dépendance rompue sans signal | Benchmark de compilation et d'exécution, puis bornée |
| Isolation des couches, `WriteCap(DOM)` détenue par la couche 1 seule, « Une fuite de pointeur DOM vers la couche 2 est ainsi rendue non typable », productivité garantissant une image « en temps fini » sans borne de latence, arènes « réutilisées par rotation », « aucun ramasse-miettes ne vient interrompre le rythme d'affichage », échéance fixe restant à établir | fuites de pointeur acceptées ou rejetées, échéances d'image manquées, réallocations d'arène par image ; comparateur local : Elm, React pour le cycle; borne interne : temps fini de productivité, explicitement sans borne de latence | un pointeur DOM devient typable en couche 2 ou les arènes sont libérées et réallouées par image | Preuve d'isolation, puis benchmark de latence |
| Arène « dimensionnée une fois pour le pire cas », écriture « en append, en en temps constant par fait dérivé », « La borne d'espace est donc statique et le budget de temps se lit en nombre de tours » | occupation de l'arène contre relation finale, réallocations, coût par fait dérivé, mémoire perdue sur relations creuses ; comparateur local : allocation en temps constant de couche 1 comme norme interne; borne interne : espace statique au carré des sommets, en temps constant par fait, amortissement explicitement écarté | réallocation pendant l'itération ou dépassement de l'arène dimensionnée | Benchmark mémoire |
| Hypothèse d'origine : « la performance du bas niveau, la sûreté de la mémoire sans ramasse-miettes ni comptage de références et la résilience ne forment pas un triangle de compromis », trois exigences instances « d'une même structure algébrique » graduées « dans un seul langage » | front conjoint performance, mémoire et résilience sur charges communes, gains sur un axe contre dégradations sur les autres ; comparateur : aucun nommé dans la conclusion; borne interne : aucune mesure dans le document, la conclusion | tout gain sur un axe exige une dégradation systématique d'un autre ou des mécanismes séparés par axe | Benchmark multi-axe, puis preuve d'expression |
| Structure posée, jugement gradué unique, trois fragments « domaines de cette gradation et non trois langages juxtaposés », chaque exigence exprimée, performance par couche linéaire et arènes, sûreté par validité mémoire au typage, résilience par effets affines et isolation | programmes traversant les fragments sans traduction entre langages, coût des frontières de couche ; comparateur : aucun nommé; borne interne : parallèle et exécution durable non nommés dans cette formulation des axes, voir notes | les fragments se comportent en langages juxtaposés exigeant des conversions | Preuve, puis benchmark par axe |

## Assertions sans discriminant, traitement explicite et addition d’auteur requise

Trente et une assertions sont signalées sans discriminant dans le registre, les unes non falsifiables en l’état faute d’observable, de corpus, de population ou d’échelle, les autres porteuses d’un discriminant partiel dont un terme reste sans grandeur, sans charge ou sans optimum défini.

Aucune de ces lignes n’entre dans une campagne de mesure en l’état, et chacune demande une addition d’auteur précise et petite avant de recevoir un discriminant, cette addition relevant de l’auteur et non du protocole de mesure.

| Assertion | Partie sans discriminant | Addition d’auteur requise avant mesure | Nature de validation |
|---|---|---|---|
| « elle est le moyen par lequel les propriétés annoncées s'établissent » | Classement méthodologique du moyen et de la fin, sans observable propre ; seules les propriétés annoncées une à une sont falsifiables. | poser l’observable, le périmètre et le comparateur qui rendent l’assertion réfutable, ou la retirer du périmètre de validation | non falsifiable en l'état |
| « Ce qu'un compilateur met à décider ne relève pas de le postulat visé » | Absence d'exigence sur le coût de compilation, nommée lacune ; aucune borne énoncée ne peut être réfutée tant qu'aucune n'est posée. | poser l’observable, le périmètre et le comparateur qui rendent l’assertion réfutable, ou la retirer du périmètre de validation | non falsifiable en l'état |
| « est-elle _démontrable_, est-elle _implantable_, est-elle _utile_ » | Distinction des trois plans d'évaluation ; utile et implantable n'ont ni corpus ni échéance dans le périmètre, donc aucun discriminant en l'état. | nommer le corpus ou la population, la tâche de référence et l’écart attendu qui rendrait l’assertion réfutable | non falsifiable en l'état |
| « ces contrats sont ce qu'il a _à la place_, et donc son facteur d'adoption tout entier » | Facteur d'adoption d'un unikernel sans langage hôte, sans population, sans métrique d'adoption ni échéance ; le prix historique de l'interface étrangère de Haskell ne fournit pas de discriminant pour K7PL. | nommer le corpus ou la population, la tâche de référence et l’écart attendu qui rendrait l’assertion réfutable | non falsifiable en l'état |
| « un langage qui veut qu'un » | Position de famille, budgets explicites plutôt que classes de complexité ; la complétude de classe est explicitement non revendiquée, donc non réfutable comme promesse. | poser l’observable, le périmètre et le comparateur qui rendent l’assertion réfutable, ou la retirer du périmètre de validation | non falsifiable en l'état |
| « que la stratification en trois couches n'est pas un empilement de conventions syntaxiques » | Trace d'une seule structure catégorique sous trois restrictions ; tant que les foncteurs d'inclusion gradués restent différés, aucun observable ne distingue la trace de l'empilement. | construire l’objet formel différé ou restreindre l’assertion au périmètre déjà construit | non falsifiable en l'état |
| « la vérification du sous-typage asynchrone est indécidable » | Frontière du langage énoncée comme choix de régime ; le sous-typage de protocoles n'étant pas promis, son absence ne réfute aucune assertion projetée. | poser l’observable, le périmètre et le comparateur qui rendent l’assertion réfutable, ou la retirer du périmètre de validation | non falsifiable en l'état |
| « Cette table reste illustrative et non exhaustive » | Complétude explicitement non revendiquée pour l'annexe ; un code manquant ne réfute donc rien, seul le regroupement par invariant se juge à la navigation. | poser l’observable, le périmètre et le comparateur qui rendent l’assertion réfutable, ou la retirer du périmètre de validation | non falsifiable en l'état |
| « Seuil de centralité dépassé (God Object) » | Seuil de centralité et mesure de centralité non définis dans l'annexe ; aucun graphe ne peut réfuter le code tant que le seuil reste innommé. | définir la grandeur, son échelle de lecture et le périmètre d’observation, sans quoi aucun écart mesuré ne tranche | non falsifiable en l'état |
| « le langage de liaison qui connecte les primitives des couches 1 et 3 sans jamais en exécuter les effets » | Sans discriminant imaginable sans reformulation en propriété d'exécution observable. | reformuler l’assertion en observable ou en énoncé formel précis, selon la reformulation indiquée dans la colonne précédente, puis seulement écrire le discriminant | non falsifiable, car la frontière est définitionnelle tant que « exécuter » ne reçoit pas d'observable distinct de la connexion |
| « trois traits qui partagent un paramètre partagent aussi ce qu'on peut démontrer d'eux » | Sans discriminant imaginable sans reformulation en liste de lemmes transportés. | reformuler l’assertion en observable ou en énoncé formel précis, selon la reformulation indiquée dans la colonne précédente, puis seulement écrire le discriminant | non falsifiable, car le partage de démonstrations n'est ni énuméré ni borné |
| « un acteur est une définition par _copatrons_ » et « ce document n'a donc pas à la construire, seulement à reconnaître qu'il s'en sert » | Sans discriminant imaginable sans reformulation en instanciation vérifiable du cadre cité. | reformuler l’assertion en observable ou en énoncé formel précis, selon la reformulation indiquée dans la colonne précédente, puis seulement écrire le discriminant | non falsifiable, car la reconnaissance du motif ne fixe pas encore l'instanciation qui hériterait de la métathéorie |
| « ce qui rend la localité et la mono-filature d'un acteur modélisables au lieu d'être postulées » | Sans discriminant imaginable sans reformulation en propriété de localité et de mono-filature. | reformuler l’assertion en observable ou en énoncé formel précis, selon la reformulation indiquée dans la colonne précédente, puis seulement écrire le discriminant | non falsifiable, car « modélisables » ne nomme ni modèle ni propriété observable |
| « La génération de diagrammes d'architecture n'est donc pas un outil séparé du langage, mais une interprétation supplémentaire de cette même description » | Sans discriminant imaginable sans reformulation en fidélité mesurable du diagramme au graphe de dépendances. | reformuler l’assertion en observable ou en énoncé formel précis, selon la reformulation indiquée dans la colonne précédente, puis seulement écrire le discriminant | non falsifiable, car aucune fidélité de diagramme ni tâche de lecture n'est fixée |
| « Quatre résultats de ce document en sont des lectures » de la boîte aux lettres abstraite unique | Sans discriminant imaginable sans reformulation en énoncés repris et comparés un à un. | reformuler l’assertion en observable ou en énoncé formel précis, selon la reformulation indiquée dans la colonne précédente, puis seulement écrire le discriminant | non falsifiable, car la reprise formelle des quatre énoncés sur la définition unique reste à faire |
| « L'effacement de la la phase nommée n'est donc pas une opération de compilation qui demanderait une justification séparée : c'est l'action de ce foncteur sur les objets » | Sans discriminant imaginable sans reformulation en foncteur défini et vérifié sur les dérivations. | reformuler l’assertion en observable ou en énoncé formel précis, selon la reformulation indiquée dans la colonne précédente, puis seulement écrire le discriminant | non falsifiable, car le foncteur n'est pas exhibé dans ce passage |
| « la notation est un outil de pensée », thèse qui « motive l'exploration des glyphes tacites », « sans démontrer à elle seule leur supériorité ergonomique » | Sans discriminant : aucune tâche, aucune population et aucun écart attendu ne sont posés, et le texte dit lui-même que la supériorité n'est pas démontrée | nommer le corpus ou la population, la tâche de référence et l’écart attendu qui rendrait l’assertion réfutable | Non falsifiable en l'état, motivation sans charge ni population |
| « la représentation arborescente commune du code et des données permet de traiter configuration, macro et AST comme des objets compatibles », « orchestrer des systèmes réels à partir de listes imbriquées » | « systèmes réels » sans échelle ni charge définies ; discriminant partiel déjà présent : D : tâche d'orchestration et de manipulation de code comme donnée, coût d'écriture et d'exécution ; comp. local couche 2 : TXR Lisp, Gerbil, LFE ; falsif. : la compatibilité des objets exige des conversions systématiques entre configuration, macro et AST | définir la grandeur, son échelle de lecture et le périmètre d’observation, sans quoi aucun écart mesuré ne tranche | Benchmark, puis utilisabilité |
| « un programme est un arbre homogène, aussi manipulable comme donnée que comme code », ajout « minimal et entièrement au service des trois fragments » | « minimal » sans métrique de minimalité ; discriminant partiel déjà présent : D : manipulations de programme comme donnée sans conversion de représentation ; comp. local : syntaxe de Lisp ; falsif. : code et donnée exigent deux représentations incompatibles | désigner la charge, le programme ou le motif de référence sur lequel l’observation portera | Utilisabilité, puis preuve d'élaboration |
| « Trois familles de notations », raisons : « la concision du calcul tacite, la performance des motifs structurés, et l'introspection du compilateur sur son propre AST » | « performance des motifs » sans charge ni motif de référence dans cette phrase ; discriminant partiel déjà présent : D : concision et lecture des trains, coût des motifs structurés, requêtes d'introspection sur l'AST ; comp. local : APL, BQN, Uiua pour le tacite ; falsif. : motifs structurés plus coûteux que la construction générique équivalente | désigner la charge, le programme ou le motif de référence sur lequel l’observation portera | Benchmark pour les motifs, utilisabilité pour la concision, bornée pour l'introspection |
| Syntaxe bénie des R- et X-expressions : « permettre au compilateur des optimisations qu'aucune construction générique ne rendrait possibles », « fusion d'un motif R-expression et d'un flux X-expression en un seul automate », « sans conversion intermédiaire en chaîne de caractères » | l'impossibilité pour toute construction générique ne se falsifie pas par la seule mesure ; discriminant partiel déjà présent : D : conversions et allocations évitées, débit du motif fusionné contre construction générique interne ; comp. local : construction générique de bibliothèque, ablation interne ; falsif. : fusion absente, ou automate fusionné plus lent ou plus gros | définir la grandeur, son échelle de lecture et le périmètre d’observation, sans quoi aucun écart mesuré ne tranche | Benchmark de motifs |
| Fraîcheur des noms : « Le coût de la fraîcheur est donc nul du côté de la fondation, et entier du côté de la mécanisation » | « entier » sans grandeur ni poste de coût défini ; discriminant partiel déjà présent : D : coût de mécanisation des noms frais dans le vérificateur ; comp. : aucun nommé ; falsif. : mécanisation sans surcoût attribuable à la fraîcheur | définir la grandeur, son échelle de lecture et le périmètre d’observation, sans quoi aucun écart mesuré ne tranche | Benchmark de compilation |
| Protocoles binaires hérités « sans qu'aucun automate n'ait à être écrit à la main », macros dérivant « le DFA de validation optimisé », « jamais un module distinct nécessitant du code non vérifié » | « optimisé » sans optimum ni référence définis ; discriminant partiel déjà présent : D : débit de validation du DFA dérivé, taille de l'automate, temps de compilation, code non vérifié requis ou non ; comp. local : DFA écrit à la main, ablation interne ; falsif. : la bibliothèque de protocole exige un module non vérifié | définir l’optimum de référence contre lequel l’optimisation se jugera | Benchmark d'interopérabilité |
| Non-interférence insensible à la terminaison par relations logiques ou paramétricité, richesse des types rendant « la preuve à la main impraticable » | « impraticable » sans discriminant d'effort ; borne interne : variante insensible à la terminaison, celle qu'un langage total peut viser | poser l’observable, le périmètre et le comparateur qui rendent l’assertion réfutable, ou la retirer du périmètre de validation | Preuve |
| la phase nommée, théories nommées et décidables, combinaison « ne l'est pas nécessairement », fragment T0 seul soumis, hors T0 « rejetée à la compilation », T0 non délimité, certificat exigé à la frontière de paquet | discriminant suspendu tant que T0 reste non délimité ; borne interne : rejet plutôt que soumission hors T0 ; discriminant partiel déjà présent : D : obligations déchargées, rejetées hors fragment, temps et compte de ressource du solveur, certificats vérifiés à la frontière ; comp. local : solveur SMT externe, classe nommée sans produit ; falsif. : une obligation hors fragment est soumise ou diverge | délimiter le fragment visé et la règle de rejet hors fragment | Preuve, puis benchmark de solveur |
| le postulat visé et compilation bornée donnant « la prédictibilité que ce document revendique », « rien ne peut faire diverger la compilation » | « prédictibilité » sans grandeur de dispersion définie dans ce passage ; discriminant partiel déjà présent : D : dispersion des coûts d'exécution et de compilation à charge égale, divergences de compilation ; comp. : aucun nommé ; falsif. : compilation divergente ou coûts imprévisibles malgré les grades | définir la grandeur, son échelle de lecture et le périmètre d’observation, sans quoi aucun écart mesuré ne tranche | Benchmark de compilation et d'exécution |
| Choix d'infrastructure fait « sans que la comparaison ait été faite », justifié par « la maturité de l'outillage et non à une supériorité technique établie » | Sans discriminant : aucune grandeur de maturité ni comparaison conduite ne sont posées ; comp. local : représentation intermédiaire dépendante extensible, MimIR porté par la clé seulement | définir la grandeur, son échelle de lecture et le périmètre d’observation, sans quoi aucun écart mesuré ne tranche | Non falsifiable en l'état, maturité sans échelle |
| Ordre des phases « simplifie l'implémentation et regroupe les vérifications par nature », « un choix d'ingénierie présenté comme une contrainte logique » à un endroit précis | simplification sans poste de coût défini ; discriminant partiel déjà présent : D : coût de modification du pipeline selon l'ordre retenu ; comp. : aucun nommé ; falsif. : l'ordre retenu complique l'implémentation contre l'ordre alternatif | poser l’observable, le périmètre et le comparateur qui rendent l’assertion réfutable, ou la retirer du périmètre de validation | Utilisabilité de maintenabilité |
| « La distance est ainsi parcourue entre quatre postulats et un programme qui s'exécute », des cas d'usage qui éprouvent la pile | Sans discriminant : aucun programme exécuté, aucune charge et aucune mesure ne sont désignés dans ce passage, en tension avec le passage visé et la conclusion | définir la grandeur, son échelle de lecture et le périmètre d’observation, sans quoi aucun écart mesuré ne tranche | Non falsifiable en l'état, formule de clôture |
| Bilan : performance et sûreté en expression commune, fondements arrêtés, système de types construit, « La résilience est construite dans ses mécanismes et reste la moins éprouvée des trois exigences » | « moins éprouvée » sans échelle d'épreuve comparant les trois axes ; discriminant partiel déjà présent : D : épreuves de résilience par panne, reprise et isolation contre épreuves des deux autres axes ; comp. : aucun nommé ; falsif. : mécanismes de résilience défaillants sous panne malgré leur construction | définir la grandeur, son échelle de lecture et le périmètre d’observation, sans quoi aucun écart mesuré ne tranche | Benchmark de résilience en priorité |
| Modèle K7OS de frontière native, booléen d'hypothèse abstraite, « Il ne modélise ni une MMU, ni un IOMMU, ni une isolation matérielle particulière » | Sans discriminant matériel : aucune isolation d'exécution réelle ne peut se mesurer sur ce modèle ; borne interne : hypothèse abstraite de frontière appliquée seulement | définir la grandeur, son échelle de lecture et le périmètre d’observation, sans quoi aucun écart mesuré ne tranche | Non falsifiable pour l'isolation réelle, modèle sans matériel |

Le regroupement de ces additions donne le travail d’auteur en quatre familles : une borne ou une échelle pour les termes de degré, un corpus et une population pour l’utile et l’adoption, une délimitation de fragment ou de mécanisme pour les objets différés, une reformulation en observable pour les frontières définitionnelles.

## Lemmes constituants, discriminants de la base et falsifications rédigées avant mesure

La base de généalogie porte un discriminant par lemme constituant et laisse la colonne de falsification vide pour chaque lemme, donc les falsifications du tableau suivant sont rédigées ici, avant mesure, comme l’observation inverse du discriminant sous charge et périmètre égaux, et elles demandent validation d’auteur au même titre que les additions de la section précédente.

La jonction aux langages est reprise comme compte de langages liés par lemme, sans exposer aucun code, ce compte disant seulement sur combien de langages le constituant a été confronté dans la généalogie et ne valant ni couverture ni verdict.

### Lemmes, assertions de conjonction et charges communes

| Lemme | Discriminant | Falsification écrite avant mesure | Nature de validation | Langages liés dans la jonction |
|---|---|---|---|---|
| Conjonction des trois axes dans un seul langage | charges communes tenant les trois axes, front conjoint | à charge et périmètre égaux, charges communes tenant les trois axes, front conjoint ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 19 |
| Absence de triangle de compromis | front de compromis mesuré, pas trois scores séparés | à charge et périmètre égaux, front de compromis mesuré, pas trois scores séparés ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 19 |
| Acteur, session et jonction comme un seul régime | charge acteur plus session plus jonction ensemble | à charge et périmètre égaux, charge acteur plus session plus jonction ensemble ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 19 |

### Lemmes, axe performance du bas niveau, nativement et en parallèle

| Lemme | Discriminant | Falsification écrite avant mesure | Nature de validation | Langages liés dans la jonction |
|---|---|---|---|---|
| Composition contextuelle ⊠ε | aucun discriminant direct, lois à établir | aucune falsification écrivable en l’état, addition d’auteur requise pour poser l’observable ou restreindre le lemme à sa route de preuve | sans discriminant direct, addition d’auteur requise | 15 |
| Raffinements de valeur {x : T | p} par solveur | temps SMT, taux de décharge, effacement dans le binaire | à charge et périmètre égaux, temps SMT, taux de décharge, effacement dans le binaire ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 21 |
| Types liquides, narrowing contre solveur | coût comparé narrowing et solveur sur mêmes obligations | à charge et périmètre égaux, coût comparé narrowing et solveur sur mêmes obligations ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 21 |
| Typestate comme automate de paramètres | transitions refusées, coût nul à l'exécution | à charge et périmètre égaux, transitions refusées, coût nul à l'exécution ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 21 |
| Quantale d'effets, séquencement non commutatif | coût de composition de handlers | à charge et périmètre égaux, coût de composition de handlers ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 21 |
| Sessions par implications linéaires, dualité | latence d'émission, surtout preuve | à charge et périmètre égaux, latence d'émission, surtout preuve ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | preuve formelle, puis benchmark du coût | 15 |
| Motifs de jonction, réception jointe atomique | atomicité de jonction, coût d'appariement | à charge et périmètre égaux, atomicité de jonction, coût d'appariement ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 15 |
| Ordonnanceur, équité, famine | famine en contrôle négatif, équité faible et forte | à charge et périmètre égaux, famine en contrôle négatif, équité faible et forte ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 15 |
| Parallélisme en ordre partiel, jonction précoce exclue | scalabilité, déterminisme observationnel | à charge et périmètre égaux, scalabilité, déterminisme observationnel ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 15 |
| Modalités temporelles délai, permanence, éventualité | aucun discriminant direct des modalités | aucune falsification écrivable en l’état, addition d’auteur requise pour poser l’observable ou restreindre le lemme à sa route de preuve | sans discriminant direct, addition d’auteur requise | 10 |
| Débit comme calendrier déclaré dans le type | débit tenu contre calendrier déclaré | à charge et périmètre égaux, débit tenu contre calendrier déclaré ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 10 |
| Latence When, attente séparée du coût | latence de pipeline, attente contre coût | à charge et périmètre égaux, latence de pipeline, attente contre coût ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 10 |
| Analyse amortie, potentiel, bornes | bornes tenues sur charges, surtout preuve | à charge et périmètre égaux, bornes tenues sur charges, surtout preuve ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | preuve formelle, puis benchmark du coût | 19 |
| Monomorphisation et budget de spécialisation | budget de spécialisation tenu, taille du binaire | à charge et périmètre égaux, budget de spécialisation tenu, taille du binaire ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 17 |
| Génération native MLIR puis LLVM | performance native sur charges communes | à charge et périmètre égaux, performance native sur charges communes ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 17 |
| Certificats à la frontière de paquet, retour du solveur | coût de vérification du certificat, reproductibilité | à charge et périmètre égaux, coût de vérification du certificat, reproductibilité ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 17 |
| Lecteur S-expressions, délimiteurs de couche, refus codés | analyse linéaire, messages mot pour mot | à charge et périmètre égaux, analyse linéaire, messages mot pour mot ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 45 |
| R-expressions et automates de motifs gradués | coût annoncé contre coût mesuré par motif | à charge et périmètre égaux, coût annoncé contre coût mesuré par motif ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 45 |
| Trains concaténatifs de couche 3, glyphes et alias | lisibilité et coût d'apprentissage, utilisabilité | à charge et périmètre égaux, lisibilité et coût d'apprentissage, utilisabilité ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | utilisabilité | 45 |

### Lemmes, axe sûreté de la mémoire sans ramasse-miettes ni comptage de références

| Lemme | Discriminant | Falsification écrite avant mesure | Nature de validation | Langages liés dans la jonction |
|---|---|---|---|---|
| Partage de canal, délégation, multipartite | aucun discriminant du noyau | aucune falsification écrivable en l’état, addition d’auteur requise pour poser l’observable ou restreindre le lemme à sa route de preuve | sans discriminant direct, addition d’auteur requise | 15 |
| Arènes et offsets teintés | allocation en temps constant, mobilité en temps constant | à charge et périmètre égaux, allocation en temps constant, mobilité en temps constant ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 19 |
| Capacités, révocation, génération | accès périmé refusé, restauration après révocation | à charge et périmètre égaux, accès périmé refusé, restauration après révocation ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 19 |
| Sûreté spatiale sans GC ni RC, par couche | empreinte, pauses, comptage résiduel mesuré | à charge et périmètre égaux, empreinte, pauses, comptage résiduel mesuré ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 19 |
| Partage gradué et comptage résiduel éventuel | part des allocations comptées, coût du comptage | à charge et périmètre égaux, part des allocations comptées, coût du comptage ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 19 |
| Destinations et trous, âge décroissant | écriture en place sans copie intermédiaire | à charge et périmètre égaux, écriture en place sans copie intermédiaire ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 19 |
| Isolation mémoire entre acteurs, zéro copie ou copie contrôlée | coût de passage de message selon la taille | à charge et périmètre égaux, coût de passage de message selon la taille ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 19 |
| Saturation déductive semi-naïve | tours de clôture, accès à l'index, arène statique | à charge et périmètre égaux, tours de clôture, accès à l'index, arène statique ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 18 |
| Frontière étrangère, révocation après retour | alias périmés refusés après retour | à charge et périmètre égaux, alias périmés refusés après retour ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 19 |

### Lemmes, axe exécution durable et isolation effective

| Lemme | Discriminant | Falsification écrite avant mesure | Nature de validation | Langages liés dans la jonction |
|---|---|---|---|---|
| Reprise comptée, continuations multiples exclues | coût et nombre de reprises bornés par le grade | à charge et périmètre égaux, coût et nombre de reprises bornés par le grade ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 21 |
| Gestionnaire d'acteur pur | rejeu déterministe d'un gestionnaire | à charge et périmètre égaux, rejeu déterministe d'un gestionnaire ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 21 |
| Sessions asynchrones, boîtes aux lettres bornées | borne mémoire des boîtes, débit des anneaux | à charge et périmètre égaux, borne mémoire des boîtes, débit des anneaux ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 15 |
| Abandon, timeout, circuit breaker de session | reprise après abandon, coût du coupe-circuit | à charge et périmètre égaux, reprise après abandon, coût du coupe-circuit ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 15 |
| Acteur coalgèbre, état privé, comportement observable | isolation entre acteurs, démarrage | à charge et périmètre égaux, isolation entre acteurs, démarrage ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 15 |
| Acteur virtuel, gel, instantané, réactivation par rejeu | temps de réactivation, perte de travail | à charge et périmètre égaux, temps de réactivation, perte de travail ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 15 |
| Journal complet et rejeu déterministe | rejeu après panne, identité des états | à charge et périmètre égaux, rejeu après panne, identité des états ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 19 |
| Supervision, redémarrage, reprise bornée | temps de reprise, perte de travail par injection de fautes | à charge et périmètre égaux, temps de reprise, perte de travail par injection de fautes ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 19 |
| Isolation de faute entre acteurs | confinement par injection de fautes | à charge et périmètre égaux, confinement par injection de fautes ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 19 |
| Convergence de réplicas après partition | convergence après partition, délai de rattrapage | à charge et périmètre égaux, convergence après partition, délai de rattrapage ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 19 |

### Lemmes, transverses, compilation, vérification comme moyen, utilisabilité et métaprogrammation

| Lemme | Discriminant | Falsification écrite avant mesure | Nature de validation | Langages liés dans la jonction |
|---|---|---|---|---|
| Jugement germinal Δ ⊢ t : A | E | programmes refusés et coût de variation locale du grade | à charge et périmètre égaux, programmes refusés et coût de variation locale du grade ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 15 |
| Sédimentation L3 cartésien, L2 affine, L1 linéaire | franchissements de fragment et accueil du refusé en couche inférieure | à charge et périmètre égaux, franchissements de fragment et accueil du refusé en couche inférieure ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 22 |
| Polarité μF en L3, νF en L2, L1 ni l'un ni l'autre | aucun discriminant direct du noyau, productivité mesurée en L2 | aucune falsification écrivable en l’état, addition d’auteur requise pour poser l’observable ou restreindre le lemme à sa route de preuve | sans discriminant direct, addition d’auteur requise | 22 |
| Valeurs et calculs séparés, CBPV gradué | coût des thunks et élimination dépendante, surtout preuve | à charge et périmètre égaux, coût des thunks et élimination dépendante, surtout preuve ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | preuve formelle, puis benchmark du coût | 15 |
| Graphe de câblage acyclique et initialisation topologique | démarrage par rangs, absence d'attente circulaire à l'initialisation | à charge et périmètre égaux, démarrage par rangs, absence d'attente circulaire à l'initialisation ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 15 |
| Semi-anneau de grades et substitution | rejets et réécriture lors d'une variation de grade | à charge et périmètre égaux, rejets et réécriture lors d'une variation de grade ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 15 |
| Grade quadruplet usage, monotonie, confidentialité, budget | variation locale mesurée en coût, rejets, réécriture | à charge et périmètre égaux, variation locale mesurée en coût, rejets, réécriture ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 15 |
| Modes et zone comme mode, échange restreint | aucun, zone sans précédent construit | aucune falsification écrivable en l’état, addition d’auteur requise pour poser l’observable ou restreindre le lemme à sa route de preuve | sans discriminant direct, addition d’auteur requise | 15 |
| Modalités graduées, neuf instances | coercions et élisions observables par instance | à charge et périmètre égaux, coercions et élisions observables par instance ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 15 |
| Fenêtre comme grade, troncature coinductive | borne mémoire d'une fenêtre de flux | à charge et périmètre égaux, borne mémoire d'une fenêtre de flux ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 15 |
| Noyau effectif, constructeurs et règles de typage | préservation et progrès, preuve | à charge et périmètre égaux, préservation et progrès, preuve ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | preuve formelle, puis benchmark du coût | 21 |
| Récursion primitive, copatrons, tailles, productivité | rejets de programmes non terminants ou non productifs | à charge et périmètre égaux, rejets de programmes non terminants ou non productifs ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 29 |
| Dépendance pragmatique, tailles et indices effacés | effacement vérifié dans l'artefact, accès bornés sans test | à charge et périmètre égaux, effacement vérifié dans l'artefact, accès bornés sans test ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 21 |
| Roues arithmétiques et singularités | tests différentiels de représentation bit à bit | à charge et périmètre égaux, tests différentiels de représentation bit à bit ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 21 |
| Effets algébriques, handler comme algèbre | handlers sans indirection, inlining | à charge et périmètre égaux, handlers sans indirection, inlining ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 21 |
| Effets à portée réifiés en ressource | modularité de l'élaboration, formes normales | à charge et périmètre égaux, modularité de l'élaboration, formes normales ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 21 |
| Loi distributive graduée coeffects et effets | aucun, assertion sans discriminant en l'état | aucune falsification écrivable en l’état, addition d’auteur requise pour poser l’observable ou restreindre le lemme à sa route de preuve | sans discriminant direct, addition d’auteur requise | 21 |
| Absence de blocage par dualité et acyclicité | attente circulaire en contrôle négatif | à charge et périmètre égaux, attente circulaire en contrôle négatif ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 15 |
| Annulation contre commit | publication après acquittement en contrôle | à charge et périmètre égaux, publication après acquittement en contrôle ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 15 |
| Anneaux SPSC et pipeline réactif sous révocation | débit SPSC, écrasement non lu en contrôle | à charge et périmètre égaux, débit SPSC, écrasement non lu en contrôle ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 15 |
| Budget travail et profondeur, compte de ressource | compte de ressource reproductible entre exécutions | à charge et périmètre égaux, compte de ressource reproductible entre exécutions ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 10 |
| Modèles mémoire faibles, acquisition et libération | correction des anneaux SPSC concrets | à charge et périmètre égaux, correction des anneaux SPSC concrets ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 19 |
| Stratification et négation stratifiée | surtout preuve, coût par strate | à charge et périmètre égaux, surtout preuve, coût par strate ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | preuve formelle, puis benchmark du coût | 18 |
| Point fixe déductif borné, porteurs finis | tours stricts comptés contre la borne | à charge et périmètre égaux, tours stricts comptés contre la borne ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 18 |
| Provenance des dérivations | coût de provenance par dérivation | à charge et périmètre égaux, coût de provenance par dérivation ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 18 |
| Réduction à petits pas, configurations, trace | aucun du noyau, coût des mécanismes seulement | aucune falsification écrivable en l’état, addition d’auteur requise pour poser l’observable ou restreindre le lemme à sa route de preuve | sans discriminant direct, addition d’auteur requise | 18 |
| Traduction vers le métalangage, simulation | correspondance constructeur par constructeur | à charge et périmètre égaux, correspondance constructeur par constructeur ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 18 |
| Préservation, progrès, correction de ressource | preuve, cas couche 2 ouverts | à charge et périmètre égaux, preuve, cas couche 2 ouverts ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | preuve formelle, puis benchmark du coût | 18 |
| Équivalences observationnelles, relation logique | aucun, généalogie descriptive | aucune falsification écrivable en l’état, addition d’auteur requise pour poser l’observable ou restreindre le lemme à sa route de preuve | sans discriminant direct, addition d’auteur requise | 18 |
| Non-interférence graduée, confidentialité | divulgation mesurée sur traces | à charge et périmètre égaux, divulgation mesurée sur traces ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 18 |
| Pipeline de compilation en ordres de vérification | prévisibilité et incrémental exact du pipeline | à charge et périmètre égaux, prévisibilité et incrémental exact du pipeline ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 17 |
| Élaboration, typage bidirectionnel, inférence | diagnostics exacts, temps d'élaboration | à charge et périmètre égaux, diagnostics exacts, temps d'élaboration ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 17 |
| Cible WebAssembly typée, handlers compilés | coût des handlers sur cible Wasm | à charge et périmètre égaux, coût des handlers sur cible Wasm ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 17 |
| AST algèbre initiale indexée portée et type | capture inexprimable, surtout preuve | à charge et périmètre égaux, capture inexprimable, surtout preuve ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | preuve formelle, puis benchmark du coût | 45 |
| Hygiène des expansions | captures refusées en fixtures | à charge et périmètre égaux, captures refusées en fixtures ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 45 |
| Hygiène graduée, grade par métavariable | aucun discriminant en l'état pour la version graduée | aucune falsification écrivable en l’état, addition d’auteur requise pour poser l’observable ou restreindre le lemme à sa route de preuve | sans discriminant direct, addition d’auteur requise | 45 |
| Anaphore déclarée par binds | composition de macros anaphoriques indépendantes | à charge et périmètre égaux, composition de macros anaphoriques indépendantes ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 45 |
| Interface de macro comme jugement germinal | contrôles à la définition, diagnostics | à charge et périmètre égaux, contrôles à la définition, diagnostics ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 45 |
| Régime d'expansion et comptime bornés | terminaison et coût d'expansion | à charge et périmètre égaux, terminaison et coût d'expansion ne sépare pas la réalisation visée de son ablation ou du comparateur local, ou l’observation va dans le sens inverse de l’annonce portée par le lemme | benchmark | 45 |

## Discriminants internes réutilisables de la spec

La spec fournit des bornes internes réutilisables comme discriminants sans seuil externe, et le protocole les reprend comme grandeurs de référence plutôt que d’importer une échelle étrangère : analyse linéaire, taille de la couche de calcul calculée avant exécution, plus petite largeur en puissances de deux, budget de spécialisation et somme des budgets, compte de ressource reproductible, temps linéaire de l’inlining à appel unique, transposition en temps linéaire, diffing en temps constant par branche inchangée, tours de clôture bornés par le carré des sommets, arène statique et ajout en temps constant par fait.

Chacune de ces bornes porte sa falsification dans sa propre forme, un dépassement de la borne annoncée, une croissance là où la constance est annoncée, une taille calculée après exécution là où elle est annoncée avant, et aucune ne demande de seuil numérique ajouté pour devenir réfutable.

Les bornes internes bornent aussi les promesses avant toute mesure et font partie de l’assertion à valider : le budget est une borne supérieure dont l’écart de précision n’est pas borné, le rejeu bit à bit est une conformité de profil et non une propriété du langage, la compilation reproductible est un objectif non garanti, et les complétudes du modèle et de l’annexe ne sont pas revendiquées.

Trois tensions internes commandent la lecture des résultats et se déclarent avant mesure : le comptage de références, absent dans la formulation conclusive et employé là où le partage est gradué, se compte en incréments, décréments, pauses et octets résiduels par couche et par régime de partage ; le zéro-copie, borné aux scalaires de largeur fixe sous alignement et versions épinglées, se mesure en coût de transposition contre copie évitée ; l’expansion de macros, dont le contrat de phase et d’effets reste à fixer, conditionne la reproductibilité annoncée.

Les conditions suspensives transverses se déclarent de même avant mesure : la conjecture d’abaissement gradué porte les bornes de coût jusqu’au binaire et son échec annulerait les bornes annoncées dans les interfaces, le fragment de solveur non délimité suspend le discriminant du solveur et la prévisibilité de compilation, et les théorèmes centraux en relecture avec obligations ouvertes gardent leur route de preuve sans décharge par la mesure.

### Assertions par axe, registre complet

[Inférence] Les quatre cent quatorze assertions de la spec se répartissent en conjonctions, performance, mémoire, résilience et transverses, trois cent quatre-vingt-trois avec discriminant, trente et une sans discriminant en l'état traitées ci-dessus, et le tableau des lemmes ci-dessus porte les discriminants au grain du protocole, chaque assertion de la spec se rattachant à un lemme ou à la section des assertions sans discriminant.

[Choix d'auteur] Une assertion sans discriminant imaginable reste un point d'attaque contre la spec tant que l'addition d'auteur requise n'est pas écrite, et aucune campagne ne la contourne par une mesure de substitution non déclarée.


## 5. Comparateurs témoins

## Ce que la matrice permet de dire, et ce qu'elle ne permet pas de dire

La base compte cent quatre-vingt-quatorze entités, dont soixante-quatorze inspirations, cent seize antécédents externes, trois témoins externes du prototype mémoire et un auteur de référence, et ce statut décrit une place dans la généalogie, jamais un mérite de performance.

La matrice compte mille six cent cinquante-cinq cellules, sur soixante-dix-sept langages et quatre-vingts constituants, réparties en trente et une cellules couvert, huit cent cinquante-cinq partiel, quatre cent neuf absent vérifié, deux cent neuf inconnu et cent cinquante et une non applicable, avec une échelle sans score.

Les cellules relèvent de trois périmètres de codage distincts, la campagne des lots pour mille quatre cent soixante-trois cellules, la vue des langages de tableaux pour quatre-vingt-seize cellules et le prototype mémoire pour quatre-vingt-seize cellules, donc les nombres de cellules codées ne se comparent pas entre périmètres comme des dénominateurs communs.

Une absence de ligne, un inconnu et un absent vérifié sont trois états différents : l'absence de ligne dit que le constituant n'a pas été codé pour ce langage, l'inconnu dit que le codage n'a pas abouti sous la règle de citation, et l'absent vérifié dit que le mécanisme a été cherché et non trouvé dans la source retenue.

Les listes sont à valeurs multiples, donc un même langage peut porter plusieurs régimes à la fois, par exemple ramasse-miettes et comptage de références chez LFE, et la mesure porte alors sur un régime nommé, avec son implémentation, sa version et ses réglages, jamais sur le seul nom du langage.

La relation portée par chaque cellule compte autant que son code : influence déclarée pour mille deux cent quatre-vingt-une cellules, comparaison pour cent quarante-quatre, contraste pour quatre-vingt-dix-huit, parenté de mécanisme pour vingt-quatre et rejet explicite pour neuf, le reste sans relation renseignée.

Le constituant de conjonction des trois axes dans un seul langage, performance bas niveau parallèle, mémoire sans ramasse-miettes ni comptage et exécution durable avec isolation tenues ensemble, est codé pour dix-neuf langages, couvert pour aucun, partiel pour Ada, Chapel, Nim, Red avec sa couche système, Rust et Zig, absent vérifié pour onze langages dont LFE et OCaml, et inconnu pour deux langages.

Le constituant d'absence de triangle de compromis suit le même codage, ce qui borne la lecture d'ensemble : aucun comparateur de la matrice ne tient les trois axes ensemble au sens de K7PL, et les six partiels de conjonction se situent hors du cadre de témoins Lisp et Scheme-like complété par OCaml et Haskell.

Le constituant acteur, session et jonction comme un seul régime est partiel pour seize langages dont LFE et OCaml, ce qui donne des témoins de composition partielle, sans session duale ni jonction atomique réunies au sens de K7PL chez ces témoins.

Le constituant de sûreté spatiale sans ramasse-miettes ni comptage, lu par couche et par régime de partage, est couvert pour Rust seul parmi les langages codés, partiel pour Ada, Chapel, Granule, le format texte de WebAssembly et Zig, inconnu pour Carp et absent vérifié pour douze langages dont OCaml et Haskell.

Conséquence pour le protocole : une charge d'ensemble mesure un front conjoint chez K7PL et des régimes partiels ou contraires sur l'axe mémoire chez les comparateurs, et le résultat établit un coût de conjonction relatif à ces régimes nommés, jamais une équivalence de conjonction entre K7PL et un comparateur.

## Critères de choix tirés de la matrice

Premier critère, le statut généalogique : une inspiration codée dans la matrice fonde une raison de comparateur sur des constituants nommés, un antécédent externe sans cellule fonde seulement une raison de famille, et un témoin externe du prototype mémoire fonde une raison bornée aux huit constituants mémoire du prototype.

Deuxième critère, la largeur codée dans un même périmètre : le nombre de constituants codés et la répartition entre couvert, partiel, absent vérifié, inconnu et non applicable décrivent la surface de comparaison disponible, sans conversion en score de proximité.

Troisième critère, la présence d'au moins un constituant couvert ou d'un faisceau de partiels cohérent sur le mécanisme visé : un comparateur local se choisit pour un mécanisme précis, un comparateur d'ensemble se choisit pour une surface large de mécanismes tenant dans un même runtime complet.

Quatrième critère, les listes de gestion mémoire et de modèle mémoire : ramasse-miettes, comptage de références, manuel, régions, arènes, linéaire, unicité, capacités et pile d'un côté, tas, pile, arènes, mémoire linéaire, espace partitionné, tas par processus et tas par acteur de l'autre, chaque régime présent dans les listes appelant sa déclaration de biais.

Cinquième critère, le runtime et le paradigme : interprété, compilé natif, bytecode et machine virtuelle, compilation à la volée, transpilation, moteur de requête et déductif d'un côté, fonctionnel, impératif, objet, logique, déclaratif, concaténatif, dialectal et par acteurs de l'autre, ces listes fixant ce que la charge traverse réellement.

Sixième critère, les origines : la filiation Lisp ou Scheme, l'implémentation sur une machine virtuelle d'acteurs ou la descendance ML distinguent un témoin de famille, un témoin de substrat d'exécution et un témoin de système de types, trois raisons différentes à ne pas confondre.

Septième critère, l'existence d'une implémentation exécutable et identifiable par version : un comparateur de mesure suppose un système que nous pouvons installer, épingler et relancer, et un prototype de recherche ou un système possiblement dormant ne peut porter qu'une raison locale bornée, déclarée comme telle.

Huitième critère, la déclarabilité du biais : le mécanisme exact de collecte ou de comptage, son périmètre, ses réglages et le contrôle qui le rend visible sont nommés avant la mesure, faute de quoi le temps mesuré mélange langage, runtime, politique mémoire, bibliothèque et style du programme de test.

## Ensemble contre local

Un comparateur d'ensemble porte une charge commune tenant plusieurs mécanismes et plusieurs axes à la fois, dans un runtime complet, et son résultat se lit comme le coût de cette tenue conjointe dans son régime, avec ses absences déclarées.

Un comparateur local porte un mécanisme isolé, une stratégie de collecte, une discipline de propriété, une copie de message, un processus jetable, et son résultat se lit comme le coût de ce mécanisme sous le régime nommé, sans extrapolation à l'ensemble.

La distinction vient de la matrice : la largeur codée et le faisceau de partiels désignent les candidats d'ensemble, un constituant couvert ou un mécanisme tranché dans les listes désignent les candidats locaux, et le même système peut changer de rôle selon la charge, à condition que le rôle soit nommé avec la mesure.

L'ordre de présentation ci-dessous suit le statut dans la matrice puis la famille de mécanisme, et cet ordre ne porte aucun rang de performance.

## Candidats d'ensemble

Six candidats d'ensemble ressortent du cadre : Racket, LFE, Common Lisp sous SBCL, Clojure sur machine virtuelle Java, OCaml et Haskell sous GHC, les deux derniers pour les raisons précises données plus bas.

### Racket

Raison : inspiration codée sur quarante-deux constituants, trente-deux partiels, un couvert pour l'hygiène des expansions, six absents vérifiés, un inconnu et deux non applicables, avec des origines Lisp et Scheme en descendance attestée et un runtime compilé natif sur le noyau Chez Scheme.

Modèle mémoire et biais : gestion par ramasse-miettes sur tas partagé, collecteur générationnel hybride du noyau Chez Scheme, aucun comptage de références général, et le biais principal tient à la coexistence de plusieurs modèles de parallélisme, fils verts, places, futures et fils parallèles à mémoire partagée, incomparables entre eux sans contrôle par modèle.

Peut établir : le coût d'un langage programmable Lisp et Scheme-like complet, macros hygiéniques comprises, et le coût comparé de ses modèles de parallélisme sur un même noyau de charge, avec fermeture de custodian sous charge comme contrôle d'isolation logicielle.

Ne peut pas établir : ni la conjonction des trois axes, le constituant de conjonction n'étant pas codé pour Racket dans la matrice et l'axe mémoire restant tenu par un collecteur, ni une exécution durable, absente du langage, ni un coût de session duale ou de jonction atomique.

### LFE

Raison : inspiration codée sur vingt-neuf constituants, treize partiels, un couvert pour l'acteur comme coalgèbre à état privé, sept absents vérifiés et huit inconnus, Lisp dialectal et fonctionnel par acteurs, implémenté sur la machine virtuelle Erlang avec des origines Common Lisp, Maclisp, Scheme et Erlang.

Modèle mémoire et biais : tas et pile par processus, collecteur générationnel copiant par processus sans pause globale, comptage de références limité aux grands binaires partagés hors tas, messages copiés entre processus, et le biais principal favorise le grand nombre de tâches, la préemption et la latence au détriment du calcul dense et du partage fin.

Peut établir : le coût d'acteurs isolés avec supervision et redémarrage dans un témoin Lisp, la borne mémoire d'une boîte aux lettres saturée, le temps de retour après redémarrage supervisé avec perte d'état explicite, et l'écart entre petits termes copiés et grands binaires partagés par référence.

Ne peut pas établir : ni la conjonction des trois axes, codée absent vérifié pour LFE parce que la mémoire reste tenue par le collecteur par processus, ni une durabilité, qui reste applicative, ni un résultat propre à LFE quand la mesure ne distingue pas le substrat Erlang du front-end Lisp.

### Common Lisp sous SBCL

Raison : Common Lisp figure dans la base comme antécédent externe sans cellule de matrice, donc la raison est une raison de famille et de système, un Lisp complet à compilateur natif et fils du système hôte, et non une raison de largeur codée.

Modèle mémoire et biais : tas partagé mutable, collecteur générationnel conservatif par régions d'allocation par fil, arrêt des autres fils pendant une collecte, aucun comptage de références général, et le biais principal tient aux déclarations de type et au niveau d'optimisation, qui changent le programme effectivement mesuré.

Peut établir : ce qu'un compilateur natif Lisp obtient sur des charges communes quand déclarations, tableaux spécialisés et durée de vie dynamique réduisent le travail du collecteur, avec octets alloués, temps de collecte et pauses maximales publiés, et la reprise sémantique par conditions et redémarrages fins.

Ne peut pas établir : ni une absence de collecteur, le régime restant un régime à ramasse-miettes, ni une isolation forte entre acteurs, absente du modèle à tas partagé, ni une durabilité, ni une propriété de Common Lisp en général à partir du seul SBCL.

### Clojure sur machine virtuelle Java

Raison : Clojure figure dans la base comme antécédent externe sans cellule de matrice, donc la raison est une raison de système, un Lisp fonctionnel complet sur machine virtuelle Java avec collections persistantes à partage structurel, mémoire transactionnelle logicielle, atomes et agents.

Modèle mémoire et biais : tas partagé de la machine virtuelle Java, collecteur du kit de développement Java choisi, aucun comptage de références propre, allocation de nœuds de chemin à chaque mise à jour persistante, et le biais principal tient à la compilation à la volée, à l'échauffement et à l'encapsulation des valeurs primitives.

Peut établir : le coût d'un Lisp fonctionnel à état coordonné sur un runtime industriel, démarrage, échauffement et régime stable séparés, collecteur et taille de tas publiés, avec une variante à tableaux primitifs ou à structures mutables pour exposer le coût de la persistance et de l'encapsulation.

Ne peut pas établir : ni une performance native sans échauffement, ni une isolation de panne ou une durabilité, absentes du langage, ni une propriété de Clojure indépendante de la machine virtuelle et du collecteur épinglés.

### OCaml

Raison précise : inspiration codée sur quarante-quatre constituants, trente partiels, deux couverts pour le noyau effectif et pour les modèles mémoire faibles avec acquisition et libération, onze absents vérifiés et un inconnu, descendance Caml et ML, et trace précise des modes d'affinité, d'unicité et de localité inférés et rétrocompatibles, transversalement aux couches de K7PL.

Raison précise, suite : OCaml est le témoin d'un langage fonctionnel typé compilé en natif dont le parallélisme à mémoire partagée par domaines et le modèle mémoire multicœur sont documentés en articles de référence, ce qui donne une raison de comparaison sur les effets, les modes et la concurrence structurée, et non une raison de famille Lisp.

Modèle mémoire et biais : tas et pile, collecteur générationnel avec mineur copiant par domaine et majeur partagé collecté de façon incrémentale, aucun comptage de références général dans le régime de base, allocation de courte vie très bon marché, et le biais principal tient aux domaines lourds, au majeur partagé et aux réglages du collecteur.

Peut établir : le coût d'abstractions fonctionnelles typées et d'effets en natif, le coût des domaines contre les fils système, la pause mineure selon le nombre de domaines et l'ensemble survivant, avec statistiques du collecteur publiées et réglages variés comme contrôle.

Ne peut pas établir : ni la conjonction des trois axes, codée absent vérifié pour OCaml parce que la mémoire reste tenue par le collecteur et la durabilité par un système externe, ni une isolation mémoire par acteur, codée absent vérifié dans le prototype mémoire, ni un régime de modes d'unicité comme régime de base, les extensions de modes n'étant pas codées comme tel dans la base.

### Haskell sous GHC

Raison précise : témoin externe du prototype mémoire, codé sur les huit constituants mémoire du prototype seulement, quatre partiels et quatre absents vérifiés, sans statut d'inspiration dans la base, et témoin du contraste entre modules et effets, en regard de Standard ML.

Raison précise, suite : Haskell est le témoin d'un langage fonctionnel typé à évaluation paresseuse dont les multiplicités linéaires optionnelles graduent l'usage et dont les destinations écrivables une fois relèvent de bibliothèques à types linéaires, ce qui donne une raison de comparaison sur le partage gradué et les destinations, bornée à ces mécanismes.

Modèle mémoire et biais : tas partagé collecté par le runtime de GHC, collecteur générationnel copiant avec option de collecteur non déplaçant concurrent, aucun comptage de références général, évaluation paresseuse déplaçant le coût vers les suspensions et leur forçage, et le biais principal tient à l'allocation massive et aux réglages du runtime.

Peut établir : le coût d'abstractions fonctionnelles typées sous paresse, fils légers et parallélisme pur par étincelles, mémoire transactionnelle logicielle comprise, avec options du runtime, allocation totale, résidence maximale et temps de collecte publiés, et des variantes strictes comme contrôle de la paresse.

Ne peut pas établir : ni la sûreté sans ramasse-miettes ni comptage, codée absent vérifié pour Haskell parce que la sûreté repose sur le collecteur de GHC, ni une isolation mémoire par acteur, codée absent vérifié, ni une supervision ou une durabilité intégrées, ni une propriété de Haskell indépendante de GHC et de ses réglages.

## Candidats locaux

Huit candidats locaux ressortent du cadre : Chez Scheme, Gambit Scheme, CHICKEN Scheme, Guile, Janet, TXR Lisp, Carp et Bone Lisp, chacun pour un mécanisme nommé et un biais déclaré.

### Chez Scheme

Raison locale : système Scheme compilé en natif par passes, absent de la base de généalogie, donc raison de mécanisme seulement, le témoin d'un collecteur Scheme de référence à débit natif sur tas global partagé.

Modèle mémoire et biais : tas global partagé, collecteur générationnel copiant devenu hybride avec marquage et copie, collecte parallèle quand plusieurs fils Scheme sont actifs, aucun comptage de références, et le biais principal favorise le débit natif au détriment de l'isolation et de la sûreté, laissées au programmeur.

Peut établir : le coût d'allocation et la pause maximale d'un collecteur générationnel Scheme réglé par générations, et le coût de la synchronisation correcte sur une structure partagée entre fils natifs.

Ne peut pas établir : ni une isolation entre acteurs, ni une reprise autre qu'applicative, ni une propriété de Scheme en général, ni quoi que ce soit sur l'axe mémoire sans collecteur.

### Gambit Scheme

Raison locale : inspiration codée sur vingt-huit constituants, treize partiels, aucun couvert, onze absents vérifiés et quatre inconnus, implémentation de Scheme avec origines Lisp et MultiLisp, compilation vers C et continuations.

Modèle mémoire et biais : tas et pile, collecteur hybride à copie avec arrêt et marquage-balayage, explicitement non générationnel, aucun comptage de références, fils ordonnancés par le runtime avec multicœur conditionnel aux options de construction, et le biais principal est ce biais de configuration, invisible dans un temps unique.

Peut établir : le coût d'un collecteur non générationnel selon l'ensemble vivant entier, le passage à l'échelle selon le nombre de processeurs quand la construction le permet, options de construction publiées avec chaque mesure.

Ne peut pas établir : ni un parallélisme multicœur sans vérification des options de la version épinglée, ni une durabilité, ni une lecture d'ensemble, le constituant de conjonction n'étant pas codé pour Gambit Scheme dans la matrice.

### CHICKEN Scheme

Raison locale : système Scheme compilé vers C, absent de la base de généalogie, donc raison de mécanisme seulement, le témoin extrême d'une allocation quasi gratuite par pile C servant de nurserie, selon la stratégie de Cheney sur la pile.

Modèle mémoire et biais : collecteur copiant générationnel à deux espaces, mineur de la pile vers le tas et majeur entre semi-espaces, tas réel double de la taille annoncée, aucun comptage de références, fils verts sur continuations sans multicœur intra-processus, et le biais principal oppose allocation très rapide, copies fréquentes et double espace.

Peut établir : le débit d'allocation et la pause mineure selon le taux de survie, le coût de fils verts légers et l'effet d'une entrée-sortie bloquante sur les autres fils, avec une variante en processus pour le multicœur.

Ne peut pas établir : ni un parallélisme multicœur dans un processus, ni une isolation de faute, un crash restant fatal, ni une durabilité.

### Guile

Raison locale : système Scheme embarquable, absent de la base de généalogie, donc raison de mécanisme seulement, le témoin d'un collecteur conservatif compatible avec le code C et d'une machine virtuelle à compilation à la volée.

Modèle mémoire et biais : tas partagé, collecteur conservatif de Boehm, traçage précis côté Scheme et conservatif côté pile et données C, aucun comptage de références général, fils POSIX et futures sur réservoir, et le biais principal tient aux faux pointeurs possibles retenant des objets et au contrôle fin de l'allocation, limité.

Peut établir : le coût d'un Scheme embarqué, compilation à la volée activée et désactivée, mémoire retenue après collecte forcée et pauses publiées, avec des variantes en tableaux d'octets pour séparer coût Scheme, coût de collecte et coût d'interface C.

Ne peut pas établir : ni une isolation, une supervision ou une durabilité, absentes du système, ni un coût d'allocation comparable à un compilateur natif agressif sans déclarer ce biais.

### Janet

Raison locale : système Lisp-like embarquable à bytecode, absent de la base de généalogie, donc raison de mécanisme seulement, le témoin de tas partitionnés par fil avec messages copiés et supervision de fils.

Modèle mémoire et biais : collecteur traçant à racines explicites, aucun comptage de références, chaque fil du système hôte avec son propre tas, communication par canaux avec copie des messages, fibres coopératives sur boucle d'événements monofil, et le biais principal favorise les tâches grossières à messages copiés au détriment du partage fin et du calcul dense en bytecode.

Peut établir : le coût de copie de messages de taille croissante entre tas séparés, la pause de collecte selon le tas vivant du fil, et la détection puis le redémarrage applicatif d'un fil supervisé tué.

Ne peut pas établir : ni un débit de calcul dense natif, ni une durabilité, ni une isolation mémoire au sens d'un acteur à capacités, la partition restant celle des fils et de leurs tas.

### TXR Lisp

Raison locale : dialecte Lisp nouveau couplé à un langage de motifs de texte, absent de la base de généalogie, donc raison de mécanisme seulement, le témoin d'un processus jetable à faible empreinte, avec parallélisme par processus du système hôte et tuyaux.

Modèle mémoire et biais : collecteur présent dont le type exact reste à confirmer dans le code avant de le nommer, aucun comptage de références revendiqué, machine virtuelle à registres explicitement non native, continuations délimitées, et le biais principal défavorise le calcul face au natif partagé tout en favorisant démarrage et empreinte.

Peut établir : le passage à l'échelle en processus avec communication inter-processus comptée, le coût d'allocation à ensemble vivant constant et le temps de retour au premier résultat correct après destruction du processus.

Ne peut pas établir : ni une reprise d'état, la reprise valant redémarrage du script, ni un parallélisme à mémoire partagée, ni une propriété de Lisp en général, le dialecte étant nouveau et sa maintenance concentrée.

### Carp

Raison locale : témoin externe du prototype mémoire, codé inconnu sur les huit constituants mémoire du prototype sous la règle de citation, donc sans appui de matrice, et témoin Lisp-like à types statiques inférés compilé vers C, avec propriété et types linéaires, sans ramasse-miettes, sans machine virtuelle et sans comptage de références.

Modèle mémoire et biais : propriété transférée au passage et au retour, emprunt temporaire, destruction insérée statiquement en fin de portée, allocation et copie explicites, aucun collecteur et aucun comptage, et le biais principal déplace le coût mémoire vers les copies explicites forcées et vers les graphes cycliques partagés, difficiles à exprimer.

Peut établir : ce qu'un régime de propriété statique sans collecteur ni comptage obtient en natif sur un algorithme en propriété naturelle, copies et allocations comptées dans le produit de compilation, latence de queue mesurée, et le prix d'une variante à partage cyclique.

Ne peut pas établir : ni un parallélisme dans le langage, la concurrence n'y étant pas supportée et le passage par C sortant des garanties de propriété, ni une supervision, ni une maturité de production, le projet se déclarant projet de recherche, ni une couverture des constituants mémoire de K7PL, tous inconnus dans la matrice.

### Bone Lisp

Raison locale : interpréteur Lisp à valeurs immuables, absent de la base de généalogie, donc raison de mécanisme seulement, le témoin extrême de régions explicites sans ramasse-miettes ni comptage de références.

Modèle mémoire et biais : régions explicites semi-automatiques, évaluation dans une nouvelle région, copie de la valeur de retour dans la région précédente et libération de la région entière, aucun collecteur et aucun comptage, et le biais principal déplace le coût vers la copie de sortie de région, la discipline de bornage des durées de vie et l'interprétation.

Peut établir : la borne mémoire d'une boucle longue avec et sans région par itération, le coût de copie de sortie selon la taille du résultat et la croissance d'une région de longue vie qui accumule.

Ne peut pas établir : ni un parallélisme, aucun modèle de fils n'étant vérifié, ni une résilience au-delà du processus hôte, ni une maturité, le système se déclarant en version bêta, ni complet ni éprouvé, avec une maintenance récente non vérifiée.

## Témoins écartés ou bornés par la matrice

Elisp, Gerbil, MultiLisp et Verilisp sont des inspirations Lisp ou Scheme-like codées dans la matrice, mais aucun ne porte une raison de comparateur de mesure dans ce cadre : Elisp est un langage d'extension d'éditeur codé sur dix-sept constituants avec conjonction absent vérifié, Gerbil sur neuf constituants avec trois partiels, MultiLisp est un système historique du début des années mille neuf cent quatre-vingts sans runtime actuel vérifié, et Verilisp compte quatorze inconnus sur quinze cellules.

Erlang et Elixir portent chacun quatre constituants couverts, acteur, supervision et isolation de faute, avec en plus l'isolation mémoire couverte pour Erlang et l'hygiène des expansions couverte pour Elixir, mais le cadre de témoins Lisp retient LFE sur le même substrat, et un résultat de la machine virtuelle Erlang ne se reprend pas comme résultat LFE.

Granule est le troisième témoin externe du prototype mémoire, avec le partage gradué couvert et quatre partiels, mais sans runtime, paradigme ni modèle de données renseignés dans la base, donc sa raison reste une raison de mécanisme de types gradués, pas une raison de comparateur de mesure dans ce cadre.

## Déclaration de biais, règle commune

Pour tout comparateur à ramasse-miettes, la fiche de mesure nomme le mécanisme exact de collecte, générationnel copiant, conservatif, par processus, hybride ou non générationnel, le périmètre collecté, les réglages de tas et de générations, et rapporte allocation par opération, résidence maximale, pauses médiane, de queue et maximale, temps de collecte séparé du temps du programme quand le runtime le publie, démarrage et échauffement séparés du régime stable.

Pour tout comparateur à comptage de références, même partiel comme les grands binaires de LFE, la fiche nomme le périmètre compté, le coût par mutation partagée quand il existe, et la part des allocations comptées, en regard du comptage résiduel éventuel de K7PL, qui se mesure par couche et par régime de partage.

Pour les témoins sans ramasse-miettes ni comptage, Carp et Bone Lisp, la fiche compte avec la même granularité les copies forcées, les destructions insérées, les copies de sortie de région et la discipline de durée de vie exigée du programme, coûts déplacés et non coûts supprimés.

Plusieurs budgets mémoire rapportés à l'ensemble vivant mesuré rendent visible l'arbitrage entre espace et temps propre aux collecteurs, un budget unique pouvant inverser la lecture, et ces budgets sont des conditions de mesure déclarées, pas des seuils de réussite.

Deux régimes de charge se distinguent et se nomment : abstractions communes, où le même algorithme et les mêmes structures traversent tous les systèmes, et formes idiomatiques, où chaque système emploie ses constructions propres, le premier régime mesurant l'efficacité d'exécution à abstraction égale et le second ce que chaque langage permet réellement.

## Ce que l'ensemble des comparateurs peut et ne peut pas établir

L'ensemble des quatorze candidats peut établir des coûts de mécanismes et de régimes nommés, collecte générationnelle, collecte conservatrice, collecte par processus, propriété statique, régions explicites, copie de messages, supervision, compilation native Lisp et Scheme, abstractions fonctionnelles typées sous collecteur, avec ou sans paresse.

L'ensemble ne peut pas établir une équivalence de conjonction entre K7PL et un comparateur, aucun candidat ne tenant les trois axes ensemble, l'axe mémoire restant contraire chez les candidats à collecteur, borné à un mécanisme chez Carp et Bone Lisp, et la durabilité restant applicative ou externe chez tous.

L'ensemble ne peut pas non plus établir un classement de langages, les biais déclarés différant par candidat et les charges d'ensemble et locales répondant à des questions différentes, ni un seuil, aucun seuil n'étant posé dans cette matière.

## Points ouverts pour l'arbitrage

Premier point ouvert : ajouter un des six partiels de conjonction hors cadre, Ada, Chapel, Nim, Red avec sa couche système, Rust ou Zig, changerait le cadre de témoins et donnerait un comparateur d'ensemble plus proche sur l'axe mémoire, au prix d'une sortie du cadre Lisp et Scheme-like complété par OCaml et Haskell.

Deuxième point ouvert : Chez Scheme, CHICKEN Scheme, Guile, Janet, TXR Lisp et Bone Lisp sont absents de la base de généalogie, et Clojure et Common Lisp y figurent sans cellule, donc leur raison est une raison de mécanisme ou de système issue de la recherche sur les comparateurs, et leur entrée éventuelle dans la matrice reste un codage à faire sous la règle de citation.

Troisième point ouvert : les versions épinglées et les réglages de chaque candidat restent à arrêter au moment de la mesure, avec confirmation préalable du type exact du collecteur de TXR Lisp, du caractère du collecteur de Janet et des options de construction multicœur de Gambit Scheme.

Quatrième point ouvert : Carp et Bone Lisp portent le statut de projet de recherche ou de version bêta, donc leur rôle local de témoins sans collecteur ni comptage suppose une charge bornée à ce que ces systèmes expriment, et toute charge qui les dépasse mesure leur limite d'expression, à déclarer comme telle.

## 6. Seuils, méthode pour les fixer après les discriminants

[Choix d'auteur] Aucun seuil numérique n'est arrêté dans le présent protocole, conformément à l'ordre méthode, discriminants, seuils et langages.

[Inférence] Un seuil défendable se fixe après le pilote, sur la dispersion mesurée du dispositif, la taille d'effet qui changerait une décision de conception, et le coût de possession d'une campagne capable de le distinguer, trois quantités inconnues avant la première charge commune exécutée.

[Choix d'auteur] Procédure : écrire le discriminant et sa falsification, exécuter le pilote, publier la dispersion et les courbes, proposer le seuil avec sa justification et son effet sur la décision, le faire arbitrer par l'auteur, puis l'inscrire dans la version suivante du protocole avant toute campagne revendiquée.

[Fait documenté] Les précédents nomment la décision statistique déclarée avant mesure, pyperf, Criterion, benchstat, et l'interdiction de comparaison croisée entre versions de protocole, SPEC, MLPerf et TPC, deux règles qui bornent la procédure sans fournir les constantes.

## 7. Campagne en phases et critères de sortie

[Choix d'auteur] Phase pilote : une charge par axe et une charge commune, harnais, oracle de correction, données brutes et analyse, critère de sortie, dispositif réexécutable par un tiers et dispersion publiée, aucune revendication de performance.

[Choix d'auteur] Phase charges communes : conjonction des trois axes sur charges tenant parallélisme, mémoire et reprise ensemble, contrôles négatifs par axe, critère de sortie, falsification globale testable et courbes de budget mémoire et de reprise publiées.

[Choix d'auteur] Phase comparatifs locaux : mécanismes isolés contre témoins locaux à biais déclaré, critère de sortie, chaque résultat lu par mécanisme et régime, sans extrapolation à l'ensemble.

[Choix d'auteur] Phase ensemble : charges communes contre candidats d'ensemble, critère de sortie, coût de conjonction relatif à des régimes nommés, absences déclarées, aucun classement.

[Inférence] Chaque phase peut réfuter la suivante : un pilote sans régime stable, une charge commune tenue par contournement, un comparatif local inversé par le budget mémoire arrêtent la revendication correspondante au lieu d'être moyennés dans un score.


## 8. Arbitrages d'auteur restants

## Huit arbitrages de méthode en attente

Chaque arbitrage ci-dessous oppose des options défendables avec le coût de chacune et une recommandation ancrée sur les précédents nommés, la recommandation ne tranchant rien à la place de Cyprien et restant en attente de sa décision consignée dans le protocole écrit versionné.

### Arbitrage premier, démarrage et régime établi notés séparément ou non

Option de notation séparée, démarrage à froid, transitoire et régime stable notés séparément, d'après JetStream et Georges, Buytaert et Eeckhout : coût, des campagnes plus longues et plusieurs lectures par étalon au lieu d'une, gain, aucun coût déplacé hors champ, point décisif pour l'exécution durable et l'isolation.

Option de régime permanent seul, rapport après échauffement écarté, d'après Are We Fast Yet et DaCapo : coût, le démarrage disparaît du champ et le régime est supposé là où Barrett et ses coauteurs montrent qu'il peut ne jamais s'établir, gain, des campagnes plus courtes et comparables aux suites existantes.

Recommandation ancrée : notation séparée, car le démarrage et la reprise sont des objets de l'axe résilience et non un bruit à écarter, et car le régime stable se teste sur la série complète plutôt qu'il ne se suppose, la comparabilité avec les suites existantes se récupérant par la lecture régime stable publiée à côté des autres phases.

### Arbitrage deuxième, processus frais contre répétition en processus

Option de processus frais, répétition en processus frais avec échauffement fixe déclaré, d'après pyperf et les bifurcations de JMH : coût, démarrage payé à chaque invocation et budget de répétition consommé par les invocations, gain, pollution d'état bornée et variance entre invocations mesurée, niveau que Kalibera et Jones montrent dominant.

Option de répétition en processus, itérations dans un même processus, d'après DaCapo et Are We Fast Yet : coût, précision possiblement illusoire et état accumulé invisible, gain, régime permanent observable sur de longues séries et coût par point faible.

Recommandation ancrée : voie mixte à deux régimes nommés, processus frais pour le verdict et longues séries en processus pour le diagnostic de régime, avec règle écrite sur le régime qui porte la revendication, car la hiérarchie des variances de Kalibera et Jones interdit de fonder le verdict sur les seules itérations internes et car la détection de points de changement de Barrett et ses coauteurs demande de longues séries pour exister.

### Arbitrage troisième, budget mémoire balayé contre budget fixe

Option de budget balayé, balayage du budget mémoire en multiple du vivant et publication de la courbe du temps en fonction du budget, d'après Hertz et Berger : coût, campagnes multipliées par le nombre de points de budget et vivant maximal à mesurer avant de balayer, gain, aucune conclusion inversable par le choix du point.

Option de budget fixe déclaré par étalon : coût, le point choisi peut faire gagner n'importe quel camp entre ramasse-miettes, comptage de références et discipline sans ramasse-miettes ni comptage, gain, campagnes courtes et comparabilité immédiate entre campagnes.

Recommandation ancrée : budget balayé en courbe, car Hertz et Berger établissent que le coût d'un collecteur est une courbe en fonction du budget rapporté au vivant et car Blackburn, Cheng et McKinley montrent que la localité de l'allocation contiguë peut dominer le coût de collection, deux effets qu'un point fixe confond, le budget fixe restant admissible en exploration étiquetée non vérifiée.

### Arbitrage quatrième, oracle externe de correction ou non

Option d'oracle externe jugeant l'historique observable par les clients, d'après Jepsen et Elle, distinguant écriture acquittée, écriture perdue et écriture au sort inconnu : coût, un composant d'infrastructure à construire et à tester lui-même, gain, la correction de durabilité et d'isolation cesse d'être déclarée par le système mesuré.

Option de validation interne de sortie, somme de contrôle et sorties de référence d'après DaCapo et la suite de tests de LLVM : coût, l'oracle interne ne voit ni les effets dupliqués ni le travail acquitté perdu, gain, dispositif léger disponible dès les premiers étalons.

Recommandation ancrée : validation interne partout et oracle externe réservé aux fiches de résilience, avec frontière écrite entre les deux régimes de correction, car la validation par itération est la condition minimale de tout temps défendable selon DaCapo et MLPerf, et car seule l'observation externe rend la perte et la duplication falsifiables selon Jepsen.

### Arbitrage cinquième, randomisation de l'environnement contre hygiène figée

Option de randomisation des facteurs non éliminables, disposition mémoire, alignement, ordre des tâches et placement, d'après STABILIZER de Curtsinger et Berger et les biais d'environnement de Mytkowicz et ses coauteurs, avec maintien des randomisations de production comme la randomisation de disposition de l'espace d'adressage d'après pyperf : coût, variance plus grande et campagnes plus longues pour la même précision, gain, l'estimation porte sur l'espace des configurations et non sur un point arbitraire.

Option d'hygiène figée, machine épinglée, fréquence et turbo traités, randomisation de disposition désactivée pour réduire la variance d'après Google Benchmark : coût, le chiffre vaut pour la configuration figée et peut ne pas survivre au changement de disposition, gain, précision élevée à budget de campagne donné et régressions détectables finement.

Recommandation ancrée : hygiène figée pour le suivi longitudinal de régression et randomisation ou appariement pour les revendications comparatives, les deux doctrines étant incompatibles dans une même série selon pyperf et Google Benchmark et devant donc vivre en séries nommées séparément, car Mytkowicz et ses coauteurs interdisent de présenter un point de configuration comme une propriété du langage et car LNT montre la valeur d'une machine stable pour détecter ses propres régressions.

### Arbitrage sixième, configuration de base seule ou base et pointe

Option de configuration de base seule, mêmes réglages pour toutes les charges, d'après la moitié contraignante du modèle SPEC : coût, le potentiel d'optimisation par charge reste invisible et peut être sous-estimé, gain, aucune marge d'ajustement opportuniste et comparabilité maximale.

Option de base toujours divulguée et pointe optionnelle à réglages par charge divulgués, modèle SPEC complet : coût, deux campagnes à tenir et risque de lecture de la seule pointe par les tiers, gain, l'ajustement devient visible et comparable au lieu d'être interdit en façade et pratiqué en coulisse.

Recommandation ancrée : base seule au départ, pointe admise seulement quand le coût de possession de la double campagne est démontré soutenable et toujours publiée avec la base à côté, car SPEC montre que la pointe ne vaut que par la divulgation qui l'accompagne et car le coût de possession documenté des suites durables interdit de promettre deux campagnes avant d'en tenir une.

### Arbitrage septième, simulation déterministe, exécution réelle, ou les deux familles

Option de deux familles de fiches séparées, correction sous fautes en simulation déterministe rejouable depuis une graine, d'après FoundationDB et TigerBeetle, et coût de reprise sur exécution réelle : coût, deux infrastructures et discipline stricte de non-transfert de résultat entre familles, gain, couverture de scénarios de fautes hors de portée de l'exécution réelle et temps de reprise mesurés sur matériel.

Option d'exécution réelle seule avec injection de fautes, d'après Frisbee et le chaos engineering transposé hors production : coût, scénarios rares ou combinatoires peu couverts et fautes difficiles à rejouer à l'identique, gain, un seul dispositif et des chiffres directement interprétables en temps réel.

Recommandation ancrée : deux familles séparées et nommées, car la simulation déterministe discrimine la correction sous fautes à grande échelle de scénarios sans mesurer ni la performance réelle ni les temps de reprise sur matériel, son horloge étant simulée, et car Frisbee montre que la reprise se mesure en exécution réelle sous charge utile et charge de fautes déclarées, le transfert de résultat entre familles restant interdit par étiquette.

### Arbitrage huitième, abstractions communes, idiomatique, ou les deux régimes

Option de deux régimes nommés et séparés, abstractions communes et idiomatique par langage, d'après Marr, Daloze et Mössenböck : coût, chaque étalon écrit deux fois et règles de portage à tenir par témoin, gain, efficacité d'exécution et capacité réelle du langage distinguées sans confusion.

Option d'un seul régime idiomatique : coût, l'écart mesuré mélange compilateur, bibliothèque, discipline mémoire et style, sans attribution possible, gain, coût de possession réduit et charges plus proches de l'usage réel visé.

Recommandation ancrée : deux régimes nommés, le régime idiomatique portant les revendications sur les trois axes et le régime à abstractions communes servant de diagnostic d'efficacité d'exécution, car Marr, Daloze et Mössenböck établissent que la restriction aux abstractions communes exclut précisément les disciplines mémoire, les modèles de concurrence et les garanties qui font l'objet de K7PL, et car le coût double se borne en réservant le double régime aux étalons qui portent une revendication.

### Arbitrages de seuils et de langages, en dernier

| Arbitrage | Options | Recommandation ancrée | Décision |
|---|---|---|---|
| Seuils numériques | Fixés avant pilote, ou après dispersion du pilote | Après pilote, décision déclarée avant campagne revendiquée, précédents pyperf et benchstat |  |
| Comparateur de conjonction hors cadre Lisp | Cadre Lisp, Scheme, OCaml et Haskell seul, ou ajout d'un partiel de conjonction | Cadre seul au départ, ajout arbitré après charges communes, la matrice ne donnant aucun couvert de conjonction |  |
| Falsifications des lemmes | Rédigées dans ce protocole, ou réécrites par l'auteur | Validation d'auteur lemme par lemme, la colonne de falsification de la base étant vide |  |
| Assertions sans discriminant | Additions d'auteur écrites, ou assertions retirées des revendications | Addition ou retrait explicite, aucune mesure de substitution silencieuse |  |

## 9. Limites

[Fait documenté] Aucune mesure de K7PL n'est rapportée, aucun fragment exécutable stabilisé n'est supposé, les constantes statistiques et les seuils restent à arbitrer, les falsifications des lemmes demandent validation d'auteur, et plusieurs comparateurs locaux sont absents de la base de généalogie ou bornés à un prototype.

[Inférence] Le protocole tient comme dispositif d'inférence prêt à appliquer dès qu'une charge commune exécutable existe, et sa première épreuve réelle sera le pilote, dont la dispersion décidera des seuils, des répétitions tenables et du coût de possession.

[Choix d'auteur] Toute modification du protocole incrémente sa version, chaque chiffre publié porte sa version, et aucune comparaison croisée entre versions ne fonde une revendication.
