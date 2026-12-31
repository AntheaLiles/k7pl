<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Re-audit of #352, theoretical contributions, 27 December 2026, evening (record)

This file keeps, as received, « Réaudit PR #352, tête 2aa4e435 : apports théoriques depuis 915c6d6c », which the
author shared on 31 December 2026. It is the theoretical companion of [the evening re-audit](pr352-reaudit-2026-12-27-evening.md),
read through a connector without running code.

The text is kept in French, its original language, and is not edited. It is not normative and records no decision. It was prepared for the author by a third-party assistant, as the author reports; its author is not recorded here.

Most of its remaining actions became [the atomic fixes](pr352-atomic-fixes-2026-12-27.md). Still true at
`ee7cc707`: none of the transcriptions instantiates K7PL, and `proofs/README.md` documents two of them.

---

# Réaudit PR #352, tête 2aa4e435 : apports théoriques depuis 915c6d6c

Date : 27 décembre 2026 soir. Posture reviewer hostile. Périmètre : 24 commits depuis l'audit précédent, tête 2aa4e435, lecture par connecteur uniquement, aucun code du dépôt exécuté, compilation et sorties d'axiomes non revérifiées localement. Trois rapports partiels : transcriptions, spec, évidence et bibliographie.

## Verdict

Avancée réelle et substantielle, ambitions restaurées comme cibles avec obligations, transcriptions fidèles et bornées honnêtement. Aucune des quatre transcriptions ne prouve quoi que ce soit sur les transitions, sessions ou effets K7PL : résultats génériques, zéro instantiation. Le levier μ avance en énoncé et en transcription, l'équité K7PL sur le LTS reste à définir. Gorla reste énoncé critère par critère, vérification ouverte. Corps de PR périmé de cinq commits, bloquant comme pièce de revue. CI tête non conclue au contrôle, aucun échec.

## Matrice levier contre état

| Levier ou apport | État à 2aa4e435 | Niveau d'évidence | Écart restant |
|---|---|---|---|
| Équation fondamentale | Restaurée, deux engagements, obligation restent à établir | Énoncé cible, ambition réelle | Signe égalité asserté contre statut engagement, aucun énoncé qualifié, fragment modal et systèmes non définis chapitre 1 |
| Pôle μ et propriétés | Logique chapitre 6, sûreté, service, réponse, famine, WF et SF, parité Wilke bornée | Énoncé plus transcription Lamport | Classes de pas non raccordées aux étiquettes LTS ni occurrences, équité K7PL à définir, lien équité-chemins à justifier |
| Équité Lamport 5.3 | Définitions 17 et 18 exactes, bégaiement et Enabled | Transcription, seule preuve ◇□p vers □◇p | Ni système, ni ordonnanceur, aucune instantiation runtime |
| Tarski théorème 1 | Formules exactes, complétude en propriétés universelles | Transcription | Pas d'instance CompleteLattice sur sous-type, raccord point fixe déductif non écrit, README peut survendre |
| Points fixes | Modaux, déductifs, foncteurs distingués, coût d'itération isolé | Énoncé | Tarski cité une fois, raccord déductif absent |
| Gorla | Critères énoncés avec écarts, Peters van Glabbeek mobilisés bornés | Énoncé et transcription générique | Vérification ouverte, aucune équivalence source définie, fragment à délimiter |
| Correspondance opérationnelle | Lemme 3.14 exact deux sens, restriction extensionnelle | Transcription substantielle | Nom Simulation trompeur, caractérisation trivialement satisfiable, référence Isabelle non épinglée, aucun sens vérifié pour K7PL, wiki le dit |
| Sessions Jacobs | Énoncé exact, views vérifié cas par cas | Transcription finie binaire | Coïncidence définition littérale non formalisée, faits dual et encode non exportés, flèche sans linéarité, délégation et sous-typage absents dits |
| Généalogie acteurs | Hewitt, Agha, Hoare CSP, Erlang OTP, Pony distingués avec bornes | Énoncé sourcé | CCS et ambients absents non dits, aucun contraste arènes ambients, notices OTP non épinglées |
| Datalog | Cas positif séparé du moteur déductif, frontières décidabilité | Énoncé | Case plan corps PR cochée au-delà, domaine général sur positif booléen |
| Revendications restaurées | Parallélisme L3 typé, isolation bornée, déterminisme distribué défini, fidélité conditionnelle Sim chemins finis, pleine abstraction ouverte | Cibles avec obligations | Titre théorème progrès contredit sa note pool, aucun énoncé qualifié sur plusieurs restaurations |
| Inclusions contre extensions | Distinction avec contre-exemple Hyland Plotkin Power borné | Énoncé | Vérification sur fragment K7PL ouverte |
| Productivité, attente, progrès | Productivité contre évaluation finie tenue, cycles et progrès global distingués du local | Énoncé | Titre progrès à corriger, classes de pas à raccorder |
| Résidu TypingRules | Corrigé lignes 61-62, cohérent section modalités | Fait | Aucun sur ce point |
| Baseline et comptes | Base cc2898ac extérieure, références 265 vers 298, roadmap 16 85 101 stable, plan 53 | Réconcilié indépendamment | Audit sans compte courant, corps PR périmé cinq commits, en-têtes et dates périmés |
| Bibliographie | 34 clés ajoutées, SpecBib 298 sur 298, aucun placeholder ni doublon DOI | Échantillon primaire exact | DOI Lamport et Tarski absents, Wilke sans date ni lieu, OTP URL mouvantes, doublon antérieur à fusionner, Church 1932 invérifiable |
| CI tête | 25 runs, 20 success Verso inclus, 2 en cours, aucun échec, draft blocked | Non conclue au contrôle | Attendre PDF et compilation K, axiomes vides à confirmer par CI |

## Faits et inférences

Fait : les quatre transcriptions sont fidèles à l'échantillonnage des sources primaires et leurs en-têtes bornent ce qu'elles ne font pas. Fait : aucun sorry, admit ou axiome déclaré visible statiquement, contrat d'axiomes 115 déclarations, ensembles plausibles, propext seul fairness et sessions, vide Tarski et weak_iff. Inférence : les ensembles vides traversant Mathlib sont l'affirmation la plus forte, à confirmer par CI, exécution interdite ici. Fait : proofs/README.md ne mentionne ni OperationalCorrespondence ni SessionDuality, défaut documentaire principal côté preuves. Fait : aucune fermeture abusive dans la roadmap, 16 cochées citations et évaluation Gorla bornée, elle sous-déclare l'évidence nouvelle ; fermetures excessives localisées dans la copie du plan au corps de PR, duplication déjà divergente. Fait : rétrogradations Petri, PEPA, probabiliste refusées proprement, aucun lot fermé, distinctions fines tenues. Inférence : la priorité littérature est tenue, matrice 15 lignes 6 transcrites 9 ouvertes, 14 transferts à surveiller, mais périmètre des transferts non borné face aux 85 entrées ouvertes.

## Actions restantes par ordre

Un, mettre le corps de PR à la tête, cinq commits de retard, transcriptions et citations acteur OTP Pony portées, cases du plan sorties du corps vers fichier ou supprimées en double. Deux, corriger égalité de l'équation et titre du théorème de progrès, qualifier l'équation en énoncé state evidence. Trois, définir les classes WF et SF sur les étiquettes et occurrences du LTS, raccord équité-chemins justifié, c'est le passage de transcription à équité K7PL. Quatre, situer CCS et ambients ou dire leur absence avec contraste arènes. Cinq, écrire le raccord Tarski vers point fixe déductif, arbitrer instance CompleteLattice, paragraphes README des deux transcriptions absentes, renommer CorrespondenceSimulation, exporter faits views et dual, épingler référence AFP. Six, bibliographie, DOI Lamport et Tarski, Wilke daté et situé, OTP épinglé, Church 1932 nommé et cité ou décision retirée, doublon fusionné. Sept, vérification Gorla sur fragment délimité, levier toujours ouvert. Huit, CI tête conclue verte avant fusion, axiomes confirmés.

Synthèse : le prompt de relance a été entendu, équation et revendications restaurées comme ambitions obligées, lignée expliquée, baseline réancrée, résidu corrigé. Reste le passage décisif, de la transcription générique à l'instantiation K7PL, équité sur LTS, Gorla vérifié, sessions et correspondance appliquées au fragment. Fusion défendable après corps de PR à jour, deux corrections de surface et CI conclue, comme tranche d'ancrage et de transcription, pas comme fermeture des leviers μ et Gorla.
