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

#doc (Manual) "Étude de cas III : moteur déductif sur arènes colonnaires" =>
%%%
file := "c7-etude-de-cas-iii"
tag := "c7-etude-de-cas-iii"
%%%

{label "sec:c7-etude-de-cas-iii"}

Les deux études précédentes éprouvent le langage sur des contraintes de latence et d'explication. Une troisième
sollicite autre chose, et c'est la seule des trois dont le chapitre 4 (§{num "sec:c4-echelle-du-systeme"}[]) ait annoncé
la possibilité sans la montrer. Un calcul dont le coût ne se mesure pas par message mais par _convergence_, sur un
volume de données qui ne tient pas dans un cache.

Le cas retenu est une analyse statique de programme : l'accessibilité dans un graphe d'appels, dont on veut la clôture
transitive sous des règles de propagation. Les faits initiaux sont un ensemble d'arêtes ; les règles en dérivent de
nouvelles jusqu'à saturation. C'est le cas d'emploi canonique d'un moteur déductif, et il a le mérite d'être
auto-applicable : le compilateur de K7PL construit lui-même un graphe de dépendances en Phase 2, et rien n'interdirait
qu'il l'interroge de cette façon.

L'étude décrit une requête du fragment positif de Datalog. Elle ne postule ni une extension de la
syntaxe de K7PL ni la disponibilité d'un compilateur de règles. La réalisation envisagée combine une
arène colonnaire de couche 1, un acteur de couche 2 et une itération de couche 3. Son admission au
titre de {num "thm:terminaison_lfp"}[] demande de vérifier les hypothèses pour ce domaine précis.

Soient $`V` l'ensemble fini des sommets et $`E \subseteq V \times V` les arêtes. Les faits forment
une partie de $`V \times V` ordonnée par inclusion, avec l'ensemble vide pour minimum. On part de
$`R_0 = E` et l'on pose $`R_{i+1} = R_i \cup (R_i \circ E)`, où le produit ajoute une arête à droite.
Chaque témoin de composition subsiste lorsque la relation croît. Chaque tour strict ajoute au moins
un couple. Il y a donc au plus $`|V|^2 - |E|` tours stricts, auxquels peut s'ajouter le contrôle de stabilité.
Par induction sur les tours, chaque couple produit décrit un chemin non vide. Réciproquement, la
relation stable contient les arêtes et se ferme par prolongement, donc contient tout chemin non vide.
Un sommet n'est accessible depuis lui-même que s'il appartient à un cycle.

Cette étude met en tension deux exigences que les deux premières n'opposaient pas. La couche 1 pose l'allocation en
$`O(1)` comme norme ; or une itération à point fixe fait croître ses relations à chaque tour, et la taille finale n'est
pas connue à l'entrée. La réponse n'est pas de renoncer à la norme mais de voir où elle s'applique : l'arène est
dimensionnée une fois pour le pire cas (le carré du nombre de sommets, borné puisque celui-ci l'est), et chaque tour n'y
écrit qu'en append, en $`O(1)` par fait dérivé. Le mot _amorti_ serait ici impropre et vaut d'être écarté :
l'amortissement suppose une réallocation dont le coût se répartit, or il n'y en a aucune. L'arène est allouée une fois,
et ce qui croît est son taux de remplissage et non sa taille. Ce n'est pas l'allocation qui croît, c'est le taux de
remplissage. La borne d'espace est donc statique et le budget de temps se lit en nombre de tours, que la hauteur majore.

Pour cette règle linéaire, l'évaluation semi-naïve {cite "bancilhonRamakrishnan1986"}[] peut ne prolonger
que les découvertes du tour précédent. Les prolongements des faits plus anciens sont déjà dans la
relation. Une table à ajout seul peut repérer les faits récents par deux indices, en figeant la borne
supérieure au début du tour. Les ajouts ne deviennent des entrées qu'au tour suivant. Il n'est donc
pas nécessaire de copier toute la relation pour distinguer l'ancien du nouveau.

Cette représentation soulève une question de typage précise. Peut-on lire une tranche figée tout
en écrivant dans une plage disjointe, puis réunir les droits au tour suivant ? Il reste à typer ce
protocole dans K7PL. Le besoin d'une conversion entre grades dépend de cette représentation.
La borne sur les tours ne mesure ni les accès à l'index, ni la localité, ni le coût d'une conversion.
Une expérience sur le graphe des appels du vérificateur de la spécification compare deux représentations.
La première suspend le droit d'écriture sur un intervalle. La seconde marque aussi chaque ligne.
La révocation invalide toutes les vues avant la restitution du droit, même si les bornes restent identiques.
Le coût observé compte les octets de métadonnées écrits. La latence native et le typage restent à établir.

La cible complète associe le calcul terminant de chaque strate, le service productif des requêtes
et la gestion linéaire des colonnes. La validation doit relier l'ordre des strates au graphe de dépendances,
la lecture des faits aux capacités et les mesures de coût aux profils matériels.
La négation stratifiée relève de {num "thm:terminaison_strates"}[], encore à démontrer. La preuve
ci-dessus concerne uniquement les ensembles de faits positifs, sans multiplicité ni annotation de
provenance. Une représentation plus riche demanderait son propre ordre et son propre argument de
terminaison.

_Comparaison stratifiée._ Déclarons cinq sommets $`a,b,c,d,e` et les arêtes $`ab,ac,bd,cd`.
Après fermeture, une seconde strate retient les sommets déclarés qui restent inaccessibles depuis $`a`.
Elle donne $`\{a,e\}`. Choisir les seules extrémités des arêtes comme univers ferait perdre le sommet isolé $`e`.
Ajouter $`de` retire $`e` du complément. Chaque strate converge mais ce résultat décroît quand l'entrée croît.

Pour les faits positifs, la provenance additionne les dérivations et multiplie les annotations des prémisses
{cite "greenProvenance2007"}[].
Le fait $`(a,d)` porte le polynôme $`x_{ab}x_{bd}+x_{ac}x_{cd}`. À poids unitaires, il compte deux chemins.
Retirer $`bd` laisse un chemin et le même fait. Une boucle peut donner une infinité de dérivations pour un seul fait.
La stabilité des ensembles ne justifie donc aucun arrêt du calcul des multiplicités.

Le solveur expérimental compte les affectations de niveaux essayées pour les arêtes, les sommets,
l'accessibilité et le complément, dans cet ordre. Il essaie les niveaux de zéro à trois par ordre lexicographique.
Le quadruplet $`(0,0,0,0)` échoue sur la négation. Le suivant $`(0,0,0,1)` convient.
Ajouter l'arête $`ad` porte la multiplicité à trois sans modifier les deux essais de stratification.
Épuiser le budget après un essai laisse la question ouverte. Ce coût dépend de la procédure de recherche.

Ces essais portent sur la requête de couche 3. La couche 2 doit publier des résultats par version cohérente.
La couche 1 doit préserver la séparation des colonnes et des plages de lecture pendant le calcul.
La syntaxe du moteur, son implantation native et la mesure de ses performances restent ouvertes.
