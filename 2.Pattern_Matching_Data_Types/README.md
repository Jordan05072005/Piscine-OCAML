# 🧩 Piscine OCaml — Filtrage par motif et types de données

> *Des listes, des tuples, des types inventés de toutes pièces… et pour finir, une cellule vivante simulée en OCaml.*

Ce dossier contient mes solutions au module **Pattern Matching and Data Types** de la piscine OCaml de l'école 42. Son thème : le **filtrage par motif** (`match`) et les **types construits** (listes, n-uplets, types variants), avec une seconde partie entièrement consacrée à la **biologie de l'ADN**.

![OCaml](https://img.shields.io/badge/OCaml-5.2-EC6813?logo=ocaml&logoColor=white)
![Compilateur](https://img.shields.io/badge/compilateur-ocamlopt-blue)
![Style](https://img.shields.io/badge/style-fonctionnel-2bb24c)
![École](https://img.shields.io/badge/école-42-black)

---

> ## 🧬 Avant de lire les exercices ADN : le cours illustré
>
> Les exercices 04 à 08 simulent la fabrication d'une protéine à partir de l'ADN. Pas besoin de connaître la biologie : j'ai écrit un **cours complet, illustré et accessible**, qui part de zéro.
>
> ### 👉 [De l'ADN aux protéines : comment le vivant se fabrique](docs/README_ADN.md)
>
> Au programme : la cellule, la double hélice, la copie en ARN, le ribosome qui lit trois lettres à la fois, les 20 acides aminés, les protéines les plus connues, le rôle du cerveau… avec des schémas, des tableaux et un lexique de tous les termes techniques.

---

## 📑 Sommaire

1. [Les règles du jeu](#-les-règles-du-jeu)
2. [Lancer le projet](#-lancer-le-projet)
3. [Compétences acquises](#-compétences-acquises)
4. [Partie 1 : listes et motifs](#-partie-1--listes-et-motifs)
5. [Partie 2 : l'ADN en OCaml](#-partie-2--ladn-en-ocaml)
6. [Les concepts clés, expliqués simplement](#-les-concepts-clés-expliqués-simplement)
7. [Les pièges que j'ai rencontrés](#-les-pièges-que-jai-rencontrés)
8. [En résumé](#-en-résumé)

---

## 🎯 Les règles du jeu

| Règle | Conséquence |
|---|---|
| 🧠 Style **fonctionnel obligatoire** | Pas de variable modifiable : on calcule de nouvelles valeurs au lieu de modifier les anciennes. Seuls les affichages font exception. |
| 🚫 `for`, `while` et `open` interdits | Toute répétition passe par la récursion et le filtrage par motif |
| 🔒 Fonctions autorisées par exercice | Le plus souvent **aucune** : on reconstruit soi-même l'inversion de liste, la conversion en chaîne… |
| 🧬 Code intégré d'un exercice à l'autre | À partir de l'ex05, chaque fichier recopie le code des exercices précédents |
| 🧪 Un exécutable de test par exercice | Chaque fichier contient sa propre suite de tests |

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
cd ex00
ocamlopt encode.ml
./a.out
```

### Explorer dans l'interpréteur

```ocaml
#use "encode.ml";;
encode ['a'; 'a'; 'b'];;
```

L'interpréteur affiche le **type** de chaque fonction : c'est le moyen le plus rapide de vérifier qu'il correspond à celui demandé par le sujet.

---

## 🧠 Compétences acquises

| Domaine | Ce que j'ai appris |
|---|---|
| 🎯 **Filtrage par motif** | `match ... with`, découper une liste (`[]`, `x :: reste`, `[x]`), un tuple, plusieurs niveaux d'un coup, motifs combinés avec `\|`, le joker `_`, le mot-clé `as` |
| 📋 **Listes** | Construire avec `::`, parcourir récursivement, inverser avec un accumulateur, comprendre pourquoi une liste se construit « à l'envers » |
| 📦 **Tuples** | Créer des couples et des triplets, les découper dans un motif, distinguer `(a, b)` de `[a; b]` |
| 🏷️ **Types construits** | Alias de type (`type phosphate = string`), types variants (`A \| T \| C \| G`), types composés (`nucleotide list`) |
| 🔣 **Polymorphisme** | Lire et écrire des signatures avec `'a`, garder une fonction utilisable avec n'importe quel type |
| 🧠 **Style fonctionnel** | Séparer le calcul de l'affichage, ne rien modifier, renvoyer de nouvelles valeurs |
| 🧱 **Architecture** | Découper un problème en petites fonctions de premier niveau, chacune avec un seul rôle |
| 🎲 **Aléatoire** | Le module `Random`, l'initialisation du générateur, les nombres pseudo-aléatoires |
| 🔢 **Algorithmes** | Codage par plages, intersection de listes, code de Gray et XOR, suite « regarde et dis » |
| 🧬 **Modélisation** | Traduire un système réel (la biologie de l'ADN) en types et en fonctions |
| 🔍 **Lecture d'erreurs** | Comprendre les messages de type d'OCaml et les warnings de `match` non exhaustif |

---

## 📋 Partie 1 : listes et motifs

| Ex. | Fichier | Fonction | Type | Notion clé |
|---|---|---|---|---|
| 00 | `encode.ml` | `encode` | `'a list -> (int * 'a) list` | Compter les répétitions, accumulateur |
| 01 | `crossover.ml` | `crossover` | `'a list -> 'a list -> 'a list` | Éléments communs à deux listes |
| 02 | `gray.ml` | `gray` | `int -> unit` | Code de Gray, XOR, module `String` |
| 03 | `sequence.ml` | `sequence` | `int -> string` | Suite « regarde et dis », réutilisation d'`encode` |

### 🗜️ Ex00 — `encode` : la compression par plages

Le **codage par plages** (*run-length encoding*) remplace les répétitions par un compteur : `"aaabbb"` devient `"3a3b"`.

```ocaml
encode ['a'; 'a'; 'a'; 'b'; 'b'; 'b']   (* [(3, 'a'); (3, 'b')] *)
encode [1; 2; 2; 1]                     (* [(1, 1); (2, 2); (1, 1)] *)
encode []                               (* [] *)
```

L'astuce : comparer chaque élément avec **son voisin**, grâce au motif `h1 :: (h2 :: _ as t)`. Tant qu'ils sont égaux, on augmente le compteur ; dès qu'ils diffèrent, on enregistre le groupe. La fonction est **polymorphe** : elle marche avec des caractères, des nombres ou des chaînes.

### ✂️ Ex01 — `crossover` : ce que deux listes ont en commun

Renvoie les éléments présents dans les deux listes. Une liste vide d'un côté donne une liste vide.

### 🔢 Ex02 — `gray` : changer un seul bit à la fois

Le **code de Gray** ordonne les combinaisons de bits pour qu'on ne change **qu'un seul bit** d'une valeur à la suivante :

```
Binaire normal :  00  01  10  11      01 → 10 : deux bits changent ❌
Code de Gray   :  00  01  11  10      01 → 11 : un seul bit change ✅
```

Une formule célèbre permet de le calculer : **`gray(i) = i XOR (i décalé d'un bit vers la droite)`**. Ma version la reproduit sur des chaînes de caractères, avec un compteur binaire écrit à la main.

```
# gray 3
000 001 011 010 110 111 101 100
```

### 🗣️ Ex03 — `sequence` : la suite « regarde et dis »

Chaque terme **décrit** le précédent à voix haute :

```
1          →  « un 1 »
11         →  « deux 1 »
21         →  « un 2, un 1 »
1211       →  « un 1, un 2, deux 1 »
111221     →  …
```

C'est exactement le travail d'`encode` ! Tout le calcul se fait sur des **listes de chiffres**, et la conversion en chaîne n'a lieu qu'à la toute fin.

> 💡 Curiosité : en partant de 1, cette suite ne contient jamais de chiffre supérieur à 3.

---

## 🧬 Partie 2 : l'ADN en OCaml

Ces exercices reproduisent, étape par étape, la fabrication d'une protéine dans une cellule. Pour comprendre la biologie derrière chaque fonction, voir le [cours illustré](docs/README_ADN.md).

```mermaid
flowchart LR
    A["🔤 'A'<br/>un caractère"] -->|"ex04<br/>generate_nucleotide"| B["🧱 Nucléotide"]
    B -->|"ex05<br/>generate_helix"| C["🧬 Hélice"]
    C -->|"ex05<br/>complementary_helix"| D["🧬 Brin complémentaire"]
    C -->|"ex06<br/>generate_rna"| E["📄 ARN"]
    E -->|"ex07<br/>generate_bases_triplets"| F["🔠 Triplets"]
    F -->|"ex07<br/>decode_arn"| G["🛠️ Protéine"]
```

| Ex. | Fichier | Biologie | Ce que j'ai codé |
|---|---|---|---|
| 04 | `nucleotides.ml` | La brique de l'ADN | Les types `phosphate`, `deoxyribose`, `nucleobase`, `nucleotide`, et `generate_nucleotide` |
| 05 | `helix.ml` | Un brin d'ADN | `generate_helix` (aléatoire), `helix_to_string`, `complementary_helix` |
| 06 | `rna.ml` | La copie en ARN | Le type `rna`, l'ajout de la base `U`, `generate_rna` |
| 07 | `ribosome.ml` | La lecture par le ribosome | `generate_bases_triplets`, le type `aminoacid`, `decode_arn`, `string_of_protein` |
| 08 | `life.ml` | Tout le processus | Une fonction qui affiche chaque étape, de l'ADN à la protéine |

### 🧱 Ex04 — Inventer ses propres types

Première rencontre avec les **types variants** : on crée un type dont on choisit toutes les valeurs possibles.

```ocaml
type nucleobase = A | T | C | G | None
type nucleotide = phosphate * deoxyribose * nucleobase
```

`A`, `T`, `C`, `G` n'existaient pas avant cette ligne : c'est la déclaration du type qui les crée, exactement comme `true` et `false` pour le type `bool`.

### 🧬 Ex05 — Une hélice aléatoire et son double

- `generate_helix` tire des bases au hasard avec `Random.int 4`, sans oublier `Random.self_init ()` pour obtenir une hélice différente à chaque lancement.
- `complementary_helix` applique les règles d'appariement : **A ↔ T**, **C ↔ G**.

```
Hélice        :  A T C G A
Complémentaire:  T A G C T
```

### 📄 Ex06 — La photocopie en ARN

L'ARN est le brin complémentaire, mais avec **U à la place de T**. Il faut donc **modifier** le type `nucleobase`… et OCaml signale alors chaque `match` qui ne traite pas encore `U`.

```
Hélice :  A T C G A
ARN    :  U A G C U
```

### ⚙️ Ex07 — Le ribosome

L'ARN est découpé en **triplets** (le dernier, s'il est incomplet, est ignoré), puis chaque triplet est traduit en **acide aminé** grâce à un grand `match` sur le tableau du code génétique, jusqu'au premier `Stop`.

```
Hélice   :  T A C   C G A   A A G   A T T
ARN      :  A U G   G C U   U U C   U A A
Protéine :   Met  –  Ala  –  Phe    (STOP)
```

Les motifs combinés rendent le tableau très lisible :

```ocaml
| (G, C, A) | (G, C, C) | (G, C, G) | (G, C, U) -> Ala
```

### 🌱 Ex08 — La vie, du début à la fin

Une seule fonction enchaîne toutes les étapes et affiche chacune clairement : de l'hélice générée jusqu'à la protéine obtenue.

---

## 💡 Les concepts clés, expliqués simplement

### 🎯 Le filtrage par motif

`match` compare une valeur à une liste de **formes**, et exécute la première qui correspond, en nommant les morceaux au passage.

```ocaml
match liste with
| [] -> "vide"
| [x] -> "un seul élément"
| premier :: reste -> "plusieurs éléments"
```

| Motif | Correspond à |
|---|---|
| `[]` | une liste vide |
| `[x]` | une liste d'exactement un élément |
| `x :: reste` | une liste d'au moins un élément |
| `a :: b :: reste` | au moins deux éléments |
| `(a, b, c)` | un triplet, découpé en trois |
| `A \| T` | l'un **ou** l'autre |
| `_` | n'importe quoi (qu'on ignore) |
| `motif as nom` | découpe **et** garde un nom pour le tout |

Bonus : OCaml vérifie qu'**aucun cas n'est oublié**, et le signale par un warning.

### 📋 Une liste, c'est une pile

On ne travaille que **par le haut** : `::` ajoute devant, et le motif `x :: reste` lit le premier élément. Une liste se construit donc naturellement **à l'envers** quand on accumule, d'où les fonctions d'inversion.

| Opérateur | Rôle | Exemple |
|---|---|---|
| `::` | ajoute un élément devant une liste | `1 :: [2; 3]` → `[1; 2; 3]` |
| `@` | colle deux listes (lent, recopie tout) | `[1] @ [2]` → `[1; 2]` |
| `^` | colle deux **chaînes** | `"ab" ^ "c"` → `"abc"` |

### 🏷️ Virgule, point-virgule, étoile

| Écriture | Signification |
|---|---|
| `(a, b, c)` | un **triplet** (une valeur) |
| `[a; b; c]` | une **liste** de trois éléments |
| `a; b; c` | trois **instructions** l'une après l'autre |
| `int * char` | le **type** d'un couple |
| `(int * 'a) list` | le type d'une **liste de couples** |

---

## 🪤 Les pièges que j'ai rencontrés

| Piège | Ce qui se passe | La solution |
|---|---|---|
| `int * 'a list` | OCaml lit `int * ('a list)` : un couple, pas une liste | Parenthèses : `(int * 'a) list` |
| `(a; b; c)` | Une suite d'instructions, pas un triplet | `(a, b, c)` avec des virgules |
| `[count, value]` | Une liste contenant **un** couple | `[count; value]` pour deux éléments |
| `A`, `B`, `C` comme variables | Les majuscules sont des **constructeurs** | Variables en minuscules : `a`, `b`, `c` |
| `h1 :: (c :: _ as t)` pour des triplets | `t` commence à `c` : les triplets se chevauchent | `a :: b :: c :: t` |
| `h :: t` sur une `string` | Une chaîne n'est pas une liste en OCaml | Travailler sur des listes, convertir à la fin |
| Deux fonctions annotées avec `'a` | Le même `'a` désigne le même type : conflit | Un autre nom (`'b`) ou pas d'annotation |
| `t (...)` dans un appel | On appelle une liste comme une fonction | Séparer les arguments : `aux t (...)` |
| `Random` toujours identique | Le générateur part de la même graine | `Random.self_init ()` au début |
| `print_bool`, `printf` seul | N'existent pas | `string_of_bool`, `Printf.printf` |
| `!` pour « non » | `!` lit une variable `ref` | `not (...)` |
| Ajouter `U` au type | Tous les `match` deviennent incomplets | Compléter chaque `match` signalé par OCaml |

---

## 🧭 En résumé

Ce module m'a appris à :

- 🎯 **découper les données** avec le filtrage par motif, plutôt que de les interroger avec des `if` ;
- 🏷️ **inventer des types** sur mesure pour représenter un problème réel ;
- 📋 **penser en listes** : construire, parcourir, inverser, sans jamais rien modifier ;
- 🧱 **architecturer** un programme en petites fonctions qui s'emboîtent ;
- 🧬 **modéliser le vivant** : de l'ADN à la protéine, en passant par l'ARN et le ribosome.

> *Pour la partie biologie, tout est expliqué dans 👉 [De l'ADN aux protéines](docs/README_ADN.md).*
