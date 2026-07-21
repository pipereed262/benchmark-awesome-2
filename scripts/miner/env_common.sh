#!/usr/bin/env bash
# Load .env (POKER44_* vars) into the environment. SOURCE this, don't execute.
# Only NON-EMPTY assignments are exported: a blank entry is skipped so the code's
# own default applies (e.g. miner.py's git-derived repo_url/commit) instead of an
# empty string overriding it and forcing an opaque manifest.
_p44_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
if [ -f "$_p44_root/.env" ]; then
  while IFS= read -r _line || [ -n "$_line" ]; do
    case "$_line" in
      ''|\#*) continue ;;          # skip blank + comment lines
      *=*) : ;;                     # only KEY=VALUE lines
      *) continue ;;
    esac
    _key="${_line%%=*}"
    _val="${_line#*=}"
    _val="${_val%\"}"; _val="${_val#\"}"   # strip surrounding double quotes
    _key="${_key// /}"
    [ -z "$_key" ] && continue
    [ -z "$_val" ] && continue      # blank value -> fall through to code default
    export "$_key=$_val"
  done < "$_p44_root/.env"
fi
