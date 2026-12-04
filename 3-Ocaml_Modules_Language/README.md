# 🃏 Piscine OCaml — Le langage des modules (1)

> *« Couleurs, valeurs, cartes et paquets, le tout relié dans une conception intelligente. »*

Ce dossier contient mes solutions au module **OCaml's modules language - 1** de la piscine OCaml de l'école 42. Son thème : **les modules d'OCaml**, c'est-à-dire l'art de découper un programme en briques indépendantes, de cacher ce qui doit l'être, et d'emboîter ces briques les unes dans les autres.

![OCaml](https://img.shields.io/badge/OCaml-5.2-EC6813?logo=ocaml&logoColor=white)
![Compilateur](https://img.shields.io/badge/compilateur-ocamlopt-blue)
![Modules](https://img.shields.io/badge/modules-imbriqués-8a2be2)
![Cartes](https://img.shields.io/badge/cartes-52-darkred)
![École](https://img.shields.io/badge/école-42-black)

Bienvenue à la table de jeu ! Dans ce module, on ne joue pas encore aux cartes…
on **fabrique le jeu lui-même**, pièce par pièce, comme des poupées russes :
une couleur, puis une valeur, puis une carte, puis un paquet entier de 52 cartes mélangées.

---

## 📑 Sommaire

1. [Compétences acquises](#-compétences-acquises)
2. [Vue d'ensemble : les poupées russes](#-vue-densemble--les-poupées-russes)
3. [Mise en route](#-mise-en-route)
4. [Règles du jeu](#-règles-du-jeu)
5. [ex00 — Les couleurs](#-ex00--les-couleurs-colorml)
6. [ex01 — Les valeurs](#-ex01--les-valeurs-valueml)
7. [ex02 — Les cartes](#-ex02--les-cartes-cardml)
8. [ex03 — Le paquet](#-ex03--le-paquet-deckmli--deckml)
9. [Boîte à outils](#-boîte-à-outils)
10. [Les pièges classiques](#-les-pièges-classiques)
11. [Bilan](#-bilan)

---

## 🎯 Compétences acquises

| Compétence | Ce que ça veut dire concrètement |
|---|---|
| 📦 **Modules (fichiers)** | Chaque fichier `.ml` est un module : `Color.ml` devient `Color`, utilisable avec `Color.toString` |
| 🪆 **Modules imbriqués** | `module Color = struct ... end` dans un autre module, accès en chaîne : `Deck.Card.Value.As` |
| 📜 **Interfaces (`.mli`) et signatures (`sig`)** | Décrire *ce qu'un module promet* avec `val`, sans montrer *comment il le fait* |
| 🙈 **Types abstraits** | `type t` sans définition : le reste du programme ne peut pas tricher, il passe par les fonctions du module |
| 🧮 **Ordre total et comparaison** | Écrire un `compare` qui renvoie `-1 / 0 / 1`, et construire `min`, `max`, `best` par-dessus |
| 🔁 **`List.fold_left`, `List.map`, `List.iter`, `List.filter`** | Parcourir et transformer des listes sans boucle, façon « vrais codeurs » |
| 🎲 **Aléatoire** | `Random.self_init ()` et `Random.int` pour mélanger un paquet |
| 💥 **Exceptions** | `invalid_arg`, `failwith`, et les attraper proprement avec `try ... with` |
| 🧱 **Tuples** | Représenter une carte comme `(valeur, couleur)` et la décomposer avec `let (v, c) = ...` |
| 🛠️ **Compilation multi-fichiers** | Compiler dans le bon ordre : interface → implémentation → `main` |

---

## 🧭 Vue d'ensemble : les poupées russes

Chaque exercice fabrique une **brique**, et chaque brique est **rangée dans la suivante** :

```mermaid
flowchart LR
    C["🎨 <b>Color</b><br/><i>ex00</i><br/>♠ ♥ ♦ ♣"]
    V["🔢 <b>Value</b><br/><i>ex01</i><br/>2 3 … 10 J Q K A"]
    K["🂡 <b>Card</b><br/><i>ex02</i><br/>1 valeur + 1 couleur<br/>ex : A♠"]
    D["🎴 <b>Deck</b><br/><i>ex03</i><br/>52 cartes<br/>mélangées"]

    C -->|"4 couleurs"| K
    V -->|"13 valeurs"| K
    K -->|"4 × 13 = 52 cartes"| D

    classDef color fill:#ffe5ec,stroke:#c9184a,stroke-width:2px,color:#000
    classDef value fill:#e0f2fe,stroke:#0369a1,stroke-width:2px,color:#000
    classDef card fill:#fef9c3,stroke:#a16207,stroke-width:2px,color:#000
    classDef deck fill:#dcfce7,stroke:#15803d,stroke-width:2px,color:#000
    class C color
    class V value
    class K card
    class D deck
```

Et voici comment chaque brique est **emboîtée** dans le code :

```mermaid
flowchart TB
    subgraph DECK["🎴 Deck — le paquet"]
        direction TB
        subgraph CARD["🂡 Card — la carte"]
            direction LR
            COLOR["🎨 Color<br/>Spade · Heart<br/>Diamond · Club"]
            VALUE["🔢 Value<br/>T2 … T10<br/>Jack · Queen · King · As"]
        end
    end

    style DECK fill:#dcfce7,stroke:#15803d,stroke-width:2px,color:#000
    style CARD fill:#fef9c3,stroke:#a16207,stroke-width:2px,color:#000
    style COLOR fill:#ffe5ec,stroke:#c9184a,stroke-width:2px,color:#000
    style VALUE fill:#e0f2fe,stroke:#0369a1,stroke-width:2px,color:#000
```

| Brique | Exercice | Elle contient | Ce qu'elle sait faire | Depuis `main.ml` de l'ex03 |
|---|---|---|---|---|
| 🎨 **Color** | ex00 | les 4 couleurs | les afficher | `Deck.Card.Color.Heart` |
| 🔢 **Value** | ex01 | les 13 valeurs | les afficher, les numéroter, passer à la suivante | `Deck.Card.Value.As` |
| 🂡 **Card** | ex02 | `Color` + `Value` | créer, comparer, trouver la meilleure carte | `Deck.Card.newCard` |
| 🎴 **Deck** | ex03 | `Card` | mélanger, afficher, tirer une carte | `Deck.newDeck ()` |

Pour atteindre une brique, on **ouvre les poupées une par une** avec des points, comme un chemin de dossiers :

```
Deck  .  Card  .  Color  .  Heart
 🎴       🂡       🎨        ♥
```

Chaque exercice **réutilise** le précédent en le copiant dans un `struct`.
À la fin, une seule ligne suffit pour atteindre le cœur du jeu :

```ocaml
Deck.Card.Color.toStringVerbose Deck.Card.Color.Heart   (* "Heart" *)
```

---

## 🚀 Mise en route

À la **racine du projet** (donc depuis un dossier d'exercice : `cd ..`), active l'environnement OCaml :

```bash
source setup.sh
```

Puis, dans chaque dossier d'exercice :

| Exercice | Commande de compilation |
|---|---|
| ex00 | `ocamlopt Color.ml main.ml` |
| ex01 | `ocamlopt Value.ml main.ml` |
| ex02 | `ocamlopt Card.ml main.ml` |
| ex03 | `ocamlopt Deck.mli Deck.ml main.ml` |

Puis `./a.out` pour lancer les tests.

> ⚠️ **L'ordre compte !** Le `.mli` doit être compilé **avant** le `.ml` (il produit le `.cmi`
> dont le compilateur a besoin pour vérifier l'implémentation), et chaque module **avant** ceux qui l'utilisent.

---

## 📏 Règles du jeu

- 🚫 `open`, `for` et `while` sont **interdits** : on écrit `Color.Spade`, jamais `open Color`.
- 🚫 Pas de `;;` dans les fichiers rendus.
- ✅ `match ... with` est autorisé.
- ✅ Chaque exercice fournit un `main.ml` qui **prouve** que tout fonctionne.
- 🧾 Fonctions autorisées, de plus en plus généreuses :

| Exercice | Autorisé |
|---|---|
| ex00 | rien |
| ex01 | `invalid_arg` |
| ex02 | `invalid_arg`, `Printf.sprintf`, module `List` |
| ex03 | tout ce qui précède + `raise` et module `Random` |

---

## 🎨 ex00 — Les couleurs (`Color.ml`)

**Mission :** représenter pique, cœur, carreau et trèfle.

```ocaml
type t = Spade | Heart | Diamond | Club
val all : t list                  (* [Spade; Heart; Diamond; Club] *)
val toString : t -> string        (* "S", "H", "D", "C" *)
val toStringVerbose : t -> string (* "Spade", "Heart", ... *)
```

🧠 **Ce qu'on apprend :**
- un fichier = un module, et on y accède avec un préfixe : `Color.toString Color.Spade` ;
- les **types variants** : chaque constructeur (`Spade`, `Heart`…) est une valeur à part entière ;
- un `match` qui couvre **tous** les cas (pas besoin de `_` : le compilateur vérifie qu'on n'a rien oublié).

| OCaml | Français |
|---|---|
| Spade | ♠️ Pique |
| Heart | ♥️ Cœur |
| Diamond | ♦️ Carreau |
| Club | ♣️ Trèfle |

---

## 🔢 ex01 — Les valeurs (`Value.ml`)

**Mission :** représenter 2, 3, …, 10, valet, dame, roi, as — un ensemble **totalement ordonné**.

```ocaml
type t = T2 | T3 | T4 | T5 | T6 | T7 | T8 | T9 | T10 | Jack | Queen | King | As
val toInt : t -> int          (* T2 → 1 ... As → 13 *)
val next : t -> t             (* As → invalid_arg *)
val previous : t -> t         (* T2 → invalid_arg *)
```

🧠 **Ce qu'on apprend :**
- **pourquoi `T2` et pas `2` ?** Un constructeur doit commencer par une **majuscule** ;
- **les cas limites** : il n'y a rien après l'As ni avant le 2, donc on lève une exception avec un message clair :
  ```ocaml
  | As -> invalid_arg "Value.next: As has no next value"
  ```
- **`toInt` rend l'ordre explicite.** OCaml sait comparer deux constructeurs (selon leur ordre de déclaration),
  mais passer par un vrai nombre est plus sûr et plus lisible.

---

## 🂡 ex02 — Les cartes (`Card.ml`)

**Mission :** assembler une valeur et une couleur pour former une carte.

C'est ici que le module devient une **poupée russe** : `Card.ml` contient `Color` et `Value` comme sous-modules.

```ocaml
module Color = struct ... end   (* copie de l'ex00 *)
module Value = struct ... end   (* copie de l'ex01 *)

type t = Value.t * Color.t      (* une carte = un couple (valeur, couleur) *)
let newCard = fun (v : Value.t) (c : Color.t) : t -> (v, c)
```

| Fonction | Exemple |
|---|---|
| `toString` | `"2S"`, `"10H"`, `"KD"` |
| `toStringVerbose` | `"Card(7, Diamond)"`, `"Card(As, Spade)"` |
| `compare` | `-1`, `0` ou `1`, comme le `compare` de `Pervasives` |
| `max` / `min` | en cas d'égalité → **le premier paramètre** |
| `best` | la meilleure carte d'une liste (la première en cas d'égalité), `invalid_arg` si vide |
| `isOf`, `isSpade`… | `true` / `false` selon la couleur |

🧠 **Ce qu'on apprend :**

**Le type abstrait.** Dans l'interface, `Card.t` est juste `type t`.
Le reste du programme ne sait pas que c'est un tuple : il **doit** passer par `newCard`, `getValue`, `getColor`.
On pourrait remplacer le tuple par un record demain, sans rien casser ailleurs.
*(« Certaines solutions sont meilleures que d'autres… et les loutres, c'est mignon. » 🦦)*

**`List.fold_left`, l'outil des « vrais codeurs ».** `best` parcourt la liste en gardant la meilleure carte vue jusqu'ici :

```ocaml
match cards with
| [] -> invalid_arg "Card.best: empty list"
| first :: rest -> List.fold_left (fun acc x -> if compare acc x < 0 then x else acc) first rest
```

```
acc = 10H
x = AD  → AD bat 10H       → acc = AD
x = JC  → JC ne bat pas AD → acc = AD
x = AS  → égalité (strict) → acc = AD   ✅ la première reste
```

**`List.map` pour générer le jeu complet** sans écrire 52 cartes à la main :

```ocaml
let allOf = fun (color : Color.t) : t list ->
  List.map (fun (v : Value.t) : t -> newCard v color) Value.all
```

---

## 🎴 ex03 — Le paquet (`Deck.mli` + `Deck.ml`)

**Mission :** un paquet de 52 cartes **mélangées**, et la possibilité de tirer une carte.

Pour la première fois, on écrit soi-même **l'interface** :

```ocaml
module Card : sig ... end      (* la signature complète de l'ex02 *)

type t                          (* abstrait ! *)
val newDeck : unit -> t
val toStringList : t -> string list
val toStringListVerbose : t -> string list
val drawCard : t -> Card.t * t
```

🧠 **Ce qu'on apprend :**

**Le `.mli` est un contrat.** Si `Deck.ml` oublie une fonction promise, le compilateur refuse :

```
Error: The implementation Deck.ml does not match the interface Deck.mli:
       The value drawCard is required but not provided
```

**Mélanger sans rien modifier.** Les listes OCaml sont **immuables** : on ne retire jamais une carte, on construit un **nouveau** paquet.
L'algorithme : tirer une carte au hasard, l'ajouter au paquet mélangé, la filtrer du reste… et recommencer.

```ocaml
let card = List.nth deckBase (Random.int (List.length deckBase)) in
build (List.filter (fun c -> c <> card) deckBase) (card :: deck)
```

**Pourquoi le type abstrait est génial ici.** Une liste OCaml ne porte pas sa taille dans son type (`t list 52` n'existe pas).
Mais comme personne ne peut fabriquer un `Deck.t` sans passer par `newDeck`, **tout paquet commence forcément avec 52 cartes**.
La garantie vient de l'encapsulation.

**Tirer une carte = renvoyer deux choses.** L'ancien paquet ne change pas, donc `drawCard` renvoie un couple :

```ocaml
let (card, rest) = Deck.drawCard deck in ...
```

Et sur un paquet vide :

```ocaml
| [] -> failwith "Deck.drawCard: empty deck"     (* lève Failure *)
```

---

## 🧰 Boîte à outils

| Outil | Rôle | Exemple |
|---|---|---|
| `module X = struct ... end` | définir un module dans un fichier | `module Color = struct ... end` |
| `module X : sig ... end` | décrire sa signature | dans `Deck.mli` |
| `val` | déclarer un nom et son type dans une interface | `val all : t list` |
| `type t` | type abstrait | contenu caché aux autres modules |
| `List.map f l` | transformer chaque élément | `List.map Card.toString deck` |
| `List.iter f l` | faire une action sur chaque élément | `List.iter print_endline l` |
| `List.fold_left f init l` | accumuler un résultat | `best` |
| `List.filter p l` | garder les éléments qui vérifient `p` | retirer une carte |
| `List.nth l i` | élément d'indice `i` (sans le retirer) | tirage au hasard |
| `List.mem x l` | `x` est-il dans `l` ? | vérifier qu'aucune carte ne manque |
| `Random.self_init ()` | graine aléatoire différente à chaque lancement | début de `newDeck` |
| `Random.int n` | entier entre `0` et `n - 1` | choisir une carte |
| `fst` / `snd` | premier / second élément d'une paire | `fst (Deck.drawCard deck)` |
| `invalid_arg "msg"` | lève `Invalid_argument` | `next As`, `best []` |
| `failwith "msg"` | lève `Failure` | `drawCard` sur paquet vide |
| `try ... with` | attraper une exception | tester les cas d'erreur |

---

## 🪤 Les pièges classiques

| Piège | Symptôme | Correction |
|---|---|---|
| `type Value = ...` | `Syntax error` | un nom de **type** commence par une minuscule : `type t` |
| `module Card` sans `=` | `Syntax error` | `module Card = struct ... end` |
| `type t = (Value.t, Color.t)` | erreur de syntaxe | le type d'un tuple s'écrit avec `*` : `Value.t * Color.t` |
| `fun (a: t, b: t)` | un seul paramètre (un tuple !) | `fun (a : t) (b : t)` |
| `==` pour comparer | marche « par chance » | `=` compare les valeurs, `==` les adresses |
| `Random.self_init;` | le paquet est toujours le même | `Random.self_init ()` |
| `Card.toString fst draw` | trop d'arguments | `Card.toString (fst draw)` |
| `ocamlopt Deck.ml Deck.mli` | `Could not find the .cmi file` | `.mli` **avant** `.ml` |
| oubli d'une fonction du `.mli` | `is required but not provided` | tout ce qui est promis doit exister |
| `Pervasives.compare` | `Unbound module` en OCaml 5 | `compare` ou `Stdlib.compare` |
| `try ... with` au milieu d'une séquence | le `with` avale la suite | entourer de parenthèses |

---

## 🏁 Bilan

À la fin de ce module, tu sais :

- ✅ découper un programme en **modules** et les **imbriquer** ;
- ✅ écrire une **interface** (`.mli`) et faire respecter ce **contrat** par le compilateur ;
- ✅ **cacher** l'implémentation derrière un **type abstrait** pour protéger tes invariants ;
- ✅ manipuler les listes avec `map`, `iter`, `filter` et `fold_left` au lieu de boucles ;
- ✅ gérer l'**aléatoire** et les **exceptions** proprement.

Et accessoirement, tu as un jeu de 52 cartes parfaitement mélangé. 🃏
La suite logique ? Une partie de bataille… mais ça, c'est une autre histoire.
