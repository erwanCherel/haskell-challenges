# Haskell Challenges

Exercices de programmation fonctionnelle en Haskell (ETNA Master 1 — IDV-DF05).

Contraintes : pas de `main` (sauf `printMyBox`), pas d'imports, fonctions standard interdites. Chaque fonction est précédée de sa signature de type.

---

## Day 01 — Fondamentaux (`day01/MyPool.hs`)

Réimplémentation des fonctions de base de la stdlib : manipulation de listes, tuples, higher-order functions.

| Fonction | Équivalent stdlib | Description |
|---|---|---|
| `myNext` | `succ` | Incrémente un entier |
| `myAreYouNeg` | — | Teste si un entier est négatif |
| `myMakeMeAbs` | `abs` | Valeur absolue |
| `myWhoAreTheLittle` | `min` | Minimum de deux entiers |
| `myWhoAreTheBest` | `max` | Maximum de deux entiers |
| `myGroupMe` | `(,)` | Construit un tuple à 2 éléments |
| `myGroupMeMore` | `(,,)` | Construit un tuple à 3 éléments |
| `myPrems` | `fst` | Premier élément d'un tuple |
| `myScd` | `snd` | Second élément d'un tuple |
| `myChangeMe` | `swap` | Inverse les éléments d'un tuple |
| `myBigBrain` | `head` | Premier élément d'une liste |
| `myCutHead` | `tail` | Liste sans le premier élément |
| `myCountMe` | `length` | Longueur d'une liste |
| `myAtIndex` | `(!!)` | Élément à l'index n |
| `mySlice` | `take` | Prend les n premiers éléments |
| `myLetMeGo` | `drop` | Supprime les n premiers éléments |
| `myAddMe` | `(++)` | Concaténation de deux listes |
| `myUpsideDown` | `reverse` | Inverse une liste |
| `myWithoutMe` | `init` | Liste sans le dernier élément |
| `myEnd` | `last` | Dernier élément d'une liste |
| `myListZipper` | `zip` | Zippe deux listes en paires |
| `myApplyEvery` | `map` | Applique une fonction à chaque élément |
| `myJustTheTruth` | `filter` | Filtre selon un prédicat |
| `myBeautifulSort` | `sortBy` | Tri par prédicat de comparaison |

---

## Day 02 — Concepts avancés (`day02/MyPool.hs`)

Typeclasses, type `Maybe` pour la gestion d'erreurs sans exception, `fmap`, monades IO.

| Fonction | Signature | Description |
|---|---|---|
| `myAreYouHere` | `Eq a => a -> [a] -> Bool` | Recherche dans une liste (contrainte `Eq`) |
| `mySecureDiv` | `Int -> Int -> Maybe Int` | Division sécurisée (évite la division par zéro) |
| `mySecureAtIndex` | `[a] -> Int -> Maybe a` | Accès sécurisé par index |
| `mySecureNext` | `Maybe Int -> Maybe Int` | Incrémente via `fmap` |
| `myLookMe` | `Eq a => a -> [(a, b)] -> Maybe b` | Lookup dans une association list |
| `secureDo` | `(a -> b -> c) -> Maybe a -> Maybe b -> Maybe c` | Applique une fonction sur deux `Maybe` |
| `printMyBox` | `Int -> IO ()` | Affiche un cadre de taille n en ASCII |

```
ghci> printMyBox 4
+------+
|      |
+------+
```

---

## Utilisation

```bash
ghci> :load day01/MyPool.hs
ghci> myApplyEvery (*2) [1, 2, 3]
[2, 4, 6]

ghci> :load day02/MyPool.hs
ghci> mySecureDiv 10 0
Nothing
ghci> mySecureDiv 10 2
Just 5
ghci> mySecureNext (Just 41)
Just 42
```

## Prérequis

GHC / GHCi — [ghcup.haskell.org](https://www.haskell.org/ghcup/)
