#!/usr/bin/env bash
# Prints a Markdown report of open issues, open pull requests and recent workflow runs.
#
# Usage: scripts/report.sh [OWNER/REPO] [--days N] [--org ORG]
#   OWNER/REPO  defaults to $GITHUB_REPOSITORY, then to the "origin" remote
#   --days N    how far back to look at workflow runs (default 30)
#   --org ORG   also try the organization audit log (needs an organization owner token,
#               and GitHub Enterprise Cloud for the API); reports "not available" otherwise
#
# Needs: gh (logged in, or GH_TOKEN set), jq and GNU date (Linux, GitHub Actions, Git Bash).
# Environment: MAX_RETRIES (default 4), MAX_WAIT seconds per wait (default 900),
#              GH (command to run instead of "gh", used by the tests).
set -euo pipefail

GH=${GH:-gh}
MAX_RETRIES=${MAX_RETRIES:-4}
MAX_WAIT=${MAX_WAIT:-900}
DAYS=30
ORG=""
REPO="${GITHUB_REPOSITORY:-}"

while (( $# )); do
  case "$1" in
    --days) DAYS="$2"; shift 2 ;;
    --org)  ORG="$2"; shift 2 ;;
    -h|--help) sed -n '2,12p' "$0"; exit 0 ;;
    *)      REPO="$1"; shift ;;
  esac
done
if [[ -z "$REPO" ]]; then
  REPO=$(git config --get remote.origin.url | sed -E 's#(git@github.com:|https://github.com/)##; s#\.git$##')
fi
[[ "$REPO" == */* ]] || { echo "Cannot work out OWNER/REPO; pass it as an argument." >&2; exit 2; }

# How long to wait after a rate limit error.
# - Primary limit used up: wait until the reset time (x-ratelimit-reset).
# - Otherwise (secondary limit): at least a minute, doubling for each retry.
# GET /rate_limit does not count against the limit, so it is safe to call here.
wait_seconds() {
  local attempt=$1 remaining reset now
  if read -r remaining reset < <("$GH" api rate_limit --jq '.resources.core | "\(.remaining) \(.reset)"' 2>/dev/null); then
    if [[ "$remaining" == 0 ]]; then
      now=$(date +%s)
      echo $(( reset > now ? reset - now + 1 : 1 ))
      return
    fi
  fi
  echo $(( 60 * (2 ** attempt) ))
}

# gh api with retries on rate limit errors. Any other error is returned at once.
api() {
  local attempt=0 out err_file secs
  err_file=$(mktemp)
  while true; do
    if out=$("$GH" api "$@" 2>"$err_file"); then
      rm -f "$err_file"; printf '%s\n' "$out"; return 0
    fi
    if grep -qiE 'rate limit|HTTP 429|abuse detection' "$err_file" && (( attempt < MAX_RETRIES )); then
      secs=$(wait_seconds "$attempt")
      if (( secs > MAX_WAIT )); then
        echo "Rate limited for ${secs}s, longer than MAX_WAIT=${MAX_WAIT}s. Giving up." >&2
        rm -f "$err_file"; return 1
      fi
      echo "Rate limited. Waiting ${secs}s (retry $((attempt + 1)) of ${MAX_RETRIES})..." >&2
      sleep "$secs"; attempt=$((attempt + 1))
    else
      cat "$err_file" >&2; rm -f "$err_file"; return 1
    fi
  done
}

since=$(date -u -d "-${DAYS} days" +%Y-%m-%d)
echo "# Report for ${REPO}"
echo "Generated $(date -u +'%Y-%m-%d %H:%M UTC'). Workflow runs since ${since}."

# --- Issues (the issues endpoint also returns pull requests, so filter them out) ---
issues=$(api -X GET "repos/${REPO}/issues" -f state=open -f per_page=100 --paginate \
  --jq '.[] | select(.pull_request == null) | {number, title, created_at, labels: [.labels[].name]}' | jq -s '.')
echo
echo "## Open issues: $(jq length <<<"$issues")"
jq -r '[.[].labels[]] | group_by(.) | map({l: .[0], c: length}) | sort_by(-.c)
       | if length == 0 then "No labels used." else ("| Label | Issues |", "| --- | ---: |", (.[] | "| \(.l) | \(.c) |")) end' <<<"$issues"
jq -r 'sort_by(.created_at) | .[:5] | if length > 0 then "", "Oldest:", (.[] | "- #\(.number) \(.title) (\(.created_at[:10]))") else empty end' <<<"$issues"

# --- Pull requests ---
prs=$(api -X GET "repos/${REPO}/pulls" -f state=open -f per_page=100 --paginate \
  --jq '.[] | {number, title, draft, created_at}' | jq -s '.')
echo
echo "## Open pull requests: $(jq length <<<"$prs") ($(jq '[.[] | select(.draft)] | length' <<<"$prs") drafts)"
jq -r 'sort_by(.created_at) | .[:5] | if length > 0 then "Oldest:", (.[] | "- #\(.number) \(.title) (\(.created_at[:10]))") else empty end' <<<"$prs"

# --- Workflow runs (a single query returns at most 1,000 runs) ---
runs=$(api -X GET "repos/${REPO}/actions/runs" -f per_page=100 -f created=">=${since}" --paginate \
  --jq '.workflow_runs[] | {name, conclusion, status, secs: ((.updated_at | fromdate) - (.run_started_at | fromdate))}' | jq -s '.')
echo
echo "## Workflow runs, last ${DAYS} days: $(jq length <<<"$runs")"
jq -r 'group_by(.name) | map({n: .[0].name, total: length,
         failed: ([.[] | select(.conclusion == "failure")] | length),
         avg: ((map(.secs) | add) / length | round)}) | sort_by(-.total)
       | if length == 0 then "No runs." else ("| Workflow | Runs | Failed | Average duration (s, approx.) |", "| --- | ---: | ---: | ---: |",
         (.[] | "| \(.n) | \(.total) | \(.failed) | \(.avg) |")) end' <<<"$runs"

# --- Organization audit log: optional, and needs more than repository access ---
if [[ -n "$ORG" ]]; then
  echo
  echo "## Organization audit log: ${ORG}"
  if log=$(api -X GET "orgs/${ORG}/audit-log" -f per_page=100 -f phrase="created:>=${since}" 2>/dev/null); then
    jq -r 'group_by(.action) | map({a: .[0].action, c: length}) | sort_by(-.c) | .[:10]
           | ("First page only. Most common actions:", (.[] | "- \(.a): \(.c)"))' <<<"$log"
  else
    echo "Not available. The audit log needs an organization owner, and the API needs GitHub Enterprise Cloud."
  fi
fi

echo
remaining=$("$GH" api rate_limit --jq '.resources.core | "\(.remaining) of \(.limit)"' 2>/dev/null || echo "unknown")
echo "_API requests left in this hour: ${remaining}._"
