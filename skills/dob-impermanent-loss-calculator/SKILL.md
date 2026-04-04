---
name: dob-impermanent-loss-calculator
description: Static impermanent loss calculator for 50/50 constant-product LP positions.
---

Use this skill when the user wants a quick hold-vs-LP comparison for a 50/50 constant-product pool, or wants a local static calculator they can run without a hosted service.

Workflow:
1. Read `references/usage.md` first.
2. Read `references/formula.md` when you need exact math or scope boundaries.
3. If the user wants the interactive calculator locally, run `scripts/serve-local-calculator.sh` in the installed copy, or `bin/serve-local.sh` inside the repo clone.
4. If the user wants a plain folder copy of the app, run `scripts/copy-calculator.sh` in the installed copy, or `bin/copy-calculator.sh` inside the repo clone.
5. Keep limitations explicit: this is for a 50/50 `x*y=k` pool with a manual fee offset input. It does not cover concentrated liquidity, tax treatment, or execution risk.
