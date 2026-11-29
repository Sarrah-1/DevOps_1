# TP Git : commits atomiques, historique, GitHub, branches et merge

**Étudiant :** TonNom TonPrenom
**Dépôt GitHub :** https://github.com/<TON-IDENTIFIANT>/TP_GiT

---

## 1. Vérification et configuration
`git --version` puis `git config --global user.name / user.email`.

![config](screens/01_config.png)

## 2. Création du dépôt sandwich
`git init` crée le dossier caché `.git`, qui contient le dépôt.

![init](screens/02_init.png)

## 3. Fichier untracked
Tant qu'on n'a pas fait `git add`, Git ne suit pas `burger.txt`.

![untracked](screens/03_untracked.png)

## 4. Workflow add, commit
`git add` place le fichier dans l'index. `git diff --cached` montre ce qui va être committé. `git commit` l'enregistre dans l'historique.

![staged](screens/04a_staged.png)
![commit](screens/04b_commit.png)

## 5. git diff vs git diff --cached
- `git diff` compare le working directory à l'index.
- `git diff --cached` compare l'index au dernier commit.

![diff](screens/05a_diff.png)
![diff cached](screens/05b_diff_cached.png)

## 6. Commits atomiques
Règle : 1 commit = 1 création ou 1 modification d'un seul fichier.

![commits](screens/06_commits.png)

## 7. Historique
![log graph](screens/07_log_graph.png)

## 8. Annulation contrôlée
- `git reset burger.txt` retire le fichier de l'index. La modification est conservée.
- `git checkout -- burger.txt` jette la modification locale.

![staged](screens/08a_staged.png)
![reset](screens/08b_reset.png)
![checkout](screens/08c_checkout.png)

## 9. Voyage dans le temps (detached HEAD)
`git checkout <commit>` : HEAD pointe sur un commit et non plus sur une branche. `git log` ne montre plus les commits plus récents, alors que `git log --all` les montre.

![detached](screens/09_detached.png)

## 10. Retour sur master
![master](screens/10_master.png)

## 11. GitHub : création et clone de TP_GiT
`git clone` configure automatiquement le remote `origin`.

![github create](screens/11a_github_create.png)
![clone](screens/11b_clone.png)

## 12. Commit sans -m (éditeur)
![editeur](screens/12a_editeur.png)
![commit](screens/12b_commit.png)

## 13. Deuxième révision
![deuxieme](screens/13_deuxieme.png)

## 14. Push vers GitHub
Le commit local n'arrive sur GitHub qu'après `git push origin master`.

![push](screens/14a_push.png)
![github](screens/14b_github.png)

## 15. Seconde copie dans tmp
![clone tmp](screens/15_clone_tmp.png)

## 16. Pull et restauration d'un fichier
`git pull` = `fetch` + `merge`. Le fichier supprimé est restauré avec `git checkout -- description.txt`.

![pull](screens/16a_pull.png)
![supprime](screens/16b_supprime.png)
![restaure](screens/16c_restaure.png)

## 17. Clone de lachgar/cc
![clone cc](screens/17_clone_cc.png)

## 18. Branches et merge
`git branch fr-main` crée la branche sans basculer dessus. `git checkout fr-main` bascule dessus.

![branche courante](screens/18a_branche_courante.png)
![create](screens/18b_create_branch.png)
![checkout](screens/18c_checkout_branch.png)

Un commit par modification : `Ajout méthode main`, `Affiche 1`, `Affiche 2`, `Affiche 3`.

![commits branche](screens/18d_commits_branche.png)
![execution](screens/18e_execution.png)

Sur master, Test.java n'existe pas encore :

![master](screens/18f_master_sans_test.png)

Merge de fr-main dans master. Le commit de merge a **2 parents** (ligne `Merge:` et jonction `|\` dans le graphe) :

![merge](screens/18g_merge_graph.png)

---

## Conclusion
Ce TP a couvert la gestion fine des modifications avec l'index, la vérification des différences, l'annulation contrôlée, la navigation dans l'historique, la synchronisation de plusieurs copies avec GitHub, et l'intégration d'une branche par merge.
