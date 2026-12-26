---
name: lab-testing
description: >-
  Standardizes intrusion detection testing in the isolated lab environment,
  including benign and attack traffic scenarios, PCAP replay, log collection
  (alert_fast/alert_json), and evidence-based result analysis. Use when creating
  test cases, running Snort 3 experiments, or documenting test results.
---

# ATTT Lab Testing & Evidence Standards

All experiments in `ATTT` must be reproducible, isolated, and backed by real logs.

## 1. Environment Safety

- Run all traffic generation and attack simulations **only inside the isolated VMware lab network**.
- Never capture or commit real external/production network traffic or personally identifiable data.

## 2. Test Scenario Design (`tests/README.md`)

For every test scenario, document:
1. **Scenario ID & Name** (e.g., `TC-01: ICMP Ping Detection`).
2. **Traffic Type**: Normal (benign) or Rule-matching (attack/probe).
3. **Command / PCAP used** (store reusable captures in `tests/pcap/` if small).
4. **Expected Result**: Expected `sid`, alert `msg`, or no alert for benign traffic.
5. **Actual Result**: Observed alert/log output and pass/fail status.

## 3. Running Snort 3 Tests

- **Live interface mode:**
  ```bash
  bash scripts/run.sh <interface>
  ```
- **Offline PCAP replay mode:**
  ```bash
  snort -c config/snort.lua -r tests/pcap/<sample>.pcap -A alert_fast -l results/logs
  ```

## 4. Collecting Evidence & Reporting Results

- **Never fabricate logs or metrics.** Every reported detection must correspond to real Snort 3 output.
- Save curated evidence logs/summaries in `results/logs/` (note `.gitignore` excludes raw `*.log`/`*.txt`/`*.json` by default; keep only clean, approved evidence or document in `results/summary.md`).
- Save clear, legible screenshots in `results/screenshots/` with descriptive names (e.g., `tc01_icmp_alert.png`).
- Upload demo videos to the team Google Drive folder — **do not commit video files to Git**.
- Classify results accurately in `docs/testing.md` / `results/summary.md`:
  - **True Positive (TP)**: Attack/probe traffic correctly alerted.
  - **False Positive (FP)**: Benign traffic wrongly alerted.
  - **False Negative (FN)**: Expected rule-matching traffic missed.
- Coordinate with Thế Anh (`feature/rules`) to tune rules when FP/FN occurs, and with Tú (`feature/setup`) for environment issues.
