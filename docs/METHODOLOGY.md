# Admit Reality Methodology (v2.0)

> **Core Premise:** Selective university admissions is a constrained-seat, budget-bounded, country-specific allocation problem—not a linear point-accumulation game. Standard "Chance Me" calculators fail because they anchor to headline acceptance rates, ignore international and major-specific caps, omit need-aware financial aid penalties, blend rules across incompatible countries, and reward unverified plans or post-admission LinkedIn noise with artificial percentage bumps.

This document specifies the **v2.0 5-stage calibration model** orchestrated by [`admit-reality`](../skills/admit-reality/SKILL.md) / [`admit-reality-tr`](../skills/admit-reality-tr/SKILL.md) alongside the three platform scouts (`admit-reddit-scout`, `admit-x-scout`, `admit-linkedin-scout` and their `-tr` counterparts).

---

> **On-Demand Probability Gate:** Numeric admission probabilities (`%`) are computed and emitted **ONLY when the user explicitly asks for odds/chances/probability evaluation**. This gate takes strict precedence over `this_year_planned_additions.request_year_end_scenario: true` in `profile.yaml`. Every emitted probability figure MUST carry **`[ESTIMATED]`** (`[TAHMİNİ]` in Turkish).

## 1. Architecture Overview: Orchestrator + 3 Platform Scouts

When running in multi-agent environments (Antigravity, Claude Code, Codex), `admit-reality` acts strictly as the **Orchestrator** across a **5-stage pipeline**:

1. **Stage 1 — Profile Audit, Plan Isolation & `+0%` Anti-Inflation Gate:** Splits [`templates/profile.yaml`](../templates/profile.yaml) (`schema_version: "2.0"`) into `verified` vs. `this_year_planned_additions` (`+0%` mandatory) and isolates `plan_a`, `plan_b`, and `plan_c` by country.
2. **Stage 2 — Country-Isolated Ecosystem Research & 3-Layer Funnel:** Independently maps each plan through **Country-Wide Official Authorities → University & Major Specifics → De Facto Mandatory Norms**.
3. **Stage 3 — Multi-Platform Scout Calibration:** Dispatches `admit-reddit-scout`, `admit-x-scout`, and `admit-linkedin-scout` (parallel in subagent mode, sequential in single-agent mode) under strict bias filters and LinkedIn's independent per-profile `admission_year` pre-admit cutoff.
4. **Stage 4 — Quantitative Calibration & Aid/EFC Multipliers *(on-demand when odds requested)*:** Executes either **Branch A** (holistic pools: pool-split base rates, aid multipliers, major caps, floor gate, verified spike lift) or **Branch B** (deterministic/exam/equivalency Plan B & C: binary Layer 1–2 equivalency gate, entrance exam/ranking margin, tuition + blocked-account/scholarship coverage with `+0%` holistic EC weight), plus—only when user requested odds AND `request_year_end_scenario: true`—a separate Year-End Scenario column.
5. **Stage 5 — Brutally Honest, ROI-Ordered A/B/C Roadmap:** Ranks high-ROI actions vs. `+0%` traps and balances time/budget across `plan_a`, `plan_b`, and `plan_c` (or recommends tier rebalancing / urgent Plan B/C creation when warranted).

$$\text{Branch A Estimate} = \min\Big(\text{Ceiling}_{\text{floor\_gate}},\; \text{Anchor}_{\text{unhooked}} \times M_{\text{aid}} \times M_{\text{major}} + \Delta_{\text{verified\_spike\_fit}}\Big)$$

*(For deterministic or exam-threshold countries in Plan B / Plan C (**Branch B**), Stage 4 applies the same $\min(\text{Ceiling}_{\text{floor\_gate}}, \dots)$ clamp across binary prerequisite equivalency, entrance exam score buffers, and tuition/visa-solvency scholarship cutoffs—assigning `+0%` to holistic ECs/LORs/essays, splitting **Admission-Only** vs. **Visa-Affordable** odds when funding gates enrollment, and always tagging estimates `[ESTIMATED]`. Contradictions between social-platform anecdotes and primary Layer 1 / Layer 2 institutional disclosures always resolve in favor of primary institutional sources.)*

---

## 2. Stage 1 — Verified Evidence vs. Planned Additions (`+0%`) & Timeline Audit

Every calibration begins by separating **already verifiable evidence** from **unexecuted plans**:

- **`verified:`** Transcript grades already posted, official SAT/ACT/AP/IB/`national_or_entrance_exams` scores, `english_proficiency` and `additional_language_proficiencies`, externally adjudicated competitions already won, published peer-reviewed outputs or organically adopted shipped products, confirmed recommenders, and sustained work/family obligations.
- **`this_year_planned_additions:` (`+0%` Strict Anti-Inflation Zone):** Upcoming exam retakes, pending competition rounds, unreviewed manuscript drafts, and intentions (*"next semester I will..."*).
  - **Mandatory Rule:** Everything in `this_year_planned_additions` **ALWAYS** contributes **`+0%`** to **Current Verified Odds** (no exceptions).
  - **Calendar & Feasibility Check:** Every planned item is audited against **application submission & file-review cutoffs** (e.g., Nov 1 ED/EA vs. Jan 1–15 RD vs. European/Asian intake windows vs. national exam dates). Items falling between submission cutoff and decision release count as **`+0%`** unless an official post-submission update policy is verified; multi-month organic traction targets from scratch inside `6–8 weeks` (e.g., startup traction, indexed peer-reviewed acceptance) count as **`+0%` (Feasibility Trap)** even in Year-End scenarios; MOOCs/generic certificates remain **permanently `+0%`** in both columns; and for Grade 12 fall applicants, a June Year-End scenario falls outside the active application cycle.
  - **Optional Year-End Scenario (`request_year_end_scenario: true`):** Only when the user explicitly requests admission odds **AND** sets `request_year_end_scenario: true` does the model display a separate **Year-End Scenario** column showing what odds *would* shift to **if** submission-feasible, non-MOOC milestones verify before cutoffs—never blended into **Current Verified Odds**.

---

## 3. Stage 2 — Country-Isolated Ecosystem Research & 3-Layer Funnel

### 3.1 Country Ecosystem Isolation
Each application track (`plans.plan_a`, `plans.plan_b`, `plans.plan_c`) MUST be researched inside an isolated regulatory and admissions bubble:
- **Never** project U.S. Common Data Set (CDS), Early Decision binding agreements, holistic extracurricular weighting, or legacy hooks onto European public technical universities or centralized national-exam admissions.
- **Never** assume domestic merit funding rules transfer across borders; separate EU vs. non-EU seat quotas (`eu_citizenship_or_residency`); collide statutory tuition + student-visa blocked-account minimums (e.g., Germany `Sperrkonto`) against `financial_aid.max_annual_budget_usd` (or `plan_aid_overrides`); and check cashflow timing mismatches between upfront pre-enrollment solvency proof and post-visa scholarship payouts (e.g., `Universitaly` + `ISEE Parificato` + post-visa `DSU`).

### 3.2 The General → Specific → De Facto Mandatory Funnel
For each country and target university, the orchestrator executes a strict **3-Layer Funnel**:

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

---

## 4. Stage 3 — 3-Platform Scout Roles, Bias Filters & Pre-Admit Cutoff

Each platform scout delivers bounded empirical signals tagged cleanly by source and partitioned strictly by **Country / Plan** when multi-country targets are audited. No scout may override primary Layer 1 / Layer 2 institutional disclosures. Scouts report **`[FULL]`** only when open indexed text/context and primary sources verify cleanly; if queries are blocked, rate-limited, or login-gated, the scout MUST report **`[ACCESS-LIMITED]`** rather than guessing missing data.

| Scout Skill (EN / TR) | Epistemic Role & Output Tag | Mandatory Bias & Noise Filters |
| :--- | :--- | :--- |
| **`admit-reddit-scout`** / `admit-reddit-scout-tr` | Qualitative admit vs. reject pattern comparison, high-stat rejection failure modes, need-aware aid displacement evidence, unspoken departmental norms.<br>Tag: **`[REDDIT-SIGNAL]`** / `[REDDIT-SİNYAL]` | • **Self-selection bias:** Extreme-stat applicants and dramatic upsets over-post.<br>• **U.S.-domestic skew & `n = 1` ban:** Never extrapolate a rule from a single post; `MEDIUM`/`HIGH` require `>= 3` independent cases or official corroboration.<br>• **Strict noise exclusion:** Exclude `[MISSING-CONTEXT]`, `[UNDATED]`, contradictory timelines (do not leak as `LOW`); flag throwaway/new accounts.<br>• **Zero rate calculation:** Never derive an empirical acceptance % from subreddit threads. |
| **`admit-x-scout`** / `admit-x-scout-tr` | Real-time policy reversals (test-optional shifts, aid-budget freezes), official dean statements, cycle-specific deadline or quota changes.<br>Tag: **`[X-SIGNAL]`** / `[X-SİNYAL]` (`[FULL]` vs `[ACCESS-LIMITED]`) | • **Viral / engagement-bait & `n = 1` ban:** Single posts are `LOW` at best (`+0%` base-rate impact); `MEDIUM`/`HIGH` require `>= 3` independent posts or official/named AO backing.<br>• **Commercial promo & noise exclusion:** Strictly exclude paid coaching ads, `[MISSING-CONTEXT]`, `[UNDATED]`, and contradictory timelines from Sections 2–3 (log in Section 4 only).<br>• **Survivorship hype filter:** Require corroboration from official Layer 1/Layer 2 sources before altering calibration assumptions. |
| **`admit-linkedin-scout`** / `admit-linkedin-scout-tr` | Pre-matriculation benchmark of enrolled students' concrete high school credentials: certifications, shipped projects, research publications, competition awards.<br>Tag: **`[LINKEDIN-PRE-ADMIT-SIGNAL]`** / `[LINKEDIN-ÖN-KABUL-SİNYAL]` | • **`POST-ADMIT CONTAMINATION BAN` (Independent per-profile `admission_year`):** Extract `admission_year` from each profile's own `Education` record (never from user's `expected_graduation_year`; forbid `grad_year - 4` fallback on missing start years; handle transfers via initial college entry or exclude). Strictly exclude anything dated `>= Fall admission_year` (`Aug/Sep/Oct`).<br>• **`[POST-DECISION / PRE-MATRICULATION]` (`Apr–Aug`, post-ED `Jan–Aug`):** Exclude from Section 2 Pre-Admission table cell (`+0%` causal weight) and move to Section 3.<br>• **Undated & monthless-span exclusion:** Bare `"Issued YYYY"` or monthless spans starting in `admission_year` (e.g., `2024–2026`) are tagged **`[DATE-UNVERIFIED — EXCLUDED FROM CORE SIGNAL]`** and counted via **`Excluded Undated Items Count`**. |

---

## 5. Stage 4 — Quantitative Calibration, Base Rates & Financial Aid Multipliers

### 5.1 Reading Institutional Data & Pool Separation (CDS Benchmarks)
For U.S. targets (and analogously structured institutions), calibration anchors to primary institutional disclosures:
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
| **`partial_aid`** (`EFC ~$10k–$55k/yr`) | Baseline (`1.0x`). | High-need partial (`~$10k–$25k/yr`) behaves near `full_aid` (`~0.25x–0.5x`); moderate partial (`~$25k–$55k/yr`) carries a moderate penalty (`~0.5x–0.8x` vs. full-pay international) based on `CDS H6` budget consumption. |
| **`full_aid`** (`EFC $0–$10k/yr`) | Baseline (`1.0x`), no individual aid penalty, **BUT compressed by the Need-Blind Volume Paradox** (massive global applicant surges against fixed international seats frequently yield `~1%–3% [ESTIMATED]` base rates). | **Severe penalty (`~0.2x–0.5x`, i.e., 2x–5x cut)** vs. full-pay or overall international rate. One `~$90k/yr` grant displaces 3–4 partial-aid admits. |

### 5.3 Direct-Admit Major Caps & Academic Floor Gate
- **Direct-Admit / Impacted Majors (CS, AI, Engineering, Data Science):** Internal engineering/CS admit rates often run **2x to 4x lower** than general university rates. Anchor directly to disclosed CS/Engineering rates or apply an explicit **`0.35x–0.65x`** multiplier (`[ESTIMATED]` if unpublished). At open-entry colleges, account qualitatively for demographic/archetype oversupply in dense STEM sub-pools.
- **Academic Floor Gate (Non-Compensatory):** Failing the academic floor (weak GPA in track, avoided rigor, missing Layer 3 external validation from a non-feeder school, or uncompetitive test scores where required/de facto mandatory) imposes a **hard ceiling cap** regardless of extracurricular volume. Clearing the floor at sub-10% schools yields **`+0%` bonus**—it is merely table stakes enabling Stage 4 spike credit.

### 5.4 Verified Spike, Fair Credit & Strict Anti-Inflation (`+0%`) Matrix

| Evidence Category | Odds Impact | Calibration Rationale |
| :--- | :---: | :--- |
| **International / Top-Tier National Distinction** (IOI/IMO medal, top national Olympiad finalist, ISEF major award, indexed peer-reviewed paper) | **`+Δ%` (Substantial Fair Credit)** | High-scarcity external validation that scales past local grading. Lifts odds meaningfully while respecting pool ceilings. |
| **Organically Adopted Product / Open-Source / Research Traction** (real users, institutional deployment, revenue, corroborated by independent mentor LOR) | **`+Δ%` (Moderate–Strong Fair Credit)** | Separates shipped impact from resume-padding. Requires verifiable usage/release metrics. |
| **Genuine Institutional Fit** (verified prior work aligned with specific labs/curricula) | **`+Δ%` (Minor–Moderate Fit Credit)** | Converts strong academic readiness into cohort fit without generic name-dropping. |
| **Unexecuted Plans & Future Intentions** (`this_year_planned_additions`) | **`+0%` (Strict Zero)** | Intentions are costless. Only shown in a separately labeled **Year-End Scenario** if `request_year_end_scenario: true`. |
| **Unreviewed Drafts, Preprints, Routine Weekly Commits** | **`+0%` (Strict Zero)** | Unvetted work does not alter admissions screening. |
| **Generic MOOC Certificates, Participation Awards, Unshipped Hobby Repos** | **`+0%` (Strict Zero)** | Zero scarcity in selective STEM pools. |
| **Post-Deadline Exams / Competitions & Post-Admit LinkedIn Artifacts** | **`+0%` (Strict Zero)** | Calendar-ineligible or contaminated by post-matriculation progression. |

### 5.5 Non-U.S. Plan Adaptation (Branch B — Plan B & Plan C)
For European, Asian, UK, or domestic exam-anchored plans:
- Replace U.S. CDS/ED holistic multipliers with **Branch B**: **(1)** binary Layer 1–2 equivalency pass/fail (`min(Ceiling_floor_gate, ...)` sets ineligible credentials to `0%` direct admission or `Studienkolleg`/foundation routing), **(2)** competitive entrance exam / national ranking margin above historical cutoff (assigning **`+0%`** to holistic extracurriculars, LORs, and essays in deterministic exam systems), and **(3)** statutory tuition + student-visa blocked-account / cashflow solvency (`max_annual_budget_usd` or `plan_aid_overrides` + scholarship coverage), separating **Admission-Only** vs. **Visa-Affordable** odds in the probability table.
- Every numeric probability remains explicitly tagged **`[ESTIMATED]`**, and missing variables remain **`[MISSING / ESTIMATED]`**.

---

## 6. Stage 5 — Brutally Honest & ROI-Ordered Roadmap (A/B/C Balancing)

A probability number without an actionable, resource-bounded execution plan is incomplete. Stage 5 converts Stages 1–4 into a **ranked roadmap**:

1. **ROI Scoring Formula (Qualitative Priority):** Rank candidate actions by:
   $$\text{Action ROI} \propto \frac{\text{Marginal Odds / Eligibility Lift} \times \text{Deadline Feasibility}}{\text{Weekly Hour Cost} \times \text{Opportunity Cost to Plan B/C Floors}}$$
2. **Enforce A/B/C Portfolio Discipline:**
   - When `plan_a` odds sit in low single digits (e.g., `<5% [ESTIMATED]` for international `full_aid`), **never** recommend sacrificing `plan_b` (language certification, math entrance tests, scholarship deadlines) or `plan_c` (national exam ranking) to chase marginal U.S. extracurricular busywork.
   - Allocate explicit time/focus budgets by grade level (`current_grade`: Grade 10/11 prioritizes academic validation, Layer 3 De Facto Mandatory tests, and scaling one real flagship artifact; Grade 12 prioritizes deadline lock, recommender readability, essays, and Plan B/C safety execution).
3. **Hard Decision Gates & `+0%` Trap Quarantine:**
   - **Affordability Gate:** Never lock a binding ED application unless Net Price / CSS guidance matches `max_annual_budget_usd` (or verified full-need-met terms fit family cashflow).
   - **Trap Quarantine:** Explicitly list attractive-sounding distractions (extra Coursera certificates, generic school club titles, unsubmitted January preprints for ED) in a **`+0%` Busywork Traps** table so the student stops spending scarce hours on zero-signal work.

---

## 7. Universal Epistemic Boundaries

1. **On-Demand Probability Gate:** Numeric probability percentages (`%`) are emitted **ONLY** when the user explicitly requests odds/chances/probability evaluation—overriding `request_year_end_scenario: true` in `profile.yaml` if odds were not requested.
2. **Missing Data Transparency (`[MISSING / ESTIMATED]`):** Never silently invent defaults for missing citizenship, budget/EFC, GPA/rigor, test scores, verified outputs, or deadlines. Flag every gap `[MISSING / ESTIMATED]`, widen probability intervals, and display branch sensitivity (`full_pay` vs. `full_aid`, etc.).
3. **Access-Limit Honesty (`[FULL]` vs. `[ACCESS-LIMITED]`):** Mark open primary verification **`[FULL]`** only when verified cleanly; when Reddit, X, or LinkedIn sources cannot be inspected due to rate limits, authentication walls, or unavailable pages, state **`[ACCESS-LIMITED]`** transparently and rely strictly on verifiable primary data.
4. **Universal Uncertainty Tagging:** Every probability figure MUST carry **`[ESTIMATED]`** (`[TAHMİNİ]` in Turkish), and unverified institutional splits MUST carry **`[UNVERIFIED]`** or explicit derivation steps.
