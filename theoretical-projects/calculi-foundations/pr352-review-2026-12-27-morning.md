<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Review of #352 on the calculi, 27 December 2026, morning (record)

This file keeps, as received, « Vérification PR #352 : traitement des *-calculi au regard de l'inventaire »,
dated 27 December 2026, which the author shared on 31 December 2026. It reviews #352 at `915c6d6c` against
the inventory of [the study calculus by calculus](anchoring-by-calculus-2026-12-25.md).

The text is kept in French, its original language, and is not edited. It is not normative and records no decision. It was prepared for the author by a third-party assistant, as the author reports; its author is not recorded here.

#352's description already holds its disposition (« Disposition of the 27 December review »). #352 has moved
by more than two hundred commits since; [the evening re-audit](pr352-reaudit-2026-12-27-evening.md) and the
[atomic fixes](pr352-atomic-fixes-2026-12-27.md) follow it.

---

# Vérification PR #352 : traitement des *-calculi au regard de l'inventaire

Date : 27 décembre 2026. Objet : draft PR #352, Calculi foundations: evidence audit, corrections and demonstrations, branche research/calculi-foundations-demonstrations, tête 915c6d6c, 47 commits, 68 fichiers, 5 077 insertions, indépendante de la PR #350. Référence : inventaire Muse du 25 décembre 2026, rapport calcul par calcul 39 calculi, lot d'ancrage de la triade en cinq pièces et dix arbitrages, quatre leviers. Méthode : trois vérifications sur pièces en posture reviewer hostile, changements de spec, pilotage et démonstrations, bibliographie et CI ; faits et inférences étiquetés dans les rapports associés.

## Verdict

En bonne voie, et sur l'honnêteté des statuts meilleure que ce que l'inventaire demandait. Aucun paquet complet fermé annoncé, cases limitées à leur énoncé, actions composées ouvertes, classes d'évidence distinguées, contre-exemples et limites à côté des résultats, distinction exécution, vérification bornée, preuve tenue partout dans les textes lus, mouvement dominant de réduction des revendications. Un résidu contradictoire bloquant avant fusion, deux arbitrages d'auteur absorbés sans trace décisionnelle distincte, une baseline d'audit circulaire à réancrer, un compte périmé à réconcilier. Le traitement théorique avance dans l'ordre des leviers sans les fermer : ancrage et généalogie nettement avancés, Gorla énoncé sans vérification, pôle μ à moitié sans logique de propriétés ni équité définie.

## Matrice inventaire contre état PR

| Élément d'inventaire | État PR #352 | Évidence | Écart ou risque |
|---|---|---|---|
| Pièce 1, triade chapitre 1 | Intégrée, réécrite, affaiblie | Triade nommée, désambiguïsation μ supérieure au lot, Hennessy-Milner image-fini | Équation fondamentale supprimée, arbitrage non enregistré ; jonction, automates, fragment propriétés absents |
| Pièce 2, modalités temporelles C3 | Partielle et contradictoire | Nouvelle section excellente, νZ et μZ, Kozen, forme non théorème | Résidu lignes 60-61, contradiction interne directe, bloquant |
| Pièce 3, désambiguïsations | Intégrée | Π contre π, bornage quantique | Aucun écart relevé |
| Pièce 4, citations fondatrices | Intégrée | Plotkin, Honda, Caires-Pfenning, Wadler, Girard, Levy, Moggi | Réserve Girard plus honnête que le lot |
| Pièce 5, dix-neuf références | 17 sur 19, SpecBib régénéré | 285 entrées, aucun placeholder, échantillon vérifié | Gorla renommée champs exacts, Walukiewicz absent cohérent, Church 1932 hors lot |
| Levier 1, pôle μ et propriétés | À moitié | μ-calcul 0 vers 5 occurrences, LTS défini seul nouvel énoncé | Aucune logique de propriétés, équité ordonnancement absente, aucune formule |
| Levier 2, appareil Gorla | Énoncé, non vérifié | Cinq critères chapitre 4, écarts nommés, pleine abstraction négative | Aucune équivalence source définie, vérification ouverte |
| Levier 3, généalogie fondateurs | Nettement avancé | Church, Kozen, Hennessy, Honda, Wadler, Levy, Parigot, Janin, Moggi présents | CCS, CSP toujours absents, Erlang acteurs inchangé |
| Levier 4, absences dites | Partiel | λμ, μ protocole, quantique, déterminisme, encapsulation bornés | Contrastes OTP, ambients, Datalog cas III, homonymies restantes absents |
| 39 calculi | Correspondance exacte | 39 sous-titres, aucune perte ni ajout | Aucun |
| 101 entrées, 16 cochées | Comptage conforme | Citations et bornages cochés, aucune preuve revendiquée | Baseline d'audit circulaire, compte plan périmé 93 contre 101 |
| Plan 53 actions L1 à L7 | Ordre par dépendance | Protocole d'évidence, aucun lot fermé par citation ou prose | Démonstrations obligatoires sans sortie de déclassement |
| L1.1 transitions et LTS | Contrat honnête | Matrice règles C4 vers actions, blockers écrits | Pas un LTS complété, identité et trace ouvertes |
| Fork-join et profils | Candidat non normatif | 48 profils concordants, historique 40 réconcilié, preuves Lean sous prémisses | H1 bloquée, correspondance source différée au noyau |
| Bibliographie et CI | Propres et vertes | 30 checks, CI OK, SPDX, en-têtes 85 caractères max | Pages Levy incertaines, bibliography.md périmé avant PR |
| Cohérence PR #350 | Indépendance réelle | Recouvrement cinq fichiers, ni spec ni références | Toolchain 4.34 contre 4.36, profils 48 contre 40, second fusionné paie |

## Diagramme d'avancement par levier

```mermaid
flowchart LR
    I[Inventaire 25 décembre<br/>39 calculi, 101 entrées,<br/>lot triade, 4 leviers] --> A[Ancrage triade<br/>intégré réécrit<br/>équation supprimée à arbitrer]
    I --> G[Généalogie<br/>nettement avancée<br/>CCS CSP absents]
    I --> O[Gorla<br/>critères énoncés<br/>vérification ouverte]
    I --> M[Pôle μ<br/>LTS défini<br/>propriétés et équité absentes]
    A --> R[Résidu contradictoire<br/>TypingRules lignes 60-61<br/>bloquant avant fusion]
    M --> L[Lot logique de propriétés<br/>équité définie sur transitions]
    O --> V[Vérification critère par critère<br/>équivalence source définie]
```

## Écarts et dérives, posture hostile

Un, résidu contradictoire bloquant : la nouvelle section C3 raccorde les modalités temporelles au μ modal, le texte inchangé lignes 60-61 du même fichier dit qu'elles n'ont pas de forme héritée. Correction d'une phrase, à faire avant fusion, recherche de la même famille dans le corpus selon la règle des défauts.

Deux, arbitrages absorbés sans trace décisionnelle distincte : suppression de l'équation fondamentale remplacée par la traduction ne constitue pas une inclusion ensembliste, Church 1932 ajouté alors que le lot retenait 1936 contre les postulats, dix arbitrages du lot absorbés dans le travail. Alignements honnêtes sur l'évidence, mais décisions d'auteur à enregistrer dans les artefacts affectés, disposition motivée, pas à découvrir en diff. Renvois ultérieurs à l'équation supprimée non vérifiés hors spec, limite de la vérification.

Trois, baseline d'audit circulaire : l'audit prend un commit postérieur à l'intégration du lot triade puis constate l'ancrage déjà présent ; vrai à cette baseline, présenté comme état trouvé alors que c'est le travail de la PR. Traçabilité à réancrer avant branche pour que l'audit mesure ce qu'il prétend mesurer.

Quatre, compte périmé : plan d'exécution encore à 93 items ouverts contre inventaire 101 entrées, 85 ouvertes, sans réconciliation ; bibliography.md annonçait 254 entrées quand main en comptait 265. Comptes générés ou réconciliés, jamais maintenus à la main en double.

Cinq, démonstrations obligatoires sans sortie de déclassement motivé : charge considérable même pour voisins et contrastes, élection probabiliste, PEPA, Petri ; risque de consommer les leviers μ et Gorla, qui sont les risques d'attaque principaux. Sortie de déclassement avec raison écrite, ou séquencement explicite protégeant les leviers.

Six, concentration fork-join, mémoire H1 à H3, snapshots : justifiée en prérequis L1, mais H1 bloquée par Slice provisoire et règle d'élimination absente peut retarder L2 et L3 si le travail indépendant autorisé n'avance pas visiblement. Concentration à surveiller en vue de pilotage, pas à interdire.

Sept, style : 15 il faut ajoutés et 35 lignes ajoutées de plus de 120 caractères, contre règles de rédaction ; aucun gras, aucun tiret quadratin, aucun code de décision, aucun pair mis en défaut, aucune unicité sans portée. Passe de style ciblée sur les lignes ajoutées.

## Recommandations par ordre

Un, corriger le résidu TypingRules lignes 60-61 et chercher la famille entière des formulations n'ont pas de forme héritée ou équivalentes. Ancrage : contradiction interne directe relevée sur pièces.

Deux, enregistrer les arbitrages équation fondamentale et Church 1932 dans les artefacts affectés, disposition motivée, renvois à l'équation vérifiés dans tout le corpus. Ancrage : décisions attachées aux artefacts, disposition réinjectée type seL4.

Trois, réancrer la baseline d'audit avant branche et réconcilier les comptes 93, 101, 85, 254, 265, 285 par génération. Ancrage : traçabilité bidirectionnelle et liens seuls ne valent pas cohérence.

Quatre, lot logique de propriétés : équité faible et forte définies sur les transitions, sûreté, vivacité, famine en formules, raccord permanence et éventualité à ν et μ, mCRL2 en oracle externe si besoin. C'est le levier un, toujours ouvert, risque d'attaque principal avec Gorla.

Cinq, vérification Gorla critère par critère avec équivalence source définie, ou bornage explicite assumé par énoncé. Les critères énoncés sans vérification déplacent le risque, ils ne le ferment pas.

Six, sortie de déclassement motivé pour démonstrations obligatoires de voisins et contrastes, séquencement protégeant μ et Gorla, travail indépendant L2 et L3 visible pendant le blocage H1.

Sept, passe style il faut et lignes longues sur les ajouts, avant fusion, avec les contrôles existants.

Huit, décider l'ordre de fusion avec PR #350 en connaissance de cause : branche fusionnée en second paie portage toolchain 4.34 vers 4.36 et réconciliation profils 48 contre couverture Veil des 40. Choix d'auteur, coûts nommés des deux côtés, aucune recommandation sans ce chiffrage.

## Synthèse

Le traitement théorique est en bonne voie au sens précis suivant : inventaire repris sans perte ni gonflement, ancrage et généalogie intégrés au-delà du lot sur plusieurs points, revendications réduites plutôt qu'enflées, statuts honnêtes, CI verte, bibliographie propre. Il n'est pas en voie de fermeture : logique de propriétés et équité absentes, Gorla énoncé sans vérification, contrastes partiels, 85 entrées ouvertes sur 101. Les écarts bloquants sont petits et nommés, résidu contradictoire, arbitrages à enregistrer, baseline à réancrer ; les risques de fond restent les deux leviers ouverts. Fusion défendable après correction du résidu et enregistrement des arbitrages, comme tranche d'ancrage et de bornage, pas comme clôture du chantier calculi.
