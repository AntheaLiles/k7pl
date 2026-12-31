<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Genealogy annex, restructured pilot, 27 December 2026 (record)

This file keeps, as received, « Annexe de généalogie de K7PL, version pilote restructurée », dated
27 December 2026, which the author shared on 31 December 2026.

The text is kept in French, its original language, and is not edited. It is not normative and records no decision. It was prepared for the author by a third-party assistant, as the author reports; its author is not recorded here. The research reports and work files it draws on are not in the repository. It reads the specification at commit `915c6d6c` of #352 (27 December 2026), which #352 has since moved past; [the study](README.md#repository-facts-rechecked) rechecks what it says about the repository.

It predates the coding campaign (192 cells coded here, 1,655 in the [genealogy data](genealogy-data/))
and the removal of the identifier codes `K7-xxx-nn` in version 4.1 of the data. It is kept because it
alone holds the justifications of the 96 prototype cells and the three graphs. Its tag
« [Choix d'auteur] » is not a record of the author's choices.

---

# Annexe de généalogie de K7PL, version pilote restructurée

[Fait documenté] Restructuration du 27 décembre 2026 : la classification par famille unique est remplacée par une classification à facettes, filiation historique, couches K7PL, features, design, modèle mémoire, statut de trace et niveau de preuve, aucune entité n’étant forcée dans une famille unique. Raison énoncée par Cyprien : une filiation acteur ou parallèle n’est pas pertinente comme filiation, car elle tient de l’implémentation du langage, LFE relève ainsi de la famille Lisp, RTL de GCC et WAT sont étudiées pour l’expression bas niveau, et les inspirations se regroupent au regard des features de K7PL, de ses couches, de ses designs et de ses modèles mémoire, sur de multiples points. Acteur et parallèle subsistent seulement comme feature de constituants ou comme implémentation quand le texte les atteste. Aucune cellule de matrice n’est modifiée par cette restructuration.

[Fait documenté] Correction du 27 décembre 2026 : la première version pilote bornait le registre des entités aux 65 noms déclarés et ne portait la filiation APL que par BQN en rejet explicite. Cyprien précise que la filiation APL a été largement étudiée à côté des Lisp, Scheme et Racket inclus. Cette version intègre APL, APL2, BQN, FIXAPL, Uiua, Kap, J et K langage de tableaux au registre des entités, aux relations, à une vue matrice dédiée et aux graphes, à côté des Lisp. Correction du même jour : les grandes filiations nommées par Cyprien structurent désormais la préface, les relations et les graphes, List processing notamment Lisp et Scheme, Array processing notamment APL, filiation Simula, filiation text processing, et les autres filiations déjà identifiées ; text processing intègre Perl 5 et non Perl 6, plus Raku comme entité distincte, Perl 6 étant retiré du registre ; Simula est ajouté en déclaration d’auteur sans trace dans spec ni wiki.

[Déclaration d’auteur] Version pilote produite le 27 décembre 2026 après validation de la structure par Cyprien, destinée à être consultée et tranchée sur le document même, sans modification au dépôt et sans arbitrage appliqué.

[Fait documenté] Sources du pilote : structure et proposition d’annexe, registre des langages invoqués par la spec, généalogie déclarée classée par descendances, références normatives de onze langages, méthodes formelles de généalogie, constituants et prototype mémoire avec ses annexes, registre des assertions pour les discriminants, le tout à la tête 915c6d6c de la PR #352 ou à la date du 27 décembre 2026.

## 1. Préface et règle de lecture

[Déclaration d’auteur] Grandes filiations historiques nommées par Cyprien le 27 décembre 2026 : List processing, notamment Lisp et Scheme, Racket et LFE inclus ; Array processing, notamment APL et sa descendance APL2, J, K, BQN, Uiua, Kap et FIXAPL ; filiation Simula, classes, objets, héritage, coroutines et simulation à événements discrets ; filiation text processing, SNOBOL, Icon, Unicon, Tcl, Perl 5, Raku, REXX, AWK, ed et sed, Tea et TRAC ; puis les autres descendances attestées, ML, logique, concaténatif, CSP, objets, contraintes et représentations intermédiaires. [Choix d’auteur] Acteur et parallèle ne sont pas des filiations : ce sont, selon les cas, une feature de K7PL, familles acteurs et jonctions, sessions ou résilience, ou une propriété d’implémentation du langage source, BEAM pour LFE, Elixir et Erlang, canaux et goroutines pour Go, locales pour Chapel. RTL de GCC et WAT se regroupent sous le design expression bas niveau, sans filiation commune revendiquée.

[Déclaration d’auteur] Genèse déclarée par Cyprien : avant de concevoir un langage lui-même, plusieurs années de lecture de documentation, de livres et de blogs sur ce qui existait, puis une grande phase de comparaison pour identifier tout ce qui faisait sens et qu’il ne comprenait pas ne pas retrouver au même endroit. Cette annexe porte le lieu de cette recombinaison, mécanisme par mécanisme, avant la formulation.

[Choix d’auteur] Règle de tri entre corps et annexe : partent en annexe les noms d’inspiration, les filiations, les récits de descendance et de convergence, les parentés présentées comme comparaisons, les contemporanéités et les rejets racontés comme histoire, quand ils ne portent aucun énoncé du corps. Restent dans le corps le matériau théorico-empirique, la formulation, la démonstration, les objectifs projetés, les discriminants et toute référence qui porte une revendication, une borne ou une dépendance de preuve, avec renvoi stable vers la ligne d’annexe correspondante.

[Choix d’auteur] Quatre annotations restent attachées aux énoncés sensibles du corps : Origine, Écart, Alternative écartée et Discriminant, chacune informative par statut déclaré, datée et reliée à la ligne d’annexe par identifiant stable.

[Choix d’auteur] Règle de citation validée par Cyprien : plutôt que citer le dépôt ou le site web d’un langage pour porter une revendication, citer son standard ou sa norme le cas échéant, ou son article scientifique de référence. Le dépôt et le site gardent un rôle distinct, établir l’état d’une implémentation à une date pour un benchmark, sans établir une propriété du langage.

[Fait documenté] Étiquettes de lecture : fait documenté pour une trace ou une source vérifiée, déclaration d’auteur pour la généalogie énoncée par Cyprien sans trace documentaire, inférence pour une lecture ou une extrapolation, choix d’auteur pour un arbitrage qui lui revient. Un trait étiqueté hypothèse dans les sources reste une proposition de lecture à valider, jamais une filiation établie.

## 2. Protocole de sélection et d’individuation

[Fait documenté] Périmètre du pilote corrigé : les 65 noms déclarés par Cyprien, recomptés nom par nom, Perl 5 et Raku comptés comme entités distinctes, SPARKQL lu comme SPARQL avec graphie d’origine signalée, Cipher corrigé en Cypher par Cyprien, plus les 8 entités de la filiation APL et Simula intégrées par la correction du 27 décembre 2026, Perl 6 remplacé par Perl 5 dans les 65 noms, soit 74 entités. Répartition des statuts de trace : 20 noms en prose de spec, 21 noms hors spec seulement, Perl 5 tracé par Perl 5.26 heredoc dans le wiki, 33 noms en déclaration seule, Kap et Simula sans trace dans spec ni wiki.

[Choix d’auteur] Individuation : l’entité codée est versionnée quand la garantie change selon la version, le dialecte, la bibliothèque ou le runtime, la version faisant partie de l’entité et non d’un commentaire. Le prototype mémoire le montre par 23 cellules dépendantes de version ou de régime sur 96.

[Fait documenté] Statuts de trace : spec-prose pour une mention en prose sous spec/Spec/ hors figures générées, hors-spec-seulement pour une trace dans wiki/, theoretical-projects/ ou le markdown racine, déclaration-seule pour un nom déclaré par Cyprien sans trace trouvée dans le périmètre lu. Agda et Erlang sont classés hors spec seulement parce que leur présence en spec tient à une clé de citation ou à une expansion, et WebAssembly Text Format est en spec-prose par le sigle WAT, trace faible signalée.

### Classification à facettes

[Choix d’auteur] Chaque entité reçoit des valeurs multiples sur six facettes indépendantes, et aucune facette ne se déduit d’une autre. La filiation historique dit la descendance attestée ou déclarée, List processing, Array processing, Simula, text processing et autres descendances, sans filiation acteur ni parallèle. La couche dit où le trait cherché touche K7PL, L1, L2, L3 ou transverse, plusieurs valeurs possibles. La feature dit les familles de constituants concernées parmi les 14 familles de la section 5, plusieurs valeurs possibles. Le design dit le régime de conception concerné, lecture et notation, types et grades, effets, sessions, déductif et requête, compilation, expression bas niveau, tableaux, objets, contraintes ou embarquement, plusieurs valeurs possibles. Le modèle mémoire dit le régime du langage source quand il est attesté, GC, comptage de références, régions, linéaire ou unicité, capacités, arènes, manuel, mémoire linéaire ou inconnu, le biais GC ou RC étant nommé dans la cellule de matrice quand il affecte la comparaison. Le statut de trace et le niveau de preuve restent ceux du protocole, inchangés par la restructuration. Une valeur inconnu est une valeur explicite, jamais un blanc à remplir par connaissance générale.

[Fait documenté] Exemples de lecture à facettes : LFE a pour filiation List processing, pour couche L2, pour features macros et lecture, acteurs et jonctions et résilience, pour design lecture et notation et macros, et pour modèle mémoire GC par processus sur BEAM, l’implémentation BEAM ne créant aucune filiation. Erlang et Elixir portent la même implémentation BEAM sans partager la filiation Lisp de LFE. RTL de GCC et WebAssembly Text Format partagent le design expression bas niveau et la couche L1 sans partager de filiation, RTL relevant des représentations intermédiaires de compilateur et WAT de WebAssembly.

### Échelle de codage en quatre champs

| Champ | Valeurs | Définition opératoire |
|---|---|---|
| Couverture | couvert | Le mécanisme du constituant est présent dans le langage ou sa bibliothèque normative, dans le périmètre sourcé, avec des garanties comparables sur la dimension codée. |
| Couverture | partiel | Mécanisme adjacent, optionnel, de bibliothèque, limité à une dimension du constituant, ou présent sous un régime qui change la garantie. |
| Couverture | absent vérifié | Absent du périmètre sourcé ou contraire au modèle documenté, absence lue dans la source de référence et non déduite d’un silence de recherche. |
| Couverture | inconnu | Hors échelle : la source de référence retenue ne permet pas de coder sous la règle de citation, cas de Carp et de plusieurs cellules de Chapel dans le prototype. |
| Couverture | non applicable | Hors échelle : le constituant ne se pose pas dans le modèle du langage, à distinguer d’une absence qui engage une comparaison. |
| Relation typée | descendance attestée, influence déclarée, parenté de mécanisme, comparaison, rejet explicite, contraste, contemporanéité | Relation de la cellule ou de l’arête à K7PL, codée séparément de la couverture, car un trait présent peut n’avoir rien transmis et un trait rejeté peut avoir décidé une forme. |
| Preuve graduée | norme, article ou livre de référence, manuel officiel versionné, spécification communautaire ou d’auteur étiquetée, déclaration d’auteur seule | Niveau de la source qui porte la revendication, selon la règle norme ou article, chaque niveau inférieur étant nommé comme tel. |
| Note d’écart | texte court | Ce que la cellule ne dit pas : version, régime, lieu du mécanisme, biais GC ou RC, écart de garantie avec K7PL. |

[Fait documenté] Interdiction d’agrégation en score : la couverture est une échelle ordinale, comptes, médianes et implications sont licites, moyennes de couverture et classement des langages par score global ne le sont pas. Les conjonctions codées comme lignes à part entière interdisent en outre d’additionner des couverts partiels pour fabriquer une couverture de la conjonction.

[Inférence] Socle formel retenu dans la structure validée : registre de relations typées avec provenance comme source unique, modèle de traits pour la granularité des constituants et la sémantique de partiel, contexte formel à valeurs multiples rendant la matrice calculable, vues dérivées étiquetées objet, vue ou illustration. Aucune méthode seule ne structure l’annexe, qui croise matrice de couverture, graphe de relations et traçabilité.

## 3. Registre des entités

[Fait documenté] Tableau complet des 74 entités, 65 noms déclarés corrigés Perl 5 à la place de Perl 6, 8 entités de la filiation APL et Simula, facettes définies en section 2, statut repris des sources, référence normative ou scientifique inscrite seulement quand elle est établie, mention à établir ou source d’auteur étiquetée dans les autres cas, sans référence inventée.

| Entité | Filiation historique | Couches K7PL | Features, familles de constituants | Design | Modèle mémoire du langage source | Statut de trace | Référence normative ou scientifique de référence |
|---|---|---|---|---|---|---|---|
| SNOBOL | Text processing | L2 | Macros et lecture | lecture et notation, motifs | inconnu | hors-spec-seulement | à établir |
| Icon | Text processing | L2 | Macros et lecture, Effets | lecture et notation, motifs | inconnu | hors-spec-seulement | à établir |
| Unicon | Text processing | L2 | Macros et lecture | lecture et notation, motifs | inconnu | hors-spec-seulement | à établir |
| Tcl | Text processing | L2 | Macros et lecture | lecture et notation, embarquement | inconnu | hors-spec-seulement | à établir |
| Rebol | Text processing | L2 | Macros et lecture | lecture et notation, DSL | inconnu | hors-spec-seulement | à établir |
| Perl 5 | Text processing | L2 | Macros et lecture | lecture et notation, motifs | inconnu | hors-spec-seulement | Christiansen, brian d foy, Wall et Orwant, Programming Perl, 4e édition, O’Reilly, 2012, ISBN 978-0-596-00492-7, livre de référence couvrant Perl 5.14, aucune norme |
| Raku | Text processing | L2, L3 | Macros et lecture, Types et contraintes | lecture et notation, motifs | inconnu | hors-spec-seulement | à établir |
| Red, couche haute et Red/System (identité tranchée par Cyprien, stratification restante) | Text processing, Rebol | L1, L2 | Architecture et couches, Macros et lecture | lecture et notation, DSL, expression bas niveau | inconnu | déclaration-seule | Balbaert 2018, ISBN 9781789130706 ; spécification Red/System d’auteur étiquetée exception |
| Oberon | Modula-2, systèmes | transverse | Architecture et couches, Mémoire | compilation, système | GC | hors-spec-seulement | Wirth 1988, DOI 10.1002/spe.4380180707 ; Project Oberon, ISBN 0-201-54428-8 |
| Prolog | Logique | L2, L3 | Déductif, Types et contraintes | déductif et requête | inconnu | déclaration-seule | à établir |
| Gerbil | List processing, Scheme | L2 | Macros et lecture | lecture et notation, macros | GC | spec-prose | à établir |
| Gambit Scheme | List processing, Scheme | L1, L2 | Macros et lecture, Compilation, Effets | macros, compilation | GC | déclaration-seule | à établir |
| Ada | Pascal, systèmes | L1, L2 | Types et contraintes, Mémoire, Acteurs et jonctions | types et grades, système | manuel, pools, GC non requis | hors-spec-seulement | ISO/IEC 8652:2023 |
| Agda | Types dépendants | L1, L2, L3 | Types et contraintes, Sémantique | types et grades, preuve | inconnu | hors-spec-seulement | à établir |
| Forth | Concaténatif | L3, L1 | Macros et lecture, Mémoire | lecture et notation, pile | manuel, inconnu | spec-prose | à établir |
| Forsp | Concaténatif, List processing | L2, L3 | Macros et lecture, Sémantique | lecture et notation, pile | inconnu | déclaration-seule | à établir |
| Fortran | Tableaux, numérique | L3, L1 | Macros et lecture, Compilation | tableaux, compilation | inconnu | déclaration-seule | à établir |
| Julia | Tableaux, numérique | L2, L3 | Macros et lecture, Compilation | tableaux, métaprogrammation | GC | hors-spec-seulement | à établir |
| Chapel | PGAS, HPCS | L1, L3 | Acteurs et jonctions, Mémoire | tableaux, distribution, implémentation parallèle | inconnu | déclaration-seule | Chamberlain, Callahan et Zima 2007, DOI 10.1177/1094342007078442 |
| Eiffel | Objets, Simula par les objets | L2 | Types et contraintes, Acteurs et jonctions | objets, contrats, sessions | GC | déclaration-seule | ISO/IEC 25436:2006 ; SCOOP, DOI 10.1049/ip-sen:20030992 |
| REXX | Text processing | L2 | Macros et lecture | lecture et notation, motifs | inconnu | déclaration-seule | à établir |
| AWK | Text processing | L2 | Macros et lecture | lecture et notation, motifs | inconnu | déclaration-seule | à établir |
| ed / sed | Text processing, Unix | L2 | Macros et lecture | lecture et notation, motifs | inconnu | déclaration-seule | ed et sed, IEEE Std 1003.1-2024, norme POSIX |
| JQ | DSL, données | L2, L3 | Macros et lecture, Déductif | déductif et requête, DSL | inconnu | hors-spec-seulement | à établir |
| Elisp | List processing, Lisp | L2 | Macros et lecture, Résilience | lecture et notation, macros, environnement | GC | hors-spec-seulement | à établir |
| Factor | Concaténatif, Forth et Joy | L3 | Macros et lecture, Types et contraintes | lecture et notation, pile | inconnu | spec-prose | à établir |
| Go | CSP, Alef et Limbo | L1, L2 | Acteurs et jonctions, Mémoire | concurrence en implémentation, compilation | GC | hors-spec-seulement | à établir |
| Zig | Systèmes, C | L1 | Mémoire, Compilation | expression bas niveau, compilation | manuel, allocateurs explicites | hors-spec-seulement | Rios 2025, ISBN 9781835085127, ouvrage daté et versionné |
| Nim | Systèmes | L1, L2 | Macros et lecture, Mémoire | macros, compilation | comptage de références, ARC et ORC | déclaration-seule | à établir |
| Rust | Systèmes, types linéaires et ML | L1, transverse | Mémoire, Types et contraintes | types et grades, expression bas niveau | propriété, comptage optionnel, manuel sous unsafe | spec-prose | RustBelt, DOI 10.1145/3158154 ; modèle relaxé, DOI 10.1145/3371102 |
| Joy | Concaténatif | L3 | Macros et lecture | lecture et notation, pile | inconnu | déclaration-seule | à établir |
| Alef | CSP, Plan 9 | L1, L2 | Sessions, Acteurs et jonctions | sessions, concurrence en implémentation | inconnu | déclaration-seule | à établir |
| Erlang | Prolog à l’origine, télécom | L2 | Acteurs et jonctions, Résilience, Mémoire | acteurs et supervision en implémentation BEAM | GC par processus | hors-spec-seulement | Armstrong 2007, DOI 10.1145/1238844.1238850 |
| Elixir | Erlang, BEAM | L2 | Macros et lecture, Acteurs et jonctions, Résilience | macros, acteurs en implémentation BEAM | GC par processus, BEAM | déclaration-seule | à établir |
| LFE | List processing, Lisp | L2 | Macros et lecture, Acteurs et jonctions, Résilience | lecture et notation, macros, implémentation BEAM | GC par processus, BEAM | spec-prose | à établir |
| MultiLisp | List processing, Scheme | L2 | Effets, Acteurs et jonctions | macros, futures en implémentation | inconnu | déclaration-seule | à établir |
| Pony | Capacités de référence | L1, L2 | Mémoire, Acteurs et jonctions, Types et contraintes | types et grades, capacités, acteurs en implémentation | GC par acteur, comptage dans ORCA, capacités | spec-prose | ORCA, DOI 10.1145/3133896 ; Deny Capabilities, DOI 10.1145/2824815.2824816 |
| CLAIRE de Caseau (identité tranchée par Cyprien, version précise restante) | LAURE, Smalltalk, Lisp et ML | L2, L3 | Déductif, Résilience | déductif et requête, règles | inconnu | déclaration-seule | Caseau, Josset et Laburthe 2002, DOI 10.1017/S1471068401001363 |
| Oz (identité tranchée par Cyprien, périmètre Mozart restant) | Contraintes, flot de données | L2 | Types et contraintes, Acteurs et jonctions | contraintes, sessions | inconnu | hors-spec-seulement | Van Roy et Haridi 2004, ISBN 0-262-22069-5 |
| Racket | List processing, Scheme | L2 | Macros et lecture | lecture et notation, macros, DSL | GC | spec-prose | à établir |
| WebAssembly Text Format | WebAssembly | L1 | Compilation, Mémoire, Macros et lecture | expression bas niveau, compilation | mémoire linéaire manuelle | spec-prose | à établir |
| Analytica de Lumina (identité tranchée par Cyprien) | Tableaux, diagrammes d’influence | L3 | Macros et lecture, Déductif | tableaux, DSL | inconnu | déclaration-seule | Morgan et Henrion 1990, chapitre 10, ISBN 9780521365420 |
| Ballerina | Intégration, services | L2 | Sessions, Résilience | sessions, DSL | inconnu | déclaration-seule | à établir |
| Verilisp | List processing, Common Lisp | L2, L1 | Macros et lecture, Compilation | macros, expression bas niveau | inconnu | déclaration-seule | à établir |
| RTL de GCC (incarnation tranchée par Cyprien) | Représentations intermédiaires de compilateur | L1 | Compilation, Sémantique | expression bas niveau, compilation | registres, non applicable comme tas | déclaration-seule | GCC Internals, chapitre RTL Representation, manuel versionné, documentation GCC 11.2.0 vérifiée dans la source |
| Datalog | Logique, Prolog | L3, L1 | Déductif | déductif et requête | inconnu | spec-prose | à établir |
| SQL | Relationnel | L2, L3 | Macros et lecture, Déductif | déductif et requête, lecture et notation | inconnu | spec-prose | à établir |
| Cypher (graphie Cipher corrigée par Cyprien) | Requête de graphe | L3 | Déductif | déductif et requête | inconnu | déclaration-seule | Cypher, ISO/IEC 39075:2024 GQL par procuration, openCypher version 9 en spécification communautaire |
| SPARQL | RDF, requête | L3 | Déductif | déductif et requête | inconnu | déclaration-seule | à établir |
| ECL de HPCC Systems (identité tranchée par Cyprien) | HPCC, flux de données | L2, L3 | Déductif, Compilation | déductif et requête, compilation | inconnu | déclaration-seule | ECL Language Reference HPCC Systems version 9.4.4-1, manuel officiel versionné |
| Curry | Fonctionnel-logique, Haskell | L2, L3 | Déductif, Types et contraintes | déductif et requête, types et grades | inconnu | déclaration-seule | à établir |
| Idris | Types dépendants, Agda | L1, L2, L3 | Grades et modes, Types et contraintes | types et grades | inconnu | spec-prose | à établir |
| Logo | List processing, Lisp | L2 | Macros et lecture | lecture et notation, interface | inconnu | déclaration-seule | à établir |
| Dylan | Objets, CLOS et Scheme | L2 | Types et contraintes, Macros et lecture | objets, types et grades | inconnu | déclaration-seule | à établir |
| Tea de Jorge Nunes (identité tranchée par Cyprien) | Scheme, Tcl et Java | L2 | Macros et lecture | lecture et notation, embarquement | inconnu | déclaration-seule | Livre blanc PDM&FC 2000, source faible non vérifiée en primaire, aucun standard ni article |
| F# | ML, OCaml | L2, L3 | Macros et lecture, Effets | types et grades, effets | GC, .NET | spec-prose | à établir |
| OCaml | ML, Caml | transverse | Grades et modes, Mémoire, Types et contraintes | types et grades, modes | GC | spec-prose | Retrofitting Parallelism onto OCaml, DOI 10.1145/3408995 ; Bounding Data Races, DOI 10.1145/3192366.3192421 |
| Standard ML | ML | transverse | Types et contraintes, Architecture et couches | types et grades, modules | inconnu | spec-prose | à établir |
| Ruby | Objets, Smalltalk, Perl et Lisp | L2 | Macros et lecture | lecture et notation, objets | GC | spec-prose | à établir |
| Scala | ML, Haskell, objets | L2 | Types et contraintes, Effets | types et grades, effets | GC, JVM | déclaration-seule | à établir |
| Swift | Objective-C, systèmes | L1, L2 | Mémoire, Macros et lecture, Acteurs et jonctions | types et grades, expression bas niveau | comptage de références, ARC | hors-spec-seulement | à établir |
| Lua | DSL embarquable | L2 | Macros et lecture | lecture et notation, embarquement | GC | hors-spec-seulement | à établir |
| TRAC | Text processing | L2 | Macros et lecture | lecture et notation, motifs | inconnu | déclaration-seule | à établir |
| Janus concurrent par contraintes (identité tranchée par Cyprien, la ligne source visait le Janus réversible) | Contraintes concurrentes | L1, L2 | Résilience, Sessions | contraintes, rejeu | inconnu | déclaration-seule | Saraswat, Kahn et Levy 1990, ISBN des actes 0-262-54058-4 ; Kahn et Saraswat 1990, DOI 10.1145/97945.97955 |
| Soufflé | Logique, Datalog | L3 | Déductif, Compilation | déductif et requête, compilation | inconnu | déclaration-seule | à établir |
| APL | Array processing | L3 | Macros et lecture | lecture et notation, tableaux | inconnu | spec-prose | ISO 8485:1989 et ISO/IEC 13751:2001, confirmées en 2024 au stade 90.93 ; Iverson, A Programming Language, Wiley, 1962, ISBN 0-471-43014-5 ; Notation as a tool of thought, DOI 10.1145/358896.358899 |
| APL2 | Array processing | L3 | Macros et lecture | lecture et notation, tableaux | inconnu | spec-prose | Brown et Crowder 1991, DOI 10.1147/sj.304.0433 ; Brown, Pakin et Polivka, APL2 at a Glance, 1988, ISBN 0-13-038670-7 ; manuel IBM SX26-3851-02, aucune norme propre |
| BQN | Array processing, APL et J | L3 | Macros et lecture | lecture et notation, tableaux | inconnu | spec-prose | Hoekstra 2022, DOI 10.1145/3520306.3534504, article tiers sur les combinateurs ; spécification d’auteur de Lochbaum non versionnée, étiquetée, aucun article définissant le langage |
| FIXAPL | Array processing, APL, BQN et Uiua | L3 | Macros et lecture | lecture et notation, tableaux | inconnu | spec-prose | Aucune norme ni article repérés ; README d’auteur du dépôt, commit 9546e7b4a2d74e3adcffb77969597ad3919dd799, source étiquetée exclue pour porter une revendication |
| Uiua | Array processing, APL et BQN | L3 | Macros et lecture | lecture et notation, tableaux | inconnu | spec-prose | Aucune norme ni article repérés ; documentation d’auteur versionnée, version 0.18.0 du 5 février 2026, langage déclaré non stable |
| Kap | Array processing, APL | L3 | Macros et lecture | lecture et notation, tableaux | inconnu | déclaration-seule | Aucune norme ni article repérés ; billet d’auteur de Mårtenson du 5 juin 2020, page de référence non contrôlée, accès refusé lors de la vérification |
| J | Array processing, SHARP APL | L3 | Macros et lecture | lecture et notation, tableaux | inconnu | hors-spec-seulement | Hui, Iverson, McDonnell et Whitney 1990, DOI 10.1145/97808.97845 ; Hui et Kromberg 2020, DOI 10.1145/3386319 |
| K, langage de tableaux | Array processing, SHARP APL | L3 | Macros et lecture | lecture et notation, tableaux | inconnu | hors-spec-seulement | Whitney, K, Vector 10(1), 1993, ISSN 0955-1433, aucun DOI, évaluation par les pairs non établie ; Hui et Kromberg 2020, DOI 10.1145/3386319, pour la filiation |
| Simula | Simula | L2 | Acteurs et jonctions, Sessions, Résilience | objets, coroutines, simulation | inconnu | déclaration-seule | Dahl et Nygaard, SIMULA, an ALGOL-based simulation language, Communications of the ACM 9(9), 1966, p. 671-678, DOI 10.1145/365813.365819 ; Dahl, Myhrhaug et Nygaard, SIMULA 67 Common Base Language, Norwegian Computing Center, 1968, rapport de définition ; Nygaard et Dahl 1978, DOI 10.1145/960118.808391 |

[Fait documenté] Sur les onze entités dont la référence a été recherchée en propre, trois disposent d’une norme citable, ed et sed par POSIX et Cypher par procuration via GQL ISO, cinq d’un article ou livre de référence vérifié, Claire, Janus, Oz, Analytica et ECL par manuel versionné faute de mieux, trois restent sans standard ni article au sens strict, Tea, Red et RTL, à étiqueter comme tels.

[Fait documenté] Filiation APL, références : trois références pleines au sens de la règle de Cyprien, APL par normes ISO et articles d’Iverson, APL2 et J par articles à DOI, deux couvertures partielles, BQN par article tiers sur les combinateurs et K par article d’association sans DOI, trois entités sans norme ni article repérés, Uiua, Kap et FIXAPL, dont les meilleures sources restent documentation d’auteur versionnée, écrit d’auteur daté et README de dépôt, chacune étiquetée. Les absences d’article résultent de recherches par titre, auteur et Crossref sans preuve d’inexistence exhaustive, et les textes complets payants des normes ISO n’ont pas été consultés.

## 4. Registre des relations

[Choix d’auteur] Types de relations du socle fermé candidat : descendance historique attestée, influence déclarée par l’auteur, parenté de mécanisme, comparaison, rejet explicite, contraste, contemporanéité. Confondre ces relations convertit une ressemblance en ancêtre et une déclaration rétrospective en preuve de transmission.

### Influences déclarées vers K7PL

[Déclaration d’auteur] Les 65 noms déclarés du registre des entités portent une relation d’influence déclarée vers K7PL, les 8 entités de la filiation APL portent les relations mécanisme par mécanisme du tableau dédié ci-dessous, et Simula porte une relation d’influence déclarée sans trace, les grandes filiations historiques List processing, Array processing, Simula et text processing structurant la facette filiation de ce registre selon la déclaration de Cyprien du 27 décembre 2026, acteur et parallèle y valant feature ou implémentation et jamais filiation, avec le statut de trace de chaque ligne comme force de preuve documentaire et le trait cherché comme hypothèse quand la source l’étiquette ainsi. Le tableau ci-dessous reprend le trait et la couche tels que classés dans la source, sans les promouvoir.

| Source | Relation | Cible | Trait ou mécanisme cherché, étiqueté dans la source | Couche K7PL | Preuve de trace |
|---|---|---|---|---|---|
| SNOBOL | influence déclarée | K7PL | trace : inspiration chaînes et texte, absence d'échappement et deux sortes de guillemets, aucune règle reprise énoncée (07, fiche SNOBOL) | C2 lecture, R-expressions | hors-spec-seulement ; wiki/research.md:547 littéraux SNOBOL4 ; wiki/questions.md:563 option sans échappement |
| Icon | influence déclarée | K7PL | trace : inspiration texte, échappements et continuation, référence dite non vérifiée (07, fiche Icon) ; hypothèse : échec comme contrôle et générateurs pour les motifs | C2, motifs et effets | hors-spec-seulement ; wiki/questions.md:561 échappements ; wiki/research.md:553 littéraux via référence Unicon |
| Unicon | influence déclarée | K7PL | trace : continuation de littéral par underscore et source documentaire pour Icon (07, fiche Unicon) | C2 lecture | hors-spec-seulement ; wiki/questions.md:576 continuation par underscore ; wiki/research.md:558 source Unicon Language Reference |
| Tcl | influence déclarée | K7PL | trace : échappements, substitutions entre guillemets, accolades et continuation par backslash (07, fiche Tcl) | C2 lecture et embarquement | hors-spec-seulement ; wiki/questions.md:575 continuation après backslash ; wiki/questions.md:977 échappements |
| Rebol | influence déclarée | K7PL | trace : littéral de chemin en pourcent et raffinements de fonction après le nom (07, fiche Rebol) | C2 lecture, littéraux qualifiés | hors-spec-seulement ; wiki/questions.md:1197 marque de chemin ; wiki/questions.md:2634 refinements |
| Perl 5 | influence déclarée | K7PL | trace : heredoc indenté Perl 5.26 <<~ comparé aux heredocs Raku ; hypothèse : expressions régulières, motifs et traitement de texte en flux pour R-expressions et lecture | C2 lecture, motifs | hors-spec-seulement ; wiki/questions.md:1048 Perl 5.26 heredoc ; wiki/research.md:860 Perl 5.26 <<~ |
| Raku | influence déclarée | K7PL | trace : citations Q et qq, heredocs, identifiants à apostrophes et traits d'union, intervalles et classes (07, fiche Raku) ; hypothèse : grammaires et jonctions pour motifs et acteurs | C2 lecture, C3 intervalles | hors-spec-seulement ; wiki/decisions.md:1425 chaîne brute ; wiki/questions.md:702 règle des identifiants |
| Red, couche haute et Red/System (identité tranchée par Cyprien, stratification restante) | influence déclarée | K7PL | hypothèse : dialectes Rebol plus descente vers un niveau système dans un même langage, écho des couches ; absence vérifiée hors spec (07, fiche Red) | C1 et C2, stratification | déclaration-seule ; aucune trace, déclaration d'auteur seule |
| Oberon | influence déclarée | K7PL | trace : contrepoint historique, cohérence et petite surface inspectable, sans confinement prouvé (07, fiche Oberon) | Transversal, environnement | hors-spec-seulement ; theoretical-projects/k7os/R8-operating-systems-comparison.md:369 langage et système ; même fichier:375 leçon de cohérence |
| Prolog | influence déclarée | K7PL | hypothèse : unification, variables logiques et recherche pour narrowing et complétion ; absence vérifiée, voisins Datalog et logique linéaire tracés (07, fiche Prolog) | C2 et C3, requête | déclaration-seule ; aucune trace, déclaration d'auteur seule |
| Gerbil | influence déclarée | K7PL | trace : un des trois Lisps modernes inspirant la syntaxe parenthésée de couche 2, sans mécanisme propre distingué (registre) | C2 | spec-prose ; spec/Spec/C5.lean:80 Lisp applicatif inspirant la couche 2 ; spec/CHANGELOG.md:28 documentation, périphérie non comptée comme prose de chapitre ; hors spec : wiki/references.json:3731 titre Gerbil Scheme, trace bibliographique |
| Gambit Scheme | influence déclarée | K7PL | hypothèse : compilation Scheme vers natif et continuations pour acteurs et effets ; absent de la prose de spec (registre, témoins extérieurs) | C2 vers C1 | déclaration-seule ; aucune trace, déclaration d'auteur seule |
| Ada | influence déclarée | K7PL | trace : types discrets, intervalles, énumérations, entiers modulaires et point fixe décimal (07, fiche Ada) | C1, types et concurrence | hors-spec-seulement ; wiki/questions.md:882 types modulaires ; wiki/questions.md:1503 intervalles et types discrets |
| Agda | influence déclarée | K7PL | trace : leçon des tailles partagées (registre) et, hors spec, arguments d'instance, trous typés et évaluation de couche 1 (07) | C1 à C3, types et preuve | hors-spec-seulement ; wiki/questions.md:1471 arguments d'instance ; wiki/assurance.md:612 motif de preuve graduée |
| Forth | influence déclarée | K7PL | trace : tradition héritée de la couche 3 (registre), effet de pile hors spec (07) | C3, C1 par la mémoire calculable | spec-prose ; spec/Spec/C4/LocalScale.lean:176 tradition tacite et concaténative de couche 3 ; hors spec : wiki/questions.md:3312 objet citant une formulation de chapitre 5 ; wiki/questions.md:3331 effet de pile dup et étoile |
| Forsp | influence déclarée | K7PL | hypothèse : jonction exacte pile, fermetures lexicales et CBPV, régime déjà retenu par K7PL selon le registre | C2 et C3 | déclaration-seule ; aucune trace, déclaration d'auteur seule |
| Fortran | influence déclarée | K7PL | hypothèse : tableaux denses, aliasing restreint et parallélisme de données pour la couche 3 et le natif | C3 et C1 | déclaration-seule ; aucune trace, déclaration d'auteur seule |
| Julia | influence déclarée | K7PL | trace : BigInt, kinds numériques et spécialisation (07, fiche Julia) | C3 numérique, C2 métaprogrammation | hors-spec-seulement ; wiki/questions.md:881 BigInt ; wiki/questions.md:2007 spécialisation évitée |
| Chapel | influence déclarée | K7PL | hypothèse : parallélisme global à espace d'adressage partitionné, domaines et distributions pour acteurs et tableaux | L1 et L3, features acteurs et jonctions et mémoire, distribution en implémentation | déclaration-seule ; aucune trace, déclaration d'auteur seule |
| Eiffel | influence déclarée | K7PL | hypothèse : contrats vérifiables et préconditions pour grades et effets, sans dispositif séparé | C2, interfaces | déclaration-seule ; aucune trace, déclaration d'auteur seule |
| REXX | influence déclarée | K7PL | hypothèse : parse par gabarit et langage de commande lisible pour la lecture et les littéraux | C2 lecture | déclaration-seule ; aucune trace, déclaration d'auteur seule |
| AWK | influence déclarée | K7PL | hypothèse : flux de lignes, champs et motifs comme modèle de traitement de texte en flux | C2, flux et motifs | déclaration-seule ; aucune trace, déclaration d'auteur seule |
| ed / sed | influence déclarée | K7PL | hypothèse : adresse par motif et édition comme calcul sur texte, ancêtre des R-expressions | C2 motifs | déclaration-seule ; aucune trace, déclaration d'auteur seule |
| JQ | influence déclarée | K7PL | trace : mention unique hors spec, sans mécanisme attaché (07, fiche jq) ; hypothèse : composition de filtres sur données semi-structurées | C3 données, C2 littéraux | hors-spec-seulement ; wiki/research.md:2623 convergence commande et requête avec Miller |
| Elisp | influence déclarée | K7PL | hypothèse : langage d'extension vivant, tampon comme donnée et rechargement à chaud pour la résilience d'environnement | C2, environnement | hors-spec-seulement ; wiki/questions.md:574 littéraux et saut de ligne ; wiki/research.md:574 syntaxe des chaînes |
| Factor | influence déclarée | K7PL | trace : tradition héritée de la couche 3 (registre) ; hors spec, effet de pile typé, dup à plusieurs résultats et if à trois entrées (07) | C3 | spec-prose ; spec/Spec/C4/LocalScale.lean:176 tradition Forth/Factor de couche 3 ; hors spec : wiki/questions.md:2910 déclaration d'effet de pile ; wiki/questions.md:3615 if à trois entrées |
| Go | influence déclarée | K7PL | trace : chaînes brutes, partage de code par forme GC, ordre d'initialisation et defer, options bornées ou écartées (07, fiche Go) | C1 et C2, concurrence | hors-spec-seulement ; wiki/questions.md:1034 chaînes brutes en backquotes ; wiki/questions.md:1960 GC shape stenciling |
| Zig | influence déclarée | K7PL | trace : contraste pour allocateurs explicites, chaînes et monomorphisation (07, fiche Zig) | C1 | hors-spec-seulement ; wiki/questions.md:920 entiers de largeur arbitraire ; wiki/questions.md:1931 allocateur explicite |
| Nim | influence déclarée | K7PL | hypothèse : macros typées vers natif et mémoire déterministe par RC, borne exacte du refus K7PL du RC | C1 et C2 | déclaration-seule ; aucune trace, déclaration d'auteur seule |
| Rust | influence déclarée | K7PL | trace : corpus de synthèse, sûreté mémoire, parallélisme et coût d'abstraction (registre, ensemble) | C1, transversal | spec-prose ; spec/Spec/C1/Postulates.lean:28 corpus de synthèse propriété et emprunt ; hors spec : theoretical-projects/k7os/R5-memory-borrowing-aliasing-separation-logic.md:21 système mémoire comparable ; theoretical-projects/k7os/R8-operating-systems-comparison.md:76 Tock et isolation par Rust |
| Joy | influence déclarée | K7PL | hypothèse : composition pure et quotations pour le tacite de couche 3, sans variables | C3 | déclaration-seule ; aucune trace, déclaration d'auteur seule |
| Alef | influence déclarée | K7PL | hypothèse : canaux typés et concurrence structurée au niveau système, sessions avant la lettre | C1 et C2, sessions | déclaration-seule ; aucune trace, déclaration d'auteur seule |
| Erlang | influence déclarée | K7PL | trace : nom par clé de LFE au registre ; hors spec, redémarrage au dernier état connu, send_after, grappes et livraison différée (07, ensemble) | L2, features acteurs et jonctions et résilience, implémentation BEAM | hors-spec-seulement ; wiki/questions.md:3796 gen_server ; wiki/questions.md:4153 send_after |
| Elixir | influence déclarée | K7PL | hypothèse : macros et outillage sur acteurs BEAM, supervision héritée d'OTP | L2, features macros et lecture et acteurs et jonctions, implémentation BEAM | déclaration-seule ; aucune trace, déclaration d'auteur seule |
| LFE | influence déclarée | K7PL | trace : un des trois Lisps modernes inspirant la syntaxe parenthésée de couche 2 (registre) | L2, feature macros et lecture, implémentation BEAM | spec-prose ; spec/Spec/C5.lean:80 Lisp applicatif inspirant la couche 2 ; spec/Spec/Refs/AcronymList.lean:98 sigle et expansion ; hors spec : wiki/references.json:5755 titre Lisp Flavored Erlang, trace bibliographique |
| MultiLisp | influence déclarée | K7PL | hypothèse : futures et parallélisme implicite dans un Lisp, ancêtre des effets de parallélisme gradués | L2, features effets et acteurs et jonctions, futures en implémentation | déclaration-seule ; aucune trace, déclaration d'auteur seule |
| Pony | influence déclarée | K7PL | trace : filiation explicite, zéro-copie et capacités prouvées (registre, ensemble) | L1 et L2, features mémoire et acteurs et jonctions | spec-prose ; spec/Spec/C4/ActorScale.lean:28 acteurs zéro-copie sans ramasse-miettes et capacités prouvées ; hors spec : wiki/calculi-foundations-roadmap.md:104 situer les capacités ; wiki/questions.md:3993 point d'entrée main |
| CLAIRE de Caseau (identité tranchée par Cyprien, version précise restante) | influence déclarée | K7PL | hypothèse : règles de production, ensembles de première classe et retour arrière par versions pour recherche et rejeu | C2 et C3, recherche | déclaration-seule ; aucune trace, déclaration d'auteur seule |
| Oz (identité tranchée par Cyprien, périmètre Mozart restant) | influence déclarée | K7PL | trace : contraste lexical seulement, verbosité de sa lambda (07, fiche Oz) ; hypothèse : espaces de calcul et contraintes pour isolation et recherche | C2, contraintes et isolation | hors-spec-seulement ; wiki/primitives.md:89 verbosité de la lambda et échec partiel |
| Racket | influence déclarée | K7PL | trace : modèle de séparation des phases et d'hygiène (registre) ; hors spec, here strings, modules en un fichier et macros à motifs (07) | C2 macros | spec-prose ; spec/Spec/C5/SpecialisedNotations.lean:93 séparation des phases et hygiène ; hors spec : wiki/questions.md:2094 define générique ; wiki/questions.md:1214 here strings |
| WebAssembly Text Format | influence déclarée | K7PL | hypothèse : cible à mémoire linéaire et validation de pile, lecture S-expression d'un format bas niveau | L1, design expression bas niveau | spec-prose ; spec/Spec/C4/MemoryModels.lean:189 mémoire linéaire WAT en tableau de régimes ; spec/Spec/Refs/AcronymList.lean:206 expansion WebAssembly Text sans Format ; hors spec : wiki/research.md:2496 WAT linear memory en tableau de correspondance |
| Analytica de Lumina (identité tranchée par Cyprien) | influence déclarée | K7PL | hypothèse : tableaux à dimensions nommées et propagation sur graphe de dépendances pour la couche 3 | C3 tableaux | déclaration-seule ; aucune trace, déclaration d'auteur seule |
| Ballerina | influence déclarée | K7PL | hypothèse : services, transactions et observabilité intégrés au langage pour la résilience distribuée | C2 services | déclaration-seule ; aucune trace, déclaration d'auteur seule |
| Verilisp | influence déclarée | K7PL | hypothèse : génération de matériel par macros, descente de couche 2 vers une cible à parallélisme spatial | C2 vers matériel | déclaration-seule ; aucune trace, déclaration d'auteur seule |
| RTL de GCC (incarnation tranchée par Cyprien) | influence déclarée | K7PL | hypothèse : transferts atomiques entre registres comme modèle de transition d'état bornée et de journal | L1, design expression bas niveau | déclaration-seule ; aucune trace, déclaration d'auteur seule |
| Datalog | influence déclarée | K7PL | trace : évaluation déductive sur semi-anneaux, borne non héritée, requête de référence (registre) ; négation stratifiée hors spec (07) | C3 requête | spec-prose ; spec/Spec/C7/CaseStudyIIIDeductiveEngineOnColumnarArenas.lean:35 requête du fragment positif ; spec/Spec/C4/SystemScale.lean:283 extension hors périmètre ; hors spec : wiki/calculi-foundations-roadmap.md:107 voisin direct à ancrer ; wiki/calculi-foundations-evidence-audit.md:55 tension de périmètre |
| SQL | influence déclarée | K7PL | trace : littéral qualifié d'un autre langage, paramètres jamais collés au texte, négations stratifiées (registre et 07) | C2 littéraux, C3 requête | spec-prose ; spec/Spec/C5/UniversalSExpressions.lean:293 premier littéral qualifié sql d'après le SQL standard ; spec/CHANGELOG.md:48 questionnaire, périphérie signalée ; hors spec : wiki/decisions.md:1131 littéral sql ; wiki/questions.md:1679 trous typés et idiome propre |
| Cypher (graphie Cipher corrigée par Cyprien) | influence déclarée | K7PL | hypothèse : motifs de graphe en art ASCII pour requêtes sur relations, si Cypher est bien le nom visé | C3 requête | déclaration-seule ; aucune trace, déclaration d'auteur seule |
| SPARQL | influence déclarée | K7PL | hypothèse : motifs de triplets, chemins de propriétés et fédération pour requêtes sur graphes ouverts | C3 requête | déclaration-seule ; aucune trace, déclaration d'auteur seule |
| ECL de HPCC Systems (identité tranchée par Cyprien) | influence déclarée | K7PL | hypothèse : selon l'identité, Lisp embarquable compilé en C, flux de données massif, ou programmation par contraintes | C2 ou C3 selon identité | déclaration-seule ; aucune trace, déclaration d'auteur seule |
| Curry | influence déclarée | K7PL | hypothèse : narrowing et variables libres pour complétion et refus expliqués, voisin du narrowing du registre | C2 et C3 | déclaration-seule ; aucune trace, déclaration d'auteur seule |
| Idris | influence déclarée | K7PL | trace : grades entrés dans le langage, annotation pervasive ou modale, vocabulaire de polarité (registre) | C1 à C3, grades | spec-prose ; spec/Spec/C3/GradedSystem.lean:168 grades et annotation pervasive ; spec/Spec/C4/LocalScale.lean:214 double nom de polarité ; hors spec : wiki/research.md:2618 trous typés ; wiki/research.md:1255 crochets d'idiome |
| Logo | influence déclarée | K7PL | hypothèse : langage d'apprentissage et géométrie de tortue comme interface, lecture simple sans prérequis | C2, interface | déclaration-seule ; aucune trace, déclaration d'auteur seule |
| Dylan | influence déclarée | K7PL | hypothèse : dispatch multiple typé et modules scellés pour optimisation sans perdre l'objet | C2 objets | déclaration-seule ; aucune trace, déclaration d'auteur seule |
| Tea de Jorge Nunes (identité tranchée par Cyprien) | influence déclarée | K7PL | hypothèse : fusion Scheme et Tcl embarquée, écho direct de la couche 2 et de la lecture Tcl | C2 embarquement | déclaration-seule ; aucune trace, déclaration d'auteur seule |
| F# | influence déclarée | K7PL | trace : précédent du délimiteur annonçant un régime, figure reprise pour annoncer un grade (registre) | C2 et C3, délimiteurs | spec-prose ; spec/Spec/C5/SpecialisedNotations.lean:198 async et délimiteur annonçant un régime ; même fichier:201 grade contre régime d'évaluation ; hors spec : wiki/questions.md:3522 active patterns ; wiki/primitives.md:95 fun abréviation |
| OCaml | influence déclarée | K7PL | trace : modes affinité, unicité et localité inférés et rétrocompatibles (registre, ensemble) | Transversal, modes | spec-prose ; spec/Spec/C3/GradedSystem.lean:164 trois axes de modes en production ; hors spec : wiki/primitives.md:308 mot des effets ; wiki/questions.md:2408 chaînes citées |
| Standard ML | influence déclarée | K7PL | trace : définition ayant omis la syntaxe complète, échec historique symétrique sur les interfaces (registre, ensemble) | Transversal, modules | spec-prose ; spec/Spec/C6/WhatTheSolverReturns.lean:97 signatures riches sans effets ; spec/Spec/C3/TermGrammar.lean:51 leçon de la Définition ; hors spec : wiki/research.md:1823 signatures sans effets ; wiki/questions.md:742 variable de type par apostrophe |
| Ruby | influence déclarée | K7PL | trace : étude d'exactitude chez les novices au registre ; hors spec, intervalles inclusifs et exclusifs (07) | C2 surface | spec-prose ; spec/Spec/C5/EmpiricalDiscussion.lean:26 étude empirique d'exactitude chez des novices ; hors spec : wiki/questions.md:1535 bornes inclusives ; wiki/research.md:1037 Range |
| Scala | influence déclarée | K7PL | hypothèse : types algébriques, implicites et effets par bibliothèques contre grades intégrés | C2, types et effets | déclaration-seule ; aucune trace, déclaration d'auteur seule |
| Swift | influence déclarée | K7PL | trace : chaînes brutes, triples guillemets, interpolation et spécialisation bornée par la visibilité (07, fiche Swift) | C1 et C2 | hors-spec-seulement ; wiki/questions.md:1030 chaînes brutes ; wiki/questions.md:2409 interpolation |
| Lua | influence déclarée | K7PL | trace : crochets longs sans échappements et premier saut de ligne retiré (07, fiche Lua) | C2 embarquement | hors-spec-seulement ; wiki/questions.md:1215 long brackets ; wiki/research.md:906 long literal |
| TRAC | influence déclarée | K7PL | hypothèse : macros de texte pures et réécriture comme ancêtre des macros de lecture écartées par K7PL | C2 lecture | déclaration-seule ; aucune trace, déclaration d'auteur seule |
| Janus concurrent par contraintes (identité tranchée par Cyprien, la ligne source visait le Janus réversible) | influence déclarée | K7PL | hypothèse : réversibilité et inversion locale pour rejeu, journal et exécution durable | C1 et C2, rejeu | déclaration-seule ; aucune trace, déclaration d'auteur seule |
| Soufflé | influence déclarée | K7PL | hypothèse : Datalog natif parallèle comme réalisation de la requête de couche 3, provenance des dérivations | C3 requête | déclaration-seule ; aucune trace, déclaration d'auteur seule |

| Simula | influence déclarée | K7PL | hypothèse : classes, objets, héritage, coroutines et simulation à événements discrets comme filiation Simula touchant les features acteurs et jonctions, sessions et résilience, trait à valider par Cyprien | L2, features acteurs et jonctions, sessions et résilience | déclaration-seule ; aucune trace dans spec ni wiki aux motifs essayés, déclaration d’auteur du 27 décembre 2026 |

### Filiation APL, influences mécanisme par mécanisme

[Déclaration d’auteur] La filiation APL a été largement étudiée à côté des Lisp, Scheme et Racket inclus, déclaration de Cyprien du 27 décembre 2026. [Fait documenté] Traces comptées en lignes git grep en mot entier sur spec et wiki à la tête 915c6d6c : APL 18, APL2 2, BQN 54, FIXAPL 36, Uiua 17, Kap 0, J 10 lignes curatées wiki, K 1, Iverson 3. La spec nomme en prose APL, APL2, BQN, FIXAPL, Uiua et Iverson, J et K vivent dans le wiki, Kap n’a aucune trace aux variantes essayées avec contrôle positif BQN, zéro de trace et non zéro de recherche.

| Source | Relation | Cible | Mécanisme attesté | Couche K7PL | Preuve de trace |
|---|---|---|---|---|---|
| APL | influence attestée | K7PL | Glyphes tacites et notation point-free hérités, ordre de lecture depuis la droite, rétrospective de vocabulaire, contraste de staticité | C3 | spec/Spec/C5.lean:71 ; spec/Spec/C5/SpecialisedNotations.lean:27, 54, 154 |
| APL2 | antécédent de méthode | K7PL | Cadre pour extensions futures posé avant le besoin, syntaxe tirée de ce cadre, mise en garde sur la dixième extension | transverse | spec/Spec/C1/GerminalAxiomatics.lean:27 |
| BQN | influence attestée et rejet de notation | K7PL | Choose repris en choose de couche 3, trains et modificateurs, glyphes de liaison ⟜ et ⊸ écartés en paire au profit de ↢ et ↣, ⊸ étant l’implication linéaire de Girard | C3, lecture | spec/Spec/C5/InPractice.lean:57 ; spec/Spec/C1/GlyphTable.lean:159-165 |
| FIXAPL | influence attestée | K7PL | Règle d’assemblage d’un train par arité de chaque mot et non par longueur, fork et atop, divergence préfixe K7PL contre infix FIXAPL sur les valeurs | C3 | spec/Spec/C5/UniversalSExpressions.lean:194 ; wiki/questions.md:3086-3108, 4083-4090 |
| Uiua | influence attestée et décision inverse | K7PL | Héritage tacite de couche 3, glyphes stockés et formateur réécrivant les noms en glyphes, décision inverse en K7PL qui stocke les noms et montre les glyphes | C3, lecture | spec/Spec/C5.lean:71 ; wiki/questions.md:377, 2575 |
| Kap | influence déclarée sans trace | K7PL | Étude déclarée par Cyprien, aucun mécanisme tracé dans spec ni wiki | C3 | déclaration d’auteur du 27 décembre 2026, zéro de trace vérifié |
| J | influence hors spec | K7PL | Agenda sélectionnant un verbe, modèle avec Choose du choose, trains de verbes, rang appliquant à chaque cellule, heredoc en collision de formes | C3, lecture | wiki/questions.md:2908, 3614-3624, 1881-1888, 1215-1217 |
| K, langage de tableaux | mention de tradition | K7PL | Mention unique dans la tradition APL/J/K/BQN/Uiua à explorer, homonyme du Framework K tenu distinct, aucun mécanisme propre tracé | C3 | wiki/research.md:2630 |
| Iverson | influence de conception | K7PL | Notation comme outil de pensée façonnant les opérations intellectuelles, thèse motivant les glyphes tacites sans démontrer leur supériorité ergonomique | C3 | spec/Spec/C5.lean:75 |

### Descendances et parentés entre langages sources

[Fait documenté] Parentés énoncées dans la colonne de parenté de la généalogie déclarée, au niveau de la descendance et de l’influence déclarée par les auteurs, sans citation primaire par ligne sauf identités ambiguës traitées dans les sources, ce qui suffit pour le pilote et ne suffit pas pour une revendication de filiation dans la spec.

| Entité | Parenté attestée dans la source |
|---|---|
| SNOBOL | Bell Labs, années 1960, SNOBOL4 pour les motifs de chaînes de première classe |
| Icon | Descendant direct de SNOBOL par Griswold, évaluation dirigée par le but et générateurs |
| Unicon | Extension orientée objet d'Icon, même lignée Griswold |
| Tcl | Ousterhout, langage embarquable où tout est chaîne, substitution uniforme |
| Rebol | Sassenrath, dialectes et valeurs typées par la forme lexicale, chemins et raffinements |
| Perl 5 | Wall, text processing, expressions régulières et heredocs, entité intégrée à la place de Perl 6 par correction de Cyprien |
| Raku | Entité distincte de Perl 5 dans ce registre, citations, heredocs, intervalles et classes, sans ligne Perl 6 retenue |
| Red, couche haute et Red/System (identité tranchée par Cyprien, stratification restante) | Descendant déclaré de Rebol, avec Red/System comme niveau bas proche de C |
| Oberon | Wirth, successeur de Modula-2, co-conception langage, compilateur et système Oberon |
| Prolog | Colmerauer et Roussel, résolution SLD, unification et retour arrière |
| Gerbil | Scheme applicatif construit sur Gambit, macros et modules |
| Gambit Scheme | Feeley, Scheme compilé vers C, continuations et fils légers |
| Ada | Commande du DoD américain, lignée Pascal, tâches, types à intervalles, profils restreints type Ravenscar |
| Agda | Norell, théorie des types de Martin-Löf, syntaxe proche de Haskell |
| Forth | Moore, pile de données, dictionnaire et compilation interactive |
| Forsp | Hybride déclaré Forth et Lisp, S-expressions, pile d'opérandes, appel par poussée de valeur inspiré de Levy |
| Fortran | Backus chez IBM, tableaux et boucles numériques, coarray dans les révisions récentes |
| Julia | MIT, dispatch multiple, spécialisation à la compilation juste à temps |
| Chapel | Cray, modèle PGAS issu du programme HPCS, locales et domaines de tableaux |
| Eiffel | Meyer, conception par contrat, assertions et héritage discipliné |
| REXX | Cowlishaw chez IBM, tout est chaîne, analyse par gabarits parse |
| AWK | Aho, Weinberger et Kernighan, motif et action sur enregistrements |
| ed / sed | Éditeur de ligne Unix de Thompson, expressions régulières dans la lignée QED |
| JQ | Dolan, filtres composables sur JSON, tuyaux et récursion structurelle |
| Elisp | Emacs Lisp, lignée Maclisp, langage d'extension d'Emacs, liaison dynamique historique puis lexicale optionnelle |
| Factor | Pestov, lignée Forth et Joy, quotations et effets de pile typés dans la documentation |
| Go | Google, Pike et Thompson, canaux dans la lignée CSP via Alef et Limbo de Plan 9 |
| Zig | Kelley, successeur affiché de C, allocateurs explicites et comptime |
| Nim | Rumpf, syntaxe proche de Python et Pascal, métaprogrammation, ARC et ORC par comptage de références |
| Rust | Mozilla, propriété et emprunt dans la lignée de Cyclone et des types linéaires, influences ML déclarées |
| Joy | von Thun, programmation fonctionnelle concaténative, quotations comme valeurs |
| Alef | Winterbottom, Plan 9, canaux CSP et fils, ancêtre de Limbo puis des canaux de Go |
| Erlang | Ericsson, acteurs et supervision, première implémentation en Prolog, machine BEAM |
| Elixir | Valim, syntaxe nouvelle sur la machine BEAM d'Erlang, macros hygiéniques |
| LFE | Virding, Lisp Flavoured Erlang, syntaxe Lisp sur la machine BEAM |
| MultiLisp | Halstead, Scheme parallèle, futures et parallélisme spéculatif |
| Pony | Capacités de référence et acteurs, preuve d'absence de courses de données |
| CLAIRE de Caseau (identité tranchée par Cyprien, version précise restante) | Caseau, successeur de LAURE, influences déclarées Smalltalk, Lisp et ML, règles et versions d'état |
| Oz (identité tranchée par Cyprien, périmètre Mozart restant) | Mozart, flot de données, variables logiques, contraintes et espaces de calcul |
| Racket | Lignée PLT Scheme, langages embarqués et séparation des phases |
| WebAssembly Text Format | Format texte de WebAssembly, S-expressions, mémoire linéaire et types de pile |
| Analytica de Lumina (identité tranchée par Cyprien) | Lumina, tableaux multidimensionnels indexés par dimensions nommées, diagrammes d'influence |
| Ballerina | WSO2, langage d'intégration, syntaxe alignée sur les diagrammes de séquence, services et flux |
| Verilisp | Système de macros Common Lisp générant du Verilog, frontal Lisp pour le matériel |
| RTL de GCC (incarnation tranchée par Cyprien) | Notation des transferts entre registres, ancêtre conceptuel des langages de description matérielle |
| Datalog | Descendant de Prolog sans symboles de fonction, évaluation par point fixe sur bases de faits |
| SQL | SEQUEL chez IBM sur le modèle relationnel de Codd, algèbre relationnelle déclarative |
| Cypher (graphie Cipher corrigée par Cyprien) | Identité incertaine, possiblement Cypher, langage de requête de graphe de propriétés de Neo4j, orthographe à valider par Cyprien |
| SPARQL | Recommandation W3C, motifs de triplets RDF et fédération |
| ECL de HPCC Systems (identité tranchée par Cyprien) | Identité incertaine entre Embeddable Common Lisp, ECL de HPCC Systems et ECLiPSe, à valider par Cyprien ; le registre nomme ECL parmi les Common Lisp absents de la spec |
| Curry | Langage fonctionnel-logique, narrowing, syntaxe proche de Haskell |
| Idris | Brady, types dépendants dans la lignée d'Agda, quantités d'usage dans Idris 2 |
| Logo | Papert, descendant de Lisp, tortue et apprentissage par exploration |
| Dylan | Apple, objets dans la lignée de CLOS, syntaxe proche de Scheme à l'origine puis algolique |
| Tea de Jorge Nunes (identité tranchée par Cyprien) | Identité probable, langage de script pour Java combinant Scheme, Tcl et Java selon ses auteurs, à valider par Cyprien |
| F# | Syme, descendant d'OCaml sur .NET, unités de mesure et expressions de calcul |
| OCaml | INRIA, lignée ML et Caml, modules et foncteurs, modes récents affinité et localité |
| Standard ML | Milner et Edinburgh, définition formelle, modules et signatures |
| Ruby | Matsumoto, influences déclarées Smalltalk, Perl et Lisp, tout objet et blocs |
| Scala | Odersky, fusion objet et fonctionnel sur JVM, lignée ML et Haskell, acteurs par bibliothèque Akka |
| Swift | Apple, successeur d'Objective-C, ARC par comptage de références, acteurs et envoi Sendable |
| Lua | PUC-Rio, tables comme structure unique, langage embarquable minimal |
| TRAC | Mooers, macro-langage de texte à évaluation par réécriture de chaînes |
| Janus concurrent par contraintes (identité tranchée par Cyprien, la ligne source visait le Janus réversible) | Langage impératif réversible, assertions locales rendant chaque pas inversible |
| Soufflé | Datalog compilé vers C++ parallèle, analyse de programmes à grande échelle, provenance |
| APL | Iverson, notation de tableaux devenue langage, normes ISO 8485:1989 et ISO/IEC 13751:2001 |
| APL2 | Extension IBM d’APL, tableaux imbriqués et opérateurs définis par l’utilisateur, descendance directe par extension selon Brown |
| BQN | Refonte déclarée d’un concept général d’APL, point de départ nominal A+, influence formatrice de J selon Lochbaum |
| FIXAPL | Influence déclarée d’APL, BQN et Uiua selon Lockwood, modèle de tableaux reposant sur BQN, arité fixe des fonctions |
| Uiua | Descendance déclarée d’APL, influence forte de BQN, modèle de tableaux plats à boîtes de SHARP APL et J |
| Kap | Dialecte APL déclaré par Mårtenson, cœur surtout APL sans compatibilité complète, conception largement de type APL2 selon source secondaire |
| J | Descendance de la branche SHARP APL selon Hui et Kromberg, dictionnaire d’Iverson en ASCII |
| K, langage de tableaux | Cousin de J descendu de la branche SHARP APL selon Hui et Kromberg, influence d’A+ et de Lisp attestée par Whitney, aucune arête J vers K ni K vers BQN retenue, convergence Group redécouverte |
| Simula | Dahl et Nygaard au Norwegian Computing Center, Simula I puis Simula 67, classes, sous-classes, procédures virtuelles, coroutines et simulation à événements discrets, filiation nommée par Cyprien sans trace dans le dépôt |

### Comparaisons et rejets explicites

| Relation | Termes | Contenu attesté | Preuve |
|---|---|---|---|
| comparaison déclarée | RTL de GCC contre WAT, format texte de WebAssembly | Représentations intermédiaires textuelles comparées par Cyprien, listes parenthésées héritées de Lisp côté GCC, S-expressions côté WebAssembly | déclaration d’auteur du 27 décembre 2026, références GCC Internals versionné et spécification WebAssembly version épinglée |
| rejet explicite | macros de lecture, tradition Lisp | Macros de lecture écartées, tradition Lisp structurante conservée par ailleurs | registre des langages invoqués et proposition d’annexe |
| rejet explicite | annotation pervasive face aux grades | Annotation pervasive écartée au profit des grades | proposition d’annexe, vue des rejets |
| rejet explicite | comptage de références comme régime général | Comptage écarté comme régime général, résidu éventuel mesuré par couche et régime de partage | registre des assertions, tension interne sur le comptage résiduel |
| rejet explicite | notation BQN | BQN en notation écartée, héritage des langages à tableaux conservé sous forme propre en couche 3 | registre des langages invoqués, chapitres 1 à 3 |
| contraste | Standard ML et Haskell, modules et effets | Témoins de l’échec symétrique modules et effets au chapitre 6 | registre des langages invoqués, chapitres 4 à 7 |
| rejet explicite | glyphes de liaison BQN ⟜ et ⊸ | Paire écartée, couple ↢ et ↣ retenu au seul coût de familiarité BQN, rejet de notation et non du mécanisme | spec/Spec/C1/GlyphTable.lean:159-165 |
| décision inverse | Uiua, glyphes stockés | Uiua stocke les glyphes, K7PL stocke les noms et l’éditeur montre les glyphes | wiki/questions.md:377, 2575 |
| contraste | APL, staticité de la syntaxe | Syntaxe d’une instruction pouvant différer après exécution en APL, staticité revendiquée en K7PL | spec/Spec/C5/SpecialisedNotations.lean:154 |

## 5. Constituants de K7PL

[Fait documenté] Grain retenu : 80 constituants en 14 familles, entre les 414 assertions trop fines et les trois axes trop grossiers, définitions sourcées dans la spec #352, statuts lus sans promotion, discriminant candidat issu du registre des assertions ou mention aucun pour une ligne descriptive. Familles : architecture et couches 5, grades et modes 6, types et contraintes 7, effets 6, sessions 5, acteurs et jonctions 7, temps 4, mémoire 8, déductif 4, sémantique 5, compilation 6, macros et lecture 9, résilience 5, conjonctions transverses 3.

### Architecture et couches

| Id | Constituant | Couche ou axe | Définition courte sourcée | Statut | Discriminant candidat | Nature |
|---|---|---|---|---|---|---|
| K7-ARC-01 | Jugement germinal Δ ⊢ t : A \| E | transverse | Un seul jugement porte ressources exigées, type et effets produits, avec condition de clôture. spec/Spec/C1/GerminalAxiomatics.lean:92 | définition posée | programmes refusés et coût de variation locale du grade (06 C1-C3 n°3) | conjonction |
| K7-ARC-02 | Sédimentation L3 cartésien, L2 affine, L1 linéaire | L3/L2/L1 | Trois restrictions d'un même calcul, du plus contraint au plus libre, non trois langages juxtaposés. spec/Spec/C1/GerminalAxiomatics.lean:820 | posé, transposition graduée ouverte | franchissements de fragment et accueil du refusé en couche inférieure (06 n°37, n°56) | conjonction |
| K7-ARC-03 | Polarité μF en L3, νF en L2, L1 ni l'un ni l'autre | L3/L2/L1 | La couche dit si l'on construit des valeurs finies ou si l'on observe des comportements coinductifs. spec/Spec/C1/GerminalAxiomatics.lean:900 | posé, productivité under-review | aucun discriminant direct du noyau, productivité mesurée en L2 | mécanisme |
| K7-ARC-04 | Valeurs et calculs séparés, CBPV gradué | transverse | Thunk et force séparent valeur et calcul effectueux sous gradation. spec/Spec/C1/GerminalAxiomatics.lean:558 | choix posé | coût des thunks et élimination dépendante, surtout preuve | mécanisme |
| K7-ARC-05 | Graphe de câblage acyclique et initialisation topologique | L2 système | Acteurs et canaux forment un graphe acyclique initialisé par ordre topologique. spec/Spec/C4/SystemScale.lean:247 | under-review, proofsketch | démarrage par rangs, absence d'attente circulaire à l'initialisation | mécanisme |
### Grades et modes

| Id | Constituant | Couche ou axe | Définition courte sourcée | Statut | Discriminant candidat | Nature |
|---|---|---|---|---|---|---|
| K7-GRD-01 | Semi-anneau de grades et substitution | transverse | Les grades se composent par addition et multiplication avec lois de substitution. spec/Spec/C3/GradedSystem.lean:328 | règles écrites | rejets et réécriture lors d'une variation de grade | mécanisme |
| K7-GRD-02 | Grade quadruplet usage, monotonie, confidentialité, budget | transverse | Quatre composantes ordonnées sur une même liaison, sous-typage mixte selon la composante. spec/Spec/C1/GerminalAxiomatics.lean:194 | état actuel, nombre ouvert sous conditions | variation locale mesurée en coût, rejets, réécriture | conjonction |
| K7-GRD-03 | Composition contextuelle ⊠ε | transverse | Composer deux contextes à travers un effet qui coûte du temps généralise l'addition ponctuelle. spec/Spec/C1/GerminalAxiomatics.lean:389 | définition partielle | aucun discriminant direct, lois à établir | mécanisme |
| K7-GRD-04 | Modes et zone comme mode, échange restreint | L1 surtout | Un mode porte algèbre, idéal de contraction et affaiblissement, la zone porte son ordre d'échange. spec/Spec/C3/GradedSystem.lean:117 | risque de recherche assumé | aucun, zone sans précédent construit | mécanisme |
| K7-GRD-05 | Modalités graduées, neuf instances | transverse | Un procédé unique de modalité graduée instancié en usage, temps, localité, phase et autres axes. spec/Spec/C2/AdjunctionsAndEnrichment.lean:113 | procédé posé, instances inégales | coercions et élisions observables par instance | mécanisme |
| K7-GRD-06 | Fenêtre comme grade, troncature coinductive | L2 | Toute fenêtre sur un objet coinductif est un grade connu à la compilation. spec/Spec/C2/AlgebrasCoalgebrasAndFixedPoints.lean:568 | proposed, proofsketch | borne mémoire d'une fenêtre de flux | mécanisme |
### Types et contraintes

| Id | Constituant | Couche ou axe | Définition courte sourcée | Statut | Discriminant candidat | Nature |
|---|---|---|---|---|---|---|
| K7-TYP-01 | Noyau effectif, constructeurs et règles de typage | transverse | Grammaires de termes et de types et règles qui définissent le fragment vérifiable. spec/Spec/C3/TypeGrammar.lean:42 | règles écrites, couverture partielle | préservation et progrès, preuve | mécanisme |
| K7-TYP-02 | Récursion primitive, copatrons, tailles, productivité | L3/L2 | Terminaison des calculs finis et productivité des flux par primitives distinguées. spec/Spec/C2/AlgebrasCoalgebrasAndFixedPoints.lean:69 | primitives distinguées | rejets de programmes non terminants ou non productifs | mécanisme |
| K7-TYP-03 | Raffinements de valeur {x : T \| p} par solveur | transverse | Des prédicats de valeur déchargés par théories dédiées, fragment T0 à délimiter. spec/Spec/C3/ValueConstraints.lean:78 | fragment non délimité | temps SMT, taux de décharge, effacement dans le binaire | mécanisme |
| K7-TYP-04 | Types liquides, narrowing contre solveur | transverse | Le partage entre raffinement local et solveur externe est assumé et tracé. spec/Spec/C3/ValueConstraints.lean:26 | partage assumé | coût comparé narrowing et solveur sur mêmes obligations | mécanisme |
| K7-TYP-05 | Dépendance pragmatique, tailles et indices effacés | transverse | Une dépendance restreinte aux tailles et indices, effacée à l'exécution. spec/Spec/C3/ValueConstraints.lean:34 | constructions adoptées | effacement vérifié dans l'artefact, accès bornés sans test | mécanisme |
| K7-TYP-06 | Roues arithmétiques et singularités | L3/L1 | Les singularités arithmétiques sont des valeurs encodées, non des exceptions. spec/Spec/C3/ValueConstraints.lean:332 | obligations de représentation ouvertes | tests différentiels de représentation bit à bit | mécanisme |
| K7-TYP-07 | Typestate comme automate de paramètres | L2/L1 | L'état d'un protocole local est un paramètre de type validé par unification, sans coût d'exécution. spec/Spec/C3/ValueConstraints.lean:120 | construction décrite | transitions refusées, coût nul à l'exécution | mécanisme |
### Effets

| Id | Constituant | Couche ou axe | Définition courte sourcée | Statut | Discriminant candidat | Nature |
|---|---|---|---|---|---|---|
| K7-EFF-01 | Effets algébriques, handler comme algèbre | L2 | Chaque opération observable est une algèbre initiale, chaque handler une algèbre, l'exécution un catamorphisme. spec/Spec/C1/GerminalAxiomatics.lean:264 | définition posée, ancrage borné | handlers sans indirection, inlining | mécanisme |
| K7-EFF-02 | Effets à portée réifiés en ressource | L2 | Un effet fonction de l'effet de son argument est réifié, au prix d'une perte de modularité nommée. spec/Spec/C1/GerminalAxiomatics.lean:278 | traduction avec perte nommée | modularité de l'élaboration, formes normales | mécanisme |
| K7-EFF-03 | Quantale d'effets, séquencement non commutatif | L2 | L'ordre des effets porte de l'information, composition sans empilement de monades. spec/Spec/C1/GerminalAxiomatics.lean:268 | séquencement posé | coût de composition de handlers | mécanisme |
| K7-EFF-04 | Loi distributive graduée coeffects et effets | transverse | L'interaction ressource et effet demande une loi distributive, non déductible de la juxtaposition. spec/Spec/C1/GerminalAxiomatics.lean:307 | nommée non posée | aucun, assertion sans discriminant en l'état | conjonction |
| K7-EFF-05 | Reprise comptée, continuations multiples exclues | L2 | Un handler peut intercepter, rejouer ou ignorer, la reprise étant comptée par les grades. spec/Spec/C1/GerminalAxiomatics.lean:292 | exclusion posée | coût et nombre de reprises bornés par le grade | mécanisme |
| K7-EFF-06 | Gestionnaire d'acteur pur | L2 | La transition d'un acteur est pure, les effets étant décrits et non exécutés dans le gestionnaire. spec/Spec/C3/OpenStructuresEffectsAndMetatheory.lean:27 | définition posée | rejeu déterministe d'un gestionnaire | conjonction |
### Sessions

| Id | Constituant | Couche ou axe | Définition courte sourcée | Statut | Discriminant candidat | Nature |
|---|---|---|---|---|---|---|
| K7-SES-01 | Sessions par implications linéaires, dualité | L2/L1 | Send et Recv duaux par retournement des arguments d'une implication linéaire emboîtée. spec/Spec/C3/ValueConstraints.lean:146 | dualité posée, préservation ouverte | latence d'émission, surtout preuve | mécanisme |
| K7-SES-02 | Absence de blocage par dualité et acyclicité | L2 système | Dualité, graphe d'attente acyclique et simulation ensemble excluent le blocage. spec/Spec/C3/ValueConstraints.lean:256 | under-review, prémisse non démontrée | attente circulaire en contrôle négatif | conjonction |
| K7-SES-03 | Sessions asynchrones, boîtes aux lettres bornées | L2 | Le régime asynchrone passe par des boîtes dont la borne mémoire est déclarée. spec/Spec/C3/ValueConstraints.lean:230 | construction décrite | borne mémoire des boîtes, débit des anneaux | mécanisme |
| K7-SES-04 | Partage de canal, délégation, multipartite | L2 | Partage et délégation de canal restent des extensions bornées du régime de base. spec/Spec/C3/GradedSystem.lean:432 | non tranché, multipartite hors périmètre | aucun discriminant du noyau | mécanisme |
| K7-SES-05 | Abandon, timeout, circuit breaker de session | L2/L1 | L'échec de protocole se traite dans le cadre, par abandon et coupe-circuit typés. spec/Spec/C3/ValueConstraints.lean:212 | transport en obligation | reprise après abandon, coût du coupe-circuit | mécanisme |
### Acteurs et jonctions

| Id | Constituant | Couche ou axe | Définition courte sourcée | Statut | Discriminant candidat | Nature |
|---|---|---|---|---|---|---|
| K7-ACT-01 | Acteur coalgèbre, état privé, comportement observable | L2 | Un acteur est une coalgèbre terminale dont l'état ne joue aucun rôle observable. spec/Spec/C4/ActorScale.lean:39 | bornes d'isolation sur #352 | isolation entre acteurs, démarrage | mécanisme |
| K7-ACT-02 | Acteur virtuel, gel, instantané, réactivation par rejeu | L2 système | Une adresse logique survit à l'instance, réactivée par instantané et rejeu des messages consignés. spec/Spec/C4/SystemScale.lean:70 | choix de réalisation | temps de réactivation, perte de travail | conjonction |
| K7-ACT-03 | Motifs de jonction, réception jointe atomique | L2 | Plusieurs messages se consomment atomiquement selon un motif à couverture vérifiée. spec/Spec/C4/SystemScale.lean:449 | under-review, proofsketch | atomicité de jonction, coût d'appariement | mécanisme |
| K7-ACT-04 | Ordonnanceur, équité, famine | L2 système | Le progrès des acteurs dépend d'hypothèses d'équité explicites, non du seul typage. spec/Spec/C4/SystemScale.lean:346 | progrès global non déduit | famine en contrôle négatif, équité faible et forte | mécanisme |
| K7-ACT-05 | Annulation contre commit | L2 | La course entre annulation et publication est tranchée atomiquement. spec/Spec/C4/SystemScale.lean:562 | modélisé, contrôles négatifs | publication après acquittement en contrôle | mécanisme |
| K7-ACT-06 | Parallélisme en ordre partiel, jonction précoce exclue | L2/L1 | L'exécution parallèle s'observe en ordre partiel, sans mutex sur le chemin nominal. spec/Spec/C4/OperationalSemantics.lean:27 | sémantique écrite | scalabilité, déterminisme observationnel | mécanisme |
| K7-ACT-07 | Anneaux SPSC et pipeline réactif sous révocation | L1 | Un anneau par couple émetteur et boîte, patch réactif préparé après révocation refusé. spec/Spec/C4/SystemScale.lean:538 | réalisation candidate | débit SPSC, écrasement non lu en contrôle | mécanisme |
### Temps

| Id | Constituant | Couche ou axe | Définition courte sourcée | Statut | Discriminant candidat | Nature |
|---|---|---|---|---|---|---|
| K7-TMP-01 | Modalités temporelles délai, permanence, éventualité | transverse | Trois modalités sur l'ordre linéaire des pas, sans temps continu. spec/Spec/C3/TypingRules.lean:499 | correspondance de forme | aucun discriminant direct des modalités | mécanisme |
| K7-TMP-02 | Débit comme calendrier déclaré dans le type | L2 | Le débit est un calendrier déclaré, non une grandeur mesurée après coup. spec/Spec/C4/SystemScale.lean:677 | sémantique temporisée à écrire | débit tenu contre calendrier déclaré | mécanisme |
| K7-TMP-03 | Latence When, attente séparée du coût | L2 | La latence d'attente environnementale reste observable séparément du coût d'exécution. spec/Spec/C4/OperationalSemantics.lean:145 | contrat écrit | latence de pipeline, attente contre coût | mécanisme |
| K7-TMP-04 | Budget travail et profondeur, compte de ressource | transverse | Le coût se compte en travail et profondeur reproductibles, jamais en délai. spec/Spec/C2/ExponentialComonadAndFragments.lean:221 | construction sous hypothèses | compte de ressource reproductible entre exécutions | mécanisme |
### Mémoire

| Id | Constituant | Couche ou axe | Définition courte sourcée | Statut | Discriminant candidat | Nature |
|---|---|---|---|---|---|---|
| K7-MEM-01 | Arènes et offsets teintés | L1 | Disposition en arène, offsets jamais pointeurs absolus, mobilité de l'arène entière. spec/Spec/C4/ActorScale.lean:81 | construction décrite | allocation en temps constant, mobilité O(1) | mécanisme |
| K7-MEM-02 | Capacités, révocation, génération | L1 | ReadCap et WriteCap linéaires, références à génération contre les alias périmés. spec/Spec/C3/GradedSystem.lean:409 | exclusion vérifiée par solveur | accès périmé refusé, restauration après révocation | mécanisme |
| K7-MEM-03 | Sûreté spatiale sans GC ni RC, par couche | L1/L2 | Sûreté spatiale par capacités linéaires sous hypothèses H1 à H3, lue par couche et régime de partage. spec/Spec/C4/MemoryModels.lean:41 | under-review, conclusion conditionnelle | empreinte, pauses, comptage résiduel mesuré | conjonction |
| K7-MEM-04 | Partage gradué et comptage résiduel éventuel | L1 | Là où le partage est gradué, un comptage de type Perceus peut subsister et se mesure. spec/Spec/C6/WhatTheSolverReturns.lean:351 | tension interne assumée | part des allocations comptées, coût du comptage | mécanisme |
| K7-MEM-05 | Destinations et trous, âge décroissant | L1/L3 | Incomplete décrit une structure à trou, finalize seule sortie de linéarité. spec/Spec/C3/GradedSystem.lean:460 | construction décrite | écriture en place sans copie intermédiaire | mécanisme |
| K7-MEM-06 | Analyse amortie, potentiel, bornes | transverse | L'annotation de potentiel échange l'automatisation contre une borne de coût. spec/Spec/C3/ValueConstraints.lean:87 | ancrage dense | bornes tenues sur charges, surtout preuve | mécanisme |
| K7-MEM-07 | Modèles mémoire faibles, acquisition et libération | L1 | Une libération ordonne les accès qui la précèdent, une acquisition ceux qui la suivent. spec/Spec/C4/SystemScale.lean:482 | employé sans appareil complet | correction des anneaux SPSC concrets | mécanisme |
| K7-MEM-08 | Isolation mémoire entre acteurs, zéro copie ou copie contrôlée | L2/L1 | Transfert zéro copie sous capacités ou copie contrôlée, profil de représentation versionné. spec/Spec/C4/ActorScale.lean:120 | zéro copie à vérifier par profil | coût de passage de message selon la taille | conjonction |
### Déductif

| Id | Constituant | Couche ou axe | Définition courte sourcée | Statut | Discriminant candidat | Nature |
|---|---|---|---|---|---|---|
| K7-DED-01 | Saturation déductive semi-naïve | L3/L1 | Point fixe monotone évalué en semi-naïf sur arènes colonnaires. spec/Spec/C4/SystemScale.lean:302 | modélisé, cas d'étude III | tours de clôture, accès à l'index, arène statique | mécanisme |
| K7-DED-02 | Stratification et négation stratifiée | L3 | La négation se stratifie, le point fixe stratifié terminant par strates. spec/Spec/C2/AdjunctionsAndEnrichment.lean:427 | proposed, proofsketch | surtout preuve, coût par strate | mécanisme |
| K7-DED-03 | Point fixe déductif borné, porteurs finis | L3 | Le plus petit point fixe termine sur porteurs finis, tours bornés par le carré des sommets. spec/Spec/C7/CaseStudyIIIDeductiveEngineOnColumnarArenas.lean:44 | borne écrite | tours stricts comptés contre la borne | mécanisme |
| K7-DED-04 | Provenance des dérivations | L3 | Chaque fait dérivé porte sa provenance, comptabilité à raccorder au compte de ressource. spec/Spec/C7/CaseStudyIIIDeductiveEngineOnColumnarArenas.lean:71 | encore à démontrer | coût de provenance par dérivation | mécanisme |
### Sémantique

| Id | Constituant | Couche ou axe | Définition courte sourcée | Statut | Discriminant candidat | Nature |
|---|---|---|---|---|---|---|
| K7-SEM-01 | Réduction à petits pas, configurations, trace | transverse | Configurations séquentielle et concurrente, trace en ordre partiel comme observable. spec/Spec/C4/OperationalSemantics.lean:27 | sémantique écrite, contrat LTS à réaliser | aucun du noyau, coût des mécanismes seulement | mécanisme |
| K7-SEM-02 | Traduction vers le métalangage, simulation | transverse | La traduction préserve le typage et simule la réduction, dans des bornes dites. spec/Spec/C4/UnderlyingProcessCalculus.lean:133 | under-review, fidélité limitée | correspondance constructeur par constructeur | mécanisme |
| K7-SEM-03 | Préservation, progrès, correction de ressource | transverse | Le type se conserve, le potentiel ne croît pas, un calcul non terminal avance. spec/Spec/C4/OperationalSemantics.lean:496 | under-review, proofsketch | preuve, cas couche 2 ouverts | mécanisme |
| K7-SEM-04 | Équivalences observationnelles, relation logique | transverse | Relation logique par niveau d'observation, lemme fondamental et son coût énoncés. spec/Spec/C4/OperationalSemantics.lean:902 | under-review, proofsketch | aucun, généalogie descriptive | mécanisme |
| K7-SEM-05 | Non-interférence graduée, confidentialité | transverse | Le grade de confidentialité borne ce qu'une observation basse apprend d'une entrée haute. spec/Spec/C2/RefinementSystem.lean:204 | under-review, fragment séquentiel | divulgation mesurée sur traces | mécanisme |
### Compilation

| Id | Constituant | Couche ou axe | Définition courte sourcée | Statut | Discriminant candidat | Nature |
|---|---|---|---|---|---|---|
| K7-CMP-01 | Pipeline de compilation en ordres de vérification | transverse | Phases ordonnées par vérification, invariants de passe déclarés. spec/Spec/C6/CompilationProcess.lean:26 | prose, numérotations à stabiliser | prévisibilité et incrémental exact du pipeline | mécanisme |
| K7-CMP-02 | Élaboration, typage bidirectionnel, inférence | transverse | Élaboration des notations vers le noyau, théorème d'élaboration sous conditions. spec/Spec/C5/ElaborationTheorem.lean:54 | under-review | diagnostics exacts, temps d'élaboration | mécanisme |
| K7-CMP-03 | Monomorphisation et budget de spécialisation | L1 | Spécialisation bornée par un budget unique, abaissement gradué en conjecture. spec/Spec/C6/CompilationProcess.lean:159 | abaissement proposed | budget de spécialisation tenu, taille du binaire | conjonction |
| K7-CMP-04 | Génération native MLIR puis LLVM | L1 | Descente vers MLIR puis LLVM, dialecte propre pour les automates. spec/Spec/C6/WhatTheSolverReturns.lean:402 | énoncée, aucun backend | performance native sur charges communes | mécanisme |
| K7-CMP-05 | Cible WebAssembly typée, handlers compilés | L1/L2 | Une extension typée de WebAssembly porterait effets et handlers. spec/Spec/C6/WhatTheSolverReturns.lean:424 | faisabilité externe citée | coût des handlers sur cible Wasm | mécanisme |
| K7-CMP-06 | Certificats à la frontière de paquet, retour du solveur | transverse | Certificat exigé à la frontière, rejet reproductible, obligation rendue comme trou typé. spec/Spec/C6/WhatTheSolverReturns.lean:114 | format de certificat absent | coût de vérification du certificat, reproductibilité | mécanisme |
### Macros et lecture

| Id | Constituant | Couche ou axe | Définition courte sourcée | Statut | Discriminant candidat | Nature |
|---|---|---|---|---|---|---|
| K7-MAC-01 | AST algèbre initiale indexée portée et type | transverse | L'AST est l'algèbre initiale d'une signature à opérateurs liants. spec/Spec/C5/SpecialisedNotations.lean:107 | ancrage posé | capture inexprimable, surtout preuve | mécanisme |
| K7-MAC-02 | Hygiène des expansions | transverse | La métasubstitution préserve l'hygiène sur l'AST non gradué. spec/Spec/C5/SpecialisedNotations.lean:214 | under-review | captures refusées en fixtures | mécanisme |
| K7-MAC-03 | Hygiène graduée, grade par métavariable | transverse | Chaque métavariable porte un grade qui borne ses occurrences après expansion. spec/Spec/C5/WhatAMacroDeclares.lean:50 | conjecture associée | aucun discriminant en l'état pour la version graduée | conjonction |
| K7-MAC-04 | Anaphore déclarée par binds | transverse | La liaison intentionnelle se déclare et se voit dans le type. spec/Spec/C5/SpecialisedNotations.lean:180 | argument de modularité | composition de macros anaphoriques indépendantes | mécanisme |
| K7-MAC-05 | Interface de macro comme jugement germinal | transverse | Une déclaration de macro est le jugement germinal porté d'un étage. spec/Spec/C5/WhatAMacroDeclares.lean:37 | forme posée | contrôles à la définition, diagnostics | conjonction |
| K7-MAC-06 | Lecteur S-expressions, délimiteurs de couche, refus codés | transverse | Une seule grammaire préfixée, trois délimiteurs annonces de phase, refus à codes stables. spec/Spec/C5/UniversalSExpressions.lean:26 | lexicon partiel | analyse linéaire, messages mot pour mot | notation |
| K7-MAC-07 | R-expressions et automates de motifs gradués | L2/L1 | Les motifs se compilent en automates dont le grade annonce le coût. spec/Spec/C4/LocalScale.lean:30 | construction décrite | coût annoncé contre coût mesuré par motif | mécanisme |
| K7-MAC-08 | Trains concaténatifs de couche 3, glyphes et alias | L3 | Notation point-free héritée des langages à tableaux, trains composés selon l'arité. spec/Spec/C5/SpecialisedNotations.lean:43 | forme propre | lisibilité et coût d'apprentissage, utilisabilité | notation |
| K7-MAC-09 | Régime d'expansion et comptime bornés | transverse | Les macros s'exécutent en phase d'expansion, effets et terminaison bornés. spec/Spec/C6/CompilationProcess.lean:62 | régime non fixé | terminaison et coût d'expansion | mécanisme |
### Résilience

| Id | Constituant | Couche ou axe | Définition courte sourcée | Statut | Discriminant candidat | Nature |
|---|---|---|---|---|---|---|
| K7-RES-01 | Journal complet et rejeu déterministe | L2 système | Tout non-déterminisme est journalisé, rejeu logique et rejeu bit à bit distingués. spec/Spec/C1/Postulates.lean:163 | postulat P4 | rejeu après panne, identité des états | conjonction |
| K7-RES-02 | Supervision, redémarrage, reprise bornée | L2 système | Battements de cœur et politiques de redémarrage sous hypothèses de progrès déclarées. spec/Spec/C4/SystemScale.lean:237 | reprise conditionnée | temps de reprise, perte de travail par injection de fautes | mécanisme |
| K7-RES-03 | Frontière étrangère, révocation après retour | L1/L2 | Interface étrangère marquée unsafe, capacités révoquées au retour. spec/Spec/C4/SystemScale.lean:46 | révocation abstraite under-review | alias périmés refusés après retour | mécanisme |
| K7-RES-04 | Isolation de faute entre acteurs | L2 | La panne d'un acteur ne corrompt ni la mémoire ni l'exécution des pairs, dans des bornes dites. spec/Spec/C4/SystemScale.lean:361 | bornes nommées sur #352 | confinement par injection de fautes | conjonction |
| K7-RES-05 | Convergence de réplicas après partition | L2 système | Des réplicas convergent si les mises à jour finissent par parvenir et s'appliquent de même. spec/Spec/C4/SystemScale.lean:241 | conditionnel | convergence après partition, délai de rattrapage | mécanisme |
### Conjonctions transverses

| Id | Constituant | Couche ou axe | Définition courte sourcée | Statut | Discriminant candidat | Nature |
|---|---|---|---|---|---|---|
| K7-CON-01 | Conjonction des trois axes dans un seul langage | transverse | Performance bas niveau parallèle, mémoire sans GC ni RC, exécution durable et isolation, ensemble. spec/Spec/C1/Introduction.lean:22 | hypothèse, conjonction dite nouvelle | charges communes tenant les trois axes, front conjoint | conjonction |
| K7-CON-02 | Absence de triangle de compromis | transverse | Aucun axe ne serait tenu par contournement hors langage au détriment des autres. spec/Spec/Conclusion.lean:28 | hypothèse à éprouver | front de compromis mesuré, pas trois scores séparés | conjonction |
| K7-CON-03 | Acteur, session et jonction comme un seul régime | L2 | Acteur coalgèbre, session duale et jonction atomique composent sans régime séparé. spec/Spec/C4/ActorScale.lean:26 | généalogie déclarée, unité à éprouver | charge acteur plus session plus jonction ensemble | conjonction |

[Fait documenté] Conjonctions à ne pas décomposer : jugement germinal, sédimentation, grade quadruplet, loi distributive, gestionnaire pur, absence de blocage, acteur virtuel, sûreté mémoire par couche, isolation mémoire, budget de spécialisation, hygiène graduée, interface de macro, journal et rejeu, isolation de faute, et les trois lignes transverses. Notations à coder en séparant forme et mécanisme : délimiteurs de couche et trains glyphiques.

## 6. Matrice de couverture

### Prototype mémoire, 8 constituants contre 12 langages

[Fait documenté] Constituants du prototype : 1 arènes et offsets K7-MEM-01, 2 capacités et révocation par génération K7-MEM-02, 3 sûreté spatiale sans GC ni RC K7-MEM-03, 4 partage gradué et comptage résiduel K7-MEM-04, 5 destinations et trous K7-MEM-05, 6 analyse amortie et potentiel K7-MEM-06, 7 modèles mémoire faibles K7-MEM-07, 8 isolation mémoire entre acteurs K7-MEM-08. Codes : C couvert, P partiel, A absent du périmètre sourcé, ? inconnu sous la règle de citation, † dépendance de version, d’extension, de régime optionnel ou de bibliothèque nommée dans la justification.

| Langage | Modèle mémoire | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Rust | propriété, RC optionnel, manuel sous unsafe | P† | P† | C† | P† | P† | A | C | P |
| Pony | GC par acteur, RC dans ORCA, capacités | P | P | A | P | A | A | P | C |
| Erlang | GC par processus | P | A | A | A | A | A | P | C† |
| OCaml | GC | P | A | A | A | A | A | C† | A |
| Haskell | GC, extensions linéaires optionnelles | P† | A | A | P† | P† | A | P | A |
| Ada | manuel, pools, GC non requis par la norme | P | P | P† | P | P | A | P | P |
| Chapel | locales et mémoire distribuée, régime non tranché par la source retenue | P | ?† | ?† | ?† | ?† | A | ?† | P |
| Zig | manuel par allocateurs explicites | P† | P† | P† | A | P† | A | P† | A |
| Granule | linéaire et gradué, runtime non spécifié dans la source retenue | A | P | P | C | P | P | A | A |
| Carp | inconnu sous la règle de citation | ? | ? | ? | ? | ? | ? | ? | ? |
| Oberon | GC | A | P | A | A | P | A | A | A |
| Eiffel | GC | A | P | A | P | P | A | P† | P† |

[Fait documenté] Comptes du prototype : couvert 6 cellules, partiel 41, absent 36, inconnu 13, total 96 cellules, 23 cellules marquées †. Les partiels dominent et écrasent la distinction entre mécanisme du langage, régime optionnel, patron de bibliothèque et preuve externe, et les inconnus se concentrent là où la règle de citation mord, Carp en entier et Chapel en partie.

[Fait documenté] Biais nommés du prototype : la ligne sûreté sans GC ni RC pénalise par construction GC et RC même à sûreté spatiale forte, la ligne partage gradué peut récompenser le même comptage résiduel, la ligne isolation favorise les modèles acteurs à copie ou à GC par acteur, la ligne analyse amortie ressort presque toujours absente car elle relève d’une preuve externe, et aucune cellule ne mesure coût, latence ou débit.

### Justifications des 96 cellules

[Fait documenté] Justifications reprises du prototype mémoire, une par cellule, avec renvois aux sources S1 à S19 listées après les justifications.

#### Rust

Modèle mémoire : propriété et emprunts dans le sous-ensemble sûr, RC optionnel par Rc et Arc, accès manuel sous unsafe, sans GC [S1].

1. P† : les arènes et les indices dans une collection propriétaire sont des patrons de bibliothèque, non un mécanisme d'arène à offsets du langage, et un noyau Rust documenté construit son arène au-dessus d'un allocateur de pages [S1] [S2].
2. P† : les types privés, les emprunts et les durées de vie portent des capacités statiques, mais la révocation dynamique par génération reste un patron de handle en bibliothèque [S1].
3. C† : le sous-ensemble sûr vise la sûreté mémoire et l'absence de courses sans GC, avec une frontière unsafe explicite qui rend le codage dépendant du régime de code admis [S1].
4. P† : le partage est gradué qualitativement entre accès partagé et accès mutable exclusif, et Rc ou Arc ajoutent un comptage résiduel optionnel [S1].
5. P† : les paramètres de sortie par référence mutable et les valeurs non initialisées contrôlées approchent les destinations, sans type de destination ni trou de première classe dans la source retenue [S1].
6. A : aucune annotation de potentiel ni discipline d'analyse amortie ne fait partie du mécanisme de propriété documenté [S1].
7. C : le modèle mémoire relaxé de type C11, avec accès atomiques de consistances variées, est documenté et formalisé pour Rust [S3].
8. P : le transfert de propriété entre fils donne un passage sans copie contrôlé par Send et Sync, sans modèle acteur ni isolation de tas par acteur [S1].

#### Pony

Modèle mémoire : GC concurrent par acteur avec ORCA, comptage de références dans le protocole de collecte, capacités de référence contre les courses [S4] [S5].

1. P : chaque acteur possède son tas collecté séparément, sans arène programmable ni référence par offset exposée au programmeur [S4].
2. P : les capacités de référence décrivent ce que les autres alias ne peuvent pas faire, sans révocation par génération [S5].
3. A : la sûreté repose sur le GC par acteur et sur le comptage de références d'ORCA, donc le constituant sans GC ni RC n'est pas couvert [S4].
4. P : les capacités graduent qualitativement isolation, mutabilité, immuabilité et identité, et le comptage résiduel est interne au collecteur plutôt qu'un grade de partage programmable [S4] [S5].
5. A : aucune destination écrivable une fois ni structure à trous n'apparaît dans le système de capacités documenté [S5].
6. A : aucun potentiel ni analyse amortie attachée aux types n'apparaît dans les sources retenues [S4] [S5].
7. P : l'absence statique de courses et l'atomicité logique des comportements ordonnent les accès entre acteurs, sans modèle faible exposé pour des accès partagés relâchés [S5].
8. C : les capacités permettent le partage de données mutables et le passage de messages sans copie entre acteurs [S4].

#### Erlang

Modèle mémoire : GC par processus, processus isolés, copie des données dans les messages comme stratégie historique documentée [S6].

1. P : le tas séparé de chaque processus forme une région de collecte locale, sans arène programmable ni offsets exposés [S6].
2. A : les identifiants de processus et les références uniques ne constituent pas une capacité révocable par génération dans la source retenue [S6].
3. A : la sûreté mémoire repose sur le GC par processus, donc le constituant sans GC ni RC n'est pas couvert [S6].
4. A : le partage documenté passe par copie entre processus isolés, sans grade de partage ni comptage résiduel programmable dans la source retenue [S6].
5. A : aucune destination ni trou typé n'apparaît dans le modèle de processus et de messages documenté [S6].
6. A : aucun potentiel ni analyse amortie attachée au langage n'apparaît dans la source retenue [S6].
7. P : l'ordre est porté par la messagerie entre processus isolés plutôt que par un modèle faible d'accès partagés [S6].
8. C† : l'isolation des processus et la copie des messages donnent une copie contrôlée, avec des exceptions de partage interne selon les types et les versions du runtime [S6].

#### OCaml

Modèle mémoire : GC, extension multicœur à mémoire partagée dans les versions récentes [S7] [S8].

1. P : le tas mineur et les générations du collecteur forment des régions internes, sans arène programmable ni offsets exposés [S7].
2. A : aucune capacité révocable par génération n'apparaît dans le modèle GC et multicœur documenté [S7] [S8].
3. A : la sûreté repose sur le GC, donc le constituant sans GC ni RC n'est pas couvert [S7].
4. A : le partage d'alias n'est pas gradué par les types dans les sources retenues et aucun comptage résiduel de partage n'y est le mécanisme central [S7] [S8].
5. A : aucune destination ni trou typé n'apparaît dans les sources retenues [S7].
6. A : aucun potentiel ni analyse amortie attachée au langage n'apparaît dans les sources retenues [S7].
7. C† : le modèle mémoire multicœur borne les courses dans l'espace et le temps et donne une sémantique aux programmes à mémoire partagée, avec un codage dépendant de la version multicœur [S8].
8. A : les domaines multicœurs partagent un tas collecté commun plutôt qu'une isolation mémoire par acteur [S7].

#### Haskell

Modèle mémoire : GC du runtime GHC, concurrence par fils légers et mémoire transactionnelle, extensions linéaires optionnelles [S9] [S10] [S11].

1. P† : les régions compactes et le tas par blocs relèvent du runtime ou de bibliothèques et d'extensions, sans arène à offsets du langage de base [S9] [S11].
2. A : aucune capacité révocable par génération n'apparaît dans les sources retenues [S9] [S10].
3. A : la sûreté repose sur le GC de GHC, donc le constituant sans GC ni RC n'est pas couvert [S9].
4. P† : les multiplicités linéaires optionnelles graduent l'usage entre consommation unique et usage libre, sans comptage résiduel de partage [S11].
5. P† : les destinations écrivables une fois sont documentées comme calcul et bibliothèque à types linéaires, non comme mécanisme du Haskell de base [S11].
6. A : aucun potentiel ni analyse amortie attachée aux types du langage de base n'apparaît dans les sources retenues [S9] [S11].
7. P : la mémoire transactionnelle compose les accès concurrents, sans modèle faible général des références mutables partagées dans les sources retenues [S10].
8. A : les fils partagent le tas collecté commun, sans isolation mémoire par acteur [S9] [S10].

#### Ada

Modèle mémoire : gestion manuelle et pools de stockage dans la norme, GC non requis, contrôles spatiaux et temporels partiels selon les traits non vérifiés admis [S12].

1. P : les pools de stockage et sous-pools donnent des régions d'allocation programmables, et la représentation d'un accès spécifique à un pool par offset reste une possibilité d'implémentation non garantie [S12].
2. P : les types privés, discriminants d'accès et niveaux d'accessibilité portent des capacités statiques, sans révocation par génération [S12].
3. P† : les contrôles de bornes et d'accessibilité donnent une sûreté spatiale sans GC requis, mais la désallocation non vérifiée et les traits non vérifiés peuvent rompre la garantie selon le régime admis [S12].
4. P : les accès constants, les accès variables et les types limités graduent qualitativement le partage, sans grade quantitatif ni comptage résiduel normatif [S12].
5. P : les paramètres out et in out donnent des destinations d'appel, sans trou typé écrivable une fois [S12].
6. A : aucun potentiel ni analyse amortie ne fait partie des mécanismes normatifs retenus [S12].
7. P : la norme définit une relation de signalisation entre actions de tâches et des objets protégés, sans modèle faible de type C11 pour les accès ordinaires [S12].
8. P : tâches, objets protégés et partitions distribuées permettent une isolation et des copies contrôlées, sans modèle acteur à tas isolés comme règle générale [S12].

#### Chapel

Modèle mémoire : locales, espace d'adressage global partitionné et distributions dans la source retenue, régime de propriété et de comptage non tranché par cette source datée [S13].

1. P : les locales et distributions placent données et calculs dans des régions de localité, sans arène à offsets exposée [S13].
2. ?† : la source retenue précède les régimes de propriété ultérieurs et ne permet pas de coder les capacités ni une révocation par génération sous la règle de citation [S13].
3. ?† : la source retenue ne tranche ni les contrôles spatiaux garantis ni la place du RC et du manuel selon les versions et régimes de classes [S13].
4. ?† : le partage gradué et le comptage résiduel dépendent de régimes de classes postérieurs à la source retenue [S13].
5. ?† : les intentions d'arguments et les destinations éventuelles ne sont pas établies par la source retenue au niveau du constituant visé [S13].
6. A : aucun potentiel ni analyse amortie attachée au langage n'apparaît dans la source retenue [S13].
7. ?† : le modèle de consistance mémoire relève de spécifications de version postérieures à la source retenue et reste inconnu sous la règle de citation [S13].
8. P : les locales isolent placement et exécution et rendent la communication distante explicite ou implicite selon les distributions, sans modèle acteur [S13].

#### Zig

Modèle mémoire : manuel par allocateurs explicites passés en paramètres, sans GC, dans la version couverte par l'ouvrage retenu [S14].

1. P† : un allocateur arène de bibliothèque libère en bloc et les tranches portent longueur et pointeur, sans référence par offset garantie par le langage [S14].
2. P† : l'allocateur passé en paramètre agit comme capacité d'allocation, sans révocation par génération intégrée [S14].
3. P† : les contrôles de bornes et de sûreté dépendent du mode de compilation et la gestion manuelle laisse possibles les usages après libération, donc la sûreté spatiale reste partielle et versionnée [S14].
4. A : aucun partage gradué par les types ni comptage résiduel intégré n'apparaît dans le modèle manuel documenté [S14].
5. P† : les paramètres de sortie et les tranches à remplir approchent les destinations, avec des zones non initialisées à discipline manuelle plutôt que des trous typés [S14].
6. A : aucun potentiel ni analyse amortie attachée au langage n'apparaît dans la source retenue [S14].
7. P† : les atomiques et leurs ordres relèvent de la bibliothèque et de la version, sans modèle acteur ni ordre faible unifié du langage de base dans la source retenue [S14].
8. A : les fils partagent la mémoire manuelle commune, sans isolation par acteur [S14].

#### Granule

Modèle mémoire : types linéaires, indexés et modalités graduées, runtime et stratégie de collecte non spécifiés dans la source retenue [S15].

1. A : aucune arène ni référence par offset n'apparaît dans le calcul gradué documenté [S15].
2. P : la linéarité et les grades portent des droits d'usage fins, sans révocation dynamique par génération [S15].
3. P : la discipline de ressource borne duplication et abandon, mais la sûreté spatiale d'un runtime sans GC ni RC n'est pas établie par la source retenue [S15].
4. C : les modalités graduées expriment quantitativement ou qualitativement les usages permis, le comptage restant un grade de type plutôt qu'un compteur résiduel d'exécution [S15].
5. P : la consommation linéaire approche la discipline d'une destination écrivable une fois, sans trou de première classe dans la source retenue [S15].
6. P : le raisonnement quantitatif sur les ressources approche une comptabilité de potentiel, sans analyse amortie de structures de données attachée au langage [S15].
7. A : aucun modèle mémoire faible ni ordre d'accès concurrents n'apparaît dans la source retenue [S15].
8. A : aucune isolation mémoire entre acteurs n'apparaît dans la source retenue [S15].

#### Carp

Modèle mémoire : inconnu sous la règle de citation, faute d'article scientifique, de norme ou d'ouvrage de référence repéré pour ce prototype.

1. ? : aucune source de référence repérée ne permet de coder arènes et offsets sans recourir à un dépôt ou à un site.
2. ? : aucune source de référence repérée ne permet de coder capacités et révocation par génération sans recourir à un dépôt ou à un site.
3. ? : aucune source de référence repérée ne permet de coder la sûreté spatiale sans GC ni RC sans recourir à un dépôt ou à un site.
4. ? : aucune source de référence repérée ne permet de coder partage gradué et comptage résiduel sans recourir à un dépôt ou à un site.
5. ? : aucune source de référence repérée ne permet de coder destinations et trous sans recourir à un dépôt ou à un site.
6. ? : aucune source de référence repérée ne permet de coder analyse amortie et potentiel sans recourir à un dépôt ou à un site.
7. ? : aucune source de référence repérée ne permet de coder modèle mémoire faible et ordre concurrent sans recourir à un dépôt ou à un site.
8. ? : aucune source de référence repérée ne permet de coder isolation entre acteurs sans recourir à un dépôt ou à un site.

#### Oberon

Modèle mémoire : GC du système Oberon, pointeurs typés et modules à exports contrôlés [S16] [S17].

1. A : aucune arène programmable ni référence par offset n'apparaît dans les sources retenues [S16] [S17].
2. P : les marques d'exportation de module et les types pointeurs limitent les accès, sans révocation par génération [S16].
3. A : la sûreté des pointeurs repose sur le GC, donc le constituant sans GC ni RC n'est pas couvert [S17].
4. A : aucun partage gradué ni comptage résiduel programmable n'apparaît dans les sources retenues [S16].
5. P : les paramètres VAR donnent une destination d'écriture chez l'appelant, sans trou typé écrivable une fois [S16].
6. A : aucun potentiel ni analyse amortie attachée au langage n'apparaît dans les sources retenues [S16].
7. A : le modèle d'origine ne définit pas d'ordre faible pour accès concurrents partagés dans les sources retenues [S16] [S17].
8. A : aucune isolation mémoire entre acteurs n'apparaît dans les sources retenues [S16] [S17].

#### Eiffel

Modèle mémoire : gestion automatique typiquement par GC dans la norme, concurrence SCOOP hors définition officielle initiale et dépendante de l'implémentation [S18] [S19].

1. A : aucune arène programmable ni référence par offset n'apparaît dans la norme retenue [S18].
2. P : les types séparés de SCOOP et les agents limitent les accès concurrents, sans révocation par génération [S19].
3. A : la gestion automatique de la mémoire, typiquement par GC, ne couvre pas le constituant sans GC ni RC [S18].
4. P : types expansés, références et séparation SCOOP graduent qualitativement le partage, sans grade quantitatif ni comptage résiduel normatif [S18] [S19].
5. P : le résultat de routine et la création d'objets approchent une destination, sans trou typé écrivable une fois [S18].
6. A : aucun potentiel ni analyse amortie attachée au langage n'apparaît dans les sources retenues [S18].
7. P† : SCOOP ordonne les appels séparés par processeurs et conditions d'attente, avec un statut d'extension dépendant de la version et de l'implémentation [S19].
8. P† : les objets séparés relèvent de processeurs distincts avec copie ou transmission contrôlée des arguments selon le régime SCOOP retenu [S19].

### Sources du prototype

S1 Jung, Jourdan, Krebbers et Dreyer, RustBelt, Proceedings of the ACM on Programming Languages 2, POPL, article 66, 2018, DOI 10.1145/3158154.

S2 Atmosphere, Towards Practical Verified Kernels in Rust, KISV 2023, DOI 10.1145/3625275.3625401.

S3 Dang, Jourdan, Kaiser et Dreyer, RustBelt Meets Relaxed Memory, Proceedings of the ACM on Programming Languages 4, POPL, article 34, 2020, DOI 10.1145/3371102.

S4 Clebsch, Franco, Drossopoulou, Yang, Wrigstad et Vitek, Orca, GC and Type System Co-Design for Actor Languages, Proceedings of the ACM on Programming Languages 1, OOPSLA, article 72, 2017, DOI 10.1145/3133896.

S5 Clebsch, Drossopoulou, Blessing et McNeil, Deny Capabilities for Safe, Fast Actors, AGERE 2015, DOI 10.1145/2824815.2824816, ISBN 9781450339018.

S6 Armstrong, A History of Erlang, HOPL III, 2007, DOI 10.1145/1238844.1238850, ISBN 978-1-59593-766-7.

S7 Sivaramakrishnan et collaborateurs, Retrofitting Parallelism onto OCaml, Proceedings of the ACM on Programming Languages 4, ICFP, article 113, 2020, DOI 10.1145/3408995.

S8 Dolan, Sivaramakrishnan et Madhavapeddy, Bounding Data Races in Space and Time, PLDI 2018, DOI 10.1145/3192366.3192421.

S9 Sivaramakrishnan, Harris, Marlow et Peyton Jones, Composable Scheduler Activations for Haskell, Journal of Functional Programming 26, e9, 2016, DOI 10.1017/S0956796816000071.

S10 Harris, Marlow, Peyton Jones et Herlihy, Composable Memory Transactions, Communications of the ACM 51, 8, 2008, DOI 10.1145/1378704.1378725.

S11 Bagrel et Spiwack, Destination Calculus, A Linear Lambda-Calculus for Purely Functional Memory Writes, Proceedings of the ACM on Programming Languages 9, OOPSLA1, article 89, 2025, DOI 10.1145/3720423.

S12 ISO/IEC 8652:2023, Information technology, Programming languages, Ada, norme internationale, quatrième édition.

S13 Chamberlain, Callahan et Zima, Parallel Programmability and the Chapel Language, International Journal of High Performance Computing Applications 21, 3, 2007, DOI 10.1177/1094342007078442.

S14 Rios, Learning Zig, Packt, 2025, ISBN 9781835085127, ouvrage couvrant la version stable alors courante et donc codé avec dépendance de version.

S15 Orchard, Liepelt et Eades, Quantitative Program Reasoning with Graded Modal Types, Proceedings of the ACM on Programming Languages 3, ICFP, article 110, 2019, DOI 10.1145/3341714.

S16 Wirth, The Programming Language Oberon, Software, Practice and Experience 18, 7, 1988, DOI 10.1002/spe.4380180707.

S17 Wirth et Gutknecht, Project Oberon, The Design of an Operating System and Compiler, Addison-Wesley, 1992, ISBN 0-201-54428-8.

S18 ISO/IEC 25436:2006, Eiffel, Analysis, Design and Programming Language, norme internationale, contenu identique à ECMA-367 deuxième édition.

S19 Nienaltowski, Arslan et Meyer, Concurrent Object-Oriented Programming, SCOOP, IEE Proceedings, Software 150, 5, 2003, DOI 10.1049/ip-sen:20030992.

### Vue filiation APL, macros et lecture et couche 3

[Fait documenté] Vue codée sur 12 constituants, K7-MAC-01 à K7-MAC-09 plus K7-ARC-02, K7-ARC-03 et K7-TYP-02, contre 8 colonnes APL, APL2, BQN, FIXAPL, Uiua, Kap, J et K, soit 96 cellules. Codes : C couvert, P partiel, A absent vérifié, ? inconnu hors échelle. Comptes recomptés : C 1, P 14, A 1, ? 80. La domination des inconnus dit la règle de codage autant que la filiation : les traces documentent trains, glyphes, ordre de lecture, stockage et couleur, presque rien sur AST indexé, hygiène graduée, R-expressions ou polarité, et coder depuis la connaissance générale des langages de tableaux serait inventer des cellules. Aucune agrégation en score par colonne.

| Constituant | APL | APL2 | BQN | FIXAPL | Uiua | Kap | J | K |
|---|---|---|---|---|---|---|---|---|
| K7-MAC-01 AST algèbre initiale indexée | ? | ? | ? | ? | ? | ? | ? | ? |
| K7-MAC-02 Hygiène des expansions | A | ? | ? | ? | ? | ? | ? | ? |
| K7-MAC-03 Hygiène graduée | ? | ? | ? | ? | ? | ? | ? | ? |
| K7-MAC-04 Anaphore déclarée par binds | ? | ? | ? | P | ? | ? | ? | ? |
| K7-MAC-05 Interface de macro jugement germinal | ? | P | ? | ? | ? | ? | ? | ? |
| K7-MAC-06 Lecteur, délimiteurs, refus codés | P | P | P | P | P | ? | P | ? |
| K7-MAC-07 R-expressions et automates gradués | ? | ? | ? | ? | ? | ? | ? | ? |
| K7-MAC-08 Trains de couche 3, glyphes et alias | P | ? | P | C | P | ? | P | ? |
| K7-MAC-09 Expansion et comptime bornés | P | ? | ? | ? | ? | ? | ? | ? |
| K7-ARC-02 Sédimentation des couches | ? | P | ? | ? | ? | ? | ? | ? |
| K7-ARC-03 Polarité μF et νF | ? | ? | ? | ? | ? | ? | ? | ? |
| K7-TYP-02 Récursion primitive et productivité | ? | ? | ? | ? | ? | ? | ? | ? |

[Fait documenté] Justifications des cellules non inconnues : APL sur K7-MAC-02 absent vérifié par le contraste de staticité, SpecialisedNotations.lean:154 ; FIXAPL sur K7-MAC-04 partiel, présence de ⍺ ou ⍵ fixant l’arité sans anaphore déclarée, questions.md:3090 ; APL2 sur K7-MAC-05 et K7-ARC-02 partiel, cadre d’extensions posé avant le besoin sans jugement de macro ni sédimentation, GerminalAxiomatics.lean:27 ; K7-MAC-06 partiel pour APL par l’ordre de lecture, APL2 par la syntaxe d’extension, BQN par jeton d’un caractère et rôles syntaxiques, FIXAPL par modificateurs et précédence, Uiua par noms réécrits en glyphes stockés en décision inverse, J par heredoc en collision de formes, sources au tableau des relations de la filiation APL ; K7-MAC-08 couvert pour FIXAPL par la règle d’assemblage par arité reprise en spec avec divergence préfixe sur les valeurs, partiel pour APL et Uiua par l’héritage tacite, BQN par trains et Choose avec glyphes de liaison écartés, J par trains de verbes et Agenda ; APL sur K7-MAC-09 partiel par le contraste de staticité. Choose, Agenda, rang et couleur par rôle n’ont pas de ligne propre dans les constituants et se replient sur K7-MAC-06 et K7-MAC-08, trou de grain signalé.

### Vues par famille de constituants, état de codage

[Fait documenté] La mémoire est codée en prototype sur 12 langages et la vue filiation APL code 12 constituants contre 8 colonnes. Les autres vues par famille de constituants restent des gabarits, état non codé dit comme tel, aucune cellule inventée, dimensions calculées comme produit des constituants de la famille par les 74 entités du registre corrigé à titre de coût de codage complet.

| Famille | Constituants | Colonnes déclarées | Cellules du gabarit | État de codage |
|---|---:|---:|---:|---|
| Architecture et couches | 5 | 74 | 370 | non codé |
| Grades et modes | 6 | 74 | 444 | non codé |
| Types et contraintes | 7 | 74 | 518 | non codé |
| Effets | 6 | 74 | 444 | non codé |
| Sessions | 5 | 74 | 370 | non codé |
| Acteurs et jonctions | 7 | 74 | 518 | non codé |
| Temps | 4 | 74 | 296 | non codé |
| Mémoire | 8 | 74 | 592 | codé en prototype sur 12 langages, 96 cellules, reste à coder sur les autres colonnes |
| Déductif | 4 | 74 | 296 | non codé |
| Sémantique | 5 | 74 | 370 | non codé |
| Compilation | 6 | 74 | 444 | non codé |
| Macros et lecture | 9 | 74 | 666 | codé en vue filiation APL sur 8 colonnes avec 3 constituants de couche 3 adjoints, 96 cellules, reste à coder sur les autres colonnes |
| Résilience | 5 | 74 | 370 | non codé |
| Conjonctions transverses | 3 | 74 | 222 | non codé |

[Inférence] Coût extrapolé : 80 constituants contre 74 entités du registre corrigé donnent 5 920 cellules, plus de 14 000 contre les 177 entités du registre des langages invoqués, ce qui plaide pour des vues par facette et par famille de constituants, un codage complet sur les familles discriminantes et les conjonctions, et un codage descriptif allégé ailleurs.

### Vues dérivées par facette

[Inférence] Vues de regroupement calculées sur le registre des entités restructuré, une entité comptant dans chaque valeur de facette qu’elle porte, les totaux par facette dépassant donc 74 quand les valeurs sont multiples. Ces vues regroupent les inspirations au regard des couches, des features, des designs et des modèles mémoire de K7PL, en plus de la vue par descendance historique du graphe 1 et du réseau des influences du graphe 2. Elles ne codent aucune cellule nouvelle et n’agrègent aucune couverture.

#### Vue par couche K7PL

[Fait documenté] Comptes par couche portée, transverse comptée comme valeur propre.

| Valeur de facette | Entités |
|---|---:|
| L2 | 49 |
| L3 | 30 |
| L1 | 20 |
| transverse | 4 |
#### Vue par design

[Fait documenté] Comptes par design porté, expression bas niveau regroupant notamment RTL de GCC et WebAssembly Text Format.

| Valeur de facette | Entités |
|---|---:|
| lecture et notation | 33 |
| tableaux | 12 |
| types et grades | 12 |
| compilation | 10 |
| déductif et requête | 10 |
| macros | 9 |
| motifs | 9 |
| expression bas niveau | 7 |
| DSL | 6 |
| objets | 4 |
| pile | 4 |
| sessions | 4 |
| embarquement | 3 |
| concurrence en implémentation | 2 |
| contraintes | 2 |
| effets | 2 |
| système | 2 |
| acteurs en implémentation | 1 |
| acteurs en implémentation BEAM | 1 |
| acteurs et supervision en implémentation BEAM | 1 |
| capacités | 1 |
| contrats | 1 |
| coroutines | 1 |
| distribution | 1 |
| environnement | 1 |
| futures en implémentation | 1 |
| implémentation BEAM | 1 |
| implémentation parallèle | 1 |
| interface | 1 |
| modes | 1 |
| modules | 1 |
| métaprogrammation | 1 |
| preuve | 1 |
| rejeu | 1 |
| règles | 1 |
| simulation | 1 |
#### Vue par modèle mémoire du langage source

[Fait documenté] Comptes par modèle mémoire porté en valeur entière, inconnu explicite quand la source manque, biais GC et comptage de références lisibles dans les valeurs.

| Valeur de facette | Entités |
|---|---:|
| inconnu | 49 |
| GC | 11 |
| GC par processus, BEAM | 2 |
| GC par acteur, comptage dans ORCA, capacités | 1 |
| GC par processus | 1 |
| GC, .NET | 1 |
| GC, JVM | 1 |
| comptage de références, ARC | 1 |
| comptage de références, ARC et ORC | 1 |
| manuel, allocateurs explicites | 1 |
| manuel, inconnu | 1 |
| manuel, pools, GC non requis | 1 |
| mémoire linéaire manuelle | 1 |
| propriété, comptage optionnel, manuel sous unsafe | 1 |
| registres, non applicable comme tas | 1 |
#### Vue par feature, famille de constituants

[Fait documenté] Comptes par famille de constituants touchée, acteurs et jonctions y valant feature de K7PL et non filiation.

| Valeur de facette | Entités |
|---|---:|
| Macros et lecture | 45 |
| Types et contraintes | 15 |
| Acteurs et jonctions | 13 |
| Mémoire | 13 |
| Déductif | 11 |
| Compilation | 9 |
| Résilience | 8 |
| Effets | 5 |
| Sessions | 4 |
| Architecture et couches | 3 |
| Sémantique | 3 |
| Grades et modes | 2 |
## 7. Trois graphes

### Graphe 1, forêt des descendances attestées entre langages sources

[Fait documenté] Arêtes de descendance ou d’extension énoncées dans la colonne de parenté de la généalogie déclarée, forme textuelle, parent vers descendant. Ce graphe peut affirmer une parenté historique au niveau énoncé par la source, il ne peut affirmer ni transmission vers K7PL ni couverture de constituant.

```text
SNOBOL -> Icon
Icon -> Unicon
Perl 5, text processing, entité distincte de Raku dans ce registre
Simula I -> Simula 67, classes, objets, coroutines
Rebol -> Red
Gambit Scheme -> Gerbil
Forth -> Factor
Joy -> Factor
Forth et Lisp -> Forsp, hybride déclaré
Alef -> Limbo puis canaux de Go, lignée énoncée
Erlang, machine BEAM -> Elixir
Erlang, machine BEAM -> LFE
Prolog -> Datalog
Prolog, première implémentation -> Erlang
OCaml -> F#
Agda -> Idris, lignée énoncée
Lisp -> Logo
CLOS et Scheme -> Dylan, lignée énoncée
Modula-2 -> Oberon
Pascal -> Ada, lignée énoncée
ML et Caml -> OCaml
PLT Scheme -> Racket
Maclisp -> Elisp, lignée énoncée
Scheme parallèle -> MultiLisp
LAURE -> Claire
Smalltalk, Lisp et ML -> Claire, influences déclarées
Scheme, Tcl et Java -> Tea, sources déclarées
Haskell, syntaxe proche -> Agda et Curry, parenté de forme
APL -> APL2, descendance directe par extension
APL, branche SHARP APL -> J
APL, branche SHARP APL et A+ -> K, cousin de J, aucune arête J vers K
APL -> BQN, descendance déclarée par refonte, point de départ nominal A+
J -> BQN, influence formatrice
APL -> Uiua, descendance déclarée
BQN -> Uiua, influence forte
APL -> Kap, descendance déclarée par dialecte
APL, BQN et Uiua -> FIXAPL, influence déclarée
```

### Graphe 2, réseau des influences vers K7PL

[Déclaration d’auteur] Réseau à entrées multiples, regroupé par la facette filiation historique, List processing, Array processing, Simula, text processing et autres descendances attestées, sans groupe acteur ni parallèle, ces regroupements relevant des vues par feature, par design, par couche et par modèle mémoire en section 6. Ce graphe peut affirmer l’influence déclarée et son statut de trace, il ne peut affirmer ni descendance unique ni poids de conception, un compte de noms mesurant la déclaration et sa règle autant que le poids.

```text
List processing, Lisp et Scheme : Gerbil, Gambit Scheme, Elisp, LFE, MultiLisp, Racket, Verilisp, Logo -> K7PL
Array processing, filiation APL : APL, APL2, BQN, FIXAPL, Uiua, Kap, J, K, langage de tableaux -> K7PL
Filiation Simula : Simula -> K7PL
Text processing : SNOBOL, Icon, Unicon, Tcl, Rebol, Perl 5, Raku, Red, REXX, AWK, ed / sed, TRAC -> K7PL
CSP, Alef et Limbo : Go -> K7PL
CSP, Plan 9 : Alef -> K7PL
Capacités de référence : Pony -> K7PL
Concaténatif : Forth, Joy -> K7PL
Concaténatif, Forth et Joy : Factor -> K7PL
Concaténatif, List processing : Forsp -> K7PL
Contraintes concurrentes : Janus -> K7PL
Contraintes, flot de données : Oz -> K7PL
DSL embarquable : Lua -> K7PL
DSL, données : JQ -> K7PL
Erlang, BEAM : Elixir -> K7PL
Fonctionnel-logique, Haskell : Curry -> K7PL
HPCC, flux de données : ECL -> K7PL
Intégration, services : Ballerina -> K7PL
LAURE, Smalltalk, Lisp et ML : CLAIRE -> K7PL
Logique : Prolog -> K7PL
Logique, Datalog : Soufflé -> K7PL
Logique, Prolog : Datalog -> K7PL
ML : Standard ML -> K7PL
ML, Caml : OCaml -> K7PL
ML, Haskell, objets : Scala -> K7PL
ML, OCaml : F# -> K7PL
Modula-2, systèmes : Oberon -> K7PL
Objective-C, systèmes : Swift -> K7PL
Objets, CLOS et Scheme : Dylan -> K7PL
Objets, Simula par les objets : Eiffel -> K7PL
Objets, Smalltalk, Perl et Lisp : Ruby -> K7PL
PGAS, HPCS : Chapel -> K7PL
Pascal, systèmes : Ada -> K7PL
Prolog à l’origine, télécom : Erlang -> K7PL
RDF, requête : SPARQL -> K7PL
Relationnel : SQL -> K7PL
Représentations intermédiaires de compilateur : RTL -> K7PL
Requête de graphe : Cypher -> K7PL
Scheme, Tcl et Java : Tea -> K7PL
Systèmes : Nim -> K7PL
Systèmes, C : Zig -> K7PL
Systèmes, types linéaires et ML : Rust -> K7PL
Tableaux, diagrammes d’influence : Analytica -> K7PL
Tableaux, numérique : Fortran, Julia -> K7PL
Types dépendants : Agda -> K7PL
Types dépendants, Agda : Idris -> K7PL
WebAssembly : WebAssembly Text Format -> K7PL
```

### Graphe 3, treillis dérivé du prototype mémoire

[Inférence] Treillis calculé sur le prototype binarisé, couvert et partiel lus comme présence, absent et inconnu lus comme non-présence, choix de binarisation à arbitrer car il écrase la distinction couvert contre partiel et traite l’inconnu comme une absence. Nombre de concepts formels obtenus : 33. Ce graphe peut affirmer des implications entre constituants dans le codage retenu, il ne peut affirmer ni parenté historique ni qualité des langages.

| Attributs mémoire présents, numéros du prototype | Langages de l’extension |
|---|---|
| 1, 2, 3, 4, 5, 6, 7, 8 |  |
| 1, 2, 3, 4, 5, 7, 8 | Rust, Ada |
| 1, 2, 3, 5, 7 | Rust, Ada, Zig |
| 1, 2, 4, 7, 8 | Rust, Pony, Ada |
| 2, 3, 4, 5, 6 | Granule |
| 2, 4, 5, 7, 8 | Rust, Ada, Eiffel |
| 1, 4, 5, 7 | Rust, Haskell, Ada |
| 2, 3, 4, 5 | Rust, Ada, Granule |
| 2, 4, 7, 8 | Rust, Pony, Ada, Eiffel |
| 1, 2, 7 | Rust, Pony, Ada, Zig |
| 1, 4, 7 | Rust, Pony, Haskell, Ada |
| 1, 5, 7 | Rust, Haskell, Ada, Zig |
| 1, 7, 8 | Rust, Pony, Erlang, Ada |
| 2, 3, 5 | Rust, Ada, Zig, Granule |
| 2, 4, 5 | Rust, Ada, Granule, Eiffel |
| 2, 5, 7 | Rust, Ada, Zig, Eiffel |
| 4, 5, 7 | Rust, Haskell, Ada, Eiffel |
| 1, 7 | Rust, Pony, Erlang, OCaml, Haskell, Ada, Zig |
| 1, 8 | Rust, Pony, Erlang, Ada, Chapel |
| 2, 4 | Rust, Pony, Ada, Granule, Eiffel |
| 2, 5 | Rust, Ada, Zig, Granule, Oberon, Eiffel |
| 2, 7 | Rust, Pony, Ada, Zig, Eiffel |
| 4, 5 | Rust, Haskell, Ada, Granule, Eiffel |
| 4, 7 | Rust, Pony, Haskell, Ada, Eiffel |
| 5, 7 | Rust, Haskell, Ada, Zig, Eiffel |
| 7, 8 | Rust, Pony, Erlang, Ada, Eiffel |
| 1 | Rust, Pony, Erlang, OCaml, Haskell, Ada, Chapel, Zig |
| 2 | Rust, Pony, Ada, Zig, Granule, Oberon, Eiffel |
| 4 | Rust, Pony, Haskell, Ada, Granule, Eiffel |
| 5 | Rust, Haskell, Ada, Zig, Granule, Oberon, Eiffel |
| 7 | Rust, Pony, Erlang, OCaml, Haskell, Ada, Zig, Eiffel |
| 8 | Rust, Pony, Erlang, Ada, Chapel, Eiffel |
| aucun | Rust, Pony, Erlang, OCaml, Haskell, Ada, Chapel, Zig, Granule, Carp, Oberon, Eiffel |

## 8. Décisions et discriminants

[Choix d’auteur] Chaîne de validation en quatre maillons navigables dans les deux sens : cellule de matrice avec couverture, relation, preuve et note ; décision K7PL attachée au constituant, repris, adapté, écarté, différé ou témoin ; objectif projeté et discriminant observable avec condition de falsification écrite avant mesure ; état daté du discriminant revenant dans la ligne de décision sans réécrire la relation historique.

[Fait documenté] Assertion ultime portée par le corps et non par l’annexe : la conjonction des trois axes dans un seul langage, performance bas niveau native et parallèle, sûreté mémoire sans ramasse-miettes ni comptage de références, exécution durable et isolation effective, avec absence de triangle de compromis comme hypothèse à éprouver sur charges communes. Mesurer chaque axe séparément laisse la conjonction non éprouvée, donc au moins une famille de charges communes tenant les trois axes ensemble, falsifiable si un axe ne tient que par contournement hors langage.

[Fait documenté] Confrontation Pony : la lecture de Pony sans ramasse-miettes est contredite par ORCA, collecteur concurrent par acteur fondé sur propriété et comptage de références, DOI 10.1145/3133896, les capacités rendant le protocole concurrent et le passage sans copie possibles sans supprimer le collecteur. La revendication recevable devient GC par acteur co-conçu avec les capacités, et tout comparatif d’ensemble sur l’axe mémoire déclare ce biais avant mesure.

[Fait documenté] Tension interne sur le comptage résiduel : absence de comptage revendiquée en conclusion de la spec, emploi possible par la couche 1 là où le partage est gradué, donc revendication à lire par couche et par régime de partage, avec comptage résiduel mesuré plutôt que supposé nul, constituants K7-MEM-03 et K7-MEM-04.

[Inférence] La cellule choisit le comparatif, pas le seuil : un langage couvrant un constituant au niveau norme ou article, avec relation d’influence déclarée, est candidat de comparatif local sur ce constituant ; un langage couvrant plusieurs familles dans un même régime est candidat de benchmark d’ensemble sur les axes concernés, biais GC ou RC déclaré dans la cellule. Ordre conservé : méthode, discriminants, seuils et langages, aucun seuil ni comparateur final arrêté dans le pilote.

[Fait documenté] Assertions sans discriminant imaginable en l’état dans le registre des assertions : 31, dont absence d’exigence sur le coût de compilation, systèmes réels sans échelle, fragment T0 non délimité, prédictibilité sans dispersion, résilience moins éprouvée sans échelle d’épreuve, chacune demandant un ajout d’auteur pour devenir falsifiable.

[Fait documenté] Décision de filiation APL : les deux grandes filiations de surface, Lisp pour la couche 2 parenthésée et les macros, APL pour la couche 3 tacite et les glyphes, se lisent côte à côte dans le réseau des influences et dans la vue matrice APL, sans parent unique. Le discriminant de K7-MAC-08 reste lisibilité et coût d’apprentissage en utilisabilité, la cellule FIXAPL couverte désignant un comparatif local sur l’assemblage des trains, les cellules BQN et J partielles des comparatifs locaux sur Choose et Agenda, sous réserve des références étiquetées pour BQN et FIXAPL.

## 9. Limites, arbitrages en attente et questions restantes

[Fait documenté] Limites de la restructuration à facettes : facettes de couche, de feature, de design et de modèle mémoire assignées depuis les traits et traces déjà présents dans le document, inconnu explicite quand la source manque, aucune vérification primaire nouvelle des modèles mémoire au-delà des sources déjà citées, et valeurs multiples à valider entité par entité par Cyprien.

[Fait documenté] Limites du pilote : sources à la tête 915c6d6c et au 27 décembre 2026, aucune vérification primaire nouvelle, aucune mesure exécutée, aucun dépôt modifié, 80 constituants et identifiants candidats non arbitrés, définitions sourcées par un ancrage principal, discriminants représentatifs non exhaustifs, prototype limité à une famille et douze langages sous règle de citation stricte, références normatives établies pour une minorité des 74 entités, filiation APL comprise avec trois références pleines, deux partielles et trois sans norme ni article repérés et mention à établir ailleurs, parentés sans citation primaire par ligne, traits des noms en déclaration seule en hypothèses de lecture.

[Inférence] Inconnus avant pilote d’usage : coût réel par cellule complète, accord entre codeurs, taille des treillis par vue, transposabilité à Verso des annotations et renvois contrôlés, le pilote étant l’étape qui transforme ces inférences en faits ou les réfute à coût borné.

### Journal des arbitrages en attente, prêt à trancher

| N° | Arbitrage | Options contrastées | Décision de Cyprien |
|---:|---|---|---|
| 1 | Généalogie déclarée sans trace | inclure les 33 noms étiquetés déclaration d’auteur, ou limiter aux filiations tracées |  |
| 2 | Lieu de l’annexe | annexe dans la spec, ou document compagnon séparé |  |
| 3 | Graphes publiés | trois graphes séparés, ou matrice seule, ou arbre de synthèse unique |  |
| 4 | Granularité des lignes | 80 constituants en 14 familles, ou grain des assertions, ou grain par axe |  |
| 5 | Profondeur de codage | complète sur familles discriminantes et conjonctions, ou uniforme, ou noyau seul |  |
| 6 | Vocabulaire des relations | socle fermé de sept types, ou vocabulaire étendu |  |
| 7 | Unité des colonnes | entité versionnée, ou langage entier avec version en attribut |  |
| 8 | Parentés non revendiquées | codées avec statut explicite, ou registre limité aux filiations assumées |  |
| 9 | Fiabilité du codage | double codage avec kappa pondéré publié, ou codage d’auteur unique déclaré |  |
| 10 | Régime des données | registre tabulaire versionné, ou ontologie OWL, ou document figé par édition |  |
| 11 | Discriminant non conforme | réouverture automatique de la décision, ou maintien avec justification révisée |  |
| 12 | Lignes de preuve externe | codées comme mécanismes quand une bibliothèque vérifiée les porte, ou descriptives hors couverture |  |

### Questions d’identité et de trait restantes

- Claire : version précise, CLAIRE3, CLAIRE4 ou XL Claire, identité du langage tranchée.
- Tea : langage de Jorge Nunes tranché, source primaire du livre blanc de 2000 restant à vérifier.
- Cypher : graphie corrigée, périmètre entre Cypher, openCypher et GQL à tenir dans chaque citation.
- ed et sed : périmètre POSIX contre extensions GNU à nommer quand elles sont invoquées.
- ECL : HPCC Systems tranché, version du manuel à épingler à chaque citation.
- RTL de GCC : incarnation tranchée, version de GCC à épingler, comparaison avec WAT inscrite en relation de comparaison.
- Analytica : Lumina tranché, écart entre le livre de 1990 et la syntaxe actuelle à porter en note.
- Janus : concurrent par contraintes tranché, la ligne source du classement visait le Janus réversible et reste à corriger dans les registres amont.
- Red : stratification couche haute et Red/System, exception de citation de la spécification d’auteur à étiqueter.
- Oz : périmètre entre langage en général et Mozart 1 avec contraintes et distribution.
- Verilisp : générateur Verilog depuis Common Lisp à confirmer, auteur d’origine à retrouver.
- TRAC : langage de Mooers à confirmer, version T64 ou T84 ayant compté.
- Alef : langage Plan 9 de Winterbottom à confirmer contre sa lignée Newsqueak et Limbo.
- SPARQL : graphie SPARKQL d’origine signalée, forme SPARQL retenue dans le pilote.
- Traits des 33 noms en déclaration seule : hypothèses de lecture du registre des relations à valider ou corriger nom par nom.
- Références normatives ou scientifiques des entités en mention à établir : recherche à mener famille par famille avant tout codage complet.

[Choix d’auteur] Question de fond laissée ouverte par le pilote : la généalogie de lecture, de texte et de logique entre-t-elle dans le dossier par l’annexe, auquel cas ses comparatifs locaux valident des assertions écrites et rattachées, ou reste-t-elle à la déclaration et au wiki, auquel cas ses langages sont des témoins extérieurs assumés.
