<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# The author's notes against the comparison table, 28 December 2026 (record)

This file keeps, as received, the consolidation « Notes de Cyprien intégrées : adresses abondantes,
partage, services, technologies, jetons », dated 28 December 2026, which the author shared on
31 December 2026. It consolidates four reports (9,493 words, as the note states) built on the author's
notes.

The text is kept in French, its original language, and is not edited. It is not normative and records no decision. It was prepared for the author by a third-party assistant, as the author reports; its author is not recorded here. The research reports it consolidates are not in the repository. Its external facts are listed, with what could be traced, in [the external claims](external-claims.md).

It says an address regime is « retenu »; no such decision is recorded, and the other notes keep the regime
open (question E-2 in [the study](README.md#questions-for-the-author)). Its token list is excluded by the
later [intent note](intent-note-2026-12-28.md), pending question E-1.

---

# Notes de Cyprien intégrées : adresses abondantes, partage, services, technologies, jetons

Statut : consolidation du 2026-12-28 de quatre rapports, 9 493 mots, confrontant les notes personnelles de Cyprien au tableau comparatif. Deux idées de départ : la rareté des adresses n'existe pas en IPv6 ; les réseaux de partage décentralisés, torrent, archives exhaustives, mirroring, sont de bonnes inspirations.

## 1. Adresses abondantes, raretés déplacées

L'objection tient et se précise : la rareté Urbit est un choix économique dans le même espace de 128 bits qu'IPv6 distribue sans classe, et l'adresse auto-certifiante par hachage de clé est normée depuis la RFC 3972. Les raretés réelles deviennent le nom mémorisable, l'attention, la réputation et la bande passante servie. Régime retenu : identité gratuite et illisible, alias attestés par-dessus, noms familiers locaux, nom public à prix coûtant sans rente, résistance Sybil logée dans le coût des actes et non dans le nom. La légitimité vient des artefacts évalués, jamais de l'adresse.

## 2. Partage : distribuer n'est pas conserver

Torrent et archive sont deux fonctions opposées que le mot partage confond. L'essaim distribue le populaire, vérification par pièce, donnant-donnant local sans monnaie ni identité, réciprocité réelle mais exploitable par client stratégique mesuré, donc jamais rémunérée comme signal brut ; la semence meurt avec la demande. La conservation du canonique relève de la réplication entretenue : audit de répliques par vote sur empreintes à la LOCKSS, réparation conditionnée à la preuve d'avoir détenu une bonne copie, réplication par institutions aux intérêts divergents à la Software Heritage, index signé synchronisé en deux étapes à la Debian, graines permanentes budgétées, Arweave ramené à une réplique parmi d'autres de la classe canonique étroite. Architecture en couches : chaude en essaim, tiède en miroirs signés, archive en réplication institutionnelle, intégrité par les signatures et jamais par l'hébergeur.

## 3. Réseaux et services : tri

Écartés comme services, Helium et VPN décentralisés, même raison structurelle : payer un signal simulable produit la couverture simulée, vendre la sortie internet transfère la responsabilité aux contributeurs, orchestrateurs centralisés mesurés en 2026 ; seuls les crédits de service non cessibles d'Helium sont retenus comme mécanisme. Le mot oracle disparaît au profit d'attestateurs responsables multiples et contestables sous caution, un oracle fidèle rapportant sans faillir un marché manipulé. Tor et I2P restent des transports de vie privée à intégrer comme options, mesh borné par la physique, Holochain déjà au tableau comme validation locale sans consensus global. Le catalogue opérationnel des notes, DevOps, SecOps, FinOps, DataOps, DocOps, devient la forme commerciale immédiate de la valorisation : chaque service opérable par des contributeurs évalués, artefact, attestation et revenu par service, avant tout marché d'hébergement ouvert.

## 4. Technologies émergentes : tri en trois classes

Adoptées dès la conception : cryptographie post-quantique normalisée depuis août 2024, ML-KEM, ML-DSA, SLH-DSA, avec agilité cryptographique, signatures hybrides, ancrage et re-signature périodique pour un registre à longue vie, dépréciation de RSA et des courbes après 2030 et interdiction après 2035 ; stockage de bordure vérifiable ; fragmentation de tâche pour l'évaluation. En surveillance avec déclencheur chiffré : chiffrement homomorphe, en production sur périmètre étroit depuis décembre 2025, vote et allocation chiffrés dans le régime viable, mesure confidentielle de code hébergé hors régime, déclencheur au coût par bulletin inférieur au coût de la contestation évitée ; apprentissage fédéré, mature au régime des millions d'appareils, cohorte de quelques dizaines dans le régime inverse, statistiques agrégées consenties d'abord. Écartées : distribution quantique de clés, liaison optique dédiée d'environ 100 kilomètres, nœuds de confiance où la clé existe en clair, aucune signature, agences nationales la déconseillant en production générale ; réseaux de capteurs comme nœuds, authentification seule à 0,7 pour cent du budget énergétique contre 23,5 pour cent avec registre ; fragmentation d'état, aucune échelle visée ne la justifiant.

## 5. Taxonomie des jetons : liste minimale

La taxonomie mélange quatre natures, titre, créance de service, attestation, enregistrement, et la jetonisation n'ajoute de valeur que pour la circulation entre inconnus et la valeur perdable en caution. Partout ailleurs elle ajoute un marché, une surface d'attaque et une qualification réglementaire à un objet qui demandait une signature. L'attestation devient la primitive par défaut, soulbound et réputation comprise, révocable et expirante plutôt que définitivement liée.

| Instrument | Nature | Cessibilité | Puits de demande | Extinction |
|---|---|---|---|---|
| Crédit d'hébergement en monnaie stable | créance de service | bornée à la plateforme | hébergement, calcul, stockage | détruit à l'usage |
| Caution séquestrée stable | valeur perdable | non cessible pendant l'engagement | contestation, disponibilité, assertion | libérée ou perdue sur faute établie |
| Attestation révocable et expirante | légitimité | non cessible | évaluation, revue, mentorat | expiration, révocation contradictoire |
| Droit de vote dérivé | légitimité | non cessible, délégation bornée | gouvernance de domaine et de trésor | décroissance, inactivation |
| Nom à prix coûtant | enregistrement | transférable sans rente organisée | lisibilité publique | renouvellement à prix coûtant |
| Artefact enregistré | enregistrement | selon licence | évaluation, citation, dérivation | dépréciation avec migration |
| Billet semi-fongible | accès | transférable avant usage | hackathons, cohortes, événements | consommé à l'usage, historique conservé |
| Jeton cessible tardif, conditionnel | circulation entre inconnus | cessible | à démontrer | charge de preuve à établir avant émission |

Les mécanismes de rareté sont déclassés par les évidences : la destruction ne réduit l'offre nette que si elle dépasse émission et déblocages, seuls deux grands programmes récents y parvenaient ; le rachat financé par les frais est un transfert aux détenteurs, à comparer honnêtement au versement direct aux mainteneurs et au fonds du commun, qui sert la boucle de la plateforme sans exiger de prix. Le régime d'émission cohérent est budgétaire, décroissant, éteint lorsque le revenu d'hébergement couvre la maintenance. Titres, actifs réels, synthétiques, enveloppés, fractionnés et stables algorithmiques sont écartés du périmètre, chacun avec son échec documenté au rapport ; les stables adossés à monnaie ordinaire servent de libellé aux crédits et cautions, sans émission propre.
