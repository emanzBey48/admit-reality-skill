# Sample Output: International Full-Aid CS/STEM Applicant (`admit-reality`)

> **Illustrative Benchmark Notice:** To avoid fabricating live institutional numbers or leaking real applicant details, this end-to-end sample evaluates a **completely fictional, anonymized international CS applicant** against **two illustrative benchmark universities** modeled on real U.S. Common Data Set (CDS) dynamics:
> 1. **Crestwood University** *(Illustrative Need-Blind, Meets 100% Need, Open-Entry Curriculum Benchmark)*
> 2. **Mercer-Hale Institute** *(Illustrative Need-Aware International + Direct-Admit CS Cap Benchmark)*
>
> All percentages below are tagged **`[ESTIMATED]`** and show the exact derivation chain mandated by [`skills/admit-reality/SKILL.md`](../skills/admit-reality/SKILL.md).

---

### Sample Invocation Prompt
> *"Use the `admit-reality` skill to evaluate my current realistic admission odds for Crestwood University (ED vs. RD) and Mercer-Hale Institute (RD, Direct-Admit CS). I am an international applicant needing full financial aid (`EFC ~$2,500/yr`). Since my baseline check last month, I completed 3 online ML certificates and plan to submit a preprint paper in January—also show a separate Hypothetical Scenario column if that manuscript gets accepted by a peer-reviewed journal before RD review."*

---

## 1. Profile, Timeline & Assumptions Summary

- **Citizenship & Pool:** Non-U.S. citizen applying from outside the U.S. (`International Pool`).
- **Financial Aid Tier:** **`full_aid`** — Expected Family Contribution **`$2,500 / year`** (`max_annual_budget_usd: 2500`). Requires ~97% of Cost of Attendance (~$88k–$92k/yr) covered by institutional grants for all four years.
- **School Context:** Non-feeder public comprehensive high school; national science curriculum taught in native language; ~0–1 U.S. applicants per year.
- **Verified Academics & Rigor:**
  - **GPA:** `9.6 / 10.0` (unweighted national scale, Grades 9–11; Grade 12 Q1 pending).
  - **Class Rank:** **`[MISSING / ESTIMATED]`** — School does not publish exact numeric ranks; counselor narrative indicates top ~2%–3% of ~180 students.
  - **Rigor:** Highest available school math/physics/CS track + self-studied external **AP Calculus BC (`5`)** and **AP Computer Science A (`5`)**.
  - **Standardized Tests:** SAT **`1520`** (`790 Math`, `730 EBRW`), single sitting; TOEFL iBT **`109`**.
- **Verified Outputs & Distinctions:**
  - Open-source Python CLI for low-cost air-quality sensor calibration (**`380+` GitHub stars**, deployed across **14 municipal school/citizen monitoring stations**).
  - **Regional Science Fair — 1st Place** (Applied Computing, Grade 11).
  - **National Informatics Competition — Honorable Mention / Top-25 Finalist** (Grade 11).
  - **Part-time paid IT / database assistant** at a community clinic (`8 hrs/wk`, Grades 11–12, supporting household income).
  - **External Recommender:** Local university environmental engineering lecturer who directly supervised sensor validation.
- **Planned / Zero-Inflation Items (`+0%` in Current Verified Odds):**
  - **3 Online ML Course Certificates:** Generic MOOC completion → **`+0%`**.
  - **January Manuscript Submission Intention:** Unreviewed preprint planned for January → **`+0%`** in Current Verified Odds.
- **Deadline Feasibility Catch:**
  - Any January manuscript submission or review outcome arrives **after** the Nov 1 ED deadline (completely ineligible for ED) and risks missing early RD committee reads unless officially accepted by mid-January. Modeled strictly in the requested **Hypothetical Scenario (RD only)** column.

---

## 2. University Probability Table (`[ESTIMATED]`)

| University | Aid Policy (Need-Blind / Need-Aware) | Unhooked Base Rate (ED / RD) | Current Verified Odds (% band + point) | Hypothetical Scenario Odds *(if peer-reviewed before RD)* | Delta vs. Prior Estimate |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Crestwood University** *(Illustrative Need-Blind Benchmark)* | **Need-Blind** for all citizenships; meets 100% demonstrated need (no-loan) | **ED:** `~3.0%` `[ESTIMATED]`<br>**RD:** `~2.0%` `[ESTIMATED]` | **ED:** `2.5% – 5.0%` (`3.6%` `[ESTIMATED]`)<br>**RD:** `1.5% – 3.5%` (`2.3%` `[ESTIMATED]`) | **ED:** `2.5% – 5.0%` (`3.6%` `[ESTIMATED]` — post-deadline `+0%`)<br>**RD:** `2.0% – 4.5%` (`3.1%` `[ESTIMATED]`) | **`+0%`** *(MOOCs & preprint plan add zero)* |
| **Mercer-Hale Institute** *(Illustrative Need-Aware Benchmark)* | **Need-Aware** for international applicants; capped `CDS H6` aid budget | **ED:** `~1.3%` `[ESTIMATED]`<br>**RD:** `~0.9%` `[ESTIMATED]` *(after CS cap + aid penalty)* | **RD (CS Direct):** `0.5% – 1.8%` (`1.0%` `[ESTIMATED]`) | **RD (CS Direct):** `0.8% – 2.4%` (`1.4%` `[ESTIMATED]`) | **`+0%`** *(MOOCs & preprint plan add zero)* |

---

## 3. Deep Calibration Rationale

### Official CDS / Policy Realities & Base-Rate Math
*Note: Figures below use illustrative institutional CDS benchmarks to demonstrate the step-by-step math.*

1. **Crestwood University (Need-Blind + Open-Entry Curriculum):**
   - **Headline vs. Unhooked ED:** Illustrative `CDS C1/C21` shows a `5.0%` overall admit rate and `14.0%` headline ED rate. However, recruited athletes, legacy, and domestic match cohorts absorb an estimated ~35% of ED admits, leaving an unhooked domestic-blended ED rate near `~10.0%` `[ESTIMATED]`.
   - **International Pool & Need-Blind Volume Paradox:** `CDS B2` shows ~11% international enrollment (~175 seats/year) against ~10,500 international applications (~250 admits → `~2.4%` overall international admit rate `[ESTIMATED]`). Because Crestwood is need-blind globally, massive global demand compresses the **unhooked international base rate** to **`~3.0%` ED / `~2.0%` RD `[ESTIMATED]`**.
   - **Multipliers & Gate:** Aid Multiplier = `1.0x` (need-blind); Major Cap Multiplier = `1.0x` (open-entry curriculum, no direct-admit CS barrier). Academic Floor (`1520` SAT, `790` Math, external AP `5`s, top ~3% GPA, `109` TOEFL) clears the screen cleanly. Verified real-world sensor deployment + national finalist distinction + clinic work context earn a modest fair-credit lift to **`3.6%` ED / `2.3%` RD `[ESTIMATED]`**.
   - **ED Binding Warning:** Crestwood meets 100% of *its* calculated need, not necessarily a family's self-estimated `$2,500` budget. An unexpected `$12k/yr` family contribution calculation would force an ED financial-aid release or hardship—verify Crestwood's international Net Price / CSS guidance before locking ED.

2. **Mercer-Hale Institute (Need-Aware + Direct-Admit CS Cap):**
   - **Headline vs. CS Major Cap:** Illustrative `CDS C1` overall admit rate is `10.0%`, but Mercer-Hale admits directly into its School of Computer Science (`~4.2%` overall CS admit rate `[ESTIMATED]`, a `~0.42x` major-cap compression).
   - **Need-Aware Full-Aid Penalty:** Illustrative `CDS H6` reports that only ~28% of enrolled international undergraduates receive institutional grant aid (mean award `$58,000` vs. `$88,000` COA). Requesting a `~$85,500/yr` package (`full_aid`, EFC `$2,500`) consumes the aid budget of ~3 partial-pay students, applying an estimated **`0.30x` (`~3.3x` cut)** need-aware penalty against a `~3.0%` `[ESTIMATED]` pooled international CS rate → **`~0.9%` `[ESTIMATED]`** unhooked RD base rate.
   - **Gate & Verified Lift:** Verified outputs lift the file modestly above the `0.9%` baseline to **`1.0%` (`0.5% – 1.8%` `[ESTIMATED]`)**, but the hard `CDS H6` aid ceiling prevents a larger jump without an international-level outlier distinction.

### Patterns from Real Admitted vs. Rejected Profiles *(with Bias Disclosure)*
- **Dataset Bias Disclosure:** Public reports on `r/collegeresults` and `r/ApplyingToCollege` suffer heavily from **self-selection bias** (extreme-stat applicants and dramatic upsets over-post) and **survivorship bias** (outliers with full-ride awards mask hundreds of near-identical rejected international STEM profiles). Forum anecdotes are used strictly for qualitative pattern analysis, never as base rates.
- **What Admitted High-Need Internationals Showed:** Successful unhooked international full-aid admits almost always paired near-ceiling academics with **externally verifiable, non-school-dependent impact** (e.g., international olympiad hardware, peer-reviewed research, or software adopted outside their own school) plus compelling personal narrative context explaining resource constraints.
- **Why High-Stat International CS Profiles Got Rejected:** `1530–1570` SAT scores, top 2% national GPAs, MOOC certificates, and unshipped GitHub portfolios are heavily **oversupplied** in the international CS sub-pool. At need-aware schools, strong `full_aid` applicants routinely lose tie-breakers to equally qualified `full_pay` or `$30k+` EFC international candidates.

### Strongest Verified Assets (Fair Credit)
1. **Real-World Technical Deployment Under Constraint:** A `380+` star open-source calibration CLI actively used by 14 local air-quality monitoring stations—corroborated by a university lecturer's independent LOR—separates verified engineering execution from typical student toy projects.
2. **External Academic Validation from a Non-Feeder Public School:** Self-studied AP Calculus BC (`5`) and AP CSA (`5`) alongside a `790` SAT Math and `109` TOEFL neutralize grading ambiguity for U.S. admissions readers unfamiliar with the local national scale.
3. **Substantive Socioeconomic & Work Context:** Holding an `8 hrs/week` paid IT clinic role while sustaining top-3% grades and national computing finalist placement signals resilience and time-constrained execution.

### Top 3 Rejection Risks (Admissions Officer View)
1. **Brutal Budget Displacement at Need-Aware Schools:** At Mercer-Hale, a `$2,500` EFC means one admitted seat displaces roughly three partial-aid international CS applicants; "very good" is frequently insufficient when budgets tighten in late RD rounds.
2. **Non-Feeder Counselor & Teacher LOR Readability:** Without experienced U.S.-style college counseling, vague or overly brief translated school recommendations can under-contextualize a student's national standing compared to applicants from established private international feeders.
3. **Hyper-Dense CS Sub-Pool Without an International-Tier Medal:** National Honorable Mention + Regional 1st Place are genuine achievements, yet at Crestwood's `~2%` international pool they compete directly against International Olympiad medalists and multi-year national team members pitching similar technical themes.

---

## 4. What Actually Moves the Odds (`+Δ%`) vs. What Does Nothing (`+0%`)

| Action / Item | Expected Odds Effect | Calibration Explanation |
| :--- | :---: | :--- |
| **3 Coursera ML Certificates** | **`+0%`** | Zero scarcity in selective CS pools; treated as routine self-study. |
| **January Preprint Intention / Draft** | **`+0%`** | Unreviewed manuscripts and future plans add zero; misses Nov 1 ED completely. |
| **Expanding Sensor Deployment + Publishing Verified Impact Metrics Before RD** | **`+Δ%` (Modest)** | Moving from 14 to e.g. 40+ documented stations with a municipal partner confirmation strengthens real-world product differentiation. |
| **Official Acceptance in a Legitimate Peer-Reviewed Venue (Prior to Jan 15)** | **`+Δ%` (Small–Moderate in RD)** | Shifts an unverified draft into externally vetted scholarship (modeled in the RD Hypothetical column above). |
| **Adding Need-Blind / Full-Need-Met & Merit-Granting Safety/Match Options** | **Portfolio Survival (`High Impact`)** | Rather than chasing low-probability single-digit lotteries exclusively, balancing the list with full-tuition/full-ride merit programs and affordable international/domestic backup options prevents a zero-offer March. |
