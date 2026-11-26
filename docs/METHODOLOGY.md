# Admit Reality Methodology (v3.1)

> **Core Premise:** Selective university admissions is a constrained-seat, budget-bounded, country-specific allocation problem—not a linear point-accumulation game. Standard "Chance Me" calculators fail because they anchor to headline acceptance rates, ignore international and major-specific caps, omit need-aware financial aid penalties, blend rules across incompatible countries, reward unverified plans or pay-to-play summer camps with artificial percentage bumps, or leak post-admission LinkedIn achievements into pre-admission benchmarks.

This document specifies the **v3.1 11-skill modular architecture and 6-stage calibration pipeline** orchestrated by [`admit-reality`](../skills/admit-reality/SKILL.md) / [`admit-reality-tr`](../skills/admit-reality-tr/SKILL.md).

---

> **On-Demand Probability Gate:** Numeric admission probabilities (`%`) are computed and emitted **ONLY when the user explicitly asks for odds/chances/probability evaluation**. This gate takes strict precedence over `this_year_planned_additions.request_year_end_scenario: true` in [`templates/profile.yaml`](../templates/profile.yaml). Every emitted probability figure MUST carry **`[ESTIMATED]`** (`[TAHMİNİ]` in Turkish).

## 1. Architecture Overview: 11-Skill Modular Orchestration & 6-Stage Pipeline

When running in multi-agent environments (Antigravity, Claude Code, Codex), `admit-reality` acts strictly as the **Master Orchestrator** across **10 specialized companion skills** (11 skills total in both English and `-tr` Turkish packs):

| Skill Name (EN / TR) | Pipeline Role | Primary Responsibility & Hard Output Boundary |
| :--- | :--- | :--- |
| **`admit-reality`** / `admit-reality-tr` | Stage 1 & 6 Master Orchestrator | Intake dispatch, cross-agent contradiction checks, On-Demand Probability Gate enforcement, `prior_calibration` delta audit, unified report synthesis. |
| **`admit-cv-auditor`** / `admit-cv-auditor-tr` | Stage 2A CV Auditor | Parses `profile.yaml` (`schema_version: "3.0"`), splits `verified` vs. `this_year_planned_additions` (`+0%`), validates `age`/`date_of_birth_year`/`current_grade`/`citizenship`, flags `[MISSING / ESTIMATED]`, isolates `plan_a`/`plan_b`/`plan_c`. |
| **`admit-country-researcher`** / `admit-country-researcher-tr` | Stage 2B Country Researcher | One isolated instance/pass **per distinct target country** executing the 3-Layer Funnel (**Official National → University/Major → De Facto Mandatory**) with zero cross-country rule leakage. |
| **`admit-cds-analyst`** / `admit-cds-analyst-tr` | Stage 2B-CDS U.S. CDS Analyst | U.S. / CDS-publishing targets only (`[CDS-NOT-APPLICABLE]` otherwise). Forensically extracts `.edu` `CDS B2/C1/C7/C9–C12/C21/G/H2/H2A/H6/H7`, executes the 4-Step H6 International Aid Elimination Filter (`[CDS-ZERO-INTL-AID]`), exposes `Not Considered` demonstrated-interest & `Considered`-only volunteer myths, flags `[CDS-STALE]` / `[CDS-UNPUBLISHED]`, and emits zero `%` odds. |
| **`admit-reddit-scout`** / `admit-reddit-scout-tr` | Stage 2C Social Scout | Qualitative admit/reject patterns and aid-displacement checks tagged **`[REDDIT-SIGNAL]`** (`[FULL]` vs. `[ACCESS-LIMITED]`); `n = 1` extrapolation ban; zero acceptance % derivation. |
| **`admit-x-scout`** / `admit-x-scout-tr` | Stage 2C Social Scout | Cycle policy shifts, dean statements, and quota/deadline updates tagged **`[X-SIGNAL]`** (`[FULL]` vs. `[ACCESS-LIMITED]`); discards promotional hype and unverified rumors. |
| **`admit-linkedin-scout`** / `admit-linkedin-scout-tr` | Stage 2C Social Scout | Pre-matriculation credential benchmarks tagged **`[LINKEDIN-PRE-ADMIT-SIGNAL]`** under strict per-profile `admission_year` cutoff and `POST-ADMIT CONTAMINATION BAN`. |
| **`admit-opportunity-scout`** / `admit-opportunity-scout-tr` | Stage 2D Opportunity Scout | Discovers selective competitions, fellowships, and research programs filtered strictly by `age`, `date_of_birth_year`, `citizenship`, `current_grade`, `max_program_cost_usd`, and `requires_program_scholarship`; flags **`[INELIGIBLE — EXCLUDED]`** and **`[CALENDAR-UNVERIFIED / PENDING OFFICIAL RELEASE]`**. |
| **`admit-prestige-evaluator`** / `admit-prestige-evaluator-tr` | Stage 3B Prestige Filter | Scores existing and discovered opportunities on the **Tier 1–4 Prestige Scale**, filters pay-to-play summer schools via **`[PAY-TO-PLAY / +0% IMPACT]`**, enforces **`[INELIGIBLE — EXCLUDED]`**, and checks post-cutoff result timing. |
| **`admit-admissions-officer`** / `admit-admissions-officer-tr` | Stage 3A Calibration Engine *(+ 3B/5)* | Runs **Branch A** (holistic/CDS) and **Branch B** (deterministic/exam/visa-solvency) quantitative calibration (`[ESTIMATED]`), Financial Aid Multipliers, Academic Floor Gate, and Fair Credit vs. `+0%` anti-inflation enforcement (only when odds requested). |
| **`admit-roadmap-architect`** / `admit-roadmap-architect-tr` | Stage 5 Roadmap Architect | Works with `admit-admissions-officer` to sequence verified actions, Plan B/C floors, and **ONLY `[APPROVED-BY-STUDENT]`** opportunities within `weekly_extra_hours_available`, running calendar-collision and post-cutoff audits. |

### The 6-Stage v3.1 Pipeline

```text
Stage 1: admit-reality (Structured Intake on profile.yaml v3.0 & Missing-Input Gate)
  └─► Stage 2: Parallel Information Gathering (Tracks 2A–2D)
        ├── Track 2A: admit-cv-auditor (Verified vs. +0% Planned, Capacity & Feasibility Audit)
        ├── Track 2B: admit-country-researcher (1 isolated pass per target country: Layer 1 → Layer 2 → Layer 3)
        ├── Track 2B-CDS: admit-cds-analyst (U.S./CDS targets only: .edu CDS C7/C9–C12/H6–H7 forensic audit)
        ├── Track 2C: admit-reddit-scout + admit-x-scout + admit-linkedin-scout (Bias-filtered empirical signals)
        └── Track 2D: admit-opportunity-scout (Age / citizenship / grade / budget-filtered real opportunities)
              └─► Stage 3 — 3A (admit-admissions-officer) & 3B (admit-prestige-evaluator)
                    (Tier 1–4 prestige, [PAY-TO-PLAY / +0% IMPACT], [INELIGIBLE — EXCLUDED], Branch A/B calibration)
                    └─► Stage 4: Student Approval Gate ([APPROVED-BY-STUDENT] -> approved_opportunities[])
                          └─► Stage 5: admit-roadmap-architect (with admit-admissions-officer)
                                (Calendar conflict check [COLLISION-CRITICAL]/[COLLISION-SAME-WEEK], [CALENDAR-UNVERIFIED / PENDING OFFICIAL RELEASE], ROI A/B/C roadmap)
                                └─► Stage 6: admit-reality (Cross-check, On-Demand Gate Audit & Unified Synthesis 7.1–7.6)
```

$$\text{Branch A Estimate} = \min\Big(\text{Ceiling}_{\text{floor\_gate}},\; \text{Anchor}_{\text{unhooked}} \times M_{\text{aid}} \times M_{\text{major}} + \Delta_{\text{verified\_spike\_fit}}\Big)$$

*(For deterministic or exam-threshold countries in Plan B / Plan C (**Branch B**), `admit-admissions-officer` applies the same $\min(\text{Ceiling}_{\text{floor\_gate}}, \dots)$ clamp across binary prerequisite equivalency, entrance exam score buffers, and tuition/visa-solvency scholarship cutoffs—assigning `+0%` to holistic ECs/LORs/essays, splitting **Admission-Only** vs. **Visa-Affordable** odds when funding gates enrollment, and always tagging estimates `[ESTIMATED]`. Contradictions between social-platform anecdotes and primary Layer 1 / Layer 2 institutional disclosures always resolve in favor of primary institutional sources.)*

---

## 2. Stage 1 Intake & Stage 2A — CV Audit, Eligibility Context & `+0%` Anti-Inflation (`admit-reality` & `admit-cv-auditor`)

Every calibration begins by auditing [`templates/profile.yaml`](../templates/profile.yaml) (`schema_version: "3.0"`) and separating **already verifiable evidence** from **unexecuted plans**:

- **Applicant Eligibility Context (`student_status`):** Captures `age`, `date_of_birth_year`, `current_grade`, `expected_graduation_year` (strictly for the applicant's own graduation and Plan A/B/C cycle timeline), `citizenship`, `residence_country`, and `eu_citizenship_or_residency`. Missing fields trigger a single concise missing-input prompt or explicit **`[MISSING / ESTIMATED]`** flags.
- **`verified:`** Transcript grades already posted, official SAT/ACT/AP/IB/`national_or_entrance_exams` scores, `english_proficiency` and `additional_language_proficiencies`, externally adjudicated competitions already won, published peer-reviewed outputs or organically adopted shipped products, confirmed recommenders, and sustained work/family obligations.
- **`this_year_planned_additions:` (`+0%` Strict Anti-Inflation Zone):** Upcoming exam retakes, pending competition rounds, unreviewed manuscript drafts, and intentions (*"next semester I will..."*).
  - **Mandatory Rule:** Everything in `this_year_planned_additions` **ALWAYS** contributes **`+0%`** to **Current Verified Odds** (no exceptions).
  - **Calendar & Feasibility Check:** Every planned item is audited against **application submission & file-review cutoffs** (e.g., Nov 1 ED/EA vs. Jan 1–15 RD vs. European/Asian intake windows vs. national exam dates). Items falling between submission cutoff and decision release—or competitions whose official results publish **after** the active cycle's RD review cutoff without a verified post-submission update policy—count as **`+0%`** for the active cycle. Multi-month organic traction targets from scratch inside `6–8 weeks` (e.g., startup traction, indexed peer-reviewed acceptance) count as **`+0%` (Feasibility Trap)** even in Year-End scenarios; MOOCs/generic certificates remain **permanently `+0%`** in both columns; and for Grade 12 fall applicants, a June Year-End scenario falls outside the active application cycle.
  - **Optional Year-End Scenario (`request_year_end_scenario: true`):** Only when the user explicitly requests admission odds **AND** sets `request_year_end_scenario: true` does `admit-admissions-officer` display a separate **Year-End Scenario** column showing what odds *would* shift to **if** submission-feasible, non-MOOC milestones verify before cutoffs—never blended into **Current Verified Odds**.

---

## 3. Stage 2B — Country-Isolated Ecosystem Research & 3-Layer Funnel (`admit-country-researcher`)

### 3.1 Country Ecosystem Isolation
Each application track (`plans.plan_a`, `plans.plan_b`, `plans.plan_c`) MUST be researched inside an isolated regulatory and admissions bubble via a dedicated `admit-country-researcher` pass per distinct country:
- **Never** project U.S. Common Data Set (CDS), Early Decision binding agreements, holistic extracurricular weighting, or legacy hooks onto European public technical universities or centralized national-exam admissions.
- **Never** assume domestic merit funding rules transfer across borders; separate EU vs. non-EU seat quotas (`eu_citizenship_or_residency`); collide statutory tuition + student-visa blocked-account minimums (e.g., Germany `Sperrkonto`) against `financial_aid.max_annual_budget_usd` (or `plan_aid_overrides`); and check cashflow timing mismatches between upfront pre-enrollment solvency proof and post-visa scholarship payouts (e.g., `Universitaly` + `ISEE Parificato` + post-visa `DSU`).

### 3.2 The General → Specific → De Facto Mandatory Funnel
For each country and target university, `admit-country-researcher` executes a strict **3-Layer Funnel**:

| Funnel Layer | Scope | Primary Sources & Questions Answered |
| :--- | :--- | :--- |
| **Layer 1: Country-Wide Official Institutions** | National higher-ed ministries, central admissions portals (Common App, UCAS, Uni-Assist, national exam boards), visa & language bodies, national scholarship agencies | Legal eligibility of applicant's high school diploma (`curriculum_and_school_type`), credential equivalence, national quota/seat rules, statutory tuition/visa financial proof minimums |
| **Layer 2: University & Major Specifics** | Official university admissions pages, Common Data Set (`B2`, `C1`, `C7`, `C9`, `C21`, `H6`, `H7`), department/faculty handbooks | International vs. domestic pool splits, direct-admit major caps (CS/Engineering), round-specific need-blind/need-aware aid policy, required prerequisite subjects/exams, exact application deadlines |
| **Layer 3: De Facto Mandatory Layer** *(Dolaylı / Fiilî Zorunlu)* | **Unspoken competitive reality** uncovered by cross-checking Layer 2 admissions behavior with admitted/rejected evidence | Requirements labeled "optional" or omitted from bare-minimum rules that are **functionally mandatory** to remain competitive in the applicant's sub-pool |

**Why Layer 3 (De Facto Mandatory) Is Non-Negotiable:**
Universities routinely publish minimal legal thresholds (e.g., *"Test-Optional"*, *"minimum B2 English"*, *"no formal CS prerequisites beyond general diploma"*) while actual international admit cohorts clear far stricter unspoken bars:
- Applying "test-optional" from a **non-feeder national public high school** with no AP/IB track often triggers an **unspoken readability failure**—making high SAT/ACT or external AP/Olympiad validation **de facto mandatory** to prove quantitative readiness.
- Applying to an impacted **Direct-Admit CS** division with zero shipped technical artifacts or external computing validation passes formal eligibility yet fails Layer 3 competitive differentiation.
- In European merit/public systems, nominal B2 language cutoffs may satisfy enrollment paperwork while C1 mastery or specific math entrance-test percentiles are **de facto mandatory** to pass competitive seat caps or scholarship cutoffs.

### 3.3 Forensic Common Data Set Auditing (`admit-cds-analyst`)
For U.S. / CDS-publishing targets (`[CDS-NOT-APPLICABLE]` otherwise), [`admit-cds-analyst`](../skills/admit-cds-analyst/SKILL.md) runs in Track 2B-CDS alongside `admit-country-researcher`, sourcing exclusively primary `.edu` Institutional Research disclosures (tagging outdated PDFs predating test-required or need-blind shifts **`[CDS-STALE]`** and blank splits **`[CDS-UNPUBLISHED]`**):

1. **Section C7 19-Factor Weight Matrix & Myth-Busting:** Separates core `Very Important` pillars (`Rigor`, `Academic GPA`, `Application Essay`, `Recommendation(s)`, `Extracurricular activities`, `Talent/ability`, `Character/personal qualities`) from `Not Considered` / `Considered`-only noise—issuing hard `+0%` busywork bans to `admit-roadmap-architect` against virtual-tour/webinar chasing (`Level of applicant's interest: Not Considered` at T20 pools) and passive charity-hour padding (`Volunteer work: Considered` only).
2. **Section C9–C12 Academic Floor & Test-Optional Trap Detector:** Extracts 25th–75th SAT/ACT percentiles, `% submitting`, top-10% class rank share, and GPA distribution; flags when high `C9` submission shares and steep math percentiles contradict nominal "test-optional" rhetoric.
3. **4-Step CDS H6 International Aid Elimination Filter:**
   - **Step 1 (Existence Gate):** Stamps **`[CDS-ZERO-INTL-AID]`** and triggers hard financial elimination whenever `CDS H6` checks *"aid is not available"* or reports `0` / `$0` nonresident awards (e.g., CMU, U.S. public flagships).
   - **Step 2 (Policy Gate):** Verifies Need-Blind + 100% Demonstrated Need status per citizenship and round.
   - **Step 3 (Pool & Coverage Gate):** Checks `H6` recipient headcount (`<20` total = symbolic pool bottleneck) and `H6 Average Award / Section G COA` vs. `max_annual_budget_usd`.
   - **Step 4 (H7 & H2A Gate):** Schedules `CSS Profile`/`ISFAA` deadlines, exposes Year-1-only international aid lockout rules, and distinguishes `H2A = $0` need-only pools from token `$5k–$15k` merit traps.

---

## 4. Stage 2C & Stage 2D — 3-Platform Scouts & Opportunity Discovery

### 4.1 3-Platform Scout Roles, Bias Filters & Pre-Admit Cutoff

Each platform scout delivers bounded empirical signals tagged cleanly by source and partitioned strictly by **Country / Plan** when multi-country targets are audited. No scout may override primary Layer 1 / Layer 2 institutional disclosures. Scouts report **`[FULL]`** only when open indexed text/context and primary sources verify cleanly; if queries are blocked, rate-limited, or login-gated, the scout MUST report **`[ACCESS-LIMITED]`** rather than guessing missing data.

| Scout Skill (EN / TR) | Epistemic Role & Output Tag | Mandatory Bias & Noise Filters |
| :--- | :--- | :--- |
| **`admit-reddit-scout`** / `admit-reddit-scout-tr` | Qualitative admit vs. reject pattern comparison, high-stat rejection failure modes, need-aware aid displacement evidence, unspoken departmental norms.<br>Tag: **`[REDDIT-SIGNAL]`** / `[REDDIT-SİNYAL]` | • **Self-selection bias:** Extreme-stat applicants and dramatic upsets over-post.<br>• **U.S.-domestic skew & `n = 1` ban:** Never extrapolate a rule from a single post; `MEDIUM`/`HIGH` require `>= 3` independent cases or official corroboration.<br>• **Strict noise exclusion:** Exclude `[MISSING-CONTEXT]`, `[UNDATED]`, contradictory timelines (do not leak as `LOW`); flag throwaway/new accounts.<br>• **Zero rate calculation:** Never derive an empirical acceptance % from subreddit threads. |
| **`admit-x-scout`** / `admit-x-scout-tr` | Real-time policy reversals (test-optional shifts, aid-budget freezes), official dean statements, cycle-specific deadline or quota changes.<br>Tag: **`[X-SIGNAL]`** / `[X-SİNYAL]` (`[FULL]` vs `[ACCESS-LIMITED]`) | • **Viral / engagement-bait & `n = 1` ban:** Single posts are `LOW` at best (`+0%` base-rate impact); `MEDIUM`/`HIGH` require `>= 3` independent posts or official/named AO backing.<br>• **Commercial promo & noise exclusion:** Strictly exclude paid coaching ads, `[MISSING-CONTEXT]`, `[UNDATED]`, and contradictory timelines from core signals.<br>• **Survivorship hype filter:** Require corroboration from official Layer 1/Layer 2 sources before altering calibration assumptions. |
| **`admit-linkedin-scout`** / `admit-linkedin-scout-tr` | Pre-matriculation benchmark of enrolled students' concrete high school credentials: certifications, shipped projects, research publications, competition awards.<br>Tag: **`[LINKEDIN-PRE-ADMIT-SIGNAL]`** / `[LINKEDIN-ÖN-KABUL-SİNYAL]` | • **`POST-ADMIT CONTAMINATION BAN` (Independent per-profile `admission_year`):** Extract `admission_year` from each profile's own `Education` record (never from user's `expected_graduation_year`; forbid `grad_year - 4` fallback on missing start years; handle transfers via initial college entry or exclude). Strictly exclude anything dated `>= Fall admission_year` (`Aug/Sep/Oct`).<br>• **`[POST-DECISION / PRE-MATRICULATION]` (`Apr–Aug`, post-ED `Jan–Aug`):** Exclude from Section 2 Pre-Admission table cell (`+0%` causal weight) and move to Section 3.<br>• **Undated & monthless-span exclusion:** Bare `"Issued YYYY"` or monthless spans starting in `admission_year` (e.g., `2024–2026`) are tagged **`[DATE-UNVERIFIED — EXCLUDED FROM CORE SIGNAL]`** and counted via **`Excluded Undated Items Count`**. |

### 4.2 Eligibility- & Budget-Filtered Opportunity Discovery (`admit-opportunity-scout`)
`admit-opportunity-scout` identifies external competitions, research programs, fellowships, and merit/need-funded summer institutes aligned with `opportunity_preferences` (`preferred_formats`, `max_program_cost_usd`, `requires_program_scholarship`, `weekly_extra_hours_available`) while enforcing three hard gates before passing candidates to Stage 3:
1. **Hard Eligibility Gate (`[INELIGIBLE — EXCLUDED]`):** Any opportunity whose official eligibility rules violate `student_status.age`, `student_status.date_of_birth_year`, `student_status.citizenship`, `eu_citizenship_or_residency`, `current_grade` (e.g., *"U.S. citizens / permanent residents only"*, *"rising seniors only"* for a Grade 10/11 applicant, or minimum age `18` for a 15–16-year-old), or `max_program_cost_usd` (e.g., `$8,000` tuition with no international financial aid when `requires_program_scholarship: true`) MUST be tagged **`[INELIGIBLE — EXCLUDED]`** and never recommended as actionable.
2. **Official URL & Primary Source Verification:** Every candidate opportunity MUST carry a verified `official_url` pointing to the organizing institution's primary page (or `[ACCESS-LIMITED]` / `[UNVERIFIED]` if unavailable).
3. **Official Calendar Discipline (`[CALENDAR-UNVERIFIED / PENDING OFFICIAL RELEASE]`):** Never guess or extrapolate next-cycle application deadlines, exam windows, or result announcement dates when the official program calendar for the target cycle has not been published. Tag unannounced dates **`[CALENDAR-UNVERIFIED / PENDING OFFICIAL RELEASE]`** and cite prior-cycle dates strictly as labeled historical reference only.

---

## 5. Stage 3A — Quantitative Calibration, Base Rates & Financial Aid Multipliers (`admit-admissions-officer`)

### 5.1 Reading Institutional Data & Pool Separation (CDS Benchmarks)
For U.S. targets (and analogously structured institutions), `admit-admissions-officer` anchors to primary institutional disclosures:
- **CDS B2:** Total enrolled nonresident undergraduates (`~B2 / 4` ≈ annual matriculating international cohort).
- **CDS C1 & C21:** Total applicants, admits, enrollees, Early Decision / Early Action counts, and nonresident splits.
- **CDS C7 & C9:** Selection factor weights and middle 50% SAT/ACT/GPA distributions (noting enrolled medians often understate unhooked international CS cutoffs).
- **CDS H6 & H7:** Nonresident financial aid availability, count and % of enrolled nonresidents receiving aid, average dollar grant, and required forms (CSS Profile, ISFAA).

**Core Anchoring Rules:**
1. **Domestic vs. International Separation:** Never anchor an international applicant to a university's headline acceptance rate. International pools routinely clear **2x to 5x lower** than domestic pools (often capped near ~10%–14% of the class). When exact international split rates are unpublished, explicitly state **"Official international admit rate unpublished"** and derive an `[ESTIMATED]` band from `CDS B2 / 4`, typical yield, and applicant volume.
2. **Unhooked ED Discount:** Headline ED rates concentrate recruited varsity athletes, legacy/development cases, and domestic partner-pipeline cohorts. Remove estimated hooked seats from numerator and denominator before setting an **unhooked ED base rate**, and note when need-aware colleges defer high-need internationals from ED to RD.

### 5.2 Financial Aid Multipliers & The Need-Blind Volume Paradox
Financial aid policy MUST be verified independently for **citizenship** AND **round**:

| Applicant Aid Tier | Need-Blind (for Citizenship & Round) | Need-Aware (for Citizenship & Round) |
| :--- | :--- | :--- |
| **`full_pay`** (`EFC >= COA`) | Baseline (`1.0x`) — still compressed by international pool cap. | Advantage vs. pooled international rate (`~1.2x–1.6x` depending on aid budget pressure). |
| **`partial_aid` (low-need)** (`EFC ~$55k–COA`) | Baseline (`1.0x`). | Mild–moderate penalty (`~0.65x–0.90x [ESTIMATED]` vs. full-pay international) reflecting limited grant draw from `CDS H6` budget while losing the full-pay cash cushion. |
| **`partial_aid` (moderate/high-need)** (`EFC ~$10k–$55k/yr`) | Baseline (`1.0x`). | High-need partial (`~$10k–$25k/yr`) behaves near `full_aid` (`~0.25x–0.5x`); moderate partial (`~$25k–$55k/yr`) carries a moderate penalty (`~0.5x–0.8x` vs. full-pay international) based on `CDS H6` budget consumption. |
| **`full_aid`** (`EFC $0–$10k/yr`) | Baseline (`1.0x`), no individual aid penalty, **BUT compressed by the Need-Blind Volume Paradox** (massive global applicant surges against fixed international seats frequently yield `~1%–3% [ESTIMATED]` base rates). | **Severe penalty (`~0.2x–0.5x`, i.e., 2x–5x cut)** vs. full-pay or overall international rate. One `~$90k/yr` grant displaces 3–4 partial-aid admits. |

### 5.3 Direct-Admit Major Caps & Academic Floor Gate
- **Direct-Admit / Impacted Majors (CS, AI, Engineering, Data Science):** Internal engineering/CS admit rates often run **2x to 4x lower** than general university rates. Anchor directly to disclosed CS/Engineering rates or apply an explicit **`0.35x–0.65x`** multiplier (`[ESTIMATED]` if unpublished). At open-entry colleges, account qualitatively for demographic/archetype oversupply in dense STEM sub-pools.
- **Academic Floor Gate (Non-Compensatory):** Failing the academic floor (weak GPA in track, avoided rigor, missing Layer 3 external validation from a non-feeder school, or uncompetitive test scores where required/de facto mandatory) imposes a **hard ceiling cap** regardless of extracurricular volume. Clearing the floor at sub-10% schools yields **`+0%` bonus**—it is merely table stakes enabling verified spike credit.

### 5.4 Verified Spike, Fair Credit & Strict Anti-Inflation (`+0%`) Matrix

| Evidence Category | Odds Impact | Calibration Rationale |
| :--- | :---: | :--- |
| **Tier 1: International / Top-Tier National Distinction** (IOI/IMO medal, top national Olympiad finalist, ISEF major award, fully funded `<5%` selective research program, indexed peer-reviewed paper) | **`+Δ%` (Substantial Fair Credit)** | High-scarcity external validation that scales past local grading. Lifts odds meaningfully while respecting pool ceilings. |
| **Tier 2: Organically Adopted Product / Regional–National Merit Distinction** (national honorable mention, selective need-funded program, real users / institutional deployment corroborated by independent mentor LOR) | **`+Δ%` (Moderate–Strong Fair Credit)** | Separates shipped impact from resume-padding. Requires verifiable usage/release metrics. |
| **Tier 3: Local/School-Level Merit & Participation** (school clubs, standard weekend hackathons without selective cutoffs) | **`+0%` to Negligible** | Contextual background only; does not separate files in `<10%` international STEM pools. |
| **Tier 4: Pay-to-Play Summer Programs (`[PAY-TO-PLAY / +0% IMPACT]`)** (high-tuition unselective university pre-college camps, paid publishing agencies) | **`+0%` (Strict Zero)** | Signals ability to pay rather than merit selectivity; zero positive impact and potential budget trap. |
| **Unexecuted Plans & Future Intentions** (`this_year_planned_additions`) | **`+0%` (Strict Zero)** | Intentions are costless. Only shown in a separately labeled **Year-End Scenario** if `request_year_end_scenario: true` and odds requested. |
| **Unreviewed Drafts, Preprints, Routine Weekly Commits, Generic MOOCs & Unshipped Hobby Repos** | **`+0%` (Strict Zero)** | Unvetted work and low-scarcity certificates do not alter admissions screening. |
| **Post-Cutoff Results, Post-Admit LinkedIn Artifacts & Ineligible Programs (`[INELIGIBLE — EXCLUDED]`)** | **`+0%` (Strict Zero)** | Results announced after active cycle cutoffs, post-matriculation items, or ineligible entries cannot affect active-cycle odds. |

### 5.5 Non-U.S. Plan Adaptation (Branch B — Plan B & Plan C)
For European, Asian, UK, or domestic exam-anchored plans:
- Replace U.S. CDS/ED holistic multipliers with **Branch B**: **(1)** binary Layer 1–2 equivalency pass/fail (`min(Ceiling_floor_gate, ...)` sets ineligible credentials to `0%` direct admission or `Studienkolleg`/foundation routing), **(2)** competitive entrance exam / national ranking margin above historical cutoff (assigning **`+0%`** to holistic extracurriculars, LORs, and essays in deterministic exam systems), and **(3)** statutory tuition + student-visa blocked-account / cashflow solvency (`max_annual_budget_usd` or `plan_aid_overrides` + scholarship coverage), separating **Admission-Only** vs. **Visa-Affordable** odds in the probability table.
- Every numeric probability remains explicitly tagged **`[ESTIMATED]`**, and missing variables remain **`[MISSING / ESTIMATED]`**.

---

## 6. Stage 3B & Stage 4 — Prestige Evaluation (`admit-prestige-evaluator`) & Student Approval Gate

### 6.1 Tier 1–4 Prestige Scale & Pay-to-Play Summer School Trap Filter
`admit-prestige-evaluator` audits both existing `verified:` activities and candidate opportunities returned by `admit-opportunity-scout` against four strict criteria: **selectivity rate**, **external independent adjudication**, **financial barrier vs. aid availability**, and **deadline/result alignment with the application cycle**:

| Tier | Prestige Definition | Pay-to-Play & Cost Gate | Admissions Calibration Weight |
| :---: | :--- | :--- | :--- |
| **Tier 1** | `<5%` global/national selection, international Olympiad team/medals, ISEF major awards, fully funded elite research programs, peer-reviewed indexed first-author papers. | Tuition-free or full-need-funded; merit determines entry. | High Fair Credit (`+Δ%`) if verified pre-cutoff. |
| **Tier 2** | `~5%–20%` competitive national/regional honors, merit-funded selective summer institutes, multi-hundred-user shipped open-source/commercial software with independent mentor validation. | Free, nominal fee, or full scholarship available. | Moderate–Strong Fair Credit (`+Δ%`). |
| **Tier 3** | School/local awards, routine club leadership, non-selective regional fairs, minor hackathon attendance. | Low/no cost, low selectivity. | Contextual only (`+0%` spike lift). |
| **Tier 4** | Unselective or pay-gated pre-college summer programs (`$3,000–$12,000+` tuition on famous campuses with broad GPA bars), paid "guaranteed research publication" vendors, generic MOOCs, participation certificates. | **Flagged `[PAY-TO-PLAY / +0% IMPACT]`** whenever tuition buy-in substitutes for genuine competitive selection. | **Strict `+0%`** (quarantined as a trap; never lifts odds). |

In addition, `admit-prestige-evaluator` enforces:
- **`[INELIGIBLE — EXCLUDED]`:** Immediately eliminates any opportunity failing `age`, `date_of_birth_year`, `citizenship`, `current_grade`, or `max_program_cost_usd` rules.
- **Post-Cutoff Result Gate:** If an otherwise Tier 1/Tier 2 competition's official results are released *after* a round's file-review cutoff (e.g., March results vs. Jan 1 RD cutoff without verified post-submission update rules), it is explicitly marked **`+0%` for the active cycle** (useful only for waitlist/reapplication or future cycles).

### 6.2 Stage 4 — Mandatory Student Approval Gate (`[APPROVED-BY-STUDENT]`)
Before `admit-roadmap-architect` builds the execution plan, candidate opportunities passing Stage 3 screening are presented to the student with:
- Official program name & **`official_url`**,
- Verified eligibility status (`age`, `citizenship`, `current_grade`, cost/aid fit),
- Prestige Tier (`Tier 1–3`, never Tier 4 Pay-to-Play),
- Verified application deadline and result-release date (or **`[CALENDAR-UNVERIFIED / PENDING OFFICIAL RELEASE]`**), and
- Weekly hour cost vs. `weekly_extra_hours_available`.

**Hard Gate Rule:** ONLY opportunities explicitly confirmed by the student—tagged **`[APPROVED-BY-STUDENT]`** and recorded under `approved_opportunities:` with `approved_by_student: true` in `profile.yaml`—may enter `admit-roadmap-architect`'s Stage 5 roadmap. Unapproved, skipped, or declined candidates MUST NEVER be silently injected into the student's schedule.

---

## 7. Stage 5 & Stage 6 — Conflict-Checked ROI Roadmap (`admit-roadmap-architect`) & Orchestrator Synthesis

### 7.1 Calendar-Conflict & Deadline-Feasibility Audit
Working in tandem with `admit-admissions-officer`, `admit-roadmap-architect` converts Stages 1–4 into a ranked, time-bounded A/B/C execution plan:

1. **ROI Scoring Formula (Qualitative Priority):**
   $$\text{Action ROI} \propto \frac{\text{Marginal Odds / Eligibility Lift} \times \text{Deadline Feasibility}}{\text{Weekly Hour Cost} \times \text{Opportunity Cost to Plan B/C Floors}}$$
2. **Calendar Collision & Official-Date Verification:**
   - Audits all Plan A/B/C exam dates, submission cutoffs, and `[APPROVED-BY-STUDENT]` deadlines for **same-day (`[COLLISION-CRITICAL]`)** and **same-week (`[COLLISION-SAME-WEEK]`)** collisions (e.g., an approved competition overlapping a mandatory Plan B math entrance exam or Plan C national mock). Collisions are surfaced explicitly and resolved in favor of non-negotiable Plan B/C survival floors unless the student chooses otherwise.
   - Enforces **`[CALENDAR-UNVERIFIED / PENDING OFFICIAL RELEASE]`** whenever official next-cycle dates are unpublished—never inventing dates.
   - Verifies that every planned achievement's **official result release** precedes the target round's submission/file-review cutoff before allowing it into any Year-End Scenario (`+0%` active cycle if post-cutoff).
3. **Strict A/B/C Portfolio & `approved_opportunities` Discipline:**
   - Respects `opportunity_preferences.weekly_extra_hours_available`; protects Plan B (language/math entrance/scholarship deadlines) and Plan C (national exam floors) when Plan A `full_aid` odds sit in single digits (`<5% [ESTIMATED]`).
   - Schedules **zero unapproved opportunities** (Stage 4 Student Approval Gate compliance).
4. **Hard Decision Gates & `+0%` Trap Quarantine:**
   - **Affordability Gate:** Never lock a binding ED application unless Net Price / CSS guidance matches `max_annual_budget_usd` (or verified full-need-met terms fit family cashflow).
   - **Trap Quarantine (`+0%` Busywork & Pay-to-Play Traps):** Explicitly lists `$3k–$12k` pay-to-play summer camps (`[PAY-TO-PLAY / +0% IMPACT]`), MOOCs, generic school club titles, and post-cutoff preprints so the student avoids zero-signal hours.

### 7.2 Stage 6 — Orchestrator Cross-Check (`admit-reality`)
`admit-reality` runs a final epistemic audit across all 10 companion outputs before replying:
- Confirms primary Layer 1 / Layer 2 institutional disclosures and `.edu` CDS tables (`admit-cds-analyst`) override all Stage 2C social scout claims;
- Verifies zero unflagged `[CDS-ZERO-INTL-AID]` schools remain on aid-dependent target lists and zero C7 `Not Considered` demonstrated-interest busywork enters the roadmap;
- Verifies zero post-admit LinkedIn contamination (`POST-ADMIT CONTAMINATION BAN`);
- Verifies On-Demand Probability Gate compliance (zero `%` emitted unless explicitly requested);
- Verifies zero unapproved, ineligible, or pay-to-play items leaked into the roadmap or odds;
- Reconciles `prior_calibration` delta (`+Δ%`, `-Δ%`, or `+0%`).

---

## 8. Universal Epistemic Boundaries

1. **On-Demand Probability Gate:** Numeric probability percentages (`%`) are emitted **ONLY** when the user explicitly requests odds/chances/probability evaluation—overriding `request_year_end_scenario: true` in `profile.yaml` if odds were not requested.
2. **Missing Data Transparency (`[MISSING / ESTIMATED]`):** Never silently invent defaults for missing citizenship, age/DOB, budget/EFC, GPA/rigor, test scores, verified outputs, or deadlines. Flag every gap `[MISSING / ESTIMATED]`, widen probability intervals, and display branch sensitivity (`full_pay` vs. `full_aid`, etc.).
3. **Calendar & Access-Limit Honesty:** Never fabricate unpublished program dates (**`[CALENDAR-UNVERIFIED / PENDING OFFICIAL RELEASE]`**); mark open primary verification **`[FULL]`** only when verified cleanly, and label blocked/login-walled sources **`[ACCESS-LIMITED]`**.
4. **Universal Uncertainty Tagging:** Every probability figure MUST carry **`[ESTIMATED]`** (`[TAHMİNİ]` in Turkish), and unverified institutional splits MUST carry **`[UNVERIFIED]`** or explicit derivation steps.
