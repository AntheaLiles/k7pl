-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
--
-- SPDX-License-Identifier: CC-BY-4.0

import VersoManual
import SpecExt

open Verso.Genre Manual
open SpecExt

set_option linter.unusedVariables false

#doc (Manual) "APOGOMÈNES" =>
%%%
file := "apogomene"
tag := "apogomene"
%%%

{refsection "apogomene"}

{label "sec:apogomene"}

Cette partie conclut la spécification. Elle établit le bilan de ce que les chapitres précédents ont arrêté, construit ou
nommé, exigence par exigence et maturité par maturité. Elle fixe également ce que le document n'établit pas et le
programme que dessinent les objets restés nommés. Elle n'introduit aucun énoncé nouveau et ne relève d'aucun outillage
propre : elle relit, avec leurs statuts, des constructions outillées dans leurs chapitres.

L'ouvrage partait d'une hypothèse : la performance du bas niveau, la sûreté de la mémoire sans ramasse-miettes ni
comptage de références et la résilience ne forment pas un triangle de compromis, parce que les trois exigences
s'expriment comme instances d'une même structure algébrique et se graduent dans un seul langage. À l'issue du parcours,
l'hypothèse a changé de statut sans changer de contenu. La structure est posée : un jugement unique, gradué par un
semi-anneau d'usage enrichi d'une coordonnée monotone, d'un niveau de confidentialité et d'un budget, et trois fragments
d'un même système, cartésien pur et terminant, affine à effets algébriques, linéaire strict, qui sont des domaines de
cette gradation et non trois langages juxtaposés. Chaque exigence y a reçu une expression : la performance, par la
couche linéaire et ses arènes ; la sûreté, par la discipline d'usage qui fait de la validité mémoire une propriété du
typage ; la résilience, par les effets algébriques de la couche affine et l'isolation entre composants. Ce qui suit dit,
dans les termes mêmes du chapitre 1, ce qui de cette construction est arrêté, ce qui est construit sans être éprouvé, et
ce qui reste nommé sans être posé.

Sont arrêtés, au sens du chapitre 1 (ils ne changeront plus sans révision de l'axiomatique), les objets que
l'introduction annonçait sous ce statut, et le parcours n'en a déplacé aucun : le jugement à trois composantes et sa
strate d'obligations ; la sédimentation en trois fragments et son origine dans le semi-anneau ; le système de
raffinement et son foncteur d'effacement ; les correspondances de disposition et leur domaine exact ; le modèle mémoire
acquisition-libération et sa portée d'une machine ; les trois critères de terminaison ; l'encodage des protocoles dans
l'implication linéaire. C'est sur eux que portent les définitions normatives des chapitres, et c'est à eux que les
objets construits ensuite se raccordent.

_Rôle des calculs._ Le chapitre 1 propose de reconstruire les trois couches par restriction du calcul λ.
L'appel par poussée de valeur sépare les valeurs des calculs. Les modes et les grades règlent les usages.
Les coeffets expriment les exigences envers le contexte. Les effets décrivent les opérations du calcul.
Le calcul π fournit les communications de noms de la cible. Les motifs de jonction précisent les retraits simultanés.
L'inclusion visée demande de justifier la traduction sur chaque fragment.
Le μ-calcul modal donne un langage de propriétés pour comparer les états avant et après traduction.
Le passage des observations d'un système à l'autre reste à démontrer.

La métathéorie nominale traite la liaison et la fraîcheur.
Une chorégraphie peut décrire un programme global ou prescrire les échanges par un type global.
La machine chimique donne un format de règles de réaction. Les réseaux de Petri modélisent le tir et la causalité.
Les calculs probabilistes permettent de comparer des distributions d'observations.
Une équivalence fondée sur ces distributions demande de préciser les ordonnanceurs et les observations.
L'accord sur la probabilité d'élire un gagnant ne garantit pas l'accord sur les messages résiduels.

_Critères d'adoption._ K7PL examine chaque emprunt selon trois critères propres au projet.
Ils complètent les cinq critères d'encodage de Gorla {cite "gorlaEncodability2010"}[] discutés au chapitre 4.

* L'équivalence retenue doit être une congruence pour les contextes admis.
  Remplacer un composant par un équivalent doit préserver les observations dans chacun de ces contextes.
  Un contexte de reprise peut distinguer deux historiques qui donnent le même marquage final.

* Le coût distribué demande de compter les communications, les synchronisations, la mémoire et les écritures durables.
  Pour une jonction, déplacer un message vers le récepteur et filtrer les couples ont des coûts distincts.
  Une comparaison locale des prédicats laisse ouverts le coût du transport et celui du retrait atomique.

* La traduction doit respecter les droits de chaque couche.
  L'abandon permis pour une ressource affine ne justifie pas la perte d'une ressource linéaire stricte.
  Dupliquer une notification pour atteindre les deux participants laisse à traiter le droit porté par l'avis restant.

Ces critères s'appliquent à un fragment et à une observation précisés.
Leur examen peut motiver une comparaison sans autoriser le transfert d'un résultat.

L'extension déductive, les modalités temporelles, l'axe de confidentialité et la déclassification
ont reçu des formulations dont les obligations figurent dans les chapitres correspondants.
Le jeu de règles du chapitre 3 (§{num "sec:g-regles"}[]) vise tous les constructeurs du noyau.
La matrice contrôle la présence des règles inventoriées. Le noyau effectif en formalise une partie.
Établir la couverture demande de relier chaque constructeur à ses règles et chaque refus à ses prémisses.
La préservation, la cohérence de la subsomption et la complétude des refus restent des objectifs distincts.

La correction de la traduction des termes exige la préservation du typage
({num "thm:traduction_metalangage"}[]) et la simulation des pas ({num "thm:simulation"}[]).
Les deux énoncés ont une esquisse. La traduction ne reflète pas l'ordre des zones (§{num "sec:c3-le-systeme-gradue"}[]).
Chaque résultat qui utilise cet ordre demande donc une justification à la source ou une traduction qui le conserve.
La pleine abstraction demande en outre de préserver et de refléter l'équivalence pour les observations retenues.

Restent nommés, sans être posés, les deux objets que l'introduction désignait : la loi distributive graduée entre les
deux côtés de l'adjonction (§{num "sec:c1-de-la-loi-distributive"}[]) et la gradation indexée par les valeurs. Leur
absence n'est pas diffuse : elle suspend des énoncés identifiés. Sans la loi distributive, la composition des contextes
gradués repose sur des cas démontrés séparément, non sur une loi générale ; sans la gradation indexée, le branchement
retient le joint des grades de ses branches (§{num "sec:c3-le-systeme-gradue"}[]), approximation délibérée qui refuse
des programmes corrects. Les dépendances sont connues dans les deux cas, et c'est ce qui distingue ce programme d'une
dette : le document sait ce qu'il cherche, et chaque preuve ouverte nomme l'objet dont elle attend la construction.

Les comparaisons du chapitre 4 comptent des opérations dans des modèles explicites.
Aucune mesure sur matériel ne valide encore la performance native de ces profils.
Les études de cas (§{num "sec:c7-etude-de-cas-iii"}[]) examinent des combinaisons particulières de mécanismes.
Leur généralisation exige de justifier la composition des garanties.
Le noyau effectif du chapitre 3, les définitions K du chapitre 5 et les modèles TLA+ du chapitre 4
couvrent chacun un fragment. Le raccord de ces fragments à une exécution depuis le texte source reste à construire.

La gradation donne une expression commune aux exigences de performance et de sûreté mémoire.
L'isolation et le rejeu portent l'exigence de résilience. Leur validation demande de relier les modèles à l'exécution.
La loi distributive et la gradation indexée lèveraient deux obstacles à cette validation.
Même avec ces constructions, la preuve de traduction, la sûreté parallèle et la préservation des sessions
gardent leurs propres obligations. Le déterminisme du rejeu exige aussi de justifier la complétude du journal.
