# 🧮 La fonction d'Ackermann

> *Une fonction de trois lignes qui a aidé à comprendre ce qu'un ordinateur peut faire… et ce qu'il ne pourra jamais faire.*

Ce document explique, sans prérequis, ce qu'est la fonction d'Ackermann, pourquoi elle est célèbre, et comment elle s'inscrit dans l'histoire qui a mené à l'invention de l'ordinateur : Hilbert, Turing, la machine de Turing et le problème de l'arrêt.

---

## 📑 Sommaire

1. [La fonction en trois lignes](#1-la-fonction-en-trois-lignes)
2. [Un calcul à la main, pas à pas](#2-un-calcul-à-la-main-pas-à-pas)
3. [Une croissance monstrueuse](#3-une-croissance-monstrueuse)
4. [Pourquoi elle est célèbre : un peu d'histoire](#4-pourquoi-elle-est-célèbre--un-peu-dhistoire)
5. [À quoi ça sert de savoir ça ?](#5-à-quoi-ça-sert-de-savoir-ça-)
6. [La machine de Turing](#6-la-machine-de-turing)
7. [Le problème de l'arrêt](#7-le-problème-de-larrêt)
8. [Les trois grandes limites du calcul](#8-les-trois-grandes-limites-du-calcul)
9. [Où la retrouve-t-on aujourd'hui ?](#9-où-la-retrouve-t-on-aujourdhui-)
10. [Ce qu'elle nous apprend en programmation](#10-ce-quelle-nous-apprend-en-programmation)
11. [Pour aller plus loin](#11-pour-aller-plus-loin)

---

## 1. La fonction en trois lignes

La fonction d'Ackermann prend deux nombres entiers positifs, `m` et `n`, et en renvoie un troisième. Elle est définie par trois règles :

```
A(m, n) = n + 1                    si m = 0
A(m, n) = A(m − 1, 1)              si m > 0 et n = 0
A(m, n) = A(m − 1, A(m, n − 1))    si m > 0 et n > 0
```

En français :

- **Règle 1** : si `m` vaut 0, la réponse est simplement `n + 1`. C'est le seul cas où l'on obtient directement un résultat.
- **Règle 2** : si `n` vaut 0, on recommence avec `m` diminué de 1 et `n` remplacé par 1.
- **Règle 3** : sinon, on calcule d'abord `A(m, n − 1)`, puis on utilise ce résultat comme deuxième argument d'un nouvel appel.

La fonction **s'appelle elle-même** : on dit qu'elle est **récursive**. Et dans la règle 3, elle s'appelle même **à l'intérieur de son propre argument** : c'est une **récursion imbriquée**. C'est ce détail qui la rend si particulière.

---

## 2. Un calcul à la main, pas à pas

Calculons `A(1, 1)` en appliquant les règles :

```
A(1, 1)
= A(0, A(1, 0))      ← règle 3 : il faut d'abord calculer A(1, 0)
       A(1, 0)
       = A(0, 1)     ← règle 2
       = 2           ← règle 1
= A(0, 2)            ← on remplace A(1, 0) par 2
= 3                  ← règle 1
```

Le même calcul sous forme d'arbre : chaque case a besoin du résultat de celles qui sont en dessous.

```mermaid
graph TD
    A["A(1, 1) = 3"] --> B["A(1, 0) = 2"]
    A --> C["A(0, 2) = 3"]
    B --> D["A(0, 1) = 2"]
```

Pour de petites valeurs, c'est rapide. Mais chaque appel peut en déclencher beaucoup d'autres, et l'arbre grossit à une vitesse vertigineuse.

---

## 3. Une croissance monstrueuse

| Appel | Résultat |
|---|---|
| `A(1, 2)` | 4 |
| `A(2, 3)` | 9 |
| `A(3, 3)` | 61 |
| `A(4, 1)` | 65 533 |
| `A(4, 2)` | un nombre de **19 729 chiffres** |
| `A(4, 3)` | un nombre bien trop grand pour être écrit, même avec tous les atomes de l'univers |

### Pourquoi ça explose ?

Chaque valeur de `m` correspond à une opération plus « puissante » que la précédente :

| `m` | Ce que fait la fonction (à peu près) | Formule exacte |
|---|---|---|
| 0 | ajoute 1 | `n + 1` |
| 1 | **additionne** | `n + 2` |
| 2 | **multiplie** | `2n + 3` |
| 3 | calcule une **puissance** | `2^(n+3) − 3` |
| 4 | calcule une **tour de puissances** (2^2^2^…) | `2^2^…^2 − 3` |

C'est comme si chaque étage répétait l'étage du dessous :

- la multiplication, c'est une addition répétée ;
- la puissance, c'est une multiplication répétée ;
- la tour de puissances, c'est une puissance répétée ;
- et ainsi de suite, sans fin.

C'est pour ça que `A(4, 1)` met du temps à calculer : il faut plusieurs milliards d'appels de fonction pour l'obtenir.

---

## 4. Pourquoi elle est célèbre : un peu d'histoire

### La grande question de Hilbert

Au début du XXᵉ siècle, le mathématicien allemand **David Hilbert** est convaincu que tout problème mathématique peut être résolu. Sa devise : *« Nous devons savoir, nous saurons. »*

Il pose alors une grande question : existe-t-il une **méthode mécanique**, c'est-à-dire une suite d'étapes que l'on suit à la lettre sans réfléchir, capable de répondre à n'importe quelle question mathématique ? Aujourd'hui, on appellerait ça un **algorithme**.

Pour y répondre, il fallait d'abord comprendre précisément ce qu'est un « calcul ».

### La découverte d'Ackermann (1928)

À l'époque, on pensait que tout calcul pouvait s'écrire avec un type de programme très simple : des **boucles dont on connaît le nombre de tours à l'avance**. En programmation moderne, c'est l'équivalent d'une boucle `for i = 1 to 10`.

**Wilhelm Ackermann**, un élève de Hilbert, a montré en 1928 que **c'est faux**. Sa fonction est parfaitement calculable : on obtient toujours une réponse au bout d'un nombre fini d'étapes. Mais aucun programme composé uniquement de boucles à nombre de tours fixé ne peut la calculer. Elle grandit trop vite pour ça.

> 💡 **À retenir** : Ackermann **peut** être calculée par un ordinateur, avec une boucle `while` ou de la récursion. Ce qu'elle prouve, c'est qu'il existe des calculs pour lesquels **on ne peut pas savoir à l'avance combien d'étapes seront nécessaires**.

La version à deux arguments présentée ici est une simplification plus tardive, due à **Rózsa Péter** et **Raphael Robinson**. On l'appelle aussi fonction d'Ackermann-Péter.

---

## 5. À quoi ça sert de savoir ça ?

Cette découverte révèle un **compromis fondamental** en informatique :

| | Boucles à nombre de tours fixé | Boucles `while` / récursion libre |
|---|---|---|
| ✅ Avantage | Le programme **se termine toujours**, c'est garanti | On peut **tout calculer** |
| ❌ Inconvénient | On ne peut **pas tout calculer** (Ackermann en est la preuve) | Le programme **peut tourner à l'infini** |

Ce choix est fait en connaissance de cause dans de vrais systèmes :

- **Le noyau Linux** permet de charger de petits programmes (appelés eBPF). Avant de les exécuter, il vérifie qu'ils se termineront forcément, pour qu'ils ne puissent jamais bloquer l'ordinateur. En échange, ces programmes sont limités.
- **Certains langages de preuve mathématique** (comme Coq ou Agda) imposent que toutes les fonctions se terminent, pour garantir que les preuves sont valides.

Sans des résultats comme celui d'Ackermann, on ne saurait pas précisément ce qu'on sacrifie en faisant ces choix.

---

## 6. La machine de Turing

### Le problème : définir ce qu'est un calcul

Pour répondre à la question de Hilbert, il fallait prouver qu'**aucune** méthode mécanique ne peut tout résoudre. Mais comment prouver que quelque chose n'existe pas, sans savoir précisément ce que c'est ? En 1936, les ordinateurs n'existent pas encore, et la notion de « calcul » reste floue.

### La solution d'Alan Turing (1936)

Le mathématicien britannique **Alan Turing** imagine alors une machine **théorique**, la plus simple possible, capable de faire tout ce qu'une personne peut faire en suivant des règles à la lettre. Elle n'a que trois éléments :

1. 📜 un **ruban** infini, découpé en cases, sur lequel on peut écrire des symboles ;
2. 👁️ une **tête de lecture** qui lit une case, peut y écrire, et se déplace d'une case à gauche ou à droite ;
3. 📋 une **table de règles**, du type : *« si je suis dans l'état A et que je lis un 1, alors j'écris un 0, je vais à droite et je passe dans l'état B »*.

```
          tête
           ↓
... | 0 | 1 | 1 | 0 | 1 | ...    ← ruban infini
```

Ce n'est pas un appareil réel : c'est une **définition mathématique** de ce que veut dire « calculer ».

### Pourquoi c'est si important

Cette machine minuscule s'est révélée capable de calculer **exactement tout ce que n'importe quel ordinateur peut calculer**. Ton ordinateur, ton téléphone ou un supercalculateur ont la même puissance *théorique* qu'une machine de Turing : ils sont seulement infiniment plus rapides et plus pratiques.

C'est pour ça qu'Alan Turing est considéré comme l'un des pères de l'informatique : il a défini ce qu'est un ordinateur **avant même qu'on en construise un**.

---

## 7. Le problème de l'arrêt

Grâce à sa machine, Turing a pu poser la question de Hilbert de façon rigoureuse, et y répondre.

### La question

Peut-on écrire un programme « détecteur » qui, pour **n'importe quel** autre programme, répond à coup sûr : *« ce programme va s'arrêter »* ou *« ce programme va tourner à l'infini »* ?

Ce serait extrêmement utile : on pourrait repérer toutes les boucles infinies avant même de lancer un programme.

### Pourquoi « lancer et attendre » ne suffit pas

- Si le programme s'arrête, on a la réponse : oui.
- Mais s'il tourne encore après une heure ? Peut-être qu'il boucle pour toujours… ou peut-être qu'il s'arrêtera dans mille ans.

Tant qu'il tourne, on ne peut **jamais** conclure « il ne s'arrêtera pas ». Attendre plus longtemps n'apporte jamais de réponse définitive.

### Un exemple concret : la suite de Syracuse

Prenons cette règle : on part d'un nombre ; s'il est pair, on le divise par 2 ; s'il est impair, on le multiplie par 3 et on ajoute 1. On recommence jusqu'à tomber sur 1.

```
6 → 3 → 10 → 5 → 16 → 8 → 4 → 2 → 1
```

Tous les nombres jamais testés finissent par arriver à 1. Mais **personne n'a jamais réussi à prouver** que c'est vrai pour tous. Un programme qui chercherait un contre-exemple s'arrêtera-t-il un jour ? Personne ne le sait. Un détecteur infaillible résoudrait d'un coup cette énigme vieille de près d'un siècle.

### La réponse de Turing : c'est impossible

Turing a prouvé qu'**un tel détecteur ne peut pas exister**. Sa preuve repose sur un paradoxe, dans l'esprit de la phrase *« cette phrase est fausse »* :

1. Supposons que le détecteur existe.
2. On écrit un programme « farceur » qui demande au détecteur : *« est-ce que **moi**, je vais m'arrêter ? »*, puis fait **exactement l'inverse** de la réponse :
   - si le détecteur répond « il s'arrête », le farceur part dans une boucle infinie ;
   - si le détecteur répond « il boucle », le farceur s'arrête aussitôt.
3. Quoi qu'il réponde, le détecteur se trompe sur ce programme. Il n'est donc pas infaillible. **Contradiction.**

> ⚠️ Ce n'est pas un problème de puissance de calcul : c'est une **impossibilité logique**, comme dessiner un carré rond. Aucun progrès technique ne pourra jamais la contourner.

### Conséquence concrète

Aucun outil ne peut détecter **tous** les bugs de boucle infinie. Les compilateurs, les analyseurs de code et les antivirus travaillent toujours par **approximation** : ils repèrent beaucoup de problèmes, mais jamais tous.

---

## 8. Les trois grandes limites du calcul

Ces découvertes ont tracé les frontières de l'informatique. Il faut bien distinguer trois types de limites :

| Limite | Ce qu'elle dit | Exemple | Peut-on la repousser ? |
|---|---|---|---|
| 🔁 **Limite d'Ackermann** | Les programmes à boucles fixées ne peuvent pas tout calculer | La fonction d'Ackermann | Oui : il suffit d'utiliser `while` ou la récursion |
| 🧱 **Limite de Turing** | Certains problèmes ne peuvent être résolus par **aucun** ordinateur, même avec un temps et une mémoire infinis | Le problème de l'arrêt | **Non, jamais** : c'est une impossibilité logique |
| ⏳ **Limite pratique** | Certains calculs sont possibles en théorie, mais prendraient plus de temps que l'âge de l'univers | `A(4, 3)` | Parfois, avec de meilleurs algorithmes |

La première limite ne concerne qu'un type restreint de programmes. La deuxième est un **plafond absolu**. La troisième est celle que les informaticiens combattent tous les jours : c'est le domaine de la **complexité algorithmique**.

---

## 9. Où la retrouve-t-on aujourd'hui ?

### 🏎️ Comme test de performance

La fonction d'Ackermann fait énormément d'appels de fonction imbriqués, avec très peu de calcul à chaque appel. Elle sert donc à mesurer **comment un langage ou un compilateur gère les appels de fonction** : rapidité d'un appel, profondeur maximale de la pile, optimisations.

Elle ne mesure pas la puissance générale d'un ordinateur, mais permet de comparer des langages entre eux sur une même machine. Par exemple, OCaml compilé avec `ocamlopt` la calcule bien plus vite que Python, qui atteint aussi beaucoup plus tôt sa limite de profondeur d'appels.

### 🔗 Son inverse, dans les algorithmes

Plus surprenant : son **inverse**, qui grandit au contraire extrêmement **lentement**, apparaît dans l'analyse de vrais algorithmes. Le plus connu est **Union-Find**, une structure utilisée par exemple pour savoir si deux points d'un réseau sont reliés. Son temps d'exécution dépend de cet inverse d'Ackermann, qui vaut au plus 4 pour toutes les tailles de données imaginables : en pratique, c'est presque instantané.

---

## 10. Ce qu'elle nous apprend en programmation

### Le dépassement de pile

Chaque appel de fonction en attente d'un résultat occupe un peu de mémoire dans une zone appelée **la pile**. Avec Ackermann, des milliers d'appels peuvent être en attente en même temps. Pour des valeurs trop grandes, la pile déborde : c'est le fameux **stack overflow**. Avec Ackermann, c'est un comportement **normal et attendu**.

### Une récursion qui ne peut pas être « terminale »

Une fonction est en **récursion terminale** quand l'appel récursif est la toute dernière chose qu'elle fait. Cela permet au compilateur de la transformer en simple boucle, sans remplir la pile.

Ackermann ne peut pas s'écrire simplement ainsi, à cause de l'appel imbriqué `A(m − 1, A(m, n − 1))` : il faut d'abord attendre le résultat de l'appel intérieur avant de pouvoir lancer l'appel extérieur.

### 🔍 Voir la fonction travailler

Dans l'interpréteur OCaml, la commande `#trace` affiche chaque appel et chaque résultat :

```ocaml
#use "ackermann.ml";;
#trace ackermann;;
ackermann 1 2;;
```

Essaie ensuite avec `ackermann 2 2` : le nombre de lignes qui défilent montre, mieux que n'importe quelle explication, pourquoi la fonction devient si vite impossible à calculer.

---

## 11. Pour aller plus loin

### 🎬 Vidéos

- **Computerphile – *The Most Difficult Program to Compute?*** (anglais, ~15 min, sous-titres traduisibles) : la meilleure introduction à la fonction d'Ackermann et à son contexte historique.
- Les autres épisodes de **Computerphile** sur la machine de Turing et le problème de l'arrêt.

### 📖 Lectures

- **Wikipédia – « Fonction d'Ackermann »** (français) : une bonne vue d'ensemble.
- **_Logicomix_** (bande dessinée, traduite en français) : la quête des fondements des mathématiques, avec Hilbert, Gödel et Turing. Idéal sans aucun prérequis.

### 🎥 Films et documentaires

| Titre | Ce qu'il raconte |
|---|---|
| ***Breaking the Code*** (1996, BBC) | La vie de Turing et ses idées mathématiques, avec Derek Jacobi |
| ***The Imitation Game*** (2014) | Turing et le décryptage d'Enigma pendant la guerre (prend des libertés avec l'histoire) |
| ***Dangerous Knowledge*** (2007, BBC) | Cantor, Boltzmann, Gödel et Turing face aux limites de la connaissance |

---

## 🧭 En résumé

- La fonction d'Ackermann est **simple à écrire** mais **monstrueuse à calculer**.
- Elle a prouvé en 1928 que certains calculs exigent des boucles **dont on ne connaît pas la durée à l'avance**.
- Elle fait partie de la grande aventure qui a conduit **Alan Turing** à définir ce qu'est un calcul avec sa **machine de Turing**, et à prouver qu'il existe des problèmes **qu'aucun ordinateur ne pourra jamais résoudre**.
- Aujourd'hui, elle sert de **test de performance** pour les langages, et son inverse apparaît dans l'analyse de **vrais algorithmes**.

> *« Nous devons savoir, nous saurons. »* — David Hilbert
>
> Turing a montré qu'il y a des choses que nous ne saurons jamais. Et c'est en le prouvant qu'il a inventé l'informatique.
