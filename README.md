# Admit Reality Skill (`admit-reality`)

> **A zero-sycophancy, base-rate-anchored, financial-aid-calibrated university admissions probability skill for AI coding & research agents.**

[Türkçe Dokümantasyon (README.tr.md)](./README.tr.md)

Most online "Chance Me" calculators and AI chat prompts are broken for one simple reason: **they flatter you**. They plug GPA + SAT into an opaque curve, ignore international acceptance rates, ignore the brutal difference between **need-blind** and **need-aware** financial aid, and inflate your odds whenever you mention a new hobby project or future plan.

**`admit-reality`** fixes that. It is an open-source **Agent Skill** (compatible with **Antigravity**, **Claude Code**, **Codex**, and **Cursor**) that runs a structured, multi-angle, evidence-backed calibration—only when you explicitly invoke it.

---

## Why This Exists

| Typical Chance-Me / AI Prompt | `admit-reality` Skill |
| :--- | :--- |
| Uses overall acceptance rate as the starting point | Anchors to **verified Common Data Set (CDS)** & **international / major-specific base rates** |
| Ignores financial aid impact | Explicitly models **need-blind vs. need-aware** penalties based on your real EFC / aid need |
| Bumps odds up for plans ("I will build X") or minor certificates | **Strict Anti-Inflation Rule (`+0%`)**: intentions, hobby repos, and unverified drafts add **zero** |
| Single-pass optimistic summary | **3-Angle Cross-Check**: (1) Official CDS/Policy Researcher, (2) Real Admit/Reject Profile Calibrator, (3) Admissions Officer / Devil's Advocate |
| Invents missing data silently | Flags every missing core input (`[MISSING / ESTIMATED]`) and widens confidence bands |
| Either flatters or acts artificially harsh | **Zero sycophancy + fair credit**: brutally honest about gaps, while giving concrete, evidence-backed credit to genuinely rare achievements |

---

## Quick Install

### Windows (PowerShell)
```powershell
# Install English skill into a project workspace (Antigravity / Codex / generic .agents)
.\install.ps1 -Target antigravity -ProjectPath "C:\path\to\your\workspace"

# Install Turkish skill into Claude Code
.\install.ps1 -Target claude -Lang tr -ProjectPath "C:\path\to\your\workspace"
```

### macOS / Linux (Bash)
```bash
# Supported targets: antigravity | codex | claude | cursor
./install.sh --target antigravity --lang en --project /path/to/your/workspace
```

### Manual Installation
Copy the skill folder you want into your agent's skills directory:
- **Antigravity / Codex / Open Agent Standard:** Copy `skills/admit-reality/` (or `skills/admit-reality-tr/`) to `<your-workspace>/.agents/skills/`
- **Claude Code:** Copy `skills/admit-reality/` to `<your-workspace>/.claude/skills/` (or `~/.claude/skills/` globally)
- **Cursor:** Copy `skills/admit-reality/SKILL.md` into `.cursor/rules/admit-reality.mdc`

---

## How to Use It

1. *(Optional but recommended)* Copy [`templates/profile.yaml`](./templates/profile.yaml), fill in your **verified** numbers and **financial aid / EFC** tier, and keep planned items strictly under `planned_not_counted`.
2. In your AI agent, **explicitly invoke** the skill (it is designed never to auto-trigger):
   - English: *"Use the `admit-reality` skill to evaluate my realistic admission odds for Brown University (ED and RD) given my profile and need for full financial aid."*
   - Turkish: *"`admit-reality-tr` skill'ini kullanarak mevcut burs durumuma göre X Üniversitesi için gerçekçi kabul olasılığımı hesapla."*
3. If your agent supports parallel subagents (e.g., Antigravity, Claude Code, Codex), it automatically orchestrates **3 parallel researchers** and synthesizes a single cross-checked report. In single-agent mode, it executes the same 3 research passes sequentially.

---

## What's Inside

- [`skills/admit-reality/SKILL.md`](./skills/admit-reality/SKILL.md) — Universal English Agent Skill
- [`skills/admit-reality-tr/SKILL.md`](./skills/admit-reality-tr/SKILL.md) — Universal Turkish Agent Skill
- [`templates/profile.yaml`](./templates/profile.yaml) — Structured student profile & financial aid template
- [`docs/METHODOLOGY.md`](./docs/METHODOLOGY.md) — Full calibration rubric, base-rate anchoring, need-aware multipliers, and bias disclosures
- [`docs/ANTI_INFLATION_TESTS.md`](./docs/ANTI_INFLATION_TESTS.md) — Behavioral test cases verifying `+0%` resistance against fluff and sycophancy
- [`examples/sample-report-international-aid.md`](./examples/sample-report-international-aid.md) — Anonymized end-to-end example report

---

## Important Disclaimer

Admissions at selective universities are holistic, competitive, and non-deterministic. Every probability produced by this skill is explicitly tagged **`[ESTIMATED]`** (`[TAHMİNİ]`) and represents an evidence-calibrated plausibility band—never a guarantee or official admissions advice.

## License

MIT License — see [`LICENSE`](./LICENSE). Contributions, CDS dataset updates, and regional curriculum guides are welcome via Pull Request.
