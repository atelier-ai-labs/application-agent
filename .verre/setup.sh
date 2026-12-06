#!/usr/bin/env bash
# Verre's agent workflow runs this before the agent starts, with no AI involved (atelier-hq,
# docs/mission-control/AGENTS.md, "Project checks"). The same installs as the tests workflow, so the agent can run
# the tests itself. (AA-006's fix round, 2026-12-06: nothing was installed and the agent worked blind.)
set -euo pipefail
npm ci --no-audit --no-fund
npx playwright install --with-deps chromium
