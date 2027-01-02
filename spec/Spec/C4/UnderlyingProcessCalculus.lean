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

#doc (Manual) "Calcul de processus sous-jacent" =>
%%%
file := "c4-le-calcul-de-processus"
tag := "c4-le-calcul-de-processus"
%%%

{label "sec:c4-le-calcul-de-processus"}

L'équation fondamentale du chapitre 1 (§{num "sec:c1-axiomatique-germinale"}[]) fixe la cible du plongement.
La traduction doit relier le calcul des fibrilles aux processus des acteurs et des systèmes distribués.
Le calcul de processus proposé emprunte au $`\pi`-calcul la communication de noms et au calcul de
jonction les motifs qui consomment plusieurs messages en un pas. La machine chimique abstraite
{cite "berryChemicalAbstractMachine1992"}[] fournit une présentation par réactions.
Dans la machine réflexive de Fournet et Gonthier {cite "fournetReflexiveCHAMJoincalculus1996"}[],
une définition peut installer des réactions sur des noms frais pendant l'exécution.
Les émissions vers ces noms peuvent rejoindre le site de la définition qui les reçoit.
Cette localité du récepteur ne borne ni le transport ni le coût du filtrage.

Chez Berry et Boudol {cite "berryChemicalAbstractMachine1992"}[], une membrane fait d'une solution une molécule.
Une réaction peut se produire à l'intérieur. Elle ne dispose pas pour autant des molécules de l'extérieur.
Le sas expose une molécule et conserve le reste de la solution sous membrane.
Le passage vers un autre site et le droit d'y consommer un message demandent des règles explicites.
Pour K7PL, le coût de la recherche et la localité du retrait constituent deux obligations distinctes.
La conservation de la localité après délégation d'une extrémité reste à étudier, tout comme le cas sans délégation.
L'homoiconicité du chapitre 5 permet aux macros de transformer la syntaxe avant le typage.
Introduire une réaction ne demande pas de réécrire cet arbre à l'exécution.

Outre la réécriture (§{num "sec:c4-echelle-locale"}[]), $`\rho` désigne deux calculs de processus.
Chez Niehren et Müller {cite "niehrenConstraintsFree1995"}[], le système trivial de contraintes donne un fragment
strict du calcul π polyadique asynchrone. L'abstraction de procédure y correspond à une entrée répliquée.
L'entrée à usage unique y manque. Ce rapprochement éclaire les services, mais laisse à justifier les canaux linéaires.
Chez Meredith et Radestock {cite "meredithReflective2005"}[], la citation d'un processus forme un nom de communication.
Installer une réaction sur un nom frais ou transformer une syntaxe avant typage ne construit pas un tel nom.

La comparaison de Fournet et Gonthier {cite "fournetReflexiveCHAMJoincalculus1996"}[] (théorème 2)
porte sur le calcul de jonction et le $`\pi`-calcul asynchrone sans somme. Leurs traductions sont comparées
pour des congruences barbelées faibles où l'on observe les émissions sur des noms libres. Les sessions,
la politique de sélection des messages et le canal du temps de K7PL demandent leur propre relation
d'observation. Une émission interne sur le fil du temps ne devient pas automatiquement observable
dans cette comparaison.

Dans le $`\pi`-calcul de Milner, Parrow et Walker {cite "milnerCalculusMobileProcessesI1992"}[],
la restriction $`(\nu a)P` lie le nom $`a` dans $`P`.
L'entrée $`a(x).P` lie $`x` dans la continuation. Recevoir $`b` y substitue $`b` aux occurrences libres de $`x`,
en renommant les lieurs qui le captureraient.
La communication sur un canal privé peut donc modifier les noms connus du destinataire.

Une congruence est une équivalence que préserve chaque contexte admis.
Fixons pour comparaison le fragment monadique sans somme de van Glabbeek
{cite "vanGlabbeekValidity2018"}[] (§3). Les noms appartiennent à un ensemble dénombrable infini.
Les termes sont construits par inaction, entrée, sortie, parallèle, restriction et réplication.
Les contextes à un trou proviennent de ces constructeurs en remplaçant un sous-terme par le trou.
Le choix des noms liés détermine quelles occurrences sont capturées lors de l'insertion.

La congruence structurelle est la plus petite congruence engendrée par les lois suivantes.
Le parallèle est associatif et commutatif, de neutre $`0`.
Les restrictions commutent entre elles et $`(\nu a)0\equiv 0`.
On renomme les lieurs avec des noms frais.
Pour $`a` absent des noms libres de $`P`, on a
$`(\nu a)(P\mid Q)\equiv P\mid(\nu a)Q`.
Enfin $`!P\equiv P\mid !P` dans ce calcul de référence.
Le dépliage orienté envisagé pour K7PL demande une justification distincte.

La réduction synchronise $`\overline a b.P` et $`a(x).Q` en $`P\mid Q[b/x]` sans capture.
Elle est close par parallèle, restriction et congruence structurelle.
Le fragment asynchrone borne les sorties à $`\overline a b.0`.
Une sortie seule ne réserve donc aucun droit exclusif sur son canal.

La traduction de Boudol rapportée au même paragraphe conserve l'inaction, le parallèle,
la restriction et la réplication. Elle introduit deux noms auxiliaires frais et distincts
$`u,v` pour les préfixes. En notant $`B` cette traduction et en omettant les continuations nulles,

$$`B(\overline x y.P)=(\nu u)(\overline x u\mid u(v).(\overline v y\mid B(P)))`

$$`B(x(z).Q)=x(u).(\nu v)(\overline u v\mid v(z).B(Q)).`

Dans le cas de communication du lemme 3, trois échanges transmettent successivement $`u`, $`v` et $`y`.
Après le deuxième, la continuation de l'émetteur peut déjà agir.
Le récepteur attend encore la charge. Cet état intermédiaire compte pour les tests qui observent les pas.

La transcription Lean du paragraphe 4.1 représente chaque trou avec sa portée de noms.
La traduction du contexte conserve l'ordre des trous et le nombre de leurs occurrences.
Y insérer les arguments traduits donne le même terme que traduire le contexte rempli.
Les deux nouveaux lieurs réservent les noms frais sans examiner les arguments.

Les lemmes 2 et 3 portent sur la congruence et les réductions.
La traduction préserve la congruence structurelle et chaque réduction source admet un trajet cible de trois pas.
L'existence de ce trajet n'impose ni son unicité ni son exécution sans entrelacement.
Un succès sans garde persiste par réduction (lemme 11). Un succès accessible à la source l'est donc à la cible.
Pour la réciproque du théorème 3, la congruence finale préserve le succès sans garde.

La transcription des corollaires 1 à 3 de van Glabbeek {cite "vanGlabbeekValidity2018"}[] isole le rôle des pas inertes.
On raisonne sur des classes modulo congruence structurelle.
Lean établit la commutation du lemme 9 pour les paires privées de la transcription asynchrone.
La valeur transmise diffère du canal privé, qui reste absent du voisin et de la continuation du récepteur.
Un pas concurrent du pas inerte peut atteindre la même classe ou laisser un pas inerte à effectuer.
Dans le second cas, effectuer d'abord le pas inerte puis le pas concurrent rejoint cette classe commune.

La définition 5 teste la fraîcheur dans le voisin et dans la continuation après substitution.
Prise seule, cette condition admet $`(\nu v)(\overline v v\mid v(z).0)` avec un voisin nul.
La continuation ignore la valeur reçue. Le nom privé disparaît après la communication.
Lean vérifie que ce terme se réduit à zéro, mais qu'aucun pas inerte local ne peut en partir.
Ce processus fermé ne termine aucun chemin fini issu d'une traduction, même à congruence près.
En effet, depuis toute classe atteinte, des pas inertes permettent de rejoindre une classe traduite.
En l'absence de pas inerte, la classe atteinte est donc déjà celle d'une traduction.
Toute réduction qui en part admet alors deux échanges privés à sa suite, alors que zéro n'en admet aucun.
Une vérification indépendante exclut aussi cet envoi dans tout sous-terme atteint.
Pour les clauses de Boudol, on distingue trois rôles de noms.
Le canal source transmet le premier nom privé, celui-ci transmet le second, puis le second transmet la donnée source.
À chaque échange, la valeur reçue a le rôle attendu par la continuation.
Une restriction choisit le rôle du nom lié. Permuter deux restrictions permute ces choix.
Lean vérifie que la réduction et la congruence structurelle préservent cette attribution,
y compris sous les gardes et la réplication pour la congruence.
Aucun rôle ne se transmet lui-même, même si la source envoie un nom sur lui-même.
Cet invariant local ne règle ni les conventions de la définition 5 ni les alias de K7PL.

Sur un chemin fini, permuter un pas inerte avec les réductions suivantes n'allonge pas le chemin restant.
Pour tout premier pas issu d'une traduction, Lean retrouve un pas source (lemme 8 et observation 4).
Deux pas inertes permettent alors d'atteindre exactement la traduction du résultat source.
L'induction du théorème 1 porte alors sur la longueur restante, chaque pas inerte étant une réduction.
Sur un chemin infini, le corollaire 3 permet de recommencer après chaque pas source.
Toute divergence de la traduction implique ainsi une divergence du processus source (théorème 2).
Les classes sont construites en Lean. Un chemin infini se relève depuis tout représentant initial.
À longueur nulle, deux représentants de la même classe peuvent différer par congruence.
Ce changement de représentant ne compte pour aucune communication.

La transcription du lemme 4 isole la paire active de chaque réduction asynchrone.
Le même résidu parallèle accompagne les deux extrémités du pas.
Chaque nom lié par les restrictions extérieures apparaît libre dans le corps avant le pas.
Il peut disparaître après la communication.
Les restrictions sous un préfixe ou une réplication restent en place.

La transcription du lemme 5 place les dépliages de réplication avant les autres réarrangements.
Les repliages peuvent attendre la fin de la communication.
Un dépliage peut exposer une restriction jusque-là cachée sous une réplication.
La preuve rassemble donc à nouveau les restrictions et écarte celles dont le corps ne dépend plus.
Le lemme 6 remonte à la source toute suite finie de dépliages de réplication dans la traduction.
Cette propriété ne couvre pas toutes les congruences. Ajouter un parallèle avec zéro ne déplie rien.

Après tout premier pas de la traduction, deux échanges privés peuvent livrer la valeur.
Le nom auxiliaire distingue l'attente de l'émetteur de l'entrée du récepteur.
Il n'apparaît libre ni dans le reste du processus ni dans les continuations avant substitution.
La transcription du lemme 7 sépare les noms issus de la source des noms auxiliaires.
Elle associe chaque offre à son attente privée, puis rétablit les restrictions de la traduction.
Elle retrouve les deux occurrences de préfixes dans un contexte source commun, même si des offres sont identiques.
Le reste du processus cible correspond à la traduction du voisin dans ce contexte.

Le lemme 9 compare un échange privé et une communication possible depuis le même processus asynchrone.
La transcription écarte les dépliages et repliages de la comparaison entre les deux présentations.
Elle rassemble les restrictions de chaque côté en gardant le canal privé hors de portée du voisin.
Les deux présentations peuvent encore différer par l'ordre des restrictions et des composantes parallèles.

La transcription de l'observation 1 construit une bijection entre les noms des deux portées.
Elle fixe les noms extérieurs et fait correspondre les composantes avec leur multiplicité.
Le même renommage transporte le résultat du pas, même si celui-ci efface la dernière occurrence d'un nom.
Retirer les restrictions inutilisées importe déjà pour le processus nul.
Dans la syntaxe Lean sans nom extérieur, la portée de $`(\nu x)0` contient un nom et celle de $`0` aucun.
Les deux termes sont congruents, mais aucune injection ne va de la première portée dans la seconde.

La bijection des portées normalisées ramène les deux choix à un même arbre de compositions parallèles.
Sur le canal privé, les résultats sont congruents.
Sur des canaux distincts, un pas de chaque côté mène au même processus.

Tout représentant d'une classe atteignable depuis une traduction reste asynchrone.
Exiger cette propriété au départ des échanges privés conserve donc tous leurs chemins depuis ces classes.
La relation de réduction cible reste inchangée.
Pour la traduction de Boudol ainsi transcrite, Lean établit la correspondance sur les classes (théorème 1).
Sur les représentants, le résultat final peut différer par congruence structurelle.
La possibilité de réussir coïncide à la source et à la cible, y compris sans réduction (théorème 3).

_Identité du terme et congruence finale._ Le paragraphe 4.3 de van Glabbeek retient l'identité à la cible.
Le contrôle suivant concerne la transcription locale. Posons $`P=\overline a a.0`.
La communication de $`\overline a a.P\mid a(z).0` peut donner $`P`.
Trois échanges dans la traduction peuvent donner exactement $`B(P)`.
La règle de congruence permet aussi de permuter les deux composantes sous la restriction au dernier échange.
L'entrée privée précède alors la sortie sur $`a` dans le terme écrit.
Les deux canaux diffèrent. Aucune communication ne reste possible.
Une sortie source place toujours la sortie nue à gauche, sous une restriction.
Aucun autre constructeur ne produit cette sortie nue comme composante droite.
Le terme permuté reste donc hors de l'image littérale de la traduction.
La classe de congruence est pourtant celle de $`B(P)`.

Atteindre exactement une traduction depuis tout dérivé échoue donc pour ces représentants.
Garder cette cible demande de justifier le choix des représentants et la conservation des comportements.
Comparer les classes efface cet ordre syntaxique et demande que les observations respectent la congruence.
Ces résultats portent sur le calcul sans somme. La traduction de K7PL doit encore traiter temps et jonctions.

Le typage polymorphe borne les usages admis par le contexte.
Dans la discipline de Caires et Pfenning {cite "cairesSessionTypesIntuitionistic2010"}[],
la coupure répartit le contexte linéaire et le service partagé ouvre des sessions distinctes.
Deux clients d'un service ne reçoivent pas chacun le même droit linéaire.
Pour K7PL, deux usages successifs d'une ressource de couche 1 exigent de transmettre sa continuation.
Ni l'arité du canal ni l'asynchronie n'établissent cette discipline.

La coupure de Caires et Pfenning {cite "cairesSessionTypesIntuitionistic2010"}[] fournit un témoin synchrone.
Prenons $`A = 1 \otimes (1 \oplus (1 \otimes 1))`.
Ici, le tenseur transmet un canal frais de type unité, là où l'exemple de GV transmet une valeur unité.
Pour abréger, $`E(P) = (\nu y)\overline{x}\langle y\rangle.(0 \mid P)` choisit à chaque emploi un nom frais.
Le fournisseur offre $`x:A` par $`E(x.\mathsf{inl}\mathbin{;}0)` ou par $`E(x.\mathsf{inr}\mathbin{;}E(0))`.
Le client $`x(u).x.\mathsf{case}(0,x(v).0)` utilise $`x:A` et offre $`z:1`.

À droite du jugement, l'unité type le processus inactif, la somme choisit une branche et le tenseur sépare les offres.
À gauche, l'unité autorise la fin du canal reçu et chaque branche consomme la suite du protocole.
La coupure restreint $`x` et compose les deux processus en parallèle.
La première synchronisation extrude le nom frais, la seconde choisit la branche.
Seule la droite exige une troisième synchronisation.
Dans les deux cas, il reste des processus inactifs sous restrictions.
Ces pas concernent le calcul publié, où la fin ne requiert aucun échange.
La simulation asynchrone et l'observation des deux fermetures restent à établir pour K7PL.

_Composition graphique d'une jonction et d'une session._ Les figures illustrent le texte par défaut.
La figure {num "fig:jonction-session"}[] porte un calcul équationnel dans un fragment monoïdal strict.
Son interprétation comme exécution de K7PL reste ouverte.

Fixons deux occurrences distinctes de même clé, un résultat et une échéance, qui satisfont la garde d'une clause.
Le modèle de comparaison fixe aussi la branche du fournisseur précédent.
Deux préparations indépendantes $`f:R_0\to R` et $`g:T_0\to T` livrent les occurrences dans cet ordre de ports.
La boîte $`J:R\otimes T\to A` consomme la paire et offre la session $`x:A`.
Le client $`C:A\to 1` utilise cette offre et fournit $`z:1`.
Ici, $`1` désigne le type de fin du protocole. Les identités du diagramme se notent $`\mathrm{id}`.

::::figure (label := "fig:jonction-session") (src := "join-cut") (alt := "Trois placements de deux préparations")
:::caption
Deux préparations indépendantes suivies de la même jonction et de la même coupure
:::

:::desc
De haut en bas, les fils de résultat et d'échéance entrent dans la jonction puis un fil de session rejoint le client.
À gauche, la préparation du résultat précède celle de l'échéance. Au centre, les boîtes sont au même niveau.
À droite, l'échéance vient en premier. Les fils gardent leur place.
:::
::::

Dans chaque colonne, le bord va de $`R_0\otimes T_0` à $`1`.
La bifonctorialité du tenseur donne, après élimination des identités,

$$`(\mathrm{id}_R\otimes g)\circ(f\otimes\mathrm{id}_{T_0})
 = f\otimes g = (f\otimes\mathrm{id}_T)\circ(\mathrm{id}_{R_0}\otimes g).`

La postcomposition par $`C\circ J` conserve ces égalités.
On passe d'une colonne à l'autre en faisant glisser les boîtes sans croisement, à bord fixe.
Chaque fil reste orienté vers le bas pendant le déplacement.
C'est le cas progressif de Joyal et Street {cite "joyalStreetGeometry1991"}[]
que précise Selinger {cite "selingerGraphical2011"}[] au théorème 3.1 et à la réserve 3.2.
Delpeuch et Vicary {cite "delpeuchVicaryPlanar2022"}[] illustrent la même loi sur les scalaires.
Leur calcul concerne les flèches de l'unité vers elle-même.
Les dualités du cadre compact fermé de Kelly et Laplaza {cite "kellyLaplaza1980"}[] exigeraient des données en plus.
La linéarité seule ne fournit ni ces dualités ni une permutation des fils.

Permuter les entrées présente $`T\otimes R` à une jonction qui attend $`R\otimes T`.
Même avec deux charges booléennes, effacer les canaux perd le rôle des occurrences.
Si chaque préparation écrit son nom, les journaux $`fg` et $`gf` diffèrent.
L'équation graphique conserve les dépendances de cet exemple.
Son transport au journal complet exige encore une preuve sur l'ordre des écritures et le rejeu.

Pour comparer les observations, prenons le fragment asynchrone sans somme de Fournet et Gonthier
{cite "fournetReflexiveCHAMJoincalculus1996"}[].
On note $`P\downarrow_a` la présence d'une émission disponible sur le nom libre $`a`.
Elle peut apparaître sous des restrictions sur d'autres noms et en parallèle avec d'autres processus.
On écrit $`P\Downarrow_a` si une suite finie de réductions, éventuellement vide,
mène à un processus qui vérifie $`\downarrow_a`.

Une bisimulation barbelée faible est une relation symétrique qui préserve ces observations faibles
et répond à chaque réduction par zéro ou plusieurs réductions menant à des processus encore reliés.
La comparaison contextuelle exige la bisimilarité barbelée faible après insertion dans chaque contexte admis.
Un contexte est un terme à trou. Pour la cible typée de K7PL, préciser ses droits sur les canaux
de résultat, de temps et d'effet reste une obligation de la pleine abstraction.

Par exemple, dans ce fragment asynchrone, avec $`a` privé et distinct de $`z` et de $`b`,

$$`(\nu a)(\overline a\langle b\rangle\mid a(x).\overline z\langle x\rangle)
\longrightarrow (\nu a)\overline z\langle b\rangle.`

L'émission sur $`a` est privée. L'émission sur $`z` devient disponible après la communication.
Une observation faible sur $`z` ne distingue pas ces deux instants. Un test de disponibilité immédiate
les distingue. Une modalité portant sur le pas suivant exige donc de justifier le traitement des pas internes.
Ce calcul de référence ne donne pas une règle de réduction pour les jonctions de K7PL.

Le calcul des systèmes communicants de Milner (CCS) {cite "milnerCalculusCommunicatingSystems1980"}[]
permet de distinguer observation et congruence. Le raccord de ses synchronisations aux pas de K7PL reste ouvert.

En CCS, restreindre $`h` bloque une action isolée sur $`h` ou son complément.
Dans $`h.a.0`, cette restriction empêche d'atteindre $`a`.
En parallèle avec $`\overline h.0`, la synchronisation interne reste possible sous la restriction.
Dans le calcul des processus mobiles {cite "milnerCalculusMobileProcessesI1992"}[], la restriction lie un nom.
Sa portée peut s'étendre lors de la transmission du nom privé sur un canal public.
En CSP, masquer $`h` rend interne l'événement autorisé {cite "fdrManual2010"}[].
Sur la séquence isolée, cette opération laisse donc $`a` accessible.
Park emploie la bisimulation pour comparer des expressions régulières par leurs dérivées
{cite "parkConcurrencyAutomata1981"}[]. Le choix des observations détermine ce que la comparaison préserve.

Une _bisimulation forte_ relie des états dont chaque pas trouve, de l'autre côté, un pas de même étiquette
vers des états encore reliés. La condition vaut dans les deux sens.
Pour chaque état et chaque étiquette, l'ensemble des successeurs doit être fini pour appliquer ici
les théorèmes 2.1 et 2.2 de Hennessy et Milner {cite "hennessyAlgebraicLaws1985"}[].
Le premier caractérise la plus grande solution de ces conditions par les approximations de profondeur finie.
Le second identifie cette relation à l'accord sur les formules modales finitaires du chapitre 1.
Si un successeur ne trouve aucun correspondant à une profondeur donnée, une conjonction finie de tests
le distingue de tous les candidats. Une modalité existentielle reporte cette distinction sur le pas initial.

Dans le fragment clos étudié par Milner {cite "milnerObservationalCongruence1989"}[], on note $`\tau` le pas
silencieux et $`\tau^*` une suite finie, éventuellement vide, de tels pas.
La _bisimulation faible_ permet de répondre à un pas visible $`a` par $`\tau^* a \tau^*` et à $`\tau` par $`\tau^*`.
Elle exige à nouveau des états reliés à l'arrivée, dans les deux sens.
Une divergence interne est une suite infinie de pas silencieux. Ces réponses finies ne la préservent pas en général.

L'exemple de Milner, page 230, prend deux actions visibles distinctes $`a` et $`b`.
Le processus $`0` est inactif, le point préfixe une action et $`+` désigne ici le choix.
Les processus $`a.0` et $`\tau.a.0` sont faiblement bisimilaires.
Dans $`\tau.a.0+b.0`, le pas silencieux supprime la possibilité de $`b`.
Le processus $`a.0+b.0` ne peut pas lui répondre en perdant cette possibilité.
La bisimilarité faible échoue donc à se conserver sous ce choix.

La congruence d'observation exige au premier pas une réponse $`\tau^*\alpha\tau^*`, même pour $`\alpha=\tau`.
Les deux continuations doivent alors être faiblement bisimilaires. L'exigence vaut dans les deux sens.
Mendler et Lüttgen {cite "mendlerObservational2010"}[] précisent ce critère page 6 du manuscrit.
Leur tableau 1 énonce trois lois pour le silence.
Dans le fragment clos à deux actions visibles, elles s'écrivent pour tout préfixe $`\alpha`, silence compris.

$$`\begin{aligned}
\alpha.\tau.P &\simeq \alpha.P\\
P+\tau.P &\simeq \tau.P\\
\alpha.Q+\alpha.(P+\tau.Q) &\simeq \alpha.(P+\tau.Q).
\end{aligned}`

Dans la dernière loi, la réponse au premier choix peut passer par $`P+\tau.Q` puis rejoindre $`Q` en un pas interne.
Le signe $`\simeq` désigne ici le critère au premier pas.
Parrow et Victor {cite "parrowTauFusion1998"}[] traitent l'hypercongruence faible du calcul de fusion fini,
avec et sans test d'inégalité. Leurs lois tiennent compte de la fusion des noms.
Ces trois égalités sur le choix ne justifient pas leur transport aux jonctions de K7PL.

Pour les noms mobiles, le tableau 2 de Milner, Parrow et Walker
{cite "milnerCalculusMobileProcessesII1992"}[] définit les transitions entre agents.
Les étiquettes distinguent le silence $`\tau`, l'émission libre $`\overline a b`,
l'entrée $`a(x)` et l'émission liée $`\overline a(x)`.
Dans les deux dernières, $`x` lie un nom dans l'agent obtenu.
En parallèle, ce nom doit être frais pour l'autre composant.
La communication d'un nom privé étend sa portée aux deux continuations.

La définition 9 et le tableau 3 précisent la bisimulation forte pour ces étiquettes.
On choisit le même nom lié, frais pour les deux agents comparés.
Pour l'entrée, une même réponse doit convenir à toutes les valeurs reçues après substitution.
Pour l'émission liée, on compare les deux continuations avec le nom frais commun.

Les équations (6) et (7) montrent ce que change l'identification de deux noms.
Notons $`A` l'émission de $`b` sur $`x` et $`B` une entrée sur $`y` dont le résultat est ignoré.
Si $`x\ne y`, les processus $`A.0\mid B.0` et $`A.B.0+B.A.0` sont fortement bisimilaires.
Si $`x=y`, le parallèle admet aussi une communication interne que la somme ne peut reproduire.
L'équivalence forte de la définition 10 exige la bisimilarité après toute substitution de noms.
Cet exemple distingue donc deux relations dans le calcul avec somme.
Pour K7PL, le critère de renommage demande de préciser quelles identifications la traduction doit respecter.

Chez Parrow et Victor {cite "parrowFusion1998"}[], la _fusion_ identifie des noms dans la portée concernée.
Elle se distingue de la fusion de programmes qui élimine une structure intermédiaire.
L'entrée et la sortie sont symétriques. Seule la délimitation de portée lie des noms.
Chez Laneve et Victor {cite "laneveSolos2003"}[], une entrée portant deux fois $`x` rencontre une sortie portant $`y,z`.
Les portées lient $`x` et $`y`. Les équations $`x=y` et $`x=z` propagent $`z` dans le reste du terme sous ces portées.
Si $`x` n'apparaît pas libre dans ce reste, y remplacer $`y` seul a le même effet.

L'hyperéquivalence forte exige une bisimulation stable par substitution {cite "victorHyperequivalence1998"}[].
Considérons une garde $`[a=b]` devant une entrée et une sortie parallèles de même objet sur un canal privé frais.
Tant que les noms diffèrent, la garde bloque. Une permutation les garde distincts.
Une substitution qui les identifie ouvre la garde et permet une communication interne.
Le processus inactif ne peut répondre à ce pas. Le test écarte ici l'hyperéquivalence forte avec l'inaction.
Le sort de ce pas en observation faible reste à examiner.

Pour {num "def:lts-k7pl"}[], assimiler $`\mathsf{int}` à un silence exige de préciser ce que le profil observe.
Le regroupement des pas peut produire une infinité de successeurs pour une même observation.
Pour les noms mobiles, Parrow et ses coauteurs traitent les actions liantes et les conjonctions à support fini
{cite "parrowModalNominal2015"}[].
Un support fini est un ensemble fini de noms dont la fixation point par point laisse l'objet invariant
sous les permutations de noms. La conjonction peut avoir une infinité de membres.
Leurs théorèmes 6 et 9 relient bisimilarité et équivalence logique dans ce cadre.
Le transfert exige de justifier les renommages qui préservent l'identité des occurrences et les gardes de jonction.

Les calculs psi triés {cite "borgstromSortedSemanticFramework2016"}[] fournissent un cadre pour étudier
les sortes. K7PL en reprend les compatibilités de noms ({num "tab:capacites"}[]). La fonction de
sorte doit commuter avec les permutations admissibles de noms. Il reste à vérifier cette propriété,
la substitution sans capture, les variables liées et les résultats du filtrage, à donner une
interprétation des assertions et à traiter la communication simultanée. La règle binaire du cadre
ne fournit pas à elle seule une jonction atomique. Aucune congruence de bisimulation pour la cible
complète ne résulte du seul tableau de sortes. Le nom de ce cadre est indépendant de l'opération
contextuelle $`\psi` du chapitre 3.

Le métalangage a pour types les propositions de la logique linéaire intuitionniste (celles-là mêmes que le chapitre 3
emploie comme types de session) et pour termes les processus suivants :

::::formula (label := "eq:metalangage") (kind := "equation")
```
\begin{equation}
\begin{aligned}
P, Q \;::=\;& \overline{x}\langle v\rangle.P \;\mid\; x(y).P \;\mid\; x \triangleleft \ell.P \;\mid\; x \triangleright \{\ell_i : P_i\} \\
       \mid\;& (\nu x{:}S)(P \mid Q) \;\mid\; J \triangleright P \;\mid\; !x(y).P \;\mid\; \mathbf{fix}\,X\langle v\rangle.P \;\mid\; \mathbf{0}
\end{aligned}
\end{equation}
```
::::

où $`J ::= x_1(y_1) \,\&\, \cdots \,\&\, x_n(y_n)` est un _motif de jonction_, consommant $`n` messages d'un seul
tenant. Les quatre premières formes sont l'émission et la réception, la sélection et l'offre de branchement ; la
cinquième est la _coupure_, seule forme de composition, qui lie deux processus sur un canal privé de type $`S` ; la
septième est le service répliqué ; la huitième le point fixe introduit au
§{num "sec:c2-adjonctions-et-enrichissement"}[].

Cette grammaire pose une cible. Vérifier sa couverture demande d'associer à chaque
constructeur source une clause de traduction et vérifier ses obligations de typage et de réduction.

Deux réglages restent à préciser. Le premier concerne les _motifs de jonction_. Un motif de données
filtre une charge. Un motif de jonction requiert un ensemble d'occurrences simultanément disponibles.
Le filtrage algébrique dans le calcul de jonction {cite "maAlgebraicPatternMatching2008"}[] montre
comment compiler des motifs en présence de réactions concurrentes. Pour K7PL, la couverture exige
qu'au moins une clause accepte chaque tuple admissible et la disjonction qu'au plus une l'accepte.
Même réunies, ces conditions portent sur un tuple fixé.

Considérons deux occurrences de résultat de même charge et une seule occurrence d'échéance.
Une clause qui consomme un résultat et une échéance peut former deux couples. Les deux réactions
laissent des occurrences différentes dans la boîte et n'ont pas les mêmes prédécesseurs causaux.
La politique de sélection doit départager les couples admissibles, y compris à priorité égale.
L'analyse
statique des clauses, le coût de recherche en boîte et le retrait atomique sont trois obligations
distinctes ({num "thm:sync_motifs_jonction"}[]).

Le second réglage concerne le _point fixe_. Sa forme générale dans la grammaire cible engage deux contrôles.
En couche 3, chaque terme admis termine. La traduction doit conserver cette garantie, y compris pour les pas internes.
En couche 2, la corécursion peut produire une suite infinie de réponses.
La productivité exige chaque observation attendue en temps fini sous les hypothèses d'entrée et d'ordonnancement.
La réception garde la reprise. Elle ne garantit ni l'arrivée du message ni la fin du traitement entre deux reprises.
La récursion structurelle sur les sessions {cite "lindleyTalkingBananasStructural2016"}[] éclaire ce contrôle.
Le transport des deux garanties vers les jonctions et les canaux d'effet reste à établir.

* Un _acteur_ est un point fixe gardé par une réception. Pour un état $`S` et une transition
  $`S \to (\text{Msg} \Rightarrow S \times \text{Out})` comme au
  §{num "sec:c2-algebres-coalgebres-et-points"}[], on propose le terme
  $`\mathbf{fix}\,X\langle s\rangle.\, a(m).\, \llbracket H \rrbracket(s,m)`, où le gestionnaire
  produit l'état suivant qu'il repasse à $`X`.
  La correspondance avec le morphisme vers la coalgèbre terminale reste ouverte.

* Un _canal de session_ porte le protocole.
  Une coupure relie le processus qui offre $`S` à celui qui l'emploie.
  La traduction doit faire correspondre les deux lectures de la flèche du chapitre 3 aux prémisses de cette coupure.
  L'accord des types doit persister après chaque échange.

* Un _motif de jonction_ est la construction $`J \triangleright P`, et son atomicité est celle de la
  règle proposée. Le lemme {num "thm:sync_motifs_jonction"}[] donne une condition nécessaire
  d'activation. Le §{num "sec:c4-echelle-locale"}[] rapproche cette consommation du tir d'une transition de réseau de
  Petri.

* Le _séquencement des effets_ est le préfixage : $`\overline{x}\langle v\rangle.P` ordonne
  l'émission avant $`P`, et cet ordre ne commute pas. C'est ce que la quantale d'effets du chapitre
  3 dénote par son produit non commutatif ; le préfixe du calcul en est la forme syntaxique.

* Une _capacité_ de couche 1 est un canal linéaire, et une capacité de lecture un service répliqué :
  la distinction entre l'usage unique et l'usage libre y devient celle entre $`x(y).P` et
  $`!x(y).P`, c'est-à-dire le grade. Le service répliqué se déplie toutefois _à sens unique_, et ce
  n'est pas un arrangement de présentation. La loi de réplication (l'équivalence entre
  l'exponentielle et sa décomposition en une copie et l'exponentielle) n'est pas dérivable en
  logique linéaire, seul un sens l'est {cite "cervesatoLogicalMeetingPoint2004"}[]. La conséquence
  relevée par cette littérature est qu'un encodage qui supposerait l'équivalence ne capture pas
  fidèlement l'exécution du calcul de processus telle qu'elle est traditionnellement définie. La
  correction ne coûte rien ici : on garde la moitié qui se dérive, sous forme d'un dépliage à sens
  unique, et l'énoncé de fidélité du chapitre 6 s'énonce sur cette moitié.

* La _composition d'un système_ se représente par un emboîtement de coupures. L'arbre de syntaxe
  est acyclique. Exclure une attente circulaire à l'exécution exige de relier les arêtes
  du graphe dynamique d'attente aux dépendances statiques, y compris après transmission de noms.

La _localité_ du calcul de jonction concentre la réception sur les noms d'une même définition.
Elle participe à un modèle consistant avec la distribution {cite "fournetReflexiveCHAMJoincalculus1996"}[].
Pour K7PL, reste à montrer que les occurrences d'un motif peuvent être réunies et consommées par
l'acteur qui en est responsable. L'isolation des arènes, les coûts du transport et la correction
du protocole de retrait restent des obligations propres au système.

::::theorem (label := "thm:traduction_metalangage") (level := "langage") (role := "theorem") (state := "under-review") (evidence := "proofsketch") (scope := "translation")
:::title
la traduction préserve le typage
:::

:::statement +titled
Adéquation typée de la lecture par processus

Il existe une traduction $`\llbracket \cdot \rrbracket` des dérivations de K7PL vers les termes du métalangage, telle
que pour tout jugement $`\Delta \vdash_{\mathcal{G}} t : A \mid \mathcal{E}` et tout canal frais $`z`, $$`\llbracket t
\rrbracket_z \;\vdash\; \llbracket \Delta \rrbracket_{\mathcal{G}},\; z : \llbracket A \rrbracket` soit un séquent
dérivable du métalangage, où $`\llbracket \Delta \rrbracket_{\mathcal{G}}` envoie chaque liaison de grade $`\omega` sur
un service répliqué, chaque liaison de grade $`n` fini sur un canal linéaire _ré-invoqué $`n` fois en séquence_ (ce que
le modèle mémoire, non la catégorie ambiante, justifie), et toute autre sur un canal linéaire simple.
:::

:::proofsketch
Par induction sur la dérivation. Les cas de la couche 3 sont ceux de la traduction usuelle des propositions comme
sessions : une abstraction devient une réception, une application une coupure sur un canal frais, un couple une émission
suivie du reste. Les cas de la couche 2 suivent les six correspondances ci-dessus, chacune envoyant une règle de K7PL
sur une règle du calcul : l'acteur sur le point fixe gardé, la jonction sur $`J \triangleright P`, le séquencement sur
le préfixage. La composante $`\mathcal{G}` dirige le choix entre canal linéaire et service répliqué, ce qui est licite
parce que le grade $`\omega` est l'image du fragment cartésien. La composante $`\mathcal{E}` a pour image les canaux
distingués : une opération à effet devient une communication sur le canal réservé à sa sorte, et $`\mathbf{tick}` une
émission sur celui du temps. Le séquent cible doit alors compter ces canaux dans son contexte, à côté de $`\llbracket
\Delta \rrbracket_{\mathcal{G}}` ; l'énoncé les laisse implicites.
:::

:::note
_Obligation ouverte._ L'induction n'est conduite que dans son plan. Restent à fixer les formes de jugement source et
cible, puis à conduire l'induction règle par règle, prémisses et conditions latérales comprises, en particulier pour la
ré-invocation finie, les services répliqués, les effets (chaque opération devenant une communication sur un canal
distingué, que le contexte cible doit porter et que le système de sortes confine), les types dépendants pragmatiques et
le point fixe. Ce théorème est une dépendance de preuve, non un fondement vérifié ; toute limite du fragment cible doit
rester explicite.
:::
::::
Pour la couche 3, Milner {cite "milnerFunctionsProcesses1992"}[] étudie séparément des traductions
du calcul paresseux et du calcul par valeur. Pour K7PL, préciser la stratégie est indispensable.
La règle $`(\lambda x.c)\,v \longrightarrow c[v/x]` prend un argument déjà évalué, tandis qu'une
suspension explicite reporte le calcul à son forçage. Une traduction par continuations doit notamment
rendre compte du nombre de forçages autorisés et des effets latents. Son existence pour le fragment
gradué ne suit pas du choix de l'appel par poussée de valeur.

Le polymorphisme de la cible {cite "pierceBehavioralEquivalencePolymorphic2000"}[] ne résout pas
à lui seul le transport des indices du §{num "sec:c3-les-contraintes-de-valeur"}[]. De même,
représenter des types inductifs ne donne pas encore l'interprétation du semi-treillis utilisé
par le point fixe déductif.

La préservation du typage se vérifie règle par règle. Le plan de cette
induction distingue quatre groupes.

Pour les règles _structurelles_, la traduction doit justifier l'affaiblissement pour
les ressources que la source autorise à abandonner, et la contraction lorsqu'une liaison d'usage
$`\omega` devient un service répliqué. L'échange demande de vérifier que la traduction peut oublier
l'ordre du contexte.

Pour les _connecteurs_, le schéma envisagé associe l'abstraction à une réception, l'application
à une coupure sur canal frais, le couple à une émission suivie de la continuation, la projection
à une sélection et le branchement à une offre. Pour chaque clause, il reste à construire la dérivation
cible et à vérifier les hypothèses sur les noms et la répartition des ressources.

Le troisième groupe rassemble les règles _propres à K7PL_.
Un acteur se traduit par un point fixe gardé par une réception.
Une jonction se traduit par une réaction atomique. Le séquencement des effets se traduit par le
préfixage, et c'est ici que la marque de non-commutativité du produit de la quantale trouve son image~: préfixer n'est
pas commutatif non plus. Un effet devient une émission sur le canal distingué de sa sorte, et l'opération
$`\mathbf{tick}` une émission sur celui du temps. Une capacité linéaire devient un canal linéaire, une capacité de
lecture un service répliqué : le choix étant dicté par le grade, ce qui est licite puisque le grade $`\omega` est
l'image du fragment cartésien.

Le quatrième groupe est celui des _cas résistants_, au nombre de quatre, et ils se nomment. Les types dépendants
pragmatiques demandent un fragment du second ordre, disponible avec sa théorie de l'équivalence
{cite "pierceBehavioralEquivalencePolymorphic2000"}[]~; la traduction y envoie un indice sur une variable de type
quantifiée, et la préservation demande que la quantification du métalangage soit assez riche pour porter les contraintes
que le solveur décharge : ce que ce document n'établit pas. L'opérateur de point fixe déductif demande que le
semi-treillis d'arrivée soit lui-même interprété, faute de quoi son image n'a pas de type~; la machine à sessions
linéaires possède les types inductifs nécessaires {cite "cairesLinearSessionAbstract2026"}[], mais l'interprétation du
treillis y reste à donner. Et les canaux distingués demandent que la traduction ne produise que des termes _bien
sortés_, une sorte étant réservée aux effets et interdite au programme traduit~; c'est une propriété de la traduction
elle-même, vérifiable par une induction parallèle sur la même dérivation, et non une hypothèse supplémentaire. Le
quatrième ne résiste pas aujourd'hui mais résisterait _demain_, et c'est le seul dont ce document sache qu'il ne pourra
pas le lever. Si la discipline d'échange restreint envisagée au chapitre 3 (§{num "sec:c3-le-systeme-gradue"}[]) était
adoptée, une zone de contexte porterait un ordre~; or la composition parallèle du métalangage est _commutative_, et un
ordre ne survit pas à une image commutative. La conservation de cet ordre demande une représentation adaptée
ou une restriction du fragment. La correction de la traduction devrait être réexaminée
sous cette hypothèse.

Le choix d'une machine à sessions {cite "cairesLinearSessionAbstract2026"}[] demande de vérifier
que ses termes et ses observations couvrent aussi les constructions ajoutées ici. Pour évaluer
la traduction, on distingue cinq critères de Gorla {cite "gorlaEncodability2010"}[], appliqués à un
fragment source et à une cible explicitement délimités.

* La compositionnalité exige un contexte cible par constructeur et ensemble de noms libres. Les
  clauses écrites plus bas ne couvrent qu'une partie des constructeurs.
* L'invariance par renommage doit préciser la représentation des noms et le traitement des
  substitutions injectives et non injectives, en réservant les canaux d'effet.
* La correspondance opérationnelle demande les deux sens. La simulation {num "thm:simulation"}[]
  ne vise que le passage de la source à la cible.
* La réflexion de la divergence exige qu'une exécution infinie de la traduction implique la
  possibilité de diverger à la source.
  Cette condition exclut les boucles administratives qui feraient diverger un calcul terminant.
* La sensibilité au succès exige la même possibilité d'atteindre un succès distingué des deux côtés.
  Le succès global dépend aussi du contrat des acteurs encore actifs.

Les cinq critères restent ouverts pour la traduction complète.

Peters et van Glabbeek distinguent plusieurs formes de correspondance {cite "petersAnalysingEncodability2015"}[].
La variante faible de leur définition 3.10 emploie la clôture réflexive et transitive des réductions.
Pour un préordre cible $`R_T`, ses deux clauses s'écrivent

$$`S\Rightarrow S' \implies
\exists T.\ \llbracket S\rrbracket\Rightarrow T \land \llbracket S'\rrbracket\,R_T\,T`

$$`\llbracket S\rrbracket\Rightarrow T \implies
\exists S',T'.\ S\Rightarrow S' \land T\Rightarrow T' \land \llbracket S'\rrbracket\,R_T\,T'`

La seconde clause admet un état intermédiaire $`T` qui doit encore évoluer pour rejoindre un état relié.
Dans leur définition 3.12, une _simulation de correspondance_ impose ces deux conditions à chaque paire reliée,
en remplaçant le graphe de la traduction par la relation de simulation.
Le lemme 3.14 suppose que $`R_T` est lui-même une telle simulation.
Les deux clauses équivalent alors à l'existence d'un préordre sur la réunion disjointe des termes source et cible.
Ce préordre simule au sens précédent, contient le graphe de la traduction et se restreint à $`R_T` sur la cible.
Toute paire mixte $`(S,T)` qu'il relie dans ce sens doit vérifier $`\llbracket S\rrbracket\,R_T\,T`.
Ce résultat concerne les réductions sans étiquette. Il ne garantit ni le coût ni la fidélité des traces.
Pour K7PL, le choix de $`R_T` doit distinguer les observations requises par le profil.
Une relation universelle accepterait même des résultats incompatibles dans les deux clauses.

On dit qu'un terme _peut réussir_ lorsqu'une suite finie de réductions, éventuellement vide,
atteint un état qui signale le succès. On parle de _divergence_ s'il admet une suite infinie de réductions.
La possibilité de réussir peut coexister avec celle de diverger.

Le lemme 4.3 de Peters et van Glabbeek {cite "petersAnalysingEncodability2015"}[] ajoute au lemme 3.14
l'accord sur la possibilité de réussir. Cet accord doit valoir entre chaque source et sa traduction
ainsi qu'entre les termes reliés par $`R_T`. Il vaut alors pour le préordre mixte construit à partir
de ces paires. Réciproquement, l'accord sur ce préordre donne les deux conditions par restriction.

La variante faible qui suit leur lemme 4.4 ajoute la réflexion de la divergence.
Si le second terme d'une paire reliée diverge, le premier doit pouvoir diverger.
Cette exigence porte alors aussi sur $`R_T`. Elle dépasse celle qui compare seulement un terme
à sa traduction. Pour K7PL, le signal de succès et le traitement des pas administratifs restent à définir.

Pour la traduction de Boudol, Lean établit la correspondance faible avec la congruence structurelle à la cible.
Sur les classes de congruence, la relation cible est l'égalité.
Sur les représentants, le préordre mixte respecte la possibilité de réussir et reflète la divergence.
Ce résultat concerne les réductions du calcul sans somme. La simulation de K7PL reste à établir.

La figure 1 de Peters et van Glabbeek montre la différence.
À la source, $`s_1` peut boucler ou atteindre $`s_2`, terminal.
La traduction envoie $`s_i` sur $`t_i`. À la cible, $`t_1` mène à $`t_3` qui boucle, et $`t_2` est terminal.
Le préordre cible ajoute à l'identité la paire $`(t_2,t_3)`.

La correspondance faible tient et la traduction reflète la divergence.
Pour répondre au pas de $`s_1` vers $`s_2`, une simulation reliant $`s_1` à $`t_1` doit pourtant
relier $`s_2` à $`t_1` ou à $`t_3`. Tous deux peuvent diverger. Aucune de ces deux paires
ne reflète la divergence. Ce témoin concerne les critères de traduction, sans présumer du cas de K7PL.

Les comparaisons du chapitre portent sur des objets différents.
Le rejeu ({num "thm:determinisme_rejeu"}[]) compare deux états finaux pour un historique donné.
L'identité de Nerode (§{num "sec:c4-echelle-locale"}[]) compare les réponses à toutes les extensions.
Deux historiques qui se terminent par le même message peuvent laisser le même état final
tout en ayant des comptes d'occurrences différents.

Pour le calcul polymorphe de Pierce et Sangiorgi {cite "pierceBehavioralEquivalencePolymorphic2000"}[],
on fixe un typage clos. Pour chaque extension close de ce typage et chaque observateur bien typé,
on compose celui-ci en parallèle avec chacun des processus et on compare les compositions
par bisimilarité barbelée. Le typage de l'observateur borne les tests sur les noms reçus.
La relation de session de K7PL ({num "eq:relation-sessions-mondes"}[]) est indexée par le protocole,
le niveau et la correspondance des noms. Relier cette relation aux tests exige de prouver
sa stabilité par composition et de traiter le cas où un seul partenaire peut fermer.

La bisimulation du système de transitions compare les choix qui subsistent après chaque pas.
Considérons $`a.(b.0+c.0)` et $`a.b.0+a.c.0` dans le fragment avec somme.
Leurs traces finies coïncident. Seul le premier peut encore offrir les deux actions après un même pas.
La formule $`\langle a\rangle(\langle b\rangle\top\land\langle c\rangle\top)` les distingue.
Transférer ce test à des processus de K7PL demande de réaliser les observations et les choix du profil.

La _pleine abstraction_ est un objectif distinct.
Pour un profil donné, deux termes du même type sont contextuellement équivalents lorsque tout contexte
bien typé qui les ferme donne le même ensemble d'observations pour chacun.
Cette définition s'applique séparément aux contextes source et cible.
L'objectif de préservation et de réflexion s'écrit

$$`P\simeq_S Q\quad\Longleftrightarrow\quad\llbracket P\rrbracket\simeq_C\llbracket Q\rrbracket.`

On fixe les deux relations avant de les comparer. Définir l'équivalence source par celle des images
rendrait l'énoncé circulaire. Pour deux préordres fixés, le lemme 3.8 de Peters et van Glabbeek
{cite "petersAnalysingEncodability2015"}[] caractérise la pleine abstraction par une relation transitive
sur la réunion disjointe. Elle relie chaque terme à son image dans les deux sens.
Ses restrictions à la source et à la cible doivent retrouver exactement les préordres choisis.

Dans leur figure 2, chaque côté possède trois états. Les deux premiers sont équivalents entre eux
et le troisième forme une classe à part. La traduction conserve les indices. Seule la cible
a un pas, du deuxième état au troisième. La pleine abstraction tient pour ces partitions.
La source ne peut pourtant reproduire le changement de classe.

Leur lemme 4.6 considère deux équivalences et la variante intermédiaire de la définition 3.10.
Pour chaque état atteint à la cible, la réponse source doit avoir une image reliée à cet état même.
La variante faible permet encore des réductions à la cible avant la comparaison.
Avec la variante intermédiaire, la pleine abstraction, la correspondance opérationnelle
et la bisimulation des réductions par l'équivalence cible reviennent ensemble à exiger
une relation transitive comme ci-dessus qui soit aussi une bisimulation des chemins finis.
L'équivalence source est alors elle-même une bisimulation (lemme 4.7).
Appliquer ce résultat exige de justifier ces hypothèses pour les observations de K7PL.

Le profil doit fixer les observations du succès, de la divergence et des effets, temps compris.
Un contexte cible qui accède directement à un canal réservé pourrait distinguer deux traductions.
La discipline de sortes doit justifier les restrictions imposées aux contextes.
La correspondance modale du chapitre 1 demande encore de relier ces observations au langage de propriétés.
Les trois lectures qui suivent supposent la traduction définie sur le fragment considéré.

La première concerne l'_effacement_. Le chapitre 2 (§{num "sec:c2-le-systeme-de-raffinement"}[])
propose de lire la traduction comme un foncteur de raffinement.
L'énoncé {num "thm:traduction_metalangage"}[] vise le typage de chaque processus obtenu.
Les lois d'identité et de composition de {num "thm:raffinement"}[] demandent des vérifications distinctes.
Le corollaire {num "thm:raffinement_effacement"}[] demande de comparer l'action sur les objets
à l'effacement de la Phase 8. L'action sur les dérivations doit encore expliquer les opérations
qui deviennent des communications sur les canaux distingués.
La non-interférence dépend des observations retenues ({num "thm:raffinement_non_interference"}[]).

La deuxième concerne l'_échelle du système_. Le §{num "sec:c4-echelle-du-systeme"}[] pose que l'orchestrateur est une
coalgèbre sans exhiber le foncteur qui l'engendre. Sous la traduction, un système est un terme (composition parallèle
d'acteurs sous restriction des canaux privés), et le foncteur cherché est celui dont la coalgèbre finale interprète ce
terme. Le produit des foncteurs de comportement individuels, restreint aux transitions que la topologie de coupures
autorise. Ce n'est pas une nouvelle construction, c'est la lecture de la composition parallèle comme opération sur les
coalgèbres.

Une restriction doit toutefois y être ajoutée à la main, et c'est la seule des trois conséquences qui en demande une.
Cet argument _remonte_ de la cible vers la source, quand les deux autres en descendent. Or la topologie de coupures ne
porte pas les disciplines que la cible ne connaît pas : l'ordre d'une zone d'échange (chapitre 3,
§{num "sec:c3-le-systeme-gradue"}[]) en est une.
Le modèle cible peut alors admettre des transitions interdites à la source.
Pour transférer un invariant, la simulation doit couvrir tous les états accessibles de la source
et envoyer chaque erreur source sur une erreur cible. La réciproque peut échouer.
L'existence du foncteur et la relation entre les deux coalgèbres restent à justifier.

La troisième conséquence visée est la _fidélité de l'interpréteur_ de référence.
Elle couvre les communications, le contrôle, les effets et le temps (§{num "sec:c6-strategies-de-verification-et"}[]).
La simulation avant ci-dessous traite un sens du transport.
La fidélité complète exige aussi d'exclure tout comportement observable sans correspondant dans la source.

::::theorem (label := "thm:simulation") (level := "langage") (role := "theorem") (state := "under-review") (evidence := "proofsketch") (scope := "translation")
:::title
simulation de la relation de réduction par la traduction
:::

:::statement +titled
Simulation avant sur les configurations complètes, sous un contrat d'adéquation à définir

Soient Cₛ = ⟨c, μ, τ⟩ et Cₛ' = ⟨c', μ', τ'⟩ deux configurations source, et P, P' des configurations cibles. Le résultat
attendu est une simulation avant : pour chaque pas source Cₛ → Cₛ', si Cₛ est reliée à P par une relation d'adéquation
$`R_{\mathrm{cfg}}`, il existe P' tel que P →ₜ⁺ P' et $`R_{\mathrm{cfg}}(C_s', P')`, à équivalence structurelle cible
près. $`R_{\mathrm{cfg}}` doit relier explicitement le terme, l'état d'arène et la trace source.
:::

:::proofsketch
L'induction annoncée ne suffit pas encore à démontrer cet énoncé sur les configurations complètes. Elle couvre des
groupes de réductions pures, puis annonce une simulation des réductions à effet ; mais les clauses de traduction par
constructeur ne sont pas toutes définies dans la source, et la relation cible n'est pas encore instanciée pour l'état
d'arène μ.

Avant la preuve par cas, le contrat doit fixer : (1) la grammaire des configurations cibles et leur état de mémoire ;
(2) $`R_{\mathrm{cfg}}` comme relation typée qui relie terme, état d'arène et traces d'exécution ; (3) l'équivalence
structurelle cible et la stabilité de la simulation sous cette équivalence ; (4) une clause de traduction par règle
source, y compris opérations, tick, gestionnaires à portée et déclenchement de When ; (5) la conservation des événements
et de leur ordre causal, sans imposer un ordre total entre fibrilles indépendantes ; (6) la commutation de traduction
avec la substitution et ses conditions de fraîcheur ; (7) la représentation, le carrier et le type de l'observation de
latence de When. Cette dernière représentation n'est pas fixée ; aucun carrier particulier n'est donc retenu ici.

Cette proposition reste under-review / proofsketch. Aucune preuve de simulation, de bisimulation, d'équivalence
observationnelle ou de pleine abstraction ne découle de cette reformulation du contrat.
:::

:::note
_Obligation ouverte._ Le contrat en sept points de l'esquisse couvre ce que la revue demande ; reste à le remplir, puis
à conduire la preuve par cas, congruence et opérations à portée comprises, en montrant que la traduction conserve les
événements de chaque pas source et leur ordre causal. Les conditions de fraîcheur de la commutation avec la substitution
(point 6) restent à décharger. L'énoncé reste ouvert tant que l'analyse par cas et l'argument d'ordre ne sont pas
conduits.
:::
::::

Les clauses qui manquaient s'écrivent, en enfilant le canal de temps. La traduction d'un calcul prend un canal de
résultat $`z` et un couple de canaux de temps, $`t` reçu et $`t'` rendu, linéaires :

::::formula (label := "eq:traduction-temps") (kind := "formule")
```
\begin{align*}
\llbracket \mathbf{tick} \rrbracket_{z,t,t'} &= \overline{t}\langle \ell,\, t' \rangle \mid \overline{z}\langle () \rangle\\
\llbracket \mathsf{operation}_\varepsilon(v) \rrbracket_{z,t,t'} &= \overline{t}\langle \varepsilon,\, t' \rangle \mid \llbracket \mathsf{operation} \rrbracket(\llbracket v \rrbracket, z)\\
\llbracket \mathsf{let}\;x \leftarrow c_1\;\mathsf{in}\;c_2 \rrbracket_{z,t,t'} &= (\nu x, t'')\bigl(\llbracket c_1 \rrbracket_{x,t,t''} \mid x(x').\llbracket c_2 \rrbracket_{z,t'',t'}\bigr)
\end{align*}
```
:::caption
Clauses de traduction avec le canal de temps enfilé : chaque événement consomme le canal reçu et rend le suivant
:::
::::

Dans la clause de $`\mathsf{let}`, $`x` désigne à la fois la variable source et le canal intermédiaire.
Le préfixe lie $`x'`. La notation n'indique pas comment les occurrences de $`x` dans $`c_2`
désignent la valeur reçue. Le lemme {num "thm:commutation_traduction"}[] distingue les deux lectures
à comparer. Le nom du canal et le lieur de réception doivent éviter toute capture.

La restriction crée le nom $`t''` dès la composition.
Le gestionnaire doit suivre le fil reçu pour accéder au maillon suivant.
La clause de $`\mathbf{tick}` place en parallèle l'émission temporelle et celle du résultat.
La réception du résultat peut donc précéder celle de l'événement dans une lecture asynchrone.
L'ordre visé porte sur les réceptions du gestionnaire.
Le cas $`\mathbf{tick}` de la simulation doit relier cette réception à l'extension de la trace
par $`\langle \mathbf{1}, \delta_\ell \rangle`.
Ces clauses sont celles du cas mononiveau : la version
par niveau, et ce qu'elle exige du système de sortes (un genre de plus pour les maillons), est au
§{num "sec:g-sortes-fil"}[] (formule {num "eq:traduction-fils"}[], proposition {num "thm:chaine_fils"}[]).

Un calcul qui n'émet rien doit rendre le canal de temps tel qu'il l'a reçu, et les trois clauses ci-dessus ne le disent
pas : sans clause pour $`\mathsf{return}\;v`, un `let` dont la première branche est pure laisserait $`t''` sans lien
avec le journal. Cette clause est
$`\llbracket \mathsf{return}\;v \rrbracket_{z,t,t'} =
\overline{z}\langle \llbracket v \rrbracket \rangle \mid [t \leftrightarrow t']`.
Le lien $`[t \leftrightarrow t']` exprime l'identité de la logique linéaire.
La grammaire {num "eq:metalangage"}[] ne le liste pas.
La réduction de ce lien reste à définir pour les sortes du temps.
La coupure spécialisée et le relais typé sont comparés au §{num "sec:g-sortes-fil"}[].
Les éliminations pures traduisent leur sujet puis passent $`t` et $`t'` à leur corps inchangés.

Le domaine de la simulation est celui de la relation : $`\to` a des
schémas pour les formes des blocs ({num "eq:reductions-pures"}[]), ({num "eq:reductions-pures-suite"}[]),
({num "eq:reductions-effets"}[]) et ({num "eq:reductions-couche2"}[]), auxquels s'ajoutent ceux de la formule
({num "eq:reductions-orientees"}[]) et ({num "eq:reductions-modalites"}[]), proposés ; tous les constructeurs de la
grammaire des termes ont un schéma (table {num "tab:couverture-reductions"}[]), mais la traduction n'a de clause que
pour une partie d'entre eux, et la proposition ne porte que sur celle-là. La traduction n'écrit de clause que pour
$`\mathsf{return}`, $`\mathsf{let}`, $`\mathbf{tick}` et $`\mathsf{operation}` ; le point fixe a son image (théorème
{num "thm:image_fix"}[]), mais le copatron, la récupération, la mise en parallèle, la découpe et les cinq constructeurs
de couche 2 n'ont pas de clause, et leur simulation n'est pas acquise. On ignore même si chaque pas source y est suivi
d'un pas cible au moins : engendrer une fibrille, créer une boîte ou rendre le résultat d'un corps qui a réussi ne
communiquent pas, et l'énoncé pourrait y devoir s'entendre $`\to^{*}`. L'induction sur les schémas à clause reste à
conduire, avec notamment la commutation du théorème {num "thm:commutation_traduction"}[].

::::theorem (label := "thm:fidelite_interprete") (level := "langage") (role := "theorem") (state := "under-review") (evidence := "proofsketch") (scope := "translation")
:::title
fidélité de l'interpréteur de référence
:::

:::statement +titled
Étape intermédiaire de la fidélité sur les exécutions finies

Supposons la traduction $`\llbracket \cdot \rrbracket` préservant le typage (théorème
{num "thm:traduction_metalangage"}[]) et l'interprétation du métalangage adéquate vis-à-vis de son équivalence
observationnelle, et _sous l'hypothèse Sim_ d'un théorème de simulation reliant la relation $`\to` du
§{num "sec:g-semantique"}[] à la réduction du métalangage :
$`\langle c \mid \mu \mid \tau \rangle \to \langle c' \mid \mu' \mid \tau' \rangle` entraîne
$`\llbracket c \rrbracket \to^{+} \llbracket c' \rrbracket` modulo $`\equiv`, avec extension de la trace.
Supposons aussi que la relation entre configurations est
stable par la congruence cible et que les chemins simulés se composent sur ces configurations. Alors
chaque exécution source finie couverte par Sim admet une exécution cible correspondante. Sur les
observations de communication, de contrôle et d'effets pour lesquelles la relation de simulation
préserve les observations terminales, l'adéquation de l'interprétation transporte cette correspondance
dans le sens source vers cible. Les grades et raffinements sont exclus de ce résultat.
:::

:::proofsketch
La préservation du typage ne suffit pas à elle seule : un terme bien typé peut avoir plusieurs images bien typées de
comportements distincts, et la composition parallèle du métalangage, commutative, ne distingue pas deux traces $`\tau_1
\cdot \tau_2` et $`\tau_2 \cdot \tau_1` que la source ordonne. C'est pourquoi l'énoncé porte Sim : la relation $`\to` du
§{num "sec:g-semantique"}[] est _la_ définition de l'exécution, et la fidélité n'est relative à elle que par ce
théorème, qui reste à établir (c'est une induction sur la même dérivation que la préservation du typage). Sim n'est pas
prouvée ici : l'énoncé est conditionnel, et l'engagement « fidélité de l'interpréteur » reste ouvert tant qu'elle ne
l'est pas.

Pour un chemin fini, on compose les chemins fournis par Sim, en exigeant que la relation entre
configurations soit stable par la congruence cible. À l'extrémité, reste à relier l'observation source
à celle de la configuration traduite, puis appliquer l'adéquation pour cette observation. Le schéma
d'effacement {num "thm:schema_effacement"}[] ne dispense pas de ces vérifications. En particulier,
la présence d'un canal de temps ne prouve ni la conservation de l'ordre causal, ni l'absence de
comportements supplémentaires de la cible. Une stratégie déterministe qui sélectionne une exécution
cible particulière demanderait de justifier aussi ce choix.

La traduction oublie les grades et les raffinements. Pour en faire le foncteur du chapitre 2,
la traduction doit préserver les identités et la composition des dérivations.
L'effacement exige aussi de montrer que les garanties statiques subsistent dans les comportements observables.
Ce trajet va du terme typé au processus. Contrôler une réalisation demande de remonter de ses exécutions au modèle.
:::

:::note
_Obligation ouverte._ L'énoncé reste conditionnel à Sim, qui n'est pas établie : il ne vaut pas garantie acquise.
Restent à définir les observations source et cible et la relation qui les relie, à préciser le sens de l'adéquation
requise et à montrer comment la simulation la fournit. Une simulation avant ne donne qu'un sens de la correspondance :
la pleine abstraction formulée plus haut reste ouverte. L'interpréteur observe les effets des programmes traduits.
L'effacement des grades et des raffinements exige un argument de correction statique distinct.
:::
::::
La préservation du typage, la simulation et l'adéquation observationnelle restent des obligations distinctes.

Une réserve vaudrait pour une traduction qui s'en tiendrait à la communication et au contrôle, et la commodité de la
lecture pourrait la masquer. La composante $`\mathcal{E}` n'y aurait pas d'image dans le métalangage : ce qui s'y
raisonnerait serait la structure de communication et de contrôle, non les effets : ni, par conséquent, le temps, que le
chapitre 1 (§{num "sec:c1-axiomatique-germinale"}[]) y a logé sous la forme d'une opération $`\mathbf{tick}`. Un
interpréteur prouvé fidèle au métalangage ne serait donc prouvé fidèle qu'à cette part-là, et les garanties de la Phase
5 comme celles de la Phase 9 resteraient à établir ailleurs. Il serait faux d'en tirer que les effets échapperaient à
tout traitement structurel : ils sont gradués comme le contexte l'est, et la correction conjointe des deux gradations
est un résultat établi sur ce régime d'évaluation {cite "torczonEffectsCoeffectsCallbypushvalue2024"}[]. Ce qui
échapperait au métalangage échapperait au métalangage, non au système de types.

Cette réserve n'a pas à être définitive, et ce document choisit de ne pas s'y tenir. Un effet peut se traduire dans un
calcul de processus, et par un procédé classique : une opération à effet devient une communication sur un canal
_distingué_, réservé à cet effet et non accessible au programme traduit. Émettre sur le canal du temps est ce que
$`\mathbf{tick}` devient ; un gestionnaire d'effet devient un processus qui offre une session sur ce canal. Le
métalangage peut alors représenter des effets. La couverture dépend des clauses de traduction et de
leur compatibilité avec les traces.

Deux conséquences accompagnent ce choix, et la seconde est un coût. La première est que la non-interférence temporelle
devient énonçable _dans_ le métalangage : dire qu'une durée ne dépend pas d'un secret revient à dire que les
communications sur le canal du temps sont indiscernables, ce qui est une propriété du calcul et non une propriété à
établir en dehors de lui. La seconde est que le métalangage grossit : une discipline pour les canaux distingués est
requise, qui garantisse qu'aucun programme traduit n'y accède directement.
Fournet et Gonthier ne considèrent que les processus bien sortés
{cite "fournetReflexiveCHAMJoincalculus1996"}[] afin de fixer l'arité associée à un nom. Cette condition
ne règle pas l'accès aux canaux d'effet. Le tableau {num "tab:capacites"}[] distingue
la création d'un canal réservé par le programme
de son emploi par la traduction. Il reste à montrer que chaque clause produit un terme bien sorté
et que la réduction maintient ce confinement. Le chapitre 6 (§{num "sec:c6-strategies-de-verification-et"}[])
en précise les conséquences pour l'oracle.

{bibliography}
