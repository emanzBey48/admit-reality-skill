# Sample Report v3.0: Grade 11 International Full-Aid Multi-Plan Applicant (`admit-reality`)

> **Illustrative Benchmark Notice:** To avoid fabricating live institutional figures or exposing any real applicant data, this end-to-end **v3.0** sample evaluates a **completely fictional, anonymized Grade 11 international CS/AI applicant** across three country-isolated tracks modeled on real admissions mechanics:
> - **Plan A (Country X):** **Crestwood University** *(Illustrative U.S. Need-Blind, Meets 100% Demonstrated Need, Open-Entry Benchmark)*
> - **Plan B (Country Y):** **Nordberg Technical University** *(Illustrative European Public Technical Benchmark — Low Tuition + Entrance Exam + Visa Living-Cost Trap)*
> - **Plan C (Country Z — Home Country):** **National Polytechnic University** *(Illustrative Domestic Full-Merit National-Exam Fallback)*
>
> All percentages are explicitly tagged **`[ESTIMATED]`**, every missing variable is tagged **`[MISSING / ESTIMATED]`**, and all illustrative `official_url` entries use reserved `.example` domains. This report demonstrates the complete **10-skill, 6-stage v3.0 pipeline** orchestrated by [`admit-reality`](../skills/admit-reality/SKILL.md) alongside `admit-cv-auditor`, isolated `admit-country-researcher` passes, `admit-reddit-scout`, `admit-x-scout`, `admit-linkedin-scout`, `admit-opportunity-scout`, `admit-prestige-evaluator`, `admit-admissions-officer`, and `admit-roadmap-architect`.

---

### Sample Invocation Prompt
> *"Run `admit-reality` on my v3.0 profile (`age: 16`, `date_of_birth_year: 2010`, `current_grade: 11`, `expected_graduation_year: 2028`, `need_tier: full_aid`, `max_annual_budget_usd: 2500`, `max_program_cost_usd: 0`, `weekly_extra_hours_available: 15`). Evaluate **Plan A (Country X / Crestwood University)**, **Plan B (Country Y / Nordberg Technical University)**, and **Plan C (Domestic Merit Fallback)**. Since last month, I finished 3 online ML certificates, drafted an unreviewed forecasting manuscript, got admitted to a $9,200 'Global Elite Campus Summer AI Academy', and plan to pass Country Y's C1 language exam and scale my sensor network. Vet opportunities, enforce the Student Approval Gate, check for calendar conflicts, and show both Current Verified Odds and a separate Year-End Scenario (`request_year_end_scenario: true`)."*

---

## 1. Stage 1 — Student Intake, Eligibility & Budget Context (`admit-reality`)

- **Student Eligibility & Timeline (`student_status`):** Age **`16`** (`date_of_birth_year: 2010`), Grade **`11`** (`expected_graduation_year: 2028`), non-U.S. / non-EU citizen (`eu_citizenship_or_residency: false`) on a national STEM track at a non-feeder public comprehensive high school in **Country Z** (`0–1` international university applicants/year, `0–100` grading scale).
- **Financial Aid & Program Budget (`financial_aid` & `opportunity_preferences`):**
  - `need_tier: "full_aid"`, `max_annual_budget_usd: 2500` (`efc_estimate: 2500`).
  - `max_program_cost_usd: 0`, `requires_program_scholarship: true`, `weekly_extra_hours_available: 15` *(net discretionary capacity per week after mandatory school attendance, sleep/commute, and fixed `8 hrs/wk` clinic work)*.
  - **Plan A (Country X):** Requires ~97% of `~$90,000/yr` COA covered via institutional need-based aid for all 4 years.
  - **Plan B (Country Y):** Statutory tuition is modest (`~€1,500/yr`), **but** student-visa blocked-account living proof requires `~€11,500/yr` (`~$12,400/yr`)—forcing either a competitive living-stipend scholarship or an unfunded budget block.
  - **Plan C (Country Z):** Top `0.6%` national-exam tier grants full tuition waiver + monthly domestic living stipend (`$0` net cost).

---

## 2. Stage 2A — CV Audit, Capacity Check & `+0%` Anti-Inflation Gate (`admit-cv-auditor`)

- **Verified Evidence (`verified:`):**
  - **GPA:** `94.5 / 100` unweighted across Grades 9–10 (Grade 11 in progress).
  - **Class Rank:** **`[MISSING / ESTIMATED]`** — School does not print exact ranks; counselor estimates top ~3% of `185`.
  - **External Academic Validation:** SAT **`1520`** (`790 Math`, `730 EBRW`) single sitting; external self-studied **AP Calculus BC (`5`)** & **AP Computer Science A (`5`)**; TOEFL iBT **`109`**.
  - **Country Y Language Cert:** **`[MISSING / ESTIMATED]`** — No official Country Y language exam score yet (self-assessed ~B1/early B2).
  - **Verified Outputs & Distinctions:**
    - Open-source environmental sensor calibration CLI (**`380+` GitHub stars**, deployed at **`14` local monitoring stations**).
    - **Regional Science Fair — 1st Place** (Applied Computing, Grade 10).
    - **National Informatics Olympiad — Honorable Mention / Top-25 Finalist** (Grade 10).
    - **Part-time paid IT & database assistant** at community clinic (`8 hrs/wk`, Grades 10–11 — fixed commitment separately verified realistic within waking hours).
    - **External Recommender:** University environmental engineering lecturer (supervised 5 months of sensor validation).
- **This Year Planned Additions (`this_year_planned_additions:` — `+0%` to Current Verified Odds):**
  - **3 Online ML Certificates (MOOCs):** Generic coursework → **`+0%` permanently** (even in Year-End Scenario).
  - **$9,200 "Global Elite Campus Summer AI Academy" Offer:** Routed to `admit-prestige-evaluator` (flagged **`[PAY-TO-PLAY / +0% IMPACT]`** below).
  - **Unsubmitted Forecasting Manuscript Draft:** Unreviewed draft → **`+0%`** today; eligible for Year-End Scenario *only* if accepted in a legitimate peer-reviewed venue before Grade 12 cutoffs.
  - **Country Y C1 Language Exam & Math Prep / Sensor Scaling (`14 → 35+` stations):** In progress → **`+0%`** today; submission-feasible before Grade 12 cutoffs, modeled separately in **Year-End Scenario**.
  - **Planned "AI Tutoring Club" next semester:** Unexecuted generic club → **`+0%`** across both columns.
- **Weekly Capacity Verdict:** **`AT_LIMIT`** (`15 hrs/wk` Plan A/B/C prep + approved opportunity target load fits net `weekly_extra_hours_available: 15`, leaving `0 hrs/wk` slack if MOOCs or an extra hackathon are added; fixed `8 hrs/wk` clinic work separately clears waking-hour limits).

---

## 3. Stage 2B — Country-Isolated 3-Layer Funnel (`admit-country-researcher`)

Each country below was researched in an isolated `admit-country-researcher` pass with zero cross-country rule leakage:

| Plan & Target | Layer 1: Country-Wide Official Institutions | Layer 2: University & Major Specifics | Layer 3: De Facto Mandatory *(Unspoken Competitive Floor)* |
| :--- | :--- | :--- | :--- |
| **Plan A (Country X)**<br>Crestwood University *(Open-Entry CS/AI)* | National visa requires full 4-year funding proof (`I-20`). National high school diploma is eligible when paired with certified transcript translations. | **Need-Blind** for all citizenships; meets 100% institutional calculated need (`CDS H6`). Open-entry major (no formal CS quota). Overall admit `5.0%`, headline ED `14.0%`, international enrollment `~11%` (`~175` seats/yr vs. `~10,500` apps → `~2.4%` overall intl rate `[ESTIMATED]`). | **1) Non-Feeder Readability:** Nominally "Test-Optional", yet for non-feeder national schools, high SAT/ACT (`1500+`) + external AP `5`s / Olympiad validation are **de facto mandatory** to make `0–100` grades legible.<br>**2) STEM Archetype Differentiation:** In an oversupplied international CS pool, shipped real-world impact + credible external LOR are functionally mandatory to stand out past 1520+ peers. |
| **Plan B (Country Y)**<br>Nordberg Technical University *(Direct-Admit CS)* | Country Y Ministry of Education requires recognized STEM high school track equivalence + student visa proof of `~€11,500/yr` living funds. | Direct-admit Computer Science & Engineering quota; requires passing **Nordberg Math & Logic Entrance Exam** (`top ~15%–20%` international cutoff) + official **B2 language certificate** by March of Grade 12. Statutory tuition `~€1,500/yr`. | **1) C1 Speed Ceiling:** Official form accepts B2, yet timed university math/CS exams and scholarship interviews make **C1 fluency de facto mandatory**.<br>**2) Living-Cost Scholarship Gate:** Because `$2,500/yr` budget cannot cover `€11,500/yr` visa proof, securing a competitive external/university stipend (`~12%–18%` award rate) is **de facto mandatory** for enrollment survival. |
| **Plan C (Country Z)**<br>National Polytechnic University *(Computer Engineering)* | National Higher Education Exam Board allocates seats strictly by centralized quantitative exam percentile; zero holistic review, essays, or recommendation letters. | Computer Engineering Full-Merit track (100% tuition waiver + domestic living stipend) clears historically at **`top 0.6%` national percentile**. | **Complete Grade 12 Syllabus Mastery:** Olympiad coding alone does not guarantee speed/accuracy on national exam physics, chemistry, and standard curriculum math sections—structured mock exam drilling is **de facto mandatory** to hold the `0.6%` floor. |

---

## 4. Stage 2C — 3-Platform Scout Signal Synthesis

### `[REDDIT-SIGNAL]` (`admit-reddit-scout`)
- **Pattern Verified:** Across international `full_aid` applicants targeting Plan A–tier U.S. need-blind schools, `1500–1550` SAT + top-3% grades + 1–2 regional STEM awards represent the **common baseline of rejected files**, not a differentiator. Successful unhooked full-aid admits consistently paired high scores with externally deployed engineering impact or international-tier Olympiad/research validation.
- **Nordberg (Plan B) Failure Mode:** Multiple applicants report passing nominal B2 language prerequisites only to fail Nordberg's timed quantitative entrance exam or lose enrollment over unfunded visa blocked-account requirements.
- **Bias & Access Check:** Self-selection bias filtered out; zero acceptance rates derived from Reddit threads. Two private-sub threads flagged **`[ACCESS-LIMITED]`** and excluded.

### `[X-SIGNAL]` (`admit-x-scout`)
- **Policy Verification:** Verified official university admissions announcement confirming Crestwood remains globally need-blind for the upcoming cycle, while noting a `~14%` year-over-year surge in international applications (reinforcing the **Need-Blind Volume Paradox**).
- **Noise Filtered:** Discarded a viral coaching-account thread claiming *"unhooked international CS admits at top U.S. schools jumped 2x via cold-emailing professors"* (`+0%` base-rate impact; zero primary corroboration). Three search pagination queries hit login walls and are tagged **`[ACCESS-LIMITED]`**.

### `[LINKEDIN-PRE-ADMIT-SIGNAL]` (`admit-linkedin-scout`)
- **Audit Scope & Independent `admission_year` Cutoff:** Inspected `18` public profiles of enrolled Crestwood CS (`admission_year: 2025` / `2026`, derived independently from each profile's `Education` entry) and `10` Nordberg CS (`admission_year: 2025`) undergraduates, anchoring strictly to credentials achieved **before** each student's matriculation (`< admission_year`).
- **Contamination Audit (`POST-ADMIT CONTAMINATION BAN`):**
  - **Excluded Post-Admit Items Count (`19` total):** University software/ML internships (`9`), freshman/sophomore lab assistantships (`6`), and college hackathon/club officer roles (`4`) dated `>= admission_year` were **strictly excluded**.
  - **Excluded Undated Items Count (`5` total):** Undated items, bare same-year entries lacking month/high-school context (e.g., `"Issued 2024"` on an `admission_year: 2024` profile), and monthless spans starting in `admission_year` were excluded from core signal and labeled **`[DATE-UNVERIFIED — EXCLUDED FROM CORE SIGNAL]`**.
  - **Excluded Post-Decision Items Count (`3` total — `[POST-DECISION / PRE-MATRICULATION]`):** Summer ramp-up items (`Apr–Aug; or up to Sep for Oct intakes`, or post-ED `Jan–Aug`) were excluded from Pre-Admission causal weight (`+0%`) and moved to the excluded summary.
  - **Narrative Posts Ignored:** All motivational feed posts excluded; extracted **only** dated pre-decision certifications, competitions, shipped products, and publications.
- **Benchmark Signal:** Pre-admit Crestwood international CS cohorts typically exhibit `1–2` externally validated anchors (national/international Olympiad finals, peer-reviewed workshop/journal papers, or multi-hundred-user shipped software) **prior to high school graduation**. Pre-admit Nordberg international enrollees cluster around national math competition prep and early C1 language certification—zero correlated advantage from generic MOOCs.

---

## 5. Stage 2D & Stage 3B — Opportunity Discovery & Prestige Evaluation (`admit-opportunity-scout` & `admit-prestige-evaluator`)

All existing `this_year_planned_additions` offers and newly scouted opportunities were filtered against `age: 16`, `date_of_birth_year: 2010`, `current_grade: 11`, `citizenship: Country Z (Non-U.S./Non-EU)`, `max_program_cost_usd: 0`, `requires_program_scholarship: true`, and `weekly_extra_hours_available: 15`:

| Opportunity / Program Evaluated | Official URL *(Illustrative)* | Cost & Eligibility Gate | Est. Weekly Hours | Prestige Tier & Status Tag | Active-Cycle Impact & Calendar Audit |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Country Z National Informatics Olympiad (Round 2 & Camp)** | `https://olympiad.country-z.edu.example/informatics` | `$0` (Ministry-funded); age `<= 19`, Grade 9–12 citizens/residents | `~2 hrs/wk` | **Tier 1 / Tier 2** *(Eligible Candidate)* | Deadline `2027-02-15`, Round 2 results `2027-04-15` (pre-Grade 12 ED/RD cutoffs → eligible for Year-End Scenario). |
| **Youth & Undergraduate Computing Symposium (Peer-Reviewed Track)** | `https://symposium.computing-assoc.example/youth-track` | `$0` (student fee waiver); open internationally to age `14–19` | `~2 hrs/wk` *(paired with sensor scaling)* | **Tier 1 / Tier 2** *(Eligible Candidate)* | Submission `2027-05-20`, decisions `2027-08-10` (pre-Nov 1 ED / Jan 1 RD Grade 12 cutoffs → feasible if peer-reviewed). |
| **Nordberg Pre-Enrollment STEM Living Stipend Fellowship** | `https://fellowships.nordberg-tech.example/intl-stem` | `$0` fee; covers `€12,000/yr` living stipend; non-EU eligible | `<1 hr/wk` *(watchpoint until open)* | **Tier 2** *(Eligible Candidate — Plan B)* | **`[CALENDAR-UNVERIFIED / PENDING OFFICIAL RELEASE]`** *(prior cycle closed `Jan 31`; new cycle date not yet published—never fabricated)*. |
| **Open-Source Civic Climate Data Challenge** | `https://civicchallenge.open-data.example/2027` | `$0`; open to ages `15–18` globally | `~3 hrs/wk` | **Tier 2 / Tier 3** *(Eligible Candidate)* | Submission window `2027-03-01`; **Warning:** falls in same prep month as Plan B math mock ramp-up. |
| **Global Elite Campus Summer AI Academy** *(User-supplied offer)* | `https://summer-academy.example/ai-precollege` | **`$9,200` tuition**; violates `max_program_cost_usd: 0` & rolling `3.2+` admission | `N/A (Excluded)` | **Tier 4 — `[PAY-TO-PLAY / +0% IMPACT]`** | **Rejected (`+0%` Impact):** Unselective tuition-funded campus camp signals ability to pay, not selective merit. |
| **Country X National Lab High School Research Fellows** | `https://natlab.country-x.gov.example/hs-fellows` | **Violates Citizenship (`Country X citizens/PRs only`) & Grade (`Rising Grade 12 only` / age `17+`)** | `N/A (Excluded)` | **`[INELIGIBLE — EXCLUDED]`** | Excluded before Approval Gate; cannot appear in roadmap. |
| **International AI Frontier Challenge** *(Post-Cutoff Result Check)* | `https://aichallenge.global.example/finals` | `$0`; open globally ages `15–18` | `~3 hrs/wk` | **Tier 2** *(Excluded from Active RD Cycle)* | Official winners publish **`2028-03-20`** (post-`Jan 1` RD cutoff without update policy) → **`+0%` for Grade 12 ED/RD odds**. |

---

## 6. Stage 3A — Probability Table & Calibration Rationale (`admit-admissions-officer`, `[ESTIMATED]`)

*(Emitted strictly because the user explicitly requested admission odds and `request_year_end_scenario: true`.)*

| Plan & Country | University (Major & Round) | Official + De Facto Gate Status (Layers 1–3) | Aid / Scholarship Policy | Unhooked Base Rate (`[ESTIMATED]`) | Current Verified Odds (`[ESTIMATED]`) | Year-End Scenario Odds *(Only submission-feasible, non-MOOC items)* (`[ESTIMATED]`) | Delta vs. Prior Estimate |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :---: |
| **Plan A (Country X)** | **Crestwood University** *(Open-Entry CS/AI — ED)* | Layer 1–2 Clear; Layer 3 Non-Feeder Readability Cleared (`SAT 1520`, `AP 5`s) | Need-Blind; 100% institutional need met (`CDS H6`) | `~3.0%` international unhooked ED base | **`2.5% – 5.0%`**<br>*(Point: **`3.6%`**)* | **`3.2% – 6.0%`**<br>*(Point: **`4.4%`** — if `opp-country-z-nio` advances, paper accepted & 35+ stations deployed before Nov 1 Grade 12)* | **`+0%`** *(MOOCs & `$9.2k` summer camp add zero)* |
| **Plan A (Country X)** | **Crestwood University** *(Open-Entry CS/AI — RD)* | Layer 1–2 Clear; Layer 3 Non-Feeder Readability Cleared (`SAT 1520`, `AP 5`s) | Need-Blind; 100% institutional need met (`CDS H6`) | `~2.0%` international unhooked RD base | **`1.5% – 3.5%`**<br>*(Point: **`2.3%`**)* | **`2.0% – 4.5%`**<br>*(Point: **`3.0%`** — if `opp-country-z-nio` advances, paper accepted & 35+ stations deployed before Jan 1 Grade 12)* | **`+0%`** *(MOOCs & `$9.2k` summer camp add zero)* |
| **Plan B (Country Y)** | **Nordberg Technical Univ.** *(Direct-Admit CS — Intake)* | Layer 1 Equivalence Clear; Layer 2–3 Missing Official `B2/C1` Lang Cert & Visa Solvency Proof | Statutory tuition `~€1,500/yr`; requires `€11,500/yr` visa proof (`$2.5k` budget cliff) | `~18%–22%` intl exam pass × `~15%` stipend rate | **Admission only:** `18% – 30%` (`24%`)<br>**Visa-Affordable (`<= $2.5k`):** **`5% – 10%`** (`7%`) | **Admission only:** `45% – 65%` (`55%`)<br>**Visa-Affordable (`<= $2.5k`):** **`12% – 20%`** (`16%`) *(with C1 cert + top-decile math mocks)* | **`+0%`** *(C1 not yet certified)* |
| **Plan C (Country Z)** | **National Polytechnic Univ.** *(Computer Engineering — National Exam)* | Layer 1–3 Deterministic Syllabus Floor (`0.6%` rank); ECs/LORs `+0%` | Domestic Full-Merit Track (100% tuition waiver + living stipend) | Deterministic `top 0.6%` national exam cutoff | **`15% – 25%`** *(Point: **`20%`** if sat today without Grade 12 syllabus completion)* | **`55% – 75%`** *(Point: **`65%`** assuming disciplined 12-month exam prep held)* | **`+0%`** |

### Step-by-Step Calibration Rationale
1. **Plan A (Crestwood University — Branch A):**
   - **Base-Rate & Unhooked ED Math:** Illustrative `14.0%` headline ED drops to `~10.0%` unhooked domestic-blended ED after removing ~35% hooked athlete/legacy/partner seats. Separating `~175` annual international seats across `~10,500` international apps (`~2.4%` overall intl) and accounting for the **Need-Blind Volume Paradox** sets unhooked international base anchors at **`~3.0%` ED / `~2.0%` RD `[ESTIMATED]`**.
   - **Multipliers & Academic Floor:** Aid Multiplier = `1.0x` (need-blind); Major Cap = `1.0x` (open-entry). `SAT 1520` (`790 M`), `AP Calc BC (5)`, `AP CSA (5)`, `109 TOEFL`, and `94.5/100` clear the Layer 3 non-feeder readability floor (`+0%` bonus; required table stakes).
   - **Fair Credit & Year-End Scenario (`+Δ%`):** Deployed sensor CLI (`14` stations, `380+` stars) + university lecturer LOR + National Informatics Top-25 + `8 hrs/wk` paid clinic work lift Current Verified Odds fairly above base rates to **`3.6%` ED / `2.3%` RD `[ESTIMATED]`**. Under the separate Year-End Scenario, submission-feasible milestones—advancing in **`opp-country-z-nio`** (results `2027-04-15`), `opp-youth-symposium` peer-reviewed acceptance (`2027-08-10`), and scaling deployment to `35+` stations prior to Grade 12 ED/RD cutoffs—explain the **`4.4%` ED / `3.0%` RD `[ESTIMATED]`** uplift (`+0%` from MOOCs or the `$9,200` camp).
   - **ED Affordability Gate:** Crestwood meets 100% of *institutional calculated need*, not self-reported `$2,500`. Verify Crestwood's international CSS Profile calculator before binding ED.
2. **Plan B (Nordberg Technical University — Branch B):**
   - **Budget Cliff:** Academic exam odds climb strongly with math prep + C1 certification (`24% → 55% [ESTIMATED]` Admission-Only), **but** `~€11,500/yr` visa proof caps Visa-Affordable survival at `7%` now (`16%` year-end `[ESTIMATED]`) unless paired with `[APPROVED-BY-STUDENT]` living-stipend awards.
3. **Plan C (National Polytechnic University — Branch B):**
   - **Deterministic Insulation:** Extracurriculars and essays contribute `0%`. Protecting Plan C's weekly national-exam syllabus schedule preserves a **`55%–75% [ESTIMATED]` (Year-End Scenario)** zero-cost, full-stipend floor.

### Strongest Verified Assets vs. Top 3 Rejection Risks
- **Strongest Verified Assets (Fair Credit):** (1) Real municipal/citizen sensor deployment (`14` stations) backed by an independent university lecturer LOR; (2) External STEM readability (`790 Math`, `AP Calc BC/CSA 5`, `109 TOEFL`) neutralizing non-feeder ambiguity; (3) Paid `8 hrs/wk` IT clinic work showing real family responsibility alongside top-3% grades.
- **Top 3 Risks:** (1) **Zero-Offer Risk if Plan B/C Starved:** Over-investing Grade 11–12 hours into `~2%–4% [ESTIMATED]` U.S. lotteries can break Plan C's `0.6%` exam rank and Plan B's C1 deadline; (2) **Plan B Visa Funding Gap (`€11.5k` vs. `$2.5k` budget);** (3) **High-Density International CS Sub-Pool:** Without an international Olympiad medal or indexed peer-reviewed publication, Plan A remains sensitive to holistic committee variance.

---

## 7. Stage 4 — Student Approval Gate Output (`[APPROVED-BY-STUDENT]`)

Only eligible, non-pay-to-play candidates from Section 5 (Stage 2D & Stage 3B) passed to the Student Approval Gate (neither the `$9,200` `[PAY-TO-PLAY / +0% IMPACT]` camp nor the `[INELIGIBLE — EXCLUDED]` National Lab program entered this gate):

| Candidate ID | Vetted Opportunity | Official URL *(Illustrative)* | Student Gate Decision | `approved_opportunities` Record |
| :--- | :--- | :--- | :---: | :--- |
| `opp-country-z-nio` | **Country Z National Informatics Olympiad (Round 2)** | `https://olympiad.country-z.edu.example/informatics` | **`[APPROVED-BY-STUDENT]`** | `approved_by_student: true` (`verified_deadline: "2027-02-15"`) |
| `opp-youth-symposium` | **Youth Computing Symposium (Peer-Reviewed Submission)** | `https://symposium.computing-assoc.example/youth-track` | **`[APPROVED-BY-STUDENT]`** | `approved_by_student: true` (`verified_deadline: "2027-05-20"`) |
| `opp-nordberg-stipend` | **Nordberg Pre-Enrollment STEM Living Stipend** | `https://fellowships.nordberg-tech.example/intl-stem` | **`[APPROVED-BY-STUDENT]`** | `approved_by_student: true` (`verified_deadline: "[CALENDAR-UNVERIFIED / PENDING OFFICIAL RELEASE]"`) |
| `opp-civic-hackathon` | **Open-Source Civic Climate Data Challenge** | `https://civicchallenge.open-data.example/2027` | **Declined (`approved_by_student: false`)** | **Excluded from `admit-roadmap-architect` schedule** *(student protected Plan B/C exam hours)* |

---

## 8. Stage 5 — Conflict-Checked A/B/C Roadmap (`admit-roadmap-architect` + `admit-admissions-officer`) & `+0%` Traps

### Calendar Conflict & Cutoff Audit
- **Weekly Capacity Check (`weekly_extra_hours_available: 15`):** Active tasks total `15 hrs/wk` (`6 + 4 + 4 + 1 = 15 hrs/wk` → **`0 hrs/wk` capacity breach**; fixed `8 hrs/wk` clinic work stays outside this net budget).
- **Same-Day / Same-Week Collision Check (`[COLLISION-CRITICAL]` / `[COLLISION-SAME-WEEK]`):** Declining `opp-civic-hackathon` at the Stage 4 Student Approval Gate removed the March scheduling overlap against Plan B's intensive math mock block; **`opp-country-z-nio` (`2027-02-15`)** clears before Plan B's spring exam window (**`0`** same-day or same-week collisions remain).
- **Approval Gate Integrity:** **Zero unapproved opportunities** scheduled (`opp-civic-hackathon` omitted completely; `$9,200` summer camp and `[INELIGIBLE — EXCLUDED]` lab excluded).
- **Unpublished Calendar Discipline:** `opp-nordberg-stipend` carries **`[CALENDAR-UNVERIFIED / PENDING OFFICIAL RELEASE]`**—no next-cycle deadline was fabricated; monitoring check placed in summer before Grade 12.

### Grade 11 → Grade 12 Priority Allocation (`15 hrs/week` Hard Cap)

| Priority | Action & Target Plan | Source / Gate Tag | Weekly Time & Verified Deadline | Expected ROI & Rationale |
| :---: | :--- | :--- | :--- | :--- |
| **1** | **Lock Plan C National Exam Syllabus Schedule** *(Plan C)* | Core Survival Floor | `6 hrs/wk` continuous | Protects deterministic `55%–75% [ESTIMATED]` **(Year-End Scenario)** full-merit + stipend floor. |
| **2** | **Certify Country Y C1 Language + Timed Math Entrance Prep** *(Plan B)* | Layer 3 Mandatory Gap | `4 hrs/wk`; C1 exam before Grade 12 winter | Clears Nordberg's C1 speed ceiling and directly boosts exam + stipend odds (`7% → 16% [ESTIMATED]`). |
| **3** | **Scale Sensor Deployment (`14 → 35+`) + Submit `opp-youth-symposium` & Prep `opp-country-z-nio`** *(Plan A)* | **`[APPROVED-BY-STUDENT]`** | `4 hrs/wk`; `2027-02-15` (NIO) / `2027-05-20` (Symposium) | High-ROI pre-cutoff Plan A levers converting existing traction into Tier 1/2 external proof before Nov 1 / Jan 1. |
| **4** | **Build Non-Feeder Counselor & Recommender Readability Kit** *(Plan A + Plan B)* | Layer 3 Readability | `1 hr/wk` in late Grade 11 | Gives counselor U.S.-legible school profile + decile evidence and aligns lecturer LOR. |
| **5** | **Monitor & Apply to `opp-nordberg-stipend` + 2 Backup Stipends** *(Plan B)* | **`[APPROVED-BY-STUDENT]`** / **`[CALENDAR-UNVERIFIED / PENDING OFFICIAL RELEASE]`** | Track monthly until official release | Solves Nordberg's `€11,500/yr` visa proof cliff (`max_annual_budget_usd: 2500`). |

### `+0%` Busywork & Pay-to-Play Trap Quarantine

| Candidate Activity | Expected Odds Effect | Brutal Verdict & Calibration Rule |
| :--- | :---: | :--- |
| **Attending `$9,200` Global Elite Campus Summer AI Academy** | **`+0%` (`[PAY-TO-PLAY / +0% IMPACT]`)** | Tier 4 unselective tuition camp; breaks `max_program_cost_usd: 0` and adds zero admissions weight. |
| **Completing 3–5 More Online ML Certificates (MOOCs)** | **`+0%` (Trap)** | Zero scarcity; verified as saturated noise across `[LINKEDIN-PRE-ADMIT-SIGNAL]`. |
| **Starting an Unshipped "AI Tutoring Club" or Toy GitHub Repo** | **`+0%` (Trap)** | Generic titles add zero and steal scarce hours from Plan B/C exam floors. |
| **Retaking SAT from `1520` (`790 M`) to `1550+` at Expense of Plan B/C** | **`+0%` to Negligible** | `1520` (`790 M`) already clears Crestwood's Layer 3 academic floor; near-zero ROI vs. C1 or Plan C rank. |
| **Submitting Preprint After Nov 1 for ED (or Post-Cutoff Challenge)** | **`+0%` (Deadline Trap)** | Misses active cycle file-review cutoffs; cannot raise active-round odds. |

---

## 9. Stage 6 — Orchestrator Cross-Check Audit (`admit-reality`)

- **On-Demand Probability Gate:** Passed — probabilities (`%`) emitted solely because user explicitly requested odds, every figure tagged `[ESTIMATED]`, Year-End Scenario strictly isolated.
- **Country Isolation & Primary Override:** Passed — Plan A/B/C isolated cleanly; X viral rumor discarded in favor of CDS/official policy.
- **Pre-Admit & Approval Hygiene:** Passed — `19` post-admit, `5` undated, and `3` post-decision LinkedIn items quarantined; `0` unapproved, ineligible, or pay-to-play programs entered the roadmap.
