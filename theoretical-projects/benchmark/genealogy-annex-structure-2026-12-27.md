<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Proposed structure of the genealogy annex, 27 December 2026 (record)

This file keeps, as received, « K7PL, structure proposée pour l'annexe de généalogie », dated
27 December 2026, which the author shared on 31 December 2026.

The text is kept in French, its original language, and is not edited. It is not normative and records no decision. It was prepared for the author by a third-party assistant, as the author reports; its author is not recorded here. The research reports and work files it draws on are not in the repository. It reads the specification at commit `915c6d6c` of #352 (27 December 2026), which #352 has since moved past; [the study](README.md#repository-facts-rechecked) rechecks what it says about the repository.

Its counts for the memory prototype (8 constituents by 12 languages) are those of the first coding,
before the coding campaign revised 575 cells; the [genealogy data](genealogy-data/) hold the final codes
and the first ones side by side (columns `code` and `code_initial`).

---

# K7PL, structure proposée pour l'annexe de généalogie

Document préparé le 27 décembre 2026 pour arbitrage par Cyprien, en synthèse des méthodes formelles et scientifiques de structuration d'une généalogie, de la liste des constituants de K7PL et de son prototype codé, des précédents de généalogies de langages, du classement de la généalogie déclarée, des références normatives et de la proposition d'annexe antérieure. Aucun dépôt n'est modifié, aucun seuil de benchmark n'est proposé, aucun comparateur n'est arrêté, et chaque affirmation porte son étiquette, fait documenté, inférence ou choix d'auteur.

## Réponse directe

[Choix d'auteur] La structure proposée tient en une phrase : un registre maître de relations typées et sourcées, dont la matrice constituants contre langages, la forêt des descendances, le réseau des influences et le treillis des parentés de traits sont des vues dérivées, régénérables et filtrées, jamais des objets tenus à la main.

[Inférence] La matrice demandée, chaque constituant de K7PL en ligne, chaque langage d'inspiration en colonne, couvert, partiel ou absent en cellule, est donc retenue comme vue principale de lecture, à condition que la cellule porte quatre champs et non un seul code, car un code unique confond présence du trait dans le langage source, équivalence avec le constituant K7PL, relation historique à K7PL et force de la preuve, et deux cellules identiques diraient alors des choses incompatibles.

[Inférence] La généalogie en arbre est retenue sous une forme bornée et renommée : une forêt des descendances historiques attestées entre langages sources, où chaque arête est sourcée, pendant que les influences sur K7PL forment un réseau orienté à entrées multiples et que les parentés de traits forment un treillis dérivé de la matrice, trois graphes distincts que la fusion en un arbre unique rendrait faux, la convergence y prenant l'apparence de la descendance.

[Fait documenté] Le socle formel recommandé par la recherche sur les méthodes tient en quatre couches, registre d'entités et de relations typées avec provenance dans la discipline PROV, modèle de traits des constituants donnant sa sémantique à partiel, contexte formel à valeurs multiples au sens de l'analyse formelle de concepts rendant la matrice calculable, et vues dérivées étiquetées objet formel, vue dérivée ou illustration.

[Fait documenté] Le grain des lignes est déjà éprouvé sur une famille : 80 constituants en 14 familles, entre les 414 assertions projetées de la spec, trop fines et pleines de recouvrements pour une matrice lisible, et les trois axes d'origine, trop grossiers pour distinguer un emprunt d'un mécanisme voisin, avec un prototype codé de la famille mémoire contre douze langages, 96 cellules, dont les comptes et les biais sont repris plus bas.

[Choix d'auteur] La règle de citation arrêtée par Cyprien gouverne chaque cellule : une revendication portée par un langage se cite sur son standard ou sa norme le cas échéant, ou sur son article ou livre scientifique de référence, jamais sur son dépôt ou son site, le dépôt gardant le seul rôle de prouver l'état d'une implémentation à une date pour un benchmark, et la preuve de chaque cellule est graduée selon cette règle au lieu d'être uniforme.

[Inférence] Le lien au benchmark ferme le dispositif : chaque cellule qui engage un mécanisme repris ou écarté pointe vers un discriminant observable et sa condition de falsification, les objectifs projetés et leur conjonction restant dans le corps de la spec comme assertion ultime, de sorte que l'annexe établit d'où vient un mécanisme et pourquoi il a été repris ou écarté, pendant que le discriminant établit si la reprise tient sa promesse.

## Structure de l'annexe, section par section

[Choix d'auteur] L'annexe proposée compte neuf sections, dans un ordre qui va de la règle de lecture vers les données, puis vers les vues, puis vers la validation, chaque section portant un rôle unique et un statut documentaire déclaré, informatif pour la généalogie, justificatif pour les décisions, normatif pour rien dans l'annexe, les énoncés normatifs restant dans le corps.

### Section 1, préface et règle de lecture

[Choix d'auteur] Rôle : dire en deux pages ce que l'annexe est et n'est pas, nommer les descendances principales, énoncer la genèse déclarée, années de lecture puis phase de comparaison de ce qui faisait sens et ne se retrouvait pas au même endroit, et donner la règle de tri entre corps et annexe, ce qui part, ce qui reste, et les quatre annotations attachées aux énoncés sensibles, Origine, Écart, Alternative écartée, Discriminant.

[Inférence] Cette préface protège contre les deux lectures fautives symétriques, annexe lue comme palmarès d'ancêtres et corps épuré lu comme construction sans antécédents, car les précédents montrent que la séparation des statuts documentaires protège la norme chez Standard ML, Haskell, Ada et Rust, pendant que la norme muette laisse les compromis se fossiliser en évidences.

### Section 2, protocole de sélection et d'individuation

[Choix d'auteur] Rôle : publier les critères d'entrée d'un langage au registre, les critères de découpage d'un constituant, la règle d'individuation des entités, langage, dialecte, version, bibliothèque, runtime, norme, outil, la règle d'arrêt et les paliers d'inclusion, noyau profond à codage complet, périphérie légère, registre de mentions, témoins de contrôle.

[Fait documenté] Les lignes directrices de revue systématique de Kitchenham et Charters, rapport EBSE-2007-01 de 2007, structurent une sélection reproductible en protocole écrit avant, questions, sources, critères d'inclusion et d'exclusion, extraction, synthèse et menaces à la validité, et le point sensible de l'annexe est bien le choix des lignes et des colonnes autant que le codage des cellules.

[Inférence] Un protocole court rend la fausse exhaustivité réfutable : les 177 entités invoquées par la spec, les 65 noms déclarés par Cyprien et les centaines d'entités tracées hors spec mesurent chacune leur règle, et le tant d'autres de la généalogie déclarée se traite par paliers plutôt que par prétention de clôture.

### Section 3, registre des entités

[Choix d'auteur] Rôle : une ligne par entité versionnée, identifiant stable immuable distinct du nom affiché, nom et variantes, type d'entité, version ou état figé du codage, dates, palier, raison d'inclusion rattachée à un axe ou à une question, présence par source interne en trois valeurs datées, déclarée par l'auteur, tracée hors spec, énoncée dans la spec, source de référence au niveau norme ou article, et état de vérification daté.

[Fait documenté] Le classement de la généalogie déclarée donne la mesure de l'écart à publier comme donnée : 65 noms, 15 en prose de spec, 18 hors spec seulement, 32 en déclaration seule, un seul statut par nom, et aucune des onze familles de descendance ne vit entièrement dans la spec, la famille texte, motifs et lecture ne vivant que hors spec ou en déclaration seule.

### Section 4, registre des relations typées

[Choix d'auteur] Rôle : une ligne par arête, identifiant stable, source et cible par identifiants, direction explicite, cible pouvant être un constituant ou un énoncé K7PL, type de relation dans un vocabulaire fermé, mécanisme concerné ou mention globale assumée comme telle, preuve et provenance avec référence précise et version épinglée, force de la preuve, statut de revendication, version concernée, et note de limite disant ce que l'arête ne prouve pas.

[Choix d'auteur] Le vocabulaire fermé distingue au minimum descendance historique attestée, influence déclarée par l'auteur, parenté de mécanisme sans filiation revendiquée, comparaison, rejet explicite, contraste et contemporanéité, la convergence se codant comme parenté de mécanisme assortie d'une contemporanéité, car confondre ces relations produit les erreurs les plus coûteuses d'une généalogie, un mécanisme semblable devenant un ancêtre et une déclaration rétrospective devenant une preuve de transmission.

[Fait documenté] PROV-O, recommandation W3C du 30 avril 2013, exprime le modèle de provenance PROV en OWL 2, entités, activités, agents et relations qualifiées quand la relation elle-même porte des attributs, et l'annexe emprunte cette discipline sans adopter nécessairement OWL entier, le registre tabulaire typé avec contrôles mécaniques donnant l'essentiel à coût moindre.

### Section 5, constituants de K7PL et modèle de traits

[Choix d'auteur] Rôle : publier les 80 constituants en 14 familles comme lignes de la matrice, chacun avec identifiant stable candidat à ne jamais réutiliser après retrait, définition sourcée en un endroit citable de la spec, couche ou axe, statut lu dans la spec sans promotion d'un état en revue en résultat établi, nature, mécanisme, conjonction à ne pas décomposer ou choix de notation, et discriminant candidat quand il existe, la mention aucun marquant une ligne descriptive de généalogie et non une ligne validée par benchmark.

[Fait documenté] Les comptes par famille, recomptés sur la liste candidate, sont architecture et couches 5, grades et modes 6, types et contraintes 7, effets 6, sessions 5, acteurs et jonctions 7, temps 4, mémoire 8, déductif 4, sémantique 5, compilation 6, macros et lecture 9, résilience 5, conjonctions transverses 3, total 80 constituants et 14 familles.

[Fait documenté] L'analyse de domaine orientée traits de Kang et collaborateurs, rapport SEI de 1990, représente points communs et variations par un diagramme de traits hiérarchique, et Czarnecki et Eisenecker en 2000 lui donnent une sémantique d'ensemble des configurations valides, ce qui rend calculables cohérence, traits morts et fausses options.

[Inférence] Transposé à K7PL, le modèle de traits structure le côté constituants : chaque constituant se décompose en sous-constituants obligatoires, optionnels ou alternatifs, et un langage d'inspiration correspond à une configuration partielle dans cet espace, ce qui donne à partiel un sens formel, configuration satisfaisant une partie des contraintes sans réaliser le constituant entier, pendant que l'arbre de traits, décomposition synchronique, ne se confond pas avec un arbre de descendance, filiation diachronique.

### Section 6, matrice de couverture

[Choix d'auteur] Rôle : présenter la vue principale, constituants en lignes groupées par famille, langages en colonnes groupées par descendance, chaque cellule portant ses quatre champs, couverture, relation, preuve et note d'écart, avec filtre, palier et date d'extraction publiés en tête de chaque vue imprimée, car la matrice complète ne tient pas sur une page et se publie par vues de famille.

[Inférence] La matrice est un contexte formel à valeurs multiples mis à l'échelle, langages en objets, constituants en attributs, et ses vues par famille sont des sous-contextes dont les implications restent calculables, familles de langages partageant un même faisceau de constituants, constituants sans aucun porteur candidats à la nouveauté revendiquée, constituants dont tous les porteurs sont partiels.

### Section 7, les trois graphes

[Choix d'auteur] Rôle : publier séparément la forêt des descendances historiques attestées entre langages sources, le réseau orienté des influences, comparaisons, rejets et contrastes vers K7PL, et le treillis ou réseau de splits dérivé de la matrice de couverture, chacun avec sa légende d'affirmation, ce qu'une arête y prouve et ce qu'elle n'y prouve pas.

### Section 8, décisions, discriminants et lien au benchmark

[Choix d'auteur] Rôle : relier chaque mécanisme repris, adapté, écarté ou différé à son objectif projeté, à son discriminant observable, à sa condition de falsification qualitative et à l'état daté du discriminant, non encore mesuré, mesuré conforme, mesuré non conforme ou réfuté, avec retour de l'état vers la ligne de décision sans réécriture de la relation historique.

[Fait documenté] L'inventaire des assertions projetées compte 414 assertions, dont 168 relevant du benchmark en mentions avec recouvrements et 31 sans discriminant imaginable en l'état, chacune avec l'ajout précis qui la rendrait falsifiable, de sorte que cette section rend la dette visible ligne par ligne au lieu de la laisser dans la prose.

### Section 9, limites, dette et journal des versions

[Choix d'auteur] Rôle : publier les limites par vue, les lignes incomplètes, sans mécanisme, sans décision, sans objectif ou sans discriminant, les cellules inconnues et leur raison, le taux d'accord du double codage quand il existe, et le journal daté des corrections du registre, car un registre sans journal dérive comme une page d'histoire non versionnée.

## Socle formel en quatre couches

[Inférence] Aucune méthode examinée ne structure à elle seule une généalogie complète, parce que l'annexe croise trois objets distincts, une matrice de couverture, un graphe de relations historiques et d'influence, et un registre de traçabilité entre énoncés, mécanismes et sources, et le socle combine donc quatre couches empruntées chacune à la méthode qui la fonde.

### Couche 1, registre de relations typées avec provenance

[Fait documenté] La discipline PROV apporte entités, agents, relations orientées et qualifiées, et la traçabilité d'ingénierie des exigences, normalisée par ISO/IEC/IEEE 29148:2018, exige des exigences identifiées et traçables vers leur source et leur vérification, avec traçabilité bidirectionnelle et analyse d'impact.

[Inférence] Cette couche est la source unique : entités versionnées, relations typées, provenance par arête, renvois bidirectionnels contrôlés entre énoncés du corps et lignes d'annexe, chaque vue publiée en dérivant avec son filtre nommé, ce qui rend les vues régénérables au lieu d'être tenues à la main.

[Inférence] Ce que cette couche ne peut pas porter est également net : une matrice pleine de liens peut être pleine de liens faux, la couverture des liens se contrôle mécaniquement, leur justesse reste un jugement relu, et le registre ne dit ni si un trait est couvert, ni si une reprise tient sa promesse.

### Couche 2, modèle de traits des constituants

[Fait documenté] Le modèle de traits apporte la hiérarchie des constituants, les sous-constituants obligatoires, optionnels et alternatifs, les contraintes d'inclusion et d'exclusion, et une sémantique de configurations valides réductible à la satisfaisabilité propositionnelle.

[Inférence] Cette couche fixe la granularité des lignes et la sémantique de partiel, et elle rend détectables les constituants mal découpés, traits morts qu'aucun langage ne peut couvrir par construction et fausses options qui ne varient jamais dans le corpus.

[Inférence] Ce que cette couche ne peut pas porter : elle structure le côté K7PL et ne dit rien des langages, rien de l'histoire, rien de la preuve, et son arbre de décomposition ne doit jamais être dessiné comme une filiation.

### Couche 3, contexte formel et matrice calculable

[Fait documenté] L'analyse formelle de concepts, introduite par Wille en 1982 et systématisée par Ganter et Wille en 1999, part d'un contexte formel, objets, attributs et relation d'incidence, définit les concepts comme paires extension et intension fermées par les opérateurs de dérivation, et établit que l'ensemble des concepts forme un treillis complet, avec une base canonique d'implications entre attributs, la base de Duquenne-Guigues.

[Fait documenté] Les contextes à valeurs multiples se ramènent au contexte binaire par mise à l'échelle conceptuelle, chaque valeur devenant un attribut dérivé selon un ordre déclaré, par exemple au moins partiel, exactement couvert, absent vérifié.

[Inférence] Cette couche rend la matrice calculable : familles de langages partageant un faisceau de constituants, implications entre constituants dans le corpus codé avec contre-exemples nommés quand l'implication tombe, constituants sans porteur, et vues filtrées par famille ou par axe quand le treillis total explose en nombre de concepts.

[Inférence] Ce que cette couche ne peut pas porter : le treillis ne sait rien de l'histoire, une implication dans le corpus n'est ni une descendance ni une causalité, et tout résultat dépend du choix des constituants et du codage, de sorte que chaque vue dérivée publie son contexte, son échelle et son filtre.

### Couche 4, vues dérivées et méthodes d'interrogation

[Inférence] La quatrième couche publie les vues, matrice par descendances, matrice par famille de constituants, vue par axe et conjonction, vue des écarts entre généalogies déclarée, tracée et énoncée, vue des rejets et contrastes, vue des lignes incomplètes, forêt des descendances, réseau des influences, treillis des parentés, chacune étiquetée objet formel, vue dérivée ou illustration, car une convention graphique peut être excellente pour lire et mauvaise pour conclure.

[Fait documenté] Les méthodes écartées du socle gardent un rôle d'interrogation : l'analyse qualitative comparée de Ragin, 1987, cherche par minimisation booléenne les combinaisons de conditions associées à un résultat, conditions nécessaires, suffisantes et configurations équifinales ; l'analyse morphologique de Zwicky, 1969, énumère l'espace combinatoire des configurations et rend visibles les cases vides ; la matrice de structure de conception de Steward, 1981, ordonne les dépendances entre éléments d'un même ensemble ; la décomposition en splits de Bandelt et Dress, 1992, et NeighborNet de Bryant et Moulton, 2004, rendent visibles les signaux contradictoires au lieu de les forcer dans un arbre.

[Inférence] Pour K7PL, l'analyse morphologique montre la case vide que la revendication de conjonction projette d'occuper, sans prouver ni son impossibilité ni sa valeur ; l'analyse qualitative comparée interroge les configurations du corpus, par exemple quelles combinaisons distinguent les langages tenant ensemble parallélisme et sûreté mémoire, en décrivant le corpus choisi et non l'espace des langages possibles ; la matrice de structure ordonne les dépendances entre constituants de K7PL eux-mêmes, où la conjonction crée des boucles, et non la matrice de couverture, rectangulaire et bipartite.

[Choix d'auteur] Adopter OWL et un raisonneur, ou un registre tabulaire typé avec contrôles mécaniques, reste un arbitrage de coût : le registre tabulaire donne types fermés, provenance, renvois contrôlés et régénération des vues sans la machinerie ontologique, et OWL devient pertinent si l'annexe doit être interrogée par des tiers ou fusionnée avec d'autres graphes.

## La matrice, lignes, colonnes et cellule en quatre champs

[Choix d'auteur] Les lignes sont les 80 constituants en 14 familles, architecture et couches, grades et modes, types et contraintes, effets, sessions, acteurs et jonctions, temps, mémoire, déductif, sémantique, compilation, macros et lecture, résilience et conjonctions transverses, chaque ligne portant identifiant stable, définition sourcée, couche ou axe, statut, nature et discriminant candidat.

[Choix d'auteur] Les colonnes sont les langages d'inspiration groupés par descendance, selon les onze familles du classement de la généalogie déclarée, texte, motifs et lecture ; DSL, données et formats ; systèmes et bas niveau ; logique, Datalog et requête ; Lisp, Scheme et macros ; ML, types dépendants et preuve ; concaténatif et pile ; tableaux, numérique et parallélisme de données ; objets, contrats et modules ; acteurs, concurrence et distribution ; réversibilité et contraintes, chaque colonne portant entité versionnée, palier et statut de trace.

[Inférence] Le regroupement des colonnes par descendance est une aide de lecture et non une affirmation : deux langages voisins en colonne partagent une famille historique ou déclarée, et la matrice ne prétend ni qu'ils se ressemblent sur les constituants, ni que le plus à gauche est le plus proche de K7PL, l'ordre des colonnes étant publié comme convention.

### Champ 1, couverture, échelle ordinale et états hors échelle

[Choix d'auteur] Couvert signifie que le langage source, dans la version ou la norme citée, réalise le constituant avec la même sémantique aux écarts déclarés près, chaque écart étant nommé dans la note, et le mécanisme relevant du langage lui-même ou de sa norme, non d'une bibliothèque tierce ni d'une discipline d'usage non vérifiée.

[Choix d'auteur] Partiel signifie que le langage réalise un sous-ensemble strict des sous-constituants obligatoires du modèle de traits, ou le constituant sous une restriction nommée, par exemple avec ramasse-miettes, avec comptage de références, sans parallélisme, par bibliothèque plutôt que par le langage, par extension optionnelle, ou avec une garantie plus faible, vérifiée dynamiquement là où K7PL projette une garantie statique, la restriction étant écrite dans la note et le lieu du mécanisme étant codé, natif, bibliothèque, outil externe ou expérimental.

[Choix d'auteur] Absent vérifié signifie qu'une source de référence au niveau de la règle de citation a été consultée, dans une version épinglée, et que le constituant n'y figure pas, absence datée et sourcée, jamais déduite d'un silence, d'une absence de trace dans le dépôt ou d'une page non lue.

[Choix d'auteur] Inconnu signifie cellule non codée, source non consultée, ou source au niveau requis introuvable, état par défaut de toute cellule nouvelle, qui ne se confond ni avec absent ni avec une cellule vide, la cellule vide valant erreur de saisie détectée par le contrôle automatique.

[Choix d'auteur] Non applicable signifie que le constituant n'a pas de sens dans le régime du langage, par exemple un constituant de compilation native pour un format de requête ou un constituant de session pour une notation de motifs, avec la raison écrite dans la note, afin que le non applicable ne serve pas à masquer un absent gênant.

[Fait documenté] Stevens, 1946, distingue échelles nominale, ordinale, d'intervalle et de rapport selon les transformations admissibles et les opérations licites, une échelle ordinale autorisant l'ordre et non les moyennes ni les écarts égaux supposés entre degrés.

[Inférence] Couvert, partiel et absent vérifié forment au mieux une échelle ordinale de couverture, et seulement si partiel est défini opératoirement comme ci-dessus, sinon trois étiquettes nominales déguisées en degré ; inconnu et non applicable sont hors échelle et sortent de toute agrégation de couverture.

### Champ 2, relation typée à K7PL

[Choix d'auteur] La relation dit le lien à K7PL indépendamment de la couverture, dans le vocabulaire fermé de la section 4, descendance historique attestée, influence déclarée par l'auteur, parenté de mécanisme, comparaison, rejet explicite, contraste, contemporanéité, chaque relation portant sa provenance, sa date relative à la décision et son statut de revendication, revendiquée, non revendiquée mais reconnue de l'extérieur, ou revendiquée puis écartée.

[Inférence] Un langage peut couvrir un constituant sans aucune influence sur K7PL, cas du témoin de contrôle et de la convergence, et influencer K7PL sur un constituant qu'il ne couvre que partiellement, cas fréquent de la phase de comparaison où le trait cherché était précisément incomplet chez la source ; l'échelle unique écraserait ces deux cas, qui sont parmi les plus informatifs de la matrice.

[Choix d'auteur] La comparaison de représentations intermédiaires déclarée par Cyprien entre le RTL de GCC et WAT illustre le type comparaison : ni descendance, ni influence simple, mais confrontation déclarée de deux formes textuelles de bas niveau, codée comme relation de comparaison avec ses deux références versionnées, GCC Internals chapitre RTL Representation et spécification WebAssembly.

### Champ 3, preuve graduée selon la règle norme ou article

[Choix d'auteur] La preuve grade la source qui porte la cellule, en cinq niveaux décroissants : norme ou standard ; article ou livre scientifique de référence ; manuel officiel versionné ; spécification d'auteur étiquetée comme telle ; déclaration d'auteur seule, chaque niveau portant référence précise, version épinglée et date de consultation.

[Fait documenté] Le lot des onze langages désambiguïsés par Cyprien mesure la gradation en pratique : trois normes citables sur onze, ed et sed par IEEE Std 1003.1-2024 vérifiée sur Open Group, Cypher seulement par procuration via ISO/IEC 39075:2024 GQL, Cypher lui-même n'étant pas normalisé et openCypher version 9 restant une spécification communautaire à nommer comme telle ; articles ou livres vérifiés pour Claire, DOI 10.1017/S1471068401001363, Janus, actes NACLP 1990 et DOI 10.1145/97945.97955, Oz, Van Roy et Haridi, MIT Press, 2004, Analytica, Morgan et Henrion, Cambridge, 1990 ; manuel officiel versionné pour ECL faute de standard ou d'article ; et trois cas sans standard ni article au sens strict, Tea, Red et RTL de GCC, où la meilleure source est un document d'auteur ou un manuel versionné à étiqueter.

[Inférence] Une cellule couvert sur déclaration seule et une cellule couvert sur norme ne portent pas la même revendication, et la vue dérivée peut filtrer par niveau de preuve, par exemple ne montrer que les cellules de niveau norme ou article pour une revendication de couverture comparative, les autres restant visibles dans la vue de dette.

[Choix d'auteur] Le dépôt et le site d'un langage ne portent aucune cellule de couverture ; ils peuvent attester l'état d'une implémentation à une date dans le protocole de benchmark, version, options, régime de ramasse-miettes ou de comptage, et cette attestation vit dans la fiche de discriminant, pas dans la preuve de généalogie.

### Champ 4, note d'écart

[Choix d'auteur] La note d'écart dit en une phrase ce que la cellule ne dit pas : restriction du partiel, lieu du mécanisme, garantie plus faible, version où le trait apparaît ou disparaît, écart sémantique assumé entre source et constituant K7PL, et décision K7PL quand elle existe, repris, adapté, écarté, différé, témoin de contraste ou sans décision.

[Inférence] La note est le champ qui empêche la matrice de devenir un tableau de pastilles : le prototype mémoire compte 23 cellules marquées d'une dépendance de version, d'extension, de régime optionnel ou de bibliothèque sur 96, et sans note ces dépendances se liraient comme des couvertures franches.

## Conjonctions, notations et interdiction d'agrégation en score

[Fait documenté] Quinze lignes candidates portent une revendication qui vit dans la composition, jugement germinal, sédimentation des couches, grade quadruplet, loi distributive graduée entre coeffects et effets, gestionnaire d'acteur pur, absence de blocage par dualité et acyclicité, acteur virtuel, sûreté spatiale sans GC ni RC lue par couche, isolation mémoire entre acteurs, monomorphisation sous budget de spécialisation, hygiène graduée, interface de macro comme jugement germinal, journal et rejeu déterministe, isolation de faute, et les trois lignes de conjonctions transverses, conjonction des trois axes, absence de triangle de compromis, acteur, session et jonction comme un seul régime.

[Choix d'auteur] Une ligne de conjonction se code comme ligne à part entière, et couvert y exige la composition dans un même régime du langage comparé, même version, même configuration, sans contournement hors langage, faute de quoi la cellule est partielle avec la composition manquante nommée, car additionner les couverts des composantes fabriquerait une couverture que la spec ne revendique pas, sa nouveauté déclarée étant la conjonction.

[Inférence] Le même piège vaut pour les notations, lecteur S-expressions à délimiteurs de couche et trains concaténatifs de couche 3, où un langage source sera presque toujours absent au sens de la forme et parfois couvert au sens du mécanisme sous-jacent, lecture préfixée ou composition point-free ; le codage sépare donc forme et mécanisme en deux sous-codes dans la note, sinon la matrice récompense la ressemblance typographique et punit les équivalents fonctionnels, biais inverse de celui des conjonctions.

[Choix d'auteur] Aucune agrégation en score n'est publiée : ni moyenne de couverture par langage, ni pourcentage de constituants couverts, ni classement des langages d'inspiration, ni score d'axe obtenu en additionnant des cellules, car l'échelle est ordinale, les lignes de conjonction ne sont pas additives avec leurs composantes, les cellules inconnues et non applicables sortent de l'échelle, et un score global cacherait exactement la question de la spec, quels constituants ne se retrouvent pas au même endroit.

[Inférence] Les agrégations licites sont les comptes par degré et par niveau de preuve, les médianes par famille quand l'ordre est défini, les implications entre constituants sur un sous-corpus nommé, les familles du treillis de concepts, les constituants dont tous les porteurs sont partiels, les constituants sans porteur au niveau de preuve retenu, et les cases morphologiques vides, chacune avec son filtre et son dénominateur publiés.

[Fait documenté] Plusieurs familles de constituants ne sont validées par aucun benchmark du noyau d'après le regroupement des discriminants, sémantique dans son entier, lois des grades, modes et zone, loi distributive des effets, dualité des sessions, modalités temporelles, abaissement gradué, hygiène graduée, et ces lignes restent dans la généalogie comme description sourcée marquée descriptive, sans promotion par voisinage avec une ligne mesurable de la même famille.

## Trois graphes à la place de l'arbre unique

[Fait documenté] La systématique phylogénétique de Hennig, 1966, fonde la classification sur les caractères partagés dérivés en distinguant homologie, ressemblance par descendance, et homoplasie, ressemblance par convergence ou réversion, et un système de splits compatibles équivaut à un arbre pendant qu'un système incompatible exige un réseau.

[Inférence] Les langages de programmation violent les hypothèses biologiques de l'arbre, emprunt horizontal massif, conception délibérée, auteur unique lisant des dizaines de langages pendant des années, ce qui rend l'arbre unique structurellement faux pour K7PL et le réseau réticulé structurellement honnête ; trois graphes coexistent donc, sans fusion.

### Graphe 1, forêt des descendances historiques attestées

[Choix d'auteur] Nœuds : les entités sources versionnées. Arêtes : descendance historique attestée seulement, reprise de code, fork, dialecte, version, standard successeur, implémentation dérivée, chaque arête sourcée au niveau norme, article ou documentation de conception datée. Forme : une forêt, plusieurs racines, aucun parent forcé.

[Inférence] Ce graphe peut affirmer des filiations entre langages sources, par exemple Lisp vers Scheme vers Racket, SNOBOL vers Icon vers Unicon, Perl 6 vers Raku sous son nom actuel, et il ne peut rien affirmer sur K7PL, qui n'y figure pas comme descendant sauf dérivation matérielle documentée d'un composant.

### Graphe 2, réseau des influences vers K7PL

[Choix d'auteur] Nœuds : entités sources, constituants de K7PL et énoncés porteurs. Arêtes : influence déclarée, parenté de mécanisme, comparaison, rejet explicite et contraste, typées, orientées, datées, avec provenance et statut de revendication, entrées multiples assumées, un constituant pouvant recevoir dix arêtes de types différents.

[Inférence] Ce graphe peut affirmer ce que l'auteur déclare avoir lu, cherché, repris, adapté ou écarté, mécanisme par mécanisme, et il ne peut affirmer ni transmission prouvée quand la preuve est une déclaration rétrospective, ni couverture du constituant par la source, qui relève de la matrice.

### Graphe 3, treillis dérivé des parentés de traits

[Choix d'auteur] Nœuds : concepts formels du contexte langages contre constituants mis à l'échelle, ou splits du réseau de proximités quand une distance entre langages est définie et publiée avec ses décisions de codage. Arêtes : ordre du treillis ou splits, calculées depuis la matrice, jamais dessinées à la main.

[Inférence] Ce graphe peut affirmer des parentés de traits dans le corpus codé, faisceaux partagés, implications, convergences, constituants isolés, et il ne peut affirmer aucune filiation, aucune influence et aucune causalité, la ressemblance de trait ne prouvant pas la descendance ; un réseau de proximités sur codages fragiles donne une image précise d'un jugement imprécis, risque étiqueté sur la figure même avec son contexte et son niveau de preuve minimal.

[Choix d'auteur] Toute figure publiée nomme son graphe, ses types d'arêtes inclus, son palier, son filtre de preuve et sa date d'extraction, et aucune figure ne mélange les trois graphes, car une flèche de descendance, une flèche d'influence déclarée et une arête de treillis n'ont ni la même preuve ni le même sens.

## Prototype mémoire, comptes et biais nommés

[Fait documenté] Le prototype code la famille mémoire, huit constituants, arènes et offsets teintés, capacités et révocation par génération, sûreté spatiale sans GC ni RC par couche, partage gradué et comptage résiduel, destinations et trous, analyse amortie et potentiel, modèles mémoire faibles, isolation mémoire entre acteurs, contre douze langages de descendances variées, Rust, Pony, Erlang, OCaml, Haskell, Ada, Chapel, Zig, Granule, Carp, Oberon et Eiffel, chaque cellule justifiée et sourcée dans le rapport de prototype.

[Fait documenté] La répartition comptée sur la matrice du prototype est couvert 6 cellules, partiel 41, absent 36, inconnu 13, total 96 cellules, dont 23 marquées d'une dépendance de version, d'extension, de régime optionnel ou de bibliothèque nommée dans la justification.

[Inférence] Le grain tient sur cette famille : huit lignes se codent sans doublon massif, les inconnus se concentrent là où la règle de citation mord, Carp avec ses huit cellules inconnues faute d'article, de norme ou d'ouvrage de référence repéré, et Chapel en régime non tranché par la source retenue, ce qui éprouve la règle de citation autant que le grain des constituants.

[Inférence] Les partiels dominent, 41 cellules sur 96, et ce compte dit que l'échelle à trois degrés écrase une distinction utile entre mécanisme du langage, régime optionnel, patron de bibliothèque et preuve externe ; la cellule en quatre champs, avec lieu du mécanisme dans la note, rend cette distinction lisible sans multiplier les degrés de couverture.

[Fait documenté] La confrontation Pony est le point de contrôle du prototype : la lecture de Pony sans ramasse-miettes, présente dans la spec, est contredite par ORCA, collecteur concurrent par acteur fondé sur propriété et comptage de références, DOI 10.1145/3133896, les capacités rendant le protocole concurrent et le passage sans copie possibles sans supprimer le collecteur, de sorte que Pony code absent sur la sûreté sans GC ni RC, partiel sur le partage et le comptage, et couvert sur l'isolation mémoire entre acteurs.

[Inférence] Les biais du prototype sont nommés avant généralisation : la ligne sûreté sans GC ni RC pénalise par construction ramasse-miettes et comptage même à sûreté spatiale forte, la ligne partage gradué peut récompenser le même comptage résiduel, la ligne isolation favorise les modèles d'acteurs à copie ou à collecteur par acteur, et la ligne analyse amortie ressort presque toujours absente car elle relève d'une preuve externe plutôt que d'un mécanisme du langage, ce qui demande une décision sur le niveau visé, langage, bibliothèque vérifiée ou discipline de preuve.

[Inférence] Aucune cellule du prototype ne mesure coût, latence ou débit, et la matrice de généalogie ne remplace donc aucun discriminant de benchmark ; elle dit où un mécanisme existe, sous quelle forme et avec quelle preuve, pendant que le benchmark dit ce que la reprise coûte et tient sur charges communes.

## Coût de codage, vues par famille, pilote et double codage

[Inférence] L'extrapolation du prototype donne l'ordre de grandeur qui commande la stratégie : 80 constituants contre les 65 noms déclarés font 5 200 cellules, contre les 177 entités du registre des langages invoqués plus de 14 000 cellules, chacune demandant source au niveau norme ou article, version épinglée, relation typée et note d'écart, ce qui exclut un codage exhaustif uniforme et plaide pour des paliers.

[Choix d'auteur] La stratégie de codage proposée est donc différenciée : codage complet en quatre champs sur les familles discriminantes, acteurs et jonctions, mémoire, déductif, résilience, compilation pour les coûts, et sur les lignes de conjonctions transverses ; codage descriptif allégé, couverture et preuve sans discriminant, sur les familles que le benchmark ne valide pas du noyau, sémantique, lois des grades, modalités temporelles ; registre de mentions, identité et relation sans cellule, pour la périphérie déclarée sans trace.

[Choix d'auteur] Les vues publiées suivent les familles : une vue par famille de constituants contre les colonnes du noyau profond, une vue par descendance contre les constituants discriminants, une vue par axe et conjonction, et la vue de dette, cellules inconnues, lignes incomplètes, preuves faibles, chacune avec filtre, palier, niveau de preuve minimal et date d'extraction, la matrice totale restant un objet de registre interrogeable et non une planche imprimée.

[Choix d'auteur] Le pilote précède tout déploiement : un chapitre ou une famille dense et bornée, par exemple la famille mémoire déjà prototypée étendue aux colonnes du noyau, critères écrits avant, zéro mention perdue, zéro renvoi rompu dans les deux sens, aucune ligne de mécanisme repris sans objectif ni discriminant, relecture du corps sans accès à l'annexe, et mesure du temps par cellule complète pour dimensionner les lots suivants au lieu de le postuler.

[Fait documenté] Le kappa de Cohen, 1960, mesure l'accord entre deux codeurs sur catégories nominales corrigé de l'accord attendu au hasard, le kappa pondéré de Cohen, 1968, étend la mesure aux désaccords gradués sur échelle ordinale, et l'alpha de Krippendorff généralise à plusieurs codeurs, données manquantes et métriques variées.

[Inférence] Le codage cellule par cellule est un jugement d'expert, donc sa fiabilité se mesure : double codage indépendant sur un échantillon de cellules couvrant familles et niveaux de preuve, kappa pondéré publié avec la matrice de confusion entre couvert, partiel, absent, inconnu et non applicable, et révision des définitions opératoires là où les désaccords se concentrent, avant généralisation.

[Inférence] Sans double codage, l'annexe déclare honnêtement un codage d'auteur unique, recevable pour une généalogie déclarée et insuffisant pour une revendication de couverture comparative ; avec double codage, une objection de relecteur sur la subjectivité des partiels devient un nombre connu et une définition révisable.

[Choix d'auteur] La migration des mentions hors du corps suit la séquence déjà proposée, gel et inventaire, pilote, registre avant sortie, mécanismes par axe, sortie chapitre par chapitre avec contrôle de non-perte, préface et vues en dernier, et aucune mention ne part du corps avant que sa ligne satisfasse la règle de sortie, relation typée avec provenance, décision explicite quand un mécanisme est en jeu, renvoi bidirectionnel contrôlé, objectif et discriminant quand le mécanisme est repris.

## Lien au benchmark, de la cellule au discriminant

[Choix d'auteur] La chaîne de validation tient en quatre maillons navigables dans les deux sens : cellule de matrice, couverture, relation, preuve et note ; décision K7PL attachée au constituant, repris, adapté, écarté, différé ou témoin ; objectif projeté et discriminant observable avec condition de falsification écrite avant mesure ; état daté du discriminant revenant dans la ligne de décision sans réécrire la relation historique.

[Inférence] La cellule choisit le comparatif, pas le seuil : un langage couvrant un constituant au niveau norme ou article, avec relation d'influence déclarée, est un candidat de comparatif local sur ce constituant ; un langage couvrant plusieurs familles dans un même régime, Pony pour acteurs et isolation, Rust pour mémoire et compilation, Erlang et LFE pour supervision et reprise, est un candidat de benchmark d'ensemble sur les axes concernés, son biais de ramasse-miettes ou de comptage étant déclaré dans la cellule avant toute mesure.

[Fait documenté] Aucun des dispositifs de benchmark examinés dans le chantier ne mesure la résilience durable, l'isolation ni la mémoire sans GC ni RC, et aucun des quatorze témoins Lisp, OCaml et Haskell examinés ne fournit d'exécution durable intégrée, de sorte que les discriminants de conjonction, charges communes tenant performance parallèle, mémoire sans GC ni RC et reprise ensemble, sont à construire et non à reprendre d'une suite existante.

[Choix d'auteur] L'ordre du chantier reste méthode, discriminants, seuils et langages : la présente structure fixe où les discriminants s'attachent, cellule, constituant, conjonction, et ne fixe ni seuil chiffré ni comparateur final, les candidats nommés ici valant comme lecture de la matrice et non comme arbitrage.

[Inférence] Un discriminant non conforme rouvre la décision attachée au mécanisme, reprise révisée, objectif reformulé ou écart assumé, pendant que la relation historique reste inscrite comme fait distinct ; un discriminant conforme ne prouve ni la descendance ni la couverture, il établit que la reprise tient sa promesse sur la charge mesurée, dans les bornes du protocole.

## Arbitrages d'auteur en choix contrastés

[Choix d'auteur] Arbitrage 1, généalogie déclarée sans trace : inclure les 32 noms en déclaration seule, étiquetés déclaration d'auteur datée avec trait en hypothèse à valider, ce qui porte la phase de comparaison dans le dossier et expose ses zones sans preuve, contre limiter l'annexe aux filiations tracées dans la spec ou hors spec, registre plus propre et plus court, mais perte du témoignage qui motive une partie des mécanismes, famille texte et motifs en tête.

[Choix d'auteur] Arbitrage 2, lieu de l'annexe : annexe dans la spec, versionnée au rythme du corps et renvois internes contrôlables dans la même chaîne, au prix d'un document normatif alourdi et d'un statut informatif à défendre ligne par ligne, contre document compagnon séparé, corps plus léger et annexe réécrivable sans toucher aux règles, au prix d'une traçabilité éclatée et d'un risque de dérive de versions.

[Choix d'auteur] Arbitrage 3, graphes publiés : les trois graphes séparés, forêt des descendances, réseau des influences, treillis dérivé, fidélité maximale et lecture plus exigeante, contre matrice seule sans figure, coût minimal et perte de la porte d'entrée visuelle, contre arbre de synthèse unique, lisible en un coup d'œil et structurellement faux pour une conception par recombinaison.

[Choix d'auteur] Arbitrage 4, granularité des lignes : 80 constituants en 14 familles comme proposé, grain éprouvé sur la famille mémoire, contre grain plus fin proche des 414 assertions, matrice illisible et coût de codage multiplié, contre grain plus grossier par axe, matrice lisible et emprunts indistinguables des mécanismes voisins.

[Choix d'auteur] Arbitrage 5, profondeur de codage : codage complet sur les familles discriminantes et les conjonctions, descriptif allégé ailleurs, registre de mentions en périphérie, coût tenable et dette visible, contre codage uniforme des 5 200 cellules des noms déclarés, exhaustivité promise et gel probable, contre codage du seul noyau profond, rapide et muet sur la généalogie déclarée.

[Choix d'auteur] Arbitrage 6, vocabulaire des relations : socle fermé de sept types, descendance attestée, influence déclarée, parenté de mécanisme, comparaison, rejet explicite, contraste, contemporanéité, simple à appliquer constamment, contre vocabulaire étendu ajoutant convergence, opposition et mention sans relation revendiquée, plus fidèle aux cas réels et plus coûteux à tenir sans dérive.

[Choix d'auteur] Arbitrage 7, unité des colonnes : entité versionnée, dialecte, version, bibliothèque et runtime en lignes propres quand la garantie change, exactitude des cellules et comptes inflationnistes, contre langage entier avec version en attribut, comptes lisibles et cellules fausses à certaines dates.

[Choix d'auteur] Arbitrage 8, parentés non revendiquées : colonne de statut explicite, revendiquée, non revendiquée mais reconnue de l'extérieur, revendiquée puis écartée, annexe exposée à des lectures contestables mais datées et sourcées, contre registre limité aux filiations assumées, plus sûr en revendication et reproduisant le silence des récits de concepteurs.

[Choix d'auteur] Arbitrage 9, fiabilité du codage : double codage indépendant sur échantillon avec kappa pondéré publié, définitions opératoires révisées là où les désaccords se concentrent, contre codage d'auteur unique déclaré comme tel, plus rapide et insuffisant pour une revendication de couverture comparative.

[Choix d'auteur] Arbitrage 10, régime des données : registre tabulaire typé versionné dans le dépôt avec contrôles mécaniques et vues régénérées, contre ontologie OWL avec raisonneur, interrogation par des tiers et fusion de graphes au prix de la machinerie, contre document rédigé et figé par édition, citation stable et dérive entre éditions.

[Choix d'auteur] Arbitrage 11, conséquence d'un discriminant non conforme : réouverture automatique de la décision attachée au mécanisme, relation historique inchangée, contre maintien avec justification révisée et nouvel objectif daté, le benchmark gardant dans les deux cas son statut d'assertion ultime plutôt que de commentaire d'annexe.

[Choix d'auteur] Arbitrage 12, niveau visé des lignes de preuve : constituants de preuve externe, analyse amortie, préservation, équivalences observationnelles, codés comme mécanismes du langage quand une bibliothèque vérifiée les porte, contre lignes marquées descriptives hors matrice de couverture, matrice plus courte et perte du lien entre généalogie et démonstration.

## Limites

[Fait documenté] La présente structure synthétise six documents à la tête 915c6d6c de la PR #352 ou à la date du 27 décembre 2026, méthodes formelles, constituants et prototype, précédents, généalogie déclarée, références normatives et proposition d'annexe, sans vérification primaire nouvelle, sans mesure exécutée et sans modification au dépôt.

[Fait documenté] Les comptes repris mesurent des règles autant que des champs : 80 constituants candidats non arbitrés, identifiants candidats non encore stables au sens d'un registre tenu, définitions sourcées par un ancrage principal, statuts lus sur #352 pour la spec et sur main pour l'inventaire antérieur, discriminants représentatifs non exhaustifs, prototype limité à une famille et douze langages sous règle de citation stricte produisant des inconnus là où une source faible trancherait.

[Inférence] Le coût réel du codage, temps par cellule complète, taux d'accord entre codeurs, nombre de concepts du treillis par vue, reste inconnu avant pilote, et c'est lui qui décidera de la granularité tenable, du palier du noyau profond et de la part des 5 200 cellules effectivement codées en quatre champs.

[Inférence] La transposabilité à Verso, annotations attachées aux énoncés, renvois stables, contrôle automatique des liens dans la chaîne, est raisonnée à partir des propriétés connues de l'outil et des précédents Ada et Rust, sans démonstration sur le dépôt K7PL, le pilote étant l'étape qui transforme cette inférence en fait ou la réfute à coût borné.

[Inférence] Les méthodes formelles citées le sont pour leur acte fondateur et leur sémantique, analyse formelle de concepts, modèles de traits, cladistique et splits, analyse qualitative comparée, analyse morphologique, échelles de mesure et kappa, sans revue des développements ultérieurs de chaque domaine, et aucune ne valide à elle seule un codage de cellule, qui reste un jugement sourcé et relu.

[Choix d'auteur] Le schéma de sections, les vocabulaires fermés, les définitions opératoires de couvert, partiel, absent vérifié, inconnu et non applicable, les paliers et la stratégie de vues restent candidats jusqu'aux arbitrages ci-dessus, aucun comparateur n'est arrêté, aucun seuil n'est proposé, et la question de fond demeure d'auteur : la généalogie de lecture, de texte et de logique entre-t-elle dans le dossier par l'annexe, auquel cas ses comparatifs locaux valident des assertions écrites et rattachées, ou reste-t-elle à la déclaration et au wiki, auquel cas ses langages sont des témoins extérieurs assumés.
