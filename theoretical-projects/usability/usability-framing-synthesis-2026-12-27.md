<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Usability of the language, framing synthesis, 27 December 2026 (record)

This file keeps, as received, « K7PL, utilisabilité du langage, synthèse de cadrage », dated
27 December 2026, which the author shared on 31 December 2026. It synthesises four reports, which are not
in the archive; every « [fait documenté] » of the note points to them and cannot be traced from the note.

The text is kept in French, its original language, and is not edited. It is not normative and records no decision. It was prepared for the author by a third-party assistant, as the author reports; its author is not recorded here.

Read it with these warnings, which [the study](README.md#repository-facts-rechecked) details:

- It counts from an older clone: 6 `.k7` files (21 on `main`), 48 diagnostic codes (58) and an « annexe B »
  that no head has.
- The framing it reports as settled by the author (two cohorts in sequence, usability in the sense of
  ecological interface design) is not recorded in the repository.
- Its test material drawn from chapter 5 would test a text the author has decided to rewrite (Q-FRM-107 A
  in the wiki of #335), and its proposals on diagnostics do not engage the decided answer Q-ERR-002 D.
- « s-expressions graduées » is the note's term; the specification says « S-expressions universelles ».
- Its tag « [choix d'auteur] » marks the options it prepares, not choices the author made.

---

# K7PL, utilisabilité du langage, synthèse de cadrage

Synthèse Muse du 27 décembre 2026, à partir des quatre volets rentrés le même jour et vérifiés sur fichiers : objet testé et construits, 9 446 mots ; dires historiques BASIC, COBOL et Lisp, 7 326 mots ; protocoles empiriques des langages et outils, 11 897 mots ; surfaces K7PL confrontées aux artefacts, 4 676 mots ; total 33 345 mots.

Cadrage arrêté par Cyprien et non rouvert ici : deux cohortes séquencées, experts formels en pilote puis non spécialistes ; utilisabilité au sens de l'EID compatible avec formation et UCD ; objet testé distingué explicitement entre langage brut, langage plus LSP et langage plus compilateur. Répartition sans recouvrement : GPT sur PR #350 et #352, fusion #352 avant #350 ; Claude sur PR #335 et revues systématiques de thèse ; Muse sur ce chantier. Rien n'est appliqué au dépôt et aucun protocole n'est lancé avant arbitrage de Cyprien.

Étiquettes employées dans tout le document : [fait documenté] pour un énoncé retrouvé dans un volet avec son ancrage nommé, [inférence] pour une transposition ou une conséquence raisonnée, [choix d'auteur] pour une décision qui revient à Cyprien ou une construction originale nommée comme telle. Aucun seuil chiffré nouveau n'est proposé et aucune taille d'échantillon n'est présentée comme établie.

## Verdict

[inférence] K7PL entier n'est pas testable aujourd'hui comme objet d'utilisabilité, parce que la majeure partie de ce qui porterait la revendication, grades en syntaxe de programme, effets et gestionnaires exécutables, sessions, jonctions, arènes, diagnostics de typage, REPL et LSP, est spécifiée ou absente dans les artefacts confrontés au volet 4, et qu'une passation qui prétendrait mesurer cet ensemble mesurerait le matériel fabriqué pour l'occasion.

[inférence] Une évaluation utile et honnête existe dès maintenant sur un périmètre plus étroit et à levier réel : lecture préfixée, classes lexicales et sigils, délimiteurs de couches L3, L2 et L1, sept diagnostics de refus émis par le lecteur de la branche #350, parcours de documentation d'entrée et prédiction sur le sous-ensemble arithmétique exécutable, pendant que P3 fige ces surfaces en contrats et en fixtures.

[inférence] Pour les constructs spécifiés sans surface, la seule mesure défendable à ce stade porte sur la lecture experte de la notation de spécification et sur le modèle mental de la contrainte, ressource, protocole, atomicité, unicité, nommés comme tels et jamais présentés comme une mesure d'écriture en K7PL.

[fait documenté] Aucun dispositif éprouvé ne couvre la composition des disciplines de K7PL, grades, effets, sessions, couches, jonctions, arènes et s-expressions graduées interagissant dans une même expression, et aucun langage étudié dans le corpus du volet 3 ne compose cet ensemble.

[inférence] La revendication d'utilisabilité recevable prend donc la forme d'une phrase bornée nommant cohorte, configuration d'objet, formation, délai, aides et construit, par exemple lecture des délimiteurs en notation seule après formation déclarée chez les experts formels, et toute phrase sans ces compléments reproduit les glissements que les trois dires historiques ont objectivés.

[choix d'auteur] La séquence proposée en fin de document reste une proposition à portes, pilote experts, critères écrits avant passation, extension aux non spécialistes, et elle ne démarre pas sans les arbitrages listés en dernière section, le premier portant sur la cible, performance assistée, compréhension autonome, ou les deux mesurées séparément.

## Contradictions et tensions entre volets, signalées sans lissage

[fait documenté] Les taxonomies de configuration divergent entre volets : le volet 1 distingue sept configurations et pose formation et documentation comme facteurs transverses non cumulatifs, le volet 3 découpe C0 langage brut, C1 plus compilateur, C2 plus LSP et C3 plus formation appliquée à toute configuration précédente, le volet 2 sépare langage brut, plus LSP, plus compilateur et, si la question EID le demande, plus représentation écologique, et le volet 4 raisonne en brut, plus formation, plus lecteur et plus outil absent.

[inférence] Ces découpages ne forment pas une échelle unique et leur fusion silencieuse produirait une fausse progression où chaque couche ajoutée vaudrait mieux que la précédente, alors que chaque configuration mesure un construit différent et autorise une conclusion différente.

[choix d'auteur] La matrice de la section suivante tranche ce point en construction originale : configurations d'objet en lignes, formation et documentation traitées comme facteurs croisés et journalisés dans chaque ligne, jamais comme un étage supérieur.

[fait documenté] Le volet 1 propose une progression experts allant des sondes en notation seule vers formation, REPL, puis diagnostics et LSP, alors que le volet 4 établit qu'aucun REPL exécutable et aucun serveur LSP n'existent dans les artefacts, que le compilateur se réduit au lecteur qui refuse et au sous-ensemble qui évalue deux exemples arithmétiques, et que les critères de déclenchement du plan consolidé repoussent un serveur LSP autonome après gel de la syntaxe de surface.

[inférence] La progression du volet 1 est donc un horizon de conception et non un plan de passation exécutable, et tout mécanisme du volet 3 supposant hover, complétion ou exploration interactive reste conditionnel à la construction d'un artefact de test dont la mesure porterait d'abord sur l'artefact.

[fait documenté] Le volet 2 donne un exemple de proposition mesurable avec cinq séances d'une heure et un seuil de réussite chiffré, en précisant que le seuil reste un choix d'auteur à arbitrer avant collecte, et les volets 1 et 2 mentionnent des délais de rétention d'une semaine et d'un mois à titre d'exemples d'arbitrage.

[inférence] Ces chiffres sont des formes d'énoncé et non des valeurs établies, le volet 3 établissant qu'aucun espacement ni délai optimal du rappel verbal ne se transpose numériquement à un langage formel nouveau, et la présente synthèse ne les adopte donc ni comme seuils ni comme délais.

[fait documenté] Le volet 3 nomme grades en semi-anneau, effets et coeffets parmi les disciplines composées de K7PL, alors que l'inventaire de surfaces du volet 4 décrit un grade à quatre coordonnées, usage, monotonie, niveau et budget, sans surface de coeffet rencontrée par un participant.

[inférence] Le vocabulaire de composition du volet 3 dépasse l'inventaire d'artefacts du volet 4, et toute tâche portant sur un construct sans surface vérifiée relève de la lecture de spécification ou du modèle mental, pas de l'usage du langage.

[fait documenté] Le volet 1 rattache la confiance calibrée à la correspondance entre probabilités annoncées et fréquences observées chez Lichtenstein, Fischhoff et Phillips, 1982, alors que le volet 3 la rattache à la surconfiance de rang chez Kruger et Dunning, 1999, en signalant la sensibilité de cette métrique à la régression.

[inférence] Calibration item par item avant retour et surconfiance globale après tâche sont deux construits distincts, et les fusionner sous une seule étiquette de confiance rendrait le résultat ininterprétable entre cohortes.

[fait documenté] Le volet 2 propose des témoins de comparaison, Python pour l'accessibilité textuelle, Racket HtDP pour la famille Lisp pédagogique, Scratch pour le seuil d'entrée et micro-langages isomorphes à jetons arbitraires pour isoler mots, structure et formation, alors que le volet 1 déclare hors de son périmètre les comparaisons inter-langages contrôlées.

[inférence] Le choix d'un témoin change la revendication mesurée, accessibilité relative, enseignabilité relative ou effet propre d'un trait de notation, et ce choix relève d'un arbitrage explicite plutôt que d'un réglage de protocole.

[fait documenté] Le volet 1 recommande chez les experts une formation courte et dense centrée sur les écarts avec les constructs déjà maîtrisés, le volet 3 rappelle qu'un expert des types peut rester novice des arènes et des jonctions, et le volet 4 établit qu'aucun support de formation, aucune durée et aucun prérequis d'apprenant n'existent dans les artefacts.

[inférence] La formation experte est donc à construire comme variable expérimentale au même titre que la formation des non spécialistes, et son contenu par construct décide si le pilote mesure une interférence de schémas antérieurs ou une découverte de notion nouvelle.

## Ce que tester veut dire pour K7PL

[fait documenté] ISO 9241-11:2018 définit l'utilisabilité relativement à des utilisateurs, des buts et un contexte d'utilisation spécifiés, avec efficacité, efficience et satisfaction comme résultats, et ISO 9241-210:2019 encadre le processus de conception centrée humain sans prescrire de forme d'interface ni de seuil de réussite.

[fait documenté] Blackwell et Green, 2003, décrivent un système notationnel comme associant langage, environnement de développement et médium d'interaction, et Coblenz et collaborateurs, 2021, rapportent que coût d'itération, temps d'apprentissage et variance des performances ont imposé d'adapter formation, tâches et analyses dans le processus PLIERS.

[inférence] Un résultat obtenu avec REPL, compilateur, diagnostics, LSP, documentation et formation parle de ce système composite, et attribuer ce résultat à la notation seule est une erreur d'attribution, symétrique de l'erreur qui condamnerait une notation d'experts formés depuis une difficulté de première prise en main sans formation.

[fait documenté] Endrikat, Hanenberg, Robbes et Stefik, 2014, rapportent une interaction entre documentation explicite et typage statique sur l'utilisabilité d'API, le bénéfice du typage étant renforcé par la documentation dans leur dispositif.

[inférence] Les couches de l'objet interagissent au lieu de s'additionner, donc une comparaison menée sans documentation ne mesure pas le langage en usage réel et une comparaison menée avec documentation ne mesure pas la notation seule.

[fait documenté] Cronbach et Meehl, 1955, et Messick, 1995, fondent la validité de construit sur les inférences tirées des performances, et Shadish, Cook et Campbell, 2002, distinguent validités de conclusion statistique, interne, de construit et externe.

[inférence] Deux menaces gouvernent chaque ligne de la matrice : sous-représentation du construit, par exemple des tâches sans jonction ni arène portant une conclusion sur le langage entier, et variance non pertinente, par exemple familiarité avec l'éditeur ou culture Lisp et APL antérieure déplaçant les scores sans rapport avec le construit visé.

[choix d'auteur] La matrice suivante est une construction originale de synthèse assemblée depuis les volets 1, 3 et 4, et aucune source citée ne la prescrit pour un langage de programmation.

| Configuration d'objet | Construit réellement mesuré | Conclusion autorisée | Conclusion interdite |
|---|---|---|---|
| Notation seule, lecture et prédiction, aucun retour machine, formation et documentation journalisées comme facteurs | Lisibilité, modèle conceptuel initial, confiance calibrée item par item, situation awareness internalisée des contraintes actives | Cette cohorte lit et prédit ces surfaces sous cette formation déclarée | Utilisabilité en développement réel, qualité des diagnostics, productivité, apprenabilité sous instruction non dispensée |
| Notation plus formation sans outillage interactif pendant la mesure | Apprenabilité sous instruction, modèle installé par la formation, transfert proche, rendement de la dose et du contenu dispensés | Ce parcours de formation produit cette compétence à ce délai chez cette cohorte | Intelligibilité sans formation, performance avec retour machine, rétention sans mesure différée, transfert lointain sans tâches à distance déclarée |
| Notation plus documentation et exemples, recherche libre, sans outillage interactif | Apprentissage depuis les matériaux écrits, recherche d'information, transfert depuis les exemples, reprise documentée | Ces matériaux soutiennent cette reprise et ce transfert chez cette cohorte | Performance avec retour machine, mémorisation sans documentation, effet propre de la notation séparé de celui des exemples |
| Notation plus lecteur et diagnostics émis, périmètre actuel des sept codes de refus de couche et de délimiteur | Réparation assistée par ces messages, première édition après message, explication de la règle, récidive isomorphe | Le couple notation et ces diagnostics soutient cette réparation sur ces surfaces | Lisibilité sans diagnostics, modèle mental autonome, qualité des futurs diagnostics de grade, d'effet ou de session |
| Notation plus REPL, configuration absente des artefacts actuels | Évaluation progressive, débogage expérimental, convergence par essais avec retour immédiat | Le système d'exploration soutient cette convergence, prédiction journalisée à l'appui | Compréhension autonome sans machine, lisibilité de la notation seule, qualité des diagnostics du compilateur complet |
| Notation plus LSP et éditeur, configuration absente des artefacts actuels | Performance assistée en environnement visé, découvrabilité, visibilité outillée, réparation guidée, confiance dans les suggestions | Le système langage, compilateur et interface soutient ce travail équipé | Modèle mental autonome, performance hors éditeur, rétention sans assistance, lisibilité pour un lecteur non équipé |
| Écosystème complet, formation, documentation, exemples, outils, bibliothèques, conventions, revue, historique d'usage | Adoption, productivité, satisfaction et rétention en contexte pour la population observée | Résultats d'usage dans ce contexte spécifié au sens d'ISO 9241-11:2018 | Attribution causale à une couche précise sans variation contrôlée de cette couche |

[inférence] Une étude ne rapportant qu'une configuration laisse une question ouverte nommable : sans notation seule, la contribution de la notation reste inconnue ; sans configuration outillée réelle, la performance en usage équipé reste inconnue ; sans mesure différée, la rétention reste inconnue.

[fait documenté] Lubin et Chasins, 2021, observent des praticiens de langages fonctionnels statiquement typés lançant fréquemment le compilateur sur du code su non compilable et utilisant feedback et trous typés comme guide de construction.

[inférence] En configuration outillée, la cohorte experte peut donc réussir par interrogation du vérificateur sans modèle autonome, et seule une prédiction exigée avant retour machine, ou une tâche isomorphe sans aide, sépare performance assistée et compréhension autonome.

[fait documenté] Prather et collaborateurs, 2017, rapportent une compréhension de messages enrichis en questionnaire hors outil sans amélioration substantielle des résultats quantitatifs en tâche pratique, et Pettit, Homer et Gee, 2017, rapportent satisfaction et avis favorables sans bénéfice mesurable sur la répétition de la même erreur.

[inférence] Compréhension déclarée, satisfaction et préférence ne tiennent lieu ni de réparation correcte ni d'apprentissage, et chaque construit de la matrice demande sa mesure comportementale propre.

## Formation comme variable mesurée

[inférence] La lecture selon laquelle une bonne interface exigerait zéro formation est incompatible avec le cadre SRK de Rasmussen, 1983, puisque le niveau skill-based suppose une pratique intégrée et le niveau rule-based des règles apprises et reconnues.

[fait documenté] La phase des compétences des travailleurs dans la Cognitive Work Analysis de Vicente, 1999, traite les compétences requises comme un objet d'analyse, et Salas, Tannenbaum, Kraiger et Smith-Jentsch, 2012, traitent la formation comme un processus dont les effets dépendent de conception, délivrance, évaluation et conditions de transfert.

[inférence] Formation et expérience font partie du système conçu, et invoquer la formation après coup pour expliquer un échec, sans dose, contenu ni délai rapportés, est une affirmation non testée au même titre qu'une intuitivité invoquée sans étude auprès de la cohorte visée.

[choix d'auteur] La formation est traitée ici en quatre composantes mesurées et rapportées séparément : dose, contenu, délai et rétention.

[inférence] La dose se mesure en durée, nombre de sessions, espacement, exercices tentés et réussis et quantité de retour reçu, car une étiquette comme formation courte ne permet aucune réplication entre cohortes ni entre versions.

[inférence] Le contenu se mesure par couverture déclarée des constructs, présence de contre-exemples, définitions locales fournies et distance entre exemples de formation et tâches de test, car un test trop proche des exemples mesure la reconnaissance de l'exemple plutôt que le transfert.

[inférence] Le délai se mesure entre fin de formation et chaque mesure, réactivations intermédiaires comprises, et la rétention se mesure par tâche différée sans réenseignement, distincte de la tâche de fin de formation, avec aides autorisées au test différé déclarées car rappel sans aide, reprise documentée et reprise outillée sont trois construits différents.

[fait documenté] Arthur, Bennett, Stanush et McNelly, 1998, rapportent une perte substantielle après des périodes de non-usage, l'intervalle de rétention figurant parmi les facteurs déterminants, et Cepeda, Pashler, Vul, Wixted et Rohrer, 2006, rapportent sur le rappel verbal que l'intervalle optimal entre épisodes augmente avec l'horizon de rétention visé, sans espacement universel.

[inférence] Une formation concentrée suivie d'un test immédiat mesure surtout la performance récente, et les délais optimaux du rappel verbal ne se transposent pas numériquement à K7PL, donc délai et espacement restent des choix d'auteur à calibrer en pilote.

[fait documenté] Kalyuga, Ayres, Chandler et Sweller, 2003, nomment effet d'inversion lié à l'expertise le phénomène par lequel une technique efficace chez les apprenants inexpérimentés perd son efficacité et peut devenir contre-productive chez des apprenants plus expérimentés.

[inférence] Un même support, documentation pas à pas, exemples entièrement résolus, diagnostics très verbeux ou annotations d'éditeur redondantes, peut aider les non spécialistes et gêner les experts tenus de réconcilier le guidage avec leurs schémas, et une moyenne entre cohortes peut annuler deux effets réels et opposés.

[fait documenté] Sweller, 1988, soutient que les schémas de connaissances spécifiques au domaine distinguent principalement experts et novices en résolution de problèmes, et Norman, 1983, distingue système cible, modèle conceptuel visé, modèle mental formé par l'utilisateur et conceptualisation qu'en fait le chercheur.

[inférence] Une tâche combinant notation nouvelle, modèle conceptuel nouveau, outillage nouveau et domaine nouveau sature les non spécialistes sans permettre d'identifier l'élément qui porte la difficulté, et une même erreur de session peut relever du modèle visé, du modèle formé ou de l'inférence de l'évaluateur, trois objets appelant trois corrections différentes.

[inférence] Manipuler la formation, deux doses ou deux contenus assignés à des participants comparables, transforme une variable parasite en variable explicative et estime le rendement marginal de formation par cohorte, grandeur qui arbitre entre investir dans la notation, dans les diagnostics ou dans les matériaux pédagogiques.

[fait documenté] Heathcote, Brown et Mewhort, 2000, rapportent sur des séries individuelles d'apprentissage qu'une moyenne entre apprenants favorise artificiellement l'apparence d'une loi puissance absente des données non moyennées.

[inférence] Les séries individuelles par participant, tâche et configuration gagnent à être conservées, niveau initial, vitesse d'amélioration, asymptote, erreurs et abandons séparés, car une courbe moyenne de cohorte peut créer une régularité absente chez les individus.

## Apport spécifique de l'EID

[fait documenté] Vicente et Rasmussen, 1992, définissent l'Ecological Interface Design comme un cadre visant à soutenir simultanément les trois niveaux SRK sans forcer l'opérateur à raisonner à un niveau plus coûteux que celui que la situation exige, manipulation directe et cohérence spatio-temporelle pour le niveau skill-based, correspondance entre contraintes du domaine et information perceptible pour le niveau rule-based, hiérarchie d'abstraction moyens-fins pour le niveau knowledge-based.

[fait documenté] Vicente, 1999, présente la Cognitive Work Analysis comme un cadre formatif délimitant l'espace des actions adaptatives possibles compte tenu des contraintes, par opposition aux approches normatives prescrivant le déroulement du travail et aux approches descriptives décrivant son déroulement effectif.

[inférence] EID et UCD convergent sur le refus d'une conception guidée par la seule technique et sur l'évaluation de la performance réelle en situation, et divergent sur le point de départ, domaine de travail et contraintes invariantes contre utilisateurs, besoins et tâches, sur la place des situations non anticipées, centrales pour l'EID et périphériques pour une évaluation de buts spécifiés, et sur l'unité d'évaluation, adaptation à des événements nouveaux contre efficacité, efficience et satisfaction d'utilisateurs spécifiés.

[choix d'auteur] Combiner WDA pour le modèle du domaine, SRK pour les régimes de contrôle, ISO 9241-210:2019 pour le processus itératif et ISO 9241-11:2018 pour les résultats mesurés est une construction originale du volet 1, à valider comme telle et non comme une pratique établie.

[inférence] L'apport EID spécifique à K7PL tient en trois déplacements : évaluer la perceptibilité des contraintes avant l'erreur et pas seulement la réparabilité après diagnostic, évaluer séparément les trois régimes de contrôle car un score moyen peut cacher un régime soutenu et un régime abandonné, et évaluer l'adaptation à des situations non anticipées ou dégradées, session interrompue, jonction refusée pour une raison non enseignée, arène saturée, contrainte invisible depuis l'autre côté d'une jonction.

[inférence] Une évaluation limitée à des sessions nominales, des jonctions réussies et des grades respectés ne testerait pas la prétention centrale de l'EID, qui concerne l'adaptation quand procédures et règles reconnues ne suffisent plus.

[fait documenté] Endsley, 1995, définit la situation awareness comme perception, compréhension et projection dans les systèmes dynamiques, et propose avec SAGAT des questions après interruption momentanée d'une simulation.

[choix d'auteur] Transposée à K7PL en construction originale, la situation awareness des contraintes se mesure à un point d'arrêt donné par la capacité à percevoir les contraintes actives, comprendre ce qu'elles autorisent et interdisent ici, et projeter leur évolution après modification, jonction ou changement d'arène, la sonde avec aides visibles et la sonde après masquage mesurant deux cibles distinctes, awareness augmentée et awareness internalisée.

[fait documenté] Bennett et Flach, 2019, concluent que l'EID a nettement amélioré la performance dans les domaines régis par des lois, par exemple le contrôle de processus, alors que les domaines régis par des intentions, par exemple la recherche d'information, sont restés largement délaissés, et Vicente, 2002, notait des bénéfices surtout en résolution de problème avec des obstacles subsistant pour un usage confiant en industrie.

[inférence] Un langage de programmation mélange contraintes formelles stables, analogues par inférence à des lois du domaine, et conventions, intentions de conception et choix d'auteur, analogues par inférence à des intentions, donc la force des preuves EID ne se transfère pas uniformément et l'EID ne peut pas être présenté comme une solution validée sans reste pour K7PL.

[inférence] Un résultat négatif chez les non spécialistes sans formation ne réfuterait pas à lui seul une prétention EID, qui suppose un domaine appris et des contraintes rendues perceptibles à un opérateur formé, et un résultat positif chez les seuls experts formels ne démontrerait pas l'utilisabilité pour les non spécialistes, ISO 9241-11:2018 rendant le résultat relatif aux utilisateurs spécifiés.

[inférence] Les couches L3, L2 et L1 décrivent le système et les niveaux SRK des modes de contrôle chez la personne, homonymie trompeuse à ne pas fusionner, la question d'évaluation devenant quel niveau de contrôle chaque couche exige de chaque cohorte et quelles représentations permettent de descendre ou remonter entre couches sans perdre la raison d'une contrainte ni le signal de son coût.

[fait documenté] Green et Petre, 1996, présentent les dimensions cognitives des notations comme un vocabulaire d'arbitrages où améliorer une dimension en dégrade typiquement une autre, visibilité contre diffuseness ou abstraction contre proximité de correspondance par exemple.

[inférence] Rendre grades, effets et sessions explicites peut améliorer visibilité et expressivité des rôles tout en augmentant diffuseness, opérations mentales difficiles et viscosité lors d'un changement de grade ou d'effet, et un score global de dimensions écraserait les arbitrages que le cadre cherche à rendre visibles.

## Leçons des trois dires historiques en propositions mesurables

[inférence] Les trois dires partagent une même structure d'erreur : une intention de conception réelle se condense en propriété psychologique du langage seul, puis diffusion ou survie institutionnelle tient lieu de mesure, pendant que le dispositif producteur de l'effet, système interactif, environnement, formation, curriculum, distribution matérielle et réseau, disparaît de l'énoncé.

### BASIC

[fait documenté] Kemeny et Kurtz visent à Dartmouth l'accès de tous les étudiants à un ordinateur, y compris hors sciences, le manuel du 1er octobre 1964 décrit un langage algébrique élémentaire d'environ quatorze types d'instructions, et le dispositif d'apprentissage repose sur deux heures de cours, manuel court, temps de terminal programmé, exercices assignés et programme de vérification, avec une estimation rapportée de 95 % de programmes assignés réussis.

[inférence] Ce critère mesure un seuil d'entrée dans un dispositif encadré à tâches calibrées, sans rétention, transfert ni compréhension du modèle d'exécution, et l'unité pertinente est le couple langage et système de temps partagé, terminaux, réponse en secondes, édition par numéro de ligne et messages immédiats.

[fait documenté] Bayman et Mayer, 1983, sur 30 étudiants apprenant BASIC par manuel auto-rythmé, rapportent une génération de programmes adéquate aux tests de maîtrise avec un large éventail de misconceptions du modèle d'exécution, une synthèse secondaire rapportant selon l'instruction de 3 % à 80 % de modèles entièrement corrects, médiane 27 %.

[fait documenté] Putnam, Sleeman, Baxter et Kuspa, 1986, sur 96 lycéens après un semestre de BASIC, rapportent des erreurs sur pratiquement tous les constructs examinés, et le témoin Pascal de la même équipe, 68 élèves testés, rapporte des erreurs sur essentiellement chaque construct avec plus de la moitié des élèves en difficultés majeures.

[inférence] Verdict du volet 2 : partiellement étayé, intention débutante explicite et seuil d'entrée abaissé en dispositif interactif encadré, apprenabilité comparée du langage isolé non démontrée et compréhension sémantique fragile après instruction, la difficulté conceptuelle étant largement trans-langage avec des formes locales selon les constructs.

[choix d'auteur] Proposition mesurable transposée à K7PL : après une formation de dose et de contenu déclarés, dans une configuration nommée, quelle proportion de chaque cohorte produit un premier artefact correct, et, séparément, quelle proportion prédit et trace correctement le comportement de ce même artefact sans retour machine, les deux proportions rapportées sans fusion.

[inférence] Confondants à neutraliser ou enregistrer, hérités du cas BASIC : accès gratuit et ouvert contre accès rare, obligation curriculaire ou volontariat, nouveauté ludique de l'interaction, aide humaine disponible, tâches calibrées par les concepteurs du dispositif et familiarité produite par la diffusion elle-même.

### COBOL et Hopper

[fait documenté] La réunion du Pentagone des 28 et 29 mai 1959 réunit 41 personnes sous la présidence de Charles A. Phillips autour de la portabilité entre constructeurs, la rédaction principale revient à six personnes dont Jean E. Sammet, Hopper participe comme conseillère technique après avoir dirigé FLOW-MATIC, puis joue un rôle important dans standardisation, validation des compilateurs et diffusion.

[fait documenté] Sammet résume rétrospectivement qu'un usage par des programmeurs novices et une lecture par le management étaient prévus et attendus, en ajoutant que l'équipe voulait un langage facile à utiliser sans vraiment penser à le rendre facile à apprendre, avec une concentration sur la facilité de lecture sans critères ni tests de lisibilité jamais fournis.

[inférence] Verdict du volet 2 : partiellement étayé, intention collective CODASYL attestée, attribution de la conception à Hopper seule non étayée et contredite par les participants, lisibilité jamais testée à la conception, diffusion et survie confondues avec portabilité, pression d'achat du Department of Defense, normalisation, formation et coûts de migration.

[fait documenté] Hofmeister, Siegmund et Holt, 2017, sur 72 développeurs professionnels en détection de défauts dans de courts extraits, rapportent une vitesse supérieure d'environ 19 % avec des identifiants en mots complets, et Sime, Green et Guest, 1977, sur 45 étudiants sans expérience, rapportent une performance excellente avec des marqueurs redondants rappelant la condition testée au point de fermeture d'une portée.

[inférence] Ces résultats soutiennent une proposition étroite, des noms porteurs de signification et une redondance réactivant le contexte pertinent au point de fermeture peuvent aider la compréhension locale, sans valider une syntaxe verbeuse complète ni la lecture effective par des managers non programmeurs.

[fait documenté] Rein, Taeumel et Hirschfeld, 2019, rapportent chez des lecteurs peu ou pas programmeurs une compréhension de règles simples en Smalltalk inférieure à celle des mêmes règles en texte anglais, et Good et Howland, 2017, rapportent que la langue naturelle soutient compréhension et discussion des concepts tout en introduisant des difficultés supplémentaires en codage direct.

[inférence] La familiarité lexicale peut créer une fausse transparence, sens ordinaire supposé conservé, ordre de la prose supposé suivi, cas implicites supposés traités comme en conversation, et une lisibilité apparente peut coexister avec une compréhension erronée confiante.

[choix d'auteur] Proposition mesurable transposée à K7PL : sur des items de fausse transparence où le sens ordinaire d'un mot, l'ordre de lecture ou une règle métier implicite conduisent à une prédiction fausse, quelle est l'exactitude de prédiction avant retour et quelle est la confiance annoncée item par item, séparément pour lecture d'audit, écriture et réparation.

[inférence] Confondants à neutraliser ou enregistrer, hérités du cas COBOL : valeur économique indépendante de la lisibilité, pression institutionnelle d'adoption, formation d'entreprise non mesurée, verbosité confondue avec explicitation informative et redondance utile confondue avec répétition de mots de liaison sans information nouvelle.

### Lisp, Logo et Scheme

[fait documenté] Les recherches du volet 2 sur les variantes anglaises et françaises du dire n'ont produit ni citation primaire, ni attribution stable à McCarthy, Papert, Abelson ou Sussman, ni compte rendu d'une expérience d'une semaine, avec contrôle positif retrouvant des formules voisines attestées comme Baby Lisp pour Logo.

[fait documenté] McCarthy présente LISP en 1960 comme un système de traitement symbolique pour la recherche en intelligence artificielle, Logo naît en 1966-1967 comme langage explicitement conçu pour les enfants en modifiant surface et environnement hérités de Lisp, et Scheme est utilisé dans le cours MIT 6.001 avec SICP de 1984 à 2007, soit un semestre universitaire exigeant.

[fait documenté] Le rapport de Feurzeig, Papert, Bloom, Grant et Solomon décrit une classe d'environ 12-13 ans pendant l'année scolaire 1968-1969, 14 élèves selon Solomon, quatre périodes par semaine, sans groupe témoin ni critère de maîtrise à sept jours, et Pea et Kurland, 1984, sur une année scolaire, ne rapportent aucun avantage des élèves Logo en planification.

[inférence] Verdict du volet 2 : non étayé en formulation littérale, partiellement étayé après reformulation, enfants ayant appris Logo en milieu scolaire sur l'ordre de l'année et étudiants universitaires un sous-ensemble pédagogique de Scheme sur un semestre, sans Lisp généraliste mesuré à une semaine chez des enfants.

[fait documenté] Felleisen, Findler, Flatt et Krishnamurthi critiquent certains coûts de SICP pour les débutants et répondent avec How to Design Programs par recette de conception explicite, langages d'enseignement gradués dans DrRacket et messages d'erreur adaptés au niveau.

[inférence] Ce contre-témoignage interne à la famille Lisp montre que la simplicité du noyau ne garantit pas empiriquement la simplicité du parcours, l'enseignabilité se construisant dans surface, erreurs, exemples, progression et environnement, au prix d'une restriction progressive du langage et d'une durée longue.

[choix d'auteur] Proposition mesurable transposée à K7PL : toute revendication de durée d'apprentissage nomme population définie par expérience préalable mesurée en pré-test, dose en heures et espacement, environnement exact, sous-langage autorisé, aide enseignante, tâches cibles, seuil de réussite arrêté avant collecte, rétention différée et transfert, faute de quoi elle reste un dire.

[inférence] Confondants à neutraliser ou enregistrer, hérités du cas Lisp : glissement du dialecte pédagogique vers le langage parent, compression temporelle du semestre ou de l'année vers la semaine, prestige institutionnel et financement, enseignants concepteurs du dispositif, transfert cognitif général confondu avec apprentissage du langage et confiance déclarée confondue avec compréhension.

## Mécanismes transposables classés par décision changée

[choix d'auteur] Le classement suivant reprend les mécanismes du volet 3 ordonnés par la décision qu'ils changent pour K7PL, chacun avec précédent nommé et limite du précédent, et toute combinaison sans précédent direct est nommée construction originale.

### Rang 1, plan factoriel cohorte par configuration, prédiction avant retour, transfert sans outil

[inférence] Mécanisme : croiser cohorte et configuration, journaliser une prédiction de comportement ou de diagnostic avant tout retour machine, puis présenter une tâche isomorphe sans outil après la tâche assistée. Précédents : dissociation lecture, écriture et débogage chez Lister et collaborateurs, 2004 ; compilateur comme oracle chez Lubin et Chasins, 2021 ; coût d'annotation dépendant de la tâche chez Mayer et collaborateurs, 2012. Décision changée : la revendication devient attribuable à notation, diagnostics ou interface, et le pilote expert cesse de pouvoir masquer un défaut de notation par interrogation du vérificateur. Limite : aucun précédent ne croise ces facteurs dans un même plan, la combinaison est une construction originale.

### Rang 2, périmètre de passation limité aux surfaces réelles, modèle mental nommé pour le reste

[inférence] Mécanisme : évaluer en écriture et réparation les seules surfaces implémentées, délimiteurs, lexique et sept diagnostics émis, et limiter grades, sessions, jonctions et arènes à lecture experte de spécification et tâches de modèle mental étiquetées comme telles. Précédent : confrontation aux artefacts du volet 4, clone local et branche #350 lus en lecture seule avec contrôles positifs d'absence. Décision changée : le protocole cesse de mesurer un matériel de test fabriqué et vise les décisions que P3 fige. Limite : la représentativité reste celle d'un corpus de conformité du lecteur, pas d'un corpus de programmes.

### Rang 3, triplet de mesure des diagnostics, première édition, explication, récidive isomorphe

[inférence] Mécanisme : coder la première édition après message par rapport à la cause réelle, recueillir l'explication de la règle en langage propre, puis mesurer la récidive sur item isomorphe ultérieur. Précédents : Marceau, Fisler et Krishnamurthi, 2011, première édition ; Prather et collaborateurs, 2017, dissociation compréhension et usage ; Pettit, Homer et Gee, 2017, répétition ; Zhu et collaborateurs, 2022, localisation contre explication. Décision changée : un diagnostic qui fait disparaître l'erreur sans enseigner la règle devient visible et le format cesse d'être jugé sur satisfaction ou resoumissions. Limite : codage coûteux, accord inter-codeurs à rapporter et items isomorphes à calibrer en difficulté.

### Rang 4, formation dosée en exemples résolus, Parsons à distracteurs mono-trait, écriture libre

[inférence] Mécanisme : par construct, exemple résolu commenté, réordonnancement avec distracteurs variant un seul trait, grade, effet, ordre de session ou choix de jonction, puis production sans blocs. Précédents : Sweller et Cooper, 1985, exemples résolus et transfert proche en algèbre ; Ericson et collaborateurs, 2023, problèmes de Parsons et distracteurs. Décision changée : la formation devient un traitement dosable et comparable entre cohortes, reconnaissance et production mesurées séparément. Limite : bénéfice des exemples démontré surtout en transfert proche, et la reconnaissance visuelle d'une s-expression graduée peut précéder sa compréhension sémantique.

### Rang 5, diagnostic argumentatif à causes candidates classées

[inférence] Mécanisme : affirmation, prémisses vérifiables, grade attendu et obtenu, règle de composition, lieux contributifs, causes candidates classées quand la localisation est incertaine, réparation candidate séparée de l'explication. Précédents : préférence de 68 développeurs professionnels pour l'argumentation complète chez Barik, Ford, Murphy-Hill et Parnin, 2018 ; plausibilité technique des localisations multiples chez Chen, Erwig et Smeltzer, 2014, sans participants humains ; présentations Elm et rustc comme références de conception non évaluées. Décision changée : le format de diagnostic devient une variable testable en configuration lecteur avant tout investissement d'éditeur. Limite : préférence et exactitude algorithmique ne démontrent pas la compréhension, et les prémisses peuvent devenir le jargon qui bloque les non spécialistes au sens de Denny et collaborateurs, 2021.

### Rang 6, exploration interactive de la provenance par bissection visuelle, conditionnelle à un artefact

[fait documenté] Gray, Crichton et Krishnamurthi, 2025, rapportent chez 25 programmeurs Rust expérimentés, avec Argus visualisant l'arbre d'inférence des traits, 2,2 fois plus de fautes correctement localisées et une localisation 3,3 fois plus rapide qu'avec les diagnostics textuels, et Fu et collaborateurs, 2023, rapportent avec ChameleonIDE un gain significatif sur tâches Haskell difficiles sans différence sur tâches triviales.

[inférence] Mécanisme transposé : sélectionner un grade, un effet, une session ou une jonction candidate surligne les occurrences contributrices de la s-expression, avec arbre de composition et graphe de jonctions navigable. Décision changée : la question se déplace de la rédaction du message vers la représentation de l'inférence, seul mécanisme du corpus à gain net et important mesuré. Limite : experts et volontaires Rust ou Haskell, tâches choisies, aucun signal chez les non spécialistes, et artefact absent des surfaces K7PL actuelles, donc mesure d'abord sur l'outil de test si construit pour l'occasion.

### Rang 7, documentation d'intention et de scénarios, point d'entrée conceptuel

[inférence] Mécanisme : pour chaque construct, intention, scénario d'usage, contre-exemple et renvois depuis les termes probables des non spécialistes vers le terme de la spécification, opérations découvrables depuis l'arène et la session comme points de départ observés. Précédents : Robillard et DeLine, 2011, intention, exemples et scénarios en apprentissage d'API ; Stylos et Myers, 2008, point d'entrée et découvrabilité sur 10 programmeurs ; Sohan et collaborateurs, 2017, exemples en documentation REST avec information ajoutée comme confondant signalé. Décision changée : un échec des non spécialistes devient attribuable à concept, vocabulaire ou documentation au lieu d'être lu comme incompréhensibilité du langage. Limite : API objet et REST à modèles familiers, et K7PL ne possède ni corpus d'usage ni fréquences pour alimenter renvois et prominence.

### Rang 8, formation espacée, rétention différée, transfert situé par dimensions

[inférence] Mécanisme : épisodes espacés selon l'horizon de rétention visé, test différé sans réactivation non documentée, tâches de transfert situées dans les neuf dimensions de Barnett et Ceci, 2002, en ne changeant qu'un petit nombre de dimensions à la fois. Précédents : Cepeda et collaborateurs, 2006, espacement sur rappel verbal ; Barnett et Ceci, 2002, taxonomie du transfert sans taille d'effet propre ; Heathcote, Brown et Mewhort, 2000, courbes individuelles. Décision changée : l'apprenabilité cesse d'être une performance de fin de session et devient une propriété à horizon déclaré. Limite : aucun précédent direct sur langage formel nouveau, délais et distances restant des choix d'auteur à calibrer en pilote.

### Rang 9, incidents critiques échantillonnés depuis les traces, verbalisations séparées

[inférence] Mécanisme : journaux d'événements comme dénominateur, sélection d'incidents significatifs dans les traces, rétrospection immédiate guidée par l'enregistrement, think-aloud concurrent réservé à un sous-échantillon quand le temps est un résultat principal. Précédents : Flanagan, 1954, incidents critiques ; Ericsson et Simon, 1980, réactivité des rapports verbaux selon consigne et moment ; Ko, Myers et Aung, 2004, six barrières d'apprentissage codées séparément des erreurs de programme. Décision changée : le qualitatif explique les mécanismes derrière les écarts entre cohortes et configurations au lieu d'illustrer des moyennes. Limite : reconstruction rétrospective et saillance mémorielle contenues mais non éliminées par l'ancrage sur trace, fréquence racontée ne valant pas fréquence réelle.

### Rang 10, confiance calibrée et charge par sous-échelle en mesures secondaires assumées

[inférence] Mécanisme : probabilité de justesse avant retour, item par item et par type de tâche, calibration et discrimination séparées, et NASA-TLX rapporté par sous-échelle à moment et mode de calcul fixés avant collecte. Précédents : Lichtenstein, Fischhoff et Phillips, 1982, calibration ; Kruger et Dunning, 1999, surconfiance de rang ; Hart et Staveland, 1988, six sous-échelles de charge subjective. Décision changée : surconfiance experte, sous-confiance des non spécialistes et frustration d'interface deviennent distinguables d'un défaut de notation. Limite : mesures subjectives jamais substituables aux mesures comportementales, et charge perçue ne valant ni charge cognitive théorique ni compréhension.

## Confrontation aux surfaces réelles

[fait documenté] Le clone local confronté au volet 4 est sur une branche antérieure à la migration portée par la PR #350, et l'inventaire croise ce clone pour spécification, wiki et exemples d'origine, la branche de la PR #350 lue en lecture seule pour le frontend P3 en cours, et les documents locaux du chantier, la PR #352 n'étant pas relue dans ce volet car elle ne porte pas de surface de langage nouvelle pour un participant.

[fait documenté] Le corpus d'exemples compte 6 fichiers `.k7` dans le clone local et 21 sur la branche #350, dont 14 fixtures de couches et 1 fixture lexicale, aucun fichier ne définissant fonction, gestionnaire, acteur, session, arène ou grade, et le fichier le plus riche imbriquant les trois délimiteurs autour d'atomes fictifs sans sémantique attachée.

[inférence] La représentativité est celle d'un corpus de conformité du lecteur, et la lisibilité mesurée sur ce corpus serait une lisibilité de parenthésage et de lexique, vraie question à levier P3, mais pas celle de la programmation en K7PL.

| Surface | État vérifié au volet 4 | Testable maintenant | Risque d'artefact de test |
|---|---|---|---|
| S-expressions préfixées, classes lexicales, sigils | Lecteur en couches sur branche #350, exemples arithmétiques | Oui, lecture et prédiction | Familiarité Lisp, APL ou mathématique confondue avec lisibilité propre, glyphes rares mesurant une culture antérieure |
| Délimiteurs de couches L3, L2, L1 | Lecteur, refus d'inclusion, 14 fixtures de couches | Oui, surface la plus mûre | Règle d'imbrication mesurée sans le jugement de couche qui la motive, commentaires de fixtures nommant la réponse à retirer du matériel |
| Grades à quatre coordonnées | Spécifiés en C3, fragments Lean abstraits sans lien au jugement d'effet canonique | Non, sauf lecture experte de notation | Notation inventée par l'équipe de test mesurée à la place de K7PL |
| Effets et gestionnaires | Spécifiés en C3 et C5, exemple compteur en trois listings non parsés au-delà des délimiteurs | Non, sauf compréhension de listing | Listing pédagogique commenté devenant le prototype testé, qualité du commentaire confondue avec lisibilité |
| Sessions et protocoles | Grammaire de types C3 et annexe A.5 en notation mathématique | Non, sauf dualité experte et modèle mental conversationnel | Notation mathématique mesurée à la place d'une syntaxe de surface inexistante |
| Motifs de jonction | Spécifiés en C4, notation de calcul de processus, aucun fichier d'exemple | Non, sauf atomicité comme modèle mental | Notation transitoire condamnée ou validée avant son éventuelle survie en surface |
| Arènes et capacités | Spécifiées en C3, invariant abstrait Lean, modèle de frontière native non normatif | Partiellement, scénarios d'unicité | Modèle K7OS non normatif et syntaxe d'appel infixée présentés comme du K7PL |
| Diagnostics de refus | Sept codes émis par le lecteur #350, 48 codes spécifiés dans le clone local | Oui pour les sept émis, non pour le reste | Qualité de messages lexicaux et de couche généralisée aux futurs messages de grade, d'effet et de session |
| REPL | Prototype décrit en annexe B hors spécification normative, aucun exécutable | Non | REPL de maquette mesuré et attribué à K7PL |
| LSP et éditeur | Quatre services décrits en annexe B, aucun serveur, aucune cible de construction | Non | Outil de test mesuré, effet d'outil dominant sur les mesures |
| Documentation d'entrée | README et wiki en anglais, spécification en français, aucun tutoriel ni exercice | Oui, parcours de découverte | Documentation de projet mesurée à la place de l'apprentissage du langage |
| Formation | Aucun support, durée ni prérequis d'apprenant | Non, à construire comme variable | Formation improvisée non contrôlée entre participants et entre cohortes |

[fait documenté] Les sept codes émis sont trois refus d'inclusion de couche et quatre refus de délimiteur, chacun avec texte français stable, span source et parfois span lié, les messages nommant structure, couche et geste de réparation, alors que le reste des codes spécifiés, typage, effets, mémoire, macros, paquets, compilation, acteurs et protocoles, n'a pas d'émetteur dans les artefacts confrontés.

[inférence] Ces sept messages sont les plus faciles à rendre actionnables, donc un bon résultat sur eux ne prédit rien des messages de grade, d'effet ou de session qui portent le cœur de l'ambition.

[fait documenté] P3 commence par un contrat avant le code, inventaire grammatical, AST canonique unique et contrat de spans, puis lexer, parseur, second lecteur indépendant, élaboration, impression et aller-retour, les fixtures lexicales devenant fixtures de conformité avec AST, spans et codes attendus, et la grammaire d'attributs des X-expressions reste incomplète avec élaboration surface vers noyau encore à faire sur la branche #350.

[inférence] Le levier d'une évaluation précoce se concentre sur quatre décisions que P3 fige en fixtures et contrats : texte et réparation des sept diagnostics émis, règle de portée des délimiteurs et ses cas limites, sigils et classes lexicales trains de glyphes compris, et forme des X-expressions et de leurs attributs encore réversible à faible coût.

[inférence] À l'inverse, grades, effets, sessions, jonctions et arènes ne se figent pas encore en surface, et évaluer leur notation actuelle aurait un levier faible avec un risque élevé de mesurer un état transitoire ou une invention de l'équipe de test.

[fait documenté] Le wiki des couches avertit que la confusion entre couches du langage, chapitres de la spécification, échelles d'exécution et couches du dépôt est la source d'erreur la plus fréquente du projet.

[inférence] Ce résultat d'utilisabilité interne documenté désigne une tâche discriminante immédiate et peu coûteuse : mesurer chez chaque cohorte le coût d'entrée dans la spécification, temps pour retrouver la règle de portée des délimiteurs et nombre de confusions entre sortes de couches, avant toute tâche d'écriture.

## Angles morts sans précédent direct

[inférence] Angle mort principal, la composition : aucune étude retenue ne mesure l'interaction de plusieurs disciplines formelles dans la même s-expression, grade composé avec effet, effet traversant une couche, session entrelacée avec jonction, arène changeant la visibilité d'une dépendance, alors que les erreurs caractéristiques de K7PL seront précisément des erreurs de couture et que le corpus ne contient que des erreurs de trait unique ou de langage entier.

[inférence] Deuxième angle mort, la formation jusqu'à critère chez des non spécialistes : le corpus mesure des novices en cours, des étudiants en laboratoire et des professionnels sur API, sans temps, dose ni échecs d'une formation amenant un non spécialiste à un seuil déclaré de lecture, d'écriture et de débogage dans un langage formellement riche, donc la compatibilité EID et formation reste une position argumentée et non un résultat.

[inférence] Troisième angle mort, l'ablation d'outil : les gains d'interface sont mesurés en tout ou rien, exploration interactive contre texte ou complétion contre standard, jamais fonctionnalité par fonctionnalité à notation constante, alors que complétion, hover, diagnostics incrémentaux et navigation masquent chacun un défaut différent de la notation.

[inférence] Quatrième angle mort, la lecture différée de code d'autrui à échelle réelle : les tâches de lecture portent sur des fragments courts, sans précédent pour relire après des semaines un programme gradué écrit par un autre ou par un agent avec provenance à vérifier, alors que grades et effets sont censés servir exactement cette lecture.

[inférence] Cinquième angle mort, rétention et transfert d'un langage nouveau : espacement et taxonomie du transfert viennent du rappel verbal et d'une revue théorique, sans suivi d'apprenants de langage formel sur des mois avec maintenance et recombinaison pour ancrer les horizons.

[inférence] Sixième angle mort, le solde des annotations en régime permanent : coût initial d'une annotation riche chez Hanenberg, 2010, bénéfice de tâche chez Mayer et collaborateurs, 2012, sans mesure du solde sur un cycle complet écriture, débogage, relecture et modification chez les mêmes personnes.

[inférence] Septième angle mort, les diagnostics de violations distribuées : durées de vie et traits Rust approchent le problème, sessions entrelacées, équité de jonction et franchissement d'arène le dépassent, et la forme d'un diagnostic causal multi-lieux compréhensible par un non spécialiste n'a pas de précédent évalué.

[inférence] Huitième angle mort, la confiance dans un vérificateur : calibration mesurée sur soi-même, jamais sur la confiance accordée à un diagnostic, une suggestion de réparation ou une complétion, ni sur la détection d'une suggestion fausse mais bien présentée.

[inférence] Neuvième angle mort, l'accessibilité et les mesures physiologiques de charge, déclarées hors périmètre du volet 1, et les méthodes qualitatives détaillées au delà des incidents critiques et des verbalisations traitées au volet 3.

[choix d'auteur] Toute revendication portant sur un de ces angles morts relève d'une construction de protocole originale à nommer comme telle, avec critères écrits avant passation, et non d'une application de précédent.

## Diagramme du dispositif proposé

[choix d'auteur] Le diagramme suivant est une construction originale de synthèse, il décrit un dispositif à arbitrer et ne lance aucune passation.

```mermaid
flowchart TD
    A[Arbitrages de Cyprien et critères écrits avant passation] --> B[Matériel gelé et versionné, surfaces réelles P3, commentaires de fixtures retirés]
    B --> C[Pilote experts formels, prédiction avant retour, configurations séparées]
    C --> D{Porte pilote, tâches discriminantes calées, ambiguïtés du protocole levées}
    D -->|Non| B
    D -->|Oui| E[Extension non spécialistes, formation dosée et journalisée]
    E --> F[Mesures séparées, performance assistée, compréhension autonome, confiance calibrée]
    F --> G[Mesure différée sans réenseignement, rétention et transfert situé]
    G --> H[Lecture par configuration et par cohorte, conclusions autorisées et interdites]
    H --> I{Surface nouvelle implémentée, grade, session, jonction, arène, REPL ou LSP}
    I -->|Oui| A
    I -->|Non| J[Arrêt, aucun score global, limites publiées par construct]
```

## Séquence proposée en portes, sans lancement

[choix d'auteur] Porte zéro, arbitrages et critères : cible principale, périmètre de surfaces, statut de la formation, familles de tâches, situations dégradées, seuils de réussite par cohorte, construct et configuration, et témoins éventuels sont arrêtés par Cyprien et écrits avant toute passation, aucune norme citée ne fournissant ces seuils.

[inférence] Porte un, matériel gelé : version exacte des surfaces testées, lecteur, diagnostics émis, documentation et supports de formation sont figés et journalisés, commentaires de fixtures retirés, items de prédiction avant retour et items isomorphes sans aide préparés, et fidélité du traitement, dose reçue, aides, latences et abandons prévus comme données.

[inférence] Porte deux, pilote experts formels : fonction défendable limitée à lisibilité argumentative des diagnostics, fidélité des explications aux règles formelles, ambiguïtés de localisation, interférences de schémas antérieurs et calibration des tâches discriminantes, sans lecture du pilote comme mesure d'accessibilité pour les non spécialistes.

[fait documenté] Denny et collaborateurs, 2021, rapportent que les jugements de lisibilité de messages varient selon expérience et familiarité, et Lubin et Chasins, 2021, rapportent la stratégie d'oracle chez les praticiens experts.

[inférence] Porte trois, décision d'extension : le pilote ne débouche sur les non spécialistes que si tâches, critères et codages tiennent sans ambiguïté majeure, sinon retour au matériel gelé, et les critères d'extension sont ceux écrits à la porte zéro, pas des critères reconstruits après lecture des résultats experts.

[inférence] Porte quatre, extension non spécialistes : définitions locales courtes et exemples du domaine font partie du traitement déclaré, formation dosée en dose, contenu, délai et rétention, configurations séparées, et résultats rapportés sans moyenne fusionnant cohortes, configurations et types de tâches.

[inférence] Porte cinq, mesure différée : rétention sans réenseignement et transfert situé par dimensions, aides autorisées déclarées, réactivations entre sessions enregistrées, abandons et inachèvements traités comme données censurées plutôt que comme absences.

[inférence] Porte six, surfaces futures : chaque surface nouvellement implémentée, syntaxe de grade, vérificateur de session, jonction exécutable, arène, REPL ou LSP, rouvre la porte zéro pour sa configuration propre au lieu d'hériter des conclusions obtenues sur les délimiteurs et le lexique.

## Arbitrages de Cyprien en choix contrastés

### Arbitrage 1, cible principale

[choix d'auteur] Option A, performance assistée dans l'environnement de travail visé : mesure le système langage, lecteur, diagnostics et, quand ils existeront, REPL et LSP, au plus près de l'usage équipé ; coût, la compréhension autonome reste inconnue et une stratégie d'oracle peut porter le résultat ; ferme la revendication sur la notation seule.

[choix d'auteur] Option B, compréhension autonome sans aide : mesure modèle mental, prédiction et transfert sans outil, au plus près de la notation et de la formation ; coût, la performance en usage réel équipé reste inconnue et un échec sans aide peut condamner à tort un écosystème viable ; ferme la revendication sur le système complet.

[choix d'auteur] Option C, les deux mesurées séparément et nommées : prédiction avant retour et tâche isomorphe sans aide dans chaque configuration outillée ; coût, protocole plus long, codage plus lourd et risque de charge ajoutée par la prédiction journalisée ; ne ferme aucune des deux revendications mais interdit tout score fusionné.

### Arbitrage 2, périmètre de surfaces maintenant

[choix d'auteur] Option A, surfaces P3 seulement : délimiteurs, lexique, sigils, sept diagnostics et documentation d'entrée, levier maximal pendant le gel ; coût, grades, effets, sessions, jonctions et arènes restent sans mesure d'usage ; ferme toute conclusion sur le langage entier.

[choix d'auteur] Option B, attendre une surface complète : mesure différée jusqu'à syntaxe et vérificateurs des constructs centraux ; coût, les décisions P3 se figent sans retour d'usage et leur réouverture coûtera une migration ; ferme le levier précoce.

[choix d'auteur] Option C, deux voies étiquetées : surfaces P3 en usage réel, constructs spécifiés en lecture experte et modèle mental nommés comme tels ; coût, discipline d'étiquetage permanente et risque de glissement de lecture entre les deux voies ; ne ferme ni le levier ni l'horizon, à condition de ne jamais fusionner les résultats.

### Arbitrage 3, statut de la formation

[choix d'auteur] Option A, formation manipulée : deux doses ou deux contenus par cohorte, rendement marginal estimé ; coût, effectifs et logistique accrus et comparaison entre cohortes plus complexe ; ferme la simplicité d'un parcours unique.

[choix d'auteur] Option B, formation fixée et décrite : un parcours dosé et journalisé par cohorte ; coût, le rendement de la formation reste inconnu et un échec reste attribuable indifféremment à notation, pédagogie ou dose ; ferme l'arbitrage d'investissement entre notation, diagnostics et matériaux.

### Arbitrage 4, familles de tâches

[choix d'auteur] Option A, tâches discriminantes entre hypothèses de conception : attribution nette par construct et par configuration ; coût, validité écologique faible et risque de tâches de laboratoire sans rapport avec le travail visé ; ferme la revendication de représentativité.

[choix d'auteur] Option B, tâches représentatives du travail visé : validité écologique forte ; coût, attribution faible car plusieurs constructs et aides varient ensemble ; ferme l'identification du trait de notation responsable d'un écart.

[choix d'auteur] Option C, deux familles séparées et rapportées séparément : coût, matériel double et calibration double ; ne ferme ni attribution ni représentativité, à condition de ne pas moyenner les deux familles.

### Arbitrage 5, situations non anticipées et dégradées portant la prétention EID

[choix d'auteur] Option A, situations dégradées dès le pilote experts : session interrompue, jonction refusée pour raison non enseignée, contrainte invisible depuis l'autre côté, testées en lecture et modèle mental faute de surface exécutable ; coût, difficulté élevée pouvant saturer la mesure des surfaces nominales ; ferme une lecture purement nominale du pilote.

[choix d'auteur] Option B, situations dégradées après stabilisation nominale : progression nominale puis dégradée ; coût, la prétention EID centrale reste non testée pendant la première phase et les choix de surface peuvent se figer sur le nominal ; ferme le retour précoce sur l'adaptation.

### Arbitrage 6, critères de réussite écrits avant passation

[choix d'auteur] Option A, seuils d'auteur par cohorte, construct et configuration : décision d'extension et de refonte tranchable ; coût, seuils sans précédent direct pour la composition K7PL, à assumer comme choix d'auteur et à réviser seulement entre phases ; ferme une lecture purement descriptive.

[choix d'auteur] Option B, critères descriptifs sans seuil : distributions, écarts et mécanismes rapportés sans verdict de réussite ; coût, aucune porte ne tranche et le risque de reconstruire les critères après résultats augmente ; ferme la décision d'extension fondée sur critère préalable.

### Arbitrage 7, témoins de comparaison

[choix d'auteur] Option A, témoin externe selon revendication, Python, Racket HtDP ou Scratch : revendication relative lisible hors du projet ; coût, langages entiers confondant syntaxe, sémantique, documentation et écosystème ; ferme l'attribution à un trait précis de K7PL.

[choix d'auteur] Option B, micro-variantes isomorphes à un trait près, jetons, redondance de fermeture, placement d'annotation : attribution nette au trait varié, dans la lignée de Sime, Green et Guest, 1977, et du contrôle placebo de Stefik et Siebert, 2013 ; coût, validité écologique faible et matériel artificiel à construire ; ferme la revendication relative à un langage réel.

[choix d'auteur] Option C, sans témoin, mesures absolues par configuration et cohorte : coût, aucune comparaison externe et risque de dire historique par absence de contrefactuel ; ferme toute phrase comparative.

### Arbitrage 8, artefact d'outil construit pour tester

[choix d'auteur] Option A, lecteur seul et configurations existantes : mesure honnête des artefacts réels ; coût, REPL et LSP restent non mesurés et leur conception future avance sans retour d'usage ; ferme la revendication sur le système équipé complet.

[choix d'auteur] Option B, maquette REPL ou LSP construite pour la passation : retour précoce sur exploration de provenance et réparation guidée, mécanisme à gain mesuré chez Gray, Crichton et Krishnamurthi, 2025, chez des experts Rust ; coût, la mesure porte d'abord sur la maquette, sa latence et ses suggestions, avec risque d'attribuer son résultat à K7PL ; ferme la pureté d'attribution aux artefacts du dépôt.

[inférence] Aucun de ces arbitrages n'est tranché par la présente synthèse, et la séquence en portes reste en attente du premier arbitrage, cible performance assistée, compréhension autonome, ou les deux mesurées séparément.
