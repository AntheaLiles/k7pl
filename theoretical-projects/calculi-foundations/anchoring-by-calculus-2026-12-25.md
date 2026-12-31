# K7PL et les fondations des calculi, calcul par calcul

Date : 25 décembre 2026. Objet : situer la spécification K7PL, lue intégralement sur ses sept chapitres, sa conclusion et son annexe A, environ 156 000 mots sur main, au regard de chaque *-calcul pertinent, homonymies comprises. La spécification est l'ancrage formel et théorique le plus puissant de K7PL ; tout tient dessus ; elle doit donc être irréprochable et inattaquable. Chaque section suit le même ordre : nature du calcul, pertinence pour K7PL et pourquoi, ce que la spécification dit ou ne dit pas, le risque d'attaque d'un relecteur hostile, ce qu'il convient de faire, et l'opportunité d'emploi quand elle existe. Les affirmations sur la spécification sont lues sur pièces, occurrences vérifiées ; les affirmations sur la littérature sont vérifiées sur sources primaires. Verdicts de pertinence : constitutif, quand le calcul fonde une partie du langage ; voisin direct, quand il borde une construction sans la fonder ; contraste utile, quand sa valeur est de marquer une frontière ; hors périmètre, quand l'absence est légitime à condition d'être dite.

## Les trois pôles

### λ-calcul

Nature. Church, 1932-1936 : abstraction, application, β-réduction. La triple coïncidence λ-définissable, récursif, Turing est démontrée, non posée. C'est le calcul du calcul fonctionnel, et la racine de presque tous les calculi fonctionnels de ce rapport.

Pertinence : constitutif. La spécification fait du λ-calcul son substrat interne : les trois couches sont trois restrictions du même calcul, couche 3 λ pur au sens strict, fragment sans grades contraints λ linéaire pur, couche 2 fragment affine du λ gradué. L'équation fondamentale du chapitre 1, K7PL égale λ-linéaire inclus dans π plus motifs de jonction, pose la traduction vers le métalangage.

État de la spec. Le λ-calcul n'est jamais présenté comme calcul de référence externe avec syntaxe, β-réduction et métathéorie ; il est supposé connu. Aucune occurrence de Church. Le calcul source précis n'est pas identifié : ni simplement typé, ni système F, ni λ linéaire de Girard comme point de comparaison du fragment pur. L'héritage métathéorique admis, confluence, normalisation, sûreté, substitution sans capture, et ce qui doit être refait sous gradation, n'est pas énoncé. Les λ-calculs modaux de Kavvos sont cités avec la réserve juste : lecture retenue, appareil non instancié.

Risque. Un relecteur demande : restriction de quel calcul, exactement, et quelles propriétés héritez-vous sans les redémontrer ? La spécification ne peut pas répondre en l'état, alors que la réponse existe dans sa propre construction, noyau en appel par poussée de valeur, 53 règles, fragment Lean compilable.

À faire. Nommer le calcul de référence et son héritage admis, en un paragraphe du chapitre 1 : fragment pur comparé à tel calcul, propriétés héritées sous quelles hypothèses, propriétés refaites sous gradation et où. Ajouter la référence fondatrice vérifiée sur source primaire.

Opportunité. Le λ-calcul est aussi le lieu des égalités d'arbres, Lévy-Longo et Böhm, et de la bisimilarité en forme normale avide de Lassen pour le par valeur : matière directe pour définir l'équivalence observationnelle de la couche 3, aujourd'hui obligation ouverte.

### π-calcul

Nature. Milner, Parrow et Walker, rapports 1989, Information and Computation 1992 : noms, communication, restriction, composition parallèle, mobilité des canaux. Le calcul de la concurrence par passage de noms.

Pertinence : constitutif. Cible de traduction et lecture des synchronisations : le métalangage du chapitre 4 est un π-calcul enrichi de motifs de jonction, les types du métalangage sont les propositions de la logique linéaire intuitionniste, sessions binaires, coupure seule composition.

État de la spec. Emprunt réel, dit et borné, c'est l'ancrage le plus honnête du document : présentation alternative du même pouvoir expressif via machine chimique réflexive et join-calculus, équivalence au π à congruence barbelée faible près héritée, parenté psi-calculi en instance plausible à conditions énumérables, bornes écrites, ni pleine abstraction propre ni équivalence dans les deux sens, les deux occurrences de « pleine abstraction » étant en négatif, simulation avant conditionnelle et partielle, fidélité conditionnelle hors grades et raffinements, asymétrie source et cible dite le vrai retard du document. Milner n'apparaît que sept fois, toujours en Damas-Milner et Hindley-Milner pour l'inférence, jamais pour le π-calcul. Aucun critère d'encodage énoncé, aucune définition reproduite de barbe, observation, contexte, congruence, bisimulation faible. LTS absent comme objet alors que la sémantique propre est une relation de réduction à petits pas sans étiquette sur la flèche.

Risque. La traduction est revendiquée exhaustive, constructeur par constructeur, sans les critères qui font qu'un encodage compte comme encodage dans la littérature. Un relecteur formé aux critères de Gorla, compositionnalité, invariance par les noms, correspondance opérationnelle, réflexion de la divergence, sensibilité au succès, conclut à une analogie, pas à un encodage, et la dette honnêtement nommée ne le désarme pas, faute de vocabulaire commun.

À faire. Énoncer les critères de Gorla et le statut de la traduction sur chacun ; définir les équivalences des deux côtés ; écrire le raccord entre les cinq égalités observationnelles employées, rejeu, identité de Nerode graduée, équivalence comportementale polymorphe, relation logique de session, bisimilarité nommée une fois en plus grand point fixe sans définition ; citer Milner, Parrow et Walker, et le précédent de Milner 1992, correspondance et solidité prouvées, complétude réfutée, comme forme attendue du résultat.

Opportunité. Le π typé linéaire et ses variantes asynchrones donnent des résultats de décidabilité et d'indécidabilité directement transposables en bornes pour le partage de canal, déjà cités en partie ; le π-μ de Dam donne la forme d'une logique de propriétés avec noms, voir μ-calcul.

### μ-calcul modal

Nature. Kozen, Theoretical Computer Science, 1983, antécédents Scott, de Bakker et Park : logique modale augmentée de plus petits et plus grands points fixes de formules, μZ.φ et νZ.φ, sémantique par Knaster-Tarski, axiomatisation complétée par Walukiewicz en 1995. Fondement de CTL sans alternance, de LTL et CTL* avec alternance, hiérarchie d'alternance stricte, plafond de Janin et Walukiewicz, model checking équivalent aux jeux de parité, satisfiabilité EXPTIME-complète. La logique de Hennessy-Milner en est le fragment sans points fixes, caractérisant la bisimilarité sous image-finitude.

Pertinence : constitutif par fonction, absent par théorie. C'est le pôle des propriétés : sûreté, vivacité, équité, inévitabilité sur les processus. K7PL a les processus, a les modalités, a les points fixes ; il n'a pas la logique qui les joint.

État de la spec. Aucune occurrence de μ-calcul, Kozen, Hennessy-Milner. Les points fixes présents sont de foncteurs, μF algèbre initiale en couche 3, νF coalgèbre terminale en couche 2, axe de sédimentation lu comme axe de polarité, couche 1 ni μ ni ν, limite énoncée, et d'ordres, Knaster-Tarski, Bekič coalgébrique, stratification, point fixe déductif borné aux porteurs finis. Les modalités temporelles délai, permanence, éventualité sont posées comme modalités graduées sur l'ordre des instants, texte explicite : elles n'ont pas de forme héritée, elles se conçoivent, logique dite de nécessité et de possibilité sur ordre linéaire. Permanence et éventualité sont la forme même de νZ.φ et μZ.φ ; suivant, toujours, éventuellement sont les opérateurs de LTL. Le raccord n'est fait nulle part. Aucune logique de propriétés n'énonce sûreté, vivacité, équité ou famine en formule ; l'équité d'ordonnancement n'est pas définie sur les transitions, équité mémoire, productivité locale, absence de blocage, progrès global et terminaison équitable étant distingués en prose seulement. La triade λ, μ, π n'est jamais présentée : dyade λ inclus dans π plus jonctions d'un côté, axe de polarité μ/ν de l'autre, modalités temporelles en troisième lieu.

Risque. C'est l'attaque la plus forte contre la spécification : le langage promet résilience et vérification, ses modèles de transition portent sûreté, vivacité et équité, et aucune logique n'énonce ces propriétés dans une forme commune, comparable et bornée. Un relecteur conclut que les propriétés vivent en prose, donc ne sont ni vérifiables ni réfutables. S'y ajoute le risque d'homonymie : trois μ coexistent sans désambiguïsation écrite, modal absent, algèbre initiale présent, contrôle de Parigot absent, plus μ de récursion de protocole côté sessions.

À faire. Premier levier de tout le rapport. Paragraphe d'ancrage au chapitre 1 nommant la triade, distinguant les trois μ, raccordant permanence et éventualité à ν et μ modaux, délai à l'opérateur suivant, disant ce que chaque calcul fonde et ne fonde pas. Puis logique de propriétés énoncée comme fragment nommé au chapitre 4 ou 6 : alternance maximale, quantification sur les noms tranchée, à la Dam ou sans, spatialité tranchée, équité faible et forte définies sur les transitions, sûreté, vivacité et famine traduites en formules, bornes de décidabilité assumées, model checking indécidable en général pour π à états infinis, résultats positifs sous contrôle fini. Raccorder aussi les automates, troisième théorie fondatrice annoncée et quasi absente des chapitres 1 et 2, à l'équivalence classique automates d'arbres, points fixes et jeux de parité.

Opportunité. Le μ-calcul donne gratuitement le plafond expressif, la hiérarchie d'alternance comme mesure de difficulté des propriétés, et la correspondance avec les jeux de parité comme sémantique de la vérification. C'est aussi le raccord qui rend la correspondance entre spécification, modèles de transition et leur vérification formelle au lieu d'analogique : sûreté, vivacité et équité des profils sont des formules μ ou leurs fragments LTL.

## Calculi fonctionnels et de contrôle

### λ simplement typé et système F

Nature. λ simplement typé de Church, 1940 ; système F de Girard, 1972, et Reynolds, 1974 : polymorphisme du second ordre, paramétricité de Reynolds, 1983, aucun modèle ensembliste, reconstruction de types indécidable.

Pertinence : voisin direct. La couche 3 cartésienne pure terminante vit dans ce voisinage, et la paramétricité est la voie retenue par la spécification pour la non-interférence graduée, contre relations logiques mécanisées et normalisation, par économie et position de principe.

État de la spec. Paramétricité invoquée et ancrée sur la littérature récente, non-interférence séquentielle déclarée non survivante à la concurrence, réserve juste. Le système F comme tel, et le λ simplement typé comme calcul de référence du fragment pur, ne sont pas nommés ; Church absent.

Risque. Faible mais réel : le lecteur ne sait pas à quel calcul classique comparer la couche 3, ni ce que la gradation y change exactement.

À faire. Nommer la comparaison dans le paragraphe d'ancrage λ : fragment pur contre simplement typé et F, ce que les grades ajoutent, ce que la terminaison coûte.

Opportunité. La paramétricité graduée est un résultat propre potentiel ; la situer contre Reynolds et ses extensions graduées la rend revendicable.

### Logique linéaire et λ linéaire

Nature. Girard, 1987 : ressources consommées exactement une fois, exponentielle pour la réplication contrôlée, catégories linéaires de Seely et Bierman, adjonction linéaire-non-linéaire de Benton. Le pont démontré entre λ et π, Abramsky, Bellin et Scott, puis propositions as sessions.

Pertinence : constitutif. Couche 1 linéaire stricte, tenseur comme disjonction, implication linéaire comme session, exponentielle graduée, SMCC comme catégorie ambiante, jugement germinal à zone unique lu sur les grades.

État de la spec. L'ancrage modèle du document, chapitre 2 : lignée avec correction historique, Girard, Seely, Bierman, adjonction LNL, abstentions argumentées, exponentielle non libre donc pas catégorie de Lafont ni codéréliction héritée, pas de biproduits finis donc pas d'héritage différentiel par inadvertance, dettes nommées, P1 scindé en postulat et obligation. Girard nommé cinq fois, mais absent des chapitres 3 et 5 où la logique linéaire est le cadre des sessions et des grades.

Risque. Le risque n'est pas ici, il est dans le contraste : un relecteur voit que le document sait ancrer complètement quand il s'y tient, et demande pourquoi les autres pôles n'ont pas reçu le même traitement. La réponse doit être un plan, pas un silence.

À faire. Généraliser la forme du chapitre 2 aux autres pôles, lignée, correction, abstentions, frontières ; nommer Girard aux chapitres 3 et 5.

Opportunité. La logique linéaire graduée et bornée est l'ancêtre direct des grades et des sessions graduées ; la remonter rend la filiation complète, voir sessions graduées.

### λ gradué, coeffects et modes

Nature. Petricek, Orchard et Mycroft, 2013, coeffects ; Brunel et al., 2014 ; Gaboardi et al., 2016, loi distributive ; Granule, Orchard, Liepelt et Eades, ICFP 2019 : les couches cartésienne, affine et linéaire comme points d'un espace de grades, modalités graduées sur semi-anneau.

Pertinence : constitutif. Le système gradué est le mécanisme de passage entre couches, grade quadruplet usage, monotonie, confidentialité, budget, modes, zone.

État de la spec. Ancrage le plus explicite des chapitres 3 et 5 : Granule revendiqué dès la première phrase, théories graduées dépendantes, deux lignées situées, modes de Hanukaev et Eades adoptés comme définition, cadre fibrational de Licata, modes OCaml différenciés, subexponentielles de Kanovich comme précédent de l'échange en donnée de mode avec résultats négatifs, propre dit propre, zone sans précédent construit, risque assumé. Manque le chaînon historique : gradation rattachée à Granule, 2019, sans remonter à la logique linéaire graduée ni aux coeffects d'origine exposés comme théorie.

Risque. Faible. Un relecteur peut seulement noter la généalogie tronquée et la condition de factorisation de la composition contextuelle généralisée, énoncée comme réserve.

À faire. Deux phrases de généalogie, coeffects d'origine et logique linéaire graduée ; tenir la réserve de factorisation comme obligation nommée, ce qui est déjà la forme du texte.

Opportunité. La composition contextuelle quand l'effet coûte du temps et la zone comme mode sont des résultats propres potentiels face à Granule ; les énoncer comme tels, avec le cas où les opérateurs reçus se confondent, les rend comparables et citables.

### Appel par poussée de valeur, CBPV

Nature. Levy, 1999-2006 : valeurs et calculs séparés, adjonction F ⊣ U décomposant la monade de Moggi, thunkabilité comme propriété qui distingue ce qui peut être suspendu, antécédent LNL de Benton.

Pertinence : constitutif. Régime d'évaluation du noyau, présenté comme le seul cadre connu où effets observables, élimination dépendante et lemme de substitution coexistent sans inconsistance, sortie par thunkabilité, triangle de feu de Pedrot.

État de la spec. Nommé comme régime dans les grammaires et les règles, une annotation sur la flèche justifiée face à l'extension paresseuse de McDermott. Levy jamais nommé, aucune occurrence.

Risque. Le cadre est central et son fondateur absent : un relecteur y voit soit une méconnaissance, soit une appropriation, les deux à tort, et les deux évitables par une citation.

À faire. Nommer Levy, situer la thunkabilité contre les grades, ce que la gradation fait à la propriété qui fonde le cadre.

Opportunité. La thunkabilité graduée, quelles suspensions sont licites à quel grade, est une question propre que la littérature CBPV ne pose pas sous cette forme.

### Effets algébriques et handlers comme calcul

Nature. Plotkin et Pretnar, ESOP 2009 : opérations et handlers, handler comme modèle d'une théorie algébrique, handling comme homomorphisme universel. Calculi dédiés : Eff de Bauer et Pretnar, 2014, λ_eff typé de Hillerström et Lindley, 2016, Koka de Leijen et évidence généralisée, effets à portée de Wu, Schrijvers et Hinze, 2014, Piróg et al., LICS 2018, algèbres hefties de Bach Poulsen.

Pertinence : constitutif. Composante E du jugement germinal, quantale d'effets, effets à portée, monoïde de transformateurs, perform et handle en surface, gestionnaire d'acteur distingué du gestionnaire d'effet.

État de la spec. Littérature de seconde génération ancrée, effets à portée, algèbres hefties, loi distributive de Gaboardi, plongement d'Orchard, perte de modularité de l'encodage par élaboration reconnue. Fondation absente : Plotkin nommé une fois, en prose sans clé, avec Power, à l'endroit où handler égale catamorphisme ; Pretnar absent ; Eff et Koka non situés comme calculi de référence.

Risque. Même risque que Levy, aggravé : la lecture handler égale catamorphisme est centrale au chapitre 2 et sa référence primaire n'y est pas.

À faire. Références primaires Plotkin et Pretnar, Plotkin et Power ; situer le monoïde de transformateurs contre λ_sc et les algèbres hefties, condition de factorisation par l'annotation comme obligation, déjà énoncée en réserve.

Opportunité. Le monoïde de transformateurs à formes normales décidables et ses deux projections opposées sur le temps sont une construction propre ; la comparer aux calculi d'effets à portée la rend évaluable.

### λμ et calculs de contrôle

Nature. λμ de Parigot, LPAR 1992 : contrôle classique, μα capture la continuation ; présentation de de Groote distincte, avec perte de normalisation ; λ̄μμ̃ de Curien et Herbelin, 2000, dualité terme et contexte ; shift et reset de Danvy et Filinski, 1989-1990, contrôle délimité. Griffin, Ong et Stewart pour le lien logique classique et contrôle, Honda, Yoshida et Berger pour l'encodage du λμv dans π typé linéaire, van Bakel et Vigliotti, 2014, pour la pleine abstraction du λμ dans π avec pairing.

Pertinence : contraste utile, et homonymie structurante. K7PL exclut les continuations multiples, justifié par logique de séparation et propriété ; le contrôle y est absorbé par les opérations à portée, qui interceptent, rejouent ou ignorent un bloc.

État de la spec. Aucune occurrence de Parigot, λμ, reset ; shift une fois, pour les shifts adjoints du chapitre 1, autre objet ; continuation dix-huit fois au sens de continuation de motif et de calcul, jamais comme opérateur de contrôle. CPS une fois, au chapitre 4, transformée plongeant le λ-calcul dans le métalangage.

Risque. Double. Homonymie : le μα de contrôle, le μF d'algèbre initiale et le μ modal doivent être désambiguïsés par écrit, faute de quoi tout lecteur de la triade confond. Et exclusion non située : exclure les continuations multiples est un choix fort, sa littérature, reprise zéro, une ou multiple fois face aux grades, n'est pas convoquée, alors que les grades sont exactement l'outil pour la formuler.

À faire. Désambiguïser les trois μ dans le paragraphe d'ancrage ; situer l'exclusion des continuations multiples contre λμ et shift/reset, reprise comptée par les grades comme formulation propre de la frontière.

Opportunité. La reprise graduée, un handler qui rejoue au plus n fois selon le grade, est une généralisation que ni λμ ni shift/reset ne typent ; l'énoncer comme telle transforme une exclusion en résultat.

### Substitutions explicites, λσ

Nature. λσ d'Abadi, Cardelli, Curien et Lévy, 1991 ; λx, λs, λs_e, λυ, λw : la substitution devient syntaxe du calcul. Contre-exemple de Melliès, 1995 : λσ détruit la préservation de la normalisation forte. Triangle simulation, confluence, préservation, synthèse de Kesner.

Pertinence : contraste utile. K7PL obtient la substitution par construction, AST algèbre initiale indexée par la portée et le type, métasubstitution du second ordre, capture inexprimable par l'index.

État de la spec. σ-calcul non invoqué ; ancrage fort sur la métathéorie moderne des lieurs, signatures à opérateurs liants, nominal de Pitts cité deux fois, resucrage de Pombrio, hygiène comme théorème, anaphore délibérée par extension d'index visible dans le type, défaut de composition de l'anaphore par extraction cité dans la tradition Lisp. Homonymie à tenir : σ substitution, Σ paire dépendante, ς objets, trois objets sans rapport.

Risque. Le contre-exemple de Melliès est le théorème de vigilance de toute réification de substitution : dès que la spécification réifie, macros, s-expressions, élaboration, un relecteur demande où passe la normalisation. La réponse existe, index de portée, mais le précédent n'est pas cité.

À faire. Citer λσ et Melliès comme borne que la construction par index évite, et désambiguïser σ, Σ, ς là où les trois graphies coexistent.

Opportunité. L'hygiène graduée, conjecture proposée et explicitement non héritée du cas non gradué, est une question ouverte propre ; la situer contre la substitution explicite graduée, si elle existe, ou dire son absence.

### λ de ressources et λ différentiel

Nature. λ de ressources de Boudol, 1993 : application à un multi-ensemble de ressources, dérivé de la logique linéaire, conçu pour étudier l'encodage du λ dans π. λ différentiel d'Ehrhard et Regnier, 2003 : dérivation et somme de termes, lecture dérivée du λ de ressources, pas sa fondation, chronologie à tenir.

Pertinence : voisin direct. La duplication d'une ressource est le geste que les grades arithmétisent ; la somme de grades et le joint de branchement rejouent une partie du geste différentiel au niveau des annotations.

État de la spec. Boudol absent ; Ehrhard une fois, pour l'intégration sur les cônes, 2025, pas pour le λ différentiel. Duplication traitée par arithmétique des grades et contraction, jamais comme application à un multi-ensemble.

Risque. Faible, mais un relecteur de la lignée linéaire demande le rapport entre contraction graduée et application à des ressources, et entre somme de grades et somme de termes.

À faire. Deux phrases de situation, chronologie correcte, ce que l'arithmétique des grades fait que le multi-ensemble ne fait pas, et réciproquement.

Opportunité. Le λ différentiel donne une sémantique de la dérivation des programmes ; croisée avec le budget et le coût, c'est une piste de sensibilité quantitative que les grades préparent sans l'énoncer.

### Pattern calculus

Nature. Jay, 2004, Jay et Kesner, 2006-2009 : motifs de première classe, le cas comme fonction, confluence paramétrée par la discipline de motifs.

Pertinence : voisin direct. Motifs de jonction, motifs @ capturant toute construction, R-expressions compilées en automates, analyse de motifs ancrée par PEG, packrat et dérivée.

État de la spec. Analyse de motifs ancrée en littérature récente ; pattern calculus non invoqué ; motif de jonction à couverture exhaustive vérifiée statiquement, partition en ensembles disjoints pour forcer le choix, prédicat d'appariement à formaliser.

Risque. Le mot motif recouvre trois objets dans la spécification, motif de jonction, motif de filtrage, motif @ ; sans désambiguïsation, le lecteur importe les propriétés du mauvais.

À faire. Désambiguïser les trois motifs ; situer le motif de jonction contre le motif de première classe de Jay, ce que la couverture exhaustive achète.

Opportunité. La confluence paramétrée par discipline de motifs est un patron pour énoncer ce que la couverture exhaustive garantit côté déterminisme.

### κ-calcul

Nature. Lambek, 1973, Hasegawa, 1995 : calcul des catégories cartésiennes, décomposition λ égale κ plus ζ, fragment premier ordre exact, sans abstraction d'ordre supérieur libre.

Pertinence : voisin direct, opportunité nommée. Les fragments compilés, trains concaténatifs de couche 3 à arité typée, lecture préfixe, vivent dans ce voisinage.

État de la spec. Non invoqué ; trains typés présentés comme forme propre, voisins APL et BQN nommés, différence énoncée.

Risque. Faible : forme propre revendiquée sans le nom classique du fragment.

À faire. Nommer κ comme candidat exact du fragment premier ordre, ou dire en quoi les trains s'en écartent.

Opportunité. κ donne une théorie de compilation et d'égalité du fragment sans ordre supérieur ; l'adosser aux trains rend leur métathéorie héritable au lieu d'être à refaire.

### Logique combinatoire

Nature. Schönfinkel, 1920-1924, Curry, 1927 : combinateurs S et K sans variables liées ; combinateurs catégoriques de Curien, 1986, machine abstraite catégorique ; expansion en n log n, paradoxe de Curry.

Pertinence : contraste utile. Compilation sans lieurs, trains concaténatifs, arènes et offsets : la question de la représentation sans variables est présente sans son calcul classique.

État de la spec. Non invoquée comme calcul ; De Bruijn en interne, nom plus indice, hygiène par index de portée.

Risque. Faible.

À faire. Une phrase de situation si la compilation sans lieurs est revendiquée quelque part ; sinon, absence légitime et dite en note.

Opportunité. Les combinateurs catégoriques sont le précédent de compilation vers une machine abstraite typée ; voisin de la voie Wasm vérifié du chapitre 6.

### ς-calcul d'objets

Nature. Abadi et Cardelli, 1996 : objets comme enregistrements de méthodes avec self, calcul sigma des objets, à ne pas confondre avec λσ de substitution explicite, confusion fréquente des portraits automatiques.

Pertinence : hors périmètre, à dire. K7PL n'a pas d'objets au sens d'Abadi-Cardelli ; structures ouvertes par rangées, lentilles, paires additives dépendantes en tiennent lieu autrement.

État de la spec. Non invoqué ; rangées et lentilles ancrées en formes récentes, théorie des rangées d'origine non remontée nommément.

Risque. Le risque est externe : un portrait automatique attribue à K7PL un σ-calcul imaginaire. La spécification désarme en nommant l'absence et en désambiguïsant σ, Σ, ς.

À faire. Une phrase d'absence dite, avec la désambiguïsation des trois graphies.

Opportunité. Aucune directe ; les rangées graduées, grade de présence lu comme fragment affine, sont le geste propre à revendiquer à la place.

### Types Π et homonymie avec le π-calcul

Nature. Produit dépendant Π, cube de Barendregt, λΠ, LF, théorie des types de Martin-Löf : la dépendance des types sur les termes. Aucun rapport avec le π-calcul de processus, homonymie de lettre capitale et minuscule.

Pertinence : voisin direct. Dépendance pragmatique revendiquée, types liquides de Rondon, Kawaguchi et Jhala, types dépendants pragmatiques de Xi et Pfenning, Futhark et Dex en confirmations ; grades dépendants, formation des types en contexte annulé.

État de la spec. Dépendance pragmatique ancrée et généalogique, l'un des ancrages les mieux remontés du chapitre 3 ; position face à λΠ et au cube non énoncée comme telle.

Risque. Homonymie Π contre π dans un document qui emploie les deux mondes, types dépendants et processus ; et question du lieu exact de la dépendance admise, fraction utile revendiquée sans borne formelle unique.

À faire. Désambiguïser Π et π à la première occurrence conjointe ; situer la dépendance pragmatique hors λΠ, ce qui est admis, ce qui est refusé, et par quel mécanisme, solveur, raffinement, contexte annulé.

Opportunité. La dépendance graduée, grades dépendants sous contexte annulé, est un point de jonction λ et grades que la littérature des théories graduées dépendantes travaille ; K7PL y a une position à énoncer.

### Calcul de destinations et propriété

Nature. Calcul de destinations de Bagrel et Spiwack, OOPSLA 2025 : capacité d'écriture vers un trou, âges comme semi-anneau, sûreté mécanisée en Coq ; ownership de Clarke, Potter et Noble, 1998 ; capacités Pony, Clebsch et al., 2015, ORCA, 2017.

Pertinence : voisin direct, déjà cité. Destinations comme capacité d'écriture, âge strictement décroissant, exclusion de l'affaiblissement affine comme contrainte de sûreté citée par le calcul de destinations.

État de la spec. Cité et situé, un des bons ancrages récents ; Pony nommé en filiation d'acteurs sans clés ; capacités et arènes construites proprement, offsets teintés par capacité, promotion à deux vitesses.

Risque. Le voisin le plus proche est récent, 2025 ; un relecteur compare les deux constructions et demande ce qui est repris, ce qui diverge, et pourquoi.

À faire. Comparaison explicite en quelques phrases, âges contre grades, trou contre arène, mécanisation Coq contre obligations K7PL.

Opportunité. Les âges comme semi-anneau rejoignent l'arithmétique des grades ; l'unification destination et grade est une question propre à poser.

### Datalog et calcul déductif à point fixe

Nature. Maier, Chandra et Harel, 1985 ; magic sets, 1986 ; négation stratifiée d'Apt, Blair et Walker, 1988 ; évaluation semi-naïve ; provenance par semi-anneaux de Green, Karvounarakis et Tannen, 2007.

Pertinence : voisin direct. Moteur déductif du cas d'étude III, fix monotone, semi-naïf, stratification en corollaire proposé non démontré, arène au carré des sommets ; point fixe déductif borné aux porteurs finis aux chapitres 1 et 2 ; évaluation sur semi-anneaux citée au chapitre 2.

État de la spec. Datalog cité deux fois, semi-anneaux au chapitre 2, extension Datalog déclarée hors périmètre au chapitre 4 ; le cas d'étude III, qui porte la charge déductive, ne contient aucune citation et ne nomme pas Datalog. Stratification vingt occurrences, semi-naïf une.

Risque. Le cas d'étude le plus chargé théoriquement est le moins ancré ; un relecteur y voit une réinvention de Datalog sans le dire, alors que la spécification le cite ailleurs.

À faire. Nommer Datalog dans le cas d'étude III, situer fix monotone et semi-naïf, stratification comme corollaire à démontrer contre Apt, Blair et Walker, provenance par semi-anneaux contre compte de ressource du solveur.

Opportunité. La provenance par semi-anneaux et le grade semi-naïf interne au moteur sont deux comptabilités de la dérivation ; leur raccord est un résultat propre possible.

### Calcul de raffinement

Nature. Back, 1978-1988, Morgan, 1994 : raffinement pas à pas de spécification en programme ; systèmes d'actions de Back et Kurki-Suonio, 1983 ; raffinement équitable, l'équité comme partie du raffinement.

Pertinence : voisin direct, patron d'unification. La spécification emploie trois relations sans théorie unifiée : correspondance modèle et réalisation, système de raffinement de types et effacement, raffinements oubliés par la traduction ; foncteur de raffinement au sens de Melliès au chapitre 2, fibres, effacement, non-interférence, précision.

État de la spec. Raffinement catégorique ancré, Melliès, théorèmes en relecture, prémisse de fonctorialité de la traduction non conduite ; Abadi et Lamport absents, aucune relation de raffinement entre processus définie, correspondances sous simulation et correction de machine future tenant lieu d'appareil.

Risque. Trois raffinements homonymes sans relation énoncée entre eux ; un relecteur demande lequel fonde la correspondance modèle et réalisation, et où vit l'équité dans le raffinement.

À faire. Nommer les trois relations, leur rapport, et le patron Back comme cadre candidat d'unification, équité comprise, ce qui rejoint le pôle μ.

Opportunité. Le raffinement équitable est exactement la forme qui joint traduction, simulation et équité ; l'adopter comme cadre énoncé transforme trois dettes en une obligation structurée.

### Diagrammes de cordes, calcul graphique

Nature. Kelly et Laplaza, 1980, Joyal et Street, 1991 : calcul graphique des catégories monoïdales, cohérence, Selinger, 2009, équivalence décidable de Delpeuch et Vicary.

Pertinence : voisin direct. Catégories monoïdales symétriques fermées, tenseur, motifs de jonction lus en transitions de Petri, figures TikZ de la spécification.

État de la spec. Catégories ancrées, calcul graphique non invoqué comme tel ; figures avec légendes et descriptions, pas de sémantique diagrammatique revendiquée.

Risque. Faible, sauf si une figure est lue comme preuve : la cohérence graphique a des théorèmes, une figure sans eux est une illustration.

À faire. Dire le statut des figures, illustration ou calcul, et citer la cohérence si un raisonnement diagrammatique est employé.

Opportunité. Le calcul graphique des catégories linéaires est un outil de preuve pour les motifs de jonction et la composition de sessions ; équivalence décidable à la clé.

### Calculs quantiques, bornage de périmètre

Nature. λ quantique de Selinger et Valiron, 2005-2006, non-clonage par affinité ; ZX-calcul de Coecke et Duncan, 2008-2011, complétude de Jeandel, Perdrix et Vilmart, 2018.

Pertinence : hors périmètre, à dire. Le seul point de contact réel est conceptuel : l'affinité et la linéarité comme discipline de non-clonage, déjà au cœur des couches 1 et 2.

État de la spec. Absents, légitimement.

Risque. Nul si l'absence est dite ; un portrait automatique peut sinon prêter au langage une ambition quantique imaginaire sur la foi du mot linéaire.

À faire. Une phrase de bornage dans le paragraphe d'ancrage, linéarité classique, pas quantique.

Opportunité. Aucune directe ; la discipline de non-clonage comme lecture de la linéarité stricte est une image juste, à employer comme image seulement.

## Calculi de processus et voisins

### Join-calcul

Nature. Fournet et Gonthier, POPL 1996 : réception jointe de plusieurs messages comme motif atomique, machine chimique réflexive, équivalence au π-calcul à congruence barbelée faible près, localité et implémentabilité distribuée. Pas Gifford, attribution fréquente et fausse.

Pertinence : constitutif. Motifs de jonction, cent trente-six occurrences de jonction, réception jointe comme transition à places multiples consommées d'un seul tenant, métalangage π enrichi de motifs.

État de la spec. Clé la plus citée du périmètre processus, sept occurrences, équivalence observationnelle pleinement abstraite et bisimulation faible héritées et dites héritées. Motif de jonction à couverture exhaustive vérifiée statiquement, partition en ensembles disjoints pour forcer le choix, prédicat d'appariement à formaliser : construction propre au-delà du join-calcul reçu. Réflexion du join-calcul non raccordée à l'homoiconicité du chapitre 5, syntaxique et macro, staticité de la syntaxe interdisant la réflexion à l'exécution.

Risque. Le coût d'appariement des motifs et la localité que la chimie pure ne donne pas doivent être nommés, voir CHAM ; et la couverture exhaustive est une discipline plus forte que le join reçu, son prix en expressivité n'est pas énoncé.

À faire. Énoncer le prix de la couverture exhaustive, le coût d'appariement comme compte de ressource, et le rapport entre réflexion join et homoiconicité macro, deux réflexions distinctes à désambiguïser.

Opportunité. La jonction à couverture exhaustive vérifiée est un résultat propre potentiel face au join-calcul ; la formuler comme discipline décidable la rend comparable.

### Psi-calculi

Nature. Borgström et al., LMCS 2016 : cadre paramétré de calculs de noms triés, assertions, conditions, métathéorie générique vérifiée en Nominal Isabelle au cas d'un sort.

Pertinence : constitutif par instance revendiquée. Système de sortes propre, genres, niveaux d'effet, capacités, confinement, clause de jonction ajoutée au cadre binaire, effets comme communications sur canaux distingués confinés par sortes, tick comme émission sur canal du temps.

État de la spec. Parenté posée en instance plausible non vérifiée, conditions énumérables plutôt qu'appréciables : forme exemplaire de dette. Le système de sortes propre est construit sur ce cadre, sans clé dans son propre fichier.

Risque. Faible, la dette est bien formée ; il reste à la tenir, conditions énumérées une à une, statut de chacune.

À faire. Liste des conditions d'instance avec statut, vérifiée, en cours, ouverte, tenue à jour comme les onze engagements du chapitre 1.

Opportunité. La métathéorie générique des psi-calculi, si l'instance tient, donne bisimilarité et congruence par héritage au lieu de les refaire ; c'est la voie la plus courte vers les définitions d'équivalence qui manquent au pôle π.

### Calculs de session

Nature. Honda, 1993, Honda, Vasconcelos et Kubo, 1998 : protocoles binaires typés, dualité ; Gay et Hole, 1999, sous-typage ; Caires et Pfenning, 2010, Wadler, Propositions as Sessions, ICFP 2012 : les propositions de la logique linéaire comme types de session, absence d'interblocage par correspondance ; lignée GV, encodage minimal dans un λ linéaire.

Pertinence : constitutif. Cent seize occurrences de session ; encodage en implication linéaire, dualité par retournement des arguments, pas d'involution à définir, pas de squelette à munir de duaux, pas de théorème d'adéquation ; régime asynchrone à boîtes aux lettres fixé, frontières citées, sous-typage asynchrone indécidable, encodage explicite synchrone et asynchrone, emprunt de canal mécanisé comme réponse existante au partage non traité.

État de la spec. Ancrage par la forme la plus récente, démarche minimale attestée citée par Jacobs, clivage classique et intuitionniste situé par le principe de localité, absence de délégation satisfaisant la localité par construction, hypothèses abandonnées consignées, catégorie *-autonome restreinte puis squelette fini de duaux. Honda et Wadler absents, aucune occurrence, alors que l'encodage est de la famille propositions as sessions côté intuitionniste. Préservation par l'encodage revendiquée sans démonstration pour la grammaire K7PL, établie pour GV seulement ; absence de blocage en théorème conditionnel, dualité plus acyclicité plus simulation du graphe d'attente posée en prémisse, contre-exemple cyclique à trois participants.

Risque. La généalogie manquante fait paraître l'encodage inventé sur place ; et le théorème d'absence de blocage repose sur une prémisse de simulation non démontrée, exactement le point où la correspondance preuves et processus donne le résultat par construction chez Wadler.

À faire. Nommer Honda, Caires et Pfenning, Wadler, situer K7PL dans la famille et son côté intuitionniste ; énoncer la prémisse de simulation comme obligation avec sa route, littérature GV ou démonstration.

Opportunité. La correspondance donne l'absence d'interblocage par construction dans le fragment qui s'y prête ; délimiter ce fragment dans K7PL transforme un théorème conditionnel en héritage partiel et une dette résiduelle précise.

### Sessions graduées

Nature. Marshall, Orchard et al., 2022-2024, dans Granule : réplication et canaux partagés sous modalités graduées ; lignée logique linéaire bornée, 1992 ; voisin leftover typing de Zalakain et Dardha.

Pertinence : voisin direct, et réponse existante à un point ouvert. Le partage de canal est le point que la spécification déclare ne pas traiter, emprunt de canal cité comme réponse voisine.

État de la spec. Non invoquées ; partage de canal en obligation, service répliqué lu comme image du partage au chapitre 1.

Risque. Un relecteur de Granule demande pourquoi le partage gradué existant n'est pas la réponse, ou en quoi il ne suffit pas.

À faire. Situer les sessions graduées, question du lieu du grade, canal, processus ou modalité, et dire si la réponse est reprise, adaptée ou écartée et pourquoi.

Opportunité. C'est le voisin nommé direct du partage de canal gradué ; l'employer ferme un point ouvert avec de la littérature au lieu d'une construction neuve.

### Sessions multiparty et chorégraphies

Nature. Honda, Yoshida et Carbone, POPL 2008, JACM 2016 : types globaux, projection en types locaux, sûreté, progrès, fidélité, délégation. Calcul global de Carbone, Honda et Yoshida, ESOP 2007 ; programmation chorégraphique de Montesi ; complétude de Turing des chorégraphies projetables. Homonymies : chorégraphie contre orchestration, trois sens de projection, type global contre état global, μ de protocole contre μ modal.

Pertinence : contraste utile. Protocoles multi-parties, acyclicité du graphe de dépendances contre sessions multipartites, délégation explicitement non traitée dans la relation logique.

État de la spec. Multipartite trois occurrences, chorégraphie une, en comparaison négative seulement ; contre-exemple cyclique à trois participants pour le blocage ; délégation non traitée dite.

Risque. Le point de vue global des chorégraphies est rigide face à acteurs dynamiques et défaillances, ce qui justifie le contraste ; mais la discipline de projection comme théorème est exactement ce qui manque aux protocoles multi-parties de K7PL, et l'absence de délégation doit rester dite, ce qu'elle est.

À faire. Énoncer le contraste en forme complète, ce que la projection garantirait, ce que le dynamisme des acteurs y perd, et le statut de la délégation comme absence assumée.

Opportunité. La projection comme théorème, quand le protocole est statique, est un fragment héritable ; délimiter les protocoles statiques de K7PL la rend applicable sans rigidifier le reste.

### CCS

Nature. Milner, 1980 : algèbre de processus communicants, préfixage, somme, restriction, relabelling, récursion gardée ; Hennessy et Milner, 1980 et 1985, logique modale et caractérisation de la bisimilarité sous image-finitude ; Park, 1981, bisimulation relationnelle ; axiomatisation complète des états finis, Milner, 1989 ; équivalence d'observation non congruence, contre-exemple de la somme, congruence d'observation, loi d'expansion, lois tau.

Pertinence : voisin direct comme socle, pas comme modèle d'exécution. C'est la source des équivalences et de la logique modale que le pôle μ prolonge ; somme et relabelling global sont les points de friction avec ressources linéaires et distribution.

État de la spec. CCS absent, aucune occurrence ; préfixage, sélection, offre, restriction et composition parallèle ancrés au π, au join et aux sessions ; bisimulation trois occurrences, bisimilarité trois, sans définition ni Hennessy-Milner.

Risque. Les équivalences employées descendent de CCS sans que la filiation soit dite ; un relecteur demande quelle bisimilarité, forte, faible, et sous quelle hypothèse la caractérisation modale vaut.

À faire. Nommer CCS et Hennessy-Milner dans l'appareil d'équivalences du pôle π, hypothèse d'image-finitude énoncée là où elle sert.

Opportunité. L'axiomatisation des états finis et les lois tau sont un patron pour les lois du métalangage ; la caractérisation modale est la porte d'entrée du μ-calcul.

### CSP

Nature. Hoare, 1978 ; Brookes, Hoare et Roscoe, 1984 ; traces, échecs stables, échecs-divergences ; raffinement comme inclusion inverse des ensembles de comportements ; FDR et CSPM comme vérification par model checking ; choix interne contre externe, parallélisme alphabétisé, hiding créateur de divergences, STOP et SKIP. Homonymies : CSP contre satisfaction de contraintes, restriction CCS contre restriction π contre hiding CSP, divergence CSP contre divergence λ.

Pertinence : contraste utile et discipline. Raffinement et vérification par model checking comme discipline ; alphabet et rendez-vous multi-parties comme contraste avec les canaux de session ; coût, sémantique dénotationnelle globale peu compositionnelle en ressources.

État de la spec. CSP absent comme sigle ; Hoare nommé deux fois, critère des erreurs au chapitre 1 et calcul de processus communicants complétant l'intuition côté communication au chapitre 4, canal typé sans rendez-vous, alphabets, traces, échecs, divergences ni raffinement au sens CSP. Le solveur de contraintes, lui, est partout, d'où le risque d'homonymie CSP.

Risque. Nommer Hoare sans l'appareil fait attendre le raffinement CSP ; et l'homonymie avec la satisfaction de contraintes, centrale dans K7PL, doit être désambiguïsée par écrit.

À faire. Dire le contraste, rendez-vous et alphabet contre canal de session, raffinement CSP contre les trois raffinements de la spécification, et désambiguïser le sigle.

Opportunité. La discipline FDR, raffinement vérifié par model checking sur états finis, est un patron pour la vérification des profils finis ; échecs et divergences donnent un vocabulaire de l'absence de progrès plus fin que la prose actuelle.

### Calculs ambients

Nature. Cardelli et Gordon, FoSSaCS 1998 : lieux comme processus, entrée, sortie, ouverture ; safe ambients de Levi et Sangiorgi, POPL 2000, co-capacités, interférences graves sans elles ; boxed ambients, suppression d'open, communication transfrontière ; logique ambiante, intensionnalité de Sangiorgi, décidabilités par fragment ; mobilité subjective contre objective ; encodage du π synchrone par ambients sûrs purs.

Pertinence : contraste utile. Lieu, frontière et mobilité comme concepts pour arènes et isolation ; leçon centrale, l'open détruit l'isolation et les co-capacités sont le prix du contrôle. Confusions à éviter : ambient, autorité ambiante, arène mémoire, trois objets.

État de la spec. Ambient seulement comme nom de module, catégorie ambiante du chapitre 2, autre objet ; arènes sans ambients, disposition mémoire contre région-portée, mobilité par remappage ou RDMA, aucun lieu comme processus, aucune ouverture, fermeture, entrée ou sortie.

Risque. Le mot arène et la mobilité par remappage font attendre une théorie du lieu ; un relecteur demande ce qui contrôle le franchissement de frontière, question à laquelle les co-capacités sont la réponse classique.

À faire. Dire le contraste, arène comme disposition et capacité contre ambient comme lieu et frontière, et nommer l'équivalent K7PL des co-capacités, capacités et confinement par sortes, ou son absence.

Opportunité. La logique ambiante et les logiques spatiales de Caires et Cardelli mettent composition et restriction dans la logique ; c'est une forme candidate pour la logique de propriétés du pôle μ quand la spatialité est retenue.

### Calcul de fusion

Nature. Parrow et Victor, LICS 1998 : fusion de noms comme identification globale, unique lieur de portée, symétrie entrée et sortie, contient le π polyadique comme sous-calcul propre par codage de l'entrée, bisimilarité de fusion, hyperéquivalence close par substitution comme unique congruence, solos de Laneve et Victor, borne asynchrone. Pas Milner.

Pertinence : contraste utile. Élégance du lieur unique contre coût distribué de l'identification globale, incompatible en l'état avec linéarité stricte et localité.

État de la spec. Non invoqué ; fusion vingt-sept occurrences au sens générique, pas le calcul.

Risque. Faible, sauf homonymie du mot fusion dans un document de processus.

À faire. Une phrase de contraste si le lieur unique est discuté ; sinon absence dite en note, avec la paternité correcte.

Opportunité. L'hyperéquivalence close par substitution est un patron d'équivalence robuste à la substitution ; voisin de la relation logique de session indexée par correspondance de noms.

### ρ-calcul, quatre homonymes

Nature. Quatre objets sans rapport que la lettre seule rapproche : sous-calcul du π de Niehren et Müller, 1995, encodant le λ paresseux en CPS ; ρ-calcul de réécriture de Cirstea et Kirchner, 1998 ; ρ-cube de Cirstea, Kirchner et Liquori, identifiant λ et le produit dépendant Π, sans rapport avec le π-calcul ; ρ réflexif de Meredith et Radestock. Ni Fournet et Ghelli, ni Miquel, Parrow et Sundvall, attributions fréquentes et fausses.

Pertinence : hors périmètre, homonymie à désarmer. Aucun des quatre ne fonde une construction de K7PL ; le ρ de réécriture borde les R-expressions et la réécriture de motifs, le ρ réflexif borde la réflexion, les deux de loin.

État de la spec. Non invoqué.

Risque. Externe : un portrait automatique présente ρ comme transversal entre λ, π et μ, ce qui est faux, transversalité par homonymie. La spécification n'a rien à corriger, sinon à ne pas laisser le mot entrer sans désambiguïsation.

À faire. Rien dans la spécification ; tenir la désambiguïsation dans tout document de présentation qui citerait ρ.

Opportunité. Le ρ de réécriture, calcul de motifs réécrits, est un voisin lointain des R-expressions compilées en automates ; à ne convoquer que si la réécriture de motifs devient normative.

### τ, qui n'est pas un calcul

Nature. Action silencieuse interne des algèbres de processus et τ-lois de la bisimilarité faible. Il n'existe pas de τ-calcul autonome ; le présenter comme calcul est une erreur de portrait automatique.

Pertinence : voisin direct comme notion. Actions internes non observables, divergence, équivalence faible du métalangage héritée du join-calculus.

État de la spec. Équivalence faible héritée et dite ; τ comme notion non définie dans l'appareil d'équivalences, faute d'appareil.

Risque. Faible, subordonné à l'appareil d'équivalences du pôle π.

À faire. Définir τ et l'équivalence faible dans cet appareil, lois tau citées de CCS et de la fusion.

Opportunité. Les lois tau sont le patron d'axiomatisation des pas internes ; utiles pour les pas d'élaboration et de tick rendus inobservables.

### Bigraphes

Nature. Milner, calculs d'actions 1996, Jensen et Milner, POPL 2003, livre 2009 : place graph, forêt, régions, sites, et link graph, hypergraphe, contrôles, ports, orthogonaux ; catégories concrète et abstraite ; RPO de Leifer et Milner et congruence dérivée ; encodages de CCS, π asynchrone, ambients, Petri. Limites : RPO seulement en concret, bisimilarité dérivée souvent trop fine, appariement de rédex intraitable, ni temps ni ressources ni types.

Pertinence : contraste utile comme grille de lecture. Séparation place et lien contre arènes et canaux ; pas une fondation d'exécution.

État de la spec. Non invoqués ; namespace comme sous-catégorie large du graphe de dépendances, métriques de centralité en avertissements, seule l'acyclicité garantit.

Risque. Faible.

À faire. Une phrase de grille de lecture si la séparation arènes et canaux est présentée comme principe ; sinon absence dite.

Opportunité. Le RPO et la congruence dérivée sont un patron pour dériver une équivalence d'une sémantique de réécriture ; voisin de la sémantique à petits pas propre de K7PL.

### Machine chimique, CHAM, et calculs chimiques

Nature. Gamma de Banâtre et Le Métayer, 1986 ; Berry et Boudol, POPL 1990 : solutions, membranes, chauffage et refroidissement, loi chimique ; machine réflexive de Fournet et Gonthier, POPL 1996, jonction à réception locale ; descendants, P-systems, kappa, HOCL, CHAM probabiliste. Limite centrale : format de sémantique, aucune garantie de ressources, coût d'appariement caché par la loi chimique.

Pertinence : voisin direct du join-calcul. La machine chimique réflexive est la présentation alternative revendiquée du métalangage.

État de la spec. Citée par Fournet et Gonthier ; coût d'appariement des motifs non nommé comme compte de ressource ; localité de la réception jointe présente par construction.

Risque. La loi chimique cache le coût d'appariement ; dans un langage qui compte les ressources, ce coût doit être un grade ou un compte, pas un implicite.

À faire. Nommer le coût d'appariement dans le compte de ressource, et la localité comme propriété qui distingue la jonction K7PL de la chimie pure.

Opportunité. Les membranes chimiques sont un voisin des arènes et du confinement ; à tenir comme image, la garantie venant des sortes et des capacités.

### Modèle d'acteurs comme calcul

Nature. Hewitt, Bishop et Steiger, IJCAI 1973 ; Greif, 1975 ; Baker et Hewitt, 1977 ; Clinger, 1981, non-déterminisme non borné sous équité ; Agha, 1985-1986, configurations, réceptionnistes, may et must ; théorie équationnelle, 1997 ; encodage fidèle dans π asynchrone sous discipline d'unicité, fraîcheur, persistance. Réception sélective Erlang et son coût ; supervision OTP absente du modèle d'origine ; Akka et Pony en contraste.

Pertinence : constitutif. Acteur comme coalgèbre terminale, boîte aux lettres en multi-ensemble indexé par canal, anneaux SPSC, acteur virtuel activé par premier message, gel et rejeu de journal, gestionnaire pur comme fonction de transition à effet neutre.

État de la spec. Filiation nommée Hewitt, Bishop et Steiger, Hoare, Pony, sans clés ; Erlang deux occurrences, pour Lisp Flavoured Erlang au chapitre 5, jamais pour les acteurs ; OTP absent. Supervision réduite à orchestrateur, battements de cœur et redémarrage optionnels, sans liens, moniteurs, stratégies, arbres, intensité de redémarrage, réception sélective nommée ni modèle de faute. Création, envoi et remplacement de comportement non posés sous ces noms comme primitives ; plusieurs constructeurs source sans clause de traduction ni de simulation. Boîte aux lettres et ses quatre relectures, acteur virtuel et rejeu : constructions propres non raccordées à Agha.

Risque. Point de vigilance majeur : les promesses industrielles du mot acteur, supervision et isolation physique, viennent d'OTP et Erlang, non du modèle Hewitt et Agha. Une spécification inattaquable sépare les deux filiations, faute de quoi un relecteur lui prête, ou lui reproche, une supervision qu'elle ne définit pas. L'équité de Clinger, non-déterminisme non borné sous équité, rejoint le pôle μ : l'équité d'acteur sans définition sur les transitions est le même manque.

À faire. Séparer les filiations par écrit, modèle Hewitt et Agha d'un côté, réalisation OTP de l'autre, ce qui est repris de chacune ; définir ou écarter liens, moniteurs, stratégies, modèle de faute ; raccorder boîte aux lettres et rejeu à Agha, configurations et réceptionnistes, ou dire la divergence.

Opportunité. L'encodage fidèle des acteurs dans π asynchrone sous discipline d'unicité, fraîcheur, persistance est un théorème candidat pour la traduction des constructeurs acteur, clauses manquantes comprises.

### Calcul nominal

Nature. Gabbay et Pitts, LICS 1999 : ensembles nominaux, support fini, fraîcheur, échanges, équivariance, abstraction de nom et α-équivalence comme égalité, quantificateur nouveau, induction α-structurelle ; logique nominale de Pitts ; Nominal Isabelle d'Urban et Tasson. Socle des psi-calculi, métathéorie mécanisée. Homonymies : nominal contre typage nominal, atome, support, quantificateur nouveau.

Pertinence : voisin direct comme méta-théorie. Hygiène par index de portée, capture inexprimable, fraîcheur à coût nul côté fondation citée par Pitts, deux occurrences, nominal cinq.

État de la spec. Pitts cité pour le coût de la fraîcheur ; ensembles nominaux non exposés comme cadre ; index de portée et préfaisceaux comme construction propre ancrée sur signatures à opérateurs liants.

Risque. Fraîcheur distincte de linéarité : les noms comme ressources demandent la composition des deux disciplines, non leur confusion. Un relecteur demande où la fraîcheur nominale et la consommation linéaire se composent, canaux de session compris.

À faire. Énoncer la composition fraîcheur et linéarité, et le rapport index de portée contre abstraction nominale, ce que chacun rend égalité et ce que l'autre rend inexprimable.

Opportunité. Nominal Isabelle est la voie de mécanisation de la métathéorie des noms ; voisine de l'instance psi-calculi, dont c'est le socle vérifié.

### Réseaux de Petri comme calcul

Nature. Thèse de Petri, Bonn, 1962 ; Genrich et Lautenbach, 1979 ; réseaux colorés de Jensen, 1980-1981 : places, transitions, marquage, tir atomique ; bornes du modèle de base, ni lieur ni noms frais ; concurrence vraie, structures d'événements de Nielsen, Plotkin et Winskel, 1981, pomsets et géométrie de la causalité de Pratt, dépliage de McMillan ; marquage comme tenseur de ressources, Engberg et Winskel, 1994 ; accessibilité décidable mais Ackermann-difficile, arcs inhibiteurs et de remise à zéro indécidables. Homonymies : réseau de Petri contre réseau de preuve, place, couleur, dépliage.

Pertinence : voisin direct comme modèle sémantique. Motif de jonction relu en transition de Petri, places multiples consommées d'un seul tenant, concurrence vraie et réseaux colorés cités comme cadre d'interprétation compositionnelle, Pratt et Castellan cités au chapitre 1.

État de la spec. Petri quatre occurrences, analogie de transition seulement, sans marquage ni théorie de réseau, alors que boîte multi-ensemble et jonction conjointe s'y prêteraient ; trace en ordre partiel étiqueté portant l'observable, voisine des pomsets sans raccord écrit.

Risque. Le rapport aux motifs de jonction est exact au niveau du mécanisme de synchronisation, faux au niveau du calcul complet, ni lieur ni noms frais ; l'analogie doit porter sa borne, ce que le texte fait en partie.

À faire. Énoncer la borne de l'analogie, marquage comme tenseur contre boîte multi-ensemble, trace en ordre partiel contre pomsets et structures d'événements.

Opportunité. Le dépliage et les structures d'événements donnent une sémantique de concurrence vraie pour la trace en ordre partiel ; l'accessibilité et ses bornes donnent un étalon de décidabilité pour l'analyse des motifs.

### Calculs temporisés et stochastiques

Nature. TeCCS de Moller et Tofts, 1990, TiCCS de Wang Yi, homonymie TCCS à signaler ; ATP de Nicollin et Sifakis, 1990, délai unitaire, axiomatisation complète ; automates temporisés d'Alur et Dill, 1994, régions, PSPACE, inclusion indécidable, TCTL ; PEPA de Hillston, 1996, course exponentielle, CTMC, agrégation ; π stochastique de Priami, 1995, SPiM de Phillips et Cardelli, 2004. Distinction structurante : délai déterministe de garantie contre taux exponentiel d'estimation, deux sémantiques du temps à ne jamais confondre dans un même type. Homonymie : taux contre durée.

Pertinence : voisin direct. Modalités temporelles délai, permanence, éventualité, débit comme calendrier typé, latence comme nombre de suivants traversés, contrat de When séparant latence d'attente et coût d'exécution, PEPA nommé une fois comme modèle de performance éventuel.

État de la spec. Sémantique temporisée non empruntée, horloge absente de la relation de réduction ; suivant, toujours, éventuellement modalités de type et de débit ; porteur de l'observation de latence en obligation ouverte ; PEPA cité sans raccord aux modalités.

Risque. Confondre garantie et estimation dans le même type temporel est l'erreur que cette littérature a appris à éviter ; la spécification doit dire, pour chaque modalité temporelle, si elle garantit un délai ou estime un taux.

À faire. Trancher par modalité, garantie déterministe ou estimation stochastique, et raccorder PEPA comme modèle d'estimation séparé du noyau de garantie, ou l'écarter par écrit.

Opportunité. Les automates temporisés et TCTL donnent la forme vérifiable des délais bornés, calendriers bornés des couches 1 et 2 ; PEPA donne l'agrégation pour les modèles de performance du chapitre 6.

### Calculs probabilistes de processus

Nature. Larsen et Skou, 1991, bisimulation sur classes, coïncidence avec le test ; Segala et Lynch, séparation ordonnancement non déterministe et choix probabiliste interne ; processus de Markov étiquetés de Blute, Desharnais, Edalat et Panangaden, LICS 1997 ; π probabiliste asynchrone d'Herescu et Palamidessi, FoSSaCS 2000, élection avec probabilité 1 sous tout ordonnanceur. Modèles réactif, génératif, stratifié distingués ; limites, égalité exacte des masses, variantes métriques, décidabilité fragmentée à l'infini.

Pertinence : contraste utile, estimation et performance, pas garantie ; à tenir hors du noyau de sûreté.

État de la spec. Non invoqués ; probabilité absente des modalités, budget et coût en comptes déterministes.

Risque. Faible si la frontière garantie et estimation est dite, même risque que temporisé et stochastique, côté probabilité.

À faire. Une phrase de frontière dans le paragraphe d'ancrage temporel : le noyau garantit, l'estimation probabiliste vit hors noyau si elle entre un jour.

Opportunité. L'élection avec probabilité 1 sous tout ordonnanceur est le patron des propriétés presque sûres ; utile si l'équité probabiliste remplace un jour l'équité forte non définie, à condition de le dire.

## Synthèse : ce qui rend la spécification inattaquable

Trois critères de sélection valent pour tout emprunt futur, et la spécification les applique déjà sans les énoncer : congruence de l'équivalence, coût d'implémentation distribué, compatibilité avec ressources affines et linéaires. Les écrire comme critères du document transforme des choix dispersés en doctrine vérifiable.

Les rôles des familles sont séparés, et la spécification gagne à les énoncer ainsi : π est le pôle le plus proche, cible empruntée et bornée ; λ est le substrat, dont les garanties ne survivent pas automatiquement à la concurrence, réserve déjà écrite pour la non-interférence ; μ modal est la logique des propriétés, constitutive dans aucun des calculi voisins, et c'est précisément pour cela qu'elle doit être ajoutée comme pôle propre au lieu d'être cherchée chez les voisins. Les statuts diffèrent et doivent rester distincts dans l'ancrage : méta-théorie pour le nominal, équivalence pour le probabiliste, modèle sémantique pour Petri, discipline de types et langage global pour les chorégraphies, format de sémantique pour CHAM.

Les homonymies structurantes à désambiguïser par écrit dans la spécification sont au nombre de huit : trois μ, modal, algèbre initiale, contrôle de Parigot, plus μ de protocole ; Π produit dépendant contre π processus ; σ substitution, Σ paire dépendante, ς objets ; trois motifs, jonction, filtrage, capture ; CSP processus contre satisfaction de contraintes ; restriction CCS, restriction π, hiding CSP ; ambient, autorité ambiante, arène ; divergence CSP contre divergence λ ; taux contre durée ; chorégraphie contre orchestration et trois sens de projection. Chacune est un endroit où un relecteur, ou un portrait automatique, peut prêter au document une théorie qu'il n'a pas, ou lui reprocher celle qu'il a.

L'ordre des leviers ne change pas avec l'exhaustivité, il se précise. Premier, le pôle μ : paragraphe d'ancrage de la triade, logique de propriétés nommée, équité définie sur les transitions. Deuxième, l'appareil d'équivalences et de validation de la traduction λ vers π aux critères de Gorla, définitions de barbe, observation, congruence, bisimilarité, raccord des cinq égalités. Troisième, la généalogie des fondateurs là où les constructions sont présentes sans les noms, Church, Milner du π, Honda, Wadler, Plotkin et Pretnar, Levy, Girard aux chapitres 3 et 5, Kozen, chaque ajout vérifié sur source primaire. Quatrième, les absences dites et les contrastes écrits, acteurs contre OTP, arènes contre ambients, raffinements nommés et rapportés, Datalog dans le cas d'étude III, garantie contre estimation dans les modalités temporelles. La matière des trois pôles est présente ; deux sur trois avec leur littérature, le troisième sans la sienne ; l'unification est à nommer, borner et raccorder, pas à inventer.
