<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Structuring adjustments of #352, one by one, 27 December 2026, evening (record)

This file keeps, as received, « Ajustements PR #352 un à un : avant, après, perte, gain », which the author
shared on 31 December 2026. It compares twelve structuring adjustments between `cc2898ac` and `2aa4e435`, each
with a proposed arbitration.

The text is kept in French, its original language, and is not edited. It is not normative and records no decision. It was prepared for the author by a third-party assistant, as the author reports; its author is not recorded here.

The report it cites, with « 117 sous-sections extraites », is not in the archive. Its arbitrations are among questions
H-A1 to H-A14 of [the study](README.md#questions-for-the-author); none is recorded as an answer of the author.

---

# Ajustements PR #352 un à un : avant, après, perte, gain

Date : 27 décembre 2026 au soir. Avant : origin/main cc2898ac. Après : tête #352 2aa4e435. Extraction complète : 117 sous-sections d'ajustements avec citations des deux côtés, rapport associé. Ici les ajustements structurants seulement, chacun en forme avant et sens, forme après et sens, conséquence, perte, gain, arbitrage proposé. Position de Cyprien rappelée : réimplémenter à terme les théorèmes cités pour démonstration cohérente de l'ensemble, pas tout de suite, priorité alignement et ancrage théorique de la spec, les deux sujets en parallèle sans gravité.

## 1. Équation fondamentale

Avant : K7PL = λ-linéaire ⊂ π-calcul + Join Patterns. Sens : identification fondatrice, équation pas une devise, chaque terme correspondant construit, couche 2 définie positivement comme calcul de processus, frontière déclarée entre fragment affine source et image traduite, projection directe sur la sédimentation par théorème propre. Après : K7PL = Sed 3,2,1 de λ linéaire gradué CBPV, plongement vers π sessions + Join, seconde ligne équivalence modale des propriétés entre systèmes de transitions source et cible, deux engagements de conception, restent à établir. Sens : trois restrictions nommées, régime CBPV, grades, coeffects, effets articulés, cible sessions explicite, transport des propriétés comme second engagement distinct du plongement.

Perte : lisibilité et force d'identification, l'équation d'origine se retenait et se citait, Sed et transport modal demandent apprentissage ; égalité assertée alors que le statut est engagement, aucun énoncé qualifié ne la porte ; couche 2 positive et frontière source image moins saillantes. Gain : précision des régimes, CBPV, grades, coeffects nommés dans l'équation même ; sessions dans la cible, pas seulement π ; propriétés transportées comme engagement séparé, ce qui donne au pôle μ sa place dans l'équation ; obligations honnêtes, restent à établir. Arbitrage : valider la reformulation comme tienne, ou restaurer la forme courte en énoncé d'ambition avec Sed en dépliage. Recommandation : forme courte en tête, dépliage Sed et transport modal dessous, énoncé qualifié portant les deux engagements.

## 2. Modalités temporelles

Avant : délai, permanence, éventualité sans forme héritée, conçues. Sens : invention revendiquée, aucun ancrage modal. Après : antécédents logiques, permanence νZ.(p et ○Z), éventualité μZ.(p ou ○Z), correspondance de forme, lien sémantique à établir. Perte : revendication d'invention, à juste titre, elle était attaquable. Gain : ancrage Kozen et Hennessy-Milner, raccord au pôle μ, obligation précise. Arbitrage : aucun, gain net.

## 3. Productivité L2 et observation

Avant : productivité proche de terminaison généralisée, anamorphisme dérivé. Sens : L2 comme L3 relâchée. Après : productivité comme aboutissement de chaque observation finie, indice ν comme profondeur demandable, dérivation visée, évaluation finie séparée de l'observation productive, profondeur d'observation typée en L2 et L3. Perte : simplicité du récit terminaison contre non-terminaison. Gain : distinction correcte fini, productif, observation, obligation localisée. Arbitrage : valider le vocabulaire, il engage la sémantique L2.

## 4. Fidélité et sessions

Avant : dualité des sessions conséquence de l'implication linéaire, fidélité assurée par la dualité. Sens : garantie acquise par construction. Après : dualité doit correspondre, fidélité demande de préserver les types, élaboration Jacobs dualité finie binaire, antécédents Honda, Caires et Pfenning, Wadler. Perte : garantie affichée, elle n'était pas démontrée. Gain : cible restaurée avec obligation, généalogie exacte, transcription Jacobs comme étape vers réimplémentation. Arbitrage : aucun sur le bornage, valider la cible.

## 5. Parallélisme, isolation, déterminisme

Avant : revendications qualifiées à la baisse dans l'état intermédiaire, sûreté parallèle couche 3 restreinte. Après : parallélisme natif, isolation, déterminisme distribué restaurés comme cibles, profil natif SPSC, déterminisme de sélection, localité, encapsulation distinguée du rejeu. Perte : aucune, sauf obligation assumée. Gain : ambitions d'origine revenues en cibles obligées, mesurables par le chantier performance. Arbitrage : valider les cibles et leurs profils.

## 6. Inclusions et extensions d'effets

Avant : emboîtement des couches établi sur types non gradués, transposition à la gradation à faire. Après : inclusions structurelles distinguées des extensions conservatives d'effets, transport, Hyland, Plotkin et Power, couverture des effets par canaux. Perte : récit simple d'emboîtement. Gain : deux mécanismes distincts au lieu d'un emboîtement vague, chacun falsifiable. Arbitrage : valider la distinction, elle structure la sédimentation.

## 7. Logique de propriétés et équité

Avant : aucune logique de propriétés, équité d'ordonnancement absente, profils portant sûreté, vivacité, équité en configurations sans formules. Après : chapitre 6 sûreté, service, réponse, famine, équité faible et forte, parité Wilke, Lamport transcrit définitions exactes. Perte : aucune. Gain : pôle μ existant en énoncé, formules citables. Reste : équité K7PL sur le LTS à définir, classes de pas non raccordées aux étiquettes, transcription générique zéro instantiation, étape assumée vers réimplémentation. Arbitrage : ordre, raccord aux étiquettes avant nouvelles transcriptions.

## 8. Gorla et simulation

Avant : aucun critère d'encodage, simulation avant conditionnelle partielle. Après : cinq critères énoncés avec écarts K7PL nommés, Peters et van Glabbeek correspondance opérationnelle faible transcrite, pleine abstraction en négatif et conditionnel. Perte : aucune, sauf nom Simulation trompeur dans la transcription. Gain : appareil nommé, écarts visibles. Reste : vérification critère par critère ouverte, aucun sens vérifié pour K7PL. Arbitrage : renommer ou annoter Simulation, séquencer la vérification.

## 9. Acteurs, OTP, Pony

Avant : Erlang deux occurrences Lisp Flavoured Erlang, acteurs sans généalogie, OTP absent. Après : Hewitt, Agha, Hoare et CSP, Erlang et OTP, Pony distingués avec bornes, reconstruction de l'état logique après relance distinguée de la récupération OTP, gestion mémoire Pony distinguée. Perte : aucune. Gain : contrastes écrits, résilience située contre OTP au lieu d'être revendiquée dans le vide. Reste : CCS et ambients absents non dits. Arbitrage : ajouter les deux absences dites ou les déclasser motivé.

## 10. Datalog et moteur déductif

Avant : Datalog cité, extension hors périmètre, cas III moteur déductif sans borne claire. Après : Datalog positif séparé de la cible moteur, semi-naïf, négation stratifiée, Bancilhon et Ramakrishnan ancré, Tarski points fixes transcrit, coût d'itération isolé. Perte : ambition déductive immédiate affichée. Gain : fragment positif démontrable, cible nommée, coût séparé. Arbitrage : valider la séparation et le sort du cas III.

## 11. Conteneurs, points fixes mixtes, cubique

Avant : conteneurs indexés, fermeture acquise, convergence de l'objet mixte énoncée, note cubique. Après : formes normales, Agda cubique, transcription Lean 4, égalité à préciser, objet mixte en approximation à préciser, source unresolved, paragraphe S'il tient supprimé. Perte : résultat de clôture affiché sur une composante, récit de convergence. Gain : honnêteté sur l'objet mixte, égalité nommée comme obligation. Arbitrage : valider le déclassement, il touche la sédimentation.

## 12. Church et généalogie

Avant : fondateurs absents, Church, Milner π, Kozen, Honda, Wadler zéro occurrence. Après : Church 1936 définissabilité effective, Milner, Parrow et Walker, Fournet et Gonthier, Kozen, triade et homonymies μ désambiguïsées, Π contre π. Church 1932 ajouté puis retiré, 1936 seul raison écrite. Perte : aucune. Gain : généalogie exacte, ancrage citable. Arbitrage : aucun, sauf valider 1936 contre 1932 comme choix d'auteur, déjà tranché dans les faits.

## Synthèse perte et gain

Perte réelle concentrée en trois endroits : lisibilité et force de l'équation d'origine, garanties affichées non démontrées, fidélité assurée, clôture acquise, invention des modalités, et simplicité des récits, emboîtement, terminaison généralisée. Gain réel partout ailleurs : précision des régimes, obligations localisées et falsifiables, généalogie exacte, pôle μ en énoncé, contrastes écrits, cibles restaurées. Le seul arbitrage de fond est l'équation, forme courte contre Sed déplié, recommandation forme courte en tête et dépliage dessous. Les autres ajustements sont des bornages honnêtes ou des gains nets, à valider en bloc comme décisions d'auteur enregistrées, puis fusion sous les trois conditions du réaudit.
