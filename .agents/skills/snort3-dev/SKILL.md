---
name: snort3-dev
description: >-
  Guides writing and validating Snort 3 Lua configurations (config/snort.lua),
  Snort 3 local detection rules (rules/local.rules), and Ubuntu 24.04 LTS
  deployment scripts (scripts/*.sh). Use when editing Snort config, writing
  or tuning rules, or updating installation and run scripts.
---

# Snort 3 Development & Configuration Standards

All technical work in `ATTT` targets **Snort 3 + LibDAQ 3 on Ubuntu 24.04 LTS**.

## 1. Snort 3 Only (No Snort 2 Carryover)

- Use official Snort 3 documentation (`docs.snort.org`) and Snort 3 Lua configuration (`config/snort.lua`).
- Do **not** copy Snort 2 `snort.conf` syntax, legacy preprocessors, or deprecated rule options into Snort 3.
- Prefer Snort 3 inspectors (`http_inspect`, `stream`, `wizard`, `port_scan`, etc.) and Snort 3 loggers (`alert_fast`, `alert_json`).

## 2. Rule Authoring (`rules/local.rules`)

- Standard Snort 3 rule format:
  ```text
  action protocol src_ip src_port -> dst_ip dst_port (msg:"..."; sid:1000xxx; rev:1;)
  ```
- Reserve `sid` values starting from `1000001` and keep every `sid` unique.
- Increment `rev` whenever an existing rule is modified.
- Add a brief comment above each rule or rule group describing what traffic it detects and the expected trigger condition.
- Keep `rules/local.rules` synced with explanations in `docs/rules.md`.

## 3. Configuration (`config/snort.lua`)

- Define network variables clearly (`HOME_NET`, `EXTERNAL_NET`) for the isolated lab subnet.
- Enable `alert_fast` and/or `alert_json` as agreed by the team.
- Document exact installed versions of Snort 3 and LibDAQ 3 in `docs/setup.md`.

## 4. Shell Scripts (`scripts/*.sh`)

- Start scripts with:
  ```bash
  #!/usr/bin/env bash
  set -euo pipefail
  ```
- Use relative paths resolved from `PROJECT_ROOT` so any team member can run scripts from any working directory.
- Keep scripts idempotent and well-commented in Vietnamese or English consistently.

## 5. Verification

Before committing rule or config changes, validate syntax on the Ubuntu lab VM:
```bash
bash scripts/configure.sh
# Equivalent to: snort -c config/snort.lua -T
```
Confirm exit code `0` and zero syntax/fatal errors before opening a Pull Request.
