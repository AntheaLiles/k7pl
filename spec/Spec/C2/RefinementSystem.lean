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

#doc (Manual) "Système de raffinement" =>
%%%
file := "c2-le-systeme-de-raffinement"
tag := "c2-le-systeme-de-raffinement"
%%%

{label "sec:c2-le-systeme-de-raffinement"}

Le projet est de réunir l'effacement, la non-interférence et la précision autour d'un même foncteur.
Leurs prémisses diffèrent. On distingue la construction commune des lois propres à chaque lecture.

_Trois emplois du raffinement._ Le premier relie les dérivations typées aux termes sous-jacents.
Le deuxième concerne les informations que la traduction vers les processus oublie.
Le troisième compare les comportements d'une réalisation à ceux que son modèle autorise.

Back étudie les transformations qui préservent la correction {cite "backCorrectRefinement1981"}[].
Morgan développe un programme par étapes à partir de sa spécification {cite "morganSpecifications1994"}[].
K7PL peut comparer chaque passe sous un contrat commun, au prix d'une preuve de composition.
Comparer directement la réalisation au modèle reporte la preuve sur le trajet entier.
Les deux voies exigent de préciser les observations et les hypothèses de progrès.
Une inclusion de comportements ne donne à elle seule ni réflexion des observations ni pleine abstraction.

Le cadre est celui des systèmes de raffinement de types {cite "melliesFunctorsAreType2015"}[]. On y part d'un foncteur
$`p : \mathcal{D} \to \mathcal{T}`, où $`\mathcal{T}` est une catégorie de _termes sous-jacents_ et $`\mathcal{D}` une
catégorie de _dérivations_ au-dessus d'eux. Les objets de $`\mathcal{D}` que $`p` envoie sur un même objet de
$`\mathcal{T}` en sont les _raffinements_. Ils forment la _fibre_ au-dessus de cet objet, et les morphismes de
$`\mathcal{D}` que $`p` envoie sur une identité y sont les morphismes _verticaux_ : ceux qui ne changent rien au terme
et tout à ce qu'on en sait.

Ce geste (indexer une famille par une base et raisonner fibre par fibre) est employé trois fois dans ce document, et la
parenté vaut d'être signalée puisqu'elle n'est pas une coïncidence. Les fibres de ce système de raffinement en sont le
premier emploi ; la famille d'effacements par niveau de sécurité, construite ci-après, le deuxième ; et la gradation
indexée des effets, que le chapitre 1 (§{num "sec:c1-axiomatique-germinale"}[]) vient de poser, le troisième. Cette
dernière notion est elle-même inspirée de la vue fibrée et destinée à donner la sémantique d'un système à raffinements
{cite "kuraCategoryTheoreticFrameworkDependent2026"}[] : c'est-à-dire de ce que le présent théorème énonce être K7PL.

Pour K7PL, les types raffinés et les interfaces de processus doivent former les objets des deux catégories.
Les dérivations et les processus jouent le rôle des flèches.
La traduction du chapitre 4 (§{num "sec:c4-le-calcul-de-processus"}[]) doit envoyer chaque dérivation
sur un processus entre les interfaces correspondantes.
Les grades et les effets latents disparaissent des annotations de l'image visée.
L'usage d'un canal et les communications sur les canaux distingués peuvent encore en dépendre.

::::theorem (label := "thm:raffinement") (level := "langage") (role := "theorem") (state := "under-review") (evidence := "proofsketch") (scope := "metatheory")
:::title
structure de raffinement
:::

:::statement +titled
Trois dispositifs, une seule structure

Soit $`\mathcal{T}` la catégorie du métalangage, $`\mathcal{D}` celle des dérivations de K7PL, et $`\llbracket \cdot
\rrbracket` la traduction du théorème {num "thm:traduction_metalangage"}[]. _Si_ $`\llbracket \cdot \rrbracket` est un
foncteur préservant le typage, alors $`(\mathcal{D}, \mathcal{T}, \llbracket \cdot \rrbracket)`
est un système de raffinement de types. Chaque corollaire ajoute ses propres prémisses.
:::

:::proofsketch
Le théorème {num "thm:traduction_metalangage"}[] vise la dérivabilité du séquent cible.
Pour obtenir le foncteur $`p`, on doit aussi vérifier, pour toutes dérivations composables,
$`p(1_A)=1_{p(A)}` et $`p(g\circ f)=p(g)\circ p(f)`.
La seconde loi demande de comparer la traduction de la composition à la coupure des traductions.
La première demande de réaliser l'identité sur chaque interface, y compris les fils de temps.
L'égalité des flèches doit être fixée et compatible avec la composition.
Le cas du {sc}[Let] du chapitre 4 distingue précisément la congruence et la réduction d'une coupure.

Au-dessus d'une interface $`S`, la fibre rassemble les types d'image $`S`.
Il reste à caractériser les différences que la traduction y efface.
Deux grades peuvent conduire à des interfaces différentes si l'un impose un service répliqué.
:::

:::note
_Obligation ouverte._ La construction ne vaut que sous sa prémisse : les catégories $`\mathcal{D}` et $`\mathcal{T}`, le
foncteur et la préservation du typage restent à fixer complètement, et la réserve sur l'induction de la traduction (note
ci-dessous) s'applique. Que la prémisse soit plausible n'établit aucune des trois lectures.
:::
::::

::::corollary (label := "thm:raffinement_effacement") (level := "langage") (role := "corollary") (state := "under-review") (evidence := "none") (scope := "metatheory")
:::title
l'effacement comme action sur les objets
:::

:::statement +titled
Première lecture

Sous les hypothèses du théorème {num "thm:raffinement"}[], si la Phase 8 efface exactement ce que $`\llbracket \cdot
\rrbracket` n'emporte pas (les grades et les effets), alors l'effacement de la Phase 8 est l'action de $`\llbracket
\cdot \rrbracket` sur les objets.
:::

:::note
_Obligation ouverte._ Reste à établir que la Phase 8 efface exactement les grades et les effets : son domaine doit
coïncider avec ce que la traduction n'emporte pas.
:::
::::

::::corollary (label := "thm:raffinement_non_interference") (level := "langage") (role := "corollary") (state := "under-review") (evidence := "none") (scope := "security")
:::title
la non-interférence comme indiscernabilité dans la base
:::

:::statement +titled
Deuxième lecture

Sous les hypothèses du théorème {num "thm:raffinement"}[], et pour une relation d'observation fixée sur $`\mathcal{T}`,
qui détermine ce que la sémantique cible distingue, la non-interférence du chapitre 1
(§{num "sec:c1-axiomatique-germinale"}[]) est l'énoncé que $`\mathcal{T}` ne distingue pas deux dérivations de même
image.
:::

:::note
_Obligation ouverte._ Restent à définir la relation d'observation sur $`\mathcal{T}`, les observations qu'admet la
sémantique cible et la notion de « même image », puis à montrer que la non-interférence du chapitre 1 s'énonce bien
ainsi.
:::
::::

::::corollary (label := "thm:raffinement_precision") (level := "langage") (role := "corollary") (state := "under-review") (evidence := "proofsketch") (scope := "graded-typing")
:::title
la précision comme ordre des fibres
:::

:::statement +titled
Troisième lecture

Sous les hypothèses du théorème {num "thm:raffinement"}[], si $`\sqsubseteq` est définie sur les seules dimensions que
$`\llbracket \cdot \rrbracket` n'emporte pas (grades et effets latents) et si sa restriction à une fibre est un ordre,
alors la relation de précision $`\sqsubseteq`, restreinte aux objets d'une même fibre, est l'ordre de cette fibre, et
l'ordre de précision modal $`\mathrm{Unr} \sqsubseteq \mathrm{Aff} \sqsubseteq \mathrm{Lin}` en est la restriction à la
dimension d'usage.
:::

:::proofsketch
Pour lire la précision dans une fibre, on doit associer aux comparaisons de raffinements
des morphismes dont l'image est l'identité et établir la réciproque.
Un foncteur d'inclusion entre fragments (§{num "sec:c2-la-comonade-exponentielle-et"}[])
ne donne pas à lui seul un tel morphisme entre deux objets.
La comparaison de $`\mathrm{Lin}\,T` et $`\mathrm{Unr}\,T` demande en particulier de vérifier
que leurs images ont la même interface.
:::

:::note
_Obligation ouverte._ Restent à énoncer les propriétés d'ordre de la restriction de $`\sqsubseteq` à une fibre, à
montrer qu'elle coïncide avec l'ordre de la fibre et à définir les morphismes verticaux. L'enrichissement de
$`\sqsubseteq` à tous les morphismes reste un engagement distinct (voir ci-dessous).
:::
::::
Si le corollaire tient, l'ordre de précision sur les objets d'une fibre donnera une seconde
justification du sous-typage modal. Une fibre quelconque est une catégorie.
Identifier sa relation d'existence de flèches à l'ordre de précision reste à démontrer.

L'enrichissement de K7PL est plus fort que l'ordre des fibres : il étend
$`\sqsubseteq` à tous les morphismes de _C_ et exige que la composition et le tenseur soient monotones, ce qui est un
énoncé sur la catégorie entière et non sur ses seules fibres. Cette part-là demeure un engagement. Et s'il tombe (si la
traduction $`\llbracket \cdot \rrbracket` n'était pas un foncteur, ou emportait ce qu'elle est censée oublier), les
trois lectures se disjoignent. L'effacement, la non-interférence et l'ordre de précision redeviennent trois dispositifs
à établir séparément.[^fn4]

[^fn4]: L'ensemble repose sur le théorème {num "thm:traduction_metalangage"}[], dont l'induction n'est qu'esquissée.
Tant qu'elle n'est pas conduite, ce théorème hérite de la même réserve.

La clause du grade fini demande un mot, car elle a été choisie contre une autre qui paraissait plus simple. Traduire une
liaison de grade $`n` par $`n` canaux distincts eût été immédiat, et c'est ce que le premier postulat interdit. Le
produit tensoriel modélise la coexistence de ressources _disjointes_, de sorte que $`n` canaux affirmeraient $`n`
régions séparées là où la source ne décrit qu'une ressource touchée $`n` fois. La traduction se serait trompée sur la
topologie mémoire, et l'aurait fait dans le sens qui compte. La ré-invocation séquentielle dit l'inverse et dit vrai :
une ressource, une région, $`n` emplois ordonnés. Elle satisfait du même coup les deux autres postulats que la question
engageait : l'allocation reste en $`O(1)` et statiquement bornée, et l'ordre des emplois est fixé par construction
plutôt que soumis à un choix à journaliser. Le grade demeure enfin du côté de ce que le terme _exige_, sans migrer dans
la forme de ce qu'il _est_, ce que la partition du jugement germinal réclame.

Une généralisation s'impose, que la lecture qui précède rend naturelle et que le chapitre 1 réclamait sans savoir la
formuler. L'effacement de la Phase 10 est binaire : ce qui appartient à la compilation disparaît, ce qui appartient à
l'exécution demeure. C'est un treillis à deux points, et rien n'oblige à s'y tenir. Si l'on se donne un treillis de
niveaux $`(\mathcal{L}, \leq)` (celui-là même sur lequel le §{num "sec:c2-adjonctions-et-enrichissement"}[] fait porter
la modalité de confidentialité), le foncteur unique devient une _famille indexée_
$`\{\llbracket \cdot \rrbracket_\ell\}_{\ell \in \mathcal{L}}`, celui d'indice $`\ell` retirant tout ce qui est gradué
au-dessus de $`\ell` et conservant le reste. La distinction de phase en est l'instance à deux points, la compilation
étant le niveau haut et l'exécution le niveau bas.

Ce déplacement a une conséquence qui vaut d'être dite, car elle change ce qu'un énoncé de sécurité doit prouver. La
non-interférence cesse d'être une propriété unique pour devenir une famille : pour chaque $`\ell`, deux dérivations de
même image sous $`\llbracket \cdot \rrbracket_\ell` sont indiscernables par un observateur de niveau $`\ell`.
L'effacement de la Phase 10 en est le cas où $`\mathcal{L}` n'a que deux points, et la confidentialité le cas où il en a
davantage : un seul mécanisme, deux emplois. Ce document ne conduit pas la preuve de cette famille d'énoncés ; il en
fixe la forme, qui est la moitié du travail et celle qui décide de l'autre.

Chez Reynolds {cite "reynoldsTypesAbstraction1983"}[], §3, le théorème d'abstraction relie
les résultats d'une même expression évaluée dans deux environnements reliés.
Chaque variable de type reçoit une relation entre deux interprétations.
Une paire se compare composante par composante et deux fonctions doivent envoyer des arguments reliés
sur des résultats reliés. Au §8, la paramétricité exige l'uniformité pour toute relation admissible.
Le contrôle de la demande d'usage reste distinct ({num "eq:connecteurs-mecaniques"}[]).

Algehed et Bernardy {cite "algehedSimpleNoninterferenceParametricity2019"}[], §4, choisissent
pour un observateur $`o` et un niveau $`k` la relation suivante sur la représentation concrète.

$$`S_o(k,R)(x,y) \iff (k\leq o \Rightarrow R(x,y)).`

La relation vaut pour toute paire lorsque $`k\not\leq o`, y compris si les niveaux sont incomparables.
Au niveau $`o`, la réflexivité donne accès à $`R`.
Le retour préserve cette relation. Pour la liaison, on utilise deux fois la même hypothèse de visibilité,
sur la valeur puis sur le résultat de la continuation. La montée de niveau utilise la transitivité.
La transcription en Lean vérifie ces trois cas et la dernière implication du théorème 2.
Elle suppose que le client préserve la relation, instance du lemme 1 de l'article.
Le théorème 8 sur le calcul de dépendance demande aussi une traduction justifiée.

Dans K7PL, masquer le type d'un témoin existentiel laisse accessibles les opérations du paquet.
Une opération qui révèle le témoin sous forme de booléen public peut distinguer deux représentations.
La preuve doit donc contrôler ces opérations et justifier le passage des dérivations de même image
à deux environnements reliés pour un même client.

::::theorem (label := "thm:non_interference") (level := "langage") (role := "theorem") (state := "under-review") (evidence := "proofsketch") (scope := "security")
:::title
non-interférence graduée, fragment séquentiel
:::

:::statement +titled
Une famille d'énoncés, un par niveau

Pour tout niveau $`\ell \in \mathcal{L}` et toutes dérivations $`d_1, d_2` de même image sous $`\llbracket \cdot
\rrbracket_\ell`, les termes sous-jacents sont observationnellement équivalents pour un observateur de niveau $`\ell`.
En particulier, aucune valeur graduée en $`\ell' \not\leq \ell` n'influence ce qu'un tel observateur distingue.
:::

:::proofsketch
La première étape consiste à interpréter la protection de niveau $`k` par un paquet existentiel.
Au niveau d'observation $`o`, sa représentation porte la relation $`S_o(k,R)`.
La deuxième étape demande un lemme fondamental pour chaque règle de typage du fragment.
La troisième doit montrer que cette relation implique l'indiscernabilité retenue par l'observateur.
Pour un booléen public, la relation de résultat peut être l'égalité.
Pour une fonction, le test porte sur les applications à des arguments reliés.
:::

:::note
_Obligation ouverte._ Restent à définir l'équivalence observationnelle (observations de valeurs et de traces), la
famille de traductions $`\llbracket \cdot \rrbracket_\ell` et son rapport à l'effacement de la Phase 8, et
l'interprétation relationnelle de chaque constructeur de type et de chaque effet. Les trois points que le texte nomme
plus bas comme résistants (produit du grade, communications sur les canaux distingués, déclassification) restent à
traiter ; l'exclusion des programmes à échappatoire, posée par le texte, n'est pas portée par l'énoncé. La portée reste
le fragment séquentiel : l'énoncé ne s'étend pas à l'exécution concurrente.
:::
::::
L'égalité des valeurs finales ne détermine pas les observations concurrentes.
Un calcul dont la durée dépend du secret peut modifier l'ordre des événements publics,
même si l'ordonnanceur ignore la valeur secrète.

Zdancewic et Myers {cite "zdancewicObservationalDeterminism2003"}[], §§2.3 et 2.4,
comparent toutes les exécutions issues de deux mémoires initialement indiscernables au niveau observé.
Ils projettent chaque trace sur chaque emplacement public séparément.
La comparaison admet les répétitions d'un même état et les préfixes.
Cette dernière tolérance peut rompre la transitivité.
La conjecture ci-dessous fixe un même multi-ensemble et fait varier l'entrelacement.
Pour conclure à la confidentialité, le passage à deux entrées secrètes distinctes reste à établir.

::::conjecture (label := "thm:determinisme_observationnel") (level := "langage") (role := "conjecture") (state := "proposed") (evidence := "proofsketch") (scope := "operational-semantics")
:::title
déterminisme observationnel
:::

:::statement +titled
L'entrelacement ne dit rien de plus que les valeurs

Soit $`\mathcal{S}` une politique d'ordonnancement, et $`\mathcal{P}` un multi-ensemble de calculs bien typés. Sous
l'hypothèse $`\mathcal{D}_{\mathcal{S}}` (la politique ne consulte aucune valeur de niveau $`\ell' \not\leq \ell`), deux
exécutions de $`\mathcal{P}` qui diffèrent par le seul entrelacement ont la même projection $`\pi_\ell(\tau)` de leur
trace.
:::

:::proofsketch
La voie envisagée est une bisimulation qui préserve les observations de niveau $`\ell`.
Pour chaque règle globale du §{num "sec:g-regles"}[], un pas doit trouver une réponse compatible.
L'effet local sur une trace ne règle pas l'ordre de deux émissions indépendantes.
Pour {sc}[Guard], la branche choisie peut en outre dépendre d'un message invisible à l'observateur.
:::

:::note
_Obligation ouverte._ L'état de conjecture est maintenu. Restent à définir ce que la politique d'ordonnancement peut
observer, la projection de trace $`\pi_\ell` et l'équivalence entre exécutions, puis à traiter explicitement le cas
{sc}[Guard]. La compatibilité des autres règles avec les deux contrats reste à vérifier.
:::
::::
_Deux contrats à comparer._ La cible forte de K7PL conserve l'égalité du journal public complet et ordonné.
L'autre lecture compare les projections par ressource. Elle peut ignorer l'ordre entre ressources distinctes.
Le déterminisme d'un rejeu qui reçoit déjà le journal ne démontre pas l'égalité de deux journaux produits.

Soient deux événements publics indépendants $`a,b` sur deux ressources distinctes.
Si la politique admet les deux ordres, $`ab` et $`ba` ont les mêmes projections par ressource.
Ils réalisent le même ordre causal sans arête entre eux et donnent deux journaux distincts.
Une politique qui ignore les secrets laisse cette alternative ouverte.
Même à tour de rôle, un pas silencieux supplémentaire avant $`a` peut laisser passer $`b` en premier.
Si ce délai dépend du secret, chaque branche garde son résultat et l'ordre public peut révéler le secret.
C'est un test de l'hypothèse sur les traces, sans dérivation de typage d'une configuration de K7PL.

La première obligation est de caractériser les ordres publics que la politique autorise.
La deuxième est de relier chaque exécution à son ordre causal, puis cet ordre au journal effectivement inscrit.
La troisième est de vérifier le rejeu de chaque préfixe durable et du journal complet.
Le rapprochement de deux événements indépendants ne justifie pas de les permuter dans le journal.
La divulgation délimitée et la non-interférence séquentielle gardent leurs propres obligations.
Les relations logiques et la normalisation restent à comparer comme voies de preuve.

L'esquisse ne conduit pas la preuve, et trois points y résisteraient. Le choix de la relation doit être vérifié
compatible avec le produit du grade (§{num "sec:c2-adjonctions-et-enrichissement"}[]) : une relation par facteur ne
donne pas automatiquement une relation sur le produit. Les effets, qui ont désormais une image dans le métalangage
(chapitre 4, §{num "sec:c4-le-calcul-de-processus"}[]), demandent que la relation s'étende aux communications sur les
canaux distingués, faute de quoi l'énoncé ne couvrirait pas les fuites par le temps.
La déclassification demande une relation tenant compte des échappatoires
({num "thm:divulgation_delimitee"}[]).
L'énoncé séquentiel reste à confronter à l'exclusion de ces programmes annoncée dans sa note.
Une preuve uniforme sur le treillis devrait retrouver l'effacement de la Phase 8 comme instance à deux points.
Sans ce raccord, chaque niveau demande son propre argument.

Une conséquence de méthode se lit sur cette structure, et elle vaut pour la suite du document. Les raffinements de
valeur du chapitre 3 (§{num "sec:c3-les-contraintes-de-valeur"}[]) (un entier dont on sait qu'il est positif, un tableau
dont on sait la taille) sont l'instance éponyme de ce cadre, et non un mécanisme parallèle : ils habitent les mêmes
fibres, au-dessus des mêmes termes. Il en va de même des bornes de coût que le chapitre 1 loge dans la strate des
obligations. Une proposition sur un résultat est un raffinement au sens strict, et la troisième strate du jugement
germinal est cette fibre lue comme un lieu où déposer des propositions. Le langage n'a donc pas trois façons de dire
quelque chose de plus sur un terme : il en a une, employée à trois hauteurs.
