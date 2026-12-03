# 🧬 De l'ADN aux protéines : comment le vivant se fabrique

> *Un livre de recettes écrit avec 4 lettres, une photocopie, une machine qui lit trois lettres à la fois… et des milliards de petites machines qui font tourner ton corps.*

Ce document explique, sans prérequis, le chemin qui mène de l'**ADN** aux **protéines**, ce que font les protéines les plus connues, et comment le cerveau s'en sert. Il accompagne les exercices « ADN » du module OCaml *Pattern Matching and Data Types* (exercices 04 à 08), qui simulent exactement ce chemin.

Les mots en **gras** compliqués sont expliqués dans le [lexique](#-lexique) à la fin.

---

## 📑 Sommaire

1. [La vue d'ensemble](#1-la-vue-densemble)
2. [La cellule, l'usine de base](#2-la-cellule-lusine-de-base)
3. [L'ADN, le livre de recettes](#3-ladn-le-livre-de-recettes)
4. [Qu'est-ce qui rend chaque ADN unique ?](#4-quest-ce-qui-rend-chaque-adn-unique-)
5. [Étape 1 : la copie en ARN (transcription)](#5-étape-1--la-copie-en-arn-transcription)
6. [Étape 2 : le ribosome lit l'ARN (traduction)](#6-étape-2--le-ribosome-lit-larn-traduction)
7. [Les acides aminés, les briques](#7-les-acides-aminés-les-briques)
8. [Les protéines, les machines du vivant](#8-les-protéines-les-machines-du-vivant)
9. [Le cerveau et les protéines : l'exemple du muscle](#9-le-cerveau-et-les-protéines--lexemple-du-muscle)
10. [Et les protéines qu'on mange ?](#10-et-les-protéines-quon-mange-)
11. [Le lien avec le module OCaml](#11-le-lien-avec-le-module-ocaml)
12. [Pour aller plus loin](#12-pour-aller-plus-loin)
13. [Lexique](#-lexique)

---

## 1. La vue d'ensemble

Tout le document tient dans ce schéma :

```mermaid
flowchart LR
    A["🧬 ADN<br/>le livre de recettes<br/>(dans le noyau)"] -->|"copie<br/>(transcription)"| B["📄 ARN messager<br/>la photocopie"]
    B -->|"lecture 3 lettres<br/>à la fois<br/>(traduction)"| C["⚙️ Ribosome<br/>la machine de montage"]
    C --> D["🔗 Acides aminés<br/>les briques"]
    D -->|"repliement"| E["🛠️ Protéine<br/>la machine finie"]
    E --> F["💪 Une action<br/>muscle, digestion,<br/>défense…"]
```

| Étape | Image | Nom scientifique |
|---|---|---|
| L'ADN contient les recettes | un livre | le **génome** |
| On copie une recette | une photocopie | la **transcription** |
| On lit la copie et on assemble | une machine de montage | la **traduction** |
| On obtient l'objet fini | une machine | la **protéine** |

On appelle souvent ce chemin le **dogme central de la biologie** : *ADN → ARN → protéine*.

---

## 2. La cellule, l'usine de base

Ton corps est fait d'environ **30 000 milliards de cellules**. Chaque cellule est une petite usine vivante, trop petite pour être vue à l'œil nu.

```
┌──────────────────────────────────────────────────┐
│  CELLULE                                         │
│                                                  │
│   ┌──────────────┐         ⚙️ ribosomes          │
│   │   NOYAU      │        ⚙️      ⚙️              │
│   │              │                               │
│   │  🧬 ADN       │   🔋 mitochondries            │
│   │  (les plans) │      (centrales d'énergie)     │
│   └──────────────┘                               │
│                                                  │
│   membrane = la paroi qui entoure la cellule     │
└──────────────────────────────────────────────────┘
```

| Partie | Rôle | Dans l'image de l'usine |
|---|---|---|
| **Noyau** | contient l'ADN | le bureau des plans |
| **Ribosomes** | fabriquent les protéines | les machines de montage |
| **Mitochondries** | produisent l'énergie | la centrale électrique |
| **Membrane** | sépare la cellule de l'extérieur | les murs de l'usine |

---

## 3. L'ADN, le livre de recettes

### Un alphabet de 4 lettres

L'ADN est une très longue molécule qui contient toutes les instructions pour fabriquer et faire fonctionner ton corps. Le plus étonnant : il est écrit avec seulement **4 lettres**.

| Lettre | Nom de la base | Va toujours avec |
|---|---|---|
| **A** | Adénine | T |
| **T** | Thymine | A |
| **C** | Cytosine | G |
| **G** | Guanine | C |

Pour comparer : le français utilise 26 lettres, un ordinateur 2 chiffres (0 et 1), et la vie 4 lettres.

### Une lettre = une brique, le nucléotide

Chaque lettre est en réalité une petite brique appelée **nucléotide**, faite de trois morceaux collés :

```
   ( P ) ───── < D > ───── [ A ]
 phosphate     sucre       base
              (désoxyribose)
```

Le phosphate et le sucre sont les mêmes dans toutes les briques : ils forment le « squelette » du brin. Seule la **base** change, et c'est elle qui porte l'information.

### Un brin, puis deux : la double hélice

Les briques s'accrochent en file, comme des perles sur un collier : c'est un **brin**. L'ADN est formé de **deux brins** collés face à face, comme les deux côtés d'une **fermeture éclair**, puis enroulés en spirale : la célèbre **double hélice**.

```
 Brin 1 :   A ─ T ─ C ─ G ─ G ─ A
            ┊   ┊   ┊   ┊   ┊   ┊      ← liaisons faibles
 Brin 2 :   T ─ A ─ G ─ C ─ C ─ T
```

Les lettres s'associent comme des **aimants** qui n'acceptent qu'un seul partenaire : **A avec T**, **C avec G**. Conséquence : si on connaît un brin, on connaît l'autre. C'est ce qu'on appelle des brins **complémentaires**.

### Où est rangé l'ADN ?

- **Dans le noyau de chaque cellule** : chacune possède sa propre copie complète de ton ADN (exception : les globules rouges, qui n'ont pas de noyau).
- **Découpé en 46 morceaux** appelés **chromosomes**. Chaque chromosome est une double hélice d'ADN.
- **Rangé par paires** : 23 chromosomes viennent de ta mère, 23 de ton père.

```mermaid
flowchart TD
    A["Corps humain<br/>~30 000 milliards de cellules"] --> B["1 cellule"]
    B --> C["1 noyau"]
    C --> D["46 chromosomes<br/>(23 paires)"]
    D --> E["1 chromosome =<br/>1 double hélice d'ADN"]
    E --> F["Des millions<br/>de paires de lettres"]
```

### Quelques chiffres vertigineux

| Mesure | Valeur approximative |
|---|---|
| Lettres dans un jeu de 23 chromosomes | **3 milliards** de paires |
| Lettres dans une cellule (2 jeux) | **6 milliards** de paires |
| Brins d'ADN dans une cellule | 46 chromosomes × 2 brins = **92** |
| Longueur de l'ADN d'une cellule déroulé | environ **2 mètres** |
| Le plus grand chromosome (n° 1) | environ 250 millions de paires |
| Le plus petit (n° 21) | environ 45 millions de paires |

Ces 2 mètres tiennent dans un noyau invisible à l'œil nu, parce que l'ADN est extrêmement fin et enroulé très serré.

### Les gènes : les recettes

Un **gène** est un morceau d'ADN qui contient **une recette**, en général celle d'une protéine. L'humain possède environ **20 000 gènes**. Ils ne représentent qu'une petite partie de l'ADN : le reste sert notamment à régler quand et combien chaque gène est utilisé.

---

## 4. Qu'est-ce qui rend chaque ADN unique ?

Tout le monde utilise **les mêmes 4 lettres**. Ce qui rend un ADN unique, c'est **l'ordre** des lettres.

```
CHIEN  /  NICHE        →  mêmes lettres, deux mots différents
ATCGGA /  GGATCA       →  mêmes briques, deux recettes différentes
```

### Le nombre de combinaisons

Chaque position a 4 choix possibles :

| Longueur du brin | Nombre de suites possibles |
|---|---|
| 1 lettre | 4 |
| 10 lettres | 4¹⁰ ≈ 1 million |
| 100 lettres | 4¹⁰⁰, un nombre à 61 chiffres |
| 3 milliards de lettres | un nombre à environ **1,8 milliard de chiffres** |

Pour comparer, le nombre d'atomes dans l'univers s'écrit avec environ 80 chiffres. Le deuxième brin ne double pas le compte : il est entièrement déterminé par le premier.

### Les humains se ressemblent énormément

Entre deux personnes, l'ADN est identique à environ **99,9 %** : tout le monde a besoin des mêmes recettes de base (un cœur, des poumons…). Mais 0,1 % de 3 milliards, cela fait encore **environ 3 millions de différences**. C'est là que se cachent la couleur des yeux, le groupe sanguin, la taille… Seuls les **vrais jumeaux** ont un ADN quasiment identique.

> 🔎 La police scientifique ne lit pas tout l'ADN : elle regarde seulement quelques endroits qui varient beaucoup d'une personne à l'autre, ce qui suffit à identifier quelqu'un.

Et le nombre de lettres ne dit pas grand-chose : certaines plantes ou certains poissons ont **plus** d'ADN que les humains. Ce qui compte, c'est ce qui est écrit.

---

## 5. Étape 1 : la copie en ARN (transcription)

### Pourquoi une copie ?

L'ADN est trop précieux pour quitter le noyau, comme un livre rare qu'on ne sort pas de la bibliothèque. Quand la cellule a besoin d'une recette, elle en fait une **photocopie** : l'**ARN messager** (ARNm).

### Comment ça marche

1. Une machine (une protéine appelée **ARN polymérase**) ouvre localement la fermeture éclair de l'ADN, au niveau d'un gène.
2. Elle lit un des deux brins, lettre par lettre.
3. Elle fabrique en face un brin d'ARN **complémentaire**.
4. Le brin d'ARN se détache, sort du noyau, et la fermeture éclair de l'ADN se referme.

### Un seul des deux brins est copié

Pour un gène donné, l'ARN n'est construit qu'à partir d'**un seul** des deux brins d'ADN. Quand la fermeture éclair s'ouvre, les deux brins ne jouent pas le même rôle :

- le **brin matrice** est celui qui est **lu** : l'ARN se construit en face de lui, par complémentarité ;
- le **brin codant** n'est **pas lu** : il reste simplement à côté.

```
Brin codant  :   A  T  G  G  C  T     (pas lu)
Brin matrice :   T  A  C  C  G  A     (lu par l'ARN polymérase)
                 ↓  ↓  ↓  ↓  ↓  ↓     complémentarité
ARN          :   A  U  G  G  C  U
```

Conséquence étonnante : l'ARN obtenu (`AUGGCU`) est **identique au brin codant** (`ATGGCT`), à un détail près, **T y est remplacé par U**. C'est logique : l'ARN est le complémentaire du brin matrice, et le complémentaire du complémentaire, c'est le brin de départ. C'est pour ça qu'on l'appelle brin « codant » : sa séquence se lit directement comme la recette.

Ce n'est pas toujours le même brin qui sert de matrice : selon le gène, c'est tantôt l'un, tantôt l'autre. Un chromosome porte donc des gènes « écrits » sur ses deux faces, chacun avec son propre sens de lecture.

> 💡 Dans le module OCaml, `generate_rna` prend le **complémentaire** de l'hélice, avec U à la place de T : l'hélice du programme joue donc le rôle du **brin matrice**. Par exemple, l'hélice `TACCGAAAGATT` donne l'ARN `AUGGCUUUCUAA`, c'est-à-dire Met, Ala, Phe, puis STOP.

### La petite différence : U remplace T

L'ARN utilise presque le même alphabet que l'ADN, sauf qu'il remplace la **thymine (T)** par l'**uracile (U)**.

| Base | Dans l'ADN | Dans l'ARN |
|---|---|---|
| A | ✅ | ✅ |
| C | ✅ | ✅ |
| G | ✅ | ✅ |
| T | ✅ | ❌ |
| U | ❌ | ✅ |

Exemple, selon les règles du sujet OCaml :

```
ADN :   A  T  C  G  A
        ↓  ↓  ↓  ↓  ↓       règles : A→U   T→A   C→G   G→C
ARN :   U  A  G  C  U
```

### Chaque cellule ne copie que ce dont elle a besoin

Toutes les cellules ont **le même ADN**. Pourtant, une cellule de muscle ne ressemble pas du tout à une cellule de peau. La raison : chacune ne copie **pas les mêmes pages** du livre.

| Cellule | Copie surtout les recettes de… |
|---|---|
| Muscle | la myosine et l'actine (contraction) |
| Peau | la kératine (protection) |
| Estomac | les enzymes digestives |
| Globule rouge (avant de perdre son noyau) | l'hémoglobine (transport de l'oxygène) |

> ⚠️ L'ARN messager ne voyage **pas** dans tout le corps. Il sort seulement du noyau pour aller dans le reste de **la même cellule**, où se trouvent les ribosomes.

---

## 6. Étape 2 : le ribosome lit l'ARN (traduction)

### Le ribosome

Le **ribosome** est la machine qui fabrique les protéines. Il est fait de **deux morceaux**, un petit et un grand, qui se referment autour du fil d'ARN comme une tête de lecture sur une bande. Chaque cellule en contient des **millions**.

```
           ┌─────────────────┐
           │      grand      │   ← accroche les acides aminés entre eux
   ARN ════╪═════════════════╪═══ A U G │ G C U │ U U C │ U A A ═══►
           │      petit      │   ← lit le fil d'ARN
           └─────────────────┘
```

### Lire par mots de trois lettres

Le ribosome ne lit pas lettre par lettre, mais par **mots de 3 lettres** appelés **codons** (ou triplets). Chaque codon correspond à un **acide aminé**.

Pourquoi trois ? Avec 4 lettres :

| Taille du mot | Nombre de mots possibles | Suffisant pour 20 acides aminés ? |
|---|---|---|
| 1 lettre | 4 | ❌ |
| 2 lettres | 16 | ❌ |
| 3 lettres | **64** | ✅ |

Il y a donc plus de mots que d'acides aminés : plusieurs codons désignent souvent le même acide aminé (par exemple `GCA`, `GCC`, `GCG` et `GCU` donnent tous l'alanine).

### Le déroulé, étape par étape

**Le principe, en un coup d'œil :**

```mermaid
flowchart TD
    A(["▶️ Le ribosome s'accroche<br/>au début de l'ARN"]) --> B["🔍 Il cherche le codon<br/>de départ <b>AUG</b>"]
    B --> C["📖 Il lit le codon en cours<br/>(3 lettres)"]
    C --> D{"Est-ce un codon<br/><b>STOP</b> ?<br/>UAA · UAG · UGA"}
    D -- "Non" --> E["🚚 Un ARN de transfert apporte<br/>l'acide aminé correspondant"]
    E --> F["🔗 Le ribosome l'accroche<br/>au bout de la chaîne"]
    F --> G["➡️ Il avance de 3 lettres"]
    G --> C
    D -- "Oui" --> H(["✅ Il lâche la chaîne :<br/>la protéine est terminée"])

    classDef start fill:#d7f5df,stroke:#2bb24c,color:#14351d
    classDef read fill:#dbe9fb,stroke:#1f7ae0,color:#0d2a4d
    classDef build fill:#fff1c7,stroke:#f5a300,color:#4a3300
    classDef ask fill:#fde0e2,stroke:#ef3e4a,color:#4d0f14
    class A,H start
    class B,C,G read
    class E,F build
    class D ask
```

**Le film, image par image**, sur l'ARN `AUG GCU UUC UAA` :

```
 Image 1 ─ le ribosome trouve le départ
            ┌───────┐
   ARN :    │ A U G │ G C U   U U C   U A A
            └───────┘
               ▲  l'ARN de transfert apporte : Met
   Chaîne :  (Met)


 Image 2 ─ il avance de 3 lettres
                    ┌───────┐
   ARN :     A U G  │ G C U │ U U C   U A A
                    └───────┘
                       ▲  apporte : Ala
   Chaîne :  (Met)─(Ala)


 Image 3 ─ il avance encore
                            ┌───────┐
   ARN :     A U G   G C U  │ U U C │ U A A
                            └───────┘
                               ▲  apporte : Phe
   Chaîne :  (Met)─(Ala)─(Phe)


 Image 4 ─ codon STOP : fin de la lecture
                                    ┌───────┐
   ARN :     A U G   G C U   U U C  │ U A A │
                                    └───────┘
                                       ✋ STOP : aucun acide aminé
   Protéine terminée :  (Met)─(Ala)─(Phe)   ──►  elle se détache et se replie
```

À chaque image, le ribosome (le cadre) glisse de **trois lettres** vers la droite, et la chaîne s'allonge d'**une perle**. Au codon STOP, il n'ajoute rien : il libère la chaîne, qui va se replier pour devenir une protéine.

1. Le ribosome s'accroche au début de l'ARN et cherche le codon de départ, **`AUG`** (qui donne la méthionine).
2. Il lit le codon en cours.
3. Une petite molécule livreuse, l'**ARN de transfert**, lui apporte le bon acide aminé.
4. Le ribosome l'accroche au bout de la chaîne déjà construite, puis avance de 3 lettres.
5. Quand il tombe sur un codon **STOP** (`UAA`, `UAG` ou `UGA`), il lâche la chaîne terminée.

### Exemple complet

```
ARN :        A U G │ G C U │ U U C │ U A A │ G G C
             ──────┼───────┼───────┼───────┼──────
Codons :      AUG  │  GCU  │  UUC  │  UAA  │  GGC
Acides       Met   │  Ala  │  Phe  │ STOP  │  (ignoré : après le STOP)
aminés :
Protéine :   Met – Ala – Phe
```

Chez l'humain, un ribosome ajoute quelques acides aminés par seconde : une protéine de plusieurs centaines d'acides aminés est prête en une ou deux minutes.

> 🥚🐔 **L'énigme de l'œuf et de la poule** : le ribosome est lui-même fait en partie de protéines… fabriquées par des ribosomes. Mais il contient aussi beaucoup d'ARN, une molécule capable à la fois de porter de l'information et de faire certains travaux chimiques. Beaucoup de scientifiques pensent qu'aux origines de la vie, l'ARN faisait tout, avant que l'ADN et les protéines ne prennent le relais.

---

## 7. Les acides aminés, les briques

Un **acide aminé** est une petite molécule qui sert de **brique de construction** aux protéines. Il en existe **20 sortes** dans le vivant, chacune avec sa forme et ses propriétés (certaines aiment l'eau, d'autres la fuient, certaines portent une charge électrique…).

| Abréviation | Nom | Abréviation | Nom |
|---|---|---|---|
| Ala | Alanine | Leu | Leucine |
| Arg | Arginine | Lys | Lysine |
| Asn | Asparagine | Met | Méthionine |
| Asp | Acide aspartique | Phe | Phénylalanine |
| Cys | Cystéine | Pro | Proline |
| Gln | Glutamine | Ser | Sérine |
| Glu | Acide glutamique | Thr | Thréonine |
| Gly | Glycine | Trp | Tryptophane |
| His | Histidine | Tyr | Tyrosine |
| Ile | Isoleucine | Val | Valine |

Les abréviations à trois lettres sont celles qu'utilisent les biologistes, et celles du type `aminoacid` du sujet OCaml.

### Les acides aminés essentiels

Ton corps sait fabriquer lui-même la plupart des 20 acides aminés, mais **pas tous**. **Neuf** d'entre eux doivent obligatoirement venir de l'alimentation : on les appelle les acides aminés **essentiels**.

> Histidine, isoleucine, leucine, lysine, méthionine, phénylalanine, thréonine, tryptophane, valine.

---

## 8. Les protéines, les machines du vivant

### De la chaîne à la machine

Une **protéine** est une chaîne d'acides aminés, souvent plusieurs centaines. En sortant du ribosome, cette chaîne se **replie** sur elle-même et prend une forme précise en 3D, comme un fil de fer qu'on tord. Et c'est cette **forme** qui décide de ce que fait la protéine.

```
Chaîne :     Met─Ala─Phe─Leu─Gly─Ser─Lys─Val─…

Repliement :      ╭──╮
                ╭─╯  ╰─╮        une forme unique,
                │  ╭─╮ │        comme une clé
                ╰──╯ ╰─╯        qui ne rentre que dans sa serrure
```

C'est pour ça que l'ordre des lettres de l'ADN compte tant : une seule lettre différente peut changer un acide aminé, donc la forme, donc le fonctionnement de la protéine.

### Les protéines les plus connues

| Protéine | Métier | Où ? | Comment elle fonctionne |
|---|---|---|---|
| **Myosine** | moteur | muscles | tire sur des filaments d'**actine**, des milliards de fois en même temps : le muscle se contracte |
| **Actine** | rail | muscles, toutes les cellules | forme les filaments sur lesquels tire la myosine |
| **Kinésine** | transporteur | toutes les cellules | « marche » littéralement le long de rails dans la cellule, un pas après l'autre, en portant des colis |
| **ATP synthase** | moteur rotatif | mitochondries | tourne comme une turbine pour fabriquer l'ATP, la « monnaie d'énergie » de la cellule |
| **Hémoglobine** | camion | globules rouges | attrape l'oxygène dans les poumons et le relâche dans les organes |
| **Kératine** | charpente | cheveux, ongles, peau | forme des fibres solides et résistantes |
| **Collagène** | charpente | peau, os, tendons | la protéine la plus abondante du corps, elle donne solidité et souplesse |
| **Insuline** | messager | fabriquée par le pancréas, circule dans le sang | dit aux cellules d'absorber le sucre du sang |
| **Anticorps** | soldat | sang | reconnaissent un microbe précis et le signalent pour qu'il soit détruit |
| **Enzymes digestives** (pepsine, amylase…) | outils | estomac, intestin | découpent les aliments en petits morceaux absorbables |
| **ARN polymérase** | photocopieuse | noyau | copie l'ADN en ARN (étape 1) |
| **Canaux ioniques** | portes | membrane des neurones | s'ouvrent et se ferment pour laisser passer les messages électriques |

### Les grands métiers des protéines

```mermaid
mindmap
  root((Protéines))
    Moteurs
      Myosine
      Kinésine
      ATP synthase
    Outils
      Enzymes digestives
      ARN polymérase
    Transport
      Hémoglobine
    Structure
      Kératine
      Collagène
      Actine
    Messagers
      Insuline
    Défense
      Anticorps
    Communication
      Canaux ioniques
```

La plupart des protéines travaillent **toutes seules**, sans recevoir d'ordre : elles réagissent aux molécules qu'elles rencontrent, comme une serrure qui s'ouvre quand on y glisse la bonne clé.

---

## 9. Le cerveau et les protéines : l'exemple du muscle

Le cerveau ne commande pas chaque protéine une par une. Il envoie des **signaux**, et les protéines y réagissent automatiquement.

### Quand tu décides de lever le bras

```mermaid
flowchart TD
    A["🧠 Cerveau<br/>décide de bouger"] -->|"message électrique"| B["〰️ Nerf"]
    B -->|"libère une molécule messagère"| C["💪 Cellule musculaire"]
    C -->|"libère du calcium<br/>(l'interrupteur)"| D["🔓 Les filaments d'actine<br/>sont déverrouillés"]
    D --> E["⚙️ La myosine tire<br/>sur l'actine"]
    E --> F["🦾 Le muscle se contracte"]
```

1. **Le cerveau** envoie un message électrique le long d'un **nerf**.
2. Au bout du nerf, le message libère une petite molécule messagère sur le muscle.
3. Dans la cellule musculaire, ce signal libère du **calcium**, qui agit comme un **interrupteur**.
4. Le calcium déverrouille les filaments d'**actine**, et la **myosine** peut s'y accrocher et **tirer** : le muscle se contracte.
5. Quand le signal s'arrête, le calcium est rangé, et le muscle se relâche.

Le cerveau appuie sur l'interrupteur ; c'est le moteur (la myosine) qui fait le travail.

### Ce que le cerveau contrôle volontairement

| Muscle | Contrôle volontaire ? |
|---|---|
| Bras, jambes, visage | ✅ oui |
| Cœur | ❌ non : il bat tout seul, le cerveau ne fait qu'ajuster le rythme |
| Estomac, intestin | ❌ non : ils travaillent automatiquement |

### Le cerveau fonctionne… grâce aux protéines

Les messages électriques des nerfs passent par des **canaux ioniques** : des protéines en forme de portes, plantées dans la paroi des neurones, qui s'ouvrent et se ferment pour laisser passer des particules électriques. Ce n'est donc pas un pilote qui contrôle des machines : c'est une équipe où des protéines (dans les nerfs) transmettent des signaux à d'autres protéines (dans les muscles).

### Plutôt une ville qu'une voiture

| Dans une ville | Dans le corps |
|---|---|
| Les plans d'urbanisme | l'**ADN** |
| Les bâtiments et les routes | les protéines de structure (collagène, kératine) |
| Les camions, les ouvriers, les machines | les protéines qui travaillent (enzymes, hémoglobine, myosine) |
| Le réseau de communication | le **cerveau** et les nerfs |
| Les habitants | les **cellules** |

Personne ne dirige chaque camion individuellement : chacun suit des règles simples, et c'est l'ensemble qui fait vivre la ville.

---

## 10. Et les protéines qu'on mange ?

Les protéines de la viande, du poisson, des œufs ou des lentilles sont **les mêmes sortes de molécules** que les tiennes, mais ce sont celles de l'animal ou de la plante. Ton corps ne les utilise pas telles quelles.

```mermaid
flowchart LR
    A["🥚 Protéines<br/>de l'aliment"] -->|"digestion :<br/>les enzymes découpent"| B["🔗 Acides aminés<br/>séparés"]
    B -->|"passent dans le sang"| C["🏭 Tes cellules"]
    C -->|"réassemblées selon<br/>TON ADN"| D["🛠️ TES protéines"]
```

1. Les **enzymes digestives** découpent les protéines de l'aliment en acides aminés séparés.
2. Ces acides aminés passent dans le sang et rejoignent les cellules.
3. Les ribosomes les réassemblent dans un **nouvel ordre**, en suivant **ta propre recette** d'ADN.

C'est comme démonter le château LEGO de quelqu'un d'autre pour récupérer les briques, puis construire ta propre maison avec, en suivant ta notice. Et c'est pour récupérer les **9 acides aminés essentiels** qu'on a besoin de manger des protéines.

---

## 11. Le lien avec le module OCaml

Les exercices 04 à 08 du module simulent tout ce chemin :

| Ex. | Biologie | Image | Code OCaml |
|---|---|---|---|
| 04 | Nucléotide | une brique à 3 morceaux | `type nucleotide = phosphate * deoxyribose * nucleobase` |
| 05 | Brin d'ADN | un collier de briques | `type helix = nucleotide list`, `generate_helix` |
| 05 | Brin complémentaire | l'autre côté de la fermeture éclair | `complementary_helix` (A↔T, C↔G) |
| 06 | ARN messager | la photocopie | `type rna = nucleobase list`, `generate_rna` (A→U) |
| 07 | Codons | des mots de 3 lettres | `generate_bases_triplets` |
| 07 | Ribosome | la machine qui lit et assemble | `decode_arn`, qui s'arrête au premier `Stop` |
| 07 | Protéine | le collier de perles | `type protein = aminoacid list` |
| 08 | Tout le trajet | du livre à la machine | une fonction qui affiche chaque étape |

> ℹ️ Le sujet simplifie un peu la biologie : dans la réalité, l'ARN n'est copié que sur le brin matrice, et seulement au niveau d'un gène (voir la partie 5). C'est un modèle pour apprendre, pas un cours de médecine.

---

## 12. Pour aller plus loin

### Ce que la science sait déjà faire

- **Lire l'ADN** : on peut déchiffrer le génome complet d'un humain en quelques heures.
- **Écrire de l'ADN** : en 2010, l'équipe de Craig Venter a fabriqué le génome complet d'une bactérie en laboratoire, puis l'a placé dans une cellule qui s'est mise à vivre selon ce génome artificiel.
- **Prédire la forme des protéines** : le programme d'intelligence artificielle **AlphaFold** prédit la forme 3D d'une protéine à partir de sa suite d'acides aminés, et des chercheurs conçoivent des protéines qui n'existent pas dans la nature. Ces travaux ont reçu le prix Nobel de chimie en 2024.

### Ce qu'on ne sait pas encore faire

- **Fabriquer une cellule vivante entièrement à partir de molécules séparées.**
- **Simuler un cerveau** : même celui du ver *C. elegans*, qui n'a que 302 neurones, n'est pas encore reproduit fidèlement. Le cerveau humain en compte environ 86 milliards.
- **Expliquer la conscience** : comment des milliards de petites machines « aveugles » donnent naissance à un cerveau capable de penser et de ressentir reste l'une des plus grandes questions ouvertes de la science.

---

## 📖 Lexique

| Terme | Définition simple |
|---|---|
| **Acide aminé** | Petite molécule qui sert de brique aux protéines. Il en existe 20 sortes. |
| **Acide aminé essentiel** | Acide aminé que le corps ne sait pas fabriquer et qu'il doit trouver dans l'alimentation (9 chez l'humain). |
| **Actine** | Protéine qui forme des filaments, notamment dans les muscles, sur lesquels tire la myosine. |
| **ADN** (acide désoxyribonucléique) | Longue molécule en double hélice qui contient toutes les instructions du vivant, écrite avec les lettres A, T, C, G. |
| **Anticorps** | Protéine du système de défense qui reconnaît un microbe précis. |
| **ARN** (acide ribonucléique) | Molécule proche de l'ADN, à un seul brin, qui utilise U à la place de T. |
| **ARN messager** (ARNm) | Copie d'un gène, qui transporte la recette du noyau jusqu'aux ribosomes. |
| **ARN de transfert** (ARNt) | Petite molécule « livreuse » qui apporte au ribosome l'acide aminé correspondant à chaque codon. |
| **ARN polymérase** | Protéine qui copie l'ADN en ARN. |
| **ATP** | Petite molécule qui stocke et transporte l'énergie dans la cellule, sa « monnaie » énergétique. |
| **ATP synthase** | Protéine moteur rotatif qui fabrique l'ATP dans les mitochondries. |
| **Base azotée** | La « lettre » d'un nucléotide : A, T, C ou G dans l'ADN, U à la place de T dans l'ARN. |
| **Brin** | Une file de nucléotides accrochés les uns aux autres. |
| **Brin codant** | Le brin d'ADN qui n'est pas lu lors de la transcription ; sa séquence est identique à celle de l'ARN, avec T à la place de U. |
| **Brin matrice** | Le brin d'ADN lu lors de la transcription, en face duquel l'ARN est construit. |
| **Canal ionique** | Protéine en forme de porte, dans la paroi d'une cellule, qui laisse passer des particules électriques. |
| **Cellule** | La plus petite unité vivante. Le corps humain en compte environ 30 000 milliards. |
| **Chromosome** | Un morceau d'ADN en double hélice, très enroulé. L'humain en a 46 par cellule (23 paires). |
| **Codon** (ou triplet) | Groupe de 3 lettres de l'ARN qui correspond à un acide aminé ou à un signal STOP. |
| **Collagène** | Protéine de structure, la plus abondante du corps (peau, os, tendons). |
| **Complémentaire** | Se dit de deux brins qui s'emboîtent : A en face de T, C en face de G. |
| **Désoxyribose** | Le sucre présent dans chaque nucléotide d'ADN. |
| **Dogme central** | Le principe selon lequel l'information va de l'ADN à l'ARN, puis aux protéines. |
| **Double hélice** | La forme de l'ADN : deux brins enroulés en spirale, comme une échelle torsadée. |
| **Enzyme** | Protéine qui accélère une réaction chimique, comme découper ou assembler des molécules. |
| **Gène** | Morceau d'ADN qui contient une recette, en général celle d'une protéine. |
| **Génome** | L'ensemble de tout l'ADN d'un être vivant. |
| **Hémoglobine** | Protéine des globules rouges qui transporte l'oxygène. |
| **Insuline** | Protéine messagère qui régule le taux de sucre dans le sang. |
| **Kératine** | Protéine de structure des cheveux, des ongles et de la peau. |
| **Kinésine** | Protéine moteur qui « marche » le long de rails dans la cellule pour transporter des colis. |
| **Membrane** | La paroi souple qui entoure une cellule. |
| **Mitochondrie** | La centrale énergétique de la cellule, qui produit l'ATP. |
| **Myosine** | Protéine moteur des muscles, qui tire sur l'actine pour les contracter. |
| **Neurone** | Cellule nerveuse, qui transmet des messages électriques. |
| **Noyau** | Le compartiment central de la cellule, où est rangé l'ADN. |
| **Nucléotide** | La brique de l'ADN et de l'ARN : un phosphate, un sucre et une base azotée. |
| **Phosphate** | Un des trois morceaux du nucléotide ; il forme le squelette du brin avec le sucre. |
| **Protéine** | Chaîne d'acides aminés repliée en 3D, qui réalise un travail précis dans le corps. |
| **Repliement** | Le moment où la chaîne d'acides aminés prend sa forme 3D, qui décide de son rôle. |
| **Ribosome** | La machine de la cellule qui lit l'ARN messager et fabrique les protéines. |
| **Traduction** | L'étape où le ribosome transforme l'ARN en chaîne d'acides aminés. |
| **Transcription** | L'étape où un gène d'ADN est copié en ARN messager. |
| **Uracile** (U) | La base de l'ARN qui remplace la thymine (T). |

---

## 🧭 En résumé

- L'**ADN** est un livre de recettes écrit avec 4 lettres, rangé dans le noyau de chaque cellule, découpé en 46 chromosomes.
- Ce qui rend chaque ADN unique, c'est **l'ordre** des lettres.
- Quand une cellule a besoin d'une recette, elle la **copie** en **ARN messager** (avec U à la place de T).
- Le **ribosome** lit l'ARN **trois lettres à la fois** et assemble les **acides aminés** correspondants, jusqu'à un codon STOP.
- La chaîne se replie en **protéine**, une machine dont la forme décide du rôle : moteur, outil, camion, charpente, messager, soldat…
- Le **cerveau** ne commande pas les protéines une par une : il envoie des signaux, et des protéines y réagissent automatiquement.

> *Un alphabet de 4 lettres, des mots de 3 lettres, 20 briques… et à la fin, un être vivant.*
