<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Governance attached to artefacts, operational synthesis, 26 December 2026 (record)

This file keeps, as received, the note « Gouvernance K7PL attachée aux artefacts : synthèse opérationnelle », dated
26 December 2026, which the author shared on 31 December 2026. The archive also held a byte-identical
copy named « Synthèse opérationnelle gouvernance.md », which is not committed.

The text is kept in French, its original language, and is not edited. It is not normative and records no decision. It was prepared for the author by a third-party assistant, as the author reports; its author is not recorded here. The reports it draws on are not in the repository. Its counts describe the repository at its date; [the study](README.md#repository-facts-rechecked) rechecks them.

It summarises the [revision](artefact-attached-governance-2026-12-26.md) and adds two points: a 72-hour
public notice standing in for review by several people, and one question per metric.

---

# Gouvernance K7PL attachée aux artefacts : synthèse opérationnelle

Date : 26 décembre 2026. Synthèse opérationnelle de la révision ancrée : matrices, diagramme, gabarits, conseils et recommandations, chaque recommandation portant son ancrage, fait documenté, précédent nommé, norme ou fondation, ou choix d'auteur étiqueté. Règle directrice, choix de conception de Cyprien compatible avec les convergences des sources : commentaire et décision attachés à l'artefact affecté ; forge pour le changement en cours et les vues ; index généré, jamais structure détachée faisant foi.

## Diagramme du dispositif

```mermaid
flowchart TD
    A[Artefact primaire<br/>énoncé Verso, preuve Lean,<br/>profil TLA/Veil, code, registre] -->|identifiant stable inline| I[Index d'artefacts généré<br/>jamais édité]
    A -->|champ structuré<br/>décisions, obligations, issues| I
    Q[Question ou exploration<br/>discussion ou issue temporaire<br/>référence qualifiée artefact + version] -->|rentrée obligatoire| A
    D[Décision transverse<br/>artefact versionné relu en PR<br/>en-tête de traçabilité] -->|application artefact par artefact| A
    P[PR de changement<br/>fils de revue ancrés au diff<br/>DoD et plan de test par type d'artefact] -->|fusion : décision durable<br/>rentrée dans le texte| A
    I --> V[Vues de pilotage<br/>projet GitHub, rapports générés]
    I --> C[Contrôles CI<br/>liens bidirectionnels, liens suspects,<br/>fermeture sans évidence refusée]
    C -->|gate agrégé bloquant| P
    A --> M[Miroir et archives<br/>export versionné, Zenodo, Software Heritage]
    P --> M
```

Lecture du diagramme. L'artefact est le seul lieu qui fait foi. Question et décision transverse sont des lieux de passage à rentrée obligatoire. La PR est le lieu du commentaire fin pendant le changement, ancré aux lignes du diff, seul attachement fin que les forges offrent, fait documenté. L'index est généré depuis les artefacts, il alimente vues et contrôles, il ne se maintient pas à la main. Le miroir conserve ce que les archives ne conservent pas, la délibération de forge, argument Zenodo et Software Heritage.

## Matrice 1. Artefact par mécanisme d'attachement

| Artefact | Commentaire attaché | Décision attachée | Identifiant stable | Évidence attachée | Survie au clone | Ancrage |
|---|---|---|---|---|---|---|
| Énoncé de spec Verso | Fil de revue sur le diff de la section, puis rentrée dans le texte | Dans ou sous l'énoncé, raison et date, disposition réinjectée | Étiquette d'énoncé, type blueprint | state, evidence, méthode, liens preuve et profil | Oui | Blueprint, seL4, Isabelle |
| Section de spec | Fil de revue, en-tête de section | En-tête de traçabilité si décision transverse | Étiquette de section | Énoncés couverts, couverture générée | Oui | Cedar, Python PEP |
| Preuve Lean | Docstring, notes d'implémentation, fil de revue | Note d'implémentation dans le module | Nom canonique de déclaration | Audit d'axiomes, lake check --paranoid | Oui | Mathlib, doc-gen4 |
| Obligation de preuve en attente | proof_wanted hors bibliothèque, pas issue détachée | Rentrée dans l'énoncé à décharge | Identifiant d'obligation inline | Niveau d'évidence déclaré et revérifié | Oui | Mathlib Wanted |
| Profil TLA+ ou Veil | En-tête de famille de modèles, fil de revue | En-tête de traçabilité, questions non résolues | Identifiant de profil manifesté | Égalité d'états TLC, trust false, négatifs | Oui | Cedar, profils actuels |
| Code et outillage | Commentaire de conception dans les sources, fil de revue | Note de conception, trailers de commit | Chemin et CODEOWNERS | Checks requis, gate agrégé | Oui | CompCert, Linux, Rocq |
| Registre machine-lisible | Schéma et commentaire de registre | Entrée datée avec raison | Clé stable d'entrée | Validation de schéma en CI | Oui | SPICE SUP.8, registre CI actuel |
| Décision transverse | PR sur le fichier de décision | Artefact versionné, disposition réinjectée, rentrée par artefact | Identifiant de décision, en-tête complet | Application vérifiée artefact par artefact | Oui | Rocq RFC, seL4, OCaml, Cedar |
| Question ou exploration | Discussion ou issue temporaire | Aucune, rentrée obligatoire vers artefact | Référence qualifiée artefact et version | Réponse rentrée, fil pointant vers elle | Non, miroir requis | FAIR, Apache, InnerSource |
| Défaut ou contre-exemple | Issue citant identifiant et lien permanent, profil négatif permanent | Correction rentrée dans l'artefact | Identifiant d'artefact affecté | Reproduction mécanique, non-régression | Partielle, profil oui, fil non | JOSS, rOpenSci, pratique profils |

## Matrice 2. Situation par lieu, rentrée et contrôle

| Situation | Lieu primaire | Lieu temporaire admis | Rentrée exigée | Contrôle mécanique | Anti-patron |
|---|---|---|---|---|---|
| Commenter une ligne de spec | Fil de revue PR ancré au diff | Aucun | Décision durable dans le texte à la fusion | Liens internes, statuts à jour | Commentaire en discussion sans référence |
| Trancher un arbitrage d'auteur | Artefact affecté ou artefact de décision | Issue en choix contrastés | Choix et raison dans l'artefact | Index régénéré, liens bidirectionnels | Décision dans un fil fermé sans rentrée |
| Ouvrir une obligation | Énoncé ou profil concerné, identifiant inline | Issue citant l'identifiant | Décharge dans l'énoncé, evidence mise à jour | Fermeture sans évidence refusée | Obligation en issue seule, spec inchangée |
| Lancer une expérience écosystème | Artefact d'expérience versionné, critères avant | Issue de suivi | Verdict dans l'artefact, adoption rentrée par artefact | Pin, licence, audit d'axiomes | Critères déplacés après résultat |
| Signaler un défaut | Profil négatif ou test permanent | Issue de reproduction | Correction et famille recherchée | Non-régression, gate agrégé | Correction sans test, standard abaissé |
| Changer plusieurs artefacts | Artefact de décision transverse | Discussion d'exploration | Application artefact par artefact | En-tête complet, liens suspects | Décision transverse jamais rentrée |
| Piloter phases et priorités | Vues projet alimentées par index | Champs de pilotage temporaires | Aucune, vue seulement | Index généré, jamais édité | Projet comme source de vérité |
| Archiver une release | Dépôt, Zenodo, Software Heritage | Release forge | Miroir d'export versionné | Restauration testée | Forge seule comme archive |

## Gabarits

En-tête de traçabilité, artefact de décision et famille de modèles, précédent Cedar et Python, champs adaptés en choix d'auteur étiqueté : identifiant stable ; artefacts affectés par identifiant ; issues et PR de référence ; dates d'état ; questions non résolues ; méthode de vérification et seuil ; disposition motivée ; rentrée par artefact, fait ou reste. Champ structuré dans l'artefact, convention à construire nommée comme telle : identifiant ; décisions applicables ; obligations ouvertes ; issues ouvertes ; évidence et méthode ; dernière vérification, commit et date. Formulaire de PR par type d'artefact, DoD et plan de test : artefacts affectés par identifiant ; risques ; méthodes ; seuils ; règle d'arrêt ; évidences produites ; rentrées faites ; liens suspects résolus ou assumés. Trailers de commit, précédent Linux : décision appliquée, revue, provenance agent ou humain, obligation déchargée, chacun référençant un identifiant stable.

## Conseils et recommandations, par rendement

Un, commencer par les identifiants stables et l'index généré, avant tout transfert. Ancrage : blueprint, FAIR identifiants par composante et version, SPICE traçabilité bidirectionnelle. Sans identifiant stable, tout attachement retombe en lien permanent fragile ; avec, forge, index, contrôles et miroir deviennent mécaniques. Choix d'auteur : grain des identifiants, énoncé, section, profil, entrée de registre.

Deux, rentrée obligatoire comme règle unique et vérifiable. Ancrage : Apache, discours ramené sur la liste et décisions publiques ; InnerSource, RFC nommant les artefacts affectés, commentaires au même endroit, clôture datée ; seL4, disposition réinjectée. Toute question, discussion ou issue temporaire cite l'artefact et sa version et se ferme en pointant vers le texte rentré ; contrôle CI sur les fermetures sans rentrée.

Trois, DoD par type d'artefact dans les formulaires de PR et les checks requis, pas dans des objets détachés. Ancrage : limites forge documentées, formulaires contraignants à la création seulement, fermeture sans évidence non empêchée par la forge ; SPICE, liens seuls ne valent pas cohérence. La garantie vient des contrôles, gate agrégé, audit d'axiomes, égalité d'états, liens suspects.

Quatre, décisions transverses comme artefacts versionnés relus, jamais comme issues de gouvernance. Ancrage : Rocq, seL4, OCaml, Jupyter, décision en PR sur fichier, fusion ou disposition comme acceptation ; Cedar et Python pour l'en-tête. Application vérifiée artefact par artefact, sinon décision déclarée non appliquée.

Cinq, projet GitHub en vues seulement, alimentées depuis l'index. Ancrage : capacités forge, projets comme vues sur objets, champs de pilotage temporaires contre gouvernance durable ; CNCF, écrire comment le projet fonctionne déjà, charte exacte plutôt que flatteuse. Si une vue et un artefact divergent, l'artefact gagne et la vue se régénère.

Six, miroir d'export dès le pilote, restauration testée. Ancrage : archives conservent les fichiers, pas la délibération de forge ; ACM Available, forge seule insuffisante ; limites d'export GitHub documentées. Export périodique en fichiers versionnés, schéma documenté, dépôt témoin de restauration.

Sept, ne pas simuler ce qui suppose plusieurs personnes. Ancrage : OpenSSF gold, Apache PMC, Eclipse viabilité, deux relecteurs JOSS et rOpenSci, inaccessibles en solo. Substituts ancrés : délai d'annonce public type consensus paresseux 72 heures pour décisions transverses, contrôles automatisés, provenance SLSA attachée aux artefacts produits, revues externes ponctuelles, statuts liés à la procédure qui les accorde.

Huit, mesurer une question par métrique. Ancrage CHAOSS : une métrique, une question. Exemples attachés aux artefacts : obligations ouvertes par énoncé et âge, liens suspects par famille, rentrées en retard, temps d'entrée de reprise, coût de possession par composante. Aucune métrique de vélocité, aucune estimation en points, incompatibles avec l'évidence graduée.

Neuf, rattachement rétroactif par artefacts, par lots validés, poste chiffré avant engagement. Ancrage : aucune inférence automatique du lien sémantique des PR fusionnées, limite forge documentée. Appariement par chemins et identifiants, en-têtes complétés dans les artefacts, historique markdown archivé en lecture seule pointé depuis les artefacts, pas migré en issues détachées.

Dix, nommer la construction originale. Ancrage : vide commun documenté, lien retour artefact vers décisions maintenu par outillage absent des projets examinés. La revendiquer comme contribution propre, avec ses limites, plutôt que la présenter comme pratique établie ; cohérent avec la diffusion scientifique et la fenêtre de composition originale.

## Séquence de démarrage

Étape A, pilote borné : identifiants stables sur énoncés et profils d'un chapitre et d'une famille de modèles, index généré, contrôle bidirectionnel, en-tête de traçabilité sur une décision transverse réelle, formulaire de PR spec et modèle. Gate : index régénérable à l'identique, liens suspects détectés sur changement provoqué, rentrée vérifiée. Étape B, extension : obligations et arbitrages ouverts rentrés dans les artefacts, questions markdown décomposées vers artefacts ou archivées pointées, projet en vues depuis index, miroir et restauration testée. Gate : aucune décision vivante seulement en markdown détaché ou en fil de forge. Étape C, rétroactif et extinction : appariement PR par artefacts par lots, wiki ramené à vue générée ou archive, consommateurs mécaniques adaptés avant déplacement, double tenue éteinte. Gate : reprise par tiers depuis dépôt et forge sans chronologie orale, testée.

## Anti-patrons, chacun vu dans les sources ou la version retirée

Taxonomie d'objets de gouvernance détachés, erreur de la version précédente. Décision dans un fil fermé sans rentrée. Issue citant un fichier sans identifiant stable ni version. Projet GitHub comme source de vérité. Étiquettes comme intégrité. Fermeture d'obligation sans évidence au niveau déclaré. Lien de traçabilité sans contrôle de cohérence. Conformité revendiquée à une norme payante non lue ou à un niveau supposant plusieurs personnes. Archive forge seule. Métrique sans question. Chaque anti-patron a son garde mécanique ou procédural dans les matrices ci-dessus.

Synthèse : artefact primaire, commentaire fin en revue de changement, décision rentrée, index généré, contrôles qui garantissent ce que la forge ne garantit pas, vues pour piloter, miroir pour survivre. Le dispositif est plus exigeant que la pratique établie des projets similaires ; il est soutenu par leurs convergences et par les fondations et normes citées, et sa part originale, le lien retour outillé, est nommée comme telle.
