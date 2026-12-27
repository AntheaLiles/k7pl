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

#doc (Manual) "Les contraintes de valeur" =>
%%%
file := "c3-les-contraintes-de-valeur"
tag := "c3-les-contraintes-de-valeur"
%%%

{label "sec:c3-les-contraintes-de-valeur"}

Deux filiations gouvernent cette section. Les types liquides de Rondon, Kawaguchi et Jhala établissent qu'un raffinement
reste décidable si sa vérification est déléguée à un solveur plutôt qu'intégrée à l'unification : c'est le partage que
K7PL reprend entre le narrowing et la Phase 7 (chapitre 6). Le tracé exact de ce partage est assumé pour ce qu'il est :
il ne suit d'aucune nécessité logique. Certaines contraintes de taille se vérifieraient par narrowing au prix
d'annotations supplémentaires, certaines existentielles se délégueraient au solveur. Le critère retenu est empirique et
gouverné par P3 : reste au narrowing ce dont le coût de vérification est prévisible sans recherche, part au solveur ce
qui exige une exploration dont la durée ne se borne pas syntaxiquement.

Les types dépendants pragmatiques de Xi et Pfenning montrent qu'une fraction utile de la dépendance (tailles, indices)
se vérifie sans les coûts d'annotation de la dépendance générale. C'est cette fraction, et non le calcul des
constructions, que ce chapitre adopte. Deux langages récents confirment que l'économie n'est pas propre à K7PL : Futhark
obtient la mise à jour en place d'un tableau immuable par une simple analyse d'unicité, Dex élimine les vérifications de
bornes par des indices typés sans recourir à la dépendance complète.

Une contrainte de valeur ne dit rien de la modalité d'une ressource ; elle restreint ce que son contenu peut
légitimement être : une taille, un intervalle, un état, un protocole, une dimension physique.

Un cas est à écarter de cette liste, où il figurait naguère sans y appartenir : la _confidentialité_. Le niveau de
sécurité d'une valeur n'est pas une contrainte sur son contenu mais sur son usage (qui peut la lire, et ce qu'il peut en
dériver), et le chapitre 2 (§{num "sec:c2-adjonctions-et-enrichissement"}[]) le loge donc là où il appartient, dans le
grade, comme modalité sur un treillis de niveaux. Le distinguer importe, parce qu'un raffinement se décharge au cas par
cas quand un grade se propage par les règles.

Ces contraintes, en apparence hétérogènes, ne se distinguent que par le moyen de leur vérification. Certaines
s'établissent directement dans le système de types, sans engager de calcul supplémentaire. D'autres délèguent la preuve
à un solveur externe. D'autres enfin ne sont pas des propriétés fixes mais des états qui évoluent, et se vérifient comme
des automates. Dans tous les cas, une fois établie, la contrainte disparaît du binaire : c'est la même exigence
d'effacement que le chapitre 2 imposait à la modalité (P3), appliquée cette fois à la valeur.

Cet effacement n'est cependant pas gratuit. Abel, Danielsson et Eriksson {cite "abelGradedModalDependent2023"}[]
établissent que la correction d'une fonction d'extraction n'est acquise que pour une classe restreinte de modalités. Sur
les programmes ouverts, trois réserves conjointes s'y ajoutent : toutes les variables du contexte effaçables, contexte
cohérent, et filtrage interdit sur un paquet dont le témoin est effacé. Lever cette dernière suffit à perdre la
canonicité, contre-exemple à l'appui. K7PL adopte ces trois réserves comme conditions de sa propre garantie
d'effacement, la troisième prenant la forme d'une restriction sur les existentielles
(§{num "sec:c3-structures-ouvertes-effets-et"}[]). Une voie alternative existe, qui encode l'effacement comme
distinction de phase et en tire la conservativité sur la théorie des types sous-jacente {cite "THEOCHARIS"}[]. Ce
document ne l'emprunte pas, mais elle reste disponible si la restriction du
§{num "sec:c3-structures-ouvertes-effets-et"}[] se révélait trop coûteuse.

Les contraintes de taille en sont l'illustration la plus directe : $`\mathsf{Vector}(n, T)` n'introduit aucun mécanisme
propre, elle réutilise l'isomorphisme $`\text{Hom}(\text{Fin}(n),T) \cong \text{Vec}(n,T)` établi au chapitre 2
(§{num "sec:c2-adjonctions-et-enrichissement"}[]). Cet isomorphisme fixe la sémantique du type, non sa représentation
machine : celle-ci relève de l'abaissement (chapitre 6, §{num "sec:c6-le-processus-de-compilation"}[]), et le choix
d'empaqueter une représentation d'exécution efficace avec des invariants effaçables reste explicite : c'est à cette
condition que la complexité de la structure résultante demeure prévisible, comme P3 l'exige
{cite "allaisBuiltinTypesViewed2023"}[]. L'accès `(arr i)` porte la contrainte $`0 \le i < n` ; le compilateur doit en
prouver la validité, ou la transformer en $`\mathsf{Result}(T, \mathsf{OutOfBounds})` lorsque la preuve échoue : jamais
une vérification dynamique silencieuse. Les dimensions physiques (types SI,
$`\mathsf{Velocity} = \mathsf{Length} / \mathsf{Time}`) suivent le même principe par des paramètres fantômes : la
contrainte est vérifiée puis intégralement effacée, sans laisser au binaire final la moindre trace de son unité.

Lorsque la contrainte ne se laisse pas encoder aussi directement, K7PL délègue. Un type de raffinement
$`\{x : T \mid p\}` engage une obligation de preuve résolue par le solveur SMT du chapitre 6, sur des théories dédiées :
`K7PL.Map` pour les cartes finies, `K7PL.SI` pour les dimensions physiques, `K7PL.Age` pour l'ordre linéaire des
destinations. Des lemmes explicites la guident si nécessaire. Lorsque le prédicat porte sur les valeurs _internes_ à une
structure (les éléments d'une carte, les composantes d'un CRDT composé), ces lemmes ne sont pas facultatifs. Ils sont
les principes d'induction profonde du type porteur {cite "johannDeepInductionInduction2020"}[], sans lesquels
l'obligation reste indéchargeable quel que soit le solveur. Le sous-typage entre deux raffinements de même support n'est
alors rien d'autre qu'une implication logique entre leurs prédicats, vérifiée automatiquement.

Une famille de contraintes s'ajoute à celles-ci lorsque le prédicat porte sur une ressource consommée plutôt que sur une
valeur : l'annotation de potentiel, portée par la déclaration d'un type de données et indiquant comment le potentiel s'y
répartit. Elle n'est pas un ornement. L'analyse automatique de ressources échange l'automatisation contre la
flexibilité : les techniques entièrement automatiques se restreignent à des familles de bornes contraintes, les bornes
dépendantes des valeurs relevant sinon de preuves écrites à la main, et c'est l'annotation de potentiel qui permet de
sortir de ce dilemme {cite "knothLiquidResourceTypes2020"}[]. K7PL ne peut donc revendiquer simultanément
l'automatisation complète des bornes de coût, trois familles de bornes hétérogènes selon la couche, et l'absence de
toute annotation de ressource. L'inférence des bornes n'est automatique que sur les familles que le solveur atteint, et
une borne dépendante d'une valeur demande une annotation.

Ces conditions se laissent ramener à une règle unique, et c'est sous cette forme que K7PL la retient : _aucun
éliminateur ne discrimine sur un argument appartenant à la phase de compilation_ : ni projection existentielle sur un
témoin effacé, ni `match` sur un paramètre de typestate, ni `cond` sur un paramètre fantôme. La règle n'est pas une
précaution locale : c'est ce qui rend la non-interférence du §{num "sec:c1-axiomatique-germinale"}[] démontrable plutôt
que postulée. Sa nécessité est établie. Sans elle, un terme construit par élimination sur une donnée effacée cesse de se
réduire vers une valeur canonique {cite "DANIELSSON-ERASED"}[] ; et les cadres qui autorisent davantage doivent
restreindre ailleurs, en cantonnant certains constructeurs au code de compilation {cite "ABEL-VEZZOSI"}[]. La question
symétrique (quand une valeur effacée peut-elle être ressuscitée ?) reçoit la réponse habituelle : seulement sur un type
_stable_ au sens de {cite "DANIELSSON-ERASED"}[], c'est-à-dire un type dont un habitant se reconstruit depuis sa version
effacée.

Son statut est consigné comme obligation ouverte.

:::note
_Obligation ouverte._ La règle est ici une discipline vérifiée cas par cas, sur une liste d'interdictions à tenir à jour
(trois énumérées, une quatrième à ajouter le jour où un quatrième éliminateur apparaîtra). Une distinction de phase
_synthétique_ ferait mieux : la phase y étant une proposition du contexte, la discrimination ne serait pas interdite
mais _inexprimable_, et la conservativité dans les deux phases s'en déduirait au lieu d'être vérifiée
{cite "THEOCHARIS"}[]. Opérer cette transformation ferait de la règle une conséquence de l'encodage plutôt qu'une
condition de bord, comme le document l'a fait ailleurs pour l'hygiène : passer d'une discipline appliquée à une
propriété du type. Le contenu de la règle ne changerait pas.
:::

Une troisième famille de contraintes ne porte pas sur une valeur figée mais sur son évolution. Le typestate est un
paramètre de type qui suit une grammaire d'états $`\mathsf{File}(\mathsf{Open})`, $`\mathsf{File}(\mathsf{Closed})`,
chaque transition validée par unification de ce paramètre, sans le moindre coût à l'exécution. La règle ci-dessus en
fixe le prix, et ce prix s'écrit ainsi : un typestate se vérifie, il ne se filtre pas. Un programme qui aurait besoin de
brancher à l'exécution sur l'état d'un fichier doit porter un tag explicite, lequel appartient alors à la phase
d'exécution et cesse d'être gratuit. C'est le seul point où l'effacement de K7PL restreint ce que le développeur peut
écrire, et il le restreint dans le sens de ce que le paragraphe précédent revendique. Un type de session n'en est que la
version distribuée : le même automate, sauf que ses transitions sont déclenchées par l'échange de messages entre deux
extrémités plutôt que par des appels locaux.

::::figure (label := "fig:session-automate") (src := "session-protocol-as-automata") (alt := "Automate de session : un point initial plein mène à SEND_INT ; send(Int) mène à RECV_BOOL, puis recv(Bool) mène à l'état final en double cercle, avec un disque violet au centre.") (width := "90")
:::caption
Un protocole de session comme automate à états
:::

:::desc
Le point initial plein mène à `SEND_INT`, état dont l'action suivante est $`\mathsf{send}(\mathsf{Int})`. Cette
transition mène à `RECV_BOOL`, état dont l'action suivante est $`\mathsf{recv}(\mathsf{Bool})` ; cette dernière mène à
l'état final non étiqueté, représenté par un double cercle contenant un petit disque violet.
:::

:::note
L'automate représenté est celui du protocole $`\mathsf{Send}(\mathsf{Int}, \mathsf{Recv}(\mathsf{Bool}, \mathbf{End}))`.
:::
::::

Chaque extrémité d'un canal de session est une ressource linéaire de $`\Delta` (chapitre 2,
§{num "sec:c2-la-comonade-exponentielle-et"}[]), et le protocole qu'elle porte s'accompagne de son dual : à un
$`\mathsf{Send}(T, P)` correspond nécessairement un $`\mathsf{Recv}(T, P^{\perp})` du côté opposé. Cette dualité n'est
ni une hypothèse ni même une définition : elle est une _conséquence_, et c'est ce qui permet à ce chapitre de n'ajouter
aucun constructeur de type. La figure {num "fig:session-dualite"}[] montre le même échange du point de vue des deux
extrémités.

::::figure (label := "fig:session-dualite") (src := "session-protocol-as-dual-exchange") (alt := "Le même protocole vu comme un échange entre deux extrémités, en diagramme de séquence à deux lignes de vie. L'extrémité A, à gauche, porte Send de Int puis Recv de Bool puis End ; l'extrémité B, à droite, porte Recv de Int puis Send de Bool puis End. Deux flèches horizontales se succèdent de haut en bas : Send(Int) va de A vers B, puis Send(Bool) va de B vers A. Une note couvrant les deux lignes de vie indique End : les deux extrémités se terminent ensemble.") (width := "75")
:::caption
Le même protocole, lu comme échange dual entre deux extrémités
:::

:::desc
Le protocole précédent vu depuis ses deux bouts, pour montrer que la dualité ne complète pas le type mais le relit.
:::
::::

La grammaire ci-dessus ($`\mathsf{Send}`, $`\mathsf{Recv}`, $`\mathsf{select}`, $`\mathsf{offer}`, $`\mathsf{End}`) est
une _syntaxe de surface_. L'élaboration la traduit en emboîtements d'implications linéaires, seule construction que le
chapitre 2 ait eu à fournir (§{num "sec:c2-la-categorie-ambiante"}[]). La dualité tombe alors du retournement des
arguments : $`\tau_1 \multimap \tau_2` est dual de $`\tau_2 \multimap \tau_1`, *le constructeur de fonction linéaire
étant dual de lui-même*. Émettre et recevoir sont les deux lectures d'une même flèche, selon le côté où l'on se tient.
Il n'y a pas d'involution à définir, pas de squelette à munir de duaux, pas de théorème d'adéquation à démontrer entre
une involution syntaxique et une négation catégorique.
Honda introduit les types de session {cite "hondaTypesDyadicInteraction1993"}[].
Caires et Pfenning en donnent une lecture intuitionniste {cite "cairesSessionTypesIntuitionistic2010"}[].
Wadler développe le rapprochement avec la logique linéaire classique {cite "wadlerPropositionsSessions2012"}[].
K7PL vise la préservation des types et de la dualité par élaboration dans l'implication linéaire.
Le théorème 5.6 de Caires et Pfenning concerne la réduction dans leur système.
Le passage aux ressources graduées, aux gardes conjointes et aux délais demande une correspondance explicite.

Chez Jacobs, le progrès global du théorème 2 dépend d'un invariant de configuration
{cite "jacobsSelfDualDistillationSession2022"}[].
Pour K7PL, l'absence de blocage demande de relier le graphe statique aux attentes après chaque transition.
Le progrès d'un processus quelconque ne garantit pas celui d'une session donnée.

Un bénéfice second, et il n'est pas mince : l'ambiante _C_ n'a besoin
d'aucune négation. Elle reste une catégorie monoïdale symétrique close, cadre dans lequel les exponentielles du
§{num "sec:c2-la-comonade-exponentielle-et"}[] sont parfaitement définies : la structure sans négation de la logique
linéaire multiplicative supporte $`!` et $`?`, la relation de De Morgan y étant remplacée par la force tensorielle
{cite "bluteStorageTensorialStrength1996"}[].

Le motif est celui que la condition de clôture du chapitre 1 (§{num "sec:c1-axiomatique-germinale"}[]) impose : toute
extension doit se projeter sur les composantes existantes plutôt que d'en ajouter. Faire des cinq formes de protocole
autant de constructeurs primitifs y contreviendrait : cinq primitives, une définition de dualité, une
structure catégorique et un théorème là où $`\multimap`, présent depuis le
§{num "sec:c2-la-categorie-ambiante"}[], suffit.

La préservation des types par cet encodage est revendiquée sans démonstration, comme le consigne l'obligation qui suit.

:::note
_Obligation ouverte._ La préservation des types par l'encodage des sessions en implications linéaires est établie dans
la littérature pour la grammaire de GV, non pour celle de K7PL. Elle reste à démontrer pour cette dernière.
:::

:::note
_Hypothèses abandonnées._ Deux formulations antérieures n'ont plus d'objet. La première voulait que _C_, restreinte aux
objets utilisés dans les protocoles, fût $`\ast`-autonome : formulation dont le quantificateur portait au surplus sur
les charges utiles, que la dualité ne touche pas, K7PL n'ayant pas de délégation de session. La seconde, qui l'avait
remplacée, munissait un squelette fini de duaux choisis. Il n'y a pas de squelette, seulement des flèches.
:::

Cette absence de délégation situe par ailleurs K7PL sur le clivage qui sépare les interprétations de la logique linéaire
en types de session. Les présentations classique et intuitionniste ont engendré des courants distincts, dont la
comparaison formelle est récente, et le trait qui les départage est le _principe de localité_ (imposé par les
interprétations intuitionnistes, non par les classiques) {cite "VAN-DEN-HEUVEL"}[]. Aucun message de K7PL ne
transportant d'extrémité de canal, la localité y est satisfaite par construction : le langage se range du côté
intuitionniste, où la dualité n'a pas besoin de la forme classique la plus forte.

Reste un comportement que le chapitre 4 pratique et que ce chapitre ne type pas. Une session peut être abandonnée (le
`Timeout` et le _circuit breaker_ du §{num "sec:c4-echelle-du-systeme"}[] le font), et la grammaire ci-dessus décrit des
protocoles qui ne peuvent pas échouer. L'écart se comble sans quitter le cadre : la logique linéaire classique s'étend
conservativement de deux modalités duales capturant une (co)monade additive, ce qui accueille non-déterminisme et
abandon en garantissant globalement progrès et fidélité {cite "cairesLinearityControlEffects2017"}[]. Le résultat est
cité pour la _forme_ de l'extension, non pour son cadre : K7PL travaille en logique linéaire _intuitionniste_, et le
chapitre 4 (§{num "sec:c4-echelle-du-systeme"}[]) dit pourquoi : c'est de là que vient la localité des noms partagés,
qu'il revendique comme structurelle. Transporter l'extension au cadre intuitionniste est donc une obligation et non un
acquis, et elle est consignée comme telle. K7PL ne conduit pas cette extension ; il la nomme, et son encodage dans
$`\multimap` ne s'y oppose pas.

Une limite du régime asynchrone doit être connue avant d'être rencontrée. Le sous-typage de K7PL est _modal_ : il relie
les trois fragments d'usage (chapitre 1) et ne porte pas sur les protocoles. S'il devait un jour s'y étendre, il
buterait sur un résultat établi : la vérification du sous-typage asynchrone est indécidable, et les algorithmes déployés
dans les outils existants sont corrects sans être complets {cite "ekiciFormalisingAsynchronousSession2026"}[]. C'est une
frontière du langage, non un défaut du présent document ; elle est énoncée ici pour que le choix du régime asynchrone
soit fait en connaissance de ce qu'il ferme.

Un dernier point doit être fixé, que ce document laissait ouvert et dont la preuve d'absence de blocage dépend : les
sessions de K7PL sont _asynchrones_. Un `Send` dépose dans une boîte aux lettres et rend la main ; un `Recv` bloque sur
une boîte vide, non sur l'absence d'un correspondant prêt. Ce régime est celui que le chapitre 4 met en œuvre par
anneaux verrou-libres (§{num "sec:c4-echelle-du-systeme"}[]), et le déclarer ici évite que le chapitre 3 raisonne en
rendez-vous pendant que le chapitre 4 transporte par messages. L'écart entre les deux régimes n'est pas une nuance
d'implémentation : c'est un écart sémantique, dont le franchissement demande un encodage explicite par protocoles
d'appel-retour {cite "castellanTwoSidesSame2019"}[]. Le graphe des sessions ainsi obtenu doit être acyclique ; c'est
cette même construction, réalisée matériellement, qu'un runtime L1 vérifie par comparaison d'un simple tag d'état à
l'exécution (chapitre 4).

Un protocole se déclare en couche 1 comme un arbre de transitions, dont le compilateur dérive automatiquement la dualité
client/serveur ({num "lst:protocole-oauth"}[]) :

::::listing (label := "lst:protocole-oauth")
:::caption
Un protocole de couche 1, dont le compilateur dérive la dualité client/serveur
:::

```
{defprotocol oauth-flow
  (send Credentials
    (offer (:success (recv Token end))
           (:denied end)))}
```
::::

Un raccourci est à écarter avant l'énoncé, car il commande la forme que celui-ci prend. Les sessions étant asynchrones
(§{num "sec:c3-les-contraintes-de-valeur"}[]), un `Recv` ne bloque pas sur l'absence d'un `Send` correspondant mais sur
une boîte aux lettres vide. La dualité garantit qu'un
`Send` est typé de l'autre côté, elle ne garantit pas qu'il ait été émis, l'émetteur pouvant être
lui-même bloqué sur un troisième canal. Un contre-exemple d'une ligne suffit à le montrer, et explique du même coup
pourquoi l'acyclicité est nécessaire : trois participants deux à deux duaux, chacun attendant du suivant avant d'émettre
vers le précédent, forment un cycle qui bloque {cite "horneSessionSubtypingMultiparty2020"}[]. La dualité établit la
bonne formation des protocoles, jamais la progression, et c'est pourquoi elle assure la fidélité de session et la sûreté
de communication mais non l'absence de blocage mutuel {cite "thiemannLabeldependentSessionTypes"}[]. L'hypothèse
d'acyclicité fait ici tout le travail, et figure à ce titre dans l'énoncé plutôt que dans la preuve.

Deux appuis techniques valent d'être nommés avant la preuve, puisqu'ils bornent ce qu'elle suppose. Le premier est que
l'élimination des coupures y porte sur le seul fragment multiplicatif de la logique linéaire (celui qu'engendrent les
types de session) et non sur la logique linéaire intuitionniste entière, dont la recherche de preuve certifiée est un
problème à part entière {cite "ALLAIS-MCBRIDE"}[]. Son admissibilité n'a d'ailleurs pas à être supposée, puisqu'elle
s'obtient indépendamment de la théorie des modes dans les cadres qui paramètrent produits et implications (ordonnés,
linéaires, affines, cartésiens) par une telle théorie {cite "licataFibrationalFrameworkSubstructural2017"}[]. Le second
est que la preuve procède par coinduction sur le dépliage plutôt que par induction sur la structure, un graphe se
laissant mieux traiter comme structure coinductive dès le départ, les algorithmes de graphes n'étant pas
structurellement récursifs dans leurs présentations usuelles {cite "kidneyFormalisingGraphAlgorithms2025"}[].

::::theorem (label := "thm:deadlock_acyclique") (level := "langage") (role := "theorem") (state := "under-review") (evidence := "proofsketch") (scope := "concurrency")
:::title
absence de deadlock par acyclicité du graphe de sessions
:::

:::statement +titled
Absence de blocage mutuel

Soit un réseau d'acteurs $`N` dont les canaux sont typés par des protocoles de session duaux au sens qui précède, _et
dont le graphe de dépendances est acyclique_ au sens du chapitre 4 (§{num "sec:c4-echelle-de-l-acteur"}[]). Supposons de
plus la _simulation du graphe d'attente_ (Sim) : pour tous acteurs $`a` et $`b` de $`N` et tout état atteignable, si
$`a` attend un message de $`b`, alors l'arête $`(a,b)` appartient à ce graphe de dépendances. Alors $`N` n'atteint
jamais d'état de blocage mutuel.
:::

:::proofsketch
Le jeton linéaire $`\mathrm{Lin}(\mathsf{SessionEndpoint})` force la progression : une session ne peut être abandonnée,
elle doit atteindre `end` ou traiter un `Timeout`. Le graphe de dépendances est acyclique par vérification en Phase 2,
un cycle produisant `ERR-ARC-001`. Par tri topologique de ce graphe (chapitre 2, théorème {num "thm:tri_topologique"}[])
et élimination des coupures sur le fragment multiplicatif, il existe toujours une communication réductible : une
progression possible plutôt qu'une attente circulaire. L'énoncé porte sur les états atteignables et se prouve donc par
coinduction sur le dépliage, l'acyclicité du câblage étant l'invariant qui l'amorce : aucun état atteignable ne présente
de cycle dans la relation « attend un message de ». L'étape de préservation se réduit à un énoncé unique, la simulation
du graphe d'attente, que l'énoncé pose en prémisse (Sim) : sous cette simulation, tout cycle d'attente serait un cycle
de câblage, et l'acyclicité vérifiée en Phase 1.5 conclut.

_Cette simulation n'est plus un emprunt._ Depuis que la couche 2 a ses règles (§{num "sec:g-regles"}[],
§{num "sec:g-couche2"}[]), le graphe de câblage n'est plus un objet posé au-dehors : il est celui des dépendances entre
boîtes aux lettres, que le jugement porte. Une attente est une instance de {sc}[Guard] sur une boîte, et la boîte y est
une liaison du contexte ; l'arête d'attente est donc une arête de dépendance par construction du typage, et non par une
hypothèse que l'exécution aurait à honorer. Ce qui était la prémisse manquante de cet énoncé est devenu une lecture de
ses règles ; tant que cette lecture n'est pas conduite règle par règle, elle figure dans l'énoncé comme prémisse (Sim).
:::

:::note
_Obligation ouverte._ La simulation du graphe d'attente, prémisse (Sim) de l'énoncé, est reportée sur le typage, sans
être encore démontrée ; jusque-là, l'énoncé ne vaut que sous elle. Restent à définir indépendamment la relation de
dépendance statique et la relation d'attente dynamique, puis à prouver l'invariant qui les relie sur tous les états
atteignables, avec un cas pour {sc}[Guard], l'émission et la consommation de message, les types résiduels de boîte et
`Timeout`. Restent aussi à séparer explicitement les états terminaux et la progression par
expiration du blocage mutuel proprement dit.
:::
::::
Deux graphes sont en jeu, et les confondre serait l'erreur à ne pas commettre. Le graphe de câblage du
§{num "sec:c4-echelle-de-l-acteur"}[] est donné en entier à la compilation : fini, statique, il se traite inductivement,
et le tri topologique de la Phase 2 en établit l'acyclicité une fois pour toutes. Le graphe d'attente à l'exécution se
déplie au fil des activations et n'est jamais donné. L'acyclicité du premier n'implique donc pas mécaniquement celle du
second, et c'est pourquoi l'énoncé porte sur les états atteignables et non sur le câblage.

Sous (Sim), l'absence de blocage mutuel serait donc une propriété de compilation : le tri topologique de la Phase 1.5 la
déciderait, et aucun mécanisme d'exécution (détection de cycle, temporisation globale) n'aurait à la surveiller. Tant
que (Sim) n'est pas démontrée, la Phase 1.5 n'établit que l'acyclicité du graphe statique de dépendances, et l'absence
de blocage mutuel reste une garantie conditionnelle. Si l'énoncé tombe, la garantie retombe sur le `Timeout`,
c'est-à-dire sur une détection à l'exécution, ce qui la ferait sortir du système de types et rentrer dans le coût.

Quand une contrainte de valeur échoue, K7PL distingue trois régimes plutôt qu'un seul. Un état illégal ne satisfait pas
un invariant ; le système de types doit rejeter ce cas avant même la génération de code : l'accès hors bornes prouvé
impossible en est un cas. Un état indésirable atteint l'exécution mais reste un échec ordinaire, représenté par un
`Result`. Un état transitoire, enfin, n'est l'échec de rien : une condition temporaire (un tampon plein) résorbable par
un gestionnaire, modélisée comme un effet algébrique (chapitre 2, §{num "sec:c2-algebres-coalgebres-et-points"}[])
plutôt que confondue avec une erreur définitive. La théorie des roues instancie ce premier régime pour l'arithmétique :
une opération invalide ($`0/0`) ne lève pas d'exception mais produit une singularité : $`\bot`, $`\infty`, $`\circ`,
$`\delta`, constructeurs d'un type algébrique $`\mathsf{Wheel}(T)` distinct du flottant IEEE 754 sous-jacent, dont la
conversion reste explicite dans les deux sens. Les deux premières viennent de la théorie des roues
{cite "carlstromWheelsDivisionZero2004"}[] ; les deux dernières, et leur combinaison $`\circ\delta`, sont une extension
de K7PL, définie plus bas. Ces singularités se propagent algébriquement à travers les opérations vectorielles, sans
jamais introduire de branchement ; si $`\bot` atteint la sortie d'une fonction, le résultat est simplement l'absence de
donnée : un échec prouvé plutôt que silencieux.

::::proposition (label := "thm:homomorphisme_roues") (level := "representation") (role := "proposition") (state := "under-review") (evidence := "proofsketch") (scope := "representation")
:::title
représentation des singularités de la théorie des roues
:::

:::statement +titled
Encodage des singularités et masquage vectoriel

Soit $`i : \text{Wheel} \to \text{Float64}` l'encodage qui associe à chacune des quatre singularités ($`\bot, \infty,
\circ, \delta`) un motif de bits déterministe dans la charge utile d'un NaN silencieux IEEE 754. Alors (i) $`i` est
injective sur ces quatre singularités ; (ii) $`\text{select}(m, i(x), y) = i(x)` si $`m`, $`y` sinon, exactement.
:::

:::proofsketch
La norme IEEE 754 laisse libres les bits de charge utile d'un NaN silencieux ; K7PL y encode chaque singularité de façon
déterministe, d'où l'injectivité (i). L'égalité de couche 3 est l'identité bit à bit sur les valeurs finies et l'égalité
de classe sur les singularités, plutôt que l'égalité IEEE 754 standard, défectueuse pour `NaN`. L'opérateur `select`
s'abaisse en masquage vectoriel sans branchement ; la nature binaire du masque garantit que la charge utile de la
branche inactive est annihilée plutôt que corrompue, d'où (ii).
:::
:::note
_Obligation ouverte._ Les clauses (i) et (ii) sont des propriétés de représentation ; la propagation des singularités
dans l'arithmétique relève de l'exigence de réalisation séparée. Restent des tests différentiels sur toutes les paires
de singularités et toutes les combinaisons de cible et de compilateur du profil pris en charge.
:::
::::

::::requirement (label := "req:homomorphisme_roues_realisation") (level := "representation") (state := "not-applicable") (evidence := "none") (scope := "representation")
:::title
réalisation de l'arithmétique des roues
:::

:::statement +titled
Réalisation de l'arithmétique de couche 3

L'arithmétique de couche 3 sur les valeurs encodées est _spécifiée par K7PL_, par la table de propagation des
singularités, et non déléguée à IEEE 754. La réalisation de (iii) est une exigence, vérifiée par test différentiel
(§{num "sec:c6-le-processus-de-compilation"}[]).
:::

:::note
Ce que l'énoncé _ne dit pas_ : l'encodage n'est pas un homomorphisme de la théorie des roues vers les flottants. En
roues, $`0/0 = \bot` et $`1/0 = \infty`, un seul infini non signé ; IEEE 754 a deux infinis, $`1/{+0} = +\infty` et
$`1/{-0} = -\infty`, que l'encodage doit distinguer ou identifier explicitement ; et la propagation de la charge utile
d'un NaN à travers $`+` est seulement recommandée par la norme, non exigée, les opérations invalides produisant le NaN
par défaut. Les lois de la théorie des roues, par exemple $`\bot + y = \bot`, ne tiennent donc sur les valeurs encodées
que parce que la table de propagation de (iii) les impose : c'est K7PL qui les spécifie, aucun effet ne dépendant de la
machine.
:::
::::
::::requirement (label := "thm:representation_inobservable") (level := "representation") (state := "not-applicable") (evidence := "none") (scope := "representation")
:::title
aucune liberté de représentation n'est observable
:::

:::statement +titled
Invariance observationnelle des représentations admissibles

Pour toute valeur sémantique $`v` et toutes représentations admissibles $`r_1` et $`r_2` de cette même valeur,
$`\mathrm{obs}(r_1) = \mathrm{obs}(r_2)`. L'observation doit donc être constante sur les représentations admissibles
d'une même valeur sémantique : l'élision d'un champ, la purge d'un journal, le bourrage, la charge utile d'un NaN ou
l'ordre des segments en mémoire ne doivent pas être discernables par l'observation. Cette exigence porte sur
l'invariance entre représentations d'une même valeur ; elle ne formule pas une injectivité de l'application des valeurs
sémantiques vers leurs observations.
:::

:::note
_Obligation ouverte._ La formulation par invariance est en place. Restent à définir la relation de représentation
admissible et les signatures des applications de représentation et d'observation.
:::
::::
Exigence vérifiée par test différentiel, non démontrée. Elle absorbe cinq dispositions : l'élision est bornée par une
version de schéma, la purge par la rotation du journal, le bourrage par la règle d'abaissement, le NaN par la
proposition {num "thm:homomorphisme_roues"}[], l'ordre des segments par la réallocation (`mremap`). Toutes disent la
même chose.

L'overflow entier suit la même logique par couche : rejet statique en couche 3, où le solveur SMT doit prouver que
l'opération reste dans les bornes ; $`\mathsf{Result}(T, \mathsf{OverflowError})` en couche 2, où l'origine des valeurs
n'est plus toujours statiquement bornée. Dans les deux cas, aucun dépassement silencieux n'est jamais toléré.
