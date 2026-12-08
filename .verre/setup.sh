#!/usr/bin/env bash
# Verre's agent workflow runs this before the agent starts, with no AI involved (atelier-hq,
# docs/mission-control/AGENTS.md, "Project checks"). The same installs as the tests workflow, so the agent can run
# the tests itself. (AA-006's fix round, 2026-12-06: nothing was installed and the agent worked blind.)
set -euo pipefail
npm ci --no-audit --no-fund
# Chromium's system libraries need root. GitHub's cloud runners allow sudo; the owner's PC runner (verre-runner)
# doesn't, and has them installed already, so there only the browser is downloaded. (AA-016, 2026-12-08: the
# Gemini run failed here on "sudo: I'm sorry verre-runner".)
if sudo -n true 2>/dev/null; then
  npx playwright install --with-deps chromium
else
  npx playwright install chromium
fi
