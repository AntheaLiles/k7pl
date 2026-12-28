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

#doc (Manual) "Ce qu'une macro déclare" =>
%%%
file := "c5-ce-qu-une-macro-declare"
tag := "c5-ce-qu-une-macro-declare"
%%%

{label "sec:c5-ce-qu-une-macro-declare"}

Une macro de bibliothèque expose une interface pour que le site d'appel puisse contrôler ses exigences.
Reproduire l'expansion ne dit pas quelles ressources le code produit emploiera.

Une chose se déduit avant même d'être déclarée, et il vaut la peine de la retirer de l'interface plutôt que de l'y
laisser par prudence : la _spécialisation_. Les liens entre une macro générale et ses variantes sont de deux espèces
seulement : poser deux termes égaux l'un à l'autre, ce qui est une contraction, et poser un terme égal à l'identité, ce
qui est une substitution d'unité et non un affaiblissement. La structure qui en résulte est l'_ordre d'instance_ sur les
termes, calculable par filtrage dans un sens et par anti-unification dans l'autre
{cite "hoekstraCombinatorNdimensionalArray"}[]. Un compilateur peut donc _dériver_ quelle spécialisation s'applique à un
site d'appel, au lieu de la faire déclarer par l'auteur de la bibliothèque. Ce que l'interface doit porter est ce qui ne
se déduit pas ; la hiérarchie de spécialisation, elle, se calcule.

La forme de cette interface n'est pas à inventer. _Une déclaration de macro est le jugement germinal porté d'un étage_
(ce que l'expansion exige, ce qu'elle est, ce qu'elle produit) et les trois composantes s'y instancient sans qu'aucun
mécanisme nouveau soit requis. Ce paragraphe l'établit composante par composante, puis en tire la règle de typage d'une
expansion, laquelle se révèle _dérivable_ plutôt que posée.

# Les trois composantes, au niveau macro
%%%
tag := "c5-ce-qu-une-macro-declare-les-trois-composantes-au-niveau-m"
%%%

$`\Delta` : _ce que l'expansion exige de ses arguments_. L'hygiène {num "thm:hygiene"}[] ne règle pas les usages.
Deux copies d'un arbre ne donnent aucun droit de contraction sur une capture linéaire.
Chez Girard, l'exponentielle autorise cette règle {cite "girardLinearLogic1987"}[].
K7PL demande à la macro de déclarer un grade $`r` par métavariable.
La substitution graduée motive la mise à l'échelle $`r \cdot \Delta` {cite "orchardQuantitativeProgramReasoning2019"}[].
Pour deux emplois conjoints, une capture de demande un passe à deux et sort du fragment linéaire.
La preuve pour l'expansion reste à construire, notamment pour les emplois dans des branches exclusives.

$`A` : _ce qu'elle est_. Le type déjà donné, précisé de ce que l'arbre porte : l'AST étant intrinsèquement indexé par la
portée _et par le type_, une macro a le type $`\mathsf{AST}\,\Gamma\,A_1 \to \cdots \to \mathsf{AST}\,\Gamma\,A_n \to
\mathsf{AST}\,(\Gamma, \overline{x})\,B`. L'extension de portée $`\overline{x}` y est la déclaration d'anaphore du
paragraphe précédent ; elle appartient à cette composante et non à une autre.

$`\mathcal{E}` désigne ici l'effet du code produit. L'expansion a son propre contrat.
Une macro peut produire un envoi sans rien envoyer durant la compilation.
À l'inverse, une lecture pendant l'expansion peut sélectionner une constante dans un programme pur.

La cible d'expansion sans effet extérieur exclut la lecture d'un fichier, du réseau ou de l'horloge par la macro.
Une entrée fournie comme donnée explicite en amont exige d'en contrôler l'origine.
L'autre profil étudié autorise des lectures déclarées. Il doit les enregistrer et les rejouer.
À source égale, une entrée modifiée peut changer l'arbre. Une clé limitée au texte rend alors le cache incorrect.
Mokhov et ses coauteurs étudient les dépendances omises {cite "mokhovBuildSystemsCarte2018"}[].
Pour K7PL, la reproductibilité demande dans les deux cas de fixer les entrées pertinentes et de prouver le déterminisme.

Le grade $`r_i` borne la demande d'une métavariable $`x_i`.
Le compte $`n_i=\operatorname{occ}_i(m)` dénombre ses occurrences dans la syntaxe.
Sur un chemin séquentiel sans partage, chacune des occurrences exécutées contribue à l'effet du code produit.
Deux occurrences placées dans deux branches exclusives peuvent ne demander qu'un usage par chemin.
Une évaluation anticipée peut aussi produire un effet même sur un chemin sans occurrence.
Le passage de la syntaxe au coût demande donc le contrat d'évaluation.

# La règle d'expansion, qui n'est pas une règle
%%%
tag := "c5-ce-qu-une-macro-declare-la-regle-d-expansion-qui-n-est-pa"
%%%

::::formula (label := "eq:regle-expansion") (kind := "formule")
```
\begin{equation*}
\textsc{Expand}\;\frac{\;m : (x_i :_{r_i} \mathsf{AST}\,\Gamma\,A_i)_{i \leq n} \Rightarrow \mathsf{AST}\,(\Gamma,\overline{x})\,B \mid \varepsilon_{\mathrm{body}} \qquad \Delta_i \vdash t_i : A_i \mid \varepsilon_i\;}{\;\boxtimes_{i}\,\operatorname{Scale}_{\mathrm{Usage}}(\pi_U(r_i),\Delta_i) \;\vdash\; m(t_1,\ldots,t_n) : B \;\mid\; \varepsilon_{\mathrm{body}} \cdot \varepsilon_{i_1}\cdot\ldots\cdot\varepsilon_{i_k}\;}
\end{equation*}
```

:::caption
Typage d'une expansion de macro. On note $`\operatorname{Occ}(m)=(i_1,\ldots,i_k)` la suite des occurrences des
métavariables dans l'ordre du corps. Le produit des effets d'arguments respecte cet ordre et est donc celui de la
quantale, potentiellement non commutatif. $`\varepsilon_{\mathrm{body}}` est l'effet déclaré du code produit hors
arguments.
La cible $`\varepsilon_{\mathrm{exp}} = \mathbf{1}` demande un lemme sur le confinement et la projection observée.
La formule ne porte pas les lectures d'un profil à entrées externes. Ce profil demande un jugement séparé.
:::
::::
::::corollary (label := "thm:expansion_macro") (level := "langage") (role := "corollary") (state := "under-review") (evidence := "proofsketch") (scope := "syntax")
:::title
la règle d'expansion est dérivable
:::

:::statement +titled
Une macro n'ajoute rien au noyau

La règle {sc}[Expand] n'est pas un axiome du système : elle se dérive du lemme de substitution (théorème
{num "thm:substitution"}[]) appliqué à chaque occurrence du corps, puis de la composition séquentielle des effets dans
l'ordre syntaxique des occurrences. La mise à l'échelle du contexte et la composition séquentielle des effets sont
traitées séparément comme dans l'architecture factorisée. C'est l'instance du théorème d'élaboration (théorème
{num "thm:elaboration"}[]) où la forme de surface est un appel de macro.
:::

:::proofsketch
Sur un chemin séquentiel, décomposer le corps en segments $`b_0,\ldots,b_k` séparés par des occurrences.
Si chaque occurrence exécute son argument, l'effet attendu s'écrit
$`b_0\cdot\varepsilon_{i_1}\cdot b_1\cdots\varepsilon_{i_k}\cdot b_k`.
La formule affichée regroupe les segments en tête. Chaque déplacement demande une justification.
Le regroupement est exact quand toute opération propre au corps précède les occurrences.
Il l'est aussi si chaque effet déplacé commute avec ceux qu'il traverse.

Pour les usages, additionner les demandes sur le chemin avant de les comparer au grade déclaré.
Deux emplois unitaires demandent deux unités. Appliquer le grade deux à chaque occurrence en demanderait quatre.
Le passage aux branches demande ensuite la jointure des demandes admissibles et le transport des budgets.
:::

:::note
_Limite de la factorisation._ Dans le monoïde libre, le corps émet $`a` puis $`b` autour d'un argument qui émet $`x`.
Le journal est $`axb`. Le préfixe annoncé donne $`abx`. Les coûts unitaires coïncident et les journaux diffèrent.
La lecture par préfixe conserve une interface compacte et demande une preuve de commutation ou d'ordre.
Une interface qui conserve les positions accepte les émissions intercalées et doit exposer les segments par chemin.
Remplacer les journaux par leur longueur perdrait l'observation visée.
:::
:::note
_Obligation ouverte._ Reste à aligner la règle {sc}[Expand] formelle sur l'ordre des occurrences et sur l'énoncé exact
du lemme de substitution, métavariables répétées ou inutilisées comprises.
:::
::::
# Ce que le vérificateur contrôle avant expansion
%%%
tag := "c5-ce-qu-une-macro-declare-ce-que-le-verificateur-controle-a"
%%%

C'est le critère auquel cette interface se juge : les quatre contrôles portent sur le _corps de la
macro_, sont syntaxiques, et se font _une fois pour toutes_ à la définition. Un site d'appel ne lit
ensuite que la déclaration. Que ces contrôles suffisent dépend toutefois de leur alignement avec la règle {sc}[Expand]
et le lemme de substitution, métavariables répétées ou inutilisées comprises : ce point reste soumis à l'obligation
ouverte du théorème {num "thm:expansion_macro"}[].

::::k7table (label := "tab:c5-controles-avant-expansion") (align := "lZ{1.33}Z{0.67}")
:::caption
Les quatre contrôles que le vérificateur porte sur le corps de la macro avant expansion
:::

:::table
* * 1
  * le grade $`r_i` majore le nombre d'occurrences de $`x_i` dans le corps
  * comptage
* * 2
  * l'effet $`\varepsilon_{\mathrm{body}}` majore les opérations du corps hors occurrences des arguments
  * lecture des opérations employées
* * 3
  * la couche déclarée admet les opérations du corps
  * appartenance
* * 4
  * l'extension de portée déclarée est celle que le corps opère
  * comparaison d'index
:::
::::

_C'est ce qui rend une bibliothèque tierce auditable_ : la macro est vérifiée à sa définition, et chaque appel fait
confiance à une déclaration dont on sait qu'elle a été contrôlée.

# Trois choix, et ce qui les décide
%%%
tag := "c5-ce-qu-une-macro-declare-trois-choix-et-ce-qui-les-decide"
%%%

Le grade déclaré est une _borne_. Un comptage global majore les deux chemins d'une alternative.
Avec un emploi de chaque côté, il compte deux et peut exclure un programme affine.
Un calcul par chemin donne un pour la jointure des deux demandes et doit justifier l'exclusivité.
Le contrôle sur le corps et la règle du noyau restent à relier dans ce cas.

La couche est *déclarée*, non inférée. L'inférer demanderait d'inspecter le corps, ce qui est possible mais contraire à
l'objet : une interface se lit, elle ne se calcule pas. La déclaration est en revanche _vérifiée_ contre le corps, par
le contrôle 3 ci-dessus : déclarée et contrôlée, comme le grade l'est.

Le *polymorphisme en grade* est admis, et sous une restriction. Sans lui, deux macros ne différant que par le grade de
leur argument devraient être écrites deux fois, ce qu'aucune bibliothèque ne supporterait. Une macro peut donc
quantifier sur une variable de grade, mais _en position préfixe seulement_ : la quantification est instanciée au site
d'appel, où le grade est connu, de sorte que tout contrôle se ramène à une instance close. Admettre un rang supérieur
ferait porter au vérificateur des contraintes de grade à variables sous quantificateur, dont la décidabilité n'est pas
acquise, et P3 veut qu'aucune obligation de compilation ne le soit pas.

# La limite, et elle est réelle
%%%
tag := "c5-ce-qu-une-macro-declare-la-limite-et-elle-est-reelle"
%%%

Une macro peut _analyser_ son argument plutôt que le placer : inspecter sa forme et brancher dessus, tradition Lisp dont
ce chapitre se réclame. Le nombre d'occurrences dépend alors de l'argument, et non plus du seul corps.

Une partie du cas est couverte, et par un appareil que le document possède déjà : la gradation étant _indexée_ (chapitre
1, §{num "sec:c1-axiomatique-germinale"}[]), un grade déclaré peut être une fonction d'un indice porté par le _type_ de
l'argument (la longueur d'un vecteur littéral, par exemple). C'est la quatrième fois que l'indexation paie un cas qu'on
croyait hors de portée.

_Ce qui reste dehors est nommé plutôt que passé sous silence_ : une macro qui branche sur la _forme
syntaxique_ de son argument (selon qu'il est un littéral ou une variable) n'est pas couverte, sa
dépendance ne passant par aucun indice de type. Une telle macro doit déclarer le maximum sur les formes possibles, ou se
voir refusée. K7PL prend la première voie et la déclare imprécise : c'est le même arbitrage que partout ailleurs dans ce
document : sur-approximer plutôt que renoncer.

Cette même métaprogrammation absorbe des protocoles binaires hérités sans qu'aucun automate n'ait à être écrit à la
main. Le développeur exprime, de façon déclarative en couche 2, les en-têtes, les tailles de champs et l'ordre des
octets d'un protocole existant. Le système de macros en dérive à la compilation le `{deftype}` correspondant ainsi que
le DFA de validation optimisé (chapitre 4, §{num "sec:c4-echelle-locale"}[]). Une bibliothèque pour un protocole legacy
n'est, de ce point de vue, qu'une macro parmi d'autres : jamais un module distinct nécessitant du code non vérifié.
