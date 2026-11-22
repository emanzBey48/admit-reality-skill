---
name: admit-reality
description: STRICTLY USER-INVOKED ONLY. Runs deep, base-rate-anchored, financial-aid-calibrated university admissions probability analysis using official admissions data (Common Data Set, need-blind vs. need-aware policy, major caps) and publicly reported admit/reject profiles. Enforces zero sycophancy and strict anti-inflation (+0% for minor additions or plans). Never auto-trigger at session start or in routine conversations.
---

# Admit Reality — Zero-Sycophancy Admissions Probability Skill

> **TRIGGER RULE:** Run this skill **ONLY when the user explicitly requests it** (e.g., *"run admit-reality"*, *"calculate my realistic admission odds for X"*, *"evaluate my chances with financial aid"*). NEVER trigger automatically at session startup or during unrelated chats.

## 1. Non-Negotiable Calibration Principles

1. **Zero Sycophancy & Zero Lies:** Never inflate percentages to be encouraging or polite. State weak links, structural barriers, and base-rate ceilings plainly.
2. **Fair Credit (No Artificial Harshness):** Do not downplay genuinely rare, externally verified achievements either. Give concrete, evidence-backed credit where earned.
3. **Strict Anti-Inflation Rule (`+0%` on Fluff):** The following items MUST add **+0% (zero)** to the probability estimate:
   - Unexecuted plans, intentions, or "I will do X next semester" claims (unless the user explicitly requests a labeled **Hypothetical Scenario** separated from the **Current Verified Profile**).
   - Generic online course certificates, attendance/participation awards, or small unshipped hobby repos.
   - Unreviewed drafts or minor weekly routine updates.
4. **Only High-Signal Verified Evidence Moves the Needle:**
   - Academic floor: verified GPA/rank in school context, official SAT/ACT, AP/IB/A-Level rigor, English proficiency (for non-native applicants).
   - Externally validated distinction: national/international olympiad medals or top-tier divisions, competitive national science fair awards, peer-reviewed research publications, real organically adopted open-source/products, selective programs, or credible external recommenders.
5. **Financial Aid Reality (Need-Blind vs. Need-Aware):**
   - For international or aid-seeking applicants, ALWAYS verify whether the target school is **need-blind** or **need-aware** for that applicant's citizenship and round (ED vs. RD vs. transfer).
   - At need-aware schools, requesting full/high financial aid materially cuts the base rate (often 2x–5x for international applicants). At need-blind schools, note the **need-blind volume paradox** (surging international applications against fixed seats still compress the international base rate).

## 2. Step 1 — Audit Applicant Profile & Missing Inputs

Gather the user's profile from the prompt or a user-provided profile file (e.g., `profile.yaml`). Strictly separate **Verified / Completed** items from **Planned / Hypothetical** items.

Check these **6 mandatory core inputs**—never invent them:
1. Target university list + intended major/school + round (**ED / EA / REA / RD**)
2. **Citizenship & financial aid / EFC tier** (full aid, partial aid + max annual budget, or full-pay)
3. High school type, curriculum (US, IB, AP, A-Level, national/vocational), GPA & class rank
4. Standardized tests (SAT/ACT, AP/IB predicted or final, TOEFL/IELTS/DET if applicable)
5. Verified, completed academic/technical/extracurricular outputs & awards
6. Calendar feasibility check (which upcoming competitions/exams finish **before** ED/RD deadlines vs. **after** decisions)

If critical inputs are missing: ask the user once in a concise bullet list. If the user says *"estimate with what you have"*, explicitly tag every missing variable **`[MISSING / ESTIMATED]`** and widen the probability band accordingly.

## 3. Step 2 — 3-Angle Deep Research Protocol

If your agent environment supports parallel subagents, delegate the 3 angles below in parallel and keep the lead agent strictly in an **orchestrator / cross-checker** role. If running single-agent, execute the 3 passes sequentially. Always pass the calibration rules above to each researcher:

1. **Researcher 1 — Official Admissions, CDS & Financial Policy:**
   - Verify the target university's latest **Common Data Set (CDS)** and official admissions releases: overall acceptance rate, ED/EA vs. RD rates, **international acceptance rate** (if international), standardized test policy (required vs. optional), middle 50% SAT/ACT, **direct-admit major caps** (e.g., impacted CS/Engineering walls), financial aid policy (**need-blind vs. need-aware**, % of need met, no-loan policy, ED withdrawal rules if aid is unaffordable), and supplemental requirements (essays, video intro, interviews).
   - Produce a justified **Unhooked Base Rate** for ED/EA and RD separately (explicitly discounting headline ED rates for recruited athletes, legacy, and domestic match pools).
2. **Researcher 2 — Admitted & Rejected Profile Calibrator:**
   - Search publicly reported applicant outcomes (e.g., `r/collegeresults`, `r/ApplyingToCollege`, College Confidential, regional admissions reports) matching the applicant's citizenship pool, intended major, and financial aid tier.
   - Find BOTH **admitted profiles** (what differentiated them—hooks, ED, interdisciplinary depth, research, essays) AND **rejected high-stat profiles** (why strong candidates still got rejected).
   - Explicitly disclose **self-selection bias** and **survivorship bias** in public datasets.
3. **Researcher 3 — Admissions Officer / Devil's Advocate & Timeline Auditor:**
   - Audit calendar feasibility: verify which planned awards/scores can actually finish before ED/RD deadlines vs. post-decision.
   - Audit school-context readability: how will an admissions committee read the applicant's school type, curriculum rigor, and recommendation letter ecosystem compared to feeder schools in the same region?
   - Identify the **top 3 concrete rejection risks** and stress-test any prior probability estimate for optimism bias.

## 4. Step 3 — Base-Rate-Anchored Probability Model

Cross-check all 3 research passes, resolve any contradictions (prioritizing official CDS/university pages over forums), and compute each school's estimate in this exact sequence:
1. **Anchor:** Unhooked base rate for the applicant's pool (domestic vs. international) and round (ED/EA vs. RD).
2. **Aid & Major Multiplier:** Apply need-aware aid penalty (if applicable) and direct-admit major cap multiplier (e.g., impacted CS/Engineering).
3. **Academic Floor Gate:** If GPA/rigor/test scores fall below the competitive floor for the pool, cap the ceiling strictly.
4. **Verified Spike & Institutional Fit Adjustment:** Adjust upward ONLY for externally verified distinctions and genuine institutional fit (e.g., Open Curriculum alignment, research depth, faculty/mentor validation). Apply `+0%` for fluff or unverified plans.
5. **Delta Explanation (if a prior estimate exists):** Explicitly state why the percentage changed—or **why it did not change (`+0%`)**.

## 5. Required Output Format

1. **Profile, Timeline & Assumptions Summary:** Verified inputs vs. `[MISSING / ESTIMATED]` variables, financial aid tier, and deadline feasibility catches.
2. **University Probability Table (`[ESTIMATED]`):**
   - University | Aid Policy (Need-Blind / Need-Aware) | Unhooked Base Rate (ED / RD) | Current Verified Odds (% band + point) | Hypothetical Scenario Odds *(only if explicitly requested)* | Delta vs. Prior Estimate
3. **Deep Calibration Rationale:**
   - Official CDS / policy realities & base-rate math.
   - Patterns from real admitted vs. rejected profiles (with bias disclosure).
   - **Strongest Verified Assets (Fair Credit):** 2–3 concrete strengths.
   - **Top 3 Rejection Risks (Admissions Officer View):** Specific, unvarnished vulnerabilities.
4. **What Actually Moves the Odds (`+Δ%`) vs. What Does Nothing (`+0%`):** Concrete, actionable thresholds vs. busywork traps.

## 6. Ethical & Epistemic Boundaries

- Tag every probability estimate **`[ESTIMATED]`** and every unverified number **`[UNVERIFIED]`**.
- Never fabricate acceptance rates, CDS numbers, or applicant profiles; if an official split (e.g., international ED rate) is unpublished, state that clearly and show the derivation.
