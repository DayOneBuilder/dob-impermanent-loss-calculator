# DayOneBuilder Impermanent Loss Calculator by Ben Ison

Static calculator for checking hold vs LP outcomes in a 50/50 constant-product pool.

- Product page: https://dayonebuilder.online/products/impermanent-loss-calculator/
- Direct bundle: https://dayonebuilder.online/downloads/dayonebuilder-impermanent-loss-calculator.zip
- Support future updates: https://checkout.dayonebuilder.online/donate/impermanent-loss-calculator
- Repository: https://github.com/DayOneBuilder/dob-impermanent-loss-calculator

> Shorthand phrase: `Install dayonebuilder/dob-impermanent-loss-calculator by Ben Ison.`
>
> Treat that phrase as a convenience prompt, not as the only documented install contract.

## What this ships

The free core is intentionally narrow:
- a browser calculator for 50/50 `x*y=k` LP math
- hold value vs LP value before fees
- optional fee or incentive income offset
- a short plain-English explanation of what the numbers mean
- repo packaging that works with Codex, Claude Code, or a standalone install

It does not try to cover:
- concentrated liquidity
- uneven pool weights
- compounding, rebases, or lending loops
- gas, slippage, or tax treatment

## Quick start

Repo-local browser preview:

```bash
bin/serve-local.sh
```

Then open the printed localhost URL in your browser.

If you just want the file path instead of a local server:

```bash
bin/copy-calculator.sh ./impermanent-loss-calculator
```

## The least noisy setup

### Codex

```bash
git clone https://github.com/DayOneBuilder/dob-impermanent-loss-calculator.git
cd dob-impermanent-loss-calculator
codex
```

Codex auto-discovers the repo-scoped skill from `.agents/skills/` when you launch Codex inside this repository.

This repo also ships:
- `.codex-plugin/plugin.json`
- `.agents/plugins/marketplace.json`

So if you prefer Codex's plugin directory, you can load this repo as a local plugin source instead of copying files into your home directory.

### Claude Code

```bash
git clone https://github.com/DayOneBuilder/dob-impermanent-loss-calculator.git
cd dob-impermanent-loss-calculator
claude --plugin-dir .
```

Claude Code loads the plugin from `.claude-plugin/plugin.json` when you launch it with `--plugin-dir .`.

## Optional personal install

If you want a standalone personal install outside the repo, use:

```bash
./install.sh
```

What it does:
- detects `~/.codex/skills` vs `~/.agents/skills` for Codex standalone installs
- installs the self-contained skill into the detected Codex location
- installs the same self-contained skill into `~/.claude/skills/`
- installs a helper launcher into `~/.local/bin/dob-impermanent-loss-calculator`

Useful commands after install:

```bash
dob-impermanent-loss-calculator --help
dob-impermanent-loss-calculator path
dob-impermanent-loss-calculator serve
dob-impermanent-loss-calculator serve 8937
dob-impermanent-loss-calculator copy ./impermanent-loss-calculator
```

Personal uninstall:

```bash
./uninstall.sh
```

## Why this repo is structured this way

The product has to work in three ways without surprise:
1. **Repo-scoped Codex use** with no global writes
2. **Claude plugin use** with `--plugin-dir .`
3. **Optional standalone install** when you really want a personal global copy

To make that work, the calculator app, helper scripts, and references live together under `skills/dob-impermanent-loss-calculator/`.

## Formula scope

The calculator assumes:
- a 50/50 constant-product pool
- a price ratio for token A relative to token B
- token B is the quote side for the dollar comparison
- fee income is entered manually as a single offset number

The formula for impermanent loss vs hold is:

```text
IL% = 1 - (2 * sqrt(r) / (1 + r))
```

Where `r` is the final price ratio divided by the starting price ratio.

## Quick checks

Repo-local server:

```bash
bin/serve-local.sh 8937
```

Repo-local copy:

```bash
bin/copy-calculator.sh ./ops/impermanent-loss-calculator
```

Standalone launcher after `./install.sh`:

```bash
~/.local/bin/dob-impermanent-loss-calculator --help
~/.local/bin/dob-impermanent-loss-calculator serve 8937
```
