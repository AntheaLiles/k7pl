-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
--
-- SPDX-License-Identifier: CC-BY-4.0

import VersoManual
import SpecExt
import SpecExt.CodeArtifacts

open Verso.Genre Manual
open SpecExt
open SpecExt.CodeArtifacts

#doc (Manual) "Artefacts exécutables expérimentaux" =>
%%%
number := false
tag := "experimental-code-artifacts"
%%%

Les définitions K du projet résident dans le dossier `lexicon/` : `lexicon/lexemes/` pour les lemmes, mots primitifs du
langage, `lexicon/syntax/` pour les règles de structure et le sucre
syntaxique. Chaque bloc K de ce document affiche l'un de ces fichiers, lu à l'élaboration ; le
fichier en est l'unique copie et la source éditable. Les blocs K de sémantique du sous-langage K7PL ci-dessous sont la
source éditable normative pour ce sous-langage expérimental, répartie entre ses lemmes et le module qui les compose. Le
modèle K7OS séparé est explicitement non normatif : il explore une hypothèse de profil sans l'imposer au langage. Le
contrôleur TypeScript exécuté par Deno vérifie les résultats des exemples. Le tableau des résultats attendus
est un outil de vérification et n'est pas normatif. Verso l'extrait dans `src/k/.build/generated/` à chaque construction. La grammaire des couches et les inclusions
qu'elle refuse sont affichées au chapitre 5 (§{num "sec:c5-s-expressions-universelles"}[]).

La commande `lake exe spec --extract-code-only` effectue uniquement l'extraction, sans produire le site ; elle vérifie
aussi que chaque fichier K de `lexicon/` est affiché par un bloc K.
`make k-check` compile la sémantique du sous-langage et exécute ses exemples.
`make k-boundary-check` compile séparément le modèle K7OS et vérifie ses trois résultats.
`make k-layers-check` compile la grammaire des couches et vérifie les listings de ce document.
L'affichage ne valide pas le code : les compilateurs et tests restent responsables de vérifier les fichiers.

# Définition K expérimentale

Le sous-langage compte quatre lemmes : les littéraux entiers et booléens, `+`, `<` et `select`.

```K (file := "lexicon/lexemes/literals.k")
```

```K (file := "lexicon/lexemes/add.k")
```

```K (file := "lexicon/lexemes/lt.k")
```

```K (file := "lexicon/lexemes/select.k")
```

Le module `LEXICON` compose ces lemmes en une définition exécutable.

```K (file := "lexicon/lexicon.k")
```

# Lecture des textes par couches

Deux lecteurs lisent un texte, et leurs codes, avec les messages de l'annexe {num "sec:annexe-a-codes"}[], leur sont
communs.

```K (file := "lexicon/syntax/codes.k")
```

Le premier voit un texte comme une suite d'expressions, selon la grammaire des couches ; sa syntaxe lexicale est tenue à
part du module des règles. Le module `REFUSALS` rend, pour chaque inclusion refusée, son code et son message.

```K (file := "lexicon/syntax/reader.k")
```

```K (file := "lexicon/syntax/tokens.k")
```

```K (file := "lexicon/syntax/refusals.k")
```

Le second, le module `BALANCE`, voit un texte comme un flux de délimiteurs qu'il empile et dépile. Il lit aussi un texte
dont les délimiteurs ne s'apparient pas, et en signale chaque défaut avec la ligne du délimiteur en cause. Les deux
lecteurs doivent s'accorder sur chaque texte vérifié.

```K (file := "lexicon/syntax/stream.k")
```

```K (file := "lexicon/syntax/balance.k")
```

# Modèle d'exécution K7OS : frontière native (profil non normatif)

Ce bloc est un modèle d'exploration du système envisagé, pas une règle du langage K7PL. Le booléen passé à nativeWrite
représente uniquement l'hypothèse abstraite d'une frontière appliquée. Il ne modélise ni une MMU, ni un IOMMU, ni une
isolation matérielle particulière.

```K (file := "lexicon/models/native-boundary.k")
```

# Résultats attendus des exemples

La commande `make k-check` compare le résultat de chaque programme de `tests/examples/` à la valeur
attendue ci-dessous. Le contrôleur exécute K et Lean sur le même fichier. Il vérifie le type et la
valeur du résultat K et compare la valeur obtenue par Lean. Les fichiers du sous-répertoire
`native-boundary/` relèvent du contrôle K7OS séparé.

```exampleResults (file := "src/k/.build/generated/example-results.json")
{
  "add.k7": "6",
  "select.k7": "3"
}
```
