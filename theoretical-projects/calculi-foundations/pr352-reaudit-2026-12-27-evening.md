<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Re-audit of #352, 27 December 2026, evening (record)

This file keeps, as received, « Réaudit PR #352, état du 27 décembre 2026 au soir », which the author shared on
31 December 2026. It reviews #352 at `2aa4e435`, 24 commits after the morning review, and sets three
conditions for merging.

The text is kept in French, its original language, and is not edited. It is not normative and records no decision. It was prepared for the author by a third-party assistant, as the author reports; its author is not recorded here.

`2aa4e435` is an ancestor of #352's head `ee7cc707`, 195 commits earlier. Its counts are superseded (4 of 101
roadmap entries open, 391 bibliography entries, 467 declarations in the axiom contract), and its verdict does
not cover the later commits. [The study](README.md#reviews-of-352) gives the status of each of its conditions.

---

# Réaudit PR #352, état du 27 décembre 2026 au soir

Objet : draft PR #352, tête 2aa4e435, 24 commits depuis l'audit du matin à 915c6d6c, fusion visée avant PR #350. Références : audit du matin, prompt de relance transmis à ChatGPT avec ambitions, invariants et six corrections. Méthode : trois vérifications sur pièces en posture reviewer hostile, corrections, théorie, bibliographie CI et fusion.

## Verdict

Avancée réelle et substantielle. Cinq corrections sur six corrigées, la sixième nommée en gates. Ambitions restaurées comme cibles avec obligations, transcriptions fidèles et bornées honnêtement, dérive silencieuse devenue choix visibles étiquetés engagements. Fusion défendable comme tranche d'ancrage et de transcription, pas comme fermeture des leviers μ et Gorla, 85 entrées sur 101 toujours ouvertes, après trois conditions : CI de tête conclue verte avec agrégat, corps de PR régénéré à la tête, deux corrections de formulation, signe d'égalité de l'équation et titre du théorème de progrès. Reste le passage décisif : de la transcription générique à l'instantiation K7PL, zéro instantiation à ce jour.

## Matrice avant, après

| Point | Matin, 915c6d6c | Soir, 2aa4e435 | Reste |
|---|---|---|---|
| Résidu TypingRules | Contradiction interne bloquante | Corrigé, famille entière cherchée | Rien |
| Équation fondamentale | Supprimée, inclusion niée | Restaurée reformulée, Sed 3,2,1, plongement π sessions et Join, transport modal, engagements | Valider reformulation comme décision d'auteur, égalité assertée contre statut, aucun énoncé qualifié |
| Church | 1932 ajouté contre choix 1936 | 1932 retiré, 1936 seul, raison écrite | Rien |
| Arbitrages du lot | Absorbés sans trace | Table de disposition par passage | Choix appliqués puis listés, procédure avant feu vert non suivie |
| Baseline et comptes | Circulaire, 93 contre 101 | Réancrée cc2898ac, réconciliés, script | Rien |
| Style | 15 occurrences, 35 lignes longues | Zéro occurrence, deux en-têtes Verso | Rien |
| Levier μ | LTS défini, aucune formule, équité absente | C6 sûreté, service, réponse, famine, WF et SF, parité Wilke, Lamport transcrit | Équité K7PL sur LTS à définir, classes de pas non raccordées aux étiquettes |
| Levier Gorla | Critères énoncés | Inchangé en substance, Peters transcrit | Vérification critère par critère ouverte, aucun sens vérifié pour K7PL |
| Généalogie et contrastes | CCS, CSP, Erlang absents | Hewitt, Agha, Hoare CSP, Erlang OTP, Pony distingués bornés | CCS et ambients absents non dits |
| Revendications | Réduites en silence | Restaurées comme cibles avec obligations | Titre progrès contre sa note, validation d'auteur |
| Transcriptions | Aucune | Lamport, Tarski, Peters, Jacobs fidèles bornées | Zéro instantiation K7PL, preuves génériques |
| Démonstrations | Obligatoires sans déclassement | Procédure de déclassement créée, aucun approuvé | Petri, PEPA, élection maintenus, priorité transcriptions à arbitrer |
| Bibliographie | 285, propre | 298, propre, échantillon exact | Wilke sans date, DOI absents, OTP péremption, Levy pages sans source |
| CI | Verte 30 checks | Tête non conclue, aucun échec, agrégat absent | Attendre conclusion verte |
| Corps de PR | À la tête | Périmé de cinq à huit commits | Régénérer avant fusion |
| Fusion #350 | Réconciliation à nommer | Quatre gates, merge-tree confirmé, cinq fichiers, deux conflits réels | Sortie de draft par Cyprien |

## Diagramme de décision fusion

```mermaid
flowchart TD
    A[Tête 2aa4e435<br/>24 commits depuis audit] --> B{CI conclue verte<br/>agrégat présent}
    B -->|non| W[Attendre, ne pas fusionner<br/>sur CI ancienne]
    B -->|oui| C{Corps de PR régénéré<br/>égalité et titre corrigés}
    C -->|non| R[Régénérer et corriger<br/>deux formulations]
    C -->|oui| D{Reformulation équation<br/>validée par Cyprien}
    D -->|non| V[Arbitrage d'auteur<br/>Sed, transport modal, productivité]
    D -->|oui| F[Fusion #352 avant #350<br/>tranche ancrage et transcription]
    F --> G[#350 paie réconciliation<br/>toolchain, profils 48, deux conflits]
    F --> H[Passage décisif restant<br/>instantiation K7PL, μ et Gorla]
```

## Écarts et risques restants

Un, choix de conception nouveaux étiquetés engagements, Sed, π sessions, transport modal, productivité L2, à valider comme décisions d'auteur. La procédure du prompt, liste avant feu vert, n'a pas été suivie à la lettre : choix appliqués puis listés. La visibilité est réparée, la séquence décisionnelle reste à imposer.

Deux, transcriptions génériques sans instantiation : Lamport définitions exactes, seule preuve une tautologie ; Tarski sans instance CompleteLattice, raccord déductif non écrit ; Peters lemme exact, nom Simulation trompeur, aucun sens vérifié pour K7PL et le wiki le dit ; Jacobs fini binaire, faits non exportés. Aucune ne prouve quoi que ce soit sur transitions, sessions ou effets K7PL. Priorité déclarée aux transcriptions, preuves originales différées au noyau : choix de priorité et de quota GPT à arbitrer, risque de consommer le quota en littérature pendant que μ et Gorla restent ouverts.

Trois, formulations à corriger avant fusion : signe d'égalité de l'équation asserté contre statut d'engagement, aucun énoncé qualifié portant l'équation ; titre du théorème de progrès contredisant sa note sur le pool ; classes de pas de l'équité non raccordées aux étiquettes LTS ; CCS et ambients absents non dits.

Quatre, inflation bibliographique 285 vers 298 en une journée, propre mais à surveiller, Wilke entrée la plus faible, DOI Lamport et Tarski absents alors qu'ils existent, Erlang épinglé OTP à péremption silencieuse, pages Levy changées sans source citée.

## Recommandations par ordre

Un, attendre CI de tête conclue verte avec agrégat, ne pas fusionner sur les 30 verts du matin. Deux, régénérer le corps de PR à la tête, corriger égalité et titre de progrès. Trois, valider ou amender la reformulation de l'équation et les choix Sed, transport modal, productivité, comme décisions d'auteur enregistrées dans les artefacts. Quatre, arbitrer priorité transcriptions contre instantiation K7PL et déclassement des voisins, Petri, PEPA, élection, au regard du quota GPT. Cinq, fusionner #352 avant #350 comme tranche d'ancrage et de transcription, sortie de draft par Cyprien, réconciliation #350 en quatre gates déjà nommée. Six, lot suivant : instantiation, équité définie sur le LTS K7PL, Gorla critère par critère, raccords classes de pas et étiquettes.

Synthèse : le prompt a été entendu, les ambitions sont restaurées comme cibles obligées, la dérive est devenue visible et arbitrable. La fusion est défendable sous les trois conditions nommées. Le chantier calculi reste ouvert à 85 entrées sur 101, et son passage décisif, instancier, n'a pas commencé.
