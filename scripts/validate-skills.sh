#!/usr/bin/env bash
set -euo pipefail

# Runs the offline skill lint, docs link checks, and script suites.
REPO="$(cd "$(dirname "$0")/.." && pwd)"
cd "$REPO"

if ! command -v ruby >/dev/null 2>&1; then
  echo "error [tool/dependency]: Ruby with Psych is required for skill linting." >&2
  exit 2
fi
ruby scripts/lint-skills.rb

fail=0
err() {
  echo "error: $1" >&2
  fail=1
}

for reference in PHASE-BOUNDARIES.md SKILL-SELECTION.md; do
  [ -f "skills/next/references/$reference" ] || err "skills/next/references/$reference must be co-installed with next"
done

if [ -d docs ]; then
  while IFS= read -r line; do
    doc="${line%%:*}"
    target="$(printf '%s\n' "${line#*:}" | sed -E 's/^\]\(\.\///; s/\)$//')"
    # A relative link resolves against the directory of the file that carries
    # it, not against docs/ — otherwise every cross-link inside docs/adr/ is
    # reported missing.
    [ -f "$(dirname "$doc")/$target" ] || err "$doc links to missing $(dirname "$doc")/$target"
  done < <(grep -roE '\]\(\./[a-z0-9.-]+\.md\)' docs | sort -u)
fi

chain_hook=".github/hooks/git-loopy-chain.json"
if [ -e "$chain_hook" ]; then
  if ! python3 scripts/validate-chain-hook.py "$chain_hook"; then
    err "$chain_hook is not a valid git-loopy chain hook"
  fi
fi

python3 scripts/test-lint-skills.py || fail=1
scripts/test-chain.sh || fail=1
python3 scripts/test-chain-entry.py || fail=1
bash scripts/test-sweep.sh || fail=1
python3 scripts/test-target-holders.py || fail=1
bash scripts/test-link-skills.sh || fail=1
bash scripts/test-chain-hook.sh || fail=1
bash scripts/test-hook-log.sh || fail=1
bash scripts/test-review-clean-record.sh || fail=1
bash scripts/test-handoff.sh || fail=1
python3 scripts/test-next-runtime.py || fail=1
python3 scripts/test-next-guidance.py || fail=1
python3 scripts/test-plan-handoff.py || fail=1
python3 scripts/test-planning-guidance.py || fail=1
python3 scripts/test-to-handoff.py || fail=1
python3 scripts/test-set-task-models.py || fail=1
python3 scripts/test-model-scorecard.py || fail=1
python3 scripts/validate-profile-roles.py || fail=1
python3 scripts/test-profile-roles.py || fail=1
python3 scripts/test-next-sessions.py || fail=1
python3 scripts/test-upstream-sync.py || fail=1
python3 scripts/test-load-guidance.py || fail=1
python3 scripts/test-implement-spec.py || fail=1
python3 scripts/test-skill-sync.py || fail=1
python3 scripts/test-pr-guidance.py || fail=1
python3 scripts/test-chief-of-staff.py || fail=1
python3 scripts/test-retro.py || fail=1
exit "$fail"
