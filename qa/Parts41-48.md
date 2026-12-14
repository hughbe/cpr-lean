# QA findings — CPR Parts 41, 42, 44, 45, 46, 47, 48 (Part 43 does not exist)

Checked 14 December 2026. Every quotation below is from a fresh fetch made that
day of `https://www.legislation.gov.uk/uksi/1998/3132/part/NN` and the
justice.gov.uk page for the Part. A word-level diff of the two texts was run
rule by rule. Where an official slip is in issue, the amending instrument "as
made" on legislation.gov.uk was also checked, to tell an A1 (the instrument
itself) from an A4 (the editors' consolidation). Practice Directions are not
on legislation.gov.uk. Observations on PD 45 and PD 46 are labelled as such
and quote the current justice.gov.uk PD pages.

| Part | legislation.gov.uk currency | justice.gov.uk footer date | # A items | # B items |
|---|---|---|---|---|
| 41 | 14 Dec 2026 | Updated: Thursday, 6 April 2023 | 2 | 0 |
| 42 | 14 Dec 2026 | Updated: Wednesday, 6 April 2022 | 2 | 2 |
| 44 | 14 Dec 2026 | Updated: Sunday, 1 October 2023 | 3 | 0 |
| 45 | 14 Dec 2026 | Updated: Saturday, 6 April 2024 (PD 45: Thursday, 28 March 2024) | 6 + 3 PD 45 | 3 |
| 46 | 14 Dec 2026 | Updated: Sunday, 1 October 2023 (PD 46: Saturday, 6 April 2024) | 2 | 1 (PD 46) |
| 47 | **11 Dec 2026** (not 14 Dec) | Updated: Wednesday, 6 April 2022 | 5 | 1 |
| 48 | 14 Dec 2026 | Updated: Monday, 30 January 2017 | 2 | 0 |

For every Part, the legislation.gov.uk outstanding-changes box lists only
S.I. 2026/97 r 7(3)(c), (4) (new rr 77.1A(c), 77.2A). These do not affect
Parts 41–48.

---

## Part 41 — Damages

### r 41.1(2)(a) and Section I heading — "Supreme Court Act 1981"
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "“SCA s.32A” means section 32A of the Supreme Court Act 1981"; Section I heading: "PROCEEDINGS TO WHICH SECTION 32A OF THE SUPREME COURT ACT 1981 OR SECTION 51 OF THE COUNTY COURTS ACT 1984 APPLIES"
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): same ("Supreme Court Act 1981").
- **History:** The Act was renamed the Senior Courts Act 1981 by the Constitutional Reform Act 2005, Sch 11 para 1 (from 1 October 2009). Para 1(2) substitutes the new name "wherever they occur in any enactment". Neither r 41.1 nor the heading has been amended. Other Parts in this range use the new name (e.g. r 44.13(1), r 46.8).
- **Issue:** The rule uses the Act's pre-2009 name, and the defined abbreviation "SCA" comes from that old name.
- **Suggested fix:** Read "Senior Courts Act 1981" in r 41.1(2)(a) and in the Section I heading.
- **Lean:** not modelled (docstring only).
- **Confidence:** high (that the name is stale; it has no effect on meaning).

### r 41.3A(3)(a) — "control of money received by a child or patient"
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "when it gives directions under rule 21.11 (control of money received by a child or patient)"
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): same.
- **History:** r 41.3A was inserted by S.I. 2006/3435 r 9 (in force 6 April 2007). Part 21 was substituted by S.I. 2007/2204 (in force 1 October 2007), which replaced "patient" with "protected party". r 21.11's heading is now "Control of money recovered by or on behalf of a child or protected party".
- **Issue:** The gloss on r 21.11 uses the pre-Mental Capacity Act word "patient" and an old heading. It was not updated when Part 21 was replaced six months after r 41.3A was made.
- **Suggested fix:** Read "(control of money recovered by or on behalf of a child or protected party)".
- **Lean:** `CPR/Part41/Main.lean` — `ApportionmentOccasion.rule21_11Directions` (docstring).
- **Confidence:** high.

**B3 (Part 41):** justice.gov.uk runs footnote numbers into the Act years ("Supreme Court Act 19811", "Damages Act 19963") and uses single quotes. The official text itself prints "28 days written notice" (r 41.3(4)–(5)) without the apostrophe; justice.gov.uk has "28 days' written notice". This is trivial. No other differences.

---

## Part 42 — Change of Solicitor

### r 42.2(6) lead-in — "… is provided is revoked or withdrawn"
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "Where the determination that a person qualifies for civil legal services under Part 1 of the Legal Aid, Sentencing and Punishment of Offenders Act 2012 is provided is revoked or withdrawn—"
- **justice.gov.uk** (footer "Updated: Wednesday, 6 April 2022"): "Where the determination that a person qualifies for civil legal services under Part 1 of the Legal Aid, Sentencing and Punishment of Offenders Act 2012 is –" (see B2 below)
- **History:** Before 6 April 2025 the lead-in read "Where the certificate of a person to whom legal aid is provided is revoked or withdrawn—" (legislation.gov.uk point-in-time text for 5 April 2025; also S.I. 2013/534 Sch para 13(a)(i)). S.I. 2025/106 r 8(a)(i), as made, says: "for “certificate of a person to whom legal aid is provided is revoked or”, substitute “determination that a person qualifies for civil legal services under Part 1 of the [LASPO 2012] is”" (in force 6 April 2025).
- **Issue:** The instrument's words match the old text exactly. Applied correctly, the result is "Where the determination that … under Part 1 of the [2012 Act] is withdrawn—". legislation.gov.uk replaced only "certificate of a person to whom legal aid is" and left "provided is revoked or" in place. So the garble comes from the consolidation, not from the Rules. This is for The National Archives.
- **Lean:** `CPR/Part42/Main.lean` — `History.retainerDeterminedOn` (docstring; the model already reads "is withdrawn").
- **Confidence:** high.

### r 42.4(1)(a)(iii) — "has ceased to practice"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(iii)has ceased to practice; or"
- **justice.gov.uk** (footer "Updated: Wednesday, 6 April 2022"): same.
- **History:** Original 1998 text; not amended.
- **Issue:** This needs the verb, which in British spelling is "practise". Low priority.
- **Suggested fix:** Read "has ceased to practise".
- **Lean:** not modelled.
- **Confidence:** high (low importance).

### r 42.2(6)(a) — references to the 2000 and 1989 legal aid regulations
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "as soon as the solicitor’s retainer is determined under regulation … 41 of the Civil Legal Aid (Procedure) Regulations 2012; and"
- **justice.gov.uk** (footer "Updated: Wednesday, 6 April 2022"): "as soon as his retainer is determined – (i) under regulation 4 of the Community Legal Service (Costs) Regulations 2000; or (ii) under regulation 83 of the Civil Legal Aid (General) Regulations 1989; and"
- **History:** (6)(a) was substituted by S.I. 2013/534 Sch para 13(a)(i) (1 April 2013). "24 or" was omitted by S.I. 2025/106 r 8(a)(ii) (6 April 2025). r 42.2(7) was omitted by S.I. 2025/106 r 8(b).
- **Issue:** justice.gov.uk prints the pre-April-2013 version of (6)(a), which is more than a decade out of date.
- **Lean:** `CPR/Part42/Main.lean` — module `## Source check`.
- **Confidence:** high.

### r 42.2(6) lead-in on justice.gov.uk — no verb
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): see the A4 entry above (intended: "… under Part 1 of [LASPO 2012] is withdrawn—").
- **justice.gov.uk** (footer "Updated: Wednesday, 6 April 2022"): "Where the determination that a person qualifies for civil legal services under Part 1 of the Legal Aid, Sentencing and Punishment of Offenders Act 2012 is –"
- **Issue:** justice.gov.uk has taken the 2025 wording of the lead-in but dropped the verb, so the sentence has no condition. This text was never the law. The page's footer (April 2022) is also older than the words it prints.
- **Lean:** `CPR/Part42/Main.lean` — module `## Source check`.
- **Confidence:** high.

**B3 (Part 42):** quote style ('solicitor'); footnote markers run into the regulation years ("Regulations 20001").

---

## Part 44 — General Rules about Costs

### r 44.1(1) "authorised court officer", head (iii) — "the the Family Court"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(iii) the the Family Court;"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "(iii) the Family Court;"
- **History:** As substituted by S.I. 2013/262, head (iii) read "the Principal Registry of the Family Division; or". S.I. 2014/407 r 18(a), as made, says: "for “Principal Registry of the Family Division; or” substitute “the Family Court;”" (in force 22 April 2014). The "the" before the replaced words survives.
- **Issue:** The amending instrument itself doubles the article, so legislation.gov.uk has applied it correctly. justice.gov.uk silently corrects it.
- **Suggested fix:** Read "the Family Court;".
- **Lean:** `CPR/Part44/Main.lean` — `CostsOfficer` (docstring unaffected).
- **Confidence:** high.

### r 44.1(1) "authorised court officer" — heads numbered (i), (ii), (iii), (iiia), (v)
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(iiia) the High Court; or (v) the Costs Office,"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "(iiia) the High Court; or (iv) the Costs Office,"
- **History:** In S.I. 2013/262 as made, and on legislation.gov.uk's point-in-time text for 21 April 2014, the Costs Office head is "(iv)". S.I. 2014/407 r 18 only substituted words in (iii) and inserted (iiia). No instrument renumbers (iv), and no annotation is attached to "(v)".
- **Issue:** legislation.gov.uk prints "(v)" where the made text is "(iv)", leaving a gap in the numbering. This looks like an editorial renumbering error, for The National Archives.
- **Lean:** `CPR/Part44/Main.lean` — module `## Source check` (noted; no effect on the model).
- **Confidence:** medium-high (no amendment found that renumbers it; legislation.gov.uk shows no annotation).

### r 44.13(2) — "claimant" includes any person "making a counterclaim or an additional claim"
- **Category:** A3
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "“claimant” means a person bringing a claim to which this Section applies or an estate on behalf of which such a claim is brought, and includes a person making a counterclaim or an additional claim."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): identical.
- **History:** Unamended since Part 44 was substituted by S.I. 2013/262 (1 April 2013). legislation.gov.uk shows no annotation. An earlier Lean note called it a 2023 amendment. That was a model error, corrected in the Lean file, and is not a QA point.
- **Issue:** The closing words are not limited to a counterclaim or additional claim "to which this Section applies". Read literally, any defendant in proceedings that include a personal injury claim who counterclaims for anything becomes a "claimant" for Section II. An example is a counterclaim for vehicle damage only. Under r 44.14, costs orders against that defendant then become unenforceable beyond its own recoveries, including the costs of the personal injury claim it lost. This looks wider than intended, and the point has been litigated.
- **Suggested fix:** Read "… and includes a person making a counterclaim or an additional claim to which this Section applies".
- **Lean:** `CPR/Part44/QOCS.lean` — `Position.isClaimant` and the example `Position.counterclaimant.isClaimant = true` (the model follows the literal text and does not ask what the counterclaim is for).
- **Confidence:** medium (whether the literal reading is intended is a policy question).

**B (Part 44):** none of substance. The justice.gov.uk text is current despite its 2023 footer, and is better than legislation.gov.uk on the two r 44.1 points above.

**B3 (Part 44):** footer date older than the content (the ADR limb of r 44.2(5)(e) and SLAPP r 44.2(9)–(10) are present); single quotes; footnote numbers run into Act years ("Senior Courts Act 19819or"); r 44.3(5)(d) ends with "," where the official text has ";".

---

## Part 45 — Fixed Costs

### r 45.15(b) — "apples"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "rule 36.24 apples instead of the relevant Section."
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): same.
- **History:** S.I. 2023/572 r 15 and Sch 3 (Part 45 substituted, 1 October 2023). The misprint is in Sch 3 as made.
- **Issue:** Typo.
- **Suggested fix:** Read "applies".
- **Lean:** `CPR/Part45/Main.lean` — `governingRule`; module docstring "Points where the printed text is defective".
- **Confidence:** high.

### r 45.37(a) — both limbs numbered "(i)"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(i)on the papers, Stage 3 Type A fixed costs; or (i)at a hearing, Stage 3 Type A and B fixed costs;"
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): same.
- **History:** S.I. 2023/572 Sch 3 as made, which has the same duplicate. In the lead-in, "36.30" was substituted for "36.29" by S.I. 2024/106 r 9(6) (6 April 2024).
- **Issue:** Wrong numbering. Compare r 45.30(b)(i)–(iii).
- **Suggested fix:** Renumber the second limb "(ii)".
- **Lean:** `CPR/Part45/Protocols.lean` — `r45_37`.
- **Confidence:** high.

### r 45.50(4) — lettering of the specialist-advice conditions
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(a)legal advice is obtained from, or a statement of case is drafted by— (b)a specialist legal representative … ; or (c)the intended trial advocate; and (d)the use of that person … is justified."
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): same.
- **History:** S.I. 2023/572 Sch 3 as made. The parallel r 45.46(2) in the same Schedule is correctly structured as (a)(i), (a)(ii), (b).
- **Issue:** (b) and (c) are sub-limbs of (a) and should be (i) and (ii). As printed, (a) is an incomplete sentence and the "or"/"and" structure is unclear.
- **Suggested fix:** Re-letter as in r 45.46(2): (a) "… drafted by—" (i) specialist …; or (ii) intended trial advocate; and (b) "the use of that person … is justified".
- **Lean:** `CPR/Part45/Tracks.lean` — `itSpecialistStageAllowed`.
- **Confidence:** high.

### r 45.51(1)(a) and (2)(c) — "stages S8 and 9"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(a)if there has been a trial, those fees appropriate in stages S8 and 9; and (b)if appropriate, those costs specified in stages S2, S7, S9, S12, S13 and S14."; (2)(c) "… in stages S8 and 9; and" with (2)(d) "… stages S9, S12, S13 and S14."
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): same.
- **History:** S.I. 2023/572 Sch 3 as made.
- **Issue:** "9" lacks the "S" prefix. Also, S9 (another legal representative attending trial, per PD 45 Table 14) appears in both (a) and (b). Meanwhile the trial advocacy fees, S10 ("Advocacy fee: day 1") and S11 (subsequent days), are named nowhere in r 45.51(1)–(2). This suggests the reference may have been meant to cover the advocacy stages, not merely "S9".
- **Suggested fix:** At minimum read "stages S8 and S9". The Committee may wish to confirm whether "stages S8, S10 and S11" (or "S8 to S11") was intended.
- **Lean:** `CPR/Part45/Tracks.lean` — `itCostsAfterPreliminaryIssue` (the model reads "S8 and S9").
- **Confidence:** high that the text is defective; medium on what was intended.

### r 45.54(1) — stray ")"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "45.54.—(1) ) In Table 15, the reference to the number of defendants is to the number of active defendants …"
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): same.
- **History:** S.I. 2023/572 Sch 3 as made, which has the same stray parenthesis.
- **Issue:** Typographical error.
- **Suggested fix:** Delete the second ")".
- **Lean:** `CPR/Part45/NoiseInducedHearingLoss.lean` — Table 15 docstrings (`r 45.54(1)`).
- **Confidence:** high.

### Part 45 contents table — seven entries differ from the rule headings
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026). Contents table vs heading:
  - r 45.6: "Defendants’ costs - assessment" vs "Defendants’ costs"
  - r 45.24: "Scope, interpretation and application" vs "Scope, application and interpretation"
  - r 45.34: "Additional advice on value of claim" vs "… on the value of the claim"
  - r 45.37: "… the defendant’s RTA Protocol offer" vs "… relevant Protocol offer"
  - r 45.39: "Account of payment of Stage 1 fixed costs" vs "… Stage 1 and Stage 2 fixed costs"
  - r 45.41: "… or electing not to continue under, …" vs "… or continue under, …"
  - r 45.64: "Determination where all parties agree …" vs "… where parties agree …"
- **History:** The first six are in S.I. 2023/572 Sch 3 as made (contents table vs body). r 45.64 dates from S.I. 2024/839 r 11 (Section X). No heading-amendment annotations appear.
- **Issue:** Cosmetic inconsistency within the Rules. The r 45.37 and r 45.39 entries are the most misleading.
- **Suggested fix:** Align the contents-table entries with the rule headings.
- **Lean:** not modelled.
- **Confidence:** high (low importance).

### PD 45 observation — Table 12 is not monotone in complexity band below £3,615 damages
- **Category:** A3 (PD 45, not on legislation.gov.uk)
- **PD 45 text** (justice.gov.uk PD 45 page, footer "Updated: Thursday, 28 March 2024", as served 14 Dec 2026), Table 12, row B(1) "On or after the date that the court issues the claim, but before the date that the court allocates the claim under Part 26": band 1 "£2,168"; band 2 "£1,445 + an amount equivalent to 20% of the damages"; band 3 "£3,303 + an amount equivalent to 20% of the damages"; band 4 "£3,097 + an amount equivalent to 40% of the damages + £785 per extra defendant". Row C: band 1 "£3,923"; band 2 "£3,303 + … 20% of the damages agreed or awarded".
- **Issue:** Band 1 claims get flat sums. Below £3,615 damages, a band 2 claim that settles after issue therefore recovers less than a simpler band 1 claim settling at the same point. At £1,000 the figures are £1,645 against £2,168. The crossover is £3,615 at B(1), £1,035 at B(2), and £3,100 at B(3) and C. In the same way, below £1,030 damages with one defendant, band 4 recovers less than band 3 at B(1): at £1,000, £3,497 against £3,503. From £3,615 damages the table is monotone in band at every stage. At pre-issue stage A it is monotone at every value. Agreed damages below £3,615 are realistic for fast-track personal injury claims, because "damages" here means agreed or awarded damages, not the value claimed.
- **Suggested fix:** If unintended, give band 2 a floor at B(1)–C of not less than the band 1 figure, e.g. "the greater of £2,168 or £1,445 + 20% of the damages" (as Table 12 A(1) band 2 already does with "the greater of £681 or …"). Treat band 4 vs band 3 likewise.
- **Lean:** `CPR/Part45/Tracks.lean` — `table12_band1_exceeds_band2`, `table12_band3_exceeds_band4`, `table12_band_threshold_sharp` (£3,614 still inverted), and `table12_mono_band` (monotone from £3,615).
- **Confidence:** high on the arithmetic; whether it matters is a policy question.

### PD 45 observation — fast track figures can exceed intermediate track figures (band 4, high damages)
- **Category:** A3 (PD 45, not on legislation.gov.uk)
- **PD 45 text** (justice.gov.uk PD 45 page, as served 14 Dec 2026): Table 12 band 4 A(1)–(3) "£2,684 + an amount equivalent to 15% of the damages + £526 per extra defendant"; C "£8,155 + an amount equivalent to 40% of the damages agreed or awarded + £785 per extra defendant". Table 14 band 4 S1 "£9,601 + an amount equivalent to 8% of the damages"; S8 "£29,938 + an amount equivalent to 22% of the damages, less £1,445 if that party did not prepare the trial bundle".
- **Issue:** With £100,000 damages and one defendant, fast track pre-issue settlement (A) gives £17,684 but intermediate track S1 only £17,601. The inversion starts at about £98,815, because 15% outruns 8%. At trial with £100,000 damages and three extra defendants, fast track C gives £50,510 against intermediate S8 (no bundle) £50,493. Within the fast track's own value range (damages up to £25,000), the intermediate figures are never lower (`it_S1_ge_ft_A`, with up to 9 extra defendants). For one defendant and damages up to £100,000, S8 is never below C (`it_trial_ge_ft_trial`). So the inversion arises only where a fast-track claim produces damages far above the £25,000 track limit. Its practical significance is therefore low, but it shows the percentages are not coordinated across the two tables.
- **Suggested fix:** None proposed beyond noting it for any review of the tables.
- **Lean:** `CPR/Part45/Tracks.lean` — `ft_A_can_exceed_it_S1`, `ft_trial_can_exceed_it_trial` (cf. `it_S1_ge_ft_A`, `it_trial_ge_ft_trial`).
- **Confidence:** high on the arithmetic; low practical importance.

### PD 45 observation — Table 1 row A "complexity bands 1, 2 of 3"
- **Category:** A1-type (PD 45, not on legislation.gov.uk)
- **PD 45 text** (justice.gov.uk PD 45 page, as served 14 Dec 2026): "A. A claim which would normally be or is assigned to complexity bands 1, 2 of 3 of Table 12"
- **Issue:** Typo for "1, 2 or 3".
- **Suggested fix:** Read "complexity bands 1, 2 or 3".
- **Lean:** `CPR/Part45/Tracks.lean` — `table1`.
- **Confidence:** high.

### r 45.7(1) — justice.gov.uk still prints "49.50"
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "rules 45.5, 45.6, 45.9, 45.10, 45.11, 45.12, 45.13, 45.43, 45.45, 45.46, 45.49 and 45.50 shall apply as if the counterclaim were a claim."
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): "… 45.46, 45.49 and 49.50 shall apply as if the counterclaim were a claim."
- **History:** "49.50" was an A1 slip in S.I. 2023/572 Sch 3 as made. S.I. 2026/97 r 5(1) corrected it, in force 6 April 2026 (r 1(2)(a)). The instrument describes the place as "rule 45.7(1)(b), in the full-out", and legislation.gov.uk's annotation copies that. The words are in the closing words of r 45.7(1), not in (b).
- **Issue:** The official slip has been fixed. justice.gov.uk has not taken the correction.
- **Lean:** `CPR/Part45/Main.lean` — `counterclaimRules` (already read as r 45.50); module `## Source check`.
- **Confidence:** high.

### r 45.58(e)(ii)(bb) — "the Motor Insurance Database"
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(bb)Navigate (Motor Insurance Policy Database); and"
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): "(bb)the Motor Insurance Database; and"
- **History:** Substituted by S.I. 2026/97 r 5(2), in force 6 April 2026.
- **Issue:** justice.gov.uk omits the April 2026 amendment.
- **Lean:** `CPR/Part45/Disbursements.lean` (docstring; constructor name kept).
- **Confidence:** high.

### r 45.2 — "fixed in costs"
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "VAT may be recovered in addition to the amount of fixed costs in rules 45.8 and 45.15A and Section IV, Section VI, Section VII, Section VIII or Section X of this Part"
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): "VAT may be recovered in addition to the amount of fixed in costs rules 45.8 and 45.15A and in Section IV, Section VI, …"
- **History:** Words inserted by S.I. 2024/106 r 9 and S.I. 2024/839 r 11.
- **Issue:** justice.gov.uk has transposed "in costs", which garbles the sentence. This wording never was the law.
- **Lean:** `CPR/Part45/Main.lean` — module `## Source check` (noted as typographical).
- **Confidence:** high.

**B3 (Part 45):** The rules page footer (6 April 2024) is older than its content, which already includes the October 2024 and April 2025 amendments but not April 2026. The **PD 45 page footer "Updated: Thursday, 28 March 2024" is older than its content**: it already includes the 171st PD Update (in force 1 October 2024), which omits Table 1 Section D and Table 15A para (3) and inserts Table 17 (the page shows "Costs which the court may allow for a fixed costs determination | £500"). In r 45.5(8) justice.gov.uk has "entitled either to … or to both" where the official text has "entitled to either …, or to both" (same sense). Other B3 points: Section X heading punctuation ("Section X:"); r 45.16(2)(a)(iii) shown as "(iii) Omitted" rather than dots.

---

## Part 46 — Costs: Special Cases

### r 46.23(4)(a) — "an order under paragraph (2)"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(a)the court makes an order under paragraph (2) against a legally represented party; and"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): same.
- **History:** Section VIII (r 46.23) was inserted by S.I. 2022/783 r 18(2), in force 1 October 2022. The cross-reference is in the instrument as made.
- **Issue:** Paragraph (2) confers no power; it says no party "is entitled to an order for costs". The power to make a costs order is in paragraph (3). As printed, the notification duty attaches to an order that cannot be made. Compare r 44.8, which (4) copies.
- **Suggested fix:** Read "an order under paragraph (3)".
- **Lean:** `CPR/Part46/Review.lean` — `EnvironmentalReview.notifiedInTime` (modelling choice reads (3)).
- **Confidence:** high.

### r 46.23(3) — "the conduct of a party"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "The court may make an order for costs against a party if satisfied that the conduct of a party or that party’s legal representative, before or during the proceedings, was unreasonable or improper."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): same.
- **History:** S.I. 2022/783 r 18(2) as made (1 October 2022).
- **Issue:** The second "a party" is indefinite. Read literally, unreasonable conduct by any party (or its lawyer) would allow a costs order against any other party in an environmental review claim. The evident intent is that the paying party's own conduct must justify the order.
- **Suggested fix:** Read "if satisfied that the conduct of that party or that party’s legal representative …".
- **Lean:** `CPR/Part46/Review.lean` — `EnvironmentalReview.Proposed.mayOrder` (the `unreasonableOrImproper` field is the paying party's conduct, i.e. the intended reading).
- **Confidence:** medium (the drafting is ambiguous rather than plainly wrong).

### PD 46 observation — para 3.4 £24 rate shown without its transitional provision
- **Category:** B1 (PD 46, not on legislation.gov.uk)
- **PD 46 text** (justice.gov.uk PD 46 page, footer "Updated: Saturday, 6 April 2024"): "3.4 The amount, which may be allowed to a self represented litigant under rule 46.5(4)(b), is £24 per hour."
- **History:** The 186th PD Update (signed 16 July 2025; PD 46 change in force 1 October 2025) says: "In paragraph 3.4 for “£19” substitute “£24”." Its transitional provision 1 says the amendment "applies only to an amount for the time reasonably spent by a self represented litigant doing the work … on or after the date that the amendment comes into force."
- **Issue:** The PD page shows the new figure with no note that time spent before 1 October 2025 is still paid at £19 an hour. The page footer (April 2024) is also older than the October 2025 content. A reader assessing a litigant in person's costs that span the change would over-allow pre-October-2025 time.
- **Lean:** `CPR/Part46/Main.lean` — `LitigantInPerson.lipHourlyRateOn`, `WorkItem.amountOn`, `lipRateChangeDate`.
- **Confidence:** medium (transitional provisions normally sit in the Update rather than the PD text, but nothing on the PD page signals one).

**B (Part 46 rules):** none of substance. The justice.gov.uk rules text is current despite its 2023 footer.

**B3 (Part 46):** rules page footer (1 October 2023) older than content (r 46.2(3), S.I. 2025/893, 1 October 2025, is present); "district judge" lower case; "sub-sections"; "(a )£5,000" spacing in r 46.26 and r 46.28; footnote numbers run into Act years.

---

## Part 47 — Procedure for Detailed Assessment of Costs and Default Provisions

legislation.gov.uk states that this Part is current only to **11 December 2026**, not 14 December like the neighbouring Parts.

### r 47.18(5) — "Where paragraph (3) does not apply"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 11 Dec 2026): "(5) Where paragraph (3) does not apply, the court will, on receipt of the request for assessment provisionally assess the costs without the attendance of the solicitor, unless it considers that a hearing is necessary."
- **justice.gov.uk** (footer "Updated: Wednesday, 6 April 2022"): same.
- **History:** The same words appear in old r 47.17(5) (legislation.gov.uk point-in-time text for 2010). They were re-enacted unchanged as r 47.18 by S.I. 2013/262 Sch 1. S.I. 2013/534 Sch para 2(e)–(f) amended only (1) and (3).
- **Issue:** Paragraph (3) applies whenever notice of the client's interest has been given. Paragraph (4) gives a hearing only where the solicitor certifies that the client wishes to attend. So where notice of interest has been given but there is no (4) certificate, neither (4) nor (5) says what the court does. The usual case, provisional assessment, is then unprovided for. "Paragraph (4)" would close the gap. Compare r 47.19(4), which makes provisional assessment the default.
- **Suggested fix:** Read "Where paragraph (4) does not apply".
- **Lean:** `CPR/Part47/Rest.lean` — `LegalAidRequest.firstStep` (returns `notSpecified` for that case), `LegalAidRequest.attend_means_hearing`.
- **Confidence:** medium (long-standing wording; the gap is real but the intended reference is inferred).

### Section VI heading — "LSC Funded Client or , an Assisted Person …"
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 11 Dec 2026): "Detailed Assessment Procedure for Costs of A LSC Funded Client or [, an Assisted Person or Person to Whom Legal Aid is Made Available] where Costs are Payable …"
- **justice.gov.uk** (footer "Updated: Wednesday, 6 April 2022"): "… FOR COSTS OF A LSC FUNDED CLIENT, AN ASSISTED PERSON OR PERSON TO WHOM LEGAL AID IS MADE AVAILABLE WHERE COSTS ARE PAYABLE …"
- **History:** S.I. 2013/534 Sch para 2(c)(i), in force 1 April 2013: "for “or an Assisted Person” substitute “, an Assisted Person or Person to Whom Legal Aid is Made Available”". The heading as made by S.I. 2013/262 read "… Client or an Assisted Person …".
- **Issue:** legislation.gov.uk kept the "or" that the amendment replaced, giving "Client or , an Assisted Person". justice.gov.uk applies the amendment correctly. This is the same kind of misapplication as r 42.2(6), and is for The National Archives.
- **Lean:** not modelled.
- **Confidence:** high.

### Contents table — Section VI and r 47.18 entries not updated in 2013
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 11 Dec 2026): contents entry "SECTION VI – DETAILED ASSESSMENT PROCEDURE FOR COSTS OF A LSC FUNDED CLIENT OR AN ASSISTED PERSON WHERE COSTS ARE PAYABLE OUT OF THE COMMUNITY LEGAL SERVICE FUND"; r 47.18 entry "Detailed assessment procedure where costs are payable out of the community legal service fund"
- **justice.gov.uk** (footer "Updated: Wednesday, 6 April 2022"): contents table shows the amended heading ("… OR PERSON TO WHOM LEGAL AID IS MADE AVAILABLE … OR BY THE LORD CHANCELLOR UNDER PART 1 OF [LASPO 2012]").
- **History:** S.I. 2013/534 Sch para 2(c)–(d) amended the Section VI and r 47.18 headings but not the Part's table of contents, which is part of the Rules (later instruments, e.g. S.I. 2022/783 r 18(1), amend contents tables expressly). Minor: the r 47.24 entry "Powers of court on appeal" differs from the heading "Powers of the court on appeal".
- **Issue:** The official contents table still gives the pre-LASPO headings.
- **Suggested fix:** Update the contents entries to match the amended headings.
- **Lean:** not modelled.
- **Confidence:** high (low importance).

### r 47.8(4) — "the paying party were the Legal Services Commission"
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 11 Dec 2026): "Where the costs to be assessed in a detailed assessment are payable out of the Community Legal Service Fund, this rule applies as if the receiving party were the solicitor to whom the costs are payable and the paying party were the Legal Services Commission."
- **justice.gov.uk** (footer "Updated: Wednesday, 6 April 2022"): same.
- **History:** S.I. 2013/534 Sch para 2(b) added a new (5) for costs payable by the Lord Chancellor under LASPO Part 1 (1 April 2013) but left (4) unchanged. The Legal Services Commission was abolished on 1 April 2013 (LASPO s 38).
- **Issue:** (4) treats a body that no longer exists as the paying party for legacy Community Legal Service Fund cases. Any such costs are now met by the Lord Chancellor (the Legal Aid Agency). The same applies to "LSC funded client" in r 47.18.
- **Suggested fix:** In (4) read "the Lord Chancellor" for "the Legal Services Commission", or merge (4) into (5).
- **Lean:** not modelled.
- **Confidence:** medium (the retention may be deliberate for legacy cases, but the named body is defunct).

### r 47.18 heading and (1) — "Community Legal Services Fund"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 11 Dec 2026): r 47.18(1) "… which are payable out of the Community Legal Services Fund …"; but r 47.8(4), the Section VI heading and r 47.19(1) say "Community Legal Service Fund".
- **justice.gov.uk** (footer "Updated: Wednesday, 6 April 2022"): same.
- **History:** Carried over from old r 47.17; re-enacted by S.I. 2013/262; S.I. 2013/534 Sch para 2(d)–(e) quotes the misspelling.
- **Issue:** The fund established by s 5 of the Access to Justice Act 1999 is the "Community Legal Service Fund". The Part is internally inconsistent. Low priority.
- **Suggested fix:** Read "Community Legal Service Fund".
- **Lean:** not modelled.
- **Confidence:** high (low importance).

### r 47.6(1)(c) — truncated on justice.gov.uk
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 11 Dec 2026): "(c)if required by Practice Direction 47, a breakdown of the costs claimed for each phase of the proceedings"
- **justice.gov.uk** (footer "Updated: Wednesday, 6 April 2022"): "(c) if required by Practice Direction 47," and nothing follows.
- **History:** Words substituted by S.I. 2017/889 r 5(a)(ii) (1 October 2017).
- **Issue:** justice.gov.uk drops the object of (c), so the page never says what must be served.
- **Lean:** `CPR/Part47/Main.lean` — `NoticeOfCommencement` (docstring).
- **Confidence:** high.

**B3 (Part 47):** "district judge" lower case (official text: "District Judge") in rr 47.3, 47.22; headings in a different case; single quotes; footnote numbers run into Act years.

---

## Part 48 — LASPO transitional provision for pre-commencement funding arrangements

### r 48.2(2)(e) — one "relevant date" for ss 44 and 46, which commenced separately; dates not stated
- **Category:** A3
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "“the relevant date” is the date on which sections 44 and 46 of the Legal Aid, Sentencing and Punishment of Offenders Act 2012 came into force in relation to proceedings of the sort in question."
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): identical.
- **History:** Part 48 was substituted by S.I. 2013/262 and has not been amended since. LASPO commencement notes on legislation.gov.uk (14 Dec 2026):
  - insolvency-related proceedings: ss 44 and 46 in force 6 April 2016 (S.I. 2016/345 art 2);
  - publication and privacy proceedings: s 44 in force 6 April 2019 (S.I. 2018/1287 art 2); s 46 not in force;
  - mesothelioma claims: neither section in force.
- **Issue:** The definition assumes one date on which both sections came into force. For publication and privacy proceedings the sections have different dates, s 46 never commenced, and the definition yields no single "relevant date". For mesothelioma claims there is no date at all. The rule can only be applied by inferring that the CFA limb (r 48.2(1)(b)(i)) runs from the s 44 date and the insurance limb ((b)(ii)) from the s 46 date. A further observation: the operative dates appear nowhere in Part 48 or its PD, so users must trace them through LASPO commencement orders.
- **Suggested fix:** Define the relevant date separately for each limb ("in relation to paragraph (1)(b)(i), the date on which section 44 …; in relation to paragraph (1)(b)(ii), the date on which section 46 …"), or add a note giving the dates.
- **Lean:** `CPR/Part48/Main.lean` — `CommencementDates`, `laspoRelevantDates`, `mesothelioma_always_pre`, `publication_insurance_always_pre`.
- **Confidence:** high on the facts; medium on whether the Committee regards it as a defect rather than a reading question.

### r 48.2(2)(c)(v) and (d) — unclosed parenthesis and wrong punctuation
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(v)harassment, where the defendant is a news publisher." and "(d)“a mesothelioma claim” is a claim for damages in respect of diffuse mesothelioma (within the meaning of the Pneumoconiosis etc. (Workers’ Compensation) Act 1979; and"
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): same.
- **History:** S.I. 2013/262 Sch 1 as made has the same text.
- **Issue:** The parenthesis opened before "within the meaning" is never closed. Definition (c) ends with a full stop in the middle of the list.
- **Suggested fix:** Read "… Act 1979); and" in (d) and "news publisher;" in (c)(v).
- **Lean:** not modelled.
- **Confidence:** high (low importance).

**B (Part 48):** none; the justice.gov.uk text is identical in substance.

**B3 (Part 48):** single quotes; footnote numbers run into Act years ("Insolvency Act 19862").

---

## Candidates checked and not carried forward as separate items

- r 44.13(2) as a 2023 amendment: rejected. There is no amendment annotation, and the wording has been in place since S.I. 2013/262. This was an error in an earlier Lean note. The scope point is recorded above as A3.
- r 45.7(1) "49.50": no longer an official-text defect (corrected by S.I. 2026/97 r 5(1) from 6 April 2026). Recorded as B1 against justice.gov.uk.
- r 45.62(2) figures: identical on both sites (S.I. 2025/106 r 10 figures).
- Part 41, Part 46 Sections V–IX and Part 48: the word-level diff found nothing beyond what is listed above.
