# TEAM TASK ALLOCATION

🌐 **Language / Ngôn ngữ / 言語:** [Tiếng Việt](readme.md) | **English** | [日本語](readme.ja.md)

**Topic:** Study of an Intrusion Detection System based on Snort 3.

**Team Leader:** Cao Duy Thế Anh.

## 1. Overall Allocation

| Member | Primary Responsibilities | Additional Responsibilities |
|---|---|---|
| **Cao Duy Thế Anh (Team Leader)** | Research detection mechanisms, build Snort 3 ruleset | Coordination, GitHub management, system integration, final report compilation |
| **Đức Anh** | Overview and theoretical foundation of Intrusion Detection Systems | Slide compilation |
| **Nhi** | Architecture and working principles of Snort 3 | Applications, advantages, limitations, and future directions |
| **Tú** | Lab topology design, Snort 3 installation and configuration | Deployment scripts and documentation |
| **Tuấn** | Intrusion detection experiments | Result analysis, demo video recording |

## 2. Detailed Allocation

### Cao Duy Thế Anh – Team Leader, Detection Mechanisms & Snort 3 Rules

- Study Rule Header and Rule Option structures.
- Analyze signature-based and rule-based detection mechanisms.
- Study rule types and keywords in Snort 3.
- Research rule syntax changes in Snort 3.
- Build the experimental ruleset (`local.rules`).
- Test and tune the rules.
- Initialize and manage the GitHub repository.
- Review Pull Requests, integrate source code, and manage versions.
- Support deployment and troubleshoot technical issues.
- Coordinate and track team progress.
- Compile and review the final report.

**Deliverables:**
- Report and slides on detection mechanisms and Snort 3 rule structure.
- Experimental ruleset.
- Complete GitHub repository.
- Consolidated team report.

### Đức Anh – Overview & Theoretical Foundation

- Present the current state of cybersecurity.
- Research network intrusion threats.
- Present the concepts of IDS and IPS.
- Distinguish between NIDS and HIDS.
- Present intrusion detection methods.
- Study the components of an IDS.
- Compile and standardize the team's slide deck format.

**Deliverables:**
- Report and slides on overview and theoretical foundation.
- Consolidated team slide deck.

### Nhi – Snort 3 Architecture & Working Principles

- Introduce Snort and Snort 3.
- Present operating modes.
- Research the architecture and core components of Snort 3:
  - Data Acquisition (DAQ).
  - Packet Codecs.
  - Inspectors.
  - Detection Engine.
  - Loggers.
- Study multithreading processing mechanisms.
- Study Lua-based configuration mechanisms.
- Build architecture and packet processing flow diagrams.
- Analyze advantages, limitations, and applications of Snort 3.
- Present challenges and future development directions.

**Deliverables:**
- Report and slides on Snort 3 architecture, working principles, and applications.
- Architecture and packet processing flow diagrams.

### Tú – System Deployment & Configuration

- Design an isolated experimental network topology.
- Set up Ubuntu virtual machine environments.
- Configure network connectivity between machines in the lab environment.
- Install Snort 3 and LibDAQ 3.
- Configure Snort 3 via `snort.lua`.
- Integrate the ruleset built by Thế Anh.
- Configure logging and alerting systems.
- Write installation, configuration, and execution scripts.
- Verify system configuration and operation.
- Document the installation and deployment process.
- Write deployment documentation on GitHub.

**Deliverables:**
- Report and slides on the deployment process.
- Experimental environment.
- Network topology diagram.
- Configuration files and deployment scripts.
- Installation and user guide documentation.

### Tuấn – Experiments & Result Analysis

- Design test scenarios in the lab environment.
- Define expected results for each scenario.
- Generate network traffic for experiments.
- Test normal traffic and traffic matching detection rules.
- Verify Snort 3 detection capabilities.
- Collect alerts and logs.
- Compare actual results against expected results.
- Analyze true positives, false positives, and false negatives within the test scope.
- Coordinate with Thế Anh to tune rules.
- Coordinate with Tú to resolve lab environment issues.
- Store test scenarios and results on GitHub.
- Capture screenshots and record demo videos.
- Write experimental conclusions.

**Deliverables:**
- Report and slides on experiments.
- Test scenarios.
- Summary table of experimental results.
- Logs, evidence screenshots, and demo video.

## 3. Collaboration Workflow

### Phase 1 – Preparation

- Thế Anh: Finalize technical approach, initialize GitHub repository.
- Đức Anh: Research overview and theoretical foundation.
- Nhi: Research Snort 3 architecture and working principles.
- Tú: Prepare deployment environment.
- Tuấn: Prepare test scenarios.

### Phase 2 – Parallel Implementation

- Thế Anh builds the Snort 3 ruleset.
- Tú installs, configures, and writes deployment scripts.
- Tuấn builds test scenarios and defines expected results.
- Đức Anh and Nhi complete theoretical content.

### Phase 3 – Integration & Experimentation

- Thế Anh and Tú integrate the ruleset into the system.
- Tuấn executes the test scenarios.
- Thế Anh, Tú, and Tuấn collaborate to analyze results, fix bugs, and tune the system.
- Store experimental results on GitHub.
- Finalize and release experimental version `v1.0.0`.

### Phase 4 – Finalization

- Each member finalizes their own report section and slides.
- Thế Anh compiles and reviews the report.
- Đức Anh compiles and standardizes the slide deck.
- Tuấn finalizes the demo video.
- The entire team verifies consistency across the report, slides, source code, and experimental results.

## 4. General Working Principles

- Each member writes the report and slides for their assigned section using the shared template.
- Research content must have clear references.
- Prioritize official Snort 3 documentation for technical content.
- Do not blindly apply Snort 2 architecture, configuration, or installation instructions to Snort 3.
- Collaborate closely during experimentation via GitHub.
- All testing activities must only be conducted in a controlled lab environment.
- Experimental results must have real evidence; do not fabricate data.
- Each member is responsible for explaining the content they implemented.
- Proactively update progress and notify the team when encountering difficulties.

## 5. Report & Slide Templates

- **Report template:** [HUST Project Report Template](https://docs.google.com/document/d/1JDUE5Kima3DLZJdCL-pFhql79XD1H6R4n0R3FZappww/edit?usp=sharing).
- **Slide template:** [HUST RED 16:9](https://drive.google.com/drive/folders/1MdJ8yQPnWldjwvqQQoQDCW8Ktmahh-Dg?usp=sharing).
- **Authoring tools:** Microsoft Word and Microsoft PowerPoint.
- **Document storage:** [Google Drive](https://drive.google.com/drive/folders/1Ow5CRKc_P680P8JNm1F3N2dCMsy7FO7X?usp=drive_link).
- **Report compilation:** Cao Duy Thế Anh.
- **Slide compilation:** Đức Anh.

## 6. Standardized Technical Environment

| Component | Implementation |
|---|---|
| Intrusion Detection System | Snort 3 |
| Operating System | Ubuntu 24.04 LTS |
| Virtualization Software | VMware |
| Packet Acquisition Library | LibDAQ 3 |
| Configuration File | `snort.lua` |
| Custom Rules File | `local.rules` |
| Alert Formats | `alert_fast`, `alert_json` |
| Code Editor | Visual Studio Code |
| Version Control | Git |
| Source Code Hosting | GitHub Private Repository |
| Document Management | [Google Drive](https://drive.google.com/drive/folders/1Ow5CRKc_P680P8JNm1F3N2dCMsy7FO7X?usp=drive_link) |
| Testing Environment | Isolated lab network |

The exact versions of Snort 3 and LibDAQ 3 are finalized after verifying actual installation compatibility and documented in the deployment guide.

## 7. Source Code & Experiment Management on GitHub

### 7.1. Repository Information

- **Repository name:** `ATTT`
- **Visibility:** Public.
- **Maintainer:** Cao Duy Thế Anh.
- **Developers:** Thế Anh, Tú, and Tuấn.
- **Other members:** Granted access to reference content for reports and slides.

### 7.2. Branching Strategy

| Branch | Assignee | Description |
|---|---|---|
| `main` | Thế Anh | Stable version of the system |
| `feature/rules` | Thế Anh | Build and tune the ruleset |
| `feature/setup` | Tú | Configuration and deployment scripts |
| `feature/testing` | Tuấn | Test scenarios and results |

### 7.3. Repository Structure

```text
ATTT/
├── readme.md
├── .gitignore
├── config/
│   └── snort.lua
├── rules/
│   └── local.rules
├── scripts/
│   ├── install.sh
│   ├── configure.sh
│   └── run.sh
├── tests/
│   ├── pcap/
│   └── README.md
├── results/
│   ├── logs/
│   ├── screenshots/
│   └── summary.md
└── docs/
    ├── setup.md
    ├── rules.md
    └── testing.md
```

### 7.4. GitHub Workflow

1. Thế Anh initializes the repository and assigns tasks via GitHub Issues.
2. Each member clones the repository to their local machine.
3. Members work on their assigned branch.
4. Commit and push changes to GitHub.
5. Create a Pull Request upon completing a task.
6. Thế Anh reviews and merges approved changes into `main`.
7. Perform integration testing on the latest version.
8. Fix bugs, update documentation, and finalize the system.
9. Create GitHub Release `v1.0.0` after the system passes testing.

### 7.5. Source Code Management Rules

- Do not push directly to the `main` branch.
- All source code changes must go through a Pull Request.
- Commit messages must clearly describe the changes (English + Vietnamese, English first).
- Bugs and new tasks are tracked using GitHub Issues.
- Do not upload passwords, personal information, or real network data to GitHub.
- Do not upload virtual machine files, large installers, or demo videos to the repository.
- README must contain complete information about the project, environment, installation, and how to run experiments.
- Ensure all members can reproduce experiments from the source code and documentation.

## 8. Final Deliverables

| No. | Deliverable | Assignee | Storage |
|---|---|---|---|
| 1 | Word and PDF Report | Thế Anh | Google Drive |
| 2 | PowerPoint Slides | Đức Anh | Google Drive |
| 3 | Snort 3 Architecture Diagram | Nhi | Google Drive |
| 4 | Snort 3 Ruleset | Thế Anh | GitHub |
| 5 | Configuration Files & Deployment Scripts | Tú | GitHub |
| 6 | Network Diagram & Deployment Guide | Tú | GitHub |
| 7 | Test Scenarios | Tuấn | GitHub |
| 8 | Logs & Experimental Results | Tuấn | GitHub |
| 9 | Demo Video | Tuấn | Google Drive |
| 10 | Complete System Version | Thế Anh, Tú, Tuấn | GitHub |

## 9. Official References

- Lecture slides provided by the instructor.
- Reference report on Network Intrusion Detection.
- [Snort Official Website](https://www.snort.org/).
- [Snort 3 Documentation](https://docs.snort.org/).
- [Snort 3 – GitHub](https://github.com/snort3/snort3).
- [Snort 3 LibDAQ – GitHub](https://github.com/snort3/libdaq).

The reference report is used as a research baseline and structural reference. Snort 3-specific technical details must be cross-checked against official documentation before being included in the report.

**Implementation Note:** The technical environment, repository structure, and GitHub workflow represent the team's agreed plan. Software version compatibility, template content, and experimental results must be verified in practice during execution.
