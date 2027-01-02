<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Proposal of a language genealogy annex, 27 December 2026 (record)

This file keeps, as received, « K7PL, proposition d'annexe de généalogie des langages », dated
27 December 2026, which the author shared on 31 December 2026.

The text is kept in French, its original language, and is not edited. It is not normative and records no decision. It was prepared for the author by a third-party assistant, as the author reports; its author is not recorded here. The research reports and work files it draws on are not in the repository. It reads the specification at commit `915c6d6c` of #352 (27 December 2026), which #352 has since moved past; [the study](README.md#repository-facts-rechecked) rechecks what it says about the repository.

The [proposed structure](genealogy-annex-structure-2026-12-27.md) and the
[pilot annex](genealogy-annex-pilot-2026-12-27.md) supersede it, and its counts come from a first pass.
It is kept for two questions it alone asks: who signs the annex, and how it is updated. Moving mentions
of inspirations out of the body of the specification would edit `spec/`, which is frozen until every
dossier is done.

---

# K7PL, proposition d'annexe de généalogie des langages

Proposition préparée le 27 décembre 2026 pour arbitrage par Cyprien, à partir de la synthèse des précédents, du classement de la généalogie déclarée, du registre des langages invoqués par la spec, de l'inventaire des assertions projetées et de la synthèse de méthode du benchmark. Aucune modification au dépôt n'est proposée comme acquise, aucun comparateur et aucun seuil ne sont arrêtés, et chaque affirmation porte son étiquette, fait documenté, inférence ou choix d'auteur.

## Verdict conditionnel en tête

[Inférence] La proposition de Cyprien est soutenue, sous condition : une annexe de généalogie organisée par descendances peut recevoir les mentions de langages d'inspiration sorties du corps de la spec, et le corps peut alors se concentrer sur le matériau théorico-empirique, la formulation et la démonstration, à condition que l'annexe soit un registre de relations typées et sourcées, attaché aux énoncés par des renvois stables et contrôlés automatiquement, et non un arbre, une frise ou une liste de noms.

[Fait documenté] La condition n'est pas décorative, car les précédents examinés montrent que la séparation des statuts documentaires protège la norme chez Standard ML, Haskell, Ada et Rust, pendant que la norme muette de Common Lisp et de C++ laisse les compromis se fossiliser en évidences, que le trait d'influence sans source convertit une ressemblance en fait graphique, du poster O'Reilly aux infoboxes non référencées, et que la base fermée à mainteneur unique gèle ou disparaît avec son serveur, cas de HOPL.info et de la Language List.

[Fait documenté] Le besoin est mesuré dans le dossier même : le registre des langages invoqués par la spec compte 177 entités distinctes sur la tête 915c6d6c de la PR #352, dont 7 à potentiel de benchmark d'ensemble, 131 à comparatif local, 20 à témoin de contraste et 19 non benchmarkables, et la généalogie déclarée par Cyprien compte 65 noms, dont 15 en prose de spec, 18 hors spec seulement et 32 en déclaration seule, de sorte que la généalogie déclarée déborde largement la généalogie énoncée dans la spec.

[Fait documenté] La genèse déclarée par Cyprien donne à l'annexe sa raison d'être propre : plusieurs années de lecture de documentation, de livres et de blogs, puis une grande phase de comparaison pour identifier tout ce qui faisait sens et ne se retrouvait pas au même endroit, de sorte que l'annexe ne documente pas une coquetterie historique mais le lieu où la recombinaison a été pensée, mécanisme par mécanisme, avant la formulation.

[Inférence] Le verdict devient négatif si l'une des trois conditions tombe : si les renvois entre corps et annexe ne sont pas contrôlés automatiquement à chaque version, l'annexe dérive comme une page d'histoire non versionnée ; si les relations ne sont pas typées et sourcées, l'annexe reproduit dans un tableau l'ambiguïté retirée du corps ; si les objectifs projetés et leurs discriminants partent avec les mentions, la spec perd son assertion ultime, car le benchmark valide les objectifs et seul le discriminant, preuve, test, mesure ou contre-exemple, établit si une reprise tient sa promesse.

[Choix d'auteur] La forme proposée comporte donc trois couches et quatre tables : une préface courte dans le corps nommant les descendances principales et renvoyant à l'annexe, des annotations attachées aux énoncés sensibles, et l'annexe elle-même comme registre maître en quatre tables liées, entités, relations typées et sourcées, mécanismes et décisions, liaisons aux énoncés et discriminants, la matrice par descendances étant une vue dérivée de ces tables et jamais la table maître.

## Règle de tri entre corps et annexe

[Choix d'auteur] La règle trie chaque mention de langage, de mécanisme ou de projet selon le travail qu'elle accomplit dans le corps, et non selon sa forme, car un même nom peut tantôt décorer, tantôt justifier, tantôt porter une hypothèse de la démonstration, et les précédents séparent les statuts plutôt que les noms.

### Ce qui part en annexe

[Choix d'auteur] Partent en annexe les noms d'inspiration et leurs filiations quand ils ne portent aucun énoncé, les récits de descendance et de convergence, les parentés de mécanisme présentées comme comparaisons, les contemporanéités et contextes d'époque, les anecdotes de conception, et les rejets racontés comme histoire, chaque départ laissant dans le corps le renvoi stable vers la ligne d'annexe correspondante.

[Choix d'auteur] Part aussi la généalogie déclarée sans trace dans la spec, si Cyprien arbitre son inclusion, étiquetée comme déclaration d'auteur datée et jamais promue en filiation attestée, car 32 des 65 noms déclarés n'ont aucune trace dans le dépôt à la tête examinée et leur présence en annexe vaut comme témoignage de la phase de comparaison, pas comme preuve de transmission.

[Inférence] Le départ des mentions de texte, de motifs et de lecture est le gain le plus visible, car la famille texte, motifs et lecture compte 11 noms déclarés, SNOBOL, Icon, Unicon, Tcl, Perl 6, Raku, REXX, AWK, ED, Tea et TRAC, dont aucun ne vit en prose de spec, 5 hors spec seulement et 6 en déclaration seule, de sorte que l'annexe donne un lieu à une filiation centrale dans la déclaration et absente du dossier normatif, sans obliger le corps à raconter SNOBOL pour énoncer une R-expression.

### Ce qui reste dans le corps

[Choix d'auteur] Restent dans le corps le matériau théorico-empirique qui porte la formulation et la démonstration, définitions, hypothèses, théorèmes et preuves, résultats empiriques cités comme tels avec leur source, contraintes matérielles et formelles, mécanismes décrits par leur forme et leur garantie, et les objectifs projetés par axe avec leurs discriminants observables.

[Fait documenté] L'inventaire des assertions projetées compte 414 assertions sur la tête examinée, dont 168 relevant du benchmark en mentions avec recouvrements, et il formule l'assertion ultime comme la conjonction des trois exigences dans un seul langage, performance parallèle bas niveau, mémoire sans ramasse-miettes ni comptage de références, résilience durable et isolation, avec l'absence de triangle de compromis comme hypothèse à éprouver sur charges communes, de sorte que les objectifs et les discriminants restent dans le corps avec la revendication qu'ils engagent.

[Inférence] Une source dont un énoncé dépend logiquement reste citée dans le corps même si sa généalogie complète vit en annexe, par exemple un théorème repris, une borne mesurée ou un modèle mémoire adopté comme hypothèse, car la frontière suit les précédents Ada et Standard ML, la séparation protégeant la norme quand elle sépare les statuts, définition, commentaire, histoire, et non quand elle expulse les raisons qui font partie de l'argument.

[Inférence] La tension interne relevée sur le comptage de références illustre la règle : l'absence revendiquée en conclusion, l'emploi par la couche 1 là où le partage est gradué et l'absence de comptage atomique par niveaux sont des énoncés du corps qui demandent une lecture par couche et par régime de partage avec comptage résiduel mesuré, pendant que la généalogie des disciplines de propriété, Cyclone, Clean, Rust et leurs voisins, vit en annexe sans porter la revendication.

### Annotations attachées aux énoncés

[Choix d'auteur] Les annotations attachées aux énoncés sensibles portent quatre catégories adaptées d'Ada, Origine pour la descendance ou l'influence déclarée qui a conduit à la forme retenue, Écart pour la différence assumée avec la source, Alternative écartée pour le rejet explicite et sa raison, et Discriminant pour l'objectif projeté et l'observation qui le trancherait, chaque annotation étant informative par statut déclaré, datée, et reliée à la ligne d'annexe par identifiant stable.

[Choix d'auteur] La sortie d'une mention devient effective quand trois conditions sont réunies sur la ligne d'annexe, relation typée avec provenance, décision K7PL explicite quand un mécanisme est en jeu, et renvoi bidirectionnel contrôlé entre énoncé et ligne, et la mention d'un mécanisme repris demande en outre objectif projeté et discriminant observable, faute de quoi la sortie déplace l'ambiguïté du corps vers l'annexe au lieu de la retirer.

[Choix d'auteur] La discipline d'entrée empruntée à Rust complète la règle de sortie : chaque mécanisme nouveau entre dans la spec avec sa ligne de généalogie, ses antécédents bons et mauvais, ses alternatives écartées et son discriminant, de sorte que le registre se remplit au fil des décisions plutôt que par reconstruction rétrospective, et le contrôle des liens entre corps et annexe fait partie de la définition de terminé d'une modification d'énoncé.

## Architecture du registre en quatre tables liées

[Inférence] Les quatre tables n'ont ni la même granularité, ni le même coût de vérification, ni le même rythme de changement, et c'est pourquoi une matrice unique écraserait la provenance par arête pendant qu'une annotation seule ne donnerait aucune vue par descendance ni par axe ; le registre maître est donc relationnel, et toutes les vues publiées en dérivent avec leur filtre nommé.

[Choix d'auteur] Une cellule vide vaut erreur de saisie et non absence, car les bases de fonctionnalités montrent qu'un champ vide ambigu finit par être lu comme un non ; les valeurs inconnu, absent attesté et non applicable sont trois valeurs distinctes dans chaque table où elles ont un sens.

### Table 1, entités

[Choix d'auteur] Une ligne par entité versionnée, avec identifiant stable immuable distinct du nom affiché, nom et variantes, type d'entité parmi langage, dialecte, version, calcul, bibliothèque, runtime, système, norme, outil, mécanisme, concept et projet théorique, version ou état figé du codage, dates d'annonce et de version retenue, palier d'inclusion, raison d'inclusion rattachée à un axe ou à une question, présence par source interne en trois valeurs datées, déclarée par l'auteur, tracée hors spec, énoncée dans la spec, source primaire de fiche, et état de vérification daté.

[Fait documenté] Le type d'entité et la règle d'individuation conditionnent tout compte, les totaux des catalogues mesurant leur règle autant que le champ, environ 120 langages chez Sammet, environ 2 500 chez Kinnersley, 8 945 annoncés chez HOPL.info versions et dialectes inclus, plus de 5 000 chez PLDB, et les 177 entités du registre K7PL comme les 65 noms déclarés ne deviennent comparables qu'une fois la règle publiée à côté du compte.

[Choix d'auteur] Les paliers d'inclusion portent le coût : noyau profond à codage complet des mécanismes avec sources primaires, périphérie légère à identité, relations typées et traits discriminants, registre de mentions à trace seule justifiant la présence, et témoins de contrôle choisis pour éprouver le codage, car le produit de centaines d'entités par plusieurs dizaines de mécanismes produit des milliers de cellules sourcées et dépasse sinon toute capacité de revue.

### Table 2, relations typées et sourcées

[Choix d'auteur] Une ligne par arête, avec identifiant d'arête stable, source et cible par identifiants stables et direction explicite, la cible pouvant être un mécanisme ou un énoncé K7PL, type de relation, mécanisme concerné ou mention globale assumée comme telle, preuve et provenance avec citation courte et source primaire, force de la preuve, statut de revendication, version concernée, et note de limite disant ce que l'arête ne prouve pas.

[Choix d'auteur] Le vocabulaire de relations distingue au minimum descendance historique attestée, filiation matérielle ou institutionnelle documentée, influence déclarée par l'auteur, filiation revendiquée sans continuité de code exigée, parenté de mécanisme, ressemblance sans preuve de transmission, contemporanéité, co-présence datée sans contact établi, rejet explicite, mécanisme connu écarté pour une raison énoncée, et contraste, contre-modèle engageant une décision sans être ancêtre ni modèle.

[Inférence] Confondre ces relations produit les erreurs les plus coûteuses d'une généalogie de langages, un mécanisme semblable devenant un ancêtre, une déclaration rétrospective devenant une preuve de transmission, deux réponses au même problème matériel devenant une lignée, et un rejet raisonné disparaissant au moment même où il justifie le plus directement une décision de la spec ; la convergence peut se coder comme parenté de mécanisme assortie d'une contemporanéité, pendant que le contraste garde un type propre.

[Fait documenté] La provenance par arête a ses précédents directs, vocabulaire de relations typées chez HOPL.info, provenance par modèle et par arête dans le zoo des modèles mémoire, provenance par affirmation dans le prototype d'Acher croisant sept catalogues, où le désaccord entre catalogues est le fait le plus important à rendre visible, et le cas Erlang montre qu'une parenté reconnue de l'extérieur peut rester tue dans le récit du concepteur sans cesser d'être un fait de généalogie.

### Table 3, mécanismes et décisions

[Choix d'auteur] Une ligne par entité et par mécanisme, avec mécanisme dans un vocabulaire contrôlé par axe, axe K7PL concerné parmi performance parallèle bas niveau, mémoire sans GC ni RC, résilience durable et isolation, ou transversal, état du trait parmi présent natif, présent par bibliothèque, présent par outil externe, expérimental, absent attesté, inconnu et non applicable, forme précise du mécanisme, garantie parmi prouvée, vérifiée mécaniquement, statiquement ou dynamiquement, testée, mesurée et revendiquée, coût et contrepartie, interactions et incomparabilités éventuelles, décision K7PL parmi repris, adapté, écarté, différé, témoin de contraste et sans décision, objectif projeté, discriminant observable, état du discriminant daté, source et date de codage, et étiquette épistémique.

[Inférence] Pour l'axe performance parallèle bas niveau, les mécanismes candidats au codage comprennent le modèle d'exécution, le placement et la migration, la communication par mémoire partagée ou par messages, le modèle mémoire et ses ordres, la génération de code et le contrôle des allocations, chacun avec garantie, coût et discriminant, car les garanties mémoire sont souvent incomparables plutôt qu'ordonnées sur une échelle unique.

[Inférence] Pour l'axe mémoire sans GC ni RC, les mécanismes candidats comprennent la discipline d'usage linéaire, affine, pertinente ou ordonnée, la propriété et la protection contre l'aliasing, l'emprunt et les durées de vie, les régions et arènes, l'allocation explicite et les échappatoires non sûres, car ces traits varient indépendamment et une colonne unique propriété ou linéarité les écraserait, et le biais GC ou RC de chaque entité source se déclare dans cette table plutôt que dans une note de bas de page.

[Inférence] Pour l'axe résilience durable et isolation, les mécanismes candidats comprennent l'unité d'isolation et son tour d'exécution, la supervision et le redémarrage, la persistance et la reprise après panne, les protocoles typés entre unités, la livraison et l'ordre des messages et la défaillance partielle assumée, avec les dimensions graduées de synchronisation, de transparence, de partage et de vérification que les taxonomies d'acteurs et les surveys de session fournissent.

[Fait documenté] Une ligne qui nomme une inspiration sans mécanisme précis, sans décision K7PL, sans objectif projeté et sans discriminant observable reste une mention d'inspiration déguisée en ligne de registre, et l'inventaire des assertions compte 31 assertions sans discriminant imaginable en l'état, chacune avec l'ajout précis qui la rendrait falsifiable, de sorte que la table des mécanismes rend cette dette visible ligne par ligne au lieu de la laisser dans la prose.

### Table 4, liaisons aux énoncés et discriminants

[Choix d'auteur] Une ligne par renvoi, avec identifiant stable de l'énoncé de spec concerné, chapitre et version, identifiant de la ligne d'annexe visée, arête, mécanisme ou fiche, nature du lien parmi annotation d'origine, écart, alternative écartée, justification de conception et source théorico-empirique, statut documentaire parmi normatif, informatif et justificatif avec promotion interdite sans décision datée, sens du renvoi, règle de mise à jour réciproque, et état du contrôle avec date du dernier passage.

[Inférence] Les coûts de traçabilité les plus faibles des précédents apparaissent quand la généalogie est attachée à des identifiants stables, règle chez Ada, numéro de proposition chez Rust, provenance par affirmation chez Acher, et le renvoi vise une ligne et non un chapitre entier, contre la préface alibi qui nomme des ancêtres sans descendre au mécanisme.

[Choix d'auteur] La table des liaisons porte aussi le lien au discriminant quand l'énoncé engage un objectif mesurable, de sorte que la chaîne complète reste navigable dans les deux sens, de l'assertion du corps vers la descendance qui l'a inspirée et vers l'observation qui la trancherait, et de la ligne d'annexe vers l'énoncé qu'elle éclaire et vers l'état de son discriminant, non encore mesuré, mesuré conforme, mesuré non conforme ou réfuté, avec date et version.

[Inférence] Un discriminant non conforme rouvre la décision attachée au mécanisme sans effacer la relation historique, qui reste un fait distinct, car l'annexe établit d'où vient un mécanisme et pourquoi il a été repris ou écarté, pendant que le benchmark, la preuve ou le test établit si la reprise tient sa promesse sur chacun des trois axes et sur leur conjonction.

## Matrice par descendances comme vue dérivée

[Choix d'auteur] La matrice par descendances demandée par Cyprien est une vue dérivée des quatre tables, regroupant les arêtes entrantes vers K7PL par famille source, descendances attestées et influences déclarées d'abord, parentés de mécanisme et contemporanéités en couches séparées et jamais dessinées comme des filiations, chaque vue publiée nommant son filtre, types de relations inclus, palier, axe éventuel et date d'extraction.

[Fait documenté] Le classement de la généalogie déclarée donne onze familles pour les 65 noms, avec leurs statuts de trace recomptés sur le tableau du classement, 15 noms en prose de spec, 18 hors spec seulement et 32 en déclaration seule, un seul statut par nom, et la matrice ci-dessous reprend ces comptes sans les recalculer sur une autre règle.

| Famille de descendance | Trait dominant cherché | Langages déclarés | Statuts de trace |
|---|---|---|---|
| Texte, motifs et lecture | chaînes de première classe, motifs, citations et lecture sans prérequis | SNOBOL, Icon, Unicon, Tcl, Perl 6, Raku, REXX, AWK, ED, Tea, TRAC | déclaration seule 6, hors spec seulement 5 |
| DSL, données et formats | dialectes, littéraux qualifiés, filtres et formats de cible | Rebol, Red, JQ, WebAssembly Text Format, Ballerina, RTL, Lua | déclaration seule 3, hors spec seulement 3, prose de spec 1 |
| Systèmes et bas niveau | allocateurs explicites, propriété, profils restreints, petite surface inspectable | Oberon, Ada, Zig, Nim, Rust, Swift | déclaration seule 1, hors spec seulement 4, prose de spec 1 |
| Logique, Datalog et requête | unification, point fixe, motifs de requête, recherche bornée | Prolog, Datalog, SQL, Cipher, SPARQL, ECL, Curry, Soufflé | déclaration seule 6, prose de spec 2 |
| Lisp, Scheme et macros | parenthésage, macros, phases, homoiconicité, orchestration | Gerbil, Gambit Scheme, Elisp, LFE, MultiLisp, Racket, Verilisp, Logo | déclaration seule 4, hors spec seulement 1, prose de spec 3 |
| ML, types dépendants et preuve | grades, modes, quantités, signatures, effets annoncés | Agda, Idris, F#, OCaml, Standard ML, Scala | déclaration seule 1, hors spec seulement 1, prose de spec 4 |
| Concaténatif et pile | composition sans variables, effets de pile, mémoire calculable | Forth, Forsp, Factor, Joy | déclaration seule 2, prose de spec 2 |
| Tableaux, numérique et parallélisme de données | tableaux denses ou nommés, spécialisation, distributions | Fortran, Julia, Chapel, Analytica | déclaration seule 3, hors spec seulement 1 |
| Objets, contrats et modules | contrats, dispatch multiple, accessibilité de surface | Eiffel, Dylan, Ruby | déclaration seule 2, prose de spec 1 |
| Acteurs, concurrence et distribution | acteurs, supervision, canaux, reprise | Go, Alef, Erlang, Elixir, Pony | déclaration seule 2, hors spec seulement 2, prose de spec 1 |
| Réversibilité et contraintes | versions d'état, espaces de calcul, inversion locale | Claire, Oz, Janus | déclaration seule 2, hors spec seulement 1 |

[Fait documenté] Aucune famille ne vit entièrement dans la spec, la famille Lisp, Scheme et macros y est la mieux représentée en prose avec Gerbil, LFE et Racket, pendant que la famille texte, motifs et lecture, centrale dans la déclaration, ne vit que hors spec ou en déclaration seule, et que la famille logique, Datalog et requête ne tient en spec que par Datalog et SQL.

[Inférence] La matrice rend donc visible ce que l'annexe porterait surtout, ce que la spec ne dit pas encore, et elle protège contre la lecture en palmarès si chaque cellule renvoie aux lignes du registre, relation typée, mécanisme, décision et discriminant, plutôt que de valoir comme classement d'importance, car un compte de noms par famille mesure la déclaration et sa règle autant que le poids de conception, une occurrence unique comme Pony portant une filiation structurante pendant que des répétitions d'exemple gonflent d'autres comptes.

[Choix d'auteur] Trois vues dérivées supplémentaires sont candidates, la vue par axe filtrant la table des mécanismes selon chacun des trois axes et leur conjonction, la vue des écarts entre généalogie déclarée, tracée hors spec et énoncée dans la spec, et la vue des lignes incomplètes, sans mécanisme, sans décision, sans objectif ou sans discriminant, car ces trois vues portent respectivement la validation des objectifs, la question de Cyprien sur l'écart des généalogies, et la dette de complétude du registre.

[Choix d'auteur] La vue des rejets explicites et des contrastes mérite sa propre extraction, car une généalogie qui ne garde que les reprises ressemble à une justification rétrospective et perd les raisons qui ont fermé des voies, macros de lecture écartées dans la tradition Lisp, annotation pervasive écartée face aux grades, comptage de références écarté comme régime général avec résidu mesuré par couche.

## Diagramme textuel, corps, annexe, benchmark

```text
CORPS DE LA SPEC (normatif et théorico-empirique)
  définitions, hypothèses, théorèmes, preuves, résultats empiriques cités
  objectifs projetés par axe et conjonction des trois axes
  discriminants observables et conditions de falsification
  préface courte nommant les descendances principales
        |  renvoi stable par énoncé, annotation Origine, Écart,
        |  Alternative écartée, Discriminant, statut informatif déclaré
        v
ANNEXE DE GÉNÉALOGIE (registre maître, quatre tables liées)
  table 1 entités versionnées, paliers, présence par source interne
  table 2 relations typées et sourcées, provenance et force de preuve
  table 3 mécanismes et décisions, objectif projeté, discriminant, état
  table 4 liaisons aux énoncés, sens du renvoi, état du contrôle
        |  vues dérivées avec filtre et date d'extraction publiés
        +--> matrice par descendances, onze familles, statuts de trace
        +--> vue par axe et conjonction, vue des écarts, vue des rejets
        +--> vue des lignes incomplètes, dette de complétude
        |
        |  mécanisme repris ou écarté, comparateur d'ensemble ou local
        |  candidat, biais GC et RC déclaré, aucun seuil arrêté ici
        v
BENCHMARK ET VALIDATION (assertion ultime, dans le corps par ses objectifs)
  discriminant par axe et charges communes tenant la conjonction
  preuve, vérification bornée, mesure, contre-exemple selon la nature
  état du discriminant daté, réouverture de la décision si non conforme
        |
        +--> retour vers la table 3, état du discriminant mis à jour,
             relation historique inchangée, décision rouverte ou confirmée
```

[Inférence] Le diagramme sépare trois questions souvent fusionnées : d'où vient un mécanisme et pourquoi il a été repris ou écarté, question de l'annexe ; ce que la spec énonce et démontre, question du corps ; si la reprise tient sa promesse, question du discriminant et du benchmark, dont les objectifs vivent dans le corps et dont les résultats reviennent dans la table des mécanismes sans réécrire l'histoire.

## Séquence de migration par lots vérifiables sans perte

[Choix d'auteur] La migration se fait par lots, chaque lot portant ses critères écrits avant exécution, son contrôle de non-perte et sa condition d'arrêt, et aucun lot ne retire une mention du corps avant que sa ligne d'annexe satisfasse la règle de sortie, relation typée avec provenance, décision explicite quand un mécanisme est en jeu, renvoi bidirectionnel contrôlé, objectif et discriminant quand le mécanisme est repris.

[Choix d'auteur] Lot 0, gel et inventaire de départ : figer la tête de référence, extraire la liste des mentions candidates du corps avec fichier, ligne et énoncé porteur, publier la règle d'individuation des entités, le vocabulaire fermé des relations et les paliers, et écrire les critères de non-perte, chaque mention de départ aboutissant à exactement un état final parmi restée dans le corps avec raison, partie en annexe avec renvoi, ou annotation attachée avec ligne cible.

[Choix d'auteur] Lot 1, pilote sur un chapitre : choisir un chapitre dense en mentions et borné, par exemple un chapitre où acteurs, mémoire ou notations spécialisées concentrent les filiations, appliquer la règle de tri en entier, remplir les quatre tables pour ce seul chapitre, et mesurer le coût réel par mention, temps de codage, lignes incomplètes, renvois rompus, énoncés devenus illisibles sans leur mention, avant tout déploiement.

[Fait documenté] Le pilote suit la logique des précédents d'échelle, curation manuelle élevée par entité après extraction assistée chez Shrager pour 27 implémentations et 13 traits, surveys profonds sur quatre langages représentatifs chez De Boer et collaborateurs, et la synthèse des précédents conclut que le produit de centaines d'entités par plusieurs dizaines de mécanismes dépasse toute capacité de revue sans paliers, de sorte que le pilote mesure le palier tenable au lieu de le postuler.

[Choix d'auteur] Critères du pilote écrits avant : zéro mention perdue au sens du lot 0, zéro renvoi rompu dans les deux sens, aucune ligne de mécanisme repris sans objectif ni discriminant, relecture du chapitre pilote par un lecteur qui ne connaît que le corps et les annotations, avec liste des passages où la mention retirée portait en fait l'argument, et compte du temps par ligne complète pour dimensionner les lots suivants.

[Choix d'auteur] Lot 2, registre des entités et des relations : créer les tables 1 et 2 pour l'ensemble des entités du registre des langages invoqués et, selon l'arbitrage d'inclusion, des 65 noms déclarés, avec présence par source interne et statuts de trace, sans encore toucher au corps, de sorte que l'annexe existe et se contrôle avant que le corps perde quoi que ce soit.

[Choix d'auteur] Lot 3, mécanismes et décisions par axe : remplir la table 3 axe par axe, performance parallèle bas niveau, mémoire sans GC ni RC avec biais GC et RC déclaré par entité, résilience durable et isolation, puis la conjonction, en rattachant chaque mécanisme repris ou écarté à son objectif projeté et à son discriminant candidat sans seuil, les lignes incomplètes restant visibles dans leur vue dédiée.

[Choix d'auteur] Lot 4, sortie des mentions chapitre par chapitre : appliquer la règle de tri chapitre par chapitre, dans l'ordre du pilote étendu, chaque chapitre formant un lot vérifiable avec son inventaire de départ, ses renvois posés, ses annotations attachées et son contrôle de non-perte, et aucun chapitre suivant ne commence si le contrôle du précédent signale une perte, un renvoi rompu ou une ligne incomplète nouvelle sans décision datée.

[Choix d'auteur] Lot 5, préface et vues dérivées : écrire la préface courte nommant les descendances principales, générer la matrice par descendances et les vues par axe, écarts, rejets et lignes incomplètes depuis les tables avec filtre et date d'extraction, et décider alors seulement, sur registre stabilisé, si une frise ou un arbre de synthèse dérivé mérite publication.

[Choix d'auteur] Le contrôle automatique des renvois fait partie de chaque lot et de la chaîne de production ensuite : résolution des identifiants d'énoncés et de lignes dans les deux sens, détection des lignes orphelines et des énoncés sans ligne attendue, détection des cellules vides là où une valeur explicite est requise, et rapport daté joint à la version, car la transposabilité à Verso est raisonnée à partir des propriétés connues de l'outil sans vérification sur le dépôt K7PL lui-même, et ce contrôle reste une condition à démontrer sur le dépôt avant de fonder la sortie des mentions.

[Inférence] La séquence protège contre la perte silencieuse par construction, l'annexe existant avant la sortie, le pilote mesurant le coût avant l'engagement, et chaque lot pouvant s'arrêter sans laisser le corps amputé, car une mention ne part que vers une ligne complète et contrôlée, et un lot arrêté laisse au pire un corps inchangé et un registre partiel étiqueté comme tel.

## Risques

[Inférence] Emprunts non cités : sortir les mentions du corps peut rendre invisibles des dettes réelles si une ligne d'annexe manque, si une parenté reconnue de l'extérieur n'est pas codée, ou si la généalogie déclarée sans trace est exclue par arbitrage sans que l'exclusion soit dite, et le précédent Erlang montre qu'un silence de concepteur peut durer jusqu'au récit rétrospectif suivant ; la parade tient dans la colonne de présence par source interne, la vue des écarts et le statut de revendication distinguant revendiquée, non revendiquée mais reconnue, et revendiquée puis écartée.

[Inférence] Perte d'ancrage : un énoncé dont la mention portait en fait l'hypothèse, la borne ou le contre-modèle devient orphelin si le tri confond nom et argument, et le lecteur hostile lira la spec épurée comme une construction sans antécédents ou, pire, comme une revendication de nouveauté sans généalogie ; la parade tient dans la règle de tri par travail accompli, les annotations attachées, la préface nommant les descendances principales et la relecture du pilote sans accès à l'annexe.

[Inférence] Coût de maintenance : quatre tables liées, des centaines d'entités et des milliers de cellules sourcées créent une dette permanente, dates de revue, versions d'entités sources, discriminants à mettre à jour, renvois à contrôler, et les précédents montrent le gel comme destin ordinaire des registres sans palier ni institution, liste ABCD gelée après 2017, graphique de Lévénez en pause depuis 2022, HOPL.info gelé ; la parade tient dans les paliers, la discipline d'entrée au fil des décisions et le contrôle automatique, sans lesquels le coût se paie en dérive plutôt qu'en temps.

[Inférence] Arbre décoratif : une frise ou un arbre publié trop tôt, à parent unique et sélection sans critère, transforme des recombinaisons en lignée principale, lit comme un palmarès et fige une image que le registre contredit ensuite sans pouvoir la corriger dans l'esprit du lecteur ; la parade tient dans le statut de vue dérivée filtrée, palier et date publiés, parentés de mécanisme et contemporanéités jamais dessinées comme filiations, et publication seulement sur registre stabilisé.

[Inférence] Rationalisation rétrospective : écrire la généalogie après les décisions expose à réécrire les raisons, trait documenté des récits HOPL, Clojure treize ans après la première publication, Haskell près de vingt ans après la réunion fondatrice, et la phase de comparaison déclarée par Cyprien est déjà rétrospective pour une partie des 65 noms ; la parade tient dans la force de preuve datée relative à la décision, la distinction entre trace contemporaine, déclaration rétrospective et hypothèse de lecture, et les rejets codés au même titre que les reprises.

[Inférence] Fausse exhaustivité : un registre de 177 entités invoquées, 65 noms déclarés et des centaines d'entités hors spec peut se lire comme le champ entier alors que chaque compte mesure sa règle, bibliographie résolue hors de spec/, clés de citation non résolues, périmètres lus bornés à une tête et à des dossiers nommés ; la parade tient dans la règle d'individuation publiée, les limites jointes à chaque vue et les absences énoncées par périmètre sans extension.

## Arbitrages d'auteur en choix contrastés

[Choix d'auteur] Arbitrage 1, généalogie déclarée sans trace : inclure les 32 noms en déclaration seule, étiquetés comme déclaration d'auteur datée avec trait en hypothèse à valider, ce qui porte la phase de comparaison dans le dossier et expose ses zones sans preuve, contre limiter l'annexe aux filiations tracées dans la spec ou hors spec, registre plus propre et plus court, mais perte du témoignage qui motive une partie des mécanismes et retour du silence sur la famille texte et motifs.

[Choix d'auteur] Arbitrage 2, lieu de l'annexe : annexe dans la spec, versionnée au rythme du corps, renvois internes contrôlables dans la même chaîne et citation stable par version, au prix d'un document normatif alourdi et d'un statut informatif à défendre ligne par ligne, contre document compagnon séparé, corps plus léger et annexe réécrivable sans toucher aux règles, au prix d'une traçabilité éclatée entre deux documents et d'un risque de dérive de versions, le précédent C++ montrant la justification excellente mais hors de portée du lecteur de la norme.

[Choix d'auteur] Arbitrage 3, arbre en plus de la matrice : matrice par descendances seule comme vue dérivée, fidèle aux recombinaisons et aux statuts, mais sans porte d'entrée visuelle pour un lecteur nouveau, contre matrice plus frise ou arbre de synthèse du noyau profond, filtre, palier et date publiés, histoire lisible en un coup d'œil, au risque du palmarès implicite et du parent unique forcé.

[Choix d'auteur] Arbitrage 4, signature de l'annexe : récit d'auteur assumé trait par trait à la manière de Clojure, lisible et engageant mais exposé à la rationalisation, contre registre vérifiable où chaque ligne renvoie à une source primaire datée, plus coûteux et moins narratif, le dispositif en trois couches permettant un récit court en préface et un registre en annexe si les deux statuts restent déclarés.

[Choix d'auteur] Arbitrage 5, vocabulaire fermé des relations : quatre relations plus rejet explicite comme socle minimal, simple à appliquer constamment sur des centaines d'entités, contre vocabulaire étendu ajoutant contraste, convergence, opposition et mention sans relation revendiquée, plus fidèle aux cas réels et plus coûteux à tenir sans dérive de codage.

[Choix d'auteur] Arbitrage 6, granularité des entités : langage entier comme unité principale avec versions en attribut, comptes lisibles et fiches courtes, contre entité versionnée où dialecte, version, bibliothèque et runtime comptent comme lignes propres, plus exacte pour les garanties, un trait vrai à une date pouvant être faux à une autre, et plus inflationniste pour les comptes.

[Choix d'auteur] Arbitrage 7, paliers d'inclusion : noyau profond restreint, périphérie légère et registre de mentions large, revue tenable et absences interprétables par palier, contre codage uniforme de toutes les entités déclarées et invoquées, exhaustivité promise que les précédents montrent intenable sans gel ni dégradation.

[Choix d'auteur] Arbitrage 8, parentés non revendiquées : colonne explicite pour les parentés reconnues de l'extérieur, revendiquées puis écartées ou tues, annexe exposée à des lectures contestables mais datées et sourcées, contre registre limité aux filiations assumées par l'auteur, plus sûr en revendication et reproduisant le silence du récit d'Erlang.

[Choix d'auteur] Arbitrage 9, règle de mise à jour : contrôle bloquant des liens et des lignes incomplètes dans la chaîne de production à chaque modification d'énoncé, traçabilité protégée au prix d'une friction de rédaction, contre revue périodique par lot, rédaction plus libre et écart entre déclarée, tracée et énoncée dérivant entre deux revues.

[Choix d'auteur] Arbitrage 10, conséquence d'un discriminant non conforme : réouverture automatique de la décision attachée au mécanisme, la relation historique restant inscrite comme fait, contre maintien de la décision avec justification révisée et nouvel objectif projeté daté, le benchmark gardant dans les deux cas son statut d'assertion ultime de la spec plutôt que de commentaire d'annexe.

[Choix d'auteur] Arbitrage 11, régime des données : registre versionné dans le dépôt, copiable et reconstructible à la manière de PLDB, servant le contrôle automatique et la correction continue, contre document rédigé et figé par édition à la manière d'un Rationale Ada, servant la citation stable d'un état daté, un gel daté du registre pouvant combiner les deux.

## Questions d'identité ouvertes reprises du classement

[Fait documenté] Le classement de la généalogie déclarée laisse ouvertes des questions d'identité qui bloquent leur ligne de registre tant que Cyprien n'a pas tranché, Cipher, ECL et Tea au premier rang, auxquelles s'ajoutent Janus et ED dont les candidates résonnent toutes avec K7PL, et les traits des 32 noms en déclaration seule restent des hypothèses de lecture à valider.

[Choix d'auteur] Les questions reprises telles quelles sont les suivantes : Claire renvoie-t-il à CLAIRE de Caseau en général, ou à Claire 3, CLAIRE4 ou XL Claire ; Tea désigne-t-il le langage de Jorge Nunes pour Java, l'architecture Elm, l'architecture d'extensions Tcl, ou le Tea statistique de 2019 ; Cipher est-il bien orthographié ainsi, et renvoie-t-il à la cryptographie, au langage de graphe Cypher, ou à Cryptol de Galois ; ED désigne-t-il l'éditeur ed de Unix, Eden, ou un sigle dont l'expansion est à retrouver ; ECL renvoie-t-il à Embeddable Common Lisp ou à Enterprise Control Language de HPCC.

[Choix d'auteur] Suite des questions reprises : RTL visait-il la représentation interne de GCC, ou le niveau register transfer des langages matériels comme Verilog ; Analytica désigne-t-il le modeleur à tableaux de Lumina, ou le démonstrateur de théorèmes de Clarke et Zhao ; Janus renvoie-t-il au Janus concurrent de Saraswat et Kahn, au Janus réversible de Lutz, Derby, Yokoyama et Glück, ou aux deux ; Red renvoie-t-il à la couche haute, à Red/System, ou à la stratification des deux ; Oz renvoie-t-il au langage en général, ou à Mozart 1 avec contraintes et distribution.

[Choix d'auteur] Fin des questions reprises : Verilisp renvoie-t-il bien au générateur Verilog depuis Common Lisp, et son auteur d'origine est-il retrouvé ; TRAC renvoie-t-il bien au langage de Mooers, et une version précise, T64 ou T84, a-t-elle compté ; Alef désigne-t-il bien le langage Plan 9 de Winterbottom, plutôt que sa lignée Newsqueak ou Limbo ; SPARKQL était-il une graphie pour SPARQL, ou un autre nom visé, la forme SPARQL étant retenue dans le classement avec la graphie d'origine cherchée et signalée, les deux comptant zéro trace.

[Choix d'auteur] Deux questions de fond ferment la liste et conditionnent le remplissage : pour les 32 noms en déclaration seule, le trait proposé en hypothèse dans le classement est-il celui que Cyprien y cherchait, et sinon lequel ; et l'annexe doit-elle porter seulement les filiations que la spec invoque, ou aussi la généalogie déclarée sans trace étiquetée comme déclaration d'auteur, question déjà posée comme arbitrage 1 et reprise ici parce qu'elle décide du périmètre avant tout lot.

[Fait documenté] Un point de confrontation particulier attend dans la table des mécanismes : Pony est lu par la spec sans ramasse-miettes là où son GC par acteur de type ORCA est documenté par ailleurs, de sorte que sa ligne, filiation explicite sur les acteurs, le zéro-copie et les capacités prouvées, demande une confrontation sourcée avant de porter un comparatif d'ensemble sur l'axe mémoire.

## Limites

[Fait documenté] La présente proposition repose sur les documents cités en tête, synthèse des précédents en 37 entrées, classement des 65 noms déclarés, registre des 177 entités invoquées, inventaire des 414 assertions et synthèse de méthode, tous à la tête 915c6d6c de la PR #352 ou à la date du 27 décembre 2026, sans vérification primaire nouvelle, sans mesure exécutée et sans modification au dépôt.

[Fait documenté] Les comptes repris mesurent des règles autant que des champs : conventions de compte différentes entre volets du registre, occurrences non additives, bibliographie résolue hors de spec/ laissant les entrées par clé de citation à un statut indirect, Agda et Erlang classés hors spec seulement selon la règle de prose énoncée, WebAssembly Text Format en prose de spec par le sigle WAT en tableau de régimes, trace faible signalée comme telle.

[Inférence] La transposabilité du dispositif à Verso, annotations attachées, renvois stables, contrôle automatique dans la chaîne, est raisonnée à partir des propriétés connues de l'outil et des précédents Ada et Rust, sans démonstration sur le dépôt K7PL, et le pilote du lot 1 est précisément l'étape qui transforme cette inférence en fait ou la réfute à coût borné.

[Inférence] Les précédents hors du monde anglophone et francophone et les arbres de familles internes à un écosystème, Unix, Lisp, ML, Smalltalk, n'ont pas été traités en volet autonome, plusieurs surveys cités sont datés et leur état des implémentations ne décrit pas l'état courant, et les récits HOPL sont des sources primaires pour les intentions déclarées de leurs auteurs et des sources parfois intéressées pour les faits rapportés, double nature non dénouée au-delà des silences signalés.

[Choix d'auteur] Le schéma de tables, les vocabulaires contrôlés de mécanismes par axe, les seuils de palier, la granularité des entités et la règle de sortie restent candidats jusqu'aux arbitrages ci-dessus, aucun comparateur n'est arrêté par cette proposition, aucun seuil de benchmark n'y est proposé, et la séquence discriminants, puis seuils et langages, reste l'ordre du chantier performance mesurée.

[Inférence] La proposition ne tranche pas la question qu'elle rend visible : la généalogie de lecture, de texte et de logique entre-t-elle dans le dossier normatif par l'annexe, auquel cas ses comparatifs locaux valident des assertions écrites et rattachées, ou reste-t-elle au wiki et à la déclaration, auquel cas SNOBOL, Icon, Tcl, Rebol, Raku, Prolog et leurs voisins sont des témoins extérieurs assumés, et ce choix d'auteur précède tout lot de migration.
