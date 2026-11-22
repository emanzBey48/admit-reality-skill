# Admit Reality Methodology

> **Core Premise:** Selective university admissions is a constrained-seat, budget-bounded allocation problem—not a linear point-accumulation game. Standard "Chance Me" calculators fail because they anchor to overall acceptance rates, ignore international and major-specific caps, omit need-aware financial aid penalties, and reward unverified plans or busywork with artificial percentage bumps.

This document specifies the calibration model enforced by `admit-reality` (`SKILL.md`) and `admit-reality-tr` (`SKILL.md`).

---

## 1. Architecture: 3-Angle Cross-Check + Deterministic Pipeline

Whenever the agent environment supports parallel subagents, `admit-reality` splits evaluation across three adversarial/complementary research passes while the lead agent acts strictly as orchestrator and cross-checker:

1. **Researcher 1 — Official Admissions, CDS & Financial Policy:** Pulls primary institutional disclosures (Common Data Set sections, admissions releases, financial aid policies, major caps).
2. **Researcher 2 — Admitted & Rejected Profile Calibrator:** Examines public outcome reports matching the applicant's citizenship pool, major, and financial aid tier—explicitly collecting **both** admits and high-stat rejections.
3. **Researcher 3 — Admissions Officer / Devil's Advocate & Timeline Auditor:** Stress-tests calendar feasibility (ED vs. RD cutoffs), high school / recommendation-letter readability, and optimism bias.

Contradictions between forum anecdotes and official institutional data are always resolved in favor of primary institutional sources (`CDS` / university admissions pages).

Probability estimation then runs through five ordered stages:

$$\text{Estimate} = \min\Big(\text{Ceiling}_{\text{floor\_gate}},\; \text{Anchor}_{\text{unhooked}} \times M_{\text{aid}} \times M_{\text{major}} + \Delta_{\text{verified\_spike\_fit}}\Big)$$

*(Where failing the Academic Floor Gate imposes a hard ceiling cap that extracurricular volume cannot override, and every final estimate is tagged `[ESTIMATED]`.)*

---

## 2. Step 1 — Base-Rate Anchoring (CDS, Pool Split, and Unhooked ED Discount)

### 2.1 Reading the Common Data Set (CDS) Correctly
Every calibration begins by locating the latest official **Common Data Set** and admissions class profile:

- **CDS B2 (Enrollment by Racial/Ethnic Category):** Total enrolled nonresident (international) undergraduates, useful for cross-checking cohort capacity (~B2 divided by 4 ≈ annual matriculating international class).
- **CDS C1 (First-Time, First-Year Admission):** Total applicants, admits, and enrollees—plus nonresident splits where published.
- **CDS C7 (Basis for Selection):** Institutional weighting of rigor, GPA, test scores, essays, recommendations, character, and demonstrated interest.
- **CDS C9 (Enrolled Student Profile):** Middle 50% SAT/ACT bands and high school GPA distributions (note: enrolled medians often hide higher unhooked international cutoffs).
- **CDS C21 (Early Decision / Early Action):** Early applicant volume and early admit counts.
- **CDS H6 & H7 (Financial Aid for Nonresidents):** Whether need-based or merit aid exists for international students, **how many** nonresidents receive institutional aid, the **average dollar award**, total institutional aid budget for nonresidents, and required forms (CSS Profile, ISFAA, etc.).

### 2.2 Domestic vs. International Pool Separation
**Never** anchor an international applicant to a university's headline acceptance rate.

At highly selective U.S. institutions, overall admit rates (e.g., 5%–15%) blend domestic and international pools that face fundamentally different supply-demand ratios. International applicant pools routinely clear at **2x to 5x lower acceptance rates** than domestic pools—especially at institutions that limit international enrollment to roughly **10%–14%** of the incoming class while receiving surging global application volume.

If a school does not publish its exact international admission rate in CDS C1:
1. Check official class profiles, admissions blogs, or international office statistics.
2. When exact splits remain unpublished, explicitly state **"Official international admit rate unpublished"** and derive an `[ESTIMATED]` range using enrolled international cohort size (`CDS B2 / 4`), typical international yield rates, and total international application trends—never invent an unverified number.

### 2.3 ED vs. RD Separation & The Unhooked ED Discount
Headline Early Decision (ED) acceptance rates (often 12%–25% at selective schools) look deceptively generous because **hooked applicants are heavily concentrated in the ED round**.

Before treating a headline ED rate as an applicant's baseline, apply an **Unhooked ED Discount** to account for seat absorption by:
- **Recruited varsity athletes** (frequently 10%–20%+ of an incoming class at Ivy/NESCAC/selective private universities, overwhelmingly admitted in ED).
- **Legacy, faculty-child, and institutional-priority/development cases** (strongly concentrated in binding ED).
- **QuestBridge National College Match** and similar domestic partner-pipeline cohorts (applicable only to eligible domestic/U.S.-based pools).

**Calibration Rule:** Remove estimated hooked ED seats from both numerator (admits) and denominator (applicants) to derive an **Unhooked Base Rate** for ED, then separate further by citizenship pool. An unhooked international applicant requiring full financial aid typically receives **much less** of an ED bump than headline ED statistics imply—sometimes almost none at need-aware institutions where the committee defers high-need international files to RD to compare against the full annual aid budget.

---

## 3. Step 2 — Financial Aid Multipliers & The Need-Blind Volume Paradox

Financial aid policy must be verified independently for **citizenship** AND **round** (a college can be need-blind for U.S. citizens while strictly **need-aware for international applicants**, or need-blind in regular review while need-aware on the waitlist).

| Applicant Aid Tier | Need-Blind (for Citizenship & Round) | Need-Aware (for Citizenship & Round) |
| :--- | :--- | :--- |
| **`full_pay`** (EFC ≥ Cost of Attendance) | Baseline (`1.0x`) — still subject to Need-Blind Volume Paradox if international. | Slight to substantial advantage vs. pooled average (`~1.2x–1.6x` relative to pooled international rate, depending on school endowment/aid budget). |
| **`partial_aid`** (EFC $25k–$55k/yr) | Baseline (`1.0x`). | Moderate penalty (`~0.5x–0.8x` vs. full-pay international), because partial payers consume less of the capped `CDS H6` budget. |
| **`full_aid`** (EFC $0–$10k/yr) | Baseline (`1.0x`), **no individual aid penalty**, **BUT compressed by the Need-Blind Volume Paradox** (see below). | **Severe penalty (`~0.2x–0.5x`, i.e., 2x–5x cut)** vs. full-pay or overall international rate. One ~$90k/yr full-aid seat consumes the budget of 3–4 partial-aid admits. |

### The Need-Blind International Volume Paradox
A handful of U.S. universities are genuinely **need-blind** and meet 100% of demonstrated financial need for international applicants. Applicants frequently misinterpret "need-blind" as "easier for high-need internationals."

In reality, removing the financial filter causes **massive global application surges** from top high-need students worldwide while international seat capacity remains effectively capped near historical proportions. The result is the **Need-Blind Volume Paradox**:
- Zero marginal penalty for requesting full aid *within* the international pool,
- Yet an ultra-compressed pool base rate (frequently **`~1%–3% [ESTIMATED]`**) because tens of thousands of qualified international applicants compete for a few hundred seats.

At **need-aware** schools with limited international aid budgets (`CDS H6`), requesting a `$85k+` annual grant puts the applicant in direct budget competition against other high-need international finalists—making **`<1%–2% [ESTIMATED]`** common even for strong academic profiles unless the applicant provides truly singular institutional value.

---

## 4. Step 3 — Direct-Admit Major Caps

Overall university acceptance rates conceal stark internal admission walls:

- **Direct-Admit / Impacted Majors (CS, Computer Engineering, Robotics, Data Science, Nursing, Undergraduate Business):** Many universities admit directly into a College of Engineering or School of Computer Science whose acceptance rate is **2x to 4x lower** than the College of Arts & Sciences or university average. When exact major-level rates are disclosed by the university (common at large public flagships and specialized tech institutes), anchor directly to the CS/Engineering rate or apply an explicit **`0.35x–0.65x`** major-cap multiplier (`[ESTIMATED]` if unpublished).
- **Open-Entry / Undeclared Liberal Arts Curricula:** At institutions that do not admit by major (or use an Open Curriculum), there is no formal direct-admit CS quota—so no artificial major-cap multiplier is applied. However, Researcher 2 & 3 still account for **demographic/archetype oversupply**: an unhooked international applicant pitching a generic "competitive programming + ML" profile competes directly against one of the densest, highest-scoring sub-pools in the world.

---

## 5. Step 4 — Academic Floor Gate

Selective admissions is non-compensatory at the bottom: exceptional extracurricular projects rarely rescue an application whose academic metrics fail the pool's competitive screen.

| Academic Position (Relative to Target Pool & Major) | Gate Action |
| :--- | :--- |
| **Below Competitive Floor** (Weak GPA relative to top-track peers, avoided highest rigor available at school, or SAT/ACT substantially below middle 50% when submitting / test-required) | **Hard Ceiling Cap:** Odds are strictly capped regardless of extracurricular volume (except for extreme institutional hooks). |
| **At Competitive Floor** (Top ~5%–10% of high school, maximum available rigor taken, tests around pool median) | **Gate Cleared (`+0%` bonus):** Passes academic review without penalty. At sub-10% schools, clearing the floor **does not** increase odds above base rate—it is table stakes. |
| **Above 75th Percentile + Max Rigor + English Mastery** | **Full Holistic Eligibility:** Eliminates academic doubt for non-feeder schools, allowing Step 5's verified distinctions to register cleanly. |

**School-Context Readability Check:** For applicants from non-feeder, vocational, or non-English national high schools, external benchmarks (standardized SAT/ACT, AP/IB external exams, national/international Olympiad rankings, TOEFL/IELTS/DET) carry disproportionate weight in validating transcript grades that admissions officers have little historical data to interpret.

---

## 6. Step 5 — Verified Spike, Institutional Fit & Strict Anti-Inflation (`+0%`)

Only **externally validated distinction** and **evidence-backed institutional fit** may move an applicant above their anchored, aid- and major-adjusted base rate.

### Anti-Inflation vs. Fair Credit Matrix

| Evidence Category | Impact on Current Verified Odds | Calibration Rule & Rationale |
| :--- | :---: | :--- |
| **International / Top-Tier National Distinction** (e.g., International Olympiad medal/team, top national Olympiad finalist, Regeneron/ISEF major award, peer-reviewed publication in legitimate indexed venue) | **`+Δ%` (Substantial Fair Credit)** | High-scarcity external proof that scales beyond local school grading. Lifts odds meaningfully while respecting pool ceilings (e.g., an international full-aid applicant still rarely exceeds single-digit or low-teens `%` at hyper-selective need-aware schools). |
| **Organically Adopted Product / Open-Source / Research Impact** (real active users, verified institutional/community adoption, revenue, or credible independent mentor LOR confirming technical depth) | **`+Δ%` (Moderate–Strong Fair Credit)** | Differentiates real builders from resume-padders; requires verifiable traction rather than self-reported claims. |
| **Genuine Institutional Fit** (prior independent work directly aligning with a school's unique curriculum/labs—never generic name-dropping) | **`+Δ%` (Minor–Moderate Fit Credit)** | Helps convert "qualified applicant" into "admissible cohort fit" when corroborated by past output. |
| **Unexecuted Plans & Future Intentions** (*"Next semester I will start a startup / publish a paper / retake SAT"*) | **`+0%` (Strict Zero)** | Intentions are costless. Only model under a separately labeled **Hypothetical Scenario** if explicitly requested by the user. |
| **Unreviewed Drafts, Preprints Without Validation, Routine Weekly Updates** | **`+0%` (Strict Zero)** | Unvetted manuscripts and routine commits do not alter committee evaluation. |
| **Generic Online Certificates (MOOCs), Participation Awards, Minor Hobby Repos** | **`+0%` (Strict Zero)** | Near-zero scarcity among selective STEM applicants; adding more certificates adds zero marginal signal. |
| **Post-Deadline Competitions or Exams** (results released after ED/RD committee cutoff) | **`+0%` (Strict Zero)** | Ineligible by calendar physics; Reviewer 3 flags these as timeline traps. |

### Delta Accountability Rule
Whenever a prior estimate exists, the report MUST explicitly state:
- What changed in the **verified** record (or aid/round assumption) to justify `+Δ%` or `-Δ%`, OR
- Explicitly explain why the delta is **`+0%`** when the user submits new plans, certificates, or unverified drafts.

---

## 7. Epistemic Boundaries & Dataset Biases

1. **Self-Selection Bias (`r/collegeresults`, `r/ApplyingToCollege`, College Confidential):** Publicly shared applicant outcomes massively over-represent extreme test scores, dramatic unexpected admits, and U.S. high-income applicants. Never calculate an empirical acceptance rate from forum posts; use forum profiles strictly to inspect qualitative differentiators and high-stat rejection patterns.
2. **Survivorship Bias (News & Admissions Coaching Anecdotes):** Media stories spotlight rare outlier admits (*"student builds app, gets full ride"*) while remaining blind to hundreds of nearly identical applicants who received rejections. Do not treat outlier stories as reproducible templates.
3. **Missing Data Transparency (`[MISSING / ESTIMATED]`):** If any of the 6 core inputs (target/round, citizenship & EFC/aid tier, GPA/rigor/rank, standardized tests, verified outputs, timeline feasibility) is missing and the user asks to proceed anyway, **never silently fabricate defaults**. Label every missing variable `[MISSING / ESTIMATED]`, widen the probability interval, and explain sensitivity (e.g., how odds swing between `full_pay` and `full_aid`).
4. **Universal Uncertainty Labeling:** Every probability estimate MUST carry `[ESTIMATED]`, and every unconfirmed institutional split MUST carry `[UNVERIFIED]` or explicit derivation steps.
