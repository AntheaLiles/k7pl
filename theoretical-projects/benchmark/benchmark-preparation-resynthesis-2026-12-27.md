<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Benchmark preparation, contextual resynthesis, 27 December 2026 (record)

This file keeps the Word document « K7PL. Préparation du benchmark », subtitled « Resynthèse contextuelle
de la conversation du 27 décembre 2026 » (file `k7pl-performance-preparation-benchmark.docx`, SHA-256
`44a30ffa305be955d722f9d6c722089fe931f03f032e2ea33e7f01ef70ba4497`), which the author shared on
31 December 2026, converted to Markdown with `pandoc -f docx -t gfm --wrap=none` (pandoc 3.1.3). The two
line breaks the conversion wrote as trailing spaces are written as backslashes. Nothing else is changed.

The text is kept in French, its original language, and is not edited. It is not normative and records no decision. It was prepared for the author by a third-party assistant, as the author reports; its author is not recorded here. The research reports and work files it draws on are not in the repository.

It is the only note that names the commit the 414 assertions were extracted from (`915c6d6c`), and the
only one with the data model, the inventory of the work files and a bibliography of 600 references. Its
« décisions d'auteur » of 27 December are not recorded in the repository; they are reported preferences.
The archive also held a shorter Word document, « K7PL, préparation du benchmark, resynthèse
contextuelle.docx », whose text is this one without the bibliography; it is not committed.

---

**K7PL\
Préparation du benchmark**

Resynthèse contextuelle de la conversation du 27 décembre 2026\
Point de départ pour reprise ultérieure

| **Champ** | **Valeur**                                                                                             |
|-----------|--------------------------------------------------------------------------------------------------------|
| Date      | 27 décembre 2026                                                                                       |
| Objet     | Préparer le benchmark de K7PL, méthode, discriminants, généalogie des inspirations, protocole          |
| État      | Objectif de préparation atteint, conversation close sur ce document, aucune mesure exécutée            |
| Usage     | Point de départ autonome pour reprendre le benchmark et en tirer des productions scientifiques propres |

# Sommaire

1.  Résumé exécutif

2.  Contexte, genèse et décisions d'auteur

3.  Méthode de benchmark

4.  Assertions, discriminants et falsifications

5.  Généalogie des inspirations

6.  Modèle de données final

7.  Protocole de benchmark, résumé opérationnel

8.  Questions et arbitrages restants

9.  Productions scientifiques envisageables

10. Limites et échecs assumés

11. Annexes, fichiers, comptes et glossaire

12. Annexe, références complètes

# Résumé exécutif

L'objectif de la conversation du 27 décembre 2026 était de préparer le benchmark de K7PL. Il est atteint au sens suivant : la méthode est ancrée dans la littérature scientifique et dans des protocoles réels éprouvés, les discriminants sont dérivés des assertions de la spécification et des lemmes constituants, la généalogie des inspirations est inventoriée, codée et référencée, le protocole complet est rédigé, et les arbitrages restants sont formulés en choix prêts à trancher. Aucune mesure n'a été exécutée, aucun seuil numérique n'a été arrêté, aucun comparateur final n'a été imposé, conformément à l'ordre arrêté par Cyprien, méthode d'abord, discriminants ensuite, seuils et langages en dernier.

La valeur pour K7PL tient en trois points. Le benchmark cesse d'être un classement externe pour devenir la validation empirique des objectifs projetés par la spécification, son assertion ultime, la conjonction de la performance bas niveau parallèle native, de la mémoire sûre sans ramasse-miettes ni comptage de références, et de la résilience par exécution durable et isolation. La généalogie rend visible d'où viennent les inspirations, lemme par lemme, avec sources citées selon la règle de la norme ou de l'article de référence. Le protocole préenregistré, avec falsifications écrites avant mesure, protège les résultats futurs contre les lectures complaisantes.

La valeur scientifique tient à la séparation nette entre preuve formelle, vérification bornée et validation empirique, à la publication possible d'un article de méthode sur le benchmark d'un langage à conjonction d'axes, d'une annexe de généalogie sourcée, et d'un protocole préenregistré avant toute mesure. Les limites sont écrites dans le document, inconnus restants, double codage non réalisé, tableur jugé inadapté et repris à la main par Cyprien, codes d'identifiants rejetés au profit des lemmes et des noms en clair.

# Contexte

K7PL ne naît pas d'un tableau de langages dressé après coup, mais d'une longue appropriation : avant de concevoir un langage lui-même, Cyprien a cherché ce qui existait, avec plusieurs années de lecture de documentation, de livres et de blogs, puis une grande phase de comparaison durant laquelle il a essayé d'identifier tout ce qui faisait sens et qu'il ne comprenait pas ne pas retrouver au même endroit. Cette genèse explique la place de la généalogie dans le chantier, car chaque inspiration invoquée désigne un lieu où une partie de l'hypothèse a déjà été éprouvée, sous d'autres contraintes et avec d'autres renoncements.

Les trois axes d'origine, rappelés le 1er novembre 2026, sont la performance bas niveau, native et parallèle, la sûreté de la mémoire sans ramasse-miettes ni comptage de références, et la résilience par exécution durable et isolation effective. La vérification formelle reste un moyen au service de ces axes, non un quatrième axe : elle sert à obtenir la performance, la sûreté mémoire et la résilience, et sa présence ne transforme pas une promesse de performance en promesse de prouvabilité. Toute mesure future se rapporte donc à l'axe qu'elle sert, et un résultat favorable sur la vérification ne compense pas un résultat défavorable sur l'un des trois axes.

L'assertion ultime de la spécification est la conjonction des trois axes tenus ensemble dans un seul langage, sur des charges communes, sans contournement hors langage qui déplacerait un axe vers une bibliothèque, un superviseur externe ou une discipline manuelle non déclarée. Chaque exigence isolée possède des précédents connus, et la nouveauté revendiquée porte sur leur tenue simultanée, sans changement de paradigme quand le niveau de rigueur payé localement varie. Mesurer chaque axe séparément laisse la conjonction non éprouvée : le dispositif compte des discriminants par axe, une famille de charges communes tenant les trois axes ensemble, et les conjonctions deux à deux, performance et mémoire, performance et résilience, mémoire et résilience, chacune avec sa falsification propre écrite avant mesure.

Le benchmark est le lieu où la spécification répond empiriquement de ses projections, non un classement externe ni une position à conquérir dans un tableau de langages. Sa fonction est de valider ou de falsifier les objectifs projetés, assertion ultime sur tout ce qu'elle projette de résoudre. La falsification globale prend des formes nommées dès maintenant : axe tenu par contournement hors langage, collecteur ou comptage non déclaré, journal applicatif hors du modèle, renoncement à l'isolation ou à la reprise pour le parallélisme natif, ou gain sur un axe payé par une perte structurelle sur un autre à charge égale.

Preuve formelle, vérification bornée et validation empirique restent trois natures distinctes : un benchmark ne prouve pas, une preuve ne mesure pas un coût, une vérification bornée ne vaut que dans ses bornes. Chaque discriminant déclare sa nature, et aucune famille ne se cite pour une autre, la simulation déterministe ne valant ni preuve de performance ni preuve de temps réel. Les premières revendications porteront sur des mécanismes et des courbes prédites plutôt que sur un niveau absolu, le fragment exécutable n'étant pas encore stabilisé.

Le périmètre couvre charges par axe, charges communes, discriminants dérivés des assertions et des lemmes constituants, comparateurs témoins à biais déclaré et campagne en phases avec critères de sortie. Les non-objectifs sont symétriques : aucun classement, aucun score unique entre axes, aucune performance absolue avant fragment stabilisé, aucune équivalence de conjonction avec un comparateur, aucun seuil avant les discriminants. La matrice de généalogie, mille six cent cinquante-cinq cellules sur soixante-dix-sept langages et quatre-vingts lemmes, ne montre aucun langage couvrant la conjonction, et sert au choix des comparateurs, jamais à un rang.

La règle de citation arrêtée le 27 décembre 2026 borne la revendication sur un langage source : plutôt que le dépôt ou le site web, on cite son standard, sa norme le cas échéant, ou son article scientifique de référence. Une page de présentation ne dit ni le mécanisme de récupération exact, ni le régime de budget, ni la maturité, alors que ces propriétés déterminent le biais d'une mesure. Sans référence normative ou scientifique, la mention reste à établir, sans référence inventée.

Aucun dispositif réel examiné ne mesure directement le cœur distinctif de K7PL, ni la mémoire sans ramasse-miettes ni comptage comme propriété du langage, ni la résilience durable et isolée au niveau du langage. Leur valeur est architecturale : répéter, divulguer, décider qu'un écart est réel, empêcher l'ajustement au test, payer le coût de possession. Trois angles morts bornent la matière : aucune méthodologie ne compare propriété, régions ou grades au ramasse-miettes et au comptage à sûreté égale, aucune ne mesure au niveau langage reprise, durabilité et journalisation en régime normal, aucun cadre ne rapporte un front entre axes couplés sans score unique. Ces angles morts sont les endroits où le protocole produira une contribution propre, en les nommant et en les instrumentant.

# Décisions

L'ordre de construction arrêté le 27 décembre 2026 commande tout le chantier : méthode d'abord, discriminants ensuite, seuils et langages en dernier. La méthode s'appuie sur les références scientifiques du benchmark des langages de programmation et sur les protocoles communautaires ou industriels éprouvés et supportés, l'architecture d'un test important plus que ses comparateurs. Un seuil posé avant la définition du dispositif ne mesure rien de stable, et un comparateur choisi avant la revendication décide à la place de l'auteur ce qui comptera comme performance.

La comparaison, quand elle viendra, sera menée par nous-mêmes, sur des charges écrites et mesurées par nous, au regard de langages Lisp ou Scheme-like ou choisis pour des raisons précises comme OCaml ou Haskell, biais de ramasse-miettes et de comptage identifiés explicitement. S'y ajoute le référencement de tous les langages invoqués par la spécification et ayant servi d'inspiration, pour un benchmark d'ensemble ou un comparatif local. Les comparateurs sont des témoins à biais identifié : la question est ce que leur biais rend visible chez K7PL, jamais qui gagne.

La synthèse et le protocole livrés le 27 décembre 2026 ne proposent aucun seuil chiffré, n'arrêtent aucun langage et ne rapportent aucune mesure. Les arbitrages ouverts, démarrage noté séparément ou non, processus frais ou répétition en processus, budget balayé ou fixe, oracle externe ou non, randomisation ou hygiène figée, appartiennent à Cyprien. Un seuil défendable se fixera après le pilote, sur la dispersion mesurée, la taille d'effet qui changerait une décision et le coût d'une campagne capable de le distinguer.

| **Date**          | **Décision**                                                               | **Portée pour le benchmark**                                |
|-------------------|----------------------------------------------------------------------------|-------------------------------------------------------------|
| 1er novembre 2026 | Trois axes d'origine, vérification formelle comme moyen                    | Axes servis par toute mesure                                |
| 27 décembre 2026  | Méthode, discriminants, puis seuils et langages                            | Aucun seuil ni comparateur avant la revendication           |
| 27 décembre 2026  | Le benchmark valide les objectifs, assertion ultime de la spécification    | Pas un classement, conjonction en épreuve première          |
| 27 décembre 2026  | Comparaison par nous-mêmes, témoins Lisp, OCaml, Haskell, biais identifiés | Mécanisme, coût par mutation, budget, maturité déclarés     |
| 27 décembre 2026  | Tous les langages invoqués et inspirateurs référencés                      | Choix des comparateurs sans rang                            |
| 27 décembre 2026  | Années de lecture, puis grande comparaison                                 | Regroupements par traits, couches, designs, modèles mémoire |
| 27 décembre 2026  | Citation par standard, norme ou article de référence                       | Sans référence, mention à établir                           |
| 27 décembre 2026  | Synthèse et protocole sans seuil, langage ni mesure                        | Arbitrages à Cyprien avant la suite                         |

# Méthode

Un benchmark défendable est un dispositif d'inférence complet, revendication falsifiable, charge déclarée, harnais, protocole d'exécution, règle statistique fixée avant lecture des résultats, divulgation complète et artefact réexécutable, et non un programme chronométré assorti d'un classement. Quatre objets souvent confondus se distinguent : protocole normatif, suite de charges versionnées, harnais qui exécute et analyse, tableau de classement. Adopter un harnais ne donne aucun protocole de publication, adopter une suite ne donne aucune règle statistique, donc l'ordre d'emprunt est protocole écrit d'abord, harnais ensuite, charges propres ensuite, classement jamais sans protocole qui le borne.

L'architecture décompose le dispositif en sept objets distincts, chacun auditable indépendamment, la chaîne se lisant de haut en bas comme production d'un chiffre et de bas en haut comme contestation. Chaque objet nomme le précédent qui l'ancre et sa limite, car un emprunt sans limite déclarée devient une autorité usurpée, et les constantes par défaut des harnais ne se reprennent pas sans justification propre. Le régime de vie suit la boucle mesurer, expliquer, tester, améliorer, un écart sans explication testée bloquant la revendication.

| **Objet**             | **Contenu arrêté**                                                                                | **Précédent qui l'ancre**                                                        | **Limite du précédent**                                |
|-----------------------|---------------------------------------------------------------------------------------------------|----------------------------------------------------------------------------------|--------------------------------------------------------|
| Revendication         | Falsifiable par axe, hypothèse, métrique primaire, base nommée, falsification, non-mesuré déclaré | Hoefler et Belli, Basiri et ses coauteurs                                        | Revendication sans fragment stabilisé non dite         |
| Charge                | Couple programme et entrées caractérisé, candidats écartés motivés, péremption                    | Eeckhout et ses coauteurs, DaCapo, PARSEC                                        | Représentativité en argument d'auteur joint à la fiche |
| Harnais               | Validation de sortie par itération, puits explicite, brut versionné                               | DaCapo, Benchmarks Game, MLPerf, JMH, Criterion.rs, Google Benchmark, Go         | Compteurs mémoire et reprise à écrire                  |
| Protocole d'exécution | Invocations d'abord, phases testées, balayages traversant une rupture                             | Kalibera et Jones, Barrett et ses coauteurs, pyperf                              | Constantes non maîtrisables déclarées                  |
| Statistique           | Règle avant mesure, estimateur déclaré, effet avec intervalle, extrêmes montrés                   | Fleming et Wallace, Smith, Chen et Revels, Criterion.rs, pyperf, benchstat, YCSB | Constantes en arbitrage d'auteur                       |
| Divulgation           | Version, configuration, niveau atteint et étiquette par chiffre                                   | SPEC, TPC, MLPerf, Renaissance                                                   | Relecture croisée en lieu d'audit externe              |
| Artefact              | Sources, scripts, brut, analyse, graines, versions épinglées, réexécutable                        | Collberg et Proebsting, Hermann et ses coauteurs, Winter et ses coauteurs, LNT   | Dimensionnement sur le coût de possession              |

La charge est une décision scientifique, au sens de Blackburn et ses coauteurs avec DaCapo : les benchmarks pilotent la recherche et l'industrie, et des méthodologies héritées d'autres langages masquent les compromis du système mesuré. Toute réduction déclare ce qu'elle préserve et détruit par axe, car une charge mémoire raccourcie peut supprimer le régime de pression discriminant, aucune réduction ne satisfaisant à la fois représentativité, durée courte, utilisabilité et non-divulgation selon Van Ertvelde et Eeckhout. Un test est discriminant quand une hypothèse sur le mécanisme prédit une courbe, un ordre ou une rupture et que le résultat contraire reste observable.

Les charges de parallélisme se caractérisent sur ensembles de travail, localités, partages, synchronisations et trafics hors puce, et le balayage varie une variable à la fois, travailleurs, taille, grain, partage, espacement, placement, asymétrie, en traversant un point de rupture attendu. Le plafond de bande passante mesuré sur la même machine borne l'interprétation, et les classes de taille nommées empêchent le problème de grandir en silence. Constantes tenues : algorithme et travail vérifié par l'oracle, données et placement, précision, affinité, fréquence quand la machine le permet, allocateur, compilateur et options.

Les charges de mémoire se caractérisent sur allocation, durées de vie, survie, taille des objets, mutation, vivant mesuré, partage, cycles et fragmentation, et le balayage varie budget en multiple du vivant, allocation à travail constant, durées de vie, mutation, partage, fragmentation et libérations en cascade. Construire, parcourir et libérer se chronomètrent séparément, ce qui corrige le défaut de GCBench, qui construit sans parcourir. L'absence de ramasse-miettes et de comptage ne donne aucun avantage par principe : Blackburn, Cheng et McKinley montrent que la localité de l'allocation contiguë domine souvent les coûts de collection générationnelle, et Hertz et Berger quantifient le compromis temps et espace en courbe, un point unique pouvant inverser la conclusion. Trois prédictions falsifient la revendication, absence de pause, absence de coût par mutation partagée, empreinte bornée par le vivant plus la fragmentation.

Les charges de résilience se décomposent en charge utile et charge de fautes déclarées séparément, à la manière de Frisbee décrit par Nikolaidis et ses coauteurs, fautes classées par effet immédiat sur l'état. Le balayage varie type de faute, instant d'injection avant acquittement, après acquittement et pendant la reprise, taux, durée, état, longueur du journal, charge pendant la faute et rayon d'impact. Le balayage du journal est le discriminant propre de l'exécution durable, séparant coût de reprise constant et coût croissant avec l'historique, et le coût asynchrone différé entre dans le champ mesuré. La sémantique d'acquittement se nomme dans la fiche, l'oracle externe distinguant écriture acquittée, perdue et au sort inconnu, et les voisins d'une unité fautive sont instrumentés.

La fiche commune tient en neuf mentions : revendication, hypothèse, variable balayée et ruptures attendues, constantes et constantes non maîtrisables, oracle, métrique primaire, diagnostics, falsification écrite avant l'exécution, coût de possession et péremption. Deux contrôles négatifs protègent chaque axe, retirer le mécanisme et vérifier que l'effet disparaît, dégrader un paramètre et vérifier que la mesure réagit dans le sens prédit. Les axes interagissent, pause et queue, copie et bande passante, journalisation et chemin critique, reprise et allocation, donc quelques fiches d'interaction croisent deux variables. Le noyau d'abstractions comparable et les règles de portage précèdent tout code de comparaison, d'après Are We Fast Yet et Marr, Daloze et Mössenböck.

Chaque fiche porte une métrique primaire unique portant le verdict, les secondaires servant au diagnostic, et les métriques non temporelles siègent au premier rang, car pour la mémoire et la reprise ces compteurs décideront avant le temps, ou contre lui. Aucun score unique ne fusionne les axes, Fleming et Wallace ayant établi l'incohérence de la moyenne arithmétique de résultats normalisés et l'invariance de la moyenne géométrique de ratios, Smith ayant montré que moyennes des temps, des débits et des ratios répondent à des questions distinctes. Primaires candidates : en parallélisme, temps à travail fixe, débit à latence bornée, efficacité sur ses deux bases, fraction du plafond de bande passante ; en mémoire, courbe temps et budget rapporté au vivant, latence applicative aux percentiles élevés, empreinte résidente rapportée au vivant, délai de récupération, la pause restant un diagnostic ; en résilience, violations comptées par l'oracle, travail perdu, effets dupliqués, reprise décomposée jusqu'au retour à l'état stable, débit et queue pendant la faute, taxe en régime sain.

La répétition a une hiérarchie : Kalibera et Jones décomposent la variance entre invocations, itérations et constructions, la variance entre invocations dominant souvent, de sorte que répéter dans un seul processus donne une précision illusoire. Aucun régime établi ne se suppose, Georges, Buytaert et Eeckhout plaidant pour quantifier démarrage et régime séparément, Barrett et ses coauteurs montrant que beaucoup de couples charge et machine virtuelle n'atteignent jamais un régime stable : le régime se teste sur la série complète publiée. L'environnement est une variable, Mytkowicz et ses coauteurs ayant montré qu'un aspect anodin du dispositif peut déplacer les performances et produire des conclusions fausses : tout facteur influent est enregistré, puis randomisé, varié ou apparié, jamais figé en silence.

La règle statistique se fixe avant mesure, sans reprise des constantes par défaut des harnais : estimateur déclaré selon la question, minimum pour le coût intrinsèque, médiane et percentiles élevés pour le comportement vécu, taille d'effet avec intervalle comme forme normale du résultat. Les valeurs extrêmes sont comptées et montrées sans retrait, car pour la résilience la queue est souvent le phénomène et non le bruit, Dean et Barroso ayant établi que les percentiles extrêmes dominent l'expérience dès qu'une requête se déploie en éventail. Les percentiles ne se moyennent jamais entre instances, YCSB imposant la fusion d'histogrammes, les temps absolus accompagnent tout ratio agrégé, et la grille d'auto-audit publiée avec chaque campagne, base inadaptée, charge non représentative, paramètres favorisant un système, résultats sélectionnés, fait partie du dispositif et non de sa présentation.

La divulgation rend chaque chiffre contestable : version de protocole portée par chaque chiffre, configuration de base distinguée de la configuration de pointe à réglages divulgués, interdiction de reconnaître le benchmark et d'optimiser sur les entrées, séparation entre conforme, dérivé et non vérifié avec interdiction de comparaison croisée. Répétabilité, reproductibilité par un tiers sur le même matériel et réplicabilité sur matériel différent se définissent dans le protocole, le niveau atteint s'attache à chaque résultat, et l'artefact se juge sur disponibilité, documentation, complétude, cohérence et réutilisabilité, Collberg et Proebsting ayant mesuré la rareté des résultats répétables sans artefacts constructibles. Chaque système porte mécanisme exact, coût par mutation, régime de budget et maturité, Bacon, Cheng et Rajan ayant montré que traçage et comptage sont des duaux aux collecteurs hybrides ; mutation et partage discriminent le comptage, le budget discrimine le traçage.

Les menaces se nomment par famille, chacune avec sa parade : construction, parée par la mention de ce que le test ne mesure pas ; charge, par caractérisation, candidats écartés motivés, péremption et revalidation ; environnement, par enregistrement puis randomisation, variation ou appariement ; statistique, par hiérarchie des répétitions, série complète et règle fixée avant mesure ; ajustement au test, par divulgation des réglages et relecture croisée ; correction, par validation de sortie à chaque itération et oracle externe ; transfert, par séparation des familles et étiquette de chaque chiffre ; possession, par dimensionnement sur le coût réel, versions épinglées et retrait avec trace. Anti-patrons écartés : classement de programmes jouets lu comme classement de langages, répétitions par défaut présentées comme protocole, chiffres sans propriétés ni matériel, score unique précoce, échauffement écarté sans démarrage noté, percentiles moyennés, promesse de beaucoup de charges et de langages, importation de suites et de seuils conçus pour d'autres questions.

Resynthèse du 27 décembre 2026, portant sur les assertions de la spécification, leurs discriminants, la généalogie des inspirations et le modèle de données qui conserve cette généalogie.

L’ordre arrêté pour le benchmark gouverne la lecture : méthode d’abord, discriminants ensuite, seuils et choix final des langages en dernier, donc aucun seuil numérique et aucun classement de langages ne sont posés ici.

Comptes tirés du protocole, de l’annexe, du bilan de codage et de la base interrogée le même jour.

# 1. Assertions et discriminants

Le registre compte 414 assertions tirées de la spécification, réparties entre conjonctions, performance, mémoire, résilience et énoncés transverses, avec 383 assertions dotées d’un discriminant et 31 assertions sans discriminant en l’état.

L’assertion ultime est une conjonction : performance du bas niveau, nativement et en parallèle, sûreté de la mémoire sans ramasse-miettes ni comptage de références, exécution durable et isolation effective, tenues ensemble dans un seul langage, le niveau de rigueur se payant localement sans changer de paradigme.

Les trois axes d’origine sont la performance bas niveau native et parallèle, la sûreté mémoire sans ramasse-miettes ni comptage de références, et la résilience par exécution durable et isolation, la vérification formelle restant un moyen au service de ces axes et non un quatrième axe.

Mesurer chaque axe séparément laisse la conjonction non éprouvée, car un gain sur un axe peut être payé par une perte structurelle sur un autre, donc le dispositif compte au moins une famille de charges communes tenant les trois axes ensemble, en plus des discriminants par axe.

La falsification globale est écrite avant mesure : la conjonction tombe si un axe ne tient que par contournement hors langage, si la sûreté mémoire exige un collecteur ou un comptage non déclaré dans le régime mesuré, si la durabilité exige un journal applicatif hors du modèle, ou si le parallélisme natif exige de renoncer à l’isolation ou à la reprise sur la même charge.

Les conjonctions deux à deux servent de discriminants intermédiaires, performance et mémoire où la mutation en place sous unicité se compare à la copie, performance et résilience où rejeu et supervision se mesurent sous charge parallèle, mémoire et résilience où journal, instantanés et convergence se mesurent en empreinte, pauses et comptage résiduel, chacune avec sa falsification propre écrite avant mesure.

Un test est discriminant quand une hypothèse précise sur le mécanisme visé prédit une courbe, un ordre ou une rupture, et quand le résultat contraire reste observable, un temps unique sur un programme unique confondant algorithme, compilateur, allocateur, placement mémoire, fréquence du processeur et qualité de l’implémentation de référence.

Preuve formelle, vérification bornée et validation empirique restent trois natures distinctes, un benchmark ne prouvant pas, une preuve ne mesurant pas un coût et une vérification bornée ne valant que dans ses bornes, donc chaque discriminant déclare sa nature, benchmark, preuve, vérification bornée, utilisabilité ou combinaison nommée.

Les 414 assertions sont trop fines pour porter directement le protocole et les trois axes trop grossiers pour guider un codage, donc le grain intermédiaire retenu compte 80 lemmes constituants, chacun rattaché à des assertions et porteur d’un discriminant, d’une falsification rédigée avant mesure et d’une nature de validation.

La base porte un discriminant par lemme et laisse la falsification vide, donc les falsifications du protocole sont rédigées comme l’observation inverse du discriminant sous charge et périmètre égaux, et elles demandent validation d’auteur.

| **Groupe de lemmes dans le protocole**                                               | **Lemmes** |
|--------------------------------------------------------------------------------------|------------|
| Conjonction et charges communes                                                      | 3          |
| Performance du bas niveau, nativement et en parallèle                                | 19         |
| Sûreté de la mémoire sans ramasse-miettes ni comptage de références                  | 9          |
| Exécution durable et isolation effective                                             | 10         |
| Transverses, compilation, vérification comme moyen, utilisabilité, métaprogrammation | 39         |
| Total                                                                                | 80         |

La même matière se lit en 14 familles dans l’annexe, architecture et couches 5, grades et modes 6, types et contraintes 7, effets 6, sessions 5, acteurs et jonctions 7, temps 4, mémoire 8, déductif 4, sémantique 5, compilation 6, macros et lecture 9, résilience 5, conjonctions transverses 3.

Certaines conjonctions ne se décomposent pas sans perdre l’énoncé, jugement germinal, sédimentation, grade quadruplet, loi distributive, hygiène graduée, journal avec rejeu et lignes transverses notamment.

La spécification fournit des bornes internes réutilisables comme discriminants sans seuil externe, analyse linéaire, taille de la couche de calcul calculée avant exécution, plus petite largeur en puissances de deux, budget de spécialisation, compte de ressource reproductible, chacune portant sa falsification dans sa propre forme, dépassement de la borne ou croissance là où la constance est annoncée.

Trois tensions se déclarent avant mesure, comptage résiduel là où le partage est gradué, zéro-copie borné aux scalaires de largeur fixe, expansion de macros au contrat encore à fixer.

Les 31 assertions sans discriminant sont non falsifiables en l’état faute d’observable, de corpus, de population ou d’échelle, ou porteuses d’un discriminant partiel dont un terme reste sans grandeur, sans charge ou sans optimum défini, et aucune n’entre dans une campagne de mesure en l’état.

Chacune demande une addition d’auteur précise et petite, regroupée en quatre familles, une borne ou une échelle pour les termes de degré, un corpus et une population pour l’utile et l’adoption, une délimitation de fragment ou de mécanisme pour les objets différés, une reformulation en observable pour les frontières définitionnelles.

Une assertion sans discriminant imaginable reste un point d’attaque contre la spécification tant que l’addition requise n’est pas écrite, et aucune campagne ne la contourne par une mesure de substitution non déclarée.

Les comparateurs entrent comme témoins à biais identifié, chacun éclairant un mécanisme, et non comme entrées d’un classement, la question posée à un témoin étant ce que son biais rend visible chez K7PL.

Un comparateur d’ensemble porte une charge commune tenant plusieurs mécanismes et plusieurs axes dans un runtime complet, un comparateur local porte un mécanisme isolé, collecte, propriété, copie de message ou processus jetable, et le même système peut changer de rôle selon la charge, à condition que le rôle soit nommé avec la mesure.

Six candidats d’ensemble ressortent, Racket, LFE, Common Lisp sous SBCL, Clojure, OCaml, Haskell sous GHC, complétés par huit candidats locaux dont Chez Scheme, Gambit, CHICKEN, Guile, Janet, TXR Lisp, Carp et Bone Lisp.

Cet ensemble peut établir des coûts de mécanismes et de régimes nommés, mais aucune équivalence de conjonction avec K7PL, aucun candidat ne tenant les trois axes ensemble, l’axe mémoire restant contraire chez les candidats à collecteur, borné à un mécanisme chez Carp et Bone Lisp, et la durabilité applicative ou externe chez tous.

Chaque système mesuré, K7PL compris, porte mécanisme de récupération exact, coût par mutation, régime de budget mémoire et maturité de l’implémentation, l’étiquette ramasse-miettes ou comptage de références ne donnant pas à elle seule le biais, les collecteurs performants des deux familles étant des hybrides.

# 2. Généalogie

La généalogie présente d’où viennent les inspirations, lemme par lemme, et sert au choix raisonné des comparateurs d’ensemble ou locaux, jamais à un score de proximité converti en rang.

Le périmètre compte 74 inspirations, recomptées nom par nom à partir des noms déclarés, corrigés et complétés le 27 décembre 2026, Perl 5 et Raku entités distinctes, filiation des langages de tableaux intégrée à côté des Lisp, Scheme et Racket inclus, Simula ajouté en déclaration d’auteur sans trace dans la spécification ni dans le wiki.

La base compte 194 entités de type language, 74 inspirations, 116 antécédents externes, 3 témoins externes du prototype mémoire et 1 auteur de référence, ce statut décrivant une place dans la généalogie et jamais un mérite de performance.

Les origines comptent 254 relations, sur 71 langages dotés d’au moins une origine et 151 origines distinctes, types gardés en clair au grain de la source, influence attestée ou déclarée, descendance attestée, fondement théorique, parenté de mécanisme, contraste et formes voisines.

| **Grande filiation** | **Membres et traits nommés**                                                        | **Lecture pour K7PL**                                                      |
|----------------------|-------------------------------------------------------------------------------------|----------------------------------------------------------------------------|
| List processing      | Lisp et Scheme, Racket et LFE inclus, lecture en expressions, macros, listes        | Lecture, notation, hygiène, métaprogrammation, LFE rangé en Lisp           |
| Array processing     | APL, APL2, J, K, BQN, Uiua, Kap, FIXAPL, tableaux et opérations rang par rang       | Trains, glyphes, couche de calcul, modèle de données en tableaux           |
| Simula               | Classes, objets, héritage, coroutines, simulation à événements discrets             | Objets et simulation, déclaration d’auteur sans trace dans le périmètre lu |
| Text processing      | SNOBOL, Icon, Unicon, Tcl, Perl 5, Raku, REXX, AWK, ed, sed, Tea, TRAC              | Motifs, texte, gabarits, Perl 5 retenu, Raku distinct, Perl 6 retiré       |
| Autres descendances  | ML, logique, concaténatif, CSP, objets, contraintes, représentations intermédiaires | Types, déductif, piles, canaux, solveurs, expression bas niveau            |

Une filiation acteur ou parallèle n’est pas pertinente comme filiation, car elle tient de l’implémentation du langage, acteur et parallèle subsistant comme trait de constituants, acteurs et jonctions, sessions ou résilience, ou comme propriété d’implémentation, machine virtuelle BEAM pour LFE, Elixir et Erlang, canaux et goroutines pour Go, locales pour Chapel.

LFE relève donc de la famille Lisp, filiation List processing, pendant que BEAM lui donne supervision, tas par processus, ramasse-miettes par processus, comptage limité aux grands binaires et messages copiés, durabilité restant applicative, et un résultat de la machine virtuelle Erlang ne se reprend pas comme résultat LFE.

RTL de GCC et WAT, format texte de WebAssembly, sont étudiées pour l’expression bas niveau et regroupées sous ce design et la couche la plus basse, sans filiation commune revendiquée, RTL relevant des représentations intermédiaires de compilateur et WAT de WebAssembly.

La classification par famille unique est remplacée par une classification à facettes, filiation historique, couches K7PL, traits, design, modèle mémoire, statut de trace et niveau de preuve, aucune entité forcée dans une famille unique et aucune facette déduite d’une autre.

L’entité codée est versionnée quand la garantie change selon version, dialecte, bibliothèque ou runtime.

La règle de citation validée par Cyprien demande, pour porter une revendication, le standard ou la norme le cas échéant, ou l’article scientifique de référence, plutôt que le dépôt ou le site du langage, réservés à l’état d’une implémentation à une date.

Les références sont établies à un niveau nommé pour 72 inspirations sur 74, contre 29 références inscrites et 45 mentions à établir au départ de la campagne.

| **Niveau de référence**                           | **Inspirations** |
|---------------------------------------------------|------------------|
| Norme                                             | 14               |
| Article ou livre de référence                     | 36               |
| Manuel officiel versionné                         | 13               |
| Spécification communautaire ou d’auteur étiquetée | 9                |
| À établir, Verilisp et FIXAPL                     | 2                |
| Total                                             | 74               |

États des lignes : établi 35, partiel 31, faible 6, à établir 2.

La jonction entre langages et constituants compte 1655 cellules, sur 77 langages et 80 lemmes, les 77 langages étant les 74 inspirations et les 3 témoins externes du prototype mémoire, en trois périmètres, campagne des lots 1463 cellules, vue des langages de tableaux 96, prototype mémoire 96, sans dénominateur commun entre périmètres.

L’échelle compte cinq codes, couvert, partiel, absent vérifié, inconnu et non applicable, définis respectivement par présence à garanties comparables, présence adjacente ou limitée, absence cherchée dans la source, codage impossible sous la règle de citation, constituant sans objet dans le modèle du langage.

Absence de ligne, inconnu et absent vérifié sont trois états différents, non codé pour ce langage, codage non abouti sous la règle de citation, mécanisme cherché et non trouvé, et la couverture reste une échelle ordinale sans score, les conjonctions codées en lignes propres interdisant d’additionner des partiels pour fabriquer leur couverture.

| **Code de la jonction** | **État final de la base** | **Bilan de campagne** |
|-------------------------|---------------------------|-----------------------|
| Couvert                 | 31                        | 29                    |
| Partiel                 | 855                       | 593                   |
| Absent vérifié          | 409                       | 193                   |
| Inconnu                 | 209                       | 784                   |
| Non applicable          | 151                       | 56                    |
| Total                   | 1655                      | 1655                  |

Le bilan documente l’état à la fin des lots, inconnus concentrés sur les conjonctions et les constituants sans précédent construit, hygiène graduée, interface de macro comme jugement germinal, trains hors langages de tableaux, anaphore déclarée, loi distributive graduée, et l’état final garde le même total avec partiel et absent vérifié en hausse, inconnu en forte baisse, reprises cellule par cellule sans changement de périmètre.

La relation de chaque cellule compte autant que son code, influence déclarée 1281 cellules, comparaison 144, contraste 98, parenté de mécanisme 24, rejet explicite 9, reste sans relation renseignée, car un trait présent peut n’avoir rien transmis et un trait rejeté peut avoir décidé une forme.

La conjonction des trois axes est codée pour 19 langages, couverte pour aucun, partielle pour Ada, Chapel, Nim, Red avec sa couche système, Rust et Zig, absente vérifiée pour 11 langages dont LFE et OCaml, inconnue pour 2, et l’absence de triangle de compromis suit le même codage, donc aucun langage codé ne couvre la conjonction.

La sûreté spatiale sans ramasse-miettes ni comptage, par couche et régime de partage, est couverte pour Rust seul, partielle pour Ada, Chapel, Granule, WAT et Zig, inconnue pour Carp, absente vérifiée pour 12 langages dont OCaml et Haskell.

Les 31 couverts se concentrent sur peu de lemmes, noyau effectif 8 cellules, acteur comme coalgèbre 4, modèles mémoire faibles et hygiène des expansions 3 chacun, supervision, isolation mémoire et isolation de faute 2 chacun, reste en cellules uniques, raisons locales plutôt que proximité globale.

Limites du codage : double codage non réalisé et accord inter-codeur non mesuré, inconnu par défaut tenant à la règle de citation autant qu’aux langages, absent vérifié fondé sur la source retenue sans preuve d’absence exhaustive dans l’écosystème, influence déclarée reprise sans preuve de transmission du mécanisme, aucune mesure de coût réalisée dans la généalogie.

# 3. Modèle de données

Les distinctions du modèle sont arrêtées par Cyprien : le moteur de requête relève du régime d’exécution et non du modèle de données, le modèle mémoire dit l’organisation de la mémoire et se distingue de sa gestion, le modèle de donnée dit la valeur première du langage, le modèle language porte l’entité généalogique et ses listes de sélection, et le constituant porte le lemme K7PL sans dépendance vers les langages.

Le modèle language compte 194 entités nommées en clair, avec année, référence unique quand elle existe, note d’identité, statut de trace et type parmi inspiration, antécédent externe, témoin externe et auteur de référence, les 74 références portant sur les 74 inspirations.

Les listes sont à valeurs multiples, un même langage pouvant porter plusieurs régimes, ramasse-miettes et comptage de références chez LFE par exemple, et la mesure porte sur un régime nommé avec implémentation, version et réglages, jamais sur le seul nom.

| **Dimension du modèle language** | **Question portée**                    | **Valeurs**                                                                                                                      | **Liaisons, langages** |
|----------------------------------|----------------------------------------|----------------------------------------------------------------------------------------------------------------------------------|------------------------|
| Gestion mémoire                  | Qui récupère, à quel coût par mutation | Ramasse-miettes, comptage, manuel, régions, arènes, linéaire, unicité, capacités, pile, autre, inconnu                           | 97, 77                 |
| Modèle mémoire                   | Comment la mémoire est organisée       | Tas, pile, arènes, mémoire linéaire, espace partitionné, par processus, par acteur, autre, inconnu                               | 129, 77                |
| Régime d’exécution               | Comment le programme est évalué        | Interprété, compilé natif, bytecode et machine virtuelle, à la volée, transpilation, moteur de requête, déductif, autre, inconnu | 133, 74                |
| Modèle de donnée                 | Quelle valeur est première             | Liste, tableau, chaîne, caractère, texte, numérique, objet, pile, notation, relationnel, graphe, autre                           | 142, 74                |
| Paradigme                        | Quel régime de conception domine       | Fonctionnel, impératif, objet, logique, déclaratif, concaténatif, dialectal, par acteurs, autre                                  | 192, 74                |
| Origines                         | D’où vient le langage                  | Relations typées en clair vers d’autres entités, preuve et source                                                                | 254, 71                |

Le moteur de requête compte 6 liaisons en régime d’exécution et le déductif 3, pendant que le modèle de donnée relationnel compte 4 liaisons et le graphe 2, la requête disant une manière d’évaluer et le modèle de donnée la forme des valeurs évaluées.

Le modèle mémoire distingue tas 63 liaisons, pile 40, par processus 3, par acteur 3, arènes 2, mémoire linéaire 2, espace partitionné 1, pendant que la gestion distingue ramasse-miettes 44, comptage 16, manuel 10 et les régimes par arènes, régions, unicité, capacités, pile et linéaire en petites listes.

Le paradigme par acteurs, 7 liaisons, reste un régime de conception sans filiation acteur.

Le constituant compte 80 lemmes en clair, avec description, discriminant, falsification, ancrage dans la spécification et note, sans clé vers les langages et sans famille, couche, nature ni dépendances conservées dans la base finale, ces lectures restant dans l’annexe et le protocole.

La jonction language et constituant compte 1655 cellules, chacune avec code, code initial quand il diffère, relation à K7PL, preuve, écart, source citée, raison d’inconnu le cas échéant et périmètre de codage.

La jonction est la matrice, lemme de constituant en lignes contre name de language en colonnes, chaque intersection portant code et preuve, sans score ni dénominateur commun entre périmètres.

L’arbre généalogique porte sur language seule, par les origines entre entités language, et répond aux descendances et influences entre langages sources, sans constituant ni couverture.

Le graphe d’influence porte sur language plus la jonction, et répond aux inspirations vers K7PL, lemme par lemme, avec code, relation, preuve et écart sur chaque arête langage et constituant.

Les codes d’identifiants sont rejetés dans les livrables lisibles, lemmes et noms en clair seulement, colonne de correspondance supprimée, clés internes conservées en base seulement pour les jointures, car un code opaque impose une table de correspondance à côté du document et rend les erreurs de recopie invisibles, pendant qu’un lemme en clair se conteste et se cite sur la ligne même.

Le tableur s’est révélé inadapté à cette matière et la reprise s’est faite à la main, listes à valeurs multiples, origines entre 194 entités, jonction de 1655 cellules avec preuve par cellule, trois périmètres et trois vues forçant dans un tableur famille unique, cellules répétées sans clé et comptes recopiés sans contrôle de jointure.

La reprise à la main a porté les décisions une à une, statut, facettes, type d’origine, code et preuve de chaque cellule, puis la base relationnelle a pris le relais pour comptes, jointures et vues, le tableur restant support de lecture et non source de vérité.

Quatre fichiers plats en valeurs séparées par virgules accompagnent la base, lisibles sans outil relationnel et régénérables depuis elle.

| **Fichier plat**     | **Lignes hors en-tête** | **Contenu en clair**                                        |
|----------------------|-------------------------|-------------------------------------------------------------|
| language             | 194                     | Nom et année de chaque entité                               |
| constituant          | 80                      | Lemme et description de chaque constituant                  |
| language_origin      | 254                     | Langage, origine, type de relation                          |
| language_constituant | 1655                    | Langage, lemme, code, relation, preuve, écart, source citée |

Ces fichiers plats portent noms et lemmes en clair sans code d’identifiant, pour lecture, diffusion et reprise par un tiers, pendant que la base garde clés internes, listes de sélection, références, sources et vues calculées.

Restent ouverts, comme arbitrages d’auteur, place de l’annexe, graphes publiés, granularité, profondeur, vocabulaire des relations et fiabilité du codage.

# Protocole résumé

Le protocole de benchmark de K7PL, daté du 27 décembre 2026, vise à valider ou à falsifier les objectifs projetés par la spécification, et non à placer K7PL dans un classement de langages, cette distinction commandant toute la suite du dispositif, de la formulation des revendications jusqu'à la forme admise des résultats publiés.

L'assertion ultime est une conjonction : performance du bas niveau, native et parallèle, sûreté de la mémoire sans ramasse-miettes ni comptage de références, et résilience par exécution durable et isolation effective, ces trois axes devant tenir ensemble dans un seul langage, sur des charges communes, sans contournement hors langage qui déplacerait un axe vers une bibliothèque, un superviseur externe ou une discipline manuelle non déclarée.

La vérification formelle reste un moyen au service de ces trois axes et non un quatrième axe, et le protocole distingue constamment la preuve formelle, la vérification bornée et la validation empirique, un benchmark ne prouvant pas, une preuve ne mesurant pas un coût, et une vérification bornée ne valant que dans ses bornes déclarées.

L'ordre de construction arrêté est méthode d'abord, discriminants ensuite, seuils et langages en dernier, architecture du test avant comparateurs, comparaison menée par l'équipe elle-même sur des charges écrites et mesurées par elle, cet ordre empêchant qu'un seuil commode ou un comparateur prestigieux décide à la place de la question posée.

Les non-objectifs sont explicites : aucun classement de langages, aucun score unique entre axes, aucune revendication de performance absolue avant fragment exécutable stabilisé, aucune équivalence de conjonction avec un comparateur, et aucun seuil posé avant les discriminants qu'il doit trancher.

L'architecture du dispositif se décompose en sept objets, la revendication falsifiable écrite avant exécution, la charge comme couple d'un programme et de ses entrées, le harnais qui exécute et valide, le protocole d'exécution, la règle statistique fixée avant mesure, la divulgation portée par chaque chiffre, et l'artefact versionné réexécutable par un tiers.

Chaque fiche de test porte une revendication par axe, une hypothèse sur le mécanisme visé, une métrique primaire unique qui porte le verdict, une base de comparaison nommée, une condition de falsification écrite avant l'exécution, et la mention explicite de ce que le test ne mesure pas, cette mention bornant la revendication que le résultat autorisera.

Les charges par axe sont caractérisées avant mesure, ensembles de travail et synchronisations pour le parallélisme, taux d'allocation et durées de vie pour la mémoire, charge utile et charge de fautes déclarées séparément pour la résilience, et chaque balayage fait varier une variable en traversant au moins un point de rupture attendu.

Les charges communes tiennent les trois axes ensemble, et deux contrôles négatifs protègent chaque axe, retirer le mécanisme visé et vérifier que l'effet disparaît, puis conserver le mécanisme en dégradant volontairement un paramètre et vérifier que la mesure réagit dans le sens prédit.

Les métriques non temporelles siègent au premier rang, allocations, pic mémoire, latences de queue, octets de journal par opération utile et travail acquitté perdu, car pour la mémoire sans ramasse-miettes ni comptage et pour la reprise après panne, ces compteurs décideront avant le temps, ou contre lui.

La répétition suit une hiérarchie, invocations indépendantes et reconstructions d'abord, itérations internes ensuite, le régime stable se testant sur la série complète publiée, et la taille d'effet avec intervalle constitue la forme normale du résultat, valeurs extrêmes comptées sans retrait et percentiles de latence jamais moyennés entre instances.

Chaque chiffre publié portera sa version de protocole, sa configuration, ses réglages, ses constantes non maîtrisables et son étiquette, résultat conforme, dérivé ou non vérifié, avec interdiction de comparaison croisée entre étiquettes et entre versions, car un chiffre sans version devient incomparable dès que le protocole bouge, et le protocole bougera.

La falsification globale est écrite dès maintenant : la conjonction tombe si un axe ne tient que par contournement hors langage, si la sûreté mémoire exige un collecteur ou un comptage non déclaré, si la durabilité exige un journal applicatif hors du modèle, ou si le parallélisme natif exige de renoncer à l'isolation ou à la reprise sur la même charge.

# Comparateurs témoins

Les comparateurs sont des témoins à biais déclaré et non des entrées d'un classement : la question posée à un témoin est ce que son biais rend visible chez K7PL, jamais qui gagne, et le résultat établit un coût de conjonction relatif à des régimes nommés, jamais une équivalence de conjonction.

La matrice de généalogie borne cette lecture, avec mille six cent cinquante-cinq cellules sur soixante-dix-sept langages et quatre-vingts constituants, trente et une cellules couvert, huit cent cinquante-cinq partiel, quatre cent neuf absent vérifié, deux cent neuf inconnu et cent cinquante et une non applicable, et aucun langage codé ne couvre la conjonction des trois axes.

Un comparateur d'ensemble porte une charge commune tenant plusieurs mécanismes et plusieurs axes dans un runtime complet, tandis qu'un comparateur local porte un mécanisme isolé, stratégie de collecte, discipline de propriété, copie de message ou processus jetable, sans extrapolation du mécanisme à l'ensemble du langage.

Six candidats d'ensemble ressortent du cadre, Racket, LFE, Common Lisp sous SBCL, Clojure sur machine virtuelle Java, OCaml et Haskell sous GHC, les deux derniers pour des raisons précises de système de types, de modes et de partage gradué, et non pour une raison de famille Lisp.

Huit candidats locaux ressortent du même cadre, Chez Scheme, Gambit Scheme, CHICKEN Scheme, Guile, Janet, TXR Lisp, Carp et Bone Lisp, les deux derniers étant les seuls témoins sans ramasse-miettes ni comptage de références du périmètre Lisp et Scheme examiné, à des prix opposés en expressivité et en maturité.

| **Comparateur**       | **Rôle** | **Biais mémoire principal**                                                                                    | **Peut établir**                                                                       | **Ne peut pas établir**                                          |
|-----------------------|----------|----------------------------------------------------------------------------------------------------------------|----------------------------------------------------------------------------------------|------------------------------------------------------------------|
| Racket                | Ensemble | Collecteur générationnel hybride du noyau Chez, tas partagé, modèles de parallélisme multiples                 | Coût d'un Lisp et Scheme complet, macros hygiéniques, modèles de parallélisme comparés | Conjonction, durabilité, session duale, jonction atomique        |
| LFE                   | Ensemble | Tas par processus BEAM, collecteur copiant par processus, comptage limité aux grands binaires, messages copiés | Acteurs isolés, supervision, redémarrage, boîte aux lettres saturée                    | Conjonction, durabilité intégrée, résultat sans substrat Erlang  |
| Common Lisp sous SBCL | Ensemble | Collecteur générationnel conservatif, tas partagé, déclarations de type décisives                              | Compilateur natif Lisp sur charges communes, pauses et allocations publiées            | Absence de collecteur, isolation forte, durabilité               |
| Clojure               | Ensemble | Tas de la machine virtuelle Java, collecteur choisi, compilation à la volée, échauffement                      | Lisp fonctionnel à état coordonné sur runtime industriel                               | Natif sans échauffement, isolation de panne, durabilité          |
| OCaml                 | Ensemble | Collecteur générationnel, mineur par domaine, majeur partagé, modes d'unicité en instrument                    | Abstractions typées et effets en natif, domaines, allocation évitable                  | Conjonction, isolation par acteur, modes en régime de base       |
| Haskell sous GHC      | Ensemble | Collecteur générationnel copiant, paresse déplaçant le coût vers les suspensions                               | Abstractions typées sous paresse, fils légers, étincelles, variantes strictes          | Sûreté sans collecteur, isolation par acteur, durabilité         |
| Chez Scheme           | Local    | Collecteur générationnel hybride, tas global, débit natif favorisé                                             | Allocation et pause d'un collecteur Scheme de référence                                | Isolation, reprise autre qu'applicative, mémoire sans collecteur |
| Gambit Scheme         | Local    | Collecteur hybride non générationnel, multicœur selon options de construction                                  | Coût d'un collecteur non générationnel selon le vivant entier                          | Multicœur sans options vérifiées, durabilité, ensemble           |
| CHICKEN Scheme        | Local    | Collecteur copiant à deux espaces, pile C en nurserie, tas réel doublé                                         | Débit d'allocation, pause mineure selon survie, fils verts                             | Multicœur intra-processus, isolation de faute, durabilité        |
| Guile                 | Local    | Collecteur conservatif de Boehm, faux pointeurs possibles                                                      | Scheme embarqué, compilation à la volée, mémoire retenue                               | Isolation, supervision, durabilité                               |
| Janet                 | Local    | Collecteur traçant, tas séparé par fil, messages copiés, bytecode                                              | Copie de messages entre tas, pause par fil, redémarrage applicatif                     | Calcul dense natif, durabilité, isolation à capacités            |
| TXR Lisp              | Local    | Collecteur au type à confirmer, machine virtuelle à registres, processus et tuyaux                             | Échelle en processus, allocation à vivant constant, retour après destruction           | Reprise d'état, mémoire partagée, Lisp en général                |
| Carp                  | Local    | Propriété et types linéaires vers C, aucun collecteur ni comptage, copies forcées                              | Propriété statique sans collecteur en natif, prix du partage cyclique                  | Parallélisme du langage, supervision, maturité de production     |
| Bone Lisp             | Local    | Régions explicites, valeurs immuables, interpréteur, copie de sortie de région                                 | Borne mémoire en boucle longue, coût de copie de sortie                                | Parallélisme, résilience, maturité, version bêta                 |

Le biais de ramasse-miettes et de comptage de références fait l'objet d'une déclaration obligatoire pour chaque système mesuré, K7PL compris, en quatre mentions, mécanisme de récupération exact, coût par mutation, régime de budget mémoire et maturité de l'implémentation, car l'étiquette ramasse-miettes ou comptage ne suffit pas à identifier un biais, les collecteurs performants des deux familles étant des hybrides.

Le contraste de sensibilité identifie le biais plutôt qu'un temps moyen : varier le taux de mutation de pointeurs et le partage entre travailleurs discrimine le comptage de références, varier le budget mémoire discrimine le traçage, dont le coût suit la courbe du temps en fonction du budget rapporté à l'ensemble vivant mesuré, un budget unique pouvant inverser la lecture entre les stratégies.

Pour Carp et Bone Lisp, témoins sans ramasse-miettes ni comptage, la fiche compte avec la même granularité copies forcées, destructions insérées, copies de sortie de région et discipline de durée de vie exigée, car ces coûts sont déplacés et non supprimés, et tout prix en expressivité ou en verbosité se note comme coût non mesuré.

Aucun comparateur examiné ne fournit d'exécution durable intégrée, donc la résilience mesurée chez eux sera celle de processus, superviseurs, journaux et redémarrages ajoutés autour du langage, pas du langage seul, sauf discriminant défini pour inclure cette architecture et déclaré dans la fiche.

# Seuils et campagne

Aucun seuil numérique n'est arrêté dans le protocole, conformément à l'ordre méthode, discriminants, seuils et langages, et cette absence est un état du dispositif au 27 décembre 2026, non un oubli à combler par une constante reprise d'un harnais conçu pour une autre question.

Un seuil défendable se fixe après le pilote, sur trois quantités inconnues avant la première charge commune exécutée, la dispersion mesurée du dispositif, la taille d'effet qui changerait une décision de conception, et le coût de possession d'une campagne capable de distinguer cet effet du bruit.

La procédure enchaîne six gestes, écrire le discriminant et sa falsification, exécuter le pilote, publier dispersion et courbes, proposer le seuil avec justification et effet sur la décision, le faire arbitrer par l'auteur, puis l'inscrire dans la version suivante du protocole avant toute campagne revendiquée.

La campagne se déroule en quatre phases à critères de sortie, et chaque phase peut réfuter la suivante, un pilote sans régime stable, une charge commune tenue par contournement ou un comparatif local inversé par le budget mémoire arrêtant la revendication correspondante au lieu d'être moyennés dans un score.

La phase pilote exécute une charge par axe et une charge commune avec harnais, oracle de correction, données brutes et analyse, critère de sortie, dispositif réexécutable par un tiers et dispersion publiée, sans revendication de performance.

La phase charges communes éprouve la conjonction des trois axes sur des charges tenant parallélisme, mémoire et reprise ensemble, contrôles négatifs par axe, critère de sortie, falsification globale testable et courbes de budget mémoire et de reprise publiées.

La phase comparatifs locaux oppose des mécanismes isolés aux témoins locaux à biais déclaré, critère de sortie, chaque résultat lu par mécanisme et régime nommé, sans extrapolation à l'ensemble.

La phase ensemble oppose les charges communes aux candidats d'ensemble, critère de sortie, coût de conjonction relatif à des régimes nommés, absences déclarées, aucun classement et aucune équivalence de conjonction.

# Arbitrages d'auteur restants

Huit arbitrages de méthode restent en attente, chacun opposant des options défendables avec leur coût et une recommandation ancrée, la recommandation ne tranchant rien à la place de l'auteur, et quatre arbitrages de seuils et de langages viennent en dernier, après les discriminants, la colonne de décision restant vide à dessein.

| **Arbitrage**                          | **Options**                                                       | **Recommandation ancrée**                                                             | **Décision** |
|----------------------------------------|-------------------------------------------------------------------|---------------------------------------------------------------------------------------|--------------|
| Méthode 1, démarrage et régime         | Notation séparée, ou régime permanent seul                        | Notation séparée, démarrage et reprise étant des objets de la résilience              |              |
| Méthode 2, répétition                  | Processus frais, ou itérations en processus                       | Voie mixte nommée, processus frais pour le verdict, longues séries pour le diagnostic |              |
| Méthode 3, budget mémoire              | Budget balayé en courbe, ou budget fixe                           | Budget balayé, point fixe en exploration non vérifiée seulement                       |              |
| Méthode 4, oracle                      | Oracle externe sur historique client, ou validation interne seule | Validation interne partout, oracle externe pour la résilience                         |              |
| Méthode 5, environnement               | Randomisation des facteurs, ou hygiène figée                      | Hygiène figée en régression, randomisation en comparatif, séries séparées             |              |
| Méthode 6, configuration               | Base seule, ou base et pointe divulguées                          | Base seule au départ, pointe quand son coût de possession est soutenable              |              |
| Méthode 7, simulation                  | Simulation déterministe et réel séparés, ou réel seul             | Deux familles nommées, transfert entre familles interdit                              |              |
| Méthode 8, régimes de charge           | Abstractions communes et idiomatique, ou idiomatique seul         | Deux régimes, idiomatique pour les revendications, communes en diagnostic             |              |
| Seuils 1, seuils numériques            | Avant pilote, ou après dispersion du pilote                       | Après pilote, avant campagne revendiquée                                              |              |
| Seuils 2, comparateur hors cadre       | Cadre actuel seul, ou ajout d'un partiel de conjonction           | Cadre seul au départ, ajout après charges communes                                    |              |
| Seuils 3, falsifications des lemmes    | Rédigées au protocole, ou réécrites par l'auteur                  | Validation d'auteur lemme par lemme                                                   |              |
| Seuils 4, assertions sans discriminant | Additions d'auteur, ou retrait des revendications                 | Addition ou retrait explicite, sans substitution silencieuse                          |              |

Trois points ouverts touchent les comparateurs derrière ces arbitrages : plusieurs témoins locaux sont absents de la base de généalogie et leur entrée dans la matrice reste un codage à faire sous règle de citation, versions épinglées et réglages restent à arrêter au moment de la mesure, et Carp et Bone Lisp, projet de recherche et version bêta, bornent toute charge qui les dépasse à une limite d'expression déclarée.

# Productions scientifiques visées

La première production visée est un article de méthode, car les angles morts du dispositif sont les endroits où une contribution propre peut naître : aucune méthodologie établie ne compare propriété, régions ou grades aux stratégies de ramasse-miettes et de comptage à sûreté égale, aucune ne mesure au niveau langage reprise d'un isolat, durabilité d'un état et coût de journalisation en régime normal, et aucun cadre vérifié ne rapporte un front de compromis entre axes couplés sans score unique.

La deuxième production est l'annexe de généalogie, qui présente d'où viennent les inspirations lemme par lemme, matrice de mille six cent cinquante-cinq cellules, codes, relations et inconnus, au service du choix raisonné des comparateurs, jamais d'un score de proximité converti en rang, et qui existe déjà en états de travail proposition, structure et annexe rédigée, avec registre des langages invoqués, base relationnelle et exports.

La troisième production est le protocole préenregistré, version écrite et datée avec discriminants, falsifications, règle statistique et arbitrages consignés, déposée avant la première mesure revendiquée, chaque chiffre portant sa version, toute modification incrémentant la version et les ruptures de série se notant avec versions et format épinglés.

# Limites et honnêteté du dispositif

Aucune mesure de K7PL n'est rapportée au 27 décembre 2026 et aucun fragment exécutable stabilisé n'est supposé, les premières revendications portant sur des mécanismes et des courbes prédites, pas sur un niveau de performance absolu, cette honnêteté bornant toutes les productions décrites ci-dessus.

Les constantes statistiques et les seuils restent à arbitrer, les falsifications des lemmes demandent une validation d'auteur lemme par lemme, et plusieurs comparateurs locaux sont absents de la base de généalogie ou bornés à un prototype, leur raison restant une raison de mécanisme ou de système déclarée dans chaque fiche.

La matrice compte deux cent neuf cellules inconnu sur mille six cent cinquante-cinq, un inconnu disant que le codage n'a pas abouti sous la règle de citation, à distinguer de l'absent vérifié, mécanisme cherché et non trouvé, et de l'absence de ligne, constituant non codé pour ce langage.

Le double codage est absent : aucun second codeur indépendant n'a recodé la matrice, donc aucun accord entre codeurs ne peut être publié, et la fiabilité repose sur la règle de citation, les traces par cellule et la relecture, limite à déclarer dans l'annexe comme dans l'article de méthode.

L'export tableur de la généalogie est un échec comme support de travail principal : le fichier tableur livré ne tient pas lieu de base de référence, la base relationnelle et les exports en fichiers plats portant les données, listes à valeurs multiples et relation par cellule que le tableur ne conserve pas fidèlement.

Des codes ont été rejetés pendant la campagne de codage, et ce rejet fait partie de la trace : un code proposé puis écarté ne vaut ni couvert ni partiel, il marque une lecture qui n'a pas survécu à la règle de citation ou à la relecture, le compte retenu ne comprenant que les codes survivants.

Les menaces à la validité sont nommées et bornent les résultats futurs, construction, charge non représentative ou vieillissante, environnement figé en silence, précision statistique illusoire, ajustement au test, programme faux ou non durable, transfert entre familles de fiches, et suite que personne ne peut relancer, le coût de possession dimensionnant charges et comparateurs à l'échelle d'un petit projet.

# Annexes, inventaire des fichiers

L'inventaire compte les fichiers présents au 27 décembre 2026 dans le dossier des livrables et dans le dossier de travail, fichiers temporaires signalés comme tels et sans donnée de référence, seize fichiers côté livrables et soixante-quatorze côté travail.

| **Dossier**               | **Fichiers** | **Contenu**                                                                                                                                                                     |
|---------------------------|--------------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Livrables, racine         | 12           | Protocole, annexe de généalogie en trois états, registre des langages invoqués, synthèse de méthode, base livrée, export tableur, archive des fichiers plats, trois temporaires |
| Livrables, fichiers plats | 4            | Langages, constituants, cellules, origines                                                                                                                                      |
| Travail, recherche        | 35           | Littérature, protocoles réels, architecture par axe, comparateurs, langages et assertions de la spécification, généalogie, constituants, filiation des langages de tableaux     |
| Travail, codage           | 11           | Campagne, bilan, neuf lots de codage                                                                                                                                            |
| Travail, relationnel      | 19           | Construction de la base, entités et notes, deux bases, dimensions, quatre recodages et notes, cas limites, graine du tableur, cache                                             |
| Travail, racine           | 9            | Trois matières du protocole, quatre programmes de construction, deux caches                                                                                                     |

Les livrables se nomment, en texte plein, k7pl-benchmark-protocole.md, k7pl-annexe-genealogie.md, k7pl-annexe-genealogie-proposition.md, k7pl-annexe-genealogie-structure.md, k7pl-langages-invoques-registre.md, k7pl-performance-methode-synthese.md, k7pl-genealogie.sqlite, k7pl-genealogie.xlsx et genealogie-csv.zip, et les fichiers plats language.csv, constituant.csv, language_constituant.csv et language_origin.csv.

Les trois matières de travail, protocole-matiere-methode.md, protocole-matiere-discriminants.md et protocole-matiere-comparateurs.md, sont la matière dont le protocole livré est la rédaction, et les onze fichiers de codage, campagne, bilan et neuf lots, sont la trace du codage sous règle de citation.

# Annexe, références complètes

Cette annexe rassemble toutes les références citées dans le travail de préparation du benchmark, extraites du protocole, de la synthèse de méthode, des rapports de recherche, des lots de codage et de la base de généalogie, puis dédupliquées par section. Elle compte 600 entrées de références au total, dédupliquées dans chaque section, dont 104 pour la méthode et les protocoles de benchmark, 291 pour les langages d'inspiration et les sources de codage, et 205 pour la généalogie, les méthodes formelles, la spécification et les assertions, les recouvrements entre sections étant signalés dans les entrées concernées. Chaque référence porte auteurs, titre et année quand les sources les établissent, et son identifiant DOI, ISBN ou norme quand il est établi dans les sources, sans identifiant inventé. Les références sans identifiant sont comptées en tête de chaque section. Les langages sont nommés en clair, sans code interne.

## Références de méthode et protocoles de benchmark

Compte total : 104 références dédupliquées.

Compte avec DOI établi dans les sources : 45.

Compte sans DOI ni ISBN établi dans les sources : 59, dont 3 normes nommées sans identifiant établi, soit 56 références sans DOI, sans ISBN et sans norme.

Aucun ISBN n'est établi dans les sources consultées.

Les références incomplètes sont signalées comme telles et ne sont pas complétées de mémoire.

13. Fleming, Philip J. et Wallace, John J., « How not to lie with statistics: the correct way to summarize benchmark results », Communications of the ACM, volume 29, numéro 3, pages 218 à 221, 1986, DOI 10.1145/5666.5673.

14. Smith, James E., « Characterizing computer performance with a single number », Communications of the ACM, volume 31, numéro 10, pages 1202 à 1206, 1988, DOI 10.1145/63039.63043.

15. Eeckhout, Lieven, Vandierendonck, Hans et De Bosschere, Koen, « Workload design: selecting representative program-input pairs », actes PACT 2002, pages 83 à 94, 2002, DOI 10.1109/PACT.2002.1106006.

16. Blackburn, Stephen M., Cheng, Perry et McKinley, Kathryn S., « Myths and realities: the performance impact of garbage collection », actes SIGMETRICS 2004, pages 25 à 36, 2004, DOI 10.1145/1005686.1005693 pour la version actes et DOI 10.1145/1012888.1005693 pour la version revue Performance Evaluation Review, divergence signalée dans les sources.

17. Hertz, Matthew et Berger, Emery D., « Quantifying the performance of garbage collection vs. explicit memory management », actes OOPSLA 2005, pages 313 à 326, 2005, DOI 10.1145/1094811.1094836.

18. Blackburn, Stephen M., Garner, Robin, Hoffmann, Chris, Khan, Asjad M., McKinley, Kathryn S. et quinze coauteurs non nommés dans les sources, référence incomplète quant à la liste d'auteurs, « The DaCapo benchmarks: Java benchmarking development and analysis », actes OOPSLA 2006, pages 169 à 190, 2006, DOI 10.1145/1167473.1167488.

19. Georges, Andy, Buytaert, Dries et Eeckhout, Lieven, « Statistically rigorous Java performance evaluation », actes OOPSLA 2007, pages 57 à 76, 2007, DOI 10.1145/1297027.1297033.

20. Mytkowicz, Todd, Diwan, Amer, Hauswirth, Matthias et Sweeney, Peter F., « Producing wrong data without doing anything obviously wrong! », actes ASPLOS 2009, pages 265 à 276, 2009, DOI 10.1145/1508244.1508275.

21. Eeckhout, Lieven, « Computer architecture performance evaluation methods », Synthesis Lectures on Computer Architecture, volume 5, numéro 1, 2010, DOI original 10.2200/S00273ED1V01Y201006CAC010 et DOI de réédition Springer 10.1007/978-3-031-01727-8, divergence d'édition signalée dans les sources.

22. Van Ertvelde, Luk et Eeckhout, Lieven, « Workload reduction and generation techniques », IEEE Micro, volume 30, numéro 6, pages 57 à 65, 2010, DOI 10.1109/MM.2010.97.

23. Kalibera, Tomas et Jones, Richard E., « Rigorous benchmarking in reasonable time », actes ISMM 2013, pages 63 à 74, 2013, DOI 10.1145/2491894.2464160 selon la page ACM, variante 10.1145/2464157.2464160 au dépôt de Kent, divergence non tranchée dans les sources.

24. Dean, Jeffrey et Barroso, Luiz André, « The tail at scale », Communications of the ACM, volume 56, numéro 2, pages 74 à 80, 2013, DOI 10.1145/2408776.2408794.

25. Curtsinger, Charlie et Berger, Emery D., « STABILIZER: statistically sound performance evaluation », actes ASPLOS 2013, pages 219 à 228, 2013, DOI 10.1145/2451116.2451141.

26. Hoefler, Torsten et Belli, Roberto, « Scientific benchmarking of parallel computing systems: twelve ways to tell the masses when reporting performance results », actes SC 2015, article 73, 2015, DOI 10.1145/2807591.2807644.

27. Collberg, Christian et Proebsting, Todd A., « Repeatability in computer systems research », Communications of the ACM, volume 59, numéro 3, pages 62 à 69, 2016, DOI 10.1145/2812803.

28. Chen, Jiahao et Revels, Jarrett, « Robust benchmarking in noisy environments », actes HPEC 2016 et prépublication arXiv 1608.04295, 2016, DOI 10.48550/arXiv.1608.04295.

29. Marr, Stefan, Daloze, Benoit et Mössenböck, Hanspeter, « Cross-language compiler benchmarking: are we fast yet? », actes DLS 2016, pages 120 à 131, 2016, DOI 10.1145/2989225.2989232.

30. Barrett, Edd, Bolz-Tereick, Carl Friedrich, Killick, Rebecca, Mount, Sarah et Tratt, Laurence, « Virtual machine warmup blows hot and cold », Proceedings of the ACM on Programming Languages, volume 1, OOPSLA, article 52, 2017, DOI 10.1145/3133876.

31. Laaber, Christoph, Scheuner, Joel et Leitner, Philipp, « Software microbenchmarking in the cloud. How bad is it really? », Empirical Software Engineering, volume 24, numéro 4, pages 2469 à 2508, 2019, DOI 10.1007/s10664-019-09681-1.

32. Van der Kouwe, Erik, Heiser, Gernot, Andriesse, Dennis, Bos, Herbert et Giuffrida, Cristiano, « SoK: benchmarking flaws in systems security », actes EuroS&P 2019, pages 310 à 325, 2019, DOI 10.1109/EuroSP.2019.00031, prépublication arXiv 1801.02381.

33. Hermann, Ben, Winter, Stefan et Siegmund, Janet, « Community expectations for research artifacts and evaluation processes », actes ESEC/FSE 2020, pages 469 à 480, 2020, DOI 10.1145/3368089.3409767.

34. Nikolaidis, Fotis, Chazapis, Antony, Marazakis, Manolis et Bilas, Angelos, « Frisbee: a suite for benchmarking systems recovery », actes HAOC 2021, pages 18 à 24, 2021, DOI 10.1145/3447851.3458738.

35. Winter, Stefan, Timperley, Christopher S., Hermann, Ben, Cito, Jürgen, Bell, Jonathan, Hilton, Michael et Beyer, Dirk, « A retrospective study of one decade of artifact evaluations », actes ESEC/FSE 2022, 2022, DOI 10.1145/3540250.3549172.

36. Raffin, Guillaume et Trystram, Denis, « Dissecting the software-based measurement of CPU energy consumption: a comparative analysis », IEEE Transactions on Parallel and Distributed Systems, 2024, DOI 10.1109/TPDS.2024.3492336, prépublication arXiv 2401.15985, année de parution en revue pouvant différer selon les sources.

37. Antoch, Jaromír, Binder, Walter, Bulej, Lubomír, Farquet, François, Horký, Vojtěch, Prokopec, Aleksandar, Rosà, Andrea et Tůma, Petr, « Experimental evaluation methodology for the era of no steady performance », Proceedings of the ACM on Programming Languages, volume 10, 2026, DOI 10.1145/3798236 associé à OOPSLA1 et DOI 10.1145/3839448 associé à OOPSLA2, duplication non tranchée dans les sources.

38. Scherer, Gabriel, « How to benchmark: the Measure-Explain-Test-Improve loop », prépublication arXiv 2605.02233, mai 2026, DOI 10.48550/arXiv.2605.02233, sans relecture par les pairs établie dans les sources.

39. Bienia, Kumar, Singh et Li, prénoms non établis dans les sources, suite PARSEC, titre de la publication non établi dans les sources, référence incomplète, 2008, DOI 10.1145/1454115.1454128.

40. Woo, Ohara, Torrie, Singh et Gupta, prénoms non établis dans les sources, suite SPLASH-2, titre de la publication non établi dans les sources, référence incomplète, 1995, DOI 10.1145/223982.223990.

41. Sakalis, Leonardsson, Kaxiras et Ros, prénoms non établis dans les sources, suite SPLASH-3, titre de la publication non établi dans les sources, référence incomplète, 2016, DOI 10.1109/ISPASS.2016.7482078.

42. Bailey et al., coauteurs et titre non établis dans les sources, référence incomplète, NAS Parallel Benchmarks, NASA Ames, créés en 1991, DOI 10.1177/109434209100500306.

43. Luszczek et al., coauteurs et titre non établis dans les sources, référence incomplète, suite HPCC, 2006, DOI 10.1145/1188455.1188677.

44. McCalpin, prénom, année et titre non établis dans les sources, référence incomplète, suite STREAM, règles d'exécution publiées, sans DOI établi dans les sources.

45. Che et al., coauteurs et titre non établis dans les sources, référence incomplète, suite Rodinia, 2009, DOI 10.1109/IISWC.2009.5306797.

46. Ranger, Raghuraman, Penmetsa, Bradski et Kozyrakis, prénoms non établis dans les sources, système Phoenix, titre de la publication non établi dans les sources, référence incomplète, 2007, DOI 10.1109/HPCA.2007.346181.

47. Graph500, spécification des benchmarks Search et Shortest Path, version 2 mentionnée dans les sources, organisme, auteurs et année non établis dans les sources, référence incomplète, sans DOI établi dans les sources.

48. Amdahl, prénom et titre non établis dans les sources, référence incomplète, loi d'Amdahl, 1967, DOI 10.1145/1465482.1465560.

49. Gustafson, prénom et titre non établis dans les sources, référence incomplète, scalabilité faible, 1988, DOI 10.1145/42411.42415.

50. Karp et Flatt, prénoms et titre non établis dans les sources, référence incomplète, métrique de Karp et Flatt, 1990, DOI 10.1145/78607.78614.

51. Yang, Zhang et Mo, prénoms et titre non établis dans les sources, référence incomplète, étude NUMA et premier toucher, 2021, DOI 10.26599/TST.2019.9010036.

52. Blackburn, Cai, Chen, Yang, Zhang et Zigman, prénoms non établis dans les sources, suite DaCapo Chopin, titre de la publication non établi dans les sources, référence incomplète, actes ASPLOS 2025, DOI 10.1145/3669940.3707217.

53. Ellis, Kovac et Boehm, prénoms et année non établis dans les sources, référence incomplète, benchmark GCBench, sans DOI établi dans les sources.

54. Cai, Blackburn, Bond et Maas, prénoms et titre non établis dans les sources, référence incomplète, borne inférieure empirique du surcoût des collecteurs, 2022, DOI 10.1109/ISPASS55109.2022.00005.

55. Bacon, Cheng et Rajan, prénoms et titre non établis dans les sources, référence incomplète, dualité du traçage et du comptage de références, 2004, DOI 10.1145/1035292.1028982.

56. Blackburn et al., coauteurs, titre et DOI non établis dans les sources, référence incomplète, comptage de références ultérieur hybride, 2003.

57. Bernardy, Boespflug, Newton, Peyton Jones et Spiwack, prénoms et titre non établis dans les sources, référence incomplète, Linear Haskell, 2018, DOI 10.1145/3158093.

58. Lorenzen, White, Dolan, Eisenberg et Lindley, prénoms et titre non établis dans les sources, référence incomplète, modes d'OCaml, 2024, DOI 10.1145/3674642.

59. Kingsbury et Alvaro, prénoms et titre non établis dans les sources, référence incomplète, vérificateur Elle, 2021, DOI 10.14778/3430915.3430918.

60. Zhou et al., coauteurs et titre non établis dans les sources, référence incomplète, FoundationDB et simulation déterministe, 2021, DOI 10.1145/3448016.3457559.

61. Basiri et al., coauteurs et titre non établis dans les sources, référence incomplète, chaos engineering chez Netflix, 2016, DOI 10.1109/MS.2016.60.

62. SPEC, corporation à but non lucratif, protocole et suite SPEC CPU, CPU 2017 retiré le 17 novembre 2026 et CPU 2026 sorti à cette date selon les sources, règles d'exécution et de divulgation SPEC CPU 2017, sans DOI ni ISBN établis dans les sources.

63. DaCapo, suite de programmes Java, recherche à l'ANU avec soutien Oracle et Google, version dacapo-23.11-MR2-chopin annoncée le 20 décembre 2024, sans DOI propre à la suite établi dans les sources.

64. Renaissance, suite de charges JVM, projet open source collaboratif, version 0.16.2 du 7 octobre 2026, sans DOI propre à la suite établi dans les sources.

65. Benchmarks Game, classement de programmes contribués, hébergement Debian, historiquement Isaac Gouy, état affiché STOPPED et mesures datées de février 2025 selon les sources, sans DOI établi dans les sources.

66. Are We Fast Yet, suite de 14 benchmarks portés, Stefan Marr et collaborateurs, version v1.1 du 17 août 2016, sans DOI propre à la suite établi dans les sources.

67. JetStream 3, suite JavaScript et WebAssembly, gouvernance par consensus entre moteurs, version 3.0 du 31 mars 2026, sans DOI établi dans les sources.

68. Speedometer 3.x, suite de réactivité web, gouvernance Blink et V8, Gecko et SpiderMonkey, WebKit et JavaScriptCore, version 3.1 du 31 mars 2025, sans DOI établi dans les sources.

69. PyPerformance, suite de programmes Python, communauté Python, version 1.14.0 du 7 février 2026, sans DOI établi dans les sources.

70. pyperf, harnais de mesure Python, communauté Python, version 2.11.0 du 8 novembre 2026, sans DOI établi dans les sources.

71. JMH, harnais de microbenchmark JVM, OpenJDK, version 1.37 taguée un 3 août, année non établie dans les sources, référence incomplète, sans DOI établi dans les sources.

72. Criterion.rs, harnais statistique Rust, créé par Jorge Aparicio, maintenu selon le README par David Himmelstrup et Berkus Karchebnyi, version 0.8.1 du 7 décembre 2025, sans DOI établi dans les sources.

73. Google Benchmark, bibliothèque harnais C++, Google, version et date de dernière release non établies dans les sources, référence incomplète, sans DOI établi dans les sources.

74. Go testing.B et benchstat, harnais intégré à la toolchain Go et outil d'analyse de golang.org/x/perf, équipe Go, versions Go 1.27.5 et 1.26.12 datées du 8 décembre 2026 selon les sources, sans DOI établi dans les sources.

75. hyperfine, harnais externe de commandes, David Peter, version v2.0.0, date de release non établie dans les sources, référence incomplète, sans DOI établi dans les sources.

76. LLVM test-suite, suite de programmes entiers, projet LLVM, documentation 21.1.0 publiée selon les sources, sans DOI établi dans les sources.

77. LNT, harnais de suivi longitudinal LLVM, paquet llvm-lnt version 0.4.21 du 3 novembre 2026 et LNT v5 selon les sources, sans DOI établi dans les sources.

78. Phoronix Test Suite et OpenBenchmarking.org, harnais d'automatisation et catalogue de profils, Phoronix Media, version 10.8.6 mentionnée en janvier 2026 et dernier tag v10.8.4 de juillet 2022 selon les sources, sans DOI établi dans les sources.

79. MLPerf, protocole de consortium MLCommons, Inference v6.1 publié le 16 septembre 2026 et Training v6.1 publié le 16 novembre 2026, sans DOI établi dans les sources.

80. TPC, spécifications du Transaction Processing Performance Council, TPC-C 5.11.0, TPC-H 3.0.1, TPC-DS 4.0.0, Pricing 2.9.0, Policies 6.20.0 et Bylaws 2.13 de novembre 2026 selon les sources, sans DOI établi dans les sources.

81. YCSB, harnais client Java à workloads paramétrés, communauté open source, version 0.17.0 taguée le 10 octobre 2019, sans DOI établi dans les sources.

82. BenchExec, harnais de mesure cité pour le Benchmarks Game depuis 2025, organisme, auteurs et version non établis dans les sources, référence incomplète, sans DOI établi dans les sources.

83. JavaStats, outil d'évaluation statistique cité par Georges, Buytaert et Eeckhout 2007, version et référence propre non établies dans les sources, référence incomplète, sans DOI établi dans les sources.

84. ReBench, outil de documentation des paramètres cité pour Are We Fast Yet, auteurs et version non établis dans les sources, référence incomplète, sans DOI établi dans les sources.

85. LINPACK, benchmark cité comme point de comparaison de HPCC, auteurs, année et version non établis dans les sources, référence incomplète, sans DOI établi dans les sources.

86. Sandmark, suite de benchmarks OCaml séquentiels et parallèles, article Tarides du 19 juillet 2023 cité dans les sources, version de la suite non établie, référence incomplète, sans DOI établi dans les sources.

87. nofib, suite de programmes Haskell de benchmark avec entrées, sorties attendues et règles de rapport, auteurs, année et version non établis dans les sources, référence incomplète, sans DOI établi dans les sources.

88. Rust, langage et documentation officielle sur la propriété et l'absence de GC, version non établie dans les sources, référence incomplète, sans DOI établi dans les sources.

89. Vale, langage à références générationnelles et propriété unique, site officiel, projet archivé en alpha selon les sources, version et année non établies, référence incomplète, sans DOI établi dans les sources.

90. Austral, langage à types linéaires et capacités, spécification officielle citée dans les sources, version et année non établies, référence incomplète, sans DOI établi dans les sources.

91. Hylo, langage à sémantique de valeur mutable, site officiel, développement actif et non prêt à l'usage selon les sources, version et année non établies, référence incomplète, sans DOI établi dans les sources.

92. Erlang OTP et BEAM, documentation officielle du superviseur OTP et guide d'efficacité Erlang sur les processus, le tas et la copie des messages, versions de documentation 26 et 30 citées dans les sources, sans DOI établi dans les sources.

93. Jepsen, cadre de test de systèmes distribués avec injection de fautes par nemesis, analyses citées dans les sources, auteurs, version et année non établis dans les sources pour le cadre lui-même, référence incomplète, sans DOI établi dans les sources.

94. TigerBeetle, simulateur VOPR de simulation déterministe, documentation du projet citée dans les sources, version et année non établies, référence incomplète, sans DOI établi dans les sources.

95. Temporal, système d'exécution durable par historique d'événements, documentation officielle citée dans les sources, version et année non établies, référence incomplète, sans DOI établi dans les sources.

96. Restate, système d'exécution durable par journal, documentation officielle citée dans les sources, version et année non établies, référence incomplète, sans DOI établi dans les sources.

97. Chaos Monkey, outil d'arrêt d'instance cité dans le cadre du chaos engineering chez Netflix, version et année non établies dans les sources, référence incomplète, sans DOI établi dans les sources.

98. Clojure sur JVM, implémentation comparateur, version stable 1.12.8 datée du 2 décembre 2026, sans DOI établi dans les sources.

99. LFE, Lisp Flavoured Erlang, sur BEAM, version 2.2.2 listée dans l'écosystème de paquets, date de release officielle non vérifiée dans les sources, référence incomplète, sans DOI établi dans les sources.

100. Common Lisp sous SBCL, implémentation comparateur, SBCL 2.6.11 daté du 29 novembre 2026, sans DOI établi dans les sources.

101. ECL, implémentation Common Lisp variante citée, version et année non établies dans les sources, référence incomplète, sans DOI établi dans les sources.

102. CCL, implémentation Common Lisp variante citée, version 1.13 vérifiée dans les sources, année non établie, référence incomplète, sans DOI établi dans les sources.

103. Guile, implémentation Scheme comparateur, version 3.0.12 dernière de la série 3.0.x selon la page officielle citée, date exacte non établie dans les sources, référence incomplète, sans DOI établi dans les sources.

104. TXR Lisp, dialecte de Kaz Kylheku commencé en 2009, version TXR 305 et manuel version 305 daté du 12 décembre 2026 selon les sources, sans DOI établi dans les sources.

105. Bone Lisp, interpréteur Lisp à régions explicites, état beta selon le README cité, exemple de version 0.4, aucune version datée récente vérifiée dans les sources, référence incomplète, sans DOI établi dans les sources.

106. Carp, Lisp à ownership et types linéaires compilé vers C, version 0.6.0 annoncée sans date vérifiée dans les sources, référence incomplète, sans DOI établi dans les sources.

107. Janet, langage à bytecode comparateur, version 1.43.0 datée du 7 novembre 2026, sans DOI établi dans les sources.

108. Racket, implémentation comparateur enrobant le noyau Chez Scheme, version 9.4 en octobre 2026, sans DOI établi dans les sources.

109. Chez Scheme, implémentation comparateur, version 10.4.1 en mai 2026, notes officielles Cisco, sans DOI établi dans les sources.

110. Gambit Scheme, implémentation comparateur, manuel 4.9.8 daté du 9 août 2026, sans DOI établi dans les sources.

111. CHICKEN Scheme, implémentation comparateur, version 6.1.0 rapportée au 6 novembre 2026, sans DOI établi dans les sources.

112. OCaml, langage et runtime comparateur, version 5.5.2 datée du 23 octobre 2026, sans DOI établi dans les sources.

113. Haskell sous GHC, compilateur et runtime comparateur, GHC 9.14.2 annoncé le 1er décembre 2026, sans DOI établi dans les sources.

114. SRFI-18, norme de threads Scheme citée pour Gambit et CHICKEN, auteurs et année non établis dans les sources, référence incomplète, norme nommée sans numéro d'identifiant supplémentaire établi dans les sources.

115. ANSI Common Lisp, norme citée pour SBCL, numéro et année de la norme non établis dans les sources, référence incomplète, norme nommée sans identifiant établi dans les sources.

116. R5RS et R7RS small, normes Scheme citées pour CHICKEN, auteurs et années non établis dans les sources, référence incomplète, normes nommées sans identifiant établi dans les sources.

# Limites d'extraction

Extraction limitée aux neuf sources nommées dans la demande. Sont incluses les publications citées, les protocoles, suites et harnais réels cités, les systèmes de référence cités comme objets de mesure et les implémentations comparateurs dotées d'une fiche ou d'une version dans les sources. Sont exclues les assertions et le code internes au projet, ainsi que les langages, bibliothèques et plateformes mentionnés seulement comme milieu d'implémentation ou de contexte sans fiche, version ni citation propre, par exemple Java, C, C++, Fortran, Go comme langage, Kubernetes, HotSpot, PyPy, MMTk et Jikes RVM. Les divergences de DOI signalées dans les sources sont conservées sans arbitrage. Les titres, prénoms, années et versions non établis dans les sources sont dits non établis plutôt que complétés.

## Références des langages d'inspiration et sources de codage

# Comptes

- Section langages : 74 références, une par langage, dont 23 sans DOI, ISBN ou numéro de norme dans l’identifiant (version, édition ou aucun identifiant repéré).

- Section sources de codage : 217 références externes dédupliquées, dont 109 sans DOI, ISBN ou numéro de norme.

- Citations de codage de départ : 341 lignes, 472 segments après découpage aux points-virgules et aux barres verticales séparant des références distinctes.

- Segments écartés : 78, soit 73 renvois internes à l’annexe elle-même, fiches, wiki ou spécification citée en annexe inclus, 2 renvois internes de rejet, et 3 mentions d’absence de référence externe.

- Segments externes conservés : 394, donnant 427 occurrences après découpage secondaire des segments joignant plusieurs références distinctes par virgule ou par « et », puis 217 références après déduplication.

- Déduplication : même DOI, même ISBN, même norme ou même manuel à même version fusionnés sous la forme la plus complète attestée dans les sources ; versions distinctes et citations sans version épinglée conservées séparément ; renvois de chapitre, de module ou de section retirés au niveau bibliographique.

# Langages d’inspiration

| **Langage**                      | **Citation**                                                                                                                                                                                                                                                                                                                                                                            | **Niveau de preuve**                              | **Identifiant**                                                                     | **État**  |
|----------------------------------|-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|---------------------------------------------------|-------------------------------------------------------------------------------------|-----------|
| Ada                              | ISO/IEC 8652:2023, norme du langage Ada                                                                                                                                                                                                                                                                                                                                                 | norme                                             | ISO/IEC 8652:2023                                                                   | établi    |
| Agda                             | Ana Bove, Peter Dybjer et Ulf Norell, « A Brief Overview of Agda - A Functional Language with Dependent Types », TPHOLs 2009, LNCS 5674, Springer, 2009, p. 73-78                                                                                                                                                                                                                       | article ou livre de référence                     | DOI 10.1007/978-3-642-03359-9_6                                                     | partiel   |
| Alef                             | Phil Winterbottom, « Alef Language Reference Manual », Plan 9 Programmer's Manual: Volume Two, AT&T Bell Labs, 1995                                                                                                                                                                                                                                                                     | manuel officiel versionné                         | édition Plan 9, deuxième édition, 1995                                              | établi    |
| Analytica de Lumina              | Millett Granger Morgan et Max Henrion, Uncertainty: A Guide to Dealing with Uncertainty in Quantitative Risk and Policy Analysis, Cambridge University Press, 1990, chapitre 10, « Analytica: A Software Tool for Uncertainty Analysis and Model Communication »                                                                                                                        | article ou livre de référence                     | ISBN 9780521365420                                                                  | partiel   |
| APL                              | ISO 8485:1989 et ISO/IEC 13751:2001, confirmées en 2024 au stade 90.93 ; Kenneth E. Iverson, A Programming Language, Wiley, 1962 ; Kenneth E. Iverson, « Notation as a Tool of Thought », 1980                                                                                                                                                                                          | norme                                             | ISO 8485:1989 ; ISO/IEC 13751:2001 ; ISBN 0-471-43014-5 ; DOI 10.1145/358896.358899 | établi    |
| APL2                             | James A. Brown et Harlan P. Crowder, « APL2: Getting Started », IBM Systems Journal 30(4), 1991, p. 433-445 ; James A. Brown, Sandra Pakin et Raymond P. Polivka, APL2 at a Glance, Prentice Hall, 1988                                                                                                                                                                                 | article ou livre de référence                     | DOI 10.1147/sj.304.0433 ; ISBN 0-13-038670-7                                        | établi    |
| AWK                              | IEEE Std 1003.1-2024, norme POSIX, utilitaire awk, langage de balayage et de traitement de motifs                                                                                                                                                                                                                                                                                       | norme                                             | IEEE Std 1003.1-2024                                                                | établi    |
| Ballerina                        | Ballerina Language Specification, version 2024R1, 18 juillet 2024, WSO2, contributeurs principaux James Clark, Sanjiva Weerawarana et Sameera Jayasoma                                                                                                                                                                                                                                  | manuel officiel versionné                         | version 2024R1                                                                      | établi    |
| BQN                              | Conor Hoekstra, « Combinatory Logic and Combinators in Array Languages », ARRAY 2022, ACM, 2022 ; spécification d'auteur de Marshall Lochbaum, non versionnée, étiquetée en complément                                                                                                                                                                                                  | article ou livre de référence                     | DOI 10.1145/3520306.3534504                                                         | partiel   |
| Chapel                           | Bradford L. Chamberlain, David Callahan et Hans P. Zima, « Parallel Programmability and the Chapel Language », International Journal of High Performance Computing Applications 21(3), 2007, p. 291-312                                                                                                                                                                                 | article ou livre de référence                     | DOI 10.1177/1094342007078442                                                        | établi    |
| CLAIRE de Caseau                 | Yves Caseau, François-Xavier Josset et François Laburthe, « CLAIRE: Combining Sets, Search and Rules to Better Express Algorithms », Theory and Practice of Logic Programming 2(6), 2002, p. 769-805                                                                                                                                                                                    | article ou livre de référence                     | DOI 10.1017/S1471068401001363                                                       | établi    |
| Curry                            | Michael Hanus, éditeur, Curry: An Integrated Functional Logic Language, version 0.9.0, 13 janvier 2016, étiqueté                                                                                                                                                                                                                                                                        | spécification communautaire ou d'auteur étiquetée | version 0.9.0                                                                       | partiel   |
| Cypher                           | ISO/IEC 39075:2024, GQL, par procuration ; openCypher version 9 en spécification communautaire étiquetée en complément                                                                                                                                                                                                                                                                  | norme                                             | ISO/IEC 39075:2024                                                                  | partiel   |
| Datalog                          | Stefano Ceri, Georg Gottlob et Letizia Tanca, « What You Always Wanted to Know About Datalog (And Never Dared to Ask) », IEEE Transactions on Knowledge and Data Engineering 1(1), mars 1989, p. 146-166                                                                                                                                                                                | article ou livre de référence                     | DOI 10.1109/69.43410                                                                | établi    |
| Dylan                            | Andrew Shalit, The Dylan Reference Manual: The Definitive Guide to the New Object-Oriented Dynamic Language, Addison-Wesley Developers Press, 1996                                                                                                                                                                                                                                      | article ou livre de référence                     | ISBN 0-201-44211-6                                                                  | établi    |
| ECL de HPCC Systems              | ECL Language Reference, HPCC Systems, version 9.4.4-1                                                                                                                                                                                                                                                                                                                                   | manuel officiel versionné                         | version 9.4.4-1                                                                     | établi    |
| ed / sed                         | IEEE Std 1003.1-2024, norme POSIX, utilitaires ed et sed                                                                                                                                                                                                                                                                                                                                | norme                                             | IEEE Std 1003.1-2024                                                                | établi    |
| Eiffel                           | ISO/IEC 25436:2006, norme du langage Eiffel ; Piotr Nienaltowski, Volkan Arslan et Bertrand Meyer, « Concurrent object-oriented programming on .NET », IEE Proceedings - Software 150(5), 2003, p. 308-314, pour SCOOP                                                                                                                                                                  | norme                                             | ISO/IEC 25436:2006 ; DOI 10.1049/ip-sen:20030992                                    | établi    |
| Elisp                            | GNU Emacs Lisp Reference Manual, correspondant à Emacs version 30.2, Free Software Foundation                                                                                                                                                                                                                                                                                           | manuel officiel versionné                         | ISBN 1-882114-74-4, version Emacs 30.2                                              | établi    |
| Elixir                           | Documentation officielle Elixir, version v1.18.0 du 19 décembre 2024 épinglée                                                                                                                                                                                                                                                                                                           | manuel officiel versionné                         | version v1.18.0                                                                     | établi    |
| Erlang                           | Joe Armstrong, « A History of Erlang », Proceedings of the Third ACM SIGPLAN Conference on History of Programming Languages, HOPL III, 2007                                                                                                                                                                                                                                             | article ou livre de référence                     | DOI 10.1145/1238844.1238850                                                         | partiel   |
| F#                               | Don Syme, « The Early History of F# », Proceedings of the ACM on Programming Languages 4, HOPL, article 75, juin 2020                                                                                                                                                                                                                                                                   | article ou livre de référence                     | DOI 10.1145/3386325                                                                 | partiel   |
| Factor                           | Sviatoslav Pestov, Daniel Ehrenberg et Joe Groff, « Factor: A Dynamic Stack-based Programming Language », DLS 2010, ACM SIGPLAN Notices 45(12), 2010, p. 43-58                                                                                                                                                                                                                          | article ou livre de référence                     | DOI 10.1145/1869631.1869637                                                         | établi    |
| FIXAPL                           | à établir                                                                                                                                                                                                                                                                                                                                                                               | à établir                                         | aucun identifiant repéré                                                            | à établir |
| Forsp                            | Anthony Bonkoski, dit xorvoid, « Forsp: A Forth+Lisp Hybrid Lambda Calculus Language », billet d'auteur, 2024, étiqueté                                                                                                                                                                                                                                                                 | spécification communautaire ou d'auteur étiquetée | aucun identifiant repéré                                                            | faible    |
| Forth                            | ISO/IEC 15145:1997, Information technology - Programming languages - FORTH, confirmé, stade 90.93                                                                                                                                                                                                                                                                                       | norme                                             | ISO/IEC 15145:1997                                                                  | établi    |
| Fortran                          | ISO/IEC 1539-1:2023, Programming languages - Fortran - Part 1: Base language, 5e édition, novembre 2023                                                                                                                                                                                                                                                                                 | norme                                             | ISO/IEC 1539-1:2023                                                                 | établi    |
| Gambit Scheme                    | Marc Feeley, Gambit v4.9.8, manuel, édition v4.9.8, 9 août 2026                                                                                                                                                                                                                                                                                                                         | manuel officiel versionné                         | version v4.9.8                                                                      | établi    |
| Gerbil                           | Guide et documentation de référence Gerbil, auteur principal Dimitris Vyzovitis, version v0.19                                                                                                                                                                                                                                                                                          | manuel officiel versionné                         | version v0.19                                                                       | partiel   |
| Go                               | The Go Programming Language Specification, version de langage go1.27, 26 mai 2026, manuel de référence officiel                                                                                                                                                                                                                                                                         | manuel officiel versionné                         | version go1.27                                                                      | établi    |
| Icon                             | Ralph E. Griswold et Madge T. Griswold, The Icon Programming Language, 3e édition, Peer-to-Peer Communications, 1996                                                                                                                                                                                                                                                                    | article ou livre de référence                     | ISBN 1-57398-001-3                                                                  | établi    |
| Idris                            | Edwin Brady, « Idris, a General-Purpose Dependently Typed Programming Language: Design and Implementation », Journal of Functional Programming 23(5), 2013, p. 552-593                                                                                                                                                                                                                  | article ou livre de référence                     | DOI 10.1017/S095679681300018X                                                       | partiel   |
| J                                | Roger Hui, Kenneth Iverson, E. E. McDonnell et Arthur Whitney, « APL? », Conference Proceedings on APL 90: For the Future, 1990, p. 192-200 ; Roger Hui et Morten Kromberg, « APL Since 1978 », Proceedings of the ACM on Programming Languages 4, HOPL, 2020                                                                                                                           | article ou livre de référence                     | DOI 10.1145/97808.97845 ; DOI 10.1145/3386319                                       | partiel   |
| Janus concurrent par contraintes | Vijay A. Saraswat, Ken Kahn et Jacob Levy, « Janus: A Step Towards Distributed Constraint Programming », Proceedings of the North American Conference on Logic Programming, octobre 1990 ; Kenneth M. Kahn et Vijay A. Saraswat, « Actors as a Special Case of Concurrent Constraint (Logic) Programming », OOPSLA/ECOOP 1990                                                           | article ou livre de référence                     | ISBN des actes 0-262-54058-4 ; DOI 10.1145/97945.97955                              | établi    |
| Joy                              | Manfred von Thun, « Joy: Forth's Functional Cousin », EuroForth 2001, 9 octobre 2001, étiqueté                                                                                                                                                                                                                                                                                          | spécification communautaire ou d'auteur étiquetée | aucun DOI ni ISBN d'actes repéré                                                    | faible    |
| JQ                               | Manuel officiel jq, version 1.8.2 épinglée                                                                                                                                                                                                                                                                                                                                              | manuel officiel versionné                         | version 1.8.2                                                                       | établi    |
| Julia                            | Jeff Bezanson, Alan Edelman, Stefan Karpinski et Viral B. Shah, « Julia: A Fresh Approach to Numerical Computing », SIAM Review 59(1), 2017, p. 65-98                                                                                                                                                                                                                                   | article ou livre de référence                     | DOI 10.1137/141000671                                                               | établi    |
| K, langage de tableaux           | Arthur Whitney, « K », Vector 10(1), 1993, étiqueté ; Roger Hui et Morten Kromberg, « APL Since 1978 », 2020, pour la filiation                                                                                                                                                                                                                                                         | spécification communautaire ou d'auteur étiquetée | ISSN 0955-1433, aucun DOI ; DOI 10.1145/3386319                                     | faible    |
| Kap                              | Billet d'auteur de Elias Mårtenson du 5 juin 2020, étiqueté                                                                                                                                                                                                                                                                                                                             | spécification communautaire ou d'auteur étiquetée | aucun identifiant repéré                                                            | faible    |
| LFE                              | Robert Virding, LFE User Guide et LFE Reference Guide, étiquetés                                                                                                                                                                                                                                                                                                                        | spécification communautaire ou d'auteur étiquetée | aucun numéro de version clair repéré                                                | faible    |
| Logo                             | Harold Abelson et Andrea A. diSessa, Turtle Geometry: The Computer as a Medium for Exploring Mathematics, MIT Press, 1981                                                                                                                                                                                                                                                               | article ou livre de référence                     | ISBN 0-262-01063-1                                                                  | partiel   |
| Lua                              | Roberto Ierusalimschy, Luiz Henrique de Figueiredo et Waldemar Celes Filho, « Lua - An Extensible Extension Language », Software: Practice and Experience 26(6), 1996, p. 635-652                                                                                                                                                                                                       | article ou livre de référence                     | DOI 10.1002/(SICI)1097-024X(199606)26:6\<635::AID-SPE26\>3.0.CO;2-P                 | partiel   |
| MultiLisp                        | Robert H. Halstead Jr., « MULTILISP: A Language for Concurrent Symbolic Computation », ACM Transactions on Programming Languages and Systems 7(4), octobre 1985, p. 501-538                                                                                                                                                                                                             | article ou livre de référence                     | DOI 10.1145/4472.4478                                                               | établi    |
| Nim                              | Andreas Rumpf et Zahary Karadjov, Nim Manual, version 2.4.5                                                                                                                                                                                                                                                                                                                             | manuel officiel versionné                         | version 2.4.5                                                                       | partiel   |
| Oberon                           | Niklaus Wirth, « The Programming Language Oberon », Software: Practice and Experience 18(7), 1988, p. 671-690 ; Niklaus Wirth et Jürg Gutknecht, Project Oberon, Addison-Wesley, 1992                                                                                                                                                                                                   | article ou livre de référence                     | DOI 10.1002/spe.4380180707 ; ISBN 0-201-54428-8                                     | établi    |
| OCaml                            | KC Sivaramakrishnan, Stephen Dolan, Leo White, Sadiq Jaffer, Tom Kelly, Anmol Sahoo, Sudha Parimala, Atul Dhiman et Anil Madhavapeddy, « Retrofitting Parallelism onto OCaml », Proceedings of the ACM on Programming Languages 4, ICFP, 2020 ; Stephen Dolan, KC Sivaramakrishnan et Anil Madhavapeddy, « Bounding Data Races in Space and Time », PLDI 2018, p. 242-255               | article ou livre de référence                     | DOI 10.1145/3408995 ; DOI 10.1145/3192366.3192421                                   | partiel   |
| Oz                               | Peter Van Roy et Seif Haridi, Concepts, Techniques, and Models of Computer Programming, MIT Press, 2004                                                                                                                                                                                                                                                                                 | article ou livre de référence                     | ISBN 0-262-22069-5                                                                  | partiel   |
| Perl 5                           | Christiansen, brian d foy, Wall et Orwant, Programming Perl, 4e édition, O'Reilly, 2012                                                                                                                                                                                                                                                                                                 | article ou livre de référence                     | ISBN 978-0-596-00492-7                                                              | partiel   |
| Pony                             | Sylvan Clebsch, Juliana Franco, Sophia Drossopoulou, Albert Mingkun Yang, Tobias Wrigstad et Jan Vitek, « Orca: GC and Type System Co-Design for Actor Languages », Proceedings of the ACM on Programming Languages 1, OOPSLA, 2017 ; Sylvan Clebsch, Sophia Drossopoulou, Sebastian Blessing et Andy McNeil, « Deny Capabilities for Safe, Fast Actors », AGERE! 2015, p. 1-12         | article ou livre de référence                     | DOI 10.1145/3133896 ; DOI 10.1145/2824815.2824816                                   | partiel   |
| Prolog                           | ISO/IEC 13211-1:1995, Information technology - Programming languages - Prolog - Part 1: General core, confirmé en 2024, stade 90.93                                                                                                                                                                                                                                                     | norme                                             | ISO/IEC 13211-1:1995                                                                | établi    |
| Racket                           | Matthias Felleisen, Robert Bruce Findler, Matthew Flatt, Shriram Krishnamurthi, Eli Barzilay, Jay McCarthy et Sam Tobin-Hochstadt, « A Programmable Programming Language », Communications of the ACM 61(3), mars 2018, p. 62-71                                                                                                                                                        | article ou livre de référence                     | DOI 10.1145/3127323                                                                 | partiel   |
| Raku                             | Spécification par suite de tests roast, versions de langage v6.c (2015) et v6.d (2018), branches 6.c-errata et 6.d-errata, étiquetée                                                                                                                                                                                                                                                    | spécification communautaire ou d'auteur étiquetée | versions v6.c et v6.d                                                               | partiel   |
| Rebol                            | Elan Goldman et John Blanton, REBOL: The Official Guide, McGraw-Hill Osborne, 2000                                                                                                                                                                                                                                                                                                      | article ou livre de référence                     | ISBN 0-07-212279-X                                                                  | partiel   |
| Red, couche haute et Red/System  | Ivo Balbaert, Learn Red - Fundamentals of Red, Packt, mai 2018 ; spécification Red/System d'auteur étiquetée en complément                                                                                                                                                                                                                                                              | article ou livre de référence                     | ISBN 9781789130706                                                                  | partiel   |
| REXX                             | ANSI X3.274-1996, Information Technology - Programming Language REXX                                                                                                                                                                                                                                                                                                                    | norme                                             | ANSI X3.274-1996                                                                    | établi    |
| RTL de GCC                       | GCC Internals, chapitre « RTL Representation », documentation GCC 11.2.0                                                                                                                                                                                                                                                                                                                | manuel officiel versionné                         | version GCC 11.2.0                                                                  | partiel   |
| Ruby                             | ISO/IEC 30170:2012, Information technology - Programming languages - Ruby, édition 1, avril 2012, confirmé, stade 90.93                                                                                                                                                                                                                                                                 | norme                                             | ISO/IEC 30170:2012                                                                  | partiel   |
| Rust                             | Ralf Jung, Jacques-Henri Jourdan, Robbert Krebbers et Derek Dreyer, « RustBelt: Securing the Foundations of the Rust Programming Language », Proceedings of the ACM on Programming Languages 2, POPL, 2018 ; Hoang-Hai Dang, Jacques-Henri Jourdan, Jan-Oliver Kaiser et Derek Dreyer, « RustBelt Meets Relaxed Memory », Proceedings of the ACM on Programming Languages 4, POPL, 2020 | article ou livre de référence                     | DOI 10.1145/3158154 ; DOI 10.1145/3371102                                           | partiel   |
| Scala                            | Scala Language Specification, Scala 3.4, LAMP/EPFL                                                                                                                                                                                                                                                                                                                                      | manuel officiel versionné                         | version Scala 3.4                                                                   | partiel   |
| Simula                           | Ole-Johan Dahl et Kristen Nygaard, « SIMULA, an ALGOL-Based Simulation Language », Communications of the ACM 9(9), 1966, p. 671-678 ; Ole-Johan Dahl, Bjørn Myhrhaug et Kristen Nygaard, SIMULA 67 Common Base Language, Norwegian Computing Center, 1968 ; Kristen Nygaard et Ole-Johan Dahl, 1978                                                                                     | article ou livre de référence                     | DOI 10.1145/365813.365819 ; DOI 10.1145/960118.808391                               | établi    |
| SNOBOL                           | Griswold, Poage et Polonsky, The SNOBOL4 Programming Language, 2e édition, Prentice-Hall, 1971                                                                                                                                                                                                                                                                                          | article ou livre de référence                     | ISBN 0-13-815373-6                                                                  | établi    |
| Soufflé                          | Herbert Jordan, Bernhard Scholz et Pavle Subotić, « Soufflé: On Synthesis of Program Analyzers », CAV 2016, LNCS 9780, Springer, 2016, p. 422-430                                                                                                                                                                                                                                       | article ou livre de référence                     | DOI 10.1007/978-3-319-41540-6_23                                                    | établi    |
| SPARQL                           | SPARQL 1.1 Query Language, W3C Recommendation, 21 mars 2013, éditeurs Steve Harris et Andy Seaborne                                                                                                                                                                                                                                                                                     | norme                                             | REC-sparql11-query-20130321                                                         | établi    |
| SQL                              | ISO/IEC 9075-1:2023, Information technology - Database languages SQL - Part 1: Framework (SQL/Framework), 6e édition, juin 2023                                                                                                                                                                                                                                                         | norme                                             | ISO/IEC 9075-1:2023                                                                 | partiel   |
| Standard ML                      | Robin Milner, Mads Tofte, Robert Harper et David MacQueen, The Definition of Standard ML (Revised), MIT Press, 1997                                                                                                                                                                                                                                                                     | article ou livre de référence                     | ISBN 0-262-63181-4                                                                  | établi    |
| Swift                            | Apple, The Swift Programming Language, édition Swift 6.4, 2026                                                                                                                                                                                                                                                                                                                          | manuel officiel versionné                         | version Swift 6.4                                                                   | partiel   |
| Tcl                              | John K. Ousterhout, « Tcl: An Embeddable Command Language », Proceedings of the 1990 Winter USENIX Conference, 1990, p. 133-146                                                                                                                                                                                                                                                         | article ou livre de référence                     | aucun DOI repéré, actes et pages                                                    | établi    |
| Tea de Jorge Nunes               | Livre blanc PDM&FC, 2000, étiqueté                                                                                                                                                                                                                                                                                                                                                      | spécification communautaire ou d'auteur étiquetée | aucun identifiant vérifié                                                           | faible    |
| TRAC                             | Calvin N. Mooers et L. Peter Deutsch, « TRAC, A Text-Handling Language », Proceedings of the 1965 20th National Conference, ACM, 1965, p. 229-246                                                                                                                                                                                                                                       | article ou livre de référence                     | DOI 10.1145/800197.806048                                                           | établi    |
| Uiua                             | Documentation d'auteur Uiua, version 0.18.0 du 5 février 2026, étiquetée                                                                                                                                                                                                                                                                                                                | spécification communautaire ou d'auteur étiquetée | version 0.18.0                                                                      | partiel   |
| Unicon                           | Clinton L. Jeffery, « Goal-directed object-oriented programming in Unicon », Proceedings of the 2001 ACM Symposium on Applied Computing, 2001                                                                                                                                                                                                                                           | article ou livre de référence                     | DOI 10.1145/372202.372347                                                           | partiel   |
| Verilisp                         | à établir                                                                                                                                                                                                                                                                                                                                                                               | à établir                                         | aucun identifiant repéré                                                            | à établir |
| WebAssembly Text Format          | WebAssembly Core Specification, W3C Recommendation, 5 décembre 2019, éditeur Andreas Rossberg, version 1.0, format textuel défini dans la spécification cœur                                                                                                                                                                                                                            | norme                                             | REC-wasm-core-1-20191205                                                            | partiel   |
| Zig                              | Alex Rios, Learning Zig: A Reimagined Introduction to Low-Level Programming with Zig, Packt, novembre 2025                                                                                                                                                                                                                                                                              | article ou livre de référence                     | ISBN 9781835085127                                                                  | partiel   |

# Sources de codage

117. A Guide to the Go Garbage Collector, manuel officiel décrivant Go 1.19.

118. Abel, Pientka, Thibodeau et Setzer, « Copatterns », 2013, DOI 10.1145/2429069.2429075.

119. Abelson et diSessa, Turtle Geometry: The Computer as a Medium for Exploring Mathematics, MIT Press, 1981, ISBN 0-262-01063-1.

120. Aït-Kaci, Warren's Abstract Machine: A Tutorial Reconstruction, MIT Press, 1991, ISBN 0-262-51058-8.

121. Albert, Hanus, Huch, Oliver et Vidal, 2005, DOI 10.1016/j.jsc.2004.01.001, titre non précisé dans la citation de codage.

122. Amin, Grütter, Odersky, Rompf et Stucki, « The Essence of Dependent Object Types », 2016, DOI 10.1007/978-3-319-30936-1_14.

123. ANSI X3.274-1996, Programming Language REXX.

124. Antoy, Echahed et Hanus, « A Needed Narrowing Strategy », 2000, DOI 10.1145/347476.347484.

125. Antoy et Hanus, « Functional Logic Programming », Communications of the ACM 53(4), 2010, DOI 10.1145/1721654.1721675.

126. Apple, The Swift Programming Language, édition Swift 6.4, manuel officiel versionné.

127. Apple, The Swift Programming Language, manuel officiel Swift 6.

128. Apple, The Swift Programming Language, manuel officiel, version non épinglée dans la citation de codage.

129. Apple, The Swift Programming Language, version 5.9, manuel officiel versionné.

130. Apple, The Swift Programming Language, version 6.2, manuel officiel versionné.

131. Apt, Blair et Walker, 1988, DOI 10.1016/B978-0-934613-40-8.50006-3, titre non précisé dans la citation de codage.

132. Armstrong, « A History of Erlang », HOPL III, 2007, DOI 10.1145/1238844.1238850, ISBN 978-1-59593-766-7.

133. Armstrong, Programming Erlang, 2e édition, Pragmatic Bookshelf, 2013, ISBN 978-1-937785-53-6.

134. Atmosphere, « Towards Practical Verified Kernels in Rust », KISV 2023, DOI 10.1145/3625275.3625401.

135. Bagrel et Spiwack, « Destination Calculus, a Linear Lambda-Calculus for Purely Functional Memory Writes », Proceedings of the ACM on Programming Languages 9, OOPSLA1, article 89, 2025, DOI 10.1145/3720423.

136. Balbaert, Learn Red, Packt, 2018, ISBN 9781789130706.

137. Ballerina 1.0 Experimental Features, WSO2, spécification d'auteur étiquetée.

138. Ballerina Language Specification 2020R1, WSO2, spécification étiquetée.

139. Ballerina Language Specification, version 2024R1, WSO2.

140. Bezanson, Edelman, Karpinski et Shah, « Julia: A Fresh Approach to Numerical Computing », SIAM Review 59(1), 2017, DOI 10.1137/141000671.

141. Bonkoski, dit xorvoid, « Forsp: A Forth+Lisp Hybrid Lambda Calculus Language », billet d'auteur, 2024, étiqueté, aucun identifiant repéré.

142. Bove, Dybjer et Norell, « A Brief Overview of Agda », TPHOLs 2009, DOI 10.1007/978-3-642-03359-9_6.

143. Brady, « Idris 2, Quantitative Type Theory in Practice », ECOOP 2021, DOI 10.4230/LIPIcs.ECOOP.2021.9.

144. Brady, « Idris, a General-Purpose Dependently Typed Programming Language: Design and Implementation », Journal of Functional Programming 23(5), 2013, DOI 10.1017/S095679681300018X.

145. Brown et Crowder, « APL2: Getting Started », IBM Systems Journal 30(4), 1991, p. 433-445, DOI 10.1147/sj.304.0433.

146. Brown, « Fully Integrating the Flang Fortran Compiler with Standard MLIR », 2024, DOI 10.48550/arXiv.2409.18824.

147. Brown, Pakin et Polivka, APL2 at a Glance, Prentice Hall, 1988, ISBN 0-13-038670-7.

148. Caseau et Laburthe, Introduction to the CLAIRE Programming Language, version 3.4, 2013, manuel d'auteur étiqueté.

149. Caseau, Josset et Laburthe, « CLAIRE: Combining Sets, Search and Rules to Better Express Algorithms », Theory and Practice of Logic Programming 2(6), 2002, DOI 10.1017/S1471068401001363.

150. Chamberlain, Callahan et Zima, « Parallel Programmability and the Chapel Language », International Journal of High Performance Computing Applications 21(3), 2007, DOI 10.1177/1094342007078442.

151. Chandra et Merlin, 1977, DOI 10.1145/800105.803397, titre non précisé dans la citation de codage.

152. Christiansen, brian d foy, Wall et Orwant, Programming Perl, 4e édition, O'Reilly, 2012, ISBN 978-0-596-00492-7, couvrant Perl 5.14.

153. Clebsch, Drossopoulou, Blessing et McNeil, « Deny Capabilities for Safe, Fast Actors », AGERE 2015, DOI 10.1145/2824815.2824816, ISBN 9781450339018.

154. Clebsch, Franco, Drossopoulou, Yang, Wrigstad et Vitek, « Orca, GC and Type System Co-Design for Actor Languages », Proceedings of the ACM on Programming Languages 1, OOPSLA, article 72, 2017, DOI 10.1145/3133896.

155. Cockx, Melkonian, Escot, Chapman et Norell, 2022, DOI 10.1145/3546189.3549920, titre non précisé dans la citation de codage.

156. Culpepper, Felleisen, Flatt et Krishnamurthi, 2019, DOI 10.4230/LIPIcs.SNAPL.2019.5, titre non précisé dans la citation de codage.

157. Dahl et Nygaard, « SIMULA, an ALGOL-Based Simulation Language », Communications of the ACM 9(9), 1966, DOI 10.1145/365813.365819.

158. Dahl, Myhrhaug et Nygaard, SIMULA 67 Common Base Language, Norwegian Computing Center, 1968, rapport de définition étiqueté.

159. Dang, Jourdan, Kaiser et Dreyer, « RustBelt Meets Relaxed Memory », Proceedings of the ACM on Programming Languages 4, POPL, article 34, 2020, DOI 10.1145/3371102.

160. Documentation Agda 2.5.4.2.

161. Documentation Chapel 1.21, manuel officiel versionné.

162. Documentation Chapel 1.25, manuel officiel versionné.

163. Documentation Chapel 1.27, manuel officiel versionné.

164. Documentation Chapel 1.33, manuel officiel versionné.

165. Documentation Chapel 2.0, manuel officiel versionné.

166. Documentation Chapel 2.11, manuel officiel versionné.

167. Documentation Chapel 2.12, manuel officiel versionné.

168. Documentation Chapel, version non épinglée dans la citation de codage.

169. Documentation d'auteur Uiua, version 0.18.0 du 5 février 2026, étiquetée, langage non stable.

170. Documentation Elixir, version 1.20.0-rc.0.

171. Documentation officielle Elixir, version v1.18.0.

172. Documentation Open Dylan du système de macros, opendylan.org/articles/macro-system.html, version non épinglée dans la citation de codage.

173. Documentation Racket, docs.racket-lang.org, version non épinglée dans la citation de codage.

174. Documentation Raku, sans version épinglée dans la citation de codage, étiquetée documentation d'auteur.

175. Documentation std Rust, version 1.83.

176. Dolan, Sivaramakrishnan et Madhavapeddy, « Bounding Data Races in Space and Time », PLDI 2018, DOI 10.1145/3192366.3192421.

177. Donovan et Kernighan, The Go Programming Language, Addison-Wesley, 2015.

178. ECL Language Reference, HPCC Systems, version 9.4.4-1, 2023, manuel officiel versionné.

179. Erlang/OTP 20, manuel de référence, module timer.

180. Erlang/OTP 26, OTP Design Principles.

181. Erlang/OTP, manuel de référence, version non épinglée dans la citation de codage.

182. Feeley, « A Better API for First-Class Continuations », Scheme and Functional Programming Workshop, 2001.

183. Feeley, Gambit v4.9.8, manuel, édition v4.9.8.

184. Felleisen et collaborateurs, 2015, DOI 10.4230/LIPIcs.SNAPL.2015.113, titre non précisé dans la citation de codage.

185. Felleisen et collaborateurs, The Racket Manifesto, année non précisée dans la citation de codage.

186. Felleisen, Findler et Flatt, 2009, ISBN 978-0-262-06275-6, titre non précisé dans la citation de codage.

187. Felleisen, Findler, Flatt, Krishnamurthi, Barzilay, McCarthy et Tobin-Hochstadt, « A Programmable Programming Language », Communications of the ACM 61(3), 2018, DOI 10.1145/3127323.

188. Flandrena, « Alef User's Guide », Plan 9 Programmer's Manual, vol. 2, 2e édition.

189. Flatt et Dybvig, 2020, DOI 10.1145/3385412.3385981, titre non précisé dans la citation de codage.

190. Flatt, « Submodules in Racket », 2013, DOI 10.1145/2517208.2517211.

191. Forth-2012, jeux de mots core et Memory-Allocation.

192. Francis et collaborateurs, 2018, DOI 10.1145/3183713.3190657, titre non précisé dans la citation de codage.

193. GCC Internals, chapitre « RTL Representation », documentation GCC 11.2.0, manuel officiel versionné.

194. GNU Emacs Lisp Reference Manual, édition Emacs 28.2.

195. GNU Emacs Lisp Reference Manual, Emacs 30.2, ISBN 1-882114-74-4.

196. GNU Emacs Lisp Reference Manual, version non épinglée dans la citation de codage.

197. Goldman et Blanton, REBOL: The Official Guide, McGraw-Hill Osborne, 2000, ISBN 0-07-212279-X, REBOL/Core.

198. Green, Karvounarakis et Tannen, 2007, DOI 10.1145/1265530.1265535, titre non précisé dans la citation de codage.

199. Griswold et Griswold, The Icon Programming Language, 3e édition, 1996, ISBN 1-57398-001-3, Icon 9.3.

200. Griswold, Hanson et Korb, « Generators in Icon », ACM Transactions on Programming Languages and Systems 3(2), 1981, p. 144-161.

201. Griswold, Poage et Polonsky, The SNOBOL4 Programming Language, 2e édition, Prentice-Hall, 1971, ISBN 0-13-815373-6.

202. Groff et Lattner, présentation d'auteur étiquetée sur SIL, 2015.

203. Guide et documentation de référence Gerbil, version v0.19, en cours d'élaboration.

204. Haley, « A Multi-Tasking Wordset for Standard Forth », EuroForth 2017.

205. Halstead, « MULTILISP: A Language for Concurrent Symbolic Computation », ACM Transactions on Programming Languages and Systems 7(4), 1985, p. 501-538, DOI 10.1145/4472.4478.

206. Hanus, 2022, DOI 10.1017/S1471068422000187, titre non précisé dans la citation de codage.

207. Hanus, éditeur, Curry Report, version 0.9.0, 13 janvier 2016, spécification communautaire étiquetée.

208. Hanus, Prott et Teegen, 2026, DOI 10.1017/S1471068426100453, titre non précisé dans la citation de codage.

209. Harris, Marlow, Peyton Jones et Herlihy, « Composable Memory Transactions », Communications of the ACM 51(8), 2008, DOI 10.1145/1378704.1378725.

210. Hayashi, Zhao et Ferguson, 2015, DOI 10.1145/2833157.2833164, titre non précisé dans la citation de codage.

211. Hoekstra, « Combinatory Logic and Combinators in Array Languages », ARRAY 2022, ACM, DOI 10.1145/3520306.3534504.

212. HPCC Client Tools 5.0.2-1.

213. Huberdeau et Feeley, 2018, SFPW, titre non précisé dans la citation de codage.

214. Hui et Kromberg, « APL Since 1978 », Proceedings of the ACM on Programming Languages 4, HOPL, 2020, DOI 10.1145/3386319.

215. Hui, Iverson, McDonnell et Whitney, « APL? », Conference Proceedings on APL 90: For the Future, ACM, 1990, p. 192-200, DOI 10.1145/97808.97845.

216. IBM, APL2 Language Summary, SX26-3851-02.

217. IEEE Std 1003.1-2024, norme POSIX, utilitaires awk, ed et sed cités dans le codage.

218. Ierusalimschy, de Figueiredo et Celes, « Lua, an Extensible Extension Language », Software: Practice and Experience 26(6), 1996, DOI 10.1002/(SICI)1097-024X(199606)26:6\<635::AID-SPE26\>3.0.CO;2-P.

219. ISO 8485:1989, Programming languages, APL.

220. ISO/IEC 13211-1:1995, Prolog, Part 1: General core.

221. ISO/IEC 13751:2001, Extended APL.

222. ISO/IEC 15145:1997, FORTH.

223. ISO/IEC 1539-1:2023, Fortran, Part 1: Base language.

224. ISO/IEC 25436:2006, norme du langage Eiffel, contenu identique à ECMA-367 deuxième édition.

225. ISO/IEC 30170:2012, Ruby.

226. ISO/IEC 39075:2024, GQL, cité par procuration pour Cypher, non identique à Cypher.

227. ISO/IEC 8652:2023, norme du langage Ada.

228. ISO/IEC 9075-1:2023, SQL, Framework.

229. ISO/IEC 9075-2:2023, SQL, fondations.

230. Iverson, A Programming Language, Wiley, 1962, ISBN 0-471-43014-5.

231. Jeffery, « Goal-directed Object-Oriented Programming in Unicon », Proceedings of the 2001 ACM Symposium on Applied Computing, 2001, DOI 10.1145/372202.372347.

232. Jordan, Scholz et Subotić, « Soufflé: On Synthesis of Program Analyzers », CAV 2016, DOI 10.1007/978-3-319-41540-6_23.

233. jq 1.7 Manual, manuel officiel versionné.

234. Julia Language Documentation, Release 0.5.2.

235. Jung, Jourdan, Krebbers et Dreyer, « RustBelt, Securing the Foundations of the Rust Programming Language », Proceedings of the ACM on Programming Languages 2, POPL, article 66, 2018, DOI 10.1145/3158154.

236. Kahn et Saraswat, « Actors as a Special Case of Concurrent Constraint (Logic) Programming », OOPSLA/ECOOP 1990, DOI 10.1145/97945.97955.

237. Klabnik et Nichols, 2023, ISBN 978-1-7185-0310-6, titre non précisé dans la citation de codage.

238. Lee, Crary et Harper, « Towards a Mechanized Metatheory of Standard ML », POPL 2007.

239. Lenz, Raku Fundamentals, Apress, 2020, DOI 10.1007/978-1-4842-6109-5, ISBN 978-1-4842-6108-8, périmètre version 6.d.

240. Livre blanc PDM&FC sur Tea, 2000, étiqueté, non vérifié en primaire, aucun identifiant vérifié.

241. Lochbaum, spécification d'auteur de BQN, non versionnée, étiquetée.

242. Lorenzen, White, Dolan, Eisenberg et Lindley, « Oxidizing OCaml with Modal Memory Management », 2024, DOI 10.1145/3674642, branche OxCaml de production, non OCaml amont.

243. Manuel Agda 2.6.3.

244. Manuel Agda 2.9.0.

245. Manuel de référence OCaml, manuel officiel, édition non épinglée dans la citation de codage.

246. Manuel Elixir 1.14.5.

247. Manuel Julia, chapitre Metaprogramming, version non épinglée dans la citation de codage.

248. Manuel Lua versionné, version non épinglée dans la citation de codage.

249. Manuel Mnesia Erlang/OTP, version non épinglée dans la citation de codage.

250. Manuel Nim 2.4.5.

251. Manuel Nim, version 1.6.14.

252. Manuel Nim, version non épinglée dans la citation de codage.

253. Manuel OCaml 5.

254. Manuel officiel jq, version 1.8.2.

255. Manuel supervisor Erlang/OTP, version 26 citée dans une citation et version non épinglée dans d'autres.

256. Mårtenson, billet d'auteur sur Kap du 5 juin 2020, étiqueté, page de référence non contrôlée.

257. Matsakis et Klock, « Safe Systems Programming in Rust », Communications of the ACM, année non précisée dans la citation de codage.

258. Melançon, Feeley et Serrano, 2024, DOI 10.4230/LIPIcs.ECOOP.2024.28, titre non précisé dans la citation de codage.

259. Milner, Tofte, Harper et MacQueen, The Definition of Standard ML (Revised), MIT Press, 1997, ISBN 978-0-262-63181-5.

260. Mooers et Deutsch, « TRAC, a Text-Handling Language », Proceedings of the 1965 20th National Conference, ACM, 1965, p. 229-246, DOI 10.1145/800197.806048.

261. Mooers, « TRAC, a Procedure-Describing Language for the Reactive Typewriter », Communications of the ACM 9(3), 1966, DOI 10.1145/365230.365270.

262. Morgan et Henrion, Uncertainty: A Guide to Dealing with Uncertainty in Quantitative Risk and Policy Analysis, Cambridge University Press, 1990, chapitre 10 sur Analytica, ISBN 9780521365420.

263. Mycroft et O'Keefe, 1984, DOI 10.1016/0004-3702(84)90017-1, titre non précisé dans la citation de codage.

264. Najafabadi et collaborateurs, 2017, DOI 10.1186/s40537-017-0084-5, titre non précisé dans la citation de codage.

265. Nienaltowski, Arslan et Meyer, « Concurrent object-oriented programming on .NET », IEE Proceedings, Software 150(5), 2003, DOI 10.1049/ip-sen:20030992.

266. Nienaltowski et collaborateurs, « Flexible Access Control Policy for SCOOP », Formal Aspects of Computing, 2009, DOI 10.1007/s00165-008-0072-9.

267. Nim Manual Experimental, version 2.4.5.

268. Norell, « Dependently Typed Programming in Agda », 2009, DOI 10.1007/978-3-642-04652-0_5.

269. Notes de version Zig 0.15.1.

270. OCaml Manual 5.5.

271. openCypher version 9, spécification communautaire étiquetée.

272. Orchard, Liepelt et Eades, « Quantitative Program Reasoning with Graded Modal Types », Proceedings of the ACM on Programming Languages 3, ICFP, article 110, 2019, DOI 10.1145/3341714.

273. Ousterhout, « Tcl: An Embeddable Command Language », Proceedings of the 1990 Winter USENIX Conference, 1990, p. 133-146, aucun DOI repéré.

274. Pérez, Arenas et Gutiérrez, 2009, DOI 10.1145/1567274.1567278, titre non précisé dans la citation de codage.

275. Pestov, Ehrenberg et Groff, « Factor: A Dynamic Stack-based Programming Language », DLS 2010, DOI 10.1145/1869631.1869637.

276. Petricek et Syme, « The F# Computation Expression Zoo », PADL 2014, DOI 10.1007/978-3-319-04132-2_3.

277. Phipps-Costin et collaborateurs, 2023, DOI 10.1145/3622814, titre non précisé dans la citation de codage.

278. Pike et collaborateurs, « Plan 9 from Bell Labs », Computing Systems 8(3), 1995.

279. Plan 9 Programmer's Manual, 2e édition, section 2.

280. Pöial, « Typing Tools for Typeless Stack Languages », EuroForth 2006.

281. Rakocevic, Red/System Language Specification, spécification d'auteur étiquetée, révision 63.

282. Revised7 Report on the Algorithmic Language Scheme, standards.scheme.org/corrected-r7rs.

283. Rios, Learning Zig: A Reimagined Introduction to Low-Level Programming with Zig, Packt, 2025, ISBN 9781835085127, borné à Zig 0.15 environ.

284. Rumpf, 2022, ISBN 9798836539412, titre non précisé dans la citation de codage.

285. Rust Compiler Development Guide, spécification communautaire étiquetée.

286. Saraswat et Rinard, 1990, DOI 10.1145/96709.96733, titre non précisé dans la citation de codage.

287. Saraswat, Jagadeesan et Gupta, « Timed Default Concurrent Constraint Programming », Journal of Symbolic Computation, 1996.

288. Saraswat, Kahn et Levy, « Janus: A Step Towards Distributed Constraint Programming », North American Conference on Logic Programming, 1990, p. 431-446, ISBN des actes 0-262-54058-4.

289. Scholz et collaborateurs, 2016, DOI 10.1145/2892208.2892226, titre non précisé dans la citation de codage.

290. SE-0382, Expression Macros, proposition Swift Evolution étiquetée, implémentée en Swift 5.9.

291. SE-0389, Attached Macros, proposition Swift Evolution étiquetée.

292. SE-0410, proposition Swift Evolution étiquetée, atomiques, implémentée en Swift 6.0.

293. Shalit, Moon et Starbuck, The Dylan Reference Manual, Addison-Wesley, 1996, ISBN 0-201-44211-6.

294. Sivaramakrishnan et collaborateurs, « Retrofitting Effect Handlers onto OCaml », 2021, DOI 10.1145/3453483.3454039.

295. Sivaramakrishnan et collaborateurs, « Retrofitting Parallelism onto OCaml », Proceedings of the ACM on Programming Languages 4, ICFP, article 113, 2020, DOI 10.1145/3408995.

296. Sivaramakrishnan, Harris, Marlow et Peyton Jones, « Composable Scheduler Activations for Haskell », Journal of Functional Programming 26, e9, 2016, DOI 10.1017/S0956796816000071.

297. SPARQL 1.1 Query Language, W3C Recommendation, 21 mars 2013, REC-sparql11-query-20130321.

298. Spécification F# versionnée, version non épinglée dans la citation de codage.

299. Spécification Raku par suite de tests roast, versions de langage v6.c et v6.d, étiquetée.

300. Spécification Scala 3 en cours, état du 25 septembre 2023, étiquetée en cours.

301. Sterling et Yalcinalp, « Explaining Prolog Based Expert Systems Using a Layered Meta-Interpreter », IJCAI 1989.

302. Stone et Harper, « Extensional Equivalence and Singleton Types », ACM Transactions on Computational Logic 7(4), 2006, p. 676-722.

303. swift.org, « Swift 5.9 Released », annonce officielle versionnée.

304. Syme, Petricek et Lomov, « The F# Asynchronous Programming Model », PADL 2011.

305. Syme, « The Early History of F# », Proceedings of the ACM on Programming Languages 4, HOPL, 2020, DOI 10.1145/3386325.

306. Takikawa, Strickland et Tobin-Hochstadt, « Constraining Delimited Control with Contracts? », 2013.

307. The Go Memory Model, révision 2022, spécification d'auteur étiquetée.

308. The Go Programming Language Specification, révision 2022, spécification d'auteur étiquetée.

309. The Go Programming Language Specification, spécification d'auteur étiquetée, version non épinglée dans la citation de codage.

310. The Go Programming Language Specification, version de langue go1.27, manuel de référence officiel.

311. The Go Programming Language Specification, version de langue go1.28, 12 novembre 2026.

312. The Rust Reference, version 1.83.

313. Theel, Creative DIY Microcontroller Projects with TinyGo and WebAssembly, 2021, ISBN 9781800563599.

314. Thomas, Programming Elixir 1.6, Pragmatic Bookshelf, 2018, ISBN 978-1-68050-299-2.

315. Tobin-Hochstadt et Felleisen, « The Design and Implementation of Typed Scheme », POPL 2008, p. 395-406.

316. Ullman, Principles of Database and Knowledge-Base Systems, 1988 et 1989.

317. Van Muylder, Nuyts et Devriese, 2024, DOI 10.1145/3632850, titre non précisé dans la citation de codage.

318. Van Roy et Haridi, Concepts, Techniques, and Models of Computer Programming, MIT Press, 2004, ISBN 0-262-22069-5.

319. Van Roy, Haridi, Schulte et Smolka, 2020, DOI 10.1145/3386333, titre non précisé dans la citation de codage.

320. Virding, LFE User Guide et LFE Reference Guide, documentation d'auteur étiquetée, version 0.9 citée dans une citation et aucun numéro de version clair repéré dans une autre.

321. Virding, Lisp Flavoured Erlang, présentations d'auteur 2008 et 2010, étiquetées.

322. von Thun, « Joy: Forth's Functional Cousin », EuroForth 2001, étiqueté, aucun DOI ni ISBN d'actes repéré.

323. WebAssembly Core Specification 2.0, W3C.

324. WebAssembly Core Specification, W3C Recommendation 2019, version 1.0, REC-wasm-core-1-20191205.

325. WebAssembly Threads Proposal, spécification communautaire étiquetée, phase 4.

326. Whitney, « K », Vector 10(1), 1993, ISSN 0955-1433, aucun DOI, étiqueté.

327. Winterbottom, « Alef Language Reference Manual », Plan 9 Programmer's Manual, vol. 2, 2e édition, AT&T Bell Labs, 1995.

328. Wirth et Gutknecht, Project Oberon, The Design of an Operating System and Compiler, Addison-Wesley, 1992, ISBN 0-201-54428-8.

329. Wirth, « The Programming Language Oberon », Software, Practice and Experience 18(7), 1988, DOI 10.1002/spe.4380180707.

330. Xu, Bracevac, Pham et Odersky, « What's in the Box », 2025, DOI 10.1145/3763112, capture checking Scala 3, mécanisme expérimental.

331. Zhao, Subotić et Scholz, 2020, DOI 10.1145/3379446, titre non précisé dans la citation de codage.

332. Zig Language Reference 0.11.0, spécification d'auteur étiquetée.

333. Zig Language Reference, spécification d'auteur étiquetée, version non épinglée dans la citation de codage.

# Limites

- États des références de langages : 35 établies, 31 partielles, 6 faibles, 2 à établir. Niveaux de preuve : 14 normes, 36 articles ou livres de référence, 13 manuels officiels versionnés, 9 spécifications communautaires ou d’auteur étiquetées, 2 à établir.

- 26 sources de codage sont citées sous forme courte, auteur, année et DOI ou ISBN, sans titre dans la citation de codage ; le titre n’a pas été complété.

- 17 sources de codage portent une version non épinglée, une édition non épinglée ou une absence de versionnage ; elles restent distinctes des versions épinglées du même manuel, faute de pouvoir les y rattacher sans hypothèse.

- Une variante divergente du DOI de l’article Factor figurait dans une citation de codage ; elle a été fusionnée sous la forme attestée par les autres citations et par le référencement des langages, sans conserver la variante.

- Les mentions de texte payant non consulté, de complément et de périmètre d’usage ont été retirées des entrées bibliographiques ; les étiquettes de source faible, non vérifiée ou non contrôlée ont été conservées quand elles qualifient la référence elle-même.

- Aucun identifiant n’a été ajouté : chaque DOI, ISBN, ISSN et numéro de norme ci-dessus figure dans les sources de départ.

## Références de généalogie, méthodes formelles, spécification et assertions

Comptes : section 1, généalogie et méthodes formelles, 125 références dédupliquées, dont 37 sans identifiant établi et 3 sources internes du projet. Section 2, spécification et assertions, 80 références dédupliquées, dont 77 sans identifiant établi et 6 sources internes du projet. Identifiant signifie ici DOI, ISBN, ISSN, numéro de norme ou de rapport, ou version épinglée d'un manuel ou d'une spécification. Une adresse URL seule ne compte pas comme identifiant. Aucun identifiant n'a été inventé : quand les sources ne donnent ni auteur complet, ni titre complet, ni année, ni identifiant, la lacune est écrite dans l'entrée.

Périmètre : une référence est un ouvrage, un article, une norme, un manuel, un rapport, une page ou une clé de citation identifiable par au moins un auteur, un titre, une année, un identifiant ou une clé. Les simples mentions de langages, de calculs, d'outils et de mécanismes, sans ouvrage cité, ne sont pas des références et ne figurent pas dans les listes. Les noms de branche, les noms de documents internes et les clés de citation sont signalés comme tels quand ils sont nécessaires à la traçabilité. Aucun chemin de fichier interne et aucun code interne d'énoncé ne sont exposés.

# 1. Généalogie et méthodes formelles

Sources de la section : précédents de généalogie en trois familles, arbres et catalogues, phylogénie et matrices de traits, HOPL et spécifications, méthodes formelles de généalogie, généalogie déclarée, constituants et discriminants, annexe pilote de généalogie. Les vérifications d'état des précédents datent du 27 décembre 2026 selon les sources.

334. Sammet, Jean E., rosters annuels des langages en usage, à partir de 1967, titre et identifiant non établis dans les sources.

335. Sammet, Jean E., Programming Languages: History and Fundamentals, Prentice-Hall, 1969, ISBN 978-0-13-729988-1.

336. Sammet, Jean E., Programming Languages: History and Future, Communications of the ACM, volume 15, numéro 7, pages 601 à 610, juillet 1972, DOI 10.1145/361454.361485, https://cacm.acm.org/research/programming-languages/ .

337. History of Programming Languages Conference, HOPL I, 1978, actes publiés en livre, DOI 10.1145/800025.

338. History of Programming Languages Conference, HOPL II, 1993, volume ACM et ACM SIGPLAN Notices volume 28 numéro 3, aucun DOI établi dans les sources.

339. History of Programming Languages Conference, HOPL III, 2007, actes, DOI 10.1145/1238844.

340. History of Programming Languages Conference, HOPL IV, tenue en ligne en juin 2021, numéro spécial des Proceedings of the ACM on Programming Languages, volume 4, numéro HOPL, juin 2020, https://hopl4.sigplan.org/ , aucun DOI établi dans les sources.

341. Bergin, Thomas J., A History of the History of Programming Languages, Communications of the ACM, volume 50, numéro 5, pages 69 à 74, 2007, DOI 10.1145/1230819.1230841.

342. Rombouts, Tom, puis Kinnersley, Bill, The Language List, commencée le 7 mars 1991, version 2.4 du 23 janvier 1995, maintenue jusqu'à environ 2006, https://bcpl-lang.org/lang-list.txt .

343. Pigott, Diarmuid J., Axtens, Bruce M., et Poulson, Steve, Online Historical Encyclopaedia of Programming Languages, HOPL.info, 1995 à 2020, https://hopl.info/home.prx et https://HoPL.info/taxandgenie.html .

344. Lévénez, Éric, Computer Languages History, diagramme chronologique de 50 langages, depuis 1999, en pause depuis 2022, https://levenez.com/lang/ , ancienne adresse http://www.levenez.com/lang/history.html .

345. O'Reilly Media, History of Programming Languages, poster, 2004, part 30417, d'après un diagramme d'Éric Lévénez, copie citée https://courses.cs.washington.edu/courses/cse341/25wi/PLhistory.pdf .

346. Wikipedia, Timeline of programming languages, listes de langages par type et modèle Infobox programming language, dispositifs actifs en 2026, date de création non établie dans les sources.

347. Wikidata, propriété influenced by, P737, et page WikiProject Informatics, Languages, https://www.wikidata.org/wiki/Wikidata:WikiProject_Informatics/Languages .

348. Computer History Museum, Timeline of Computer History, vue Software and Languages, https://www.computerhistory.org/timeline/software-languages/ , date de mise à jour non établie dans les sources.

349. Computer History Museum, A Programming Language for Everyone, mur d'exposition permanente, environ 150 langages, date et identifiant non établis dans les sources.

350. Yunits, Breck, PLDB, Programming Language Database, commencée en 2017 sous le nom CodeLani, renommée en 2022, https://github.com/breck7/pldb , https://pldb.io/pages/about.html et https://www.pldb.info/pages/about .

351. Acher, Mathieu, prototype d'encyclopédie des langages ancrée dans Software Heritage, présentation en plénière CodeCommons à Inria Paris le 28 septembre 2026, titre de la présentation non établi dans les sources, https://www.softwareheritage.org/wp-content/uploads/2026/10/Language-Detection_M.-Acher.pdf?ver=1794325172 .

352. Hudak, Paul, Hughes, John, Peyton Jones, Simon, et Wadler, Philip, A history of Haskell: being lazy with class, HOPL-III, 2007, DOI 10.1145/1238844.1238856.

353. MacQueen, David, Harper, Robert, et Reppy, John, The history of Standard ML, Proceedings of the ACM on Programming Languages, volume 4, numéro HOPL, article 86, 2020, DOI 10.1145/3386336.

354. Milner, Robin, Tofte, Mads, Harper, Robert, et MacQueen, David, The Definition of Standard ML (Revised), MIT Press, 1997, DOI 10.7551/mitpress/2319.001.0001.

355. Milner, Robin, et Tofte, Mads, Commentary, volume distinct accompagnant The Definition of Standard ML, année et identifiant non établis dans les sources.

356. Armstrong, Joe, A history of Erlang, HOPL-III, 2007, DOI 10.1145/1238844.1238850, ISBN 978-1-59593-766-7 pour les actes.

357. Kay, Alan C., The early history of Smalltalk, ACM SIGPLAN Notices, volume 28, numéro 3, pages 69 à 95, 1993, DOI 10.1145/155360.155364.

358. Ingalls, Daniel, The evolution of Smalltalk: from Smalltalk-72 through Squeak, Proceedings of the ACM on Programming Languages, volume 4, numéro HOPL, article 85, 2020, DOI 10.1145/3386335.

359. Hickey, Rich, A history of Clojure, Proceedings of the ACM on Programming Languages, volume 4, numéro HOPL, article 71, 2020, DOI 10.1145/3386321.

360. Steele, Guy L. Jr., et Gabriel, Richard P., The evolution of Lisp, ACM SIGPLAN Notices, volume 28, numéro 3, pages 231 à 270, 1993, DOI 10.1145/155360.155373.

361. Stroustrup, Bjarne, A history of C++: 1979-1991, HOPL-II, 1993, https://www.stroustrup.com/hopl2.pdf , aucun DOI établi dans les sources.

362. Stroustrup, Bjarne, The Design and Evolution of C++, Addison-Wesley, 1994, ISBN non établi dans les sources.

363. Norme ISO du langage C++, édition et numéro non établis dans les sources, citée pour son silence sur la filiation.

364. Marlow, Simon, éditeur, Haskell 2010 Language Report, 2010, préface https://www.haskell.org/onlinereport/haskell2010/haskellli2.html .

365. Shinn, Alex, Cowan, John, et Gleckler, Arthur A., éditeurs, Revised7 Report on the Algorithmic Language Scheme, petite édition ratifiée en 2013, aucun DOI ni URL dans les sources.

366. Ada Reference Manual, édition Ada 2022, ISO/IEC 8652:2023, Information technology, Programming languages, Ada, quatrième édition.

367. Annotated Ada Reference Manual, http://www.ada-auth.org/standards/22aarm/html/AA-0-2.html .

368. Documents Rationale du langage Ada, par édition, Ada 95, Ada 2005, Ada 2012 et Ada 2022, identifiants non établis dans les sources.

369. A History of OCaml, page du projet OCaml, https://ocaml.org/history , date non établie dans les sources.

370. Modèle de RFC du langage Rust, https://github.com/rust-lang/rfcs/blob/master/0000-template.md , sections Drawbacks, Rationale and alternatives et Prior art.

371. Rust Reference, référence décrivant l'état accepté du langage Rust, adresse, date et version non établies dans les sources.

372. Standard ANSI du langage Common Lisp, 1994, numéro de norme non établi dans les sources.

373. Valverde, Sergi, et Solé, Ricard V., Punctuated equilibrium in the large-scale evolution of programming languages, Journal of the Royal Society Interface, 2015, DOI 10.1098/rsif.2015.0249, texte intégral https://pmc.ncbi.nlm.nih.gov/articles/PMC4590513/ .

374. Greenhill, Simon J., Currie, Thomas E., et Gray, Russell D., Does horizontal transmission invalidate cultural phylogenies, Proceedings of the Royal Society B, 2009, DOI 10.1098/rspb.2008.1944.

375. Jones, Derek M., Programming language similarity based on their traits, The Shape of Code, 24 avril 2022, https://shape-of-code.com/2022/04/24/programming-language-similarity-based-on-their-traits/ .

376. Shrager, Jeff, Reconstructing Program Genealogies from Abstract Program Descriptions, The ELIZA Case Study, 8 décembre 2025, https://github.com/jeffshrager/elizagen.org/raw/800090e18dc6fe2f59b175d1c79aaa7de978b43d/genealogy%2Fpaper%2FELIZAGen.pdf .

377. Van Roy, Peter, Classification of the principal programming paradigms, page de l'auteur et chapitre Programming Paradigms for Dummies, 2009, https://webperso.info.ucl.ac.be/~pvr/paradigms.html .

378. De Koster, Joeri, Van Cutsem, Tom, et De Meuter, Wolfgang, 43 Years of Actors, A Taxonomy of Actor Models and Their Key Properties, AGERE 2016, DOI 10.1145/3001886.3001890.

379. De Boer, Frank, et collaborateurs, A Survey of Active Object Languages, ACM Computing Surveys, 2017, DOI 10.1145/3122848, manuscrit https://hal.science/hal-01627936/file/2015-active-objects-survey.pdf .

380. Ancona, Davide, et collaborateurs, Behavioral Types in Programming Languages, Foundations and Trends in Programming Languages, 2016, DOI 10.1561/2500000031.

381. Hüttel, Hans, et collaborateurs, Foundations of Session Types and Behavioural Contracts, ACM Computing Surveys, 2016, DOI 10.1145/2873052.

382. Fowler, Simon, mainteneur, From Data Types to Session Types, liste des implémentations de types de session dite liste ABCD, mise à jour du 5 décembre 2017, https://groups.inf.ed.ac.uk/abcd/session-implementations.html .

383. Clarke, Dave, Östlund, Johan, Sergey, Ilya, et Wrigstad, Tobias, Ownership Types, A Survey, 2013, DOI 10.1007/978-3-642-36946-9_3.

384. Walker, David, Substructural Type Systems, dans Pierce, Benjamin C., éditeur, Advanced Topics in Types and Programming Languages, MIT Press, 2005, ISBN 0-262-16228-8.

385. Pretnar, Matija, An Introduction to Algebraic Effects and Handlers, Electronic Notes in Theoretical Computer Science, 2015, DOI 10.1016/j.entcs.2015.12.003.

386. Yallop, Jeremy, mainteneur, Effects bibliography, bibliographie collaborative des effets computationnels, https://github.com/yallop/effects-bibliography , date non établie dans les sources.

387. Cardelli, Luca, et Wegner, Peter, On Understanding Types, Data Abstraction, and Polymorphism, ACM Computing Surveys, 1985, DOI 10.1145/6041.6042.

388. Moiseenko, Evgenii, Podkopaev, Anton, et Koznov, Dmitrii, A Survey of Programming Language Memory Models, Programming and Computer Software, 2021, DOI 10.1134/S0361768821060050.

389. Relaxed Memory Model Zoo, catalogue vivant des modèles mémoire relâchés, https://rmm-zoo.kissig.org/ , auteur et date non établis dans les sources.

390. Wille, R., Restructuring lattice theory, an approach based on hierarchies of concepts, dans Ordered Sets, Springer, 1982, DOI 10.1007/978-94-009-7798-3_15.

391. Ganter, B., et Wille, R., Formal Concept Analysis, Mathematical Foundations, Springer, 1999, DOI 10.1007/978-3-642-59830-2.

392. Kang, K. C., et collaborateurs, Feature-Oriented Domain Analysis Feasibility Study, rapport CMU/SEI-90-TR-21, Software Engineering Institute, 1990.

393. Czarnecki, K., et Eisenecker, U. W., Generative Programming, Methods, Tools, and Applications, Addison-Wesley, 2000, ISBN 9780201309775.

394. Hennig, W., Phylogenetic Systematics, University of Illinois Press, 1966, ISBN 978-0-252-06814-0 pour la réédition.

395. Bandelt, H.-J., et Dress, A. W. M., Split decomposition, a new and useful approach to phylogenetic analysis of distance data, Molecular Phylogenetics and Evolution, 1992, DOI 10.1016/1055-7903(92)90021-8.

396. Bryant, D., et Moulton, V., Neighbor-net, an agglomerative method for the construction of phylogenetic networks, Molecular Biology and Evolution, 2004, DOI 10.1093/molbev/msh018.

397. Ragin, C. C., The Comparative Method, Moving Beyond Qualitative and Quantitative Strategies, University of California Press, 1987, ISBN 9780520066182.

398. Zwicky, F., Discovery, Invention, Research through the Morphological Approach, Macmillan, 1969, ISBN 978-1114243064 selon notice bibliographique citée dans les sources.

399. Steward, D. V., The design structure system, a method for managing the design of complex systems, IEEE Transactions on Engineering Management, 1981, DOI 10.1109/TEM.1981.6448589.

400. ISO/IEC/IEEE 29148:2018, Systems and software engineering, Life cycle processes, Requirements engineering, norme.

401. Lebo, T., et collaborateurs, PROV-O, The PROV Ontology, recommandation W3C du 30 avril 2013, adresse non établie dans les sources.

402. Stevens, S. S., On the theory of scales of measurement, Science, 1946, DOI 10.1126/science.103.2684.677.

403. Cohen, J., A coefficient of agreement for nominal scales, Educational and Psychological Measurement, 1960, DOI 10.1177/001316446002000104.

404. Cohen, J., Weighted kappa, Psychological Bulletin, 1968, DOI 10.1037/h0026256.

405. Kitchenham, B., et Charters, S., Guidelines for performing Systematic Literature Reviews in Software Engineering, rapport EBSE-2007-01, 2007.

406. Christiansen, brian d foy, Wall, et Orwant, Programming Perl, quatrième édition, O'Reilly, 2012, ISBN 978-0-596-00492-7, ouvrage couvrant Perl 5.14, aucune norme.

407. Balbaert, ouvrage de 2018 sur Red cité par ISBN dans les sources, titre non établi dans les sources, ISBN 9781789130706.

408. Spécification Red/System, spécification d'auteur étiquetée comme exception dans les sources, date et identifiant non établis dans les sources.

409. IEEE Std 1003.1-2024, norme POSIX, citée pour ed et sed.

410. Chamberlain, Callahan, et Zima, Parallel Programmability and the Chapel Language, International Journal of High Performance Computing Applications, volume 21, numéro 3, 2007, DOI 10.1177/1094342007078442.

411. ISO/IEC 25436:2006, Eiffel, Analysis, Design and Programming Language, norme internationale, contenu identique à ECMA-367 deuxième édition.

412. Nienaltowski, Arslan, et Meyer, Concurrent Object-Oriented Programming, SCOOP, IEE Proceedings, Software, volume 150, numéro 5, 2003, DOI 10.1049/ip-sen:20030992.

413. Rios, Learning Zig, Packt, 2025, ISBN 9781835085127, ouvrage daté et dépendant de la version stable alors courante.

414. Jung, Jourdan, Krebbers, et Dreyer, RustBelt, Proceedings of the ACM on Programming Languages, volume 2, POPL, article 66, 2018, DOI 10.1145/3158154.

415. Dang, Jourdan, Kaiser, et Dreyer, RustBelt Meets Relaxed Memory, Proceedings of the ACM on Programming Languages, volume 4, POPL, article 34, 2020, DOI 10.1145/3371102.

416. Towards Practical Verified Kernels in Rust, KISV 2023, DOI 10.1145/3625275.3625401, auteurs non établis dans les sources, entrée portée sous le nom Atmosphere.

417. Clebsch, Franco, Drossopoulou, Yang, Wrigstad, et Vitek, Orca, GC and Type System Co-Design for Actor Languages, Proceedings of the ACM on Programming Languages, volume 1, OOPSLA, article 72, 2017, DOI 10.1145/3133896.

418. Clebsch, Drossopoulou, Blessing, et McNeil, Deny Capabilities for Safe, Fast Actors, AGERE 2015, DOI 10.1145/2824815.2824816, ISBN 9781450339018.

419. Sivaramakrishnan, et collaborateurs, Retrofitting Parallelism onto OCaml, Proceedings of the ACM on Programming Languages, volume 4, ICFP, article 113, 2020, DOI 10.1145/3408995.

420. Dolan, Sivaramakrishnan, et Madhavapeddy, Bounding Data Races in Space and Time, PLDI 2018, DOI 10.1145/3192366.3192421.

421. Sivaramakrishnan, Harris, Marlow, et Peyton Jones, Composable Scheduler Activations for Haskell, Journal of Functional Programming, volume 26, e9, 2016, DOI 10.1017/S0956796816000071.

422. Harris, Marlow, Peyton Jones, et Herlihy, Composable Memory Transactions, Communications of the ACM, volume 51, numéro 8, 2008, DOI 10.1145/1378704.1378725.

423. Bagrel, et Spiwack, Destination Calculus, A Linear Lambda-Calculus for Purely Functional Memory Writes, Proceedings of the ACM on Programming Languages, volume 9, OOPSLA1, article 89, 2025, DOI 10.1145/3720423.

424. Orchard, Liepelt, et Eades, Quantitative Program Reasoning with Graded Modal Types, Proceedings of the ACM on Programming Languages, volume 3, ICFP, article 110, 2019, DOI 10.1145/3341714.

425. Wirth, The Programming Language Oberon, Software, Practice and Experience, volume 18, numéro 7, 1988, DOI 10.1002/spe.4380180707.

426. Wirth, et Gutknecht, Project Oberon, The Design of an Operating System and Compiler, Addison-Wesley, 1992, ISBN 0-201-54428-8.

427. Caseau, Josset, et Laburthe, article de 2002 cité pour CLAIRE, titre non établi dans les sources, DOI 10.1017/S1471068401001363.

428. Van Roy, et Haridi, ouvrage de 2004 cité pour Oz, titre non établi dans les sources, ISBN 0-262-22069-5.

429. Morgan, et Henrion, ouvrage de 1990, chapitre 10, cité pour Analytica, titre non établi dans les sources, ISBN 9780521365420.

430. GCC Internals, chapitre RTL Representation, manuel versionné, documentation GCC 11.2.0 vérifiée dans les sources.

431. ISO/IEC 39075:2024, GQL, norme citée par procuration pour Cypher.

432. openCypher, version 9, spécification communautaire citée pour Cypher.

433. ECL Language Reference, HPCC Systems, version 9.4.4-1, manuel officiel versionné.

434. Livre blanc PDM&FC, 2000, cité pour Tea de Jorge Nunes, source faible non vérifiée en primaire selon les sources, aucun standard ni article.

435. Saraswat, Kahn, et Levy, article de 1990 cité pour Janus, titre non établi dans les sources, ISBN des actes 0-262-54058-4.

436. Kahn, et Saraswat, article de 1990 cité pour Janus, titre non établi dans les sources, DOI 10.1145/97945.97955.

437. ISO 8485:1989, norme du langage APL, confirmée en 2024 au stade 90.93 selon les sources.

438. ISO/IEC 13751:2001, norme citée pour APL, confirmée en 2024 au stade 90.93 selon les sources, titre non établi dans les sources.

439. Iverson, A Programming Language, Wiley, 1962, ISBN 0-471-43014-5.

440. Iverson, Notation as a tool of thought, année non établie dans les sources, DOI 10.1145/358896.358899.

441. Brown, et Crowder, article de 1991 cité pour APL2, titre non établi dans les sources, DOI 10.1147/sj.304.0433.

442. Brown, Pakin, et Polivka, APL2 at a Glance, 1988, ISBN 0-13-038670-7.

443. Manuel IBM SX26-3851-02, cité pour APL2, aucune norme propre.

444. Hoekstra, article de 2022 sur les combinateurs, cité pour BQN comme article tiers, titre non établi dans les sources, DOI 10.1145/3520306.3534504.

445. Lochbaum, spécification d'auteur du langage BQN, non versionnée, étiquetée dans les sources, aucun article définissant le langage.

446. README d'auteur du dépôt FIXAPL, commit 9546e7b4a2d74e3adcffb77969597ad3919dd799, source étiquetée et exclue pour porter une revendication selon les sources, aucune norme ni article repérés.

447. Documentation d'auteur du langage Uiua, version 0.18.0 du 5 février 2026, langage déclaré non stable, aucune norme ni article repérés.

448. Mårtenson, billet d'auteur du 5 juin 2020 cité pour Kap, titre non établi dans les sources, page de référence non contrôlée, accès refusé lors de la vérification selon les sources, aucune norme ni article repérés.

449. Hui, Iverson, McDonnell, et Whitney, article de 1990 cité pour J, titre non établi dans les sources, DOI 10.1145/97808.97845.

450. Hui, et Kromberg, article de 2020 cité pour J et pour la filiation de K, titre non établi dans les sources, DOI 10.1145/3386319.

451. Whitney, K, Vector, volume 10, numéro 1, 1993, ISSN 0955-1433, aucun DOI, évaluation par les pairs non établie selon les sources.

452. Dahl, et Nygaard, SIMULA, an ALGOL-based simulation language, Communications of the ACM, volume 9, numéro 9, pages 671 à 678, 1966, DOI 10.1145/365813.365819.

453. Dahl, Myhrhaug, et Nygaard, SIMULA 67 Common Base Language, Norwegian Computing Center, 1968, rapport de définition, identifiant non établi dans les sources.

454. Nygaard, et Dahl, article de 1978 cité pour Simula, titre non établi dans les sources, DOI 10.1145/960118.808391.

455. Spécification WebAssembly, version épinglée citée dans la comparaison déclarée RTL de GCC contre WAT, version et identifiant non établis dans les sources.

## Sources internes du projet, section 1

456. Annexe de généalogie de K7PL, version pilote restructurée, document du projet daté du 27 décembre 2026, source du registre des entités, du registre des relations, des constituants et des sources du prototype mémoire.

457. Déclaration d'auteur de Cyprien, 27 décembre 2026, liste déclarée de 65 noms et grandes filiations historiques, source de la généalogie déclarée.

458. Spécification K7PL et traces hors spécification du dépôt du projet, lues en lecture seule à la tête 915c6d6c, nom de branche signalé pour la traçabilité : origin/research/calculi-foundations-demonstrations.

# 2. Spécification et assertions

Sources de la section : langages invoqués par la spécification en trois volets, chapitres 1 à 3, chapitres 4 à 7, annexes et références, registre des assertions projetées, supplément hors spécification, ancrages de spécification. La bibliographie réelle de la spécification vit hors du périmètre lu selon les sources : les entrées par clé de citation donnent donc l'auteur et le titre tels qu'encodés dans la clé et décrits en prose, sans titre complet ni identifiant, et cette limite est écrite dans chaque entrée.

459. Clé de citation signalée pour la traçabilité : agdadevelopersAgdaSizedTypes2026. Agda, types dimensionnés, auteur collectif encodé dans la clé, 2026, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

460. Clé de citation signalée pour la traçabilité : appelCritiqueStandardML1993. Appel, critique de Standard ML, 1993, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

461. Clé de citation signalée pour la traçabilité : appelShrinkingLambdaExpressions1997. Appel, réduction des expressions lambda, 1997, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

462. Clé de citation signalée pour la traçabilité : bachpoulsenHeftyAlgebrasModular2023. Bach Poulsen, algèbres Hefty modulaires, 2023, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

463. Clé de citation signalée pour la traçabilité : bancilhonRamakrishnan1986. Bancilhon et Ramakrishnan, 1986, titre non encodé dans la clé, évaluation semi-naïve de Datalog selon les sources, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

464. Clé de citation signalée pour la traçabilité : beckerCompilerErrorMessages2019. Becker, messages d'erreur de compilateur, 2019, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

465. Clé de citation signalée pour la traçabilité : berryChemicalAbstractMachine1992. Berry, machine chimique abstraite, 1992, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

466. Clé de citation signalée pour la traçabilité : borgstromSortedSemanticFramework2016. Borgström, cadre sémantique trié des calculs psi, 2016, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

467. Clé de citation signalée pour la traçabilité : brandonBetterDefunctionalizationLambda2023. Brandon, défonctionnalisation et lambda, 2023, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

468. Clé de citation signalée pour la traçabilité : cairesLinearSessionAbstract2026. Caires, machine à sessions linéaires, 2026, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

469. Clé de citation signalée pour la traçabilité : coblenzCanAdvancedType2020. Coblenz, types avancés, étude Obsidian et Solidity selon les sources, 2020, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

470. Clé de citation signalée pour la traçabilité : deamorimReallyNaturalLinear2014. De Amorim, linéarité, système DFuzz selon les sources, 2014, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

471. Clé de citation signalée pour la traçabilité : dennyDesigningProgrammingError2021. Denny, conception des messages d'erreur de programmation, 2021, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

472. Clé de citation signalée pour la traçabilité : dennyErrorMessageReadability2020. Denny, lisibilité des messages d'erreur, 2020, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

473. Clé de citation signalée pour la traçabilité : falkoffEvolutionAPL1978. Falkoff, évolution d'APL, 1978, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

474. Clé de citation signalée pour la traçabilité : fitzgibbonsRichWasmBringingSafe2024. Fitzgibbons, RichWasm, 2024, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

475. Clé de citation signalée pour la traçabilité : fixTradingCommunitySBE2020. FIX Trading Community, SBE, encodage binaire à schéma, 2020, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

476. Clé de citation signalée pour la traçabilité : fournetReflexiveCHAMJoincalculus1996. Fournet, CHAM réflexive et calcul de jonction, 1996, Gonthier nommé en prose dans les sources, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

477. Clé de citation signalée pour la traçabilité : hasegawaGirardTranslationLogical2000. Hasegawa, traduction de Girard et logique, 2000, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

478. Clé de citation signalée pour la traçabilité : hickeyHistoryClojure2020. Hickey, histoire de Clojure, 2020, même référence que la section 1, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

479. Clé de citation signalée pour la traçabilité : hudakHistoryHaskellBeing2007. Hudak, histoire de Haskell, 2007, même référence que la section 1, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

480. Clé de citation signalée pour la traçabilité : huiAPL19782020. Hui, APL 1978, 2020, titre complet non encodé dans la clé, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

481. Clé de citation signalée pour la traçabilité : jiaDerivativebasedParserGenerator2021. Jia, générateur d'analyseurs par dérivées, 2021, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

482. Clé de citation signalée pour la traçabilité : kellisonBeanLanguageBackward2025. Kellison, langage Bean et erreur inverse, 2025, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

483. Clé de citation signalée pour la traçabilité : knothLiquidResourceTypes2020. Knoth, Liquid Resource Types, 2020, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

484. Clé de citation signalée pour la traçabilité : leissaMimIRExtensibleTypeSafe2025. Leissa, MimIR, représentation intermédiaire extensible, 2025, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

485. Clé de citation signalée pour la traçabilité : lopesDejaVuMapCode2017. Lopes, Déjà Vu et carte du code, 2017, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

486. Clé de citation signalée pour la traçabilité : lorenzenOxidizingOCamlModal2024. Lorenzen, modes pour OCaml, 2024, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

487. Clé de citation signalée pour la traçabilité : macqueenHistoryStandardML2020. MacQueen, histoire de Standard ML, 2020, même référence que la section 1, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

488. Clé de citation signalée pour la traçabilité : moonGradedModalDependent2021. Moon, Eades III et Orchard nommés en prose dans les sources, théorie graduée modale dépendante, 2021, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

489. Clé de citation signalée pour la traçabilité : oconnorCogentUniquenessTypes2021. O'Connor, Cogent et types d'unicité, 2021, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

490. Clé de citation signalée pour la traçabilité : orchardQuantitativeProgramReasoning2019. Orchard, raisonnement quantitatif sur les programmes, Granule selon les sources, 2019, même référence que la section 1, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

491. Clé de citation signalée pour la traçabilité : phipps-costinContinuingWebAssemblyEffect2023. Phipps-Costin, effets pour WebAssembly, 2023, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

492. Clé de citation signalée pour la traçabilité : rasmussenSkillsRulesKnowledge1983. Rasmussen, habiletés, règles et connaissances, 1983, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

493. Clé de citation signalée pour la traçabilité : reinkingPerceusGarbageFree2021. Reinking, Perceus, comptage de références sans ramasse-miettes, 2021, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

494. Clé de citation signalée pour la traçabilité : reynoldsGEDANKENSimpleTypeless1970. Reynolds, GEDANKEN, langage simple sans types déclarés, 1970, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

495. Clé de citation signalée pour la traçabilité : sarkarEDUCATIONALPEARLNanopass2005. Sarkar, cadre nanopass, 2005, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

496. Clé de citation signalée pour la traçabilité : stefikEmpiricalInvestigationProgramming2013. Stefik, investigation empirique de la programmation, 2013, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

497. Clé de citation signalée pour la traçabilité : stroustrupThrivingCrowdedChanging2020. Stroustrup, 2020, titre partiellement encodé dans la clé, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

498. Clé de citation signalée pour la traçabilité : symeEarlyHistory2020. Syme, histoire ancienne, F# selon les sources, 2020, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

499. Clé de citation signalée pour la traçabilité : torczonEffectsCoeffectsCallbypushvalue2024. Torczon, effets, coeffets et appel par poussée de valeur, 2024, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

500. Clé de citation signalée pour la traçabilité : wangCompCertELFVerifiedSeparate2020. Wang, CompCert, ELF et compilation séparée vérifiée, 2020, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

501. Clé de citation signalée pour la traçabilité : wattWasmRefisabelleVerifiedMonadic2023. Watt, WasmRef-Isabelle, interpréteur de référence vérifié, 2023, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

502. Clé de citation signalée pour la traçabilité : zhaoEvaluatingDatalogSemirings2024. Zhao, évaluation de Datalog sur semi-anneaux, 2024, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

503. Clé de citation signalée pour la traçabilité : bourMerlinLanguageServer. Bour, serveur de langage Merlin, année non encodée dans la clé, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

504. Clé de citation signalée pour la traçabilité : CAPNPROTO-SPEC. Spécification Cap'n Proto, auteur et année non encodés dans la clé, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

505. Clé de citation signalée pour la traçabilité : CASTELLAN-PI. Castellan, pi-calcul, année non encodée dans la clé, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

506. Clé de citation signalée pour la traçabilité : chassaingDecider. Chassaing, decider, patron de séparation décision et livraison, année non encodée dans la clé, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

507. Clé de citation signalée pour la traçabilité : clingerHygienicMacroTechnology. Clinger, technologie des macros hygiéniques, année non encodée dans la clé, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

508. Clé de citation signalée pour la traçabilité : EFFCOST. EFFCOST, système d'analyse de coût, auteur et année non encodés dans la clé, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

509. Clé de citation signalée pour la traçabilité : fordPackratParsingSimple. Ford, analyse packrat, année non encodée dans la clé, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

510. Clé de citation signalée pour la traçabilité : fordParsingExpressionGrammars. Ford, grammaires d'expressions d'analyse, année non encodée dans la clé, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

511. Clé de citation signalée pour la traçabilité : fstarUnderstandingZ3. F et Z3, discipline de solveur, auteur et année non encodés dans la clé, tutoriel F également cité dans les sources, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

512. Clé de citation signalée pour la traçabilité : gerbilSchemeReference. Référence du langage Gerbil Scheme, auteur et année non encodés dans la clé, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

513. Clé de citation signalée pour la traçabilité : groupWebAssemblyCodeMetadata. WebAssembly, métadonnées de code, auteur collectif et année non encodés dans la clé, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

514. Clé de citation signalée pour la traçabilité : groupWebAssemblySpecAddendum. WebAssembly, addendum de spécification, auteur collectif et année non encodés dans la clé, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

515. Clé de citation signalée pour la traçabilité : groupWebAssemblySpecification. Spécification WebAssembly, auteur collectif et année non encodés dans la clé, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

516. Clé de citation signalée pour la traçabilité : kylhekuTxrReferenceManual. Kylheku, manuel de référence TXR, année non encodée dans la clé, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

517. Clé de citation signalée pour la traçabilité : lispFlavoredErlang. Lisp Flavored Erlang, documentation LFE, auteur et année non encodés dans la clé, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

518. Clé de citation signalée pour la traçabilité : lochbaumBQNChoose. Lochbaum, Choose de BQN, année non encodée dans la clé, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

519. Clé de citation signalée pour la traçabilité : lockwoodFIXAPL. Lockwood, FIXAPL, année non encodée dans la clé, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

520. Clé de citation signalée pour la traçabilité : nowackiTrackingBorrowsRegular. Nowacki, suivi des emprunts et expressions régulières, année non encodée dans la clé, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

521. Clé de citation signalée pour la traçabilité : PCPR18AdjointLogic. Logique adjointe, clé PCPR18, auteur et année non établis dans les sources, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

522. Clé de citation signalée pour la traçabilité : SpecificationsApacheArrow. Spécifications Apache Arrow, auteur et année non encodés dans la clé, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

523. Clé de citation signalée pour la traçabilité : SPIRV. SPIR-V, spécification citée par clé, auteur et année non encodés dans la clé, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

524. Clé de citation signalée pour la traçabilité : VIRTIO. VirtIO, spécification citée par clé, auteur et année non encodés dans la clé, titre complet, auteurs complets et identifiant non établis dans les sources, titres réels non ouverts selon les sources.

525. Mokhov, Mitchell, et Peyton Jones, article de 2018 ajouté aux sources de la spécification, titre non établi dans les sources.

526. Leino, et Wüstholz, article de 2015 ajouté aux sources de la spécification, titre non établi dans les sources.

527. Gorla, critères de traduction entre calculs, auteur ajouté aux références de la spécification, année et titre non établis dans les sources.

528. ISO 690, norme citée hors spécification, année et titre non établis dans les sources.

529. SQL standard, édition et numéro de norme non établis dans les sources, cité comme premier littéral qualifié.

530. POSIX, interface système recensée dans la spécification, édition non établie dans les sources de ce volet.

531. Unicode, encodage et valeurs scalaires recensés dans la spécification, édition non établie dans les sources.

532. UTS \#18, rapport technique Unicode cité dans la spécification, année non établie dans les sources.

## Sources internes du projet, section 2

533. Dépôt du projet K7PL, spécification en sept chapitres, annexe A, conclusion, glossaires et listes d'acronymes, lue en lecture seule à la tête 915c6d6c, nom de branche signalé pour la traçabilité : origin/research/calculi-foundations-demonstrations, comparée à la tête cc2898ac de la branche principale, nom de branche signalé : main.

534. Documents internes de la spécification nommés dans les sources, README et CHANGELOG, noms de documents signalés pour la traçabilité, mentions bibliographiques indirectes pour TXR, Gerbil, LFE, BQN, FIXAPL, F\* et le decider.

535. Registre des assertions projetées de la spécification, document de recherche du projet, cadrage daté du 27 décembre 2026, 414 assertions extraites de la spécification à la tête 915c6d6c.

536. Inventaire antérieur des composantes de K7PL, document interne du projet, état lu sur la branche principale à la tête cc2898ac, nom de branche signalé : main.

537. Archive Zenodo du projet K7PL, DOI 10.5281/zenodo.23040451, auteur, titre et date de dépôt non établis dans les sources.

538. Ancrages de spécification pour l'inventaire des constituants, document de recherche du projet, 234 ancrages lus sur la spécification à la tête 915c6d6c.

# Limites

Première limite : les sources de la section 2 inventorient des mentions et des clés, elles n'ouvrent pas les titres réels des références citées par la spécification. Les 66 entrées par clé de citation de la section 2 restent donc à résoudre dans la bibliographie du projet avant insertion dans un document Word, et aucune ne doit être présentée comme référence complète en l'état.

Deuxième limite : plusieurs entrées de la section 1 sont citées dans les sources par auteur, année et DOI ou ISBN sans titre, notamment pour CLAIRE, Oz, Analytica, Janus, APL2, BQN, J et Simula. Le titre n'a pas été complété de mémoire.

Troisième limite : les entités du registre de généalogie dont la référence est dite à établir dans les sources ne produisent aucune entrée, faute d'ouvrage cité. Leur nombre et leur liste relèvent de l'annexe pilote, pas de la présente bibliographie.

Quatrième limite : les mentions d'auteurs sans ouvrage daté ni titré, par exemple Ritchey et Krippendorff dans le volet des méthodes formelles, et les éponymes de calculs et de mécanismes dans les volets de spécification, ne produisent pas d'entrée. Les clés de citation portant le mot Session dans la spécification sont comptées dans les sources sans être nommées, elles ne peuvent donc pas être listées ici.

Cinquième limite : quatre références figurent dans les deux sections parce qu'elles sont citées des deux côtés, histoire de Haskell de 2007, histoire de Clojure de 2020, histoire de Standard ML de 2020 et article de raisonnement quantitatif de 2019. La déduplication vaut dans chaque section, le recouvrement entre sections est signalé dans les entrées concernées de la section 2.
