<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# K7PL — Audit documentaire probant des lots L1–L7

Instantané audité : `AntheaLiles/k7pl@11c09b07416bf2d6103047a0f9d6b5f4660ea48d`  
PR : [#352](https://github.com/AntheaLiles/k7pl/pull/352)  
Portée : sources Verso/Lean de `spec/`, registre bibliographique `wiki/references.json`, décisions bibliographiques et générateur de `tools/SpecBib.lean`.

## 1. Objet, méthode et limites

Ce document transforme le plan L1–L7 en tâches justifiées par l'état réel de la spécification. Il ne constitue pas une revue générale de tous les travaux publiés sur les calculs considérés. Il confronte les affirmations effectivement écrites dans `spec/` aux publications primaires identifiables, puis sépare :

- **déjà présent** : l'ancrage documentaire existe ; ne pas le réécrire ;
- **partiel** : la notion ou l'énoncé existe, mais sa portée, ses hypothèses ou sa preuve restent ouvertes ;
- **absent** : aucun artefact normatif correspondant n'a été identifié dans les fichiers contrôlés ;
- **tension de périmètre** : deux passages semblent tirer dans des directions différentes ; une décision éditoriale est nécessaire ;
- **à vérifier sur texte intégral** : les métadonnées et/ou le résumé de la publication ont été contrôlés, mais le théorème précis devra être lu sur le texte primaire pendant le lot concerné.

Les liens vers `spec/` pointent sur le commit audité et donnent les plages de lignes utiles. Les références externes renvoient au DOI, à l'éditeur ou au dépôt institutionnel. Une publication établit un résultat pour le système et les hypothèses qu'elle étudie ; elle ne démontre jamais, à elle seule, le résultat correspondant pour K7PL.

**Ce travail est documentaire.** Il ne change aucune règle de typage, définition opérationnelle, déclaration de théorème, statut épistémique ou implémentation de la spécification. Les démonstrations, contre-exemples, mesures et changements normatifs restent soumis à une autorisation d'exécution distincte.

## 2. Résultats transversaux qui modifient le plan initial

### 2.1 Le premier ancrage λ/π/μ est déjà dans la spécification

Le paragraphe d'ancrage existe dans [C1/GerminalAxiomatics.lean, lignes 726–755](https://github.com/AntheaLiles/k7pl/blob/11c09b07416bf2d6103047a0f9d6b5f4660ea48d/spec/Spec/C1/GerminalAxiomatics.lean#L726-L755). Il distingue explicitement :

- λ comme substrat fonctionnel, avec Church 1932 et 1936 ;
- π comme calcul de processus emprunté, avec Milner, Parrow et Walker ;
- μ comme langage de propriétés à points fixes, avec Kozen.

Le même passage borne le résultat Hennessy–Milner par l'image-finitude, présente Janin–Walukiewicz comme résultat d'expressivité et non comme garantie déjà acquise par K7PL, puis distingue μ algébrique, μ modal et μ du λμ-calcul. Il désambiguïse aussi Π dépendant / π processus et linéarité classique / sémantique quantique.

**Conséquence :** ne pas planifier une nouvelle insertion de ce paragraphe. L'action restante est un contrôle de cohérence entre cet ancrage et les chapitres qui en dépendent. L7 doit porter sur les ambiguïtés résiduelles, pas répéter ces distinctions.

### 2.2 Le raccord temporel du chapitre 3 est lui aussi déjà présent

[ C3/TypingRules.lean, lignes 497–505 ](https://github.com/AntheaLiles/k7pl/blob/11c09b07416bf2d6103047a0f9d6b5f4660ea48d/spec/Spec/C3/TypingRules.lean#L497-L505) contient déjà :

- permanence par ν et éventualité par μ sur un système de transitions linéaire et discret ;
- le rapprochement prudent avec les modalités de type Box et Diamond ;
- l'avertissement explicite que cette correspondance est une forme, pas un théorème ;
- le délai next borné aux calendriers discrets des couches 1 et 2 ;
- l'exclusion d'une sémantique de temps continu à cet endroit.

Le texte laisse également ouverte l'observation de la latence de surveillance de When : son porteur et son type ne sont pas fixés ([mêmes sources, lignes 506–575](https://github.com/AntheaLiles/k7pl/blob/11c09b07416bf2d6103047a0f9d6b5f4660ea48d/spec/Spec/C3/TypingRules.lean#L506-L575)).

**Conséquence :** la tâche L1 n'est pas « ajouter les modalités temporelles ». Elle consiste à définir le modèle de transition auquel elles se rapportent, à choisir le fragment logique effectivement requis, et à prouver — ou à ne pas revendiquer — les correspondances entre logique de propriétés et modalités de types. Il ne faut pas introduire du temps continu par simple extension de vocabulaire.

### 2.3 La sémantique opérationnelle n'est pas encore le LTS requis par L1

[C4/OperationalSemantics.lean, lignes 30–39](https://github.com/AntheaLiles/k7pl/blob/11c09b07416bf2d6103047a0f9d6b5f4660ea48d/spec/Spec/C4/OperationalSemantics.lean#L30-L39) donne une configuration de la forme `⟨c | μ | τ⟩` : calcul, état d'arène et trace d'effets. Le texte reconnaît que l'observation séparée n'est pas fixée. Les règles donnent une relation de réduction et étendent la trace, mais ne fournissent pas encore un alphabet explicite d'actions ni une séparation normative entre actions internes, observables et événements d'environnement.

Les obligations relatives à l'objet trace, à son ordre, à sa composition avec un effet résiduel et au relèvement en concurrence restent ouvertes ([C4/OperationalSemantics.lean, lignes 453–460](https://github.com/AntheaLiles/k7pl/blob/11c09b07416bf2d6103047a0f9d6b5f4660ea48d/spec/Spec/C4/OperationalSemantics.lean#L453-L460)).

**Conséquence :** L1.1 doit produire un véritable contrat de LTS — états, étiquettes, transitions, terminalité, divergence et observations — et non rebaptiser la relation de réduction actuelle. La trace d'effets τ et l'action silencieuse τ des calculs de processus devront être désambiguïsées.

### 2.4 L'emprunt au join-calcul ne prouve pas la traduction K7PL

[C4/UnderlyingProcessCalculus.lean, lignes 27–50](https://github.com/AntheaLiles/k7pl/blob/11c09b07416bf2d6103047a0f9d6b5f4660ea48d/spec/Spec/C4/UnderlyingProcessCalculus.lean#L27-L50) décrit le métalangage et s'appuie sur la littérature CHAM/Join-calculus. Il attribue au calcul source de la littérature une équivalence avec π et une théorie observationnelle fondée sur la bisimulation faible.

Mais la traduction propre à K7PL est une autre obligation. Le théorème de simulation de C4 est explicitement `under-review` / `proofsketch` et demande un contrat d'adéquation sur les configurations complètes ([C4/UnderlyingProcessCalculus.lean, autour du théorème thm:simulation](https://github.com/AntheaLiles/k7pl/blob/11c09b07416bf2d6103047a0f9d6b5f4660ea48d/spec/Spec/C4/UnderlyingProcessCalculus.lean#L280-L430)). C6 reconnaît que la préservation du typage et la simulation restent à établir ([C6/VerificationAndTestStrategies.lean, lignes 55–78](https://github.com/AntheaLiles/k7pl/blob/11c09b07416bf2d6103047a0f9d6b5f4660ea48d/spec/Spec/C6/VerificationAndTestStrategies.lean#L55-L78)). C2 conditionne également le système de raffinement à la préservation du typage par la traduction ([C2/RefinementSystem.lean, lignes 45–75](https://github.com/AntheaLiles/k7pl/blob/11c09b07416bf2d6103047a0f9d6b5f4660ea48d/spec/Spec/C2/RefinementSystem.lean#L45-L75)).

**Conséquence :** L2 doit évaluer l'encodage K7PL lui-même. Une propriété prouvée pour CHAM/Join-calculus ne se transfère pas par analogie au métalangage K7PL.

### 2.5 Les sessions sont référencées ; leur transfert de garanties ne l'est pas

[C3/ValueConstraints.lean, lignes 160–174](https://github.com/AntheaLiles/k7pl/blob/11c09b07416bf2d6103047a0f9d6b5f4660ea48d/spec/Spec/C3/ValueConstraints.lean#L160-L174) cite déjà Honda (1993), Caires–Pfenning (2010) et Wadler (2012), et situe l'encodage K7PL du côté intuitionniste. La préservation des types par l'encodage K7PL est explicitement ouverte.

Le théorème d'absence de blocage de [C3/ValueConstraints.lean, lignes 275–314](https://github.com/AntheaLiles/k7pl/blob/11c09b07416bf2d6103047a0f9d6b5f4660ea48d/spec/Spec/C3/ValueConstraints.lean#L275-L314) dépend de la simulation (Sim) entre graphe statique de dépendances et graphe dynamique d'attente. La note finale confirme que cette simulation n'est pas démontrée et demande des cas pour Guard, émission, consommation, types résiduels et Timeout.

**Conséquence :** L3 ne doit pas recommencer la généalogie des sessions. Il doit fermer — ou réfuter — les obligations de préservation, de simulation et de progrès, en séparant absence de blocage, progression, terminaison et terminaison sous équité.

### 2.6 Datalog : un périmètre à clarifier, pas une preuve de performance

[C7/CaseStudyIIIDeductiveEngineOnColumnarArenas.lean, lignes 22–65](https://github.com/AntheaLiles/k7pl/blob/11c09b07416bf2d6103047a0f9d6b5f4660ea48d/spec/Spec/C7/CaseStudyIIIDeductiveEngineOnColumnarArenas.lean#L22-L65) décrit une étude de cas de clôture transitive, point fixe monotone et évaluation semi-naïve. Le texte précise lui-même qu'aucune mesure n'a été effectuée : nombre de tours sur graphe réel, localité des accès et coût de coercion restent à mesurer. La négation stratifiée est présentée comme une extension dont le corollaire de terminaison est proposé, non démontré.

[C4/SystemScale.lean, lignes 282–325](https://github.com/AntheaLiles/k7pl/blob/11c09b07416bf2d6103047a0f9d6b5f4660ea48d/spec/Spec/C4/SystemScale.lean#L282-L325) décrit déjà la compilation d'un moteur déductif et ses conditions de terminaison ; il cite Sahebolamri et Zhao dans les chapitres connexes. Pourtant, [C4/SystemScale.lean, lignes 700–719](https://github.com/AntheaLiles/k7pl/blob/11c09b07416bf2d6103047a0f9d6b5f4660ea48d/spec/Spec/C4/SystemScale.lean#L700-L719) classe l'extension Datalog hors périmètre.

**Conséquence :** avant L6.2, préciser si « hors périmètre » désigne l'extension du langage, tandis que C7 n'est qu'une étude de cas descriptive, ou si C7 constitue bien une démonstration normative de l'extension. La distinction doit être écrite. Ne pas présenter les performances comme établies.

## 3. Spécification réelle des lots

### L1 — Sémantique des transitions et logique de propriétés μ

**État sur pièce**

- Ancrage λ/π/μ et homonymies : déjà présent dans C1, lignes 726–755.
- Correspondance temporelle μ/ν et Box/Diamond : déjà présente mais explicitement non démontrée dans C3, lignes 497–505.
- Configuration opérationnelle : présente dans C4, lignes 30–39.
- Trace, observation et ordre concurrent : partiels ; obligations ouvertes dans C4, notamment lignes 453–460.
- Logique μ normative : le chapitre 1 cite le calcul et ses résultats, mais le fragment de propriétés effectivement adopté par K7PL n'est pas défini dans C6. C6 décrit plutôt les stratégies de test et les dettes de fidélité de l'interpréteur.

**À réaliser réellement**

1. Définir un LTS à partir des configurations C4 : espace d'états, relation de transition, alphabet d'actions, actions internes/observables, actions d'environnement, terminalité et divergence. Spécifier le rôle distinct de la trace d'effets.
2. Définir les observations retenues : barbes si nécessaires, traces, contextes, équivalence observationnelle et congruence. Déclarer explicitement quelles relations sont fortes/faibles et quelles clôtures contextuelles sont utilisées.
3. Définir un fragment de logique de propriétés motivé par les obligations réellement présentes : syntaxe, interprétation, positivité des variables liées, points fixes μ/ν, modalités et domaine d'interprétation. Ne pas postuler d'emblée le μ-calcul complet si un fragment suffit ; ne pas le réduire à Hennessy–Milner si les propriétés demandent des points fixes.
4. Décider si alternance, quantification sur noms, opérateurs de données ou spatialité sont nécessaires à une propriété K7PL identifiée. Chaque extension doit avoir un exemple discriminant et une source.
5. Formaliser sûreté, vivacité, famine, progrès et équité. Définir l'équité faible/forte sur les transitions activables et les exécutions, puis poser séparément les hypothèses sur ordonnanceur, mémoire, transport et environnement.
6. Conserver la portée temporelle actuelle : next est discret dans C3. Toute sémantique à temps dense/continu est une extension distincte, non une correction de ce passage.
7. Établir les bornes de décidabilité pour le fragment et la classe de systèmes retenus. Les résultats sur alternance, automates d'arbres et jeux de parité ne valent qu'avec leurs hypothèses.
8. Construire des modèles témoins, propriétés représentatives, contre-exemples et résultats de model-checking reproductibles. Chaque résultat borné doit indiquer modèle, constantes, bornes, profondeur et espace exploré.

**Publications à mobiliser**

- Kozen, *Results on the Propositional μ-Calculus* (1983), DOI [10.1016/0304-3975(82)90125-6](https://doi.org/10.1016/0304-3975(82)90125-6).
- Hennessy et Milner, *Algebraic Laws for Nondeterminism and Concurrency* (1985), DOI [10.1145/2455.2460](https://doi.org/10.1145/2455.2460) ; conserver l'hypothèse d'image-finitude associée au résultat Hennessy–Milner.
- Janin et Walukiewicz, *On the Expressive Completeness of the Propositional μ-Calculus with Respect to Monadic Second Order Logic* (CONCUR 1996), DOI [10.1007/3-540-61604-7_60](https://doi.org/10.1007/3-540-61604-7_60).
- Dam, *Proof Systems for π-Calculus Logics* (2003), DOI [10.1007/0-306-48088-3_4](https://doi.org/10.1007/0-306-48088-3_4), uniquement si le fragment logique π est effectivement retenu.

**Sortie attendue :** LTS défini, fragment logique justifié, propriétés et hypothèses formalisées, limites de décidabilité et corpus de modèles/contre-exemples. Aucun théorème de correspondance temporelle de types ne sera déclaré sans preuve.

### L2 — Équivalences et traduction λ vers π

**État sur pièce**

- C1 donne le rôle de λ et π ; C4 définit la syntaxe du métalangage et la relie à CHAM/Join-calculus.
- C4 contient des théorèmes de traduction et de simulation encore en revue ; leurs esquisses signalent des cas non traités, notamment configurations complètes, effets, observation et relation d'adéquation.
- C6 reconnaît explicitement que la préservation du typage et la simulation sont ouvertes.
- Les critères de Gorla sont dans le plan, mais aucune entrée Gorla n'existe dans `wiki/references.json` à cet instantané.

**À réaliser réellement**

1. Fixer le calcul source λ pour chaque fragment réellement utilisé : pur, linéaire/affine, polymorphique, contrôle et stratégie d'évaluation. Écrire grammaire, règles, substitution sans capture et réduction.
2. Fixer le π cible : synchronie/asynchronie, restriction, noms, communication, réplication, structurel, labels et observation. Justifier chaque constructeur de la traduction.
3. Définir la relation d'adéquation sur configurations complètes (terme, état d'arène, trace), et les observations source/cible. Distinguer préservation de typage, simulation avant, simulation arrière, bisimulation, équivalence observationnelle et pleine abstraction.
4. Évaluer les cinq critères de Gorla séparément : compositionnalité, invariance par noms, correspondance opérationnelle, réflexion de divergence et sensibilité au succès. Pour chaque critère, fournir définition, preuve ou contre-exemple et périmètre exact.
5. Produire l'encodage par constructeur et un tableau des propriétés conservées/perdues. Ne pas appeler « équivalence » une simulation avant.
6. Traiter Böhm trees, Lévy–Longo trees et normal-form bisimulation de Lassen uniquement au regard d'une notion d'observation et d'une stratégie d'évaluation explicitement choisies. Les sources primaires correspondantes manquent encore au registre bibliographique ; elles doivent être identifiées avant citation.
7. Comparer les fragments π typés, linéaires et asynchrones seulement lorsque le partage de canal, la délégation ou la concurrence de K7PL les requiert.

**Publications à mobiliser**

- Gorla, *Towards a Unified Approach to Encodability and Separation Results for Process Calculi* (2010), DOI [10.1016/j.ic.2010.05.002](https://doi.org/10.1016/j.ic.2010.05.002). **Notice absente du registre**.
- Milner, Parrow et Walker, *A Calculus of Mobile Processes I/II* (1992), DOI [10.1016/0890-5401(92)90008-4](https://doi.org/10.1016/0890-5401(92)90008-4) et [10.1016/0890-5401(92)90009-5](https://doi.org/10.1016/0890-5401(92)90009-5).
- Fournet et Gonthier, *The Reflexive CHAM and the Join-Calculus* (POPL 1996), DOI [10.1145/237721.237805](https://doi.org/10.1145/237721.237805). Vérifier sur le texte intégral le théorème exact invoqué et son périmètre.
- Caires et al., *The Linear Session Abstract Machine* (2026), DOI [10.1145/3819583](https://doi.org/10.1145/3819583), comme comparaison, non comme preuve K7PL.

**Sortie attendue :** traduction définie et évaluée selon Gorla ; preuves et contre-exemples ; aucune revendication de fidélité ou de pleine abstraction sans résultat correspondant.

### L3 — Types, sessions, linéarité et calculs de processus

**État sur pièce**

- Les références Honda 1993, Caires–Pfenning 2010 et Wadler 2012 sont déjà citées en C3/ValueConstraints.
- Le texte situe l'encodage K7PL du côté intuitionniste et dit explicitement que sa préservation des types reste ouverte.
- Le théorème d'absence de blocage dépend de Sim, encore ouverte.
- C4 construit les mécanismes de jonction et les relie à CHAM/Join ; il reste à établir que les conditions d'instance psi-calcul sont satisfaites par les sortes K7PL.

**À réaliser réellement**

1. Démontrer la préservation du typage pour la traduction des sessions K7PL vers les implications linéaires.
2. Définir séparément dualité de protocole, progrès local, progrès global, absence de blocage mutuel, absence de famine et terminaison sous équité.
3. Démontrer Sim règle par règle, avec états terminaux, Guard, émission, consommation, types résiduels et Timeout ; conserver un contre-exemple cyclique hors hypothèses.
4. Décider si leftover typing et partage gradué sont repris, adaptés ou écartés. Définir le protocole minimal qui rend la différence observable.
5. Construire l'instance psi-calcul : équivariance, sortes, prédicats de compatibilité et sous-sorte ; vérifier les obligations et les propriétés héritées.
6. Démontrer couverture exhaustive et déterminisme des motifs de jonction ; mesurer le coût d'appariement sur un cas représentatif.
7. Séparer chorégraphie/orchestration et types globaux/états globaux ; prouver la projection revendiquée ou montrer un contre-exemple dynamique.

**Publications à mobiliser**

- Honda, *Types for Dyadic Interaction* (1993), DOI [10.1007/3-540-57208-2_35](https://doi.org/10.1007/3-540-57208-2_35).
- Honda, Vasconcelos et Kubo, *Language Primitives and Type Discipline for Structured Communication-Based Programming* (ESOP 1998), DOI [10.1007/BFb0053567](https://doi.org/10.1007/BFb0053567). Notice à ajouter si la filiation de cette construction est conservée.
- Caires et Pfenning, *Session Types as Intuitionistic Linear Propositions* (2010), DOI [10.1007/978-3-642-15375-4_16](https://doi.org/10.1007/978-3-642-15375-4_16).
- Wadler, *Propositions as Sessions* (2012), DOI [10.1145/2364527.2364568](https://doi.org/10.1145/2364527.2364568).

**Sortie attendue :** preuves de préservation et de simulation ; garanties de session bornées par leurs hypothèses ; instance psi-calcul explicitement vérifiée ; démonstrateur join et contre-exemples.

### L4 — Substrat fonctionnel, gradation, effets et contrôle

**État sur pièce**

- C1 porte déjà le cadrage des calculs et des rôles de λ.
- C2/SixMetatheorySchemas précise que les six schémas sont des patrons conditionnels, non des théorèmes sur K7PL ; chaque instance doit fournir ses propres jugements, règles et conditions latérales.
- C3 porte les règles de typage et de gradation ; C5 porte l'élaboration et les transformations.
- Le plan initial énumère beaucoup de calculs voisins : leur présence dans la littérature ne justifie pas leur intégration au noyau.

**À réaliser réellement**

1. Pour chaque fragment λ réellement utilisé, produire grammaire, règles, sémantique, stratégie et comparaison précise avec la couche 3.
2. Instancier les schémas de métathéorie pertinents : commutation avec substitution, préservation par traduction, induction/coinduction, terminaison/productivité, cohérence et raffinement. Une esquisse générique ne ferme aucune instance.
3. Séparer coeffects, grades, modes, effets et coûts temporels. Vérifier les lois de composition et les conditions d'admissibilité sur les opérations effectivement présentes.
4. Établir la correspondance CBPV/F ⊣ U et les conditions de thunkabilité, sans assimiler suspension et modalité d'usage.
5. Vérifier les signatures et lois des effets algébriques et handlers, y compris les effets à portée ; préciser la différence entre résultat emprunté et adaptation K7PL.
6. Démontrer les propriétés du monoïde de transformateurs et les formes normales invoquées, avec un cas où une loi échoue hors hypothèses.
7. Borner λμ, shift/reset, substitutions explicites, λ différentiel, κ-calcul, logique combinatoire et Π dépendant aux seuls fragments utiles. Pour chaque voisin : soit une démonstration discriminante, soit une exclusion argumentée.

**Publications à mobiliser**

Les sources déjà référencées pour effets et systèmes gradués doivent être réutilisées en premier lieu : Plotkin–Power (2003), Plotkin–Pretnar (2009), Granule et les travaux explicitement cités dans C1–C3. Ne pas créer de nouvelles notices sans source primaire et sans emploi défini.

**Sortie attendue :** noyau de calcul cohérent, instances des schémas de C2 identifiées, preuves/contre-exemples par mécanisme, frontières entre héritage et adaptation.

### L5 — Modèles concurrents, temporels et sémantiques voisins

**État sur pièce**

- C4/ActorScale décrit une filiation Hewitt–Bishop–Steiger, Hoare et Pony, mais le paragraphe d'ouverture ne fournit pas les références primaires correspondantes.
- C4/SystemScale distingue productivité locale, observation des messages, absence de blocage et terminaison équitable ; il cite des travaux sur mémoire faible et sessions.
- PEPA est déjà introduit avec Hillston en C4/SystemScale.
- Le temps discret est explicitement borné en C3 ; le taux probabiliste et l'extension Datalog sont classés hors périmètre dans la conclusion de C4/SystemScale.

**À réaliser réellement**

1. Distinguer le modèle d'acteurs fondateur, les formulations ultérieures d'Agha et le modèle industriel Erlang/OTP. Ne pas fusionner acteur, supervision, processus et runtime.
2. Ajouter les références primaires des filiations réellement conservées (Hewitt–Bishop–Steiger, Agha, Hoare/CSP et Pony) ; vérifier chaque proposition historique sur le texte source.
3. Définir l'équité sur les transitions et séparer équité d'ordonnancement, propagation mémoire, livraison de messages et hypothèses d'environnement.
4. Borner l'analogie Petri : marquages, transitions atomiques, ordre partiel et représentation des motifs de jonction ; produire un dépliage seulement si la comparaison éclaire une propriété K7PL.
5. Séparer délai déterministe, temps dense/continu et taux exponentiel. PEPA est un modèle de performance, non une garantie de délai.
6. Séparer probabilité interne et non-déterminisme d'ordonnancement ; garder le calcul probabiliste hors noyau tant que le périmètre ne le réintroduit pas.
7. Comparer CCS/CSP/π uniquement sur les notions utilisées : labels, τ, hiding, divergence, traces, échecs et congruence.
8. Traiter ambient/autorité/arène, fusion de noms, bigraphes et CHAM comme contrastes ciblés. Ne pas les transformer en sous-langages K7PL sans décision explicite et démonstration.

**Publications à mobiliser**

- Hewitt, Bishop et Steiger, *A Universal Modular ACTOR Formalism for Artificial Intelligence* (IJCAI 1973), [actes IJCAI](https://ijcai.org/proceedings/1973/31).
- Agha, *Actors: A Model of Concurrent Computation in Distributed Systems* (MIT Press, 1986), [MIT Press](https://mitpress.mit.edu/9780262511414/).
- Les sources CSP, Pony et OTP doivent être sélectionnées selon les affirmations conservées dans C4 ; elles ne sont pas encore reliées à ce paragraphe par une citation directe.

**Sortie attendue :** filiations sourcées, hypothèses d'équité explicites, frontières sémantiques établies et absence de transfert abusif de garanties.

### L6 — Calculs voisins et études de cas

**État sur pièce**

- C7/CaseStudyIII décrit une analyse d'accessibilité par clôture transitive et point fixe.
- C4/SystemScale donne déjà une explication du point fixe monotone et de l'évaluation semi-naïve ; il cite Sahebolamri et Kaminski.
- C2/ExponentialComonadAndFragments cite Zhao pour l'évaluation de Datalog sur semi-anneaux et précise que le semi-anneau des grades K7PL ne suffit pas.
- C7 n'a pas de mesure empirique et présente la négation stratifiée comme corollaire proposé, non démontré.
- Le cas C7 ne décrit pas de provenance par semi-anneaux ; ce volet est donc une extension à décider, pas un résultat déjà exposé.

**À réaliser réellement**

1. Résoudre la tension de périmètre C4/C7 : extension du langage hors périmètre ou étude de cas normative ? Écrire la distinction dans les deux chapitres.
2. Définir le domaine de relations, son ordre, sa hauteur, l'opérateur immédiat et les hypothèses de monotonie ; démontrer la terminaison sur le domaine effectivement utilisé.
3. Ancrer Datalog et la négation stratifiée dans les sources primaires. Démontrer le découpage en strates et la terminaison de chacune si cette extension est conservée.
4. Donner un moteur minimal reproductible : règles, données, résultats attendus, exécution naïve et semi-naïve, delta de chaque tour et arrêt à saturation.
5. Mesurer nombre de tours, accès/localité, volume de faits, coût de coercion et mémoire sur jeux de données déclarés. Aucune affirmation de praticabilité ne précède ces mesures.
6. Ne traiter provenance/semi-anneaux que si le périmètre l'exige : définir l'annotation, le semi-anneau, l'opérateur d'évaluation et un résultat de provenance vérifiable. Sinon, marquer cette extension hors périmètre.
7. Pour destinations/propriété, raffinements, diagrammes de cordes, paramétricité graduée et λ différentiel, relier chaque démonstration à un énoncé K7PL précis ; supprimer les comparaisons purement nominales.

**Publications à mobiliser**

- Apt, Blair et Walker, *Towards a Theory of Declarative Knowledge* (1988), pp. 89–148, DOI [10.1016/B978-0-934613-40-8.50006-3](https://doi.org/10.1016/B978-0-934613-40-8.50006-3), pour la sémantique des programmes stratifiés. **Notice absente du registre**.
- Bancilhon et Ramakrishnan, *An Amateur's Introduction to Recursive Query Processing Strategies* (SIGMOD 1986), DOI [10.1145/16894.16859](https://doi.org/10.1145/16894.16859), pour les stratégies d'évaluation récursive. **Notice absente du registre**.
- Sahebolamri et al. (2023), DOI [10.1145/3622840](https://doi.org/10.1145/3622840), déjà cité en C4 pour les structures de données Datalog.
- Zhao et al. (2024), DOI [10.1145/3651591](https://doi.org/10.1145/3651591), déjà cité en C2 pour l'évaluation de Datalog sur semi-anneaux ; ne pas assimiler cette source à une preuve d'une provenance K7PL.

**Sortie attendue :** décision de périmètre, démonstrateur reproductible, preuve des conditions de terminaison, mesures et limites.

### L7 — Frontières, exclusions, bibliographie et consolidation

**État sur pièce**

- Les distinctions μ, Π/π et linéarité classique/quantique sont déjà écrites dans C1.
- C4 emploie μ pour l'état d'arène et τ pour la trace ; un LTS futur emploiera potentiellement τ pour une action silencieuse. Les notations doivent être contextualisées.
- `tools/SpecExt/Cite.lean` accepte les clés multiples séparées par des virgules ; ces citations ne sont pas des erreurs de syntaxe.
- `wiki/references.json` contient 283 notices et `tools/SpecBib.lean` en contient également 283 au commit audité.
- `wiki/bibliography.md` annonce encore 254 notices.
- `bibliography-decisions.json` maintient Wadler 2012 comme non cité, alors que C3/ValueConstraints le cite effectivement.

**À réaliser réellement**

1. Ne reprendre dans le glossaire que les homonymies résiduelles, avec occurrence, définition, contexte et décision de notation.
2. Corriger les deux incohérences bibliographiques identifiées.
3. Ajouter une notice seulement lorsqu'une source primaire a été vérifiée et qu'un passage de la spécification l'utilise.
4. Ajouter Gorla, Apt–Blair–Walker, Bancilhon–Ramakrishnan et les sources d'acteurs si les tâches correspondantes sont retenues ; Honda–Vasconcelos–Kubo si la filiation de 1998 est explicitement utilisée.
5. Réexaminer les entrées non citées et les décisions datées ; ne pas supprimer une notice sans traiter sa décision.
6. Régénérer `tools/SpecBib.lean` avec le générateur ; ne jamais éditer le fichier généré manuellement.
7. Mettre à jour la matrice calcul × chapitre × statut × preuve et vérifier chaque formulation contre le statut réel de l'énoncé.

**Sortie attendue :** bibliographie cohérente, citations primaires traçables, glossaire non redondant, matrice des revendications et dossier de reproductibilité.

## 4. Registre des publications vérifiées et des notices manquantes

| Publication | Usage documentaire | État au commit audité |
|---|---|---|
| Church 1932 / 1936 | Ancrage historique et calculabilité λ | Déjà cité en C1 ; notices présentes |
| Milner–Parrow–Walker 1992 I/II | π-calcul | Déjà cité en C1 ; notices présentes |
| Kozen 1983 | μ-calcul propositionnel | Déjà cité en C1/C3 ; notice présente |
| Hennessy–Milner 1985 | Logique modale et équivalence sur systèmes image-finis | Déjà cité en C1 ; notice présente |
| Janin–Walukiewicz 1996 | Complétude expressive du μ-calcul vis-à-vis du MSO invariant par bisimulation | Déjà cité en C1 ; notice présente |
| Dam 2003 | Logiques du π-calcul | Déjà cité en C1 ; notice présente |
| Honda 1993 | Types pour interaction dyadique | Déjà cité en C3 ; notice présente |
| Caires–Pfenning 2010 | Propositions linéaires intuitionnistes comme sessions | Déjà cité en C3 ; notice présente |
| Wadler 2012 | Propositions comme sessions, logique linéaire classique | Déjà cité en C3 ; notice présente ; décision « non cité » obsolète |
| Gorla 2010 | Critères d'encodabilité | Notice absente ; à ajouter lors de L2 |
| Honda–Vasconcelos–Kubo 1998 | Primitives et discipline de types pour programmation structurée par communication | Notice absente ; à ajouter si cette filiation est utilisée |
| Hewitt–Bishop–Steiger 1973 | Modèle ACTOR fondateur | Notice absente ; à ajouter si l'affirmation C4 est conservée |
| Agha 1986 | Modèle d'acteurs distribué | Notice absente ; à ajouter si la comparaison Hewitt/Agha est conservée |
| Apt–Blair–Walker 1988 | Programmes stratifiés avec négation | Notice absente ; à ajouter lors de L6 si la négation stratifiée est conservée |
| Bancilhon–Ramakrishnan 1986 | Stratégies d'évaluation récursive | Notice absente ; à ajouter lors de L6 si semi-naïf est démontré |

Les métadonnées et résumés ont été confrontés aux pages éditeur, DOI ou dépôts institutionnels pour les références ci-dessus. Pour les critères précis, hypothèses, preuves et limites, les lots doivent encore contrôler les textes intégraux. Ce registre ne prétend pas avoir effectué une lecture exhaustive de toutes les publications du plan.

## 5. Dépendances corrigées et ordre opérationnel

L'ordre global L1 → L2 → L3 reste justifié. Les travaux documentaires permettent cependant de réduire les répétitions :

1. **L1 :** ne pas réécrire C1 ni le paragraphe temporel C3 ; définir le LTS, le fragment logique et les relations d'observation.
2. **L2 :** traiter la traduction K7PL elle-même et ajouter Gorla au corpus bibliographique ; ne pas confondre résultats CHAM/Join et résultats K7PL.
3. **L3 :** conserver les références sessions déjà présentes ; attaquer d'abord la simulation (Sim) et la préservation de types.
4. **L4 :** instancier les schémas C2 sur les mécanismes du noyau ; ne pas refaire les schémas généraux.
5. **L5 :** combler les filiations d'acteurs manquantes et formaliser l'équité ; maintenir séparés temps, taux et probabilité.
6. **L6 :** décider le périmètre Datalog avant le moteur et les mesures ; sourcer stratification et évaluation récursive.
7. **L7 :** corriger la documentation bibliographique et les homonymies résiduelles après stabilisation des choix.

## 6. Corrections documentaires appliquées par ce commit

- La page `wiki/bibliography.md` est corrigée : elle annonce désormais 283 notices, conformément à `wiki/references.json` et `tools/SpecBib.lean`.
- La décision obsolète qui classait Wadler 2012 parmi les références non citées est retirée de `wiki/bibliography-decisions.json`, car C3/ValueConstraints le cite.
- Le présent audit est ajouté et relié au plan d'exécution.
- Aucun fichier de `spec/` n'est modifié ; aucune preuve, mesure ou obligation n'est déclarée terminée.

## 7. Critère de passage à l'exécution

Un lot ne pourra commencer qu'après validation de son périmètre par l'auteur. À son ouverture, chaque tâche devra avoir :

1. un passage précis de `spec/` et une affirmation à traiter ;
2. une publication primaire et le résultat exact qu'elle soutient ;
3. une différence explicite entre résultat publié et résultat K7PL ;
4. un livrable formel ou expérimental ;
5. un critère d'acceptation et une limite de conclusion ;
6. une mise à jour des statuts uniquement après observation de la preuve ou du résultat.

La documentation préparatoire n'est pas une preuve et ne ferme aucune tâche L1–L7.
