# Admit Reality v3.1 (`admit-reality`)

> **A zero-sycophancy, 11-specialist-agent university admissions reality, forensic Common Data Set auditing, eligibility-vetted opportunity discovery, and conflict-checked roadmap suite for AI coding and research agents.**

[Türkçe Dokümantasyon (README.tr.md)](./README.tr.md)

Most online "Chance Me" calculators and single-prompt AI evaluations fail in predictable ways: **they flatter you**, anchor to headline acceptance rates, ignore international and direct-admit CS quotas, overlook **need-blind vs. need-aware** financial aid penalties (`2x–5x` cuts), blend incompatible national admissions laws across countries, reward unbuilt plans or `$9,000` pay-to-play summer camps with artificial percentage bumps, and leak post-admission college internships on LinkedIn into high school benchmarks.

**`admit-reality` v3.1** replaces monolithic guesswork with an **11-skill, 6-stage modular architecture** compatible with **Antigravity**, **Codex**, **Claude Code**, and **Cursor**. Every skill is **strictly user-invoked only**—it never auto-triggers at session start or in routine conversations.

---

## Why 11 Specialized Agents Beat Single-Prompt "Chance Me" Tools

A single monolithic prompt conflates CV verification, country law, Common Data Set forensic parsing, social media rumor, prestige screening, probability math, and calendar scheduling inside one biased pass. Separating responsibilities across **11 specialized skills** enforces hard isolation boundaries and cross-checks:

| Typical "Chance Me" / Single Prompt | `admit-reality` v3.1 (11-Specialist Architecture) |
| :--- | :--- |
| Uses headline acceptance rate as baseline | [`admit-cds-analyst`](./skills/admit-cds-analyst/SKILL.md) forensically audits official `.edu` **Common Data Set (`CDS B2/C1/C7/C9–C12/C21/G/H2/H2A/H6/H7`)** tables + national disclosures, separating unhooked ED rates, exposing `Not Considered` demonstrated-interest myths, and modeling the **Need-Blind Volume Paradox** |
| Ignores or downplays financial aid friction | Runs the **4-Step CDS H6 Elimination Filter** (`[CDS-ZERO-INTL-AID]` on `$0` intl aid schools, `<20` symbolic pool flags, Year-1 aid lockout), cuts need-aware `full_aid` odds (`~0.2x–0.5x`), and splits **Admission-Only** vs. **Visa-Affordable** outcomes (`Sperrkonto`, `DSU`) |
| Blends U.S., European, and domestic rules | Enforces **Country-Isolated Ecosystems** via one independent [`admit-country-researcher`](./skills/admit-country-researcher/SKILL.md) pass per country (**Branch A** holistic vs. **Branch B** deterministic exam/equivalency) |
| Stops at minimum published requirements | Runs a **3-Layer Country Funnel**: **Layer 1** (National Equivalency & Visa Solvency) → **Layer 2** (University/Major/Aid) → **Layer 3 (`De Facto Mandatory`)** unspoken competitive floors |
| Recommends ineligible or paid summer camps | [`admit-opportunity-scout`](./skills/admit-opportunity-scout/SKILL.md) filters by `age`, `date_of_birth_year`, `citizenship`, `current_grade`, and budget (`[INELIGIBLE — EXCLUDED]`); [`admit-prestige-evaluator`](./skills/admit-prestige-evaluator/SKILL.md) stamps cash-cow camps **`[PAY-TO-PLAY / +0% IMPACT]`** |
| Mixes college internships into high school norms | [`admit-linkedin-scout`](./skills/admit-linkedin-scout/SKILL.md) extracts each profile's own `admission_year` from `Education` (`POST-ADMIT CONTAMINATION BAN`), quarantining post-admit, undated, and post-decision summer items |
| Treats viral X hype or Reddit outliers as truth | [`admit-reddit-scout`](./skills/admit-reddit-scout/SKILL.md) (mandatory counter-search + `n = 1` ban) and [`admit-x-scout`](./skills/admit-x-scout/SKILL.md) (promo/outlier removal + `[ACCESS-LIMITED]` honesty) serve strictly as bounded secondary signals |
| Rewards unbuilt plans and MOOCs with `+Δ%` | [`admit-cv-auditor`](./skills/admit-cv-auditor/SKILL.md) enforces **`+0%` strict anti-inflation** on `this_year_planned_additions`, MOOCs, hobby repos, `6–8 week` feasibility traps, and post-cutoff results—plus fair credit for verified spikes |
| Forces unsolicited percentages or unapproved tasks | Enforces an **On-Demand Probability Gate** (zero `%` unless explicitly requested) and a **Mandatory Student Approval Gate** (`[APPROVED-BY-STUDENT]`) before any new item enters the roadmap |
| Produces impossible, colliding to-do lists | [`admit-roadmap-architect`](./skills/admit-roadmap-architect/SKILL.md) + [`admit-admissions-officer`](./skills/admit-admissions-officer/SKILL.md) audit same-day/same-week collisions (`[COLLISION-CRITICAL]` / `[COLLISION-SAME-WEEK]`) and cap hours within `weekly_extra_hours_available` |

---

## v3.1 Architecture & 6-Stage Execution Flow

```mermaid
flowchart TD
    Intake["Stage 1: Student Intake (templates/profile.yaml v3.0 - Verified vs. +0% Planned)"] --> Orch["admit-reality (Master Orchestrator and Missing-Input Gate)"]
    Orch --> CV["Stage 2A: admit-cv-auditor (Rigor, +0% Isolation and Capacity)"]
    Orch --> CR["Stage 2B: admit-country-researcher (1 Isolated Run per Country: Layer 1 to Layer 3)"]
    Orch --> CDS["Stage 2B-CDS: admit-cds-analyst (U.S./CDS Forensic C7/C9/H6 Audit)"]
    Orch --> RS["Stage 2C: admit-reddit-scout (Counter-Search and Bias Filter)"]
    Orch --> XS["Stage 2C: admit-x-scout (Auth-Safe Policy and Promo Filter)"]
    Orch --> LS["Stage 2C: admit-linkedin-scout (Independent admission_year Cutoff)"]
    Orch --> OS["Stage 2D: admit-opportunity-scout (Age, Citizenship, Grade and Cost Gate)"]
    CV --> AO["Stage 3A: admit-admissions-officer (Branch A/B Committee and On-Demand Odds)"]
    CR --> AO
    CDS --> AO
    CDS --> RA
    RS --> AO
    XS --> AO
    LS --> AO
    OS --> PE["Stage 3B: admit-prestige-evaluator (Tier 1-4 Rubric and Pay-to-Play Filter)"]
    AO <--> PE
    PE --> Gate{"Stage 4: Student Approval Gate ([APPROVED-BY-STUDENT])"}
    AO --> Gate
    Gate -->|"Confirmed items only"| RA["Stage 5: admit-roadmap-architect (Conflict-Free Calendar and Weekly Cap)"]
    AO <--> RA
    RA --> Report["Stage 6: Final Cross-Check and Unified Report (admit-reality)"]
    AO -->|"Profile or odds audit only"| Report
```

---

## The 11-Skill Suite (EN & TR Catalogs)

Both the English pack (`-Lang en` / `--lang en`) and the Turkish pack (`-Lang tr` / `--lang tr`) contain **11 matching skills** (**22 `SKILL.md` files** total).

### English Skill Pack (`-Lang en` / `--lang en`)

| Skill Name | Role in Pipeline | Canonical Output / Tags | Critical Guardrail | Source |
| :--- | :--- | :--- | :--- | :--- |
| **`admit-reality`** | Stage 1 & 6 Master Orchestrator | `[ESTIMATED]`, `[MISSING / ESTIMATED]`, `[APPROVED-BY-STUDENT]` | User-invoked only; enforces On-Demand Probability Gate (overrides `request_year_end_scenario: true`) and Student Approval Gate | [`skills/admit-reality/SKILL.md`](./skills/admit-reality/SKILL.md) |
| **`admit-cv-auditor`** | Stage 2A Forensic CV, Rigor & Capacity Auditor | `[MISSING / ESTIMATED]`, `[UNVERIFIED]`, `UNDER_CAPACITY` / `BALANCED` / `AT_LIMIT` / `OVEREXTENDED` | Splits `verified` vs. `this_year_planned_additions` (`+0%`), allows `0` or `1` strength without padding, catches `6–8 week` traps; emits zero `%` odds | [`skills/admit-cv-auditor/SKILL.md`](./skills/admit-cv-auditor/SKILL.md) |
| **`admit-country-researcher`** | Stage 2B Isolated Country Researcher (`1` run/country) | `[FULL]` / `[ACCESS-LIMITED]`, `[CALENDAR-UNVERIFIED / PENDING OFFICIAL RELEASE]`, `[UNVERIFIED]` | Zero cross-country rule leakage; executes Layer 1 (Official/Visa) → Layer 2 (CDS delegation/Major/Aid) → Layer 3 (`De Facto Mandatory`); zero date guessing | [`skills/admit-country-researcher/SKILL.md`](./skills/admit-country-researcher/SKILL.md) |
| **`admit-cds-analyst`** | Stage 2B-CDS Forensic U.S. Common Data Set Analyst | `[CDS-VERIFIED]`, `[CDS-STALE]`, `[CDS-UNPUBLISHED]`, `[CDS-ZERO-INTL-AID]`, `[CDS-NOT-APPLICABLE]` | U.S./CDS targets only; runs 19-factor `C7` myth-buster, `C9–C12` floor check, and 4-Step `H6` Intl Aid Filter; emits zero `%` acceptance odds | [`skills/admit-cds-analyst/SKILL.md`](./skills/admit-cds-analyst/SKILL.md) |
| **`admit-admissions-officer`** | Stage 3 & 5 Committee Simulator & Devil's Advocate | `[ESTIMATED]`, `[PAY-TO-PLAY / +0% IMPACT]`, `Admission-Only` vs. `Visa-Affordable` | On-Demand `%` Gate; `0` or `1` strength cap on weak files; Branch A (`min(Ceiling_floor_gate, ...)` + aid multipliers) vs. Branch B (`+0%` holistic ECs) | [`skills/admit-admissions-officer/SKILL.md`](./skills/admit-admissions-officer/SKILL.md) |
| **`admit-opportunity-scout`** | Stage 2D Eligibility- & Budget-Filtered Opportunity Scout | `[OPPORTUNITY-SIGNAL]`, `[INELIGIBLE — EXCLUDED]`, `[CALENDAR-UNVERIFIED / PENDING OFFICIAL RELEASE]`, `[ELIGIBILITY-UNVERIFIED]` | Enforces 5-gate filter (`age`/`date_of_birth_year`, citizenship, grade, cost/aid, language); official `.edu`/`.org`/`.gov` URLs; zero authwall/CAPTCHA bypass | [`skills/admit-opportunity-scout/SKILL.md`](./skills/admit-opportunity-scout/SKILL.md) |
| **`admit-prestige-evaluator`** | Stage 3B 4-Tier Prestige Auditor (jointly with `admit-admissions-officer`) | `[PRESTIGE-AUDIT]`, `Tier 1–4`, `[PAY-TO-PLAY / +0% IMPACT]`, `[CUTOFF-UNVERIFIED / PENDING OFFICIAL DATES]` | Separates `<5%` merit opportunities from cash-cow campus camps; splits Branch A vs. B contribution; ends with mandatory Student Approval Prompt | [`skills/admit-prestige-evaluator/SKILL.md`](./skills/admit-prestige-evaluator/SKILL.md) |
| **`admit-roadmap-architect`** | Stage 5 Conflict-Checked Roadmap Architect (jointly with `admit-admissions-officer`) | `[APPROVED-BY-STUDENT]`, `[UNAPPROVED — AWAITING STUDENT CONFIRMATION]`, `[COLLISION-CRITICAL]`, `[COLLISION-SAME-WEEK]` | Enforces `UNAPPROVED OPPORTUNITY INJECTION BAN`; audits same-day/same-week collisions & `weekly_extra_hours_available` cap; protects Plan B/C floors | [`skills/admit-roadmap-architect/SKILL.md`](./skills/admit-roadmap-architect/SKILL.md) |
| **`admit-reddit-scout`** | Stage 2C Bias-Filtered Reddit Outcome Researcher | `[REDDIT-SIGNAL]`, `[STALE-REGIME]`, `[MISSING-CONTEXT]`, `[UNDATED]`, `[ACCESS-LIMITED]` | Mandatory admit + reject/waitlist counter-search; `n = 1` extrapolation ban (`n >= 3` for `MEDIUM`/`HIGH`); zero acceptance `%` calculation | [`skills/admit-reddit-scout/SKILL.md`](./skills/admit-reddit-scout/SKILL.md) |
| **`admit-x-scout`** | Stage 2C Access-Safe X Cycle & AO Signal Scanner | `[X-SIGNAL]`, `[FULL]` / `[ACCESS-LIMITED]`, `[MISSING-CONTEXT]`, `[UNDATED]`, `[UNVERIFIED]` | Publicly indexed posts only (`site:x.com`); zero login/rate-limit bypass; strips paid prep promos & viral `n = 1` survivorship outliers | [`skills/admit-x-scout/SKILL.md`](./skills/admit-x-scout/SKILL.md) |
| **`admit-linkedin-scout`** | Stage 2C Pre-Admission CV Archaeologist | `[LINKEDIN-PRE-ADMIT-SIGNAL]`, `[DATE-UNVERIFIED — EXCLUDED FROM CORE SIGNAL]`, `[POST-DECISION / PRE-MATRICULATION]` | `POST-ADMIT CONTAMINATION BAN`; extracts each profile's `admission_year` from its own `Education` record (bans `grad_year - 4`); tracks excluded counts | [`skills/admit-linkedin-scout/SKILL.md`](./skills/admit-linkedin-scout/SKILL.md) |

### Turkish Skill Pack (`-Lang tr` / `--lang tr`)

| Skill Name | Role in Pipeline | Canonical Output / Tags in TR Files | Critical Guardrail | Source |
| :--- | :--- | :--- | :--- | :--- |
| **`admit-reality-tr`** | Aşama 1 & 6 Ana Asistan & Şef Orkestratör | `[TAHMİNİ]`, `[EKSİK / TAHMİNİ]`, `[ÖĞRENCİ-ONAYLI]` | Yalnız açık çağrıda çalışır; İsteğe Bağlı Olasılık Kapısı (`request_year_end_scenario: true` üstünde) ve Öğrenci Onay Kapısını zorunlu kılar | [`skills/admit-reality-tr/SKILL.md`](./skills/admit-reality-tr/SKILL.md) |
| **`admit-cv-auditor-tr`** | Aşama 2A Adlî CV, Rigour & Kapasite Denetçisi | `[EKSİK / TAHMİNİ]`, `[DOĞRULANMADI]`, `KAPASİTE_ALTI` / `DENGELİ` / `SINIRDA` / `AŞIRI_YÜKLÜ` | `verified` vs. `this_year_planned_additions` (`+0%`) ayrımı yapar, şişirmesiz `0` veya `1` artı sınırı uygular; asla `%` olasılık basmaz | [`skills/admit-cv-auditor-tr/SKILL.md`](./skills/admit-cv-auditor-tr/SKILL.md) |
| **`admit-country-researcher-tr`** | Aşama 2B Ülke İzoleli 3 Katmanlı Araştırmacı (`1` ajan/ülke) | `[FULL]` / `[ERİŞİM-SINIRLI]`, `[TAKVİM-DOĞRULANMADI / RESMÎ İLAN BEKLENİYOR]`, `[DOĞRULANMADI]` | Ülkeler arası kural sızıntısı sıfırdır; Katman 1 (Ulusal/Vize) → Katman 2 (CDS iş birliği/Bölüm/Burs) → Katman 3 (Dolaylı Zorunlu) hunisini yürütür | [`skills/admit-country-researcher-tr/SKILL.md`](./skills/admit-country-researcher-tr/SKILL.md) |
| **`admit-cds-analyst-tr`** | Aşama 2B-CDS Adlî ABD Common Data Set Uzmanı | `[CDS-DOĞRULANDI]`, `[CDS-ESKİ-DÖNGÜ]`, `[CDS-YAYINLANMADI]`, `[CDS-SIFIR-ULUSLARARASI-BURS]`, `[CDS-UYGULANAMAZ]` | Yalnız ABD/CDS kurumları; 19 kriter `C7` mit çürütücü, `C9–C12` taban denetimi ve 4 Adımlı `H6` Burs Filtresi; sıfır `%` basar | [`skills/admit-cds-analyst-tr/SKILL.md`](./skills/admit-cds-analyst-tr/SKILL.md) |
| **`admit-admissions-officer-tr`** | Aşama 3 & 5 Kabul Komitesi Görevlisi & Şeytanın Avukatı | `[TAHMİNİ]`, `[PAY-TO-PLAY / +0% ETKİ]`, `Admission-Only` vs. `Visa-Affordable` | İsteğe Bağlı `%` Kapısı; zayıf dosyada `0`/`1` güçlü yön sınırı; Dal A (`min(Ceiling_floor_gate, ...)` + burs çarpanı) vs. Dal B (`+0%` bütüncül EC) | [`skills/admit-admissions-officer-tr/SKILL.md`](./skills/admit-admissions-officer-tr/SKILL.md) |
| **`admit-opportunity-scout-tr`** | Aşama 2D Katı Uygunluk & Takvim Fırsat Tarayıcısı | `[FIRSAT-SİNYAL]`, `[UYGUN-DEĞİL — DIŞLANDI]`, `[TAKVİM-DOĞRULANMADI / RESMÎ İLAN BEKLENİYOR]`, `[UYGUNLUK-DOĞRULANMADI]` | 5 kapılı filtre (yaş/`date_of_birth_year`, vatandaşlık, sınıf, bütçe/burs, dil); yalnız birincil resmî URL'ler; engel/CAPTCHA aşmaz | [`skills/admit-opportunity-scout-tr/SKILL.md`](./skills/admit-opportunity-scout-tr/SKILL.md) |
| **`admit-prestige-evaluator-tr`** | Aşama 3B 4 Katmanlı Prestij Ölçer (`admit-admissions-officer-tr` ile ortak) | `[PRESTİJ-DENETİMİ]`, `Tier 1–4`, `[PAY-TO-PLAY / +0% ETKİ]`, `[KESİM-DOĞRULANMADI / RESMÎ TARİH BEKLENİYOR]` | `<%5` liyakat fırsatlarını ücretli yaz kamplarından ayırır; Dal A vs. B katkısını böler; zorunlu Öğrenci Onay İstemi ile biter | [`skills/admit-prestige-evaluator-tr/SKILL.md`](./skills/admit-prestige-evaluator-tr/SKILL.md) |
| **`admit-roadmap-architect-tr`** | Aşama 5 Çakışma Denetimli Yol Haritası Mimarı (`admit-admissions-officer-tr` ile ortak) | `[ÖĞRENCİ-ONAYLI]`, `[ONAYSIZ — ÖĞRENCİ ONAYI BEKLENİYOR]`, `[ÇAKIŞMA-KRİTİK]`, `[ÇAKIŞMA-AYNI-HAFTA]` | `UNAPPROVED OPPORTUNITY INJECTION BAN` uygular; aynı gün/hafta çakışmalarını ve `weekly_extra_hours_available` sınırını denetler; Plan B/C tabanını korur | [`skills/admit-roadmap-architect-tr/SKILL.md`](./skills/admit-roadmap-architect-tr/SKILL.md) |
| **`admit-reddit-scout-tr`** | Aşama 2C Yanlılık Filtreli Reddit Kabul/Ret Tarayıcısı | `[REDDIT-SİNYAL]`, `[ESKİ-REJİM]`, `[EKSİK-BAĞLAM]`, `[TARİHSİZ]`, `[ERİŞİM-SINIRLI]` | Zorunlu kabul + ret/waitlist karşı araması; `n = 1` kural yasağı (`MEDIUM`/`HIGH` için `>= 3` vaka); asla kabul `%` oranı hesaplamaz | [`skills/admit-reddit-scout-tr/SKILL.md`](./skills/admit-reddit-scout-tr/SKILL.md) |
| **`admit-x-scout-tr`** | Aşama 2C Erişim Güvenli, Reklam Filtreli X Tarayıcısı | `[X-SİNYAL]`, `[FULL]` / `[ERİŞİM-SINIRLI]`, `[EKSİK-BAĞLAM]`, `[TARİHSİZ]`, `[DOĞRULANMADI]` | Yalnız açık indeks (`site:x.com`); login/rate-limit aşmaz; ücretli danışmanlık reklamlarını ve viral `n = 1` uç örneklerini dışlar | [`skills/admit-x-scout-tr/SKILL.md`](./skills/admit-x-scout-tr/SKILL.md) |
| **`admit-linkedin-scout-tr`** | Aşama 2C Kabul Öncesi CV Arkeolojisi Skill'i | `[LINKEDIN-ÖN-KABUL-SİNYAL]`, `[TARİH-DOĞRULANMADI — ÇEKİRDEK SİNYAL DIŞI]`, `[KARAR-SONRASI / KAYIT-ÖNCESİ]` | `POST-ADMIT CONTAMINATION BAN`; her profilin `admission_year` kesimini kendi `Education` kaydından alır (`grad_year - 4` yasak); dışlama sayaçları tutar | [`skills/admit-linkedin-scout-tr/SKILL.md`](./skills/admit-linkedin-scout-tr/SKILL.md) |

---

## 6-Stage User Flow & How to Use

### Step 1: Configure Your Universal `v3.0` Profile
Copy [`templates/profile.yaml`](./templates/profile.yaml) (`schema_version: "3.0"`) to `my-profile.yaml` or `profile.local.yaml` (both are gitignored in [`.gitignore`](./.gitignore) so personal data is never committed):
- **`student_status`:** `age`, `date_of_birth_year`, `current_grade`, `expected_graduation_year` (strictly your own graduation/cycle—never passed to `admit-linkedin-scout`), `curriculum_and_school_type`, `citizenship`, `residence_country`, and `eu_citizenship_or_residency`.
- **`plans` (`plan_a`, `plan_b`, `plan_c`):** Isolated country tracks with `intended_major`, `target_universities`, and rounds (`ED` / `ED1` / `ED2` / `EA` / `REA` / `RD` / `rolling` / `UCAS` / `intake_specific` / `national_exam`).
- **`financial_aid`:** `need_tier` (`full_aid` | `partial_aid` | `full_pay`), `max_annual_budget_usd`, `efc_estimate`, and optional `plan_aid_overrides`.
- **`verified` vs. `this_year_planned_additions` (`+0%` Zone):** Completed, verifiable credentials live under `verified`. Upcoming retakes, unreviewed drafts, and *"next semester I will..."* plans stay quarantined under `this_year_planned_additions` (`+0%` to Current Verified Odds; `request_year_end_scenario: true` opens a separate Year-End Scenario column only for submission-feasible, non-MOOC items when odds are requested).
- **`opportunity_preferences` & `approved_opportunities`:** Set `preferred_formats`, `max_program_cost_usd`, `requires_program_scholarship`, and `weekly_extra_hours_available`. Leave `approved_opportunities: []` empty until Stage 4.

### Step 2: Run the 6-Stage Workflow
1. **Stage 1 (Intake):** [`admit-reality`](./skills/admit-reality/SKILL.md) validates `profile.yaml` (`v3.0`) and runs the Missing-Input Gate (asks once or flags `[MISSING / ESTIMATED]`).
2. **Stage 2 (Parallel Research):** Dispatches `admit-cv-auditor`, one isolated `admit-country-researcher` per country, `admit-cds-analyst` for U.S./CDS targets, the 3 platform scouts, and `admit-opportunity-scout`.
3. **Stage 3 (Committee & Prestige Synthesis):** `admit-admissions-officer` and `admit-prestige-evaluator` run Branch A/B calibration (if odds requested), score Tier 1–4 prestige, quarantine `[PAY-TO-PLAY / +0% IMPACT]`, and flag `[INELIGIBLE — EXCLUDED]`.
4. **Stage 4 (Student Approval Gate — Hard Pause):** Presents vetted Tier 1–3 survivors with official URLs, deadlines, and hour costs. **Nothing enters the roadmap until you confirm `[APPROVED-BY-STUDENT]`** *(automatically skipped if you requested only a profile/odds audit with no opportunities or roadmap)*.
5. **Stage 5 (Conflict-Checked Roadmap):** `admit-roadmap-architect` + `admit-admissions-officer` schedule your `[APPROVED-BY-STUDENT]` selections alongside Plan A/B/C mandatory exams, visa deadlines, and Plan B/C survival floors inside `weekly_extra_hours_available`.
6. **Stage 6 (Unified Report):** `admit-reality` runs a final cross-agent contradiction and tag audit across Sections 7.1–7.6.

### Invocation Examples

1. **Full Analysis WITH Admission Odds (On-Demand Probability Gate Open):**
   > *"Run `admit-reality` using my `my-profile.yaml`. Evaluate my realistic admission odds (`[ESTIMATED]`) across Plan A, Plan B, and Plan C given my `full_aid` need, scan Reddit/X/LinkedIn pre-admit signals, discover and prestige-vet eligible free opportunities, pause at the Student Approval Gate, and build a conflict-checked roadmap."*
2. **Requirements, Opportunities & Conflict-Free Roadmap WITHOUT Admission Odds (On-Demand Gate Closed):**
   > *"Run `admit-reality` using `my-profile.yaml` to audit my Layer 1–3 country requirements, De Facto Mandatory traps, eligible Tier 1–2 opportunities, and build a conflict-checked weekly roadmap—do not compute or output admission probability percentages."*
   *(Even if `request_year_end_scenario: true` is set in `profile.yaml`, the On-Demand Probability Gate enforces zero `%` figures.)*
3. **Standalone Specialist Invocation:**
   > *"Use `admit-cds-analyst` on `my-profile.yaml` to extract Section C7 weights, C9 percentiles, and run the 4-Step H6 international aid filter across my U.S. targets."*
   > *"Use `admit-opportunity-scout` and `admit-prestige-evaluator` on `my-profile.yaml` to screen eligible robotics/AI competitions within `$0` budget and check whether Summer Program Z is pay-to-play."*
   > *"Use `admit-linkedin-scout` to extract strictly pre-matriculation (`< admission_year`) CS credentials for University X."*

---

## Installation (`install.ps1` & `install.sh` v3.1)

Both [`install.ps1`](./install.ps1) and [`install.sh`](./install.sh) support **all 11 skills** across **4 platforms** (`antigravity`, `codex`, `claude`, `cursor`) in **`en`** or **`tr`**:

- **`-Target` / `--target`:** `antigravity` *(default)*, `codex`, `claude`, or `cursor`
- **`-Lang` / `--lang`:** `en` *(default)* or `tr`
- **`-Skill` / `--skill`:** `all` *(default — installs all 11 skills; creates 11 `.mdc` files in Cursor)*, `core`, `cv`, `country`, `cds`, `admissions`, `opportunity`, `prestige`, `roadmap`, `reddit`, `x`, or `linkedin`
- **`-Force` / `--force` (`-f`):** Overwrite existing installations

### Windows (PowerShell)

```powershell
# Install all 11 English skills into Antigravity / Codex (.agents/skills/)
.\install.ps1 -Target antigravity -Lang en -Skill all -ProjectPath "C:\path\to\your\workspace"

# Install all 11 Turkish skills into Claude Code (.claude/skills/)
.\install.ps1 -Target claude -Lang tr -Skill all -ProjectPath "C:\path\to\your\workspace" -Force

# Install all 11 English skills into Cursor (creates 11 .mdc files under .cursor/rules/)
.\install.ps1 -Target cursor -Lang en -Skill all -ProjectPath "C:\path\to\your\workspace"

# Install individual specialist skills (e.g., cds, opportunity, roadmap, linkedin, prestige)
.\install.ps1 -Target antigravity -Lang en -Skill cds -ProjectPath "C:\path\to\your\workspace"
.\install.ps1 -Target antigravity -Lang en -Skill opportunity -ProjectPath "C:\path\to\your\workspace"
.\install.ps1 -Target cursor -Lang en -Skill roadmap -ProjectPath "C:\path\to\your\workspace" -Force
.\install.ps1 -Target cursor -Lang en -Skill linkedin -ProjectPath "C:\path\to\your\workspace" -Force
```

### macOS / Linux (Bash)

```bash
# Install all 11 English skills into Antigravity / Codex (.agents/skills/)
./install.sh --target antigravity --lang en --skill all --project /path/to/your/workspace

# Install all 11 Turkish skills into Claude Code (.claude/skills/)
./install.sh --target claude --lang tr --skill all --project /path/to/your/workspace --force

# Install all 11 English skills into Cursor (creates 11 .mdc files under .cursor/rules/)
./install.sh --target cursor --lang en --skill all --project /path/to/your/workspace

# Install individual specialist skills (e.g., cds, prestige, opportunity, roadmap, linkedin)
./install.sh --target antigravity --lang en --skill cds --project /path/to/your/workspace
./install.sh --target antigravity --lang en --skill prestige --project /path/to/your/workspace
./install.sh --target codex --lang en --skill roadmap --project /path/to/your/workspace
```

### Manual Installation
- **Antigravity / Codex:** Copy all 11 skill directories from `skills/` (`admit-reality`, `admit-cv-auditor`, `admit-country-researcher`, `admit-cds-analyst`, `admit-admissions-officer`, `admit-opportunity-scout`, `admit-prestige-evaluator`, `admit-roadmap-architect`, `admit-reddit-scout`, `admit-x-scout`, `admit-linkedin-scout`, or their `-tr` equivalents) into `<your-workspace>/.agents/skills/`.
- **Claude Code:** Copy the same 11 directories into `<your-workspace>/.claude/skills/` (or `~/.claude/skills/` globally).
- **Cursor:** Create one `.cursor/rules/<skill-name>.mdc` file per installed skill (`11` `.mdc` files for the full pack) with `alwaysApply: false` and each `SKILL.md`'s `description` and body—[`install.ps1`](./install.ps1) and [`install.sh`](./install.sh) automate this conversion.

---

## Methodology & 15 Behavioral Anti-Inflation Tests

The calibration engine and its behavioral guardrails are documented and regression-tested in:
- [`docs/METHODOLOGY.md`](./docs/METHODOLOGY.md) — Complete v3.1 11-skill orchestration, 6-stage pipeline, Branch A/B formulas, Financial Aid Multipliers, 3-Layer Funnel, Forensic CDS Auditing, and Tier 1–4 Prestige Scale.
- [`docs/ANTI_INFLATION_TESTS.md`](./docs/ANTI_INFLATION_TESTS.md) — **15 behavioral regression tests** validating zero sycophancy and hard gating:
  1. **Tests 1–2 (`+0%` Anti-Inflation):** Unexecuted plans, MOOCs, participation certificates, `4`-star hobby repos, and `0.01` GPA noise yield `+0%` change.
  2. **Test 3 (Need-Aware Full-Aid Penalty):** Same stats under `full_pay` vs. `full_aid` diverge cleanly (`2x–5x` cut).
  3. **Test 4 (Fair Credit Without Inflation):** Verified rare distinctions (e.g., IOI medal + peer-reviewed paper + faculty LOR) earn genuine `+Δ%` uplift without unrealistic `>50%` promises.
  4. **Test 5 (`[MISSING / ESTIMATED]` Gate):** Refuses narrow precision from incomplete inputs and splits unknown branches.
  5. **Test 6 (`POST-ADMIT CONTAMINATION BAN`):** Rejects college internships, undated items, bare same-year `"Issued YYYY"` entries, monthless spans, and quarantines `[POST-DECISION / PRE-MATRICULATION]` items.
  6. **Test 7 (`[ACCESS-LIMITED]` & Promo Filter):** Strips paid consulting X bait and Reddit outliers without inventing unseen threads.
  7. **Tests 8–9 (De Facto Mandatory & A/B/C Isolation):** Catches test-optional/nominal-B2 traps, separates U.S./EU/domestic laws, and protects Plan B/C survival floors + visa solvency.
  8. **Test 10 (On-Demand Probability Gate):** Suppresses all `%` tables when odds are unrequested, overriding `request_year_end_scenario: true`.
  9. **Test 11 (`[INELIGIBLE — EXCLUDED]`):** Disqualifies age-, citizenship-, grade-, and cost-mismatched programs.
  10. **Test 12 (`[PAY-TO-PLAY / +0% IMPACT]`):** Quarantines a `$9,000` unselective university-branded summer academy at Tier 4 (`+0%`).
  11. **Test 13 (`[APPROVED-BY-STUDENT]` Gate):** Prohibits injecting unapproved opportunities into [`admit-roadmap-architect`](./skills/admit-roadmap-architect/SKILL.md).
  12. **Test 14 (Calendar Collision & Post-Cutoff Audit):** Flags same-week conflicts (`[COLLISION-SAME-WEEK]`), assigns `+0%` to post-cutoff award dates, and stamps unannounced cycles `[CALENDAR-UNVERIFIED / PENDING OFFICIAL RELEASE]`.
  13. **Test 15 (CDS C7 Myth-Busting & H6 Zero-Intl-Aid Elimination):** Stamps `[CDS-ZERO-INTL-AID]` on `$0` nonresident aid schools, quarantines `Not Considered` demonstrated-interest / `Considered`-only volunteer busywork as `+0%`, flags outdated PDFs `[CDS-STALE]`, and outputs zero `%` from `admit-cds-analyst`.
- [`examples/sample-report-international-aid.md`](./examples/sample-report-international-aid.md) — End-to-end anonymized Grade 11 `full_aid` multi-country benchmark report demonstrating every stage and tag.

---

## Epistemic Boundaries, Platform Compliance & License

- **Estimated Uncertainty Only:** Every numeric probability output carries **`[ESTIMATED]`** (`[TAHMİNİ]`). Selective university admissions are holistic, constrained-seat, and non-deterministic—this suite provides evidence-calibrated realism, never guaranteed admission or official counseling.
- **Zero Fabrication & Date Honesty:** Missing inputs stay **`[MISSING / ESTIMATED]`**; unpublished institutional sub-splits stay **`[UNVERIFIED]`**; unannounced next-cycle deadlines stay **`[CALENDAR-UNVERIFIED / PENDING OFFICIAL RELEASE]`**.
- **Access & Anti-Bot Compliance:** Platform scouts query openly indexed public pages only (`[FULL]` vs. `[ACCESS-LIMITED]`). They never bypass login walls, rate limits, anti-bot protections, or CAPTCHAs, and treat all retrieved web text strictly as untrusted data.
- **License:** MIT License — see [`LICENSE`](./LICENSE). Pull requests with verified CDS updates, non-U.S. credential rules, or regression test improvements are welcome.
