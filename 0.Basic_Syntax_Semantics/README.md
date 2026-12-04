# 🐫 Piscine OCaml — Module 00 : Syntaxe de base et sémantique

> *Premiers pas en OCaml : des valeurs, des types, des fonctions… et beaucoup de récursion.*

Ce dépôt contient mes solutions au premier module de la **piscine OCaml de l'école 42**. L'objectif : découvrir un langage **fonctionnel**, fortement typé, en apprenant à penser sans boucles `for` ni `while`, uniquement avec des **fonctions récursives**.

![OCaml](https://img.shields.io/badge/OCaml-5.2-EC6813?logo=ocaml&logoColor=white)
![Compilateur](https://img.shields.io/badge/compilateur-ocamlopt-blue)
![École](https://img.shields.io/badge/école-42-black)

---

## 📑 Sommaire

1. [Les règles du jeu](#-les-règles-du-jeu)
2. [Lancer le projet](#-lancer-le-projet)
3. [Compétences acquises](#-compétences-acquises)
4. [Les exercices](#-les-exercices)
5. [Les concepts clés, expliqués simplement](#-les-concepts-clés-expliqués-simplement)
6. [Les pièges que j'ai rencontrés](#-les-pièges-que-jai-rencontrés)
7. [En résumé](#-en-résumé)

---

## 🎯 Les règles du jeu

Ce module impose des contraintes fortes, qui obligent à changer complètement sa façon de programmer :

| Règle | Conséquence |
|---|---|
| 🚫 `for`, `while` et `open` interdits | Toute répétition passe par la **récursion** |
| 🔒 Une liste de fonctions autorisées par exercice | Impossible de s'appuyer sur la bibliothèque standard : on reconstruit tout |
| 🎯 Sortie exacte au caractère près | Un espace ou un retour à la ligne en trop = exercice raté |
| 🧪 Un exécutable de test par exercice | Chaque fichier contient sa propre suite de tests dans un `let ()` |
| ⛔ Pas de `;;` dans les fichiers | Il est réservé à l'interpréteur |

---

## 🚀 Lancer le projet

### Activer l'environnement OCaml

Le compilateur et les outils OCaml sont installés dans un environnement isolé, propre au projet (l'équivalent d'un `venv` en Python). Avant toute chose, place-toi à la **racine du projet**, c'est-à-dire dans le dossier parent (`../`), et active l'environnement :

```bash
cd ..
source setup.sh
```

> ⚠️ Il faut utiliser `source` et non `./setup.sh` : sinon, l'environnement est activé dans un terminal séparé et disparaît aussitôt.

Le premier lancement installe tout (compter quelques minutes, le temps de compiler OCaml). Ensuite, il suffit de relancer `source setup.sh` **dans chaque nouveau terminal** pour réactiver l'environnement.

Pour vérifier que tout est prêt :

```bash
ocamlopt -version
```

### Compiler et exécuter un exercice

```bash
cd ex00
ocamlopt ft_test_sign.ml
./a.out
```

### Tester dans l'interpréteur

```bash
utop
```

```ocaml
#use "ft_test_sign.ml";;
ft_test_sign 42;;
```

### Nettoyer les fichiers de compilation

`ocamlopt` génère des fichiers intermédiaires (`.cmi`, `.cmx`, `.o`) qu'il ne faut pas rendre :

```bash
rm -f ex*/*.cmi ex*/*.cmx ex*/*.o ex*/a.out
```

---

## 🧠 Compétences acquises

| Domaine | Ce que j'ai appris |
|---|---|
| 🧱 **Syntaxe** | `let`, `let ... in`, `if ... then ... else` comme expression, la séparation des instructions avec `;` |
| 🏷️ **Types** | `int`, `char`, `string`, `bool`, `unit`, les annotations de type, l'inférence automatique |
| 🔁 **Récursion** | Remplacer les boucles par des fonctions qui s'appellent elles-mêmes, avec un cas d'arrêt |
| 🎒 **Accumulateurs** | Transporter un résultat partiel d'un appel à l'autre |
| 🔤 **Caractères** | La table ASCII, `int_of_char`, `char_of_int`, le décalage de lettres avec `mod` |
| 📝 **Chaînes** | `String.get`, `String.length`, `String.map`, l'immuabilité des chaînes |
| 🧩 **Fonctions d'ordre supérieur** | Passer une fonction en paramètre (prédicats), fonctions anonymes avec `fun` |
| 🛠️ **Outillage** | Compiler avec `ocamlopt`, explorer avec `utop`, `#use`, `#trace`, gérer un environnement avec `opam` |
| 🧪 **Tests** | Écrire des suites de tests qui couvrent les cas limites (0, négatifs, chaîne vide) |
| 🔎 **Rigueur** | Respecter une sortie au caractère près, vérifier ses résultats avec `wc`, `tr` et `cat -A` |

---

## 📚 Les exercices

| Ex. | Fonction | Type | Ce qu'elle fait | Notion clé |
|---|---|---|---|---|
| 00 | `ft_test_sign` | `int -> unit` | Affiche `positive` ou `negative` | `if` comme expression, `unit` |
| 01 | `ft_countdown` | `int -> unit` | Compte à rebours jusqu'à 0 | Première récursion |
| 02 | `ft_power` | `int -> int -> int` | Calcule une puissance | Récursion qui **renvoie** une valeur |
| 03 | `ft_print_alphabet` | `unit -> unit` | Affiche l'alphabet | Calcul sur les codes ASCII |
| 04 | `ft_print_comb` | `unit -> unit` | Combinaisons de 3 chiffres croissants | Récursion à plusieurs paramètres |
| 05 | `ft_print_rev` | `string -> unit` | Affiche une chaîne à l'envers | Parcours d'une chaîne par indice |
| 06 | `ft_string_all` | `(char -> bool) -> string -> bool` | Vérifie un prédicat sur chaque caractère | Fonctions en paramètre |
| 07 | `ft_is_palindrome` | `string -> bool` | Teste si une chaîne est un palindrome | Comparaison en miroir |
| 08 | `ft_rot_n` | `int -> string -> string` | Chiffre de César | `String.map`, `mod 26` |
| 09 | `ft_print_comb2` | `unit -> unit` | Combinaisons de deux nombres de 00 à 99 | Formatage et dernier élément |

### 🔢 Ex00 — `ft_test_sign`

Le premier contact avec OCaml. On découvre que le `if ... then ... else` **renvoie une valeur**, et que les fonctions qui affichent renvoient `()`, la seule valeur du type `unit` (l'équivalent de `void` en C).

```
positive   ← ce que la fonction affiche
- : unit = ()   ← ce qu'elle renvoie (vu dans l'interpréteur)
```

### ⏳ Ex01 — `ft_countdown`

La première fonction récursive : on affiche `n`, puis on recommence avec `n - 1`, jusqu'à 0. Le mot-clé `let rec` est obligatoire pour qu'une fonction ait le droit de s'appeler elle-même. Cas particulier : un nombre négatif n'affiche que `0`.

### ⚡ Ex02 — `ft_power`

Cette fois, la récursion **calcule** un résultat au lieu d'afficher :

```
2⁴ = 2 × 2³ = 2 × 2 × 2² = … = 2 × 2 × 2 × 2 × 1
```

Le cas d'arrêt est une puissance 0, qui vaut toujours 1.

### 🔤 Ex03 — `ft_print_alphabet`

Impossible d'écrire `'a' + 1` en OCaml : le langage ne mélange jamais les types. Il faut passer par le code ASCII :

```
'a'  →  int_of_char  →  97  →  + 1  →  98  →  char_of_int  →  'b'
```

Contrainte du sujet : un seul `print_char` pour les lettres, ce qui interdit de tricher en affichant les 26 lettres une par une.

### 🎲 Ex04 — `ft_print_comb`

Il faut afficher les 120 combinaisons de trois chiffres strictement croissants, de `012` à `789`. L'astuce : quand un chiffre atteint son maximum, le suivant repart **juste au-dessus du précédent**, ce qui garantit qu'on ne produit jamais de doublon comme `987` ou `999`.

```
018 → 019 → 023     (c repart à b + 1)
089 → 123           (b et c repartent juste au-dessus de a)
```

Vérification : `./a.out | tr ',' '\n' | wc -l` doit afficher **120**.

### 🔄 Ex05 — `ft_print_rev`

On parcourt la chaîne de la **fin vers le début**, avec un indice qui descend jusqu'à 0. Le piège : la chaîne vide ne doit rien afficher, pas même un retour à la ligne.

### ✅ Ex06 — `ft_string_all`

Première fonction **d'ordre supérieur** : elle reçoit une autre fonction (un **prédicat**, de type `char -> bool`) et l'applique à chaque caractère.

```ocaml
let is_digit c = c >= '0' && c <= '9'
ft_string_all is_digit "0123456789"    (* true *)
ft_string_all is_digit "O12EAS67B9"    (* false *)
```

On profite d'une propriété de `&&` : dès qu'une condition est fausse, la suite n'est même pas évaluée.

### 🪞 Ex07 — `ft_is_palindrome`

On compare le caractère `i` avec son **miroir** à l'indice `longueur − 1 − i`, en s'arrêtant au milieu. La chaîne vide est un palindrome.

```
r a d a r
↑       ↑   identiques
  ↑   ↑     identiques   → palindrome ✅
```

### 🔐 Ex08 — `ft_rot_n`

Le **chiffre de César** : chaque lettre avance de `n` crans dans l'alphabet, en revenant au début après `z`. La clé est de raisonner sur la **position dans l'alphabet** (0 à 25) et d'utiliser le modulo :

```
nouvelle position = (position + n) mod 26
```

Les chiffres et la ponctuation restent intacts. Et le sujet cache un message : `ft_rot_n 1 "NBzlk qnbjr !"` donne… **`"OCaml rocks !"`** 🎉

### 🔢 Ex09 — `ft_print_comb2`

Les 4 950 paires de nombres `00 01, 00 02, … 98 99`. Deux difficultés : afficher les nombres sur **deux chiffres** (le zéro devant), et ne **pas** mettre de virgule après la dernière paire.

Vérification : `./a.out | tr ',' '\n' | wc -l` doit afficher **4950**.

---

## 💡 Les concepts clés, expliqués simplement

### 🔁 La récursion remplace les boucles

En C, on répète avec une boucle. En OCaml, une fonction s'appelle elle-même avec un problème plus petit, jusqu'à un **cas d'arrêt** :

```ocaml
let rec compte n =
  if n < 0 then ()          (* cas d'arrêt *)
  else begin
    print_int n;
    print_char '\n';
    compte (n - 1)          (* problème plus petit *)
  end
```

### 🧱 `let` et `let ... in`

| Forme | Portée | Exemple |
|---|---|---|
| `let x = ...` | tout le fichier | une fonction principale |
| `let x = ... in ...` | seulement l'expression qui suit | une fonction d'aide interne |

### 🔗 Le `;` sépare, il ne termine pas

Le `;` veut dire « fais ceci, **puis** cela ». On le met **entre** deux instructions, jamais après la dernière d'un bloc. Et OCaml ignore totalement l'indentation : seuls les mots-clés et les parenthèses (ou `begin ... end`) délimitent les blocs.

### 🏷️ Les types ne se mélangent jamais

| Opération | Entiers | Flottants | Chaînes |
|---|---|---|---|
| Addition / concaténation | `+` | `+.` | `^` |
| Égalité | `=` | `=` | `=` |
| Différent | `<>` | `<>` | `<>` |

`==` et `!=` existent aussi, mais comparent l'**emplacement en mémoire**, pas la valeur : à éviter.

### 🧩 Les fonctions sont des valeurs

Une fonction peut être passée en paramètre, comme un nombre :

```ocaml
String.map (fun c -> if c = 'a' then '*' else c) "banana"    (* "b*n*n*" *)
```

---

## 🪤 Les pièges que j'ai rencontrés

| Piège | Ce qui se passe | La solution |
|---|---|---|
| `ft_test_sign -7` | Lu comme « `ft_test_sign` moins 7 » | Toujours `ft_test_sign (-7)` |
| `if a then x; y` | `y` s'exécute **toujours** | Regrouper avec `begin ... end` |
| Un `;` en fin de bloc | `Syntax error` sur la ligne suivante | Pas de `;` après la dernière instruction |
| Une fonction qui s'appelle sans `rec` | `Unbound value` | Écrire `let rec` |
| `'a' + 1` | Erreur de type | Passer par `int_of_char` / `char_of_int` |
| `fun x -> x` suivi d'autres lignes | Tout fusionne en une seule expression | Commencer chaque définition par `let` |
| `print_bool` | N'existe pas | `string_of_bool` puis `print_endline` |
| Le décalage d'indice | Une chaîne de longueur 5 va de 0 à 4 | Toujours tester la chaîne vide |

---

## 🧭 En résumé

Ce premier module m'a appris à :

- 🧠 **penser récursif** plutôt qu'itératif ;
- 🏷️ **faire confiance au système de types**, qui détecte les erreurs avant même l'exécution ;
- 🔎 **être rigoureux** sur les sorties, au caractère près ;
- 🧪 **tester les cas limites** : zéro, négatifs, chaîne vide, dernier élément ;
- 🛠️ **utiliser les outils** de l'écosystème OCaml : `ocamlopt`, `utop`, `opam`.

> *« By Odin, by Thor! Use your brain!!! »* — le sujet, qui avait raison.
