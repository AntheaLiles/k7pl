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

Xi et Pfenning séparent variables d'indice et variables de programme {cite "xiPractical1999"}[].
Pour K7PL, le contexte $`0\cdot\Delta` annule les usages tout en gardant les noms et leurs types
{cite "atkeySyntaxSemanticsQuantitative2018"}[]. Les indices autorisés restent disponibles pour former les types.
Une liaison au grade nul ne donne aucun droit de lire sa valeur à l'exécution.

Prenons un parcours de $`\mathsf{Vec}\;n\;A` qui conserve la longueur et compte une unité de travail par élément.
L'indice $`n` vient du type. La famille de grades de travail est $`w(i)=i`.
Pour $`n=3`, l'application indexée substitue $`3` dans le type du résultat et dans le grade
({num "eq:regle-app-indexee"}[]). La fonction reçoit le vecteur une fois, même pour $`n=0`.
Calculer l'indice en consommant le vecteur sous $`0\cdot\Delta` contredirait cette discipline.

La couche 3 permet un corps pur terminant. Une capture affine utilisée à chaque tour exige $`n\leq 1` en couche 2.
En couche 1, une capture strictement linéaire exige alors $`n=1`.
Transmettre puis rendre un jeton unique autorise aussi le cas vide, mais impose de chaîner les étapes.
Cette comparaison porte sur la consommation par tour. La règle {sc}[Vmap] demande sa propre justification du partage.

Deux langages récents confirment que l'économie n'est pas propre à K7PL : Futhark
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
condition de bord, comme le vise aussi l'hygiène des expansions {num "thm:hygiene"}[].
Le contenu de la règle ne changerait pas.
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

Chaque extrémité de session est une ressource linéaire de $`\Delta`.
À $`\mathsf{Send}(T,P)` doit correspondre $`\mathsf{Recv}(T,P^{\perp})` à l'autre extrémité.
Le protocole change de polarité. La charge utile garde son type.
La figure {num "fig:session-dualite"}[] donne les deux lectures de cet échange.

::::figure (label := "fig:session-dualite") (src := "session-protocol-as-dual-exchange") (alt := "Le même protocole vu comme un échange entre deux extrémités, en diagramme de séquence à deux lignes de vie. L'extrémité A, à gauche, porte Send de Int puis Recv de Bool puis End ; l'extrémité B, à droite, porte Recv de Int puis Send de Bool puis End. Deux flèches horizontales se succèdent de haut en bas : Send(Int) va de A vers B, puis Send(Bool) va de B vers A. Une note couvrant les deux lignes de vie indique End : les deux extrémités se terminent ensemble.") (width := "75")
:::caption
Le même protocole, lu comme échange dual entre deux extrémités
:::

:::desc
Le protocole précédent vu depuis ses deux bouts, pour montrer que la dualité ne complète pas le type mais le relit.
:::
::::

K7PL vise une élaboration des protocoles de surface dans l'implication linéaire.
Le mécanisme se lit chez Jacobs, §4 {cite "jacobsSelfDualDistillationSession2022"}[].
Il définit le dual des sessions finies de GV en échangeant envoi et réception, sélection et offre.
La fin est son propre dual. Le lemme employé pour typer `fork` établit

$$`\llbracket S\rrbracket = A\multimap B
\quad\Longleftrightarrow\quad
\llbracket\operatorname{dual}(S)\rrbracket = B\multimap A.`

Par exemple, une réception attend une unité et livre la continuation avec la charge utile.
L'envoi dual accepte cette paire et rend l'unité.
Les choix binaires utilisent une somme et les messages un produit.
La cible exprime ainsi la dualité des extrémités sans constructeur primitif de dualité.
Le lemme compare les types. La simulation de l'échange exige aussi une traduction des termes.

Considérons le protocole de GV $`S = {!}\mathbf{1}.(\mathbf{End}\oplus {!}\mathbf{1}.\mathbf{End})`.
Le signe d'envoi de GV se distingue ici de l'exponentielle de Girard {cite "girardLinearLogic1987"}[].
L'émetteur envoie l'unité, choisit la gauche et ferme, ou choisit la droite et envoie encore une unité avant de fermer.
Le destinataire consomme la première unité dans les deux cas et la seconde dans la seule branche droite.

Appliquons les définitions de Jacobs {cite "jacobsSelfDualDistillationSession2022"}[].
Pour envoyer $`v` sur $`c`, le terme $`\mathsf{fork}(\lambda d.\,c\,(d,v))` remet au pair la continuation duale.
Pour choisir à gauche sur $`k`, il devient $`\mathsf{fork}(\lambda e.\,k\,(\mathsf{inL}\;e))`.
À droite, l'injection change et la continuation impose le second envoi.
Réception, offre et fermeture appliquent chacune une barrière à l'unité.
Le type du résultat distingue la paire, la somme et l'unité.

Dans la lecture graduée de cet exemple, chaque extrémité a une demande de un.
Deux envois successifs à droite consomment des extrémités distinctes obtenues par continuation.
Additionner les demandes des deux branches compterait deux fois un choix exclusif.
La règle {sc}[Send] de {num "eq:regles-couche2"}[] concerne une boîte aux lettres.
Passer du terme de GV au jugement effectif sur les canaux exige des règles pour ces continuations.

Honda introduit les types de session {cite "hondaTypesDyadicInteraction1993"}[].
Honda, Vasconcelos et Kubo {cite "hondaLanguagePrimitives1998"}[] distinguent quatre réductions.
`Link` ouvre une session sur un canal privé, `Com` transmet des données et `Label` choisit une branche.
`Pass` transmet un canal de session à un autre processus. Cette opération définit la délégation dans leur calcul.
Leur règle de communication met les deux partenaires en présence.
Dans le profil asynchrone de K7PL, le dépôt et la consommation forment deux pas distincts.

Caires et Pfenning en donnent une lecture intuitionniste {cite "cairesSessionTypesIntuitionistic2010"}[].
Wadler développe le rapprochement avec la logique linéaire classique {cite "wadlerPropositionsSessions2012"}[].
K7PL vise la préservation des types et de la dualité par élaboration dans l'implication linéaire.
Chez Caires et Pfenning, le théorème 5.3 relie un pas du processus à la transformation de sa dérivation.
La préservation du typage en découle au théorème 5.6.
Le théorème 5.8 exige deux contextes vides, un canal offert de type unité et un processus actif.
Cette activité requiert un préfixe non répliqué exposé à restriction et composition parallèle près.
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

La condition de clôture du chapitre 1 motive l'emploi des constructions déjà disponibles.
L'objectif est d'élaborer `Send`, `Recv`, `select`, `offer` et `End` sans ajouter cinq primitives.
L'encodage doit expliciter les produits, les sommes et l'unité employés avec l'implication.

:::note
_Obligation ouverte._ Le résultat binaire de Jacobs sert de référence pour le fragment fini.
La grammaire {num "eq:grammaire-types"}[] admet aussi les familles étiquetées et trois modalités temporelles.
Il reste à relier la représentation des étiquettes, les indices d'usage et la disponibilité des continuations
aux règles de chaque extrémité, puis à vérifier la préservation des types et de la dualité.
:::

:::note
_Hypothèses abandonnées._ Deux formulations antérieures n'ont plus d'objet. La première voulait que _C_, restreinte aux
objets utilisés dans les protocoles, fût $`\ast`-autonome : formulation dont le quantificateur portait au surplus sur
les charges utiles, que la dualité laisse inchangées dans le fragment sans délégation. La seconde, qui l'avait
remplacée, munissait un squelette fini de duaux choisis. Il n'y a pas de squelette, seulement des flèches.
:::

Le choix entre exclusion de la délégation et transfert linéaire contrôlé reste ouvert.
Le fragment étudié ici se limite aux échanges de données sans extrémité de session.
La grammaire {num "eq:motifs-boite"}[] range $`\mathsf{Chan}\;S` parmi les valeurs.
La prémisse de {sc}[Send] dans {num "eq:regles-couche2"}[] compare le motif du message au type de la boîte.
Elle n'écarte pas explicitement une extrémité de session de la charge, y compris dans une paire.
La première variante demande un critère d'admissibilité des charges préservé par réduction.
La seconde doit décrire le transfert de l'usage, y compris pendant le transit du message,
et établir que l'émetteur ne conserve aucun droit concurrent sur l'extrémité transférée.

La localité des noms partagés pose une question distincte.
Dans le calcul intuitionniste de van den Heuvel et Pérez {cite "VAN-DEN-HEUVEL"}[],
un processus ne peut pas installer une réception répliquée sur un canal reçu.
Ce résultat laisse possibles certaines réceptions simples sur des canaux reçus.
La preuve de localité visée pour K7PL doit donc préciser les usages que la traduction autorise.

Le chapitre 4 (§{num "sec:c4-echelle-du-systeme"}[]) prévoit l'abandon par `Timeout` ou par le _circuit breaker_.
La grammaire des protocoles ci-dessus ne décrit pas cet échec.
Caires et Pérez {cite "cairesLinearityControlEffects2017"}[] traitent le non-déterminisme et l'abandon
dans une extension classique par deux modalités duales.
Leur théorème 3.2 établit la préservation des types. Le théorème 3.3 donne un pas pour un processus
bien typé dont le contexte linéaire est vide et qui expose une action au sens de leur prédicat `live`.
Le progrès et la fidélité des protocoles restent les objectifs de la comparaison.
K7PL retient la lecture intuitionniste pour viser la localité structurelle des noms partagés.
Le transfert de ces modalités et de leurs garanties à cette lecture reste à établir.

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
d'appel-retour {cite "castellanTwoSidesSame2019"}[].
Le graphe des sessions doit être acyclique.
Le contrôle d'une étiquette d'état en couche 1 porte sur la transition locale du protocole.
L'absence de cycle d'attente dépend du lien entre le graphe statique et les attentes observées pendant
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

Une extrémité duale peut porter le bon type d'envoi sans que l'émetteur ait encore produit le message.
Trois participants de types deux à deux duaux attendent chacun le suivant avant d'émettre vers le précédent.
Si les boîtes sont vides et qu'aucun autre pas n'est possible, ces attentes forment un cycle qui bloque.
La définition 11 de Horne {cite "horneSessionSubtypingMultiparty2020"}[] exige la fin réussie ou un pas
dans chaque état accessible. Son théorème 12 suppose la compatibilité multipartite et l'absence de course.

La fidélité de session et la sûreté de communication demandent de préserver les types au fil des échanges
{cite "thiemannLabeldependentSessionTypes"}[].
L'exclusion d'un tel cycle ne suffit pas à caractériser tout état sans transition.
Le transfert du critère de Horne exige de relier son alternative au cycle de vie des acteurs et aux entrées externes.

L'élimination des coupures fournit une voie pour les communications du fragment multiplicatif.
Les choix de protocole exigent aussi les cas additifs.
La recherche de preuve en logique linéaire intuitionniste {cite "ALLAIS-MCBRIDE"}[] et l'admissibilité de la
coupure paramétrée par les modes {cite "licataFibrationalFrameworkSubstructural2017"}[] ont des objets distincts.
L'étude des dépliages de graphes {cite "kidneyFormalisingGraphAlgorithms2025"}[] motive l'examen des exécutions.
Le lien entre le graphe statique et les transitions observées demeure à construire.

_Un fragment de comparaison._ Gardons une seule coupure, des choix binaires finis et la fin sans échange.
Le fournisseur choisit un chemin dans $`A ::= 1 \mid A\oplus A`. Le client offre les deux suites à chaque choix.
Leur composition offre un résultat de type unité en contexte vide.
Les règles de choix de Caires et Pfenning {cite "cairesSessionTypesIntuitionistic2010"}[] réduisent la coupure
à celle de la branche choisie. Le type résiduel est le sous-arbre correspondant.
Dans ce fragment, hors du couple inactif, les préfixes exposés sont toujours complémentaires.
La préservation et le progrès des théorèmes 5.6 et 5.8 se spécialisent à ces deux réductions.

Pour comparer ce témoin aux boîtes, séparons dépôt et lecture dans une file fiable en ordre d'arrivée.
La relation remet les étiquettes en file devant les choix encore à émettre et garde l'offre résiduelle du client.
Le dépôt conserve cette vue. La lecture effectue un pas synchrone.
En sens inverse, une étiquette déjà présente permet la lecture immédiate.
Si la file est vide, une place disponible permet le dépôt puis la lecture.
Le contrôle couvre les arbres de hauteur au plus deux et les capacités un et deux.
À capacité nulle sans rendez-vous, le premier dépôt échoue. Le témoin synchrone peut pourtant avancer.
Le passage aux règles de boîte du langage, à la fermeture observable et aux délais reste ouvert.

_Obligations de simulation._ Construire le graphe statique à partir des producteurs déclarés de chaque garde.
Dans un état atteint, relever indépendamment les occurrences manquantes après filtrage de la boîte.
Pour une jonction, distinguer les besoins simultanés des alternatives entre producteurs.
Une entrée externe suspend une réaction sans désigner nécessairement un acteur du réseau.
Une expiration activée ouvre un pas. Une échéance future exige encore une hypothèse sur l'horloge.
L'invariant doit couvrir les attentes initiales puis se conserver après chaque dépôt, retrait, sélection et expiration.
Pour conclure, relier tout blocage mutuel visé à une marche fermée non vide parmi ces attentes.

Une émission bloquée par manque de place attend un retrait. Cette attente inverse sort de la prémisse sur les messages.
Pour deux choix successifs et une seule place, le client attend d'abord le fournisseur.
Après le premier dépôt, le fournisseur attend le client. Leurs attentes ne sont jamais simultanées dans cet exemple.
Réunir les deux arêtes dans un graphe fixe rejette ce cas qui progresse.
Un graphe par phase demanderait de prouver la cohérence des changements de phase.
Un graphe fixe limité aux réceptions demanderait une preuve séparée de disponibilité des places.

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
Le jeton $`\mathrm{Lin}(\mathsf{SessionEndpoint})` impose un usage linéaire de l'extrémité.
Cette contrainte laisse à établir que la communication ou le traitement d'un `Timeout` peut avancer.

Le tri topologique ({num "thm:tri_topologique"}[]) porte sur le graphe statique.
Sous la prémisse (Sim), un cycle d'attente dynamique y induirait une marche fermée non vide.
L'acyclicité exclut donc ce cas. L'absence de blocage mutuel reste l'objectif.
Pour conclure, il manque la caractérisation des blocages visés par de tels cycles.
Une garde conjonctive peut attendre plusieurs occurrences et une entrée externe peut manquer.
Le typage de la boîte ne décrit pas à lui seul ces attentes.
:::

:::note
_Obligation ouverte._ La prémisse (Sim) reste à établir pour les règles effectives de {sc}[Guard] et de {sc}[Send],
les retraits, les types résiduels de boîte et `Timeout`.
La correspondance sur les choix finis ne couvre ni le cycle à trois participants ni les attentes de place en général.
:::
::::
La vérification du câblage statique vise une garantie de compilation sans détection dynamique de cycles.
Le diagnostic `ERR-ARC-001` concerne ce câblage.
Le graphe d'attente évolue avec les activations. Un contrôle des étiquettes locales ne remplace pas (Sim).
Une temporisation ajoute une transition dont le déclenchement et le coût doivent être justifiés.
Elle ne démontre pas à elle seule l'absence de blocage.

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
