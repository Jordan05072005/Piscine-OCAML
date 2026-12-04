# 🔁 Piscine OCaml — Récursivité et fonctions d'ordre supérieur

> *Des fonctions qui s'appellent elles-mêmes, des fonctions qui prennent d'autres fonctions… et, au bout du chemin, le calcul de π.*

Ce dossier contient mes solutions au deuxième module de la **piscine OCaml de l'école 42**. Son thème : la **récursivité** sous toutes ses formes (simple, imbriquée, mutuelle, terminale) et les **fonctions d'ordre supérieur**, c'est-à-dire les fonctions qui reçoivent d'autres fonctions en paramètre.

![OCaml](https://img.shields.io/badge/OCaml-5.2-EC6813?logo=ocaml&logoColor=white)
![Compilateur](https://img.shields.io/badge/compilateur-ocamlopt-blue)
![Récursion](https://img.shields.io/badge/boucles-0-red)
![École](https://img.shields.io/badge/école-42-black)

---

> ## 📚 Quatre fonctions célèbres, quatre histoires
>
> Plusieurs exercices de ce module reproduisent des fonctions qui ont marqué l'histoire des mathématiques et de l'informatique. Chacune a son propre README, accessible et illustré :
>
> | Exercice | Fonction | L'histoire à découvrir |
> |---|---|---|
> | 02 | 🧮 [Ackermann](ex02/README.md) | La fonction qui a révélé les limites du calcul, jusqu'à Turing |
> | 03 | 🔄 [Tak](ex03/README.md) | Un chronomètre pour ordinateurs, et la surprise de McCarthy |
> | 04 | 🐇 [Fibonacci](ex04/README.md) | Des lapins, des tournesols et le nombre d'or |
> | 05 | 💑 [Hofstadter](ex05/README.md) | Deux suites inséparables… qui cachent elles aussi le nombre d'or |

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

Ce module ajoute des contraintes très particulières, qui obligent à être ingénieux :

| Règle | Conséquence |
|---|---|
| 🚫 `match` et `with` **interdits** | Tout se fait avec des `if ... then ... else` |
| 🚫 `for`, `while` et `open` interdits | Toute répétition passe par la récursion |
| ☝️ **Une seule** définition `let` de premier niveau par exercice | Les fonctions d'aide sont imbriquées avec `let ... in` |
| ⚡ Récursion **terminale** exigée pour Fibonacci, `ft_sum` et Leibniz | Avec un temps d'exécution **linéaire** : plus lent = zéro |
| ♾️ Une récursion **infinie** = zéro | Tous les cas, même négatifs, doivent finir par s'arrêter |
| 🔒 Aucune fonction de la bibliothèque dans le code de l'exercice | Seuls les opérateurs (`+`, `^`, `*.`…) sont permis, et toutes les fonctions dans le `let ()` des tests |

---

## 🚀 Lancer le projet

### Activer l'environnement OCaml

À la **racine du projet** (le dossier parent, `../`), active l'environnement isolé qui contient le compilateur :

```bash
cd ..
source setup.sh
```

> ⚠️ Utilise bien `source`, et non `./setup.sh`, sinon l'environnement disparaît aussitôt. Relance la commande dans chaque nouveau terminal.

### Compiler et exécuter un exercice

```bash
cd ex04
ocamlopt fibonacci.ml
./a.out
```

### Voir une récursion travailler

Dans l'interpréteur, `#trace` affiche chaque appel et chaque résultat :

```ocaml
#use "ackermann.ml";;
#trace ackermann;;
ackermann 1 2;;
```

---

## 🧠 Compétences acquises

| Domaine | Ce que j'ai appris |
|---|---|
| 🔁 **Récursivité** | Les cas d'arrêt, la récursion simple, double, imbriquée et mutuelle |
| ⚡ **Récursion terminale** | Reconnaître un appel terminal, utiliser des accumulateurs, éviter le dépassement de pile |
| ⏱️ **Complexité** | Distinguer un algorithme linéaire d'un algorithme exponentiel (Fibonacci naïf : 331 millions d'appels pour `F(40)`) |
| 🧩 **Fonctions d'ordre supérieur** | Passer une fonction en paramètre, fonctions anonymes `fun`, application partielle `(( * ) 2)` |
| 🔣 **Polymorphisme** | Lire et écrire `('a -> 'a) -> 'a -> int -> bool`, garder une fonction valable pour tous les types |
| 🏷️ **Arguments optionnels** | `?str` avec valeur par défaut, appel avec `~str:` |
| 🧱 **Imbrication** | Tout faire tenir dans une seule définition, grâce aux fonctions internes |
| 🔢 **Flottants** | Les opérateurs `+.`, `*.`, `/.`, `**`, la valeur spéciale `nan`, `atan` |
| 📐 **Mathématiques** | Sommes Σ, points fixes, convergence de suites, calcul de π par la formule de Leibniz |
| 📜 **Culture informatique** | Ackermann, Turing, Takeuchi, McCarthy, Fibonacci, Hofstadter, le nombre d'or |

---

## 📚 Les exercices

| Ex. | Fichier | Fonction | Type | Notion clé |
|---|---|---|---|---|
| 00 | `repeat_x.ml` | `repeat_x` | `int -> string` | Récursion simple, concaténation `^` |
| 01 | `repeat_string.ml` | `repeat_string` | `?str:string -> int -> string` | Argument optionnel |
| 02 | `ackermann.ml` | `ackermann` | `int -> int -> int` | Récursion imbriquée · [📖 README](ex02/README.md) |
| 03 | `tak.ml` | `tak` | `int -> int -> int -> int` | Récursion triple · [📖 README](ex03/README.md) |
| 04 | `fibonacci.ml` | `fibonacci` | `int -> int` | Récursion terminale, accumulateurs · [📖 README](ex04/README.md) |
| 05 | `hofstadter_mf.ml` | `hfs_f`, `hfs_m` | `int -> int` | Récursion mutuelle · [📖 README](ex05/README.md) |
| 06 | `iter.ml` | `iter` | `(int -> int) -> int -> int -> int` | Fonction en paramètre |
| 07 | `converges.ml` | `converges` | `('a -> 'a) -> 'a -> int -> bool` | Point fixe, polymorphisme |
| 08 | `ft_sum.ml` | `ft_sum` | `(int -> float) -> int -> int -> float` | Somme Σ terminale |
| 09 | `leibniz_pi.ml` | `leibniz_pi` | `float -> int` | Approcher π |

### ✖️ Ex00 — `repeat_x` : répéter un caractère

```ocaml
repeat_x 5      (* "xxxxx" *)
repeat_x 0      (* "" *)
repeat_x (-1)   (* "Error" *)
```

Première récursion du module : on colle un `"x"` devant la répétition de `n - 1` caractères, jusqu'à `0`, qui donne la chaîne vide. Sans `match`, on enchaîne les `if ... then ... else`, sans oublier qu'**OCaml n'a pas de `return`** : la valeur renvoyée est celle de toute l'expression.

### 🔂 Ex01 — `repeat_string` : un argument facultatif

```ocaml
repeat_string ~str:"what" 3   (* "whatwhatwhat" *)
repeat_string 2               (* "xx" : str vaut "x" par défaut *)
```

Découverte des **arguments optionnels** : `?(str = "x")` donne une valeur par défaut, et l'appelant peut la remplacer avec `~str:`. L'argument optionnel doit toujours être suivi d'un argument normal, ici `n`.

### 🧮 Ex02 — `ackermann` : la fonction qui explose

```ocaml
ackermann 2 3   (* 9 *)
ackermann 4 1   (* 65533, après près de 3 milliards d'appels *)
```

Une définition de trois lignes, une **récursion imbriquée** (`A(m − 1, A(m, n − 1))`), et des valeurs qui grandissent plus vite que tout ce qu'on peut imaginer : `A(4, 2)` a 19 729 chiffres. Le sujet prévient qu'un dépassement de pile est normal sur des valeurs trop grandes.

👉 **[Toute l'histoire : de Hilbert à la machine de Turing](ex02/README.md)**

### 🔄 Ex03 — `tak` : se renvoyer la balle

```ocaml
tak 18 12 6             (* 7, après 63 609 appels *)
tak 23498 98734 98776   (* 98776, en un seul appel *)
```

Quatre appels récursifs à chaque étape, mais des résultats toujours petits. Ce n'est pas la **taille** des nombres qui rend la fonction lente, c'est leur **ordre** : si `y < x` est faux dès le départ, elle répond immédiatement.

👉 **[L'histoire d'un chronomètre pour ordinateurs](ex03/README.md)**

### 🐇 Ex04 — `fibonacci` : la récursion terminale

```ocaml
fibonacci 6     (* 8 *)
fibonacci 90    (* 2880067194370816120, la plus grande valeur qui tient dans un int *)
```

La version naïve fait **331 millions d'appels** pour `F(40)`. La version exigée transporte les deux derniers termes dans des **accumulateurs** et avance d'un cran à chaque appel : 40 étapes au lieu de 331 millions, et aucun risque pour la pile.

```
fibo 0 0 1  →  fibo 1 1 1  →  fibo 2 1 2  →  fibo 3 2 3  →  …
```

👉 **[Des lapins de 1202 aux tournesols et au nombre d'or](ex04/README.md)**

### 💑 Ex05 — `hfs_f` et `hfs_m` : la récursion mutuelle

```
F(n) = n − M(F(n − 1))        M(n) = n − F(M(n − 1))
```

Deux suites qui ont **besoin l'une de l'autre**. OCaml lit un fichier de haut en bas, donc impossible de définir l'une avant l'autre : on les définit **ensemble** avec `let rec ... and ...`, ce qui compte comme une seule définition.

👉 **[Les suites de Hofstadter et le secret du nombre d'or](ex05/README.md)**

### 🌀 Ex06 — `iter` : appliquer une fonction n fois

```ocaml
iter (fun x -> x * 2) 2 4      (* 32 : 2 → 4 → 8 → 16 → 32 *)
iter (fun x -> x * x) 2 4      (* 65536 *)
```

Première **fonction d'ordre supérieur** : `iter` reçoit une autre fonction en paramètre et l'appelle comme n'importe quelle fonction.

### 🎯 Ex07 — `converges` : trouver un point fixe

Un **point fixe** est une valeur qui ne bouge plus : `f(x) = x`. La fonction vérifie si, en partant d'une valeur, on y arrive en au plus `n` itérations.

```ocaml
converges (fun x -> x / 2) 2 2   (* true  : 2 → 1 → 0, et 0 / 2 = 0 *)
converges (( * ) 2) 2 5          (* false : 2 → 4 → 8 → … ne s'arrête jamais *)
```

Deux subtilités : l'ordre des tests (vérifier le point fixe **avant** de conclure que les itérations sont épuisées) et le type **polymorphe** `('a -> 'a)` : la fonction marche avec des entiers, des flottants ou des chaînes.

### ➕ Ex08 — `ft_sum` : le grand Σ

```ocaml
ft_sum (fun i -> float_of_int (i * i)) 1 10   (* 385. : 1 + 4 + 9 + … + 100 *)
ft_sum (fun i -> float_of_int i) 10 1         (* nan : bornes inversées *)
```

L'équivalent du symbole mathématique **Σ**, en récursion terminale : l'addition se fait **dans l'argument** de l'appel récursif, avec un accumulateur. Preuve que ça tient : `ft_sum` sur 100 millions de termes ne provoque aucun dépassement de pile.

### 🥧 Ex09 — `leibniz_pi` : calculer π

La formule de Leibniz approche π par une somme infinie :

```
π = 4 × (1 − 1/3 + 1/5 − 1/7 + 1/9 − …)
```

La fonction renvoie le nombre d'itérations nécessaires pour que l'écart avec la valeur de référence `4 × arctan 1` passe sous un `delta` donné.

| Delta | Termes additionnés |
|---|---|
| `0.5` | 2 |
| `0.1` | 10 |
| `0.01` | 100 |
| `0.001` | 1 000 |
| `0.000001` | ≈ 1 000 000 |

Chaque chiffre de précision en plus coûte **dix fois plus** d'itérations : la formule de Leibniz est belle, mais très lente. Et comme la somme **oscille** au-dessus puis en dessous de π, il faut mesurer la **distance** à π, et non seulement vérifier qu'on l'a dépassé.

---

## 💡 Les concepts clés, expliqués simplement

### ⚡ La récursion terminale

Un appel est **terminal** quand c'est la **dernière action** de la fonction : son résultat est renvoyé tel quel, sans calcul autour.

```ocaml
1 + compter (n - 1)          (* ❌ il reste « 1 + » à faire après l'appel *)
aide (n - 1) (papier + 1)    (* ✅ le calcul est fait AVANT, dans l'argument *)
```

L'image de la **file d'attente** :

- **non terminale** : chaque personne demande à la suivante et **attend** sa réponse pour y ajouter 1 ; toute la file reste immobile ;
- **terminale** : on fait passer un **papier** où chacun ajoute 1 avant de partir ; personne n'attend. Le papier, c'est l'**accumulateur**.

Une fonction terminale n'occupe pas de place sur la pile : OCaml la transforme en simple boucle.

### 🧱 Une seule définition, des fonctions imbriquées

Quand le type imposé ne laisse pas de place pour un accumulateur (`fibonacci : int -> int`), la récursion passe dans une fonction d'aide **interne** :

```ocaml
let fibonacci = fun (n : int) : int ->
  let rec fibo = fun base a b -> ... in   (* l'aide, invisible de l'extérieur *)
  if n < 0 then -1 else fibo 0 0 1
```

### 🧩 Les fonctions sont des valeurs

```ocaml
iter (fun x -> x + 1) 0 5     (* une fonction anonyme *)
iter (( * ) 2) 1 10           (* la multiplication, à laquelle il manque un argument *)
```

`( * ) 2` est une **application partielle** : la multiplication attend deux nombres, on ne lui en donne qu'un, et on obtient la fonction « multiplier par 2 ». Attention aux espaces : `(*` ouvrirait un commentaire.

### 🔢 Les entiers et les flottants ne se mélangent pas

| Opération | `int` | `float` |
|---|---|---|
| Addition, soustraction | `+`, `-` | `+.`, `-.` |
| Multiplication, division | `*`, `/` | `*.`, `/.` |
| Puissance | à écrire soi-même | `**` |
| Conversion | `float_of_int 3` → `3.` | `int_of_float 3.7` → `3` |

---

## 🪤 Les pièges que j'ai rencontrés

| Piège | Ce qui se passe | La solution |
|---|---|---|
| `f -7` | Lu comme « `f` moins 7 » | Toujours `f (-7)` |
| `hfs_m n - 1` | Lu comme `(hfs_m n) - 1` : récursion infinie | `hfs_m (n - 1)` |
| `if n < 0 then "Error";` puis la suite | OCaml n'a pas de `return` | Mettre la suite dans le `else` |
| Un `let` local terminé par `;` | Erreur de syntaxe | Toujours `let ... in` |
| Un `;` après la dernière instruction | Avale la définition suivante | Pas de `;` en fin de bloc |
| `===`, `==` | `===` n'existe pas, `==` compare les adresses | Toujours `=` |
| `!` pour « non » | `!` lit une référence | `not (...)` |
| `Nan` | Constructeur inconnu | `nan` en minuscules |
| `f i + total` sur des flottants | `+` n'accepte que des `int` | `+.` |
| `(-1) ** i` | `**` attend des flottants | Tester la parité avec `mod 2` |
| `print_bool` | N'existe pas | `string_of_bool` puis `print_endline` |
| `let rec` oublié | `Unbound value` | Toute fonction qui s'appelle elle-même a besoin de `rec` |
| `x` comparé au résultat booléen | `'a` devient `bool` | Comparer `x` et `f x`, pas le résultat de l'appel |
| `delta = 0.` dans Leibniz | L'écart n'atteint jamais 0 : boucle infinie | Traiter ce cas comme invalide |

---

## 🧭 En résumé

Ce module m'a appris à :

- 🔁 **penser récursif** dans toutes ses variantes : simple, double, imbriquée, mutuelle ;
- ⚡ **écrire des récursions terminales** avec des accumulateurs, et comprendre pourquoi elles comptent ;
- ⏱️ **mesurer le coût** d'un algorithme, et voir une même suite passer de 331 millions d'appels à 40 ;
- 🧩 **manipuler les fonctions comme des valeurs** : les passer, les créer à la volée, les appliquer partiellement ;
- 📜 **découvrir l'histoire de l'informatique** à travers Ackermann, Turing, Takeuchi, Fibonacci et Hofstadter.

> *« Please note that "I got stuck in an infinite loop while reading the foreword" is not a valid excuse for not doing the exercises. »* — le sujet
