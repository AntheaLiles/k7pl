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

#doc (Manual) "Échelle du système" =>
%%%
file := "c4-echelle-du-systeme"
tag := "c4-echelle-du-systeme"
%%%

{label "sec:c4-echelle-du-systeme"}

À l'échelle du système, la coalgèbre qui produit l'état suivant n'est plus celle d'un acteur isolé, mais celle de
l'orchestrateur tout entier, dont l'état est composé des états de tous les acteurs qu'il supervise. Le foncteur qui
l'engendre est exhibé au §{num "sec:c4-le-calcul-de-processus"}[] : sous la lecture de la couche 2 comme calcul de
processus, un système est un terme (composition parallèle d'acteurs sous restriction des canaux privés), et le foncteur
cherché est le produit des foncteurs de comportement individuels, restreint aux transitions que la topologie de coupures
autorise. Cette section suit quatre questions que doit résoudre une telle coalgèbre à grande échelle. Comment ses
composants naissent et persistent. Comment la forme de leur assemblage reste vérifiable plutôt qu'arbitraire. Comment
ils communiquent entre eux et vers l'extérieur. Et, en clôture, ce que cette machinerie offre sans rien y ajouter à un
domaine qui semblait lui être étranger.

Cette section décrit le modèle abstrait du système et les obligations qui en découlent. Les détails de runtime, de
synchronisation, de persistance et de placement mémoire sont des choix de réalisation sauf lorsqu'une exigence est
explicitement posée ; ils ne fixent pas, à eux seuls, une architecture. Cette réserve ne retire ni les contraintes de
représentation explicitement normatives (notamment ECS/SoA/PIA, l'alignement et le placement NUMA définis dans
§{num "sec:c4-echelle-de-l-acteur"}[] ) ni les invariants des couches. La couche 3 reste cartésienne et pure
($`\mathcal{E}=\emptyset`), ses calculs valides terminent selon les schémas récursifs admis et leur coût de pile est
statiquement gradué. La couche 2 exige la productivité de chaque observation sous sa garde typée, sans exiger la
terminaison du flux entier. Le statut « under-review » des preuves concerne leur formalisation ; il n'autorise ni un
terme valide de couche 3 à diverger ni un flux valide de couche 2 à omettre l'observation requise.

Le modèle abstrait doit distinguer les états des acteurs, leurs transitions et les interactions avec l'environnement. À
la frontière d'une interface étrangère, le contrat doit spécifier les valeurs et effets exposés ainsi que les conditions
de retour et d'échec. La déclaration de cette interface porte un attribut explicite `unsafe` : il signale les
obligations propres à cette frontière et n'autorise ni un mode d'exécution non sûr général ni l'affaiblissement des
invariants du code K7PL. L'attribut est porté par la liste d'attributs de la déclaration dans la notation à expressions
symboliques. L'élaboration doit le préserver jusqu'à la vérification de l'interface et rejeter une déclaration étrangère
qui ne le porte pas. Cet attribut ne confère aucun droit sur l'état interne protégé. La préservation de ces invariants
doit être établie pour toutes les transitions autorisées par le contrat, y compris les transitions d'échec ; elle ne
suppose pas que le service étranger respecte fonctionnellement son contrat.

Par défaut, l'état interne protégé comprend tout état dont K7PL assure la représentation, les transitions, l'autorité,
l'intégrité ou la durée de vie. Cela inclut notamment l'état des acteurs ; les régions mémoire, les capacités,
l'identité et la durée de vie des objets ; les messages, les boîtes aux lettres et les états de protocole ; l'état de
l'orchestrateur et de l'ordonnanceur ; les instantanés et les journaux ; ainsi que les budgets et le contexte temporel
gérés par K7PL. Cette énumération illustre la règle générale et ne limite pas sa portée aux catégories citées. Le
contrat peut exposer des valeurs, observations ou opérations déterminées ; cette exposition n'accorde aucun droit
supplémentaire au-delà de ce qu'il autorise explicitement. Les chemins d'échec, d'annulation, de reprise et de
restauration sont soumis à la même exigence de préservation.

Ces exigences ne sélectionnent aucun mécanisme de séparation concret. Le modèle abstrait ne démontre pas à lui seul
qu'une implémentation native empêche un code étranger d'accéder à des adresses internes : cette correspondance et les
restrictions effectives imposées à l'exécution restent des obligations de conformité propres à l'implémentation et au
profil visé.

Un acteur virtuel est une adresse logique dans le modèle abstrait. Le cycle de vie distingue les états actif et inactif
et exige la préservation de l'état observable lors des transitions. Une réalisation peut sérialiser l'état inactif dans
un instantané journalisé, restituer sa mémoire puis rejouer les messages consignés lors de la réactivation.
L'instantané, le journal, la restitution physique et l'atomicité de l'activation sont des choix de réalisation ; les
coûts et les limites de capacité dépendent du profil retenu.

Les formes de premier niveau d'un texte s'y rattachent. Une forme `( )` qu'aucune autre n'encapsule est un processus :
un acteur virtuel, activé par son premier message. Une forme `{ }` de premier niveau déclare, et une forme `[ ]` de
premier niveau est une valeur. Seules les sources d'événements (une entrée du monde extérieur, un `defer`) démarrent
aussitôt, dans l'ordre des dépendances que calcule la Phase 2 (§{num "sec:c6-le-processus-de-compilation"}[]) : les
sources de même rang, c'est-à-dire de même profondeur dans cet ordre, démarrent en parallèle, et les rangs se suivent,
comme les strates du théorème {num "thm:terminaison_strates"}[]. Ce qui démarre un programme est donc l'ensemble de ses
sources d'événements, et non un point d'entrée unique.

::::figure (label := "fig:acteur-cycle-de-vie") (src := "virtual-actor-lca") (alt := "Cycle à deux états. Un point initial mène à Désactivé. De Désactivé vers Actif, l'activation charge l'instantané et rejoue le journal. Sur Actif, une boucle figure le traitement de message. D'Actif vers Désactivé, l'inactivité gèle l'état, le persiste et libère la mémoire.") (width := "90")
:::caption
Exemple de cycle de vie par instantané et rejeu
:::

:::desc
Ce schéma illustre une réalisation possible par instantané et rejeu ; il ne fixe pas la représentation exigée par le
modèle abstrait.
:::
::::

Pour une réalisation fondée sur des instantanés, le coût du gel dépend du format de l'état et du journal. La possibilité
d'un transfert sans copie dépend de la correspondance entre la représentation et le journal ; elle n'est pas garantie
pour toutes les représentations. Un format compatible avec la disposition en colonnes peut permettre un transfert de
segment ; une liste de structures peut nécessiter une transposition en $`O(n)`. Ces coûts décrivent des représentations
déterminées, non une propriété générale du cycle de vie.

Une réalisation peut employer le modèle LMAX Disruptor : un compteur 64 bits incrémenté par le producteur et sondé par
le consommateur, avec publication en _release_ et consommation en _acquire_. Ce schéma est un exemple d'implémentation,
non une exigence du modèle abstrait. L'absence d'appel système, d'endormissement ou de sémaphore et les coûts annoncés
doivent être vérifiés pour la réalisation retenue.

La note d'ingénierie citée documente une réalisation de file et ses mesures, mais ne constitue pas une preuve de
correction. Les travaux sur les files bornées concurrentes sous modèle mémoire faible présentent des preuves mécaniques
en logique de séparation, où l'ordre entre accès est exprimé par un transfert de vue
{cite "mevelFormalVerificationConcurrent2021"}[]. Ces preuves portent sur le modèle et l'implémentation qu'elles
étudient ; elles ne valident pas automatiquement une réalisation K7PL.

Pour une file concurrente fondée sur un modèle mémoire faible, le progrès du consommateur peut dépendre d'une hypothèse
d'équité mémoire : le système mémoire propage équitablement les écritures publiées {cite "lahavMakingWeakMemory2021"}[].
Cette hypothèse ne découle pas de la seule présence de barrières. Les résultats cités portent sur des modèles déterminés
; ils n'établissent pas la correction d'une réalisation K7PL qui n'a pas été spécifiée. Le choix des barrières et la
preuve de progrès restent des obligations de raffinement.

Dans un profil qui retient la persistance avec rejeu, les sources non déterministes (horloge, générateur aléatoire et
autres entrées de l'environnement) doivent être consignées dans le journal puis remplacées par les valeurs enregistrées
lors du rejeu. Le résultat observationnel attendu dépend de la complétude du journal et de la fidélité du runtime ; il
ne découle pas de la seule persistance. L'identité bit à bit est une propriété distincte, conditionnée par le profil de
représentation $`\Pi` et les hypothèses $`E_{\text{repro}}` ; elle n'est pas intrinsèque à la persistance ni au langage.

::::theorem (label := "thm:determinisme_rejeu") (level := "langage") (role := "theorem") (state := "under-review") (evidence := "proofsketch") (scope := "runtime")
:::title
déterminisme logique du rejeu
:::

:::statement +titled
Reproduction de l'état final à l'observation près

Soit $`J` un journal _complet_ : une fonction d'observation lui associe à chaque événement extérieur observable de
l'historique $`H` une entrée, de sorte que tout le non-déterminisme y est consigné : c'est un paramètre de l'hypothèse
de rejeu, et non une conséquence de la pureté. Pour tout acteur $`A` d'historique d'exécution $`H`, rejouer les messages
journalisés $`J(H)` à travers les gestionnaires purs de $`A` produit un état final observationnellement égal à
l'original : $`\text{Rejeu}(J(H), S_0) \approx_{\text{obs}} S_{\text{final}}`.
:::

:::proofsketch
Les gestionnaires de couche 2 sont des fonctions pures $`(\text{Message} \times \text{État}) \to \text{HandlerResult}`
(chapitre 3, §{num "sec:c3-purete-des-gestionnaires"}[]). Les opérations non déterministes sont injectées comme
capacités et journalisées comme entrées factuelles $`C` ; au rejeu, le runtime substitue les appels de capacité par les
valeurs journalisées. L'application $`(\text{Message} \times C \times \text{État}) \to \text{État}` étant pure et
référentiellement transparente, le pli sur $`J(H)` est déterministe et égale l'exécution originale terme à terme.
L'argument porte sur la fonction, donc sur la valeur dénotée ; il ne porte pas sur sa représentation.
:::

:::note
_Obligation ouverte._ La complétude du journal est une prémisse explicite de l'énoncé. Restent à définir le schéma du
journal, la relation $`\approx_{\text{obs}}` et les composantes d'état comparées, puis à montrer que le rejeu substitue
exactement les résultats de capacité consignés.
:::
::::
::::corollary (label := "thm:rejeu_binaire") (level := "representation") (role := "corollary") (state := "under-review") (evidence := "proofsketch") (scope := "runtime")
:::title
identité binaire du rejeu, sous environnement reproductible
:::

:::statement +titled
Le pas que la pureté ne franchit pas

Sous l'hypothèse $`E_{\text{repro}}` (ordonnancement, mode d'arrondi flottant, version de la chaîne de compilation et
architecture, comportement des NaN compris, identiques entre l'exécution et le rejeu) et sous l'hypothèse
$`H_{\text{repr}}` d'invariance de la représentation (deux états atteignables observationnellement égaux ont la même
représentation sous le profil $`\Pi` : $`x \approx_{\text{obs}} y \Rightarrow \operatorname{repr}_{\Pi}(x) =
\operatorname{repr}_{\Pi}(y)` ), l'égalité du théorème précédent est une identité binaire : $`\text{Rejeu}(J(H), S_0)
=_{\text{bit}} S_{\text{final}}`.
:::

:::proofsketch
Si l'égalité observationnelle du théorème précédent est établie, $`E_{\text{repro}}` fixe la représentation d'une valeur
dénotée et l'ordre d'évaluation ; $`H_{\text{repr}}` transporte alors cette égalité en identité de représentation.

_Trois rejeux, une seule relation._ Ce document en distingue trois (le rejeu logique, l'identité binaire, et le rejeu
stratifié par niveau du §{num "sec:g-semantique"}[]) et ils ne sont pas trois notions mais _trois
instances de la même_ : l'égalité modulo une projection. Le premier projette sur l'observation, le
deuxième sur la représentation, le troisième sur un niveau. Les trois sont donc des instances du schéma de restriction
(chapitre 2, §{num "sec:c2-six-schemas-de-metatheorie"}[], théorème {num "thm:schema_restriction"}[]), et ce qui les
sépare est leur critère, non leur forme. Une hypothèse supplémentaire est en outre requise ici et le dire évite de la
découvrir : l'identité binaire demande que la représentation soit _invariante_ par l'équivalence observationnelle, ce
qu'est $`H_{\text{repr}}`, faute de quoi deux états observationnellement égaux pourraient avoir deux images distinctes ;
l'injectivité de la représentation ne le donne pas. Aucune des trois composantes de $`E_{\text{repro}}` n'est fixée par
ce document, et le journal n'en consigne aucune : l'hypothèse est portée par l'environnement d'exécution, non par le
langage.
:::

:::note
_Obligation ouverte._ Restent à définir l'application de représentation $`\operatorname{repr}_{\Pi}` et une
sérialisation déterministe, à fixer le profil $`E_{\text{repro}}`, et à établir $`H_{\text{repr}}` pour le profil visé :
c'est l'invariance de la représentation, et non son injectivité, qui fait passer de l'égalité observationnelle à
l'identité binaire. Hypothèses d'environnement et conclusion binaire sont à suivre séparément.
:::
::::
Ces hypothèses éparses se rassemblent en un seul objet, le _profil de représentation_
$`\Pi = \langle v_{\mathrm{Arrow}}, v_{\mathrm{Capnp}}, v_{\mathrm{MLIR}}, \mathrm{arch}, \mathrm{mem}, \mathrm{round}, v_{\mathrm{schéma}}
\rangle` : versions des trois spécifications de disposition, architecture et comportement NaN, modèle mémoire, mode
d'arrondi, version de schéma. $`E_{\text{repro}}`, la portée « une machine » du modèle mémoire et la convention
d'élision de champ en sont trois projections. Les énoncés de disposition ({num "thm:isomorphisme_memoire"}[]) et de
rejeu binaire ({num "thm:rejeu_binaire"}[]) expriment des obligations de conformité du compilateur à un profil donné,
non des résultats du calcul des types. La phase 7 a pour rôle de contrôler cette conformité ; ce contrôle ne remplace
pas la formalisation des hypothèses et des preuves encore ouvertes associées à ces énoncés.

Le journal consigne l'entrelacement des messages parce qu'une boîte qui fusionne plusieurs émetteurs n'est pas
déterministe. Un sous-réseau dont chaque canal n'a qu'un écrivain et qu'un lecteur, lu par des réceptions bloquantes,
échappe à cette raison, et ce document poursuit la proposition suivante sans la tenir pour acquise.

::::conjecture (label := "thm:sous_reseaux_kahn") (level := "langage") (role := "conjecture") (state := "proposed") (evidence := "proofsketch") (scope := "concurrency")
:::title
sous-réseaux de Kahn, sans journal d'entrelacement
:::

:::statement +titled
Ce que la restriction rend déterministe

Soit $`N` un sous-réseau d'acteurs que la Phase 2 reconnaît dans le graphe de câblage : chacun de ses canaux a un seul
écrivain et un seul lecteur, et chaque acteur de $`N` n'y lit que par des réceptions bloquantes sur un canal à la fois,
sans tester la présence d'un message ni choisir entre plusieurs canaux. Alors deux exécutions de $`N` sur les mêmes
entrées produisent la même suite de messages sur chacun de ses canaux, et le rejeu de $`N` reproduit son état final à
l'observation près sans que l'entrelacement de ses messages soit journalisé.
:::

:::proofsketch
Non conduite. Dans le modèle des réseaux de processus de Kahn et MacQueen, les lectures bloquantes garantissent que tout
réseau définit un calcul déterministe {cite "leeProblemThreads2006"}[]. Il reste à montrer que les acteurs de $`N` s'y
ramènent : un canal d'un seul écrivain est un anneau de la boîte décrite plus bas, et une réception bloquante sur un
seul anneau n'a aucun choix à consigner.
:::

:::note
_Obligation ouverte._ L'état de conjecture est maintenu. Restent à définir la reconnaissance de $`N` par la Phase 2, à
montrer que l'exécutif préserve la restriction (un écrivain, un lecteur, des réceptions bloquantes) pendant toute
l'exécution, et à relier l'énoncé au théorème {num "thm:determinisme_rejeu"}[], dont il allégerait, pour $`N`, la
prémisse de complétude du journal.
:::
::::

Une réalisation peut surveiller la continuité des acteurs par battements de cœur et politiques de redémarrage. Ces
mécanismes ne suffisent pas à garantir la reprise : l'énoncé « un acteur en panne finit par redevenir actif » dépend
notamment du comportement de l'ordonnanceur, de la disponibilité des ressources, du superviseur et de la conservation de
l'état. Les hypothèses de progrès requises doivent être explicitées dans le profil de déploiement.

Une structure CRDT définit une opération de fusion des états et peut permettre aux répliques de converger après une
partition si les mises à jour finissent par leur parvenir et si elles appliquent la même opération. Le type CRDT ne
garantit pas à lui seul la livraison des mises à jour ; les hypothèses de communication et de reprise restent à préciser
pour le profil concerné.

K7PL exige un graphe statique acyclique des dépendances entre gabarits d'acteurs.
Le type d'état est unique par gabarit pour identifier le nœud et rechercher son gestionnaire
(§{num "sec:c5-mise-en-pratique"}[]).
Toninho et Yoshida comparent les réseaux de leur interprétation classique de la logique linéaire
à ceux d'un calcul de sessions multipartites {cite "toninhoInterconnectabilitySessionBasedLogical2018"}[].
La restriction d'interconnexion dépend de la discipline de composition étudiée.

Le paramètre fantôme du type de l'acteur doit porter le certificat statique.
Pour l'appliquer à une instance dynamique, il reste à relier chaque attente aux arêtes de son gabarit.
Cette simulation conditionne la garantie visée sans nouveau contrôle de cycles à l'exécution.

La composition des processus par coupure suit la lecture intuitionniste retenue au chapitre 3.
Van den Heuvel et Pérez {cite "heuvelComparingSessionType2024"}[] comparent deux systèmes de types.
Dans leur système intuitionniste, le jugement offre exactement un canal à droite.
Il exclut la réception répliquée et l'envoi vide sur un canal reçu.
Le système classique étudié admet des processus supplémentaires qui emploient ces opérations.

K7PL vise une localité des noms partagés garantie par le typage.
L'argument doit porter sur les règles de réception et la création de services dans la traduction.
Sa portée reste ouverte tant que les variantes avec et sans délégation sont à l'étude.
Une preuve pour les seules charges de données laisserait à traiter le cas d'une extrémité en transit.

L'acyclicité impose une autre restriction. Son coût est triple.
Elle exclut les boucles de rétroaction, construction centrale du flot de données, que les flux
monoïdaux interprètent en formant une catégorie à rétroaction {cite "dilavoreMonoidalStreamsDataflow2022"}[]. Elle prive
le langage d'une _trace_, donc de la voie canonique vers une partie compacte close : la construction Int, qui plonge
toute catégorie tracée dans une catégorie tortile {cite "HASEGAWA-TRACED"}[]. Et elle exclut les topologies circulaires
elles-mêmes.

Une remarque s'impose avant d'aller plus loin, car elle écarte une objection que ce document s'était faite à lui-même.
On pourrait croire qu'une extension déductive (un moteur de règles relationnelles, dont les définitions se rappellent
mutuellement) exigerait des interconnexions circulaires et mettrait donc l'acyclicité en défaut. Il n'en est rien : la
récursion d'un tel moteur n'est pas un cycle de communication mais le plus petit point fixe d'une fonction monotone,
calculé par itération locale depuis le plus petit élément d'un semi-treillis (chapitre 2,
§{num "sec:c2-adjonctions-et-enrichissement"}[]). Un ensemble de règles se compile en un terme de point fixe porté par
un gabarit unique, dont les relations sont des arènes de couche 1 : la représentation restant paramétrique
{cite "sahebolamriBringYourOwn2023"}[]. Le moteur déductif reste une cible de la sédimentation.
Le cas III étudie la fermeture transitive en Datalog positif. Il laisse ouverte la forme de surface des règles.
Le graphe de
gabarits reste acyclique sans qu'aucune concession lui soit faite, et la clôture du chapitre 1 n'est pas mise à
l'épreuve : le point fixe se projette sur $`\Delta` et $`\mathcal{G}` comme n'importe quel pli.

La compilation d'un tel ensemble tient en trois temps, et rien n'y est propre au langage. Les prédicats extensionnels
(les faits donnés) deviennent des arènes de couche 1, une par prédicat, dans la disposition colonnaire du théorème
{num "thm:isomorphisme_memoire"}[]. Les règles deviennent une fonction $`f` d'un tuple de relations dans lui-même,
chaque règle contribuant l'union de ce qu'elle dérive. Cette fonction est monotone par construction, puisqu'ajouter des
faits ne peut qu'en faire dériver davantage, et son grade porte donc la marque du
§{num "sec:c2-adjonctions-et-enrichissement"}[] sans que le programmeur ait à l'écrire. Le programme entier est alors
$`\mathbf{fix}\,f`. Sa terminaison dépend des propriétés du domaine des relations et de la fonction $`f`. La garantie de
terminaison de couche 3 demeure un invariant du langage : les calculs admis doivent respecter le schéma récursif à
indice décroissant défini par C1/C2. Le constructeur supplémentaire de point fixe n'est admissible que si son typage
impose les hypothèses de son théorème ({num "thm:terminaison_lfp"}[]) : minimum, hauteur finie du domaine et monotonie
de $`f`. Cet énoncé reste en revue. Dans l'étude de cas III, le domaine est l'ensemble des parties du carré
d'un ensemble fini de sommets. La cardinalité des relations y borne le nombre de croissances strictes.
Ce raisonnement demande une nouvelle justification si les faits portent des annotations.

Pour une règle positive qui prolonge chaque chemin par une arête, l'évaluation semi-naïve
{cite "bancilhonRamakrishnan1986"}[] joint les découvertes du dernier tour à la relation des arêtes.
La différence est ici une différence ensembliste. Un ordre quelconque ne fournit pas une opération
de différence. L'appartenance est booléenne et se distingue du semi-anneau d'usage $`\mathcal{R}`.

Dans le cas III, le choix du domaine fini et des règles positives donne un critère d'admission vérifiable.
Une négation sur un résultat stabilisé demande en outre une dépendance stricte entre les strates.
Les prédicats numériques sur des entiers non bornés changent le problème.

Kaminski et ses coauteurs établissent l'indécidabilité de la déduction d'un fait pour un fragment positif
avec addition sur les entiers (théorème 2.2) {cite "kaminskiComplexityExpressivePower2022"}[].
Leur théorème 6.12 donne pour les programmes _limit-linear_ stables une complexité complète pour P
en fonction des données et complète pour EXP quand le programme varie aussi.
Ces hypothèses donnent une voie à étudier. Elles ne caractérisent pas tous les fragments décidables.
K7PL peut aussi comparer un domaine numérique fini, qui exige de préciser le traitement des dépassements.

Deux résultats éclairent le coût de la restriction aux graphes acycliques.
Horne établit l'absence de blocage pour les réseaux compatibles au sens multipartite et exempts de courses
{cite "horneSessionSubtypingMultiparty2020"}[] (théorème 12).
Il formule l'absence de courses comme un problème d'inférence de type.
Son analyse se passe de type global. Une entrée peut encore attendre indéfiniment pendant que le réseau progresse.

Dans BGV, les priorités ordonnent les communications pour prévenir les blocages liés aux emprunts (§3.3).
La décidabilité mécanisée en Agda porte sur le typage sans priorités (§4.4)
{cite "saffrichBorrowingSessionTypes2025"}[].
La preuve de correction de cet algorithme laisse ouverte la vérification des contraintes de priorité.

K7PL conserve l'exigence d'acyclicité du graphe des gabarits.
L'arbre des coupures de la traduction (§{num "sec:c4-le-calcul-de-processus"}[]) est acyclique par construction.
Pour exclure une attente circulaire à l'exécution, la simulation doit relier les attentes aux dépendances
statiques ({num "thm:deadlock_acyclique"}[]), y compris après une jonction ou une reprise.

Une extension aux topologies circulaires demanderait de préciser les réseaux admis et leur traduction.
La fidélité visée au chapitre 6 devrait couvrir ces réseaux.
Le chapitre 3 encode la séquence du protocole par $`\multimap`. Un ordre entre sessions demande un argument distinct.
La localité des réceptions et les restrictions de l'échange au chapitre 3 ont chacune leurs propres obligations.
Leur lien avec l'ordre des communications reste à établir pour les deux variantes de délégation.

_Du protocole global aux rôles._ Une chorégraphie décrit les échanges du point de vue de leurs participants.
Une orchestration confie à un coordinateur la conduite des interactions.
Le type global prescrit les échanges admis. L'état global décrit les processus, leurs boîtes et leurs données.
La récursion d'un protocole décrit sa suite. Le point fixe modal porte sur un ensemble d'états.

La projection d'un type global donne le type local d'un rôle.
La projection d'un programme chorégraphique produit le code des participants.
La projection observationnelle retient les événements visibles d'une exécution.
Ces opérations se distinguent aussi de l'extraction d'une composante d'un produit.
Chez Cruz-Filipe et Montesi {cite "cruzFilipeCore2018"}[], le théorème 3 relie les pas d'une chorégraphie projetable
à ceux du réseau produit. Projeter des types ne construit pas cette correspondance.

Prenons la définition 4.1 de Honda, Yoshida et Carbone {cite "hondaMultiparty2008"}[] sur un type global linéaire.
L'émetteur choisit ou envoie. Le destinataire offre les branches ou reçoit.
Pour un rôle extérieur au choix, les projections de toutes les branches doivent coïncider.
Cette condition permet de déterminer sa suite sans lui annoncer la branche choisie.
Le théorème 5.12 demande en outre un programme simple et bien lié pour le progrès.

_Exemple de comparaison._ Ajoutons un journal au protocole {num "lst:protocole-oauth"}[] du chapitre 3.
Le client transmet les justificatifs au serveur. Le serveur annonce au client le succès ou le refus.
En cas de succès, il lui envoie le jeton. Dans les deux branches, il envoie ensuite un avis au journal.
Chaque transmission utilise un canal distinct, avec le même canal d'avis dans les deux branches.

Le client retrouve son envoi puis son offre, avec une réception du jeton limitée au succès.
Le serveur reçoit puis choisit, envoie éventuellement le jeton et termine par l'avis.
Le journal reçoit un unique avis de même type dans les deux cas.
Supprimer l'avis de refus oppose une réception à une fin. La projection du journal devient indéfinie.
Ces projections ne certifient ni le graphe des gabarits ni la persistance du journal.
Même après l'envoi du jeton, l'avis peut être lu avant que le client reçoive le jeton.

_Reprise._ Après le dépôt de l'avis, remplaçons le journal par une instance dont la boîte est vide.
L'ancienne instance conserve le message. La nouvelle attend un avis que le serveur a déjà envoyé.
Achever la lecture avant le remplacement demande que l'ancienne instance puisse encore avancer.
Transférer le message et l'état de réception exige de conserver leur accord et d'écarter une seconde livraison.
Barwell et ses coauteurs {cite "barwellCrashStop2025"}[] traitent les arrêts définitifs avec des branches de panne.
Remplacer une instance en cours de session et rétablir son journal pose une obligation supplémentaire.

L'avis de cet exemple ne contient aucune extrémité.
Exclure la délégation demande de vérifier aussi les composantes d'une charge imbriquée.
Sous transfert contrôlé, le droit passe de l'émetteur au message puis au destinataire.
Restaurer séparément l'état antérieur de l'émetteur après acceptation réintroduirait un second droit.
La localité et le traitement de l'annulation restent à justifier dans chaque variante.

Deux propriétés de progrès expliquent pourquoi la vivacité intervient dans cette architecture. En couche 2, la
productivité coinductive exige qu'un acteur ou un flux bien typé produise chaque observation en temps fini, sans exiger
la terminaison du flux entier ({num "thm:progression_polarisee"}[] et {num "thm:productivite_couche_2"}[]). Cette
obligation est un invariant du contrat de couche ; les preuves correspondantes sont toutefois encore en revue en C2,
notamment la garde productive.

À l'échelle du système, la productivité locale ne garantit ni que l'ordonnanceur sélectionne un acteur, ni que les
messages deviennent observables. Le cas d'une file interrogée sous modèle mémoire faible donne une raison concrète
d'invoquer l'équité mémoire : sans propagation équitable des écritures, un consommateur peut continuer à sonder sans
observer la publication d'un producteur {cite "lahavMakingWeakMemory2021"}[]. L'absence de blocage est une autre
propriété, qui requiert la simulation du graphe d'attente ({num "thm:deadlock_acyclique"}[]) ; elle n'implique
ni le progrès global ni la terminaison équitable {cite "jacobsSelfDualDistillationSession2022"}[] {cite "PADOVANI"}[].
La dualité associe deux actions complémentaires du protocole. Elle ne les planifie pas.
Le progrès local ({num "thm:progres"}[]) concerne un calcul clos sous ses hypothèses de disponibilité.
Le progrès global exige un pas depuis tout état accessible non final du profil fermé.
Ici, l'absence de blocage mutuel vise les groupes en attente réciproque.
Une session dont la requête reste sans réponse peut subir une famine pendant que le groupe avance.
Inversement, servir chaque requête d'un flux infini laisse le service actif.
La terminaison équitable exige que toute exécution maximale admise par l'hypothèse d'équité se termine.
Sa portée demande de préciser la fin attendue et les chemins exclus, puis de justifier ces exclusions.
Elle ne constitue pas le contrat de productivité d'un acteur persistant.

Le modèle abstrait ne fixe pas le mécanisme d'isolation entre acteurs. Les garanties de typage peuvent établir des
propriétés logiques d'accès dans le modèle ; elles ne démontrent pas, à elles seules, l'absence de canaux cachés ni
l'inaccessibilité physique de la mémoire. Un espace d'adressage partagé, une isolation assurée par le compilateur ou un
modèle de composants comme WebAssembly constituent des options de réalisation aux hypothèses distinctes
{cite "groupWebAssemblySpecification,groupWebAssemblySpecAddendum,groupWebAssemblyCodeMetadata"}[]. Aucune n'est imposée
ici. Toute réalisation doit établir sa correspondance avec les invariants du modèle et les hypothèses d'exécution
qu'elle retient.

::::lemma (label := "thm:liberte_initialisation") (level := "langage") (role := "lemma") (state := "under-review") (evidence := "proofsketch") (scope := "runtime")
:::title
ordre d'initialisation par DAG topologique
:::

:::statement +titled
Ordre compatible avec les dépendances

Si le graphe de dépendances $`G` des acteurs et canaux est acyclique (vérifié en Phase 1.5 (chapitre 6,
§{num "sec:c6-le-processus-de-compilation"}[])), il existe un tri topologique $`T` dans lequel chaque dépendance précède
le nœud qui en dépend. Cet ordre exclut une dépendance circulaire ; il ne garantit pas, à lui seul, que chaque
initialiseur termine ni que l'ordonnanceur fait progresser toutes les initialisations.
:::

:::proofsketch
La Phase 1.5 calcule le tri topologique et échoue la compilation si un cycle est détecté (`ERR-ARC-001`). Pour un graphe
acyclique, l'existence de cet ordre découle du théorème {num "thm:tri_topologique"}[] (chapitre 2,
§{num "sec:c2-six-schemas-de-metatheorie"}[]). L'argument établit l'ordre des dépendances, non la terminaison des
opérations d'initialisation ni le progrès du runtime.
:::

:::note
_Obligation ouverte._ Classer chaque initialiseur par couche. Pour un calcul bien typé de couche 3 restreint à un schéma
inductif admis, la terminaison relève de l'invariant normatif de couche 3 ({num "thm:terminaison_couche_3"}[]) ; sa
preuve générique reste en revue, sans autoriser la divergence d'un terme valide. Si l'initialiseur dépend d'une
communication ou d'une opération à effet, le contrat de sa couche s'applique : la productivité de couche 2 impose chaque
observation en temps fini sous sa garde ({num "thm:productivite_couche_2"}[]), mais ne garantit ni la terminaison du
flux entier ni la sélection de l'acteur par l'ordonnanceur. Restent à établir les hypothèses de progrès de l'exécution
et la correspondance entre attentes dynamiques et arêtes de $`G`.
:::
::::
Les espaces de noms se lisent sur ce même graphe : un namespace en retient la restriction à une dimension choisie (la
pureté, l'effet, le couplage), ce qui remplace la hiérarchie de dossiers physiques par une lecture purement logique du
graphe de types. Le graphe lui-même se traite fonctionnellement : une représentation inductive où un graphe est une
fonction des sommets vers des ensembles pondérés (non nécessairement finis, et génériques sur une large classe de poids)
fait des algorithmes de graphes des transformations de graphes {cite "erwigInductiveGraphsFunctional2001"}[]. Les poids
génériques y sont des grades, ce qui rapproche cette représentation de ce document plus que ne le ferait une
bibliothèque de graphes ordinaire.

Ce rapport est fonctoriel, mais dans le sens inverse de celui qu'on lui prête d'ordinaire. Soit $`\mathcal{D}` la
catégorie librement engendrée par le graphe des dépendances (objets les modules, morphismes les chemins de dépendance)
et $`\mathcal{D}_{|k}` celle engendrée par le seul sous-graphe des arêtes de dimension $`k`. L'identité d'un module est
le chemin vide, présent dans les deux ; et la composition de deux chemins d'arêtes de dimension $`k` est un chemin
d'arêtes de dimension $`k`, puisque la concaténation ne quitte pas le sous-graphe. L'inclusion $`\mathcal{D}_{|k}
\hookrightarrow \mathcal{D}` est donc un foncteur, et il est fidèle : deux chemins distincts du sous-graphe le restent
dans le graphe entier. Un namespace _est_ une sous-catégorie large, et c'est son inclusion qui est fonctorielle.

L'opération inverse ne l'est pas, et c'est pourquoi le mot de projection induisait en erreur : envoyer $`\mathcal{D}`
vers $`\mathcal{D}_{|k}` demanderait de dire ce que devient une arête d'une autre dimension, et rien ne le prescrit. Le
namespace ne projette pas le graphe, il en isole une partie close par composition.

Deux métriques, calculées sur ce graphe, avertissent d'une architecture qui se dégrade sans pour autant l'interdire.
L'instabilité, rapport du _fan-out_ à la somme des _fan-in_ et _fan-out_, signale un module trop dépendant d'autrui. La
centralité, fraction des plus courts chemins traversant un module donné, signale un objet devenu un point de passage
obligé. Ces deux métriques sont des avertissements et non des garanties : rien n'établit qu'un score élevé corresponde à
un défaut, seulement qu'il y corrèle dans la pratique observée ailleurs. Seule l'acyclicité est ici une garantie, dont
le non-respect entraîne une erreur de compilation. La modestie ne vaut d'ailleurs pas de toute grandeur calculée : la
stabilité numérique, elle, est démontrable dans le cadre du langage et ne reste un avertissement que faute d'avoir été
instrumentée.

Deux précisions sur leur statut. Ces métriques sont des algorithmes de graphes, qui ne sont pas structurellement
récursifs {cite "kidneyFormalisingGraphAlgorithms2025"}[] : elles ne relèvent donc pas du catamorphisme de couche 3
(chapitre 2, §{num "sec:c2-algebres-coalgebres-et-points"}[]) et s'exécutent dans le compilateur, non dans le langage.
Et le traitement inductif du graphe de câblage (tri topologique sur une structure finie donnée en entier) est légitime
pour cette raison précise, qui ne vaut pas du graphe d'attente à l'exécution. Celui-ci se déplie et relève de la
coinduction, comme le chapitre 3 (§{num "sec:c3-les-contraintes-de-valeur"}[]) l'établit pour l'absence de blocage
mutuel en régime permanent.

Ce statut d'avertissement n'est pas une fatalité pour toutes les métriques du langage : la stabilité numérique, en
particulier, est à portée du système de types plutôt que de la seule heuristique. Des bornes saines sur l'erreur
inverse, inférées automatiquement et coïncidant avec les bornes théoriques du pire cas, s'obtiennent en combinant un
système de coeffets gradués avec la linéarité stricte {cite "kellisonBeanLanguageBackward2025"}[] : soit exactement
l'appareil dont la couche 1 dispose déjà, $`\mathcal{G}` pour la gradation et le fragment linéaire pour la stricte
consommation. L'extension n'est pas conduite dans ce document ; elle n'exigerait aucun mécanisme nouveau.

Les machines à états composables décrivent enfin cette même topologie de façon exécutable plutôt que descriptive. Chaque
gestionnaire d'acteur en est une, et les combinateurs séquentiel, parallèle, alternatif ou de rétroaction qui les
assemblent reconstituent le DAG des dépendances. La génération de diagrammes d'architecture n'est donc pas un outil
séparé du langage, mais une interprétation supplémentaire de cette même description.

Le modèle abstrait définit les canaux typés, les messages admissibles et les transitions de communication ; il ne fixe
ni la représentation du transport ni le coût de chaque opération. Un anneau SPSC borné et alloué avant exécution, ou une
table d'entrées, sont des réalisations possibles. L'absence de verrou, le coût des retraits groupés et la correction
concurrente doivent être justifiés pour la représentation et la cible retenues. Un motif de jonction
$`x(u) \mid y(v) \triangleright P` décrit les messages requis par une transition sans imposer un masquage binaire ou un
automate concret. La couverture syntaxique des combinaisons doit être établie par une analyse statique du motif. Un
modèle de performance, éventuellement exprimé en PEPA (_Performance Evaluation Process Algebra_, Hillston)
{cite "hillstonCompositionalApproachPerformance"}[], peut analyser un comportement quantifié ; il ne remplace ni
l'analyse de couverture, ni la définition sémantique du motif, ni la preuve de raffinement :

::::listing (label := "lst:motif-jonction")
:::caption
Deux clauses alternatives dont la couverture reste à vérifier sur le domaine déclaré
:::

```
(define-join-pattern traite-resultat
  ((msg-fini id resultat) (traite-succes resultat))
  ((msg-tic id delai)        (traite-abandon id)))
```
::::

_Estimer le temps du service._ Pour la demande du chapitre 6, comparons deux activités successives en PEPA
{cite "hillstonCompositionalApproachPerformance"}[]. Le composant reprend la préparation après chaque service.

$$`P=(preparer,r).Q,\qquad Q=(servir,r).P.`

Depuis $`P`, on observe le premier service achevé. Les deux durées sont indépendantes et exponentielles de taux $`r`.
Au temps $`d`, la préparation est encore en cours avec probabilité $`e^{-rd}`.
La probabilité d'avoir quitté la préparation sans finir le service vaut
$`\int_0^d r e^{-rt}e^{-r(d-t)}\,dt=rd e^{-rd}`.
La somme donne le risque de dépasser $`d`. La durée moyenne vaut $`2/r`.
Avec un taux hypothétique de un par unité de temps, la moyenne vaut deux.
La probabilité de dépasser quatre vaut encore $`5e^{-4}`, soit environ 9,16 pour cent.
Ce calcul sert à comparer des performances. Une garantie d'échéance exige des bornes sur les durées.
La calibration par des mesures, les files d'attente et la concurrence pour le matériel restent à étudier.

Ces deux clauses proposent des alternatives. Chacune lie son propre identifiant. Pour exiger
simultanément le résultat et l'échéance, il faudrait une seule clause conjonctive, avec une condition
sur les identifiants si les deux messages doivent concerner la même demande. La couverture d'un
domaine de charges et l'unicité d'un choix dans une boîte sont des questions distinctes. Elles
dépendent du prédicat d'appariement et de la politique de sélection.

_Appariement d'une clause._ Pour chaque position $`s` de la clause, fixons un canal $`a_s` et un motif typé $`p_s`.
Soit $`F(p,v)` la relation des substitutions admises par le filtrage de la valeur $`v` contre $`p`.
Un choix est une injection des positions vers les identités présentes dans la boîte.
Il respecte les canaux et les types si chaque occurrence choisie vient de $`a_s` et porte une charge $`v_s`
du type attendu à cette position.
Sous ces conditions, la clause accepte le choix avec la substitution $`\sigma` si et seulement si
$`\sigma=\biguplus_s\sigma_s` pour des $`\sigma_s\in F(p_s,v_s)` et si sa garde vaut vrai sous $`\sigma`.
Cette formulation suppose des lieurs disjoints et une garde pure totale.
Comparer deux clés par une garde conserve cette restriction. Répéter un lieur exigerait une règle d'égalité.
La définition est paramétrée par le filtrage. Elle ne décide pas la sélection entre les choix admis.

_Prédicat d'appariement sur un fragment fermé._ La comparaison suivante est propre à K7PL.
Une occurrence a une identité unique dans la boîte $`B`, un canal, une clé de demande et une charge typée.
Prenons $`r=(i,R,k,b)` et $`t=(j,T,l,d)` sur les canaux résultat et échéance, avec deux charges booléennes.
La clause $`c` attend le résultat $`b=c` et porte une garde pure totale $`g_c`.
Pour ces formes, définissons le prédicat
$`M_c(B,r,t)\iff r\in B\land t\in B\land i\ne j\land k=l\land b=c\land g_c(k,b,d)`.
Toute autre forme échoue. Le succès lie le message entier à $`r`, la clé à $`k` et le retard à $`d`.
Ces trois variables sont distinctes. Le corps reçoit cette substitution après sélection du couple.
L'échec laisse la boîte intacte. Une absence de couple aujourd'hui peut cesser après une arrivée.

Avec les deux clauses booléennes et leurs gardes toujours vraies, chaque couple de même clé a une unique clause.
Supprimer le cas faux laisse un trou. Ajouter un cas vrai sans retard recouvre une partie du cas vrai.
À clé égale, deux résultats vrais et une échéance donnent deux couples, même avec la partition initiale.
Le premier couple rencontré dépend du parcours. Le minimum des paires $`(i,j)` requiert un ordre total stable.
Cette seconde voie doit justifier le coût de sélection et la stabilité des identités après reprise.
Aucune des deux ne garantit l'absence de famine.

La réaction visée retire ensemble les deux identités choisies. Deux retraits disjoints laissent le même résidu
dans les deux ordres, à contenu initial fixé et sans réinsertion.
Si chacun inscrit sa clé, les journaux $`01` et $`10` restent distincts.
Le déterminisme du journal complet exige donc davantage que le déterminisme du filtrage.

_Lieu et connexion._ Un bigraphe décrit les mêmes nœuds par un graphe de lieux et un graphe de liens
{cite "milnerBigraphicalStructure2009"}[]. Le premier donne l'imbrication, le second relie les ports.
Plaçons un résultat et une échéance dans une même boîte, leurs ports reliés au même nom public.
Pour comparer ces structures à la jonction de K7PL, exigeons ce lieu et ce lien dans la règle de réaction.
Déplacer l'échéance seule conserve le lien. Changer son lien seul conserve le lieu.
Chaque changement empêche la réaction immédiate.

Leifer et Milner {cite "leiferReactiveCongruences2000"}[] dérivent les étiquettes des contextes de réaction.
Une _somme amalgamée relative_ (RPO) factorise un carré commutatif donné.
Vers toute autre factorisation de ce carré passe un unique médiateur qui respecte les deux côtés et la borne.
Quand le dernier facteur est l'identité, le carré est dit _idem_ (IPO).
Le contexte qui complète l'agent dans ce carré sert d'étiquette à la transition.
Le théorème 1 exige les RPO de tous les carrés de réaction pour conclure à la congruence de la bisimilarité.

À lieux et liens fixes, les contextes de comparaison ajoutent des occurrences par somme de multiensembles.
Notons $`r,t` les deux offres de la première boîte et $`s,u` celles de la seconde.
La seule règle active consomme $`r+t`. À $`r` comme à $`r+s`, il manque $`t`.
Sous cette étiquette, le premier donne le multiensemble vide et le second donne $`s`.
Ces résidus demandent tous deux $`r+t` et se retrouvent inchangés. Les deux états initiaux sont donc bisimilaires.
Si une seconde règle consomme $`s+u`, seul $`r+s` peut réagir à l'apport de $`u`.

La comparaison oublie les identités des occurrences et l'ordre du journal.
Deux choix de même clé peuvent ainsi donner le même résidu abstrait et consommer des identités différentes.
Milner {cite "milnerBigraphicalSystems2001"}[] distingue la construction concrète et le passage au quotient.
Le contrôle sur ces multiensembles ne justifie ni ce passage pour K7PL ni une congruence pour toutes ses boîtes.

_Coût de la couverture._ Ma et Maranget {cite "maAlgebraicPatternMatching2008"}[] admettent des filtrages partiels.
Pour le fragment de comparaison de K7PL, les deux clés et les deux charges booléennes donnent huit tuples à clé égale.
Tester les deux clauses sur chacun demande seize évaluations de clause et décide ici la partition.
Une clause qui attend seulement un succès laisse les échecs en attente.
Exiger la couverture sur ce domaine oblige à traiter aussi l'échec ou à justifier un domaine plus étroit.
Consommer l'échec par défaut change le résidu. La décision pour des gardes générales reste à établir.

_Coût de la recherche._ Fixons les clauses dans l'ordre vrai puis faux.
Pour chacune, parcourons la boîte par résultat potentiel puis par échéance potentielle, sans index.
Chaque appel au prédicat compte, même sur deux positions identiques ou des canaux incompatibles.
Sur $`n` messages, la recherche complète fait $`2n^2` appels. Le premier succès peut arrêter le parcours.
Prenons dans l'ordre deux résultats vrais d'identités 2 et 1 puis une échéance d'identité 3, tous de même clé.
Le premier succès prend $`(2,3)` au troisième appel. Le minimum prend $`(1,3)` après dix-huit appels et une comparaison.
Valider les deux présences depuis le début visite quatre positions dans le premier cas et cinq dans le second.
Reconstruire le résidu en visite trois dans les deux cas. Ces comptes concernent un instantané immuable.
Ils ne mesurent ni la latence native ni le coût d'un retrait atomique concurrent.

_Frontière de réaction._ Reprenons ces trois messages et les deux clauses dans une machine chimique
{cite "berryChemicalAbstractMachine1992"}[]. La solution plate admet les couples $`(2,3)` et $`(1,3)`.
Plaçons les résultats dans une boîte et l'échéance dans une autre, sous deux membranes sans règle de passage.
Aucun couple local ne subsiste. Parcourir les deux boîtes séparément coûte dix appels au prédicat.
Ce compte suppose un récepteur autorisé dans chaque boîte et mesure notre parcours des deux clauses.

Déplacer l'échéance vers les résultats rétablit les deux couples pour dix-huit appels.
Déplacer le seul résultat 1 vers l'échéance donne le couple $`(1,3)` pour dix appels.
Déplacer les deux résultats y rétablit les deux couples pour dix-huit appels, au prix de deux transferts.
Ces variantes supposent un déplacement autorisé qui conserve chaque identité sans la copier.
Même réunies, les trois occurrences restent inutilisables si seul le récepteur de la boîte vide peut agir.
La représentation chimique ne décide ni de cette autorité ni du coût du transfert.

_Déplier la jonction._ Reprenons les deux résultats et l'échéance, à clé et charge fixées.
Le profil de comparaison autorise les trois dépôts dans tout ordre. Chacun consomme son propre jeton de départ.
Une place par identité reçoit au plus un jeton. L'échéance peut participer à une seule jonction.
La jonction $`J_i` consomme le résultat $`i` et l'échéance, puis dépose un accusé sur une place commune.
Pour comparer les fins, ajoutons une collecte qui consomme l'accusé et le résultat restant et produit un jeton final.
Cette collecte appartient à l'exemple. Elle ne prescrit aucune politique d'abandon des résultats.

Dans le dépliage, les deux productions possibles de l'accusé ont chacune leur propre condition.
Les deux jonctions sont en conflit car elles demandent le même jeton d'échéance.
Chaque collecte hérite du conflit de sa jonction. Le dépôt de l'autre résultat est indépendant de cette jonction.
Une structure d'événements conserve l'ordre causal et le conflit entre les possibilités
{cite "nielsenPetriNets1981"}[]. Une configuration finie réunit des événements sans conflit avec tout leur passé.
Son ordre partiel étiqueté, à isomorphisme près, donne un _pomset_. Il décrit une histoire parmi ces possibilités.
La coupe garde les conditions encore disponibles. Leur projection sur les places restitue un marquage
{cite "esparzaImprovement1996"}[].

Le profil donne treize marquages et quatorze configurations. Les deux fins ont le même jeton final.
Le passé de $`J_1` contient le premier résultat et celui de $`J_2` le second.
Ces histoires se distinguent tant que les étiquettes conservent les identités des résultats.
Les oublier rend les deux ordres finaux isomorphes. Le marquage final seul ne détermine donc pas le journal.

Pour $`n` résultats, la collecte attend les $`n-1` autres résultats.
Avant la jonction, les dépôts indépendants donnent $`2^{n+1}` configurations.
Après la jonction et avant la collecte, chaque gagnant laisse $`2^{n-1}` sous-ensembles de dépôts restants.
La collecte ajoute $`n` configurations pour un seul marquage supplémentaire.
Le dépliage décrit ces possibilités avec $`3n+1` événements. Les entrées des collectes occupent un espace quadratique.
L'énumération des configurations reste exponentielle. Le contrôle exhaustif du profil va de deux à six résultats.
Dans ce réseau ordinaire, les places sont fixées à l'avance. Aucun lieur ne crée de nom frais.

_Séparer les réceptions._ Prenons deux résultats de clés 0 puis 1 et une échéance de clé 1.
Une jonction sur les seuls noms offre deux couples. La garde d'égalité des clés conserve uniquement le second.
Deux réceptions sélectives successives, au sens de `receive` {cite "erlangExpressions"}[], changent la transition.
La première prend le premier résultat. La seconde attend une échéance de clé 0.
Sans nouvelle arrivée, elle reste bloquée alors que la paire de clé 1 est disponible.

Une réalisation qui utilise une file en mémoire partagée doit respecter le modèle mémoire choisi. Les tailles des lignes
de cache et les mesures prises pour limiter le faux partage dépendent de la cible ; séparer les curseurs de production
et de consommation peut être utile, mais ce choix d'implantation n'est pas imposé par l'équation source. Les barrières
effectivement émises doivent être justifiées par le modèle mémoire et le raffinement de la réalisation.

Le modèle mémoire utilisé par une réalisation doit être déclaré explicitement. SPIR-V illustre un mécanisme de
sélection, sans imposer sa syntaxe à K7PL {cite "SPIRV"}[]. Le modèle retenu pour les opérations de mémoire partagée est
acquisition-libération : une libération ordonne les accès qui la précèdent, une acquisition ordonne ceux qui la suivent,
et leur appariement établit l'antériorité entre deux fibrilles. Ce choix ne définit pas de profil matériel et ne fournit
pas de borne de temps absolue. Toute borne de temps d'exécution chiffrée devra nommer le profil auquel elle s'applique.
Pour la réalisation choisie, les barrières nécessaires et suffisantes doivent être justifiées par la preuve de
raffinement et les hypothèses de progrès, non par le seul comptage des opérations.

Dans un profil où plusieurs fibrilles partagent la mémoire d'une même instance d'exécution, le modèle
acquisition-libération gouverne cette mémoire partagée. Un _cluster_ d'acteurs est cette instance : les acteurs dont les
fibrilles en partagent la mémoire. Les étapes que ses acteurs ont en commun sont des définitions placées dans cette
mémoire, sous le même modèle, et c'est ainsi que se spécifie le partage sûr d'un espace mémoire entre des acteurs
distincts. Entre instances distinctes, l'ordre des messages dépend du protocole de communication retenu ; le journal est
une option, non une architecture imposée. Le modèle abstrait ne fixe ni le nombre de machines, ni la hiérarchie de
caches, ni le nombre de cœurs. Toute garantie temporelle chiffrée doit déclarer le profil qui lui donne un référentiel.

::::lemma (label := "thm:sync_motifs_jonction") (level := "langage") (role := "lemma") (state := "under-review") (evidence := "proofsketch") (scope := "concurrency")
:::title
transition de jonction sur appariement admissible
:::

:::statement +titled
Condition nécessaire à une transition

Soit $`J \triangleq x\langle u \rangle \mid y\langle v \rangle \triangleright P` un motif de jonction. Une transition
$`M \xrightarrow{J} P` n'est autorisée que si $`M` contient simultanément un appariement de messages sur $`x` et $`y`
compatible avec le motif et satisfaisant ses conditions de garde. La seule présence de messages sur chacun des deux
canaux est nécessaire, mais ne suffit pas à caractériser la transition. Le prédicat d'appariement et la règle complète
de consommation restent à formaliser.
:::

:::proofsketch
La règle {sc}[Guard] (§{num "sec:g-couche2"}[]) relie le motif à la consommation de ressources linéaires ; le produit
tensoriel $`x \otimes y` exprime l'exigence simultanée des deux messages. Cet argument ne définit ni le choix d'un
appariement admissible ni la réalisation atomique de la consommation. Un anneau SPSC, un masquage binaire ou un échange
atomique de pointeurs sont des choix d'implémentation ; aucun ne découle de la règle abstraite et chacun demande une
preuve de raffinement.
:::

:::note
_Obligation ouverte._ Étendre le prédicat aux types, motifs, charges et gardes du langage, puis formaliser la sélection
et la transition qui les consomme ensemble sans double consommation. La propriété sémantique ne démontre ni l'atomicité
d'une réalisation ni son absence de verrou.
:::
::::

La boîte aux lettres abstraite est un multi-ensemble de ressources linéaires indexé par canal, $`\mathsf{Mailbox} =
\Sigma_{c \in \mathsf{Chan}}\,\mathsf{Bag}(\mathsf{Cap}(c))`. La relation de transition doit définir l'appariement et la
consommation conjointe des messages retenus ; la représentation et la primitive atomique éventuelles relèvent du
raffinement. Quatre résultats de ce document en sont des lectures : l'activation conditionnelle ci-dessus ; le circuit
breaker de session, qui compare le tag d'un message à ce que la boîte attend ; la ré-invocation séquentielle d'un grade
fini ; et la traduction d'un service répliqué $`!x(y).P`. L'objet posé une fois, chacun s'énonce comme sa restriction :
l'activation conditionnelle est la consommation atomique multi-places sur $`\mathsf{Bag}(\mathsf{Cap}(c))` pour deux
canaux ; le circuit breaker est la comparaison du tag d'un message à l'indice de la somme ; la ré-invocation d'un grade
fini est le service répliqué $`n` fois sur un canal de la boîte ; la traduction $`!x(y).P` en est la restriction au
grade $`\omega`. La reprise formelle de leurs énoncés sur cette définition unique reste à faire : c'est une réécriture,
non une découverte.

La bibliothèque d'anneaux de DPDK {cite "DPDK-RING"}[] décrit une file de capacité fixe en ordre d'arrivée.
Elle distingue les modes à un ou plusieurs producteurs et consommateurs.
Un retrait groupé dans une file ne garantit pas une jonction atomique entre plusieurs files.

Le profil natif privilégie un anneau SPSC par couple (émetteur, boîte) et une file de jonction par acteur.
L'unicité du producteur et du consommateur par anneau vise à éviter la concurrence sur chaque curseur.
L'objectif est un retrait sans verrou ni comparaison et échange sur les extrémités.
La publication et l'acquisition doivent rendre les charges visibles avant leur consommation.
La justification dépend du modèle mémoire matériel et du protocole de réemploi des cases.
Pour chaque motif de
jonction {cite "fournetReflexiveCHAMJoincalculus1996"}[], un masque peut indiquer les anneaux non vides.
Il ne vérifie ni les charges ni la disponibilité de plusieurs occurrences distinctes exigées dans un
même anneau. L'ordre des identifiants d'émetteur offre une priorité entre anneaux pour une position.
La sélection d'un tuple complet, le point de prise d'effet du retrait groupé et la visibilité
des mises à jour des curseurs restent à justifier. Le nombre d'anneaux croît avec le nombre d'émetteurs.
Pour un câblage statique, le nombre d'anneaux et leurs capacités déterminent la place réservée aux messages.
La borne totale doit aussi inclure les métadonnées et les boîtes vivantes créées par {sc}[New].
Le coût de sélection doit distinguer l'inspection des anneaux, le filtrage des charges et le retrait groupé.

L'énoncé est _local_ : il porte sur une jonction prise isolément. L'atomicité locale est esquissée ; la localité ne
l'est pas, et les deux mots ne disent pas la même chose. La propriété dont l'architecture a besoin est distincte et ne
s'en déduit pas : la _localité_ au sens de Herlihy et Wing, c'est-à-dire la conservation de la correction lorsque des
objets corrects sont composés horizontalement, ce que le graphe de câblage fait par construction. Son traitement
compositionnel est un problème à part entière, dont la formulation connue ne repose ni sur l'atomicité ni directement
sur l'ordre _happens-before_, et qui signale qu'un modèle compositionnel naïf produit des comportements émergents à
l'élément neutre {cite "oliveiravaleCompositionalTheoryLinearizability2023"}[]. K7PL revendique l'atomicité de la
transition dans le modèle abstrait, non la localité compositionnelle. Cette propriété ne prouve ni l'absence de verrou
ni un coût constant par activation ; ces garanties dépendent du raffinement, de l'ordonnanceur et du profil d'exécution
retenu.

Dans le modèle abstrait, un message dont l'étiquette d'état ne correspond pas au protocole attendu est rejeté avant la
reprise de l'acteur. Une lecture de tag, une comparaison entière et un échange de pointeur sont une réalisation
possible, non une prescription du langage ; les opérations exactes et leur coût dépendent du runtime. Le comportement du
pair distant en cas de rejet reste non spécifié.

::::figure (label := "fig:circuit-breaker") (src := "session-circuit-breaker") (alt := "Diagramme de séquence à trois lignes de vie : pair distant, runtime de couche 1 et fibrille de l'acteur. Le pair envoie un message avec un tag d'état. Si le tag est conforme, le runtime réveille la fibrille qui traite le message ; sinon, il rejette localement le message sans réveiller la fibrille. Les opérations de rejet sont payées par le runtime.") (width := "90")
:::caption
Exemple de circuit breaker de session : rejet avant reprise de l'acteur
:::

:::desc
Ce diagramme illustre une réalisation possible : un message conforme déclenche le traitement de l'acteur, tandis qu'un
tag non conforme est rejeté avant sa reprise. Il ne fixe ni les opérations du runtime ni la réponse du pair distant.
:::
::::

Le modèle abstrait ne fixe ni le protocole de transport ni le format des jetons d'autorisation. Noise pour
l'établissement de session et Biscuit pour les jetons sont des options de réalisation ; leurs coûts et propriétés de
sécurité doivent être établis indépendamment des grades K7PL. Les contraintes d'alignement et de placement NUMA de
l'arène des acteurs sont précisées dans §{num "sec:c4-echelle-de-l-acteur"}[]. D'autres grades matériels, par exemple
SIMD ou GPU, ainsi que leur résolution par l'orchestrateur, ne sont pas définis par ce passage.

Lorsque la communication franchit la frontière du système lui-même, vers un système d'exploitation hôte, le contrat doit
préciser la propriété du tampon transféré par la passerelle VirtIO {cite "VIRTIO"}[]. Le protocole VirtIO définit une
_virtqueue_ composée de zones distinctes (table de descripteurs, anneau disponible côté pilote, anneau utilisé côté
périphérique), mais cette organisation ne prouve pas à elle seule que l'hôte ne conserve aucun accès après le retour. La
réalisation doit établir les conditions de transfert, de restitution et de révocation ; le mécanisme qui garantit ces
propriétés reste ouvert.

Le système de types peut retirer une capacité du contexte qu'il gouverne, mais ne suffit pas à révoquer un accès déjà
accordé à un composant étranger. Des protocoles d'accès distant emploient notamment des mécanismes explicites
d'invalidation {cite "recioRemoteDirectMemory2007a"}[], sans que cet exemple impose une réalisation à K7PL. Le contrat
de frontière doit garantir qu'une capacité révoquée ne permet plus d'accès ; le mécanisme qui établit cette propriété
reste ouvert. Cette frontière FFI, l'exécution des macros avant vérification et l'importation de sources externes
(chapitre 5, §{num "sec:c5-mise-en-pratique"}[]) sont trois cas distincts dont les autorités, les effets et les
garanties doivent être précisés à leur niveau respectif.

::::theorem (label := "thm:surete_ffi") (level := "langage") (role := "theorem") (state := "under-review") (evidence := "proofsketch") (scope := "ffi-safety")
:::title
retrait de capacité d'écriture dans le contexte linéaire
:::

:::statement +titled
Disponibilité de la capacité pendant l'appel

Dans le modèle abstrait, si l'appel FFI transfère $`\mathsf{WriteCap}(B)` du contexte linéaire de l'acteur
à celui de la passerelle, cette capacité n'est plus disponible dans le contexte de l'acteur pendant l'appel. Toute
opération dont le typage exige cette capacité est donc rejetée dans ce contexte.
:::

:::proofsketch
Le transfert retire $`\mathsf{WriteCap}(B)` du contexte linéaire de l'acteur et la confie à la passerelle.
L'élimination de coupure conserve ce retrait pendant l'appel ; une dérivation qui exige cette capacité ne peut donc pas
être construite à partir du contexte de l'acteur.
:::

:::note
_Portée de l'énoncé._ Cette esquisse concerne uniquement la capacité $`\mathsf{WriteCap}(B)` dans le modèle
abstrait. Elle ne démontre ni l'absence d'autres droits ou alias vers le tampon ni la conformité d'un appel natif. La
révocation après retour relève de l'exigence distincte qui suit.
:::
::::
::::requirement (label := "thm:revocation_ffi") (level := "representation") (state := "not-applicable") (evidence := "none") (scope := "ffi-safety")
:::title
révocation à la frontière étrangère
:::

:::statement +titled
Ce que le système de types ne peut pas tenir seul

Après le retour de la passerelle, l'interface étrangère ne doit plus pouvoir accéder à $`B`, selon
le contrat de transfert défini pour cet appel. Cette clause n'est pas un théorème du langage : le typage retire une
capacité du contexte d'un terme qu'il gouverne, mais ne révoque pas à lui seul un accès détenu par un composant
étranger. La réalisation doit établir cette propriété. La représentation des références, le mécanisme de restitution ou
de révocation et les moyens de vérification restent ouverts ; aucun mécanisme particulier n'est imposé ici.
:::

:::note
_Obligation ouverte._ Restent à définir la condition observable après le retour et à vérifier que la réalisation de la
passerelle empêche tout accès ultérieur non autorisé au tampon transféré. Le mécanisme de vérification et de révocation
reste ouvert ; cette exigence ne se vérifie pas par le typage.
:::
::::
Le retrait d'une capacité du contexte typé et la révocation d'un accès déjà accordé sont des obligations distinctes ; la
seconde exige un argument de sûreté propre à la frontière {cite "gouniSecurityReasoningSubstructural2026"}[].

S'il tient, la frontière d'exécution cesse d'être un trou dans la discipline de propriété : elle en est un cas. S'il
tombe sur sa seconde clause, l'appel étranger redevient un point où une capacité peut fuir, et le postulat de sûreté
mémoire s'arrête à la passerelle.

Rien de ce qui précède n'a besoin d'être réinventé pour la programmation probabiliste : elle en est une spécialisation
directe. Chaque pièce y a déjà son nom.

* Une particule est un acteur éphémère, activé sur un cœur inactif le temps de son calcul puis
  désactivé sans laisser de trace.

* L'arène qui porte ses $`N` échantillons, au format Arrow, est une arène PIA de plus, dimensionnée
  par un grade $`r`.

* `sample` et `observe` sont des effets algébriques ordinaires (chapitre 2,
  §{num "sec:c2-algebres-coalgebres-et-points"}[]) orchestrant des fonctions de vraisemblance pures
  de couche 3.

* Une réalisation peut stocker les poids d'importance dans des registres atomiques de l'arène ;
  le coût $`O(1)` et l'absence de verrou doivent alors être établis pour le profil retenu.

* La libération des ressources, le calcul terminé, est la restitution de l'arène et jamais un
  ramasse-miettes. L'architecture en trois couches absorbe donc l'infrastructure d'exécution de
  l'inférence probabiliste sans mécanisme dédié. Le raisonnement statique sur un programme
  probabiliste, en revanche, demande deux notions dont K7PL ne dispose pas. Le coût, d'abord : en
  présence d'effets probabilistes la grandeur pertinente est le coût _espéré_, et le coût au mieux
  ou au pire pour le non-déterminisme (analyses distinctes, dont chacune a dû être établie
  séparément avant qu'un cadre général ne les unifie {cite "EFFCOST"}[]), tandis que la seule borne
  de coût de la couche 2 est un débit déterministe.

Ce débit demande à être dit, et la manière de le dire n'est pas celle qu'on attendrait. Un débit est un rapport (des
messages par unité de temps), et une algèbre d'effets ne divise pas. Il ne s'exprime donc pas comme une grandeur
calculée mais comme un _calendrier déclaré dans le type_, au moyen de trois modalités sur l'ordre linéaire des
instants : $`\bigcirc A`, qui dit qu'un $`A` sera disponible au pas suivant ; $`\Box A`, qu'il l'est à tout instant ;
$`\Diamond A`, qu'il le sera sans qu'on dise quand {cite "dasParallelComplexityAnalysis"}[]. Un flux dont chaque
continuation porte un $`\bigcirc` a un débit d'un message par pas, et cela se lit sur son type sans qu'aucun rapport
soit formé. La latence d'un pipeline est le nombre de $`\bigcirc` que traverse le type du processus qui le compose.
Lorsque le calendrier n'est pas bornable statiquement (un transducteur qui compresse son entrée émet à un rythme que
l'entrée seule ne détermine pas), $`\Diamond` prend le relais et énonce l'inévitabilité sans l'échéance.

Ces trois constructeurs sont la quatrième instance du procédé du chapitre 2
(§{num "sec:c2-adjonctions-et-enrichissement"}[]), l'ordre étant ici celui du temps. Deux raisons rendent leur emprunt
direct plutôt qu'analogique. L'analyse dont ils proviennent est paramétrique dans le modèle de coût, ce qui la laisse
compatible avec un référentiel de coût à déclarer pour chaque profil. Le présent chapitre ne fixe ni machine cible ni
hiérarchie de caches. Son régime de communication est asynchrone au sens du $`\pi`-calcul asynchrone, c'est-à-dire celui
que le chapitre 3 a retenu. Ce que K7PL n'emprunte pas est la sémantique de réécriture temporisée sur laquelle leur
correction est établie : la nôtre reste à écrire.

Une dernière remarque borne ce que ces modalités permettent de revendiquer. Rendre le temps structurel ouvre la
possibilité d'énoncer qu'une durée ne dépend pas d'une donnée qu'elle ne devrait pas révéler : la non-interférence
appliquée à la composante temporelle plutôt qu'aux valeurs. Cette possibilité a une limite, et elle n'est pas dans le
langage : un canal temporel se referme complètement au niveau du jeu d'instructions, par une conception du matériel qui
contrôle le temps au moyen du flot d'information, et les travaux qui l'établissent opèrent à l'échelle du système
entier. K7PL peut donc fermer les canaux que son système de types _voit_ (ceux qu'une branche conditionnelle ou une
itération à borne variable ouvrent dans le programme), non ceux que le matériel ouvre sous lui. Un cache dont le temps
de réponse dépend de ce qui y a été écrit reste invisible au typage. La revendication est donc bornée par la plateforme,
exactement comme le référentiel du modèle mémoire l'a été au §{num "sec:c4-echelle-du-systeme"}[], et cette borne doit
accompagner tout énoncé de non-interférence temporelle plutôt que le suivre.

La terminaison, ensuite : sur un calcul randomisé, un type utile atteste une probabilité $`q` de réduction vers une
valeur, éventuellement strictement inférieure à $`1` {cite "antonelliCurryHowardMeet2022"}[]. La journalisation de P4
rend le rejeu déterministe ; elle ne fournit aucun raisonnement sur la distribution.

Ces deux notions restent hors du périmètre probabiliste étudié ici.

_Élection et choix de l'ordonnanceur._ Les propriétés de sûreté de K7PL restent exigées pour chaque exécution.
Un événement de probabilité nulle peut encore contenir une exécution. L'élection fournit un contraste de vivacité.
Chez Herescu et Palamidessi {cite "herescuProbabilistic2001"}[], l'ordonnanceur choisit un groupe de transitions
d'après le passé de l'exécution. Le tirage interne choisit une transition selon la distribution du groupe.
L'ordonnanceur connaît les résultats passés. Il ne dispose pas du résultat du prochain tirage.

Dans le réseau symétrique à deux processus du rapport, chaque canal privé porte une offre.
Chaque processus tire à parts égales le premier canal avant d'en connaître la disponibilité.
Après une première prise, le groupe mixte permet la seconde avec probabilité $`1-\varepsilon`.
Le repli restitue la première offre et recommence, avec $`0<\varepsilon<1`.
Avec deux prises, le gagnant annonce son identité et notifie l'autre processus sur le premier canal choisi.

_Lecture à vérifier._ La proposition 3 du rapport borne la probabilité d'au moins $`n` tirages initiaux
par $`((1+\varepsilon)/2)^{n-2}` pour $`n\geq 2`, sous tout ordonnanceur.
Cette borne tend vers zéro. Son application demande de justifier les groupes admis à la seconde prise.
Dans l'exemple 2 du rapport, la composition parallèle puis la restriction peuvent laisser le seul repli.
La normalisation lui attribue alors la probabilité un, même en présence d'une offre pour le groupe mixte.

Dans notre modèle fini, autoriser ce groupe isolé permet un cycle depuis l'état initial.
L'ordonnanceur active un processus, le laisse tirer puis prendre la première offre et impose le repli isolé.
Chaque branche revient au départ. Répéter cette politique empêche toute élection avec probabilité un.
Cette lecture des règles et son raccord au protocole complet restent à confronter au résultat publié.

_Contrats en comparaison._ Imposons le groupe mixte à la seconde prise quand l'autre offre est disponible.
Le contrôle qualitatif de l'accessibilité minimale {cite "parkerReachability2011"}[] donne alors un gagnant
presque sûrement dans le modèle fini. L'accord demande aussi que les deux annonces deviennent disponibles.
Si le gagnant prend les deux offres avant le tirage de son pair, celui-ci peut choisir le canal sans avis.
Notifier sur les deux canaux rend les deux annonces accessibles presque sûrement, mais laisse un avis sans lecteur.
La variante exige donc de justifier la consommation ou la restitution du résidu.
La cible sous tout ordonnanceur reste ouverte. Ni la priorité de communication ni la double notification
ne font partie des règles de K7PL. Le rejeu d'un tirage enregistré ne donne aucune de ces garanties.

Les cônes mesurables modélisent la logique linéaire intuitionniste. La théorie de
l'intégration qui leur manquait (l'ingrédient qui interprète les primitives d'échantillonnage, pour l'appel par valeur
comme pour l'appel par poussée de valeur) a été développée {cite "ehrhardIntegrationCones2025"}[]. K7PL ayant retenu le
CBPV (§{num "sec:c1-axiomatique-germinale"}[]), c'est son propre régime d'évaluation qui rend cette extension
disponible. Ce que ce chapitre établit est plus étroit que ce qu'une lecture rapide y verrait : l'inférence probabiliste
n'avait besoin d'aucun mécanisme qu'elle ne possédât déjà.
