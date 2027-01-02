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

#doc (Manual) "Échelle de l'acteur" =>
%%%
file := "c4-echelle-de-l-acteur"
tag := "c4-echelle-de-l-acteur"
%%%

{label "sec:c4-echelle-de-l-acteur"}

Hewitt, Bishop et Steiger décrivent l'envoi d'un message à un acteur {cite "hewittUniversalModularActor1973"}[].
L'envoi n'engage pas le destinataire à répondre.
Agha, Mason, Smith et Talcott distinguent les acteurs d'une configuration de son interface avec l'environnement
{cite "aghaFoundationActorComputation1997"}[].
K7PL reprend la réaction à un message. La productivité des réponses dépend des entrées que le profil garantit.
La configuration d'Agha et de ses coauteurs sépare la table des acteurs et le multiensemble des messages en transit.
Les noms des acteurs accessibles de l'extérieur forment les points d'entrée.
Les noms externes désignent les acteurs situés hors de la configuration.
Identifier les messages en transit aux dépôts d'une boîte suppose ici un transport sans perte ni duplication.
L'ordre de réception et les données de reprise enrichissent cette représentation.

_Un acteur à deux clauses._ Dans ce profil original, une écriture mémorise le nom de son occurrence.
Une lecture renvoie le nom mémorisé avec celui de la demande. Le registre vaut initialement $`z`.
Les deux clauses acceptent chacune un seul message. Chaque retrait choisit une occurrence de la boîte.
Le profil compare ce choix libre à la première occurrence admissible dans l'ordre des dépôts.

Thati, Ziaei et Agha étudient une discipline des noms dans le calcul π asynchrone
{cite "thatiMayTesting2002"}[]. Nous reprenons l'unicité du récepteur, la fraîcheur des créations et la persistance.
Le nom $`a` désigne le seul point d'entrée de cet acteur. Seul l'acteur y reçoit.
Le nom externe $`o` reçoit les réponses. Les noms $`a,o,z` et les deux étiquettes $`e,l` sont distincts.
Chaque dépôt introduit un nom frais $`i`. Il se traduit par $`\overline a\langle i,t\rangle` avec $`t\in\{e,l\}`.
Pour une mémoire $`s`, la récursion gardée suivante décrit le récepteur.

$$`A(a,s)=a(i,t).\,[t=e]\big(A(a,i),\ A(a,s)\mid\overline o\langle i,s\rangle\big).`

Le test choisit le premier terme pour une écriture et le second pour une lecture.
Le récepteur initial $`A(a,z)` et les dépôts sont en parallèle. Chaque branche restitue un seul récepteur.
La réponse est disponible en sortie. Sa livraison peut encore attendre.
Deux récepteurs à la même adresse permettent de lire l'ancienne valeur après une écriture.
Omettre la continuation de l'écriture bloque la lecture suivante.
Confondre les canaux de réponse et de demande permet au récepteur de reprendre sa propre sortie.

Déposons une écriture puis une lecture. La file sert d'abord l'écriture.
Le choix libre permet aussi de lire $`z`. Les deux ordres donnent la même mémoire finale.
Comparer les mémoires seules perd donc une différence observable.
Pour les jonctions de plusieurs messages, la correspondance doit aussi préserver l'atomicité du retrait.
Restent à établir la simulation dans les deux sens, le transport de l'équité et la pleine abstraction.

_Équité du retrait._ Au chapitre 6, prenons pour projection la boîte avec les identités de ses occurrences.
La classe de l'acteur réunit tous ses retraits. Celle de la lecture réunit les retraits étiquetés par cette clause.
La classe de $`i` retient ceux qui consomment cette occurrence.
Gardons une lecture en attente. Déposons puis servons une nouvelle lecture à chaque tour.
L'acteur et la clause progressent. La première lecture reste activée sans jamais être servie.
L'équité faible du retrait de cette lecture exclut ce chemin, tout comme le choix du premier message admissible.
La garantie de livraison chez Agha et ses coauteurs ne décide pas de la sélection après dépôt.

Dans les processus séquentiels communicants de Hoare (CSP), entrée et sortie se synchronisent
{cite "hoareCommunicatingProcesses1978"}[].
Le sigle désigne ici un calcul de processus, à distinguer des problèmes de satisfaction de contraintes.
En K7PL, le dépôt en boîte et le retrait peuvent survenir à des instants distincts.
Le rendez-vous ne justifie donc ni la dualité des sessions ni le transport par anneaux sans verrou.

Dans le parallélisme alphabétisé de CSP, l'alphabet indique les événements auxquels participe chaque processus.
Une occurrence partagée exige l'accord des participants concernés {cite "fdrManual2010"}[].
Un type de session prescrit aussi les continuations d'une extrémité. Un alphabet seul ne les détermine pas.

_Refus après une trace._ Une trace énumère les événements visibles d'une exécution finie.
Un état stable ne permet aucun pas interne. Il refuse un ensemble si aucun événement de cet ensemble n'est possible.
Un échec stable associe une trace à un ensemble refusé dans un état stable accessible après cette trace.
Le refus peut donc exister même si une autre exécution accepte l'événement.

Reprenons les exemples 3 et 4 de Brookes, Hoare et Roscoe {cite "brookesTheory1984"}[].
Sur l'alphabet $`\{a,b\}`, le choix externe offre les deux événements puis s'arrête.
Le choix interne sélectionne en silence une seule offre avant l'échange.
Les deux admettent la trace vide et les deux traces à un événement.
Seul le second peut refuser $`\{b\}` initialement, en retenant $`a`.
Dans un profil de boîte, réserver une branche avant l'arrivée du message peut donc changer les refus.
Ici, `STOP` bloque. La fin réussie signalée par `SKIP` reste en dehors du profil.

Le raffinement de CSP compare les observations de la réalisation à celles de la spécification par inclusion
{cite "fdrManual2010"}[]. Ajouter des refus peut invalider un raffinement admis sur les traces.
Le modèle avec divergences enregistre aussi les traces après lesquelles une infinité de pas internes devient possible.
Après une divergence admise, il ne contraint plus la suite. Cette convention affecte le sens du contrôle.
Une réduction infinie du calcul fonctionnel ne détermine pas à elle seule une divergence interne du profil.

Supposons qu'un acteur puisse répéter $`h` ou rejoindre en silence une offre de $`a`.
Masquer $`h` transforme la boucle en divergence. L'offre stable reste accessible.
Face à l'offre directe de $`a`, les traces et les échecs stables coïncident, les divergences diffèrent.
Cette comparaison éclaire le troisième raffinement du §{num "sec:c2-le-systeme-de-raffinement"}[].
Elle ne fournit ni foncteur des dérivations typées ni preuve que la traduction peut oublier les grades.

Erlang sélectionne avec `receive` le premier message de la file qui satisfait une clause
{cite "erlangExpressions"}[]. Une jonction de K7PL peut demander plusieurs occurrences à la fois.
Un lien Erlang est bidirectionnel. Un moniteur notifie la fin d'un processus à un observateur
{cite "erlangProcesses"}[].
Dans un arbre de supervision OTP, la stratégie fixe quels enfants redémarrer.
Le superviseur limite aussi la fréquence des redémarrages {cite "erlangSupervisorBehaviour"}[].
Relancer un processus laisse ouverte la reconstruction de son état logique.
Le postulat P4 exige cette reconstruction à partir du journal, sous les hypothèses du profil.
Le choix des notifications, de la stratégie et du seuil de reprise reste à relier au modèle de panne de K7PL.

Le profil à deux clauses exclut les liens, moniteurs, arbres, stratégies et seuils de supervision.
La réception sélective sert de comparaison. Le profil de reprise suppose une panne locale entre deux retraits.
Le lot initial et la suite ordonnée des identités retirées survivent. Les envois externes restent hors du rejeu.
À chaque coupure, la dernière écriture du préfixe donne la mémoire, ou $`z` en son absence.
Retirer du lot les identités du préfixe restitue la boîte. Chaque lecture dépend des écritures qui la précèdent.
La persistance du récepteur en calcul π ne fournit pas ce journal.
Garantir le journal complet et la reprise à chaque préfixe demande encore de traiter la panne pendant une émission.

Pony emploie des capacités de référence pour restreindre les accès concurrents
{cite "clebschDenyCapabilities2015"}[].
Son collecteur Orca associe le transfert sans copie au suivi des références entre acteurs
{cite "clebschOrca2017"}[].
K7PL vise le transfert sans copie et la sûreté sans ramasse-miettes ni comptage de références.
La récupération d'une arène exige notamment de justifier le sort des références en transit.
Contrôler les alias à la manière de Pony ne garantit pas le remplissage d'une destination.
Un message en transit peut encore porter l'obligation de remplir un trou avant publication.

Une arène délimite des allocations. L'autorité ambiante concerne les droits disponibles sans transfert explicite.
Les _ambients_ mobiles de Cardelli et Gordon {cite "cardelliMobileAmbients2000"}[] délimitent des processus.
Les capacités `in` et `out` règlent le franchissement d'une frontière, `open` sa dissolution.
Chez Levi et Sangiorgi {cite "leviControllingInterference2000"}[], l'entrée engage aussi la frontière d'accueil.
Dans ce calcul, à la demande d'entrée répond une _co-capacité_ offerte par le lieu visé.
Le profil de transfert de K7PL change le titulaire du droit sans tester le consentement du destinataire.
La sorte d'un canal contraint son usage. Elle ne tient pas lieu d'accord à chaque franchissement.
Exiger cet accord permettrait un refus et demanderait une condition de progrès en l'absence de réponse.

Une trace d'actions peut oublier le lieu.
Les configurations inertes `n[m[0]]` et `m[0] | n[0]` ont la même trace vide en isolation.
La formule spatiale `n[m[0]]` distingue la première par l'imbrication des deux lieux
{cite "cardelliAnytimeAnywhere2000"}[].
L'étude d'une logique spatiale pour l'isolation garde ouvertes la composition et la décidabilité.

Ce modèle d'acteur ne donne aucune règle pour déplacer ou ouvrir une frontière contenant des processus.
Le transfert d'une référence d'arène ne décrit aucune de ces deux opérations.

Le chapitre 2 (§{num "sec:c2-algebres-coalgebres-et-points"}[]) décrit le comportement par une coalgèbre.
L'espace d'état de l'acteur fournit le porteur de cette coalgèbre.
La sémantique visée relie chaque état à son comportement dans la coalgèbre terminale.
L'implantation demande un lieu où loger cet état et des opérations qui le maintiennent cohérent.

Ce lieu est privé, et il vaut la peine de dire ce que cette privauté rapporte. K7PL ne se passe pas d'état global par
hygiène : dans une sémantique par objets, l'état n'est pas caché par convention, il est partie de la structure interne
d'un objet et *ne joue aucun rôle dans son comportement observable* : ce qui rend la localité et la mono-filature d'un
acteur modélisables au lieu d'être postulées {cite "REDDY-GLOBAL"}[]. C'est la même discipline que le chapitre 3
applique aux valeurs, transposée aux processus : ce qui n'est pas observable n'a pas à être décrit.

Deux acquis suivent de cette configuration, et sont revendiqués ici plutôt que redécouverts. Le premier tient à la
conjonction d'un fil à état privé et d'une composante de niveau dans le grade. Le _canal de terminaison_ (la fuite
d'information par le fait qu'un calcul termine ou non) a une bande passante limitée en séquentiel et devient bien plus
dangereux en concurrent, ce qui autorise déjà une garantie par couche plutôt que globale. Le remède publié consiste à
placer les actions potentiellement non terminantes, ou celles dont le temps dépend de valeurs sensibles, dans des fils
séparés portant chacun une _étiquette courante_ qui suit la sensibilité observée et restreint où le fil peut écrire
{cite "stefanAddressingCovertTermination2012"}[]. Or un acteur _est_ un fil à état privé, et la composante de niveau du
grade _est_ cette étiquette. Le dispositif se lit presque terme à terme dans ce document sans y avoir été imposé.

Une réserve doit accompagner cet acquis, car elle porte sur un canal _voisin et distinct_. Le canal de terminaison n'est
pas le canal de _temporisation_, et le remède ci-dessus ne ferme que le premier. Pour le second, la propriété visée est
la non-interférence probabiliste, qu'un système de types suffit à garantir, mais les systèmes qui l'obtiennent le font
au prix de restrictions _sévères_, imposées précisément pour empêcher les fuites par le temps
{cite "smithNewTypeSystem2001"}[]. La non-interférence temporelle ne s'ajoute donc pas à un système de types : elle en
restreint l'expressivité, et de combien est une question de conception que ce document n'a pas tranchée. S'y ajoute un
trou documenté dans lequel ce langage se place exactement : les descriptions matérielles à contrôle de flot savent
éliminer les canaux de temporisation, les langages logiciels savent garantir la non-interférence. Mais les deux se
construisent indépendamment et il n'existe aucune abstraction pour _composer_ leurs garanties
{cite "zagieboyloUsingInformationFlow2019"}[]. Un unikernel est la jonction des deux.

Le second concerne le lien entre le comportement de l'acteur et le protocole de chaque canal.
Dans les coalgèbres de session, les états décrivent les protocoles.
Keizer et ses coauteurs définissent leur dualité par le plus grand point fixe d'un opérateur sur les relations
{cite "keizerSessionCoalgebrasCoalgebraic2021"}[].
Un état d'acteur peut porter plusieurs sessions. Sa projection sur chaque extrémité doit suivre le protocole
résiduel malgré les messages en attente. L'accord avec la traduction du chapitre 3 reste à établir.

Un mot de vocabulaire s'impose avant d'y venir, car ce chapitre nomme une chose et en emploie deux. Une _arène_ est une
*disposition* : un bloc contigu, des composants rangés par famille, des références qui sont des décalages. Une _région_
est une *discipline de portée* : le moment où une allocation cesse d'être atteignable. Ce document a besoin des deux et
n'a nommé que la première, de sorte que la seconde s'y devine sans jamais s'y écrire. La nommer ne coûte pas l'appareil
qu'on redoute : la complication habituelle des systèmes à régions est en principe inutile, le polymorphisme paramétrique
ordinaire y suffisant, par une traduction qui préserve les types et le sens {cite "fluetMonadicRegions2006"}[]. Le noyau
portant déjà de la quantification, la portée d'arène est une application du polymorphisme existant et non un dispositif
de plus.

Cet espace d'état suit une architecture à composants (ECS) : les composants d'une même famille sont rangés contigument,
en tableau de structures inversé (SoA), dans une arène PIA : un bloc où toute référence n'est qu'un offset relatif,
jamais un pointeur absolu. Cela rend la mobilité de l'arène entière $`O(1)` par `mremap` ou RDMA, sans qu'aucune
référence n'ait à être réécrite. Un offset n'y est cependant pas un entier ordinaire : il est statiquement teinté par la
capabilité de la région dont il provient. Le système de types (chapitre 3, §{num "sec:c3-le-systeme-gradue"}[]) interdit
dès lors à un offset issu d'une `ReadCap` sur une région d'indexer une autre région. La confusion entre deux objets
d'une même arène SoA est ainsi rendue non typable, plutôt que détectée à l'exécution.

`EntityRef` désigne une entité et sa durée de vie, sans conférer à lui seul un droit d'accès. L'encodage par index et
génération (par exemple 32 bits pour chaque champ dans une référence de 64 bits) est une possibilité de réalisation, non
une garantie de sûreté en soi. Toute opération qui utilise une référence doit préserver l'identité et la durée de vie de
l'entité visée : une référence invalide ou périmée ne doit autoriser aucun accès ni effet sur une autre entité. Cette
propriété doit rester vraie après destruction, réutilisation d'un emplacement, restauration d'état et épuisement ou
réinitialisation des générations. L'implémentation peut employer une validation ou un autre mécanisme, mais sa
conformité à cette propriété doit être établie ; la seule présence d'un champ de génération ne suffit pas à la
démontrer.

C'est ici que les grades fractionnaires du chapitre 3 (§{num "sec:c3-le-systeme-gradue"}[]) trouvent leur réalisation
physique normative. Une arène est partitionnée statiquement en segments d'index contigus, un par fibrille concurrente :
la fibrille $`A` reçoit $`\mathsf{WriteCap}(\mathsf{Arena}\;T, \mathsf{Range}(0,k))`, la fibrille $`B` reçoit
$`\mathsf{WriteCap}(\mathsf{Arena}\;T, \mathsf{Range}(k+1,2k))`, et leurs zones d'écriture doivent rester disjointes.
Les segments doivent être alignés sur 64 octets et placés sur le nœud NUMA local des cœurs assignés afin de limiter le
_false sharing_.

La preuve de grade établit la disjonction dans le modèle de types ; elle ne prouve pas, à elle seule, la correspondance
entre ces segments et des zones physiques disjointes. La réalisation doit établir cette correspondance ainsi que le
respect des contraintes d'alignement et de placement. Le parallélisme sans mutex est donc une exigence architecturale
dont la conformité concrète reste à justifier par le raffinement du modèle mémoire.
::::figure (label := "fig:arene-partition") (src := "soa-partitionning") (alt := "Une arène SoA représentée comme un bloc contigu, partagé en deux segments : segment 0 à k avec WriteCap de la fibrille A ; segment k+1 à 2k avec WriteCap de la fibrille B.") (width := "90")
:::caption
Partitionnement statique d'une arène SoA entre deux fibrilles concurrentes
:::

:::desc
La figure montre les capacités d'écriture disjointes attribuées aux deux fibrilles. Elle ne représente pas les droits de
lecture d'une discipline SWMR complète.
:::
::::

Le passage d'un état de la coalgèbre au suivant traverse enfin une promotion à deux vitesses. Un `HandlerResult` est
produit par un gestionnaire de couche 2 dont le corps calcule en couche 3, sur des tableaux dont la disposition est
celle d'Arrow. Il est validé, puis transféré vers l'arène canonique de couche 1. La conformité de ce transfert au
domaine sans copie de la proposition {num "thm:isomorphisme_memoire"}[] dépend des contrats de disposition,
d'alignement, de schéma et de propriété ; elle reste à vérifier pour le profil cible.

L'arène calcule un condensat cryptographique (BLAKE3), déterministe et conçu pour résister aux collisions. La
comparaison de deux condensats déjà calculés est en $`O(1)` ; le calcul du condensat d'une structure de taille $`n` est
en $`O(n)`, payé à la construction. La résistance aux collisions est une hypothèse cryptographique, non une propriété
d'injectivité : deux structures distinctes peuvent avoir le même condensat. Le condensat sert donc de filtre ; une
déduplication exacte doit confirmer l'égalité structurelle lorsque les condensats correspondent.

La transition $`\text{out} : \nu G \to G(\nu G)` du chapitre 2 est réalisée ici par le commit et le calcul du condensat.
K7PL vise la libération des objets canoniques orphelins lors de la rotation du journal.
Pour établir qu'un objet est orphelin, la preuve doit exclure tout accès encore autorisé, y compris après reprise.
La fin des lectures de l'acteur local laisse ouverte la question des messages en transit.
Pour les structures continues de grande taille, une projection optionnelle sur le réseau de Leech accélère l'indexation
vectorielle approchée, mais ne remplace pas une comparaison structurelle exacte.

::::proposition (label := "thm:isomorphisme_memoire") (level := "representation") (role := "proposition") (state := "under-review") (evidence := "proofsketch") (scope := "interoperability")
:::title
correspondances de disposition, transfert zéro-copie
:::

:::statement +titled
Domaine exact du transfert sans copie

Soit $`T` un type scalaire primitif de largeur fixe, et $`\Pi = \langle v_{\mathrm{Arrow}}, v_{\mathrm{Capnp}},
v_{\mathrm{MLIR}} \rangle` les versions des trois spécifications, avec un ordre des octets déclaré (_little-endian_ ni
pour l'un ni pour l'autre invariant portable sans déclaration). Alors les trois dispositions suivantes coïncident bit à
bit, la coïncidence étant vérifiée à la compilation par comparaison de trois entiers (largeur de créneau, alignement,
ordre des champs) pour la version de schéma de l'artefact : le tampon de valeurs d'un $`\mathsf{Vec}\;n\;T` de couche 3
; le tampon de valeurs d'un tableau Arrow de type $`T` et de longueur $`n`, son _bitmap de validité_ étant omis ; et la
charge utile d'une liste primitive Cap'n Proto de $`n` éléments de $`T`. Le transfert d'un pointeur y dispense de toute
copie, à une condition et non par conséquence : le tampon doit déjà être un segment de message aligné, ce que l'arène
produit, et l'écriture d'un mot de pointeur de liste reste requise côté Cap'n Proto.

Hors de ce domaine, la coïncidence cesse, et pour une raison unique : dès que l'élément n'est plus un scalaire mais une
structure, Arrow décompose la donnée en un tampon par champ tandis que Cap'n Proto impose une liste composite où les
champs d'un même élément sont adjacents. Les deux dispositions sont alors transposées l'une de l'autre.
:::

:::proofsketch
Un tableau primitif Arrow est un unique tampon contigu dont la taille vaut au moins la largeur de créneau multipliée par
la longueur, et son bitmap de validité peut être omis lorsque le compte de
nuls est nul : la couche 3 étant totale, un $`\mathsf{Vec}\;n\;T` n'a jamais de valeur absente. Une liste Cap'n
Proto d'éléments non composites est de son côté un tableau plat de valeurs. Les trois représentations sont donc le même
tableau contigu, et l'alignement sur 64 bits de l'abaissement MLIR satisfait le minimum de 8 octets qu'Arrow impose à la
sérialisation. Hors de ce domaine, Cap'n Proto exige qu'une liste de structures soit encodée en composite (disposition
orientée ligne) quand Arrow répartit les mêmes données en un tampon par champ ; aucun réencodage local ne les
réconcilie,
et le passage de l'une à l'autre est une transposition en $`O(n)`.
:::

:::note
_Obligation ouverte._ Restent à vérifier, contre les versions épinglées d'Arrow, de Cap'n Proto et de MLIR, les contrats
exacts d'alignement, de bitmap de validité, de propriété et d'écriture du pointeur de liste ; une garantie générique
d'alignement sur 64 bits ne remplace pas le contrat précis de chaque format.
:::
::::
Les deux spécifications sont normatives sur ce point, et c'est d'elles que l'énoncé tire sa forme. Arrow définit le
tampon primitif contigu et l'omission licite du bitmap de validité quand le compte de nuls est nul
{cite "SpecificationsApacheArrow"}[]. Cap'n Proto définit la liste plate de valeurs, l'encodage du pointeur distinguant
les largeurs d'un bit à huit octets, et impose la disposition composite dès que l'élément est une structure : un mot
d'étiquette suivi des structures contiguës, chacune portant sa section de données puis sa section de pointeurs
{cite "CAPNPROTO-SPEC"}[].

La vérification se fait donc à la compilation, et son comment suit. La coïncidence bit à bit n'est pas une propriété à
prouver au cas par cas. C'est une égalité entre trois formules de disposition, et trois nombres la déterminent pour un
type donné (la largeur de créneau, l'alignement exigé, l'ordre des champs). Les deux spécifications les publient : Arrow
recommande un alignement sur huit ou soixante-quatre octets et l'impose lorsque la donnée est sérialisée pour une
communication entre processus. Cap'n Proto aligne tout objet sur des mots de huit octets et chaque primitif sur un
multiple de sa propre taille. La comparaison est décidable.

Ce que les spécifications ne donnent pas ne doit pas leur être prêté. Aucune des deux ne publie de mesure de
transposition. La borne linéaire annoncée ici tient à la forme de l'opération (lire $`n` créneaux, en écrire $`n`) et
non à un résultat expérimental.[^fn1]

[^fn1]: Ce qu'elles donnent à la place est un motif de conception chiffré. Cap'n Proto refuse d'encoder une liste de
structures comme une liste de pointeurs, parce que cela coûterait un pointeur de plus par élément et serait moins
favorable au cache. C'est une justification de disposition, non une mesure.

S'il tient, trois conséquences suivent. La couche 3 échange ses tableaux de scalaires sans copie, ce qui est son usage
principal. La couche 2 échange ses messages sans copie tant qu'ils sont bornés (P3 interdisant le franchissement de
segment, aucun _far pointer_ n'est engendré) et tant que leurs listes sont primitives. Et le franchissement de la
frontière entre couches coûte une transposition dès qu'une liste de structures est en jeu, coût qui tombe exactement là
où le délimiteur change (chapitre 5, §{num "sec:c5-s-expressions-universelles"}[]) : une frontière, une marque, un prix.
S'il tombe (si les dispositions cessaient de coïncider sur les scalaires), le zéro-copie disparaîtrait du langage, et
avec lui l'argument selon lequel l'arène et le réseau partagent un seul format. Le zéro-copie de K7PL n'est de toute
façon pas une propriété globale : il vaut sur les scalaires, et se paie sur les structures.
