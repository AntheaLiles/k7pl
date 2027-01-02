<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Anchoring lot of the λ/μ/π triad, review package, 25 December 2026 (record)

This file keeps, as received, « Lot d'ancrage de la triade λ/μ/π : paquet de revue », dated 25 December 2026,
which the author shared on 31 December 2026. It proposes five pieces: a text on the triad for chapter 1, a
rewrite of the paragraph on temporal modalities in chapter 3, two disambiguations, four citations, and 19
bibliography entries.

The text is kept in French, its original language, and is not edited. It is not normative and records no decision. It was prepared for the author by a third-party assistant, as the author reports; its author is not recorded here.

**Do not apply it.** Its proposed text for `spec/` is not normative, and `spec/` is frozen until every dossier
is done. #352 already applied it in a revised form (`9548fa78` to `b2d32f8c`), with most sentences hedged; 17 of
its 19 entries are in #352's `wiki/references.json`. Its directions for an assistant's tools are not project
procedure. Its ten numbered arbitrations are among questions CALC-01 to CALC-11 of [the study](README.md#questions-for-the-author).

---

# Lot d'ancrage de la triade λ/μ/π : paquet de revue

Date : 25 décembre 2026. Objet : premier lot de correction issu de l'étude d'ancrage calcul par calcul, présenté pour audit approfondi avant toute poussée. Aucune modification n'est appliquée par ce document ; chaque pièce donne l'emplacement exact, le texte proposé en citation, les suppressions barrées, et la justification. Les références sont vérifiées sur sources primaires, champs et incertitudes nommés. Le texte proposé suit les règles de rédaction de la spécification : aucun gras, emphase par l'italique, aucun tiret quadratin, phrases directes et condensées, voix impersonnelle, paragraphes-blocs sans ligne vide interne, prose à 120 caractères au plus.

Périmètre du lot, un axe et cinq pièces : nommer la triade et désambiguïser les μ au chapitre 1 ; raccorder les modalités temporelles au μ-calcul modal au chapitre 3 ; inscrire les références fondatrices aux endroits où les constructions sont présentes sans les noms ; fournir les entrées bibliographiques prêtes pour `wiki/references.json`. Bornes dites : la logique de propriétés complète, fragment nommé, alternance, équité définie sur les transitions, est le lot suivant ; l'appareil de validation de la traduction aux critères de Gorla est le lot d'après ; les absences dites et contrastes, acteurs contre OTP, arènes contre ambients, Datalog au cas d'étude III, forment un troisième lot. Ce lot ne déplace aucun statut épistémique, ne ferme aucune obligation, et n'ajoute aucune revendication : il nomme, raccorde et cite.

## Pièce 1. Paragraphe d'ancrage de la triade, chapitre 1

Emplacement : `spec/Spec/C1/GerminalAxiomatics.lean`, après le paragraphe « L'équation se projette directement sur la sédimentation triadique introduite ci-après... » et avant le paragraphe « Reste à dire ce qui fait qu'une couche est _correcte_... ». Justification de l'emplacement : l'équation fondamentale vient d'être posée et projetée sur les couches ; la triade la complète par le troisième pôle avant que le texte passe au critère de correction des couches. Aucune suppression.

Texte proposé, trois paragraphes :

> Trois calculs fondent ce document, et chacun fonde autre chose. Le $`\lambda`-calcul de Church {cite "churchUnsolvableProblem1936"}[] fonde le calcul : les trois couches en sont trois restrictions, couche 3 pure au sens strict, couche 2 fragment affine du $`\lambda`-calcul gradué, couche 1 linéaire stricte, et le régime d'évaluation est l'appel par poussée de valeur de Levy {cite "levyCallByPushValue1999"}[], décomposition de la monade de Moggi {cite "moggiNotionsComputationMonads1991"}[] en adjonction. Le $`\pi`-calcul de Milner, Parrow et Walker {cite "milnerCalculusMobileProcessesI1992"}[] {cite "milnerCalculusMobileProcessesII1992"}[] fonde la concurrence : cible de la traduction que l'équation fondamentale nomme, sous la présentation par motifs de jonction de Fournet et Gonthier {cite "fournetReflexiveCHAMJoincalculus1996"}[], équivalente au $`\pi`-calcul à congruence barbelée faible près. Le $`\mu`-calcul modal de Kozen {cite "kozenPropositionalMuCalculus1983"}[] fonde les propriétés : logique modale augmentée de plus petits et de plus grands points fixes de formules, dont le fragment sans points fixes est la logique de Hennessy et Milner {cite "hennessyAlgebraicLaws1985"}[], caractérisant la bisimilarité sous hypothèse d'image-finitude, et dont le plafond d'expressivité est fixé par Janin et Walukiewicz {cite "janinExpressiveCompleteness1996"}[] au fragment de la logique monadique du second ordre invariant par bisimulation.

> La jonction des trois est en couches, comme dans la littérature qui les joint. Le $`\lambda`-calcul s'encode dans le $`\pi`-calcul, Milner {cite "milnerFunctionsProcesses1992"}[] en donnant la correspondance opérationnelle et la solidité, la complétude pour l'équivalence contextuelle étant réfutée ; la logique linéaire de Girard {cite "girardLinearLogic1987"}[] est le pont entre les deux, et les types de session de Honda {cite "hondaTypesDyadicInteraction1993"}[], lus comme propositions linéaires intuitionnistes par Caires et Pfenning {cite "cairesSessionTypesIntuitionistic2010"}[] et comme propositions par Wadler {cite "wadlerPropositionsSessions2012"}[], en sont la forme typée, celle que le chapitre 3 construit par encodage dans l'implication linéaire. Le $`\mu`-calcul spécifie les processus : sûreté, vivacité et équité s'y énoncent comme formules à points fixes, permanence comme plus grand point fixe, éventualité comme plus petit, et la logique de propriétés de ce document, au chapitre 6, est un fragment nommé de ce calcul, alternance et quantification sur les noms tranchées à cet endroit, dans la lignée du $`\pi`- $`\mu`-calcul de Dam {cite "damProofSystemsPiCalculus2003"}[] lorsque les noms entrent dans les formules. Les automates, troisième théorie fondatrice annoncée, se raccordent au même pôle : points fixes de formules, automates d'arbres et jeux de parité sont trois présentations du même contenu, et le model checking du $`\mu`-calcul est équivalent à la résolution de jeux de parité.

> Trois $`\mu` coexistent dans ce document et ne se confondent pas. Le $`\mu F` d'algèbre initiale et le $`\nu F` de coalgèbre terminale, axe de polarité de la sédimentation, sont des points fixes de foncteurs sur les types. Le $`\mu Z.\varphi` et le $`\nu Z.\varphi` du $`\mu`-calcul modal sont des points fixes de formules sur les états d'un processus. Le $`\mu` de contrôle du $`\lambda\mu`-calcul de Parigot {cite "parigotLambdaMuCalculus1992"}[], capture de continuation, n'est pas employé : les continuations multiples sont exclues, et le contrôle prend la forme des opérations à portée et des gestionnaires d'effets de Plotkin et Pretnar {cite "plotkinHandlersAlgebraicEffects2009"}[], sur la formulation des effets algébriques de Plotkin et Power {cite "plotkinAlgebraicOperations2003"}[]. Permanence et éventualité, modalités temporelles du chapitre 3, sont les formes typées de $`\nu` et de $`\mu` modaux ; leur interaction avec la gradation est propre à ce langage, leur logique est héritée.

Points d'audit de la pièce 1. Premier : la phrase sur la logique de propriétés du chapitre 6 engage le lot suivant ; si le fragment n'est pas encore décidé, la formulation « est un fragment nommé » doit passer en obligation nommée plutôt qu'en fait. Deuxième : la mention des automates d'arbres et jeux de parité engage un raccord que le document ne développe pas encore ; elle peut être réduite à une phrase de renvoi. Troisième : la densité des citations, treize dans trois paragraphes, est inhabituelle pour le chapitre 1 ; l'alternative est de ne citer au chapitre 1 que Church, Milner-Parrow-Walker, Kozen et Girard, et de porter les autres citations aux pièces 4. Quatrième : « fondent ce document » est une revendication d'ancrage, pas un théorème ; elle doit rester une lecture au sens du guide de lecture, sans bloc formel.

## Pièce 2. Raccord des modalités temporelles, chapitre 3

Emplacement : `spec/Spec/C3/TypingRules.lean`, section « Les deux autres modalités temporelles », premier paragraphe. Le texte actuel dit que les modalités n'ont pas de forme héritée ; la correction distingue la logique, héritée, de l'interaction avec la gradation, propre. C'est le raccord le plus nettement absent relevé par l'étude, et la seule suppression du lot.

Texte actuel :

> ~~Elles n'ont pas de forme héritée : elles se conçoivent. Ce qui les détermine est moins leur logique (qui est celle des modalités de nécessité et de possibilité sur un ordre linéaire) que leur interaction avec la gradation, qui est propre à ce langage.~~

Texte proposé :

> Leur logique est héritée, leur interaction avec la gradation est propre à ce langage. Permanence $`\Box` et éventualité $`\Diamond` sont les formes typées des points fixes modaux $`\nu Z.\varphi` et $`\mu Z.\varphi` du $`\mu`-calcul de Kozen {cite "kozenPropositionalMuCalculus1983"}[], délai $`\bigcirc` l'opérateur suivant ; sur un ordre linéaire, ce sont les modalités de nécessité et de possibilité dont permanence et éventualité sont les points fixes, et le fragment temporel linéaire correspondant est celui que le $`\mu`-calcul fonde. Ce qui se conçoit ici n'est donc pas leur logique, c'est leur interaction avec la gradation : promotion sous contexte $`\Box\Delta`, élimination restant sous $`\Diamond`, latence d'attente distincte du coût d'exécution.

Points d'audit de la pièce 2. Premier : l'identification permanence égale ν et éventualité égale μ vaut pour la logique sur les états ; pour des modalités sur les types et la disponibilité, c'est une correspondance de forme, pas un théorème de correspondance démontré dans le document ; la formulation « formes typées de » porte cette réserve, à confirmer ou à durcir en obligation. Deuxième : le délai comme opérateur suivant engage une sémantique à pas discrets ; si le temps du langage est continu par endroits, la phrase doit le borner aux calendriers à pas. Troisième : la mention du fragment temporel linéaire fondé par le μ-calcul est exacte, LTL s'y plonge avec alternance, mais le document ne cite pas LTL ; décider si le sigle entre ou si la périphrase suffit.

## Pièce 3. Désambiguïsations courtes, homonymies structurantes

Emplacement : `spec/Spec/C1/GerminalAxiomatics.lean`, à la suite immédiate de la pièce 1, ou en note de terminologie si le guide de lecture accueille ce genre. Trois phrases, une par homonymie qui traverse le document entier ; les autres homonymies, motifs, CSP, restriction et hiding, ambient et arène, divergence, taux et durée, relèvent du lot des contrastes et ne sont pas dans ce lot.

Texte proposé :

> Deux autres homonymies traversent le document. Le produit dépendant $`\Pi` des types et le $`\pi`-calcul des processus n'ont en commun que la lettre ; la dépendance admise ici est pragmatique, raffinements et grades dépendants sous contexte annulé, et ne fait pas du langage un calcul $`\lambda\Pi`. La linéarité des couches 1 et 2 est classique, discipline de ressource et de non-clonage au sens de la logique linéaire ; aucun calcul quantique n'est employé ni visé.

Point d'audit de la pièce 3 : la phrase sur le quantique est un bornage de périmètre ; si elle paraît défensive dans le corps, elle peut descendre en note ou sortir du lot, l'absence étant légitime sans elle. La phrase Π contre π, en revanche, désarme une confusion réelle dans un document qui emploie les deux mondes.

## Pièce 4. Citations fondatrices aux endroits existants

Quatre insertions courtes, chacune à l'endroit où la construction est présente sans le nom. Aucune suppression, aucune phrase nouvelle sauf mention d'auteur et citation.

Première insertion, effets : `spec/Spec/C2/AlgebrasCoalgebrasAndFixedPoints.lean`, phrase actuelle « Plotkin et Power en donnent la formulation qui fonde cette lecture », sans clé. Ajout proposé en fin de phrase : {cite "plotkinAlgebraicOperations2003"}[], et mention des gestionnaires : la phrase suivante ou la plus proche reçoit {cite "plotkinHandlersAlgebraicEffects2009"}[] à la première occurrence de gestionnaire d'effet. Point d'audit : la version revue de 2003 est retenue contre le papier ENTCS de 2001, priorité historique ; si la priorité compte, les deux entrées entrent et la phrase distingue.

Deuxième insertion, sessions : `spec/Spec/C3/ValueConstraints.lean`, à l'ouverture de la construction des sessions par encodage dans l'implication linéaire, démarche minimale attestée citée par Jacobs. Ajout proposé : une phrase de généalogie avant la démarche, « Les types de session naissent chez Honda {cite "hondaTypesDyadicInteraction1993"}[] ; leur lecture comme propositions linéaires intuitionnistes est celle de Caires et Pfenning {cite "cairesSessionTypesIntuitionistic2010"}[], leur correspondance générale celle de Wadler {cite "wadlerPropositionsSessions2012"}[] ; l'encodage construit ici est de cette famille, côté intuitionniste. » Point d'audit : la phrase situe K7PL dans une famille ; si la position intuitionniste doit rester implicite jusqu'au clivage par localité déjà écrit, la dernière proposition tombe.

Troisième insertion, grades : `spec/Spec/C3/GradedSystem.lean`, première phrase, « Traiter la modalité comme un grade plutôt que comme trois cases disjointes vient de Granule ». Ajout proposé en fin de paragraphe d'ouverture : « La gradation remonte à la logique linéaire de Girard {cite "girardLinearLogic1987"}[] et à ses formes graduées et bornées ; Granule en est la forme en langage, celle que ce chapitre adopte en fixant le semi-anneau. » Point d'audit : la filiation logique linéaire graduée n'est pas vérifiée ici au niveau d'une référence précise ; la phrase reste au niveau de Girard 1987, vérifié, et ne nomme aucun intermédiaire non vérifié.

Quatrième insertion, appel par poussée de valeur : premier endroit où le régime est nommé comme tel dans les grammaires du chapitre 3, ou au chapitre 1 si la pièce 1 est retenue, Levy y étant déjà cité. Si la pièce 1 est retenue, cette insertion tombe, la citation vivant au chapitre 1 ; sinon, ajout de {cite "levyCallByPushValue1999"}[] et {cite "moggiNotionsComputationMonads1991"}[] à la première nomination du régime. Point d'audit : papier TLCA 1999 contre livre ; le papier porte la priorité et le titre du paradigme, le livre l'appareil ; les deux entrées sont fournies en pièce 5, le choix de citer l'une, l'autre ou les deux est un arbitrage d'auteur, avec quatre incertitudes de champs sur le livre nommées en pièce 5.

## Pièce 5. Entrées bibliographiques prêtes pour wiki/references.json

Format repris des entrées existantes, 265 entrées, clés en camelCase auteur, titre court, année, sur le modèle de `fournetReflexiveCHAMJoincalculus1996`. Chaque champ est vérifié sur source primaire, enregistrement Crossref de l'éditeur, page Springer, page de l'auteur ou de son institution, sommaire des actes ; aucun DOI ni aucune pagination n'est deviné. Après inscription dans `wiki/references.json`, régénération de `tools/SpecBib.lean` par le générateur habituel, jamais d'édition directe du fichier généré ; les gros fichiers passent par l'outil de poussée multi-fichiers, le helper par argument de commande échouant au-delà d'environ 100 Ko.

```json
"churchUnsolvableProblem1936": {
 "date": "1936",
 "doi": "10.2307/2371045",
 "journaltitle": "American Journal of Mathematics",
 "langid": "english",
 "number": "2",
 "pages": "345--363",
 "persons": { "author": [ { "first": "Alonzo", "last": "Church", "lineage": "" } ] },
 "title": "An Unsolvable Problem of Elementary Number Theory",
 "type": "article",
 "volume": "58"
},
"milnerCalculusMobileProcessesI1992": {
 "date": "1992",
 "doi": "10.1016/0890-5401(92)90008-4",
 "journaltitle": "Information and Computation",
 "langid": "english",
 "number": "1",
 "pages": "1--40",
 "persons": { "author": [
  { "first": "Robin", "last": "Milner", "lineage": "" },
  { "first": "Joachim", "last": "Parrow", "lineage": "" },
  { "first": "David", "last": "Walker", "lineage": "" } ] },
 "title": "A Calculus of Mobile Processes, I",
 "type": "article",
 "volume": "100"
},
"milnerCalculusMobileProcessesII1992": {
 "date": "1992",
 "doi": "10.1016/0890-5401(92)90009-5",
 "journaltitle": "Information and Computation",
 "langid": "english",
 "number": "1",
 "pages": "41--77",
 "persons": { "author": [
  { "first": "Robin", "last": "Milner", "lineage": "" },
  { "first": "Joachim", "last": "Parrow", "lineage": "" },
  { "first": "David", "last": "Walker", "lineage": "" } ] },
 "title": "A Calculus of Mobile Processes, II",
 "type": "article",
 "volume": "100"
},
"kozenPropositionalMuCalculus1983": {
 "date": "1983",
 "doi": "10.1016/0304-3975(82)90125-6",
 "journaltitle": "Theoretical Computer Science",
 "langid": "english",
 "number": "3",
 "pages": "333--354",
 "persons": { "author": [ { "first": "Dexter", "last": "Kozen", "lineage": "" } ] },
 "title": "Results on the Propositional {{μ}}-Calculus",
 "type": "article",
 "volume": "27"
},
"hennessyAlgebraicLaws1985": {
 "date": "1985",
 "doi": "10.1145/2455.2460",
 "journaltitle": "Journal of the ACM",
 "langid": "english",
 "number": "1",
 "pages": "137--161",
 "persons": { "author": [
  { "first": "Matthew", "last": "Hennessy", "lineage": "" },
  { "first": "Robin", "last": "Milner", "lineage": "" } ] },
 "title": "Algebraic Laws for Nondeterminism and Concurrency",
 "type": "article",
 "volume": "32"
},
"janinExpressiveCompleteness1996": {
 "booktitle": "CONCUR '96: Concurrency Theory",
 "date": "1996",
 "doi": "10.1007/3-540-61604-7_60",
 "langid": "english",
 "pages": "263--277",
 "persons": { "author": [
  { "first": "David", "last": "Janin", "lineage": "" },
  { "first": "Igor", "last": "Walukiewicz", "lineage": "" } ] },
 "publisher": "Springer",
 "series": "Lecture Notes in Computer Science",
 "title": "On the Expressive Completeness of the Propositional {{μ}}-Calculus with Respect to Monadic Second Order Logic",
 "type": "inproceedings",
 "volume": "1119"
},
"milnerFunctionsProcesses1992": {
 "date": "1992",
 "doi": "10.1017/S0960129500001407",
 "journaltitle": "Mathematical Structures in Computer Science",
 "langid": "english",
 "number": "2",
 "pages": "119--141",
 "persons": { "author": [ { "first": "Robin", "last": "Milner", "lineage": "" } ] },
 "title": "Functions as Processes",
 "type": "article",
 "volume": "2"
},
"girardLinearLogic1987": {
 "date": "1987",
 "doi": "10.1016/0304-3975(87)90045-4",
 "journaltitle": "Theoretical Computer Science",
 "langid": "english",
 "number": "1",
 "pages": "1--101",
 "persons": { "author": [ { "first": "Jean-Yves", "last": "Girard", "lineage": "" } ] },
 "title": "Linear Logic",
 "type": "article",
 "volume": "50"
},
"hondaTypesDyadicInteraction1993": {
 "booktitle": "CONCUR '93",
 "date": "1993",
 "doi": "10.1007/3-540-57208-2_35",
 "langid": "english",
 "pages": "509--523",
 "persons": { "author": [ { "first": "Kohei", "last": "Honda", "lineage": "" } ] },
 "publisher": "Springer",
 "series": "Lecture Notes in Computer Science",
 "title": "Types for Dyadic Interaction",
 "type": "inproceedings",
 "volume": "715"
},
"cairesSessionTypesIntuitionistic2010": {
 "booktitle": "CONCUR 2010: Concurrency Theory",
 "date": "2010",
 "doi": "10.1007/978-3-642-15375-4_16",
 "langid": "english",
 "pages": "222--236",
 "persons": { "author": [
  { "first": "Luís", "last": "Caires", "lineage": "" },
  { "first": "Frank", "last": "Pfenning", "lineage": "" } ] },
 "publisher": "Springer",
 "series": "Lecture Notes in Computer Science",
 "title": "Session Types as Intuitionistic Linear Propositions",
 "type": "inproceedings",
 "volume": "6269"
},
"wadlerPropositionsSessions2012": {
 "booktitle": "Proceedings of the 17th ACM SIGPLAN International Conference on Functional Programming",
 "date": "2012",
 "doi": "10.1145/2364527.2364568",
 "langid": "english",
 "pages": "273--286",
 "persons": { "author": [ { "first": "Philip", "last": "Wadler", "lineage": "" } ] },
 "publisher": "ACM",
 "title": "Propositions as Sessions",
 "type": "inproceedings"
},
"damProofSystemsPiCalculus2003": {
 "booktitle": "Logic for Concurrency and Synchronisation",
 "date": "2003",
 "doi": "10.1007/0-306-48088-3_4",
 "langid": "english",
 "pages": "145--212",
 "persons": { "author": [ { "first": "Mads", "last": "Dam", "lineage": "" } ] },
 "publisher": "Kluwer",
 "title": "Proof Systems for {{π}}-Calculus Logics",
 "type": "incollection"
},
"parigotLambdaMuCalculus1992": {
 "booktitle": "Logic Programming and Automated Reasoning",
 "date": "1992",
 "doi": "10.1007/BFb0013061",
 "langid": "english",
 "pages": "190--201",
 "persons": { "author": [ { "first": "Michel", "last": "Parigot", "lineage": "" } ] },
 "publisher": "Springer",
 "series": "Lecture Notes in Computer Science",
 "title": "{{λμ}}-Calculus: An Algorithmic Interpretation of Classical Natural Deduction",
 "type": "inproceedings",
 "volume": "624"
},
"plotkinHandlersAlgebraicEffects2009": {
 "booktitle": "Programming Languages and Systems",
 "date": "2009",
 "doi": "10.1007/978-3-642-00590-9_7",
 "langid": "english",
 "pages": "80--94",
 "persons": { "author": [
  { "first": "Gordon D.", "last": "Plotkin", "lineage": "" },
  { "first": "Matija", "last": "Pretnar", "lineage": "" } ] },
 "publisher": "Springer",
 "series": "Lecture Notes in Computer Science",
 "title": "Handlers of Algebraic Effects",
 "type": "inproceedings",
 "volume": "5502"
},
"plotkinAlgebraicOperations2003": {
 "date": "2003",
 "doi": "10.1023/A:1023064908962",
 "journaltitle": "Applied Categorical Structures",
 "langid": "english",
 "number": "1",
 "pages": "69--94",
 "persons": { "author": [
  { "first": "Gordon", "last": "Plotkin", "lineage": "" },
  { "first": "John", "last": "Power", "lineage": "" } ] },
 "title": "Algebraic Operations and Generic Effects",
 "type": "article",
 "volume": "11"
},
"levyCallByPushValue1999": {
 "booktitle": "Typed Lambda Calculi and Applications",
 "date": "1999",
 "doi": "10.1007/3-540-48959-2_17",
 "langid": "english",
 "pages": "228--242",
 "persons": { "author": [ { "first": "Paul Blain", "last": "Levy", "lineage": "" } ] },
 "publisher": "Springer",
 "series": "Lecture Notes in Computer Science",
 "title": "Call-by-Push-Value: A Subsuming Paradigm",
 "type": "inproceedings",
 "volume": "1581"
},
"moggiNotionsComputationMonads1991": {
 "date": "1991",
 "doi": "10.1016/0890-5401(91)90052-4",
 "journaltitle": "Information and Computation",
 "langid": "english",
 "number": "1",
 "pages": "55--92",
 "persons": { "author": [ { "first": "Eugenio", "last": "Moggi", "lineage": "" } ] },
 "title": "Notions of Computation and Monads",
 "type": "article",
 "volume": "93"
},
"gorlaUnifiedApproachEncodability2010": {
 "date": "2010",
 "doi": "10.1016/j.ic.2010.05.002",
 "journaltitle": "Information and Computation",
 "langid": "english",
 "number": "9",
 "pages": "1031--1053",
 "persons": { "author": [ { "first": "Daniele", "last": "Gorla", "lineage": "" } ] },
 "title": "Towards a Unified Approach to Encodability and Separation Results for Process Calculi",
 "type": "article",
 "volume": "208"
},
"walukiewiczCompletenessKozen2000": {
 "date": "2000",
 "doi": "10.1006/inco.1999.2836",
 "journaltitle": "Information and Computation",
 "langid": "english",
 "number": "1-2",
 "pages": "142--182",
 "persons": { "author": [ { "first": "Igor", "last": "Walukiewicz", "lineage": "" } ] },
 "title": "Completeness of Kozen's Axiomatisation of the Propositional {{μ}}-Calculus",
 "type": "article",
 "volume": "157"
}
```

Deux entrées sont fournies sans être citées dans les pièces 1 à 4, Gorla et Walukiewicz : elles préparent les lots suivants, appareil de validation et logique de propriétés ; les inscrire dès ce lot ou les garder pour leur lot est un arbitrage d'auteur, une référence non citée pouvant déclencher un contrôle d'orphelines si la CI en porte un.

Incertitudes restantes, nommées et non tranchées par ce paquet. Livre de Levy, si l'entrée livre est préférée au papier : année 2003 selon la page de l'auteur et la parution du 30 novembre 2003, 2004 selon la citation du prix Alonzo Church 2025, même ISBN 1-4020-1730-8 ; série Semantic Structures in Computation selon la page de l'auteur, Semantics selon le prix Church ; DOI du livre 10.1007/978-94-007-0954-6. Pages du papier TLCA 1999 : 228-242 retenues, 228-243 sur la page de l'auteur. Rapport SICS R96:03 d'Amadio et Dam, non retenu comme entrée : titre et ISSN divergent entre le PDF et le catalogage, la publication FTRTFT'96 et le chapitre de Dam 2003 portant l'ancrage sans lui. Pages de Girard 1-101 selon l'enregistrement Elsevier, contre 1-102 en bibliographies secondaires. DOI de Wadler ICFP 10.1145/2364527.2364568 selon Crossref, la variante 2398856 étant la parution SIGPLAN Notices. Année du papier Plotkin et Power ENTCS : 2001, non 2002, tranchée par Crossref, entrée non retenue au profit de la version revue de 2003.

## Arbitrages demandés et vérifications après application

Arbitrages d'auteur, dans l'ordre des pièces. Un : densité des citations au chapitre 1, treize en trois paragraphes, ou citation réduite aux quatre fondateurs et report aux pièces 4. Deux : phrase sur la logique de propriétés du chapitre 6 en fait ou en obligation nommée, selon l'état de décision du fragment. Trois : mention automates d'arbres et jeux de parité en raccord énoncé ou en renvoi court. Quatre : identification permanence et éventualité comme formes typées de ν et μ, correspondance de forme assumée ou obligation de correspondance. Cinq : délai comme opérateur suivant, borné ou non aux calendriers à pas. Six : phrase quantique en corps, en note, ou hors lot. Sept : Plotkin et Power 2003 seul, ou 2001 et 2003 distingués. Huit : Levy papier, livre, ou les deux, et année du livre si le livre entre. Neuf : entrées Gorla et Walukiewicz dès ce lot ou à leur lot. Dix : emplacement de la pièce 3, suite de la pièce 1 ou terminologie du guide de lecture.

Vérifications après application, avant poussée : régénération de `tools/SpecBib.lean` depuis `wiki/references.json` et contrôle que les dix-neuf clés se résolvent ; compilation Verso et contrôle des renvois de section cités ; relecture des paragraphes insérés contre les règles de rédaction, aucun gras, aucun tiret quadratin, paragraphes-blocs ; en-tête de commit à 100 caractères au plus ; publication fichier par fichier via le connecteur, contenu brut, vérification par diff git après chaque poussée, gros fichier bibliographique par l'outil multi-fichiers. Aucune régénération du wiki GitHub n'est requise ni proposée par ce lot.
