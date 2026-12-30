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

#doc (Manual) "Axiomatique germinale" =>
%%%
file := "c1-axiomatique-germinale"
tag := "c1-axiomatique-germinale"
%%%

{label "sec:c1-axiomatique-germinale"}
{label "sec:c1-de-la-loi-distributive"}

La méthode suivie ici (poser un petit nombre de principes généraux, en dériver des règles simples, et garder une règle
générale toujours prête à arbitrer les cas que les règles particulières ne couvrent pas) n'est pas neuve, et son
précédent est industriel plutôt qu'académique. C'est celle dont APL2 a tiré sa syntaxe, en se donnant explicitement un
cadre pour ses extensions futures avant d'en avoir besoin {cite "brownDevelopmentAPL2Syntax1985"}[]. Ce que ce précédent
apporte n'est pas une caution mais une mise en garde utile : la valeur d'une telle méthode ne se mesure pas à l'élégance
du noyau, elle se mesure à ce qu'il advient de la dixième extension.

Trois choses méritent d'être dites de ces quatre postulats avant d'en donner l'expression, et toutes trois sont des
acquis possédés sans être revendiqués.

La première porte sur ce qu'un postulat _fait_. Les quatre sont présentés ci-dessus par ce qu'ils garantissent, et c'est
la moitié de leur travail. L'autre moitié est qu'ils _ferment des portes_, et l'histoire du langage fonctionnel le plus
regardé du domaine en donne la formule. Le plus grand bénéfice de la paresse, écrivent ses concepteurs, n'est pas la
paresse mais qu'elle les a gardés _purs_ {cite "hudakHistoryHaskellBeing2007"}[]. Un choix de conception vaut autant par
ce qu'il rend inécrivable que par ce qu'il promet, et les quatre postulats se lisent ainsi : ce ne sont pas quatre
promesses mais quatre portes fermées, dont les promesses sont la conséquence.

La deuxième porte sur ce que la gradation _dissout_. La même rétrospective note que le clivage strict/paresseux « est
devenu bien moins une décision tout-ou-rien » : Haskell y est arrivé par accrétion, au fil de vingt ans d'annotations
ajoutées une à une. K7PL n'y arrive pas, il _part_ de là : le grade d'usage donne le régime d'évaluation comme une
donnée du jugement plutôt que comme un défaut du langage assorti d'échappatoires. La différence n'est pas de résultat
mais d'ordre, et l'ordre décide de la métathéorie : ce qui est posé se démontre, ce qui est accrété se rattrape.

La troisième est un ancêtre plus ancien qu'on ne l'attendrait. Trois des quatre problèmes ouverts que Reynolds laissait
en 1970 à un langage sans types déclarés sont, dans le vocabulaire d'aujourd'hui, la dépendance des types aux valeurs,
la non-dissimulation du coût, et le déterminisme d'exécution : soit le lambda-Pi, P3 et P4
{cite "reynoldsGEDANKENSimpleTypeless1970"}[]. Et pour le deuxième, il ne se contente pas de poser le problème : il
_désigne_ les deux remèdes employés ici, la discipline sur les variables et l'annotation portée par le type.
Cinquante-six ans séparent l'énoncé de sa réalisation, et rien n'oblige à faire comme si le problème était neuf.

Un quatrième point relève du même registre et concerne l'adoption plutôt que la théorie. Les contrats d'interface de la
couche 1 passent volontiers pour un détail d'ingénierie~; ils sont davantage. Un langage qui vise un unikernel n'a pas
de langage hôte, donc pas de passerelle vers un écosystème existant : ces contrats sont ce qu'il a _à la place_, et donc
son facteur d'adoption tout entier. Le prix en est chiffré par l'histoire de Haskell, dont l'interface étrangère a
demandé une trentaine de pages de spécification, deux ans de travail et un éditeur pour aboutir, en prenant le C comme
dénominateur commun faute de mieux {cite "hudakHistoryHaskellBeing2007"}[]. Ce prix n'est pas encore payé~; il doit au
moins l'annoncer.

Les quatre postulats trouvent leur expression conjointe dans un unique jugement de typage, dont tout le reste vérifie
qu'il n'est qu'une instance ou une combinaison. Un choix de présentation y est fait : le contexte des canaux est fondu
dans le contexte linéaire $`\Delta` plutôt que tenu à part. Le jugement compte ainsi une composante de moins, et
communication et propriété relèvent d'un même principe de disjonction. Un lecteur venu de la littérature sur la
concurrence, où ce sont deux calculs distincts, doit reconnaître dans $`\Delta` une structure qui porte les deux rôles.

Dans la catégorie ambiante _C_, les objets sont les types et les programmes purs en sont les morphismes $`f : A \to B`.
Une donnée n'est, dès lors, jamais un élément global du terminal $`1` : c'est un élément généralisé, un morphisme
$`\Gamma \to T` évalué dans un contexte $`\Gamma` dont dépend son identité même : ce qui unifie sous une seule notion de
flèche ce que d'autres langages distinguent en valeurs et en fonctions. Par le principe dual, un acteur distribué est un
type défini comme une coalgèbre terminale $`\nu G` sur son espace d'état ; la construction de cette dualité
algèbre/coalgèbre fait l'objet du chapitre 2 (§{num "sec:c2-algebres-coalgebres-et-points"}[]).

Une conséquence de cette terminalité se tire ici, le chapitre 4 s'en servant sans y renvoyer. Que $`\nu G` soit
_terminale_ signifie que toute coalgèbre admet vers elle un unique morphisme ; deux états qui se comportent
identiquement (mêmes réponses aux mêmes messages, et récursivement) ont donc la même image, et sont par là
indiscernables. Or l'environnement d'un acteur n'interagit avec lui que par messages, c'est-à-dire à travers cette
image. Il en résulte que la structure interne d'un état n'est pas atteignable par les seules transitions de
communication définies dans ce modèle, car le vocabulaire d'interaction ne permet pas de la nommer. Cette encapsulation
est une propriété logique du modèle d'acteur. Elle ne démontre pas l'inaccessibilité physique de la mémoire ni le
confinement d'un composant natif arbitraire. L'isolation par types du chapitre 4 (§{num "sec:c4-echelle-du-systeme"}[])
vaut uniquement pour les accès décrits par les règles du modèle. Toute réalisation concrète doit établir la
correspondance des représentations et le respect des invariants sous son profil d'exécution ; le typage d'une interface
étrangère ne remplace pas une frontière dont l'efficacité est établie. L'unification de ces deux régimes (le calcul qui
termine et l'interaction qui perdure) s'opère en un unique point fixe minimal, le jugement :

::::formula (label := "eq:axiome-germinal") (kind := "equation")
```
\begin{equation}
\Delta \vdash_{\mathcal{G}} t : A \mid \mathcal{E}
\end{equation}
```
::::

qui se lit : sous le contexte $`\Delta`, dont les grades sont pris dans le porteur complet $`\mathcal{G}`, le terme $`t`
a le type $`A` et produit les effets $`\mathcal{E}`.

Deux points de lecture doivent accompagner cette équation, faute de quoi on lui comptera des composantes qu'elle n'a
pas. Ils sont arrêtés, et le reste du document s'y conforme.

_L'indice $`\mathcal{G}` n'est pas une composante du jugement._ Il désigne le porteur complet des grades en vigueur. Le
semi-anneau d'usage est $`\mathcal{R}`, et la question d'une structure algébrique homogène sur $`\mathcal{G}` reste
indépendante de cette notation. C'est un paramètre du système, non une donnée du jugement : deux dérivations ne
diffèrent jamais par leur $`\mathcal{G}`, et aucune règle ne le transforme. Il est écrit là où il éclaire : sur l'axiome
et sur les spécialisations par couche, qui restreignent le domaine des grades admissibles, et omis partout où il est
constant, ce qui est le cas dans tout jeu de règles. Un $`\vdash` nu et un $`\vdash_{\mathcal{G}}` dénotent donc le même
jugement.

_Il n'y a pas de composante de complexité._ Une version antérieure de ce dispositif en portait une, notée $`\mathcal{C}`
; elle a été répartie sur les composantes existantes, et le §{num "sec:c1-de-la-loi-distributive"}[] dit où. C'est ce
qui rend les contraintes de coût vérifiables plutôt qu'affirmées, et la répartition n'est licite qu'à une condition,
énoncée au même endroit.

Ce jugement porte _une seule zone de contexte_, quand la littérature en emploie couramment deux. La présentation usuelle
d'un calcul linéaire-non-linéaire sépare un contexte non restreint, traditionnellement noté $`\Gamma`, d'un contexte
linéaire noté $`\Delta` ; les deux zones y marquent, sur les contextes, l'adjonction entre fragment cartésien et
fragment linéaire. K7PL n'a pas besoin de cette séparation, parce que ses liaisons portent un grade : une liaison non
restreinte _est_ une liaison de grade $`\omega`, et la zone $`\Gamma` n'en serait que la présentation à part. On écrit
donc $`\Delta_{\omega}` là où l'usage écrirait $`\Gamma`, et l'adjonction se lit sur les grades plutôt que sur la
disposition des zones : le chapitre 2 (§{num "sec:c2-la-comonade-exponentielle-et"}[]) en construit le côté cartésien et
montre que la catégorie de co-Kleisli est ce que $`\Delta_{\omega}` dénote.

Cette économie n'est pas cosmétique : elle est ce qui permet de dire que le jugement porte trois composantes (ce que le
terme exige, ce qu'il est, ce qu'il produit) et non une liste dont la longueur devrait se justifier. Elle a un prix, à
nommer : un lecteur venu de la littérature linéaire-non-linéaire devra reconnaître dans $`\Delta_{\omega}` ce que ses
habitudes lui font chercher sous $`\Gamma`. Le symbole $`\Gamma` reste employé, mais au sens générique d'un contexte
quelconque dans une notation catégorique, jamais comme zone du jugement.

Chacune de ces trois composantes répond aux postulats précédents, sans qu'il faille chercher entre elles et eux une
correspondance terme à terme : les postulats sont un filtre d'évaluation, non une nomenclature dont le jugement serait
la table.

Trois objets demandent alors d'être construits, et ce ne sont pas tout à fait les trois composantes. Le type $`A` n'en
demande aucune : les types sont les objets de la catégorie ambiante, et le paragraphe qui précède l'a dit. Restent
$`\Delta`, le porteur complet $`\mathcal{G}` où ses grades sont pris,\net $`\mathcal{E}`. _Ce que le terme exige se
décompose ainsi en deux_ : quelles ressources il possède, et à quel régime il les emploie, et c'est cette décomposition,
et non une quatrième composante, que l'on rencontre lorsque le document énumère $`\Delta`, $`\mathcal{G}` et
$`\mathcal{E}`.

Deux postulats tirent ici en sens opposés, et mieux vaut le dire que le laisser découvrir. Le premier pose que tout
programme est un morphisme d'une catégorie ambiante, cadre où les objets ne sont déterminés qu'à isomorphisme près ;
celui-ci et les énoncés de représentation déterminent au contraire une disposition binaire. _Les garanties de
représentation de ce document ne sont donc pas invariantes par équivalence de types, et c'est délibéré_ : le premier
postulat fournit le vocabulaire de composition, celui-ci fixe ce que la machine doit rendre. Confondre les deux ferait
croire qu'une équivalence de types autorise un changement de disposition, ce qu'aucun énoncé de représentation n'admet.

: $`\Delta`

  _le contexte gradué_, où la modalité de chaque liaison est portée par son grade. Il couvre les trois fragments d'un seul
  tenant. Au grade $`\omega` (la partie notée $`\Delta_{\omega}`), les scalaires et les fonctions pures se copient
  librement, sans qu'aucune trace de cette duplication n'affecte la mémoire ; c'est la modalité `Unr` du chapitre 3,
  réalisée au chapitre 2 comme catégorie de co-Kleisli. Aux autres grades siègent les ressources qui ne se dupliquent pas
  librement : ressources uniques ou partageables et abandonnables sous condition. Les canaux y trouvent leur place sans
  qu'un contexte d'interaction séparé soit nécessaire. Un canal est une ressource de $`\Delta`, typée par un protocole de
  session (chapitre 3, §{num "sec:c3-les-contraintes-de-valeur"}[]) : linéaire pour un point d'accès exclusif
  $`\mathsf{Chan}(p)`, affine à contraction restreinte pour un point d'accès partagé $`\mathsf{SharedChan}(p)`.

  Ce mot de _canal_ recevra trois lectures, qui n'en font qu'une prise sous trois angles. Il désigne
  d'abord un _type_ : un protocole de session, avec ses émissions, ses réceptions et ses
  branchements (chapitre 3). Il désigne ensuite un _régime d'usage_ : le grade que porte la liaison,
  dont dépend s'il est exclusif ou partageable. Il désigne enfin, sous la traduction du chapitre 4
  (§{num "sec:c4-le-calcul-de-processus"}[]), un _canal du métalangage_ muni de sa sorte. Ces trois
  lectures se recouvrent : le type est ce que le protocole prescrit, le grade est ce que le contexte
  autorise, la sorte est l'image des deux dans le calcul cible. Un lecteur qui croirait à un
  glissement de sens entre les chapitres se tromperait ; c'est le même objet, décrit par sa forme,
  par son emploi, et par son image.

  Le partage se lit alors sans mécanisme supplémentaire. Un $`\mathsf{SharedChan}(p)` n'est pas une construction à part
  mais la même ressource à un grade admettant la contraction, et son image dans le métalangage est le service répliqué
  $`!x(y).P` : celui-là même par lequel une capacité de lecture se traduit. Le partage d'un canal et le partage d'une
  région relèvent donc du même geste, ce que le chapitre 3 obtient pour la mémoire par l'image cartésienne de la région.
  Un motif de jonction $`x(u) \mid y(v) \triangleright P` requiert deux occurrences disponibles ensemble.
  La cible de typage représente leur consommation atomique par le produit tensoriel $`x \otimes y` dans $`\Delta`.
  Un marquage de réseau de Petri compte des jetons par place. Un tir retire ensemble les jetons requis
  et dépose ceux de la sortie {cite "nielsenPetriNets1981"}[]. Les places subsistent.
  Compter les messages par canal oublie leurs identités. Le tenseur seul ne décide ni de la sélection ni du tir.
  Établir la correspondance demande de préserver le retrait, les liaisons et les dépendances causales.
  Cette lecture rejoint l'étude de la concurrence vraie {cite "prattTransitionCancellationConcurrency2003"}[].
  Sur des réseaux colorés, un langage concurrent d'ordre supérieur à état partagé reçoit une interprétation
  compositionnelle adéquate {cite "castellanGeometryCausalityMultitoken2023"}[].
  Le chapitre 4 (§{num "sec:c4-echelle-du-systeme"}[]) examine le cas de K7PL et la cible par anneaux sans verrou.

: $`\mathcal{G}`

  _le porteur des annotations de grades de ressource_, au sens de _Granule_ {cite "orchardQuantitativeProgramReasoning2019"}[] :
  des constantes (taille de tampon, profondeur de pile, nombre d'itérations) qui statifient
  l'allocation, conformément à P3. Leur système de contraintes est construit au chapitre 3
  (§{num "sec:c3-le-systeme-gradue"}[]), leur réalisation physique au chapitre 4, leur vérification
  par un solveur au chapitre 6. Un grade particulier se note $`r` et vit dans $`\mathcal{G}` ;
  $`\mathcal{R}` désigne uniquement le semi-anneau d'usage, et $`\mathcal{G}` le porteur du grade complet.

  Un point de statut doit être fixé ici, sous peine d'un contresens que la suite rendrait coûteux.
  Le grade porte aujourd'hui quatre composantes (usage, monotonie, niveau de confidentialité,
  budget) et ce nombre n'est _pas_ un postulat. Les postulats se posent et ne se révisent pas ; le
  grade, lui, se construit au regard des postulats, et il évolue au gré de ce que la recherche
  établit et de ce que les théories antérieures livrent. Une composante nouvelle n'est donc pas une
  entorse à justifier, mais l'usage normal d'un objet ouvert.

  Reste à dire à quelles conditions, faute de quoi l'ouverture se lirait comme une licence.
  Elles sont au nombre de quatre. La composante doit être une _structure ordonnée_. Ses opérations
  propres doivent se définir sur son facteur ; l'ordre du produit est pris point par point {cite "mannucciResourceBoundedTypeTheory2025"}[]. Si la
  composante participe à une mise à l'échelle, elle doit en outre porter une _action précisément
  typée_ du scalaire utilisé par K7PL ; une composante d'ordre pur peut au contraire recevoir l'action
  triviale, si cette identité est celle requise par les règles. Enfin, la composante doit se placer
  dans l'une des trois strates du critère ci-après (coeffet, effet ou raffinement), une composante
  de grade étant un coeffet et se projetant donc sur $`\Delta`.

  Cette quatrième condition n'est pas une formalité. Le porteur actuel met en regard un semi-anneau
  d'usage $`\mathcal{R}=\mathbb{Q}_{\geq0}\cup\{\omega\}` et un budget $`\mathcal{B}=\mathbb{N}_\infty`.
  Leur produit ne fournit pas automatiquement une action de $`\mathcal{U}` sur $`\mathcal{B}`, en
  particulier pour les scalaires rationnels. La notation $`r\cdot\Delta` utilisée par les règles
  reste donc conditionnelle à une définition d'action ou à une restriction de domaine explicitement
  démontrée.

  Sous ces conditions, le produit peut hériter des structures requises facteur par facteur, mais
  aucune loi de comonade graduée ne doit être réputée acquise avant d'avoir vérifié l'action sur
  chaque facteur qui y participe {cite "liepeltSameCoeffectDifferent2026"}[]. Le procédé a d'ailleurs
  été pratiqué avant d'être énoncé : la confidentialité est une composante ajoutée après coup, et le
  §{num "sec:c1-postulats"}[] conclut qu'elle « n'ajoute rien à l'appareil »
  {cite "choudhuryDependentDependencyCalculus2022"}[].
  Une conséquence de notation en découle, réglée ici plutôt que laissée à chaque chapitre. Écrire
  les composantes d'un grade sur chaque liaison est lourd, et beaucoup de liaisons n'en contraignent
  qu'une. L'_élision_ est donc autorisée : une composante non écrite prend la valeur qui n'impose
  aucune contrainte : $`\omega` pour l'usage, la marque discrète pour la monotonie, le niveau public
  pour la confidentialité. La liaison porte alors le grade complet ; seule son écriture l'abrège, et
  rien de la structure n'est touché. Le précédent est dans P2 (§{num "sec:c1-postulats"}[]), qui
  donne déjà un grade _nul_ (une valeur, non une absence) aux variables sans signification de
  ressource.

  Une composante est exclue de cette permission, et l'exclusion est de sûreté. La valeur permissive
  du _budget_ est l'infini, c'est-à-dire une allocation non bornée : élider le budget d'une liaison
  qui alloue reviendrait à dissimuler un coût par convention, ce que P3 interdit nommément. Le
  budget s'écrit donc toujours dès qu'une liaison alloue, et il ne s'élide que là où il vaut zéro :
  pour les indices, les paramètres fantômes et les bornes, qui n'allouent rien. Une dernière
  obligation accompagne le tout, et relève d'un dispositif que le chapitre 6 possède déjà. La
  convention d'élision appartient à la signification du programme, donc à la version de schéma de
  l'artefact, faute de quoi un rejeu bit à bit (P4) reposerait sur un accord tacite entre deux
  versions du compilateur.

  Ce que l'élision ne fait pas se dit aussi, la confusion serait coûteuse. Élider une composante
  n'est pas la _restreindre_ à une algèbre plus petite. Restreindre est une opération de structure
  et non d'écriture : elle produit un autre _mode_ au sens du chapitre 3
  (§{num "sec:c3-le-systeme-gradue"}[]), et il y en a trois ($`\text{Lin}`, $`\text{Aff}`,
  $`\text{Unr}`) reliés par une chaîne de morphismes. La construction en engendre quatre ; K7PL en
  instancie trois, et l'ordre de ces trois est le fragment totalement ordonné du treillis que les
  quatre forment. Il n'en ouvre pas davantage. Le motif est chiffrable : l'addition point par point
  des contextes suppose les mêmes facteurs des deux côtés, et les jointures dont dépend la cohérence
  de la subsomption (§{num "sec:g-regles"}[], théorème {num "thm:coherence_subsomption"}[]) ne sont pas garanties
  entre modes quelconques. Un besoin nouveau se satisferait par un mode _nommé_, avec son morphisme
  vers les trois autres, et non par l'ouverture d'un treillis.

  Le prix, en revanche, doit être dit avec le critère, car un critère qui n'énonce que ce qui est
  permis fait croire l'extension gratuite. Elle est _sans preuve nouvelle_, ce qui n'est pas la même
  chose. Un produit de structures ordonnées est plus large que l'ensemble des grades qu'un programme
  peut former. Chaque facteur ajouté élargit la région des grades bien formés mais non dérivables,
  que le vérificateur doit signaler comme tels plutôt que d'échouer plus loin sur une unification
  sans issue. Une dernière mise en garde sépare deux choses que le mot « paramétrer » confond
  volontiers. Une composante de grade est une coordonnée du produit et relève de ce qui précède. Une
  donnée de _mode_ (au rang de l'idéal de contraction ou du booléen d'affaiblissement du chapitre 3
  (§{num "sec:c3-le-systeme-gradue"}[])) n'en relève pas, les opérations point par point n'ayant
  rien à dire d'une règle structurelle.

: $`\mathcal{E}`

  _Les effets._ Une opération donne un nœud du calcul.
  Pour la syntaxe libre finie, l'algèbre initiale porte les arbres entiers.
  Le gestionnaire fournit une interprétation, le traitement induit le morphisme
  (§{num "sec:c2-algebres-coalgebres-et-points"}[]).

  K7PL veut distinguer deux journaux qui diffèrent par l'ordre des événements.
  Une _quantale d'effets_ au sens de Gordon admet des jointures et des produits partiels
  {cite "gordonPolymorphicIterableSequential2021"}[].
  K7PL vise une structure complète pour les suprema employés dans l'itération infinie.
  Cette exigence supplémentaire demande une construction sur les effets retenus.
  L'absence d'effet donne l'unité du séquencement. Sa position dans l'ordre reste à justifier.

  Une opération à portée sépare le calcul délimité de sa suite.
  Les théories algébriques paramétrées représentent les portées par des ressources
  {cite "lindleyScopedEffectsParameterized2024"}[], {cite "matacheScopedEffectsScoped2025"}[].
  Une élaboration directe peut lier le client à l'implantation de l'opération.
  Les _hefty algebras_ séparent la signature d'ordre supérieur des clauses de son élaboration
  {cite "vanderrestHeftyAlgebrasModular2025"}[].
  Leur transfert à la couche 2 exige de suivre la portée des captures et le coût de chaque clause.
  La résolution des noms ne fournit pas cette interface.

  _Capturer et reprendre._ Le μ de Parigot lie un nom de continuation {cite "parigotLambdaMuCalculus1992"}[].
  Dans le calcul $`\bar\lambda\mu\tilde\mu`, une commande confronte un terme à un contexte.
  Les deux orientations de la paire critique entre $`\mu` et $`\tilde\mu` distinguent appel par nom et par valeur
  {cite "curienDualityComputation2000"}[].
  Cette priorité de réduction laisse ouverte la question du nombre de reprises.

  Avec _shift_ et _reset_, la capture s'arrête au délimiteur le plus proche {cite "danvyAbstractingControl1990"}[].
  Reprendre le contexte capturé rétablit une délimitation {cite "biernackaOperationalFoundation2005"}[].
  Dans $`\mathrm{reset}(1+\mathrm{shift}\ k.\,(k\,2+k\,3))`, les deux appels donnent trois et quatre.
  Le contexte extérieur à _reset_ reçoit sept une seule fois.
  Ces présentations classiques ne portent pas de compteur résiduel par capture.

  K7PL exclut les reprises multiples d'une même continuation.
  Deux exécutions du bloc de {sc}[Sc] peuvent en revanche créer deux captures distinctes.
  Chaque exécution demande alors de justifier la provenance des ressources qu'elle consomme.
  Partager une cellule initialement nulle entre deux reprises qui l'incrémentent donne un puis deux.
  Recréer la cellule à chaque exécution donne deux fois un.

  Le premier cas met en défaut la conservation sans condition d'une assertion exclusive sur la cellule
  {cite "devilhenaSeparationLogicEffect2021"}[].
  Une restriction aux assertions persistantes demanderait de délimiter le fragment où la copie est valide.
  La linéarité du contrôle relie les usages de la continuation à ceux des ressources capturées
  {cite "tangSoundlyHandlingLinearity2024"}[].
  Le billet de conception {cite "jakefecherAlgebraicEffectsOwnership2024"}[] illustre le risque de double déplacement.

  _Comparaison propre à K7PL._ Soit $`q` le nombre de reprises encore disponibles pour une capture.
  Une demande à zéro échoue. Chaque reprise décrémente $`q` avant de rendre le contrôle au calcul.
  Une borne autorise une sortie avec un reste positif. Un compte exact impose un reste nul.
  Au grade deux, les deux lectures admettent les deux appels de l'exemple sur les entiers.
  Seule la borne autorise de s'arrêter après le premier. Au grade un, le second échoue dans les deux lectures.

  Ce gestionnaire expérimental dépasse la frontière retenue dès qu'il reprend deux fois la même capture.
  En couche 1, abandonner la suite exige de rendre compte de toute ressource linéaire en suspens.
  En couche 2, une capture affine tolère zéro ou une reprise. La productivité reste à établir séparément.
  La couche 3 reste pure et terminante. Le typage de la capture et la préservation du compte restent à établir.
  Le compteur local ne détermine ni le coût de la reprise ni la fidélité du journal après une panne.

  Reste à dire comment cette algèbre communique avec celle du contexte. La structure qui en décide
  est une _loi distributive graduée_ {cite "gaboardiCombiningEffectsCoeffects2016"}[],
  transformation naturelle
  $`\lambda_{r,\varepsilon} : !_r\,T_\varepsilon \Rightarrow T_{\Phi_{\mathrm{dist}}(r,\varepsilon)}\,!_{\Psi_{\mathrm{grade}}(r,\varepsilon)}`
  dont deux composantes portent le contenu : $`\Phi_{\mathrm{dist}}` décrit la transformation d'effet au niveau de la loi distributive graduée ; $`\Psi_{\mathrm{grade}}` décrit le grade transformé par cette loi. Ce sont des interfaces de niveau grade, indexées par (r, ε), et non les opérations de contexte qui apparaissent ensuite dans $`\Delta_1\boxtimes_\varepsilon\Delta_2`. Cette distinction de signatures est obligatoire : le relèvement liaison par liaison et la compatibilité entre la loi distributive et la composition des contextes doivent être démontrés, et ne sont pas impliqués par le partage des lettres φ ou ψ dans les notes historiques. K7PL n'identifie pas automatiquement ces objets. K7PL les pose ainsi.

  Une remarque sur la _force_ de cette structure, car elle en emploie moins qu'elle n'en déclare.
  Une quantale est complète, donc distributive sur les bornes supérieures _infinies_. Ce dont on se
  sert est la composition d'un effet le long d'une _suite_ finie d'opérations. La condition qui
  gouverne ce passage est connue et caractérisée : la fonction de transition d'un automate valué
  s'étend aux mots si et seulement si la multiplication distribue sur les bornes supérieures
  _finies_, c'est-à-dire si la structure est un monoïde ordonné par treillis {cite "liFuzzyFiniteAutomata2005"}[].
  Le cas fini ne justifie donc pas le passage au supremum de toutes les puissances.

: $`\varphi`

  il répond à une intuition simple et la formalise : _exécuter $`n` fois un calcul dont l'effet est
  $`\varepsilon` produit l'effet $`\varepsilon` répété $`n` fois_. L'itération se fait dans la
  quantale ($`\varepsilon^n`, et non $`n\cdot\varepsilon`, l'ordre du séquencement étant préservé)
  et sur le facteur temporel par multiplication, $`n` exécutions d'un calcul de $`k` pas coûtant
  $`n\,k` pas.

  _Répétition effective._ La transformation d'effet associée à une multiplicité effective n est notée φ_n : elle répète l'effet dans la quantale et multiplie sa famille temporelle lorsque le calcul est effectivement répété n fois. Elle ne se déduit pas de la coordonnée d'usage u. En particulier, un usage rationnel n'autorise pas une opération φ_u, et aucune multiplication du grade complet n'est impliquée. La relation entre φ_n et la composante Φ_dist de la loi distributive graduée n'est établie que dans les cas et sous les hypothèses explicitement démontrés ; elle ne découle pas de l'indexation complète r. Le cas n = ω et les lois de compatibilité avec la consommation sont limités aux domaines et hypothèses explicitement posés ; ils ne constituent pas une loi générale de substitution.

  Le multiplicateur demande d'être nommé pour ce qu'il est, car deux grandeurs se confondaient ici
  et ne sont pas la même. Le _grade d'usage_ $`u` d'une liaison dit combien de fois une ressource
  est employée ; la _multiplicité d'exécution_ $`n` d'un calcul dit combien de fois ce calcul est
  lancé. Le combinateur de contrôle détermine $`n`.
  Une répétition effective multiplie les demandes de chaque exécution identique.
  Un coût admissible ne donne aucun droit de recopier une capture linéaire.
  Une nouvelle exécution peut recevoir une ressource fraîche, à charge de justifier son origine.
  La composante de niveau agit
  d'une autre manière : elle n'itère pas l'effet, elle l'_étiquette_. Un calcul de niveau $`\ell`
  produit un effet observable au niveau $`\ell`, ce qui est le versant d'intégrité de la dualité du
  chapitre 2 (§{num "sec:c2-adjonctions-et-enrichissement"}[]) : la confidentialité contraignant ce
  qu'on lit, l'intégrité ce qu'on écrit. La composante de monotonie n'agit pas : elle contraint les
  fonctions, non les effets.

: $`\psi`

  L'opération de contexte ψ agit sur un contexte entier. Elle se distingue de $`\Psi_{\mathrm{grade}}`, interface au niveau grade dans la loi distributive. Dans le contexte, ψ laisse inchangées les composantes d'usage, de monotonie et de niveau ; sa composante budgétaire utilise le coût de l'effet. La famille temporelle normative est κ : ℒ → (ℕ∞ × ℕ∞), et $`\mathrm{Cost}_{\mathrm{Budget}}(\kappa)` est désormais une fonction totale, définie en C2 par $`\max(W(\kappa), D(\kappa))` sous la convention $`\sup \emptyset = 0`. L'arithmétique de budget s'écrit $`\beta \ominus \mathrm{Cost}_{\mathrm{Budget}}(\kappa)`, avec la soustraction tronquée globale de C2 étendue à tout $`\mathbb{N}_\infty`, notamment $`\omega \ominus \omega = \omega`.

Le domaine de ψ n'est pas défini par celui de $`\mathrm{Consume}`. ψ peut être définie structurellement même si le
budget ne couvre pas le coût ; cette définissabilité ne rend toutefois pas la traversée autorisée. $`\mathrm{Adm}(\beta,
\kappa)` exprime séparément la couverture du coût, et $`\mathrm{Consume}(\beta, \kappa)` n'est disponible que lorsque
$`\mathrm{Adm}` est satisfaite. Une règle qui compose des contextes doit donc vérifier explicitement l'admissibilité des
liaisons traversées, indépendamment de la compatibilité structurelle qui rend ψ définie. La seule valeur temporelle
imputée au budget d'exécution est $`\mathrm{Cost}_{\mathrm{Budget}}(\kappa)` ; aucune coordonnée de grade n'est
implicitement mise à l'échelle.

Ces appariements se lisent mieux rassemblés, et ils sont peu nombreux.

::::k7table (label := "tab:phi-psi") (align := "Z{0.97}lZ{1.17}Z{0.86}")
:::caption
Action de chaque composante du grade sur chaque composante de l'effet
:::

:::table +header
* * Composante du grade
  * sur $`\mathcal{E}_0`
  * sur $`(\mathbb{N}_\infty\times\mathbb{N}_\infty)^{\mathcal L}`
  * sens de ψ
* * répétition effective n, distincte de l'usage u
  * itération $`\varphi_n(\varepsilon)`
  * multiplication de la famille temporelle par n
  * traverse inchangé pour la coordonnée d'usage
* * niveau $`\ell`
  * étiquetage par $`\ell`
  * étiquetage par $`\ell`
  * traverse inchangé
* * monotonie $`m`
  * —
  * —
  * traverse inchangé
* * budget $`\beta`
  * —
  * —
  * $`\beta \ominus \mathrm{Cost}_{\mathrm{Budget}}(\kappa)`, arithmétique totale ; l'admissibilité du franchissement est distincte, portée par $`\mathrm{Adm}`
:::
::::

Il reste à dire ce que $`\varphi` et $`\psi` font d'un contexte, car les règles composent des contextes et non des
grades isolés. Pour deux contextes $`\Delta_1` et $`\Delta_2` dont le second est traversé par un effet $`\varepsilon`,
on pose

::::formula (label := "eq:boxtimes") (kind := "formule")
```
\begin{equation*}
\Delta_1 \boxtimes_{\varepsilon} \Delta_2 \;=\; \Delta_1 \;+\; \psi(\Delta_2, \varepsilon)
\end{equation*}
```

:::caption
La composition de contextes, définie à partir des deux fonctions de la loi distributive
:::
::::

où l'addition est celle des grades, composante par composante, et où ψ agit liaison par liaison. La compatibilité
structurelle des liaisons est une condition de définissabilité de ψ ; le budget ne fait pas partie de cette condition.
Le domaine de la composition de contextes est toutefois partiel : en plus de la définissabilité de ψ et de la
compatibilité des clés/types pour l'addition, chaque budget traversé doit satisfaire $`\mathrm{Adm}(\beta,
\kappa(\varepsilon))`. L'absence d'admissibilité interdit la règle de composition ; elle ne doit pas être encodée en
faisant passer la soustraction ou $`\mathrm{Cost}_{\mathrm{Budget}}` pour des fonctions partielles. L'associativité est
revendiquée seulement sur le domaine où toutes les compositions successives sont définies, et ses conditions doivent
être vérifiées.

La séparation entre les interfaces de loi distributive et le relèvement de contexte répond à une question que le
chapitre 2 avait laissée ouverte. Les deux fonctions ne mêlent jamais deux composantes du grade entre elles : chacune
apparie _une_ composante du grade à _une_ composante de l'effet, et la plupart des paires sont sans interaction. La loi
se décompose donc en un produit de lois élémentaires, une par paire agissante. Cela répond par l'affirmative à la
question de savoir si une loi définie facteur par facteur se recolle sur le produit : elle s'y recolle parce qu'elle n'a
jamais été autre chose qu'un produit. Une cellule de la table {num "tab:phi-psi"}[] mérite d'être signalée : celle qui
apparie le niveau et le temps. Qu'un $`\mathbf{tick}` soit étiqueté par le niveau du calcul qui le produit est ce qui
rend le canal temporel énonçable, et c'est là que la preuve de non-interférence devra travailler.

De cette quantale découle une opération d'_itération_ induite, qui donne son annotation d'effet à un flux coinductif de
couche 2 (chapitre 4, §{num "sec:c4-echelle-locale"}[]) et son critère à la Phase 5 du compilateur (chapitre 6,
§{num "sec:c6-le-processus-de-compilation"}[]) : sans elle, une boucle n'aurait pas d'effet calculable. Leur intégration
au système de types et leur composition sans pile de monades sont traitées au chapitre 3
(§{num "sec:c3-structures-ouvertes-effets-et"}[]) ; leur résorption statique par _inlining_, au chapitre 6.

Ce jugement ne porte pas de composante de coût, et ce point demande à être justifié, car les contraintes de complexité
sont une exigence de ce langage et non un ornement. Elles y sont, mais réparties, et c'est cette répartition qui les
rend vérifiables plutôt qu'affirmées. C'est ici que se lit ce qu'est devenue la composante $`\mathcal{C}` des versions
antérieures, et à quelle condition sa disparition est légitime.

Une borne de coût met en jeu trois choses distinctes que rassembler dans une même composante confondait. Il y a ce que
l'exécution _consomme_, le temps qui passe et la mémoire prise. Il y a ce que le terme _exige_ de son environnement, un
budget et une échéance à tenir. Et il y a la _proposition_ selon laquelle la première quantité reste sous la seconde.
Les deux premières sont des grandeurs, la troisième est un énoncé sur elles. K7PL loge chacune là où elle appartient. La
consommation est un effet, inscrite dans $`\mathcal{E}` sous la forme d'une opération $`\mathbf{tick}` dont l'occurrence
marque l'écoulement ; le budget est une exigence de contexte, inscrite dans $`\mathcal{G}` au même titre que l'usage ;
et la proposition est un _raffinement_, déchargée par le solveur du chapitre 6 comme le sont les contraintes de valeur
du chapitre 3.

Un mot sur la manière dont le temps habite $`\mathcal{E}`, car deux formes étaient concevables et l'une d'elles n'est
pas praticable. On pourrait vouloir loger $`\mathbf{tick}` _à l'intérieur_ de l'algèbre des effets. L'y loger
demanderait d'y trouver une partie commutative (le temps s'additionne sans égard à l'ordre, quand les effets se
séquencent) et de caractériser le centre d'une
structure qui n'a pas été construite pour cela. K7PL prend l'autre voie, qui est celle qu'emploie la
littérature dès que plusieurs dimensions de coût coexistent : $`\mathcal{E}` est un _produit_, $`\mathcal{E}_0 \times
(\mathbb{N}_\infty \times \mathbb{N}_\infty)^{\mathcal L}`, dont le premier facteur garde le produit non commutatif du
séquencement et dont le second est une famille de couples _travail/profondeur_, l'ordre et les opérations se prenant
niveau par niveau {cite "mannucciResourceBoundedTypeTheory2025"}[]. Les deux lois ne se rencontrent jamais, puisqu'elles
n'opèrent pas sur la même composante. Qu'une opération donnée porte une étiquette dans chaque facteur ne rend pas le
produit moins direct : cela fixe seulement où elle se situe dans l'un et dans l'autre.

Une distinction manque encore, et son absence confondrait un théorème avec une obligation. Entre ce que l'exécution
consomme et ce que le budget alloue s'intercale une troisième grandeur : la _borne synthétisée_, celle que les règles de
typage calculent. Trois niveaux se lisent donc sur un jugement (le budget, qui est ce qu'on accorde ; la borne, qui est
ce que le système déduit ; le coût, qui est ce qui advient) et deux inégalités les relient, de statuts différents
{cite "mannucciResourceBoundedTypeTheory2025"}[]. Que le coût reste sous la borne est un _théorème de correction_ du
système d'effets, à établir une fois pour toutes ; que la borne tienne dans le budget est une _obligation_, déchargée
programme par programme. Confondre les deux reviendrait à demander au solveur ce que la métathéorie doit fournir.

Une réserve accompagne ces trois niveaux et dit ce que le système _ne_ fait pas. Ce que l'appareil doit établir est une
_correction_ : le coût reste sous la borne, et la borne sous le budget. Caractériser une _classe de complexité_
demanderait en plus une *complétude* (que toute fonction de la classe soit typable), laquelle exige que le langage
d'indices soit exactement aussi expressif que la classe. La logique linéaire bornée caractérise le temps polynomial
parce que ses indices _sont_ des polynômes, ni plus ni moins.

Le paysage compte trois positions, et ce document est hors des deux premières. La caractérisation _sans ressource_, où
la seule discipline sur les variables donne la classe sans aucune annotation, est complète pour le temps polynomial. La
caractérisation _prédicative_, qui stratifie les données par niveaux, en donne une autre
{cite "caporasoPredicativeApproachClassification2001"}[]. K7PL est la troisième : il annote, et son annotation ne borne
pas la classe. Ce n'est pas une position faible, c'est une position _autre_ : celle d'un langage qui veut qu'un
programme dise son coût, non d'un système qui veut prouver qu'aucun programme ne dépasse un coût.

Le point qui tranche est ailleurs, et il est simple : _dans K7PL le budget est déclaré, non borné par le système_. Un
programme qui annonce un budget démesuré et le consomme est bien typé. Le système de types borne donc chaque programme
par ce que ce programme annonce ; il ne borne pas la _classe_ des programmes typables. La gradation indexée n'y change
rien : elle permet à une borne de dépendre d'un indice de type (le nombre de $`\mathbf{tick}` d'un parcours dépend de la
longueur du tableau), ce qui étend ce qu'on peut dire sans restreindre ce qu'on peut écrire.

Ce qu'il en coûterait se nomme, car une distinction s'y cache que l'on confond aisément. _Dimensionner n'est pas payer._
K7PL dimensionne : l'arène est fixée au pire cas, calculé à la compilation, et chaque écriture y est en $`O(1)` : c'est
P3. Une méthode de paiement à la manière de LFPL fait tenir au programme un jeton par cellule allouée, de sorte qu'aucun
programme n'alloue plus qu'il n'a reçu. C'est cette seconde discipline, assortie d'une preuve par réalisabilité
{cite "atkeyPolynomialTimeDependent2024"}[], qui donne une classe. La première donne une garantie par programme, la
seconde une garantie sur l'ensemble des programmes. _K7PL prend la première et ne revendique pas la seconde._

Ce choix n'est pas propre à ce document, et le dire évite de le prendre pour un aveu : les systèmes gradués qui suivent
des coûts explicites l'énoncent comme leur position : viser des budgets explicites plutôt que des classes de complexité.
La réserve ci-dessus est donc la formulation honnête d'un choix de famille, non le constat d'un manque.

Ce que ce déplacement gagne se mesure à ce que la version antérieure de ce dispositif ne pouvait pas faire. Une
contrainte de complexité y était un prédicat portant sur une grandeur qu'aucun mécanisme ne tenait : le solveur
vérifiait un énoncé sur le temps sans que le système de types eût la moindre trace du temps. Rien ne pouvait donc être
dit du _flux_ de cette grandeur : ni qu'une durée dépend d'une donnée qu'elle ne devrait pas révéler, ni qu'une région
n'est pas bornée. Une fois la consommation portée par un effet, ces questions deviennent des questions de type. C'est le
même geste que celui du chapitre 2 pour la monotonie (§{num "sec:c2-adjonctions-et-enrichissement"}[]) : ce qui était
vérifié au cas par cas devient porté par la structure.

La répartition demande alors sa contrepartie, donnée ici plutôt que découverte dans une preuve. Loger le budget d'un
côté du jugement et le coût de l'autre n'est licite que si les deux moitiés _restent solidaires sous les opérations du
système_. Une seule opération menace cette solidarité : la mise à l'échelle, c'est-à-dire l'emploi répété d'un même
calcul. Si l'on multiplie une exigence sans multiplier l'effet qu'elle traverse, les deux moitiés dérivent, et une
composante séparée devrait les tenir ensemble : ce serait $`\mathcal{C}` reparaissant.

Cette condition est la _loi candidate de cohérence_ de $`\varphi` et $`\psi`. Elle ne pourra être quantifiée sur tout
grade $`r` qu'après définition du domaine d'action correspondant, et elle porte alors sur tout contexte $`\Delta` et
tout effet $`\varepsilon`, mettre à l'échelle après transport doit revenir à transporter après mise à l'échelle, l'effet
étant échelonné du même facteur. Elle est une obligation du §{num "sec:g-regles"}[] (théorème
{num "thm:coherence_axiome"}[]), là où le lemme de substitution, la relation logique et la traduction l'emploient l'une
après l'autre.

Cette loi n'ajoute rien à l'appareil : elle énonce une compatibilité entre deux fonctions déjà posées. Elle reste
cependant une loi candidate dont la portée dépend du support d'indexation et des actions retenues. Dans l'architecture
factorisée actuelle, les règles de mise à l'échelle contextuelle emploient d'abord $`\mathrm{Scale}_{\mathrm{Usage}}`,
tandis que les transformations d'effet sont traitées séparément. La loi générale n'est donc pas encore un résultat
fondamental acquis ; elle constitue l'interface de compatibilité à vérifier pour les constructions qui ré-invoquent
effectivement un calcul.

Un _coeffet_ décrit les exigences du terme envers son contexte {cite "petricekCoeffects2014"}[].
Un _effet_ décrit ce que l'exécution peut produire {cite "moggiNotionsComputationMonads1991"}[].
Une comonade graduée peut modéliser les premières et une monade graduée les seconds.
Les identifier aux structures induites par la même adjonction demande deux constructions et leurs lois.

Il en résulte une organisation à trois strates, qui remplace la lecture par composantes indépendantes. La _forme_ est
l'adjonction entre valeurs et calculs. La _structure_ est faite de deux modalités graduées, l'une sur le contexte et
l'autre sur le calcul : $`\mathcal{G}` gradue la première, $`\mathcal{E}` la seconde. Les _obligations_, enfin, sont les
raffinements : propositions portant sur ce que la structure tient, et déchargées plutôt que dérivées.

Cette organisation fournit un critère de placement dont ce document se servira à chaque extension. Toute construction
nouvelle contraint ce que le calcul _demande_, et c'est un coeffet ; ou ce qu'il _fait_, et c'est un effet ; ou elle
énonce une _proposition sur son résultat_, et c'est un raffinement. Trois réponses, trois domiciles, et aucune quatrième
place à inventer. La clôture qui en découle est _forte_ pour les données, dont la forme est fixée par les trois
composantes, et _faible_ pour les actions, qu'une extension peut composer sans s'y ranger tout à fait. C'est ce critère,
plus discriminant que la simple projection sur une liste de composantes, qui donne sa forme à la condition de clôture
énoncée ci-après.

Deux précisions doivent accompagner cette organisation, faute de quoi elle promettrait plus qu'elle ne tient. La
première porte sur l'_interaction_ des deux côtés. Poser une modalité graduée sur le contexte et une sur le calcul ne
dit rien de leur rapport, et leur juxtaposition ne le donne pas. Qu'un calcul exige deux fois une ressource _puis_
produise un effet soit ou non la même chose que l'inverse est une question à laquelle ni la comonade, ni la monade, ni
leur produit ne répondent. La structure qui y répond est une _loi distributive graduée_ entre les deux, dont la lecture
syntaxique est une théorie équationnelle {cite "gaboardiCombiningEffectsCoeffects2016"}[]. Le chapitre 3
(§{num "sec:c3-structures-ouvertes-effets-et"}[]) en tire les règles de composition, et ce document ne l'instancie pas
au-delà.

La seconde porte sur la nature de la gradation des effets, et elle corrige une facilité. Dès lors que le temps est un
effet, l'effet d'un terme _dépend de valeurs_ : le nombre de $`\mathbf{tick}` d'un parcours dépend de la longueur du
tableau parcouru, laquelle est un indice porté par le type. Une monade graduée ordinaire ne suffit pas à cela, et la
structure requise est une monade graduée _indexée_ : une famille de monades graduées indexée par la base, dont les
monoïdes de gradation sont eux-mêmes indexés {cite "kuraCategoryTheoreticFrameworkDependent2026"}[]. Ce n'est pas une
complication ajoutée mais la mise au jour d'une hypothèse que ce document employait sans l'avoir posée, et le cas type
qu'en donnent les auteurs est le sien : des vecteurs indexés par leur longueur, gradués sur les conaturels.

Une borne de coût n'a de valeur qu'à stratégie d'évaluation donnée. Le régime monadique ou comonadique n'est pas
également adapté à l'appel par valeur et à l'appel par nom {cite "CICEK"}[]. K7PL retient l'appel par poussée de valeur,
cadre dans lequel la sémantique des coûts effectueux se formule uniformément {cite "EFFCOST"}[] et où la strictesse
s'exprime comme un attribut de type de nature coeffectuelle {cite "sainatiTypingStrictness2026"}[].

Chez Levy, $`F \dashv U` relie valeurs et piles dans un modèle indexé par le contexte
{cite "levyAdjunctionModels2005"}[].
En contexte $`X`, une pile de $`F A` vers $`B` correspond à un calcul de type $`B` en contexte $`X \times A`.
Ce calcul correspond à son tour à une valeur de type $`U B` dans ce dernier contexte.
L'unité envoie $`x` sur $`\mathsf{thunk}(\mathsf{return}\;x)`.
La counité reçoit une suspension par le retour puis la force.
La sédimentation de cette adjonction requiert naturalité et identités triangulaires sur les contextes admis.

Torczon et ses coauteurs graduent le retour par la demande sur le résultat
{cite "torczonEffectsCoeffectsCallbypushvalue2024"}[].
Dans les règles du §{num "sec:g-regles"}[], l'indice de $`F_\varepsilon` est un effet.
La règle {sc}[Ret] porte l'effet neutre et {sc}[Let] lie le résultat à usage un.
La règle {sc}[Th] conserve le contexte et place l'effet latent sur $`U_\varepsilon`.
La règle {sc}[Fo] réactive cet effet, tandis que {sc}[Box] met les usages à l'échelle.
Transférer la correction conjointe publiée exige donc de relier deux disciplines de retour distinctes.

Downen et Ariola comparent des combinateurs de récursion et de corécursion primitives
{cite "downenClassicalCorecursionMechanics2023"}[].
L'appel par nom peut avantager la première, l'appel par valeur la seconde.
Ces écarts motivent une comparaison de coûts à stratégie fixée.
La couche 3 vise la terminaison et la couche 2 la productivité des flux.

Les énoncés d'usage dépendent eux aussi de la stratégie.
La propriété du pointeur
unique, tirée de la correction de ressource, est jugée raisonnable pour l'appel par nom et _moins raisonnable_ pour
l'appel par nécessité {cite "chirimarReferenceCountingComputational1996"}[]. L'analyse de cardinalité qui en est le
pendant moderne est prouvée correcte au regard d'une sémantique par nécessité {cite "sergeyModularHigherOrder2017"}[].
Or la couche 2 porte des flux paresseux. Les énoncés d'usage valent donc _par couche_, sous la stratégie que chacune
fixe (stricte en couches 1 et 3, par nécessité en couche 2), et non globalement.

Deux conséquences suivent. La suspension coinductive de la couche 2 devient un cas régulier, le
`yield` produisant une valeur suspendue, plutôt qu'une exception à une stratégie stricte. Et une
borne de coût se lit relativement à la polarité sous laquelle l'expression est compilée : la même expression n'a pas la
même borne dans les deux régimes.

Prenons $`\mathsf{thunk}(\mathsf{return}\;x)`, avec une seule capture.
Pour zéro, une et deux demandes sans partage, les usages de $`x` valent respectivement zéro, un et deux.
Le fragment linéaire admet seulement un, l'affine admet zéro et un, le cartésien admet les trois.
Ce filtre porte sur l'usage cumulé et laisse à vérifier le typage du client.
Former la suspension conserve la capture, même si le client ne la force jamais.
La réduction de $`\mathsf{force}(\mathsf{thunk}\;c)` à $`c` ne décrit aucune mise en mémoire du résultat.
En couche 2, justifier le partage impose de suivre la cellule, ses accès et les effets de la première demande.

Pédrot et Tabareau démontrent l'incompatibilité conjointe de trois hypothèses
{cite "pedrotFireTriangleHow2020"}[].
La substitution porte sur tout terme et l'élimination dépendante sur les booléens.
L'effet observable exige un contexte qui convertit les deux constantes en vrai et un autre terme booléen en faux.
La seule inscription d'un événement au journal ne fournit pas ce contexte.

La _thunkabilité_ d'un calcul $`t` exige pour toute fonction admissible $`f` l'égalité de conversion
$`\mathsf{let}\;x \leftarrow t\;\mathsf{in}\;f(\mathsf{thunk}(\mathsf{return}\;x)) \equiv f(\mathsf{thunk}\;t)`.
Fixer $`f` et quantifier sur les calculs donne leur notion de linéarité de la fonction.
Un grade un compte les usages sans établir cette égalité.
La substitution de valeurs de K7PL restreint la première hypothèse du théorème.
La cohérence reste à démontrer en contrôlant indices, motifs dépendants et conversions sous suspension.

Dans Effekt, les fonctions de seconde classe limitent l'échappement des capacités
{cite "brachthauserEffectsCapabilitiesEffect2020"}[].
Une suspension est une valeur et peut contenir une capacité.
La sûreté d'effet visée impose de contrôler la portée de cette capture jusqu'au dernier forçage.
Le passage explicite de capacités et l'élimination des abstractions de gestionnaires sur un fragment restreint
{cite "schusterCompilingEffectHandlers2020"}[] donnent deux points de comparaison pour l'abaissement
du §{num "sec:c6-le-processus-de-compilation"}[].
L'absence de surcoût reste à établir pour chaque fragment retenu.

Vákár distingue deux extensions dépendantes de CBPV {cite "vakarFrameworkDependentTypes2015"}[].
La forme simple couvre l'élimination faible des connecteurs positifs.
C'est le cas du filtrage à résultat commun indépendant du sujet examiné.
L'élimination forte en appel par nom et la traduction dépendante en appel par valeur motivent une extension
de Kleisli dépendante dans la seconde forme.
Selon les effets, l'exécution peut alors préciser le type du calcul et compromettre l'unicité du typage.
Un transfert à K7PL exige de comparer les conversions et le sous-typage dans les deux régimes.

Un dernier trait traverse le jugement tout entier et gagne à être énoncé une fois plutôt que redécouvert à chaque
chapitre. K7PL distingue deux _phases_ : celle de la compilation, où vivent les preuves, les indices, les paramètres
fantômes, les états de typestate et les grades eux-mêmes ; et celle de l'exécution, où ne subsiste que ce qui produit
une valeur observable.

De cette distinction découle la propriété dont dépend toute la fin du pipeline, la _non-interférence_ : le comportement
entrée-sortie d'un programme ne peut dépendre de ce qui appartient à la phase de compilation
{cite "niuCostawareLogicalFramework2022"}[]. C'est elle, et non une simple convention d'ingénierie, qui autorise la
Phase 10 du chapitre 6 à purger les blocs de spécification sans changer le programme. C'est elle aussi qui impose la
règle générale du §{num "sec:c3-les-contraintes-de-valeur"}[]) : aucun éliminateur ne discrimine sur un argument
appartenant à la phase de compilation. Les cinq mécanismes d'effacement que les chapitres suivants emploient (grades
effaçables, contraintes de valeur, typestate, existentielles, purge des spécifications) ne sont pas cinq dispositifs,
mais cinq usages de celui-ci.

Cette distinction n'est pas propre à K7PL : c'est une _modalité de nécessité_, dans la lecture par étagement où un terme
sous $`\Box` est du code disponible à la compilation plutôt qu'une valeur d'exécution. Les λ-calculs modaux qui la
formalisent sont nombreux et leur sémantique catégorique est établie de longue date
{cite "kavvosManyWorldsModal2016"}[]. K7PL n'en instancie aucun formellement (il retient la lecture, non l'appareil),
mais la non-interférence qu'il pose ici comme propriété y découle de la structure modale elle-même, ce qui indique par
où elle se démontrerait.

Ce jugement est le point fixe minimal de K7PL. Acteur, session, entité d'un système à composants, tableau, capacité ne
sont pas des primitives distinctes du langage. Ce sont des macro-expansions de ce même jugement, obtenues par
combinaison de ses trois composantes : $`\Delta` pour ce que le terme exige, à la fois quelles ressources il possède et
à quel grade il les emploie, $`A` pour ce qu'il est, $`\mathcal{E}` pour ce qu'il produit. Il s'ensuit une condition de
clôture : toute extension future du langage (nouveau grade, nouvel effet, nouveau protocole de session) doit se projeter
sur ces trois composantes sans en altérer la sémantique. Cette condition n'est pas une simple discipline de conception :
c'est le critère de cohérence auquel une extension se vérifie, et le partage à trois strates ci-dessus en donne la forme
opératoire : coeffet, effet, ou raffinement. Ce critère est _suffisant_ sous une condition, et il n'est _pas nécessaire_
; l'énoncer comme une équivalence, ainsi que ce document l'a longtemps fait, promettait plus qu'il ne tient.

Un second geste accompagne la condition de clôture et gouverne la manière dont ce langage obtient ses garanties. Il
mérite d'être nommé ici, faute de quoi chacun de ses emplois passerait pour une astuce locale.

Un cas est dit _inexprimable_ lorsque le terme qui le réaliserait n'admet aucune dérivation : non parce qu'une règle
l'interdit, mais parce qu'aucune règle ne le produit. La garantie est alors une propriété de la grammaire et du jeu de
règles, et non le résultat d'une vérification. Il n'y a rien à détecter, rien à surveiller à l'exécution, et rien qui
puisse être contourné : ce qui n'a pas de dérivation n'a pas d'exécution.

Ce geste se retrouve à quatre endroits de ce document, et chaque fois pour la même raison. La _duplication_ d'une
ressource linéaire est inexprimable, une contraction sur un grade unitaire n'ayant pas de dérivation (chapitre 4). La
_capture_ d'un nom par une macro l'est aussi, produire une occurrence hors de l'index de portée reçu n'étant pas typable
(chapitre 5). Le _franchissement_ d'une frontière de couche l'est par la discipline des délimiteurs. Et une _obligation
indécidable_ l'est parce que le langage des obligations ne permet pas de l'écrire, plutôt que parce qu'un vérificateur
la rejetterait (chapitre 4).

Les quatre se lisent comme un seul énoncé : dans la fibration des dérivations sur les termes, l'ensemble des morphismes
qui réaliseraient un tel cas est vide, $`\mathrm{Hom}(-,-) = \emptyset`, parce qu'une prémisse manque. Il s'ensuit une
obligation de présentation, qui n'est pas encore remplie : chaque famille de codes d'erreur du compilateur doit se
rattacher à la prémisse manquante qui la produit, de sorte que les familles actuelles se réduisent à quatre diagnostics,
un par mécanisme. La table qui les apparie reste à écrire.

La suffisance d'abord. Une extension qui se range dans l'une des trois strates s'exprime par composition et
tensorisation des morphismes existants, donc reste dans _C_ : c'est P1. Portant un grade, elle porte une borne
statique : c'est P3. Portant une contrainte de valeur indépendante de sa modalité, elle respecte P2 par construction.
Mais elle ne satisfait P4 qu'à une condition supplémentaire : un effet nouveau se projette bien sur $`\mathcal{E}` tout
en introduisant une source de non-déterminisme, si rien n'oblige à la journaliser. La projection sur les trois
composantes est donc suffisante _pourvu que tout effet non déterministe soit journalisé_, et cette clause appartient à
la condition de clôture plutôt qu'à P4 seul.

La nécessité, en revanche, ne tient pas, et un contre-exemple suffit à le montrer. Une extension probabiliste
attacherait à chaque terme un poids réel, au sens du chapitre 4 (§{num "sec:c4-echelle-du-systeme"}[]). Elle pourrait
satisfaire les quatre postulats sans se ranger dans aucune des trois strates : ce poids n'est ni une exigence de
contexte, ni un effet, ni une proposition sur un résultat. Une strate de plus serait requise, et l'axiome devrait être
révisé : ce que la clôture annonce, et non ce qu'elle interdit. Le critère délimite donc ce qui s'ajoute _sans
révision_, non ce qui reste admissible.

Sur une composante, la clôture est en outre acquise comme résultat : les types de K7PL étant des conteneurs indexés
(chapitre 2, §{num "sec:c2-adjonctions-et-enrichissement"}[]), un nombre fixe de constructeurs suffit à toute famille
strictement positive {cite "altenkirchIndexedContainers2009"}[].

La sédimentation organise la convergence des théories dont procède K7PL.
Son _équation fondamentale_ exprime deux engagements de conception.

$$`\mathrm{K7PL}\overset{\mathrm{cible}}{=}\mathrm{Sed}_{3,2,1}(\lambda_{\mathrm{lin,grad}}^{\mathrm{CBPV}})
\ \overset{\mathrm{cible}}{\hookrightarrow}\ \pi_{\mathrm{sessions}}+\mathrm{Join}`

$$`\mathcal T_S(P),s\models_{\mu}\varphi
\quad\overset{\mathrm{cible}}{\Longleftrightarrow}\quad
\mathcal T_C(\llbracket P\rrbracket),t\models_{\mu}\varphi`

La notation $`\mathrm{Sed}` désigne ici les trois restrictions du jugement germinal décrites ci-dessous.
L'appel par poussée de valeur distingue valeurs et calculs {cite "levyCallByPushValue1999"}[].
Les modes règlent les opérations structurelles. Les grades quantifient notamment la demande de ressources.
Les coeffets décrivent les exigences envers le contexte, les effets algébriques les opérations du calcul.
Leur articulation dans ce régime d'évaluation a un précédent {cite "torczonEffectsCoeffectsCallbypushvalue2024"}[].

La couche 3 cartésienne exige la pureté et la terminaison.
La couche 2 affine accueille les effets et exige la productivité des processus sous leurs hypothèses d'entrée.
La couche 1 linéaire stricte impose l'usage des ressources physiques selon leurs capacités.
La sédimentation demande de justifier le passage entre ces régimes et la conservation des garanties annoncées.

L'égalité vise la reconstruction de K7PL par sédimentation. La flèche précise l'inclusion visée.
Les deux demandent une justification pour chaque couche.
Le plongement doit respecter la composition et distinguer les comportements que distingue la source.
Le signe $`+` associe au calcul de processus les motifs de jonction. Il ne désigne pas le choix entre processus.
Le chapitre 4 (§{num "sec:c4-le-calcul-de-processus"}[]) examine les précédents et les conditions du plongement.

La seconde ligne concerne les systèmes de transitions source et cible, pour des états reliés $`s` et $`t`.
Elle vise la conservation et la réflexion des propriétés du fragment modal commun aux deux observations.
Le programme $`P`, sa traduction et les deux systèmes doivent partager une interprétation des actions observables.
Les pas internes peuvent invalider une formule qui compte les pas. Le choix du fragment est donc substantiel.
L'équation est une formulation propre à K7PL. Ces deux engagements restent à établir.

Le grade $`\omega` autorise la réutilisation. La pureté dépend aussi du domaine des effets.
L'application $`(\lambda x.c)\,v \longrightarrow c[v/x]` prend une valeur pour argument ({num "eq:reductions-pures"}[]).
Dans le fragment monomorphe réduit aux variables, à l'unité, aux paires, au retour, à l'abstraction et à
l'application, le calcul simplement typé à produits fournit un point de comparaison après effacement des usages.
L'étendre à la quantification de la grammaire {num "eq:grammaire-types"}[] demanderait un argument distinct.
Ni la normalisation ni la confluence du langage entier ne découlent de cette comparaison.

_Liaison et réduction._ Dans le calcul de référence, $`(\lambda x.M)\,N\to_\beta M[N/x]`.
La substitution remplace les occurrences libres de $`x`. Elle s'arrête sous un lieur de $`x`.
Sous $`\lambda y`, avec $`y\ne x` libre dans $`N`, on renomme d'abord le lieur en un nom frais.
Ainsi $`(\lambda x.\lambda y.x)\,y` donne $`\lambda z.y`, où $`y` reste libre.
La réduction complète passe sous les abstractions et dans les deux positions de l'application.

Pour les types simples à flèches, Loader {cite "loaderNotes1998"}[] distingue trois résultats.
Deux suites finies issues du même terme peuvent se rejoindre à renommage près (théorème 1.18 et §2.1).
Le typage se conserve par substitution puis par réduction (lemmes 2.7 et 2.9).
Toute suite de réductions d'un terme bien typé est finie (théorèmes 3.8 et 3.12).
La confluence seule laisse ouverte la possibilité d'une suite infinie.

La transcription en Lean sépare les deux arguments sur le fragment à flèches.
Pour la confluence, la réduction parallèle du chapitre _Confluence_ de {cite "wadlerPLFA2022"}[]
peut contracter ensemble plusieurs rédex d'un même terme.
Deux pas parallèles de même origine rejoignent le développement complet des rédex initiaux.
Le raisonnement s'étend aux suites finies et donne l'unicité de la forme normale si elle existe.
Ce parallélisme de preuve ne règle pas l'ordonnancement des branches de K7PL.

Pour la normalisation forte, on suit Girard {cite "girardProofsTypes1989"}[], chapitre 6.
Au type de base, un terme est réductible si toute suite de réductions est finie.
À la flèche $`A\to B`, il doit envoyer tout argument réductible en $`A` sur un terme réductible en $`B`.
La substitution de termes réductibles aux variables d'un terme bien typé donne un terme réductible.
Les variables le sont elles-mêmes. La substitution identité donne donc la réductibilité du terme initial.
Comme la réductibilité entraîne la normalisation forte à chaque type, ce terme admet une forme normale.
La seconde preuve de Loader, au théorème 3.12, suit un autre argument.

Le transfert à la couche 3 demande de justifier les produits, les grades et les constructions de calcul.
Une suite infinie de pas effacés échapperait à la normalisation du terme traduit.
Une preuve par traduction doit exclure cette possibilité en plus de simuler les pas visibles.

L'évaluation faible par valeur évalue la fonction puis l'argument et ne descend pas sous une abstraction.
Dans le fragment à flèches de {cite "wadlerPLFA2022"}[], chapitres _DeBruijn_ et _Properties_,
un terme clos bien typé est une valeur ou peut avancer. Chaque pas conserve son type.
Ce progrès et cette préservation excluent un blocage de typage.
Dans K7PL, {sc}[App] reçoit déjà une valeur. Une liaison séquence le calcul qui la produit.
La substitution doit multiplier les usages de l'argument par le grade du lieur.
L'effacement seul ne reflète ni les pas administratifs ni le partage entre deux branches.
La terminaison de la couche 3, la productivité de la couche 2 et le progrès du pool restent distincts.

_Trois observations du terme pur._ Sangiorgi et Xu {cite "sangiorgiTrees2018"}[], définition 2.1,
partent de la forme normale de tête $`\lambda \vec x.y\,M_1\ldots M_k`.
Les arbres de Böhm et de Lévy–Longo gardent cette tête et reprennent chaque argument comme sous-arbre.
On compare les arbres à renommage des lieurs près.
Sans forme normale de tête, l'arbre de Böhm vaut $`\bot`.
Celui de Lévy–Longo garde le nombre maximal d'abstractions de tête devant $`\bot`.
Si ce nombre est sans borne, il vaut $`\top`.

La bisimilarité de Lassen {cite "lassenEager2005"}[] observe les formes normales en appel par valeur.
On retient ici la définition 3 de Durier, Hirschkoff et Sangiorgi {cite "durierEager2022"}[], sans règle $`\eta`.
C'est la plus grande relation dont chaque paire satisfait l'un des cas suivants après évaluation faible.
Les deux termes divergent, rendent la même variable, ou rendent des abstractions de corps reliés à lieur commun.
Le dernier cas confronte $`E[x\,V]` et $`E'[x\,V']`, bloqués sur la même variable.
Il demande que $`V` et $`V'` soient reliées et que $`E[z]` et $`E'[z]` le soient pour $`z` frais.

Posons $`I=\lambda u.u`, $`D=\lambda x.x\,x` et $`\Omega=D\,D`.
Böhm identifie $`\Omega` et $`\lambda x.\Omega`. Lévy–Longo conserve le lieur et Lassen voit une valeur.
Les deux arbres identifient $`(\lambda z.I)\,\Omega` et $`I`.
Lassen rapproche le premier de $`\Omega`, car l'argument diverge.
Ces exemples non typés ne sont pas des programmes de couche 3.

Même sans divergence, comparons $`\lambda f.(\lambda z.I)(f\,I)` et $`\lambda f.I`.
Pour $`A=o\to o`, on prend $`I:A`, $`z:A` et $`f:A\to A`.
Les deux arbres coïncident. À l'ouverture des corps, Lassen distingue l'appel bloqué sur $`f` de la valeur $`I`.
Le corps ouvert ne décrit pas l'exécution d'un programme clos.

_Observation proposée pour la couche 3._ La terminaison seule ne sépare aucun programme de cette couche.
Pour le fragment pur à sommes binaires, posons $`B=\mathbf{1}\oplus\mathbf{1}`.
Deux calculs clos de même type sont reliés si, dans tout contexte pur à un trou qui les clôt au type
$`F_{\mathbf{1}}B` avec les mêmes budgets admis, ils ont le même ensemble d'étiquettes de résultat.
On observe $`i` quand l'évaluation atteint $`\mathsf{return}\;(\mathsf{inj}_i\,())`.
Cette observation propre à K7PL ne compare ni les coûts ni les journaux.

Comparons l'identité $`\lambda x.\mathsf{return}\;x` à la permutation des deux étiquettes.
La permutation analyse $`x` par {sc}[Case] et retourne dans la branche $`i` la valeur
$`\mathsf{inj}_{1-i}\,y`, où $`y` est la charge reçue. Les deux fonctions utilisent leur argument une fois.
Le contexte $`[\,]\;(\mathsf{inj}_1\,())` rend respectivement les étiquettes $`1` et $`0`.
Le test mobilise {sc}[Inj], {sc}[Case], {sc}[Ret], {sc}[Lam] et {sc}[App] avec effet neutre.
La compatibilité de cette observation avec l'effacement et la traduction concurrente reste à démontrer.

Le passage aux processus est une traduction à justifier. Les règles du §{num "sec:g-regles"}[] décrivent
l'usage des ressources, celles du §{num "sec:g-couche2"}[] ajoutent les opérations concurrentes de la source.
Le chapitre 4 (§{num "sec:c4-le-calcul-de-processus"}[]) propose pour cible un calcul de processus à sessions,
motifs de jonction et canaux d'effet. Une jonction y consomme ensemble plusieurs occurrences de messages.
L'analogie avec le tir d'une transition de réseau de Petri porte sur cette consommation, sans expliquer la
liaison des noms ni leur création.
La préservation du typage et la simulation restent ouvertes.
Les énoncés {num "thm:traduction_metalangage"}[] et {num "thm:simulation"}[] en précisent la portée.

L'ancrage du $`\lambda`-calcul retient la définissabilité effective étudiée par Church en 1936.
Cette filiation concerne le calcul des fonctions {cite "churchUnsolvableProblem1936"}[].
La mobilité des noms vient du $`\pi`-calcul de Milner, Parrow et Walker
{cite "milnerCalculusMobileProcessesI1992"}[] {cite "milnerCalculusMobileProcessesII1992"}[].
Les jonctions suivent Fournet et Gonthier {cite "fournetReflexiveCHAMJoincalculus1996"}[].
Le $`\mu`-calcul propositionnel de Kozen donne la logique des propriétés {cite "kozenPropositionalMuCalculus1983"}[].

Le fragment sans points fixes du μ-calcul comprend la logique modale de Hennessy-Milner. Sur des systèmes
image-finis, l'équivalence logique caractérise la bisimilarité forte pour les actions de Hennessy et Milner
{cite "hennessyAlgebraicLaws1985"}[]. Janin et Walukiewicz établissent que toute propriété définissable en logique
monadique du second ordre et invariante par bisimulation sur les systèmes de transition est exprimable en
μ-calcul propositionnel {cite "janinExpressiveCompleteness1996"}[]. Ce résultat borne l'expressivité du calcul ;
il ne démontre pas que la logique K7PL atteint cette expressivité.
Les logiques pour π-calcul font l'objet de systèmes de preuve spécifiques,
notamment chez Dam
{cite "damProofSystemsPiCalculus2003"}[]. Ce précédent ne fixe pas le fragment retenu au chapitre 6.

La lettre μ change de sens selon son domaine. Le $`\mu F` des algèbres initiales et le $`\nu G` des
coalgèbres terminales sont des points fixes de foncteurs sur les types. Les $`\mu Z.\varphi` et
$`\nu Z.\varphi` du μ-calcul sont des points fixes de formules interprétées sur les états d'un système de
transition. Le μ du λμ-calcul de Parigot désigne un constructeur de contrôle lié aux continuations
{cite "parigotLambdaMuCalculus1992"}[] ; K7PL n'introduit pas ce constructeur comme syntaxe. Il ne désigne
ni l'un ni l'autre de ces points fixes. Enfin, dans la notation de protocole $`\mu X.S`, $`X` désigne la
reprise d'une session récursive. La production des sessions de {num "eq:grammaire-types"}[] ne comporte
pas ce lieur. La récursion de protocole demande donc une représentation et une condition de garde explicites.
Le $`\mu` des configurations du chapitre 4 désigne quant à lui un état d'arène.

Le produit dépendant $`\Pi` des types et le $`\pi`-calcul des processus ne partagent que leur lettre.
La dépendance pragmatique de K7PL porte sur des indices et des contraintes sous contexte d'usage annulé ; elle ne fait
pas du langage un calcul général $`\lambda\Pi`.
Dans le cube de Barendregt, $`\lambda P` permet aux types de dépendre de termes {cite "barendregtGeneralized1991"}[].
La seule présence d'indices de taille ne situe pas K7PL à ce sommet du cube.

:::note
La linéarité exprime ici une discipline classique des ressources {cite "girardLinearLogic1987"}[].
L'interdiction de copier une capacité ne confère au langage aucune sémantique quantique.

Selinger et Valiron {cite "selingerValironQuantum2006"}[] associent un contrôle classique à des données quantiques.
Leur typage affine encadre les usages de qubits dont la sémantique décrit les transformations unitaires et la mesure.
En couche 1, une capacité linéaire exige un usage. En couche 2, une capacité affine peut rester inutilisée.
Le refus de la contraction dans les deux cas motive l'analogie avec le non-clonage.
Il ne définit ni état quantique, ni porte, ni mesure. Le calcul ZX reste hors du périmètre de cette comparaison.
:::

Reste à dire ce qui fait qu'une couche est _correcte_ : question distincte de la bonne définition de leur emboîtement.
Une couche l'est lorsque sa composition avec la couche inférieure implémente l'interface qu'elle expose à la couche
supérieure. C'est le critère des architectures à couches d'abstraction certifiées, où une interface est une signature
d'objet plus une stratégie. Le modèle d'acteur (§{num "sec:c4-echelle-de-l-acteur"}[])
motive l'encapsulation de l'état {cite "oliveiravaleLayeredObjectbasedGame2022"}[]. La terminalité d'une
coalgèbre ne prouve pas qu'une implantation interdit l'accès direct à cet état. Cette isolation relève
de la représentation des ressources et des opérations autorisées.

L'encapsulation impose que les opérations autorisées soient les seules voies d'accès à l'état privé.
La distribution doit préserver cette isolation lors des transferts et des reprises après défaillance.
La maîtrise des coûts exige de borner la recherche des jonctions, les transferts et la mémoire des boîtes.
La sûreté parallèle exige de séparer les accès incompatibles sans ramasse-miettes ni comptage de références.

Le déterminisme distribué et la fidélité du rejeu ont des quantifications différentes.
Le premier compare les exécutions admissibles à entrées fixées pour les observations du profil.
Le second compare une exécution et sa reconstruction à partir du journal.
Consigner un choix permet de le reproduire même si deux choix admissibles ont des effets différents.
Une jonction atomique peut encore choisir entre deux couples d'occurrences.

Spécialisation par couche. Le jugement germinal n'est jamais employé sous sa forme la plus générale : chaque couche de
K7PL en est une instance, obtenue en restreignant la forme admissible de $`\Delta`, l'algèbre $`\mathcal{G}` où ses
grades sont pris, et le domaine de $`\mathcal{E}`. C'est le seul
endroit du document où l'indice $`\mathcal{G}` varie, et c'est pourquoi il y est écrit. Cette
spécialisation, et elle seule, constitue la définition formelle des trois couches du langage : les chapitres suivants
n'en développeront que le contenu, jamais une strate supplémentaire de définition.

En couche 3 (pureté mathématique), $`\Delta` se réduit à sa partie $`\Delta_{\omega}`, toute liaison y étant de grade
non contraint. $`\mathcal{E}` y est vide. Aucun $`\mathbf{tick}` n'y est même compté, le temps d'un calcul pur relevant
de son appel et non de lui. Et le porteur $`\mathcal{G}` se restreint au domaine de grades de pile ; c'est un
$`\lambda`-calcul pur au sens strict :

::::formula (label := "eq:instance-L3") (kind := "equation")
```
\begin{equation}
\Delta_{\omega} \vdash_{\mathcal{G}} t : A \qquad \left(\mathcal{E} = \emptyset,\ \mathcal{G} = \mathcal{G}_{\text{pile}}\right)
\end{equation}
```
::::

En couche 2 (orchestration), $`\Delta` se restreint à sa forme affine et $`\mathcal{E}` redevient actif :

::::formula (label := "eq:instance-L2") (kind := "equation")
```
\begin{equation}
\Delta_{\text{aff}} \vdash_{\mathcal{G}} t : A \mid \mathcal{E} \qquad \left(\Delta_{\text{aff}} \neq \emptyset,\ \mathcal{E} \ni \mathbf{tick}\right)
\end{equation}
```
::::

En couche 1 (infrastructure), $`\Delta` se restreint à sa forme linéaire stricte et l'échéance temporelle se lit sur les
deux composantes que la répartition lui a données : un budget fini dans les grades, un $`\mathbf{tick}` dans les effets
:

::::formula (label := "eq:instance-L1") (kind := "equation")
```
\begin{equation}
\Delta_{\text{lin}} \vdash_{\mathcal{G}} t : A \mid \mathcal{E} \qquad \left(\mathcal{G} = \mathcal{G}_{\text{budget}},\ \mathcal{E} \ni \mathbf{tick}\right)
\end{equation}
```
::::

::::figure (label := "fig:specialisation-couches") (src := "judgement-specialisation") (alt := "Arbre à trois branches depuis le jugement germinal. Couche 3 : domaine de grades G_pile, contexte omega et effet vide. Couche 2 : contexte affine non vide et effet actif avec tick. Couche 1 : contexte linéaire, domaine de grades G_budget et effet contenant tick.") (width := "90")
:::caption
Spécialisation du jugement germinal en trois instances de couche
:::

:::desc
Le jugement germinal et ses trois spécialisations en vis-à-vis, pour montrer ce que chaque couche _retire_ au jugement
complet plutôt que ce qu'elle y ajoute.
:::
::::

Ces trois jugements ne sont pas trois calculs différents : ce sont trois restrictions du même calcul, obtenues en fixant
la forme admissible de $`\Delta`, l'algèbre de grades $`\mathcal{G}` et le domaine de $`\mathcal{E}`.
$`\mathcal{G}_{\text{pile}}` et $`\mathcal{G}_{\text{budget}}` sont deux sous-domaines de $`\mathcal{G}`, non deux
valeurs : par projection du produit,
$`\mathcal{G}_{\text{pile}} = \mathbb{N}_\infty \times \{\mathrm{d}\} \times \mathcal{L} \times \{0\}` (budget nul) et
$`\mathcal{G}_{\text{budget}} = \mathbb{N}_\infty \times \{\mathrm{d},\mathrm{m}\} \times \mathcal{L} \times \mathbb{N}_\infty`.
P3 gouverne la borne synthétisée et l'admission à la bibliothèque.
Si la borne est sûre, le coût de compilation et l'amortissement interne d'un régime de mémoire lui échappent.
Justifier la conservation de la sémantique sur le domaine commun demande de construire les inclusions fidèles visées
$`F_{1 \to 2} : \text{Linéaire} \hookrightarrow \text{Affine}` et
$`F_{2 \to 3} : \text{Affine} \hookrightarrow \text{Cartésien}`. Leur construction relève du chapitre 2.
La fidélité distingue les morphismes. La conservation des garanties entre modes exige aussi des lois de transport.
La sédimentation demande que ces transports et le plongement donnent des comportements équivalents sur leur domaine.
Le cas des conteneurs ({num "thm:sedimentation"}[]) distingue clôture, convergence et extension graduée.

Le _sens_ de cette sédimentation est un arbitrage et non une commodité d'exposition. Elle va du plus _contraint_ vers le
plus _libre_, et l'autre lecture existe : on sait recouvrer la pureté à l'intérieur d'un langage impur, en la capturant
par une comonade. Cela donne une traduction allant en sens inverse et préservant les égalités du calcul
{cite "choudhuryRecoveringPurityComonads2020"}[]. Ce document ne la retient pas, et le motif n'est pas pédagogique.
Recouvrer la pureté la rend _relative_ : elle devient ce qu'une modalité isole d'un ambiant impur, et l'ambiant reste la
référence. K7PL exige qu'elle soit _absolue_ (la couche 3 est pure par construction, non par soustraction), et ce qui
rend cette exigence tenable est le traitement _algébrique_ des effets. Un effet y est une opération _ajoutée_ à un
calcul pur, avec sa théorie équationnelle ; il n'est pas une propriété ambiante à défaire. La pureté n'a donc rien à
recouvrer, puisqu'elle n'a rien perdu.

Les inclusions visées portent sur les règles structurelles.
Le passage du linéaire à l'affine admet l'affaiblissement, celui de l'affine au cartésien ajoute la contraction.
L'ordre change pour les effets. La couche 3 ne porte ni les opérations de la couche 2 ni ses entrelacements.
La flèche vers le calcul de processus concerne la traduction de chaque fragment.

Une extension conservative doit préserver et refléter les égalités sur le fragment initial.
Chez Hyland, Plotkin et Power, les injections canoniques dans une somme de théories de Lawvere
peuvent identifier des morphismes distincts (§3, après le théorème 3) {cite "hylandCombiningEffects2006"}[].
Si les équations d'une théorie identifient tous les termes de même sorte, la somme peut perdre les distinctions
de l'autre théorie. Ce contre-exemple porte sur la somme, sans préjuger de la construction graduée.
Pour chaque extension de K7PL, la fidélité des transports et leur compatibilité avec les effets restent à établir.

::::k7table (label := "tab:sedimentation") (align := "lZ{1.05}lZ{0.87}Z{1.08}")
:::caption
Sédimentation triadique : fragments logiques, couches et garanties
:::

:::table +header
* * Fragment
  * Règles structurelles admises
  * Couche
  * Mécanisme catégorique
  * Garantie principale
* * Cartésien
  * Contraction et affaiblissement
  * Couche 3
  * Algèbres initiales $`\mu F`
  * Terminaison, référentialité
* * Affine
  * Affaiblissement seul
  * Couche 2
  * Coalgèbres terminales $`\nu F`
  * Productivité, effets maîtrisés
* * Linéaire
  * Aucune
  * Couche 1
  * Capabilités sous $`\otimes`
  * Ressources uniques, supervision
:::
::::

La table {num "tab:sedimentation"}[] n'anticipe qu'un résultat ; chacune de ses colonnes sera reconstruite en son lieu
propre : le mécanisme catégorique au chapitre 2, la garantie formelle au chapitre 3 pour ce qui concerne les valeurs, au
chapitre 4 pour ce qui concerne l'exécution. Elle donne la lecture par _singletons_ de l'usage : ses trois lignes sont
les fragments $`\pi_{\mathbb{U}}^{-1}(\{\omega\})`, $`\pi_{\mathbb{U}}^{-1}(\{0,1\})` et
$`\pi_{\mathbb{U}}^{-1}(\{1\})`, images réciproques de singletons de $`\mathbb{U}` par la projection de la décomposition
ci-dessus ; les modalités de type du chapitre 3 sont, elles, des intervalles, que la table ne liste pas et dont ces
trois fragments sont des cas particuliers.

La sédimentation offre un recours au programmeur.
Un calcul dont la terminaison reste hors de portée en couche 3 peut être reformulé en effet ou en processus
de couche 2. Il doit alors satisfaire les obligations de productivité propres aux observations attendues.
Une boucle silencieuse ne les satisfait pas par simple changement de couche.

La polarité concerne deux couches.
Les algèbres initiales $`\mu F` éclairent la terminaison en couche 3.
Les coalgèbres terminales $`\nu F` éclairent la productivité en couche 2.
Le schéma {num "thm:progression_polarisee"}[] vise une présentation commune des deux garanties.
La couche 1 impose ses propres contraintes d'usage linéaire.

Le recollement fournit une piste pour construire un modèle commun aux trois restrictions.
Chez Colcombet et Petrişan {cite "colcombetAutomataCategoryGlued2017b"}[], deux résultats interviennent.
Pour un langage reconnu dans la sous-catégorie, la définition 3.8 factorise le morphisme de l'automate initial
vers l'automate final de la catégorie ambiante à travers la sous-catégorie des automates admis.
Cela suppose les deux automates et un système de factorisation approprié, avec entrée et sortie dans la sous-catégorie.
Le théorème 3.9 identifie à isomorphisme près le minimum obtenu dans les deux ordres, accessibilité et observation.

Le passage aux recollements finis a ses propres hypothèses.
Le théorème 4.5 requiert intersections et produits fibrés dans la catégorie ambiante
et les conditions des lemmes 3.12 et 3.13 sur la sous-catégorie.
Le corollaire 4.6 applique ces résultats aux automates hybrides sur des espaces vectoriels recollés.

Pour K7PL, le choix des objets et morphismes doit rendre compte des usages autorisés par chaque couche.
La stabilité des fragments par quotient et la factorisation à travers chacun d'eux restent à vérifier.
Même une minimisation pour un langage observable fixé laisserait à établir la fidélité des inclusions
et la conservation des garanties de ressources, d'isolation et de rejeu.

La table se prolonge enfin par la table {num "tab:dimensions"}[], qui décline cette même stratification sur les axes
d'ingénierie du langage :

::::k7table (label := "tab:dimensions") (align := "lZ{0.80}Z{1.13}Z{1.07}")
:::caption
Correspondance des dimensions d'ingénierie par couche
:::

:::table +header
* * Dimension
  * Couche 1 (Infrastructure)
  * Couche 2 (Orchestration)
  * Couche 3 (Pureté mathématique)
* * Paradigme
  * Fonctionnel bas niveau
  * Fonctionnel faible
  * Fonctionnel total
* * Syntaxe
  * `{ }`
  * `( )`
  * `[ ]`
* * Effets
  * Tous, supervisés
  * Explicites, algébriques
  * Aucun
* * Terminaison
  * Non garantie, supervisée
  * Productivité coinductive
  * Garantie par preuve statique
* * Mutation
  * Contrôlée par ownership
  * Indirecte, via effets
  * Interdite
* * Données
  * Mutables, sous ownership
  * Immuables, transitant par canaux mutables
  * Immuables (CoW si propriétaire unique)
* * Namespace
  * Lisp-2 (espaces séparés)
  * Contextuel, Lisp-1
  * Unique (tous les morphismes)
* * Mémoire
  * Arènes linéaires et ownership
  * Tas sous ownership et régions
  * Pile et régions, pointeurs tagués
* * Récursion
  * Bornée, supervisée
  * Bornée (statique ou coinductive)
  * Interdite (plis, balayages, réductions)
* * Branchement
  * `match~/~cond` (dispatch)
  * `match~/~cond` (dispatch)
  * `select` vectoriel (dispatch)
:::
::::

Ce tableau expose sous forme synoptique ce que la suite se donne pour tâche de justifier point par point : que la
stratification en trois couches n'est pas un empilement de conventions syntaxiques. Mais la trace visible d'une seule
structure catégorique vue sous trois degrés de restriction. C'est cette trace que les chapitres 2 à 6 reconstruisent,
chacun depuis son point de vue propre (catégorique, typologique, automatique, syntaxique, calculatoire) avant que le
chapitre 7 n'en éprouve la cohérence sur des cas d'usage complets.
