# TP Git : commits atomiques, historique, GitHub, branches et merge

**Étudiante :** OUADAY SARA
**Dépôt GitHub du TP :** https://github.com/Sarrah-1/TP_GiT
**Environnement :** Windows, Git Bash, git version 2.54.0.windows.1

| Fichier | Contenu |
|---|---|
| `README.md` | Compte rendu étape par étape |
| `execution_log.txt` | Sortie complète de toutes les commandes du TP (étapes 1 à 18) |
| `scripts/tp_git.sh` | Script bash qui enchaîne toutes les commandes du TP |
| `reponses_Q1-Q29.md` | Réponses aux questions Q1 à Q29 |
| `screens/` | Captures d'écran |

---

## 1. Vérification et configuration
`git --version`, puis on configure `user.name` et `user.email` (la signature des commits). On règle aussi la branche par défaut sur `master`, comme dans le TP.

![config](screens/001.png)

## 2. Création du dépôt sandwich
`git init` crée le dossier caché `.git`, qui contient le dépôt.

![init](screens/002.png)

## 3. Fichier untracked
Tant qu'on n'a pas fait `git add`, Git ne suit pas `burger.txt`.

![untracked](screens/003.png)

## 4. Workflow add, commit
`git add` place le fichier dans l'index. `git diff --cached` montre ce qui va être committé. `git commit` l'enregistre dans l'historique.

![staged](screens/002.png)

## 5. git diff vs git diff --cached
- `git diff` compare le working directory à l'index (ce qui n'est pas encore stagé).
- `git diff --cached` compare l'index au dernier commit (ce qui va partir dans le commit).

Après `git add`, `git diff` n'affiche plus rien, alors que `git diff --cached` montre la modification :
```
# avant add :
$ git diff
+oignon
$ git add burger.txt
# après add :
$ git diff
                      (vide)
$ git diff --cached
+oignon
```

## 6. Commits atomiques
Règle du TP : 1 commit = 1 création ou 1 modification d'un seul fichier. J'ai fait 6 commits après le commit initial :
```
$ git log --oneline
f81ab7b Ajout croque_monsieur.txt
cdc0276 Ajout cornichons dans jambon_beurre
9d1151a Ajout ketchup dans hot_dog
6302192 Ajout jambon_beurre.txt
d0cf390 Ajout hot_dog.txt
153914b Ajout oignon dans burger
7443733 Ajout burger.txt
```

## 7. Historique
`git log --graph --pretty=short` affiche la chaîne des commits sous forme de graphe. Hash du dernier commit : `f81ab7b51b9e49a02bbeb0cc06fffc2010ab2803`.
```
* commit f81ab7b51b9e49a02bbeb0cc06fffc2010ab2803
| Author: OUADAY SARA <saraouaday1@gmail.com>
|     Ajout croque_monsieur.txt
* commit cdc02768c9fe66bb87eaa63bda2d4cf42785dd66
| Author: OUADAY SARA <saraouaday1@gmail.com>
|     Ajout cornichons dans jambon_beurre
...
```

## 8. Annulation contrôlée
- `git reset burger.txt` retire le fichier de l'index. La modification est conservée.
- `git checkout -- burger.txt` jette la modification locale et revient au dernier commit.
```
$ git add burger.txt        ->  Changes to be committed: modified: burger.txt
$ git reset burger.txt      ->  Changes not staged for commit: modified: burger.txt
$ git checkout -- burger.txt
$ git status                ->  nothing to commit, working tree clean
```

## 9. Voyage dans le temps (detached HEAD)
`git checkout <commit>` : HEAD pointe sur un commit et non plus sur une branche. Les fichiers reviennent à cet état. `git log` ne montre plus les commits plus récents, alors que `git log --all` les montre.
```
$ git checkout d0cf390
$ git status        ->  HEAD detached at d0cf390
$ ls                ->  burger.txt  hot_dog.txt
$ git log --oneline
d0cf390 Ajout hot_dog.txt
153914b Ajout oignon dans burger
7443733 Ajout burger.txt
$ git log --oneline --all     ->  les 7 commits apparaissent
```

## 10. Retour sur master
```
$ git checkout master
$ git branch    ->  * master
$ ls            ->  burger.txt  croque_monsieur.txt  hot_dog.txt  jambon_beurre.txt
```

## 11. GitHub : création et clone de TP_GiT
`git clone` copie le dépôt et configure automatiquement le remote `origin`.
```
$ git clone https://github.com/Sarrah-1/TP_GiT.git
warning: You appear to have cloned an empty repository.
$ git remote -v
origin  https://github.com/Sarrah-1/TP_GiT.git (fetch)
origin  https://github.com/Sarrah-1/TP_GiT.git (push)
```
> Remarque : GitHub nomme `main` la branche d'un dépôt vide. Pour suivre le TP, j'ai basculé sur `master` après le clone (`git symbolic-ref HEAD refs/heads/master`).

## 12. Commit sans -m (éditeur)
Sans `-m`, Git ouvre un éditeur pour écrire le message.
```
$ git add description.txt
$ git commit          (message saisi : "Première révision")
$ git log --oneline
c1c172d Première révision
```

## 13. Deuxième révision
```
$ git commit -m "deuxième revision"
$ git log --oneline
aba5a4e deuxième revision
c1c172d Première révision
```

## 14. Push vers GitHub
Le commit local n'arrive sur GitHub qu'après `git push origin master`.
```
$ git push origin master
$ git log --oneline origin/master
aba5a4e deuxième revision
c1c172d Première révision
```

## 15. Seconde copie dans tmp (clonée avant le push)
Un clone fait **avant** le push est vide : il ne contient que l'état de GitHub au moment du clone.
```
$ git clone https://github.com/Sarrah-1/TP_GiT.git     (dans ~/tp_git_work/tmp)
warning: You appear to have cloned an empty repository.
$ git log --oneline
fatal: your current branch 'master' does not have any commits yet
```

## 16. Pull et restauration d'un fichier
`git pull` = `fetch` + `merge`. On récupère ainsi les commits poussés. Le fichier supprimé est ensuite restauré de 2 façons :
```
$ git pull origin master
$ git log --oneline
aba5a4e deuxième revision
c1c172d Première révision
$ rm description.txt
$ git status                    ->  deleted: description.txt
$ git checkout -- description.txt
$ git status                    ->  working tree clean
# Méthode 2 :
$ git restore description.txt
```

## 17. Clone de lachgar/cc
```
$ git clone https://github.com/lachgar/cc.git
$ git log --oneline --max-count=10
8b61ae5
153eaee commit 1
26b03ee commit 1
a2496b4 commit 1
```

## 18. Branches et merge
`git branch fr-main` crée la branche sans basculer dessus. `git checkout fr-main` bascule dessus.
```
$ git branch fr-main
$ git branch          ->    fr-main
                          * master
$ git checkout fr-main
$ git branch          ->  * fr-main
                            master
```

J'ai fait un commit par modification de `Test.java` :
```
$ git log --oneline --max-count=5
763532c Affiche 3
5394fda Affiche 2
da4c7f2 Affiche 1
273ab88 Ajout méthode main
8b61ae5
```

Exécution :
```
$ javac --release 8 Test.java
$ java Test
1
2
3
```
> Remarque : le premier `java Test` a échoué (`UnsupportedClassVersionError`) car deux versions de Java sont installées sur mon PC (javac récent, java 8). Je l'ai corrigé en compilant avec `javac --release 8 Test.java`.

Sur master, `Test.java` n'existe pas avant le merge :
```
$ git checkout master
$ ls Test.java   ->  No such file or directory
```

Merge de fr-main dans master (`--no-ff` pour obtenir un vrai commit de merge) :
```
$ git merge --no-ff fr-main
$ git log --graph --pretty=short --max-count=8
*   commit 5cdd740827e6af15352c0dcb6ae5a7ee1174a302
|\  Merge: 8b61ae5 763532c
| | Author: OUADAY SARA <saraouaday1@gmail.com>
| |     Merge branch 'fr-main' into master
| * commit 763532c...   Affiche 3
| * commit 5394fda...   Affiche 2
| * commit da4c7f2...   Affiche 1
| * commit 273ab88...   Ajout méthode main
|/
* commit 8b61ae5...  (lachgar)
```
Le commit de merge `5cdd740` a **2 parents** :
```
$ git cat-file -p HEAD | grep ^parent
parent 8b61ae513088b82a1468b058c222afdde9a79476
parent 763532c820b81c30841ff2aa2411d3ab7a91aa7f
```

---

## Conclusion
Ce TP m'a permis de pratiquer la gestion fine des modifications avec l'index, la vérification des différences (`diff` / `diff --cached`), l'annulation contrôlée (`reset`, `checkout --`), la navigation dans l'historique (detached HEAD), la synchronisation de deux copies avec GitHub (`push` / `pull`) et l'intégration d'une branche par un commit de merge.
