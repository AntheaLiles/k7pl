-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
--
-- SPDX-License-Identifier: CC-BY-4.0

-- Converted from the Org-mode manuscript by scripts/org2verso/convert.py. From the commit that
-- introduces this file on, the Verso source is the source of truth: edit it directly.

import VersoManual
import SpecExt

open Verso.Genre Manual
open SpecExt

set_option linter.unusedVariables false

#doc (Manual) "Modèles de mémoire" =>
%%%
file := "c4-modeles-de-memoire"
tag := "c4-modeles-de-memoire"
%%%

{label "sec:c4-modeles-de-memoire"}

Le chapitre 1 (§{num "sec:c1-postulats"}[]) a posé que l'absence de course à la donnée et la sûreté mémoire se déduisent
de l'absence de diagonale dans _C_, sans le démontrer. C'est ici que la démonstration a son lieu, puisque les deux
objets qu'elle met en jeu (la fibrille et l'arène) viennent d'être construits. La capacité d'écriture
$`\mathsf{WriteCap}(r)` est une ressource linéaire au sens du chapitre 3 (§{num "sec:c3-le-systeme-gradue"}[]), et
l'énoncé n'emploie de son grade que le caractère linéaire.

Un modèle dénotationnel existe pour cette discipline. Il est situé ici plutôt qu'adopté. Un _espace de capacité_ est un
ensemble muni d'une relation de poids qui assigne à chaque valeur les ensembles de capacités qu'elle peut détenir. Un
morphisme y est une fonction qui préserve les poids, et ses auteurs établissent que ce sont précisément les fonctions
sûres du point de vue des capacités, sans accès non autorisé ni autorité ambiante
{cite "choudhuryRecoveringPurityComonads2020"}[]. Ce modèle valide la discipline que ce document emploie, non son
énoncé : son objet est la permission de produire un effet, quand celui du théorème est la disjonction de régions. Et il
sert un système qui recouvre la pureté depuis un ambiant impur, direction que ce document écarte ; l'adopter comme
sémantique importerait la lecture relative de la pureté qu'il refuse.

::::theorem (label := "thm:surete_spatiale") (level := "langage") (role := "theorem") (state := "under-review") (evidence := "proofsketch") (scope := "memory-safety")
:::title
sûreté spatiale par capacités linéaires
:::

:::statement +titled
Impossibilité de mutation concurrente

Soient $`t_1` et $`t_2` deux membres du multi-ensemble de calculs, composés par la règle {sc}[Par]
(§{num "sec:g-parallelisme"}[]) et donc sous des contextes _additionnés_, $`\Delta_1 + \Delta_2`. On suppose (H1)
l'_unicité d'introduction_ : la règle d'introduction de $`\mathsf{WriteCap}(r)` consomme linéairement l'arène ou le
segment dont elle découpe $`r`, de sorte qu'au plus une capacité d'écriture par région est dérivable en contexte clos ;
(H2) la _portée_ : deux capacités de $`\mathsf{Range}` disjoints ne dénotent pas la même région (arithmétique
d'intervalles, déchargeable par le solveur) ; et (H3) le respect du sens d'imbrication des délimiteurs du chapitre 5,
qui interdit à une valeur cartésienne de capturer une capacité linéaire. Soit $`\mathsf{WriteCap}(r)` une capacité
d'écriture sur une région d'arène $`r`. Si $`\Delta_1 \vdash t_1 : \mathsf{WriteCap}(r) \multimap \mathsf{Unit}`, alors
il n'existe aucun terme $`t_2'` tel que $`\Delta_2 \vdash t_2' : \mathsf{WriteCap}(r) \multimap \tau`, quel que soit
$`\tau` : aucune opération mutante sur $`r` n'est typable sous $`\Delta_2`.
:::

:::proofsketch
Instance du lemme de capacité (chapitre 2, §{num "sec:c2-six-schemas-de-metatheorie"}[], théorème
{num "thm:lemme_capacite"}[]), la ressource étant la région $`r` et la capacité $`\mathsf{WriteCap}(r)`. L'absence de
diagonale interdit de _dupliquer_ une capacité donnée ; elle n'interdit pas d'en _introduire deux_ pour la même région,
et c'est (H1) qui l'exclut, (H2) ramenant la disjonction des régions à celle des intervalles. Sans (H1), une primitive
`alloc_range` non linéaire en son arène produirait deux capacités distinctes pour la même région : le théorème tiendrait
pour chacune et tomberait pour le couple.

Considérons le cas d'une seule arène découpée avant la fourche. Supposons qu'à chaque segment final corresponde
une seule liaison, que la somme des usages de cette liaison dans les branches soit au plus $`1` et qu'écrire
exige un usage entier de $`1`. Une même liaison ne peut alors autoriser deux branches à écrire, car leur somme
serait au moins $`2`. La disjonction des segments exclut le cas de deux liaisons différentes sur une même cellule.
Si les droits de chaque branche ne peuvent ensuite que décroître et si toute écriture exige le droit correspondant,
une induction sur les pas de chaque branche ramène toute écriture à un droit détenu lors de la fourche. On obtient
ainsi la disjonction des supports d'écriture. La règle {sc}[Par] donne la somme des contextes. Il reste à dériver
la borne, la correspondance avec les segments et la discipline des pas à partir du système de types.
:::

:::note
_Obligation ouverte._ La conclusion reste conditionnelle à H1, que ce bloc suppose sans la décharger. H1 est attendue de
la loi unique d'introduction, dont le cas de l'élimination de l'arène n'est pas écrit : tant qu'il ne l'est pas, H1 doit
être établie indépendamment ou conservée comme hypothèse, sans justification circulaire. H2 et H3 restent des prémisses
distinctes, et aucune ne remplace H1.

Une seconde obligation concerne la forme de l'énoncé. Le type d'une fonction qui attend une capacité en argument
ne garantit pas sa possession. Dans la dérivation de l'identité (formule {num "eq:derivation-identite"}[]),
prendre $`V = \mathsf{Cap}\;\rho` donne une abstraction typée en contexte vide. C'est l'application à une valeur qui
requiert l'argument. Cette identité restitue la capacité et n'effectue aucune mutation. Elle suffit à montrer la
limite de l'inférence qui passe du type de la flèche à la possession de la capacité. De plus, {sc}[Par] compose
des calculs de type $`F_{\varepsilon}V`. Pour conclure sur leurs écritures, il reste à relier la capacité de segment
de la grammaire à $`\mathsf{WriteCap}(r)`, à préciser quelle transition exige le droit d'écrire et à établir que
deux branches ne peuvent obtenir ce droit sur la même cellule pendant la fourche.
:::
::::
L'hypothèse H3 concerne l'imbrication des fragments. Même sous H1 et H2, la preuve doit exclure qu'une capacité
passe dans un contexte où sa duplication est licite. La couche 3 admet la contraction. Si une valeur cartésienne
pouvait capturer une capacité linéaire, sa duplication en couche 3 dupliquerait la ressource et
l'énoncé tomberait. La logique adjointe donne le contre-exemple sous forme courte et la parade avec : c'est la
déclaration d'indépendance entre modes, sans laquelle la contraction du mode le plus permissif fuit vers le mode le plus
contraint {cite "PCPR18AdjointLogic"}[]. Le chapitre 5 (§{num "sec:c5-s-expressions-universelles"}[]) justifie le sens
unique d'imbrication des délimiteurs par l'inclusion des contextes ; ce qu'il ne montre pas est ce qui casse dans
l'autre sens, et c'est ce théorème.

La disjonction des écritures ne règle pas à elle seule les conflits entre une lecture et une écriture.
L'absence de course exigée par P4
demande de préciser quelles écritures une lecture peut observer pendant la fourche.
L'implantation doit respecter cette politique. La sûreté mémoire de P3 exige aussi que les accès
portent sur des régions encore vivantes.

Le modèle fini `K7PLMemoryCapabilities` distingue la région, fixe, du titulaire du droit, qui peut changer.
Dans le profil `TLA07-CapabilityLifetime`, TLC vérifie `AuthorizedWrite` avant chaque écriture possible.
La capacité doit rester valide, sans révocation passée, sur un emplacement actif de même génération.
Seul le titulaire courant peut écrire dans les cellules de cette capacité.
Le transfert autorise une écriture du destinataire sans déplacer la région.
Sur une copie du modèle, conserver le droit du titulaire initial après transfert contredit l'invariant.
Une autre copie échoue dès l'octroi si l'écriture peut viser la cellule voisine.
Ce contrôle se limite à deux fibrilles et deux cellules disjointes sur un emplacement à deux générations.
La préservation des droits au découpage puis à la réunion des régions reste ouverte.

::::proposition (label := "thm:introduction_unique") (level := "langage") (role := "proposition") (state := "under-review") (evidence := "proofsketch") (scope := "memory-safety")
:::title
loi unique d'introduction des ressources d'écriture
:::

:::statement +titled
Une ressource d'écriture est introduite au plus une fois par région, sous une mesure strictement décroissante

Dans un contexte clos, la règle d'introduction d'une ressource d'écriture (capacité sur un segment d'arène, destination,
grade linéaire) consomme linéairement l'objet qu'elle découpe, et son indice (taille du segment, âge $`k` de
$`\mathsf{Lin}_k`, taille de l'arène) décroît strictement. Il en résulte : (a) au plus une capacité d'écriture par
région est dérivable (hypothèse H1 du théorème {num "thm:surete_spatiale"}[]) ; (b) les destinations ne forment pas de
cycle ; (c) la construction d'une arène termine.
:::

:::proofsketch
Les trois conséquences sont une seule loi lue sur trois objets. La consommation linéaire de l'objet découpé interdit
de le redécouper. La décroissance stricte de l'indice interdit qu'une capacité redevienne l'ancêtre de la
région qui la porte, d'où l'absence de cycle ; elle est enfin la mesure qui fonde la terminaison des catamorphismes
(chapitre 3, §{num "sec:c3-le-systeme-gradue"}[]). Pour la découpe, deux sous-intervalles fermés d'une même arène
sont disjoints lorsque la dernière cellule de l'un précède strictement la première de l'autre. Si l'on part
d'une capacité unique et que {sc}[Slice]
(§{num "sec:g-regles"}[]) la remplace à chaque découpe par deux capacités sur des segments disjoints qui la
recouvrent, aucune cellule ne relève de deux feuilles de cet arbre. Reste à montrer que l'arbre décrit
toutes les capacités vivantes et que les indices de cellules décrivent fidèlement les emplacements accessibles.
La linéarité de l'élimination de l'arène est nécessaire pour exclure deux racines sur les mêmes cellules.
:::

:::note
_Obligation ouverte._ Le bloc réunit trois conclusions (unicité par région, absence de cycle des destinations,
terminaison de la construction d'une arène) dont les mesures et les obligations diffèrent ; elles sont à suivre
séparément. Le cas de l'élimination de l'arène reste à écrire, et H1 en dépend : la sûreté spatiale ne peut pas
s'appuyer sur ce bloc tant qu'il manque.
:::
::::
Une écriture suivie d'une panne avant son inscription durable peut être rejouée sur le même emplacement.
La reprise doit relier le contenu, l'identité de la génération d'arène et la décharge de l'obligation.
Une publication atomique exige une preuve de cohérence. Un rejeu idempotent peut répéter une écriture physique.
Retrouver la même valeur ne prouve alors ni l'unicité de l'écriture ni l'égalité du journal complet.

La hiérarchie suivante décline l'objectif d'effacement des grades (§{num "sec:c3-le-systeme-gradue"}[]).
K7PL vise la sûreté mémoire sans ramasse-miettes ni comptage de références, même local et non atomique.
Pour chaque niveau, la preuve doit préciser qui peut réutiliser le stockage et à quel moment.
En particulier, l'immuabilité du graphe canonique interdit sa mutation sans établir la fin de ses lectures.
Une rotation du journal doit préserver les objets encore accessibles depuis un message ou un état de reprise.

::::k7table (label := "tab:memoire") (align := "lZ{0.69}Z{1.31}ll")
:::caption
Les sept niveaux de gestion mémoire de K7PL
:::

:::table +header
* * Niveau
  * Mécanisme
  * Usage
  * Couche
  * Coût
* * 1
  * Pointeurs tagués
  * Encodage direct des scalaires dans le mot machine
  * L2/L3
  * $`O(1)`
* * 2
  * Allocation sur la pile
  * Liaisons locales non-échapantes
  * L3
  * $`O(1)`
* * 3
  * Régions scopées
  * Arènes temporaires bornées par un grade $`r`
  * L2/L3
  * $`O(1)`
* * 4
  * Tas avec ownership
  * Données mutables (transfert linéaire/affin)
  * L2
  * $`O(1)` amorti
* * 5
  * Déduplication canonique
  * Graphes immuables partagés (hash-consing BLAKE3)
  * L1
  * $`O(1)`
* * 6
  * Arènes linéaires contiguës
  * Données SoA pour ECS
  * L1
  * $`O(1)`
* * 7
  * Mémoire linéaire WAT
  * Interfaçage physique brut (FFI, DMA)
  * L1
  * $`O(1)`
:::
::::

Le cinquième régime appelle une précision que le tableau ne peut pas porter, et dont la réponse n'est pas indifférente.
La déduplication canonique est un partage de graphe ; reste à dire si ce partage est _observable_ depuis le langage. La
question n'est pas oiseuse : observer que deux sous-termes sont le _même objet_, et non seulement égaux, c'est observer
la représentation et non la valeur, et toute solution directe y perd la transparence référentielle
{cite "gillTypesafeObservableSharing"}[].

Deux réponses sont possibles. K7PL retient la première : le partage n'est pas observable, la déduplication est une
propriété de la représentation et rien du langage ne permet de la constater, de sorte que la transparence est préservée
sans condition. La seconde réponse resterait ouverte si le besoin s'en faisait sentir : rendre le partage observable
_sous une modalité_, la transparence étant alors préservée partout où la modalité est absente. C'est une possibilité que
les grades donnent et que la littérature citée, qui n'en a pas, ne pouvait pas envisager.

Deux travaux plus récents rendent cette seconde voie moins spéculative. L'un traite le partage et la mutation par des
_coeffets_, c'est-à-dire par l'appareil même de ce document {cite "bianchiniCoeffectsSharingMutation2022"}[]~; l'autre
établit que le partage _maximal_ se décide, ce qui borne ce qu'un compilateur peut promettre
{cite "grabmayerMaximalSharingLam"}[]. Ce chapitre n'emprunte ni l'un ni l'autre (son choix reste que le partage n'est
pas observable), mais l'ouverture qu'il laisse n'est pas une porte sur du vide.


# Profil de représentation Π et portée des garanties concrètes

Une revendication concernant une exécution concrète doit être indexée par un profil Π versionné comprenant au minimum la
révision normative et la formalisation, la chaîne de compilation et d'exécution, la représentation et l'ABI visées,
l'architecture et les paramètres matériels pertinents, les options effectives et les hypothèses sur les sources de
non-déterminisme. Un profil documente les conditions de la revendication ; il ne constitue pas à lui seul une preuve de
conformité.

La sûreté abstraite sous H1/H2/H3, la conformité d'une représentation concrète, l'égalité bit-à-bit, la reproductibilité
`E_repro` et les garanties ABI restent des propriétés distinctes. Aucun résultat sur les règles abstraites ni aucune
compilation réussie ne permet de promouvoir une de ces garanties concrètes en résultat général sans une correspondance
et une preuve propres au profil Π visé.
