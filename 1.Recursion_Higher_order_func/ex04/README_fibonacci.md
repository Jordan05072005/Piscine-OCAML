# 🐇 La suite de Fibonacci

> *Une histoire de lapins du XIIIᵉ siècle que l'on retrouve dans les tournesols, les mathématiques et les algorithmes d'aujourd'hui.*

Ce document explique, sans prérequis, ce qu'est la suite de Fibonacci, d'où elle vient, pourquoi on la retrouve dans la nature, ce qu'elle a apporté aux mathématiques et à l'informatique, et pourquoi la façon de la calculer compte énormément.

---

## 📑 Sommaire

1. [La suite en une règle](#1-la-suite-en-une-règle)
2. [L'histoire : un problème de lapins](#2-lhistoire--un-problème-de-lapins)
3. [Une suite connue bien avant Fibonacci](#3-une-suite-connue-bien-avant-fibonacci)
4. [Le nombre d'or](#4-le-nombre-dor)
5. [Dans la nature : une explication, pas un hasard](#5-dans-la-nature--une-explication-pas-un-hasard)
6. [Dans l'art : entre réalité et mythe](#6-dans-lart--entre-réalité-et-mythe)
7. [Dans les mathématiques : elle apparaît partout](#7-dans-les-mathématiques--elle-apparaît-partout)
8. [En informatique : un outil concret](#8-en-informatique--un-outil-concret)
9. [Le piège de la récursion naïve](#9-le-piège-de-la-récursion-naïve)
10. [La solution : avancer pas à pas](#10-la-solution--avancer-pas-à-pas)
11. [Pour aller plus loin](#11-pour-aller-plus-loin)

---

## 1. La suite en une règle

La suite de Fibonacci commence par **0** et **1**. Ensuite, chaque nombre est **la somme des deux précédents** :

```
F(0) = 0
F(1) = 1
F(n) = F(n − 2) + F(n − 1)    pour n > 1
```

Ce qui donne :

```
0, 1, 1, 2, 3, 5, 8, 13, 21, 34, 55, 89, 144, 233, 377, 610, 987…
```

Par exemple : `2 + 3 = 5`, puis `3 + 5 = 8`, puis `5 + 8 = 13`, et ainsi de suite à l'infini.

| n | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| F(n) | 0 | 1 | 1 | 2 | 3 | 5 | 8 | 13 | 21 | 34 | 55 |

La suite grandit vite : `F(20)` vaut 6 765, `F(40)` vaut plus de 102 millions, et `F(50)` plus de 12 milliards.

---

## 2. L'histoire : un problème de lapins

### Qui était Fibonacci ?

**Leonardo de Pise** est un marchand et mathématicien italien né vers 1170. Fils d'un commerçant, il voyage autour de la Méditerranée et découvre auprès de mathématiciens arabes un système de calcul bien plus pratique que celui utilisé en Europe. Il sera surnommé bien plus tard **Fibonacci**, contraction de *filius Bonacci*, « le fils de Bonacci ».

### Le *Liber Abaci* (1202)

En 1202, il publie le *Liber Abaci*, « le livre du calcul ». Son apport le plus important n'est d'ailleurs pas la suite, mais l'introduction en Europe des **chiffres indo-arabes** : 0, 1, 2, 3, 4, 5, 6, 7, 8, 9. Ils vont progressivement remplacer les chiffres romains, avec lesquels il est très difficile de calculer. Essaie de multiplier `XLVII` par `XIII` pour t'en convaincre !

### Le problème des lapins

Parmi les exercices du livre, l'un est devenu célèbre :

> On place un couple de lapins dans un enclos. Chaque couple devient adulte au bout d'un mois, puis donne naissance à un nouveau couple chaque mois. Les lapins ne meurent jamais. Combien y a-t-il de couples au fil des mois ?

Comptons, mois après mois :

| Mois | Couples adultes | Couples bébés | Total |
|---|---|---|---|
| 1 | 0 | 1 | **1** |
| 2 | 1 | 0 | **1** |
| 3 | 1 | 1 | **2** |
| 4 | 2 | 1 | **3** |
| 5 | 3 | 2 | **5** |
| 6 | 5 | 3 | **8** |
| 7 | 8 | 5 | **13** |

### Pourquoi on additionne les deux précédents

Chaque mois, le nombre total de couples est égal à :

- tous les couples **du mois précédent** (ils sont toujours là) ;
- **plus** un bébé pour chaque couple adulte, c'est-à-dire pour chaque couple qui existait **il y a deux mois**.

Total d'aujourd'hui = total du mois dernier + total d'il y a deux mois. C'est exactement la règle `F(n) = F(n − 1) + F(n − 2)`.

> 💡 Bien sûr, de vrais lapins ne se reproduisent pas ainsi : c'est un modèle mathématique simplifié, pas une étude de biologie.

---

## 3. Une suite connue bien avant Fibonacci

Fibonacci n'a pas inventé cette suite. Des **mathématiciens indiens** l'avaient décrite des siècles plus tôt, en étudiant la **poésie sanskrite**.

Dans cette poésie, les syllabes sont **courtes** (durée 1) ou **longues** (durée 2). Combien de rythmes différents peut-on former pour une durée totale donnée ?

| Durée totale | Rythmes possibles | Nombre |
|---|---|---|
| 1 | court | 1 |
| 2 | court-court, long | 2 |
| 3 | court-court-court, court-long, long-court | 3 |
| 4 | … | 5 |
| 5 | … | 8 |

On retrouve la suite ! Un rythme de durée `n` commence soit par une syllabe courte (il reste alors un rythme de durée `n − 1`), soit par une longue (il reste un rythme de durée `n − 2`). On additionne donc les deux cas précédents.

Le nom « suite de Fibonacci » ne lui a été donné qu'au **XIXᵉ siècle**, par le mathématicien français **Édouard Lucas**.

---

## 4. Le nombre d'or

Divisons chaque terme de la suite par le précédent :

| Division | Résultat |
|---|---|
| 3 ÷ 2 | 1,5 |
| 5 ÷ 3 | 1,666… |
| 8 ÷ 5 | 1,6 |
| 13 ÷ 8 | 1,625 |
| 21 ÷ 13 | 1,615… |
| 34 ÷ 21 | 1,619… |
| 89 ÷ 55 | 1,6181… |
| 233 ÷ 144 | 1,61805… |

Le résultat oscille, puis se rapproche de plus en plus d'une valeur précise :

```
φ = 1,6180339887…
```

C'est le **nombre d'or**, noté φ (la lettre grecque *phi*). Il peut aussi s'écrire `(1 + √5) / 2`.

C'est un nombre **irrationnel** : ses décimales ne s'arrêtent jamais et ne se répètent jamais. On ne peut donc jamais l'écrire exactement avec une fraction, mais les quotients de la suite de Fibonacci en sont des approximations de plus en plus précises.

---

## 5. Dans la nature : une explication, pas un hasard

### Ce qu'on observe

Les nombres de Fibonacci apparaissent réellement dans beaucoup de plantes :

- 🌻 **Le tournesol** : les graines de son cœur forment des spirales dans les deux sens. On compte presque toujours deux nombres de Fibonacci consécutifs, comme 34 et 55, ou 55 et 89.
- 🌲 **Les pommes de pin** : leurs écailles forment des spirales en 8 et 13.
- 🍍 **L'ananas** : ses alvéoles s'organisent en spirales de 8, 13 et 21.
- 🌼 **Beaucoup de fleurs** ont un nombre de pétales qui appartient à la suite (3, 5, 8, 13…), même si ce n'est pas une règle absolue.

### Pourquoi ce n'est pas une coïncidence

Quand une plante fait pousser ses graines ou ses feuilles, chaque nouvelle pousse apparaît en tournant d'un **angle fixe** par rapport à la précédente. Chez ces plantes, cet angle vaut environ **137,5°**, appelé l'**angle d'or**, car il est directement lié au nombre d'or.

Pourquoi cet angle ? Parce que c'est celui qui permet de **remplir l'espace le plus efficacement possible** :

- avec un angle « simple » comme 90° ou 120°, les graines s'alignent en rayons droits et laissent de grands trous ;
- avec l'angle d'or, chaque graine se place toujours dans l'espace libre, sans trou ni chevauchement.

Les plantes qui poussent ainsi tirent le meilleur parti de leur surface : plus de graines, une meilleure exposition à la lumière pour les feuilles. Et mathématiquement, cet angle fait **automatiquement apparaître** des spirales en nombres de Fibonacci.

> 💡 **À retenir** : la nature ne « connaît » pas Fibonacci. Elle optimise, et les nombres de Fibonacci sont la conséquence mathématique de cette optimisation.

---

## 6. Dans l'art : entre réalité et mythe

Le nombre d'or a fasciné les artistes et les architectes, qui l'ont parfois surnommé la « divine proportion ».

### Ce qui est vrai

Certains artistes l'ont utilisé **volontairement**. L'architecte **Le Corbusier**, par exemple, a créé au XXᵉ siècle le **Modulor**, un système de mesures fondé sur les proportions du corps humain et le nombre d'or.

### Ce qui relève du mythe

Beaucoup d'affirmations très répandues **ne sont pas prouvées**, ou sont fausses :

- ❌ Il n'existe aucune preuve que le **Parthénon** ait été construit selon le nombre d'or.
- ❌ Rien n'indique que **Léonard de Vinci** l'ait utilisé pour peindre la Joconde.
- ❌ La coquille du **nautile**, souvent montrée comme exemple, ne suit pas vraiment les proportions du nombre d'or.

Pourquoi ces mythes ? Sur n'importe quelle image, on peut toujours trouver deux longueurs dont le rapport est proche de 1,6, surtout si on choisit ses points de mesure après coup. On a tendance à « trouver » le nombre d'or partout… parce qu'on le cherche.

---

## 7. Dans les mathématiques : elle apparaît partout

La suite surgit dans des problèmes qui n'ont rien à voir avec les lapins. Quand une même suite apparaît dans autant de contextes différents, c'est le signe qu'elle capture une structure profonde.

### 🪜 Monter un escalier

De combien de façons peut-on monter un escalier de `n` marches, en faisant des pas d'**une** ou de **deux** marches ?

| Marches | Façons de monter | Nombre |
|---|---|---|
| 1 | 1 | 1 |
| 2 | 1+1, 2 | 2 |
| 3 | 1+1+1, 1+2, 2+1 | 3 |
| 4 | … | 5 |
| 5 | … | 8 |

Encore la suite ! C'est exactement le même raisonnement que pour les rythmes poétiques : le premier pas fait une ou deux marches, et il reste un escalier plus petit.

### 🔺 Le triangle de Pascal

En additionnant les nombres situés sur certaines diagonales du triangle de Pascal (un tableau célèbre en mathématiques), on obtient… les nombres de Fibonacci.

### 🧩 Écrire n'importe quel nombre

Tout nombre entier positif peut s'écrire **d'une seule façon** comme une somme de nombres de Fibonacci **non consécutifs**. Par exemple :

```
100 = 89 + 8 + 3
 50 = 34 + 13 + 3
```

C'est ce qu'on appelle la **représentation de Zeckendorf**.

---

## 8. En informatique : un outil concret

### 📐 La naissance de l'analyse d'algorithmes

L'**algorithme d'Euclide** calcule le plus grand diviseur commun de deux nombres (par exemple, 6 pour 12 et 18). En **1844**, le mathématicien français **Gabriel Lamé** a montré que cet algorithme est le plus lent quand on lui donne **deux nombres de Fibonacci consécutifs**.

C'est l'une des toutes premières analyses du **« pire cas »** d'un algorithme : chercher les données qui lui demandent le plus de travail. Cette démarche est aujourd'hui au cœur de l'informatique, pour savoir si un programme restera rapide quelles que soient les données.

### 🌳 Des structures de données efficaces

- Les **arbres AVL** gardent des données triées pour pouvoir les retrouver très vite. La suite de Fibonacci sert à **prouver** que ces arbres ne deviennent jamais trop profonds, et donc qu'une recherche reste toujours rapide.
- Les **tas de Fibonacci** portent même son nom. Ils servent à accélérer certains algorithmes de **plus court chemin** dans les graphes, du type de ceux utilisés pour calculer un itinéraire.

### 🎓 L'exemple pédagogique parfait

La suite est l'exemple classique pour apprendre la **récursion**… et ses dangers. C'est exactement l'objet de ton exercice.

---

## 9. Le piège de la récursion naïve

La définition se traduit directement en une fonction récursive : pour calculer `F(n)`, on calcule `F(n − 2)` et `F(n − 1)`, puis on les additionne. C'est juste, mais **catastrophiquement lent**.

### Pourquoi ?

Regardons les appels nécessaires pour calculer `F(5)` :

```mermaid
graph TD
    A["F(5)"] --> B["F(3)"]
    A --> C["F(4)"]
    B --> D["F(1)"]
    B --> E["F(2)"]
    C --> F["F(2)"]
    C --> G["F(3)"]
    E --> H["F(0)"]
    E --> I["F(1)"]
    F --> J["F(0)"]
    F --> K["F(1)"]
    G --> L["F(1)"]
    G --> M["F(2)"]
    M --> N["F(0)"]
    M --> O["F(1)"]
```

`F(3)` est calculé **deux fois**, `F(2)` **trois fois**, `F(1)` **cinq fois**… La fonction refait sans cesse les mêmes calculs.

### Une explosion du nombre d'appels

| Calcul | Résultat | Appels avec la version naïve |
|---|---|---|
| `F(10)` | 55 | 177 |
| `F(20)` | 6 765 | 21 891 |
| `F(30)` | 832 040 | 2 692 537 |
| `F(40)` | 102 334 155 | **331 160 281** |
| `F(50)` | 12 586 269 025 | **40 730 022 147** |

Plus de **40 milliards d'appels** pour `F(50)`, alors qu'il suffit de 50 additions ! Et ironie du sort : le nombre d'appels grandit lui-même… comme la suite de Fibonacci.

---

## 10. La solution : avancer pas à pas

### L'idée

Pour calculer la suite à la main, personne ne recalcule tout depuis le début : on part de 0 et 1, et on **avance d'un cran** en gardant en tête les **deux derniers nombres**.

```
(0, 1) → (1, 1) → (1, 2) → (2, 3) → (3, 5) → (5, 8) → …
```

À chaque étape, le nouveau couple est formé du deuxième nombre de l'ancien couple, et de la somme des deux. Comme les couples de lapins, mois après mois.

### La récursion terminale

En programmation, on obtient le même effet avec une fonction récursive qui **transporte les deux derniers nombres** dans ses paramètres, appelés **accumulateurs**. À chaque appel, elle avance d'un cran, jusqu'à arriver au terme demandé.

Cette fonction a deux grandes qualités :

- elle est en **temps linéaire** : pour `F(n)`, elle fait seulement `n` étapes, au lieu de milliards d'appels ;
- elle est en **récursion terminale** : l'appel récursif est la toute dernière chose qu'elle fait. Le compilateur peut alors la transformer en simple boucle, sans remplir la pile.

C'est exactement ce que demande le sujet : *« pas de récursion terminale, pas de points »*.

### ⚠️ Attention au dépassement d'entier

Même avec la bonne méthode, les nombres grandissent si vite qu'ils finissent par dépasser la capacité d'un entier. En OCaml, le plus grand `int` vaut environ 4,6 × 10¹⁸ : `F(90)` tient encore, mais `F(91)` **dépasse**, et le résultat devient faux (souvent négatif). Ce n'est pas une erreur de ta fonction, mais une limite de la machine. Tu peux le montrer dans tes tests !

### 🔍 Comparer les deux versions

Dans l'interpréteur OCaml, la commande `#trace` affiche chaque appel :

```ocaml
#use "fibonacci.ml";;
#trace fibonacci;;
fibonacci 10;;
```

Avec une version naïve, les appels défilent par centaines. Avec la version récursive terminale, ils se suivent sagement, un par étape.

---

## 11. Pour aller plus loin

### 📖 Lectures

- **Wikipédia – « Suite de Fibonacci »** (français) : une vue d'ensemble complète, avec l'histoire et les propriétés mathématiques.
- **Wikipédia – « Nombre d'or »** (français) : pour approfondir φ, ses propriétés et ses mythes.
- **Wikipédia – « Phyllotaxie »** (français) : l'étude de la disposition des feuilles et des graines chez les plantes, et le rôle de l'angle d'or.

### 🎬 Vidéos

- Cherche des vidéos de vulgarisation sur **les spirales du tournesol** ou **l'angle d'or** : voir la croissance simulée d'une fleur avec différents angles est la meilleure façon de comprendre pourquoi 137,5° est si particulier.
- La chaîne **Numberphile** (en anglais, sous-titres traduisibles) a consacré plusieurs vidéos à la suite de Fibonacci et au nombre d'or.

### 🧪 Expérience

Prends une pomme de pin ou un tournesol, et compte les spirales dans un sens puis dans l'autre. Tu tomberas très probablement sur deux nombres de Fibonacci consécutifs.

---

## 🧭 En résumé

- La suite de Fibonacci commence par **0 et 1**, et chaque terme est **la somme des deux précédents**.
- Elle est connue en Europe grâce au **problème des lapins** du *Liber Abaci* (1202), mais des mathématiciens **indiens** l'avaient découverte bien avant, en étudiant la poésie.
- Le rapport entre deux termes consécutifs tend vers le **nombre d'or**, φ ≈ 1,618.
- Dans la nature, elle apparaît parce que les plantes **optimisent** la place de leurs graines grâce à l'**angle d'or**. Dans l'art, sa présence est souvent **exagérée**.
- En mathématiques et en informatique, elle sert à **compter**, à **analyser des algorithmes** et à **concevoir des structures de données** efficaces.
- Calculée naïvement, elle demande des **milliards d'appels** ; en avançant pas à pas avec des **accumulateurs**, il suffit de `n` étapes.

> *Les tournesols l'ont rendue célèbre. Les mathématiques et l'informatique l'ont rendue indispensable.*
