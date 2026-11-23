# Admit Reality v2.0 (`admit-reality`)

> **A zero-sycophancy, multi-country, base-rate-anchored, and financial-aid-calibrated university admissions calibration suite for AI coding & research agents.**

[Türkçe Dokümantasyon (README.tr.md)](./README.tr.md)

Most online "Chance Me" calculators and AI chat prompts are broken for the same reasons: **they flatter you**, anchor to headline acceptance rates, ignore international and direct-admit CS quotas, overlook **need-blind vs. need-aware** financial aid penalties, blend incompatible admissions rules across countries, and inflate your odds whenever you mention an unbuilt plan or post-admission college internship on LinkedIn.

**`admit-reality` v2.0** replaces guesswork with a **4-skill multi-agent architecture** (compatible with **Antigravity**, **Claude Code**, **Codex**, and **Cursor**) that runs only when you explicitly invoke it.

---

## Why v2.0 Is Different

| Typical Chance-Me / AI Prompt | `admit-reality` v2.0 Suite |
| :--- | :--- |
| Uses overall acceptance rate as a starting point | Anchors to **Common Data Set (CDS)** / official national disclosures + **international & major-specific base rates** |
| Blends U.S., European, and domestic rules together | Enforces **Country-Isolated Ecosystems** across `plan_a`, `plan_b`, and `plan_c` |
| Stops at minimum published requirements | Runs a **3-Layer Funnel** (Official National → University/Major → **De Facto Mandatory** unspoken norms) |
| Mixes college internships into high school benchmarks | **`admit-linkedin-scout`** enforces a strict **`admission_year` Pre-Admit Cutoff** (`POST-ADMIT CONTAMINATION BAN`) + artifact-over-post filtering |
| Treats viral tweets or Reddit outliers as truth | **`admit-reddit-scout`** & **`admit-x-scout`** apply explicit survivorship, self-selection, viral/promo, and `[ACCESS-LIMITED]` filters |
| Bumps odds for plans or generic certificates | **Strict Anti-Inflation (`+0%`)**: unexecuted plans, drafts, and MOOCs add zero to Current Verified Odds |
| Ends with a vague percentage | Delivers a **Brutally Honest, ROI-Ordered A/B/C Roadmap** tailored to budget and grade level |

---

## The 4-Skill Suite (EN & TR)

### English Skill Pack (`-Lang en` / `--lang en`)

| Skill Name | Role | Source File |
| :--- | :--- | :--- |
| **`admit-reality`** | Core Orchestrator, 3-Layer Funnel, CDS/Aid/Major Calibration & A/B/C ROI Roadmap | [`skills/admit-reality/SKILL.md`](./skills/admit-reality/SKILL.md) |
| **`admit-reddit-scout`** | Qualitative admit/reject signal extractor with self-selection & survivorship bias filters (`[REDDIT-SIGNAL]`) | [`skills/admit-reddit-scout/SKILL.md`](./skills/admit-reddit-scout/SKILL.md) |
| **`admit-x-scout`** | Real-time admissions policy & budget-shift tracker filtering viral/promo noise (`[X-SIGNAL]`) | [`skills/admit-x-scout/SKILL.md`](./skills/admit-x-scout/SKILL.md) |
| **`admit-linkedin-scout`** | High school artifact benchmarker enforcing strict `admission_year` pre-admit cutoff (`[LINKEDIN-PRE-ADMIT-SIGNAL]`) | [`skills/admit-linkedin-scout/SKILL.md`](./skills/admit-linkedin-scout/SKILL.md) |

### Turkish Skill Pack (`-Lang tr` / `--lang tr`)

| Skill Name | Role | Source File |
| :--- | :--- | :--- |
| **`admit-reality-tr`** | Ana Orkestratör, 3 Katmanlı Huni, CDS/Burs/Bölüm Kalibrasyonu ve A/B/C ROI Yol Haritası | [`skills/admit-reality-tr/SKILL.md`](./skills/admit-reality-tr/SKILL.md) |
| **`admit-reddit-scout-tr`** | Seçilim ve hayatta kalma yanlılığı filtreli niteliksel kabul/ret sinyal toplayıcısı (`[REDDIT-SİNYAL]`) | [`skills/admit-reddit-scout-tr/SKILL.md`](./skills/admit-reddit-scout-tr/SKILL.md) |
| **`admit-x-scout-tr`** | Viral/reklam gürültüsünü eleyen güncel politika ve burs takibi (`[X-SİNYAL]`) | [`skills/admit-x-scout-tr/SKILL.md`](./skills/admit-x-scout-tr/SKILL.md) |
| **`admit-linkedin-scout-tr`** | Katı `admission_year` öncesi kesimli lise çıktı/sertifika kıyaslayıcısı (`[LINKEDIN-ÖN-KABUL-SİNYAL]`) | [`skills/admit-linkedin-scout-tr/SKILL.md`](./skills/admit-linkedin-scout-tr/SKILL.md) |

---

## v2.0 Architecture & Execution Flow

```mermaid
flowchart TD
    P["templates/profile.yaml (v2.0: Plan A / B / C + verified vs. planned)"] --> O["admit-reality / admit-reality-tr (Orchestrator)"]
    O --> S1["Stage 1: Profile Audit, Missing Flags & +0% Anti-Inflation Gate"]
    S1 --> S2["Stage 2: Country-Isolated 3-Layer Funnel (Official -> University/Major -> De Facto Mandatory)"]
    S2 --> R["admit-reddit-scout (-tr)"]
    S2 --> X["admit-x-scout (-tr)"]
    S2 --> L["admit-linkedin-scout (-tr) [Pre-Admit Cutoff]"]
    R --> S4["Stage 4: Base-Rate, Aid/EFC Multipliers, Floor Gate & Year-End Scenario"]
    X --> S4
    L --> S4
    S4 --> S5["Stage 5: Brutally Honest ROI-Ordered A/B/C Roadmap & +0% Traps"]
```

---

## Quick Install

Use `-Skill` / `--skill` with `all` (default — installs all 4 skills), `core`, `reddit`, `x`, or `linkedin`.

### Windows (PowerShell)
```powershell
# Install all 4 English skills into Antigravity / Codex (.agents/skills)
.\install.ps1 -Target antigravity -Lang en -Skill all -ProjectPath "C:\path\to\your\workspace"

# Install all 4 Turkish skills into Claude Code (.claude/skills)
.\install.ps1 -Target claude -Lang tr -Skill all -ProjectPath "C:\path\to\your\workspace"

# Install only the LinkedIn pre-admit scout into Cursor (.cursor/rules/admit-linkedin-scout.mdc)
.\install.ps1 -Target cursor -Lang en -Skill linkedin -ProjectPath "C:\path\to\your\workspace" -Force
```

### macOS / Linux (Bash)
```bash
# Supported targets: antigravity | codex | claude | cursor
# Supported skills : all | core | reddit | x | linkedin
./install.sh --target antigravity --lang en --skill all --project /path/to/your/workspace

# Install Turkish suite into Claude Code
./install.sh --target claude --lang tr --skill all --project /path/to/your/workspace --force

# Install only the core orchestrator into Cursor
./install.sh --target cursor --lang en --skill core --project /path/to/your/workspace
```

### Manual Installation
- **Antigravity / Codex / Open Agent Standard:** Copy `skills/admit-reality/`, `skills/admit-reddit-scout/`, `skills/admit-x-scout/`, and `skills/admit-linkedin-scout/` (or the `-tr` folders) into `<your-workspace>/.agents/skills/`.
- **Claude Code:** Copy the same 4 skill folders into `<your-workspace>/.claude/skills/` (or `~/.claude/skills/` globally).
- **Cursor:** Create one `.cursor/rules/<skill-name>.mdc` rule file per installed skill (`admit-reality.mdc`, `admit-reddit-scout.mdc`, `admit-x-scout.mdc`, `admit-linkedin-scout.mdc`, or their `-tr.mdc` equivalents) with `alwaysApply: false` and the skill's `description` + body (the installers handle this conversion automatically).

---

## How to Use It

1. *(Recommended)* Copy [`templates/profile.yaml`](./templates/profile.yaml) (`schema_version: "2.0"`) to `my-profile.yaml` (gitignored), fill in `student_status`, `plans` (`plan_a`, `plan_b`, `plan_c`), `financial_aid`, and `verified` evidence—keeping all uncompleted plans strictly under `this_year_planned_additions`.
2. **Explicitly invoke** the core orchestrator in your agent (designed never to auto-trigger):
   - English: *"Use `admit-reality` with my `my-profile.yaml` to evaluate Plan A, Plan B, and Plan C realistically given my full-aid need, including all 3 platform scouts and an ROI-ordered roadmap."*
   - Turkish: *"`admit-reality-tr` skill'ini kullanarak `my-profile.yaml` profilime ve burs durumuma göre Plan A, Plan B ve Plan C kabul olasılıklarımı 3 platform taraması ve ROI odaklı yol haritasıyla hesapla."*
3. You can also invoke any scout standalone (e.g., `admit-linkedin-scout` with an explicit `admission_year` cutoff) to inspect a specific target university's pre-admit signal.

---

## What's Inside

- [`skills/admit-reality/SKILL.md`](./skills/admit-reality/SKILL.md) — Core English Orchestrator
- [`skills/admit-reddit-scout/SKILL.md`](./skills/admit-reddit-scout/SKILL.md) — English Reddit Scout
- [`skills/admit-x-scout/SKILL.md`](./skills/admit-x-scout/SKILL.md) — English X Scout
- [`skills/admit-linkedin-scout/SKILL.md`](./skills/admit-linkedin-scout/SKILL.md) — English LinkedIn Pre-Admit Scout
- [`skills/admit-reality-tr/SKILL.md`](./skills/admit-reality-tr/SKILL.md) — Core Turkish Orchestrator
- [`skills/admit-reddit-scout-tr/SKILL.md`](./skills/admit-reddit-scout-tr/SKILL.md) — Turkish Reddit Scout
- [`skills/admit-x-scout-tr/SKILL.md`](./skills/admit-x-scout-tr/SKILL.md) — Turkish X Scout
- [`skills/admit-linkedin-scout-tr/SKILL.md`](./skills/admit-linkedin-scout-tr/SKILL.md) — Turkish LinkedIn Pre-Admit Scout
- [`templates/profile.yaml`](./templates/profile.yaml) — v2.0 multi-plan student profile & financial aid template
- [`docs/METHODOLOGY.md`](./docs/METHODOLOGY.md) — 5-stage methodology, 3-layer funnel, scout bias rules & aid multipliers
- [`docs/ANTI_INFLATION_TESTS.md`](./docs/ANTI_INFLATION_TESTS.md) — 10 behavioral regression tests covering `+0%`, LinkedIn contamination, De Facto Mandatory, A/B/C isolation, and the On-Demand Probability Gate
- [`examples/sample-report-international-aid.md`](./examples/sample-report-international-aid.md) — Anonymized end-to-end Grade 11 multi-plan example report

---

## Important Disclaimer

Admissions at selective universities are holistic, competitive, and non-deterministic. Every probability produced by this suite is explicitly tagged **`[ESTIMATED]`** (`[TAHMİNİ]`) and represents an evidence-calibrated plausibility band—never a guarantee or official admissions advice.

## License

MIT License — see [`LICENSE`](./LICENSE). Contributions, CDS updates, and regional curriculum guides are welcome via Pull Request.
