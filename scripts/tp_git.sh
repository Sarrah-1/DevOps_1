#!/usr/bin/env bash
# TP Git — script complet (Linux/macOS). Usage : bash tp_git.sh <dossier_de_travail>
# Pour GitHub : remplacer REMOTE_URL par git@github.com:<identifiant>/TP_GiT.git
set -e
WORK="${1:-$HOME/tp_git_work}"
REMOTE_URL="${REMOTE_URL:-$WORK/github_simule/TP_GiT.git}"
mkdir -p "$WORK"; cd "$WORK"
step(){ echo; echo "=================== $* ==================="; }
run(){ echo "\$ $*"; eval "$@"; }

step "Étape 1 — Vérification et configuration"
run git --version
git config --global user.name  >/dev/null || git config --global user.name "Nom Prenom"
git config --global user.email >/dev/null || git config --global user.email "email@example.com"
git config --global init.defaultBranch master
run "git config --global --list | grep -E 'user\.|init\.'"

step "Étape 2 — Dépôt local sandwich"
rm -rf sandwich; run mkdir sandwich; cd sandwich; run git init

step "Étape 3 — Création de burger.txt (untracked)"
printf "steak\nsalade\ntomate\ncornichon\nfromage\n" > burger.txt
run git status

step "Étape 4 — Workflow add / commit"
run git add burger.txt; run git status; run git diff --cached
run git commit -q -m "\"Ajout burger.txt\""; run git status; run git log

step "Étape 5 — git diff vs git diff --cached"
echo "oignon" >> burger.txt
echo "# avant add :"; run git diff
run git add burger.txt
echo "# après add (git diff vide) :"; run git diff
echo "# après add (--cached) :"; run git diff --cached
run git commit -q -m "\"Ajout oignon dans burger\""

step "Étape 6 — Commits atomiques"
printf "saucisse\npain\nmoutarde\n" > hot_dog.txt
run git add hot_dog.txt; run git commit -q -m "\"Ajout hot_dog.txt\""
printf "baguette\njambon\nbeurre\n" > jambon_beurre.txt
run git add jambon_beurre.txt; run git commit -q -m "\"Ajout jambon_beurre.txt\""
echo "ketchup" >> hot_dog.txt
run git diff; run git add hot_dog.txt; run git diff --cached
run git commit -q -m "\"Ajout ketchup dans hot_dog\""
echo "cornichons" >> jambon_beurre.txt
run git add jambon_beurre.txt; run git commit -q -m "\"Ajout cornichons dans jambon_beurre\""
printf "pain de mie\njambon\nfromage\nbéchamel\n" > croque_monsieur.txt
run git add croque_monsieur.txt; run git commit -q -m "\"Ajout croque_monsieur.txt\""
run git status

step "Étape 7 — Historique"
run git log --oneline
run git log --graph --pretty=short
run "git rev-parse HEAD   # hash du dernier commit"

step "Étape 8 — Annulation : reset + checkout --"
echo "pickles" >> burger.txt
run git add burger.txt; run git status
run git reset -q burger.txt; run git status
run git checkout -- burger.txt; run git status

step "Étape 9 — Voyage dans le temps (detached HEAD)"
OLD=$(git rev-list --max-count=1 --skip=4 HEAD)
run git checkout -q $OLD
run git status; run ls; run git log --oneline; run git log --oneline --all

step "Étape 10 — Retour sur master"
run git checkout -q master; run git status; run git branch; run ls
cd "$WORK"

step "Étape 11 — Dépôt distant TP_GiT + clone"
if [[ "$REMOTE_URL" == "$WORK/github_simule/"* ]]; then
  echo "# (GitHub simulé par un dépôt nu local : $REMOTE_URL)"
  rm -rf github_simule; mkdir -p github_simule; git init -q --bare "$REMOTE_URL"
fi
rm -rf TP_GiT tmp
run git clone -q "$REMOTE_URL" TP_GiT; cd TP_GiT; run git remote -v

step "Étape 12 — description.txt + commit sans -m"
echo "Dépôt utilisé pour le TP_Git du cours." > description.txt
run git add description.txt
# git commit (sans -m) ouvre l'éditeur ; ici on simule l'éditeur :
GIT_EDITOR="printf 'Première révision\n\nAjout du fichier description.txt\n' >" git commit -q
echo "\$ git commit   # (éditeur ouvert, message saisi : 'Première révision')"
run git log --oneline

step "Étape 13 — Deuxième révision"
echo "Nom : <Nom> <Prenom>" >> description.txt
run git add description.txt; run git commit -q -m "\"deuxième revision\""; run git log --oneline

step "Étape 15 (préparation) — seconde copie clonée AVANT le push"
mkdir -p "$WORK/tmp"; cd "$WORK/tmp"
run git clone -q "$REMOTE_URL" TP_GiT 2>&1 || true
cd TP_GiT; run "git log --oneline 2>&1 || true"; run ls -A
cd "$WORK/TP_GiT"

step "Étape 14 — Premier push"
run git push -q origin master; run git log --oneline origin/master

step "Étape 16 — pull dans tmp + restauration d'un fichier supprimé"
cd "$WORK/tmp/TP_GiT"
run git pull -q origin master; run git log --oneline; run ls
run rm -f description.txt; run git status
run git checkout -- description.txt
run ls; run git status
echo "# Méthode 2 : git restore description.txt (Git >= 2.23)"
run rm -f description.txt; run git restore description.txt; run git status
cd "$WORK"

step "Étape 17 — Clone de lachgar/cc"
rm -rf cc
run git clone -q https://github.com/lachgar/cc.git; cd cc
run git remote -v; run git log --oneline --max-count=10

step "Étape 18 — Branche fr-main, commits imposés, merge"
run git branch; run git status
run git branch fr-main; run git branch
run git checkout -q fr-main; run git branch; run git status
cat > Test.java << 'EOF'
public class Test {
    public static void main(String[] args) {
    }
}
EOF
run git add Test.java; run git commit -q -m "\"Ajout méthode main\""
for n in 1 2 3; do
  sed -i "s|^    }$|        System.out.println(\"$n\");\n    }|" Test.java
  run git diff
  run git add Test.java; run git commit -q -m "\"Affiche $n\""
done
run cat Test.java
run git log --oneline --max-count=5
if command -v javac >/dev/null; then run javac Test.java; run java Test; rm -f Test.class
else echo "# javac absent : sortie attendue 1 / 2 / 3"; fi
run git checkout -q master
run "ls Test.java 2>&1 || echo '-> Test.java absent sur master'"
run git status
# --no-ff pour obtenir un vrai commit de merge (sinon fast-forward)
run git merge --no-ff -q fr-main -m "\"Merge branch 'fr-main' into master\""
run git log --graph --pretty=short --max-count=8
run git log --merges --oneline --max-count=1
run "git cat-file -p HEAD | grep ^parent   # 2 parents = commit de merge"
echo; echo "TP terminé."
