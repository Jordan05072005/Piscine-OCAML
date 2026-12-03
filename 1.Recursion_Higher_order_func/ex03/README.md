# 🔄 La fonction Tak

> *Une fonction qui se renvoie la balle des dizaines de milliers de fois… pour finalement donner une réponse toute simple.*

Ce document explique, sans prérequis, ce qu'est la fonction Tak, d'où elle vient, pourquoi elle existe en plusieurs versions et ce qu'elle a appris aux informaticiens.

---

## 📑 Sommaire

1. [La fonction en deux lignes](#1-la-fonction-en-deux-lignes)
2. [Un calcul à la main, pas à pas](#2-un-calcul-à-la-main-pas-à-pas)
3. [Ce qui la rend lente (et ce qui ne la rend pas lente)](#3-ce-qui-la-rend-lente-et-ce-qui-ne-la-rend-pas-lente)
4. [Son histoire : un chronomètre pour ordinateurs](#4-son-histoire--un-chronomètre-pour-ordinateurs)
5. [Pourquoi existe-t-il plusieurs versions ?](#5-pourquoi-existe-t-il-plusieurs-versions-)
6. [La surprise de McCarthy](#6-la-surprise-de-mccarthy)
7. [L'évaluation paresseuse, expliquée simplement](#7-lévaluation-paresseuse-expliquée-simplement)
8. [Tak et Ackermann : deux sœurs très différentes](#8-tak-et-ackermann--deux-sœurs-très-différentes)
9. [Ce qu'elle nous apprend en programmation](#9-ce-quelle-nous-apprend-en-programmation)
10. [Pour aller plus loin](#10-pour-aller-plus-loin)

---

## 1. La fonction en deux lignes

La fonction Tak prend trois nombres entiers, `x`, `y` et `z`, et en renvoie un. Elle est définie par deux règles :

```
tak(x, y, z) = tak( tak(x − 1, y, z),
                    tak(y − 1, z, x),
                    tak(z − 1, x, y) )     si y < x

tak(x, y, z) = z                           sinon
```

En français :

- **Si `y` est plus petit que `x`**, on calcule trois nouveaux appels de `tak`, chacun avec un argument diminué de 1 et les arguments « tournés » d'un cran. Puis on rappelle `tak` avec ces trois résultats.
- **Sinon**, la réponse est simplement `z`.

La fonction **s'appelle elle-même**, elle est donc **récursive**. Et dans la première règle, elle s'appelle **quatre fois** : trois appels pour préparer les arguments, puis un dernier avec leurs résultats. On parle de **récursion triple imbriquée**.

> 💡 Remarque : les arguments « tournent ». Dans le deuxième appel, `y` passe en premier, puis `z`, puis `x`. Dans le troisième, `z` passe en premier, puis `x`, puis `y`. C'est ce brassage permanent qui rend la fonction si difficile à prévoir.

---

## 2. Un calcul à la main, pas à pas

Calculons `tak(2, 1, 0)` :

```
tak(2, 1, 0)                      ← 1 < 2 : on applique la première règle
= tak( tak(1, 1, 0),              ← 1 < 1 ? non → renvoie z = 0
       tak(0, 0, 2),              ← 0 < 0 ? non → renvoie z = 2
       tak(-1, 2, 1) )            ← 2 < -1 ? non → renvoie z = 1
= tak(0, 2, 1)                    ← 2 < 0 ? non → renvoie z = 1
= 1
```

Le même calcul sous forme d'arbre : la case du haut a besoin des trois résultats du milieu, puis lance un dernier appel.

```mermaid
graph TD
    A["tak(2, 1, 0) = 1"] --> B["tak(1, 1, 0) = 0"]
    A --> C["tak(0, 0, 2) = 2"]
    A --> D["tak(-1, 2, 1) = 1"]
    A --> E["tak(0, 2, 1) = 1"]
```

Cinq appels pour obtenir `1`. Ça paraît raisonnable… mais attends de voir la suite.

---

## 3. Ce qui la rend lente (et ce qui ne la rend pas lente)

### Le nombre d'appels explose

Voici le nombre d'appels de fonction nécessaires pour quelques valeurs :

| Appel | Résultat | Nombre d'appels |
|---|---|---|
| `tak(2, 1, 0)` | 1 | 5 |
| `tak(6, 4, 2)` | 3 | 53 |
| `tak(12, 8, 4)` | 5 | 1 733 |
| `tak(18, 12, 6)` | 7 | **63 609** |
| `tak(24, 16, 8)` | 9 | **2 493 349** |

Remarque que les **résultats restent minuscules** (de 1 à 9), alors que le **nombre d'appels**, lui, s'envole.

`tak(18, 12, 6)` est d'ailleurs l'appel historique utilisé dans les tests de performance.

### Le piège : les grands nombres ne la rendent pas lente

Le sujet de l'exercice contient cet exemple :

```ocaml
# tak 23498 98734 98776;;
- : int = 98776
```

Il répond **instantanément** malgré ses grands nombres. Pourquoi ? Parce que `y < x` est faux dès le départ (98734 n'est pas plus petit que 23498). La fonction renvoie donc directement `z`, en **un seul appel**.

> ⚠️ **À retenir** : ce n'est pas la **taille** des nombres qui rend Tak lente, c'est leur **ordre**. Le cas coûteux, c'est quand `x > y > z`, avec des écarts suffisants pour que les arguments se brassent longtemps.

---

## 4. Son histoire : un chronomètre pour ordinateurs

### Qui est Ikuo Takeuchi ?

**Ikuo Takeuchi** est un informaticien japonais. En **1978**, il travaille au laboratoire de recherche de **NTT** (Nippon Telephone and Telegraph), l'équivalent japonais des célèbres Bell Labs américains.

### Le besoin : comparer des langages

À l'époque, le langage **LISP** est très utilisé, notamment en intelligence artificielle. Il en existe de nombreuses versions, et les chercheurs veulent savoir laquelle est la plus rapide.

Pour les comparer, il faut un programme de test, un **benchmark**. Et un bon benchmark doit mesurer une seule chose à la fois. Takeuchi invente alors une fonction qui a une qualité rare :

- elle fait **énormément d'appels de fonction** ;
- mais elle **ne manipule que de petits nombres** ;
- et elle **n'utilise que peu de pile** (les appels en attente ne s'empilent pas très profondément).

Résultat : la seule chose qu'elle mesure, c'est **la vitesse à laquelle un langage effectue un appel de fonction**. Rien ne vient fausser la mesure, ni des calculs lourds, ni des nombres géants.

> 💡 Elle sert encore aujourd'hui de test de performance pour comparer la façon dont les langages gèrent la récursion.

---

## 5. Pourquoi existe-t-il plusieurs versions ?

Le sujet de l'exercice prévient : *« il existe différentes définitions de la fonction Tak »*. Voici pourquoi.

### La version d'origine : « tarai »

Takeuchi n'avait pas appelé sa fonction Tak, mais **tarai**, abréviation du japonais *tarai mawashi* (たらい回し), qui signifie **« se renvoyer la balle »** ou « faire passer de main en main ». Le nom est bien trouvé : la fonction passe son temps à se renvoyer ses propres arguments.

Et surtout, dans sa version, le cas d'arrêt renvoyait **`y`**, pas `z` :

```
tarai(x, y, z) = ...mêmes trois appels...   si y < x
tarai(x, y, z) = y                           sinon   ← y, pas z !
```

### Le renommage par McCarthy

L'informaticien américain **John McCarthy**, inventeur du langage LISP et l'un des pères de l'intelligence artificielle, s'intéresse à la fonction et la rebaptise **tak**, en hommage à Takeuchi.

### Le glissement de `y` vers `z`

Au fil des publications et des recopies, le `y` final s'est transformé en `z` dans certaines références. Cette version modifiée est devenue la plus répandue dans les tests de performance, et c'est **celle que demande ton sujet**.

| Version | Nom | Cas d'arrêt |
|---|---|---|
| Originale (Takeuchi) | `tarai` | renvoie `y` |
| Répandue (celle de l'exercice) | `tak` | renvoie `z` |

> ⚠️ La différence semble minuscule, mais elle change complètement les résultats et le comportement de la fonction. Pour l'exercice, seule la version qui renvoie `z` est acceptée.

---

## 6. La surprise de McCarthy

En revenant d'une conférence à Kyoto en 1978, McCarthy étudie la version d'origine (`tarai`). En calculant de nombreuses valeurs, il remarque quelque chose d'étonnant : le résultat est **toujours l'un des trois arguments**.

Il découvre alors que toute cette récursion revient à une règle très simple :

```
tarai(x, y, z) = y    si x ≤ y
               = z    sinon, si y ≤ z
               = x    sinon
```

Autrement dit : des milliers d'appels récursifs… pour finalement **choisir l'un des trois nombres de départ** ! C'est une leçon importante : une définition qui a l'air compliquée peut cacher un comportement très simple, et l'inverse est vrai aussi (voir Ackermann).

McCarthy a aussi démontré que la fonction **finit toujours par s'arrêter**, ce qui n'était pas évident vu la façon dont ses arguments se mélangent.

### Knuth s'en mêle

En 1991, **Donald Knuth**, auteur de *The Art of Computer Programming* (la « bible » de l'algorithmique), consacre une partie d'un article à la fonction de Takeuchi. Il y propose même une version généralisée à plus de trois arguments, et des chercheurs ont montré plus tard que la version à **quatre** arguments, elle, **peut ne jamais s'arrêter** si on la calcule de façon classique.

Une fonction de deux lignes qui intéresse les plus grands noms de l'informatique pendant des décennies : c'est tout le charme de la récursion.

---

## 7. L'évaluation paresseuse, expliquée simplement

La version d'origine (`tarai`) a une particularité célèbre : elle devient **beaucoup plus rapide** dans les langages qui utilisent l'**évaluation paresseuse**.

### Le principe

Dans la plupart des langages (OCaml, C, Python…), quand on appelle une fonction, **tous ses arguments sont calculés avant** d'entrer dans la fonction. C'est l'**évaluation stricte**.

Dans un langage **paresseux** (comme Haskell), un argument n'est calculé **que si la fonction en a vraiment besoin**.

### Une image

Imagine que tu demandes à quelqu'un de préparer trois plats avant de savoir lequel tu vas manger :

- **Évaluation stricte** : il cuisine les trois plats, puis tu en choisis un. Deux plats ont été préparés pour rien.
- **Évaluation paresseuse** : il attend de savoir lequel tu veux, puis cuisine seulement celui-là.

### Le lien avec Tak

Dans `tarai`, quand `y < x` est faux, la fonction renvoie `y` et **n'utilise jamais `z`**. Avec l'évaluation stricte, le troisième appel (celui qui calcule `z`) est fait pour rien, des milliers de fois. Avec l'évaluation paresseuse, il n'est tout simplement jamais calculé. C'est Knuth qui avait suggéré cette idée à McCarthy.

> 💡 OCaml utilise l'évaluation stricte : ta fonction calculera toujours ses trois arguments. C'est normal, et c'est justement ce qu'on veut mesurer dans un benchmark.

---

## 8. Tak et Ackermann : deux sœurs très différentes

Les deux fonctions sont des classiques de la récursion, mais elles racontent des histoires opposées :

| | Ackermann | Tak |
|---|---|---|
| 📅 Date | 1928 | 1978 |
| 🎯 Pourquoi elle est née | Répondre à une question **théorique** sur ce qui est calculable | **Mesurer** la vitesse de langages |
| 🔢 Résultats | **Gigantesques** (19 729 chiffres pour `A(4, 2)`) | **Toujours petits** |
| 📚 Pile utilisée | Très profonde, risque de dépassement | Faible |
| ⏱️ Ce qu'elle mesure | La gestion d'une récursion très profonde | La vitesse brute des appels de fonction |
| 💡 Leçon | Certaines fonctions exigent des boucles dont on ne connaît pas la durée | Une récursion compliquée peut cacher un résultat très simple |

---

## 9. Ce qu'elle nous apprend en programmation

### Une récursion qui n'est pas terminale

Une fonction est en **récursion terminale** quand l'appel récursif est la toute dernière chose qu'elle fait. Ici, ce n'est pas le cas : avant le dernier appel, il faut attendre les résultats des trois appels intérieurs. Ce n'est pas grave : le sujet n'exige pas la récursion terminale pour cet exercice.

### Bien choisir ses tests

Comme la lenteur dépend de l'**ordre** des arguments et non de leur taille, une bonne suite de tests doit couvrir :

- des cas où `y ≥ x`, qui répondent immédiatement (comme `tak 1 2 3` ou `tak 23498 98734 98776`) ;
- des cas où `x > y > z`, qui demandent beaucoup d'appels (comme `tak 18 12 6`, qui doit renvoyer `7`) ;
- des cas avec des nombres négatifs ou égaux (comme `tak 1 1 1` ou `tak 0 42 0`).

### 🔍 Voir la fonction travailler

Dans l'interpréteur OCaml, la commande `#trace` affiche chaque appel et chaque résultat :

```ocaml
#use "tak.ml";;
#trace tak;;
tak 2 1 0;;
```

Tu retrouveras exactement les cinq appels de l'exemple de la partie 2. Essaie ensuite `tak 6 4 2` : ses 53 appels défilent déjà sur plusieurs écrans.

---

## 10. Pour aller plus loin

### 📖 Lectures

- **Wikipédia – « Tak (function) »** (anglais) : la définition, la différence entre `tak` et `tarai`, et des exemples dans plusieurs langages.
- **John McCarthy – *An Interesting LISP Function*** (1979, ACM Lisp Bulletin) : la courte note où McCarthy présente la fonction et sa découverte.
- **Donald Knuth – *Textbook Examples of Recursion*** (1991, disponible gratuitement sur arXiv) : l'étude de la fonction de Takeuchi et de la « fonction 91 » de McCarthy. Plus technique, à garder pour plus tard.
- **Richard Gabriel – *Performance and Evaluation of Lisp Systems*** (1985) : le livre de référence sur les benchmarks LISP, où Tak figure parmi les tests classiques.

### 🎁 Bonus : la fonction 91 de McCarthy

Si Tak t'a plu, cherche la **fonction 91** de McCarthy. Elle est définie par une récursion qui a l'air compliquée, mais renvoie **91** pour tous les nombres inférieurs ou égaux à 101. C'est la même idée : une définition déroutante pour un résultat d'une simplicité surprenante.

---

## 🧭 En résumé

- La fonction Tak a été inventée en **1978** par **Ikuo Takeuchi** pour **comparer la vitesse** de différents langages LISP.
- Elle fait **énormément d'appels** tout en ne manipulant que de **petits nombres**, ce qui en fait un test idéal de la vitesse des appels de fonction.
- Sa version d'origine s'appelait **tarai** (« se renvoyer la balle ») et renvoyait `y` ; **McCarthy** l'a renommée **tak**, et le `y` est devenu `z` au fil du temps.
- McCarthy a découvert que, derrière toute cette récursion, la version d'origine **choisit simplement l'un de ses trois arguments**.
- Sa lenteur ne dépend pas de la taille des nombres, mais de leur **ordre**.

> *Tarai mawashi* : se renvoyer la balle. La fonction le fait des dizaines de milliers de fois, et c'est précisément ce qui la rend utile.
