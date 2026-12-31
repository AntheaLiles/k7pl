<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Editorial, website and PDF work stream, synthesis, 27 December 2026 (record)

This file keeps « K7PL, synthèse du chantier rédactionnel, site et PDF », dated 27 December 2026, which the
author shared on 31 December 2026. It crosses three reports of the same day (an inventory of labels and
identifiers, a style report with a candidate charter, a preparation of the accessibility audit and of the
DOI provenance), none of which is in the archive. It applies nothing to the repository.

The text is kept in French, its original language. It is not normative and records no decision. It was
prepared for the author by a third-party assistant, as the author reports; its author is not recorded here.

**One paragraph is reworded.** Line 11 of the note quotes a private statement of a third party, which the
note itself cites « sans attribution externe ». On 31 December 2026 the author chose to publish it
reworded without the quotation (D-P1, [the answers](README.md#answers-of-the-author-31-december-2026)).
The paragraph below is a paraphrase written for this record and marked as such; the quotation is in
neither this file nor its history. Every other line is kept as received.

Read it with these warnings, which [the study](README.md#repository-facts-rechecked) details:

- It reads `main` at `cc2898ac`, #352 at `915c6d6c` and #350 at `f33cf131`. Its counts are secondary until a
  script regenerates them; several have moved on #352.
- Its lot S1 is mostly done: #352 removed the fifteen « il faut » it counts, in `2d442208`.
- It does not mention that nothing is written to `spec/` before every dossier is done (VOC-2026-11-14-013),
  nor the decided answer Q-TRC-002 B on linking statements to Lean, nor the decision of 2026-10-11 on
  interactive navigation.
- Its tag « [Choix d'auteur] » marks the options it prepares as well as the author's reported choices. None
  of the « décisions » of 27 December is recorded in the repository.

---

# K7PL, synthèse du chantier rédactionnel, site et PDF

Synthèse du 27 décembre 2026, croisant trois rapports rentrés le même jour : inventaire des labels et identifiants, état du style et charte candidate, préparation accessibilité et provenance DOI. Aucune modification au dépôt, aucun renommage et aucune réécriture appliqués. Répartition tenue : ChatGPT sur les PR #350 et #352, fusion #352 avant #350 ; Claude sur la PR #335 et les revues systématiques de thèse ; ce chantier sans recouvrement avec les deux. Étiquettes : [Fait documenté] pour un constat compté sur pièce ou lu dans une source primaire citée par un rapport, [Inférence] pour une déduction, [Choix d'auteur] pour une décision qui revient à Cyprien et que cette synthèse prépare sans la prendre.

## 1. Besoin reformulé

[Choix d'auteur] Ordre arrêté par Cyprien le 27 décembre 2026 : d'abord les identifiants et le renommage des 245 labels, ensuite l'accessibilité et la provenance DOI, le style de rédaction au centre et gouvernant les deux temps.

[Choix d'auteur] Exigence de style, dans les termes de Cyprien : tout l'irrite dans la rédaction actuelle, la structure des arguments, leur rédaction, les mots choisis, le verbe employé, la pauvreté du langage, l'enfantillage, la verbosité là où une ou deux phrases bien construites exprimeraient la même chose ; l'attente est une expertise de rédaction scientifique, des arguments directs et bien introduits, aucune redite.

[Reworded at the author's request on 31 December 2026; not the wording of the note. See the preface.] [Choix d'auteur] Principe directeur transmis par son codirecteur de thèse : chaque terme d'un texte scientifique se justifie par l'information qu'il porte, et le chercheur doit d'abord viser le terme exact, celui qui dit le plus en un mot.

[Inférence] Ce principe gouverne aussi les noms. Un label est un mot lu hors contexte, dans une URL, un graphe, une citation ou une dictée ; un texte alternatif, une légende, un titre et une métadonnée DOI sont des phrases de la spécification au même titre que le corps. Renommer avant d'avoir arrêté la grammaire des noms figerait une langue implicite ; auditer l'accessibilité avant de stabiliser les ancres exposerait à refaire l'échantillon. La séquence de la section 5 découle de cette dépendance, pas d'une préférence d'organisation.

[Inférence] Le besoin n'est pas un texte plus court. La densité augmente l'information par mot et un lecteur compétent reconstruit la relation exacte à la première lecture ; l'obscurité cache l'information sous des mots rares, des nominalisations en chaîne ou des métaphores non définies. Aucune cible de réduction en pourcentage ne figure donc dans la séquence : le critère reste la charge portée par phrase, mesurée en relecture par les tests de substitution et de suppression définis dans le rapport de style.

## 2. État vérifié

[Fait documenté] Trois arbres lus le 27 décembre 2026 en lecture seule : `main` à `cc2898ac`, Lean et Verso 4.34.0 ; tête de la PR #352 à `915c6d6c`, Lean et Verso 4.34.0 ; tête de la PR #350 à `f33cf131`, Lean et Verso 4.36.0. La fiche du chantier supposait l'épinglage 4.36.0 déjà général ; il ne vaut que pour #350, et tout dispositif du second temps raisonne sur l'état final après les deux fusions.

[Fait documenté] Labels : 245 définis et uniques sur `main` et sur #350, 246 sur #352 par l'ajout de `def:lts-k7pl`, aucune collision, aucune référence non résolue. Références `{num}` : 619 sur `main`, 616 sur #352, 620 sur #350, visant 124 labels, 121 labels jamais visés par renvoi numéroté. Les sections absorbent 407 références sur 619, soit 66 %, et les 15 labels les plus visés, tous des sections, en absorbent 312, soit la moitié.

[Fait documenté] Correction d'un chiffre de la fiche : les énoncés qualifiés porteurs d'un état sont 80 sur `main`, non 84 ; 84 est le total des blocs d'énoncé, 80 qualifiés et 4 blocs legacy non qualifiés. Répartition des 80 : 61 `under-review`, 10 `not-applicable`, 8 `proposed`, 1 `supported`, aucun `established` ; évidence 66 `proofsketch`, 13 `none`, 1 `literature`, aucun `lean-proof`, aucun `formalArtifact` rempli. L'écart entre spécification et preuve reste donc entier, et le présent chantier ne le décore pas : il rend les objets citables et le texte attaquable, le branchement des énoncés vers les déclarations Lean relevant d'un autre temps.

[Fait documenté] Le défaut des labels est le typage, pas le nombre. Le préfixe `thm:` couvre 80 objets de 8 natures plus 4 énoncés legacy, 23 théorèmes, 21 lemmes, 11 corollaires, 10 propositions, 5 conjectures, 4 exigences, 1 définition et 1 résultat de littérature ; `req:` ne couvre que 3 exigences sur 7 et `def:` 1 définition sur 2. Le contrôle de préfixe existant ne couvre que figure, table, listing, formule et legacy, ce qui laisse passer `thm:` sur une exigence. Aucune exigence et aucune définition n'est visée par `{num}`, listée comme telle nulle part : les objets qu'un lecteur normatif cite en premier sont les moins citables du document.

[Fait documenté] Le style des noms est un régime implicite lisible une fois nommé : trait d'union pour sections, formules, figures, tables et listings, 144 labels ; underscore pour énoncés et exigences, 74 labels ; aucun label ne mélange les deux. Les labels de section sont des débuts de titres tronqués, médiane 25,5 caractères, articles conservés, 3 finissant sur la conjonction « et », 15 portant le segment `g-` hérité de l'ancien manuscrit, 37 portant `c1` à `c7`, 2 sans segment de chapitre. Langue classée par heuristique bornée : français 85, mixte 45, anglais 18, indéterminé 97, les indéterminés étant surtout des cognates franco-anglais ; les labels récents naissent parfois en anglais, surface déjà en transition.

[Fait documenté] Une décision d'auteur antérieure existe et borne le chantier : Q-TRC-001, option A, 27 octobre 2026, tous les labels en anglais une fois les mots choisis, tags de section intacts, inventaire figé renommé directement sans table de correspondance. Les rapports la traitent comme arrêtée et en attente d'exécution ; deux propositions des rapports la touchent sans le dire, la langue par famille du rapport de style et l'alias permanent du rapport d'inventaire, et la section 6 les présente comme des réouvertures explicites, pas comme des évidences.

[Fait documenté] Du label à l'ancre : SpecExt transforme le label en fragment `#lbl-…`, préfixe ajouté, deux-points et underscores aplatis en traits d'union, casse conservée ; la transformation est injective sur les 245 labels actuels et aucun contrôle ne garde cette injectivité à l'ajout. Les tags de section, 126, font les adresses de page et Q-TRC-001 les laisse intacts : seuls les fragments bougent au renommage, borne exacte du risque externe. Aucun mécanisme d'alias de label n'existe dans SpecExt ni dans Verso pour les énoncés et flottants ; l'alias permanent serait une construction à écrire, pas une option à activer. Mentions hors `spec/Spec/` : 471, portant sur 125 labels distincts, dont 270 dans le wiki, 72 dans `spec/CHANGELOG.md`, 82 dans les questions et décisions datées du wiki, 23 dans les scripts, 14 dans le manifeste des figures.

[Fait documenté] Style : les règles écrites vivent dans `spec/README.md`, identique octet pour octet sur les trois arbres, et les purges de novembre 2026 tiennent sur `main`, zéro tournure déontique vague contiguë, zéro tournure de suffisance par famille entière, zéro gras en prose, zéro première personne. Le défaut dominant est argumentatif : paragraphes à médiane de 88 mots, 337 paragraphes au-delà de 120 mots sur 1 211, phrases à médiane de 25 mots dont 24 % dépassent 35 mots, seuils de chapitre de 56 à 696 mots selon le chapitre, 57 fichiers sur 68 sans titre interne, annonces méta et distinctions défensives retardant la thèse. Le verbe « porter » compte environ 645 occurrences pour des relations distinctes, contenir, impliquer, borner, coûter, interdire, exiger.

[Fait documenté] Signal avant fusion : la tête de la PR #352 réintroduit 15 occurrences contiguës de la tournure déontique proscrite et 3 variantes de la même famille, 19 occurrences par comptage de famille dans les fichiers touchés, là où `main` n'en compte aucune contiguë. Sans contrôle automatique de la famille entière, chaque chantier de fond réintroduira ce que la passe de novembre avait purgé ; ce point relève de la coordination avec ChatGPT sur sa branche, pas d'une retouche par ce chantier.

[Fait documenté] Second temps : la chaîne de release atteste déjà le PDF par Sigstore, joint son SHA-256, refuse le double archivage Zenodo du même tag et garde alt et description longue des 14 figures sous garde mécanique de CI, garde de présence et d'unicité, jamais de justesse. L'archivage Zenodo passe par une chaîne maison, `release.yaml`, `zenodo.yaml` et `scripts/sync_zenodo.py`, déclenchée par la publication manuelle d'une release `spec-v*`, métadonnées dans `zenodo.json` sans point initial. Trois manques concentrent le second temps : PDF non balisé sur les sources lues, chemin d'alt balisé de `Float.lean` inerte faute de déclaration de balisage ; aucun audit du site rendu, Verso sans engagement WCAG retrouvé ; DOI `10.5281/zenodo.23040451` affiché dans 8 fichiers, provenance non prouvée, nature concept ou version indéterminée, aucun enregistrement primaire retrouvé. L'épinglage TeX de #350 est plus faible que celui de `main`, TeX Live flottant des dépôts Ubuntu contre Tectonic 0.15.0 vérifié par SHA-256, versions de paquets consignées nulle part.

[Inférence] Contradictions entre rapports, tranchées ou signalées. Le rapport de style annonce 620 renvois sur le corpus de `main` ; l'inventaire mécanique donne 619 sur `main` et 620 sur #350, et ce second compte est retenu. Le rapport de style annonce 71 esquisses de preuve ; l'inventaire donne 66 évidences `proofsketch` parmi les 80 énoncés qualifiés ; l'écart de 5 n'est pas réconcilié par les rapports, probablement un compte de slots contre un compte de valeurs d'évidence, et seul le 66 est retenu pour les énoncés qualifiés. Le rapport de style compte 4 slugs tronqués, l'inventaire 3 labels de section finissant sur « et » ; les 3 labels sont vérifiés dans l'annexe exhaustive, la quatrième étiquette relevant du fichier ou du tag selon le rapport de style. Les comptes de titres divergent par définition, 140 objets de section côté inventaire, 66 documents et 74 titres internes, contre 67 titres de fichier et 76 titres internes côté style ; l'écart de 3 tient aux définitions et ne change aucun arbitrage, le fait retenu étant 90 sections sans label et 57 fichiers sans titre interne. Le rapport d'inventaire fait 7 834 mots au comptage, non 7 710 comme annoncé à la commande ; les deux autres rapports comptent 8 843 et 8 984 mots, conformes à l'annonce.

## 3. Synthèse opérationnelle, matrice

[Inférence] Chaque ligne croise un objet du chantier, le mécanisme qui le traite et le contrôle qui rend le résultat vérifiable ; un mécanisme sans contrôle nommé ne figure pas dans la séquence.

| Chantier | Mécanisme | Contrôle |
|---|---|---|
| Règles de style | Charte inscrite dans `spec/README.md`, écarts fermés, exemptions écrites | Familles proscrites comptées par famille entière en CI, zéro toléré hors exemptions écrites |
| Argument | Grille de relecture paragraphe par paragraphe, tests de substitution, de suppression et de compression | Paquet de revue, une ligne par paragraphe relu, pertes nommées |
| Noms d'identifiants | Registre gelé des labels publiés, grammaire de nom écrite, pierres tombales sans réattribution | Diff du registre contrôlé à chaque changement, collision d'ancre après aplatissement refusée |
| Renommage | Table de nommage validée avant tout renommage, pilote sur un chapitre, généralisation chapitre par chapitre | Zéro référence non résolue, diff relu label par label, effort mesuré en heures et fichiers |
| Ancres anciennes | Alias daté émis par SpecExt si l'arbitrage le retient, sinon casse assumée et annoncée | Ancre ancienne vérifiée dans le HTML produit du pilote, ou annonce de casse relue |
| Citabilité | Listes d'exigences et de définitions, labels ajoutés sous grammaire au fil des besoins | Toute exigence et toute définition visable par renvoi et listée comme telle |
| Seuils et titres | Structure commune des seuils, titres internes des fichiers monolithes, titre d'énoncé unique | Présence et ordre des éléments du seuil vérifiables, double titre refusé |
| Figures | Répartition alt, légende et description longue, critère du même but | Garde mécanique existante plus relecture des 14 figures, redite entre les trois textes traquée |
| Site accessible | Audit par gabarit, passe automatique croisée et passe manuelle clavier, lecteur d'écran, zoom | Critères WCAG 2.2 AA par gabarit, défauts comptés par classe, temps par gabarit |
| PDF accessible | Balisage LuaLaTeX après #350, essai borné de déclaration de métadonnées | Validateur machine au profil visé plus grille humaine échantillonnée |
| Provenance DOI | Run complet de release, manifeste joint, vérification tierce fichier par fichier | Sommes comparées, attestation vérifiée, DOI concept et version résolus séparément |

## 4. Recommandations classées par ce qu'elles changent

[Inférence] Classement par effet sur l'ensemble du chantier, ancrage nommé pour chacune ; la recommandation ne décide pas, l'arbitrage de la section 6 reste à Cyprien.

1. [Inférence] Charte et contrôle automatique avant tout renommage. Ancrage : règles déjà écrites du README, régression mesurée de #352, 19 occurrences par famille ; BCP 14 comme modèle de vocabulaire d'obligation fermé. Effet : la grammaire des noms naît dans une charte opposable et la prochaine fusion de fond ne réintroduit plus les tournures purgées. Coût : un lot de texte et un contrôle de familles, sans toucher aux 245 labels.

2. [Inférence] Registre gelé et politique de stabilité écrits avant le premier renommage, pierre tombale sans réattribution, citation externe en version figée, contrôle du diff du registre. Ancrage : RFC Editor, document publié immuable et errata séparés ; W3C, URI stables, identifiants manuels découplés du titre, anciens identifiants conservés ; Mathlib, alias déprécié daté. Effet : le renommage devient un événement gouverné au lieu d'une réécriture. Construction originale signalée plainement : aucun projet examiné ne couvre d'un seul mécanisme les sept natures d'objets de K7PL, la politique est une composition de mécanismes documentés séparément.

3. [Inférence] Exécuter Q-TRC-001 en une seule casse gouvernée plutôt qu'en transitions successives : labels en anglais, préfixe égal au rôle, régime de séparateur actuel écrit en règle, segment de chapitre retiré. Ancrage : décision d'auteur du 27 octobre 2026 ; Mathlib, noms d'énoncés lisibles comme des phrases ; W3C, identifiant découplé du titre et du lieu. Effet : 57 préfixes d'énoncés changent de famille en plus du renommage de langue, les ancres bougent une fois, les adresses de page ne bougent pas. Le séparateur conservé coûte zéro et garde l'alignement snake_case avec les noms Lean, l'ancre aplatie étant déjà en traits d'union.

4. [Inférence] Lots de style par axe et par chapitre après la stabilisation des noms : seuils à structure commune, compression des 337 paragraphes au-delà de 120 mots, verbe et lexique, titres. Ancrage : *The Craft of Research*, revendication, raisons, évidence, garant, objection après la thèse ; Williams, sujet égal à l'objet, verbe égal à la relation ; Gopen et Swan, information nouvelle en fin de phrase ; Toulmin, qualificatif et conditions d'exception. Effet : le niveau des passages déjà justes, introduction, guide de lecture, conclusion, devient la norme contrôlable des autres. Les seuils chiffrés de la charte sont des choix d'auteur préparés, aucune référence ne les prescrit.

5. [Inférence] Citabilité des exigences et des définitions avant l'ajout massif de labels de section. Ancrage : constat mécanique, 7 exigences et 2 définitions visées nulle part et listées nulle part. Effet : les objets normatifs deviennent citables pour le coût de deux listes et de 9 noms déjà existants ; l'ajout de labels aux 90 sections sans label est une opération monotone, sans casse, reportable sans perte sous la grammaire arrêtée.

6. [Inférence] Second temps en trois pièces prouvées plutôt qu'en conformité revendiquée : audit du site rendu, PDF balisé en LuaLaTeX, provenance par run complet. Ancrage : WCAG 2.2 AA comme cible volontaire, RGAA 4.1.2 comme grille de tests en français, aucun régime examiné ne créant d'obligation directe sur ce périmètre ; PDF/UA et protocole Matterhorn, 89 conditions machine et 47 humaines ; Zenodo, DOI concept et DOI de version distingués ; attestation GitHub et SLSA déjà en place. Effet : méthode et limites publiées datées, aucun badge, aucune mention de conformité légale. Construction originale signalée : aucun précédent primaire consulté ne couvre la chaîne complète spécification Verso, PDF, site, DOI et SWHID.

## 5. Séquence complète

[Inférence] Diagramme textuel de la séquence, les fusions #352 puis #350 restant le fait de ChatGPT et la purge de la régression de #352 relevant de la coordination sur sa branche ou à la fusion.

```text
Charte et contrôle (lot S0)
  -> registre gelé, grammaire des noms, table de nommage des 245 labels
  -> pilote de renommage, chapitre 5, critères écrits avant, effort mesuré
  -> généralisation chapitre par chapitre, ordre inverse de concentration
  -> lots de style, seuils, compression, verbe, titres, figures
  -> collecte des pièces hors dépôt (préparable en parallèle, sans audit)
  -> audit site par gabarit sur ancres stabilisées
  -> pilote PDF balisé sur l'état postérieur à #350
  -> run complet de provenance, vérification tierce, publication des limites
```

[Choix d'auteur] Lot S0, charte : inscription de la charte candidate dans `spec/README.md`, fermeture des écarts relevés, quatre règles arrêtées absentes, proscription de la tournure de suffisance, pairs comme appuis, unicité portée, clause défensive, exemptions écrites pour les tirets de tableau et de liste à définition, convention de ligne arbitrée, format de paquet de revue et langue des noms de fichiers nouveaux écrits. Sortie contrôlable : contrôle automatique des familles proscrites branché sur la CI de spec, variantes inversées et conditionnelles comprises. Repli nommé : si le contrôle par famille produit des faux positifs sur idiomes descriptifs, liste d'exemptions datée et relue, jamais élargissement silencieux du motif.

[Choix d'auteur] Lot S1, régression #352 : 19 occurrences par famille purgées sur la tête de la PR ou à la fusion, par coordination avec ChatGPT, réécritures en agent et obligation explicites. Sortie contrôlable : comptage par famille à zéro sur les fichiers touchés. Ce lot ne déplace pas la priorité des identifiants ; il empêche la fusion de défaire la passe de novembre.

[Choix d'auteur] Lot L0, registre et grammaire : registre gelé des 245 labels publiés, grammaire de nom écrite selon les arbitrages de la section 6, table de nommage complète présentée en paquet de revue avant tout renommage, noms sources de figures fautifs traités dans la même table. Sortie contrôlable : table validée par l'auteur, contrôle du diff du registre et de la collision d'ancre après aplatissement en place, quasi-collisions signalées à l'ajout, 16 labels préfixe strict d'un autre et 9 paires à distance d'édition faible relevés dans l'inventaire.

[Choix d'auteur] Pilote borné, chapitre 5 : 24 labels, 6 sections, 6 listings, 4 tables, 5 énoncés dont 1 définition et 1 exigence, 1 formule, toutes les natures sauf figure, 51 références entrantes, 96 mentions hors spec, chapitre où vivent les listings objets de Q-TRC-001. Critères écrits avant : grammaire arrêtée, alias ancien émis et vérifié dans le HTML produit si l'arbitrage le retient, zéro référence non résolue, zéro collision d'ancre, diff du registre relu label par label, mentions hors spec traitées selon la règle historique arbitrée, effort mesuré en heures et en fichiers touchés. Effort estimé par l'inventaire, inférence à mesurer : une tranche pour le mécanisme d'alias et son contrôle si retenu, une tranche pour le renommage et la relecture, hors attente CI. Repli nommé : si l'alias émis casse la navigation ou le PDF, le pilote s'arrête avant fusion, les labels du chapitre 5 restent inchangés, et la politique repart sur le seul registre sans alias, renommage alors assumé comme cassant les fragments publiés. Le pilote se place après la fusion #352 pour inclure `def:lts-k7pl` dans le régime général ; la préparation du registre et de la table avance sur `main` sans attendre.

[Choix d'auteur] Généralisation : chapitre par chapitre dans l'ordre inverse de la concentration des références, chapitre 7, puis 6, puis 5 hors pilote, chapitres 2 à 4 en dernier, là où vivent 174 labels et l'essentiel des 619 références ; un axe, un périmètre, un commit par lot, paquet de revue markdown avant poussée, suppressions barrées et ajouts en citation, jamais de diff brut. Revérification des ancres produites après la fusion #350 et le passage à Verso 4.36.0, dont les notes signalent un changement cassant sur les identifiants de section des pages séparées, les ancres `lbl-` de SpecExt n'étant pas ces identifiants mais devant être constatées, pas supposées. Sortie contrôlable par lot : zéro référence non résolue, registre à jour, mentions hors spec traitées selon la règle historique, 471 mentions au total dont 270 dans le wiki.

[Choix d'auteur] Lots de style, après stabilisation des noms pour éviter de réécrire un texte dont les renvois bougent encore : seuils de chapitre à structure commune, chapitres 1, 2 et 4 d'abord, arbitrages des chapitres 5 et 6 renvoyés à leurs sections ; compression un chapitre par lot sur les paragraphes au-delà de 120 mots, grille de relecture appliquée, redites entre fichiers traitées par renvoi, 487 suites de huit mots partagées relevées dont 96 entre introduction et conclusion ; verbe et lexique, inventaire des métaphores récurrentes, substitution par la relation exacte là où elle existe ; titres internes des 57 fichiers monolithes, titres d'énoncé uniques, casse et longueur ; textes alternatifs, légendes et descriptions des 14 figures, répartition du travail entre les trois textes, alt de 19 à 88 mots et description de 21 à 75 mots aujourd'hui, recouvrements fréquents. Chaque lot présente ses pertes nommées dans le paquet de revue ; un paragraphe qui échoue à la grille se réécrit ou se justifie par écrit, jamais par silence.

[Inférence] Place exacte du point 4 : la collecte des pièces hors dépôt et la préparation des gabarits, critères et outils ne dépendent pas des labels et peuvent avancer en parallèle sans devancer le premier temps ; l'audit du site, le pilote PDF et le run de provenance viennent après, parce que les ancres auditées, les identifiants de figures du manifeste, les textes de liens jugés et les identifiants cités dans le manifeste et les notes Zenodo dépendent du premier temps. Auditer avant la stabilisation exposerait à refaire l'échantillon ; préparer avant ne coûte rien.

[Choix d'auteur] Étape zéro du second temps, collecte : artefact PDF réel examiné, balisage, métadonnées internes, langue ; pages servies ou artefact HTML daté ; record Zenodo derrière le DOI affiché, fichiers et sommes ; snapshot Software Heritage derrière le badge ; réglages visibles par Cyprien, environnement `zenodo`, releases immuables, source Pages. Critères écrits avant : chaque pièce datée et rattachée à un commit ou déclarée non rattachable, DOI classé concept, version ou introuvable, PDF classé sur le fichier et non sur la source, effort chronométré.

[Choix d'auteur] Pilote d'audit site par gabarit, après stabilisation des identifiants : une page de chaque gabarit, recherche et résultats, chapitre dense en formules, chapitre dense en figures, tableau large, références, graphes prototypes et de navigation ; passe automatique croisée, axe-core annonçant trouver en moyenne 57 % des problèmes WCAG et renvoyant le reste en revue manuelle, passe manuelle clavier seul, lecteur d'écran, zoom 400 %, ordre de lecture sans styles. Critères écrits avant : critères WCAG 2.2 AA visés par gabarit, défauts comptés par classe, temps mesuré par gabarit et par figure relue, extension décidée sur ces mesures.

[Choix d'auteur] Pilote PDF balisé sur l'état postérieur à #350 : essai borné d'activation du balisage sur le TeX généré, place de la déclaration de métadonnées avant la classe, langue, titre, alt des figures par le chemin déjà préparé dans `Float.lean`, en-têtes de tableaux, validateur machine au profil visé et grille humaine échantillonnée. Critères écrits avant : profil PDF/UA visé, échecs machine tolérés à la sortie du pilote, échantillon humain par chapitre, temps de compilation et taille comparés, versions de paquets TeX relevées au build. Repli nommé : PDF de diffusion ordinaire inchangé, page d'accessibilité volontaire déclarant le PDF non balisé et le site comme voie accessible de référence, nouvel essai seulement après changement de version Verso ou TeX Live.

[Choix d'auteur] Run complet de provenance, en dernier, sur état figé : tag `spec-v*` sur commit de `main`, reconstruction à froid et attestation déjà en place, manifeste de provenance joint à la release, publication manuelle, envoi Zenodo par la chaîne maison, vérification tierce, téléchargement du fichier du record, comparaison SHA-256, vérification d'attestation, résolution séparée des DOI concept et version et du SWHID. Critères écrits avant : concept Zenodo tranché, version et date de `CITATION.cff` alignées, DOI des 8 fichiers conforme au concept retenu, instructions de vérification publiées, fenêtre de correction Zenodo de 30 et 45 jours inscrite au calendrier de revérification, rétentions CI de 14 et 90 jours rendant logs et artefacts impropres à servir d'archive durable. Repli nommé : concept affiché introuvable ou étranger au projet, création d'un nouveau concept, remplacement du DOI dans les 8 fichiers en une tranche unique, mention datée de l'ancien DOI comme non prouvé, aucune citation externe silencieusement réécrite.

## 6. Arbitrages d'auteur consolidés

[Inférence] Arbitrages dédupliqués entre les trois rapports, présentés en choix contrastés avec coût chiffré quand les rapports le donnent ; la recommandation est motivée quand l'ancrage la soutient, la décision reste à Cyprien dans tous les cas.

### Arbitrage 1, ordre d'entrée : charte et contrôle avant renommage, ou renommage d'abord

[Choix d'auteur] Option A, charte et contrôle d'abord, lots S0 et S1 avant le pilote : coût un lot de texte, un contrôle de familles et la purge coordonnée de 19 occurrences sur #352 ; gain, grammaire des noms opposable et régression fermée avant la prochaine fusion de fond. Option B, renommage d'abord dans l'ordre arrêté du chantier, charte ensuite : coût nul en délai d'entrée, mais noms choisis sous règles implicites et risque de réintroduction des tournures purgées à la fusion #352, mesuré et non hypothétique. Recommandation : option A, qui ne déplace pas la priorité des identifiants comme premier chantier de fond et rend son exécution contrôlable.

### Arbitrage 2, préfixe : famille unique ou rôle réel

[Choix d'auteur] Option A, famille unique `thm:` assumée et documentée pour tout énoncé, correction des seules 6 étiquettes fausses, 4 exigences, 1 définition, 1 littérature : coût 6 renommages de préfixe, le préfixe ne dit toujours pas la nature et le tri par préfixe mélange théorèmes, exigences et définitions. Option B, préfixe égal au rôle, théorème, lemme, corollaire, proposition, conjecture, définition, exigence, littérature : coût 57 renommages de préfixe en plus du renommage de langue, ancres déplacées une fois dans la même casse gouvernée, lecture et tri immédiats, graphe d'obligations futur lisible par préfixe. Recommandation : option B, le surcoût mécanique étant absorbé par la casse unique de Q-TRC-001 et le contrôle de préfixe contre genre devenant automatique.

### Arbitrage 3, langue des labels, Q-TRC-001 en arrière-plan

[Choix d'auteur] Q-TRC-001 option A, arrêtée le 27 octobre 2026 et en attente d'exécution : tous les labels en anglais une fois les mots choisis, tags de section intacts, inventaire figé renommé directement sans table de correspondance. Option A, exécution stricte : coût 54 labels de section renommés et 407 références réécrites dans la même tranche que le reste, fragments de section déplacés, surface d'ancres cohérente, adresses de page inchangées. Option B, langue par famille, français conservé pour sections et figures, anglais pour les énoncés appelés à coïncider avec des déclarations Lean, proposition du rapport de style : coût de renommage moindre, mais réouverture explicite de Q-TRC-001, surface bilingue durable et slugs de section tronqués à corriger séparément, 3 fins en « et » et 15 segments `g-`. Recommandation : option A, exécution de la décision arrêtée ; l'option B ne se retient qu'en révisant Q-TRC-001 en connaissance de cause, la transition déjà entamée par les labels récents en anglais produisant exactement le régime mixte que la décision écartait.

### Arbitrage 4, séparateur et segment de chapitre

[Choix d'auteur] Séparateur, option A, régime actuel écrit en règle, underscore pour énoncés et exigences, trait d'union pour le reste : coût nul, alignement snake_case avec les noms Lean, ancre aplatie inchangée. Option B, trait d'union partout : coût 74 renommages de forme, casse externe nulle sur ce seul point puisque l'aplatissement donne déjà des traits d'union, perte du signal de nature et de l'alignement Lean. Recommandation : option A. Segment de chapitre, option A, segment `cN` conservé : repère de lecture diagonale gardé, déplacement d'une section entre chapitres rendant le label faux ou imposant un renommage. Option B, segment retiré, nom seul : stabilité au déplacement, coût de désambiguïsation sur les noms voisins, 37 labels `cN`, 15 labels `g-` et 2 sans segment ramenés à un seul régime dans la casse unique. Recommandation : option B, l'identifiant découplé du lieu selon la pratique W3C, la désambiguïsation se mesurant sur la table de nommage du lot L0 avant décision définitive.

### Arbitrage 5, alias permanent construit ou casse assumée

[Choix d'auteur] Option A, alias datés permanents émis par SpecExt, registre ancien vers nouveau lu à la traversée, ancre ancienne émise en plus de la nouvelle : coût un mécanisme à écrire, tester et maintenir, registre grandissant jusqu'à 245 alias, fragments anciens résolus sans limite de durée ; réouverture partielle de Q-TRC-001, dont la clause sans table de correspondance visait l'inventaire figé et non les ancres publiées, distinction à écrire si l'option est retenue. Option B, aucun alias, casse assumée et annoncée : coût nul en mécanisme, conformité à la lettre de Q-TRC-001, risque externe porté en entier sur les seuls fragments, adresses de page intactes, aucune citation externe trouvée dans la recherche bornée du 27 décembre 2026, absence de résultat et non preuve d'absence. Recommandation : option A pour les labels citables, sections et énoncés, si le pilote du chapitre 5 vérifie l'ancre ancienne dans le HTML produit sans casser navigation ni PDF ; repli nommé en section 5 dans le cas contraire. Construction originale signalée : le mécanisme d'alias dans SpecExt n'a aucun précédent examiné dans Verso, il se nomme comme construction propre.

### Arbitrage 6, historique renommé ou gardé

[Choix d'auteur] Option A, changelog et décisions datées gardent les anciens noms, règle d'exception écrite : 72 mentions dans `spec/CHANGELOG.md` et 82 dans les questions et décisions du wiki conservées, trace intacte, recherche par ancien nom encore nécessaire, inventaire figé du wiki renommé directement selon Q-TRC-001, 161 mentions. Option B, tout suit le nouveau nom : surface unique, historique réécrit, valeur de trace perdue. Recommandation : option A, la distinction entre inventaire vivant, scripts et manifeste qui suivent, et historique daté qui garde, étant écrite avant le premier renommage.

### Arbitrage 7, grain de citabilité des 90 sections sans label

[Choix d'auteur] Option A, labels ajoutés aux 90 sections sans label, dont les 8 sections d'annexe et les chapitres : citabilité uniforme, coût 90 noms à choisir dans le style arrêté, inventaire passant de 245 à 335 labels, plus 37 %, listes d'exigences et de définitions créées dans les deux options. Option B, grain actuel conservé et documenté, seules les sections visées par renvoi portent un label : coût nul en noms, inégalité de citabilité assumée, une section sur trois environ citable par label. Recommandation : option B maintenant, listes d'exigences et de définitions créées sans attendre, ajouts de labels ensuite au fil des besoins sous la grammaire arrêtée, l'ajout étant monotone et sans casse là où le renommage est cassant ; l'option A reste ouverte après le pilote, effort mesuré à l'appui.

### Arbitrage 8, ligne unique ou renvoi à 120 caractères dans les sources

[Choix d'auteur] Option A, paragraphe sur une seule ligne partout, y compris les sources : diff massif sur 68 fichiers, 1 606 paragraphes multi-lignes sur 1 613 convertis, médiane actuelle de 5 lignes, relecture du lot impossible en paquet, historique de blame brouillé. Option B, renvoi à 120 caractères du README actuel dans les sources, paragraphe en une ligne réservé aux textes relus et aux paquets de revue, convention unique écrite et contrôlée : coût nul en conversion, règle arrêtée par Cyprien pour les textes relus tenue à la lettre, écart entre sources et textes relus assumé par écrit. Recommandation : option B, avec exemption écrite pour les lignes de formule, 143 lignes de prose au-delà de 120 caractères sur `main` restant à traiter site par site.

### Arbitrage 9, gras mathématique

[Choix d'auteur] Option A, proscription totale prise à la lettre du README : 169 occurrences de la commande de gras mathématique converties, notation d'unité et de fin de session à redéfinir. Option B, exemption écrite pour les glyphes de notation établie, proscription visant l'emphase et les lettres grasses ambiguës, gras en prose déjà à zéro : coût un inventaire classé des 169 sites et une règle écrite. Recommandation : option B, la notation établie portant une information que sa conversion ferait perdre, au sens du test de substitution.

### Arbitrage 10, seuil court ou seuil-essai

[Choix d'auteur] Option A, seuil borné entre 150 et 250 mots à structure commune, arbitrages de fond renvoyés à leurs sections : lecture diagonale maximale, coût réécriture des seuils des chapitres 5 et 6, 679 et 696 mots, environ 900 mots déplacés vers leurs sections, et relèvement des seuils des chapitres 1, 2 et 4, 56 à 89 mots, sans question explicite ni plan énuméré. Option B, seuil-essai des chapitres 5 et 6 généralisé : argument complet dès l'entrée, seuils inégaux et redites avec les sections. Recommandation : option A, la structure commune étant déjà écrite au README et la règle d'architecture la plus visiblement non tenue, donc la plus rentable pour la lecture diagonale ; la borne chiffrée reste un choix d'auteur, aucune référence ne la prescrit.

### Arbitrage 11, métaphore économique

[Choix d'auteur] Option A, lexique du compromis défini une fois et gardé comme valeur symbolique du document, acheter, payer, prix : cohérence d'image, coût une définition et un inventaire des sites. Option B, substitution systématique par la relation exacte, coûter en expressivité, exiger une annotation, interdire une dérivation : précision maximale, coût relecture des sites, le verbe « porter » seul comptant environ 645 occurrences pour cinq relations distinctes au moins. Recommandation : décision de famille en option A bornée, lexique défini et unique pour la relation qu'il nomme, substitution site par site dès que le terme exact ajoute une information, selon le test du principe directeur ; la métaphore non définie ou répétée sans information part.

### Arbitrages du point 4 ramenés aux portes de la séquence

[Inférence] Les sept arbitrages du rapport de préparation se ramènent à quatre portes qui conditionnent la séquence ; les autres se tranchent au moment de leur étape, mesures du pilote à l'appui.

[Choix d'auteur] Porte un, cible d'accessibilité, à trancher avant le pilote d'audit : WCAG 2.2 AA seul, ou WCAG 2.2 AA plus RGAA 4.1.2 comme grille de tests en français au prix d'un double référentiel à tenir, EN 301 549 en second rang, norme pensée pour des produits et services listés hors champ. Recommandation : WCAG 2.2 AA comme cible et vocabulaire, RGAA comme grille, adoption volontaire tracée, aucune mention de conformité légale.

[Choix d'auteur] Porte deux, profil PDF, à trancher sur le pilote après #350 : PDF/UA-2 avec PDF 2.0, voie la plus récente et la moins éprouvée dans cette chaîne, ou PDF/UA-1 avec PDF 1.7, voie plus ancienne et mieux outillée, ou PDF non balisé assumé avec site comme voie accessible, repli déjà nommé. Recommandation : pilote borné comparant les deux profils sur le même TeX généré, décision sur échecs machine et grille humaine mesurés, épinglage TeX traité dans la même porte, versions de paquets relevées au build dans le manifeste dès le pilote, image épinglée seulement si la reproductibilité devient une revendication.

[Choix d'auteur] Porte trois, objet archivé et concept DOI, à trancher avant le run complet et après la collecte des pièces : PDF seul comme aujourd'hui, ou PDF plus manifeste, sommes et bundle d'attestation, provenance vérifiable depuis le record, ou ajout d'un instantané source au prix d'un record mixte ; rattachement des prochaines versions au concept `23040451` après confirmation hors dépôt, continuité des citations, ou nouveau concept, propreté de provenance au prix du remplacement du DOI dans 8 fichiers. Recommandation : PDF plus manifeste et bundle, concept tranché sur pièce collectée, jamais sur le badge affiché.

[Choix d'auteur] Porte quatre, publication des limites et ordre interne, à trancher avant l'audit : page d'accessibilité et de provenance publiques et datées, méthode et défauts ouverts exposés, ou registre interne seulement ; audit site d'abord, provenance d'abord sur état figé, ou pilotes site et PDF en parallèle bornée. Recommandation : publication datée des limites, sans laquelle la preuve ne vaut que pour l'auteur, et ordre de la section 5, audit sur ancres stabilisées, pilote PDF après #350, run de provenance en dernier sur état figé.

## 7. Première décision demandée

[Choix d'auteur] Première décision demandée à Cyprien : l'arbitrage 1, charte et contrôle automatique avant renommage, lots S0 et S1, ou renommage d'abord dans l'ordre arrêté du chantier. Recommandation motivée en section 6 : charte et contrôle d'abord.

[Inférence] Ce qu'elle débloque : en option A, la grammaire des noms s'écrit dans une charte opposable, la régression de #352 se purge par coordination avant fusion, et le lot L0, registre et table de nommage des 245 labels, démarre sur des règles contrôlées ; les arbitrages 2 à 7 se tranchent ensuite sur la table de nommage, pièces en main, avant le pilote du chapitre 5. En option B, le lot L0 démarre immédiatement et la charte suit, au prix de noms choisis sous règles implicites et d'une régression mesurée entrant dans `main` à la fusion. Dans les deux cas, rien ne part au dépôt sans paquet de revue et feu vert, et le point 4 reste préparé sans être devancé.
