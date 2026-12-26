---
name: git-workflow
description: >-
  Enforces the ATTT team Git and GitHub workflow: feature branch rules,
  bilingual commit messages (English first, Vietnamese second), multilingual
  README synchronization, and Pull Request preparation. Use whenever creating
  branches, committing, editing README files, or opening/reviewing PRs.
---

# ATTT Git & GitHub Workflow

Follow these rules strictly on every Git operation in the `ATTT` repository.

## 1. Branching Strategy

Never push directly to `main`. Work on the assigned feature branch:

| Branch | Owner | Scope |
|---|---|---|
| `feature/rules` | Thế Anh | Snort 3 ruleset (`rules/local.rules`, `docs/rules.md`) |
| `feature/setup` | Tú | Config & scripts (`config/snort.lua`, `scripts/*`, `docs/setup.md`) |
| `feature/testing` | Tuấn | Test scenarios & results (`tests/*`, `results/*`, `docs/testing.md`) |

Before starting work:
```bash
git fetch origin
git checkout <feature-branch>
git pull origin <feature-branch>
```

## 2. Bilingual Commit Messages (Required)

Every commit message must include **both English and Vietnamese**, with **English first**:

```text
<type>: <English summary> / <Tóm tắt tiếng Việt>
```

Allowed `<type>`: `feat`, `fix`, `docs`, `chore`, `refactor`, `test`.

Examples:
- `feat: add ICMP and SYN scan rules to local.rules / thêm luật phát hiện ICMP và quét SYN vào local.rules`
- `docs: update Ubuntu 24.04 setup steps / cập nhật hướng dẫn cài đặt trên Ubuntu 24.04`

## 3. Multilingual README Sync (Required)

Whenever any README is modified, update **all 3 files together** so content, links, and structure stay identical:
- `readme.md` (Vietnamese)
- `readme.en.md` (English)
- `readme.ja.md` (Japanese)

## 4. Pre-Commit Safety Checklist

Before committing, run `git status` and `git diff --staged` to verify:
- No passwords, API keys, personal info, or real production network captures are staged.
- No VM images (`.vmdk`, `.ova`, `.iso`), large installers, or demo videos (`.mp4`, `.mkv`) are staged (upload those to Google Drive instead).
- All changed scripts/configs are reproducible by other team members.

## 5. Pull Request Workflow

1. Push the feature branch to `origin`.
2. Open a Pull Request targeting `main` using `.github/PULL_REQUEST_TEMPLATE.md`.
3. Link any related GitHub Issues (`Closes #<id>`).
4. Wait for review and merge by the repository maintainer (Thế Anh).
