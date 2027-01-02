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

#doc (Manual) "Notations spécialisées" =>
%%%
file := "c5-notations-specialisees"
tag := "c5-notations-specialisees"
%%%

{label "sec:c5-notations-specialisees"}

Trois familles de notations se posent sur cette grammaire commune, chacune pour une raison distincte : la concision du
calcul tacite, la performance des motifs structurés, et l'introspection du compilateur sur son propre AST.

La couche 3 admet, en plus de l'écriture nommée, une notation point-free héritée d'APL, de BQN et d'Uiua. Chaque
opération de la bibliothèque standard y porte un glyphe Unicode concis et un alias textuel strictement équivalent au
niveau de l'AST. `⌊` et `min`, `⊏` et `select` dénotent une seule et même macro : l'éditeur peut afficher l'un ou
l'autre sans toucher au programme sous-jacent, dont les fichiers gardent l'alias. Les arités étant typées, un glyphe
employé sous deux arités porte un alias pour chacune : `≠` seul est `length`, `≠` entre deux arguments est `neq`. Un
service d'édition qui calcule sa réponse depuis les types plutôt que depuis le texte a son précédent opérationnel
{cite "bourMerlinLanguageServer"}[].

Cette dualité suit la règle de Stroustrup : la concision au glyphe pour qui la pratique, l'explicite à l'alias pour qui
découvre. La formule suppose sans le dire que le choix appartient au _lecteur_, et cela se dit, car cela commande ce que
l'outillage doit porter. Le style dépend en réalité des choix des auteurs _et_ de ceux des lecteurs, distinctement, et
un dispositif qui ne servirait que les seconds ne rendrait qu'une moitié du service {cite "cohenCodeStyleSheets2025"}[].
La même source signale que la difficulté technique n'est pas la sélection de l'affichage mais la _mise en page_ des
blocs imbriqués (remarque qui vise une syntaxe à expressions symboliques plus que toute autre, et qui est donc à porter
au compte de ce chapitre plutôt qu'à celui d'un outillage futur).

Les trains composent les primitives sans nommer leurs arguments (§{num "sec:c5-s-expressions-universelles"}[]).
Avec deux mots monadiques, `[f g]` dénote $`x\mapsto f(g(x))`.
Avec un premier mot dyadique et un second monadique, `[g h]` dénote $`x\mapsto g(x,h(x))`.
Le second assemblage emploie deux fois la même entrée. Son arité seule ne donne aucun droit de copie.
À arité fixée, la pile évalue les opérandes de droite à gauche.

_Le premier ordre._ Lambek étudie la complétude fonctionnelle des catégories cartésiennes
{cite "lambekFunctionalCompleteness1974"}[].
Hasegawa distingue le calcul contextuel κ et le calcul fonctionnel ζ {cite "hasegawaDecomposing1995"}[].
Dans κ, abstraire un paramètre $`x:C` d'une flèche $`f:A\to B` donne une flèche $`C\times A\to B`.
La projection $`C\times 1\to C` doit être inversible pour tout $`C` pour que le produit soit cartésien
au sens de sa proposition 3. Le modèle des fonctions satisfait cette condition.
On y pose $`\mathrm{lift}_A(c)(a)=(c,a)` et $`(\kappa x.f)(c,a)=f[c/x](a)`.
Le paramètre fait partie des données d'entrée. Le calcul ζ traite la dimension fonctionnelle de la décomposition.

_Compilation expérimentale._ Prenons les entiers sans débordement et un contexte $`X=\mathbb Z`.
Dans `[sub neg]`, le mot `neg` agit de $`X` vers $`X` et `sub` de $`X\times X` vers $`X`.
Le train dénote $`\mathrm{sub}\circ\langle\mathrm{id},\mathrm{neg}\rangle`.
Sur une pile initiale $`S`, avec le sommet à droite, lire $`x` donne $`S,x`.
Prendre l'opposé puis relire l'entrée donne $`S,-x,x`. La soustraction dépile la gauche en premier et rend $`S,2x`.
Dans `[sub 1]`, la même convention donne $`S,1,x` puis $`S,x-1`. Inverser les opérandes conserve les types.
Pour $`x=5`, le résultat devient $`-4` au lieu de $`4`.

L'égalité testée conserve la valeur et le reste de la pile. Elle laisse ouverts le coût et la taille maximale de pile.
Les deux lectures de $`x` utilisent la structure cartésienne de la couche 3.
Le même schéma ne peut recopier une capture affine de couche 2 ni une ressource linéaire de couche 1.

_Un mot comme donnée._ Les modifieurs `´`, `¨` et `↢` désignent le pli, l'application à chacun et la liaison gauche.
Le pli d'une opération connue peut se spécialiser en code du premier ordre.
Si l'opération est fournie à l'exécution, le pli reçoit une fonction comme donnée.
Pour un ensemble fermé d'opérations, un choix par étiquette offre une autre compilation de premier ordre.
Le chapitre 6 prévoit la spécialisation dans la limite de son budget, puis le passage aux étiquettes
{cite "brandonBetterDefunctionalizationLambda2023"}[].
Le premier chemin consomme du budget de spécialisation. Le second demande un ensemble complet de cas.
Pour une fermeture, il doit aussi transporter les captures et leurs droits.
Le calcul κ seul ne justifie ni cet abaissement ni la terminaison de l'ensemble de la couche 3.

Le nombre d'opérations qu'une telle bibliothèque peut porter est la seule grandeur non bornée de tout le nommage de ce
langage, et il se dit tout de suite qu'aucun seuil ne se cite. La littérature ne rend pas de nombre au-delà duquel le
coût de vocabulaire dominerait. Ni la revue de la lisibilité, ni celle des messages d'erreur, ni les deux rétrospectives
de langages dont le vocabulaire a crû sur un demi-siècle. Celle d'APL, écrite en deux temps à quarante-deux ans
d'intervalle, et celle du C++, qui sont des témoignages de concepteurs et vont d'ailleurs en sens contraire
{cite "falkoffEvolutionAPL1978,huiAPL19782020,stroustrupThrivingCrowdedChanging2020"}[]. Le budget de la bibliothèque
est donc une décision de conception, à assumer comme telle, et non un seuil emprunté. Ce qui existe à la place n'est pas
un plafond mais un prix unitaire : la carte de justesse par jeton estime la justesse d'un novice _jeton par jeton_, et
dit lesquels coûtent plutôt que combien sont de trop {cite "stefikEmpiricalInvestigationProgramming2013"}[]. C'est
l'instrument à employer si ce budget doit un jour se défendre par la mesure.

Un dernier bénéfice de la forme choisie ne passe pas par la lisibilité : elle rend le code _retrouvable_. Les outils de
recherche syntaxique exploitent la structure d'arbre du code et sont à ce titre plus expressifs que la recherche par
chaîne ou par expression régulière. Leur limite est que la requête doive être un fragment complet et analysable, ce qui
rend inutile toute requête en cours de frappe, et le travail qui lève cette limite le fait en ne demandant qu'un
découpage en jetons, avec des jokers conscients de l'arbre construits sur des _automates d'arbres_
{cite "matuteSyntacticCodeSearch2024"}[]. Une syntaxe à expressions symboliques y est structurellement favorable : tout
fragment y est déjà un arbre, et le jeton de tête suffit à désigner la forme cherchée. Le mécanisme invoqué est celui-là
même dont le chapitre 4 fait sa théorie, de sorte que le langage porte déjà les moyens de son propre outil de recherche.

Les R-expressions et les X-expressions (dont le chapitre 4 (§{num "sec:c4-echelle-locale"}[]) a déjà donné la sémantique
d'exécution pour les premières) sont des types de données intégrés au langage, avec une syntaxe qui leur est propre
plutôt qu'une bibliothèque que l'utilisateur pourrait redéfinir. Cette syntaxe bénie a un prix, nommé au
§{num "sec:c5-s-expressions-universelles"}[] ; son bénéfice immédiat est de permettre au compilateur des optimisations
qu'aucune construction générique ne rendrait possibles : la fusion d'un motif R-expression et d'un flux X-expression en
un seul automate `K7PL.FSM`, sans conversion intermédiaire en chaîne de caractères. Une X-expression s'écrit
`(tag-symbole [attributs] enfants...)` ; ses attributs occupent un espace de pile linéaire de couche 3, si bien qu'un
calcul de couche 2 destiné à y figurer doit d'abord être matérialisé par un `let` avant d'être injecté, sous peine de la
même erreur `ERR-TOP-001` rencontrée au §{num "sec:c5-s-expressions-universelles"}[].

La métaprogrammation exploite l'homoiconicité. L'expansion transforme un AST en un autre avant le typage du programme.
Cette signature décrit l'entrée et la sortie. Les effets de la transformation relèvent du contrat de la macro.
L'évaluation `comptime`, marquée par le sigil `#`, évalue une expression de couche 2 ou 3 pour produire une
constante dans la section binaire `.rodata`. Cette phase ne change pas les invariants de la couche de l'expression : un
calcul de couche 3 reste pur ($`\mathcal{E}=\emptyset`), terminant selon les schémas admis et doté d'un coût de pile
gradué statiquement. Une expression de couche 2 conserve son contrat de productivité et ses effets ; elle n'hérite pas
de la terminaison ni de la pureté de couche 3. La façon dont une telle expression fournit une constante doit être
définie par le contrat de `comptime`. Les effets autorisés pendant l'expansion restent une question distincte.

Terra illustre la génération de code bas niveau à la compilation à partir d'un langage de métaprogrammation de haut
niveau. Racket fournit des mécanismes de séparation des phases et d'hygiène. Ces modèles éclairent des aspects distincts
de la métaprogrammation, mais n'imposent pas à K7PL un mécanisme de confinement ni ne prouvent l'absence d'effets
pendant l'expansion.

Le confinement des phases et la modularité des effets sont deux propriétés distinctes. L'expansion de macro relève de
l'_élaboration_ au sens de la littérature sur les effets d'ordre supérieur. Celle-ci établit que les opérations prenant
des calculs en argument (comme un gestionnaire) brisent la modularité des effets algébriques lorsqu'elles sont encodées
naïvement, sans interface d'effet. Une élaboration structurée peut rétablir cette modularité en composant les cas
séparément {cite "bachpoulsenHeftyAlgebrasModular2023"}[]. Le modèle actuel ne définit pas encore une interface d'effets
pour toutes les opérations introduites par macro et n'établit donc ni leur régime d'effets ni la modularité complète de
l'élaboration. Un confinement peut limiter leurs capacités, sans suffire à établir cette modularité. Une interface
propre aux opérations d'ordre supérieur permettrait de traiter séparément ces obligations.

L'AST visé est l'algèbre initiale d'une signature à opérateurs liants, indexée par la portée et le type.
La construction de $`\mu F` (§{num "sec:c2-algebres-coalgebres-et-points"}[]) demande ici un foncteur sur les contextes.
Allais et ses coauteurs donnent des parcours respectant types et portées {cite "allaisTypeScopeSafe2018"}[].
Fiore et Szamozvancev distinguent renommage, substitution et métasubstitution
{cite "fioreFormalMetatheorySecondorder2022"}[].
Le transfert exige de donner la signature de K7PL, puis de vérifier ces opérations sur chaque constructeur.

::::corollary (label := "thm:staticite_syntaxe") (level := "langage") (role := "corollary") (state := "under-review") (evidence := "proofsketch") (scope := "syntax")
:::title
staticité de la syntaxe
:::

:::statement +titled
La syntaxe est fixée avant toute exécution

Aucune construction de K7PL ne calcule un nom ; toute opération d'espace de noms vit au niveau
macro, où elle est typée par `binds`. Par conséquent la syntaxe d'un programme est fixée à l'issue
de la Phase 1, et aucune exécution ne la modifie.
:::

:::proofsketch
Par inspection de la grammaire, en quatre points. La seule construction qui produit un arbre est la _macro_, qui
transforme un AST en AST. L'expansion précède la vérification du programme et dépend du contrat du macro-système.
L'index borne les occurrences permises. La conservation de leur liaison demande un argument supplémentaire.
Aucune règle du jugement germinal ne construit un nom à partir d'une valeur : les noms sont des données de la
dérivation, non de l'évaluation.

Un cas pourrait sembler demander d'être regardé, parce qu'un programme ne l'écrit nulle part : le gestionnaire implicite
d'un acteur. La clause `:on` le déduit de la transition par la règle de `Result` (§{num "sec:c5-mise-en-pratique"}[]),
avant toute exécution, sans qu'aucun nom soit _produit_ ni cherché ; il ne menace donc pas l'énoncé.
:::

:::note
_Obligation ouverte._ L'argument par inspection ne vaut que si l'inventaire des mécanismes qui produisent de la syntaxe
est complet : reste à l'énumérer, macros et clauses `:on` comprises, et à relier la frontière de phase, l'index de
portée et la paramétricité de niveau méta à des règles formelles plutôt qu'à la prose.
:::
::::
Ce théorème porte sur la staticité de la syntaxe ; il ne fixe pas, à lui seul, la politique d'effets du macro-système.
Un confinement de l'expansion peut limiter les capacités des macros et contribuer à la sûreté.
La comparaison avec APL reste pertinente : la
syntaxe d'une instruction après exécution peut différer de sa forme antérieure
{cite "saalConsiderationsDesignCompiler1978"}[]. Pour K7PL, la staticité revendiquée doit découler de la relation
formelle entre syntaxe, expansion et élaboration, non d'un mécanisme de confinement non spécifié.

Une condition supplémentaire doit être nommée, car elle est distincte du confinement. Qu'une valeur soit close à la
compilation ne suffit pas à rendre libre le produit engendré par le métaniveau. Cela demande la _générativité_, qui
internalise le fait qu'un métaprogramme ne peut pas inspecter la structure des termes du niveau objet. C'est de cette
propriété, non de la clôture, que se tire la fermeture de l'univers des sommes de produits par la somme dépendante
{cite "kovacsClosurefreeFunctionalProgramming2024"}[]. La paramétricité du métaniveau en l'objet doit donc être établie
dans le modèle formel ; elle ne peut être attribuée au confinement tant que celui-ci n'est pas une exigence de
réalisation.

_L'hygiène visée_ rend la capture accidentelle inexprimable par construction.
L'index de portée écarte les occurrences hors contexte. Deux variables du même type peuvent appartenir à ce contexte.
Numérotons les variables à partir de zéro, de la plus récente à la plus ancienne.
Sous $`\lambda y`, la variable libre $`x` d'indice zéro devient la variable d'indice un.
Insérer zéro conserve la portée et capture $`x`. Le type du résultat seul accepte ces deux indices.

Dans l'exemple de Fiore et Szamozvancev, le schéma $`b(m)=c(m+x)` passe sous le lieur de $`y`.
Le transport décale $`x` et fixe le paramètre $`m`. L'instanciation donne alors $`b(y)=c(y+x)`.
L'image de l'injection $`i\mapsto i+1` exclut zéro. Cette exclusion porte sur les variables libres transportées.
K7PL demande que tout passage sous un lieur respecte cette injection ou son équivalent par renommage.
Le diagnostic doit distinguer un indice hors contexte d'un transport qui change la liaison.

K7PL conserve néanmoins l'anaphore délibérée : la macro qui introduit intentionnellement une liaison destinée au corps
de son site d'appel, tradition Lisp dont ce chapitre se réclame. Elle passe par une extension explicite de l'index de
portée, `binds`, qui apparaît dans le type de la macro. L'anaphore n'est ni interdite ni silencieuse, elle est visible
dans la signature, selon la même règle que ce document applique aux délimiteurs, au typestate et aux capabilités :
rendre coûteux et lisible plutôt qu'interdire. En interne, chaque variable porte un nom et un indice à la De Bruijn : le
nom préserve la lisibilité des messages d'erreur, l'indice résout le masquage sans renommage coûteux, et il ne s'affiche
que lorsqu'il est non nul : une variable jamais masquée reste, à l'écran, un nom nu.

Clinger et Wand retracent les techniques d'hygiène des macros {cite "clingerHygienicMacroTechnology"}[].
L'anaphore par extraction pose ici une question de composition.
Quand deux macros lient le même nom, l'extraction doit retrouver le lieur attendu.
K7PL vise leur composition par les extensions déclarées, sans coordination entre bibliothèques.
Pour deux extensions successives, l'ancien indice zéro devient deux. Les lieurs récents occupent zéro et un.
La preuve doit conserver ce transport lors de la composition et identifier chaque anaphore par sa déclaration.

Un précédent industriel existe sur le dispositif voisin : le délimiteur qui annonce un régime plutôt qu'une
construction. F# a introduit `async { … }` comme une réinterprétation _localisée_ des constructions de contrôle
existantes, plutôt que comme un jeu de primitives nouvelles, et la forme est devenue un standard de fait bien au-delà de
ce langage {cite "symeEarlyHistory2020"}[]. K7PL emploie la même figure aux mêmes fins de lisibilité. Ce qui y est neuf
n'est donc pas le délimiteur mais ce qu'il annonce : chez F# un régime d'évaluation, ici un _grade_, donc quelque chose
que le système de types vérifie plutôt qu'une convention que le compilateur interprète.

La forme de ce théorème dit d'où il vient.

::::lemma (label := "thm:hygiene") (level := "langage") (role := "lemma") (state := "under-review") (evidence := "proofsketch") (scope := "syntax")
:::title
hygiène des expansions
:::

:::statement +titled
La métasubstitution commute avec la substitution

Pour tout terme à métavariables $`M`, toute métasubstitution $`\theta` et toute substitution $`\sigma` portant sur les
variables d'objet, $$`(M\,\theta)[\sigma] \;=\; (M[\sigma])\,\theta` lorsque $`\sigma` ne touche aucune variable liée
par $`M`. Il en résulte qu'aucune expansion ne capture : une occurrence libre dans l'argument d'une macro reste libre
dans le résultat.
:::

:::proofsketch
L'induction visée compare les deux parcours de chaque constructeur.
Sous un lieur, relever la substitution et transporter les images de la métasubstitution doivent commuter.
Sur une métavariable, comparer les deux actions sur ses paramètres et ses variables libres.
L'action du renommage sur un préfaisceau ne fournit pas à elle seule une substitution de termes.
:::

:::note
_Obligation ouverte._ Fixer la fraîcheur, le renommage, l'égalité modulo $`\alpha` et le contexte des images.
Prenons une métavariable sans paramètre $`X`, avec $`\theta(X)=x` dans un contexte où $`x,y` ont le même type.
Si $`X[\sigma]=X` et si $`\sigma` échange $`x` et $`y`, aucun lieur n'intervient.
Le membre gauche donne $`y` et le membre droit $`x`. La condition sur les lieurs laisse passer ce cas.

Pour garder les images fixes, on peut fixer leurs variables libres ou ne laisser que les paramètres déclarés.
Elle limite les schémas ouverts. Reste à prouver la commutation sous cette hypothèse.
La lecture contextuelle transporte aussi les images par $`\sigma` en préservant les paramètres locaux.
Elle conserve les schémas ouverts et exige une loi de composition du transport.
Le membre droit devient alors $`(M[\sigma])\,(\theta[\sigma])` dans cet exemple.
La cible affichée reste à justifier avec une convention explicite.
:::
::::
::::conjecture (label := "thm:hygiene_graduee") (level := "langage") (role := "conjecture") (state := "proposed") (evidence := "proofsketch") (scope := "syntax")
:::title
hygiène graduée des expansions
:::

:::statement +titled
La même commutation, au grade déclaré

L'énoncé précédent porte sur l'AST non gradué. Sa version graduée (chaque métavariable $`x_i` portant son grade déclaré
$`r_i`, et la conclusion le contexte $`\boxtimes_i (r_i \cdot \Delta_i)`) est la même commutation, au contexte et à
l'effet près.
:::

:::proofsketch
La dérivation visée s'appuie sur {num "thm:expansion_macro"}[].
Deux variables de demande un peuvent avoir la même image. La demande jointe atteint alors deux.
La preuve doit suivre cette identification, le transport des budgets et l'ordre des effets.
:::

:::note
_Obligation ouverte._ L'état de conjecture est maintenu : les cas gradués du contexte et de l'effet restent à prouver,
et la version graduée n'hérite pas du résultat non gradué par son seul nom.
:::
::::
::::requirement (label := "thm:resucrage") (level := "langage") (state := "not-applicable") (evidence := "none") (scope := "syntax")
:::title
préservation de l'α-équivalence de surface
:::

:::statement +titled
Resucrage

L'α-équivalence de surface est préservée par l'expansion. Cette propriété ne se déduit pas de l'énoncé sur l'AST : elle
demande une algèbre de liaison de surface, que le document n'a pas.
:::

:::note
_Obligation ouverte._ L'exigence reste séparée tant qu'aucune algèbre de liaison de surface ni aucun désucrage
compositionnel ne sont fournis ; l'hygiène sur l'AST du noyau ne l'établit pas.
:::
::::
_Substitution et normalisation._ Le $`\sigma` de la substitution se distingue de la somme dépendante $`\Sigma`.
Dans le calcul d'objets d'Abadi et Cardelli, $`\varsigma` lie le récepteur d'une méthode
{cite "abadiPrimitiveObjects1996"}[].

K7PL n'implémente pas ce calcul d'objets. L'invocation y substitue l'objet au récepteur lié.
Le remplacement y change une méthode. Une lentille de K7PL lit et réécrit un champ sans lier de récepteur.

Le calcul $`\lambda\sigma` représente les substitutions dans la syntaxe {cite "abadiExplicitSubstitutions1991"}[].
Melliès y exhibe une réduction infinie d'un terme simplement typé {cite "melliesTypedExplicitSubstitutions1995"}[].
La préservation de la normalisation forte exige que toutes les réductions terminent pour chaque terme source
fortement normalisant. Le succès d'une stratégie particulière laisse les autres réductions à examiner.

Le témoin de Melliès se note, avec le premier indice égal à un et $`I=\lambda 1`, $`\lambda((\lambda(I(I\,1)))(I\,1))`.
Le terme source simplement typé est fortement normalisant pour β. Sa traduction à substitutions explicites
admet une suite infinie. La transcription Lean vérifie les deux propriétés sur le même terme.
La composition propage une substitution avant de simplifier le décalage. Un nouveau rédex apparaît
alors sous les clôtures.

On peut imposer la portée à chaque étape. Une substitution de $`n` vers $`m` fournit
$`n` images à $`m` variables disponibles. Le décalage passe de $`n` à $`n+1`.
Lean vérifie que chaque règle de la réduction transcrite préserve les indices de portée.
Le terme initial est fermé et la réduction infinie subsiste dans le sous-type des termes fermés.
La portée seule ne peut donc expliquer la terminaison de l'expansion de K7PL.
Il reste à établir cette propriété pour ses règles propres.

Pour $`\lambda_{\mathrm{ex}}`, Kesner établit cette préservation pour les termes du λ-calcul
{cite "kesnerSafeComposition2009"}[]. Changer les règles de composition change donc le problème.

Dans une traversée directe, le renommage descend sur les sous-arbres stricts.
On peut aussi suspendre ce travail en associant une pile de tâches à des sous-arbres.
Pour un renommage sans composition, remplacer une tâche par celles des fils retire un nœud de la somme des tailles.
Les deux stratégies terminent sur cet exemple. L'index de portée ne fournit pas cette mesure.
Réifier des substitutions composables demande de vérifier la simulation, la confluence et la normalisation forte.
La création de nouvelles expansions demande aussi une mesure sur les appels de macros.

L'hygiène graduée exige de confronter la demande cumulée au grade déclaré et au mode de chaque capture.
La conservation de l'α-équivalence de surface demande en outre une algèbre de liaison et un désucrage compositionnel
{cite "pombrioHygienicResugaringCompositional"}[].

_Fraîcheur et usage._ Dans le cadre nominal de Pitts {cite "pittsNominalSetsNames2013"}[],
les permutations à support fini agissent sur les noms et sur les termes.
Un support fini d'un terme est un ensemble fini de noms dont la fixation point par point laisse le terme inchangé.
Un nom est frais pour le terme s'il est hors de son plus petit support. Le réservoir de noms est infini.
Une opération équivariante commute avec ces permutations, sur tous ses arguments.

L'existence d'un nom frais ne fournit pas un sélecteur équivariant de noms.
Sur l'ensemble vide, une permutation qui échange le nom retenu et un autre fixe l'entrée et change la réponse.
Une construction peut en revanche produire une classe d'abstraction indépendante du représentant frais.
L'abstraction $`[a]t` identifie la liaison de $`a` dans $`t` à celle de $`b` dans le terme obtenu
en échangeant $`a` et $`b`, pour $`b` frais pour $`t`.
Nominal Isabelle fournit des types de données modulo ce renommage et des principes d'induction
{cite "urbanNominal2013"}[]. Leur emploi demande de justifier que les opérations respectent cette identification.

La représentation localement sans noms de Pitts {cite "pittsLocallyNameless2023"}[] garde les noms libres.
Elle représente une occurrence liée par un indice. L'indice zéro désigne ici le lieur le plus proche.
Ouvrir remplace l'indice visé par un nom. Fermer lie les occurrences de ce nom.
Le passage sous un lieur change la profondeur à laquelle ces opérations interviennent.
Les indices de portée de l'expansion doivent aussi décrire les dépendances des trous.

_Les deux inverses._ Sur les termes λ de l'exemple 2.11 de Pitts {cite "pittsLocallyNameless2023"}[],
les corollaires 2.5 et 2.8 distinguent deux hypothèses. La transcription en Lean traite les lieurs imbriqués.
Ouvrir à l'indice $`i` avec un nom frais puis refermer à cet indice restitue le terme.
Sans fraîcheur, refermer lie aussi les occurrences déjà libres de ce nom.
Dans l'autre sens, supposons que chaque indice libre à la racine soit strictement inférieur à $`i`.
Sous chaque lieur, la borne augmente de un. Fermer puis rouvrir restitue alors le terme.
Sans cette borne, une occurrence préexistante de l'indice $`i` peut devenir libre sous le nom introduit.
Ces égalités valent aussi pour un corps qui duplique son argument. La linéarité exige un contrôle supplémentaire.

_Exemple de couche 1._ Considérons un corps qui consomme le nom lié $`a` puis le nom libre $`x`.
Substituer $`a` à $`x` demande de renommer d'abord le lieur en un nom frais $`b`.
Le corps consomme alors $`b` puis le nom libre $`a`. Par indices, seule la seconde position change.
Sans renommage, les deux positions visent le lieur. La ressource libre disparaît et la demande liée double.
Un nom frais peut aussi être omis ou utilisé deux fois sans capture.
Sur ce fragment séquentiel, la couche 1 exige une consommation unique de la ressource liée.
Le transport des usages à travers les portées et les branches reste à démontrer pour l'expansion complète.

La cible forte couvre les bibliothèques tierces.
Une interface qui impose le transport des indices doit interdire de le contourner lors de la construction d'un arbre.
Un renommage à l'expansion demande pour sa part une preuve de fraîcheur et de préservation des liaisons.

Cet énoncé est une instance du schéma de commutation (chapitre 2, §{num "sec:c2-six-schemas-de-metatheorie"}[], théorème
{num "thm:schema_commutation"}[]), la transformation étant ici l'expansion et les deux niveaux le méta et l'objet. Un
langage à trois strates produit des énoncés de cette forme parce que chacune doit traverser l'autre sans la déformer, et
c'est le schéma qui porte cette raison une fois pour toutes.

L'expansion précède l'exécution du programme.
Un profil confiné doit montrer que la macro respecte ses capacités, même avant le typage du programme.
Un profil à lectures déclarées doit aussi garantir que ces lectures préservent les liaisons promises.
Dans les deux cas, sûreté de la frontière et hygiène demandent des arguments distincts.

Reste à dire de quoi la visibilité de l'anaphore est faite, faute de quoi `binds` resterait un mot. Une macro y déclare,
dans son type, l'_extension_ de l'index de portée qu'elle opère : là où une
macro ordinaire a le type $`\mathsf{AST}\,\Gamma \to \mathsf{AST}\,\Gamma`, une macro anaphorique
qui introduit les liaisons $`\overline{x}` a le type $`\mathsf{AST}\,\Gamma \to \mathsf{AST}\,(\Gamma, \overline{x})`.
L'index de portée du résultat n'est pas celui de l'argument, et cet écart _est_ la déclaration. Un appelant lit donc
dans la signature ce que la macro va lier chez lui, et le théorème ci-dessus vaut inchangé : il porte sur l'index reçu,
quel qu'il soit.
