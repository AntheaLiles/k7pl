<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Measured performance, method synthesis, 27 December 2026 (record)

This file keeps, as received, « K7PL, performance mesurée, synthèse de méthode », which the author shared
on 31 December 2026. It carries no date; it is listed among the deliverables of 27 December 2026. It
synthesises four research reports.

The text is kept in French, its original language, and is not edited. It is not normative and records no decision. It was prepared for the author by a third-party assistant, as the author reports; its author is not recorded here. The research reports and work files it draws on are not in the repository.

Its arbitration section is repeated, with recommendations added, by the
[protocol](benchmark-protocol-2026-12-27.md). It is kept for what it alone holds: its references with
their years, the contradictions between the reports, and the list of points not verified. Its tag
« [Choix d'auteur] » marks options, not choices the author made.

---

# K7PL, performance mesurée, synthèse de méthode

## Verdict en tête

[Fait documenté] Les quatre rapports convergent sur un point qui commande tout le reste : un benchmark défendable est un dispositif d'inférence complet, composé d'une revendication falsifiable, d'une charge déclarée, d'un harnais, d'un protocole d'exécution, d'une règle statistique fixée avant lecture des résultats, d'une divulgation complète et d'un artefact réexécutable, et non un programme chronométré assorti d'un classement.

[Inférence] L'ordre arrêté par Cyprien suit donc la structure même du dispositif : méthode d'abord, discriminants ensuite, seuils et langages en dernier, car un seuil posé avant la définition du dispositif ne mesure rien de stable, et un comparateur choisi avant la revendication décide à la place de l'auteur ce qui comptera comme performance.

[Inférence] Aucun des dispositifs réels examinés ne mesure directement le cœur distinctif de K7PL, ni la mémoire sans GC ni comptage de références comme propriété du langage, ni la résilience par exécution durable et isolation au niveau du langage, donc leur valeur pour ce chantier est architecturale : comment répéter, divulguer, décider qu'un écart est réel, empêcher l'ajustement opportuniste au test, et payer le coût de possession sans épuiser un petit projet de recherche.

[Choix d'auteur] La présente synthèse ne propose aucun seuil chiffré, n'arrête aucun langage de comparaison et ne rapporte aucune mesure de K7PL, elle prépare les arbitrages de méthode qui reviennent à Cyprien, après quoi seulement les discriminants, puis les seuils et les langages, pourront être définis sans circularité.

[Fait documenté] Les trois axes servis restent ceux d'origine, performance parallèle bas niveau, sûreté mémoire sans GC ni comptage de références, résilience par exécution durable et isolation, la vérification formelle restant un moyen au service de ces axes et non un axe de performance.

## Ce que la littérature et les protocoles réels établissent

### La revendication précède la mesure

[Fait documenté] Fleming et Wallace 1986 établissent que la moyenne arithmétique de résultats normalisés produit des conclusions incohérentes selon la normalisation choisie, alors que la moyenne géométrique de ratios est invariante au choix de la référence, et Smith 1988 montre que moyenne arithmétique des temps, moyenne harmonique des débits et moyenne géométrique des ratios ne répondent pas à la même question.

[Inférence] Un score unique fusionnant les trois axes de K7PL est donc à écarter du protocole, chaque axe gardant sa métrique primaire propre, et toute agrégation transversale ultérieure relèvera d'un choix d'auteur explicite avec pondérations publiées, jamais d'un défaut d'outil.

[Fait documenté] Hoefler et Belli 2015, sur un échantillon stratifié de 120 articles de calcul parallèle, codifient douze règles dont la déclaration de la base de comparaison, la justification de tout sous-ensemble rapporté et la documentation de tous les facteurs variables, et van der Kouwe et al. 2019 relèvent vingt-deux fautes de benchmark en sécurité des systèmes, avec une moyenne d'environ cinq fautes par article sur 50 articles examinés.

[Inférence] La grille d'auto-audit publiée avec chaque campagne, base inadaptée, charge non représentative, paramètres favorisant un système, résultats sélectionnés, fait partie du dispositif et non de sa présentation.

### La charge est une décision scientifique

[Fait documenté] Eeckhout, Vandierendonck et De Bosschere 2002 posent deux questions distinctes, quels programmes et quelles entrées par programme, et situent les couples programme et entrée dans un espace de comportement pour sélectionner un sous-ensemble qui couvre l'espace plutôt qu'un sous-ensemble commode.

[Fait documenté] Blackburn et al. 2006, avec DaCapo, établissent que la sélection des benchmarks est une décision scientifique puisque les benchmarks pilotent la recherche et l'industrie, et que des méthodologies héritées d'autres langages masquent les compromis propres au système mesuré, compromis de compilation dynamique et de GC dans leur cas.

[Fait documenté] Van Ertvelde et Eeckhout 2010 rappellent quatre exigences sur une charge réduite ou générée, représentativité, durée courte, utilisabilité et non-divulgation, qu'aucune technique de réduction ne satisfait toutes à la fois.

[Inférence] Chaque étalon K7PL futur sera donc un couple programme et entrées indissociable, livré avec l'axe servi, le comportement visé, les candidats écartés et leurs raisons, et toute réduction de charge déclarera ce qu'elle préserve et ce qu'elle détruit par axe, car un étalon mémoire raccourci peut supprimer précisément le régime de pression qui discrimine les stratégies.

### La répétition a une hiérarchie et le régime établi se démontre

[Fait documenté] Kalibera et Jones 2013 décomposent la variance en niveaux, entre invocations du processus, entre itérations dans une invocation et entre constructions du binaire, la variance entre invocations dominant souvent, de sorte que répéter des itérations dans un seul processus donne une précision illusoire.

[Fait documenté] Georges, Buytaert et Eeckhout 2007 montrent que les méthodologies dominantes de leur époque pouvaient inverser les conclusions faute d'analyse statistique du non-déterminisme, et plaident pour quantifier séparément démarrage et régime établi avec intervalles de confiance.

[Fait documenté] Barrett et al. 2017, par détection de points de changement sur les séries d'itérations de HotSpot et PyPy, montrent que beaucoup de couples benchmark et machine virtuelle n'atteignent jamais un régime établi stable, ce qui invalide l'écartement d'un nombre fixe d'itérations de warmup suivi d'une moyenne.

[Fait documenté] Antoch et al. 2026 décrivent, sur des charges Renaissance plus grandes, des segments de régime stable séparés par des changements brusques, et une méthodologie dont les intervalles manquent la vraie performance plus de 20 pour cent moins souvent que les méthodologies existantes, référence récente dont la duplication de DOI reste à éclaircir avant citation normative.

[Inférence] Aucun étalon du protocole ne supposera donc un régime établi, l'existence et la stabilité du régime seront testées sur la série temporelle complète publiée avec les résultats, et un étalon sans régime stable sera rapporté comme tel plutôt que résumé par une moyenne.

### L'environnement est une variable, pas un décor

[Fait documenté] Mytkowicz et al. 2009 montrent que modifier un aspect apparemment anodin du dispositif, taille de l'environnement, ordre d'édition de liens, voire nom d'utilisateur Unix via l'alignement mémoire, peut déplacer les performances d'environ 10 pour cent et produire des conclusions fausses sans rien faire d'évidemment incorrect.

[Fait documenté] Curtsinger et Berger 2013, avec STABILIZER, re-randomisent en cours d'exécution la disposition du code, de la pile et des objets du tas, échantillonnant ainsi l'espace des configurations mémoire au lieu de mesurer un point arbitraire de cet espace.

[Fait documenté] Laaber, Scheuner et Leitner 2019, sur plus de 4,5 millions de points de mesure Java et Go sur trois nuages publics, trouvent un coefficient de variation allant de 0,03 pour cent à plus de 100 pour cent selon le benchmark et l'instance, mais montrent que contrôle et traitement sur les mêmes instances en ordre randomisé permettent de détecter des ralentissements de 10 pour cent ou moins avec une confiance élevée.

[Inférence] Tout facteur connu comme influent, alignement, disposition mémoire, variables d'environnement, placement, fréquence, voisinage, sera enregistré dans l'artefact, puis randomisé, varié systématiquement ou apparié entre contrôle et traitement, jamais figé en silence, et les chiffres de référence viendront de matériel caractérisé plutôt que d'instances anonymes.

### La mémoire se mesure en courbe, pas en point

[Fait documenté] Blackburn, Cheng et McKinley 2004, en comparant dans un même cadre copie semi-espace, mark-sweep et comptage de références, avec et sans générations, montrent que les bénéfices de localité de l'allocation contiguë dominent souvent les coûts de collection des collecteurs générationnels face à l'absence de collection.

[Fait documenté] Hertz et Berger 2005, avec un gestionnaire oraculaire qui libère au plus tôt, quantifient le compromis temps et espace : un collecteur générationnel égale la gestion explicite à environ cinq fois la mémoire vive nécessaire, accuse environ 17 pour cent de retard moyen à trois fois, environ 70 pour cent à deux fois, et un ordre de grandeur quand la pagination s'en mêle, chiffres datés de collecteurs et de machines de 2005.

[Inférence] L'absence de GC et de comptage de références ne donne donc aucun avantage de performance par principe, et tout étalon mémoire rapportera une courbe temps en fonction du budget mémoire accordé, budget exprimé en multiple du vivant maximal mesuré, car un point unique choisi librement peut inverser la conclusion entre GC, comptage de références et discipline sans GC ni RC.

[Fait documenté] Bacon, Cheng et Rajan 2004 montrent que traçage et comptage de références sont des duaux et que les collecteurs performants des deux familles sont des hybrides, comptage différé d'un côté, collecte générationnelle de l'autre, donc l'étiquette GC ou RC ne suffit pas à identifier un biais.

[Inférence] La fiche de chaque système mesuré nommera le mécanisme exact, traçage générationnel, comptage différé, hybride, barrières, régime de budget mémoire et maturité de l'implémentation, et la revendication sans GC ni RC de K7PL se falsifiera par trois prédictions séparément testables, absence de pause de collecte, absence de coût par mutation partagée, empreinte bornée par le vivant plus la fragmentation.

### La queue de distribution et la reprise sont des objets mesurables

[Fait documenté] Dean et Barroso 2013 établissent que, dans les services à grande échelle, les percentiles extrêmes de latence dominent l'expérience dès qu'une requête se déploie en éventail, les causes incluant GC, pagination, throttling thermique et interférences.

[Fait documenté] Nikolaidis et al. 2021, avec Frisbee, traitent la reprise après panne comme objet de benchmark à part entière en combinant charge de travail cliente et charge de fautes, fautes classées selon leur effet immédiat sur l'état du système, avec métriques de comportement de reprise, dans un environnement Kubernetes dont la granularité de faute est le conteneur et le nœud.

[Inférence] L'axe résilience hérite de cette architecture, charge utile et charge de fautes déclarées séparément, fautes classées par effet sur l'état, métriques de détection, de reprise, de perte ou de duplication de travail et de comportement de queue pendant l'incident, au lieu d'un temps de redémarrage isolé sans contexte de charge.

### L'artefact fait partie du résultat

[Fait documenté] Collberg et Proebsting 2016 trouvent, sur environ 600 articles ACM de systèmes, qu'environ un tiers seulement était répétable avec un effort minimal, faute d'artefacts partagés et constructibles.

[Fait documenté] Hermann, Winter et Siegmund 2020 relèvent des incohérences terminologiques problématiques sur la réplicabilité dans les processus d'évaluation d'artefacts, et Winter et al. 2022 montrent sur une décennie que les artefacts évalués diffèrent des non évalués sur des critères de qualité sans gagner généralement en visibilité.

[Inférence] Le protocole définira ses propres termes, répétabilité à dispositif identique, reproductibilité par un tiers sur le même matériel, réplicabilité sur matériel différent, attachera à chaque résultat le niveau effectivement atteint, et jugera l'artefact sur disponibilité durable, documentation, complétude, cohérence avec les revendications et réutilisabilité.

[Fait documenté] Scherer 2026, prépublication sans relecture par les pairs vérifiable, défend une boucle mesurer, expliquer, tester, améliorer, où chaque résultat saillant reçoit une explication testée, où la suite d'étalons est elle-même testée comme un programme, et où des résultats non testés sont présumés faux.

[Inférence] Cette boucle donne au protocole son régime de vie, un écart saillant sans explication testée bloque la revendication correspondante au lieu d'être publié tel quel, à condition de la traiter comme signal de méthode et non comme standard établi.

### Quatre objets réels souvent confondus

[Fait documenté] Le volet protocoles réels distingue quatre objets : le protocole normatif qui fixe les règles de validité d'un chiffre, comme SPEC, MLPerf et TPC ; la suite de programmes qui fournit des charges versionnées, comme DaCapo, Renaissance, JetStream, Speedometer et PyPerformance ; le harnais qui exécute, répète, chronomètre et analyse, comme JMH, Criterion.rs, Google Benchmark, pyperf, hyperfine, LNT et Phoronix Test Suite ; le tableau de classement qui publie des chiffres comparés, comme le Benchmarks Game, les rounds MLPerf, les résultats TPC et OpenBenchmarking.org.

[Inférence] Adopter un harnais ne donne aucun protocole de publication, adopter une suite ne donne aucune règle de décision statistique, et entrer dans un classement expose à une interprétation que le protocole sous-jacent ne soutient pas toujours, donc l'ordre d'emprunt défendable pour K7PL est protocole écrit d'abord, harnais ensuite, charges propres ensuite, classement jamais sans protocole qui le borne.

[Fait documenté] SPEC illustre la divulgation obligatoire, la distinction entre configuration base à mêmes réglages pour toutes les charges et configuration peak à réglages par charge divulgués, l'interdiction de reconnaître les benchmarks dans les flags, et l'agrégation en moyenne géométrique de ratios, avec une licence et une cible processeur et compilateur non transposables comme suite.

[Fait documenté] MLPerf illustre les rounds versionnés, les divisions Closed et Open, l'interdiction de détection du benchmark et d'optimisation sur les entrées, la revue sous embargo avant publication et l'étiquette de résultat non vérifié hors revue, participation non transposable mais gouvernance transposable à échelle réduite.

[Fait documenté] TPC illustre le rapport de divulgation complet, la séparation entre résultat officiel audité et dérivé étiqueté, et l'interdiction de comparer un chiffre maison à une référence d'un autre protocole, discipline documentaire transposable sans la participation.

[Fait documenté] JetStream 3 note séparément démarrage en première itération, pire cas et cas moyen, à poids égaux, et retire ou dépondère les microbenchmarks sur-ajustés, tandis que Speedometer 3 inclut le coût asynchrone différé au lieu de s'arrêter au retour synchrone, deux mécanismes directement pertinents pour une exécution durable où le coût peut suivre l'accusé de réception.

[Fait documenté] pyperf répète en processus frais avec calibration à durée cible, warmup fixe déclaré, métadonnées machine obligatoires, données brutes en JSON versionné, outliers comptés et montrés, et décision par test statistique déclaré, tandis que Criterion.rs rapporte intervalle de confiance par bootstrap, outliers de Tukey sans retrait et seuil de bruit déclaré, et que benchstat de Go rapporte médiane, intervalle et p-value en avertissant que significatif ne veut pas dire grand.

[Inférence] Ces harnais fournissent des modèles de décision statistique et de conservation du brut, mais leurs défauts chiffrés ne se reprennent pas sans justification propre, un emprunt de seuil de bruit ou de niveau de confiance sans ancrage resterait non fondé.

## Architecture de test candidate, objet par objet

[Choix d'auteur] L'architecture candidate décompose le dispositif en sept objets distincts, chacun auditable et contestable indépendamment des autres, et chaque objet ci-dessous nomme le précédent qui l'ancre et l'endroit où ce précédent s'arrête.

### Objet 1, la revendication

[Choix d'auteur] Chaque fiche de test porte une revendication falsifiable par axe, écrite avant exécution, avec hypothèse sur le mécanisme, métrique primaire unique, base de comparaison nommée, condition de falsification, et mention explicite de ce que le test ne mesure pas, cette mention bornant la revendication autorisée par le résultat.

[Fait documenté] Le précédent qui ancre cet objet est double, Hoefler et Belli 2015 pour la base nommée et les sous-ensembles justifiés, et le chaos engineering décrit par Basiri et al. 2016 pour l'hypothèse d'état stable chiffrée avant injection de faute, comparée à un groupe témoin non perturbé.

[Inférence] Le précédent s'arrête avant K7PL sur un point : aucun des deux ne dit quelle revendication un langage sans fragment exécutable stabilisé peut porter, donc les premières revendications porteront sur des mécanismes et des courbes prédites, pas sur un niveau de performance absolu.

### Objet 2, la charge

[Choix d'auteur] La charge est un couple programme et entrées, caractérisé avant mesure sur les dimensions qui comptent pour l'axe, taux d'allocation, durée de vie, mutation et taille du vivant pour la mémoire, ensembles de travail, localités, partages et synchronisations pour le parallélisme, état, journal et rayon d'impact pour la résilience, avec une date de péremption et une revalidation périodique.

[Fait documenté] Les précédents sont Eeckhout et al. 2002 pour la couverture de l'espace de comportement, DaCapo et sa refonte Chopin pour la caractérisation multidimensionnelle sans score unique, PARSEC pour la caractérisation préalable des charges parallèles, et SPLASH-3 pour la leçon inverse, une suite vieillit par ses hypothèses de synchronisation et un résultat sur une charge entachée de courses mesure le bogue.

[Inférence] Le précédent s'arrête là où commence le domaine de K7PL, encore en construction : la représentativité des étalons relèvera longtemps d'un argument d'auteur explicite et révisable plutôt que d'une propriété mesurée, et cet argument fera partie de la fiche.

### Objet 3, le harnais

[Choix d'auteur] Le harnais exécute, répète, chronomètre, valide la sortie à chaque itération chronométrée, rend le résultat observable par un puits explicite contre l'élimination de code mort, et conserve les données brutes avec les métadonnées machine en format versionné.

[Fait documenté] Les précédents sont DaCapo pour les callbacks par itération et la validation de sortie, le Benchmarks Game pour la sortie attendue contrôlée avant mesure et les données brutes téléchargeables, LLVM test-suite pour les sorties de référence avant les temps, MLPerf pour la séparation entre runs de performance et runs d'exactitude, et JMH, Criterion.rs, Google Benchmark et Go pour les puits explicites, Blackhole, black_box, DoNotOptimize et ClobberMemory, b.Loop.

[Inférence] Le précédent s'arrête à l'instrumentation propre à K7PL : aucun harnais existant ne connaît les compteurs de la discipline mémoire sans GC ni RC ni ceux de la reprise, copies forcées, destructions, octets de journal par opération utile, donc le harnais K7PL empruntera la discipline et écrira ses compteurs.

### Objet 4, le protocole d'exécution

[Choix d'auteur] Le protocole d'exécution fixe la hiérarchie des répétitions, invocations indépendantes et reconstructions d'abord, itérations internes ensuite, le traitement des phases, démarrage, transitoire et régime stable testés sur la série complète, l'hygiène d'environnement écrite, machine épinglée, ordre randomisé ou apparié, caches chauds ou purgés selon la question, et les balayages de variable qui traversent au moins un point de rupture attendu.

[Fait documenté] Les précédents sont Kalibera et Jones 2013 pour la hiérarchie des variances, Barrett et al. 2017 et Antoch et al. 2026 pour le régime non supposé, pyperf pour les processus frais et la calibration, LNT et Google Benchmark pour l'hygiène d'environnement, BenchExec pour la purge des caches et l'exclusion de la première mesure, et les suites par axe pour les balayages, travailleurs, taille, grain, budget mémoire, longueur de journal.

[Inférence] Le précédent s'arrête sur les constantes non maîtrisables, fréquence turbo, voisins de machine virtuelle, placement NUMA, qui seront déclarées comme limites dans la fiche quand la machine ne permet pas de les tenir, au lieu d'être passées sous silence.

### Objet 5, la statistique

[Choix d'auteur] La règle statistique est fixée avant mesure : estimateur déclaré par métrique selon la question, minimum pour le coût intrinsèque sans interférence, médiane et percentiles élevés pour le comportement vécu, taille d'effet avec intervalle comme forme normale du résultat, ratios agrégés en moyenne géométrique ou médiane avec intervalle, temps absolus publiés, outliers comptés et montrés sans retrait, percentiles de latence jamais moyennés entre instances.

[Fait documenté] Les précédents sont Fleming et Wallace 1986 et Smith 1988 pour l'agrégation, Chen et Revels 2016 pour le choix d'estimateur en environnement bruyant, Criterion.rs, pyperf et benchstat pour la décision déclarée avant mesure, YCSB pour l'interdiction de moyenner des percentiles et la fusion d'histogrammes HDR, et Dean et Barroso 2013 pour la queue de distribution comme phénomène.

[Inférence] Le précédent s'arrête avant le choix des constantes statistiques du protocole K7PL, seuil de bruit, niveau de confiance, statistique primaire par axe, qui relèvent d'un arbitrage d'auteur éclairé par ces précédents et non déduit d'eux.

### Objet 6, la divulgation

[Choix d'auteur] Chaque chiffre publié porte sa version de protocole, sa configuration complète, ses réglages, ses constantes non maîtrisables, son niveau de répétabilité, reproductibilité ou réplicabilité atteint, et son étiquette, résultat conforme, résultat dérivé ou résultat non vérifié, avec interdiction de comparaison croisée entre étiquettes.

[Fait documenté] Les précédents sont SPEC pour la divulgation obligatoire et la distinction base et peak, TPC pour le rapport complet et l'étiquetage des dérivés, MLPerf pour la version de protocole portée par chaque chiffre et l'étiquette non vérifiée, Renaissance pour l'avertissement écrit sur les défauts, l'inventaire public de validation et de non-validation et la note d'impact performance des mises à jour de dépendances.

[Inférence] Le précédent s'arrête à l'audit externe, hors de portée et hors de propos à cette échelle : la relecture croisée documentée avant publication tient lieu de contrôle, et son absence éventuelle se déclare au lieu de se compenser en silence.

### Objet 7, l'artefact

[Choix d'auteur] L'artefact de benchmark, sources, scripts, configuration, données brutes, analyse, graines et versions épinglées, est un livrable du protocole au même titre que les chiffres, versionné, à identifiant pérenne quand la publication l'exige, et réexécutable par un tiers sans connaissance orale du dispositif.

[Fait documenté] Les précédents sont Collberg et Proebsting 2016 pour le coût de l'absence d'artefact, Hermann et al. 2020 et Winter et al. 2022 pour les critères de qualité, LNT pour le suivi longitudinal de régression sur machine stable plutôt que le classement, et les suites durables citées au volet par axe, STREAM, NAS, DaCapo, Graph500, pour les règles d'exécution publiques, les classes de taille nommées et le format de sortie stable.

[Inférence] Le précédent s'arrête au coût de possession, qui fait partie de l'architecture : une suite que personne ne peut relancer, faute de machine, de graine, de version épinglée ou de temps, cesse de falsifier quoi que ce soit, donc le nombre de charges et de comparateurs se dimensionne sur le coût de possession réel d'un petit projet.

## Matrice axe, métrique, piège, contrôle

[Inférence] La matrice ci-dessous fusionne les matrices par axe du volet architecture, une ligne par couple métrique et piège, le contrôle étant la condition qui rend la mesure falsifiante.

| Axe | Métrique candidate | Piège qui rend la mesure non falsifiante | Contrôle |
|---|---|---|---|
| Parallélisme | Accélération | Base séquentielle lente ou programme à un travailleur handicapé par le surcoût parallèle | Accélération relative et absolue publiées ensemble, temps séquentiel de référence joint |
| Parallélisme | Efficacité parallèle | Problème qui grandit en silence pendant le balayage en travailleurs | Classes de taille nommées, travail total vérifié par l'oracle à chaque point |
| Parallélisme | Temps de résolution | Ensemble de travail tenant en cache aux petites tailles, pente faussée | Balayage de taille traversant les niveaux de cache, plafond STREAM mesuré sur la même machine |
| Parallélisme | Débit | Latence de queue sacrifiée pour le débit moyen | Débit rapporté à percentile de latence fixé, distribution publiée |
| Parallélisme | Temps par étape | Travailleur lent masqué par la moyenne | Distribution par travailleur, percentile élevé, déséquilibre explicite |
| Parallélisme | Tout temps parallèle | Placement NUMA et affinité non déclarés, écart supérieur à l'effet mesuré | Placement et affinité en constantes de fiche, balayage de placement dédié |
| Parallélisme | Tout temps parallèle | Contention et partage faux confondus avec le coût du langage | Balayage de grain et d'espacement à algorithme constant |
| Parallélisme | Tout temps parallèle | Charge entachée de courses reprise d'une suite ancienne | Audit de synchronisation, version exacte de la charge, oracle de correction |
| Mémoire | Temps total | Tas généreux rendant la collecte presque gratuite, ou tas minuscule la faisant paginer | Courbe temps contre budget en multiple du vivant, régime déclaré |
| Mémoire | Temps total | Allocation éliminée par le compilateur, charge ne stressant plus la mémoire | Objets qui s'échappent de façon vérifiable, volume alloué mesuré, oracle sur les données |
| Mémoire | Pause maximale | Pause du collecteur confondue avec latence applicative | Latence applicative en métrique primaire, pause en diagnostic |
| Mémoire | Empreinte | Mémoire virtuelle ou réservée rapportée au lieu de la résidente, vivant supposé | Empreinte résidente rapportée au vivant mesuré, fragmentation séparée |
| Mémoire | Débit d'allocation | Construction sans parcours, localité jamais exercée, défaut documenté de GCBench | Phases construire, parcourir, libérer chronométrées séparément |
| Mémoire | Temps sous mutation | Comptage de références invisible dans un programme à faible mutation | Balayage du taux de mutation et du partage, mécanisme du comparateur nommé |
| Mémoire | Temps de libération | Cascade déterministe concentrée hors de la fenêtre mesurée | Libération dans la fenêtre, distribution de latence pendant la libération |
| Mémoire | Tout temps mémoire | Allocateur système différent entre systèmes comparés | Allocateur en constante de fiche, ou balayage d'allocateur déclaré |
| Résilience | Temps de reprise | Panne injectée à vide, état vide ou journal court | Injection sous charge, état et journal balayés, reprise jusqu'au retour à l'état stable |
| Résilience | Travail perdu | Sémantique d'acquittement tue, perte compatible avec une promesse faible non déclarée | Promesse nommée dans la fiche, oracle externe sur l'historique client |
| Résilience | Effets dupliqués | Effet externe simulé sans clé d'idempotence, duplication invisible | Effet compté par un témoin externe, clé d'idempotence déclarée ou absente |
| Résilience | Disponibilité pendant la faute | Moyenne sur longue fenêtre diluant l'indisponibilité | Débit utile et latence de queue par fenêtre courte, témoin non perturbé |
| Résilience | Nombre de redémarrages | Boucle de redémarrage masquant un bogue permanent | Intensité et fenêtre de supervision déclarées, escalades comptées |
| Résilience | Correction sous fautes | Simulation déterministe citée comme preuve de performance ou de temps réel | Familles de fiches séparées, correction en simulation, coût en exécution réelle |
| Résilience | Isolation | Unité fautive sans voisins mesurés, contagion invisible | Voisins instrumentés, latence et débit des unités saines pendant la faute |
| Résilience | Coût du journal | Journalisation mesurée seulement pendant la reprise | Taxe en régime sain par opération utile, croissance du rejeu balayée |
| Transversal | Tout écart rapporté | Régime établi supposé, warmup écarté sans démonstration | Série temporelle complète publiée, régime testé, démarrage noté séparément |
| Transversal | Tout écart rapporté | Facteur d'environnement figé en silence, alignement, disposition, voisinage | Environnement enregistré, facteur randomisé, varié ou apparié |
| Transversal | Tout ratio agrégé | Moyenne arithmétique de ratios, score unique entre axes incommensurables | Moyenne géométrique ou médiane avec intervalle, temps absolus, aucun score unique |
| Transversal | Tout temps | Sortie non vérifiée, programme faux ou tronqué gagnant contre programme correct | Validation de sortie à chaque itération, oracle de correction dans la fiche |

## Diagramme textuel du dispositif

[Inférence] Le diagramme ci-dessous se lit de haut en bas comme la chaîne de production d'un chiffre, et de bas en haut comme la chaîne de contestation, chaque objet pouvant être attaqué sans rouvrir les autres.

```text
REVENDICATION par axe, falsifiable, écrite avant exécution
  hypothèse de mécanisme, métrique primaire, base nommée,
  condition de falsification, ce que le test ne mesure pas
        |
CHARGE, couple programme et entrées caractérisé
  axe servi, comportement visé, candidats écartés et raisons,
  date de péremption, réduction déclarée si charge raccourcie
        |
HARNAIS, exécution et observation
  validation de sortie par itération, puits explicite,
  compteurs par axe, données brutes et métadonnées versionnées
        |
PROTOCOLE D'EXÉCUTION, répétitions et environnement
  invocations indépendantes d'abord, phases testées,
  balayages traversant un point de rupture,
  facteurs d'environnement enregistrés puis randomisés ou appariés
        |
STATISTIQUE, règle fixée avant mesure
  estimateur par question, taille d'effet avec intervalle,
  ratios en moyenne géométrique, temps absolus, outliers montrés
        |
DIVULGATION, étiquette portée par chaque chiffre
  version de protocole, configuration, constantes non maîtrisables,
  niveau répétabilité, reproductibilité ou réplicabilité atteint
        |
ARTEFACT, réexécutable par un tiers
  sources, scripts, graines, versions épinglées, brut, analyse
        |
BOUCLE : mesurer, expliquer, tester, améliorer
  écart sans explication testée, revendication bloquée
  charge trompeuse ou redondante, retrait avec trace attachée
```

## Mécanismes transposables, classés par ce qu'ils changent

[Inférence] Le classement suit l'ordre des rapports, de ce qui change le sens d'un résultat vers ce qui change sa durée de vie, et chaque mécanisme nomme son précédent.

[Choix d'auteur] Premier mécanisme, il change ce qu'un résultat veut dire : écrire le protocole avant la première mesure revendiquée, avec version de protocole portée par chaque chiffre, d'après les rounds MLPerf, les versions TPC et SPEC, car un chiffre sans version de protocole devient incomparable dès que le protocole bouge, et le protocole bougera.

[Choix d'auteur] Deuxième mécanisme, il change le statut des chiffres : séparer résultat conforme, résultat dérivé et résultat non vérifié, avec étiquetage obligatoire et interdiction de comparaison croisée, d'après le Fair Use TPC et le messaging MLPerf, ce qui protège les explorations rapides sans les laisser contaminer les revendications.

[Choix d'auteur] Troisième mécanisme, il change la visibilité de l'ajustement au test : distinguer configuration base à mêmes réglages pour toutes les charges et configuration peak à réglages par charge divulgués, d'après SPEC, et interdire la reconnaissance du benchmark et l'optimisation sur les entrées, clauses SPEC et MLPerf reprises en remplaçant l'audit externe par une relecture croisée documentée.

[Fait documenté] Quatrième mécanisme, il change ce qui compte comme mesure : valider la sortie à chaque itération chronométrée, checksum DaCapo, sortie attendue du Benchmarks Game, sorties de référence LLVM test-suite, exactitude séparée MLPerf, car un temps sans sortie vérifiée ne mesure rien de défendable pour un langage dont la sémantique bouge encore.

[Choix d'auteur] Cinquième mécanisme, il change la comparaison entre langages : définir un noyau d'abstractions comparable et des guidelines de portage avant tout code de comparaison, d'après Are We Fast Yet et Marr, Daloze et Mössenböck 2016, en déclarant hors champ ce qui n'est pas comparé, le noyau K7PL devant couvrir parallélisme, allocation et libération, reprise et isolation là où le noyau objets et fermetures existant s'arrête.

[Fait documenté] Sixième mécanisme, il change la valeur des répétitions : répéter en processus frais avec warmup fixe déclaré et calibration à durée cible, modèle pyperf, forks JMH, count minimal de benchstat, le processus frais bornant la pollution d'état et la calibration évitant de chronométrer du bruit d'horloge.

[Fait documenté] Septième mécanisme, il change la décision : décider par statistique déclarée avant mesure, test chez pyperf, bootstrap et seuil de bruit chez Criterion.rs, médiane, intervalle et p-value chez benchstat, intervalle chez le Benchmarks Game, les constantes restant à justifier en propre.

[Fait documenté] Huitième mécanisme, il change le traitement des extrêmes : rapporter les outliers sans les supprimer, comptés et montrés chez pyperf et Criterion.rs, détectés avec remédiation chez hyperfine, et ne jamais moyenner des percentiles, avertissement YCSB avec fusion d'histogrammes, car pour la résilience la queue de distribution est souvent le phénomène et non le bruit.

[Choix d'auteur] Neuvième mécanisme, il change le périmètre temporel mesuré : noter démarrage, cas moyen et pire cas séparément, d'après JetStream 3, et inclure le coût asynchrone différé, d'après Speedometer 3, car écarter le warmup sans noter le démarrage, ou s'arrêter à l'accusé de réception d'une exécution durable, déplace le coût hors du champ mesuré.

[Fait documenté] Dixième mécanisme, il change la contestabilité : conserver données brutes et métadonnées machine en format versionné, JSON pyperf et Google Benchmark, CSV du Benchmarks Game, en-têtes Go, métadonnées LNT, détection Phoronix jointe au résultat, car sans brut conservé aucune réanalyse ni contestation ultérieure n'est possible.

[Choix d'auteur] Onzième mécanisme, il change le rang des métriques : mettre les métriques non temporelles au premier rang dans le même format que le temps, allocations Go, pic mémoire hyperfine, latences de queue DaCapo et YCSB, car pour la mémoire sans GC ni RC et pour la reprise après panne ces compteurs décideront avant le temps, ou contre lui.

[Choix d'auteur] Douzième mécanisme, il change l'usage des chiffres : suivre les régressions en longitudinal sur machine stable plutôt que publier des classements, modèle LNT, baseline Criterion.rs, comparaison pyperf, un petit projet gagnant plus à détecter ses propres régressions qu'à se classer contre des implémentations mûres sur des charges étrangères.

[Fait documenté] Treizième mécanisme, il change la lisibilité des dérives : documenter l'impact performance possible de chaque mise à jour de dépendance et l'inventaire de validation charge par charge, notes Renaissance, caractérisation DaCapo, corrections d'égalité de travail Speedometer, car avec Lean, Veil et les oracles qui bougent une dérive de chiffre sans note de cause devient vite ininterprétable.

[Inférence] Quatorzième mécanisme, il change la forme des courbes attendues : balayer une variable à la fois à travers un point de rupture, travailleurs, taille, grain, budget mémoire, longueur de journal, et publier la courbe entière, car la rupture de pente localise le mécanisme là où un point isolé ne localise rien, avec deux contrôles négatifs par axe, retirer le mécanisme et vérifier que l'effet disparaît, dégrader un paramètre et vérifier que la mesure réagit dans le sens prédit.

## Anti-modèles à écarter, avec raisons documentées

[Fait documenté] Le classement de programmes jouets lu comme classement de langages est refusé par le Benchmarks Game lui-même, qui se dit profondément inintéressé par cette interprétation, et critiqué par Marr et al. pour des règles trop permissives et une variation trop grande pour fonder beaucoup de conclusions scientifiques.

[Inférence] Entrer K7PL dans un tel classement exposerait le projet à l'interprétation refusée, avec des programmes optimisés par des tiers pour la tâche, sans rapport avec les trois axes.

[Fait documenté] Les répétitions par défaut présentées comme protocole sont explicitement récusées par Renaissance, dont le README limite ses défauts à une évaluation visuelle rapide, et Google Benchmark répète une fois par défaut sans test de significativité intégré, donc un chiffre unique sans dispersion produit par un défaut d'outil est un anti-modèle même quand l'outil est excellent.

[Fait documenté] YCSB ne fournit ni warmup normatif ni disclosure imposée, et OpenBenchmarking.org publie des résultats déclaratifs sans audit ni vérification d'identité, donc des chiffres publiés sans propriétés, versions, matériel et warmup reposent sur la confiance et non sur le dispositif.

[Choix d'auteur] Le score unique précoce est un anti-modèle pour K7PL : SPEC, JetStream et Speedometer agrègent en moyenne géométrique à poids égaux, DaCapo assume au contraire l'absence de score officiel avec une caractérisation sur 47 dimensions, et un score unique figerait des pondérations entre parallélisme, mémoire et résilience avant la définition des discriminants, ordre inverse de celui arrêté.

[Fait documenté] Écarter le warmup et ne rapporter que le régime permanent est le choix documenté d'Are We Fast Yet en peak et de DaCapo en dernière itération, défendable dans leur question, alors que JetStream 3 note le démarrage séparément et que le Benchmarks Game l'inclut.

[Inférence] Reprendre l'écartement sans noter le démarrage ferait disparaître un coût que K7PL, en exécution durable et isolation, ne peut pas traiter comme négligeable par défaut.

[Fait documenté] Moyenner des percentiles de latence est explicitement averti comme fautif par YCSB, qui impose la fusion d'histogrammes HDR entre instances clientes, défaut qui guette toute agrégation de queues entre processus, machines ou reprises après panne.

[Fait documenté] Le coût de possession suit les charges et la matrice d'implémentations, pas le harnais : quatorze ans de refonte DaCapo, un an et demi multi-entreprises pour JetStream 3, installations abandonnées chez Are We Fast Yet, mainteneur unique et état STOPPED au Benchmarks Game, absence de release taguée Phoronix depuis 2022 et YCSB depuis 2019 malgré des commits.

[Inférence] Un protocole K7PL promettant beaucoup de charges, beaucoup de langages et un classement public reproduirait ces trajectoires à petite échelle, charges vieillissantes, matrice ingérable, puis régime minimal.

[Fait documenté] Les transitions d'outillage cassent les séries : LNT v5 avec format et API différents de v4 fin 2026, SPEC CPU 2017 retiré en novembre 2026, scores JetStream non comparables entre versions, dépendances Renaissance changeant le code exécuté à source inchangée, donc versions, commits et format de données épinglés et ruptures de série notées conditionnent toute lecture longitudinale.

[Fait documenté] GCBench, test de sanité pour développeurs de collecteurs selon sa propre documentation, construit des arbres sans les parcourir après construction, donc un bon résultat GCBench n'autorise aucune revendication sur le coût d'usage des données, la localité et le coût d'accès étant supprimés par construction.

## Place des comparateurs Lisp, OCaml et Haskell

[Inférence] Les comparateurs entrent dans le dispositif comme témoins à biais identifié, chacun éclairant un mécanisme, et non comme entrées d'un classement : la question posée à un témoin est ce que son biais rend visible chez K7PL, jamais qui gagne.

[Fait documenté] Marr, Daloze et Mössenböck 2016 distinguent les étalons restreints à des abstractions communes, qui mesurent l'efficacité du compilateur et de l'exécution entre implémentations mûres, et ce que cette restriction exclut, disciplines mémoire, modèles de concurrence et garanties.

[Choix d'auteur] Le dispositif distingue donc deux régimes d'étalons nommés, abstractions communes pour l'efficacité d'exécution, étalons idiomatiques par langage pour ce que chaque langage permet réellement, en nommant à chaque fois le biais GC ou comptage de références présent dans le témoin, et aucun classement global de langages n'est produit.

[Fait documenté] Dans le périmètre Lisp et Scheme-like examiné, deux témoins seulement sont sans GC ni RC, à prix opposés : Carp, ownership et types linéaires avec compilation vers C, projet de recherche assumé sans concurrence supportée dans le langage ; Bone Lisp, régions explicites et valeurs immuables dans un interpréteur, prototype beta à maintenance récente non vérifiée.

[Inférence] Carp et Bone Lisp servent de témoins positifs extrêmes de l'axe mémoire, copies explicites forcées d'un côté, copie de sortie de région de l'autre, et leur prix en expressivité et en maturité fait partie de la fiche au lieu d'être passé sous silence.

[Fait documenté] LFE sur BEAM est le seul modèle de résilience intégrée fort du périmètre, supervision OTP, tas par processus, GC générationnel copiant par processus, comptage de références limité aux grands binaires refc, messages copiés entre processus, durabilité restant applicative.

[Inférence] LFE sert de témoin de l'échange isolation contre copie, et de la reprise locale supervisée, sans que des résultats BEAM se reprennent comme résultats LFE ni que la durabilité absente du langage soit prêtée au témoin.

[Fait documenté] Clojure sur JVM, Common Lisp SBCL, Guile, Racket, Chez Scheme, Gambit et CHICKEN Scheme, Janet et TXR Lisp portent chacun un GC traçant de nature différente, générationnel copiant, conservatif, par processus, hybride mark-copy, Cheney-on-the-MTA, et des biais de runtime distincts, JIT et échauffement, déclarations de type et niveau d'optimisation, options de build décisives chez Gambit, bytecode chez Janet et TXR.

[Inférence] Ces témoins mesurent ce qu'un compilateur ou une VM Lisp obtient quand un GC porte la récupération, et leurs contrôles associés, démarrage et régime séparés, collecteur et tas publiés, octets alloués par opération, options de build publiées avec chaque mesure, rendent le biais visible au lieu de le laisser décider du résultat.

[Fait documenté] OCaml porte un GC générationnel, mineur copiant par domaine et majeur partagé, des domaines parallèles à mémoire partagée, des statistiques Gc fines et, avec les modes affinité, unicité et localité, une allocation sur pile et une mise à jour en place réduisant les allocations à l'intérieur d'un régime GC.

[Inférence] OCaml à modes sert d'instrument pour quantifier la part d'allocation évitable d'une charge, rôle distinct du rôle de comparateur et déclaré comme tel dans la fiche, et non de preuve sur l'absence de GC.

[Fait documenté] Haskell sous GHC porte un GC générationnel copiant par défaut avec option nonmoving, une évaluation paresseuse déplaçant le coût vers les thunks et le forçage, des threads légers sur capabilities, le parallélisme pur par sparks, STM, et des réglages RTS décisifs, tandis que Linear Haskell montre qu'une discipline d'usage unique et l'absence de collecteur sont deux propriétés distinctes, la linéarité y coexistant avec le runtime à GC de GHC.

[Inférence] Haskell sert de témoin du coût de la paresse et de l'allocation massive rendue mesurable par les statistiques RTS, variantes strictes contre variantes paresseuses, et la fiche déclare séparément discipline d'usage et mécanisme de récupération.

[Fait documenté] Aucun des quatorze comparateurs examinés ne fournit d'exécution durable intégrée, donc la résilience mesurée chez eux sera celle de processus, superviseurs, journaux et redémarrages ajoutés autour du langage, pas du langage seul, sauf à définir le discriminant pour inclure cette architecture.

[Choix d'auteur] Le contrôle commun proposé par le volet comparateurs, à arbitrer et non arrêté ici, tient en une fiche par témoin : budgets mémoire rapportés à l'ensemble vivant mesuré plutôt qu'un tas par défaut unique, allocation par opération, résidence maximale, pauses et temps GC séparés du temps mutateur quand le runtime les publie, démarrage et échauffement séparés du régime stable, et pour les témoins sans GC ni RC, copies forcées, régions et destructions comptées avec la même granularité.

## Arbitrages de méthode qui reviennent à Cyprien

[Choix d'auteur] Chaque arbitrage ci-dessous oppose deux options défendables, avec le coût de chacune, et aucun n'est tranché par la présente synthèse.

### Arbitrage 1, démarrage et régime établi notés séparément ou non

[Choix d'auteur] Option A, noter démarrage à froid, transitoire et régime stable séparément, d'après JetStream 3 et Georges et al. 2007 : coût, des campagnes plus longues et trois lectures par étalon au lieu d'une, gain, aucun coût déplacé hors champ, point décisif pour l'exécution durable et l'isolation.

[Choix d'auteur] Option B, ne rapporter que le régime permanent après warmup écarté, d'après Are We Fast Yet et DaCapo : coût, le démarrage disparaît du champ et le régime est supposé là où Barrett et al. 2017 montrent qu'il peut ne jamais s'établir, gain, des campagnes plus courtes et comparables aux suites existantes.

### Arbitrage 2, processus frais contre répétition en processus

[Choix d'auteur] Option A, répéter en processus frais avec warmup fixe déclaré, d'après pyperf et les forks JMH : coût, démarrage payé à chaque invocation et budget de répétition consommé par les invocations, gain, pollution d'état bornée et variance entre invocations mesurée, niveau que Kalibera et Jones 2013 montrent dominant.

[Choix d'auteur] Option B, répéter en itérations dans un même processus, d'après DaCapo et Are We Fast Yet : coût, précision possiblement illusoire et état accumulé invisible, gain, régime permanent observable sur de longues séries et coût par point faible.

[Inférence] Une voie mixte reste ouverte, processus frais pour le verdict et longues séries en processus pour le diagnostic de régime, au prix d'un protocole à deux régimes nommés et d'une règle écrite sur lequel porte la revendication.

### Arbitrage 3, budget mémoire balayé contre budget fixe

[Choix d'auteur] Option A, balayer le budget mémoire en multiple du vivant et publier la courbe temps contre budget, d'après Hertz et Berger 2005 et la recommandation rapportée de mesurer plusieurs tailles de tas proportionnelles à l'ensemble vivant : coût, campagnes multipliées par le nombre de points de budget et vivant maximal à mesurer avant de balayer, gain, aucune conclusion inversable par le choix du point.

[Choix d'auteur] Option B, budget fixe déclaré par étalon : coût, le point choisi peut faire gagner n'importe quel camp entre GC, comptage de références et discipline sans GC ni RC, gain, campagnes courtes et comparabilité immédiate entre campagnes.

### Arbitrage 4, oracle externe de correction ou non

[Choix d'auteur] Option A, oracle externe jugeant l'historique observable par les clients, d'après Jepsen et Elle, distinguant écriture acquittée, écriture perdue et écriture au sort inconnu : coût, un composant d'infrastructure à construire et à tester lui-même, gain, la correction de durabilité et d'isolation cesse d'être déclarée par le système mesuré.

[Choix d'auteur] Option B, validation interne de sortie, checksum et sorties de référence d'après DaCapo et LLVM test-suite : coût, l'oracle interne ne voit ni les effets dupliqués ni le travail acquitté perdu, gain, dispositif léger disponible dès les premiers étalons.

[Inférence] Les deux options ne s'excluent pas par axe : validation interne partout, oracle externe réservé aux fiches de résilience, au prix d'une frontière écrite entre les deux régimes de correction.

### Arbitrage 5, randomisation de l'environnement contre hygiène figée

[Choix d'auteur] Option A, randomiser les facteurs non éliminables, disposition mémoire, alignement, ordre des tâches, placement, d'après STABILIZER et Mytkowicz et al. 2009, et maintenir les randomisations de production comme l'ASLR d'après pyperf : coût, variance plus grande et campagnes plus longues pour la même précision, gain, l'estimation porte sur l'espace des configurations et non sur un point arbitraire.

[Choix d'auteur] Option B, hygiène figée, machine épinglée, fréquence et turbo traités, ASLR désactivée pour réduire la variance d'après Google Benchmark : coût, le chiffre vaut pour la configuration figée et peut ne pas survivre au changement de disposition, gain, précision élevée à budget de campagne donné et régressions détectables finement.

[Fait documenté] Les deux doctrines coexistent dans les protocoles réels et sont incompatibles dans une même série, pyperf maintenant ASLR et GC en conditions de production, Google Benchmark proposant la désactivation de l'ASLR y compris par réentrée du processus.

### Arbitrage 6, configuration base seule ou base et peak

[Choix d'auteur] Option A, configuration base seule, mêmes réglages pour toutes les charges, d'après la moitié contraignante du modèle SPEC : coût, le potentiel d'optimisation par charge reste invisible et peut être sous-estimé, gain, aucune marge d'ajustement opportuniste et comparabilité maximale.

[Choix d'auteur] Option B, base toujours divulguée et peak optionnelle à réglages par charge divulgués, modèle SPEC complet : coût, deux campagnes à tenir et un risque de lecture du seul peak par les tiers, gain, l'ajustement devient visible et comparable au lieu d'être interdit en façade et pratiqué en coulisse.

### Arbitrage 7, simulation déterministe, exécution réelle, ou les deux familles

[Choix d'auteur] Option A, deux familles de fiches séparées, correction sous fautes en simulation déterministe rejouable depuis une graine, d'après FoundationDB et TigerBeetle, et coût de reprise sur exécution réelle : coût, deux infrastructures et une discipline stricte de non-transfert de résultat entre familles, gain, couverture de scénarios de fautes hors de portée de l'exécution réelle et temps de reprise mesurés sur matériel.

[Choix d'auteur] Option B, exécution réelle seule avec injection de fautes, d'après Frisbee et le chaos engineering transposé hors production : coût, scénarios rares ou combinatoires peu couverts et fautes difficiles à rejouer à l'identique, gain, un seul dispositif et des chiffres directement interprétables en temps réel.

### Arbitrage 8, abstractions communes, idiomatique, ou les deux régimes

[Choix d'auteur] Option A, les deux régimes nommés et séparés, abstractions communes et idiomatique par langage, d'après Marr, Daloze et Mössenböck 2016 : coût, chaque étalon écrit deux fois et guidelines de portage à tenir par témoin, gain, efficacité d'exécution et capacité réelle du langage distinguées sans confusion.

[Choix d'auteur] Option B, un seul régime, idiomatique : coût, l'écart mesuré mélange compilateur, bibliothèque, discipline mémoire et style, sans attribution possible, gain, coût de possession divisé et charges plus proches de l'usage réel visé.

## Séquence suivante et gates

[Inférence] La séquence respecte l'ordre arrêté et chaque étape porte une gate qui conditionne la suivante, sans seuil chiffré à ce stade.

[Choix d'auteur] Étape 1, arbitrages de méthode ci-dessus tranchés par Cyprien et consignés dans un protocole écrit versionné : gate, aucun étalon codé avant que le protocole nomme revendication type, hiérarchie de répétitions, traitement des phases, règle statistique et étiquettes de divulgation.

[Choix d'auteur] Étape 2, discriminants par axe, fiches de test au format commun, hypothèse, variable balayée et points de rupture attendus, constantes, oracle, métrique primaire, condition de falsification, coût de possession et date de péremption, plus un petit nombre de fiches d'interaction entre axes : gate, chaque discriminant prédit une courbe, un ordre ou une rupture dont le contraire reste observable, et passe les deux contrôles négatifs sur le papier.

[Choix d'auteur] Étape 3, harnais minimal et premier instrument externe dès qu'un exécutable démarre et termine, contrôle externe des harnais internes ensuite : gate, validation de sortie à chaque itération et données brutes conservées avant tout chiffre revendiqué.

[Choix d'auteur] Étape 4, seuils et langages en dernier, seuils écrits avant les campagnes qui les jugent, témoins choisis par biais à rendre visible et non par disponibilité : gate, aucun seuil ne rétroagit sur les discriminants déjà mesurés sans nouvelle version de protocole et rupture de série notée.

[Choix d'auteur] Étape 5, campagne et boucle mesurer, expliquer, tester, améliorer, avec grille d'auto-audit publiée et artefact réexécutable : gate, un écart saillant sans explication testée bloque la revendication correspondante.

## Contradictions et tensions entre rapports

[Fait documenté] Tension de doctrine sur la randomisation : le volet protocoles réels rapporte pyperf maintenant ASLR, GC et hash randomisé pour mesurer les conditions de production, et Google Benchmark proposant la désactivation de l'ASLR pour réduire la variance, deux positions défendables et incompatibles dans une même série, portées en arbitrage 5 plutôt que tranchées ici.

[Fait documenté] Tension sur le régime établi : Georges et al. 2007 plaident pour quantifier séparément démarrage et régime établi, Barrett et al. 2017 montrent que le régime peut ne jamais s'établir, Antoch et al. 2026 décrivent des segments stables séparés par des ruptures, et les protocoles réels divergent en pratique, DaCapo chronométrant la dernière itération, JetStream 3 notant démarrage, pire cas et moyenne séparément, le Benchmarks Game incluant le démarrage.

[Inférence] Ces positions ne se contredisent pas sur les faits, elles répondent à des questions différentes, et la synthèse les porte en arbitrage 1 au lieu de choisir une lecture unique.

[Fait documenté] Divergences de métadonnées signalées sans être tranchées : DOI de Kalibera et Jones 2013 entre page ACM et dépôt de Kent, double DOI d'Antoch et al. 2026 entre OOPSLA1 et OOPSLA2, année de parution en revue de Raffin et Trystram 2024 par rapport à l'année de son DOI, DOI de Blackburn, Cheng et McKinley 2004 différent entre version actes et version revue, orthographe Khan ou Khang selon les index pour DaCapo 2006.

[Fait documenté] Le volet comparateurs renvoie, pour Renaissance, à un DOI que le volet littérature associe à Antoch et al. 2026, méthodologie évaluée sur la suite Renaissance, ce qui peut prêter à confusion entre la suite et l'article de méthodologie et demande vérification avant citation dans un document normatif.

[Fait documenté] Aucune contradiction chiffrée directe n'a été relevée entre les rapports sur les résultats cités en commun, Hertz et Berger 2005 et Dean et Barroso 2013 étant rapportés de façon concordante par les volets littérature et architecture par axe.

## Limites et points non vérifiés

[Fait documenté] Aucune mesure n'a été exécutée dans aucun des quatre volets, aucun fragment K7PL n'étant dans le périmètre, donc toutes les architectures proposées sont des conceptions de test et non des résultats, et les chiffres cités valent pour leurs charges, leurs machines et leurs dates.

[Fait documenté] Scherer 2026 est une prépublication sans relecture par les pairs vérifiable et Antoch et al. 2026 est trop récent pour avoir été éprouvé par la communauté, ces deux références valent comme signaux de méthode et non comme standards établis.

[Fait documenté] Trois dates de release n'ont pas été établies sur source primaire dans le volet protocoles réels et y sont dites non établies, année du tag JMH 1.37, dernière release Google Benchmark, date de la v2.0.0 hyperfine, et les défauts exacts de JMH, le tarif d'auditeur TPC et le montant de cotisation TPC n'y ont pas été établis non plus.

[Fait documenté] Les prix SPEC cités sont ceux de CPU 2017 retiré en novembre 2026, les prix et règles complètes de CPU 2026 restant à vérifier avant toute citation chiffrée du successeur.

[Fait documenté] Côté comparateurs, les dates de release restent non vérifiées sur source primaire pour LFE 2.2.2, Guile 3.0.12 et Carp 0.6.0, aucune release CCL postérieure à 1.13 n'a été vérifiée, la maintenance récente de Bone Lisp n'est pas vérifiée et le projet est à traiter comme dormant jusqu'à preuve contraire, et aucun benchmark comparatif à protocole complet n'a été vérifié pour ces systèmes, donc tout classement serait infondé.

[Fait documenté] Points à confirmer dans le code ou le build avant publication ou mesure : type exact du GC de TXR Lisp, caractère mark-sweep non générationnel de Janet, options SMP par défaut de Gambit 4.9.8, constantes fines Guile et SBCL dans le manuel de la version épinglée.

[Fait documenté] Vale et Hylo, cités au volet architecture comme mécanismes, sont immatures ou archivés selon leurs sites officiels, leurs mécanismes sont donc cités et leurs performances ne sont pas retenues comme comparateurs.

[Inférence] Angles morts assumés : aucune méthodologie établie ne compare une discipline de propriété, de régions ou de grades aux stratégies GC et RC à sûreté égale, aucune ne mesure au niveau langage la reprise d'un isolat, la durabilité d'un état et le coût de journalisation en régime normal, et aucun cadre vérifié ne dit comment rapporter un front de compromis entre axes couplés sans le réduire à un score unique.

[Choix d'auteur] Ces angles morts sont les endroits où le protocole K7PL produira une contribution méthodologique propre s'il les nomme et les instrumente, au lieu d'importer des suites et des seuils conçus pour d'autres questions, et la présente synthèse s'arrête avant les discriminants, les seuils et les langages, conformément à l'ordre arrêté.
