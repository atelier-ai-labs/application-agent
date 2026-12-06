#!/usr/bin/env bash
# The same checks as CI's tests workflow: typecheck and unit tests. The agent runs it while it works; the workflow
# runs the base branch's copy afterwards and puts the result in the pull request. Runs every check, then fails if
# any did.
set -uo pipefail
failed=()
npx tsc -b || failed+=("typecheck")
npx vitest run || failed+=("unit tests")
if [ ${#failed[@]} -gt 0 ]; then echo "Failed: ${failed[*]}"; exit 1; fi
echo "All checks passed."
