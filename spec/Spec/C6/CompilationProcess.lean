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

#doc (Manual) "Le processus de compilation" =>
%%%
file := "c6-le-processus-de-compilation"
tag := "c6-le-processus-de-compilation"
%%%

{label "sec:c6-le-processus-de-compilation"}

Compiler un programme K7PL, c'est établir, dans un ordre que presque rien ne permet d'inverser (la Phase~5 et la
suivante font exception, leur ordre étant un choix d'ingénieur que la section sur la vérification et le test reconnaît ;
une optimisation pouvant engendrer des contraintes que la Phase~5 avait déjà déchargées, ces deux phases sont à itérer
jusqu'à stabilisation plutôt qu'à enchaîner une fois), chacun des trois ordres de vérification du jugement germinal du
chapitre 1, puis effacer entièrement les preuves qui les ont établies, ne laissant dans le binaire final que le terme
qu'elles autorisent. Le pipeline présenté en figure {num "fig:comp-process"}[] décrit le parcours linéaire hors de
l'itération ; la boucle entre les phases 5 et 6 représente leur réexécution jusqu'à stabilisation. Hors de cette boucle,
chaque étape suppose la précédente acquise.

Un point de lecture s'impose avant de le suivre, car il évite une méprise sur ce que ces étapes sont, et lève une
objection de comptage. Ce ne sont pas huit _passes_ mais huit _ordres de vérification_, chacun supposant le précédent
acquis. La figure en montre dix, deux d'entre elles portant un numéro fractionnaire : ce sont des _points de contrôle_
intercalaires (l'analyse de configuration en 1.5, qui comprend la vérification d'acyclicité, puis sa résolution en 2.5)
et non des ordres supplémentaires, puisqu'elles n'établissent aucune des trois composantes du jugement. La numérotation
fractionnaire dit exactement cela, et le compte reste de huit. Une implantation en comptera bien davantage, et c'est la
configuration recommandée plutôt qu'une tension. Le cadre nanopass critique le compilateur organisé en un petit nombre
de passes monolithiques, difficile à comprendre et à maintenir, où même un développeur expérimenté introduit des défauts
subtils en modifiant une passe. Il recommande à la place une collection de passes fines n'accomplissant chacune qu'une
seule tâche, structure qui _aligne_ l'implantation sur l'organisation logique
{cite "sarkarEDUCATIONALPEARLNanopass2005"}[]. La littérature sur la compilation vérifiée y ajoute une seconde raison,
indépendante de la maintenabilité : une passe qui n'accomplit qu'une tâche se vérifie isolément
{cite "pattersonNext700Compiler"}[]. Deux sources, deux motifs, une même recommandation : et huit phases logiques n'en
contredisent aucun.

::::figure (label := "fig:comp-process") (src := "compilation-process") (alt := "Pipeline en serpentin : huit ordres de vérification et deux points de contrôle intercalaires. Une boucle entre ConstraintSolve (phase 5) et Optimize (phase 6) indique leur itération jusqu'à stabilisation.") (width := "90")
:::caption
Les huit ordres de vérification du pipeline de compilation
:::

:::desc
Dix étapes forment un serpentin : la rangée supérieure se lit de gauche à droite ; la flèche descend vers TermProof,
puis la rangée inférieure se lit de droite à gauche jusqu'à Link. La boucle entre ConstraintSolve et Optimize indique
leur itération jusqu'à stabilisation ; 1.5 et 2.5 sont intercalaires.
:::
::::

:::note
La figure place l'analyse syntaxique en 1 et ne représente pas séparément l'expansion.
Le texte distingue l'analyse en 0 de l'expansion en 1.
Une passe commune doit conserver l'arbre avant expansion si l'on veut contrôler cette frontière.
Deux passes distinctes exposent cet intermédiaire et demandent de préserver sa portée lors du transfert.
La figure place l'acyclicité en 1.5, le typage en 2, `TermProof` en 4 et `ConstraintSolve` en 5.
Le texte qui suit situe ces contrôles en 2, 3, 6 et 7.
La correspondance des phases reste à fixer avant d'utiliser leur numéro pour identifier une obligation.
:::

Tout commence par construire l'arbre syntaxique du texte du chapitre 5 et par y désucrer les sigils en attributs
(Phase 0) : un travail purement syntaxique, qui ne discute encore aucun des trois ordres.

L'expansion des macros (phase 1 dans ce récit) opère sur cet arbre avant le typage du programme.
Le confinement visé limite les lectures aux définitions en portée et les écritures à l'arbre construit.
Le chapitre 3 (§{num "sec:c3-structures-ouvertes-effets-et"}[]) laisse le mécanisme de contrôle ouvert.
Le profil à lectures déclarées doit en outre identifier les entrées, contrôler leur provenance et assurer leur rejeu.
Une autorité demandée par la macro doit être contrôlée avant son emploi.

La staticité de la syntaxe relève de {num "thm:staticite_syntaxe"}[].
La dérivation de la règle d'expansion relève de {num "thm:expansion_macro"}[].
Ces obligations restent distinctes de l'élaboration de la surface vers le noyau {num "thm:elaboration"}[]
et de la résolution des variables d'unification en phase 4.

Une passe de configuration (Phase 2) lui succède aussitôt. Elle collecte, à partir des définitions d'acteurs et des
`strand` de workflow, les ressources externes que le programme engage (fichiers, URL, capacités réseau) et en produit un
manifeste validable avant même qu'un type n'ait été inféré. Une dépendance externe manquante est ainsi découverte avant
que le reste du pipeline n'ait été investi dans un programme qui ne pourrait pas s'exécuter. C'est aussi là que le tri
topologique du graphe de câblage établit son acyclicité (chapitre 4, §{num "sec:c4-echelle-du-systeme"}[]) : un cycle y
produit
`ERR-ARC-001`.

Vient alors (Phase 3) l'établissement conjoint de la modalité $`\Delta` et du type $`A`. L'algorithme de Damas et Milner
en fournit le squelette. Sa propriété de principalité (un programme accepté reçoit le type le plus général possible)
vaut du fragment sans grade. Ce chapitre en montre l'adaptation aux modalités et aux types dépendants pragmatiques, au
prix assumé au chapitre 3 (§{num "sec:c3-structures-ouvertes-effets-et"}[]) d'une vérification bidirectionnelle à
signatures obligatoires plutôt que d'une inférence principale. Puisque toute définition de plus haut niveau porte une
signature (chapitre 3, §{num "sec:c3-structures-ouvertes-effets-et"}[]), le compilateur n'a pas à inférer le grade avant
d'unifier. Il procède bidirectionnellement, vérifiant les formes d'introduction contre les annotations et synthétisant
celles des éliminations, et défère au solveur les contraintes résiduelles sur $`\mathcal{R}`. Aucune séquentialisation
entre analyse de flot et unification n'est requise : elle ne le serait que pour une inférence complète à la
Damas-Milner, à laquelle le §{num "sec:c3-structures-ouvertes-effets-et"}[] renonce.

Ce même parcours unifie les types concrets et résout les types dépendants pragmatiques du chapitre 3
(§{num "sec:c3-les-contraintes-de-valeur"}[]), mais ne recopie aucun générique : un trou typé y reste une variable
d'unification de sa famille, que la Phase 4 ne généralise ni ne ramène à `Unit`, et dont la largeur attend le solveur de
la Phase 7. Unifier des types tout en ignorant encore lesquels de leurs habitants se dupliquent librement obligerait en
effet l'unification à raisonner simultanément sur deux treillis distincts, ce que rien dans l'algorithme de Damas et
Milner ne prévoit.

Cet ordre n'est toutefois que l'une des trois architectures attestées : le typage de DFuzz
{cite "deamorimReallyNaturalLinear2014"}[] exécute une passe de style Hindley-Milner puis une procédure de résolution de
contraintes, tandis que Granule {cite "orchardQuantitativeProgramReasoning2019"}[] et la théorie graduée dépendante de
Moon et al. {cite "moonGradedModalDependent2021"}[] procèdent par typage bidirectionnel adossé à un solveur SMT, sans
séquentialiser les deux treillis. K7PL retient la première pour la prévisibilité du temps de compilation, non par
contrainte algorithmique.

Lorsqu'un effet `Import` suspend cette unification (une source externe dont le type n'est pas encore connu), le
vérificateur reprend, une fois la source résolue, exactement où il s'était arrêté. Aucune copie n'étant faite avant la
Phase 8, les phases qui suivent vérifient chaque générique une seule fois, sous sa forme générique, et non chacune de
ses copies.

La phase de résolution (Phase 4) referme la composante $`A` du jugement. Les types existentiels du chapitre 3
(§{num "sec:c3-structures-ouvertes-effets-et"}[]) y reçoivent leurs `pack~/~unpack` explicites, effacés en surface mais
nécessaires au cœur vérifié. Un contexte complet (portant simultanément toutes les variables d'unification encore
ouvertes) permet de résoudre chaque égalité $`\hat\alpha := \tau` par substitution immédiate dans ce contexte plutôt que
par une substitution globale reconstruite à chaque pas. Ce qui reste, une fois cette résolution achevée, se généralise
différemment selon la couche. En couche 3, une variable non résolue reçoit par défaut le type `Unit`, ou le programme
est rejeté. En couche 2, seules les variables de rangée se généralisent, le reste retombant sur `Unit`. En couche 1, il
n'existe plus de variable d'unification à généraliser : la linéarité stricte a déjà tout déterminé en Phase 3.

La composante $`\mathcal{E}` ne peut se vérifier qu'à présent (Phase 5), une fois $`A` stabilisé : tout `perform` doit
être couvert par un gestionnaire, sous peine d'une erreur immédiate (`ERR-EFF-001`), et tout bloc `[ ]` doit satisfaire
$`\mathcal{E} = \emptyset` : la vérification de pureté qui, au chapitre 5 (§{num "sec:c5-mise-en-pratique"}[]), rejetait
un `HandlerResult` égaré en couche 3. Le narrowing déjà mobilisé en Phase 3 raffine au passage le type de chaque branche
d'un `match`, de sorte que cette vérification ne recommence rien depuis le début.

Après le contrôle de pureté, la phase 6 vise une procédure commune sur les indices de taille
(§{num "sec:c2-algebres-coalgebres-et-points"}[]).
La couche 3 exige la terminaison du pli par décroissance bien fondée.
La couche 2 exige la production de chaque observation demandée en temps fini sous les hypothèses du flux.
La garde doit encore être justifiée à travers les combinateurs.
Le partage de la procédure laisse ouverte la forme de la preuve, commune ou distincte selon la polarité.

Pour les automates du chapitre 4 (§{num "sec:c4-echelle-locale"}[]), la complexité du motif est validée
contre son annotation, et la profondeur d'un PDA supervisé contre le grade qui la borne.

Ce qui subsiste après cette preuve structurelle (Phase 7) : bornes numériques, débit, contraintes de rangée n'a rien de
plus simple à établir sans aide extérieure. Un solveur pour les contraintes de rangée les résout par ensembles
disjoints, tandis que le reste est exporté vers un solveur SMT externe, sur les théories dédiées du chapitre 3
(§{num "sec:c3-les-contraintes-de-valeur"}[]). Ces théories doivent être nommées, faute de quoi la prévisibilité
annoncée reste une intention~: l'arithmétique linéaire sur les entiers et les rationnels pour les bornes de taille et
les grades fractionnaires, les tableaux pour les accès d'arène, les fonctions non interprétées pour les prédicats de
raffinement opaques. La cible de la phase 7 est un fragment sans quantificateurs.
La décidabilité des théories prises séparément ne garantit pas celle de leur combinaison.
Le compilateur doit délimiter le fragment $`\mathcal T_0\subseteq\mathcal T_{\mathrm{K7PL}}` et établir sa décidabilité.
Il doit rejeter avant soumission toute obligation extérieure au fragment en indiquant la cause du refus.
La délimitation et la preuve de terminaison de la procédure sur ce domaine restent ouvertes.

Soit $`H` la conjonction des hypothèses traduites et $`P` la propriété à établir sous ces hypothèses.
La requête de réfutation porte sur $`H\land\neg P`.
Un verdict d'insatisfiabilité exige une preuve reconstruite ou un certificat contrôlé indépendamment.
Un contre-exemple doit satisfaire les hypothèses et réfuter la conclusion.
Les deux voies demandent de justifier la traduction entre l'obligation et la requête.
Un verdict inconnu, un budget épuisé ou une justification invérifiable laisse l'obligation ouverte.
Le compilateur doit alors refuser de la tenir pour acquise.

La phase 7 applique ce contrôle aux résultats internes comme aux résultats importés.
À la frontière de paquet, le certificat doit en outre accompagner l'obligation pour permettre sa vérification.
La répétition d'une réponse dans le même environnement ne la valide pas.
Ce contrat ne présume aucune intégration effective du solveur ni du vérificateur de certificats.

Une réserve porte sur l'ordre de cette phase et de la suivante. Les optimisations que la
Phase~8 conduit (déforestation, _inlining_, défonctionnalisation) transforment les contextes et peuvent donc engendrer
des contraintes de grades que la Phase~7 avait déjà déchargées~: une boucle fusionnée multiplie les grades de ses deux
corps, un appel intégré substitue son contexte à l'échelle de son propre grade. Le pipeline suppose ici une dépendance à
sens unique qui n'est pas établie, et la conduite correcte est d'itérer les deux phases jusqu'à stabilisation plutôt que
de les enchaîner une fois. Ce que la suite linéaire décrit n'est donc pas le modèle défendu, et l'écart se referme par
un énoncé plutôt que par une figure.

La monomorphisation ouvre la Phase 8, une fois que la Phase 7 a borné chaque trou typé : elle ne s'exécute qu'une seule
fois, chaque largeur étant connue, de sorte qu'une instance ne porte qu'un nom, celui de ses types concrets, et que les
phases suivantes n'ont plus jamais à réinférer un type déjà rendu concret. Un trou dont le solveur ne borne aucune
valeur n'a pas de largeur à recevoir, et le programme est refusé (`ERR-SMT-003`).

Elle procède par collecte. Partant des racines de l'unité de compilation (ses points d'entrée et ce que son interface
exporte), elle suit les usages, instance par instance, jusqu'à ce qu'aucune nouvelle n'apparaisse, et ne fabrique que
les instances atteintes ; une table indexée par les arguments de type garde celles qui le sont déjà. Une instance est
nommée par le condensat de l'AST normalisé de son générique et de ses arguments de type, comme le binaire l'est par le
sien : une
instance dont deux unités ont besoin est fabriquée une fois et liée une fois. Un générique d'une
autre unité s'instancie dans l'unité qui l'emploie, sa source voyageant dans l'interface. Les
instances sont gardées dans un cache indexé par leur condensat : un changement de cette source qui
laisse inchangé l'AST normalisé du générique ne recompile rien, et un changement réel ne recompile que les instances de
ce générique, non les unités qui les emploient. Chaque instance nouvelle décrémente le budget de spécialisation écrit
dans la source, et une instance déjà fabriquée ne coûte rien. Une chaîne d'instances dont les types croissent sur un
cycle, comme en produit la récursion polymorphe, est refusée quel que soit le budget (`ERR-POL-003`), et le refus nomme
le cycle. Rien n'est partagé à l'exécution, ni dictionnaire ni table (`ERR-POL-001`) : les rangées de la couche 2
s'instancient comme les types, et les gestionnaires d'effets gardent le passage de capacités, une capacité étant une
valeur de couche 1.

Ce que chaque passe doit préserver n'est pas la même chose pour toutes, et le document ne l'avait pas déclaré. Quatre
invariants se distinguent, qui ne sont pas comparables : la dénotation, le jugement gradué, la trace projetée, la
représentation. La trace $`\tau` est à la fois une grandeur de coût que P3 veut minimiser et un observable de sûreté que
la composante de niveau veut non divulgant ; si la durée est observable au niveau $`\ell`, fusion de boucles,
déforestation et _inlining_ ne sont pas admissibles dans le code où la non-interférence temporelle est revendiquée.

::::k7table (label := "tab:invariants-de-passe") (align := "lll")
:::caption
Ordre de préservation : ce que chaque invariant porte et qui doit le préserver
:::

:::table +header
* * Invariant
  * Objet
  * Qui doit le préserver
* * $`P_{\text{dén}}`
  * la dénotation dans la catégorie ambiante
  * toutes les passes
* * $`P_{\text{grad}}`
  * le jugement gradué $`\Delta \vdash_{\mathcal{G}} c : C \mid \varepsilon`
  * les passes d'abaissement
* * $`P_{\text{trace}}(\ell)`
  * la trace projetée $`\pi_\ell(\tau)`
  * les passes appliquées à une unité $`\ell`-sensible
* * $`P_{\text{repr}}`
  * l'identité binaire de l'état observable
  * l'environnement, sous le profil $`\Pi`
:::
::::

La règle d'interaction en découle : _une unité marquée $`\ell`-sensible n'admet que les passes qui préservent
$`P_{\text{trace}}(\ell)`_. Le point fixe est alors itéré exactement $`h` fois dans le code $`\ell`-sensible et évalué
de façon semi-naïve ailleurs ; fusion et déforestation sont admises partout sauf dans le code $`\ell`-sensible. Le
marquage est la composante de niveau que le jugement porte déjà : aucun mécanisme nouveau. Le théorème d'abaissement
devient « $`P_{\text{grad}}` est l'obligation de chaque passe », forme sous laquelle il se mécanise passe par passe, et
la compilation reproductible reçoit son critère : toute passe appliquée est déterministe et respecte
$`P_{\text{trace}}(\ell)` pour le niveau du binaire. Cette déclaration est une proposition ; elle ne résout pas le
conflit entre P3 et la non-interférence temporelle, elle le localise.

::::theorem (label := "thm:stabilisation_pipeline") (level := "langage") (role := "theorem") (state := "under-review") (evidence := "proofsketch") (scope := "compilation")
:::title
stabilisation du pipeline
:::

:::statement +titled
La boucle d'analyse et d'optimisation termine

Supposons que chaque tour termine, que tout tour qui modifie le terme consomme au moins une unité du budget de
spécialisation, que ce budget soit fini et ne croisse jamais, et qu'un tour sans changement soit reconnu comme point
fixe. Alors la boucle $`\text{Vérification} \to \text{Optimisation} \to \text{Vérification}` atteint un point fixe en un
nombre fini de tours.
:::

:::proofsketch
Par hypothèse, chaque tour termine, et chaque tour qui modifie le terme consomme au moins une unité du budget de
spécialisation, lequel est fini et ne croît jamais ; la mesure décroît donc strictement, et l'ordre sur les budgets
étant bien fondé, la suite des tours est finie. Un tour qui ne modifie pas le terme est reconnu comme le point fixe. Le
cas de la mise en ligne, seul à pouvoir engendrer de nouvelles obligations de grade, est traité par la borne que ce
chapitre lui donne déjà.
:::

:::note
_Obligation ouverte._ Les prémisses opérationnelles de l'énoncé (terminaison de chaque tour, consommation d'au moins une
unité du budget par tout tour qui modifie le terme, budget qui ne croît jamais, reconnaissance d'un tour sans changement
comme point fixe) restent à établir pour chaque transformation, l'intégration et la monomorphisation comprises, et à
tester.
:::
::::
Le recours à un solveur externe pose enfin la question de la _stratégie_ de vérification des obligations de budget, et
l'arbitrage y est plus contraint qu'il n'en a l'air. La littérature le pose dans ses propres termes : les techniques
d'analyse de ressource _automatisées_ sont restreintes à des familles de bornes relativement contraintes, tandis que les
techniques plus _expressives_, admettant des bornes qui dépendent des valeurs, reposent sur des preuves écrites à la
main {cite "knothLiquidResourceTypes2020"}[]. Or les grades de ce document dépendent de valeurs (grades fractionnaires,
rangées à grade de présence, $`\mathsf{Vector}(n, T)`) de sorte qu'une technique purement automatisée ne les couvrirait
pas ; et l'exigence de compilation bornée du §{num "sec:c6-exigence-compilation-bornee"}[] exclut les preuves manuelles.
Le point de rencontre est donc étroit, et il a un nom : des types à raffinement augmentés d'_annotations de potentiel_,
conduisant une analyse amortie. Ce n'est pas un dispositif à ajouter : le budget du grade _est_ un potentiel
(§{num "sec:g-semantique"}[]) et les contraintes de valeur du chapitre 3 _sont_ les raffinements : c'est la
reconnaissance que les trois pièces du dispositif sont déjà au document sous d'autres noms.

Une brique y manque toutefois, et elle est nommée. Les analyses de ce type s'arrêtent au premier gestionnaire : le
transfert de contrôle non local entre un effet et son gestionnaire avait résisté à toutes les techniques antérieures, et
n'a reçu qu'une seule réponse automatique {cite "chuHandlingExceptionsEffects"}[]. Comme ce langage a des gestionnaires
d'effets en couche 2, l'analyse de budget s'y arrêterait sans cette pièce. Sa limite est nette et vaut d'être reprise
plutôt qu'omise : elle est présentée pour un langage fonctionnel simple, avec des listes et des fonctions de potentiel
linéaires, et ses auteurs annoncent que les idées s'appliquent plus largement, ce qui n'est pas l'établir.

Cette itération ne termine que sous une condition qui se nomme. Chaque optimisation retire une construction~: la
déforestation supprime une structure intermédiaire, la défonctionnalisation une application d'ordre supérieur, la fusion
de boucles une itération. Sur ces trois-là, une mesure entière décroît strictement et l'itération s'arrête. L'_inlining_
fait exception~: il ne retire une indirection qu'en dupliquant un corps, de sorte que la taille du terme peut croître,
et avec elle le nombre de contraintes qu'un tour suivant engendrera. La terminaison ne suit donc pas de la seule
décroissance~; elle exige que l'intégration soit elle-même budgétée. La saturation par égalité l'est déjà : son graphe
de réécritures est borné par un grade, et c'est le même dispositif que l'intégration adopte~: un _budget de
spécialisation_, grade porté par l'unité de compilation, que chaque intégration et chaque monomorphisation décrémentent,
et dont l'épuisement arrête l'intégration au lieu d'échouer, ses appels restant en place. Il n'en va pas de même d'une
instance qui manque encore : rien n'étant partagé à l'exécution, un appel générique laissé sans sa copie n'aurait aucun
code à appeler, et le programme est refusé (`ERR-POL-002`). Le refus nomme le générique, la chaîne d'instances qui y
mène, le budget dépensé et celui qui suffirait. Ce budget est le même objet que celui qui borne la monomorphisation,
laquelle n'est qu'une intégration dirigée par les types~: une seule décision les gouverne. Sous les prémisses du
théorème {num "thm:stabilisation_pipeline"}[], l'itération est alors un point fixe atteint en un nombre de tours borné
par la somme des budgets ; que chaque tour termine, les trois autres optimisations faisant strictement décroître une
mesure entière que rien n'augmente, est l'une de ces prémisses, et elle reste à établir.

Pour ne pas dépendre d'une preuve non vérifiée, chaque indice fourni par le développeur (`invariant`, `witness`,
`lemma`) est soumis, en mode `+verify`, à un test par propriétés dont le nombre d'itérations reste lui-même un grade
borné. Un indice qui échoue ainsi entraîne le rejet immédiat de la preuve qui s'appuyait sur lui (`ERR-SMT-002`), plutôt
que de laisser une incohérence se propager jusqu'au binaire final. Lorsque la contrainte est assez simple, le joint du
treillis de précision (chapitre 2, §{num "sec:c2-adjonctions-et-enrichissement"}[]) fournit directement la plus petite
borne supérieure requise, économisant l'appel au solveur externe pour tout ce qui ne l'exige pas réellement.
