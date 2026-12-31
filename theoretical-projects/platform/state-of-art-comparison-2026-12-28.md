<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# The platform against the state of the art, real projects and failures, 28 December 2026 (record)

This file keeps, as received, the consolidation « Plateforme K7PL confrontée à l'état de l'art, aux projets
réels et aux échecs », dated 28 December 2026, which the author shared on 31 December 2026. It consolidates
five reports (27,182 words, as the note states). The archive also held a byte-identical copy under the
name « Comparaison état de l'art, projets réels et échecs.md », which is not committed.

The text is kept in French, its original language, and is not edited. It is not normative and records no decision. It was prepared for the author by a third-party assistant, as the author reports; its author is not recorded here. The research reports it consolidates are not in the repository. Its external facts are listed, with what could be traced, in [the external claims](external-claims.md).

Its paid mentoring and stable-coin escrow are excluded by the later
[intent note](intent-note-2026-12-28.md), pending question E-1.

---

# Plateforme K7PL confrontée à l'état de l'art, aux projets réels et aux échecs

Statut : consolidation du 2026-12-28 de cinq rapports de recherche, 27 182 mots au total, conservés dans le dossier de travail de la plateforme. Les projets concrets de Cyprien ne sont pas encore intégrés, par sa décision de ne pas biaiser l'exploration ; la section finale dit comment ils seront confrontés à ce tableau.

## 1. Point de départ corrigé : les problèmes avant les chaînes

La taxonomie en seize problèmes des réseaux cryptographiques décentralisés, blockchain et autres, renverse la question du Layer 1. La majorité des besoins K7PL relèvent de mécanismes sans consensus global : journaux signés par auteur, adressage par contenu, gossip, types répliqués sans conflit, attestations, ancrage périodique. Le consensus global ne sert qu'à l'ordre des engagements financiers et à l'ancrage des racines de preuves. Choisir une couche devient choisir un service d'ancrage et de règlement aux critères mesurables, non fonder tout le système sur une chaîne. Les réseaux non blockchain portent une part réelle de la solution : Radicle pour les artefacts signés répliqués, IPFS et libp2p pour la distribution, Secure Scuttlebutt et Holochain pour les journaux et la validation locale, Matrix et Nostr pour la messagerie, Tor pour la vie privée de transport.

Deux tests s'appliquent à chaque mécanisme candidat, issus de la signature commune des échecs. Test du coût de simulation : simuler le signal récompensé coûte plus cher que le produire honnêtement. Test de la masse critique : la garantie tient avec les participants réellement attendus à chaque phase, pas avec la foule espérée. Un mécanisme qui échoue à l'un des deux est écarté, quelle que soit son élégance.

## 2. Comparaison par objectif

| Objectif K7PL | État de l'art | Projet réel le plus proche | Échec instructif | Verdict pour K7PL |
|---|---|---|---|---|
| Bibliothèques par amélioration | mesure multi-axe anti-Goodhart si axes coûteux à simuler | Drips, Deep Funding, Protocol Guild, rétroactif Optimism | tea.xyz, farming du rang de dépendances | aucun précédent ne mesure l'amélioration sur problème canonique, apport propre possible |
| Apprentissage progressif | gamification à effets bornés, équipes contre équipes mieux étayées | Exercism, Codewars, Advent of Code | score unique hétérogène, compétition globale abandonnée | exercices, analyse automatique forte, mentorat attesté et rémunéré, rangs par domaine |
| Hackathons, code golf | compétition bornée dans le temps | hackathons sponsorisés, kata communautaires | prototypes sans conversion en maintenance | porte d'entrée vers les problèmes canoniques, enchaînement revue et maintenance |
| Rosetta Code, POSIX | corpus sans vérification contre conformité par assertion | Rosetta Code, suites de conformité POSIX | couverture cosmétique | exécution, mesures et preuves ajoutées au corpus, jalons attestés pour POSIX |
| Valorisation du volontariat | effet d'éviction, petite incitation contre-productive | attestations ouvertes, répartition par les pairs à petite échelle | SourceCred arrêté, Coordinape fermé, quêtes rémunérées en fermeture | primes franches sur tâches bornées, flux de maintenance, réputation dépliable, pas de micro-prime généralisée |
| Consensus et preuves | quatre natures de vérité, mécanismes distincts | Radicle, attestations, garde partagée Safe | signature aveugle par l'interface, gouvernance simulée | consensus sur l'état canonique des artefacts et des verdicts, pas chaîne généraliste par défaut |
| Simili Urbit | journal déterministe, identité possédée | Urbit, entrée réelle par hébergement géré avec sortie | noms rares en déclin, Handshake, Namecoin | hébergement géré assumé au départ, co-garde, sortie vérifiable, rareté des adresses à arbitrer |
| Hébergement distribué commercial | marchés de ressources réels mais petits et subventionnés | Akash, Render, Filecoin, Arweave, Storj, Internet Computer | SONM, Substratum disparus, coordonnateur fragile | confiance bornée et prix stable d'abord, marché ouvert adossé à un service déjà utilisé |
| Jeton de participation DAO | concentration et apathie mesurées du vote par solde | crédit de service détruit à l'usage, vesting de contributeurs | Beanstalk, Steem, EOS, Aragon, quatre captures | caution, séquestre, paiement, engagement temporel ; vote par réputation contextuelle |

## 3. Le jeton de participation, verdict consolidé

L'hypothèse de Cyprien tient, déplacée. Trois volets indépendants convergent : la science mesure la concentration du vote pondéré par solde cessible, moins de dix participants contrôlant la majorité dans dix-sept systèmes sur vingt et un ; les projets réels montrent des jetons qui tiennent lorsqu'ils sont adossés à un service, crédit détruit à l'usage, crédit libellé en monnaie stable, vesting de contributeurs ; les échecs montrent quatre voies de capture du vote par solde, capital loué, achat de votes, délégation capturée, créance sur le trésor.

Les emplois solides du jeton sont bornés et précoces : caution affectée à un rôle avec perte sur faute prouvée, dès les premières primes et contestations ; séquestre et règlement des hébergements ; accès et priorité aux ressources ; engagement temporel par vesting ; signal de contribution lorsqu'il est émis contre artefact évalué et non cessible pendant qu'il sert de signal. Les emplois nuisibles sont tout aussi nets : pondérer la vérité scientifique, remplacer la réputation, donner créance sur le trésor, rémunérer des gestes sociaux simulables.

Deux formes restent en arbitrage d'auteur. Forme bicamérale : chambre du jeton pour le trésor et les paramètres économiques, corrigée par conviction et délégation, chambre de la réputation contextuelle pour le domaine, bibliothèques, revues, problèmes. Forme séquentielle : jeton de participation émis contre contribution évaluée, cessibilité différée, conversion en crédits d'hébergement ou en jeton d'usage lorsque le puits existe. Les deux formes se combinent, la séquence décrivant le temps, le bicaméral décrivant les pouvoirs.

## 4. Ce que les précédents corrigent dans le cadrage initial

Première correction, la continuité prime sur le mécanisme. Pause du financement rétroactif d'Optimism en janvier 2026, maintenance d'Allo et de Sablier, fermeture de Coordinape, arrêt de Tally, restructuration de Storj : l'opérateur disparaît ou se retire dans la vie normale d'un projet. Contrats immuables ou remplaçables par la communauté, licence libre, export complet testé et plan de reprise sont une exigence de première version. Open Collective, passé à une gouvernance d'utilisateurs, est le précédent positif.

Deuxième correction, la formule simple gagne. Pourcentage promis de Protocol Guild, hébergement fiscal d'Open Collective, enchères et séquestre d'Akash, destruction contre émission de Render : norme sociale ou service payant, plus formule simple et vérifiable. Scores globaux et vote proportionnel au solde concentrent ou se font jouer. La mesure exécutée sur problèmes canoniques peut tenir lieu de formule simple pour K7PL, parce qu'un tiers la rejoue.

Troisième correction, l'échelle décentralisée reste modeste. Centaines de nœuds Radicle actifs par semaine, dizaines de fournisseurs Akash, pendant que les primitives sans jeton, attestations et garde partagée, atteignent des dizaines de millions de comptes. La séquence se resserre : registre signé, attestations, hébergement de confiance bornée, puis marché ouvert et jeton adossés à un service déjà utilisé. Le simili Urbit lui-même entre par l'hébergement géré avec co-garde et option de sortie, pas par le nœud personnel pur.

Quatrième correction, la résistance Sybil est un budget, pas une promesse. L'impossibilité de Douceur borne ce que la cryptographie seule peut garantir ; le financement quadratique est optimal dans son modèle et fragile hors de lui. Chaque acte sensible déclare son hypothèse de confiance, coût des actes, présence en cohorte, attestations croisées, plafonds et décotes de corrélation.

Cinquième correction, la valorisation du volontariat change de régime. L'effet d'éviction et le prix de la petite incitation condamnent la micro-prime sur chaque geste. Primes franches sur tâches bornées, flux récurrents de maintenance, réputation dépliable vers ses évidences, reconnaissance scientifique : le partage est net entre ce qui se paie, ce qui se reconnaît et ce qui se prouve.

## 5. Séquence révisée

Registre signé et attestations d'abord, avec export et reprise testés dès la première version. Problèmes canoniques et mesure exécutée ensuite, primes franches et contestations cautionnées en crédit séquestré stable. Cohortes d'apprentissage et mentorat rémunéré en parallèle borné. Hébergement géré avec sortie vérifiable, puis fournisseurs communautaires sous caution. Jeton de participation émis contre contribution évaluée, fonctions bornées, gouvernance bicamérale à arbitrer. Marché ouvert et éventuelle cessibilité seulement adossés à un service payant déjà utilisé, cadre européen préparé avant toute offre publique.

## 6. Intégration des projets de Cyprien

Chaque projet concret communiqué sera confronté au même tableau : problème visé dans la taxonomie des seize, mécanisme exact, passage des deux tests, coût de simulation et masse critique, échelle réelle et état en 2026, précédent vivant le plus proche, échec le plus instructif, fonction du jeton éventuel dans la liste bornée, apport propre par rapport aux précédents. Un projet qui apporte un service payant, une norme sociale ou une formule simple vérifiable déplacera la séquence ; un projet qui repose sur un signal simulable ou un vote par solde devra répondre des captures documentées.

## Rapports sources

Problèmes des réseaux décentralisés, 5 540 mots. État de l'art scientifique, 4 341 mots. Projets réels, 9 037 mots, trente projets. Projets échoués, 4 303 mots, seize cas. Jeton de participation DAO, 3 961 mots, quatre options contrastées. Limites signalées par les rapports : chiffres auto-déclarés divergents chez Gitcoin, définitions contradictoires pour certains nœuds et volumes, total officiel Codewars introuvable, migration Akash sur source secondaire.
