#!/usr/bin/env bash
# Pagination QA matrix for the projects collection (0/1/6/7/12/13 docs per language).
# Usage: scripts/test-pagination.sh
# Creates throwaway probe dossiers to hit each scenario, records outcomes, cleans up.

set -euo pipefail
cd "$(dirname "$0")/.."

PROBE_IDS=()

make_probe() { # $1 = n, $2 = locale/lang dir prefix
  local n="$1" local dir="_projects"
  [ "$2" = "en" ] && dir="_projects/en"
  local prefix="/probe-$n"
  [ "$2" = "en" ] && prefix="/en/probe-$n"
  cat > "$dir/probe-$n.md" << EOF
---
layout: none
lang: $2
locale: $2
title: Probe $n
summary: Throwaway probe dossier for pagination QA.
category: developer-tooling
priority: $((20 - n))
permalink: $prefix-$n/
published: true
---

Probe body.
EOF
  PROBE_IDS+=("probe-$n")
}

clean_probes() {
  rm -f _projects/probe-*.md _projects/en/probe-*.md
}

scenario() { # $1 = target published count per language (0..13)
  local target="$1"
  clean_probes
  local real_es=$(grep -l '^published: true' _projects/*.md 2>/dev/null | wc -l)
  local need=$(( target - real_es ))
  if [ "$need" -gt 0 ]; then
    for n in $(seq 1 "$need"); do make_probe "$n" es; make_probe "$n" en; done
  elif [ "$need" -lt 0 ]; then
    echo "scenario $target: cannot reduce below real count ($real_es) without mutating content" >&2
    return
  fi
  rm -rf _site .jekyll-cache
  bundle exec jekyll build >/dev/null 2>&1

  local es_pages=$(find _site/proyectos -name 'index.html' -path '*pagina*' | wc -l)
  local en_pages=$(find _site/en/projects -name 'index.html' -path '*page*' | wc -l)
  local es_cards=$(grep -c 'project-card' _site/proyectos/index.html || true)
  local en_cards=$(grep -c 'project-card' _site/en/projects/index.html || true)
  local es_nav=$(grep -c 'pagination-current' _site/proyectos/index.html || true)
  local en_nav=$(grep -c 'pagination-current' _site/en/projects/index.html || true)
  local es_empty=$(grep -c 'Catálogo en preparación' _site/proyectos/index.html || true)
  local en_empty=$(grep -c 'Catalog in preparation' _site/en/projects/index.html || true)
  local probe_leak=$(find _site -path '*probe-*' | wc -l)
  printf "scenario %2s | pages es:%s en:%s | cards es:%s en:%s | nav es:%s en:%s | empty es:%s en:%s | probe-routes:%s\n" \
    "$target" "$es_pages" "$en_pages" "$es_cards" "$en_cards" "$es_nav" "$en_nav" "$es_empty" "$en_empty" "$probe_leak"
}

for n in 0 1 6 7 12 13; do scenario "$n"; done

# Draft exclusion check: a published:false probe must not appear in index nor output
clean_probes
make_probe 99 es
make_probe 99 en
sed -i 's/^published: true/published: false/' _projects/probe-99.md _projects/en/probe-99.md
rm -rf _site .jekyll-cache
bundle exec jekyll build >/dev/null 2>&1
draft_in_index=$(grep -c 'Probe 99' _site/proyectos/index.html || true)
draft_route=$(find _site -path '*probe-99*' | wc -l)
printf "draft probe  | in-index:%s | route:%s (expect 0/0)\n" "$draft_in_index" "$draft_route"

clean_probes
rm -rf _site .jekyll-cache
bundle exec jekyll build >/dev/null 2>&1
echo "restored clean state"
