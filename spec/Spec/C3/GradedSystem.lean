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

#doc (Manual) "Le système gradué" =>
%%%
file := "c3-le-systeme-gradue"
tag := "c3-le-systeme-gradue"
%%%

{label "sec:c3-le-systeme-gradue"}

Dans la logique linéaire de Girard, l'exponentielle autorise affaiblissement et contraction
{cite "girardLinearLogic1987"}[].
Ghica et Smith quantifient la demande dans un semi-anneau {cite "ghicaBoundedLinearTypes2014"}[].
L'application multiplie les demandes de l'argument et la contraction additionne celles des copies.

_Ressources et différentiation._ Dès 1993, Boudol associe aux arguments une multiplicité explicite
{cite "boudolMultiplicities1993"}[].
Ehrhard et Regnier introduisent en 2003 une dérivation qui produit des sommes formelles de termes
{cite "ehrhardDifferentialLambda2003"}[].
Dans la présentation de Dominici et ses coauteurs, un argument est un multiensemble de ressources
{cite "dominiciStandardization2012"}[].
Les multiensembles $`[2,5]` et $`[2,2]` ont le même cardinal et offrent des valeurs différentes.
Remplacer une seule occurrence de $`x` dans $`y[x][x]` par $`u` donne $`y[u][x]+y[x][u]`.
La somme garde les deux positions, même si les termes coïncident et que les coefficients sont naturels.
Un grade de demande deux oublie ces positions. Une jointure de branches exclusives peut même valoir un.

Dans l'exemple différentiel d'Ehrhard et Regnier, $`x,u:A\to A` et $`y:A` donnent deux contributions.
La dérivée de $`x(x(y))` par rapport à $`x` dans la direction $`u` est
$`u(x(y))+(D_1 x\cdot u(y))(x(y))`.
Le second terme distingue la direction linéaire de l'argument ordinaire conservé au point de base.

_Comparaison propre à K7PL._ Sur les réels, prenons $`x(z)=az` et $`u(z)=hz`.
La valeur est $`a^2y` et la variation au premier ordre vaut $`2ahy`.
La variation exacte ajoute $`h^2y`. Pour $`a=0` et $`h=y=1`, la première est nulle et la seconde vaut un.
Si $`|a|` et $`|a+h|` sont majorés par $`R`, la variation absolue est majorée par $`2R|y||h|`.
La borne résulte de la factorisation de la différence des carrés. Elle dépend du domaine.

Comptons une unité par addition ou multiplication, sur un niveau, sans coût de lecture.
Le calcul initial demande deux unités. Les deux contributions évaluées séparément puis additionnées en demandent cinq.
Le produit $`2ahy` en demande trois. Un budget de trois sépare les deux réalisations de la même valeur.
Cette égalité sur les réels demande un nouvel examen en arithmétique flottante.
La couche 3 permet de comparer ces calculs purs. En couche 2, répéter un effet peut changer le journal.
En couche 1, deux utilisations exigent des ressources distinctes ou un transfert explicite.
Déduire une borne de sensibilité ou de coût du jugement gradué reste à établir.

Un _coeffet_ décrit ce que le terme exige de son contexte.
Brunel et ses coauteurs en donnent une lecture comonadique graduée {cite "brunelCoreQuantitativeCoeffect2014"}[].
Petricek, Orchard et Mycroft distinguent deux portées {cite "petricekCoeffects2014"}[].
Un coeffet global qualifie le contexte entier, un coeffet structurel distingue les demandes par variable.
La projection d'usage de K7PL relève de la seconde lecture.

Dans le noyau de Granule, les domaines linéaires des prémisses sont disjoints.
Pour une même variable graduée de même type, les demandes s'ajoutent.
La promotion multiplie un contexte entièrement gradué {cite "orchardQuantitativeProgramReasoning2019"}[].
Cette dernière condition distingue les deux lemmes de substitution.
Une variable linéaire reçoit un terme dont les ressources linéaires restent séparées de celles du corps.
Une variable graduée reçoit un terme en contexte gradué, mis à l'échelle par sa demande.

K7PL adopte cette gradation en fixant le semi-anneau : $`\mathcal{R}` est celui du
§{num "sec:c2-la-comonade-exponentielle-et"}[], et la restriction porte non sur le porteur mais sur le _langage de
contraintes_ soumis au solveur. La prévisibilité du temps de compilation vient de cette restriction, non d'un nombre de
points. La décidabilité repose sur la même restriction, jointe à la structure concrète de $`\mathcal{R}` : sommes,
produits et comparaisons sans quantification, sur des coordonnées dont la théorie est décidable. Normalisation et
préservation des grades sous réduction, elles, s'obtiennent pour le système gradué sur un semi-anneau partiellement
ordonné arbitraire {cite "abelGradedModalDependent2023"}[]. Cette économie ne suffit cependant pas à écarter la
difficulté propre à la combinaison des deux axes. La formation des types doit s'effectuer dans un contexte dont tous les
usages sont annulés, faute de quoi la substitution cesse d'être admissible
{cite "atkeySyntaxSemanticsQuantitative2018"}[]. Les théories graduées dépendantes acquittent cette exigence en portant
un vecteur de grades de contexte à côté de celui du sujet {cite "moonGradedModalDependent2021"}[]. Ce que K7PL évite, il
ne l'évite pas par la petitesse de son treillis mais parce que ses types dépendants pragmatiques n'exposent que des
indices exclus du suivi de ressource.

Un _grade_ est une annotation portée par une liaison. C'est le $`r` de $`x :_r V`, et il dit combien de fois et à
quelles conditions cette liaison-ci sera employée. Les opérations algébriques qui portent cette annotation restent
celles que l'architecture des grades doit préciser. Une _modalité_ est un sous-ensemble distingué de cette algèbre,
porté par un _type_ : c'est le $`\text{Lin}`, $`\text{Aff}` ou $`\text{Unr}` qui dit dans quel fragment un type vit. Un
grade est une valeur, une modalité est un domaine de valeurs : une liaison porte un grade qui appartient à la modalité
de son type. Les confondre reviendrait à confondre un nombre et l'ensemble où il vit, ce qui passe inaperçu tant que
l'ensemble est unique et cesse de passer dès qu'il y en a trois.

La distinction des fragments du chapitre 2 porte sur des sous-domaines d'usage du porteur $`\mathcal{G}`. Ce que cette
section ajoute, c'est que ces domaines syntaxiques sont distingués par leurs bornes d'usage, tandis que l'annotation
complète reste un quadruplet dans $`\mathcal{G}` et ne se confond pas avec le seul semi-anneau d'usage.

Ces sous-ensembles sont des _intervalles_, et les écrire ainsi corrige une imprécision que la notation par singletons
entretenait. Une modalité dit ce qu'une ressource _peut_ subir, non ce qu'elle subit : elle est donc un intervalle
$`[m..M]` de $`\mathcal{R}`, sa borne basse disant si l'abandon est permis et sa borne haute si la duplication l'est.
Écrire $`\text{Unr} = \{\omega\}` ferait croire qu'une ressource non restreinte doit être employée une infinité de
fois~; elle peut aussi n'être pas employée du tout, et c'est la borne basse qui le dit. La table
{num "tab:modalites-intervalles"}[] donne les quatre instances de cette unique construction.

::::k7table (label := "tab:modalites-intervalles") (align := "llllZ{1.00}")
:::caption
Les quatre modalités d'usage comme quatre intervalles d'une seule construction
:::

:::table +header
* * Modalité
  * Intervalle
  * Affaiblissement
  * Contraction
  * Lecture
* * $`\text{Lin}`
  * $`[1..1]`
  * interdit
  * interdite
  * exactement une fois
* * $`\text{Aff}`
  * $`[0..1]`
  * permis
  * interdite
  * au plus une fois
* * $`\text{Rel}`
  * $`[1..\omega]`
  * interdit
  * permise
  * au moins une fois
* * $`\text{Unr}`
  * $`[0..\omega]`
  * permis
  * permise
  * sans contrainte
:::
::::

Le tableau précédent décrit les strates d'usage admises par la syntaxe. Il ne constitue pas, à lui seul, une définition
des modes structurels. Cette distinction est indispensable : un intervalle d'usage peut être utile pour classifier les
grades acceptés par une syntaxe sans être fermé par les opérations de l'algèbre de grades, et il ne peut alors pas être
pris comme une algèbre de mode.

Les quatre strates d'usage sont

$$`U_{\mathrm{Lin}}=[1..1],\qquad U_{\mathrm{Aff}}=[0..1],\qquad U_{\mathrm{Rel}}=[1..\omega],\qquad
U_{\mathrm{Unr}}=[0..\omega].`

Elles vérifient

$$`U_{\mathrm{Lin}}\subseteq U_{\mathrm{Aff}}\subseteq U_{\mathrm{Unr}}, \qquad U_{\mathrm{Lin}}\subseteq
U_{\mathrm{Rel}}\subseteq U_{\mathrm{Unr}}`

et $`U_{\mathrm{Aff}}` et $`U_{\mathrm{Rel}}` sont incomparables. Ces inclusions sont des faits ensemblistes sur les
annotations d'usage. Elles ne sont ni la relation de sous-typage $`\preccurlyeq`, ni l'ordre de précision
$`\sqsubseteq`.

Chez Hanukaev et Eades, un mode réunit une algèbre de grades, un idéal bilatère de grades contractables
et un booléen d'affaiblissement {cite "hanukaevUnificationGradedSubstructural2026"}[].
La contraction exige que les deux grades appartiennent à l'idéal.
Un morphisme préserve zéro, unité, addition, multiplication et ordre.
Il envoie l'idéal source dans l'idéal cible et préserve l'autorisation d'affaiblir.

Le périmètre normatif actuel retient les trois modes structurels de référence :
$`M_{\mathrm{Lin}} = (\mathcal{R}, \{0\}, \mathrm{false})` , $`M_{\mathrm{Aff}} = (\mathcal{R}, \{0\}, \mathrm{true})` ,
$`M_{\mathrm{Unr}} = (\mathcal{R}, \mathcal{R}, \mathrm{true})` . Le triplet
$`M_{\mathrm{Rel}} = (\mathcal{R}, \mathcal{R}, \mathrm{false})` reste une possibilité théorique documentée séparément,
mais n'est pas un mode normatif de la grammaire courante. Cela n'efface pas
$`U_{\mathrm{Rel}} = [1..\omega]`, qui demeure un intervalle d'usage syntaxique et ne doit pas être confondu avec un
mode structurel.

::::proposition (label := "thm:morphismes_modes") (level := "langage") (role := "proposition") (state := "under-review") (evidence := "proofsketch") (scope := "graded-typing")
:::title
ordre structurel des trois modes de référence
:::

:::statement +titled
Sous les triplets ci-dessus, les identités du porteur de grades donnent les morphismes candidats $`M_{\mathrm{Lin}} \to
M_{\mathrm{Aff}}`, $`M_{\mathrm{Aff}} \to M_{\mathrm{Unr}}` et $`M_{\mathrm{Lin}} \to M_{\mathrm{Unr}}`, sous réserve du
contrat exact de morphisme. Aucune comparaison structurelle n'est affirmée pour $`U_{\mathrm{Rel}}`, qui n'est qu'un
intervalle d'usage dans le périmètre courant.
:::

:::proofsketch
Chaque identité conserve le porteur et son ordre. Le passage $`\mathrm{Lin} \to \mathrm{Aff}` introduit l'affaiblissement ; $`\mathrm{Aff} \to \mathrm{Unr}` étend les grades contractables de $`\{0\}` à ℛ ; $`\mathrm{Lin} \to \mathrm{Unr}` satisfait les deux inclusions. Cette vérification est conditionnelle au contrat de mode et aux lois de l'algèbre et de l'idéal. Elle ne démontre pas que les règles de typage K7PL réalisent ces permissions, ni que les morphismes de fragments préservent leur dénotation. L'état de cette proposition reste under-review / proofsketch.
:::

:::note
Le modèle Lean à porteur fixé représente l'affaiblissement par un prédicat constant dans ces trois cas.
Il vérifie l'inclusion des idéaux et l'implication entre permissions, grade par grade.
Les idéaux nul et total sont bilatères, y compris pour un produit non commutatif.
L'identité préserve les opérations et l'ordre dès que les deux modes partagent la même algèbre ordonnée.
_Obligation ouverte._ Relier ce modèle à l'algèbre effective et transporter les dérivations et leur dénotation.
La conservation des permissions ne démontre ni ce transport ni un sous-typage.
:::
::::
La structure des intervalles d'usage ne doit donc pas être traitée comme une algèbre de modes. Les règles structurelles
courantes fixent Lin, Aff et Unr ; toute future introduction d'un mode Rel nécessitera un arbitrage distinct, un contrat
explicite et une justification dans les règles, plutôt que l'inférence depuis $`U_{\mathrm{Rel}}`.

Ce mot de _mode_ demande d'être situé, faute de quoi ce document paraîtrait seul de son espèce alors qu'il ne l'est pas.
Un cadre général existe, dont ce chapitre est une instance : un calcul des séquents paramétré par une _théorie des
modes_, où le contexte obéit aux propriétés structurelles ordinaires tandis qu'un terme, tiré de la théorie des modes,
contraint la manière dont il peut être employé. Le cadre exprime les produits et implications non associatifs, ordonnés,
linéaires, affines, pertinents et cartésiens, les foncteurs, les (co)monades et les adjonctions, et l'admissibilité de
la coupure y est démontrée _indépendamment_ de la théorie des modes choisie
{cite "licataFibrationalFrameworkSubstructural2017"}[]. Ce dernier point est le plus utile ici : ce que ce document
esquisse sur ses trois couches n'a pas à être repris si une quatrième s'ajoutait, pourvu qu'elle s'exprime comme un mode
de la même théorie.

Des langages implantent ces modes, et l'un d'eux est en production. Un travail récent dote OCaml de trois axes de modes
(_affinité_, _unicité_ et _localité_) pour rendre sûres l'allocation sur la pile et la mise à jour en place, avec deux
propriétés que ce document doit regarder en face. Les modes y sont pleinement rétrocompatibles avec le code existant, et
ils sont _entièrement inférés_ {cite "lorenzenOxidizingOCamlModal2024"}[]. Les grades y sont par ailleurs entrés dans
Haskell, Idris et Granule, selon deux lignées distinctes : celle où l'annotation est _pervasive_ et porte sur les types
de fonctions, et celle où elle passe par une modalité graduée {cite "liepeltSameCoeffectDifferent2026"}[]. Ce document
appartient à la seconde.

Dans K7PL, le délimiteur déclare le fragment ambiant.
Les trois modes partagent $`\mathcal R` et diffèrent par les permissions structurelles.
Le passage de Lin à Aff ouvre l'affaiblissement, celui de Aff à Unr la contraction à grade non nul.
Deux occurrences de grade un donnent une demande de deux, irrecevable dans les deux premiers fragments.
Un changement de région lexicale ne duplique pas une capacité d'écriture sur une région mémoire.

L'_échange_ reste libre dans les trois triplets.
Permuter deux hypothèses distinctes ne change donc pas leur usage.
Dans la zone ordonnée étudiée ci-dessous, inverser deux envois successifs, d'un entier puis d'un booléen,
conserverait ces comptes et romprait le protocole.
L'ordre des actions exige une donnée supplémentaire, distincte du mode de contraction.

Horne emploie une logique non commutative pour exprimer l'ordre des messages
{cite "horneSessionSubtypingMultiparty2020"}[] (§{num "sec:c4-echelle-du-systeme"}[]).
Dans BGV, Saffrich et ses coauteurs ordonnent les usages d'un canal emprunté
{cite "saffrichBorrowingSessionTypes2025"}[].
La caractérisation des automates par la logique affine non commutative
{cite "pradicImplicitAutomataLcalculi"}[] motive l'étude d'une annotation de classe déductible au chapitre 4.

La voie évidente est le _contexte ordonné_, et son prix est chiffré : l'extension est conservative (rien de ce qui est
énoncé ici ne serait perdu), mais elle coûte un troisième contexte et quatre implications au lieu d'une, dont deux
directionnelles {cite "polakowNaturalDeductionIntuitionistic1999"}[]. Ce document ne la retient pas, et pour une raison
qui n'est pas le prix : les trois besoins portent _trois ordres différents_ (séquentiel par session, partiel sur les
durées d'emprunt, total sur les positions), qu'un contexte ordonné, n'en portant qu'un, confondrait.

La voie disponible, dont le prix est chiffré ci-après, est de porter l'échange comme une _donnée de mode_, au rang de
l'idéal de contraction et du booléen d'affaiblissement : une _zone_ est alors un mode, dont l'ordre lui est propre. Ce
point se fixe ici, la solution voisine ne marchant pas : faire de la zone une composante du grade demanderait que la
mise à l'échelle ne déplace pas une liaison d'une zone à une autre, donc $`r \cdot z = z` sur cette coordonnée, ce qui
n'a pas d'unité à droite et ne fait donc pas un semi-anneau. La zone appartient au mode, non au grade. Deux liaisons de
modes distincts s'échangent librement, faute d'ordre commun ; à l'intérieur d'un mode, l'ordre s'applique. Et la
structure existe déjà chez Grass, qui fait coexister des grades d'algèbres différentes, un mode portant la sienne. Elle
n'a pas de précédent construit : c'est un risque de recherche assumé.

Cette voie a un précédent, qui lui sert d'appui et apporte une contrainte que ce document doit connaître. Une _signature
de subexponentielles_ y est la donnée $`\Sigma = \langle I, \preceq, W, C, E\rangle` : un ensemble d'étiquettes muni
d'un préordre, et trois sous-ensembles disant lesquelles admettent l'affaiblissement, la contraction et l'_échange_
{cite "kanovichSubexponentialsNoncommutativeLinear2019"}[]. C'est le mode enrichi d'une donnée d'échange, sous une forme
plus simple que celle envisagée ci-dessus : une étiquette permet l'échange ou ne le permet pas.

Deux résultats négatifs l'accompagnent, et ils forment un dilemme. La contraction _locale_ (celle qui ne contracte que
des formules adjacentes) fait perdre l'élimination des coupures. La contraction _non locale_ la préserve, mais dès
qu'une seule subexponentielle l'admet, la dérivabilité devient _indécidable_. En cadre non commutatif, on ne peut donc
avoir ensemble la contraction et la décidabilité, ni la contraction locale et l'élimination des coupures.

Ce dilemme ne mord pas ici, et pour une raison qui n'est pas une chance. Les trois besoins qui réclament l'échange
restreint (la séquence des messages d'une session, la pile d'emprunts, la planarité des fils) sont tous des phénomènes
de _couche 1_, où la contraction est absente par construction. La condition se traduit au niveau des modes de ce
document : un mode admet la contraction lorsque `Cont(m)` contient un grade non nul. Elle s'écrit alors :
$`\text{échange restreint} \Rightarrow \mathrm{Cont}(m) = \{0\}`. Les trois besoins sont portés par des modes dont
l'idéal de contraction est $`\{0\}` ; la condition y est satisfaite par les triplets eux-mêmes, non par prévoyance. Ce
qui était une commodité d'architecture devient ici une exigence, et les systèmes sans contraction sont en outre
décidables avec des bornes de complexité établies.

Une réserve subsiste, et elle est de nature. Une subexponentielle est indexée par un _préordre_ d'étiquettes ; un grade
vit dans un _semi-anneau préordonné_, où l'on additionne et multiplie. Le cadre cité donne donc la machinerie de
l'échange, non sa composition avec la gradation. Ce qui reste à faire n'est plus de construire le prédicat, mais de le
composer avec une algèbre (travail plus petit, et d'une autre espèce).

Une condition en découle, et elle n'est pas un raccommodage : c'est ce que le besoin voulait dire, exprimé au bon
niveau. Les trois données d'un mode existent toutes pour une même raison : rendre l'_ordre d'application_ des règles
structurelles indifférent. L'idéal est clos par addition pour que contracter trois liaisons donne le même terme quel que
soit l'appariement choisi ; il contient $`0` pour que contraction et affaiblissement commutent ; il absorbe pour que
contracter puis substituer et substituer puis contracter coïncident
{cite "hanukaevUnificationGradedSubstructural2026"}[]. Un prédicat d'échange, lui, rend l'ordre _pertinent_. Les deux ne se
rencontrent qu'en un point, mais ce point est réel : la contraction _fusionne_ deux liaisons, donc détruit l'ordre entre
elles. D'où la condition : $$`q_1, q_2 \in \mathrm{Cont}(m) \setminus \{0\} \Rightarrow \text{l'ordre de } q_1, q_2
\text{ est sans importance}`. On ne fusionne deux emplois d'une ressource que si leur ordre est sans importance : on
ne fusionne pas le premier et le second message d'une session.

:::::proposition (label := "thm:echange_contraction") (level := "langage") (role := "proposition") (state := "under-review") (evidence := "none") (scope := "graded-typing")
::::title
échange restreint et contraction
::::

::::statement +titled
Condition d'échange d'un mode

Pour un mode du document, si le prédicat d'échange restreint une paire de grades, alors
`Cont(m)` = $`\{0\}` : aucun grade non nul du mode n'est contractable. Deux emplois d'une ressource
dont l'ordre importe ne sont donc jamais fusionnés par contraction.
::::

::::note
_Obligation ouverte._ La condition est énoncée, non démontrée. Restent à composer le prédicat d'échange, indexé par un
préordre d'étiquettes dans le cadre des subexponentielles, avec l'algèbre de grades du mode, qui vit dans un semi-anneau
préordonné ; puis à vérifier la condition sur les modes portant les trois besoins de couche 1, dont l'idéal de
contraction est $`\{0\}`.
::::
:::::

Son prix demande d'être situé exactement, car il n'est pas là où l'on croirait. L'échange n'est pas une règle de K7PL :
le contexte est une _application finie_ des variables vers les grades, ce dont l'addition point par point est la marque,
et l'échange y est présupposé par la représentation plutôt qu'admis par une règle. On ne restreint donc pas une règle,
on change une représentation : un contexte à zones est une application finie vers des couples de grade et de zone,
assortie d'un ordre partiel par zone. L'addition y reste ponctuelle, et $`\boxtimes` survit sans retouche puisque
$`\psi` n'agit que sur le budget et laisse la zone inchangée.

Ce qui change est le lemme de substitution (§{num "sec:g-regles"}[], théorème {num "thm:substitution"}[]) : son énoncé
place la variable substituée à l'extrémité droite du contexte, ce qui est une notation sur une application finie et
devient une contrainte sur une zone ordonnée. Il acquiert donc une condition de bord (la substitution est admissible
pour la liaison _maximale_ de sa zone), condition qui n'est pas un défaut mais le contenu même de la restriction : on ne
consomme pas le second message d'une session avant le premier.

Écrit une fois, le cas tient en un exemple. Une session envoie un entier, puis un booléen : la zone du canal porte deux
liaisons, celle du premier envoi et celle du second, dans leur ordre d'occurrence. La condition de bord ne laisse
substituer que la liaison maximale, celle que la réduction atteint, c'est-à-dire le pas que le protocole attend.
Permuter les deux liaisons consommerait le booléen avant l'entier, et la zone refuse cette permutation ; les contracter
fusionnerait les deux pas en un seul, ce que le mode de la zone refuse de même, son idéal de contraction étant $`\{0\}`.
L'ordre du protocole est donc porté par la représentation du contexte, non par une règle ajoutée au jeu.

::::figure (label := "fig:contexte-a-zones") (src := "zoned-context-occurrence-order") (alt := "Deux zones côte à côte. À gauche, une zone de session contenant deux liaisons, premier envoi send(Int) puis second envoi send(Bool), reliées par une flèche d'ordre d'occurrence ; au-dessus, une double flèche barrée indique l'échange refusé, et la seconde liaison est marquée comme liaison maximale, seule substituable. À droite, une zone ordinaire contenant deux liaisons x et y, avec une double flèche d'échange libre au-dessus et la mention qu'aucun ordre n'y est imposé.") (width := "90")
:::caption
Un contexte à zones : l'ordre d'occurrence gouverne l'échange et la substitution
:::

:::desc
À gauche, la zone du canal d'une session : deux liaisons dans leur ordre d'occurrence, le premier envoi
$`\mathsf{send}(\mathrm{Int})` puis le second $`\mathsf{send}(\mathrm{Bool})`. L'échange y est refusé, et la
substitution n'est admissible que pour la liaison maximale, la plus récente. À droite, une zone ordinaire : deux
liaisons $`x` et $`y` s'échangent librement, aucun ordre n'y est imposé.
:::
::::

Cette condition doit alors être acquittée aux trois endroits où ce lemme sert, et les trois verdicts diffèrent. La
_préservation_ la satisfait sans hypothèse : un rédex substitue toujours dans la liaison la plus récemment introduite,
et l'ordre d'une zone suivant l'ordre d'introduction, cette liaison est maximale : la restriction ne mord jamais là où
la réduction opère, parce que la réduction opère toujours au sommet. La _relation logique_ la satisfait au prix d'un
lemme de plus : la substitution y est simultanée, donc touche toutes les liaisons, et elle se décompose en substitutions
simples prises dans l'ordre inverse de la zone, ce qui demande de réénoncer le lemme de substitution simultanée avec son
_ordre d'occurrence_ pour donnée, faute de quoi l'ordre de décomposition n'est pas défini par l'énoncé.

Cet ordre mérite son nom, car trois constructions l'emploient sans qu'aucune ne le nomme. L'_ordre d'occurrence_ d'un
terme est l'ordre dans lequel ses liaisons y apparaissent, lu de gauche à droite. L'expansion d'une macro s'en sert pour
savoir où une métavariable se place ; une zone s'en sert pour restreindre l'échange, deux liaisons qu'elle gouverne ne
se permutant que selon lui ; et la substitution simultanée s'en sert pour se décomposer en substitutions simples. Le
nommer n'ajoute rien au langage : il permet d'écrire une fois la condition que les trois supposaient, à savoir que cet
ordre existe et qu'il est total sur les liaisons d'un terme donné.

Le troisième emploi appelle une réserve d'une autre nature, et c'est la seule que ce document ne peut pas lever. La
_traduction_ vers le métalangage reste correcte : un terme source bien typé s'y traduit en un terme cible bien typé, et
l'extrusion de portée qu'elle emploie repose sur une propriété de grade que l'ordre ne touche pas. Mais la composition
parallèle du calcul cible est commutative : l'ordre d'une zone n'a aucune image dans la traduction, et deux termes que
l'échange distinguerait à la source ont des traductions équivalentes. La traduction cesse donc de _refléter_ cette
discipline, et la conséquence porte au-delà d'elle : toute propriété de la source dérivée de la traduction devrait être
revérifiée, l'acyclicité du chapitre 4 (§{num "sec:c4-echelle-du-systeme"}[]) en étant une. La parade connue serait de
donner au métalangage sa propre discipline d'ordre, c'est-à-dire la logique linéaire ordonnée du côté cible. Mais c'est
ce que la voie disponible évite à la source, et le payer à la cible n'est pas le payer moins.

Reste à dire ce qu'est la consommation d'une ressource linéaire, faute de quoi P3 exigerait une libération déterministe
sans indiquer par quoi elle passe. À tout type linéaire est associé un _destructeur_ : un morphisme invoqué au point de
consommation, dont l'exécution est fixée par la structure du type et non par une politique d'exécution. Le terme est
pris au sens que lui donne la synthèse des modèles de propriété et d'emprunt des langages systèmes avec les types
linéaires de la programmation fonctionnelle, où il est expressément distingué du _finaliseur_
{cite "munch-maccagnoniResourcePolymorphism2018"}[]. Le premier est déterministe et lié au type, le second non. Seul le
premier réalise P3 : le second rendrait la libération dépendante d'un ramasse-miettes que la couche 1 n'a pas.

Trois opérations gouvernent sa propagation, et ce sont celles du semi-anneau, non celles d'un treillis. Le _partage_
d'une ressource entre deux sous-termes somme leurs grades : une liaison exercée à hauteur de $`r` dans l'un et de $`s`
dans l'autre porte le grade $`r+s`, ce qui est la contraction $`c_{r,s}` du
§{num "sec:c2-la-comonade-exponentielle-et"}[]. La _capture_ par une fermeture, ou plus généralement l'application d'une
fonction dont l'argument porte le grade $`r`, met le contexte de cet argument à l'échelle par $`r` (la multiplication du
semi-anneau, soit $`\delta_{r,s}` lue dans l'autre sens). Le _branchement_ seul échappe à cette discipline : les deux
branches d'un `match` étant exclusives, leurs grades ne s'additionnent pas mais se joignent par $`\sqcup`, et ce joint
est une sur-approximation assumée.

La distinction importe. Le joint est idempotent, la somme ne l'est pas : c'est parce que le partage passe désormais par
$`+` que le langage sait distinguer une ressource exercée exactement deux fois d'une ressource d'usage libre, ce qu'un
système bâti uniquement sur des opérations de treillis ne peut structurellement pas faire. Le reste de cette section
montre comment ce grade se propage, se divise et se recompose à travers les constructions du langage.

::::figure (label := "fig:modalites-structurelles") (src := "contraction-weakening-matrix") (alt := "Matrice 2 x 2 des autorisations de contraction et d'affaiblissement pour Lin, Aff, Unr et le cas non instancié.") (width := "90")
:::caption
Contraction et affaiblissement, trois modalités sur quatre combinaisons possibles
:::

:::desc
La matrice croise contraction (interdite à gauche, admise à droite) et affaiblissement (admis en haut, interdit en bas).
Les points noirs marquent Aff et Unr en haut, Lin en bas ; la quatrième case reste non instanciée par K7PL.
:::
::::

La quatrième combinaison (contraction admise sans affaiblissement, la logique dite _relevante_) n'est instanciée par
aucune modalité de K7PL. Une ressource qu'on peut dupliquer mais jamais abandonner ne correspond à aucun besoin
identifié dans les quatre postulats du chapitre 1, et le langage ne la propose donc pas.

Grades et types ne se déterminent pas en deux passes séquentielles. Toute définition de plus haut niveau porte une
signature complète (grades compris) sur laquelle le compilateur travaille ; mais cette signature n'a pas à être écrite
en entier, et deux dispositifs l'allègent sans rien retirer au système.

Le premier est un _grade par défaut_ propre à chaque fragment : $`\omega` dans le cartésien, $`1` dans le linéaire, $`0`
ou $`1` dans l'affine selon la forme de la liaison. Un grade omis est donc celui du fragment ambiant, que le délimiteur
a déjà annoncé (chapitre 5, §{num "sec:c5-s-expressions-universelles"}[]), ce qui rend silencieux le cas majoritaire, où
l'on écrit précisément dans le fragment que l'on a ouvert. Le second est l'_inférence locale_ : à l'intérieur d'une
définition annotée, grades et types des liaisons internes sont inférés, la signature ne portant que sur la frontière.
Ces deux dispositifs relèvent de l'élaboration et non du système de types : ce que la Phase 3 reçoit est la signature
complète, reconstituée, et le parcours bidirectionnel qui suit est inchangé. L'inférence complète des modes de propriété
est d'ailleurs attestée sur un système à trois axes {cite "lorenzenOxidizingOCamlModal2024"}[] ; le renoncement de K7PL
porte sur le système gradué général, non sur cet axe.

Sur cette signature (écrite ou reconstituée) le compilateur dispose du grade attendu de chaque liaison et procède
_bidirectionnellement_. Il vérifie les formes d'introduction contre le grade annoncé, synthétise celui des formes
d'élimination, et défère au solveur SMT les contraintes résiduelles sur $`\mathcal{R}`. C'est l'architecture qu'adoptent
les systèmes gradués existants {cite "moonGradedModalDependent2021"}[],
{cite "orchardQuantitativeProgramReasoning2019"}[], et elle dispense de l'ordonnancement que la conception antérieure de
K7PL imposait entre analyse de flot et unification (ordonnancement qui n'était nécessaire que pour une inférence
complète à la Damas-Milner, à laquelle le §{num "sec:c3-structures-ouvertes-effets-et"}[] renonce). Ce que le
développeur y perd en concision d'écriture, le §{num "sec:c3-structures-ouvertes-effets-et"}[] le nomme ; ce qu'il y
gagne est un modèle de coût de compilation prévisible, et des messages d'erreur qui pointent une signature plutôt qu'un
point d'unification arbitraire.

Le cas Lin porte une propriété plus forte qu'une simple comptabilité d'usage : une valeur $`\mathrm{Lin}\,T` est le
témoin qu'une seule référence existe, prouvée à la compilation plutôt que vérifiée à l'exécution. Cette unicité,
empruntée à Clean, rend la mutation physique en place fonctionnellement pure : aucune fibrille ne peut observer d'état
intermédiaire, puisqu'aucune autre référence ne peut exister pour l'observer. La performance du bas niveau et la pureté
mathématique (P1, P3) cessent ainsi d'être en tension : l'une est la preuve constructive de l'autre.

Cette même unicité impose une règle de composition aux fermetures : la modalité d'une fermeture ne peut être plus
permissive que celle de la plus contrainte de ses captures, c'est-à-dire la rencontre, au sens de la chaîne des
fragments $`\text{Lin} \subseteq \text{Aff} \subseteq \text{Unr}`, des modalités capturées. Une fermeture qui capture
une ressource `Lin` doit elle-même être `Lin`, quelles que soient ses autres captures. L'autoriser à être `Unr`
permettrait de l'invoquer plusieurs fois, donc de dupliquer la ressource linéaire qu'elle referme, ce qui contredirait
directement l'absence de contraction (chapitre 2, §{num "sec:c2-la-comonade-exponentielle-et"}[]). La
défonctionnalisation du chapitre 6, qui remplace chaque fermeture par un tag entier, doit préserver ce contrat : le tag
hérite du grade de la fermeture qu'il remplace.

Une seconde règle de composition régit le branchement, et elle ne se déduit pas de la première. Deux branches d'un
`match` ou d'un `cond` ne consomment pas nécessairement les mêmes ressources. K7PL type chacune sous le même contexte
gradué et retient, pour le branchement entier, le joint $`\sqcup` des grades de ses branches : celui du treillis de
précision du chapitre 2 (§{num "sec:c2-adjonctions-et-enrichissement"}[]). Une ressource consommée dans une seule
branche est donc comptée comme consommée dans toutes. Cette règle est délibérément approximative : c'est le compromis
usuel des systèmes gradués, qui retiennent l'usage maximal d'une branche plutôt que de raisonner sur la valeur qui
décide du chemin {cite "deamorimReallyNaturalLinear2014"}[]. Elle rejette des programmes corrects (un tampon libéré dans
la branche d'erreur et transmis dans la branche nominale sera refusé, alors que chaque exécution respecte la linéarité)
et n'en accepte aucun d'incorrect. Les théories à multiplicités dépendantes lèvent cette restriction en faisant dépendre
le grade de la valeur qui décide du branchement {cite "doreDependentMultiplicitiesDependent2025"}[] ; K7PL y renonce
conformément à P3, au prix d'un ensemble de programmes acceptés strictement plus petit.

Les capabilités raffinent cette même idée en grades véritablement numériques plutôt qu'en trois points discrets. Une
$`\mathsf{WriteCap}(T)` porte un grade linéaire strict, $`\mathcal{G}=1` : sa duplication est exclue par l'absence de
diagonale, comme tout objet du fragment linéaire strict. Une $`\mathsf{ReadCap}(T)` n'est pas une fraction de cette
capacité, et la distinction est essentielle : diviser un grade linéaire produit, par la contraction du
§{num "sec:c2-la-comonade-exponentielle-et"}[], deux capacités _séparées_ (c'est ce que le tenseur sert à dire), non
deux lecteurs d'une même région.

Le partage en lecture vit de l'autre côté de l'adjonction du §{num "sec:c2-la-comonade-exponentielle-et"}[] : une
$`\mathsf{ReadCap}(T)` est l'image, par le foncteur qui va du fragment linéaire au fragment cartésien, de la région
gouvernée par la `WriteCap`. C'est là, où la diagonale existe, que $`N` lecteurs simultanés sont exprimables ; le grade
$`r` n'y compte plus des détenteurs mais reste ce qu'il est partout ailleurs, un indice d'usage. Le solveur SMT
(chapitre 6) vérifie alors une condition d'exclusion (aucune `WriteCap` vivante tant qu'une image cartésienne subsiste)
et non une somme de fractions. Le partage d'un canal et celui d'une région étant un seul geste (chapitre 1), une seule
analyse de co-Kleisli au grade $`\omega` suffit au compilateur pour les deux, au lieu des deux analyses d'aliasing
séparées (arènes par le solveur, canaux par le calcul de processus) que l'on maintiendrait sinon. L'identification vaut
à la cible, où la diagonale existe ; à la source, elle ne vaut que pour les capacités que le noyau porte, ce que la
règle {sc}[Slice] précise pour l'écriture.

Cette discipline, que le système de types impose ici par construction, est celle que les architectures à faible latence
atteignent par la mesure. L'algorithme idéal y est celui où un seul fil détient toutes les écritures sur une ressource,
les autres n'en lisant que les résultats {cite "thompsonDisruptorHighPerformance2011"}[]. Les deux voies convergent pour
la même raison : c'est la contention en écriture qui coûte, non la lecture.

L'argument précédent porte sur la mémoire. Pour un canal, le nombre d'usages autorisés et leur ordre
posent deux questions distinctes. Dans BGV, l'opération `split` sépare un préfixe emprunté du suffixe
de la session. La paire ordonnée impose de consommer le préfixe avant d'utiliser le suffixe
{cite "saffrichBorrowingSessionTypes2025"}[].
La comparaison avec K7PL doit distinguer l'emprunt temporaire, le partage gradué et la réplication d'un service.
Le choix entre une interprétation par le foncteur de l'adjonction et un ordre sur le contexte reste ouvert.

_Où compter un usage de session ?_ Chez Marshall et Orchard {cite "marshallReplicate2022"}[],
la modalité de `forkNonLinear` porte sur le canal et exige `SingleAction`.
Pour envoyer une valeur puis finir, deux usages exacts se répartissent en un usage par client.
Après le premier envoi et la fin correspondante, un droit reste disponible.
Ajouter la réception d'une réponse avant la fin sort du domaine de cette primitive.

La réplication borne plutôt les activations d'un serveur qui commence par recevoir ou offrir un choix.
Avec `forkReplicate` et une borne de deux, chaque client reçoit une extrémité distincte utilisable au plus une fois.
Un seul client peut donc participer. Avec `forkReplicateExactly`, deux clients doivent participer.
Dans les deux cas, le droit de la seconde extrémité ne permet pas de réutiliser la première.
Le premier usage engagé doit encore respecter la suite de son protocole.

La diffusion de Marshall et Orchard {cite "marshallReplicate2022"}[] place le grade sur la valeur transmise.
Avec `forkMulticast`, le protocole de diffusion autorise la fin, l'envoi et la sélection entre deux suites admises.
Trois destinataires reçoivent chacun une extrémité distincte pour lire l'entier 42.
La somme vaut 126 si les trois lectures aboutissent. La signature ne garantit pas cette livraison.
Une réponse sur le même canal sort du fragment de diffusion.

Pour une requête suivie d'une réponse, emprunter le préfixe d'envoi laisse la réception au propriétaire.
Il ne peut la commencer avant la fin de l'emprunt. Aucune seconde session n'est créée.
Zalakain et Dardha {cite "zalakainLeftovers2021"}[] transmettent le contexte résiduel d'une dérivation à la suivante.
Leur théorème 1 permet de remplacer le reste à consommation fixée.
Dans la transcription Lean, chaque nom porte deux entiers naturels, pour les entrées et les sorties.
Si le processus consomme un contexte donné, on peut lui ajouter un autre reste en entrée et retrouver ce reste en sortie.
La restriction et la réception doivent épuiser les droits du nom qu'elles introduisent.
La commutation des deux branches parallèles préserve alors les contextes extérieurs.
Elle ne fixe aucun ordre d'exécution.

Dans la comparaison propre à K7PL, deux clients effectuent chacun un envoi suivi d'une réception.
Lean vérifie leur typage par restes sur un canal partagé, avec une donnée unité sans droit à transmettre.
La consommation totale est de deux entrées et deux sorties.

Comparons les mêmes 256 mots de quatre actions, chacune désignant un client et une direction.
Le bilan commun accepte 96 mots, dont deux échanges successifs attribués au seul premier client.
Un bilan par client en garde 24. Il permet encore de recevoir avant d'envoyer.
Exiger de chaque client un envoi suivi d'une réception laisse six entrelacements.
Un unique protocole qui répète deux fois cette séquence n'en admet que deux, les passages successifs des clients.
Ces filtres comparent des mots candidats. Ils ne décrivent ni les exécutions du serveur ni son équité.

Garder le grade sur la liaison au canal demande une condition de partage préservant l'état du protocole.
Graduer la liaison au serveur demande de borner les activations et d'isoler leurs continuations.
Graduer la valeur diffusée demande de justifier sa disponibilité pour chaque destinataire.
Conserver uniquement l'emprunt ordonné interdit les usages simultanés d'une même extrémité.
Aucune de ces lectures ne fixe à elle seule le coût mémoire, le délai ou le comportement après reprise.

Ce déplacement corrige une confusion que le §{num "sec:c2-la-comonade-exponentielle-et"}[], tant qu'il restait vague,
autorisait : la multiplicité d'usage et l'aliasement sont deux propriétés distinctes, que les systèmes de modes séparent
en axes distincts précisément parce qu'aucun ne recouvre l'autre {cite "lorenzenOxidizingOCamlModal2024"}[]. Il répond
aussi à une difficulté ancienne : les modèles dénotationnels rendant compte de l'accès concurrent en lecture ont
longtemps manqué, alors même que la distinction entre phrases passives et actives était claire au niveau du langage
{cite "REDDY-PASSIVITY"}[]. Ce n'est pas la vérification qui était en défaut chez K7PL, c'était le lieu où elle
s'interprétait. Des grades à valeurs non entières ne sont ni exotiques ni un obstacle à la métathéorie. L'analyse de
sensibilité locale par coeffets dépendants {cite "sannierDependentCoeffectsLocal2026"}[] et le suivi de l'erreur inverse
en arithmétique flottante {cite "kellisonBeanLanguageBackward2025"}[] en font l'un et l'autre un usage central. Les
_data races_ par aliasing ne sont donc pas détectées, elles sont rendues inexprimables : un grade dont la somme dépasse
$`1` n'a simplement pas de dérivation.

Une capabilité transversale (connexion réseau, horloge, source d'aléa) se déclare exactement de la même façon, mais dans
la signature d'une fonction plutôt que sur une région d'arène : `:requires [NetworkCap ClockCap]` engage une dépendance
dont l'absence, au site d'appel, est une erreur de compilation (`Unsatisfied Capability`) plutôt qu'un échec à
l'exécution. Cette déclaration a une conséquence directe sur la testabilité : puisque la capacité n'est jamais qu'un
grade porté par le type, rien n'empêche de la satisfaire, en mode test, par une version déterministe (une horloge
virtuelle, un flux statique) sans toucher au corps de la fonction elle-même. Une fonction qui déclare ses dépendances
par grade se teste donc en isolation aussi naturellement qu'un calcul pur, sans infrastructure ni double de test
construit à la main.

Une destination $`\mathsf{Dest}\;T` associe à un trou réservé le droit et l'obligation de le remplir une fois.
Le type $`\mathsf{Incomplete}\;A\;B` décrit une structure de type $`A` dont $`B` rassemble les destinations restantes.
Une `WriteCap` borne l'autorité d'écriture. Cette borne seule admet zéro écriture.

Chez Bagrel et Spiwack, le mode associe une multiplicité linéaire ou illimitée à un âge de portée
{cite "bagrelDestinationCalculusLinear2025"}[].
Les âges finis distincts sont incomparables. Entrer dans une portée augmente les profondeurs déjà présentes.
Pour remplir une feuille, la destination relève de la nouvelle portée et la valeur de la portée parente.
Les auteurs ont formalisé en Coq la préservation et le progrès de leur calcul
{cite "bagrelDestinationCoq2025"}[].

K7PL vise une construction bien fondée (§{num "sec:c2-algebres-coalgebres-et-points"}[]).
L'âge $`k` de $`\mathrm{Lin}_k\,T` sert ici de rang. Chaque dépendance doit viser un rang strictement inférieur.
Une chaîne de rangs $`2,1,0` peut comporter un trou ouvert sans cycle.
Une boucle sur un seul trou interdit déjà tout rang strictement décroissant.
Relier le rang aux portées demande une traduction qui préserve les dépendances lors du remplissage.

En couche 1, `hollow_alloc` ouvre les obligations que `fill`, `fillLeaf` et `fillComp` doivent transformer.
Pour deux trous distincts, un remplissage du premier laisse une obligation sur le second.
La couche 2 admet l'abandon d'une valeur affine. Étendre cette permission au trou perdrait cette obligation.
K7PL maintient donc les destinations hors de la montée de $`\text{Lin}` vers $`\text{Aff}`.
$`\mathsf{Dest}\;T` et $`\mathsf{Incomplete}\;A\;B` sont donc hors de la portée de {sc}[SubBox] sur la composante
d'usage (§{num "sec:g-regles"}[], où la relation ≼ de cette règle est définie comme produit mixte), et `finalize` est la
seule sortie de leur linéarité.

Publier la valeur achevée en couche 3 demande de justifier chaque initialisation et la fin des écritures.
La cible pour `finalize` reste un changement de décalage en $`O(1)`.
Elle exige un témoin de complétude disponible sans parcourir la structure et une justification du coût après effacement.

Un même exemple traverse les trois modalités et rend visible ce qu'elles coûtent et ce qu'elles garantissent. Une
`String` est une valeur immuable, `Unr`, dont la validité UTF-8 est garantie une fois pour toutes : elle se copie
librement, au prix de ne jamais pouvoir être construite en place. Un `StringBuilder` est `Aff` : sa construction
dynamique peut être abandonnée sans finalisation si le résultat n'est plus nécessaire, mais jamais dupliquée sans risque
d'incohérence entre deux constructions concurrentes. Un `ByteBuffer` est `Lin` : mémoire brute sous-jacente, il doit
être explicitement consommé (converti, libéré) sans quoi le compilateur le signale. Les conversions entre les trois sont
des morphismes explicites, jamais implicites, chacune préservant la garantie propre à sa modalité de départ (P3) : on ne
gagne jamais en sûreté sans le dire, on ne perd jamais en performance sans le voir.

À l'autre extrémité, certains types rendent le grade `Unr` sûr y compris à travers une partition réseau, en dotant leurs
valeurs d'une opération de fusion $`\sqcup` commutative, associative et idempotente : un CRDT est, au niveau du type,
exactement cette structure de semi-treillis. K7PL en fournit plusieurs instances prêtes à l'emploi (un compteur
croissant (`GCounter`), un compteur bidirectionnel (`PNCounter`), un ensemble en croissance (`GSet`), un registre à
dernière écriture gagnante (`LWWRegister`)), chacune une algèbre différente pour le même semi-treillis. Deux répliques
d'une même valeur CRDT peuvent diverger librement pendant une partition, puisque leur fusion ultérieure ne dépend ni de
l'ordre ni du nombre de répétitions. La copie libre que `Unr` autorise cesse d'être un risque de divergence pour devenir
la condition même de la convergence exigée par P4.

Une propriété d'ensemble se dégage de ce qui précède, et plusieurs passages s'y adossent sans qu'elle ait été posée. Le
jugement germinal prétend porter _toutes_ les restrictions du langage : c'est ce qui autorise le chapitre 5 à présenter
ses refus comme des conséquences plutôt que comme des règles. Sous cette forme, l'affirmation ne se réfute pas, donc ne
se démontre pas. Elle en admet une seconde, qui se vérifie. La forme en est ancienne : Reynolds posait déjà, parmi les
problèmes ouverts d'un langage sans types déclarés, qu'un système de restrictions doit être complet au sens où rien
n'est refusé qui ne soit refusé par lui {cite "reynoldsGEDANKENSimpleTypeless1970"}[] ; ce qui suit en est la version
graduée.

::::proposition (label := "thm:completude_graduee") (level := "langage") (role := "proposition") (state := "under-review") (evidence := "proofsketch") (scope := "graded-typing")
:::title
complétude graduée
:::

:::statement +titled
Tout refus est un échec de dérivation

Pour tout constructeur du noyau (§{num "sec:g-grammaire-termes"}[]), tout refus du vérificateur est l'échec d'une
prémisse d'une règle nommée du §{num "sec:g-regles"}[]. Autrement dit, pour ces constructeurs, il n'existe aucune
condition de bord vérifiée à côté du système de types.
:::

:::proofsketch
L'énoncé se vérifie par énumération sur une base _close_ : les codes d'erreur du noyau, et non le catalogue entier de
l'annexe {num "sec:annexe-a-codes"}[], qui se déclare illustratif et non exhaustif et dont un tiers des codes porte sur
des constructions hors du noyau, pour lesquelles l'exhibition d'une dérivation qui échoue n'a pas de sens. L'énumération
se range selon quatre catégories (grade, couche, effet, contrainte de valeur) qui se ramènent chacune à l'absence d'une
prémisse dans une règle nommée, et elle se vérifie mécaniquement sur son périmètre d'appui : le croisement des
grammaires et des règles (`scripts/spec_checks/cross_check.py`) garde que chaque règle nommée est écrite avec ses
prémisses et que le constructeur qu'elle gouverne figure dans la grammaire des termes. La table à deux colonnes code ⟷
prémisse manquante reste à produire ou à vérifier, comme le consigne l'obligation ci-dessous.

Le sens réciproque (un programme dérivable est accepté) n'est pas un théorème : c'est une propriété d'implémentation,
énoncée ci-dessous comme exigence, et non une prémisse promue.

Une hypothèse est nécessaire et elle est nommée ici plutôt que découverte plus loin : la _frontière de confiance_ du
§{num "sec:c3-structures-ouvertes-effets-et"}[] doit être un objet du jugement. Tant qu'elle lui reste extérieure, ses
trois franchissements constituent des restrictions non exprimées, et l'énoncé est faux. La ranger du côté de
l'intégrité, comme le fait cette section, est donc la condition de l'énoncé et non un aménagement de présentation.
:::

:::note
_Obligation ouverte._ La table code ⟷ prémisse manquante est à générer ou à vérifier contre la grammaire et les règles
courantes, et l'inventaire fini des codes à versionner. La réciproque (tout programme dérivable est accepté) n'en
découle pas ; elle relève de l'exigence qui suit.
:::
::::
::::requirement (label := "thm:completude_verificateur") (level := "compilation") (state := "not-applicable") (evidence := "none") (scope := "graded-typing")
:::title
le vérificateur n'émet que des codes de la correspondance
:::

:::statement +titled
Aucun refus hors de la table code ⟷ prémisse

Le vérificateur n'émet aucun code d'erreur hors de la correspondance entre codes et prémisses manquantes. Route : mesure
(chaque code émis par l'implémentation est comparé à la table) ou démonstration, si le vérificateur est dérivé des
règles.
:::

:::note
_Obligation ouverte._ Exigence d'implémentation, distincte de l'énoncé logique de complétude : sa vérification passe par
la mesure ou par la dérivation du vérificateur à partir des règles.
:::
::::
Le raccord de `ERR-TOP-001` à cet énoncé reste à établir (§{num "sec:c5-s-expressions-universelles"}[]).
La lecture refuse une forme de couche 2 dans un bloc de couche 3 avant de connaître le type de la fonction.
Ce refus vaut aussi pour un appel pur écrit entre parenthèses dans un bloc de couche 3.
Pour rattacher ce code à un échec de dérivation, la table doit identifier la prémisse qui relie forme et couche.
La seule absence d'effet ne rend pas cette imbrication admissible.

Ces trois lois valent des instances plates énumérées ci-dessus ; elles ne se propagent pas gratuitement à leurs
compositions. La commutativité de la fusion d'un `GSet` de `LWWRegister` ne se déduit pas de celle du $`\sqcup` de
l'ensemble : elle porte sur les registres qu'il contient, et l'induction structurelle ordinaire n'y accède pas. Les
règles d'induction standard n'induisent que sur la structure de premier niveau et laissent intactes les données
internes. L'induction _profonde_ y répond : elle induit sur toutes les données structurées présentes et se spécialise en
les règles standard {cite "johannDeepInductionInduction2020"}[]. Un CRDT composé n'hérite donc des lois de ses
constituants que sous un principe d'induction profonde sur le type composé, que la déclaration du type doit exposer. La
mécanique de réconciliation elle-même (quand et comment la fusion s'exécute au sein de l'orchestrateur) relève du
chapitre 4.
