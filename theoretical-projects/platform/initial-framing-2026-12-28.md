<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Initial framing of the collective and competitive platform, 28 December 2026 (record)

This file keeps, as received, the note « K7PL, plateforme collective et compétitive », dated
28 December 2026, which the author shared on 31 December 2026. It is the first of the five platform notes.

The text is kept in French, its original language, and is not edited. It is not normative and records no decision. It was prepared for the author by a third-party assistant, as the author reports; its author is not recorded here. The research reports it consolidates are not in the repository. Its external facts are listed, with what could be traced, in [the external claims](external-claims.md).

**Superseded in part.** Its monetary design (token, revenue share, commercial hosting market, legal form
and country, sections 7 and 10 to 12 and the phases of section 18) is excluded by the later
[intent note](intent-note-2026-12-28.md). It is kept because it alone holds the ranking of the five risks,
with prematurity first (section 17), and several tables. Nothing in it is the project's intention until the
author answers question E-1 in [the study](README.md#questions-for-the-author).

In this note, "Layer 1" means the base layer of a blockchain, not K7PL's strictly linear layer `{ }`.

---

# K7PL, plateforme collective et compétitive

Statut : cadrage d'auteur du 2026-12-28, développé en proposition. Les faits externes sont sourcés en fin de document, les mécanismes proposés sont des inférences de conception, les arbitrages structurants restent à Cyprien. Aucun choix de Layer 1, de jeton, de forme juridique ou de licence n'est arrêté ici.

## 1. Thèse centrale

La plateforme n'est pas d'abord une blockchain, c'est un registre d'engagements vérifiables attachés à des artefacts. La blockchain n'intervient que là où un tiers de confiance central deviendrait un point de capture : ordre public des engagements, horodatage infalsifiable, séquestre, règlement entre inconnus, ancrage des racines de preuves. Tout le reste, code, tests, revues, mesures, discussions, vit hors chaîne, adressé par contenu et signé. Cette séparation protège le projet de deux échecs symétriques : une plateforme centralisée déguisée en protocole, et une chaîne coûteuse portant des données que personne n'a besoin de consensualiser.

Quatre plans distincts portent l'ensemble, et leur confusion est la source principale des dérives observées ailleurs. Le plan identité dit qui parle, avec quel historique et quelles délégations. Le plan artefact dit ce qui existe : problème canonique, interface, implémentation, preuve, mesure, revue, publication. Le plan évaluation dit ce qui vaut, selon des critères explicites et contestables. Le plan valeur dit ce qui se transfère : réputation, crédits d'hébergement, argent. Une réputation qui s'achète, un vote qui se loue, une mesure qui devient monnaie sans délai de contestation, chacun de ces mélanges transforme la coopération en extraction.

La formule collective et compétitive reçoit alors un sens précis. La coopération porte sur le commun : spécifications de problèmes, interfaces, corpus de tests, protocoles de mesure, preuves, documentation, infrastructure. La compétition porte sur les solutions : chaque implémentation défie l'implémentation en place sur un front de Pareto explicite, performance, mémoire, énergie, taille, lisibilité, force de preuve, portabilité. On ne récompense pas la multiplication des variantes, on récompense le déplacement mesuré de la frontière, la fusion qui retire de la duplication, et la réfutation qui retire une fausse garantie.

## 2. Architecture cible

| Couche | Contenu | Lieu | Preuve |
|---|---|---|---|
| Identité | clés, délégations, attestations, réputation contextuelle | hors chaîne, ancrage périodique | signatures, journal de transparence |
| Artefacts | problèmes, interfaces, code, preuves, corpus, publications | stockage adressé par contenu, répliqué | empreintes, signatures d'auteur |
| Évaluation | exécutions, mesures, revues, audits, jugements | nœuds d'évaluation indépendants | attestations signées, reproductibilité |
| Coordination | défis, primes, hackathons, votes, arbitrages | contrats ou registre public | ordre consensuel, séquestre |
| Hébergement | nœuds personnels, fournisseurs, réplication, disponibilité | réseau de pairs et marché | preuves de stockage et de service |
| Règlement | crédits, paiements, partages de revenu | chaîne choisie ou rails existants | règlement final, reçus |

Le principe d'attachement déjà posé pour la gouvernance K7PL s'applique sans exception : chaque décision, revue, mesure et récompense désigne l'artefact exact qu'elle affecte, dans une version exacte, par son empreinte. Aucun score global flottant, aucune réputation détachée de ses évidences. L'index qui relie artefacts, décisions et récompenses est généré depuis les attestations, jamais édité à la main, et ses liens sont vérifiés mécaniquement.

Le natif K7PL est une cible de convergence, pas un prérequis de lancement. La plateforme démarre sur les outils disponibles, puis chaque composant réimplémenté en K7PL natif devient lui-même un artefact du registre, soumis aux mêmes défis que les bibliothèques qu'il héberge. Le dogfooding devient ainsi mesurable au lieu d'être déclaratif : la part native, ses performances et ses preuves sont des données publiques du système.

## 3. Le simili Urbit en K7PL natif

Urbit combine un système d'exploitation personnel déterministe, Arvo, un langage de bas niveau minimal, Nock, un langage haut niveau, Hoon, un réseau pair à pair chiffré, Ames, et un espace d'adresses hiérarchique, Azimuth, ancré sur Ethereum. L'instance personnelle est un serveur privé dont l'état dérive de son journal d'événements, et l'adresse y vaut identité cryptographique, nom prononçable et mémoire permanente. Ces propriétés intéressent directement K7PL, dont les trois axes d'origine, performance parallèle bas niveau, sûreté mémoire sans ramasse-miettes ni comptage de références, résilience par exécution durable et isolation, décrivent presque le cahier des charges d'un tel nœud personnel.

| Propriété Urbit | Reprise proposée | Motif |
|---|---|---|
| Journal d'événements déterministe, état dérivé | reprise complète, rejeu et migration comme opérations ordinaires | résilience, audit, reprise par tiers |
| Serveur personnel, données chez l'utilisateur | nœud K7PL personnel hébergeant identité, artefacts et applications | souveraineté, sortie sans permission |
| Adresse égale identité, nom prononçable | espace de noms K7PL lisible, dérivé de la clé | utilisabilité, reconnaissance sociale |
| Réseau pair à pair chiffré, découverte par parrainage | overlay K7PL, sessions typées entre nœuds | la couche session de K7PL y trouve son terrain d'épreuve |
| Distribution d'applications par le réseau | bibliothèques et applications signées, mises à jour vérifiables | chaîne d'approvisionnement maîtrisée |
| Hiérarchie de rareté galaxies, étoiles, planètes | non reprise en l'état | la rente de rareté finance l'infrastructure mais crée une aristocratie d'adresses |
| Sémantique gelée | gel par couche et par version, jamais global et prématuré | K7PL évolue encore, un gel précoce figerait ses erreurs |
| Langage idiosyncrasique comme barrière | surface d'apprentissage progressive, diagnostics soignés | l'apprentissage est un objectif de la plateforme, pas un rite |

La question de la rareté mérite un arbitrage explicite, car elle finance Urbit et le contraint à la fois. Trois régimes sont possibles pour K7PL : adresses gratuites et abondantes, la résistance Sybil venant alors de la réputation et du coût des actes ; adresses payantes à prix coûtant, le paiement finançant l'infrastructure sans rente ; adresses rares et cessibles, le marché finançant l'écosystème au prix d'une spéculation sur les noms. Le deuxième régime semble le plus cohérent avec la valorisation du volontariat, un contributeur pouvant recevoir son adresse et son hébergement initial en échange de contributions attestées plutôt qu'en échange d'argent.

Le nœud personnel K7PL ouvre des usages au-delà de la plateforme elle-même : identité portable entre services, coffre de preuves et de publications, agent personnel exécutant des tâches signées, sauvegarde répliquée chez des pairs choisis, publication sans hébergeur central. Chaque usage renforce la demande d'hébergement distribué, qui finance à son tour les contributeurs, boucle traitée en section 16.

## 4. Bibliothèques : améliorer plutôt que démultiplier

L'unité de coordination n'est pas le paquet, c'est le problème canonique. Un problème canonique porte une spécification, une interface typée, un corpus de tests et de propriétés, un protocole de mesure, et la liste de ses implémentations candidates avec leurs évidences. Publier une bibliothèque revient à inscrire une implémentation candidate à un ou plusieurs problèmes, ou à proposer un nouveau problème avec sa spécification. La duplication devient visible par construction : deux implémentations du même problème se comparent sur les mêmes évidences, et l'écart entre elles est une donnée, pas une opinion.

La récompense suit le déplacement de frontière. Une implémentation qui domine l'existante sur un axe sans régresser sur les autres reçoit la prime de défi. Une implémentation qui fusionne deux variantes en retirant leur duplication reçoit la prime de fusion, souvent supérieure, car elle réduit la surface de maintenance du commun. Une implémentation équivalente sans gain mesuré reste publiable et citable, sans prime : la liberté de publier n'est pas rationnée, seule la récompense l'est. Une réfutation, contre-exemple, test qui casse une garantie annoncée, preuve d'impossibilité, reçoit sa propre prime, car elle retire du commun une fausse croyance, service au moins aussi précieux qu'un gain de vitesse.

La déduplication sémantique complète le dispositif : empreintes de comportement sur corpus partagé, similarité structurelle des preuves, graphe de dépendances. Le graphe de dépendances ne sert jamais seul de base de récompense. L'expérience tea.xyz montre qu'un rang calculé sur les dépendances déclarées, sans coût de falsification, produit une inondation de paquets vides se déclarant mutuellement, jusqu'à polluer les registres tiers. Toute métrique de la plateforme doit donc coûter plus cher à simuler qu'à produire honnêtement, ou être adossée à un jugement humain responsable et signataire.

Le cycle de vie d'une bibliothèque devient explicite : candidate, évaluée, recommandée, en maintenance, dépréciée avec chemin de migration. La dépréciation propre, avec outil de migration et période de recouvrement, est une contribution rémunérable, alors que les écosystèmes actuels la laissent au bénévolat épuisé. Les mainteneurs déclarent leur capacité et leurs successeurs ; la plateforme signale les bibliothèques critiques à mainteneur unique et finance la relève avant la rupture, pas après.

## 5. Apprentissage piloté par les algorithmes

L'apprentissage suit la même échelle que les problèmes canoniques, du plus élémentaire au plus exigeant, chaque palier débloquant des problèmes, des revues et des responsabilités. Le parcours type : lire et exécuter, modifier une implémentation existante, passer un corpus de tests, optimiser sur un axe, prouver une propriété, relire le travail d'autrui, spécifier un nouveau problème, maintenir une bibliothèque. Chaque étape produit un artefact signé dans le registre, si bien que le portfolio de l'apprenant est vérifiable par un tiers sans passer par un diplôme ni par la plateforme elle-même.

Trois garde-fous distinguent ce dispositif d'une gamification. La progression mesure des artefacts, pas du temps passé ni des clics. La revue par les pairs fait partie du parcours dès le milieu de l'échelle, car relire enseigne ce qu'écrire seul n'enseigne pas, et elle alimente la capacité de revue du commun. Le mentorat est une contribution attestée et rémunérable, avec responsabilité : un mentor cosigne les premiers artefacts de son apprenti, sa réputation de mentor suivant leurs destins.

Les cohortes donnent le rythme social : promotions saisonnières, binômes, revues croisées entre cohortes, soutenances publiques des problèmes difficiles. Pour un chercheur en IHM, ce dispositif est aussi un terrain d'étude : chaque configuration d'outillage, langage brut, langage avec serveur de langage, langage avec diagnostics du compilateur, produit des traces comparables sur des tâches identiques, à condition que le consentement et la finalité de recherche soient explicites et séparés de la récompense.

## 6. Hackathons, code golf, Rosetta Code, POSIX et corpus voisins

Chaque format compétitif mesure une chose différente, et la plateforme gagne à ne jamais les confondre.

| Format | Ce qui est mesuré | Produit pour le commun | Dérive à contenir |
|---|---|---|---|
| Hackathon | intégration rapide, idée, démonstration | prototypes, recrutement, problèmes nouveaux | code jetable présenté comme bibliothèque |
| Code golf | concision extrême sous contrainte | connaissance fine de la surface du langage, idiomes | illisibilité érigée en norme |
| Rosetta Code | couverture expressive, comparabilité | corpus de référence, documentation vivante, tests de non-régression | solutions copiées sans compréhension ni licence claire |
| POSIX | conformité d'interface système | portabilité réelle, terrain d'épreuve de la couche session et des effets | conformité déclarée sans suite de tests |
| Advent of Code, Project Euler | résolution algorithmique chronométrée | vivier, plaisir, échelle d'apprentissage | classement sans transfert vers les bibliothèques |
| Benchmarks Game et suites de performance | performance mesurée en protocole strict | discriminants des trois axes de K7PL | optimisation du banc plutôt que du réel |
| Corpus formels, preuves de référence | force et coût de preuve | ancrage théorique, réimplémentation des théorèmes cités | preuve d'énoncé affaibli |
| Exercices de sécurité, capture de drapeau | robustesse adversariale | durcissement, corpus de contre-exemples | divulgation irresponsable |

Rosetta Code compte plus de mille tâches et plus de neuf cents langages ; la réimplémentation native K7PL y est un programme pluriannuel découpable en primes unitaires, chaque tâche donnant une solution idiomatique, une solution performante et, lorsque le problème s'y prête, une solution prouvée. Le triptyque idiomatique, performant, prouvé devient la signature K7PL dans chaque corpus. La licence des solutions sources doit être vérifiée tâche par tâche avant toute reprise, la réécriture depuis la spécification du problème étant la voie propre.

POSIX est d'une autre nature : ce n'est pas un corpus d'exercices, c'est un contrat d'interface avec le système d'exploitation, fichiers, processus, signaux, fils, horloges, sockets. Son implémentation en K7PL natif éprouve la couche effets et sessions contre un adversaire réel, le noyau et ses courses. La suite Open POSIX Test Suite fournit des tests de conformité par assertion pour les interfaces système ; la plateforme peut financer la couverture assertion par assertion, chaque assertion devenant un problème canonique avec son évidence d'exécution. La conformité se déclare alors en couverture mesurée, jamais en slogan.

D'autres corpus complètent le tableau et relèvent du même pilotage : parsers et formats de données avec fuzzing différentiel, cryptographie avec vecteurs de test officiels, structures de données persistantes, algorithmes de graphes, traitement de texte dans la filiation SNOBOL, Icon et Raku, calcul tabulaire dans la filiation APL, systèmes de règles dans la filiation Prolog et Datalog. Chaque filiation d'inspiration de K7PL trouve ainsi son corpus d'épreuve, et la généalogie des langages devient un programme de travail plutôt qu'une annexe contemplative.

## 7. Valorisation du volontariat à toute échelle

| Contribution | Évidence | Valorisation | Risque principal |
|---|---|---|---|
| Code et bibliothèque | implémentation évaluée sur problème canonique | prime de défi, part de revenu d'usage | duplication, optimisation du banc |
| Test et contre-exemple | corpus, échec reproductible, correction | prime de réfutation, réputation qualité | tests triviaux en volume |
| Revue | revue signée, défauts trouvés, délai | réputation de revue, rémunération des revues critiques | anneaux de complaisance |
| Benchmark | protocole, exécutions reproductibles, données brutes | prime de mesure, citation du jeu de données | sélection favorable des conditions |
| Preuve formelle | énoncé, preuve vérifiée mécaniquement | prime de preuve, statut dans la spec | énoncé affaibli en silence |
| Sécurité | divulgation coordonnée, audit signé | prime de sécurité graduée par gravité | chantage, divulgation sauvage |
| Documentation et traduction | texte attaché à l'artefact, relecture | réputation, primes de couverture | volume sans exactitude |
| Publication scientifique | article, artefact reproductible, DOI | citation, financement rétroactif | salami, artefact non rejouable |
| Blog et vulgarisation | texte, audience vérifiable, corrections | réputation publique, invitations | audience achetée, polémique rémunérée |
| Mentorat et enseignement | apprentis cosignés, progression mesurée | réputation de mentor, rémunération de cohorte | recrutement de façade |
| Maintenance et relève | disponibilité, délai de correction, migration | flux récurrent, pas seulement prime ponctuelle | capture d'une bibliothèque critique |
| Hébergement et réplication | preuves de stockage et de disponibilité | crédits, paiement de service | fausse disponibilité, concentration |
| Gouvernance et modération | décisions motivées, délais, appels | mandat rémunéré, réputation institutionnelle | capture, opacité |
| Design, accessibilité, internationalisation | audits, correctifs mesurés | primes de couverture | conformité cosmétique |

La valorisation combine quatre monnaies qui ne se convertissent pas librement entre elles. La réputation est contextuelle, par domaine et par rôle, non cessible, décroissante avec le temps, et toujours dépliable vers ses évidences. Les crédits d'hébergement sont cessibles dans la plateforme et adossés à un service réel. L'argent, en monnaie ordinaire ou en jeton, paie les primes et les flux. La reconnaissance scientifique, citation, DOI, co-signature, suit les normes du champ et ne se vend pas. Les conversions admises sont explicites et asymétriques : la réputation ouvre l'accès aux responsabilités et aux primes élevées, elle ne s'achète pas ; les crédits peuvent payer une adresse ou de l'hébergement, ils ne votent pas.

Le financement rétroactif complète les primes annoncées à l'avance. Les primes prospectives conviennent aux problèmes bien spécifiés ; le rétroactif convient à la valeur découverte après coup, documentation devenue référence, bibliothèque devenue critique, article ayant déplacé le champ. L'expérience Optimism montre que des rondes trop larges évaluent mal, et que le resserrement du périmètre, des rubriques explicites et des évaluateurs formés améliorent la cohérence. Le financement quadratique, qui amplifie le nombre de petits donateurs, convient aux biens communs à large audience, à condition d'une résistance Sybil sérieuse, sa vulnérabilité documentée étant précisément la multiplication des fausses identités.

## 8. Consensus et preuves cryptographiques

Le mot consensus recouvre quatre vérités de natures différentes, et chaque nature appelle son mécanisme. Les confondre produit des plateformes où un vote prétend établir un fait d'exécution, ou où une preuve formelle prétend trancher un goût.

| Nature de vérité | Exemple | Mécanisme | Ce que la cryptographie apporte |
|---|---|---|---|
| Exécution déterministe | ce programme produit cette sortie sur cette entrée | rejeu par nœuds indépendants, preuves d'exécution | empreintes, signatures, journal de transparence |
| Mesure statistique | cette implémentation est plus rapide dans ces conditions | protocole public, répétitions, données brutes, contestation | attestation des conditions, horodatage, non-répudiation |
| Jugement humain | cette revue est sérieuse, ce texte est clair | relecteurs responsables, seuils, appels | signature engageante, historique infalsifiable |
| Fait externe | ce service était disponible, cet article est paru | oracles multiples, preuves de service, registres publics | ancrage, séquestre conditionnel |

L'attestation est l'unité de base : un énoncé typé sur un artefact désigné par empreinte, signé par un responsable identifiable, horodaté, inscrit dans un journal de transparence append-only dont les racines sont ancrées périodiquement sur la chaîne choisie. Les formats existants couvrent une large part du besoin : in-toto pour l'enveloppe d'attestation, SLSA pour les niveaux d'intégrité de construction et de source, Sigstore pour la signature sans clé longue durée et le journal Rekor. Radicle montre qu'une forge pair à pair peut porter identité, issues et correctifs comme objets signés répliqués sans serveur central ni jeton, modèle directement utile pour la couche artefacts. La plateforme n'a pas à réinventer ces briques ; elle a à les composer et à y ajouter ce qui lui est propre, problèmes canoniques, fronts de Pareto, réputation contextuelle.

Les preuves à divulgation nulle trouvent des emplois précis et bornés : prouver qu'une exécution respecte un protocole sans révéler des données privées, prouver une appartenance à une cohorte sans révéler son identité, voter sans lier le bulletin au votant tout en empêchant le double vote. Elles ne remplacent ni le rejeu lorsque le rejeu est possible, ni le jugement lorsque la question est un jugement. Les environnements d'exécution de confiance peuvent attester une mesure, au prix d'une confiance dans le fabricant du matériel, confiance à déclarer comme telle dans l'attestation.

La contestation est le mécanisme qui rend le consensus honnête. Toute évaluation rémunérée ouvre une fenêtre de contestation pendant laquelle un tiers peut déposer une contre-évidence, rejeu contradictoire, mesure divergente, défaut de revue, en séquestrant une caution. La contre-évidence victorieuse emporte la prime et une part de la caution adverse ; la contestation infondée perd sa caution au profit du contesté et du commun. Le consensus n'est alors pas un vote, c'est l'absence durable de réfutation réussie, forme proche de la pratique scientifique et de la spécification K7PL elle-même.

## 9. Identité, Sybil et réputation

L'identité de base est une paire de clés avec délégations par appareil et par rôle, récupération sociale par gardiens choisis, et historique d'attestations. Le pseudonymat est admis et protégé ; la liaison à une identité civile est un choix de la personne, utile pour la reconnaissance scientifique et les paiements, jamais une condition de participation. Les agents logiciels, y compris les agents de codage, participent sous identité propre déclarée comme telle, avec un responsable humain ou institutionnel cosignataire pour les actes rémunérés : la provenance du code généré devient une donnée du registre, pas un soupçon.

La résistance Sybil repose sur le coût des actes plutôt que sur la rareté des identités. Voter, évaluer et recevoir exigent une réputation construite sur des artefacts évalués ; créer mille identités ne crée aucune réputation. Les mécanismes quadratiques et les distributions gratuites, les plus exposés, demandent des signaux d'unicité plus forts, attestations croisées, participation durable, épreuves en présence lors des hackathons, sans jamais exiger un document d'identité par défaut.

La réputation est un graphe, pas un nombre. Chaque arête est une attestation située : domaine, rôle, artefact, date, évaluateur. Les vues dérivées, score de revue en cryptographie, fiabilité de mesure, mentorat, sont calculées par des algorithmes publics et contestables, plusieurs vues concurrentes pouvant coexister sur le même graphe. La décroissance temporelle et la pondération par la réputation de l'évaluateur dans le même domaine contiennent les anneaux de complaisance, dont la détection structurelle, cycles denses d'évaluations réciproques sans évidence externe, est elle-même un problème canonique de la plateforme.

## 10. Économie de la plateforme

Les sources de valeur, par ordre de solidité : paiement d'hébergement et de services par les utilisateurs, y compris commerciaux ; contrats de support et d'audit ; subventions de recherche et mécénat affecté à des problèmes ; dons amplifiés par financement quadratique ; frais de plateforme sur les transactions du marché d'hébergement ; émission éventuelle d'un jeton. Un jeton sans puits de demande réel, service que l'on paie avec lui et que l'on ne peut pas payer autrement aussi simplement, ne vaut que par la spéculation, et sa chute détruit la confiance des contributeurs qu'il prétendait récompenser. Le puits naturel ici est l'hébergement distribué et les crédits de calcul et de stockage ; le jeton, s'il existe, naît de ce marché, pas avant lui.

Les dépenses suivent la même discipline : primes de défi, de fusion, de réfutation et de preuve ; flux de maintenance pour les bibliothèques critiques ; rondes rétroactives à périmètre resserré ; financement des corpus et des protocoles de mesure, biens communs que personne ne paie spontanément ; infrastructure de nœuds d'évaluation et de réplication ; réserve de sécurité pour les divulgations et les incidents. La part du graphe de dépendances dans l'allocation reste plafonnée et subordonnée à des signaux coûteux : usage réel par des services payants, citations, évaluations humaines responsables.

Le partage de revenu d'usage relie enfin le commercial au commun. Une solution commerciale hébergée sur la plateforme déclare ses dépendances ; une fraction contractuelle de son revenu d'hébergement alimente les mainteneurs de ces dépendances et le fonds des biens communs. La déclaration est vérifiable par l'artefact déployé et ses empreintes, sans exiger l'ouverture du code commercial. Le volontariat d'hier devient ainsi une créance traçable sur la valeur de demain, sans promesse de rendement et sans transformation des contributeurs en investisseurs malgré eux.

## 11. Hébergement distribué et solutions commerciales

Le marché d'hébergement distingue trois offres. Le nœud personnel héberge son propriétaire et, par choix, des pairs de confiance. Le fournisseur communautaire vend de la capacité, calcul, stockage, bande passante, réplication, avec caution et preuves de service. Le fournisseur professionnel ajoute engagements de niveau de service, support, conformité et assurance. Le client choisit sur prix, juridiction, réputation mesurée et niveau de preuve, et paie par séquestre libéré au fil des preuves de disponibilité et de stockage.

Les précédents donnent les mécanismes éprouvés : enchères de capacité et baux avec séquestre chez Akash pour le calcul conteneurisé, preuves de possession et de temps pour le stockage chez Filecoin, adressage par contenu sans garantie de persistance chez IPFS, que la plateforme complète par la réplication rémunérée. La spécificité K7PL est l'unité hébergée : non pas un conteneur opaque, mais un nœud déterministe dont l'état se rejoue, se migre et s'audite, avec isolation par construction entre applications et budgets de ressources typés. La migration d'un service entre fournisseurs devient un transfert de journal vérifiable, et la sortie de la plateforme une opération ordinaire, ce qui discipline les prix mieux qu'aucune charte.

Les questions dures sont à traiter avant l'ouverture commerciale : confidentialité des données hébergées et chiffrement côté client, responsabilité en cas de perte ou de contenu illicite, obligations des hébergeurs selon les juridictions, continuité en cas de disparition d'un fournisseur, prix de l'énergie et empreinte des preuves. Chacune reçoit un problème canonique, un protocole et une couverture mesurée, au même titre que POSIX.

## 12. Gouvernance

La gouvernance suit l'attachement aux artefacts : proposition, discussion et décision vivent avec l'artefact affecté, la décision durable rentre dans le texte ou le code à l'adoption, l'index généré relie l'ensemble. Les rôles sont des mandats à durée limitée et révocables : mainteneurs de problèmes et de bibliothèques, évaluateurs, arbitres de contestation, modérateurs, trésoriers. Les seuils de signature multiples protègent les actes irréversibles, dépense du trésor, changement de protocole, exclusion. Le droit de bifurcation est constitutif : le registre, les artefacts et les attestations sont exportables en formats ouverts, et une communauté dissidente peut repartir avec l'historique complet. Ce droit de sortie rend la capture coûteuse et les décisions réversibles en dernier ressort.

Une personne morale porte ce que le protocole ne peut pas porter : contrats, emploi, responsabilité, conformité. Association, fondation ou société à mission, le choix engage la fiscalité des récompenses, le statut des contributeurs et la détention des marques. En Union européenne, l'offre publique d'un crypto-actif relève du règlement MiCA, livre blanc, personne morale, communications loyales et non trompeuses, responsabilité sur les informations publiées ; ce cadre se prépare avant toute émission, pas après. La plateforme peut fonctionner durablement sans jeton cessible, sur crédits de service et monnaie ordinaire, et ne franchir ce pas que si le marché d'hébergement le justifie.

## 13. Layer 1 : critères avant choix

Aucune idéologie ne tranche, des critères mesurables le font. Coût et latence d'ancrage et de règlement aux volumes visés ; disponibilité des données et preuve de disponibilité ; finalité et réorganisation ; vérifiabilité formelle des contrats et de l'environnement d'exécution ; maturité des outils et des audits ; décentralisation effective des validateurs et des séquenceurs ; juridiction et conformité européenne ; coût de sortie et portabilité des preuves ; énergie du consensus ; qualité de la communauté de développement. Les familles candidates couvrent la couche 2 sur Ethereum, la chaîne applicative Cosmos ou équivalent, la parachain ou le sous-réseau, la chaîne monolithique à haute capacité, et l'ancrage seul sur une chaîne établie avec règlement ailleurs.

La trajectoire prudente est en trois temps. D'abord hors chaîne signé avec journal de transparence et ancrages périodiques peu coûteux, la plateforme prouvant son usage avant son infrastructure. Ensuite règlement des séquestres et des crédits sur la couche la mieux notée aux critères, avec preuves portables. Enfin, seulement si le volume ou la souveraineté l'exigent, chaîne applicative propre héritant de la sécurité d'un ensemble plus large. Chaque temps conserve la possibilité de changer de couche sans perdre l'historique, car les attestations et les artefacts vivent hors chaîne et leurs empreintes sont le seul lien.

## 14. Sujets complétés

Licence et propriété intellectuelle : chaque artefact déclare sa licence, les contributions rémunérées précisent les droits cédés, les corpus tiers sont vérifiés avant reprise, la marque K7PL est protégée séparément du code. Sécurité de la chaîne d'approvisionnement : construction reproductible, provenance signée, nomenclature des composants, politique d'admission des dépendances, divulgation coordonnée avec délais publics. Vie privée : minimisation, chiffrement de bout en bout des communications, droit à l'effacement confronté à l'immuabilité par le chiffrement et la destruction de clés, jamais par la promesse d'effacer une chaîne. Accessibilité et internationalisation : interfaces utilisables au clavier et au lecteur d'écran, documentation multilingue rémunérée comme contribution, seuils d'entrée bas pour les non-spécialistes. Modération : règles publiques, décisions motivées et signées, appels, protection contre le harcèlement, séparation entre modération des espaces et évaluation des artefacts. Archivage : dépôt des versions marquantes avec DOI, conservation par des archives logicielles pérennes, rejeu des artefacts scientifiques. Interopérabilité : interfaces vers les écosystèmes existants, WebAssembly comme cible et comme source, liaisons vers les bibliothèques système, import des corpus et des historiques. Observabilité : métriques publiques de santé du commun, délai de revue, concentration des mainteneurs, couverture des corpus, coût par évaluation, avec la discipline qu'une métrique devient une cible dès qu'elle paie. Énergie : mesure du coût énergétique des évaluations et de l'hébergement, budget carbone des rondes de primes. Assurance et responsabilité : couverture des fournisseurs professionnels, fonds d'incident, limites explicites des garanties. Partenariats : universités pour les corpus et les cohortes, industriels pour les problèmes réels et le financement, fondations pour la neutralité. Standardisation : les interfaces stables, problèmes canoniques et protocoles de mesure, peuvent devenir des spécifications publiques réutilisables hors K7PL, ce qui diffuse le projet sans le diluer.

## 15. Relations moyens-fins

| Fin | Moyen | Mécanisme | Preuve de réussite | Effet pervers | Garde-fou |
|---|---|---|---|---|---|
| Améliorer les algorithmes | problèmes canoniques et défis | prime au déplacement du front de Pareto | mesures reproductibles, contestations tranchées | optimisation du banc | corpus secrets renouvelés, mesures multiples, données brutes |
| Réduire la duplication | prime de fusion et de dépréciation | fusion rémunérée au-dessus de la variante | variantes retirées, migrations réussies | fusion forcée d'usages distincts | maintien du droit de publier sans prime |
| Apprendre K7PL | échelle de problèmes et mentorat cosigné | progression par artefacts évalués | portfolio vérifiable, rétention des cohortes | gamification, comptes multiples | réputation par artefacts, coût des actes |
| Attirer par le jeu | hackathons, code golf, corpus publics | formats séparés, métriques séparées | conversion vers problèmes canoniques | classement sans transfert | passerelles explicites vers les bibliothèques |
| Couvrir le réel | Rosetta Code, POSIX, corpus de filiation | primes unitaires par tâche et par assertion | couverture mesurée, conformité par assertion | couverture cosmétique | triptyque idiomatique, performant, prouvé |
| Valoriser le volontariat | réputation, crédits, primes, rétroactif | monnaies séparées, conversions asymétriques | contributeurs récurrents, relève des mainteneurs | farming, anneaux de complaisance | signaux coûteux, fenêtres de contestation |
| Rendre la revue fiable | revue signée et responsable | réputation de revue, rémunération des revues critiques | défauts trouvés avant publication | complaisance, lenteur | seuils, rotation, audit des revues |
| Sécuriser la chaîne | attestations, construction reproductible | provenance signée, admission par politique | artefacts vérifiables de bout en bout | théâtre de conformité | niveaux d'intégrité explicites, rejeu |
| Financer le commun | hébergement, support, subventions, quadratique | puits de demande réel avant tout jeton | revenu récurrent couvrant la maintenance | spéculation, capture par les gros donateurs | plafonds, résistance Sybil, transparence du trésor |
| Héberger le commercial | marché de fournisseurs, séquestre, preuves de service | paiement libéré sur preuves | disponibilité mesurée, migrations réussies | concentration, enfermement | sortie ordinaire, journal portable, juridictions au choix |
| Gouverner sans capturer | mandats limités, seuils, droit de bifurcation | décisions attachées aux artefacts | export complet testé, appels tranchés | plutocratie des jetons | vote par réputation contextuelle, pas par solde |
| Prouver les axes de K7PL | discriminants et conditions de falsification | chaque objectif projeté reçoit son épreuve | résultats publics, y compris négatifs | sélection des résultats favorables | protocoles préenregistrés, données brutes |

## 16. Effets d'opportunité et boucles

La boucle principale relie le corpus à l'hébergement. Les corpus publics attirent des apprenants ; les apprenants produisent des implémentations évaluées ; les implémentations forment des bibliothèques fiables ; les bibliothèques rendent les applications K7PL crédibles ; les applications demandent de l'hébergement distribué ; l'hébergement paie les fournisseurs et alimente le fonds du commun ; le fonds finance primes, maintenance et nouveaux corpus. Chaque maillon est un produit vendable ou finançable séparément, ce qui permet de démarrer par le maillon le moins coûteux sans attendre les autres.

La boucle scientifique relie la plateforme à la spécification. Chaque défi mesuré éprouve une projection de la spec, performance parallèle, sûreté mémoire, isolation, déterminisme distribué ; chaque échec localise une obligation ou réfute une ambition ; la spec corrigée rend les défis suivants plus nets. La plateforme devient l'instrument de falsification permanent du langage, et ses jeux de données, citables avec DOI, nourrissent publications et enseignement. La réimplémentation des théorèmes cités, objectif d'auteur à terme, trouve ici son découpage en problèmes canoniques prouvés un à un.

La boucle d'outillage relie l'usage aux outils. Les frictions observées dans les cohortes, diagnostics incompris, lenteurs, erreurs fréquentes, deviennent des problèmes canoniques d'outillage ; les outils améliorés abaissent le seuil d'entrée ; le seuil abaissé élargit les cohortes. Les traces d'apprentissage, recueillies avec consentement, alimentent la recherche en IHM sur l'utilisabilité du langage en configurations distinguées, langage brut, avec serveur de langage, avec diagnostics.

Les effets d'opportunité latéraux méritent d'être nommés, car ils peuvent valoir autant que l'objectif initial. Un registre d'attestations fiable sert la reproductibilité scientifique au-delà de K7PL. Un nœud personnel déterministe sert la souveraineté numérique des petites organisations. Un marché d'hébergement à sortie ordinaire sert les acteurs publics européens soucieux de dépendance. Un corpus de problèmes prouvés sert l'enseignement des méthodes formelles. Une réputation portable et dépliable sert le recrutement sans diplôme. Chacun de ces débouchés peut financer le commun avant que le langage atteigne sa maturité complète, à condition de ne pas laisser le débouché redéfinir le projet.

Les boucles négatives sont symétriques et doivent être instrumentées dès le départ. Une prime mal conçue attire le farming, qui dégrade le corpus, qui décourage les contributeurs sérieux, qui concentre la gouvernance. Un jeton spéculatif attire un public qui ne code pas, dont les votes et la pression de prix déforment les priorités. Un hébergement concentré chez quelques fournisseurs recrée le point de capture que la distribution devait retirer. Une réputation devenue score unique devient une cible, puis une monnaie, puis un marché noir. Les indicateurs d'alerte correspondants, part des évaluations sans évidence externe, concentration des fournisseurs et des évaluateurs, délai de revue, taux de contestations victorieuses, font partie du tableau de bord public.

## 17. Risques et anti-patrons

Le risque majeur est la prématurité : construire la plateforme avant que le langage soit utilisable par des tiers déplace l'effort du cœur vers la périphérie et promet une communauté à un outil qui ne la retient pas encore. Le deuxième risque est la financiarisation précoce, jeton avant usage, qui sélectionne le mauvais public et crée des obligations juridiques et morales envers des détenteurs. Le troisième est la métrique unique, rang de dépendances, score de réputation, nombre de paquets, qui sera optimisée contre le commun, comme l'a montré le farming de tea.xyz. Le quatrième est la copie d'Urbit comme esthétique, rareté, hiérarchie, langage barrière, sans ses raisons. Le cinquième est la gouvernance simulée, votes et mandats pour une communauté encore inexistante, alors que les substituts honnêtes du démarrage sont la transparence, les délais d'annonce, les contrôles automatisés et l'archivage.

## 18. Séquence par portes

Phase zéro, registre signé hors chaîne : problèmes canoniques initiaux, corpus Rosetta et POSIX découpés, attestations, journal de transparence, ancrage périodique. Porte de sortie : un tiers peut vérifier chaque évaluation sans faire confiance à l'opérateur. Phase un, défis et primes en monnaie ordinaire : front de Pareto, fenêtres de contestation, rondes rétroactives resserrées, cohortes d'apprentissage. Porte : des contributeurs extérieurs reviennent et des bibliothèques survivent à leur auteur. Phase deux, nœud personnel K7PL : journal déterministe, identité portable, réplication entre pairs de confiance, applications signées. Porte : migration et reprise par tiers démontrées. Phase trois, marché d'hébergement : fournisseurs communautaires, séquestre, preuves de service, crédits adossés au service. Porte : disponibilité mesurée et sortie ordinaire testée. Phase quatre, commercial et règlement : partage de revenu d'usage, fournisseurs professionnels, choix de couche de règlement aux critères, personne morale et conformité. Porte : revenu récurrent couvrant la maintenance du commun. Phase cinq, jeton éventuel : seulement si le marché d'hébergement exige un actif de règlement propre, avec cadre MiCA préparé et puits de demande démontré.

Exemple pilote complet, à l'échelle minimale : le problème canonique de la table de hachage persistante. Spécification et propriétés publiées, corpus de tests et protocole de mesure préenregistrés, implémentation de référence par l'auteur, défi ouvert avec prime au déplacement de frontière, une implémentation externe plus rapide mais sans preuve, une deuxième prouvée mais plus lente, le front de Pareto affichant les deux sans vainqueur unique, revue signée des deux, contestation d'une mesure tranchée par rejeu, fusion des qualités dans une troisième implémentation primée, apprenant de cohorte documentant le problème et recevant sa première attestation de documentation, bibliothèque recommandée, mainteneur déclaré avec successeur. Ce pilote éprouve en un seul fil le problème canonique, la compétition coopérative, la preuve, la mesure, la revue, la contestation, l'apprentissage et la maintenance, avant tout choix de chaîne.

## 19. Arbitrages d'auteur

Premier arbitrage, régime d'adresses : gratuites et abondantes, payantes à prix coûtant, rares et cessibles. Deuxième, ordre des chantiers : bibliothèques et corpus d'abord, nœud personnel d'abord, ou les deux en parallèle borné. Troisième, licence des bibliothèques du commun : permissive, copyleft, double licence avec partage de revenu. Quatrième, forme juridique et pays d'établissement, avec ses effets sur les récompenses et la conformité. Cinquième, place du jeton : jamais, tardif et conditionné au marché d'hébergement, ou fondateur. Sixième, poids du vote : réputation contextuelle seule, réputation et ancienneté, ou part limitée au solde. Septième, pseudonymat : protégé sans condition, ou identité civile requise pour les actes rémunérés élevés. Huitième, périmètre commercial initial : hébergement seul, hébergement et support, ou place de marché d'applications complète.

## Sources

Urbit, architecture et espace d'adresses : https://github.com/urbit/urbit.org/blob/HEAD/public/blog/bootstrapping-urbit-from-ethereum.md et https://cp4space.hatsya.com/2021/05/12/urbit-for-mathematicians/ . Radicle, forge pair à pair signée : https://radicle.dev/guides/protocol . Attestations et provenance : in-toto, SLSA et Sigstore, synthèse https://nhimg.org/slsa-and-build-provenance-guide . Financement des biens communs, quadratique et rétroactif : https://brenner-axiom.b4mad.industries/research/2026-03-03-sustainable-funding-digital-public-goods/ . Farming du rang de dépendances chez tea.xyz : https://nesbitt.io/2026/06/11/what-happened-to-tea.html . Hébergement décentralisé, enchères et séquestre : https://akash.network/docs/learn/core-concepts/deployments/ . Cadre européen des crypto-actifs : https://eur-lex.europa.eu/FR/legal-content/summary/european-crypto-assets-regulation-mica.html . Rosetta Code, taille du corpus : https://en.wikipedia.org/wiki/Rosetta_Code . Open POSIX Test Suite, conformité par assertion : https://github.com/linux-test-project/ltp/blob/master/testcases/open_posix_testsuite/README .
