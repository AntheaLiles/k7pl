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

#doc (Manual) "Stratégies de vérification et de test" =>
%%%
file := "c6-strategies-de-verification-et"
tag := "c6-strategies-de-verification-et"
%%%

{label "sec:c6-strategies-de-verification-et"}

Cet ordre est présenté comme nécessaire, et il ne l'est pas également partout. Que la modalité précède l'inférence des
types concrets tient à un argument précis (chapitre 3, §{num "sec:c3-le-systeme-gradue"}[]) qui ne vaut que pour une
unification à la Damas-Milner, d'autres architectures s'en dispensant. Que la vérification de pureté précède la preuve
de terminaison l'est moins : un argument structurel de décroissance sur une algèbre initiale ne dépend pas, en rigueur,
de l'absence d'effets. L'ordre retenu simplifie l'implémentation et regroupe les vérifications par nature ; à cet
endroit précis, c'est un choix d'ingénierie présenté comme une contrainte logique.

La vérification décrite au §{num "sec:c6-le-processus-de-compilation"}[] a pour conséquence de vider de leur sens la
plupart des catégories usuelles de test, en les faisant coïncider avec des mécanismes déjà établis plutôt qu'avec des
pratiques séparées. Un test unitaire, dans cette lecture, est _couvert pour partie_ par un type de raffinement vérifié
par le solveur SMT de la Phase 7. Un test d'intégration l'est par la vérification du DAG topologique du chapitre 4
(§{num "sec:c4-echelle-du-systeme"}[]). Un test de résilience l'est par l'arbre de supervision lui-même, dont la
politique de redémarrage (chapitre 4, §{num "sec:c4-echelle-du-systeme"}[]) encaisse la panne plutôt que de la simuler.
Une part de ce que le développeur écrirait ailleurs comme suite de tests est donc vérifiée une fois pour toutes à la
compilation. Le mot _couvre_ est ici plus juste que le mot _est_, et la nuance n'est pas de prudence. Un test
d'intégration éprouve des propriétés que la structure statique n'exprime pas ; un arbre de supervision est une structure
de contrôle et non la propriété de résilience elle-même. Le test de propriétés reste donc nécessaire là où l'obligation
n'a pas de forme statique, et l'oracle de référence demeure une hypothèse de confiance. Écrire l'équivalence plutôt que
le recouvrement ferait passer pour démontré ce qui n'est qu'espéré.

Les doctests occupent, dans ce paysage, une position particulière : le compilateur les exécute comme des tests unitaires
ordinaires pendant la compilation, avant la génération de code (Phase 9), ce qui en fait la seule forme de test dont
l'échec bloque la compilation elle-même plutôt qu'une exécution ultérieure. En mode `+strict-tdd`, un symbole public
sans doctest associé est lui-même rejeté : la documentation devient une obligation de preuve comme une autre, vérifiée
avec le même sérieux que le jugement lui-même.

Un résidu dynamique subsiste néanmoins, et ce chapitre ne prétend pas l'éliminer : la falsification des indices SMT par
test de propriétés (§{num "sec:c6-le-processus-de-compilation"}[], Phase 7), activée en mode `+verify`, reste un test au
sens classique du terme : une exécution qui pourrait échouer, plutôt qu'une preuve qui ne le peut pas. Le chemin nominal
de K7PL est statique de bout en bout ; ce résidu en est la seule exception assumée, et il ne porte que sur les indices
qu'un développeur a lui-même fournis, jamais sur le cœur du système de types.

Une seconde exception, d'un autre ordre, tient à l'oracle lui-même : l'interpréteur de référence est supposé
sémantiquement correct par construction, sans qu'aucune preuve ne relie son comportement à la sémantique catégorique des
chapitres 1 et 2. C'est une hypothèse de confiance, non un théorème.

Elle n'est pas hors d'atteinte pour autant. Trois techniques attestées s'y appliquent. Les prédicats logiques pour la
logique linéaire intuitionniste, par lesquels s'établit la complétude pleine de la traduction de Girard
{cite "hasegawaGirardTranslationLogical2000"}[]. La bisimilarité applicative, définie coinductivement pour les λ-calculs
à état et adaptée à un interpréteur qui en manipule {cite "RITTER-PITTS"}[]. Et la traduction vers un métalangage en
π-calcul, interprété une fois pour toutes, où correction et adéquation se raisonnent au niveau du métalangage
{cite "CASTELLAN-PI"}[].

Une quatrième voie se signale pour ce qu'elle prouve de faisabilité plutôt que pour être suivie : le même objet (un
interpréteur de référence servant d'oracle à un testeur) a été construit et _entièrement vérifié_ ailleurs, pour
exactement cet usage {cite "wattWasmRefisabelleVerifiedMonadic2023"}[]. L'hypothèse de confiance énoncée ci-dessus n'est
donc pas une limite de principe : elle a un prix, et ce prix a été payé au moins une fois.

La logique combinatoire de Schönfinkel et Curry étudie l'élimination des variables liées
{cite "schoenfinkelBausteine1924"}[] {cite "curryGrundlagen1930"}[].
La machine abstraite catégorique interprète des combinateurs sur un environnement et une pile
{cite "cousineauCategoricalAbstractMachine1987"}[].
Sur les produits, Curien associe la première projection à `CDR` et la seconde à `CAR`
{cite "curienSemanticsSyntax2022"}[].

Prenons l'échange sans lieur sur un couple d'entiers de la couche 3.
Le code `PUSH CAR SWAP CDR CONS` sauve le couple, extrait la seconde composante et retrouve le couple initial.
Il en extrait la première puis assemble les deux résultats dans l'ordre inverse du couple reçu.
Permuter les projections conserve le type et rend le couple initial. Le test doit donc comparer les valeurs.

Former deux copies de l'entrée par `PUSH SKIP SWAP SKIP CONS` suppose la contraction.
Le partage de l'environnement impose de contrôler les captures affines en couche 2 et linéaires en couche 1.
K7PL ne prescrit ni cette machine ni une élimination générale des lieurs pour WebAssembly.
Une traduction doit encore représenter les produits, préserver la pile et respecter les usages et les effets.

La troisième voie guide le chapitre 4 (§{num "sec:c4-le-calcul-de-processus"}[]). Son contrôle
distingue la préservation du typage {num "thm:traduction_metalangage"}[], la simulation des
configurations {num "thm:simulation"}[] et l'adéquation de la machine pour les observations retenues.
La machine à sessions de référence {cite "cairesLinearSessionAbstract2026"}[] motive ce dernier
objectif. Il reste à relier ses constructions aux jonctions et aux canaux réservés de K7PL.

Pour le temps, une suite enregistrée doit respecter les dépendances causales. Deux émissions
indépendantes peuvent apparaître dans les deux ordres. Si le test impose l'égalité de mots, il doit
fixer une politique de rejeu commune. Sinon il doit comparer les observations définies sur les
traces partielles et vérifier la correspondance des occurrences. La simulation avant, même établie,
ne suffirait pas à exclure des exécutions supplémentaires de l'interpréteur.

Reste le protocole du test différentiel, que ce chapitre invoque sans l'avoir écrit. Il compare, sur un même programme,
l'exécution du binaire optimisé et celle de l'interpréteur de référence. Le corpus est composé de trois sources (les
doctests, les cas d'étude du chapitre 7, et des programmes engendrés par propriété à graine fixée et consignée), et
chaque cas porte son profil de représentation $`\Pi`. La comparaison se fait sur l'observation et la trace d'effets
modulo la congruence du métalangage : aucune tolérance sur le rejeu logique ; sur la représentation, l'égalité bit à bit
n'est exigée que sous le profil déclaré. Un écart est classé (erreur du compilateur, erreur de l'oracle, ou ambiguïté de
la spécification) et bissecté phase par phase du pipeline, puis réduit au plus petit programme qui le reproduit, lequel
rejoint le corpus de non-régression. Le test est reproductible si chaque passe appliquée est déterministe et que la
trace est respectée au niveau du binaire testé : c'est le critère opérationnel de la compilation reproductible. Tant que
la fidélité de l'oracle n'est pas démontrée, un écart n'est pas une preuve contre le compilateur, et son absence n'en
est pas une pour lui.

# Logique des propriétés
%%%
tag := "c6-logique-des-proprietes"
%%%

Le $`\mu`-calcul modal propositionnel de Kozen interprète les formules sur des ensembles d'états
{cite "kozenPropositionalMuCalculus1983"}[].
Le système de transitions {num "def:lts-k7pl"}[] fixe les pas. Chaque profil doit fixer les états initiaux,
les observations et les hypothèses d'environnement.
Une classe $`a` sélectionne des triplets $`(s,\alpha,t)` tels que $`s\xrightarrow{\alpha}t` dans ce système.
Elle peut dépendre de l'étiquette et des configurations aux deux extrémités du pas.
Par exemple, la réception de l'occurrence $`e` sélectionne les pas $`\mathsf{receive}(\iota,S)`
pour lesquels $`(m,e)\in S` pour un message $`m`. Deux messages de même contenu peuvent ainsi être distingués.

On part de prédicats atomiques, de leurs négations et de variables d'ensembles d'états.
La conjonction et la disjonction dénotent l'intersection et l'union.
$`[a]\varphi` exige $`\varphi` après chaque transition de classe $`a`.
$`\langle a\rangle\varphi` en exige au moins une qui mène à un état satisfaisant $`\varphi`.
La positivité des variables liées assure la monotonie du corps sur les ensembles d'états.
Ces ensembles forment un treillis complet pour l'inclusion.
Le théorème 1 de Tarski donne les points fixes extrêmes {cite "tarskiLatticeFixpoint1955"}[].
$`\mu Z.\varphi` et $`\nu Z.\varphi` en désignent respectivement le plus petit et le plus grand point fixe.

Avec $`*` pour l'ensemble des pas, la sûreté $`\nu Z.(\neg erreur\land [*]Z)` exclut toute erreur accessible.
Pour une fin $`F` du profil fermé, le progrès global de {num "def:lts-k7pl"}[] se lit
$`\nu Z.((F\lor\langle *\rangle\top)\land [*]Z)`.
Il autorise une boucle sans service. La vivacité par réponse exige de servir chaque demande admise.
La formule $`\mu Z.(servi\lor\langle *\rangle Z)` exprime la possibilité d'un service.
Pour exiger le service sur toute exécution maximale, on emploie
$`\mu Z.(servi\lor(\langle *\rangle\top\land [*]Z))`.
La condition d'existence exclut un blocage avant service. Cette formule inclut les chemins inéquitables.
Sur un chemin infini à successeur unique, on retrouve la permanence et l'éventualité du chapitre 3.
Le transport de la disponibilité des valeurs vers des prédicats d'état reste ouvert.

Sur un chemin infini discret, la logique temporelle linéaire (LTL) lit $`X` au pas suivant,
$`G` à tous les instants et $`F` à un instant présent ou futur.
Le délai du chapitre 3 se compare à $`X` quand le profil identifie un pas à une unité de délai.
Un pas interne sans avance de l'horloge peut rompre cette correspondance.

_Durée et urgence._ Le sigle TCCS peut désigner deux extensions de CCS.
Nous suivons les notations de Nicollin et Sifakis {cite "nicollinOverview1992"}[].
Dans le calcul temporel TeCCS de Moller et Tofts {cite "mollerTemporal1989"}[], un préfixe peut imposer
l'immédiateté d'une action visible. Dans le calcul temporisé TiCCS de Wang Yi {cite "wangCalculus1991"}[],
le progrès maximal empêche le temps d'avancer quand une action interne est possible.
Distinguer ces disciplines d'urgence laisse entière la question du choix entre temps discret et temps dense.

En couches 1 et 2, $`\bigcirc` vise le pas suivant du calendrier discret.
Une durée physique déterminée demande un lien entre ce pas et l'horloge.
La permanence $`\Box` exige le maintien de la disponibilité. L'éventualité $`\Diamond` n'impose aucune échéance.
Aucune de ces modalités ne donne de taux. La terminaison en couche 3 ne fixe pas de durée matérielle.

_Échéance du service._ En temps dense, aucun instant suivant ne se distingue.
La logique temporelle arborescente temporisée (TCTL) borne la durée jusqu'à une observation
{cite "alurModelChecking1993"}[]. Considérons un automate qui prépare puis sert une demande.
L'horloge $`x` part de zéro et revient à zéro à la fin de la préparation.
Dans chaque phase, l'invariant est $`x\leq 2` et la garde de sortie $`x\geq 1`.
La sortie du service atteint l'état $`fini`, où le temps peut s'écouler sans borne.
Chaque sortie dépend seulement de sa garde. On retient les exécutions dont le temps tend vers l'infini.

Les durées possibles jusqu'à la fin forment l'intervalle $`[2,4]` par addition des deux intervalles.
À la demande, $`A F_{\leq 4}\,fini` vaut sur ce profil. La borne stricte échoue pour deux durées de deux.
Porter la seconde borne supérieure à trois autorise une fin à cinq.
Alors $`E F_{\leq 4}\,fini` reste vraie et $`A F_{\leq 4}\,fini` devient fausse.
Supprimer l'invariant de service laisse même attendre indéfiniment malgré la garde.
Le raccord aux pas des acteurs, à leur ordonnancement et au coût du journal reste à établir.

Sur une structure où chaque état a au moins un successeur, CTL distingue $`EF\,p` et $`AF\,p`.
La première formule demande un chemin qui atteint $`p`, la seconde l'exige sur chaque chemin.
Dans CTL, chaque opérateur temporel s'accompagne d'un quantificateur de chemin.
Dans $`\mathrm{CTL}^{*}`, un même quantificateur peut porter sur une formule linéaire
{cite "emersonSometimesNotNever1986"}[].
Ainsi $`E(GF\,p)` demande un chemin qui visite $`p` infiniment souvent.

Avec $`D=\langle *\rangle`, l'exemple 1 de Wilke {cite "wilkeAlternatingTreeAutomata"}[] donne

$$`\nu Z.\,D\bigl(\mu Y.((Z\land p)\lor D Y)\bigr).`

Le point fixe intérieur cherche une visite de $`p` à partir de laquelle la recherche peut reprendre.
Le premier pas obligatoire empêche de compter indéfiniment une seule visite terminale.
Le corps du plus petit point fixe dépend de $`Z`, lié par le plus grand point fixe extérieur.
Carreiro et ses coauteurs {cite "carreiroPowerWeak2020"}[] (p. 15:15) situent cette propriété
hors du fragment sans alternance sur les systèmes de transitions en général.
Un profil restreint peut admettre une formule plus simple.

Prenons trois états. Depuis l'attente, on peut attendre encore, obtenir le service ou rester bloqué sans service.
Après service, on revient à l'attente. Seul l'état de service satisfait $`p`.
Le cycle passant par le service témoigne de la récurrence possible.
La boucle d'attente et le chemin fini bloqué réfutent chacun l'inévitabilité.
Ce modèle abstrait du service laisse ouverte la correspondance avec les pas d'un acteur.

Pour une demande identifiée $`i` sans annulation, $`G(demande_i\Rightarrow F\,service_i)` exprime la réponse.
Une famine par privation persistante se décrit par $`FG(attente_i\land\neg service_i)\land GF\,possible_i`.
L'activation récurrente distingue ce cas de l'attente perpétuelle d'une entrée externe absente.

Pour l'équité, le profil fixe une projection $`f` des configurations.
On retient dans $`a` les pas de $`a_f=\{(s,\alpha,t)\in a\mid f(s)\ne f(t)\}`.
Sur le chemin $`s_n\xrightarrow{\alpha_n}s_{n+1}`, l'activation et la réalisation se lisent ainsi.

$$`E_a(n)\iff\exists\alpha,t.\;(s_n,\alpha,t)\in a_f,\qquad
T_a(n)\iff(s_n,\alpha_n,s_{n+1})\in a_f.`

Pour une classe fixée, les conditions d'équité faible et forte s'écrivent respectivement

$$`WF(a)=(GF\,T_a\lor GF\,\neg E_a),\qquad SF(a)=(GF\,T_a\lor FG\,\neg E_a).`

Ces schémas reprennent les formules 17 et 18 de Lamport {cite "lamportTemporalLogicActions1994"}[].
_Obligation de transfert._ L'action de la transcription est une relation entre états.
Si deux étiquettes relient les mêmes états et qu'une seule appartient à la classe, le couple perd cette distinction.
Chaque profil doit justifier que le couple détermine l'appartenance ou expliciter la mémorisation de l'action.
Il reste à vérifier que cette représentation préserve l'activation et la réalisation sur les chemins du profil.

Considérons deux états qui alternent. Dans chaque sens, deux transitions portent les étiquettes
`serve` et `skip`. La projection est l'identité et la classe observée contient les seuls pas `serve`.
Le chemin qui choisit toujours `skip` ne satisfait aucune des deux conditions.
Si un couple d'états compte dès qu'une transition `serve` les relie, ce même chemin satisfait les deux tests.
En retirant le pas `serve` dans un sens, le chemin étiqueté satisfait seulement l'équité faible.

_Raffinement équitable._ Une application de raffinement au sens d'Abadi et Lamport
{cite "abadiRefinement1991"}[] conserve l'observation externe et envoie les états initiaux sur des états initiaux.
Chaque pas concret donne un pas abstrait ou laisse l'état abstrait inchangé.
Les comportements admis doivent aussi satisfaire la condition supplémentaire du modèle, ici l'équité du service.

Prenons un compteur de services modulo trois, initialement nul. Un service l'incrémente.
La réalisation ajoute une phase binaire initialement nulle. Un pas interne inverse cette phase.
La projection oublie la phase. Les services changent le compteur, les pas internes le laissent inchangé.
Si le service reste toujours possible des deux côtés, son équité faible impose une infinité de services concrets.
Chacun change le compteur projeté. Le chemin abstrait satisfait donc la même condition.

Si seule la phase zéro autorise le service, alterner les phases sans servir satisfait l'équité faible concrète.
Le compteur projeté reste nul malgré l'activation permanente du service abstrait.
L'équité forte concrète écarte ce chemin mais demande davantage à l'ordonnanceur.
Si le service concret ne change que la phase, même le servir à chaque pas ne fait plus avancer le compteur.
La règle WF2 de Lamport sépare le transfert de l'activation et celui des occurrences
{cite "lamportTemporalLogicActions1994"}[]. Leur vérification sur les exécutions de K7PL reste ouverte.

L'équité d'un acteur permet encore de délaisser une occurrence particulière dans sa boîte.
Une garantie par message exige de suivre son identité et de préciser quand une garde le rend admissible.
L'équité du planificateur et les engagements de l'environnement restent des hypothèses distinctes.

Pour un message identifié, quatre questions portent sur des pas différents.
L'ordonnanceur choisit-il le destinataire quand il peut avancer ?
La mémoire rend-elle visible l'écriture publiée {cite "lahavMakingWeakMemory2021"}[] ?
Le transport dépose-t-il le message envoyé ? L'environnement fournit-il l'entrée qui complète la garde ?
Une boucle de sondage peut réaliser le choix de l'acteur sans rendre la publication visible.
Un dépôt visible peut laisser la garde en attente d'une seconde entrée.
Une garde activée peut encore perdre chaque compétition pour une occurrence commune.

Le profil distingue donc les pas de planification, de propagation, de livraison et d'entrée externe.
Si l'envoi dépose directement le message, la livraison fait partie du même pas.
Si le transport est séparé, la réponse attendue exige de relier chaque envoi au dépôt de la même occurrence.
Le système actuel ne fournit ni les pas de propagation matérielle ni une arrivée externe générale.
Leur équité reste une hypothèse à formuler sur le raffinement qui introduira ces pas.

Les théorèmes 1 et 3 de Wilke relient formule, automate d'arbres alternant et jeu de parité
{cite "wilkeAlternatingTreeAutomata"}[].
Le premier associe un automate équivalent à la formule. Le troisième caractérise son acceptation par une stratégie
gagnante sur la structure de Kripke pointée et l'automate.
Le jeu associe un état du modèle à un état de l'automate. Le joueur 0 choisit pour la disjonction
et la possibilité, le joueur 1 pour la conjonction et la nécessité.
Le joueur sans coup légal perd. Sur une partie infinie, le joueur 0 gagne si la plus grande priorité
qui revient infiniment souvent est paire. Cette convention est celle de Wilke.

Sur un graphe fini explicite à $`n` états, chaque itération monotone depuis l'extrémité appropriée
du treillis des parties effectue au plus $`n` changements stricts avant stabilisation.
Pour des points fixes imbriqués, la borne vaut pour un calcul intérieur à paramètres fixés.
Le calcul extérieur peut relancer ce calcul. Cette borne ne couvre pas la génération du graphe.

Sur un graphe fini explicite, le calcul propositionnel est décidable si les prédicats atomiques
et les classes de pas sont décidables. Les équations imbriquées se calculent de l'intérieur vers l'extérieur
pour chaque valuation des variables libres. Un verdict porte sur cette instance et son profil.

Dans le profil à deux fibrilles toujours prêtes, chaque pas de service change le compteur de sa fibrille.
Les deux services restent activés. L'équité faible de chacun exige alors des services infiniment fréquents.
Elle implique en particulier un premier service de chacune. Sans équité, après un service de la première,
un bégaiement perpétuel laisse la seconde en attente. L'ensemble des états accessibles reste le même.
Le passage des actions de ce modèle aux pas du chapitre 4 reste à établir.

Deux portées demeurent à l'étude pour les propriétés de K7PL.
Le calcul propositionnel complet permet d'exprimer directement la récurrence existentielle.
Le fragment sans alternance demanderait, pour cette requête, un traitement externe ou une réduction
justifiée sur la classe des profils. Le choix reste ouvert.

La quantification sur les noms créés en cours d'exécution constitue une cible nominale distincte.
Parrow et ses coauteurs distinguent le quantificateur universel du quantificateur de nom frais
{cite "parrowModalNominal2015"}[].
Un profil qui suit une occurrence donnée ne couvre pas toutes les créations ultérieures.
La cible demande une action des permutations sur les états et les pas, la fraîcheur des noms liés
et la substitution sans capture. Le renommage doit préserver les observations et les classes d'équité.

Dam décrit la décidabilité de certaines assertions closes sur les agents à contrôle fini du
$`\pi`-calcul {cite "damProofSystemsPiCalculus2003"}[].
Cette réduction tient compte du renommage et des noms devenus inaccessibles.
Son application à K7PL demanderait de borner les configurations pertinentes à renommage près
et de préserver les observations, y compris les identités que conserve le journal.

Une extension spatiale pour l'isolation fait l'objet d'une étude séparée.
Décomposer une configuration en deux composants impose de préciser le partage des noms,
des capacités et des messages en transit. La composition doit préserver la frontière annoncée.
Caires et Lozes établissent l'indécidabilité de la vérification pour leur logique dynamique
avec composition, son adjoint et la modalité de pas {cite "cairesEliminationQuantifiers2006"}[].
L'intégration à K7PL reste conditionnée par un argument de composition et la décidabilité du fragment choisi.

{bibliography}
