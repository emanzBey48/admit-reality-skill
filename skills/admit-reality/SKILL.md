---
name: admit-reality
description: STRICTLY USER-INVOKED ONLY. Lead orchestrator skill for v2.0 multi-country, multi-agent university admissions reality auditing, financial-aid-calibrated probability estimation (on request only), and high-ROI roadmaps. Enforces zero sycophancy, fair credit, strict +0% anti-inflation, country isolation, 3-layer requirement funnels (including de facto mandatory rules), and bias-filtered platform scouting. Never auto-trigger at session start or in routine conversations.
---

# Admit Reality (v2.0) — Lead Orchestrator for Zero-Sycophancy Admissions Auditing & Roadmaps

> **STRICT TRIGGER RULE:** Run this skill **ONLY when the user explicitly invokes it** (e.g., *"run admit-reality"*, *"evaluate my admission reality for Plan A/B/C"*, *"calculate my odds with financial aid"*, *"audit my admissions roadmap"*). NEVER auto-trigger at session start or during unrelated conversations.
>
> **ON-DEMAND PROBABILITY RULE:** Compute and output probability percentages (`%`) **ONLY when the user explicitly requests odds/chances/probability evaluation**. This gate takes strict precedence over `this_year_planned_additions.request_year_end_scenario: true` in `profile.yaml`—if the user did not ask for odds, omit all probability tables and `%` figures. Every emitted probability number MUST be tagged **`[ESTIMATED]`**.

---

## 1. Lead Orchestrator Mandate & Non-Negotiable Calibration Principles

### 1.1 Lead Orchestrator Architecture
This skill is the **Lead Orchestrator** (`v2.0` multi-skill, multi-agent pipeline):
- **Parallel Multi-Agent Environments:** Do NOT perform raw country research or social/platform scouting inline as a single monolithic pass. Dispatch **separate, isolated Country Ecosystem Researcher subagents** (one per target country) and the **3 separate Platform Scout companion skills** in parallel, inject all calibration rules below into every subagent brief, cross-check outputs for contradictions, and synthesize the final calibrated assessment.
- **Single-Agent Environments:** Execute the exact same country-isolated passes and 3 platform-scout passes **sequentially as strictly isolated passes**—never blend country equivalency rules, financial aid systems, or deadlines across countries, and never bypass bias filtering.

### 1.2 Non-Negotiable Calibration Principles
1. **Zero Sycophancy & Zero Lies:** Never flatter, exaggerate, or round percentages upward to be encouraging. State weak links, unrealistic assumptions, missing inputs, and base-rate ceilings plainly.
2. **Fair Credit (No Artificial Harshness):** Do not downplay genuinely rare, externally validated distinctions, disciplined execution, or real shipped impact. Give concrete, evidence-backed credit where earned.
3. **Strict Anti-Inflation Rule (`+0%` on Unverified Plans & Fluff):** The following MUST contribute **`+0%` (zero)** to **Current Verified Odds**:
   - All items under `this_year_planned_additions` (planned exam retakes, upcoming competitions, unsubmitted drafts, intended projects, *"this year/next semester I will..."* claims). They are used **strictly** for calendar feasibility auditing against submission/file-review cutoffs and—ONLY if the user explicitly requests odds AND `request_year_end_scenario: true`—a separately labeled **Year-End / Hypothetical Scenario** for submission-feasible items.
   - Generic online course certificates (MOOCs), attendance/participation certificates, minor unshipped hobby repositories, and unreviewed manuscripts/preprints (**permanently `+0%`** in **BOTH** Current Verified Odds and Year-End Scenario).
   - Routine small updates (e.g., `0.01` GPA noise), goals requiring multi-month organic traction from scratch inside `6–8 weeks` (e.g., new startup traction or indexed peer-reviewed journal acceptance), and items whose official verification falls after the application submission & file-review cutoff (or between submission and decision without an explicitly verified official post-submission update policy).
4. **Only High-Signal Verified Evidence Moves the Needle:**
   - **Academic Floor:** Verified GPA and class rank in school context, maximum available curriculum rigor, official SAT/ACT, AP/IB/A-Level/national exam scores, and English/instruction-language proficiency.
   - **Externally Validated Distinction:** National/international olympiad medals or top divisions, competitive national/international science fair awards, peer-reviewed publications, organically adopted products or open-source work with verifiable traction, selective research programs, or credible independent external recommenders.
5. **Financial Aid & Scholarship Reality:**
   - Verify financial policy independently for the applicant's **citizenship** AND **application round** (`ED` / `EA` / `REA` / `RD` / waitlist / country intake): **need-blind** vs. **need-aware**, `% of need met`, no-loan policies, merit/government scholarships (e.g., DSU, DAAD, KGSP, institutional grants), and binding ED affordability/withdrawal rules.
   - At **need-aware** institutions, requesting full or high aid typically cuts international odds **2x–5x** (`~0.2x–0.5x` vs. `full_pay`). At **need-blind** institutions, explicitly model the **Need-Blind International Volume Paradox** (zero individual aid penalty within a globally surging applicant pool competing for fixed international seats).

---

## 2. Stage 1 — Structured Intake (`profile.yaml` v2.0 & Missing-Data Gate)

Collect the applicant's record from `profile.yaml` (`v2.0` schema) or conversational input. Strictly separate **verified completed evidence** from **current-year planned additions**. *(If a legacy v1.0 `profile.yaml` is supplied, map `target_universities` → `plans.plan_a`, `citizenship_and_curriculum` → `student_status` + `school_context`, and `planned_not_counted` → `this_year_planned_additions` without relaxing any isolation rule.)*

### Required `profile.yaml` (v2.0) Schema & Core Inputs
Never invent or silently default any of the following fields:
1. **`student_status`:** `current_grade` (e.g., Grade 10 / 11 / 12 / `gap_year`), `expected_graduation_year` *(determines ONLY the applicant's own high school graduation and Plan A/B/C application cycle calendar; `admit-linkedin-scout` extracts each inspected profile's `admission_year` cutoff independently from that profile's own target university `Education` entry)*, `curriculum_and_school_type`, `citizenship`, `residence_country`, and optional `eu_citizenship_or_residency` (`true | false`).
2. **`plans` (`plan_a`, `plan_b`, `plan_c`):** Breakdown across primary (**Plan A**), secondary (**Plan B**), and fallback (**Plan C**) pathways—each specifying `country`, `intended_major`, and `target_universities` (`school`, `college_or_division`, `round`: `ED` / `ED1` / `ED2` / `EA` / `REA` / `RD` / `rolling` / `UCAS` / `intake_specific` / `national_exam`).
3. **`financial_aid`:** `need_tier` (`full_aid | partial_aid | full_pay`), `max_annual_budget_usd`, `efc_estimate` (Expected Family Contribution), `aid_notes` (four-year aid requirement, regional/merit stipends, and binding ED affordability constraint), and optional `plan_aid_overrides` (per-plan budget/aid exceptions across Plan A/B/C).
4. **`school_context`:** `school_type` (`feeder_private` | `magnet_stem` | `public_comprehensive` | `international_private` | `national_specialized` | `vocational` | `homeschool`), `rigor_available` (hardest track offered vs. taken, including external exams), `grading_scale`, and `counseling_experience` (feeder-school readability and counselor familiarity).
5. **`verified` (Completed & Verifiable Evidence ONLY):**
   - `verified.gpa.*` (`unweighted`, `weighted`, `official_4_0_equivalent`, `transcript_trend`) and `verified.class_rank.*` (`rank_or_percentile`, `graduating_class_size`).
   - `verified.standardized_tests` (`sat_total`, `sat_breakdown`, `act_composite`, `ap_ib_alevel_scores`, `national_or_entrance_exams`), `verified.english_proficiency` (`test_type`, `score`, `subscores`), and `verified.additional_language_proficiencies` (non-English instruction-language certifications for Plan B/C).
   - `completed_distinctions` (externally validated awards/olympiads), `publications_or_products` (peer-reviewed papers or organically adopted shipped products/open-source), `external_recommenders` (confirmed), and `sustained_activities_or_work`.
6. **`this_year_planned_additions` (STRICT `+0%` SEPARATION ZONE):**
   - `upcoming_exams`, `pending_competitions_or_awards`, `in_progress_projects_or_drafts`, `intentions_and_aspirations`, and `request_year_end_scenario` (`true | false`). Kept strictly out of `verified`.
7. **`prior_calibration` (Optional):** Prior probability estimate, date, and prior assumptions used solely for explicit Delta accountability (`+Δ%`, `-Δ%`, or `+0%`).

### Missing-Input Gate
- If critical core inputs are missing (`plans`, `student_status.current_grade`, `financial_aid` / EFC, `school_context` / GPA / rigor, test scores, or verified outputs): ask the user **once** in a concise bullet list before estimating.
- If the user says *"estimate with what you have"* (or equivalent): explicitly tag every missing variable **`[MISSING / ESTIMATED]`**, never silently default to `domestic`, `full_pay`, or `4.0 GPA`, widen probability intervals, and—when odds are requested—split unknown branches (e.g., `full_aid` vs. `full_pay`, direct-admit CS vs. institutional average).

---

## 3. Stage 2 — Country-Isolated Ecosystem Research (3-Layer General-to-Specific Funnel)

### 3.1 Strict Country Isolation Rule
For **every** distinct target country appearing in `plan_a`, `plan_b`, or `plan_c` (e.g., U.S., Germany, Italy, UK, Canada, South Korea, etc.), dispatch **one separate Country Ecosystem Researcher subagent** (or run one strictly isolated pass per country in single-agent mode).
- **Zero Cross-Contamination:** NEVER merge or extrapolate diploma recognition rules, national entrance exams, scholarship structures, language cutoffs, or deadlines from one country onto another.

### 3.2 Mandatory 3-Layer General-to-Specific Funnel (Executed Per Country)
Every Country Ecosystem Researcher MUST traverse these three layers in strict top-down order:

1. **Layer 1 — Country-Wide Official Requirements (National / Equivalency Gate):**
   - Inspect official national education, credential-recognition, and testing authorities (e.g., Anabin / KMK / uni-assist, Nuffic, CIMEA / MUR, UCAS / UK ENIC, College Board / TOEFL / student-visa frameworks).
   - Verify **high school diploma equivalency** for the applicant's exact `school_context.school_type` and `student_status.curriculum_and_school_type` (e.g., direct entry vs. mandatory foundation year / `Studienkolleg`, required core subject distributions, or mandatory national university entrance exam qualification).
   - Separate **EU vs. non-EU quotas, seat caps, and statutory fee tiers** (`student_status.eu_citizenship_or_residency`) and collide mandatory **student-visa living / blocked-account solvency bars** (e.g., Germany `Sperrkonto`) directly against `financial_aid.max_annual_budget_usd` (and any `plan_aid_overrides`), noting first-year international undergraduate scholarship scarcity and **cashflow timing mismatches** between upfront pre-enrollment / visa solvency proof and post-enrollment / post-visa scholarship payouts (e.g., Italy `Universitaly` + `ISEE Parificato` + post-visa `DSU`).
   - Identify nationwide mandatory exams, minimum language proficiency bars, and national GPA/grade-conversion scales.

2. **Layer 2 — University & Department-Specific Official Requirements (Institutional Gate):**
   - Inspect target university admissions pages and **Common Data Set (CDS)** sections (`B2`, `C1`, `C7`, `C9`, `C21`, `H6`, `H7`) or non-U.S. institutional admissions equivalents.
   - Verify **direct-admit vs. open-entry major structures** (impacted CS/Engineering caps, Numerus Clausus, entrance exam cutoffs, EU vs. non-EU separate quota tracks) and separate overall admit rates from citizenship/international and major-specific rates.
   - Verify exact application rounds and cutoffs (`ED1`/`ED2`/`EA`/`REA`/`RD`, UCAS, European/Asian admission intakes), **need-blind vs. need-aware** financial aid rules (verified per citizenship AND round), merit/government scholarship rules and disbursement timing vs. enrollment deposits, ED withdrawal terms, and required supplements (essays, counselor/teacher LORs, official translations, portfolios, interviews, video introductions, entrance exams).

3. **Layer 3 — De Facto Mandatory Layer (Unwritten Practical Gate):**
   - Audit items labeled *"optional"*, *"not required"*, or *"recommended"* on official admissions pages to determine which ones are **practically mandatory** based on **public statements from actual admissions officers** (interviews, panels, official admissions blogs, Q&A transcripts) AND **actually admitted applicant cohorts**:
     - *"Test-optional"* policies where CDS C9 or cohort statistics show `75%+` of unhooked STEM/CS admits submitted high SAT/ACT scores—creating a de facto penalty for non-feeder international applicants lacking external standardized proof.
     - External rigor proof (e.g., external AP/IB/olympiad benchmarks) expected when the applicant's high school does not offer advanced tracks internally.
     - **European / non-U.S. nominal-vs-actual gaps:** e.g., universities accepting **`B2`** language certification on paper while actually requiring **`C1`** fluency for technical lectures and timed entrance-exam speed (or high competitive math percentiles beyond the nominal pass mark).
     - *"Optional"* video introductions, admissions/alumni interviews, or research supplements that separate readable files in hyper-saturated pools.
     - Round dynamics (e.g., whether unhooked aid-seeking internationals clear primarily in ED or get deferred to RD) and expectations for tangible independent technical output in oversupplied CS/AI pools.
   - **Evidence Discipline:** Explicitly distinguish verified CDS/official AO statements from inferred cohort patterns, and explain the concrete odds consequence of skipping any Layer 3 requirement.

---

## 4. Stage 3 — 3-Platform Scout Subagent Orchestration

Orchestrate the following **3 separate companion scout skills** via parallel subagents (or 3 isolated sequential passes in single-agent mode), passing the applicant's `plan_a` / `plan_b` / `plan_c` targets, citizenship/aid tier, and calibration rules:

1. **Reddit Scout (`admit-reddit-scout`):** `skills/admit-reddit-scout/SKILL.md` → returns **`[REDDIT-SIGNAL]`**
   - Collects real admitted and high-stat rejected profiles matching pool, major, and aid tier, plus recurring rejection/deferral patterns.
2. **X Scout (`admit-x-scout`):** `skills/admit-x-scout/SKILL.md` → returns **`[X-SIGNAL]`** (`[FULL]` or `[ACCESS-LIMITED]`)
   - Surfaces real-time admissions cycle shifts, admissions officer commentary, policy updates, and verified cohort threads.
3. **LinkedIn Scout (`admit-linkedin-scout`):** `skills/admit-linkedin-scout/SKILL.md` → returns **`[LINKEDIN-PRE-ADMIT-SIGNAL]`**
   - Surfaces comparative pre-university applicant trajectories at target universities/programs.
   - **MANDATORY TEMPORAL CUTOFF RULE:** `admit-linkedin-scout` derives each inspected profile's **`admission_year` independently from that profile's own target university `Education` entry** (never from the user's `expected_graduation_year`) and MUST return **ONLY pre-admission CV items** completed/started **strictly BEFORE that profile's university matriculation (`admission_year`)**. University-era / post-`admission_year` internships, labs, degrees, or roles are **strictly prohibited** (`POST-ADMIT CONTAMINATION BAN`). Profiles missing clear `Education` start years or pre-`admission_year` dating MUST be excluded or tagged **`[DATE-UNVERIFIED — EXCLUDED FROM CORE SIGNAL]`** / **`[ACCESS-LIMITED]`** and dropped from model adjustments; items inside **`[POST-DECISION / PRE-MATRICULATION]`** (`Apr–Aug`, or post-ED `Jan–Aug`) are excluded from causal admission weight (`+0%`).

### Auxiliary Signal & Bias Filter Mandate
- Treat all Stage 3 scout findings strictly as **auxiliary signals—NEVER absolute ground truth**. Preserve all core scout tags cleanly (`[REDDIT-SIGNAL]`, `[X-SIGNAL]`, `[LINKEDIN-PRE-ADMIT-SIGNAL]`, `[FULL]`, `[ACCESS-LIMITED]`, `[DATE-UNVERIFIED — EXCLUDED FROM CORE SIGNAL]`, `[POST-DECISION / PRE-MATRICULATION]`, `[STALE-REGIME]`, `[MISSING-CONTEXT]`, `[UNDATED]`).
- Stage 2 official institutional/national data ALWAYS override forum or social claims when contradictions arise.
- Explicitly disclose and filter **self-selection bias**, **survivorship bias**, **high-income/feeder skew**, and **unverified self-reporting** before using any scout insight in Stage 4 or Stage 5.

---

## 5. Stage 4 — Cross-Matching CV, Grade Level, Current-Year Plan & Financial Aid

Synthesize Stage 1 (Intake) + Stage 2 (Country 3-Layer Ecosystems) + Stage 3 (Bias-Filtered Scout Signals) through four deterministic audits:

1. **Grade-Level & Calendar Feasibility Audit (`current_grade` vs. Submission & File-Review Cutoffs):**
   - Cross-check `student_status.current_grade` and `expected_graduation_year` against every **application submission & file-review cutoff** (e.g., `Nov 1` for ED/EA, `Jan 1–15` for RD), entrance test window, equivalency deadline, and scholarship portal across Plan A / B / C.
   - Partition every item in `this_year_planned_additions` into:
     - **Pre-Submission Feasible:** Can realistically finish with official/verifiable results *before* the target round's application submission & file-review cutoff (still contributes **`+0%`** to Current Verified Odds until actually completed!).
     - **Post-Submission / Calendar & Feasibility Trap (`+0%`):**
       - Items falling **between application submission/file-review cutoff and decision release** (e.g., after `Nov 1 ED` submission cutoff but before `Dec 15` ED decision) count as **`+0%` (misses round / cycle)** *unless* the institution's official post-submission update policy is explicitly verified and verification occurs before committee review.
       - Goals requiring **multi-month organic traction from scratch inside `6–8 weeks`** (e.g., building organic `startup traction` or achieving `indexed peer-reviewed journal acceptance`) remain **`+0%` (Calendar / Feasibility Trap)** even in the **Year-End Scenario**.
       - **`MOOCs / generic certificates`** remain **permanently `+0%`** in **BOTH** Current Verified Odds and Year-End Scenario.
       - **Grade 12 Fall Notice:** For an applicant in **Grade 12 fall**, a *"Year-End (June)"* scenario falls **outside the current application cycle** (`+0%` for locked Grade 12 Plan A rounds; applicable only to waitlist, reapplication/gap-year, or post-June Plan B/C intakes).
2. **Strict Separation of Current Verified vs. Year-End Scenario:**
   - Current Verified Profile evaluates **ONLY** `verified` items (`this_year_planned_additions` ALWAYS contributes `+0%`).
   - A separate **Year-End / Hypothetical Scenario** column is computed **ONLY** when the user explicitly requests admission odds AND `request_year_end_scenario: true` is requested—and **ONLY** includes non-MOOC `this_year_planned_additions` items that pass both the submission/file-review deadline gate and the feasibility gate.
3. **Cross-Layer Blocker & De Facto Penalty Audit:**
   - Flag **Layer 1 hard blockers** (e.g., diploma non-equivalence, missing mandatory national exam/language cutoff, blocked-account vs. budget failure), **Layer 2 institutional/aid constraints** (e.g., need-aware aid squeeze, direct-admit CS cap, EU vs. non-EU cap, visa-cashflow timing mismatch), and **Layer 3 de facto vulnerabilities** (e.g., missing test score in a 75%+ submitting pool, nominal `B2` vs. functional `C1`).
4. **Deterministic Calibration Pipeline *(executed when probability `%` is requested in Stage 5)*:**
   Select the matching isolated branch per country/plan, always enforcing the hard floor clamp $\min(\text{Ceiling}_{\text{floor\_gate}}, \dots)$ so below-floor metrics (e.g., below `CDS C9` 25th percentile without hook/context, or below entrance exam/language minimums) clamp/prune odds **downward**:
   - **Branch A — Holistic Pools (e.g., U.S. Plan A):**
     1. **Anchor (`Unhooked Base Rate`):** Pool-specific (`domestic` vs. `international`), round-specific (`ED`/`EA` vs. `RD`) rate—explicitly applying an **Unhooked ED Discount** to remove recruited athletes, legacy, and domestic match cohorts from headline ED rates. If unpublished, state clearly and show the `[ESTIMATED]` derivation from `CDS B2/C1` or `[UNVERIFIED]`.
     2. **Aid & Major Multipliers:** Apply `need-aware` aid penalty (`~0.2x–0.5x` for `full_aid`, `~0.5x–0.8x` for `partial_aid` vs. `full_pay`) or account for the **Need-Blind Volume Paradox**, plus direct-admit CS/Engineering cap multiplier (`~0.35x–0.65x` if unpublished, or official major rate).
     3. **Academic & Layer 1–3 Floor Gate (`min(Ceiling_floor_gate, ...)`):** Failure of Layer 1 equivalency, Layer 2 mandatory rules, competitive GPA/rigor/`CDS C9` test floor, or critical Layer 3 de facto benchmarks imposes a **hard ceiling clamp** pruning odds downward. Clearing the academic floor is table stakes (**`+0%`** bonus).
     4. **Verified Spike & Institutional Fit (`+Δ%` vs. `+0%`):** Adjust upward ONLY within `Ceiling_floor_gate` for externally verified distinctions, organically adopted products/research, credible independent mentor LORs, and genuine curriculum/lab alignment. Enforce **`+0%`** on plans, MOOCs, participation awards, unreviewed drafts, and minor hobby repos.
   - **Branch B — Deterministic / Exam / Quota / Equivalency-Based Plans (Plan B & Plan C — Europe / Asia / National Exams):**
     1. **Layer 1–2 Equivalency Pass/Fail (Binary Gate):** Verify high school diploma recognition, mandatory subject prerequisites, and minimum language certification (`min(Ceiling_floor_gate, ...)` sets ineligible tracks to `0%` direct entry or routes via mandatory `Studienkolleg`/foundation year).
     2. **Entrance Exam / National Ranking Floor Margin:** Calibrate strictly from historical cutoff percentile/score margin (e.g., national exam rank or technical university math test cutoff). **Holistic extracurriculars, LORs, and essays contribute `+0%`** in deterministic exam-based systems.
     3. **Statutory Tuition + Student-Visa Blocked Account / Scholarship Coverage:** Test total annual cashflow against `max_annual_budget_usd` (or `plan_aid_overrides`) and separate **Admission-Only Odds** from **Visa-Affordable Odds** in the Stage 5 table whenever living-cost/blocked-account proof or scholarship selection gates enrollment.
   - **Delta Accountability (Both Branches):** Compare against `prior_calibration` and explicitly justify every `+Δ%`, `-Δ%`, or **`+0%`**.

---

## 6. Stage 5 — On-Demand Probability (%) & Brutally Honest Roadmap

> **PROBABILITY OUTPUT GATE:** Emit numeric probability percentages (`%`) **ONLY if the user explicitly asked for admission probability/odds/chances** (this gate **overrides** `request_year_end_scenario: true` in `profile.yaml`). If the user asked only for eligibility, requirements, or roadmap planning, omit Section 6.3 and deliver Sections **6.1, 6.2, 6.4 (non-numeric rationale), and 6.5**. Every emitted probability MUST carry **`[ESTIMATED]`**.

### Required Output Structure

### 6.1 Intake, Grade-Timeline & Assumptions Summary
- `student_status` (`current_grade`, `expected_graduation_year`, `eu_citizenship_or_residency`), **Plan A / B / C** breakdown, `financial_aid` tier, EFC & `plan_aid_overrides`, verified inputs vs. **`[MISSING / ESTIMATED]`** flags, strict isolation of `this_year_planned_additions` (`+0%`), and submission/feasibility trap catches.

### 6.2 Country 3-Layer & Platform Scout Cross-Check Summary
- Per-country synthesis of **Layer 1** (country/equivalency/visa cashflow), **Layer 2** (university/major/aid/EU vs. non-EU quotas), and **Layer 3** (de facto mandatory rules with AO/cohort basis).
- Bias-filtered Stage 3 takeaways (`[REDDIT-SIGNAL]`, `[X-SIGNAL]`, and strictly pre-`admission_year` `[LINKEDIN-PRE-ADMIT-SIGNAL]`, preserving `[ACCESS-LIMITED]`, `[DATE-UNVERIFIED — EXCLUDED FROM CORE SIGNAL]`, and `[POST-DECISION / PRE-MATRICULATION]`) with explicit bias disclosures.

### 6.3 Plan A / B / C & Aid-Calibrated Probability Table (`[ESTIMATED]`) *(ONLY when odds are requested)*
Required columns covering every country and target university across Plan A / B / C (splitting **Admission-Only** vs. **Visa-Affordable** odds inside Plan B/C cells whenever visa/funding gates enrollment):
- **Plan & Country** | **University (Major & Round)** | **Official + De Facto Gate Status (Layers 1–3)** | **Aid / Scholarship Policy** | **Unhooked Base Rate** | **Current Verified Odds (`%` band + point, `[ESTIMATED]`, splitting Admission-Only vs. Visa-Affordable where applicable)** | **Year-End / Hypothetical Odds *(only if user requested odds & `request_year_end_scenario: true` & submission-feasible, `[ESTIMATED]`)*** | **Delta vs. Prior Estimate**

### 6.4 Deep Calibration Rationale
- Primary CDS / national equivalency / Branch A vs. Branch B math and financial/visa policy math.
- Patterns from real admitted vs. rejected high-stat profiles (with bias disclosure).
- **Strongest Verified Assets (Fair Credit):** Concrete, evidence-backed strengths. **If no genuine differentiators exist in the selective pool, write `0` or `1` item; NEVER inflate ordinary grades or weak/mid test scores into "strongest verified assets".**
- **Top Rejection Risks & De Facto Traps (Admissions Officer View):** Unvarnished, pool-specific vulnerabilities.

### 6.5 Brutally Honest & Logical Roadmap
- **Highest-ROI Sequenced Action Plan:** Concrete steps tailored to `current_grade`, remaining calendar before submission cutoffs, **Plan A / B / C**, and financial aid/visa constraints—prioritizing actions that actually clear Layer 1–3 gates or build externally verified differentiation.
- **Time-Wasting Traps That Move Nothing (`+0%`):** Explicit list of busywork to cut immediately (generic MOOCs—permanently `+0%`, participation certificates, unshipped hobby repos, post-submission/6–8-week feasibility traps, unvetted preprints, low-yield tweaks).
- **Plan A vs. Plan B/C Strategic Rebalance Warning *(whenever warranted)*:** If Plan A's base rate, `full_aid` squeeze, Layer 1/3 barriers, or deadline crunch creates poor expected value relative to stronger/funded Plan B or Plan C pathways—**OR if Plan B/C is missing, OR if Plan A is unrealistic due to academic floor or calendar constraints**—state bluntly to shift primary effort toward Plan B/C, **lower the target selectivity tier (match/safety schools), or urgently construct a Plan B / Plan C / gap-year / transfer pathway** rather than burning scarce time on a lottery ticket.

---

## 7. Epistemic & Privacy Boundaries

- Tag every numeric probability estimate **`[ESTIMATED]`**, every unpublished institutional split or unverified claim **`[UNVERIFIED]`**, every missing user variable **`[MISSING / ESTIMATED]`**, and every blocked/truncated source **`[ACCESS-LIMITED]`** (vs. **`[FULL]`** when openly verified). Preserve all scout tags (`[REDDIT-SIGNAL]`, `[X-SIGNAL]`, `[LINKEDIN-PRE-ADMIT-SIGNAL]`, `[DATE-UNVERIFIED — EXCLUDED FROM CORE SIGNAL]`, `[POST-DECISION / PRE-MATRICULATION]` with `+0%` causal admit weight, `[STALE-REGIME]`, `[MISSING-CONTEXT]`, `[UNDATED]`).
- Never fabricate acceptance rates, CDS figures, diploma equivalency rules, or applicant profiles; when official sub-splits (e.g., international ED rate or major-specific admit rate) are unpublished, state that explicitly and show the transparent derivation.
- Keep all reusable templates, examples, and outputs strictly anonymized and free of hardcoded personal identifiers or local filesystem paths.
