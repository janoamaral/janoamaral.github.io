#!/usr/bin/env bash
# analyze-stargazers.sh — Análisis de stargazers para la franja de empresas de la home.
#
# Recorre una lista EXPLÍCITA de repositorios originales del autor (creados por
# janoamaral o bajo la organización Lógico) y vuelca login + company declarada
# de cada perfil público que dio ★, con el repo de proveniencia por línea.
#
# Reglas de integridad:
#   - El universo es estático y curado a mano: NO hay autodescubrimiento.
#     `fork=false` no distingue copias subidas como repo nuevo, así que antes de
#     agregar un repo a REPOS verificá manualmente que es una creación propia.
#   - El script valida cada entrada (existe, accesible, fork=false) y falla si
#     alguna es un fork: una ★ sobre un fork ajeno jamás debe generar atribución.
#
# Requisitos: `gh` autenticado (`gh auth login`), `jq`. Tooling de desarrollo:
# no forma parte del build del sitio ni se publica en _site (ver exclude de
# _config.yml).
#
# Salida (TSV): repo <TAB> login <TAB> company
# Uso sugerido para re-curar _data/stargazer_companies.yml:
#   scripts/analyze-stargazers.sh | sort -u > stargazers.tsv
#   cut -f3 stargazers.tsv | sort | uniq -c | sort -rn   # conteo por empresa
set -euo pipefail

REPOS=(
  "janoamaral/tokyo-night-tmux"
  "janoamaral/Xresources-themes"
  "janoamaral/ENIAC-dev-environment"
  "janoamaral/sparkle-cli"
  "logico/typewriter"
  "logico/vestacp-nodejs"
  "logico/typewriter-vim"
)

command -v gh >/dev/null 2>&1 || { echo "ERROR: se requiere gh CLI autenticado" >&2; exit 1; }
command -v jq >/dev/null 2>&1 || { echo "ERROR: se requiere jq" >&2; exit 1; }
gh auth status >/dev/null 2>&1 || { echo "ERROR: gh no autenticado (gh auth login)" >&2; exit 1; }

# Validación anti-fork: cada repo del universo debe existir, ser accesible y NO ser fork.
for repo in "${REPOS[@]}"; do
  if ! gh api "repos/${repo}" >/dev/null 2>&1; then
    echo "ERROR: ${repo} no existe o no es accesible con el token actual" >&2
    exit 1
  fi
  if gh api "repos/${repo}" --jq '.fork' | grep -qx 'true'; then
    echo "ERROR: ${repo} es un fork — una estrella sobre un fork ajeno no es atribución del autor. QUITALO de REPOS." >&2
    exit 1
  fi
done

QUERY='query($owner: String!, $name: String!, $cursor: String) {
  repository(owner: $owner, name: $name) {
    stargazers(first: 100, after: $cursor) {
      pageInfo { hasNextPage endCursor }
      edges { node { login company } }
    }
  }
}'

for repo in "${REPOS[@]}"; do
  owner="${repo%%/*}"
  name="${repo##*/}"
  cursor=""
  hasnext=true
  while $hasnext; do
    resp=$(gh api graphql -f owner="$owner" -f name="$name" -f cursor="$cursor" -f query="$QUERY")
    echo "$resp" | jq -r --arg repo "$repo" \
      '.data.repository.stargazers.edges[].node
       | select(.company != null and .company != "")
       | [$repo, .login, .company] | @tsv'
    hasnext=$(echo "$resp" | jq '.data.repository.stargazers.pageInfo.hasNextPage')
    [ "$hasnext" = "true" ] || hasnext=false
    cursor=$(echo "$resp" | jq -r '.data.repository.stargazers.pageInfo.endCursor')
  done
done
