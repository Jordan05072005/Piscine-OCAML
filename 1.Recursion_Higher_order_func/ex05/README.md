# 💑 Les suites Femme et Homme de Hofstadter

> *Deux suites inséparables, qui ont besoin l'une de l'autre pour exister… et qui cachent le nombre d'or.*

Ce document explique, sans prérequis, ce que sont les suites de Hofstadter, qui les a inventées, comment deux fonctions peuvent s'appeler l'une l'autre, et pourquoi on y retrouve le célèbre **nombre d'or**, auquel une grande partie est consacrée.

---

## 📑 Sommaire

1. [Deux suites qui forment un couple](#1-deux-suites-qui-forment-un-couple)
2. [Un calcul à la main, pas à pas](#2-un-calcul-à-la-main-pas-à-pas)
3. [À quoi ressemblent-elles ?](#3-à-quoi-ressemblent-elles-)
4. [Qui est Douglas Hofstadter ?](#4-qui-est-douglas-hofstadter-)
5. [La récursion mutuelle](#5-la-récursion-mutuelle)
6. [La surprise : le nombre d'or](#6-la-surprise--le-nombre-dor)
7. [🌟 Le nombre d'or expliqué](#7--le-nombre-dor-expliqué)
8. [Ce qu'elles nous apprennent en programmation](#8-ce-quelles-nous-apprennent-en-programmation)
9. [Pour aller plus loin](#9-pour-aller-plus-loin)

---

## 1. Deux suites qui forment un couple

Les suites de Hofstadter sont **deux** suites de nombres, appelées **F** (*Female*, « Femme ») et **M** (*Male*, « Homme ») :

```
F(0) = 1
F(n) = n − M(F(n − 1))     pour n > 0

M(0) = 0
M(n) = n − F(M(n − 1))     pour n > 0
```

Regarde bien : pour calculer **F**, on a besoin de **M**… et pour calculer **M**, on a besoin de **F** ! Aucune des deux ne peut être calculée seule. Elles sont inséparables, comme un couple.

> 💡 Les noms « Femme » et « Homme » n'ont **aucun sens biologique**. Ce sont de simples étiquettes, choisies pour illustrer l'idée de deux éléments qui forment une paire et dépendent l'un de l'autre.

Et pour couronner le tout, chaque formule contient un appel **imbriqué** : dans `M(F(n − 1))`, on calcule d'abord `F(n − 1)`, puis on se sert du résultat comme argument de `M`.

---

## 2. Un calcul à la main, pas à pas

Calculons `F(2)` :

```
F(2) = 2 − M(F(1))              ← il faut d'abord F(1)

    F(1) = 1 − M(F(0))          ← il faut F(0)
         F(0) = 1               ← cas de base
    F(1) = 1 − M(1)             ← il faut maintenant M(1)
         M(1) = 1 − F(M(0))
              M(0) = 0          ← cas de base
         M(1) = 1 − F(0)
              = 1 − 1 = 0
    F(1) = 1 − 0 = 1

F(2) = 2 − M(1)                 ← on remplace F(1) par 1
     = 2 − 0                    ← M(1) vaut 0 (calculé plus haut)
     = 2
```

On passe sans cesse d'une suite à l'autre, comme une conversation où chacun attend la réponse de l'autre avant de parler.

---

## 3. À quoi ressemblent-elles ?

| n | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| **F(n)** | 1 | 1 | 2 | 2 | 3 | 3 | 4 | 5 | 5 | 6 | 6 |
| **M(n)** | 0 | 0 | 1 | 2 | 2 | 3 | 4 | 4 | 5 | 6 | 6 |

Les deux suites :

- **avancent lentement** : elles augmentent de 0 ou de 1 à chaque étape, jamais plus ;
- **marchent presque côte à côte** : la plupart du temps, `F(n)` et `M(n)` sont égales.

### 🔍 Le secret de leurs désaccords

Sur les 1 000 premières valeurs, F et M ne sont différentes que **15 fois**, pour ces valeurs de `n` :

```
0, 1, 2, 4, 7, 12, 20, 33, 54, 88, 143, 232, 376, 609, 986
```

Ajoute 1 à chacun de ces nombres :

```
1, 2, 3, 5, 8, 13, 21, 34, 55, 89, 144, 233, 377, 610, 987
```

Ce sont… **les nombres de Fibonacci** ! Le couple F et M ne se dispute qu'aux moments dictés par la suite de Fibonacci. Ce n'est pas un hasard, et la suite de ce document explique pourquoi : tout est lié au nombre d'or.

---

## 4. Qui est Douglas Hofstadter ?

**Douglas Hofstadter** est un chercheur américain en **sciences cognitives**, c'est-à-dire l'étude de la pensée et de l'intelligence.

En 1979, il publie un livre devenu culte : ***Gödel, Escher, Bach : les Brins d'une Guirlande Éternelle***. Il y tisse des liens entre :

- 🔢 **Kurt Gödel**, un mathématicien qui a montré que certaines vérités mathématiques ne peuvent pas être démontrées ;
- 🖼️ **M. C. Escher**, un artiste célèbre pour ses dessins impossibles, comme deux mains qui se dessinent l'une l'autre ;
- 🎼 **Jean-Sébastien Bach**, dont certaines œuvres musicales se répondent et s'emboîtent à l'infini.

Le fil conducteur : l'**autoréférence** (quelque chose qui parle de soi-même) et la **récursion** (quelque chose qui se définit à partir de lui-même). Le livre a reçu le **prix Pulitzer** en 1980.

Les suites Femme et Homme y apparaissent comme exemple de **récursion mutuelle** : deux définitions qui se référencent l'une l'autre, exactement comme les mains d'Escher qui se dessinent mutuellement.

### 📺 Le clin d'œil du sujet

Le sujet dit : *« Un hommage à M. Hofstadter. Pas Leonard, hélas »*. C'est une référence à **Leonard Hofstadter**, l'un des personnages principaux de la série ***The Big Bang Theory***. Son nom serait un hommage au physicien **Robert Hofstadter**, prix Nobel de physique en 1961… qui était le père de Douglas !

---

## 5. La récursion mutuelle

### Le principe

Une fonction **récursive** s'appelle elle-même. Une **récursion mutuelle**, c'est quand **deux fonctions s'appellent l'une l'autre**.

L'exemple le plus simple : savoir si un nombre est pair ou impair.

- un nombre est **pair** si le nombre juste avant lui est **impair** ;
- un nombre est **impair** si le nombre juste avant lui est **pair** ;
- et 0 est pair.

```
est_pair(4)
→ est_impair(3)
→ est_pair(2)
→ est_impair(1)
→ est_pair(0)
→ vrai !
```

### Le problème de l'ordre de lecture

OCaml lit un fichier **de haut en bas**, et une fonction ne peut utiliser que ce qui est défini **au-dessus** d'elle. Avec deux fonctions qui s'appellent mutuellement, c'est impossible : peu importe laquelle on écrit en premier, elle aura besoin de l'autre, qui n'existe pas encore.

### La solution : les définir ensemble

OCaml permet de définir plusieurs fonctions **en même temps**, avec `let rec ... and ...` :

```ocaml
let rec est_pair n =
  if n = 0 then true else est_impair (n - 1)
and est_impair n =
  if n = 0 then false else est_pair (n - 1)
```

Le mot-clé `and` signifie : *« ces fonctions naissent ensemble, et chacune connaît l'autre »*. C'est exactement ce qu'il faut pour F et M.

> ⚠️ Le sujet précise que **chaque suite ne doit être implémentée qu'une seule fois**. La récursion mutuelle est donc la bonne approche : F et M sont chacune écrites une fois, et s'appellent l'une l'autre.

---

## 6. La surprise : le nombre d'or

Calculons des valeurs beaucoup plus grandes, et comparons-les à `n` divisé par un certain nombre, **1,618…** :

| n | F(n) | M(n) | n ÷ 1,618… |
|---|---|---|---|
| 10 | 6 | 6 | 6,18 |
| 100 | 62 | 62 | 61,8 |
| 1 000 | 618 | 618 | 618,03 |
| 100 000 | 61 804 | 61 804 | 61 803,4 |

C'est frappant : les deux suites suivent de très près `n ÷ 1,618…`.

Ce nombre mystérieux, **1,618…**, c'est le **nombre d'or**. Une définition faite de soustractions et d'appels imbriqués, en apparence chaotique, produit une croissance d'une régularité parfaite, guidée par l'un des nombres les plus célèbres des mathématiques.

C'est exactement le genre de surprise qui passionnait Hofstadter : **des règles simples, appliquées en boucle, qui font émerger un ordre caché**.

---

## 7. 🌟 Le nombre d'or expliqué

### 🔢 Sa valeur

```
φ = (1 + √5) / 2 = 1,6180339887…
```

On le note **φ**, la lettre grecque *phi* (prononcer « fi »). Ses décimales ne s'arrêtent **jamais** et ne se répètent **jamais** : comme π, c'est un nombre **irrationnel**.

### ✂️ D'où il vient : l'art de bien couper

Prends une baguette et coupe-la en deux morceaux, un grand et un petit. Il existe **une seule** façon de la couper pour que :

```
baguette entière ÷ grand morceau  =  grand morceau ÷ petit morceau
```

```
|◀──────────── baguette entière ────────────▶|
|◀──────── grand morceau ───────▶|◀─ petit ─▶|
```

Avec cette coupe, les deux rapports valent exactement **φ = 1,618…**

Les mathématiciens grecs de l'Antiquité, comme **Euclide**, l'appelaient le « partage en extrême et moyenne raison ». Plus tard, on l'a surnommé « la divine proportion ». Ce qui fascine, c'est que le **tout** est au **grand** ce que le **grand** est au **petit** : une harmonie qui se reproduit à toutes les échelles.

### 🎩 Ses tours de magie

**Tour n° 1 : son carré, c'est lui plus 1.**

```
φ × φ = 2,618…   et   φ + 1 = 2,618…
```

**Tour n° 2 : son inverse, c'est lui moins 1.**

```
1 ÷ φ = 0,618…   et   φ − 1 = 0,618…
```

Les mêmes décimales apparaissent dans φ, dans son carré et dans son inverse : aucun autre nombre positif ne fait ça !

Et c'est grâce à ce tour n° 2 qu'on comprend la section précédente : **diviser par φ**, c'est **multiplier par 0,618**. Voilà pourquoi `F(1000)` vaut **618**.

### 🐇 Le lien avec Fibonacci

Divise chaque nombre de la suite de Fibonacci par le précédent :

| Division | Résultat |
|---|---|
| 5 ÷ 3 | 1,666… |
| 8 ÷ 5 | 1,6 |
| 13 ÷ 8 | 1,625 |
| 21 ÷ 13 | 1,615… |
| 34 ÷ 21 | 1,619… |
| 233 ÷ 144 | 1,61805… |

Le résultat se rapproche de plus en plus de **φ**. Les nombres de Fibonacci sont, en quelque sorte, les « meilleures fractions » pour approcher le nombre d'or. C'est ce qui explique que les désaccords entre F et M tombent sur des nombres de Fibonacci.

### 🌀 Le nombre « le plus irrationnel » du monde

Tout nombre irrationnel peut être **approché** par des fractions. π, par exemple, est très bien approché par 22/7 (3,1428… au lieu de 3,1415…).

Le nombre d'or, lui, est celui qui se laisse **le plus mal** approcher. Même ses meilleures approximations, les fractions de Fibonacci, restent toujours un peu à côté. Les mathématiciens disent que c'est le nombre **le plus irrationnel** qui existe.

Ça peut sembler être un défaut… mais la nature en a fait une qualité.

### 🌻 Dans la nature : les tournesols

Quand une plante fait pousser ses graines, chaque nouvelle graine apparaît en tournant d'un **angle fixe** par rapport à la précédente.

- Avec un angle « simple », comme un quart de tour (90°), les graines s'alignent en 4 rayons droits et laissent de grands vides entre eux.
- Avec l'**angle d'or**, environ **137,5°**, directement tiré de φ, les graines ne s'alignent **jamais**, parce que φ ne « tombe juste » sur aucune fraction. Chaque nouvelle graine trouve toujours une place libre.

Résultat : le cœur du tournesol est rempli **parfaitement**, sans trou ni chevauchement. Et en bonus, on y compte des spirales dont les nombres sont… des nombres de Fibonacci, souvent 34 et 55, ou 55 et 89.

> 💡 La nature ne connaît pas le nombre d'or. Elle **optimise** la place, et le nombre d'or est la solution mathématique de ce problème.

### 🎨 Dans l'art : attention aux mythes

Le nombre d'or a fasciné les artistes, et certains l'ont vraiment utilisé, comme l'architecte **Le Corbusier** avec son système de mesures, le Modulor.

Mais beaucoup d'affirmations sont **fausses ou non prouvées** :

- ❌ rien ne prouve que le **Parthénon** ait été construit selon le nombre d'or ;
- ❌ rien n'indique que **la Joconde** ait été peinte en suivant ses proportions ;
- ❌ la coquille du **nautile** ne suit pas vraiment le nombre d'or.

Sur n'importe quelle image, on finit toujours par trouver deux longueurs dont le rapport est proche de 1,6, surtout si on choisit ses mesures après coup. On le « voit » partout… parce qu'on le cherche.

### 🧭 Le nombre d'or dans ce module OCaml

Sans l'avoir cherché, tu le croises deux fois dans les exercices :

| Exercice | Où se cache le nombre d'or |
|---|---|
| **04 – Fibonacci** | Le rapport entre deux termes consécutifs tend vers **φ** |
| **05 – Hofstadter** | Les deux suites suivent **n ÷ φ** |

Deux définitions récursives complètement différentes, et le même nombre au bout du chemin.

---

## 8. Ce qu'elles nous apprennent en programmation

### 🐢 Une croissance raisonnable

Contrairement à la version naïve de Fibonacci, les suites de Hofstadter ne font pas exploser le nombre d'appels :

| Calcul | Résultat | Nombre d'appels |
|---|---|---|
| `F(5)` | 3 | 33 |
| `F(10)` | 6 | 179 |
| `F(20)` | 13 | 1 627 |
| `F(30)` | 19 | 8 187 |

Le nombre d'appels augmente, mais bien plus doucement : pas besoin de récursion terminale ici, et le sujet ne l'exige d'ailleurs pas.

### ✅ Bien tester

Le sujet précise que ses exemples sont généralement insuffisants. Une bonne suite de tests couvre :

- un **nombre négatif**, qui doit renvoyer `-1` pour les deux fonctions ;
- les **cas de base**, `F(0) = 1` et `M(0) = 0` ;
- plusieurs **valeurs du tableau** de la partie 3, en particulier celles où F et M diffèrent (comme `n = 4` ou `n = 7`) et celles où elles sont égales (comme `n = 3` ou `n = 10`).

### 🔍 Voir la conversation entre F et M

Dans l'interpréteur OCaml, la commande `#trace` affiche chaque appel :

```ocaml
#use "hofstadter_mf.ml";;
#trace hfs_f;;
#trace hfs_m;;
hfs_f 3;;
```

Tu verras les deux fonctions se passer la parole, comme dans le calcul à la main de la partie 2.

---

## 9. Pour aller plus loin

### 📖 Lectures

- **Douglas Hofstadter – *Gödel, Escher, Bach : les Brins d'une Guirlande Éternelle*** (traduit en français) : le livre d'origine. Long et exigeant, mais plein d'humour, de dialogues et de jeux d'esprit. On peut le lire par morceaux.
- **Wikipédia – « Suite de Hofstadter »** (français) : les suites Femme et Homme, et leurs cousines, comme la suite G et la suite Q.
- **Wikipédia – « Nombre d'or »** (français) : pour tout savoir sur φ, ses propriétés et ses mythes.

### 🖼️ À regarder

- Les gravures de **M. C. Escher**, notamment *Mains dessinant*, la meilleure image possible de la récursion mutuelle.
- Des vidéos de vulgarisation sur **l'angle d'or et les tournesols** : voir une fleur simulée avec différents angles rend l'idée immédiatement évidente.

### 🧪 Expérience

Prends une pomme de pin, et compte les spirales dans un sens puis dans l'autre. Tu tomberas très probablement sur **8 et 13**, deux nombres de Fibonacci consécutifs : le nombre d'or en personne, dans ta main.

---

## 🧭 En résumé

- Les suites **Femme** et **Homme** ont été inventées par **Douglas Hofstadter** dans *Gödel, Escher, Bach* (1979).
- Elles sont **inséparables** : chacune a besoin de l'autre pour être calculée. C'est la **récursion mutuelle**, écrite en OCaml avec `let rec ... and ...`.
- Elles avancent presque toujours ensemble, et ne diffèrent qu'aux positions dictées par la **suite de Fibonacci**.
- Elles suivent de très près **n ÷ φ**, où φ = 1,618… est le **nombre d'or**.
- Le nombre d'or vient d'un **partage harmonieux**, possède des propriétés uniques (φ² = φ + 1), est le nombre **le plus irrationnel**, et explique la disposition parfaite des graines de **tournesol**.

> *Deux suites qui se répondent sans fin, et au bout, le nombre d'or : la récursion a parfois des airs de poésie.*
