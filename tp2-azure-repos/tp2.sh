#!/usr/bin/env bash
# TP 2 - Azure Repos : déroule toute la partie Git de l'énoncé, jusqu'à la pull request.
# Usage (Git Bash) : bash tp2.sh <URL de clonage du dépôt Azure> [dossier de travail]
# Le dépôt doit être neuf et contenir le README et le .gitignore créés par Azure.
set -euo pipefail

URL=${1:?Usage : bash tp2.sh <URL de clonage> [dossier]}
DOSSIER=${2:-tp2-azure}
[ ! -e "$DOSSIER" ] || { echo "Le dossier $DOSSIER existe déjà."; exit 1; }
git config user.name >/dev/null && git config user.email >/dev/null || {
  echo "Configurer d'abord git config --global user.name et user.email."; exit 1; }

etape() { printf '\n=== %s ===\n' "$*"; }
g() { printf '$ git %s\n' "$*"; git "$@"; }

# programme <fichier> <lignes d'aide...>
programme() {
  local f=$1; shift
  {
    printf 'using System;\n\nnamespace MyConsole\n{\n    class Program\n    {\n'
    printf '        static void Main(string[] args)\n        {\n'
    printf '            Console.WriteLine("Hello World!");\n'
    local l; for l in "$@"; do printf '            Console.WriteLine("%s");\n' "$l"; done
    printf '            Console.ReadKey();\n        }\n    }\n}\n'
  } > "$f"
}
USAGE="usage: app_name [options] required_input"
OPT="  options:"
A="    -a, --argument    Does something"
B="    -b required       Does something with required"
C="    -c, --command     Does something else"
D="    -d [item1 item2]  Does something with a list"

mkdir -p "$DOSSIER"; cd "$DOSSIER"

etape "1. Cloner le dépôt"
g clone "$URL" moi
cd moi
PRINCIPALE=$(git branch --show-current)
git rev-parse --verify -q HEAD >/dev/null || { echo "Dépôt vide : cocher « Add a README » à la création."; exit 1; }
if git ls-remote --exit-code --heads origin develop >/dev/null; then
  echo "La branche develop existe déjà : utiliser un dépôt neuf."; exit 1
fi

etape "2. Ajouter test.txt, committer, pousser"
echo "Mon test" > test.txt
g status --short
g add test.txt
g commit -m "mon premier commit"
g push origin "$PRINCIPALE"

etape "3. Créer develop et y ajouter develop.txt"
g switch -c develop
echo "Hello" > develop.txt
g add develop.txt
g commit -m "Mon second commit"
echo "Le premier push sans -u échoue : le serveur ne connaît pas encore la branche (étape 14)."
g -c push.default=simple -c push.autoSetupRemote=false push || true
g push -u origin develop

etape "4. Créer features/login et la fusionner dans develop"
g switch -c features/login
echo "Page de connexion" > login.txt
g add login.txt
g commit -m "Ajout de login"
g push -u origin features/login
g switch develop
g merge --no-ff -m "Fusion de features/login dans develop" features/login
g push
g log --oneline --graph --all

etape "5. Projet console de départ sur develop"
mkdir -p MyConsole
cat > MyConsole/MyConsole.csproj <<'X'
<Project Sdk="Microsoft.NET.Sdk">
  <PropertyGroup>
    <OutputType>Exe</OutputType>
    <TargetFramework>net10.0</TargetFramework>
  </PropertyGroup>
</Project>
X
programme MyConsole/Program.cs
g add MyConsole
g commit -m "Ajout du projet MyConsole"
g push

etape "6. Créer et publier feature/addhelp"
g pull
g switch -c feature/addhelp
g push -u origin feature/addhelp
programme MyConsole/Program.cs "$USAGE" "$OPT" "$A" "$B" "$C" "$D"
g commit -am "Add new Help documentation"
programme MyConsole/Program.cs "$USAGE" "$OPT" "$A" "$B"
g commit -am "Fix Correction of Help documentation"
g push

etape "7. Un second clone joue le collègue et modifie develop"
cd ..
g clone -q -b develop "$URL" collegue
cd collegue
programme MyConsole/Program.cs "usage: app_name [options]"
g commit -am "Sample of Help documentation"
g push
cd ../moi

etape "8. Fusionner origin/develop : conflit attendu"
g fetch
if g merge origin/develop; then echo "Pas de conflit : inattendu."; exit 1; fi
g status --short
cat MyConsole/Program.cs

etape "9. Résoudre en gardant l'aide complète, puis recommitter"
programme MyConsole/Program.cs "$USAGE" "$OPT" "$A" "$B"
if grep -nE '^(<<<<<<<|=======|>>>>>>>)' MyConsole/Program.cs; then exit 1; fi
g add MyConsole/Program.cs
g commit -m "Merge origin/develop dans feature/addhelp"
g push

etape "10. Historique final"
g log --oneline --graph --all
g diff --stat origin/develop...origin/feature/addhelp
echo
echo "Reste à faire dans Azure DevOps : la pull request feature/addhelp vers develop."
