# Civil Procedure Rules 1998: QA note

**Text checked:** the Civil Procedure Rules 1998 (SI 1998/3132), Parts 1–89 (with 57A and 63A) and Schedules 1–2, as published on legislation.gov.uk. That is the definitive text. Annex B gives the date to which each Part is stated to be up to date (10 to 14 December 2026).
**Compared with:** the rules pages on justice.gov.uk.
**Date of check:** 14 and 15 December 2026.

## Purpose

This note lists defects found by writing the rules out as definitions and theorems in the Lean 4 proof assistant. That requires every cross-reference, time period, list and condition to be read literally, so it shows where the text is wrong, out of date, or open to more than one reading.

The findings are grouped by who can act on them:

| Section | For | What it contains |
|---|---|---|
| 1–4 | **Civil Procedure Rule Committee** | Defects in the official text (A1, A2, A3) |
| 5 | **The National Archives** (legislation.gov.uk) | Places where legislation.gov.uk does not reflect the instruments as made (A4) |
| 6 | **Ministry of Justice** (justice.gov.uk) | Places where the justice.gov.uk pages differ from the official text (B1, B2, B3) |

Section 4 deals with "Supreme Court Act 1981". Most of its entries are A4, and it sits with the Committee's sections because the Committee may prefer to amend the words itself.

## Categories

| Code | Meaning |
|---|---|
| **A1** | Drafting slip in the official text: wrong cross-reference, missing or duplicated word, wrong lettering, typo |
| **A2** | Stale reference in the official text: repealed or renamed Act or body, old rule numbering, superseded practice direction |
| **A3** | Anomaly in effect: the text, read as written, gives a result that may not be intended. A worked example is given |
| **A4** | legislation.gov.uk editorial issue: an amendment applied wrongly, a mislabelled annotation, and similar |
| **B1** | justice.gov.uk out of date: shows superseded or revoked text, or omits an amendment |
| **B2** | justice.gov.uk error: text that never was the law (misprint, dropped words, wrong number) |
| **B3** | justice.gov.uk cosmetic difference: punctuation, footnote numbers run into the text, layout |

Each entry gives the rule, the exact words of the official text (and of justice.gov.uk where they matter), what is wrong, a suggested fix for A items, and a confidence rating. Where the model shows the point, the entry names the Lean file and definition or theorem. Where legislation.gov.uk shows them, it also gives the amending instrument and its in-force date.

For A1 and A2 items the history line usually says whether the slip is in the amending instrument as made. If it is, a correcting instrument is needed. If it is not, the publisher can fix it.

## Summary

| Category | For | Entries |
|---|---|---|
| A1 drafting slips | Rule Committee | 118 |
| A2 stale references | Rule Committee | 34 |
| A3 anomalies in effect | Rule Committee | 13 |
| A4 legislation.gov.uk editorial | The National Archives | 39 |
| B1 justice.gov.uk out of date | Ministry of Justice | 46 |
| B2 justice.gov.uk errors | Ministry of Justice | 44 |
| **Total entries** | | **294** |
| B3 cosmetic differences | Ministry of Justice | one line per Part, at the end of Section 6 |

Some entries cover more than one rule. Each is counted once, under the first category it gives.

### Points most likely to matter in practice

These are the findings that could change what a court or a party does. The full entries are in Sections 1–4.

1. **r 12.12(9)(d), default judgment against a State.** The rule says the time for acknowledging service "is extended to two months". Section 12(2) of the State Immunity Act 1978 says time does not *begin* to run until two months after the documents are received. Read literally, the rule lets a claimant seek default judgment against a State two weeks or more early. (A1/A3, high confidence)
2. **r 85.9(2), controlled goods: time runs from a notice the debtor never receives.** The 7 days run from "notice under rule 85.8(3)", but that notice goes to others; the debtor gets the r 85.8(4) notification. The time limit is therefore unworkable as written. (A1, high)
3. **r 52.3(3)(a) and r 62.10A(2), arbitration appeals.** S.I. 2026/817 added the r 62.10A carve-out to r 52.3(2) but not to r 52.3(3). So r 52.3(3)(a) still allows a "further application" to the appeal court that r 62.10A(2) rules out. (A3, high)
4. **r 19.2(4), adding or substituting a party.** S.I. 2023/105 deleted the "and" between (a) and (b) and put nothing in its place. Before 6 April 2023 both conditions were needed; it is now unclear whether one is enough. The explanatory material describes the change only as simplification. (A1/A3)
5. **r 17.4(2), new claims after the limitation period.** Since 6 April 2023 the test does not parse: "as are already in issue on as a claim". S.I. 2023/105 inserted "as are already in issue on" and left the original "as" in place; Limitation Act 1980 s 35(5)(a) shows the second "as" is surplus. (A1, high)
6. **r 57.9(4), probate counterclaims.** This cites r 3.1(2)(e) for ordering separate proceedings. Since the October 2024 relettering, that power is r 3.1(2)(f), and (e) is now the power to hold a hearing by telephone. (A2, high)
7. **r 26.9(10)(b), track allocation.** A £5,000 clinical negligence claim with liability admitted must go to the multi-track, while the same claim at £50,000 stays on the intermediate track. The exception covers only claims that would "normally" go to the intermediate track. (A3; whether intended is a policy question)
8. **r 44.13(2), QOCS.** "Claimant" includes "a person making a counterclaim or an additional claim", with no words limiting it to a claim to which Section II applies. *Wagenaar v Weekend Travel Ltd* [2014] EWCA Civ 1105 supplies the limit for additional claims; the rule itself does not. (A3, medium)
9. **rr 55.15(4) and 55.44(4), accelerated possession.** Read literally, a defence filed late but before the stay date does not prevent the automatic stay. (A3, medium)
10. **r 12.12(7) and (10), service on States.** The 2022 rewrite of Part 12 brought back Lugano Convention, Judgments Regulation and "Member State" wording that the EU Exit regulations had removed with effect from 31 December 2020. It also cites a Schedule omitted on that date. (A2, high)
11. **Part 55 Section II and the Renters' Rights Act 2025.** Section 21 of the Housing Act 1988 was abolished for English private assured tenancies from 1 May 2026, with no new claims after 31 July 2026. Section II (the accelerated procedure) is unamended and gives no signpost. (A3)
12. **r 48.2(2)(e), LASPO "relevant date".** The rule uses one relevant date for both s 44 (success fees) and s 46 (ATE premiums). Those sections came into force on different dates, or not at all, for the three kinds of proceedings, and the dates are stated nowhere in the rules. (A3)
13. **r 65.10(1) and (1A).** These apply only rules omitted in 2018, so they have no effect. Sections IV and VI of Part 65 rest on repealed statutory powers. (A3/A2)
14. **r 83.14(2)(c).** S.I. 2020/747 left a trailing semicolon, and comparison with rr 83.13(1)(c) and 83.14(1)(c) suggests a sequestration limb was lost. (A1, medium)
15. **Wrong cross-references that a reader must correct to apply the rule:**
    - r 52.11(3) (a test "under rule 52.6(2)", which has none);
    - r 46.23(4)(a) ("paragraph (2)", meaning (3));
    - r 47.18(5) ("paragraph (3)", probably (4));
    - r 13.6(b) (r 12.4(3), now r 12.4(4));
    - r 59.7(1) (pre-2022 Part 12 numbers);
    - rr 71.2 and 72.3 ("Practice Direction 70", now 70A);
    - r 66.7(1)(c) (RSC Order 45, omitted 2014);
    - r 39.9(4) ("rule 39(2)");
    - r 29.8(b) (a "listing hearing under rule 29.6(3)", which has provided for no hearing since 2005);
    - r 55.16(1A)(a) ("paragraph (2)", probably (1)(b));
    - r 85.8(5) (a claim "to controlled goods or to executed goods", in the rule on exempt goods);
    - r 60.5 and r 63.7(c) ("rule 15.8", now r 15.8(a));
    - the note to r 54.6(1) ("Rules 46.24 to 46.27", omitting r 46.28);
    - r 45.51 ("stages S8 and 9", with the trial advocacy fees missing).
16. **rr 58.9 and 59.8, part admissions in the Commercial Court and the Circuit Commercial Court.** Both rules disapply the whole of r 14.2, including r 14.2(11), so read as written a defendant who admits part of a claim for a specified sum may withdraw the admission without the court's permission. A defendant who admits the whole claim still needs permission. (A3, medium)
17. **r 89.5(5), prosecution for failing to reply in attachment of earnings proceedings.** The three conditions are joined by "or" and then "and", so they can be read as "((a) or (b)) and (c)" or as "(a), or ((b) and (c))". On the second reading a debtor who was served personally and paid in full within the time for replying can still be prosecuted for not replying. (A1/A3, high that the words bear both readings)
18. **PD 45 Table 12, fixed costs** (a practice direction, not a rule). After issue, a lower complexity band can recover more than the band above:
    - band 1 more than band 2 at stage B(1) below £3,615 of damages;
    - band 3 more than band 4 below £1,030.

    Above about £98,815, fast-track figures can also exceed intermediate-track figures. The Lean model proves these thresholds exactly.

There are also many small typographical slips in the official text, listed by Part in Section 2. Examples: "apples" (r 45.15(b)), "they wishes" (r 20.11(3)(b)), "the the court's permission" (r 21.3), "clamant" (r 77.30(1)), "jursidiction" (r 62.16(5)) and "must be way of affidavit" (r 12.12(9)).

### Observations on the two websites

- The justice.gov.uk footer dates do not show how current a page is. Many pages carry amendments made years after their "Updated" date, and some pages dated recently still show text revoked a decade ago (Section 6).
- justice.gov.uk prints revoked text as if it were in force in places where a reader could be misled. Examples:
  - r 6.37(5)(b) (old permission limbs);
  - r 13.4(1)(c);
  - r 30.2(2);
  - r 31.23(2) (removed 2012);
  - r 27.14(1) ("unless paragraph (5) applies");
  - r 65.10(2);
  - r 74.13(1)(d) (the LSC).
- Practice Direction 51ZE (automatic referral of small claims to mediation, 22 May 2024 to 6 April 2027) changes how rr 26.6, 27.8, 27.14 and 45.13 apply. Neither site's Part 26 or 27 page mentions it (Annex A).

## Method and limits

- Every Part was downloaded from both sites on 14 December 2026. The two texts were compared word by word, and every quoted passage comes from those downloads.
- Where it mattered whether an error was in the instrument or in its publication, the amending S.I. was checked as made on legislation.gov.uk.
- Each A item is supported by a quotation and rated for confidence. A rating of medium means the point depends on a reading of the rule that the Committee may not share, or on a source that was not checked.
- Practice directions are mostly out of scope. They appear only where a rule cannot be applied without them (PD 45 tables, PD 46 rates, PD 47 limits, PD 51ZE).
- The B3 lists come from automated word diffs and may not be complete.
- The Lean model is in the same project. Each "Lean:" pointer names a file under `CPR/` and, where there is one, a definition or theorem that a reviewer can inspect. Run `lake build` to recheck every proof.


## 1. For the Rule Committee: anomalies in effect (A3)

### Part 26

#### r 26.9(10)(b): small clinical negligence claims with liability admitted must go to the multi-track
- **Category:** A3
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(10) A claim must be allocated to the multi-track where that claim is— … (b) one which includes a claim for clinical negligence, unless— (i) the claim is one which would normally be allocated to the intermediate track; (ii) there has been an admission of liability in full … and (iii) the admission … is made in the defendant’s letter of response …, provided that the defendant has not raised a defence to the claim under the Limitation Act 1980".
- **History:** Part 26 substituted by S.I. 2023/572 (1.10.2023). (b)(i)–(iii) as amended by S.I. 2024/106 r 6(2) (6.4.2024). Unchanged since. Same text on justice.gov.uk.
- **Issue:** The exception applies only to a claim that "would normally be allocated to the intermediate track". Worked example:
  - A £5,000 clinical negligence claim, with liability admitted in full in the letter of response and no limitation defence, would normally be on the fast track. If the PSLA is £1,500 or less it would be on the small claims track (r 26.9(1)(a)(ii)(cc), r 26.9(5)).
  - r 26.9(5) is "Subject to paragraphs (6) and (10)", and (10) says "must". So the claim must be allocated to the multi-track.
  - A £50,000 claim on the same facts stays on the intermediate track.
  - The smaller, admitted claim therefore gets the heavier track and costs regime.
- **Suggested fix:** read (b)(i) as "the claim is one which would, but for this paragraph, normally be allocated to the small claims track, the fast track or the intermediate track". Alternatively, confirm that sub-£25,000 clinical negligence claims are meant to go to the multi-track.
- **Lean:** `CPR/Part26/Main.lean`, `MultiTrackGrounds.apply` (with the "Modelling choice" docstring) and the two `example`s after "r 26.9(10)(b) read literally": £50,000 gives `.intermediate`; £5,000 gives `.multi`.
- **Confidence:** high that this is the literal effect. Medium that it is unintended, because the policy for low-value clinical negligence may explain it; the Committee should confirm.

### Part 31

#### r 31.5(3), (5) and (7): "if any" added to the 14-day report but not to the 7-day discussion or the CMC decision
- **Category:** A3
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(2) Unless the court otherwise orders, paragraphs (3) to (8) apply to all [intermediate and] multi-track claims, other than those which include a claim for personal injuries." "(3) Not less than 14 days before the first case management conference [, if any,] each party must file and serve a report verified by a statement of truth, which—". "(5) Not less than seven days before the first case management conference, and on any other occasion as the court may direct, the parties must, at a meeting or by telephone, discuss and seek to agree a proposal in relation to disclosure that meets the overriding objective." "(7) At the first or any subsequent case management conference, the court will decide, having regard to the overriding objective and the need to limit disclosure to that which is necessary to deal with the case justly, which of the following orders to make in relation to disclosure—".
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): the same.
- **History:**
  - S.I. 2024/106 r 8 (6.4.2024), as made: "(a) omit paragraph (1); (b) in paragraph (2), after “apply to all” insert “intermediate and” ; and (c) in paragraph (3), after “case management conference” insert “, if any,”". Paragraphs (5) and (7) were not amended.
  - The same instrument substituted r 28.2(2)–(3) (r 7(1)(c)): "(3) When it allocates a case to the intermediate track, the court may give directions or fix a case management conference under rule 28.12." r 28.2(4)(a) requires directions to include "an order in relation to disclosure". On the multi-track, r 29.2(1) likewise lets the court give directions on allocation without fixing a case management conference.
- **Issue:** Paragraphs (3)–(8) apply to every non-personal-injury intermediate and multi-track claim, whether or not a case management conference is fixed. Only (3) allows for there being none. Worked example:
  - A £60,000 contract claim is allocated to the intermediate track, and the court gives directions under r 28.2(3), including a disclosure order under r 28.2(4)(a), without fixing a case management conference.
  - Under (3), read with "if any", no report is due by any date, and it is unclear whether one is required at all.
  - (5) still requires the parties to discuss disclosure "not less than seven days before the first case management conference". There is no such conference, so the duty has no date, unless the court directs another occasion.
  - (7) says the court decides on disclosure "at the first or any subsequent case management conference". Here it decides on allocation instead, before any report or discussion under (3) or (5).
  - Because "if any" appears in (3) and not in (5), it can be argued that the duty in (5) does not depend on a conference being fixed, though without one it has no date.
- **Suggested fix:** state what applies where no case management conference is fixed. For example, insert ", if any," after "case management conference" in (5), and add to (3), (5) and (7) "or, where none is fixed, not less than [14/7] days before the date by which the court has directed the parties to file proposed directions" (or such other event as the Committee prefers).
- **Lean:** `CPR/Part31/Main.lean`: `Claim` (field `firstCMC`, with the "Modelling choice" docstring: the model covers only claims in which a case management conference is listed), `Claim.reportComplies`, `Claim.discussionComplies`
- **Confidence:** medium. The textual mismatch is certain; whether the Committee regards (5) and (7) as simply not applying where no conference is fixed is a reading question for it.

### Part 36

#### r 36.14(6)–(7): judgment for non-payment is timed from acceptance even where time runs from a later order
- **Category:** A3
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(6) … that sum must be paid to the claimant within 14 days of the date of— (a)acceptance; or (b)the order when the court makes an order under rule 41.2 (order for an award of provisional damages) or rule 41.8 (order for an award of periodical payments), unless the court orders otherwise." and "(7) If such sum is not paid within 14 days of acceptance of the offer, or such other period as has been agreed, the claimant may enter judgment for the unpaid sum."
- **justice.gov.uk** (footer "Updated: Tuesday, 17 October 2023"): the same.
- **Issue:** Paragraph (6)(b) gives the defendant 14 days from the court's order in provisional damages and periodical payments cases. Paragraph (7) lets the claimant enter judgment 14 days after acceptance, which in those cases can be before the sum is due under (6)(b). Paragraph (7) also does not mention a period fixed by the court under the closing words of (6).
- **Suggested fix:** read "If such sum is not paid within the period specified in paragraph (6), or such other period as has been agreed, …".
- **Lean:** `CPR/Part36/Acceptance.lean`: `Settlement.paymentDue`, `Settlement.mayEnterJudgment` (the time for payment is taken from paragraph (6) in both cases; marked as a modelling choice)
- **Confidence:** medium

### Part 44

#### r 44.13(2): "claimant" includes any person "making a counterclaim or an additional claim"
- **Category:** A3
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "“claimant” means a person bringing a claim to which this Section applies or an estate on behalf of which such a claim is brought, and includes a person making a counterclaim or an additional claim."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): identical.
- **History:** Unamended since Part 44 was substituted by S.I. 2013/262 (1 April 2013). legislation.gov.uk shows no annotation.
- **Issue:** The closing words are not limited to a counterclaim or additional claim "to which this Section applies". Read literally, any defendant in proceedings that include a personal injury claim who counterclaims for anything becomes a "claimant" for Section II. An example is a counterclaim for vehicle damage only. Under r 44.14, costs orders against that defendant then become unenforceable beyond its own recoveries, including the costs of the personal injury claim it lost. The Court of Appeal has read rr 44.13–44.16 as concerning "claimants who are themselves making a claim for damages for personal injuries, whether in the claim itself or in a counterclaim or by an additional claim" (*Wagenaar v Weekend Travel Ltd* [2014] EWCA Civ 1105 at [38]), so a defendant's additional claim for a contribution is outside the Section. That passage does not decide how far the protection of a defendant who counterclaims for personal injury extends to the costs of the claimant's claim, and the words of the rule do not settle it.
- **Suggested fix:** Read "… and includes a person making a counterclaim or an additional claim to which this Section applies".
- **Lean:** `CPR/Part44/QOCS.lean`: `Position.isClaimant` and the example `Position.counterclaimant.isClaimant = true` (the model follows the literal text and does not ask what the counterclaim is for).
- **Confidence:** medium (whether the literal reading is intended is a policy question).

### Part 45

#### PD 45 observation: Table 12 is not monotone in complexity band below £3,615 damages
- **Category:** A3 (PD 45, not on legislation.gov.uk)
- **PD 45 text** (justice.gov.uk PD 45 page, footer "Updated: Thursday, 28 March 2024", as served 14 Dec 2026), Table 12, row B(1) "On or after the date that the court issues the claim, but before the date that the court allocates the claim under Part 26": band 1 "£2,168"; band 2 "£1,445 + an amount equivalent to 20% of the damages"; band 3 "£3,303 + an amount equivalent to 20% of the damages"; band 4 "£3,097 + an amount equivalent to 40% of the damages + £785 per extra defendant". Row C: band 1 "£3,923"; band 2 "£3,303 + … 20% of the damages agreed or awarded".
- **Issue:** Band 1 claims get flat sums. Below £3,615 damages, a band 2 claim that settles after issue therefore recovers less than a simpler band 1 claim settling at the same point. At £1,000 the figures are £1,645 against £2,168. The crossover is £3,615 at B(1), £1,035 at B(2), and £3,100 at B(3) and C. In the same way, below £1,030 damages with one defendant, band 4 recovers less than band 3 at B(1): at £1,000, £3,497 against £3,503. From £3,615 damages the table is monotone in band at every stage. At pre-issue stage A it is monotone at every value. Agreed damages below £3,615 are realistic for fast-track personal injury claims, because "damages" here means agreed or awarded damages, not the value claimed.
- **Suggested fix:** If unintended, give band 2 a floor at B(1)–C of not less than the band 1 figure, e.g. "the greater of £2,168 or £1,445 + 20% of the damages" (as Table 12 A(1) band 2 already does with "the greater of £681 or …"). Treat band 4 vs band 3 likewise.
- **Lean:** `CPR/Part45/Tracks.lean`: `table12_band1_exceeds_band2`, `table12_band3_exceeds_band4`, `table12_band_threshold_sharp` (£3,614 still inverted), and `table12_mono_band` (monotone from £3,615).
- **Confidence:** high on the arithmetic; whether it matters is a policy question.

#### PD 45 observation: fast track figures can exceed intermediate track figures (band 4, high damages)
- **Category:** A3 (PD 45, not on legislation.gov.uk)
- **PD 45 text** (justice.gov.uk PD 45 page, as served 14 Dec 2026): Table 12 band 4 A(1)–(3) "£2,684 + an amount equivalent to 15% of the damages + £526 per extra defendant"; C "£8,155 + an amount equivalent to 40% of the damages agreed or awarded + £785 per extra defendant". Table 14 band 4 S1 "£9,601 + an amount equivalent to 8% of the damages"; S8 "£29,938 + an amount equivalent to 22% of the damages, less £1,445 if that party did not prepare the trial bundle".
- **Issue:** With £100,000 damages and one defendant, fast track pre-issue settlement (A) gives £17,684 but intermediate track S1 only £17,601. The inversion starts at about £98,815, because 15% outruns 8%. At trial with £100,000 damages and three extra defendants, fast track C gives £50,510 against intermediate S8 (no bundle) £50,493. Within the fast track's own value range (damages up to £25,000), the intermediate figures are never lower (`it_S1_ge_ft_A`, with up to 9 extra defendants). For one defendant and damages up to £100,000, S8 is never below C (`it_trial_ge_ft_trial`). So the inversion arises only where a fast-track claim produces damages far above the £25,000 track limit. Its practical significance is therefore low, but it shows the percentages are not coordinated across the two tables.
- **Suggested fix:** None proposed beyond noting it for any review of the tables.
- **Lean:** `CPR/Part45/Tracks.lean`: `ft_A_can_exceed_it_S1`, `ft_trial_can_exceed_it_trial` (cf. `it_S1_ge_ft_A`, `it_trial_ge_ft_trial`).
- **Confidence:** high on the arithmetic; low practical importance.

#### rr 45.43 and 45.49: each of Sections VI and VII is excluded where the other applies
- **Category:** A3
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): r 45.43 "(1) This Section applies to any claim which would normally be or is allocated to the fast track. (2) This Section does not apply where Section IV, Section VII or Section VIII of this Part applies." r 45.49 "(1) This Section sets out the costs which are to be allowed in any claim which would normally be or is allocated to the intermediate track. (2) This Section does not apply where Section IV, Section VI or Section VIII of this Part applies." r 45.44 "For so long as the claim is allocated neither to the small claims track, the intermediate track or the multi-track, the only costs allowed in any claim which would normally be or is allocated to the fast track are …". r 45.50(1) "For as long as the case is not allocated to the multi-track, the only costs allowed in any claim which would normally be or is allocated to the intermediate track are—".
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): the same.
- **History:** Part 45 substituted by S.I. 2023/572 r 1(1) and Sch 3 (1.10.2023). The words of rr 45.43 and 45.49 are as in Sch 3 as made, and have not been amended.
- **Issue:** Paragraph (1) of each rule is met both by the track a claim "would normally" be allocated to and by the track it "is" allocated to. Where those differ between the fast and intermediate tracks, both Sections are engaged, and each paragraph (2) disapplies its Section only if the other Section applies. The text then gives no answer: it is consistent with either Section applying, but not both. Worked example:
  - A £20,000 money claim with a one-day trial has the fast track as its normal track (r 26.9(5)(b)(i), (6)). The court allocates it to the intermediate track under r 26.9(9) ("the court may allocate a claim to the intermediate track where it considers it to be in the interests of justice to do so").
  - r 45.43(1) is met ("would normally be … allocated to the fast track"), and so is r 45.49(1) ("is allocated to the intermediate track").
  - r 45.44 (Table 12) stops applying on allocation to the intermediate track. But r 45.49(2) disapplies Section VII if Section VI "applies", and Section VI's scope in r 45.43(1) is still met. Read literally, the claim may then have no fixed costs table at all after allocation, or Table 14 if Section VI is taken not to apply; the text does not say which.
  - The reverse case arises where a claim whose normal track is the intermediate track is allocated to the fast track (r 26.12(1) contemplates allocation to a track other than the normal one). There r 45.44 (Table 12) and r 45.50(1) (Table 14) each state "the only costs allowed", and their timing words do not separate them: the claim is allocated to none of the small claims, intermediate or multi-track, and is not on the multi-track.
  - r 45.14(1) deals with reallocation ("as if the claim been allocated to that track at the outset"), not with a first allocation to a track other than the normal one.
- **Suggested fix:** make the allocated track decide once there is one. For example, in r 45.43(1) read "any claim which is allocated to the fast track or which, before allocation, would normally be allocated to the fast track", and in r 45.49(1) the same for the intermediate track. Paragraph (2) of each rule could then omit the reference to the other Section.
- **Lean:** `CPR/Part45/Tracks.lean`: `sectionVIApplies` and `sectionVIIApplies` (the "Modelling choice" docstring: where both track flags are set, neither Section is treated as applying), `table12Governs`, `table14Governs`, `sections_VI_VII_exclusive`
- **Confidence:** medium-high. The circularity is certain on the words. The intended answer (the allocated track governs) is reasonably clear from rr 45.44 and 45.14, so the practical risk is a dispute over the stages before allocation and over which table applies after an allocation off the normal track.

### Part 48

#### r 48.2(2)(e): one "relevant date" for ss 44 and 46, which commenced separately; dates not stated
- **Category:** A3
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "“the relevant date” is the date on which sections 44 and 46 of the Legal Aid, Sentencing and Punishment of Offenders Act 2012 came into force in relation to proceedings of the sort in question."
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): identical.
- **History:** Part 48 was substituted by S.I. 2013/262 and has not been amended since. LASPO commencement notes on legislation.gov.uk (14 Dec 2026):
  - insolvency-related proceedings: ss 44 and 46 in force 6 April 2016 (S.I. 2016/345 art 2);
  - publication and privacy proceedings: s 44 in force 6 April 2019 (S.I. 2018/1287 art 2); s 46 not in force;
  - mesothelioma claims: neither section in force.
- **Issue:** The definition assumes one date on which both sections came into force. For publication and privacy proceedings the sections have different dates, s 46 never commenced, and the definition yields no single "relevant date". For mesothelioma claims there is no date at all. The rule can only be applied by inferring that the CFA limb (r 48.2(1)(b)(i)) runs from the s 44 date and the insurance limb ((b)(ii)) from the s 46 date. The operative dates also appear nowhere in Part 48 or its PD, so users must trace them through LASPO commencement orders.
- **Suggested fix:** Define the relevant date separately for each limb ("in relation to paragraph (1)(b)(i), the date on which section 44 …; in relation to paragraph (1)(b)(ii), the date on which section 46 …"), or add a note giving the dates.
- **Lean:** `CPR/Part48/Main.lean`: `CommencementDates`, `laspoRelevantDates`, `mesothelioma_always_pre`, `publication_insurance_always_pre`.
- **Confidence:** high on the facts; medium on whether the Committee regards it as a defect rather than a reading question.

### Part 52

#### r 52.3(3): r 62.10A carve-out added to (2) but not to (3); conflict with r 62.10A(2)
- **Category:** A3
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): r 52.3(2) "Unless the appeal is within paragraph (1)(c) [or the appeal is of a decision that is within rule 62.10A], an application for permission to appeal may be made—". r 52.3(3) "Unless the appeal is within paragraph (1)(c), where the lower court refuses an application for permission to appeal— (a) a further application for permission may be made to the appeal court".
- **History:** S.I. 2026/817, r 11(1) (in force 1.10.2026), as made: "In rule 52.3(2), after “paragraph (1)(c)” insert “or the appeal is of a decision that is within rule 62.10A”." The same instrument inserted r 62.10A(2): "Any application for permission to appeal against a decision within this rule must be made to the court which made that decision".
- **Issue:** for an Arbitration Act 1996 decision within r 62.10A, r 52.3(3)(a) still says that, after the lower court refuses permission, "a further application … may be made to the appeal court". It also requires the refusing order to name the court for that further application. Both conflict with r 62.10A(2) and with the statutory rule that only the court that made the decision may give permission. Worked example: the Commercial Court refuses permission to appeal its s 69 decision. Read literally, r 52.3(3) invites an application to the Court of Appeal that r 62.10A(2) forbids. The specific rule probably prevails, but the text contradicts itself.
- **Suggested fix:** in r 52.3(3), after "paragraph (1)(c)" insert "or the appeal is of a decision that is within rule 62.10A".
- **Lean:** `CPR/Part52/Main.lean`: `venueAllowedArb`, `arb_not_appeal_notice`, `furtherApplicationAvailable`, `RefusalOrder.complies`
- **Confidence:** medium (the textual conflict is certain; whether it was intended is for the Committee)

### Part 55

#### Section II (rr 55.11–55.19): accelerated s 21 procedure after the Renters' Rights Act 2025
- **Category:** A3
- **Official text:** r 55.11(1)(a) "the claim is brought under section 21 of the 1988 Act to recover possession of residential property let under an assured shorthold tenancy [other than a demoted assured shorthold tenancy]". No amendment to Part 55 has been recorded since 1.10.2023, and no outstanding change affects it.
- **Statutory context (verified on legislation.gov.uk):**
  - Renters' Rights Act 2025 (c. 26), s 2(b): "omit Chapter 2 of Part 1 (assured shorthold tenancies)" of the Housing Act 1988, which includes s 21. Annotation: "S. 2 in force at 1.5.2026 for specified purposes by S.I. 2026/421, reg. 2(a)".
  - S.I. 2026/421, reg 2: Chapter 1 of Part 1 comes into force "on 1st May 2026 for the purposes of assured tenancies that are not social housing assured tenancies … only".
  - Sch 6 para 3: a s 21 notice remains valid where the claim form was requested before commencement.
  - Sch 6 para 4(2), new s 21(4DA): the claim must be requested within six months beginning with the date of the notice, or within "the period of three months beginning with the commencement date" if that ends first, i.e. by 31 July 2026.
- **Issue:** Section II is unchanged and does not signpost the change. Since 1 August 2026 it cannot be used for any English private-sector tenancy. It remains in use only for English social housing assured shorthold tenancies (commencement for those has not yet been made) and for claims requested in time under Sch 6 paras 3–4. (In Wales, Section V has applied since 1.12.2022.) A reader of the Rules alone would not know that the main route the Section describes has closed. Worked example: a notice given on 2 March 2026 for a private tenancy in England. The ordinary six months would run to 1 September 2026, but a claim requested on 1 August 2026 is barred. Section II's text still appears to allow it.
- **Suggested fix:** for the Committee. Options are a note after r 55.11 pointing to the 2025 Act and its transitional provisions, or restricting r 55.11(1) to the tenancies for which s 21 survives, with a later revocation once social housing commencement is made.
- **Lean:** `CPR/Part55/Accelerated.lean`: `S21Facts.rraPermitsS21Claim`, `S21Facts.no_private_claim_after_cutOff`, `S21Facts.no_notice_after_commencement`, `S21Facts.social_unaffected`, `Claim.maySectionIIInForce`, examples on `rraSample`
- **Confidence:** high on the commencement facts; medium on what, if anything, the Committee should do

#### rr 55.15(4) and 55.44(4): a late defence does not prevent the automatic stay
- **Category:** A3
- **Official text:** r 55.15(3): "Where the defence is received after the period set out in rule 55.14 has expired but before a request is filed in accordance with paragraph (2), paragraph (1) will still apply." r 55.15(4): "Where— (a) the period set out in rule 55.14 has expired without the defendant filing a defence; and (b) the claimant has not made a request for an order for possession under paragraph (2) within 3 months after the expiry of the period…, the claim will be stayed." r 55.44(3)–(4) (Wales) is in the same terms, with references to rule 55.43.
- **Issue:** read literally, (4)(a) is met whenever no defence was filed within the 14-day period, even if a late defence was later filed and the claim and defence were referred to a judge under (3) and (1). Worked example: claim served 1 March; the 14 days end on 15 March; the defence is filed on 20 March and referred to a judge. If the judge has not yet acted and the claimant (who has no reason to file a (2) request) makes no request by 15 June, the claim is stayed under (4). It is unclear whether that is intended. The phrase "without the defendant filing a defence" also appears in (2)(a), where (3) displaces it. Nothing displaces it in (4).
- **Suggested fix:** in r 55.15(4)(a) and r 55.44(4)(a), read "the period … has expired and no defence has been filed", or add "and paragraph (3) does not apply".
- **Lean:** `CPR/Part55/Accelerated.lean`: `Accelerated.Progress.stayedOn` (the literal reading, see its "Modelling choice"), `Progress.mayRequest`, `defence_in_time_no_stay`; Welsh `AcceleratedWales.stayedOn`
- **Confidence:** medium (the result is clear from the literal text; the courts may read the words "without the defendant filing a defence" as "without any defence on file")

### Parts 58 and 59

#### r 58.9 and r 59.8: disapplying the whole of r 14.2 removes the need for permission to withdraw an admission
- **Category:** A3
- **Official text** (legislation.gov.uk, current to 14 Dec 2026), r 58.9 and r 59.8 in identical words: "Where the claim is for a specified amount of money and the defendant admits part of the claim, the claimant may apply under Part 14 for judgment on the admission but rules 14.2 and 14.6(5) to (7) do not apply." r 14.2 includes "(1) After commencement of proceedings, a party may admit, by notice in writing, the whole or any part of another party’s claim or case.", "(10) Where the claimant or defendant is a child or protected party, the approval of the court is required under rule 21.10 for any settlement, compromise, payment or acceptance of money paid into court." and "(11) The court’s permission is required to amend or withdraw an admission."
- **justice.gov.uk** (footers "Updated: Sunday, 1 October 2023"): the same words in both rules, each numbered "(1)" (B3).
- **History:**
  - Before 1 October 2023, r 58.9 read "(1) Rule 14.5 does not apply to claims in the commercial list. (2) If the defendant admits part of a claim for a specified amount of money, the claimant may apply under rule 14.3 for judgment on the admission. (3) …", and r 59.8 was in the same terms for paragraphs (1) and (2). Old r 14.5 was the claimant's-notice procedure for a part admission of a specified sum. The requirement of permission to amend or withdraw an admission was in old r 14.1(5) ("The permission of the court is required to amend or withdraw an admission."), which was not disapplied.
  - S.I. 2023/788 (1.10.2023, immediately after S.I. 2023/572) substituted Part 14 (Sch 1) and, by rr 27 and 28(2) as made, substituted rr 58.9 and 59.8 in the present words. In the new Part 14 the request-for-judgment procedure (r 14.2(4)–(9)), the general power to admit after commencement (r 14.2(1)), the signpost to r 21.10 (r 14.2(10)) and the permission requirement (r 14.2(11)) are all in r 14.2.
- **Issue:** The 2023 rules disapply all of r 14.2, where the earlier rules disapplied only the part-admission request procedure. Read as written, in a Commercial Court or Circuit Commercial Court claim for a specified sum in which the defendant admits part, r 14.2(11) does not apply, and no other rule requires the court's permission to withdraw or amend the admission. r 14.5 lists the matters the court considers "in deciding whether to give permission", but does not itself require permission. Worked example:
  - A claim in the commercial list is for £1,000,000. The defence admits £400,000. The claimant applies under r 14.4 for judgment on the admission.
  - Before the hearing the defendant serves notice withdrawing the admission. Under r 14.2(11) it would need permission; r 58.9 says r 14.2 does not apply.
  - Had the defendant admitted the whole claim, r 58.9 would not apply and permission would be needed. The defendant who admits less is under the lighter regime.
- **Suggested fix:** in r 58.9 and r 59.8, for "rules 14.2 and 14.6(5) to (7)" read "rules 14.2(4) to (9) and 14.6(5) to (7)".
- **Lean:** `CPR/Part58/Main.lean`: `partAdmission`, `disappliedPart14`, `requestAvailable` (the "Modelling choice" docstring confines the disapplication to the case the rule describes), `redeterminationAvailable`; `CPR/Part59/Main.lean`: the same names, defined from Part 58.
- **Confidence:** medium. The words disapply the whole of r 14.2. The Committee may read "do not apply" as limited to the claimant's route to judgment, in which case r 14.2(11) still governs withdrawal; the rule does not say so.

### Part 65

#### r 65.10(1) and (1A): apply only rules that were omitted in 2018
- **Category:** A3
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(1) Where a power of arrest is attached … under section 91(3) of the 2003 Act, the following rules in Section I of this Part shall apply— (a)rule 65.4; and (b)paragraphs (1), (2), (4) and (5) of rule 65.6." Paragraph (1A), for s 27(3) of the 2006 Act, applies "rule 65.4", "rule 65.6" paragraphs (1), (2), (4) and (5), and "rule 65.7" paragraphs (1) and (2). Rules 65.4, 65.6 and 65.7 are shown as ". . . ." (omitted).
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): same text.
- **History:** r 65.10(1) as made (S.I. 2004/1306). (1A) inserted 1 Oct 2007 by S.I. 2007/2204, r 19(f). Rules 65.2–65.7 (Section I) were omitted 1 Oct 2018 by S.I. 2018/975, r 6(a). r 65.10 was left as it was. Section 91 of the Anti-social Behaviour Act 2003 has also been repealed for England (6 Apr 2007, Police and Justice Act 2006, Sch 15 Pt 3). Section 27 of the Police and Justice Act 2006 is still in force.
- **Issue:** Read as written, r 65.10 now does nothing. Every provision it applies has gone, so a local-authority injunction with a power of arrest under s 27(3) PJA 2006 has no CPR procedure for the arrested person: no delivery to the police, no hearing after arrest and no recognizance. Worked example: a constable arrests D under s 27(4) PJA 2006. r 65.10(1A)(b) applies "paragraphs (1), (2), (4) and (5) of rule 65.6", but r 65.6 no longer exists, so no rule governs the hearing within 24 hours. Only s 27(6) and Sch 10 of the 2006 Act do. The 2018 amendment may have meant this result, but leaving the rule in place suggests an oversight.
- **Suggested fix:** either omit r 65.10(1) and (1A) (and consider whether Section II is still needed), or restate the needed provisions in r 65.10, as Section VIII does in rr 65.44–65.48.
- **Lean:** `CPR/Part65/Main.lean`: `r65_10_applies_only_revoked_rules`
- **Confidence:** high


## 2. For the Rule Committee: drafting slips and stale references (A1, A2), by Part

### Part 1

#### r 1.1(2): no "and" before the last item since (f) was inserted
- **Category:** A1 (trivial)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(e)allotting to it an appropriate share of the court's resources, …; (f)promoting or using alternative dispute resolution; (g)enforcing compliance with rules, practice directions and orders."
- **justice.gov.uk** (footer "Updated: Tuesday, 1 October 2024"): "f) promoting or using alternative dispute resolution; and (g) enforcing compliance…". This adds an "and" that is not in the official text.
- **History:** S.I. 2024/839 r 3(1) (1.10.2024): "(a)at the end of sub-paragraph (e), omit 'and'; (b)…insert— '(f)promoting or using alternative dispute resolution;'". The "and" falls outside the inserted words, so the list now has no conjunction.
- **Issue:** The list of elements has lost its closing "and". The meaning is clear (the list is inclusive), but the text is untidy.
- **Suggested fix:** at the end of r 1.1(2)(f), read "; and".
- **Lean:** `CPR/Part01/Main.lean`: `Element` (models the list; no effect)
- **Confidence:** high

### Part 2

#### r 2.1(2) Table, row 6: entry now begins with "or"
- **Category:** A1 (trivial)
- **Official text** (legislation.gov.uk, current to 13 Dec 2026): "6. Adoption proceedings | ... or Adoption and Children Act 2002, s.141 or Courts Act 2003, s.75"
- **History:** Row 6 originally read "Adoption Act 1976, s.66", and S.I. 2005/3515 added "or Adoption and Children Act 2002, s.141". S.I. 2011/1045 art 18(b)(i) says "omit 'Adoption Act 1976, s.66(1) or'". Those words (with "(1)" and "or") do not match the text, so legislation.gov.uk took out only "Adoption Act 1976, s.66" and left the leading "or".
- **Issue:** The enactments column starts with a stray "or".
- **Suggested fix:** read "Adoption and Children Act 2002, s.141 or Courts Act 2003, s.75".
- **Lean:** `CPR/Part02/Interpretation.lean`: `ExcludedKind.enactments` (models the intended list)
- **Confidence:** medium (the result depends on how the mismatched omission is read)

### Part 3

#### r 3.12(1)(d): "the proceeding are"
- **Category:** A1 (trivial)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(d)where the proceeding are the subject of fixed costs or scale costs; or"
- **justice.gov.uk** (footer "Updated: Tuesday, 5 September 2023"): the same.
- **History:** r 3.12(1)(c)–(e) substituted by S.I. 2016/234 r 5 (6.4.2016); the slip is in the instrument as made.
- **Issue:** "proceeding" should be plural.
- **Suggested fix:** read "the proceedings are".
- **Lean:** not modelled (wording only)
- **Confidence:** high

### Part 5

#### r 5.5(2): no "and" before the new (d)
- **Category:** A1 (trivial)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(b)provide that particular provisions only apply in specific courts; (c)specify the requirements … by such means; (d)modify or disapply any provision of these rules …"
- **justice.gov.uk** (footer "Updated: Thursday, 6 July 2023"): "(c) … by such means; and (d) modify or disapply …". This adds an "and" that is not in the official text.
- **History:** S.I. 2025/893 r 4(b) (1.10.2025): "(i)in sub-paragraph (b), at the end; omit 'and'; (ii)in sub-paragraph (c), at the end, for '.' substitute ';'". It inserts no "and".
- **Issue:** The same pattern as r 1.1(2): the list of powers has no closing conjunction. No effect on meaning.
- **Suggested fix:** at the end of r 5.5(2)(c), read "; and".
- **Lean:** `CPR/Part05/Main.lean`: `ElectronicFilingPD`
- **Confidence:** high

### Part 6

#### r 6.2(d): dangling "; and" after paragraph (e) was omitted
- **Category:** A1 (trivial)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(d)'solicitor' includes … (within the meaning of that Act); and (e). . . ."
- **History:** "; and" substituted for the full stop by S.I. 2011/88 r 4(b)(ii); (e) ("European Lawyer") omitted by S.I. 2019/521 reg 4(3) (31.12.2020), which did not omit the "and".
- **Issue:** The definitions list ends with "; and" and nothing follows.
- **Suggested fix:** at the end of r 6.2(d), read "." for "; and".
- **Lean:** n/a
- **Confidence:** high

#### r 6.7(2): no connector between (a) and (aa)
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(a)the defendant has given in writing the business address in Scotland or Northern Ireland of a solicitor …; (aa)a solicitor acting for the defendant has notified the claimant in writing …; (b). . . (c). . . the claim form must be served at the business address of that solicitor."
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): the same; (b) and (c) are shown as "[Omitted]".
- **History:** Before 31.12.2020 the list read "(a)…; (aa)…; (b)…; or (c)…". S.I. 2019/521 reg 4(8)(b) omitted (b) and (c), and with them the only "or".
- **Issue:** This is the same kind of gap as r 19.2(4). Read in parallel with r 6.7(1) ("(a)…; or (b)…"), (a) and (aa) are clearly alternatives, but the text no longer says so.
- **Suggested fix:** at the end of r 6.7(2)(a), read "; or".
- **Lean:** `CPR/Part06/ClaimForm.lean`: `ServiceLocation.scotlandOrNISolicitor` (treated as alternatives)
- **Confidence:** high (fact); low practical risk

#### r 6.40 (note after paragraph (4)): Foreign and Commonwealth Office and a dead fco.gov.uk link
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(The texts of the Civil Procedure Treaties … may be found on the Foreign and Commonwealth Office website at http://www.fco.gov.uk/en/publications-and-documents/treaties/lists-treaties/bilateral-civil-procedure.)"
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): the same.
- **History:** note substituted by S.I. 2011/88 r 4(q)(iii). When S.I. 2020/942 changed "Foreign and Commonwealth Office" to "Foreign, Commonwealth and Development Office" in rr 6.43, 6.44, 6.46 and 6.50, it did not change this note.
- **Issue:** The department has been renamed, and the fco.gov.uk site was closed when government sites moved to gov.uk.
- **Suggested fix:** refer to the Foreign, Commonwealth and Development Office and its current gov.uk page, or delete the URL.
- **Lean:** n/a
- **Confidence:** high (that the department name is stale); medium (that the URL is dead: it was not fetched)

### Part 10

#### r 10.5(1): "and" after (b) instead of after (c)
- **Category:** A1 (trivial)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(b)be signed by the defendant or their legal representative or litigation friend; and (c)include the defendant's address for service; (d)set out the defendant's name in full."
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): the same.
- **History:** Part 10 substituted by S.I. 2022/101 Sch 1 (6.4.2022) in this form.
- **Issue:** The "and" sits before (c), and (d) follows with nothing joining it. All four are plainly required, so this is drafting tidiness only.
- **Suggested fix:** read "(b)…; (c)…; and (d)…".
- **Lean:** `CPR/Part10/Rest.lean`: `Contents.complete` (all four treated as required)
- **Confidence:** high

### Part 12

#### r 12.11(b)(i): parenthetical describes only one of the two rules cited
- **Category:** A1 (minor)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(i)against a defendant who has been served with the claim out of the jurisdiction under rule 6.32(1) or 6.33(2B); (service where permission of the court is not required under the Civil Jurisdiction and Judgments Act 1982);"
- **justice.gov.uk** (footer "Updated: Friday, 17 November 2023"): the same.
- **History:** Part 12 substituted by S.I. 2022/101 Sch 2 (6.4.2022); the text is the same as made.
- **Issue:** There is a stray semicolon before the parenthesis. Also, r 6.33(2B) is service under the 2005 Hague Convention or a jurisdiction clause, not under the 1982 Act, so the description covers only r 6.32(1).
- **Suggested fix:** "…under rule 6.32(1) or 6.33(2B) (service where permission of the court is not required);".
- **Lean:** `CPR/Part12/Rest.lean`: `ApplicationCases`
- **Confidence:** medium

#### r 12.12(7) and (10): EU-regime wording reintroduced after IP completion day
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(7)…served with the claim either— (a)outside the jurisdiction without leave under the Civil Jurisdiction and Judgments Act 1982, the 2005 Hague Convention, the Lugano Convention or the Judgments Regulation; or (b)…in any other Convention territory or Member State". Also (10)(a)(ii): "in relation to a Member State, in accordance with the Judgments Regulation and paragraphs 9 to 12 of Schedule 1 to the Civil Jurisdiction and Judgments Order 2001"; (10)(e): "'the Judgments Regulation' means Council Regulation (EC) No. 44/2001…".
- **justice.gov.uk** (footer "Updated: Friday, 17 November 2023"): the same.
- **History:** The old r 12.11 had these definitions (r 12.11(6)(a), (b), (e), (f)) and the references to them. S.I. 2019/521 omitted them from 31.12.2020; the version of r 12.11 in force on 5.4.2022 shows them as omitted. S.I. 2022/101 Sch 2 (6.4.2022), when it substituted Part 12, brought the pre-Brexit wording back as r 12.12(7) and (10). Schedule 1 to the Civil Jurisdiction and Judgments Order 2001 was itself omitted on 31.12.2020 (S.I. 2019/479 reg 75(5)). Regulation 44/2001 had already been replaced by Regulation 1215/2012 in 2015. "Without leave" has elsewhere been "without permission" since 1999.
- **Issue:** The current rule tests default-judgment applications against regimes (Lugano, Brussels I, Brussels Conventions, Member State domicile) that ceased to apply on 31 Dec 2020, apart from transitional cases. It also cites a revoked Schedule. This looks like old text carried over when PD 12 material was moved into the rules, undoing the EU Exit amendments.
- **Suggested fix:** recast r 12.12(7) and (10) on the post-2020 basis (1982 Act Sch 4, the 2005 Hague Convention, jurisdiction clauses — compare r 6.33(2B)). Keep any transitional wording expressly, or rely on S.I. 2019/521 reg 19.
- **Lean:** `CPR/Part12/Rest.lean`: `ApplicationFacts` (r 12.12(7) fields)
- **Confidence:** high

#### r 12.12(9): "must be way of affidavit"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(9) On an application against a State, the evidence must be way of affidavit and must—"
- **justice.gov.uk** (footer "Updated: Friday, 17 November 2023"): the same.
- **History:** S.I. 2022/101 Sch 2 as made has the same words (checked).
- **Issue:** The word "by" is missing.
- **Suggested fix:** read "must be by way of affidavit".
- **Lean:** `CPR/Part12/Rest.lean`: `ApplicationFacts.affidavit`, `state_needs_affidavit`
- **Confidence:** high

#### r 12.12(9)(c)–(d): "Foreign and Commonwealth Office"
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(c)establish that the claim was sent through the Foreign and Commonwealth Office to the Ministry of Foreign Affairs of the State…"; (d) "…when the claim is sent through the Foreign and Commonwealth Office…"
- **justice.gov.uk** (footer "Updated: Friday, 17 November 2023"): the same.
- **History:** The FCO became the Foreign, Commonwealth and Development Office in 2020. S.I. 2020/942 amended SIA 1978 s 12(1) and CPR rr 6.43–6.50 accordingly. This text dates from S.I. 2022/101 (6.4.2022).
- **Issue:** The 2022 text uses the department's old name.
- **Suggested fix:** read "Foreign, Commonwealth and Development Office" in both places.
- **Lean:** `CPR/Part12/Rest.lean`: `ApplicationFacts` (`serviceThroughFCOShown`)
- **Confidence:** high

#### r 12.12(9)(d): the time "is extended to two months" misstates SIA 1978 s 12(2)
- **Category:** A1 (with A3 effect)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(d)establish that the time for acknowledging service (which is extended to two months by section 12(2) of the Act when the claim is sent through the Foreign and Commonwealth Office…) has expired."
- **justice.gov.uk** (footer "Updated: Friday, 17 November 2023"): the same.
- **History:** S.I. 2022/101 Sch 2 (6.4.2022). SIA 1978 s 12(2): "Any time for entering an appearance … shall begin to run two months after the date on which the writ or document is received". Section 12(4) speaks of that time "as extended by subsection (2)".
- **Issue:** The statute does not make the time two months. It delays the start of the ordinary period by two months after receipt at the Ministry. Worked example: the claim is received on 31 Dec 2025. On the rule's wording the time has expired after 28 Feb 2026. Under s 12(2) the ordinary period (at least 14 days, more under PD 6B for service abroad) only starts running then. So an applicant relying on the parenthesis could seek default judgment two weeks or more early.
- **Suggested fix:** read "(which, by section 12(2) of the Act, begins to run two months after the date on which the claim is received at the Ministry of Foreign Affairs of the State)".
- **Lean:** `CPR/Part12/Rest.lean`: `stateAosLastDay` (models the rule's wording; `example : stateAosLastDay (ofYMD 2025 12 31) = ofYMD 2026 2 28`); `stateAosLastDayStatute`, `stateAosLastDay_before_statute` (the s 12(2) date is always later than the date the rule's wording gives)
- **Confidence:** high (the statute is clear)

#### r 12.12(10)(e)–(g): "and" misplaced; (g) run on
- **Category:** A1 (trivial)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(e)'the Judgments Regulation' means …; and (f)'the Lugano Convention' means … signed by the European Community on 30th October 2007; (g) 'the 2005 Hague Convention' means…"
- **justice.gov.uk** (footer "Updated: Friday, 17 November 2023"): the same.
- **History:** S.I. 2022/101 Sch 2 as made has (g) running on in the same paragraph as (f) (checked).
- **Issue:** The "and" sits after (e), and (g) is not set out as a separate sub-paragraph. This falls away if (10) is recast (see above).
- **Suggested fix:** move "and" to the end of (f) and set (g) out on its own.
- **Lean:** n/a
- **Confidence:** high

### Part 13

#### r 13.6(b): cross-reference to r 12.4(3) is out of date
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(b)the claimant abandoned his claim for that remedy in order to obtain default judgment on request in accordance with rule 12.4(3); and"
- **justice.gov.uk** (footer "Updated: Wednesday, 14 April 2021"): the same.
- **History:** Before 6.4.2022, r 12.4(3) was the abandonment provision ("Where a claimant (a) claims any other remedy … but (b) abandons that claim in his request for judgment…"). After the substitution of Part 12 by S.I. 2022/101, that provision is r 12.4(4), and r 12.4(3) now requires an application under Part 23. Part 13 was not updated.
- **Issue:** r 13.6(b) now points to the rule that requires an application, not the one that allows abandonment in a request.
- **Suggested fix:** read "rule 12.4(4)" (and, if wished, "their claim").
- **Lean:** `CPR/Part13/Main.lean`: `additionalRemedyClaimed`, `restored`, `restored_iff`, `abandoned_request_restored` (read as r 12.4(4))
- **Confidence:** high

### Part 16

#### r 16.3(6)(d): bracket in the wrong place in the name of the 1997 Act
- **Category:** A1 (trivial)
- **Official text** (legislation.gov.uk, current to 10 Dec 2026): "(d)that the defendant may (under section 6 of the Social Security (Recovery of Benefits Act 1997) be liable to pay direct to the Secretary of State part of any award of money made by the court to the claimant against the defendant."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): the same.
- **Issue:** The Act is the Social Security (Recovery of Benefits) Act 1997. As printed, the bracket opened before "under" is never closed. Separately, r 16.3(3A) reads "pain suffering and loss of amenity" with no comma after "pain", where r 16.3(3) has "pain, suffering and loss of amenity".
- **Suggested fix:** read "(under section 6 of the Social Security (Recovery of Benefits) Act 1997)".
- **Lean:** not modelled (wording only)
- **Confidence:** high

### Part 17

#### r 17.4(2): "as are already in issue on as a claim"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(2) The court may allow an amendment whose effect will be to add or substitute a new claim, but only if the new claim arises out of the same facts or substantially the same facts as are already in issue on as a claim in respect of which the party applying for permission has already claimed a remedy in the proceedings."
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): the same.
- **History:** The words "as are already in issue on" were inserted by S.I. 2023/105 r 11(4)(b) (6.4.2023). The original "as" before "a claim" was left in.
- **Issue:** The sentence does not parse. Limitation Act 1980 s 35(5)(a) has "the same facts or substantially the same facts as are already in issue on any claim previously made in the original action", so the second "as" is the surplus word.
- **Suggested fix:** omit the second "as", so that the paragraph reads "… as are already in issue on a claim in respect of which …".
- **Lean:** `CPR/Part17/Main.lean`: `LateAmendment` (read without the second "as")
- **Confidence:** high

### Part 19

#### r 19.2(3): "for that person to be party"
- **Category:** A1 (trivial)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(3) The court may order any person to cease to be a party if it is not desirable for that person to be party to the proceedings."
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): "…for that person to be a party to the proceedings." (silently corrected)
- **History:** as substituted by S.I. 2000/221 Sch 2 (2.5.2000); the instrument as made reads "to be party" (checked).
- **Issue:** The word "a" is missing.
- **Suggested fix:** read "to be a party".
- **Lean:** `CPR/Part19/Main.lean`: `r19_2Power` (`.remove`)
- **Confidence:** high

#### r 19.2(4): no connector between (a) and (b) since 2023
- **Category:** A1 (with A3 effect: the result is ambiguous)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(4) The court may order a new party to be substituted for an existing one if— (a)the existing party's interest or liability has passed to the new party; (b)it is desirable to substitute the new party so that the court can resolve the matters in dispute in the proceedings."
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): the same (no connector).
- **History:** Until 5.4.2023, (a) ended "; and" (version of r 19.2 as at 5.4.2023, checked). S.I. 2023/105 r 12(2) (6.4.2023): "In rule 19.2(4)(a), at the end, omit 'and'". Nothing was inserted. The explanatory note puts the Part 19 changes under the duty to make rules "simple and simply expressed", and the explanatory memorandum (paras 7.2–7.3) calls them a review "for duplication, clarity and modernisation". Neither says the substitution test was meant to change.
- **Issue:** Before 2023 both conditions were required. After the bare omission, a reader cannot tell whether (a) and (b) are now alternatives (compare para (2), "(a)…; or (b)…") or still cumulative. Worked example: an assignee to whom the claimant's interest has passed, where substitution is not needed to resolve the matters in dispute. On a disjunctive reading (a) alone lets the court substitute; on the conjunctive reading it cannot. If the omission was meant to change the law, it is a substantive change made in a simplification exercise. If it was not, the "and" (or an "or") needs restoring.
- **Suggested fix:** decide the intended test and insert "; and" or "; or" at the end of r 19.2(4)(a).
- **Lean:** `CPR/Part19/Main.lean`: `r19_2Power` (disjunctive), `r19_2_4_conjunctive` (pre-2023 test), `conjunctive_imp_disjunctive`
- **Confidence:** high on the facts; medium on which reading was intended

#### r 19.13(6) and (8)(b): "they … as if he were a party"; "they acknowledges"
- **Category:** A1 (trivial)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(6) If a person served with notice of a claim does not acknowledge service of the notice they will be bound by any judgment given in the claim as if he were a party." and "(b)may, provided they acknowledges service—"
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): "as if they were a party" in (6); "they acknowledges" in (8)(b).
- **History:** S.I. 2023/105 r 12(14)(c) and (e)(ii)(aa) (6.4.2023) substituted "they" for "he" once in each paragraph. The second "he" in (6) and the verb in (8)(b) were not changed.
- **Issue:** Grammar only.
- **Suggested fix:** read "as if they were a party" and "provided they acknowledge service".
- **Lean:** not modelled (wording only)
- **Confidence:** high

### Part 20

#### r 20.11(3)(b): "they wishes"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(3) An additional claimant may not enter judgment under paragraph (2)(b) without the court's permission if— (a)they have not satisfied the default judgment…; or (b)they wishes to obtain judgment for any remedy other than a contribution or indemnity."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "(b) they wish to obtain judgment…" (silently corrected)
- **History:** S.I. 2023/105 r 13(8)(b)(ii) (6.4.2023): "in sub-paragraph (b), for 'he' substitute 'they'". The verb was left alone. Compare (a), where "he has" became "they have".
- **Issue:** The pronoun was changed but the verb was not.
- **Suggested fix:** read "they wish".
- **Lean:** `CPR/Part20/Main.lean` (r 20.11 model; no effect)
- **Confidence:** high

### Part 21

#### r 21.3(2) and (3): "without the the court's permission"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): r 21.3(2) "A person may not, without the the court's permission—"; r 21.3(3) "no party may take any further step in the proceedings without the the court's permission until the protected party has a litigation friend."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "without the court's permission" in both places (silently corrected)
- **History:** Until 5.4.2023 the text read "without the permission of the court" (version as at 5.4.2023, checked). S.I. 2023/105 r 14(4): "for 'permission of the court' where those words appear in paragraphs (2) and (3) substitute 'the court's permission'". This left the original "the" in place.
- **Issue:** A doubled "the" in both paragraphs, caused by the amending instrument.
- **Suggested fix:** read "without the court's permission" in r 21.3(2) and (3).
- **Lean:** `CPR/Part21/Main.lean` (r 21.3 model; no effect)
- **Confidence:** high

#### r 21.12(10)(h)(ii): "Compensation Recovery Unit or the Department for Work and Pensions"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(ii)damages for past financial loss, net of any sums recoverable by the Compensation Recovery Unit or the Department for Work and Pensions."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): the same.
- **History:** r 21.12(10) inserted by S.I. 2023/105 r 14(13)(i) (6.4.2023), with this wording (checked). r 21.12(8), which (10)(h) follows, reads "…recoverable by the Compensation Recovery Unit of the Department for Work and Pensions".
- **Issue:** The CRU is part of the DWP. "or" makes it look like two bodies and does not match para (8).
- **Suggested fix:** read "Compensation Recovery Unit of the Department for Work and Pensions".
- **Lean:** `CPR/Part21/Main.lean`: r 21.12(10) witness-statement checklist (no effect)
- **Confidence:** high

#### r 21.11(9)(a) and (e): a fund of exactly £100,000
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(a)if the amount is £100,000 or more, subject to (b) below, the court shall direct the litigation friend to apply to the Court of Protection for the appointment of a deputy …" and "(e)if the Court of Protection so decides, on its own initiative or at the request of the judge hearing the application for investment, an amount exceeding £100,000 may be retained in court and invested in the same way as the fund of a child."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): the same.
- **Issue:** Sub-paragraph (a) sends a fund of exactly £100,000 to the Court of Protection. Sub-paragraph (e), which lets that court decide that the money stays in court, covers only an amount "exceeding £100,000". On the words, a fund of exactly £100,000 falls under (a) but outside (e).
- **Suggested fix:** read "an amount of £100,000 or more" in (e).
- **Lean:** `CPR/Part21/Main.lean`: `mayRetainInCourt` (treats £100,000 as within (e); marked as a modelling choice)
- **Confidence:** medium

### Part 25

#### r 25.14(1) and r 25.18(1): model order "approved in accordance with rule 4(1)"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 12 Dec 2026): r 25.14(1) reads "the model order in the form approved in accordance with rule 4(1), modified as appropriate". r 25.18(1) has the same words for the model search and imaging order.
- **History:** Part 25 substituted by S.I. 2025/106 (6.4.2025). The same instrument (r 5) renumbered r 4(1)–(6) as (2)–(7) and inserted a new r 4(1), so "rule 4(1)" is the number the approval provision had before that renumbering. Same text on justice.gov.uk.
- **Issue:** Part 4 is a single rule. r 4(1) only says that "“forms” includes model orders". Approval of forms by the Rule Committee is in r 4(2). The cross-reference probably means r 4(2), or r 4 as a whole.
- **Suggested fix:** read "rule 4(2)" (or "rule 4").
- **Lean:** not modelled.
- **Confidence:** medium. A reader could take r 4(1) as the provision that brings model orders within "forms" that are then approved under r 4(2). Committee to decide.

#### r 25.23: conditions lettered (a), (b), (c), (e), (f)
- **Category:** A1 (trivial)
- **Official text** (legislation.gov.uk, current to 12 Dec 2026): "25.23. The court may only make an interim payment order where any of the following conditions are satisfied— (a)the defendant against whom the order is sought has admitted liability … (c)it is satisfied that, if the claim went to trial, the claimant would obtain judgment for a substantial amount of money … (e)the claimant is seeking an order for possession of land …" and "(f)there are two or more defendants …"
- **justice.gov.uk** (footer "Updated: Friday, 8 December 2023"): the same lettering.
- **History:** Part 25 was substituted by S.I. 2025/106 (6.4.2025). The lettering follows the former r 25.7(1), whose sub-paragraph (d) had been revoked.
- **Issue:** There is no sub-paragraph (d) in a rule made in 2025.
- **Suggested fix:** re-letter (e) and (f) as (d) and (e), with the consequential change in the closing words of the rule.
- **Lean:** `CPR/Part25/PaymentsAndSecurity.lean`: `Conditions` (keeps the printed letters)
- **Confidence:** high

### Part 26

#### r 26.9(10)(d): garbled list item ("a claim is one")
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(10) A claim must be allocated to the multi-track where that claim is— … (d) a claim is one the court could order to be tried by jury if satisfied that there is in issue a matter set out in section 66(3) …".
- **History:** S.I. 2023/572 Sch. 1 (1.10.2023). Same on justice.gov.uk.
- **Issue:** Read with the lead-in, this gives "where that claim is … a claim is one the court could order to be tried by jury". The verb is duplicated and the sentence does not parse. The other limbs read "(a) a mesothelioma claim…", "(b) one which includes…", "(c) a claim for damages…".
- **Suggested fix:** read "(d) one which the court could order to be tried by jury …".
- **Lean:** `CPR/Part26/Main.lean`, field `MultiTrackGrounds.juryTriable`. The meaning is clear and the model is unaffected.
- **Confidence:** high

#### r 26.15 Table 1, complexity band 2(b): "Protocol … apply"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(b) personal injury claims to which the Pre-action Protocol for Resolution of Package Travel Claims apply".
- **History:** S.I. 2023/572 Sch. 1 (1.10.2023). Same on justice.gov.uk.
- **Issue:** The subject is a single Protocol, so the verb should be "applies". This is grammatical only.
- **Suggested fix:** read "applies".
- **Lean:** not modelled at this level.
- **Confidence:** high

### Part 27

#### Note to r 27.1(2): misnamed Act, misplaced bracket, and repair test not matching r 26.9(1)(b)
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026), third and fourth bullets of the note:
  - "…the financial value of any claim for damages in respect of those repairs or other work is not more than £1,000) ;"
  - "any claim which includes a claim under the Renting Home (Wales) Act 2016 by a contract-holder … any other claim for damages is not more than £1,000)."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): the third bullet reads "…the financial value of any other claim for damages is not more than £1,000);". That wording was never the text of the note (B2), although it happens to match the operative rule.
- **History:**
  - The third bullet is unchanged since the CPR as made (1998). The original r 26.6(1)(b)(iii) already said "any other claim for damages".
  - The fourth bullet was added by S.I. 2023/105 r 19(b) (6.4.2023). That instrument substituted it for the full stop and left the closing ")" of the third bullet in place.
- **Issue:** Three slips in an explanatory note:
  - "Renting Home (Wales) Act 2016" should be "Renting Homes (Wales) Act 2016". The same note spells it correctly earlier, and the S.I. as made carries the error.
  - The parenthesis now closes at the end of the third bullet as well as the fourth.
  - The third bullet describes the damages test as damages "in respect of those repairs or other work". The operative rule, r 26.9(1)(b)(iii), says "the value of any other claim for damages", and the new fourth bullet uses that wording too.
- **Suggested fix:** read "Renting Homes"; delete ")" after the third bullet; in the third bullet read "the financial value of any other claim for damages is not more than £1,000".
- **Lean:** `CPR/Part27/Main.lean`, `## Source check`. The operative test is modelled by `Part26.Claim.repairWithinSmall`.
- **Confidence:** high

#### Note after r 27.14: stale reference to r 26.7(3) consent allocation
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(Rule 26.7(3) allows the parties to consent to a claim being allocated to a track where the financial value of the claim exceeds the limit for that track)".
- **Current r 26.7(3):** "If— (a) a claim is referred to the Mediation Service pursuant to rule 26.6; and (b) the court has not been notified in writing that a settlement has been agreed, the claim shall be allocated … no later than four weeks from the date on which the last directions questionnaire is filed."
- **justice.gov.uk:** does not print the note (it does print the dangling "unless paragraph (5) applies" in r 27.14(1); see below).
- **History:** the note has been in the text since 1999, when r 26.7(3) required consent to allocate above a track's limit. Part 26 was substituted by S.I. 2023/572 (1.10.2023). The new Part 26 has no consent rule, and r 26.7(3) is now about allocation after mediation. Consent-to-small-claims in r 27.14(5)–(6) was removed in 2013 (S.I. 2013/262 r 9(c)).
- **Issue:** The note points to a power that no longer exists and could mislead parties into thinking that consent allows allocation above a track's limit, or is needed for it. Under the current rules, the parties' views are only a factor (r 26.13(1)(h)).
- **Suggested fix:** omit the note.
- **Lean:** `CPR/Part26/Main.lean`, `Claim.mayAllocate` (docstring); `CPR/Part27/Main.lean` `## Source check`. The note is not modelled as law.
- **Confidence:** high

#### r 27.15(1), r 45.14(1) and (2): "as if the claim been allocated"
- **Category:** A1 (trivial)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): r 27.15(1) "… the costs which may be allowed are those applicable to the track to which the claim is reallocated, as if the claim been allocated to that track at the outset." r 45.14(1) has the same closing words, and r 45.14(2) has "as if the claim been assigned to that band at the outset."
- **justice.gov.uk** (footers "Updated: Sunday, 1 October 2023" for Part 27 and "Updated: Saturday, 6 April 2024" for Part 45): the same.
- **History:** Substituted or inserted on 1.10.2023 by S.I. 2023/572.
- **Issue:** "had" is missing in all three places.
- **Suggested fix:** read "as if the claim had been allocated" and "as if the claim had been assigned".
- **Lean:** `CPR/Part45/Main.lean`: `costsOnReallocation`
- **Confidence:** high

### Part 29

#### r 29.1: a paragraph "(2)" with no "(1)"
- **Category:** A1 (trivial)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "29.1 This Part contains general provisions about management of cases allocated to the multi-track and applies only to cases allocated to that track. … (2) When drafting case management directions both the parties and the court should take as their starting point any relevant model directions and standard directions …"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): the same.
- **Issue:** The first paragraph is not numbered.
- **Suggested fix:** number the first paragraph "(1)".
- **Lean:** not modelled (numbering only)
- **Confidence:** high

#### r 29.8(b): "a listing hearing under rule 29.6(3)"
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "29.8 As soon as practicable after— (a)each party has filed a completed pre-trial check list; (b)the court has held a listing hearing under rule 29.6(3); or (c)the court has held a pre-trial review under rule 29.7, the court will—"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): the same.
- **History:** r 29.6(3) was substituted by S.I. 2005/2292 r 33(a) (1.10.2005). It now reads "(3) If no party files the completed pre-trial checklist by the date specified, the court will order that unless a completed pre-trial checklist is filed within 7 days from service of that order, the claim, defence and any counterclaim will be struck out without further order of the court." The power to hold a hearing where one party files and another does not is in r 29.6(4).
- **Issue:** r 29.6(3) has provided for no hearing since 2005, so limb (b) refers to a hearing that the cited paragraph does not provide for.
- **Suggested fix:** read "the court has held a hearing under rule 29.6(4)".
- **Lean:** `CPR/Part29/Main.lean`: `ListingEvents`
- **Confidence:** high (the reference is out of date); medium (the fix)

### Part 31

#### r 31.5 closing note: stale r 28.3 reference
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(The court may make an order requiring standard disclosure under rule 28.3 which deals with directions in relation to cases on the fast track and under rule 29.2 which deals with case management in relation to cases on the multi-track)".
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): the note is not printed (B2, see below).
- **History:**
  - The note is unannotated, so it dates from the original r 31.5.
  - Part 28 was substituted by S.I. 2023/572 (1.10.2023). r 28.3 is now "Variation of case management timetable".
  - Directions are now given under r 28.2 (both tracks), r 28.7 (fast track) and r 28.14 (intermediate track).
  - Since S.I. 2024/106 r 8 (6.4.2024), r 31.5(2) also covers intermediate-track claims, which the note does not mention.
- **Issue:** The note's cross-reference to r 28.3 has been wrong since 1 October 2023.
- **Suggested fix:** read "under rule 28.2, rule 28.7 or rule 28.14, which deal with directions in relation to cases on the fast track and the intermediate track, and under rule 29.2 …", or omit the note.
- **Lean:** `CPR/Part31/Main.lean`, `## Source check`; not modelled.
- **Confidence:** high

#### r 31.23 heading: "False, disclosure statements"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): body heading "False, disclosure statements".
- **justice.gov.uk:** "False disclosure statements".
- **History:** S.I. 2000/221 r 16 as made (legislation.gov.uk transcription) reads "False, disclosure statements".
- **Issue:** a stray comma in the heading.
- **Suggested fix:** read "False disclosure statements".
- **Lean:** n/a
- **Confidence:** medium. It is on the legislation.gov.uk transcription of the S.I. as made; the printed copy was not checked.

### Part 34

#### r 34.17(2)(b)(ii): "Foreign and Commonwealth Office"
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(ii)the requesting state is not a party to the Hague Evidence Convention, by a Letter of Request submitted via the Foreign and Commonwealth Office."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): the same.
- **History:** r 34.17 was substituted by S.I. 2020/747 r 9(4) with effect from 31.12.2020. The Foreign, Commonwealth and Development Office had replaced the Foreign and Commonwealth Office in September 2020.
- **Issue:** The department's old name. The same point arises on r 12.12(9)(c)–(d) and the note to r 6.40.
- **Suggested fix:** read "Foreign, Commonwealth and Development Office".
- **Lean:** not modelled (wording only)
- **Confidence:** high

### Part 39

#### r 39.9(4): "rule 39(2)" (both sites)
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 13 Dec 2026): "(4) Where the person requiring the transcript or transcripts is not a party to the proceedings and the hearing or any part of it was held in private under rule 39(2), paragraph (3) of this rule does not apply unless the court so orders."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): identical ("under rule 39(2)").
- **History:** rr 39.8–39.10 inserted by S.I. 2019/342 r 9 (6.4.2019). Not amended since. The slip is in S.I. 2019/342 r 9 as made.
- **Issue:** There is no "rule 39"; the CPR number rules "39.N". The power to sit in private is in r 39.2(3), so the intended reference is to r 39.2.
- **Suggested fix:** read "under rule 39.2" (or "rule 39.2(3)").
- **Lean:** `CPR/Part39/Main.lean`, `TranscriptRequest.entitled` ("Modelling choice" docstring reading it as r 39.2), `nonparty_private_needs_order`.
- **Confidence:** high

#### r 39.1(1)(a): "has the right be, heard"
- **Category:** A1 (trivial)
- **Official text** (legislation.gov.uk, current to 13 Dec 2026): "(a)“hearing” means the occasion on which any interim or final decision is or may be made by a judge, at which a person is, or has the right be, heard in person, by telephone, by video or by any other means which permits simultaneous communication; and"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): the same.
- **History:** Substituted by S.I. 2023/788 r 21(1) (1.10.2023).
- **Issue:** "to" is missing and the comma is misplaced.
- **Suggested fix:** read "is, or has the right to be, heard".
- **Lean:** not modelled (wording only)
- **Confidence:** high

### Part 41

#### r 41.3A(3)(a): "control of money received by a child or patient"
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "when it gives directions under rule 21.11 (control of money received by a child or patient)"
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): same.
- **History:** r 41.3A was inserted by S.I. 2006/3435 r 9 (in force 6 April 2007). Part 21 was substituted by S.I. 2007/2204 (in force 1 October 2007), which replaced "patient" with "protected party". r 21.11's heading is now "Control of money recovered by or on behalf of a child or protected party".
- **Issue:** The gloss on r 21.11 uses the pre-Mental Capacity Act word "patient" and an old heading. It was not updated when Part 21 was replaced six months after r 41.3A was made.
- **Suggested fix:** Read "(control of money recovered by or on behalf of a child or protected party)".
- **Lean:** `CPR/Part41/Main.lean`: `ApportionmentOccasion.rule21_11Directions` (docstring).
- **Confidence:** high.

### Part 42

#### r 42.4(1)(a)(iii): "has ceased to practice"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(iii)has ceased to practice; or"
- **justice.gov.uk** (footer "Updated: Wednesday, 6 April 2022"): same.
- **History:** Original 1998 text; not amended.
- **Issue:** This needs the verb, which in British spelling is "practise". Low priority.
- **Suggested fix:** Read "has ceased to practise".
- **Lean:** not modelled.
- **Confidence:** high (low importance).

### Part 44

#### r 44.1(1) "authorised court officer", head (iii): "the the Family Court"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(iii) the the Family Court;"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "(iii) the Family Court;"
- **History:** As substituted by S.I. 2013/262, head (iii) read "the Principal Registry of the Family Division; or". S.I. 2014/407 r 18(a), as made, says: "for “Principal Registry of the Family Division; or” substitute “the Family Court;”" (in force 22 April 2014). The "the" before the replaced words survives.
- **Issue:** The amending instrument itself doubles the article, so legislation.gov.uk has applied it correctly. justice.gov.uk silently corrects it.
- **Suggested fix:** Read "the Family Court;".
- **Lean:** `CPR/Part44/Main.lean`: `CostsOfficer`.
- **Confidence:** high.

### Part 45

#### r 45.15(b): "apples"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "rule 36.24 apples instead of the relevant Section."
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): same.
- **History:** S.I. 2023/572 r 15 and Sch 3 (Part 45 substituted, 1 October 2023). The misprint is in Sch 3 as made.
- **Issue:** Typo.
- **Suggested fix:** Read "applies".
- **Lean:** `CPR/Part45/Main.lean`: `governingRule`; module docstring "Points where the printed text is defective".
- **Confidence:** high.

#### r 45.37(a): both limbs numbered "(i)"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(i)on the papers, Stage 3 Type A fixed costs; or (i)at a hearing, Stage 3 Type A and B fixed costs;"
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): same.
- **History:** S.I. 2023/572 Sch 3 as made, which has the same duplicate. In the lead-in, "36.30" was substituted for "36.29" by S.I. 2024/106 r 9(6) (6 April 2024).
- **Issue:** Wrong numbering. Compare r 45.30(b)(i)–(iii).
- **Suggested fix:** Renumber the second limb "(ii)".
- **Lean:** `CPR/Part45/Protocols.lean`: `r45_37`.
- **Confidence:** high.

#### r 45.50(4): lettering of the specialist-advice conditions
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(a)legal advice is obtained from, or a statement of case is drafted by— (b)a specialist legal representative … ; or (c)the intended trial advocate; and (d)the use of that person … is justified."
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): same.
- **History:** S.I. 2023/572 Sch 3 as made. The parallel r 45.46(2) in the same Schedule is correctly structured as (a)(i), (a)(ii), (b).
- **Issue:** (b) and (c) are sub-limbs of (a) and should be (i) and (ii). As printed, (a) is an incomplete sentence and the "or"/"and" structure is unclear.
- **Suggested fix:** Re-letter as in r 45.46(2): (a) "… drafted by—" (i) specialist …; or (ii) intended trial advocate; and (b) "the use of that person … is justified".
- **Lean:** `CPR/Part45/Tracks.lean`: `itSpecialistStageAllowed`.
- **Confidence:** high.

#### r 45.51(1)(a) and (2)(c): "stages S8 and 9"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(a)if there has been a trial, those fees appropriate in stages S8 and 9; and (b)if appropriate, those costs specified in stages S2, S7, S9, S12, S13 and S14."; (2)(c) "… in stages S8 and 9; and" with (2)(d) "… stages S9, S12, S13 and S14."
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): same.
- **History:** S.I. 2023/572 Sch 3 as made.
- **Issue:** "9" lacks the "S" prefix. Also, S9 (another legal representative attending trial, per PD 45 Table 14) appears in both (a) and (b). The trial advocacy fees, S10 ("Advocacy fee: day 1") and S11 (subsequent days), are named nowhere in r 45.51(1)–(2). This suggests the reference may have been meant to cover the advocacy stages, not merely "S9".
- **Suggested fix:** At minimum read "stages S8 and S9". The Committee may wish to confirm whether "stages S8, S10 and S11" (or "S8 to S11") was intended.
- **Lean:** `CPR/Part45/Tracks.lean`: `itCostsAfterPreliminaryIssue` (the model reads "S8 and S9").
- **Confidence:** high that the text is defective; medium on what was intended.

#### r 45.54(1): stray ")"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "45.54.—(1) ) In Table 15, the reference to the number of defendants is to the number of active defendants …"
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): same.
- **History:** S.I. 2023/572 Sch 3 as made, which has the same stray parenthesis.
- **Issue:** Typographical error.
- **Suggested fix:** Delete the second ")".
- **Lean:** `CPR/Part45/NoiseInducedHearingLoss.lean`: Table 15 docstrings (`r 45.54(1)`).
- **Confidence:** high.

#### PD 45 observation: Table 1 row A "complexity bands 1, 2 of 3"
- **Category:** A1 (PD 45, not on legislation.gov.uk)
- **PD 45 text** (justice.gov.uk PD 45 page, as served 14 Dec 2026): "A. A claim which would normally be or is assigned to complexity bands 1, 2 of 3 of Table 12"
- **Issue:** Typo for "1, 2 or 3".
- **Suggested fix:** Read "complexity bands 1, 2 or 3".
- **Lean:** `CPR/Part45/Tracks.lean`: `table1`.
- **Confidence:** high.

#### r 45.59: "of a type in mentioned in"
- **Category:** A1 (trivial)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "45.59. Subject to rule 45.15A, in a claim to which Section VI applies, the court may allow a claim for a disbursement of a type in mentioned in paragraphs (a) and (b)—"
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): the same.
- **History:** Words substituted by S.I. 2024/839 r 11(9) (1.10.2024).
- **Issue:** Surplus "in". Separately, r 45.1(7)(b)(ii) names "the Pre-action Protocol for Low Value Personal Injury Claims (Employers’ Liability and Public Liability) Claims", with "Claims" twice.
- **Suggested fix:** read "of a type mentioned in"; in r 45.1(7)(b)(ii) omit the first "Claims".
- **Lean:** not modelled (wording only)
- **Confidence:** high

### Part 46

#### r 46.23(4)(a): "an order under paragraph (2)"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(a)the court makes an order under paragraph (2) against a legally represented party; and"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): same.
- **History:** Section VIII (r 46.23) was inserted by S.I. 2022/783 r 18(2), in force 1 October 2022. The cross-reference is in the instrument as made.
- **Issue:** Paragraph (2) confers no power; it says no party "is entitled to an order for costs". The power to make a costs order is in paragraph (3). As printed, the notification duty attaches to an order that cannot be made. Compare r 44.8, which (4) copies.
- **Suggested fix:** Read "an order under paragraph (3)".
- **Lean:** `CPR/Part46/Review.lean`: `EnvironmentalReview.notifiedInTime` (modelling choice reads (3)).
- **Confidence:** high.

#### r 46.23(3): "the conduct of a party"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "The court may make an order for costs against a party if satisfied that the conduct of a party or that party’s legal representative, before or during the proceedings, was unreasonable or improper."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): same.
- **History:** S.I. 2022/783 r 18(2) as made (1 October 2022).
- **Issue:** The second "a party" is indefinite. Read literally, unreasonable conduct by any party (or its lawyer) would allow a costs order against any other party in an environmental review claim. The evident intent is that the paying party's own conduct must justify the order.
- **Suggested fix:** Read "if satisfied that the conduct of that party or that party’s legal representative …".
- **Lean:** `CPR/Part46/Review.lean`: `EnvironmentalReview.Proposed.mayOrder` (the `unreasonableOrImproper` field is the paying party's conduct, i.e. the intended reading).
- **Confidence:** medium (the drafting is ambiguous rather than plainly wrong).

### Part 47

#### r 47.18(5): "Where paragraph (3) does not apply"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 11 Dec 2026): "(5) Where paragraph (3) does not apply, the court will, on receipt of the request for assessment provisionally assess the costs without the attendance of the solicitor, unless it considers that a hearing is necessary."
- **justice.gov.uk** (footer "Updated: Wednesday, 6 April 2022"): same.
- **History:** The same words appear in old r 47.17(5) (legislation.gov.uk point-in-time text for 2010). They were re-enacted unchanged as r 47.18 by S.I. 2013/262 Sch. S.I. 2013/534 Sch para 2(e)–(f) amended only (1) and (3).
- **Issue:** Paragraph (3) applies whenever notice of the client's interest has been given. Paragraph (4) gives a hearing only where the solicitor certifies that the client wishes to attend. So where notice of interest has been given but there is no (4) certificate, neither (4) nor (5) says what the court does. The usual case, provisional assessment, is then unprovided for. "Paragraph (4)" would close the gap. Compare r 47.19(4), which makes provisional assessment the default.
- **Suggested fix:** Read "Where paragraph (4) does not apply".
- **Lean:** `CPR/Part47/Rest.lean`: `LegalAidRequest.firstStep` (returns `notSpecified` for that case), `LegalAidRequest.attend_means_hearing`.
- **Confidence:** medium (long-standing wording; the gap is real but the intended reference is inferred).

#### r 47.8(4): "the paying party were the Legal Services Commission"
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 11 Dec 2026): "Where the costs to be assessed in a detailed assessment are payable out of the Community Legal Service Fund, this rule applies as if the receiving party were the solicitor to whom the costs are payable and the paying party were the Legal Services Commission."
- **justice.gov.uk** (footer "Updated: Wednesday, 6 April 2022"): same.
- **History:** S.I. 2013/534 Sch para 2(b) added a new (5) for costs payable by the Lord Chancellor under LASPO Part 1 (1 April 2013) but left (4) unchanged. The Legal Services Commission was abolished on 1 April 2013 (LASPO s 38).
- **Issue:** (4) treats a body that no longer exists as the paying party for legacy Community Legal Service Fund cases. Any such costs are now met by the Lord Chancellor (the Legal Aid Agency). The same applies to "LSC funded client" in r 47.18.
- **Suggested fix:** In (4) read "the Lord Chancellor" for "the Legal Services Commission", or merge (4) into (5).
- **Lean:** not modelled.
- **Confidence:** medium (the retention may be deliberate for legacy cases, but the named body is defunct).

#### r 47.18 heading and (1): "Community Legal Services Fund"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 11 Dec 2026): r 47.18(1) "… which are payable out of the Community Legal Services Fund …"; but r 47.8(4), the Section VI heading and r 47.19(1) say "Community Legal Service Fund".
- **justice.gov.uk** (footer "Updated: Wednesday, 6 April 2022"): same.
- **History:** Carried over from old r 47.17; re-enacted by S.I. 2013/262; S.I. 2013/534 Sch para 2(d)–(e) quotes the misspelling.
- **Issue:** The fund established by s 5 of the Access to Justice Act 1999 is the "Community Legal Service Fund". The Part is internally inconsistent. Low priority.
- **Suggested fix:** Read "Community Legal Service Fund".
- **Lean:** not modelled.
- **Confidence:** high (low importance).

### Part 48

#### r 48.2(2)(c)(v) and (d): unclosed parenthesis and wrong punctuation
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(v)harassment, where the defendant is a news publisher." and "(d)“a mesothelioma claim” is a claim for damages in respect of diffuse mesothelioma (within the meaning of the Pneumoconiosis etc. (Workers’ Compensation) Act 1979; and"
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): same.
- **History:** S.I. 2013/262 Sch as made has the same text.
- **Issue:** The parenthesis opened before "within the meaning" is never closed. Definition (c) ends with a full stop in the middle of the list.
- **Suggested fix:** Read "… Act 1979); and" in (d) and "news publisher;" in (c)(v).
- **Lean:** not modelled.
- **Confidence:** high (low importance).

### Part 51

#### Part 51 heading: "Transitional Arrangements" with no transitional rule left
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 12 Dec 2026): "PART 51 [Transitional Arrangements and Pilot Schemes]"; "51.1. . . . ." (omitted).
- **History:** the heading was substituted on 15.10.2001 by S.I. 2001/2792, r 5(a). r 51.1, the only transitional provision, was omitted on 6.4.2021 by S.I. 2021/117, r 12(1). What remains is r 51.2 (pilot schemes) and r 51.3 (coronavirus or other emergency).
- **Issue:** the heading describes content that no longer exists, and it does not mention the emergency power in r 51.3.
- **Suggested fix:** retitle, e.g. "Pilot Schemes and Temporary Modifications", when the Part is next amended.
- **Lean:** `CPR/Part51/Main.lean`: module docstring (status table, r 51.1 omitted)
- **Confidence:** medium (harmless, and a matter of tidiness)

#### PD 51ZE: para 6(a) and the annex give different versions of r 26.6(2)
- **Category:** A1 (PD 51ZE, not on legislation.gov.uk)
- **PD 51ZE text** (justice.gov.uk PD 51ZE page, footer "Updated: Thursday, 1 October 2026"): para 6(a): "for paragraph (2) substitute— “(2) This rule— (a) applies where the only remedy claimed is, or purports to be, a judgment for a specified sum of money; and (c) does not in any event apply to road traffic accident or personal injury claims.”;". Annex, r 26.6(2): "(2) This rule— (a) applies where the only remedy claimed is, or purports to be, a specified sum of money; (b) does not apply to a claim which is started using Online Civil Money Claims; and (c) does not in any event apply to road traffic accident or personal injury claims."
- **Official text of r 26.6(2)** (legislation.gov.uk, current to 14 Dec 2026): "(2) This rule does not apply to— (a)road traffic accident, personal injury or housing disrepair claims; or (b)any claim in which any party to the proceedings does not agree to referral to the Mediation Service."
- **History:** The UK Government Web Archive copies of the PD page footed "Updated: Tuesday, 21 May 2024" and "Updated: Wednesday, 31 July 2024" print para 6(a) with sub-paragraph "(b) does not apply to a claim which is started using Online Civil Money Claims; and". The copy footed "Updated: Monday, 4 November 2024" prints para 6(a) as it is now, with (a) and (c) only. That change accompanies the extension of the pilot to "OCMC mediation pilot claims" (para 3(b)), for claims submitted at or after 11am on 5 November 2024 (the note at the head of the page). The annex was not changed.
- **Issue:** The operative modification (para 6(a)) no longer excludes claims started using Online Civil Money Claims from r 26.6, and it letters its sub-paragraphs (a) and (c). The annex, which para 4 says sets out the rule as modified, still excludes them. For a specified-sum claim started on Online Civil Money Claims after 5 November 2024, the paragraph says that r 26.6 as modified applies; the annex says it does not, so the claim is referred only under PD 51R (para 4(b)). The two texts also differ in (a): "a judgment for a specified sum of money" against "a specified sum of money".
- **Suggested fix:** decide whether OCMC claims are within modified r 26.6 as well as PD 51R, and make para 6(a) and the annex say the same, relettering (c) as (b) if the exclusion is meant to go. Use the same words in (a) in both places.
- **Lean:** `CPR/Part26/Procedure.lean`: `PilotMediationFacts` (field `startedOnOCMC`, with the "Modelling choice" docstring: the annex version is followed), `PilotMediationFacts.referredUnderPilot`
- **Confidence:** high that the two texts differ; medium on which is intended.

#### PD 51ZE: the annex prints r 27.14 as it stood before 1 October 2023
- **Category:** A2 (PD 51ZE, not on legislation.gov.uk)
- **PD 51ZE text** (justice.gov.uk PD 51ZE page, footer "Updated: Thursday, 1 October 2026"): para 4 says that rr 26.6, 27.8, 27.14 and 45.13 "as so modified are set out in the annex to this practice direction". Para 8 modifies r 27.14 only by inserting paragraph (2A). The annex prints r 27.14 with: "(Rules 46.11 and 46.13 make provision in relation to orders for costs made before a claim has been allocated to the small claims track)"; "(a) the fixed costs attributable to issuing the claim which– (i) are payable under Part 45; or (ii) would be payable under Part 45 if that Part applied to the claim;"; and "(h) the Stage 1 and, where relevant, the Stage 2 fixed costs in rule 45.18 where–".
- **Official text of r 27.14** (legislation.gov.uk, current to 14 Dec 2026): "([Rule 46.13 makes] provision in relation to orders for costs made before a claim has been allocated to the small claims track)"; "(a)[the fixed costs attributable to issuing the claim, calculated in accordance with Table 2 in Practice Direction 45; …]"; "(h)[the applicable Stage 1 and, where relevant, the Stage 2 fixed costs in Table 10 and Table 11 in Practice Direction 45] where—".
- **History:** S.I. 2023/572 r 9(3) (1.10.2023), as made, substituted the note ("for “Rules 46.11 and 46.13 make” substitute “Rule 46.13 makes”"), r 27.14(2)(a), and the opening words of (h) ("for “the Stage 1 and, where relevant, the Stage 2 fixed costs in rule 45.18”, substitute “the applicable Stage 1 and, where relevant, the Stage 2 fixed costs in Table 10 and Table 11 in Practice Direction 45”"). r 46.11 was omitted on the same date (S.I. 2023/572 r 16(3)). PD 51ZE applies to claims issued from 22 May 2024. The UK Government Web Archive copy of the PD page footed "Updated: Tuesday, 21 May 2024" already prints the pre-2023 words.
- **Issue:** The annex is said to set out the rules as modified, but its r 27.14 is the text superseded nearly eight months before the pilot began. Current r 45.18 is "When defendant only liable for fixed commencement costs" and contains no Stage 1 or Stage 2 costs; r 46.11 is omitted. A reader applying the annex to a pilot claim would look for the issue costs and Protocol costs in the wrong places. The operative modification (para 8) does not change (2)(a), (h) or the note, so the current rule text governs.
- **Suggested fix:** replace the annex text of r 27.14 with the current r 27.14 and the paragraph (2A) inserted by para 8.
- **Lean:** `CPR/Part27/Main.lean`: `issueFixedCosts` and `ProtocolCosts` (current r 27.14(2)(a) and (h)); `Conduct.withPilotMediation` (para 8, r 27.14(2A))
- **Confidence:** high

### Part 52

#### r 52.11(3): "the test … under rule 52.6(2)"
- **Category:** A1
- **Official text:** "…such a direction shall not be given unless the test for the grant of permission to appeal under rule 52.6(2) is met."
- **justice.gov.uk** (footer 1 October 2023): the same.
- **History:** unchanged since Part 52 was substituted on 3.10.2016 by S.I. 2016/788, Sch. The 2016 Schedule as made has the test in r 52.6(1) ("Except where rule 52.7 applies, permission to appeal may be given only where—") and the reference to "rule 52.6(2)" in r 52.11(3), so the slip dates from 2016.
- **Issue:** r 52.6(2) contains no test. It only lets an order limit the issues or impose conditions. The test is in r 52.6(1).
- **Suggested fix:** read "rule 52.6(1)".
- **Lean:** `CPR/Part52/JudicialReview.lean`: `mayDirectNoEffect`, `noEffect_needs_test`
- **Confidence:** high

### Part 53

#### r 53.5(2): headings of rr 24.4–24.6 cited in brackets are from the old Part 24
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "In proceedings for summary disposal under sections 8 and 9 of the Act, rules 24.4 (procedure), 24.5 (evidence) and 24.6 (directions) apply."
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): the same.
- **History:** Part 24 was substituted on 1.10.2023 by S.I. 2023/788, r 1(1), Sch 2. r 53.5(2) has not been amended since. The current headings are r 24.4 "Timing of applications and hearing", r 24.5 "Application notice and evidence" and r 24.6 "Disposal of applications".
- **Issue:** the descriptions in brackets reflect the pre-2023 Part 24 and no longer match the headings. The numbers still point to roughly the right content (r 24.4(5) notice of hearing, r 24.5 evidence, r 24.6 directions), so the practical effect is small. However, r 24.4(1)–(3) (who may apply, and when) is now also drawn in, which may not have been intended for summary disposal under the 1996 Act.
- **Suggested fix:** update the descriptions in brackets (e.g. "24.4 (timing of applications and hearing), 24.5 (application notice and evidence) and 24.6 (disposal of applications)"), or cite only r 24.4(5)–(6), r 24.5 and r 24.6.
- **Lean:** `CPR/Part53/Main.lean`: `appliedPart24Rules`
- **Confidence:** high (that the descriptions are stale); medium (whether any substantive change is wanted)

### Part 54

#### Part 54 heading: "and Statutory Review" with no statutory review Section
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "PART 54 [JUDICIAL REVIEW AND STATUTORY REVIEW]". The Sections are "I JUDICIAL REVIEW", "II - PLANNING COURT" and "III ENVIRONMENTAL REVIEW UNDER THE ENVIRONMENT ACT 2021".
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): the same heading.
- **History:** the heading was substituted on 1.4.2003 by S.I. 2003/364, r 3. The statutory review Sections were then removed. Section II (review under s 101(2) Nationality, Immigration and Asylum Act 2002, rr 54.21–54.27) was omitted on 6.4.2008 by S.I. 2007/3543, r 7(d). Section III (review under s 103A of the same Act) was omitted on 15.2.2010 by S.I. 2009/3390, r 29(c). The present Section II (Planning Court, 6.4.2014, S.I. 2014/610) and Section III (environmental review) replaced them under the same numbers.
- **Issue:** "Statutory Review" in the heading referred to the Nationality, Immigration and Asylum Act 2002 review procedures, which have been gone since 2010. Environmental review under s 38 Environment Act 2021, and "statutory challenges" in the Planning Court, could arguably fall under the phrase. If the heading is kept, that is now a coincidence rather than the original design.
- **Suggested fix:** retitle, e.g. "Judicial Review, the Planning Court and Environmental Review".
- **Lean:** `CPR/Part54/Main.lean`: module docstring.
- **Confidence:** medium (the facts are certain; whether the heading should change is a judgement for the Committee)

#### r 54.5(7): "public services contract"
- **Category:** A1
- **Official text:** "…a failure by a competent authority to comply with the Public Service Obligations in Transport Regulations 2023 in deciding to enter into a public services contract or make a general rule, the claim form must be filed within the applicable time period specified in regulation 24(1) of those Regulations."
- **History:** inserted on 6.4.2024 by S.I. 2024/106, r 10(2)(b). The words "public services contract" appear in the S.I. as made. The Regulations are S.I. 2023/1369. Reg 2 defines "public service contract", and reg 24(1) refers to "deciding to enter into a public service contract or make a general rule".
- **Issue:** the rule does not use the defined term from the Regulations it applies. Reg 24(1) sets one month, extendable by the court under reg 24(2).
- **Suggested fix:** read "public service contract".
- **Lean:** `CPR/Part54/Main.lean`: `Kind.transportPSO`
- **Confidence:** high (the effect is trivial)

#### r 54.6(1), note after (d): "Rules 46.24 to 46.27" omits r 46.28
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(Rules [46.24 to 46.27] make provision about costs in Aarhus Convention claims.)"
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): the same ("(Rules 46.24 to 46.27 make provision about costs in Aarhus Convention claims.)").
- **History:**
  - The note was inserted with r 54.6(1)(d) by S.I. 2013/262 r 18(c) (1.4.2013). Before 1 October 2023 it read "(Rules 45.41 to 45.44 make provision about costs in Aarhus Convention claims.)" (legislation.gov.uk point-in-time text at 30 Sep 2023).
  - S.I. 2017/95 r 8(5) substituted Section VII of Part 45 from 28 Feb 2017. From then the Section ran to r 45.45 ("Challenging whether the claim is an Aarhus Convention claim"), and the note was not updated.
  - S.I. 2023/572 moved the Aarhus rules to Part 46 Section IX, rr 46.24–46.28 (r 16(6), 1.10.2023). Its r 18, as made, says: "In rule 54.6(1), after paragraph (d), in the words in parentheses, for “45.41 to 45.44” substitute “46.24 to 46.27”".
- **Issue:** Section IX of Part 46 is rr 46.24 to 46.28. The note leaves out r 46.28, which governs a defendant's challenge to Aarhus status and the costs of deciding it (r 46.28(3)). Other cross-references to the Section use the full range: r 25.9(6) ("In an Aarhus Convention claim to which rules 46.24 to 46.28 apply") and r 46.25(1)–(3) ("rules 46.26 to 46.28").
- **Suggested fix:** read "(Rules 46.24 to 46.28 make provision about costs in Aarhus Convention claims.)"
- **Lean:** n/a (notes are not modelled; r 54.6(1) is `CPR/Part54/Main.lean`: `ClaimFormContents`)
- **Confidence:** high. The error is in S.I. 2023/572 r 18 as made, which carried forward a range that had been incomplete since 2017.

### Part 55

#### r 55.45: no paragraph (4); no "or" in (3)
- **Category:** A1
- **Official text:** r 55.45(3)(a) "…has been made (and not disposed of) in connection with the occupation contract…;" (b) "…where the issue of retaliatory possession has been raised under section 217 of the 2016 Act;" (c) "…where a defence based on the defendant’s Convention rights is raised." The text then continues "(5) The court is to give all parties not less than 14 days’ notice…"
- **History:** inserted on 1.12.2022 by S.I. 2022/783. The printed S.I. has the same gap from (3) to (5) and no conjunction between (3)(b) and (3)(c).
- **Issue:** the paragraphs are misnumbered (there is no (4)). The list in (3) has no "or", although the three cases are plainly alternatives.
- **Suggested fix:** renumber (5)–(6) as (4)–(5), and add "or" at the end of (3)(b).
- **Lean:** `CPR/Part55/Accelerated.lean`: r 55.45 block (status table: "the page has no paragraph (4)")
- **Confidence:** high

#### rr 55.A1 and 55.29: spent coronavirus provisions
- **Category:** A2
- **Official text:** r 55.29(1): possession proceedings "…are stayed until [20 September 2020]". r 55.A1(1): "Practice Direction 55C makes provision for how claims under this Part (including appeals) are to proceed following the expiry of the stay provided for by rule 55.29."
- **History:** r 55.29 was inserted on 25.6.2020 (S.I. 2020/582), and r 55.A1 on 23.8.2020 (S.I. 2020/751).
- **Issue:** r 55.29 has been spent since 20 September 2020. r 55.A1 exists only to manage the end of that stay. Both still head the Part and appear in its contents table.
- **Suggested fix:** revoke both rules (and PD 55C) once it is confirmed that no stayed claim still depends on them.
- **Lean:** `CPR/Part55/Main.lean`: r 55.29 block (`stayEnds`)
- **Confidence:** medium (it is a judgement whether any residual claims still need them)

#### r 55.10(3)–(3A): "paragraph 2(b)"; no contents prescribed for the notice to a chargee
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 12 Dec 2026): "(3) The notice referred to in paragraph (2)(a) must— (a)state that a possession claim for the property has started; (b)show the name and address of the claimant, the defendant and the court which issued the claim form; and (c)give details of the hearing." and "(3A) The notice referred to in paragraph 2(b) must contain the information in paragraph (3) and must state the full address of the property."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): the same.
- **History:** Paragraph (3A) was inserted by S.I. 2009/2092 r 11(c) (1.10.2009). Paragraph (2)(c) (notice to any registered proprietor of a registered charge) was added later.
- **Issue:** "paragraph 2(b)" should be "paragraph (2)(b)". More substantially, paragraphs (3) and (3A) prescribe the contents of the notices under (2)(a) and (2)(b) only. Nothing says what the notice to a chargee under (2)(c) must contain.
- **Suggested fix:** read "paragraph (2)(b) or (c)" in (3A).
- **Lean:** `CPR/Part55/Main.lean`: `NoticeContents`
- **Confidence:** high (the typographical point); medium (the gap for (2)(c))

#### r 55.16(1A)(a): "in accordance either with paragraph (2) or rule 55.18(1)"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 12 Dec 2026): "(1A) If— (a)the judge directs that a date be fixed for hearing in accordance either with paragraph (2) or rule 55.18(1); and (b)the claim has not been brought in the County Court hearing centre which serves the address where the land is situated, …"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): the same.
- **Issue:** The power to direct that a date be fixed for a hearing is in r 55.16(1)(b)(i). Paragraph (2) lists the matters of which the judge must be satisfied and contains no such power.
- **Suggested fix:** read "in accordance either with paragraph (1)(b) or rule 55.18(1)".
- **Lean:** `CPR/Part55/Accelerated.lean` (docstring)
- **Confidence:** medium to high

### Part 57

#### r 57.4(4): "Rule 15(4)"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(4) Rule 15(4) (which provides the period for filing a defence) applies as if the words "under Part 10" were omitted from rule 15.4(1)(b)."
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): same ("Rule 15(4)").
- **History:** Wording as made: Part 57 inserted 15 Oct 2001 by S.I. 2001/1388, Sch (checked as made). Never amended.
- **Issue:** There is no "rule 15(4)". The rule meant is r 15.4, which the same sentence goes on to name.
- **Suggested fix:** read "Rule 15.4".
- **Lean:** `CPR/Part57/Main.lean`: `defenceDeadline` (read as r 15.4)
- **Confidence:** high

#### r 57.9(4): "rule 3.1(2)(e)" now points to the wrong power
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "Unless an application notice is issued within 7 days after the service of a probate counterclaim for an order under rule 3.1(2)(e) or 3.4 for the probate counterclaim to be dealt with in separate proceedings or to be struck out…"
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): same.
- **History:** On 1 Oct 2024 S.I. 2024/839, r 5(1)(a), relettered r 3.1(2): old (bb) became (c), and old (c)–(ll) became (d)–(n). The power to "direct that part of any proceedings (such as a counterclaim) be dealt with as separate proceedings" is now r 3.1(2)(f). Current r 3.1(2)(e) is "hold a hearing and receive evidence by telephone…". S.I. 2026/817, r 13(4), amended r 57.9(4)(a)–(b) from 1 Oct 2026 but did not change this reference.
- **Issue:** The cross-reference names the telephone-hearing power, not the power to order separate proceedings.
- **Suggested fix:** read "rule 3.1(2)(f)".
- **Lean:** `CPR/Part57/Main.lean`: `ApplicationOutcome`
- **Confidence:** high

#### r 57.15(2): "Family Proceedings Rules 1991"
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "except that the provisions of the Family Proceedings Rules 1991 relating to the drawing up and service of orders apply instead of the provisions in Part 40 and Practice Direction 40B."
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): "the provisions of the Family Proceedings Rules 2010 relating to the drawing up and service of orders", with footnote "The relevant parts of the FPR 2010 for the purpose of this section are r 29.11-29.14."
- **History:** Section IV was inserted 2 Dec 2002 by S.I. 2002/2058. The words "Practice Direction 40B" were substituted by S.I. 2009/3390 (6 Apr 2010), and the 1991 reference was never updated. The Family Proceedings Rules 1991 were replaced by the Family Procedure Rules 2010 (S.I. 2010/2955) from 6 Apr 2011. The parallel provisions added later already cite the 2010 Rules: r 57.18(2) (2014) and r 57.26(2) (2019).
- **Issue:** The official text points to revoked rules. justice.gov.uk has updated the text unofficially, but it gives the wrong title: no instrument called "Family Proceedings Rules 2010" exists.
- **Suggested fix:** read "Part 29 of the Family Procedure Rules 2010", as in r 57.26(2).
- **Lean:** `CPR/Part57/OtherSections.lean`: `OrdersRegime`
- **Confidence:** high

#### r 57.17(2): "the Presumption of Death Act 2013 Act"
- **Category:** A1 (trivial)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(2) In this Section, terms used in the Presumption of Death Act 2013 Act have the meaning given by that Act, and—"
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): the same.
- **Issue:** "Act" is printed twice.
- **Suggested fix:** omit the second "Act".
- **Lean:** not modelled (wording only)
- **Confidence:** high

### Part 59

#### r 59.7(1): "rules 12.10 and 12.11" (pre-2022 Part 12 numbering)
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(1) Part 12 applies to [Circuit Commercial claims], except that rules 12.10 and 12.11 apply as modified by paragraphs (2) and (3) of this rule."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): same.
- **History:** Wording as made (S.I. 2001/4015, Sch 3). Part 12 was substituted from 6 Apr 2022 by S.I. 2022/101, Sch 2. The rule on default judgment by application (old r 12.10) is now r 12.11, and the supplementary provisions (old r 12.11) are now r 12.12. Current r 12.10 is "Procedure for obtaining a default judgment for costs only". The consequential update was made in r 58.8(2) (S.I. 2022/783, r 24, 1 Oct 2022) and in r 59.4(3) and r 59.8 (S.I. 2023/788, r 28), but not here.
- **Issue:** Paragraphs (2)–(3) (application needed where no particulars and no acknowledgment; application may be made without notice) are said to modify the costs-only rule and the application rule, instead of the application rule and the supplementary rule.
- **Suggested fix:** read "rules 12.11 and 12.12".
- **Lean:** `CPR/Part59/Main.lean`: `procedure`, `no_particulars_needs_application` (r 59.7(2) read as modifying current r 12.11)
- **Confidence:** high

### Parts 60 and 63

#### r 60.5 and r 63.7(c): "the modification to rule 15.8"
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026 for Part 60 and 13 Dec 2026 for Part 63): r 60.5 "Part 15 (Defence and Reply) applies to TCC claims with the modification to rule 15.8 that the claimant must— (a)file any reply to a defence; and (b)serve it on all other parties, within 21 days after service of the defence." r 63.7 "Part 15 applies with the modification— … (c)to rule 15.8 that the claimant must— (i)file any reply to a defence; and (ii)serve it on all other parties, within 21 days of service of the defence." Compare r 58.10(1) "… with the modification to rule [15.8(a)] that the claimant must—" and r 59.9(1) "… with the modification to rule [15.8(a)] that the claimant must—". r 15.8 now reads "If a claimant files a reply to the defence— (a)the claimant must— (i)file the reply with a directions questionnaire; and (ii)serve the reply on the other parties at the same time as it is filed; and (b)the reply should form one document with any defence to counterclaim, with the defence to counterclaim following the reply, unless the dates on which they are due to be filed differ from one another."
- **justice.gov.uk** (footers "Updated: Monday, 30 January 2017" (Part 60) and "Updated: Sunday, 1 October 2023" (Part 63)): the same ("rule 15.8").
- **History:**
  - Until 30 September 2022 r 15.8 dealt only with the time for filing and serving a reply ("If a claimant files a reply to the defence, the claimant must (a) file the reply with a directions questionnaire; and (b) serve the reply on the other parties at the same time as it is filed."), so a modification of "rule 15.8" as a whole replaced only the timing.
  - Part 15 was substituted by S.I. 2022/783 r 1(1) and Sch 1 (1.10.2022). The timing became r 15.8(a), and r 15.8(b) added the requirement that the reply and any defence to counterclaim form one document.
  - S.I. 2023/105 (6.4.2023), as made: r 31(2) "In rule 58.10(1), for “15.8” substitute “15.8(a)”" and r 32 "In rule 59.9(1), for “15.8” substitute “15.8(a)”". It made no corresponding change to r 60.5 (Part 60 as inserted by S.I. 2001/4015, Sch 4) or r 63.7(c) (Part 63 as substituted by S.I. 2009/2092, Sch 1); neither rule carries an amendment annotation.
- **Issue:** In the Technology and Construction Court and the Patents Court the modification still attaches to the whole of r 15.8. Read literally, the 21-day requirement replaces both paragraphs, so r 15.8(b) (one document with any defence to counterclaim) may not apply there, while it does apply in the Commercial Court and the Circuit Commercial Court. Because S.I. 2023/105 amended only rr 58.10 and 59.9, the difference was probably not intended.
- **Suggested fix:** in r 60.5 and in r 63.7(c), for "rule 15.8" read "rule 15.8(a)".
- **Lean:** `CPR/Part60/Main.lean`: `replyLastDay`, `Reply.inTime` (r 60.5 modelled as replacing the r 15.8(a) timing); `CPR/Part63/Main.lean`: `patentsReplyInTime`
- **Confidence:** high that the reference is out of step with rr 58.10 and 59.9; medium on its effect, which depends on how far a "modification to rule 15.8" displaces r 15.8(b).

### Part 61

#### r 61.4(6): "A collision statement case must—"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(6) A collision statement case must— (a)be in a form set out in Practice Direction 61 (b)contain the matters set out in Practice Direction 61; and…"
- **justice.gov.uk** (footer "Updated: Wednesday, 12 April 2023"): "(6) A collision statement of case must— (a) be in a form set out in Practice Direction 61 (b) contain…"
- **History:** Paragraph (6) substituted from 6 Apr 2023 by S.I. 2023/105, r 33(3)(b). Both slips are in the S.I. as made.
- **Issue:** "of" is missing from the defined term "collision statement of case" (used correctly in (5), (6A), (6B), (8) and r 61.9(2)). Sub-paragraph (a) also lacks its closing ";". justice.gov.uk has silently corrected the first slip.
- **Suggested fix:** read "A collision statement of case must—" and add ";" at the end of (a).
- **Lean:** `CPR/Part61/Main.lean` (module docstring)
- **Confidence:** high

#### r 61.1(2)(bb): "s.91(1) of the Act" with no Act defined
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(bb)"the Admiralty Registrar" means the holder of the office of this name listed in column 1 of Part II of Schedule 2 to the Senior Courts Act 1981 or any person who is authorised to exercise the powers of this office in accordance with s.91(1) of the Act;"
- **justice.gov.uk** (footer "Updated: Wednesday, 12 April 2023"): same.
- **History:** Inserted 6 Apr 2019 by S.I. 2019/342, r 10(a). As made, a footnote explains that s 91(1) is of the 1981 Act.
- **Issue:** Part 61 does not define "the Act". The intended Act (the Senior Courts Act 1981) has to be inferred from the earlier words of the same sub-paragraph.
- **Suggested fix:** read "section 91(1) of that Act".
- **Lean:** none
- **Confidence:** medium (the meaning is clear in context; this is a drafting tidy-up)

### Part 62

#### r 62.16(5): "jursidiction"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(5) An order giving permission to serve an arbitration claim form out of the jursidiction must specify the period…"
- **justice.gov.uk** (footer "Updated: Saturday, 1 October 2022"): "…out of the jurisdiction must specify…"
- **History:** The misspelling is in S.I. 2001/4015, Sch 6, as made.
- **Issue:** Spelling slip.
- **Suggested fix:** read "jurisdiction".
- **Lean:** `CPR/Part62/Main.lean` (module docstring)
- **Confidence:** high

### Part 64

#### r 64.5(2), r 64.6: Charities Act 1993 s 33 and "the Charity Commissioners"
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): r 64.5(2) "(a)"the Act" means the Charities Act 1993; (b)"charity proceedings" has the same meaning as in section 33(8) of the Act; and (c)"the Commissioners" means the Charity Commissioners for England and Wales." r 64.6(1) "An application to the High Court under section 33(5) of the Act…"
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): same.
- **History:** Section II as made (S.I. 2002/2058). The Charities Act 1993 was repealed and consolidated by the Charities Act 2011 (Sch 10, from 14 Mar 2012). Section 33 is now s 115, and "charity proceedings" is defined in s 115(8). Section 115(5) now gives leave to "one of the judges of the High Court attached to the Business and Property Division" (S.I. 2026/723, from 1 Oct 2026). The Charity Commissioners were replaced by the Charity Commission (Charities Act 2006, s 6; now Charities Act 2011, s 13).
- **Issue:** Section II of Part 64 refers to a repealed Act and an abolished body. It still works through the Interpretation Act 1978 and the transitional provisions, but r 64.6(3)–(5) require "the Commissioners" to be made defendants and to file reasons, and no body of that name exists.
- **Suggested fix:** read "the Charities Act 2011", "section 115(8)", "section 115(5)", and "the Charity Commission for England and Wales" (with "the Commission" for "the Commissioners" throughout r 64.6).
- **Lean:** `CPR/Part64/Main.lean`: r 64.5(2) note and `CharityApplication` (module docstring)
- **Confidence:** high

### Part 65

#### r 65.28(2): "(a)(i) or (ii)" and the note about "the property"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(2) If the application is commenced at a County Court hearing centre which does not serve the address where— (a)the defendant resides or carries on business; or (b)the claimant resides or carries on business, the claim will be … sent to the hearing centre serving the address at (a)(i) or (ii), as appropriate." The note then reads: "(Practice Direction 65 makes further provision in respect of claims which are not commenced at the County Court hearing centre which serves the address where the property is situated.)"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): same.
- **History:** Inserted 22 Apr 2014 by S.I. 2014/407, r 28(e)(iv). Both slips are in the S.I. as made. The wording follows r 65.43(2A), whose limbs really are (b)(i) and (ii), and the r 65.14(1) note on demotion claims, which concern property.
- **Issue:** Paragraph (2) has limbs (a) and (b), not (a)(i) and (ii). A harassment claim under s 3 of the 1997 Act concerns no property, so the note's test does not fit. The paragraph also says "the application" for what is a "claim".
- **Suggested fix:** read "the address at (a) or (b)". In the note, read "…which serves the address where the defendant or the claimant resides or carries on business."
- **Lean:** `CPR/Part65/Main.lean`: `mustSendOn`
- **Confidence:** high

#### r 65.42(2)(a): stray closing quotation mark
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(a)"the 2009 Act" means the Policing and Crime Act 2009"; and"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "(a) 'the 2009 Act' means the Policing and Crime Act 200921; and" (no stray quote; the "21" is a footnote number).
- **History:** Paragraph (2) substituted 1 Oct 2014 by S.I. 2014/2044, r 11(c)(ii). The stray mark is in the S.I. as made.
- **Issue:** Typographical slip. (Sub-paragraph (b) also spells the 2014 Act "Anti-Social" where its short title is "Anti-social". So do r 65.1(i) and r 65.50(2), inserted by S.I. 2026/817, while r 65.50(1) and the Section IX heading have "Anti-social". justice.gov.uk has the same spellings.)
- **Suggested fix:** delete the closing quotation mark after "2009", and read "Anti-social" in (b).
- **Lean:** none
- **Confidence:** high

#### Sections IV and VI: procedure for orders whose statutory basis has been repealed
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): r 65.21(1) "This Section applies to applications in proceedings in [the County Court] under sub-sections (2), (3) or (3B) of section 1B of the Crime and Disorder Act 1998…". r 65.31(1) "…under sub-sections (2), (3) or (5) of section 4 of the Violent Crime Reduction Act 2006…".
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): same.
- **History:** Crime and Disorder Act 1998 ss 1–1K (anti-social behaviour orders) were repealed by the Anti-social Behaviour, Crime and Policing Act 2014, s 185(1), Sch 11 para 24(a) (S.I. 2014/2590). Violent Crime Reduction Act 2006 ss 1–7 (drinking banning orders) were repealed by Sch 11 para 44(a) (20 Oct 2014 for specified purposes, 23 Mar 2015 otherwise). Both repeals were subject to the savings in the 2014 Act. legislation.gov.uk shows the sections as repealed. S.I. 2018/975 removed Section I (Housing Act 1996 injunctions, likewise replaced by the 2014 Act) but kept Sections IV and VI.
- **Issue:** Sections IV (rr 65.21–65.26) and VI (rr 65.31–65.36) give procedure for applications that can no longer be made, except under the transitional savings, which were time-limited.
- **Suggested fix:** the Committee may wish to consider omitting Sections IV and VI (and the matching entries in r 65.1), as was done for Section I in 2018.
- **Lean:** none
- **Confidence:** medium (whether any saved applications can still arise was not checked in detail)

### Part 66

#### r 66.7(1)(c): "RSC Order 45"
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(1) None of the following orders— … (c)an order for the appointment of a sequestrator under RSC Order 45, may be made or have effect in respect of any money due from the Crown."
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): same.
- **History:** RSC Order 45 (Sch 1) was omitted 6 Apr 2014 by S.I. 2014/407, r 37(b). Writs of sequestration are now governed by Part 83 (rr 83.2(3)(g), 83.14A) and Part 81. r 66.6(1)(a) was updated to refer to "Parts 69 to 73, 81, 83, 84 and 89", but r 66.7(1)(c) was not.
- **Issue:** The paragraph refers to a revoked Order. Read literally, the bar on sequestration of money due from the Crown now attaches to nothing.
- **Suggested fix:** read "(c) a writ of sequestration or an order for the appointment of a sequestrator under Part 81 or Part 83,".
- **Lean:** `CPR/Part66/Main.lean`: r 66.7(1) orders (constructor `sequestrator`, docstring "RSC Order 45")
- **Confidence:** high

### Part 67

#### r 67.3(1), note: "transfer the proceedings to another County Court"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(Rule 30.2 makes provision for [the County Court] to transfer the proceedings to another [County Court] for detailed assessment of costs)"
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): "(Rule 30.2 makes provision for the County Court to transfer the proceedings to another county court for detailed assessment of costs)"
- **History:** The original note read "…for any county court to transfer the proceedings to another county court…". S.I. 2014/407 (22 Apr 2014) changed "any county court" to "the County Court" (r 29(a)(ii)), and its general substitution (r 4(a)) changed "county court" to "County Court".
- **Issue:** Since 2014 there is a single County Court, so "another County Court" is meaningless. r 30.2 now deals with transfer between County Court hearing centres.
- **Suggested fix:** read "…for the County Court to transfer the proceedings to another County Court hearing centre…".
- **Lean:** none
- **Confidence:** high

#### r 67.3(2), note: "the Costs Practice Direction"
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(A model form of claim form is annexed to the Costs Practice Direction)"
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): same.
- **History:** The Costs Practice Direction was replaced by Practice Directions 44–48 from 1 Apr 2013. The note in r 67.1 was updated for that change by S.I. 2013/1974, r 27(a), to "Section II of Part 46 and paragraphs 6.4 to 6.19 of Practice Direction 46", but this note was not.
- **Issue:** The note points to a practice direction that no longer exists.
- **Suggested fix:** update the note to the current location of any model form (or delete it).
- **Lean:** none
- **Confidence:** high (that the reference is stale); medium on what should replace it (PDs are out of scope)

### Part 68

#### r 68.2(3): stray ")"
- **Category:** A1 (trivial)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(3) ) If the court is considering under section 6A(2)(a) of the Act whether to make a reference under section 6A(1), it must invite the parties to the proceedings to make representations."
- **justice.gov.uk** (footer "Updated: Tuesday, 1 October 2024"): the same.
- **Issue:** A second closing bracket after the paragraph number.
- **Suggested fix:** omit it.
- **Lean:** not modelled (punctuation only)
- **Confidence:** high

### Part 70

#### r 70.1(2)(ca): "the county court"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "…and in relation to such an award "the court which made the judgment or order" means the county court or the High Court."
- **justice.gov.uk** (footer "Updated: Tuesday, 6 April 2021"): same.
- **History:** Inserted 6 Apr 2021 by S.I. 2021/117, r 16(2), as made.
- **Issue:** The paragraph was inserted seven years after the single County Court was created, but uses the lower-case "county court", which no longer names any court. Everywhere else the Part says "the County Court".
- **Suggested fix:** read "the County Court or the High Court".
- **Lean:** none
- **Confidence:** medium (the meaning is clear; this is a tidy-up)

### Part 71

#### r 71.2(2)(b)(ii): "section 2 of Practice Direction 70"
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(ii)subject to subparagraph (b)(i), if it is to enforce a judgment made in [the [Civil National Business Centre]], it must be issued in accordance with section 2 of Practice Direction 70."
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): same.
- **History:** S.I. 2021/855, r 11 (1 Oct 2021) renamed the reference "Practice Direction 70A" in Part 70 only. The words in (b)(ii) were last amended 14 Aug 2023 (S.I. 2023/788, r 29) without fixing the PD reference. The PD is published as "Practice Direction 70A", alongside a separate PD 70B. As published (page "Updated: Thursday, 10 August 2023") it is divided into "SECTION I – GENERAL" and "SECTION II – ENFORCEMENT PROCEEDINGS IN THE CIVIL NATIONAL BUSINESS CENTRE".
- **Issue:** The reference is to a practice direction by its old number, and to "section 2" where the practice direction numbers its Sections I and II. Section II is plainly meant and still exists.
- **Suggested fix:** read "Section II of Practice Direction 70A".
- **Lean:** `CPR/Part71/Main.lean`: `issueCourt`
- **Confidence:** high

### Part 72

#### r 72.3(1)(b)(ii): "section 2 of Practice Direction 70"
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(ii)subject to subparagraph (b)(i), if it is to enforce a judgment made in [the [Civil National Business Centre]] , it must be issued in accordance with section 2 of Practice Direction 70."
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): same.
- **History:** As for r 71.2(2)(b)(ii). The words in (b)(ii) were last amended 14 Aug 2023 by S.I. 2023/788, r 30.
- **Issue:** Same stale PD number as r 71.2(2)(b)(ii).
- **Suggested fix:** read "Section II of Practice Direction 70A".
- **Lean:** `CPR/Part72/Main.lean` (docstring at the r 72.3 issuing-court type)
- **Confidence:** high

#### r 72.2(2): "an order under paragraph 1"
- **Category:** A1 (trivial)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(2) The court will not make an order under paragraph 1 without first making an order (an “interim third party debt order”) as provided by rule 72.4(2)."
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): the same.
- **Issue:** The paragraph number has no brackets.
- **Suggested fix:** read "paragraph (1)".
- **Lean:** not modelled (wording only)
- **Confidence:** high

### Part 73

#### r 73.1(2)(ea): "a court officer assigned to the county court"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(ea)“legal adviser” means a court officer assigned to the county court who is— (i)a barrister; (ii)a solicitor; or (iii)a Fellow of the Chartered Institute of Legal Executives, who may exercise the jurisdiction of the county court with regard to matters set out in this Part to the extent specified in this Part, with the consent of the relevant Designated Civil Judge, or their nominee;"
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): same.
- **History:** Inserted 30 Mar 2020 by S.I. 2020/82 r 9(2)(b). "the county court" (twice) is in the S.I. as made. S.I. 2024/839 r 16 (1 Oct 2024) substituted "relevant Designated Civil Judge" for "Designated Civil Judge for Greater Manchester" and left "county court" unchanged.
- **Issue:** The definition was inserted six years after the single County Court was created, but uses the lower-case "county court" twice. That expression no longer names any court. The rest of Part 73 says "the County Court" (for example r 73.1(2)(c)(i), r 73.3(2) and (3)). This is the same slip as in r 70.1(2)(ca).
- **Suggested fix:** in both places read "the County Court".
- **Lean:** `CPR/Part73/Main.lean`: `LegalAdviser`, `LegalAdviser.qualified`
- **Confidence:** medium (the meaning is clear; this is a tidy-up)

#### r 73.7(2): "judgement"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "a statement of the amount due under the judgement or order including any costs and interest"
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): same ("judgement").
- **History:** r 73.7 as substituted by S.I. 2016/234 (6 Apr 2016).
- **Issue:** Spelling slip. Everywhere else the CPR use "judgment", including the same paragraph ("the judgment creditor").
- **Suggested fix:** read "judgment".
- **Lean:** none (comment only, `CPR/Part73/Main.lean` docstring).
- **Confidence:** high

#### r 73.7(7)(e): stray "on"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "The persons to be served … are— … (e)if the order relates to an interest under a trust, on such of the trustees as the court directs;"
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): same.
- **History:** S.I. 2016/234 (6 Apr 2016).
- **Issue:** The list names "the persons to be served", so "on" in (e) does not fit the grammar. It looks like a survival from an earlier "must be served on …" form.
- **Suggested fix:** delete "on".
- **Lean:** none
- **Confidence:** high

### Part 74

#### r 74.2(1)(f): "any further writ in favour of any such writs"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "and any further writ in favour of any such writs, but does not include a writ of control."
- **justice.gov.uk** (footer "Updated: Wednesday, 14 April 2021"): same.
- **History:** inserted by S.I. 2014/407 r 34(b)(iii) (6 Apr 2014). "In favour of" is the wording of the S.I. as made.
- **Issue:** The same S.I. inserted the same definition of "writ of execution" in r 83.1(2) and r 85.2(1)(s), and both of those say "any further writ in aid of any such writs" (a writ in aid is the term of art). "In favour of" appears to be a slip.
- **Suggested fix:** read "in aid of".
- **Lean:** `CPR/Part74/Main.lean`: `Writ.inAid` (modelled as "a further writ in aid of" one of the other writs, the evident meaning).
- **Confidence:** medium (the meaning is still recoverable)

#### r 74.16(4): "as it applies to judgments registered under section 4 of that Act"
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(4) Rule 74.6 applies to judgments registered under Schedule 7 to the 1982 Act as it applies to judgments registered under section 4 of that Act."
- **justice.gov.uk** (footer "Updated: Wednesday, 14 April 2021"): same.
- **History:** r 74.16 is as inserted with Part 74 by S.I. 2002/2058 (2 Dec 2002); legislation.gov.uk shows no amendment. Section 4 of the Civil Jurisdiction and Judgments Act 1982 ("Enforcement of judgments other than maintenance orders") was omitted from 31 Dec 2020 by S.I. 2019/479 reg 10. S.I. 2019/521 reg 15(5)(a) removed the matching reference from r 74.3(1)(c) ("for “sections 4 and” substitute “section”"), but did not amend r 74.16(4).
- **Issue:** Since 31 December 2020 no judgment is registered under s 4 of the 1982 Act, except in cases saved by the transitional provisions (S.I. 2019/479 regs 92–95; S.I. 2019/521 reg 26, which applies the unamended Part 74 to them). The comparison in r 74.16(4) is therefore with a registration procedure that the current Part no longer provides for. The rule still works, because r 74.6 is not tied to any Act: it governs "An order granting permission to register a judgment". The closing words are surplus.
- **Suggested fix:** read "Rule 74.6 applies to judgments registered under Schedule 7 to the 1982 Act." (or end "as it applies to judgments registered under Section I of this Part").
- **Lean:** `CPR/Part74/Main.lean`: `rulesAppliedToSchedule7`
- **Confidence:** high (low importance: the meaning is clear)

#### r 74.50(1), (3) and (4): "Article 14 certificate" no longer defined
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "74.50.—(1) This rule applies where an Article 14 certificate has been issued in a Member State of the European Union other than the United Kingdom or Denmark. … (3) An application under this rule must include a copy of the Article 14 certificate issued in the other Member State. (4) On an application under this rule, the court must make such orders or give such directions as may be necessary to give effect to the Article 14 certificate." r 74.34 now defines only (c), (e) and (g)–(j); (a), (b), (d) and (f) are shown as omitted.
- **justice.gov.uk** (footer "Updated: Wednesday, 14 April 2021"): same; r 74.34(d) is printed "Omitted".
- **History:** Section VI inserted 11 Jan 2015 by S.I. 2014/3299 r 13(c). As inserted, r 74.34(d) read "“Article 14 certificate” means a certificate issued under Article 14 of the Protection Measures Regulation" (legislation.gov.uk, r 74.34 as at 1 Jan 2020). S.I. 2019/521 reg 15(20), as made: "In rule 74.34, omit sub-paragraphs (a), (b), (d) and (f)" (31 Dec 2020). The same regulation omitted the outgoing-measure rules (rr 74.36–74.45, reg 15(22)) but left rr 74.46–74.50 on incoming measures in force. Regulation (EU) 606/2013 continues in domestic law for incoming measures: S.I. 2019/493 reg 5(10) omitted Article 14(1) and amended Article 14(2) to refer to "the certificate issued in accordance with Article 14(1) of the MRP Regulation", that is, the Regulation as it has effect in EU law (Article 3(5A)).
- **Issue:** S.I. 2019/521 removed the definition of "Article 14 certificate" with the outgoing-measure definitions, but r 74.50 still uses the term three times and still operates. The term is now undefined. The old definition could not simply be restored: in the domestic version of the Regulation, Article 14(1), under which the certificate is issued, is omitted. The meaning is recoverable from Article 14(2) as amended. Separately, r 74.50(1) (like r 74.34(e) and r 74.47(2)) still says "other than the United Kingdom"; S.I. 2019/521 reg 15(3)(b)(ii) removed the same words from r 74.1(4B)(b). They are now surplus.
- **Suggested fix:** in r 74.34, insert "(d) “Article 14 certificate” means a certificate issued in accordance with Article 14(1) of Regulation (EU) No 606/2013 as it has effect in EU law;". Optionally, omit "the United Kingdom or" in rr 74.34(e) and 74.50(1).
- **Lean:** `CPR/Part74/Main.lean`: `VIApplication.article14`, `Article14Application.valid`
- **Confidence:** high that the term is undefined; low practical effect, because Article 14(2) of the Regulation as amended identifies the certificate

### Part 75

#### r 75.9(3)(b): defined term not used
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): r 75.9(3)(b) "certify that there has been no relevant return of the warrant of control;". The definition in r 75.1(2)(b) is "'no relevant return to the warrant' means that—".
- **justice.gov.uk** (footer "Updated: Thursday, 1 October 2026"): same.
- **History:** r 75.9 substituted for rr 75.9–75.11 from 1 Oct 2026 by S.I. 2026/817 r 25(7). The old rr 75.9(b) and 75.10(ii) read "no relevant return to the local authority warrant of control".
- **Issue:** The new rule does not use the defined expression ("return of" for "return to"). The meaning is clear, but the defined term should be used.
- **Suggested fix:** read "no relevant return to the warrant".
- **Lean:** `CPR/Part75/Main.lean`: `WarrantOutcome.noRelevantReturn`, `EnforcementApplication`.
- **Confidence:** high (low importance)

#### r 75.9(3)(d): "the period required before making the application"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(3) In respect of each order for recovery to which an application under paragraph (1) relates, the authority must— … (d)certify that the period required before making the application has expired." r 75.1(2)(d): "“relevant period”, in relation to any particular case, means— (i)the period allowed for serving a statutory declaration or witness statement under any enactment which applies to that case; or (ii)where an enactment permits the court to extend that period, the period as extended;". r 75.7(1)(c): "certifying that the relevant period has elapsed."
- **justice.gov.uk** (footer "Updated: Thursday, 1 October 2026"): same.
- **History:** r 75.9 substituted for rr 75.9–75.11 from 1 Oct 2026 by S.I. 2026/817 r 25(7); the words are in the S.I. as made. The old r 75.9(d) and r 75.10(iv) read "certify that the relevant period has elapsed".
- **Issue:** The new rule does not say which period it means. Neither Part 75 nor Practice Direction 75 (justice.gov.uk, "Updated: Thursday, 1 October 2026") prescribes any period that must pass before an application for a charging order, attachment of earnings order, order to obtain information or third party debt order. The only waiting period in the Part is the defined "relevant period", which the old rules, and r 75.7(1)(c), use for the same certificate. The definition in r 75.1(2)(d) is now used only in r 75.7.
- **Suggested fix:** read "certify that the relevant period has elapsed".
- **Lean:** `CPR/Part75/Main.lean`: `PerOrderCertification` (field `periodExpiredCertified`), `RelevantPeriod.elapsed`
- **Confidence:** medium-high (the new words may have been meant to cover a period other than the relevant period; if so, the rule should say which)

### Part 76

#### r 76.10(2)(b)(ii): "that date must be 7 days from"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(2) The court must immediately— (a)fix a date, time and place for a further hearing … ; and (b)unless the court otherwise directs— (i)in the case of directions given under section 3(2)(c), that date must be no later than 7 days from the date on which the notice of the terms of the control order is delivered to the controlled person in accordance with section 7(8) of the Act; or (ii)in the case of directions given under section 3(6)(b) or (c), that date must be 7 days from the date on which the court’s determination on the reference is made."
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): same.
- **History:** (b) substituted 1 Oct 2009 by S.I. 2009/2092 r 16(a); the words are in the S.I. as made. Section 3(7A) of the Prevention of Terrorism Act 2005 had been inserted by the Counter-Terrorism Act 2008 s 80(3). The 2005 Act was repealed from 15 Dec 2011 by the Terrorism Prevention and Investigation Measures Act 2011 s 1 (with Sch 8).
- **Issue:** (i) sets a latest date ("no later than 7 days"); (ii) omits "no later than", so read literally the further hearing must be fixed for the seventh day exactly. Section 3(7A) of the 2005 Act required the opportunity to make representations "within 7 days" in both cases ((a) for directions under s 3(2)(c), (b) "within 7 days of the court making its determination on the reference"). r 76.5(1)(b) also uses "no later than 7 days". The court can depart from either date ("unless the court otherwise directs"). The point is of low practical importance: Part 76 has not been revoked, but the Act under which its proceedings arise was repealed in 2011, subject to the transitional provisions in Sch 8 to the 2011 Act.
- **Suggested fix:** in (ii) read "that date must be no later than 7 days from". Alternatively, consider whether Part 76 is still needed.
- **Lean:** `CPR/Part76/Main.lean`: `directionsHearingOk` (modelled literally), `s3_6_date_unique`
- **Confidence:** high that the words differ and depart from s 3(7A); low importance

### Parts 76, 79, 80 and 88: notice to the Attorney General

#### r 76.23(2)(a), r 79.18(2)(a), r 80.19(2)(a), r 88.22(2)(a): "does not intend to— (i) oppose …; or (ii) withhold …"
- **Category:** A1 (with A3 effect: the result is ambiguous)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026), r 88.22(2): "Paragraph (1) applies unless— (a)the Secretary of State does not intend to— (i)oppose the application, claim or appeal; or (ii)withhold closed material from a relevant party; or (b)a special advocate has already been appointed …". rr 76.23(2) and 80.19(2) are in the same words. r 79.18(2)(a)(ii) reads "apply for permission to withhold closed material from a party and that party's legal representative".
- **justice.gov.uk:** the same.
- **Issue:** A negative followed by alternatives can be read two ways. Read as "intends neither to oppose nor to withhold", notice to the Attorney General is needed whenever the Secretary of State (or appropriate Minister) intends either. Read limb by limb ("does not intend to oppose", or "does not intend to withhold"), notice is needed only where both are intended. Worked example: the Secretary of State opposes an appeal but has no closed material to withhold. On the first reading the Attorney General must be notified; on the second, not.
- **Suggested fix:** state the test expressly, e.g. "(a) the Secretary of State intends neither to oppose … nor to withhold …" or "(a) the Secretary of State does not intend both to oppose … and to withhold …".
- **Lean:** `CPR/ClosedMaterial.lean`: `AGNoticeFacts.mustNotifyAG` (limb-by-limb reading), `mustNotifyAG_of`
- **Confidence:** high that the words bear both readings; the purpose (a special advocate is needed only where closed material is withheld) favours the limb-by-limb reading

### Part 77

#### r 77.27(2)(a) and r 77.28(3) and (5)(b): "the party"; no connector; "with … with"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026):
  - r 77.27(2): "The function of a special advocate is to represent the interests of the defendant by, for example— (a)making submissions to the court at any hearing from which the party and that party’s legal representative are excluded;"
  - r 77.28(3): "The special advocate may, without directions from the court, communicate about the proceedings with— (a)the court; (b)the claimant; (c)the Attorney General and any persons acting for the Attorney General; (d)any other person, except for the defendant or their legal representative, …"
  - r 77.28(5): "The special advocate may request directions from the court authorising them to communicate with— (a)subject to paragraph (6), the defendant or their legal representative; or (b)with any other person."
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): same in all three places.
- **History:** Section 3 (rr 77.16–77.33) inserted 31 Dec 2025 by S.I. 2025/1229 r 3(3). All three are in the S.I. as made.
- **Issue:**
  - r 77.27(2)(a): "the party" has no antecedent. In Section 3 the claimant and the defendant are the parties (r 77.18), and the special advocate represents the defendant. The words are those of r 79.19(a), where the lead-in supplies the antecedent ("the interests of a party other than the appropriate Minister"). r 77.27(2) has "the defendant" in the lead-in but keeps "the party".
  - r 77.28(3): the list has no "and" or "or" before (d). The equivalent lists in rr 76.25(3), 79.20(3), 80.21(3), 82.11(3) and 88.24(3) all have one ("; or", or in r 79.20(3) "; and").
  - r 77.28(5)(b): "with" appears both in the lead-in and at the start of (b), so the rule reads "communicate with … with any other person".
- **Suggested fix:** in r 77.27(2)(a) read "from which the defendant and their legal representative are excluded"; in r 77.28(3)(c) add "or" at the end; in r 77.28(5)(b) delete "with".
- **Lean:** `CPR/Part77/ReleaseReferrals.lean`: `SAFunction`, `SACommunication.permitted`
- **Confidence:** high (low importance: the meaning is clear in each case)

#### r 77.30(1): "clamant"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "Where the clamant or special advocate fails to comply with a direction of the court, the court may serve on the claimant or the special advocate a notice"
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): "Where the claimant or special advocate fails …" (silently corrected).
- **History:** Section 3 (rr 77.16–77.33) inserted 31 Dec 2025 by S.I. 2025/1229. "Clamant" is in the S.I. as made.
- **Issue:** Typing slip for "claimant".
- **Suggested fix:** read "claimant".
- **Lean:** `CPR/Part77/ReleaseReferrals.lean` (module docstring; modelled as "claimant").
- **Confidence:** high

### Part 79

#### r 79.11(7): "the information sought is— … (b)may be provided"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 10 Dec 2026): "(7) The court may make an order on an application under paragraph (5) where it considers that the information sought is— (a)necessary for the determination of the application to set aside the financial restrictions decision or sanctions decision; and (b)may be provided without disproportionate cost, time or effort."
- **justice.gov.uk** (footer "Updated: Monday, 6 September 2021"): the same.
- **History:** In S.I. 2008/3085 Sch as made (Part 79 in force 4 Dec 2008). S.I. 2019/147 r 3(9)(e) added "or sanctions decision" to (a) (1 Mar 2019) and left the lead-in unchanged.
- **Issue:** The lead-in ends with "is", which fits (a) but not (b): "the information sought is may be provided". r 88.13(7), in the same terms, puts the verb in each limb ("the information sought— (a) is necessary …; and (b) may be provided …").
- **Suggested fix:** omit "is" from the lead-in and begin (a) "is necessary".
- **Lean:** `CPR/Part79/Main.lean`: `FurtherInfoApplication.mayOrder`
- **Confidence:** high (cosmetic)

### Part 80

#### r 80.1(3)(a): "the Terrorism, Prevention and Investigation Measures Act 2011"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "means the Terrorism, Prevention and Investigation Measures Act 2011"
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): "‘the Act’ means the Terrorism, Prevention and Investigation Measures Act 2011;" (the page predates S.I. 2023/1397; see Section 6).
- **History:** In S.I. 2011/2970 Sch as made (Part 80 in force 15 Dec 2011). S.I. 2023/1397 r 6(c)(i)(aa) (20 Dec 2023) substituted "the TPIM Act" for "the Act" and left the comma. The Part 80 title gives the short title correctly, without the comma.
- **Issue:** The short title of the 2011 Act has no comma after "Terrorism".
- **Suggested fix:** read "the Terrorism Prevention and Investigation Measures Act 2011".
- **Lean:** `CPR/Part80/Main.lean` (module docstring)
- **Confidence:** high (cosmetic)

#### r 80.7 and its contents entry: "section 16 of the Act"; "section 53"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): r 80.7 "Rules 80.8 to 80.11 apply to an appeal under section 16 of the Act (appeals relating to a TPIM notice) or section 52 of the National Security Act (appeals relating to a Part 2 notice)." Contents table: "Appeals under section 16 of the TPIM Act or section 53 of the National Security Act | 80.7". Heading over the rule: "Appeals under section 16 of the TPIM Act or section 52 of the National Security Act".
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): the page has none of the S.I. 2023/1397 amendments (see Section 6).
- **History:** S.I. 2023/1397 r 12 (20.12.2023) amended the heading and inserted the National Security Act words. The same instrument replaced the definition of "the Act" in r 80.1(3)(a) with a definition of "the TPIM Act".
- **Issue:** "the Act" in r 80.7 is no longer a defined term. The contents entry cites section 53 where the rule and its heading cite section 52.
- **Suggested fix:** read "section 16 of the TPIM Act" in r 80.7 and "section 52" in the contents entry.
- **Lean:** `CPR/Part80/Main.lean`: `disappliedPart52` (docstring)
- **Confidence:** high

#### r 80.19(3): "may request the Attorney General appoints a special advocate"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(3) Where any proceedings to which this Part applies are pending but no special advocate has been appointed, a relevant party or the Secretary of State may request the Attorney General appoints a special advocate."
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): the same.
- **History:** In S.I. 2011/2970 Sch as made (15 Dec 2011). Unamended.
- **Issue:** The verb does not fit "request": compare r 79.18(3) ("request the Attorney General to appoint a special advocate") and r 82.9(4) ("request that the Attorney General appoint a special advocate").
- **Suggested fix:** read "request the Attorney General to appoint".
- **Lean:** `CPR/ClosedMaterial.lean`: `mayRequestAppointment`
- **Confidence:** high (cosmetic)

### Part 82

#### r 82.14(2): "a hearing for the relevant party"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(2) The court must fix a hearing for the relevant party, the Secretary of State and the special advocate to make oral representations, unless—"
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): the same.
- **History:** In S.I. 2013/1571 Sch as made (Part 82 in force 27 Jun 2013). Unamended.
- **Issue:** Part 82 defines "relevant person" (r 82.1(2)(d), by reference to s 14(1) of the Justice and Security Act 2013) but not "relevant party". The rest of r 82.14 names the relevant person, the Secretary of State and the special advocate: in (2)(d) (consent to a decision without a hearing), (3) (notice of no challenge) and (4) (schedule of issues). In Parts 80 and 88, "relevant party" means a party other than the Secretary of State (r 80.1(3)(h), r 88.1(2)(g)), that is, the party whose interests the special advocate represents. That reading cannot apply here, because r 82.14(5) requires the hearing to take place in the absence of the specially represented party.
- **Suggested fix:** read "the relevant person".
- **Lean:** `CPR/Part82/Main.lean`: `Consideration` (module docstring; the parties to the hearing are read as the relevant person, the Secretary of State and the special advocate)
- **Confidence:** high

#### r 82.23(1A)(b): paragraph ends with a semicolon
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "… as the court considers appropriate ("a draft closed defence"); (1B) A draft closed summary or a draft closed defence—"
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): same.
- **History:** S.I. 2025/893 r 11(2) as made.
- **Issue:** (1A) is a free-standing paragraph, so it should end with a full stop, not a semicolon.
- **Suggested fix:** replace the semicolon with a full stop.
- **Lean:** none
- **Confidence:** high (cosmetic)

### Part 83

#### r 83.14(2)(c): possible lost sequestration limb
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(2) A judgment or order for the delivery of any goods or payment of their assessed value may be enforced by … (a)writ of delivery to recover the goods or their assessed value; (b)by order of the court, writ of specific delivery; (c)proceedings for contempt of court under Part 81;"
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): same, ending "Part 81."
- **History:** S.I. 2020/747 r 16(3) (1 Oct 2020) substituted r 83.14(1)(b), (1)(c) and (2)(c). Before that, (2)(c) read "in a case in which rule 81.20 applies, writ of sequestration". In (1) the S.I. replaced the committal and sequestration limbs with "(b)proceedings for contempt …; (c)where no such proceedings are brought, by a writ of sequestration." In (2) the only sequestration limb became "proceedings for contempt …;", ending with a semicolon and nothing after it. r 83.13(1) follows the (1) pattern.
- **Issue:** The trailing semicolon, and the contrast with rr 83.13(1)(c) and 83.14(1)(c), suggest that a further item ("(d) where no such proceedings are brought, by a writ of sequestration") was intended. As the text stands, the 2020 amendment removed sequestration as a means of enforcing a delivery-or-value judgment. At the least, the semicolon should be a full stop.
- **Suggested fix:** the Committee to confirm whether sequestration was meant to be removed from r 83.14(2). If not, add "(d)where no such proceedings are brought, by a writ of sequestration."; otherwise end (c) with a full stop.
- **Lean:** `CPR/Part83/Writs.lean`: `deliveryMeans` (models the text as written: sequestration only where there is no assessed-value alternative).
- **Confidence:** medium (the policy intent is not known)

#### r 83.7(15): "a warrant of execution"
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(15) Where an order is made by the District Judge suspending a warrant of execution, the debtor may be ordered to pay the costs of the warrant and any fees or expenses incurred before its suspension …"
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): the same.
- **History:** In S.I. 2014/407 as made (6.4.2014). The wording comes from the former CCR Order 25 r 8.
- **Issue:** Since 6 April 2014 the County Court warrant against goods has been the "warrant of control" (r 83.1(2)), and the rest of r 83.7 speaks of "a writ of control or a warrant". "Warrant of execution" is not a term Part 83 defines or otherwise uses for this. Separately, r 83.26(4) reads "the land which is subject of the judgment or order", without "the" before "subject".
- **Suggested fix:** read "suspending a warrant of control".
- **Lean:** `CPR/Part83/Main.lean`: `StayApplication`
- **Confidence:** medium to high

### Part 84

#### r 84.2(a), Section IV heading and r 84.18: "Tribunals Courts and Enforcement Act 2007"; "the 2007 Act"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): r 84.2(a) "“the Act” means the Tribunals Courts and Enforcement Act 2007;". Section IV heading: "Proceedings in relation to certificates under section 64 of the 2007 Act". r 84.18(1): "This rule applies to an application for the issue of a certificate under section 64 of the 2007 Act."
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): the same (with a footnote marker after "2007" in r 84.2(a)).
- **History:** r 84.2(a) is in S.I. 2014/407 Sch as made (6 Apr 2014). Section IV (rr 84.17–84.20) was inserted by S.I. 2014/482 (6 Apr 2014); "the 2007 Act" is in that S.I. as made.
- **Issue:** The short title has a comma after "Tribunals" (r 84.1 and r 85.2(1)(a) give it correctly). Section IV then calls the same Act "the 2007 Act", a term Part 84 does not define; r 84.2(a) defines "the Act".
- **Suggested fix:** in r 84.2(a) read "Tribunals, Courts and Enforcement Act 2007"; in the Section IV heading and r 84.18 (heading and (1)) read "the Act".
- **Lean:** `CPR/Part84/Main.lean` (module docstring)
- **Confidence:** high (cosmetic)

#### r 84.7: "those Regulations-—"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "at times other than those permitted by regulation 22(2), (3) or (4) of those Regulations-—"
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): "… of those Regulations—"
- **History:** S.I. 2014/407 Sch (6 Apr 2014). The stray hyphen is in the S.I. as made.
- **Issue:** Typographical slip: a hyphen before the dash.
- **Suggested fix:** delete the hyphen.
- **Lean:** `CPR/Part84/Main.lean` docstring.
- **Confidence:** high (cosmetic)

#### r 84.8(3)(b) and r 84.11(2)(a): "moved to be disposed of"; "a explanation"
- **Category:** A1 (trivial)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): r 84.8(3)(b) "(b)must be accompanied by evidence demonstrating that if the order is not made, it is likely that goods of the debtor will be moved to be disposed of, in order to avoid the enforcement agent inspecting or removing the goods." r 84.11(2)(a) "(a)a list of the name and address of every other creditor that the enforcement agent has reason to believe has an exercisable enforcement power against the debtor or co-owner and a explanation of why the enforcement agent has such a belief; and"
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): the same.
- **Issue:** rr 84.6(b) and 84.7(b) have "moved or otherwise disposed of". "Moved to be disposed of" in r 84.8(3)(b) is narrower and is probably a slip for the same words. "a explanation" should be "an explanation".
- **Suggested fix:** read "moved or otherwise disposed of"; read "an explanation".
- **Lean:** not modelled (wording only)
- **Confidence:** high ("a explanation"); medium ("moved to be disposed of")

#### r 84.14(2)(b): "the disbursements to which the application relate"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(b)evidence that the disbursements to which the application relate are necessary for effective enforcement of the sum to be recovered, having regard to all the circumstances including—"
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): the same.
- **History:** In S.I. 2014/407 Sch as made (6 Apr 2014). Unamended.
- **Issue:** Agreement slip: the subject of "relate" is "the application".
- **Suggested fix:** read "relates".
- **Lean:** `CPR/Part84/Rest.lean`: `ExceptionalDisbursementsApplication.compliant`
- **Confidence:** high (cosmetic)

#### r 84.16(3): items (a)–(e) joined by "or"
- **Category:** A1 (with A3 effect: read literally, the amount in dispute need not be evidenced)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(3) The application must be accompanied by— (a)evidence of the amount of fees or disbursements in dispute; (b)evidence that the fees or disbursements in dispute were not applicable, as the debt had been settled before the stage where it would have been necessary to incur those fees or expenses; (c)evidence that … regulation 11 of the Fees Regulations should have been applied; (d)evidence that the fee due and any disbursements for the enforcement stage, first enforcement stage, or first and second enforcement stage, as appropriate, are not recoverable under regulation 12 of the Fees Regulations; or (e)where the dispute concerns the amount of the percentage fee, calculated in accordance with regulation 7 of the Fees Regulations, evidence of the amount of the sum to be recovered."
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): the same.
- **History:** In S.I. 2014/407 Sch as made (6 Apr 2014). Unamended.
- **Issue:** The five items are joined by "or", so read literally an application accompanied by any one of them complies. Item (a), evidence of the amount in dispute, is needed whatever the ground of dispute: the court is asked under reg 16 of the Taking Control of Goods (Fees) Regulations 2014 to determine "the amount recoverable". Items (b)–(e) are alternative grounds (debt settled before the stage; reg 11, several enforcement powers; reg 12, vulnerable debtor; reg 7, percentage fee). Worked example: an application under item (b) alone, with no evidence of the sum in dispute, complies with r 84.16(3) as written. Separately, (b) speaks of "fees or expenses" where the rest of the rule says "fees or disbursements".
- **Suggested fix:** "(3) The application must be accompanied by— (a) evidence of the amount of fees or disbursements in dispute; and (b) such of the following as is relevant— (i) …", with the present (b)–(e) as (i)–(iv) joined by "or"; in present (b) read "fees or disbursements".
- **Lean:** `CPR/Part84/Rest.lean`: `FeeAssessmentEvidence.sufficient` (requires (a) and at least one of (b)–(e))
- **Confidence:** medium (the literal reading may not be the one a court would adopt; the structure, not the intent, is in question)

#### r 84.20(3): copy of a complaint "sent to the applicant"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(3) A copy of the complaint must be sent to the applicant at least 14 days before the hearing, and the applicant may respond both in writing and at the hearing."
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): the same.
- **History:** In S.I. 2014/482 Sch as made (Section IV of Part 84 in force 6 Apr 2014). The words follow r 84.18(5), which deals with an application for a certificate.
- **Issue:** r 84.17(b) gives "applicant" the meaning in reg 2 of the Certification of Enforcement Agents Regulations 2014: "a person applying for a certificate to be issued under section 64 of the Act". A complaint under reg 9(1) is made against a "certificated person" ("a person to whom a certificate has been issued"), and reg 9(4) requires that the certificated person be given a copy of the complaint and an opportunity to respond in writing before the judge considers it. r 84.20(4) and (5) also refer to "the certificated person". Read literally, r 84.20(3) sends the copy to, and gives the right to respond to, a person who has no part in the complaint.
- **Suggested fix:** read "the certificated person" in both places in r 84.20(3).
- **Lean:** `CPR/Part84/Rest.lean`: `Complaint` (field `copySentOn` is read as the copy sent to the certificated person), `Complaint.copyInTime`
- **Confidence:** high

### Part 85

#### r 85.9(2): time runs from a notice the debtor never receives
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(2) The debtor must make an application within 7 days of receiving the notice under rule 85.8(3)"
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): same.
- **History:** Part 85 inserted 6 Apr 2014 by S.I. 2014/407; unamended.
- **Issue:** The r 85.8(3) notice is given by the creditor and other claimants "to the enforcement agent or relevant enforcement officer", not to the debtor. The debtor learns that the claim is disputed only from the agent's or officer's notification under r 85.8(4) ("must notify the debtor in writing within 3 days of receiving the notice in paragraph (3)"). Read literally, the debtor's 7 days never start.
- **Suggested fix:** read "within 7 days of receiving notification under rule 85.8(4)".
- **Lean:** `CPR/Part85/Main.lean`: `exemptApplicationInTime` (Modelling choice: time runs from receipt of the r 85.8(4) notification).
- **Confidence:** high

#### r 85.2(1)(u): two items numbered "(vi)"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(v)"interest"; (vi)"money"; (vi)"premises"; (vii)"securities"."
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): same.
- **History:** S.I. 2014/407 (6 Apr 2014).
- **Issue:** Duplicated numbering.
- **Suggested fix:** renumber "premises" as (vii) and "securities" as (viii).
- **Lean:** `CPR/Part85/Main.lean` docstring.
- **Confidence:** high

#### r 85.8(5): "a claim to controlled goods or to executed goods" in the rule on exempt goods
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(5) A creditor who gives notice in accordance with paragraph (3) admitting a claim to controlled goods or to executed goods is not liable to the enforcement agent or officer for any fees and expenses incurred by the enforcement agent or officer after receipt of that notice by the enforcement agent or officer."
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): the same.
- **History:** In S.I. 2014/407 as made. The wording matches r 85.4(4), which deals with claims to controlled goods and executed goods.
- **Issue:** r 85.8 is about a debtor's claim that goods are exempt. The notice under r 85.8(3) says "whether the claim to exempt goods is admitted or disputed". Paragraph (5) should refer to that claim.
- **Suggested fix:** read "admitting a claim to exempt goods".
- **Lean:** `CPR/Part85/Main.lean`: `creditorLiableForFee`
- **Confidence:** medium to high

### Part 86

#### r 86.2(5): "persons who … asserts"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "on all other persons who, so far as they are aware, asserts a claim to the subject matter of the stakeholder application."
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): same.
- **History:** S.I. 2014/407 (6 Apr 2014).
- **Issue:** Agreement slip: "persons who … assert". Also cosmetic: the r 86.3 heading "Powers of court hearing a stakeholder application" differs from its contents entry "Powers of the court hearing …".
- **Suggested fix:** read "assert".
- **Lean:** `CPR/Part86/Main.lean` docstring.
- **Confidence:** high

### Part 87

#### r 87.1: first paragraph not numbered
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "87.1 This Part contains rules about applications to the court as follows — (a)… (b)… (2) In Sections 2 and 3—"
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): same, apart from "Sections II and III".
- **History:** S.I. 2014/3299 Sch 2 (6 Apr 2015). The text is the same as made.
- **Issue:** The rule has a paragraph (2) but no "(1)".
- **Suggested fix:** number the opening words "(1)".
- **Lean:** none
- **Confidence:** high (cosmetic)


### Part 88

#### r 88.20(1)(c): unclosed bracket
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(c)a hearing under rule 88.28(2) (consideration of the Secretary of State’s objection or application."
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): the same.
- **History:** In S.I. 2015/406 Sch as made (Part 88 in force 27 Feb 2015). Unamended.
- **Issue:** The bracket opened before "consideration" is not closed.
- **Suggested fix:** read "(consideration of the Secretary of State’s objection or application)."
- **Lean:** `CPR/Part88/Main.lean`: `mustBeDeterminedAtHearing`
- **Confidence:** high (cosmetic)

#### r 88.28(6)–(8): "sensitive material"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(6) Where the court gives permission to the Secretary of State to withhold sensitive material, the court must— …"; (7) and (8) also say "sensitive material".
- **justice.gov.uk:** the same.
- **History:** In S.I. 2015/406 as made. S.I. 2015/877 r 9(d) amended r 88.28(1), (3) and (6)(a) but left "sensitive material".
- **Issue:** Part 88 defines and elsewhere uses "closed material" (r 88.1(2)(b)). "Sensitive material" is the term of Part 82 (Justice and Security Act 2013) and is not defined for Part 88.
- **Suggested fix:** read "closed material".
- **Lean:** `CPR/ClosedMaterial.lean`: `permissionToWithhold` (read as closed material)
- **Confidence:** high

#### r 88.32(5) and the contents entry for r 88.32: "the Secretary of State or relevant person"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): contents table "Application by the Secretary of State or relevant person for reconsideration of decision"; r 88.32(5): "… before the time for the Secretary of State or relevant person to make an application under paragraph (2) has expired." The heading over the rule itself reads "Application by the Secretary of State for reconsideration of decision".
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): the same.
- **History:** In S.I. 2015/406 as made (27 Feb 2015). S.I. 2015/877 r 9 (17 Apr 2015) replaced "relevant person" in rr 88.24(2), 88.28(3)(a) and 88.28(6)(a) but not here.
- **Issue:** Part 88 has no "relevant person"; that is a Part 82 term. Only the Secretary of State may apply under r 88.32(2).
- **Suggested fix:** omit "or relevant person" in both places.
- **Lean:** `CPR/ClosedMaterial.lean`: `reconsiderationInTime`
- **Confidence:** high

### Part 89

#### r 89.2: second limb not lettered
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "89.2. If requested to do so by any person having a judgment or order against a debtor, the court officer must – (a)cause a search to be made in the court records to determine whether there is an attachment of earnings order in force in relation to that debtor; and issue a certificate of the result of the search."
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): the same.
- **History:** In S.I. 2016/234 Sch 2 as made (Part 89 in force 6 Apr 2016). The rule replaced CCR Order 27 r 2(3).
- **Issue:** The rule has a sub-paragraph (a) and no (b). The words "issue a certificate of the result of the search" stand as an unlettered line after "and".
- **Suggested fix:** letter the second limb "(b)".
- **Lean:** `CPR/Part89/Main.lean`: `SearchRequest`
- **Confidence:** high (cosmetic)

#### r 89.5(5): "(a) …; or (b) …; and (c) …"
- **Category:** A1 (with A3 effect: the condition bears two readings)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(5) No proceedings may be brought for an alleged offence under section 23(2)(c) or (f) of the 1971 Act in relation to the requirement to reply, unless— (a)the notice of application and reply form have been served personally on the debtor; or (b)the court is satisfied that the notice and reply form came to the debtor’s knowledge in sufficient time for the debtor to comply with the requirement; and (c)by the end of the time for filing the reply, the debtor has not paid to the creditor the money remaining due under the judgment or order."
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): the same.
- **History:** In S.I. 2016/234 Sch 2 as made (6 Apr 2016). The rule replaced CCR Order 27 r 5(2) and (2A). As in force on 5 Apr 2016 (legislation.gov.uk point-in-time text of Schedule 2), the proviso to r 5(2) barred proceedings unless the documents "have been served on the debtor personally or the court is satisfied that they came to the debtor’s knowledge in sufficient time … to comply with the requirement", and r 5(2A) provided that nothing in r 5(2) required a reply if the debtor paid the money remaining due within the period for replying.
- **Issue:** Three conditions joined by "or" and then "and" can be read as "((a) or (b)) and (c)" or as "(a), or ((b) and (c))". Worked example: the debtor is served personally, pays the whole sum within the 8 days, and files no reply. On the first reading no proceedings may be brought; on the second, personal service alone is enough and the debtor may be prosecuted under s 23(2)(c) of the Attachment of Earnings Act 1971 for failing to reply. The first reading matches the former CCR Order 27 r 5(2A), under which payment within the period removed the need to reply. The point matters more because r 89.5(3) now requires a reply in every case, with no exception for payment.
- **Suggested fix:** "unless— (a) either— (i) the notice of application and reply form have been served personally on the debtor; or (ii) the court is satisfied …; and (b) by the end of the time for filing the reply, the debtor has not paid …".
- **Lean:** `CPR/Part89/Main.lean`: `mayProsecuteForReply` (reads the condition as "((a) or (b)) and (c)"), `paid_debtor_not_prosecuted`
- **Confidence:** high that the words bear both readings; the predecessor rule favours "((a) or (b)) and (c)"

## 3. For the Rule Committee: contents tables that no longer match the rules

Each Part opens with a table of contents, and that table is part of the instrument. When rules were inserted, renamed or revoked, the amending instruments often did not update the table. In every case checked, the instrument as made left the table alone. These gaps are therefore in the official text, not editorial slips by legislation.gov.uk, and correcting them would need an amending instrument. They are low priority but numerous, so they are grouped here. Where legislation.gov.uk itself is at fault, the entry is marked A4.

### Part 3

#### Contents of Part 3: no entries for rr 3.6A and 3.15A
- **Category:** A1 (minor; contents table)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): the table goes from "Setting aside judgment entered after striking out | Rule 3.6" to "Sanctions for non-payment of certain fees by the claimant | Rule 3.7", and from "Costs management orders | Rule 3.15" to "Costs management conferences | Rule 3.16".
- **justice.gov.uk** (footer "Updated: Tuesday, 5 September 2023"): lists "Revision and variation of costs budgets on account of significant developments ('variation costs') | Rule 3.15A" (but not r 3.6A).
- **History:** r 3.6A was inserted by S.I. 2014/407 r 6(e) and r 3.15A by S.I. 2020/747 r 4(4). Neither instrument amends the contents table (S.I. 2020/747 r 4 was checked as made; it also says "After rule 3.15A insert", which should read "After rule 3.15").
- **Issue:** The official contents table leaves out two rules that are in force.
- **Suggested fix:** insert table entries for rr 3.6A and 3.15A.
- **Lean:** n/a
- **Confidence:** high for r 3.15A; medium for r 3.6A (no annotation shows a table entry; the inserting S.I. was not opened)

### Part 7

#### Contents of Part 7: no entries for rr 7.2A, 7.11 and 7.12
- **Category:** A1 (minor; contents table)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): the table ends "Production Centre for claims | Rule 7.10" and has no r 7.2A entry. The body contains r 7.2A (S.I. 2006/1689), r 7.11 ("Human Rights") and r 7.12 ("Electronic issue of claims", S.I. 2003/3361).
- **justice.gov.uk** (footer "Updated: Monday, 11 March 2024"): lists "Human Rights | Rule 7.11" and "Electronic issue of claims | Rule 7.12" (not r 7.2A).
- **History:** no annotation records a table entry for these rules. Compare the r 7.1A/7.1B entries, which S.I. 2020/747 r 5(1) did insert.
- **Issue:** The official contents table is incomplete.
- **Suggested fix:** insert table entries for rr 7.2A, 7.11 and 7.12.
- **Lean:** n/a
- **Confidence:** medium (the inserting instruments were not opened)

### Part 8

#### Contents of Part 8: no entry for r 8.2A
- **Category:** A1 (minor; contents table)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): the table goes from "Contents of the claim form | Rule 8.2" to "Acknowledgment of service | Rule 8.3". The body has r 8.2A ("A practice direction may set out the circumstances in which a claim form may be issued under this Part without naming a defendant").
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): lists "Issue of claim form without naming defendants | Rule 8.2A".
- **Issue:** The official contents table is incomplete.
- **Suggested fix:** insert a table entry for r 8.2A.
- **Lean:** n/a
- **Confidence:** medium

#### Contents of Part 8: entries for rr 8.1 and 8.8 differ from the rule headings
- **Category:** A1 (trivial; contents table)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): contents "Types of claim in which Part 8 procedure may be followed | Rule 8.1"; heading over the rule "Types of claim in which the Part 8 procedure is used". Contents "Procedure where defendant objects to use of Part 8 procedure | Rule 8.8".
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): contents "Types of claim in which Part 8 procedure is used" and "Procedure where defendant objects to use of the Part 8 procedure".
- **Issue:** The contents entry for r 8.1 keeps the heading the rule had before it was substituted.
- **Suggested fix:** bring the contents entries into line with the rule headings.
- **Lean:** n/a
- **Confidence:** high

### Part 13

#### Contents of Part 13: entry for revoked r 13.5
- **Category:** A1 (trivial; contents table)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "Claimant's duty to apply to set aside judgment | Rule 13.5". The body shows r 13.5 as revoked.
- **History:** r 13.5 revoked by S.I. 2004/1306 r 21(a) (30.6.2004). The contents entry was not removed.
- **Issue:** The contents table lists a rule revoked in 2004.
- **Suggested fix:** omit the entry.
- **Lean:** n/a
- **Confidence:** high

### Part 29

#### Contents table: headings not updated for rr 29.6, 29.8
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026):
  - The contents table reads "Listing questionnaire | Rule 29.6", but the body heading is "Pre-trial check list (listing questionnaire)".
  - The contents table reads "Setting a trial timetable and fixing or confirming the trial date or week | Rule 29.8", but in the body heading "fixing or" is omitted.
- **History:**
  - r 29.6 was substituted by S.I. 2002/2058 r 10 (2.12.2002).
  - The words in the r 29.8 heading were omitted by S.I. 2013/1974 r 12 (1.10.2013).
  - legislation.gov.uk records no amendment to the Part 29 contents table.
- **Issue:** The contents table still shows the pre-2002 and pre-2013 headings. (The r 29.9 entry "Conduct of the trial" against the body "Conduct of trial" is trivial.)
- **Suggested fix:** update the contents entries to match the body headings.
- **Lean:** `CPR/Part29/Main.lean`, `## Source check`.
- **Confidence:** high (no table annotation on legislation.gov.uk)

### Part 30

#### Contents table: r 30.8 still listed as "Certiorari or prohibition"
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): the contents table reads "Certiorari or prohibition | Rule 30.8". The body heading is "Transfer of competition law claims".
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): "Transfer of competition law claims | Rule 30.8". This is an editorial correction by the publisher.
- **History:**
  - The original r 30.8 (certiorari or prohibition) was revoked by S.I. 2000/2092 r 14.
  - A new r 30.8 was substituted by S.I. 2004/1306 r 5 (1.6.2004).
  - Both instruments were checked as made: neither amends the Part 30 contents table. legislation.gov.uk shows only the S.I. 2014/407 amendment to the r 30.2 entry.
- **Issue:** The official contents table still names a rule revoked in 2000. legislation.gov.uk is reproducing the text faithfully.
- **Suggested fix:** in the contents table, for "Certiorari or prohibition" substitute "Transfer of competition law claims".
- **Lean:** `CPR/Part30/Main.lean`, `## Source check`.
- **Confidence:** high

### Part 31

#### Contents table: r 31.5 heading stale; r 31.23 missing
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026):
  - The contents table reads "Disclosure limited to standard disclosure | Rule 31.5", but the body heading is "Disclosure F10..." (words omitted).
  - The table ends at "Subsequent use of disclosed documents and completed Electronic Documents Questionnaires | Rule 31.22". It has no entry for r 31.23.
- **justice.gov.uk:** lists "False disclosure statements | Rule 31.23" (editorial).
- **History:**
  - The words in the r 31.5 heading were omitted by S.I. 2013/1974 r 13 (1.10.2013).
  - r 31.23 was inserted by S.I. 2000/221 r 16 (2.5.2000). Neither instrument amends the table; legislation.gov.uk annotates only the r 31.12A and r 31.22 table entries.
  - Trivially, the CPR as made headed r 31.8 "…in party’s control" in the body but "…in a party’s control" in the table.
- **Suggested fix:** update the r 31.5 entry; insert "False disclosure statements | Rule 31.23".
- **Lean:** n/a
- **Confidence:** high

### Part 32

#### Contents table: r 32.20 missing
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): the table ends "Notice to admit or produce documents | Rule 32.19". The body contains r 32.20, "Notarial acts and instruments".
- **justice.gov.uk** (footer "Updated: Wednesday, 14 April 2021"): lists "Notarial acts and instruments | Rule 32.20" (editorial).
- **History:** r 32.20 inserted by S.I. 2005/2292 r 36 (1.10.2005). No amendment to the table is recorded.
- **Suggested fix:** insert the entry. (Trivially, the r 32.16 entry says "Form of affidavit" where the body says "Form of affidavits".)
- **Lean:** n/a
- **Confidence:** high

### Part 33

#### Contents table: r 33.9 missing
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): the table ends "Evidence of consent of trustee to act | Rule 33.8". The body contains r 33.9, "Human Rights".
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): lists "Human Rights | Rule 33.9" (editorial).
- **History:** r 33.9 inserted by S.I. 2000/2092 r 15 (2.10.2000). Checked as made: the instrument does not amend the Part 33 table.
- **Issue:** The official contents table has never listed r 33.9. legislation.gov.uk reproduces the text faithfully.
- **Suggested fix:** insert "Human Rights | Rule 33.9".
- **Lean:** `CPR/Part33/Main.lean`, `## Source check`.
- **Confidence:** high

### Part 34

#### Contents table: Section structure and r 34.13A not shown
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026):
  - The table has "Scope of this Part | Rule 34.1", but the body heading is "Scope of this Section".
  - The table has "Interpretation | Rule 34.16", but the body heading is "Scope and interpretation".
  - The table has no entry for r 34.13A ("Letter of request – Proceeds of Crime Act 2002").
- **History:**
  - r 34.1 was restructured by S.I. 2002/2058.
  - r 34.16 was substituted by S.I. 2003/2113 r 8.
  - r 34.13A was inserted by S.I. 2003/3361 r 6 (1.2.2004).
  - legislation.gov.uk records table amendments only for r 34.7A, the Section headings (2002) and the omitted Section III.
- **Suggested fix:** update the r 34.1 and r 34.16 entries; insert the r 34.13A entry.
- **Lean:** n/a
- **Confidence:** high

### Part 40

#### Contents table: r 40.20 (Section III, declaratory judgments) missing
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 12 Dec 2026): the table (substituted by S.I. 2000/221 Sch. 4) ends "Party may object to report | Rule 40.19". The body contains "III DECLARATORY JUDGMENTS … 40.20 The court may make binding declarations whether or not any other remedy is claimed."
- **justice.gov.uk:** lists "Declaratory Judgments | Rule 40.20" (editorial).
- **History:** Section III inserted by S.I. 2001/256 r 13 (26.3.2001). S.I. 2014/407 r 16(a) amended the table on 6.4.2014; no amendment adds an entry for r 40.20.
- **Suggested fix:** insert "III Declaratory judgments" and "Declaratory judgments | Rule 40.20". (Trivially, the r 40.10 entry says "acknowledgement" where the body says "acknowledgment".)
- **Lean:** n/a
- **Confidence:** high

### Part 45

#### Part 45 contents table: seven entries differ from the rule headings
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

### Part 46

#### Contents of Part 46: entries for omitted rr 46.11 and 46.12
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): contents "Costs on the small claims track and fast track | 46.11" and "Limitation on amount court may allow where a claim allocated to the fast track settles before trial | 46.12". In the body both rules are shown as omitted: "Rule 46.11 omitted (1.10.2023) by virtue of The Civil Procedure (Amendment No. 2) Rules 2023 (S.I. 2023/572), rules 1(1), 16(3)".
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): contents show "Omitted" against both rule numbers.
- **Issue:** The official contents table still lists two rules omitted in 2023.
- **Suggested fix:** omit the two entries.
- **Lean:** n/a
- **Confidence:** high

### Part 47

#### Contents table: Section VI and r 47.18 entries not updated in 2013
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 11 Dec 2026): contents entry "SECTION VI – DETAILED ASSESSMENT PROCEDURE FOR COSTS OF A LSC FUNDED CLIENT OR AN ASSISTED PERSON WHERE COSTS ARE PAYABLE OUT OF THE COMMUNITY LEGAL SERVICE FUND"; r 47.18 entry "Detailed assessment procedure where costs are payable out of the community legal service fund"
- **justice.gov.uk** (footer "Updated: Wednesday, 6 April 2022"): contents table shows the amended heading ("… OR PERSON TO WHOM LEGAL AID IS MADE AVAILABLE … OR BY THE LORD CHANCELLOR UNDER PART 1 OF [LASPO 2012]").
- **History:** S.I. 2013/534 Sch para 2(c)–(d) amended the Section VI and r 47.18 headings but not the Part's table of contents, which is part of the Rules (later instruments, e.g. S.I. 2022/783 r 18(1), amend contents tables expressly). Minor: the r 47.24 entry "Powers of court on appeal" differs from the heading "Powers of the court on appeal".
- **Issue:** The official contents table still gives the pre-LASPO headings.
- **Suggested fix:** Update the contents entries to match the amended headings.
- **Lean:** not modelled.
- **Confidence:** high (low importance).

### Part 54

#### Part 54 contents table: no entries for rr 54.8A and 54.11A
- **Category:** A1
- **Official text:** the contents table runs "Acknowledgment of service Rule 54.8 / Failure to file acknowledgment of service Rule 54.9 / … Service of order giving or refusing permission Rule 54.11 / Permission decision without a hearing Rule 54.12".
- **History:** r 54.11A was inserted on 13.4.2015 (S.I. 2015/670, r 10) and r 54.8A on 6.4.2024 (S.I. 2024/106, r 10(4)). Neither instrument amended the contents table (S.I. 2024/106, r 10 as made contains no amendment to the contents).
- **justice.gov.uk:** its contents table does include "Reply to acknowledgment of service Rule 54.8A" and "Permission decision where court requires a hearing Rule 54.11A".
- **Issue:** the official contents table is incomplete.
- **Suggested fix:** add the two entries at the next amendment.
- **Confidence:** high (trivial)

### Part 55

#### Part 55 contents table: no entry for r 55.10A
- **Category:** A1
- **Official text:** the contents table goes from "Possession claims relating to mortgaged residential property Rule 55.10" straight to Section II. r 55.10A ("Electronic issue of certain possession claims") is in the body.
- **History:** r 55.10A was inserted on 1.10.2005 by S.I. 2005/2292, r 44. That instrument as made does not amend the Part 55 contents table.
- **justice.gov.uk:** its contents table does list "Electronic issue of certain possession claims | Rule 55.10A".
- **Issue:** the official contents table is incomplete.
- **Suggested fix:** insert an entry for r 55.10A.
- **Confidence:** high (trivial)

### Part 56

#### Part 56 contents table: old heading for r 56.3
- **Category:** A1
- **Official text:** contents entry "Claims under section 24 of the Landlord and Tenant Act 1954 Rule 56.3". The heading of the rule itself is "Claims for a new tenancy under section 24 and for the termination of a tenancy under section 29(2) of the Landlord and Tenant Act 1954". The contents table also reads "I–LANDLORD AND TENANTS CLAIMS", while the Section heading reads "LANDLORD AND TENANT CLAIMS".
- **History:** r 56.3 was substituted with its new heading on 1.6.2004 by S.I. 2004/1306, r 16. That instrument as made does not amend the contents table (r 15 amends r 56.2, r 16 substitutes r 56.3).
- **justice.gov.uk:** its contents table carries the current heading.
- **Issue:** the official contents table was not updated in 2004.
- **Confidence:** high (trivial)

### Part 57

#### Part 57 contents table: r 57.7 heading
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): contents "Contents of statement of case | Rule 57.7"; body heading "Contents of statements of case".
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): contents and body both "Contents of statements of case".
- **History:** The mismatch is in S.I. 2001/1388, Sch, as made.
- **Issue:** The contents entry does not match the rule heading. Cosmetic.
- **Suggested fix:** read "Contents of statements of case" in the contents table.
- **Lean:** none
- **Confidence:** high

### Part 57A

#### rr 57.A1–57.A3: body numbering does not match the contents table
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): contents "Interpretation | Rule 57A.1", "… | Rule 57A.2", "… | Rule 57A.3"; body "57.A1. In these Rules—", "57.A2.—(1)…", "57.A3. Proceedings which may be started…".
- **justice.gov.uk** (footer "Updated: Monday, 1 October 2018"): same mismatch (contents "Rule 57A.1"; body "57.A1").
- **History:** Part 57A was substituted from 1 Oct 2026 by S.I. 2026/817, r 1(4), r 14, Sch 1. The mismatch is in Sch 1 as made.
- **Issue:** The rules carry two different numbers. Every other lettered Part uses the form "63A.1" (Part 63A), so "57.A1" looks like a slip. No other rule in this range cites them by number, so nothing breaks yet.
- **Suggested fix:** renumber the body "57A.1"–"57A.3" to match the contents.
- **Lean:** `CPR/Part57A/Main.lean` (module docstring)
- **Confidence:** high

### Part 59

#### Part 59 contents table: rr 59.6 and 59.7 headings swapped
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): contents "Default judgment | Rule 59.6" and "Disputing the court's jurisdiction | Rule 59.7"; body: r 59.6 is "Disputing the court's jurisdiction" and r 59.7 is "Default judgment".
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): contents correct (59.6 Disputing…, 59.7 Default judgment).
- **History:** The swap is in S.I. 2001/4015, Sch 3, as made (Part 59 "Mercantile Courts", 25 Mar 2002). It is not a legislation.gov.uk editorial error.
- **Issue:** The contents table gives the wrong heading for both rules. Cosmetic.
- **Suggested fix:** swap the two contents entries.
- **Lean:** `CPR/Part59/Main.lean` (module docstring)
- **Confidence:** high

### Part 65

#### Part 65 contents table: "Rule 56.41"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): contents "Evidence | Rule 56.41" (Section VII).
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "Evidence | Rule 65.41".
- **History:** In S.I. 2007/2204, r 19(a), as made.
- **Issue:** Transposed digits: the rule is r 65.41.
- **Suggested fix:** read "Rule 65.41".
- **Lean:** none
- **Confidence:** high

### Part 72

#### Part 72 contents table: r 72.9 heading
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): contents "Effect of final third party debt order | Rule 72.9"; body heading "Effect of final third party order".
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): contents and body both "Effect of final third party order".
- **History:** The mismatch is in S.I. 2001/2792, Sch 3, as made.
- **Issue:** The contents entry does not match the rule heading. Cosmetic. The body heading is the one that departs from the Part's own term, "final third party debt order" (r 72.2(1)).
- **Suggested fix:** read "Effect of final third party debt order" in the body heading.
- **Lean:** none
- **Confidence:** high

### Part 73

#### Part 73 table of contents: r 73.15 entry and r 73.22
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): contents "Discharge or variation of order | Rule 73.15"; body heading of r 73.15 "Variation or discharge of order". The contents table ends at "Rule 73.21", and r 73.22 (inserted 2006) has no entry.
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): contents "Variation or discharge of order | Rule 73.15" and "Rule 73.22 | Rule 73.22".
- **History:** S.I. 2016/234 r 15 replaced only the entries for rr 73.1–73.10. The r 73.15 entry and the missing r 73.22 entry come from earlier versions. r 73.22 was inserted by S.I. 2006/1689.
- **Issue:** The contents entry does not match the rule heading, and r 73.22 is not listed. This is cosmetic, and r 73.22 itself has no heading.
- **Suggested fix:** make the r 73.15 entry read "Variation or discharge of order"; add an entry (and heading) for r 73.22, e.g. "Orders under section 23 of the Partnership Act 1890".
- **Lean:** none
- **Confidence:** medium (the origin of the old entries was not traced further back than 2016)

#### Contents of Part 73: r 73.9 entry
- **Category:** A1 (trivial; contents table)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): contents "Effect of interim charging order in relation to funds in court | Rule 73.9"; heading over the rule "Effect of interim order in relation to funds in court".
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): the same contents entry.
- **Issue:** The two do not match.
- **Suggested fix:** use one form in both places.
- **Lean:** n/a
- **Confidence:** high

### Part 77

#### Part 77 table of contents: r 77.29 entry cites r 77.27(7)(b)
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): contents "Consideration of the claimant's objection under rule 77.27(7)(b) | Rule 77.29"; body heading "Consideration of the claimant's objection under rule 77.28(7)(b)".
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): same contents entry ("77.27(7)(b)").
- **History:** S.I. 2025/1229 as made (31 Dec 2025) has "77.27(7)(b)" in the contents entry and "77.28(7)(b)" in the heading and in r 77.29(1).
- **Issue:** r 77.27 (appointment of special advocate) has only paragraphs (1)–(3). The objection procedure is in r 77.28(7)(b).
- **Suggested fix:** in the contents, read "rule 77.28(7)(b)".
- **Lean:** none
- **Confidence:** high

### Part 83

#### Part 83 table of contents: r 83.8A missing
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): the contents go from "83.8 | Writs and warrants – information about execution of the writ or warrant" to "SECTION III WRITS"; the body has "Notice of execution of writs and warrants of possession 83.8A".
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): lists "Notice of execution of writs and warrants of possession | Rule 83.8A".
- **History:** r 83.8A inserted by S.I. 2020/747 r 16(1) (in force 20 Sep 2020: r 1(3), as amended by S.I. 2020/889 r 3(a)). The S.I. amended the contents tables of other Parts (rr 5, 9, 12) but not that of Part 83.
- **Issue:** The contents table is incomplete.
- **Suggested fix:** add the entry for r 83.8A.
- **Lean:** none
- **Confidence:** high

### Part 84

#### Part 84 table of contents: Section IV missing
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): the contents end at "84.16 | Disputes about the amount of fees or disbursements recoverable under the Fees Regulations"; the body continues with "SECTION IV Proceedings in relation to certificates under section 64 of the 2007 Act" (rr 84.17–84.20).
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): lists Section IV and rr 84.17–84.20.
- **History:** Section IV inserted 6 Apr 2014 by S.I. 2014/482 r 4. That S.I. did not amend the contents table.
- **Issue:** The official contents table was never updated. Because the S.I. itself left the table alone, this is a gap in the rules, not a legislation.gov.uk editorial error.
- **Suggested fix:** add the Section IV heading and entries for rr 84.17–84.20.
- **Lean:** `CPR/Part84/Main.lean` docstring.
- **Confidence:** high

#### Part 84 table of contents: r 84.9 entry
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): contents "84.9Application for a warrant allowing reasonable force to enter premises – conditions to be satisfied before a warrant may be issued"; heading over the rule "Application for a warrant to enter premises – conditions to be satisfied before a warrant may be issued".
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): the same.
- **History:** Both wordings are in S.I. 2014/407 Sch as made (6 Apr 2014).
- **Issue:** The contents entry is narrower than the rule. r 84.9(1)(a) covers a warrant under para 15(1) of Schedule 12 (entry, with no reference to force) as well as warrants allowing reasonable force under paras 20(2) and 21(2). The heading is right; the contents entry is not.
- **Suggested fix:** read the contents entry as the heading.
- **Lean:** n/a
- **Confidence:** high (cosmetic)


## 4. For the Rule Committee and The National Archives: references to the "Supreme Court Act 1981"

The official text still refers to the "Supreme Court Act 1981" in about a dozen places, some of them alongside "Senior Courts Act 1981" (r 61.1(2)). Constitutional Reform Act 2005 Sch 11 para 1(2) provides: "For the words "Supreme Court Act 1981" wherever they occur in any enactment substitute "Senior Courts Act 1981"". That is a textual substitution, not a read-as rule. Section 140(1)(c) of the 2005 Act defines "enactment" to include an enactment contained in subordinate legislation, so it covers the CPR. The provision was in force from 1 October 2009. Wherever the old words were in the CPR on that date, the law therefore already reads "Senior Courts Act 1981", and legislation.gov.uk has not applied the substitution. That is an editorial point for The National Archives (A4), not something the Committee needs to amend. Only words inserted into the CPR after 1 October 2009 would be a stale reference for the Committee (A2). The insertion date of each occurrence has not been checked one by one. Either way the references have no legal effect, and justice.gov.uk already prints "Senior Courts Act" in some places. (Checked on legislation.gov.uk, CRA 2005 Sch 11 para 1 and s 140, 14 Dec 2026.)

### Part 2

#### r 2.1(2) Table, row 2: "Supreme Court Act 1981"
- **Category:** A4 (for words in the CPR on 1 October 2009; see the introduction to this Section)
- **Official text** (legislation.gov.uk, current to 13 Dec 2026): "2. Non-contentious or common form probate proceedings | Supreme Court Act 1981(2), s.127"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "Supreme Court Act 19812, s.127" (the same, with the footnote number run in)
- **History:** Constitutional Reform Act 2005 Sch 11 para 1(2): "For the words 'Supreme Court Act 1981' wherever they occur in any enactment substitute 'Senior Courts Act 1981'." Section 140(1)(c) of the 2005 Act says "enactment" includes "an enactment contained in subordinate legislation". legislation.gov.uk shows the paragraph in force from 1 Oct 2009. Elsewhere the CPR already say "Senior Courts Act 1981" (rr 3.11(1), 12.7(1)(b)).
- **Issue:** The statutory amendment has already changed the words, but legislation.gov.uk has not applied it to the CPR. The same applies in r 5.4A(1) (see Part 5).
- **Suggested fix:** (for TNA) apply CRA 2005 Sch 11 para 1(2). If the Committee prefers, it could make the change expressly at the next tidy-up.
- **Lean:** `CPR/Part02/Interpretation.lean`: `ExcludedKind.enactments`
- **Confidence:** medium-high (the statute is clear; how TNA applies blanket amendments to SIs is a matter for TNA)

### Part 5

#### r 5.4A(1): "Supreme Court Act 1981"
- **Category:** A4 (for words in the CPR on 1 October 2009; see the introduction to this Section)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "an application under section 42 of the Supreme Court Act 1981 or section 33 of the Employment Tribunals Act 1996"
- **justice.gov.uk** (footer "Updated: Thursday, 6 July 2023"): "section 42 of the Senior Courts Act 1981". This is correct.
- **History:** r 5.4A inserted by S.I. 2004/1306 (1.6.2004). The words were then substituted by CRA 2005 Sch 11 para 1(2) with s 140(1)(c) (1.10.2009). See Part 2, row 2.
- **Issue:** legislation.gov.uk has not applied the statutory renaming.
- **Suggested fix:** (for TNA) read "Senior Courts Act 1981".
- **Lean:** `CPR/Part05/Main.lean`: `VexatiousPower.s42SeniorCourtsAct1981`
- **Confidence:** medium-high

### Part 41

#### r 41.1(2)(a) and Section I heading: "Supreme Court Act 1981"
- **Category:** A4 (for words in the CPR on 1 October 2009; see the introduction to this Section)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "“SCA s.32A” means section 32A of the Supreme Court Act 1981"; Section I heading: "PROCEEDINGS TO WHICH SECTION 32A OF THE SUPREME COURT ACT 1981 OR SECTION 51 OF THE COUNTY COURTS ACT 1984 APPLIES"
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): same ("Supreme Court Act 1981").
- **History:** The Act was renamed the Senior Courts Act 1981 by the Constitutional Reform Act 2005, Sch 11 para 1 (from 1 October 2009). Para 1(2) substitutes the new name "wherever they occur in any enactment". Neither r 41.1 nor the heading has been amended. Other Parts in this range use the new name (e.g. r 44.13(1), r 46.8).
- **Issue:** The rule uses the Act's pre-2009 name, and the defined abbreviation "SCA" comes from that old name.
- **Suggested fix:** Read "Senior Courts Act 1981" in r 41.1(2)(a) and in the Section I heading.
- **Lean:** not modelled (docstring only).
- **Confidence:** high (that the name is stale; it has no effect on meaning).

### Part 50

#### r 50(7)(a): "Supreme Court Act 1981"
- **Category:** A4 (for words in the CPR on 1 October 2009; see the introduction to this Section)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(a)in a provision headed “RSC”, the Supreme Court Act 1981; and"
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): the same.
- **History:** the rule is unchanged since 1999. The Act was renamed the Senior Courts Act 1981 by the Constitutional Reform Act 2005, Sch 11 para 1 (1.10.2009).
- **Issue:** the rule uses the Act's old name. CRA 2005 Sch 11 para 1(2) substitutes "Senior Courts Act 1981" for those words "wherever they occur in any enactment", and s 140(1)(c) of that Act extends "enactment" to "an enactment contained in subordinate legislation". The words in r 50(7)(a) were therefore substituted on 1 October 2009, and legislation.gov.uk has not applied the substitution. The same old name appears in Part 54 (see below), while other rules use "Senior Courts Act 1981".
- **Suggested fix:** read "the Senior Courts Act 1981".
- **Lean:** `CPR/Part50/Main.lean`: `Origin.theAct`, `theAct_rsc`
- **Confidence:** medium-high (the statute is clear; how TNA applies blanket amendments to SIs is a matter for TNA)

### Part 54

#### rr 54.2(d), 54.3 and 54.19: "Supreme Court Act 1981"
- **Category:** A4 (for words in the CPR on 1 October 2009; see the introduction to this Section)
- **Official text:** r 54.2(d) "an injunction under section 30 of the Supreme Court Act 1981". The notes under r 54.3: "(Section 31(2) of the Supreme Court Act 1981 sets out…)" and "(Section 31(4) of the Supreme Court Act 1981 sets out…)". The note under r 54.19(2): "(Section 31 of the Supreme Court Act 1981 enables the High Court…)".
- **Issue:** the Act's old name is used here, while the same Part elsewhere says "Senior Courts Act 1981" (the note on s 31(3C), and r 54.11(ai) on s 31(3F)). For words in Part 54 on 1 October 2009, CRA 2005 Sch 11 para 1(2) has already substituted the new name, as under r 50(7)(a).
- **Suggested fix:** read "Senior Courts Act 1981" throughout.
- **Confidence:** medium-high (as for r 50(7)(a))

### Part 57

#### r 57.1(2)(a): "Supreme Court Act 1981"
- **Category:** A4 (for words in the CPR on 1 October 2009; see the introduction to this Section)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(Section 128 of the Supreme Court Act 1981 defines non-contentious (or common form) probate business.)"
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): same.
- **History:** Wording as made (S.I. 2001/1388). The Act became the Senior Courts Act 1981 under the Constitutional Reform Act 2005, Sch 11, para 1(1), from 1 Oct 2009. Para 1(2) substitutes the new name "wherever they occur in any enactment", but legislation.gov.uk has not applied it to the CPR. Elsewhere the Committee has used the new name in its own amendments, for example r 12.7(1)(b) (S.I. 2022/783) and r 61.1(2)(bb)–(c) (S.I. 2019/342). The same stale name appears in r 60.1(4), r 61.1(2)(a) and (d), r 61.4(7)(a), r 61.11(5)(a) and r 72.2(3) (see those Parts).
- **Issue:** Sch 11 para 1(2) has already substituted "Senior Courts Act 1981" in these words, and legislation.gov.uk has not applied the substitution. The printed text is inconsistent with the rest of the CPR.
- **Suggested fix:** read "Senior Courts Act 1981" (and the same at each site listed).
- **Lean:** `CPR/Part57/Main.lean`: `ClaimNature`
- **Confidence:** medium to high (the statute is clear; how blanket amendments are applied to statutory instruments is a matter for The National Archives)

### Part 60

#### r 60.1(4): "Supreme Court Act 1981"
- **Category:** A4 (for words in the CPR on 1 October 2009; see the introduction to this Section)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(4) TCC claims include all official referees' business referred to in section 68(1)(a) of the Supreme Court Act 1981."
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): same, with footnote "1981 c.54".
- **History:** Wording as made (S.I. 2001/4015, Sch 4). The Act was renamed the Senior Courts Act 1981 from 1 Oct 2009 (CRA 2005, Sch 11, para 1); see the Part 57 entry for r 57.1(2)(a).
- **Issue:** The Act is cited by its former name.
- **Suggested fix:** read "Senior Courts Act 1981".
- **Lean:** `CPR/Part60/Main.lean` (module docstring)
- **Confidence:** medium (same caveat as the r 57.1(2)(a) entry)

### Part 61

#### r 61.1(2)(a), (d), r 61.4(7)(a), r 61.11(5)(a): "Supreme Court Act 1981" beside "Senior Courts Act 1981"
- **Category:** A4 (for words in the CPR on 1 October 2009; see the introduction to this Section)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): r 61.1(2)(a) "…as set out in section 20 of the Supreme Court Act 1981;"; (d) "…within section 20(3)(b) of the Supreme Court Act 1981;". The same paragraph uses "Senior Courts Act 1981" in (bb), (bc) and (c). r 61.4(7)(a) and r 61.11(5)(a): "section 22(2)(a), (b) or (c) of the Supreme Court Act 1981".
- **justice.gov.uk** (footer "Updated: Wednesday, 12 April 2023"): r 61.1(2)(a) and (d) read "Senior Courts Act 1981"; r 61.4(7)(a) and r 61.11(5)(a) read "Supreme Court Act 1981".
- **History:** (a), (d), r 61.4(7)(a) and r 61.11(5)(a) as made (S.I. 2001/4015). (bb) and (bc) were inserted, and words inserted in (c), by S.I. 2019/342 r 10, using the new name. Renaming: CRA 2005, Sch 11, para 1 (see the Part 57 entry).
- **Issue:** One definition paragraph uses both names for the same Act. justice.gov.uk has modernised two of the four sites without authority on the face of the text.
- **Suggested fix:** read "Senior Courts Act 1981" at all four sites.
- **Lean:** `CPR/Part61/Main.lean` (module docstring)
- **Confidence:** medium (same caveat as the r 57.1(2)(a) entry)

### Part 72

#### r 72.2(3) and note: "Supreme Court Act 1981"
- **Category:** A4 (for words in the CPR on 1 October 2009; see the introduction to this Section)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "…an account to which section 40 of the Supreme Court Act 1981 or section 108 of the County Courts Act 1984 relates…" and "(Section 40(3) of the Supreme Court Act 1981 and section 108(3) of the County Courts Act 1984 contain a list of other conditions…)".
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): same.
- **History:** As made (S.I. 2001/2792, Sch 3). For the renaming, see the Part 57 entry.
- **Issue:** The Act is cited by its former name, twice. r 70.2A(4)(a), in the neighbouring Part, uses "Senior Courts Act 1981".
- **Suggested fix:** read "Senior Courts Act 1981" in both places.
- **Lean:** none (`CPR/Part72/Main.lean` models s 40 under its current name)
- **Confidence:** medium (same caveat as the r 57.1(2)(a) entry)


## 5. For The National Archives: legislation.gov.uk editorial issues (A4)

### Part 2

#### r 2.5 (note after paragraph (2)): "before" lost on legislation.gov.uk
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 13 Dec 2026): "(Rule 3.2 allows a court officer to refer a matter for judicial decision taking any step)"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "(Rule 3.2 allows a court officer to refer a matter for judicial decision before taking any step)". This is correct.
- **History:** As made, the note read "refer to a judge before taking any step". S.I. 2022/783 r 3(6) (1.10.2022) said: "for 'to a judge' substitute 'a matter for judicial decision'". It did not touch "before".
- **Issue:** legislation.gov.uk has deleted "before" as part of the substitution.
- **Suggested fix:** (for TNA) restore "before".
- **Lean:** not modelled (note only); `CPR/Part02/Interpretation.lean` module docstring
- **Confidence:** high

### Part 6

#### r 6.26: inserted words placed in the wrong position on legislation.gov.uk
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "A document, other than a claim form within the United Kingdom, served in accordance with these Rules or any relevant practice direction is deemed to be served on the day shown…"
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): "A document, other than a claim form, served within the United Kingdom in accordance with these Rules…". This is correct.
- **History:** S.I. 2011/88 r 4(p) (6.4.2011): "in rule 6.26, after 'claim form, served' insert 'within the United Kingdom'".
- **Issue:** legislation.gov.uk put the words after "claim form" instead of after "served". As shown, "within the United Kingdom" qualifies the excluded claim form, not where the document is served.
- **Suggested fix:** (for TNA) move the words to follow "served".
- **Lean:** n/a
- **Confidence:** high

#### r 6.43(5)(c)(iii): "the Hague Convention" not deleted on legislation.gov.uk
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(iii)the authority designated in respect of that country under the Hague Convention a Civil Procedure Convention or Treaty,"
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): "(iii) the authority designated in respect of that country under the a Civil Procedure Convention or Treaty,"
- **History:** S.I. 2011/88 r 4(t)(v) (6.4.2011): "in paragraph (5), for 'the Hague Convention' substitute 'a Civil Procedure Convention or Treaty'". The correct text is "…under a Civil Procedure Convention or Treaty,".
- **Issue:** legislation.gov.uk annotates the words as "substituted" but shows them added after the old words, which are still there. justice.gov.uk deleted "Hague Convention" but left "the" (B2, see below).
- **Suggested fix:** (for TNA) remove "the Hague Convention".
- **Lean:** `CPR/Part06/OutOfJurisdiction.lean`: r 6.43(5)–(6) certificate model (not affected)
- **Confidence:** high

### Part 16

#### Annotation F1 to r 16.2: "rule 16(1)(c)-(d)"
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 10 Dec 2026): annotation "F1 Rule 16.2(1)(c)-(e) substituted for rule 16(1)(c)-(d) (1.10.2022) by The Civil Procedure (Amendment No. 2) Rules 2022 (S.I. 2022/783), rules 1(1), 12(1)".
- **Issue:** The annotation should read "rule 16.2(1)(c)-(d)".
- **Confidence:** high

### Part 19

#### Annotation F4 to r 19.2: mislabelled "rule 19.4(a)"
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): annotation F4, attached to the omission marker at the end of r 19.2(4)(a): "Word in rule 19.4(a) omitted (6.4.2023) by virtue of The Civil Procedure (Amendment) Rules 2023 (S.I. 2023/105), rules 1(1), 12(2)"
- **History:** S.I. 2023/105 r 12(2) amends r 19.2(4)(a).
- **Issue:** The annotation names the wrong rule.
- **Suggested fix:** (for TNA) read "rule 19.2(4)(a)".
- **Lean:** n/a
- **Confidence:** high

### Part 23

#### r 23.8 heading: legislation.gov.uk body heading not updated
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): the body heading reads "Applications which may be dealt with without a hearing". The contents entry reads "Applications which may be decided without a hearing".
- **S.I. 2023/788 as made:** r 14(1)(b): "in the entry for rule 23.8, for “dealt with” substitute “decided”". r 14(8): "For rule 23.8 substitute— Applications which may be decided without a hearing".
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): body heading and contents entry both read "Applications which may be decided with without a hearing": "decided" is correct, but a stray "with" appears in both places (B3).
- **History:** r 23.8 substituted by S.I. 2023/788 r 14(8) (1.10.2023, immediately after S.I. 2023/572).
- **Issue:** The substituted r 23.8 carries the heading "…decided without a hearing". legislation.gov.uk still shows the pre-2023 words "dealt with" in the body heading, even though it has annotated the whole rule as substituted. This is an editorial slip for The National Archives.
- **Lean:** `CPR/Part23/Main.lean`, module docstring `## Source check` (docstring only; no declaration is affected).
- **Confidence:** high

#### Annotation F17 to r 23.2: "Rrule"
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): annotation "F17 Rrule 23.2(5) renumbered as rule 23.2(6) (1.10.2023 immediately after S.I. 2023/572 comes into force) by The Civil Procedure (Amendment No. 3) Rules 2023 (S.I. 2023/788), rules 1(1), 14(3)(c)".
- **Issue:** "Rrule" for "Rule".
- **Confidence:** high

### Part 27

#### r 27.14: two paragraphs "(3)" shown; annotation typo
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): the live paragraph "(3) A party’s rejection of an offer in settlement will not of itself constitute unreasonable behaviour…" is followed by "F41(3) . . . . ." (the old (3), omitted). Annotation F36 reads "S.I. 2012/2208), rues 1, 4(b)(iii)".
- **History:** On 2.10.2006, S.I. 2006/1689 r 5(b) omitted the old r 27.14(3) and r 5(c) renumbered (2A) as (3).
- **Issue:** Showing the omitted old (3) after the live (3) gives two paragraphs numbered (3) in sequence, which is confusing. The dotted line for an omitted paragraph that has been replaced by a renumbered one adds nothing. "rues" should be "rules". These are for The National Archives.
- **Lean:** n/a
- **Confidence:** high (that the display is confusing; the record itself is accurate)

### Part 40

#### Contents table: "tay of execution and other relief"
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 12 Dec 2026): the contents entry reads "tay of execution and other relief | Rule 40.8A". The body heading reads "Stay of execution and other relief".
- **S.I. 2014/407 r 16(a)(i) as made:** "after the entry for rule 40.8, insert— “Stay of execution and other relief | Rule 40.8A”".
- **justice.gov.uk:** "Stay of execution and other relief | Rule 40.8A".
- **Issue:** legislation.gov.uk has dropped the initial "S" when applying the amendment. This is for The National Archives.
- **Lean:** n/a
- **Confidence:** high

### Part 42

#### r 42.2(6) lead-in: "… is provided is revoked or withdrawn"
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "Where the determination that a person qualifies for civil legal services under Part 1 of the Legal Aid, Sentencing and Punishment of Offenders Act 2012 is provided is revoked or withdrawn—"
- **justice.gov.uk** (footer "Updated: Wednesday, 6 April 2022"): "Where the determination that a person qualifies for civil legal services under Part 1 of the Legal Aid, Sentencing and Punishment of Offenders Act 2012 is –" (see B2 below)
- **History:** Before 6 April 2025 the lead-in read "Where the certificate of a person to whom legal aid is provided is revoked or withdrawn—" (legislation.gov.uk point-in-time text for 5 April 2025; also S.I. 2013/534 Sch para 13(a)(i)). S.I. 2025/106 r 8(a)(i), as made, says: "for “certificate of a person to whom legal aid is provided is revoked or”, substitute “determination that a person qualifies for civil legal services under Part 1 of the [LASPO 2012] is”" (in force 6 April 2025).
- **Issue:** The instrument's words match the old text exactly. Applied correctly, the result is "Where the determination that … under Part 1 of the [2012 Act] is withdrawn—". legislation.gov.uk replaced only "certificate of a person to whom legal aid is" and left "provided is revoked or" in place. So the garble comes from the consolidation, not from the Rules. This is for The National Archives.
- **Lean:** `CPR/Part42/Main.lean`: `History.retainerDeterminedOn` (docstring; the model reads "is withdrawn").
- **Confidence:** high.

### Part 44

#### r 44.1(1) "authorised court officer": heads numbered (i), (ii), (iii), (iiia), (v)
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(iiia) the High Court; or (v) the Costs Office,"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "(iiia) the High Court; or (iv) the Costs Office,"
- **History:** In S.I. 2013/262 as made, and on legislation.gov.uk's point-in-time text for 21 April 2014, the Costs Office head is "(iv)". S.I. 2014/407 r 18 only substituted words in (iii) and inserted (iiia). No instrument renumbers (iv), and no annotation is attached to "(v)".
- **Issue:** legislation.gov.uk prints "(v)" where the made text is "(iv)", leaving a gap in the numbering. This looks like an editorial renumbering error, for The National Archives.
- **Lean:** `CPR/Part44/Main.lean`: module `## Source check` (noted; no effect on the model).
- **Confidence:** medium-high (no amendment found that renumbers it; legislation.gov.uk shows no annotation).

### Part 47

#### Section VI heading: "LSC Funded Client or , an Assisted Person …"
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 11 Dec 2026): "Detailed Assessment Procedure for Costs of A LSC Funded Client or [, an Assisted Person or Person to Whom Legal Aid is Made Available] where Costs are Payable …"
- **justice.gov.uk** (footer "Updated: Wednesday, 6 April 2022"): "… FOR COSTS OF A LSC FUNDED CLIENT, AN ASSISTED PERSON OR PERSON TO WHOM LEGAL AID IS MADE AVAILABLE WHERE COSTS ARE PAYABLE …"
- **History:** S.I. 2013/534 Sch para 2(c)(i), in force 1 April 2013: "for “or an Assisted Person” substitute “, an Assisted Person or Person to Whom Legal Aid is Made Available”". The heading as made by S.I. 2013/262 read "… Client or an Assisted Person …".
- **Issue:** legislation.gov.uk kept the "or" that the amendment replaced, giving "Client or , an Assisted Person". justice.gov.uk applies the amendment correctly. This is the same kind of misapplication as r 42.2(6), and is for The National Archives.
- **Lean:** not modelled.
- **Confidence:** high.

### Part 51

#### Phantom omitted "rule 51" entry
- **Category:** A4
- **Official text:** "[F2]51. . . . ." annotated "Rule 51 renumbered as rule 51.1 (15.10.2001)", followed by "[F3] 51.1. . . . ." annotated "Rule 51.1 omitted (6.4.2021)".
- **Issue:** legislation.gov.uk shows two omitted rules, "51" and "51.1", for what is one provision that was renumbered and later omitted.
- **Confidence:** high

### Part 54

#### r 54.21(2)(a)(ix): "considers appropriate" printed twice
- **Category:** A4
- **Official text** (legislation.gov.uk revised): "(ix)any other matter the judge appointed under rule 54.22(2) [considers appropriate] considers appropriate; and"
- **justice.gov.uk:** "(ix) any other matter the judge appointed under rule 54.22(2) considers appropriate; and". This is correct.
- **History:** the printed S.I. 2014/610 (PDF) reads "(ix) any other matter the judge appointed under rule 54.22(2); and", without the closing words. S.I. 2014/2044, r 9 (1.10.2014): "after “rule 54.22(2)” insert “considers appropriate”". Its Explanatory Note says the words were "omitted in error". The HTML "as made" version of S.I. 2014/610 on legislation.gov.uk already contains the words, unlike the printed PDF. The revised text therefore has them twice.
- **Issue:** an editorial duplication on legislation.gov.uk, plus a difference between its "as made" HTML and the printed S.I. 2014/610. The law has the words once.
- **Lean:** `CPR/Part54/PlanningAndEnvironmental.lean`: the (ix) field (modelled correctly, once)
- **Confidence:** high

### Part 55

#### Parts 55 and 56 marginal citations: footnotes attached to the wrong Acts
- **Category:** A4
- **Official text** (legislation.gov.uk): in Part 55, the footnote marker after "section 21 of the 1988 Act" in r 55.11(1)(a) links to "1984 c. 28. Section 69 was amended by the Courts and Legal Services Act 1990…". The marker after "section 89 of the Housing Act 1980" (r 55.18) links to "1968 c. 48; 1981 c. 9". The markers after "section 59" (r 55.30) and "section 170" (r 55.41(c)(i)) link to the same two notes. In Part 56, r 56.1(1)(a) "Landlord and Tenant Act 1927(1)" links to "1978 c. 33". Footnote (2) is "1981 c. 54. Section 35A was inserted…", footnote (6), for the Chancel Repairs Act 1932, is "1995 c. 21", and footnote (7), for the Leasehold Reform Act 1967, is "1980 c. 58".
- **Issue:** the marginal citations in Parts 55–56 belong to other provisions (they look like Part 16 notes on interest and limitation). The markers also make "section 59(1)" and "section 170(2)" read like subsection references.
- **Confidence:** high

### Part 56

#### r 56.2(3): "Practice Direction 55A"
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(3) [Practice Direction 55A] refers to circumstances which may justify starting the claim in the High Court." Annotation F11: "Words in rule 56.2(3) substituted (6.4.2010) by … S.I. 2009/3390, rules 1(2), 31(a)".
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "Practice Direction 56 refers to circumstances…"
- **History:** S.I. 2009/3390, r 31(a), as made: "in rule 56.2(3), for “The practice direction” substitute “Practice Direction 56”". Rule 30 of the same instrument substitutes "Practice Direction 55A" in Part 55, which looks like the source of the error.
- **Issue:** legislation.gov.uk applied the Part 55 wording to r 56.2(3). The law, and justice.gov.uk, say "Practice Direction 56". This is for The National Archives, not the Committee.
- **Lean:** `CPR/Part56/Main.lean`: `Start.proper`
- **Confidence:** high

### Part 57

#### Footnotes to Part 57 on legislation.gov.uk belong to other provisions
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): the footnote markers sit at "Supreme Court Act 1981(1)", "Administration of Justice Act 1982(2)", "Non-Contentious Probate Rules 1987(3)", "Administration of Justice Act 1985(4)", "Act 1975(1)" and "Family Proceedings Rules 1991(2)". The footnotes printed are "(1) 1983 c. 20." "(2) 1974 c. 39." "(3) 1981 c. 54. Section 35A was inserted…" "(4) 1984 c. 28. Section 69 was amended…".
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): correct footnotes (1981 c.54; 1982 c.53; S.I. 1987/2024; 1985 c.61; 1975 c.63).
- **History:** n/a (editorial).
- **Issue:** None of the four footnotes matches its marker: 1983 c. 20 is the Mental Health Act and 1974 c. 39 the Consumer Credit Act. Six markers share four footnotes. The same fault occurs in Parts 64 and 67 (below).
- **Lean:** none
- **Confidence:** high

### Part 58

#### r 58.4(2): "Rule 30.5 applies applies"
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(2) [Rule 30.5 applies] applies to claims in the commercial list, except that a Commercial Court judge may order a claim to be transferred to any other specialist list."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "(2) Rule 30.5 applies to claims in the commercial list, except that…"
- **History:** The text before 2006 (legislation.gov.uk point-in-time) read "Rule 30.5(3) applies to claims in the commercial list…". S.I. 2005/3515, r 14 (6 Apr 2006), as made: 'for "Rule 30.5(3) applies" substitute "Rule 30.5 applies"'.
- **Issue:** The amendment replaced "Rule 30.5(3) applies" as a whole. legislation.gov.uk has kept the old "applies" after the substituted words, so the word appears twice. The correct text is the justice.gov.uk reading. The same error appears in r 59.3.
- **Lean:** `CPR/Part58/Main.lean` (module docstring)
- **Confidence:** high

### Part 59

#### r 59.3: "Rule 30.5 applies applies"
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "59.3 [Rule 30.5 applies] applies with the modifications that—"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "Rule 30.5 applies with the modifications that –"
- **History:** S.I. 2005/3515, r 15 (6 Apr 2006), as made: 'In rule 59.3, for "Rule 30.5(3) applies" substitute "Rule 30.5 applies"'.
- **Issue:** This is the same editorial error as r 58.4(2). The duplicated "applies" is not in the law.
- **Lean:** `CPR/Part59/Main.lean` (module docstring)
- **Confidence:** high

#### Part 59 annotations mislabelled
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): annotation F8 "Rule 59(3)(a) substituted (2.10.2006) by … S.I. 2006/1689"; annotation F20 "Word in ule 59.11(2)(b) substituted (6.4.2025)…".
- **History:** n/a (editorial).
- **Issue:** F8 should read "Rule 59.1(3)(a)" and F20 "rule 59.11(2)(b)".
- **Lean:** none
- **Confidence:** high

### Part 64

#### Footnotes to Part 64 on legislation.gov.uk belong to other provisions
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): markers at "Variation of Trusts Act 1958(1)", "Administration of Justice Act 1985(2)", "Charities Act 1993(3)"; footnotes "(1) 1981 c. 54. Section 35A was inserted…", "(2) 1984 c. 28. Section 69 was amended…", "(3) 1982 c. 27."
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): correct footnotes (1958; 1985 c.61; 1993 c.10).
- **History:** n/a (editorial).
- **Issue:** None of the three footnotes matches its marker. This is the same fault as in Parts 57 and 67.
- **Lean:** none
- **Confidence:** high

### Part 67

#### Footnotes to Part 67 on legislation.gov.uk belong to other provisions
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): markers at "Solicitors Act 1974(1)", "Solicitors Act 1974(2)", "section 69(3) of the Act(3)"; footnotes "(1) 1981 c. 54." "(2) 1894 c. 39." "(3) 1983 c. 20."
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): footnotes on the 1974 Act and on the s 69(3) limit (High Court and County Courts Jurisdiction Order 1991).
- **History:** n/a (editorial).
- **Issue:** None of the three footnotes matches its marker. This is the same fault as in Parts 57 and 64.
- **Lean:** `CPR/Part67/Main.lean` (module docstring)
- **Confidence:** high

### Part 70

#### Part 70 title: "OFJUDGMENTS"
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): the Part heading is printed "PART 70 GENERAL RULES ABOUT ENFORCEMENT OFJUDGMENTS AND ORDERS".
- **justice.gov.uk:** "… ENFORCEMENT OF JUDGMENTS AND ORDERS".
- **Issue:** A space is missing in the heading. The S.I. inserting Part 70 was not checked as made, so the category assumes the slip is in publication.
- **Confidence:** medium (as to category)

### Part 74

#### r 74.5(1)(b): S.I. 2024/595 instruction inverted (editorial note)
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(a)the application for registration; [F37and] (b)any proceedings brought to set aside the registration[F38, ] … as if the judgment creditor were a claimant." Annotation F38: "comma substituted for word".
- **History:** S.I. 2024/595 r 4(5)(b) as made: "at the end of sub-paragraph (b), substitute '; and' for a comma". Before that amendment, (b) ended "; and" (the 2024-01-01 version on legislation.gov.uk), not with a comma.
- **Issue:** The amending instruction is the wrong way round: read literally there is no comma to replace. legislation.gov.uk has applied the evident intention, which gives a sensible text. No change is needed to the consolidated text. For the Committee and TNA: the instruction in S.I. 2024/595 was inverted, and the annotation does not describe what the S.I. says.
- **Lean:** none
- **Confidence:** high

#### Footnotes to Part 74 on legislation.gov.uk belong to other provisions
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): markers at "Administration of Justice Act 1920(1)", "Foreign Judgments (Reciprocal Enforcement) Act 1933(2)", "Civil Jurisdiction and Judgments Act 1982(3)" (r 74.1(5)(a)–(c)) and "Protection of Trading Interests Act 1980(4)" (r 74.4(3)(b)); footnotes "(1) 1978 c. 33." "(2) 1981 c. 54. Section 35A was inserted…" "(3) 1984 c. 28. Section 69 was amended…" "(4) 1980 c. 58."
- **justice.gov.uk** (footer "Updated: Wednesday, 14 April 2021"): correct footnotes (10 & 11 Geo 5 c. 81; 23 & 24 Geo 5 c. 13; 1982 c. 27; 1980 c. 11).
- **History:** n/a (editorial). S.I. 2002/2058 Sch 8 as made has the correct footnotes: "10 & 11 Geo 5 c. 81", "23 & 24 Geo 5 c. 13", "1982 c. 27, as amended by…" and "1980 c. 11".
- **Issue:** None of the four footnotes matches its marker. 1978 c. 33 is the State Immunity Act 1978, 1981 c. 54 the Senior Courts Act 1981, 1984 c. 28 the County Courts Act 1984 and 1980 c. 58 the Limitation Act 1980. This is the same fault as in Parts 55–57, 64 and 67.
- **Lean:** none
- **Confidence:** high

### Part 76

#### r 76.12(2)(b)–(c): legislation.gov.uk drops the word "rule"
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(b)[F5 52.12] (appellant's notice); (c)[F6 52.13] (respondent's notice); and (d)rule [F7 52.21]"
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): "(b) rule 52.12 (appellant's notice); (c) rule 52.13 (respondent's notice)"
- **History:** S.I. 2016/788 r 13(1)(b)–(c) as made: "for '52.4' substitute '52.12'" and "for '52.5' substitute '52.13'" (the instrument as made prints a stray quotation mark before "52.13"). Only the numbers were replaced; the pre-2016 text read "rule 52.4" and "rule 52.5".
- **Issue:** legislation.gov.uk has lost the word "rule" from (b) and (c). Compare (d), and r 76.16(2)(a)–(b), which keep it. Also for TNA: S.I. 2016/788 r 13(2) amends "sub-paragraph (b)" and "(c)" of r 76.16(2), which has only (a) and (b). legislation.gov.uk has applied the amendments to (a) and (b) (annotations F13–F14), which is the evident intention.
- **Lean:** `CPR/Part76/Main.lean`: `disappliedPart52`, `s10_no_permission`.
- **Confidence:** high

### Part 79

#### Part 79 table of contents: notification order rule numbered "79.30"
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 10 Dec 2026): contents "Supply of court documents | Rule 79.30" followed by "5. NOTIFICATION ORDERS | Application for a notification order | Rule 79.30". In the body the rule is "79.31".
- **justice.gov.uk** (footer "Updated: Monday, 6 September 2021"): "Applications for a notification order | Rule 79.31".
- **History:** entry inserted 1 Oct 2009 by S.I. 2009/2092 r 18(a). As made, the S.I. reads "Rule 79.31".
- **Issue:** Transcription error on legislation.gov.uk. The official text has 79.31.
- **Lean:** `CPR/Part79/Main.lean` docstring.
- **Confidence:** high

### Part 82

#### r 82.23(1A)–(1C): placed inside paragraph (1) on legislation.gov.uk
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(c)the special advocate, (1A) If the court considers … (1C) A draft closed defence is not a statement of case. and must give directions for a directions hearing unless it considers that the application can be determined on the papers …"
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): "(c) the special advocate, and must give directions for a directions hearing unless … (1A) If the court considers …"
- **History:** S.I. 2025/893 r 11(2) (12 Sep 2025): "In rule 82.23, after paragraph (1) insert" (1A)–(1C).
- **Issue:** The closing words "and must give directions …" belong to paragraph (1). legislation.gov.uk has put the new paragraphs between (1)(c) and those words, which splits paragraph (1). justice.gov.uk has it right. legislation.gov.uk also carries no annotation for the omission of the original paragraph (2) by S.I. 2025/106 r 17(2)(a).
- **Lean:** `CPR/Part82/Main.lean` docstring.
- **Confidence:** high

#### r 82.23: annotations F12 and F14 cite "rule 83.23"
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): F12 "First occurrence of rule 83.23(3) renumbered as rule 83.23(2) (6.4.2025) by … S.I. 2025/106, rules 1(1), 17(2)(b)"; F14 "Second occurrence of rule 83.23(3) omitted …"
- **Issue:** The annotations are attached to r 82.23 but say "83.23".
- **Lean:** none
- **Confidence:** high

### Part 83

#### Part 83 table of contents: "Writsand"
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "83.2 | Writsand warrants of control …", "83.3 | Writsand warrants other than …", "83.7 | Writsof control …", "83.11 | Writsrelating to ecclesiastical property" and others.
- **Issue:** Missing spaces in eight contents entries in the legislation.gov.uk HTML. The body headings are correct.
- **Lean:** none
- **Confidence:** high


## 6. For the Ministry of Justice: justice.gov.uk out of step with legislation.gov.uk (B1, B2, B3)

### Part 2

#### r 2.1(1) and (4); r 2.3(1) "Online Procedure Rules": S.I. 2026/97 changes missing
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 13 Dec 2026): r 2.1(1) "Subject to paragraph (2) and (4)"; r 2.1(4) "Where proceedings are governed by Online Procedure Rules, these Rules do not apply to those proceedings except as provided by—"; r 2.3(1) "'Online Procedure Rules' means the rules made under Chapter 2 of the Judicial Review and Courts Act 2022"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "Subject to paragraph (2), these Rules apply…". There is no r 2.1(4) and no definition.
- **History:** S.I. 2026/97 rr 3(1)–(2), in force 7.9.2026 (S.I. 2026/716).
- **Issue:** justice.gov.uk does not show an amendment that has been in force since 7 Sep 2026.
- **Lean:** `CPR/Part02/Interpretation.lean`: `Proceedings.governedByOPR`, `rulesApply`
- **Confidence:** high

#### r 2.1(2) Table, rows 5 and 6: pre-2011 enactments
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 13 Dec 2026): row 5 "Courts Act 2003, s.75"; row 6 "… or Adoption and Children Act 2002, s.141 or Courts Act 2003, s.75"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): row 5 "Matrimonial and Family Proceedings Act 19845, s.40"; row 6 "Adoption Act 19766, s.66 or Adoption and Children Act 2002, s.141(c)7."
- **History:** S.I. 2011/1045 art 18 (6.4.2011).
- **Issue:** justice.gov.uk prints the table as it stood before 2011, and has a stray "(c)" after "s.141".
- **Lean:** `CPR/Part02/Interpretation.lean`: `ExcludedKind.enactments`
- **Confidence:** high

#### r 2.3(1): revoked definition of "designated money claim" still printed
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 13 Dec 2026): the definition has been removed (shown as "…").
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "'designated money claim' means any claim which – (a) is started in a county court under Part 7; …"
- **History:** omitted by S.I. 2022/783 r 3(3)(a) (1.10.2022).
- **Issue:** justice.gov.uk still prints a definition that was revoked in 2022.
- **Lean:** `CPR/Part02/Interpretation.lean`: `MoneyClaimFacts.designated` (marked revoked)
- **Confidence:** high

#### r 2.3(1): definition of "justices' legal adviser" missing
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 13 Dec 2026): "'justices' legal adviser' means a person nominated by the Lord Chancellor who is authorised to exercise functions under section 28(1) of the Courts Act 2003;"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): not printed. The list goes straight from "jurisdiction" to "legal representative".
- **History:** inserted by S.I. 2020/100 Sch para 5(2) (6.4.2020).
- **Issue:** justice.gov.uk leaves out a definition that has been in force since April 2020.
- **Lean:** not modelled
- **Confidence:** high

### Part 3

#### r 3.18(c): "rule 3.15(4) or" dropped on justice.gov.uk
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(c)take into account any comments made pursuant to rule 3.15(4) or 3.17(3) and recorded on the face of the order"
- **justice.gov.uk** (footer "Updated: Tuesday, 5 September 2023"): "(c) take into account any comments made pursuant to rule 3.17(3) and recorded on the face of the order."
- **History:** r 3.18(c) inserted by S.I. 2017/95; S.I. 2020/747 r 4(6) substituted "3.17(3)" for "paragraph 7.4 of Practice Direction 3E", so the reference to r 3.15(4) has always been there.
- **Issue:** justice.gov.uk drops the reference to comments recorded under r 3.15(4). Its wording never was the law. This is not a problem in the rules.
- **Lean:** `CPR/Part03/Costs.lean`: `RecordedComment`, `StandardBasisAssessment`, `ignoring_r3_15_4_comment`
- **Confidence:** high

### Part 6

#### r 6.31(c): garbled definition of "Civil Procedure Convention"
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "'Civil Procedure Convention' means any Convention (including the Hague Convention) entered into by the United Kingdom regarding service out of the jurisdiction;"
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): "'Civil Procedure Convention' means any and any other Convention (including the Hague Convention) …"
- **Issue:** justice.gov.uk prints a garble ("any and any other") that never was the law.
- **Lean:** not modelled
- **Confidence:** high

#### r 6.37(4)(b)(ii): "county courts" in Northern Ireland
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "the Sheriff court in Scotland or the County Court or courts of summary jurisdiction in Northern Ireland"
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): "the Sheriff court in Scotland or the county courts or courts of summary jurisdiction in Northern Ireland"
- **History:** S.I. 2014/407 r 4(a)(iii) (22.4.2014).
- **Issue:** justice.gov.uk shows the text before the 2014 amendment.
- **Lean:** `CPR/Part06/OutOfJurisdiction.lean`: docstring only
- **Confidence:** high

#### r 6.37(5)(b): old and new text spliced together
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(b)it may give directions about the method of service."
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): "(b) it may give directions about the method of service- (i) give directions about the method of service; and (ii) give permission for other documents in the proceedings to be served out of the jurisdiction."
- **History:** words substituted by S.I. 2022/783 r 7(5) (1.10.2022). Under r 6.38 as substituted by r 7(6), other documents need no permission.
- **Issue:** justice.gov.uk adds the new words but keeps the old limbs (i)–(ii) underneath. The result never was the law, and limb (ii) contradicts r 6.38.
- **Lean:** `CPR/Part06/OutOfJurisdiction.lean`: `PermissionOrder` (`methodDirectionsGiven`), `other_docs_never_need_permission`, `r638Applies`
- **Confidence:** high

#### rr 6.43(4)(b), 6.44(3)–(5), 6.46, 6.50(a)(ii): "Foreign and Commonwealth Office"
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): e.g. r 6.43(4)(b) "to the Foreign, Commonwealth and Development Office with a request that it arranges…"
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): "to the Foreign and Commonwealth Office with a request that it…" (also in rr 6.44, 6.46 and 6.50 ("Secretary of State for Foreign and Commonwealth Affairs"))
- **History:** S.I. 2020/942 Sch para 13 (30.9.2020).
- **Issue:** justice.gov.uk still uses the pre-2020 name.
- **Lean:** none affected (the model uses FCDO)
- **Confidence:** high

#### r 6.43(5)(c)(iii): "under the a Civil Procedure Convention or Treaty"
- **Category:** B2
- **Official text:** see the A4 entry above. The correct text, from S.I. 2011/88 r 4(t)(v), is "under a Civil Procedure Convention or Treaty".
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): "under the a Civil Procedure Convention or Treaty,"
- **Issue:** justice.gov.uk has a stray "the".
- **Lean:** n/a
- **Confidence:** high

### Part 8

#### r 8.9(b)(i): "not" dropped on justice.gov.uk
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(b)the claimant may not obtain judgment by request on an admission and therefore— (i)rule 14.2 does not apply; and"
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): "(i) rule 14.2 does apply; and"
- **History:** S.I. 2024/106 r 3 (6.4.2024): "for 'rules 14.4 to 14.7 do' substitute 'rule 14.2 does'". The "not" was never touched.
- **Issue:** justice.gov.uk prints the opposite of the rule, which also contradicts the opening words of (b). This is not a problem in the rules.
- **Lean:** `CPR/Part08/Main.lean`: `appliesInPart8`, `no_judgment_on_admission`
- **Confidence:** high

### Part 12

#### r 12.12(6)(d): wording
- **Category:** B2 (no difference in meaning)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(d)the defendant has not admitted liability to pay all the money claimed and requested time to pay."
- **justice.gov.uk** (footer "Updated: Friday, 17 November 2023"): "(d) the defendant has not admitted liability to pay all the money claimed but has requested time to pay."
- **History:** S.I. 2023/788 r 5(2) (1.10.2023) substituted exactly "admitted liability to pay all the money claimed and requested time to pay". (r 5(1) used "but has requested" for r 12.3(3)(c)(ii), and justice.gov.uk seems to have copied that.)
- **Issue:** justice.gov.uk wording never was the law. No difference in substance.
- **Lean:** `CPR/Part12/Rest.lean`: `courtSatisfied`
- **Confidence:** high

### Part 13

#### r 13.1: note on CCR Order 22 r 10 still printed
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): the note has been removed (shown as "…").
- **justice.gov.uk** (footer "Updated: Wednesday, 14 April 2021"): "(CCR Order 22 r.10 sets out the procedure for varying the rate at which a judgment debt must be paid)"
- **History:** omitted by S.I. 2014/407 r 9(a) (22.4.2014).
- **Issue:** justice.gov.uk still prints a note that was removed in 2014.
- **Lean:** n/a
- **Confidence:** high

#### r 13.4(1)(c): words omitted in 2012 still printed
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(c)the claim has not been transferred or, in the County Court, sent to another defendant's home court; and"
- **justice.gov.uk** (footer "Updated: Wednesday, 14 April 2021"): "…sent to another defendant's home court under rule 14.12 (admission – determination of rate of payment by judge) or rule 26.2 (automatic transfer); and"
- **History:** words omitted by S.I. 2011/3103 r 6(a) (19.3.2012).
- **Issue:** justice.gov.uk narrows the condition to two routes (one of them, r 14.12, no longer exists). Any transfer or sending now counts.
- **Lean:** `CPR/Part13/Main.lean`: `Venue.notAlreadyTransferred`
- **Confidence:** high

#### r 13.4(1B)(b): "County Court Money Claims Centre"
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(b)the claim has been started in the Civil National Business Centre ;"
- **justice.gov.uk** (footer "Updated: Wednesday, 14 April 2021"): "(b) the claim has been started in the County Court Money Claims Centre;"
- **History:** S.I. 2023/788 r 6 (14.8.2023).
- **Issue:** justice.gov.uk uses the old name.
- **Lean:** `CPR/Part13/Main.lean`: `Venue.startedInCNBC`
- **Confidence:** high

### Part 19

#### r 19.13(7): "relief" for "remedy"
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(7) If, after service of a notice of a claim on a person, the claim form is amended so as substantially to alter the remedy claimed, the court may direct…"
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): "…substantially to alter the relief claimed…"
- **History:** The version in force on 5.4.2023 (then r 19.8A(7)) already read "remedy". S.I. 2023/105 r 12(14)(d) (6.4.2023) changed only "him" to "them" in this paragraph.
- **Issue:** justice.gov.uk has "relief" where the official text has "remedy", as it did before April 2023. No difference in substance.
- **Lean:** `CPR/Part19/Main.lean` (docstring only)
- **Confidence:** high

#### r 19.13(9): sub-paragraph (a) missing on justice.gov.uk
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(9) The following rules of Part 10 (acknowledgment of service) apply— (a)rule 10.4; and (b)rule 10.5, subject to the modification that references to the defendant are to be read as references to the person served with the notice."
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): "(9) The following rules of Part 10 (acknowledgment of service) apply – (b) rule 10.5, subject to the modification…"
- **Issue:** justice.gov.uk drops (a). The official text is fine, and its references (r 10.4 notice to claimant, r 10.5 contents) still fit the 2022 Part 10.
- **Lean:** `CPR/Part19/Main.lean`: `R19_13_9.applies`, `NoticeAcknowledgment`
- **Confidence:** high

### Part 21

#### r 21.9(6): "If" dropped
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(6) If that party does not serve the notice required by paragraph (4) within 28 days after the day on which the appointment … ceases the court may…"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "(6) that party does not serve the notice required by paragraph (4) within 28 days…"
- **Issue:** Without "If", the sentence does not make sense.
- **Lean:** `CPR/Part21/Main.lean` (r 21.9 model)
- **Confidence:** high

#### r 21.12(7): "Subject to paragraph (7)"
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(7) Subject to paragraph (8), where the claim is settled or compromised, or judgment is given, on terms that an amount not exceeding £5,000 is paid…"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "(7) Subject to paragraph (7), where the claim is settled…"
- **History:** S.I. 2023/105 r 14(13)(d) and (f) (6.4.2023) renumbered the paragraphs, and "in paragraph (7) as renumbered, for 'paragraph (7)' substitute 'paragraph (8)'".
- **Issue:** justice.gov.uk shows the new numbering with the old cross-reference, so the paragraph refers to itself. This is not a problem in the rules.
- **Lean:** `CPR/Part21/Main.lean`: `withinBothCaps`
- **Confidence:** high

#### r 21.12(8): closing words "net of any sums recoverable by the CRU" dropped
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(b)damages for past financial loss, net of any sums recoverable by the Compensation Recovery Unit of the Department for Work and Pensions."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "(b) damages for past financial loss" (ends there)
- **History:** Before 2023, (b) read "damages for pecuniary loss other than future pecuniary loss," followed by the full-out words "net of any sums…". S.I. 2023/105 r 14(13)(g) replaced only the words from "pecuniary" to the end of (b).
- **Issue:** justice.gov.uk drops the words that lower the base for the 25% cap on costs. On its text the cap is higher than the law allows whenever CRU-recoverable sums exist.
- **Lean:** `CPR/Part21/Main.lean`: `withinCostsCapNet`, `withinCostsCapNet_zero`, `costsCapNet_le_gross`
- **Confidence:** high

### Part 22

#### r 22.4(1): word order
- **Category:** B2 (no difference in meaning)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(1) The court may order a person who has failed to verify a document in accordance with rule 22.1 to do so."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "(1) The court may order a person who has failed to do so in accordance with rule 22.1 to verify the document."
- **History:** "do so" substituted by S.I. 2023/788 r 13(4)(a) (1.10.2023).
- **Issue:** justice.gov.uk has rearranged the words, so its text never was the law. No difference in substance.
- **Lean:** `CPR/Part22/Main.lean` (r 22.4 model)
- **Confidence:** high

### Part 27

#### r 27.5: note on expert's fees still printed on justice.gov.uk
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): r 27.5 ends "…without the permission of the court." (annotation F15: words omitted).
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "( Rule 27.14(3)(d) provides for the payment of an expert’s fees)".
- **History:** words omitted by S.I. 2012/2208 r 4(a) (1.10.2012). The provision is now r 27.14(2)(f).
- **Issue:** justice.gov.uk prints a revoked note with a cross-reference that no longer works.
- **Lean:** `CPR/Part27/Main.lean`, `## Source check`; not modelled.
- **Confidence:** high

#### r 27.14(1): "unless paragraph (5) applies" (justice.gov.uk relic)
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(1) This rule applies to any case which has been allocated to the small claims track F19...."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "(1) This rule applies to any case which has been allocated to the small claims track unless paragraph (5) applies".
- **History:** words omitted, with r 27.14(5)–(6), by S.I. 2013/262 r 9(c) (1.4.2013). The PD 51ZE annex prints r 27.14(1) without the words as well.
- **Issue:** This is not a slip in the rules. The dangling "(5)" exists only on justice.gov.uk, which has kept words revoked in 2013.
- **Lean:** `CPR/Part27/Main.lean`, `r27_14Applies`, `r27_14Applies_iff`.
- **Confidence:** high

### Part 30

#### r 30.1 and r 30.3(1)(a): pre-2014 county court wording and revoked note
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): r 30.1(1) reads "between the High Court and the County Court". r 30.3(1)(a) reads "(transfer between the High Court and the County Court)". The note after r 30.1(1) is omitted.
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): r 30.1(1) reads "between the High Court and the county courts". The note reads "(Rule 26.2 provides for automatic transfer in certain cases)". r 30.3(1)(a) reads "(transfer between the High Court and a county court)".
- **History:**
  - "the County Court" substituted by S.I. 2014/407 r 4(a) (22.4.2014).
  - The note was omitted by S.I. 2011/3103 r 10 (19.3.2012). r 26.2 (automatic transfer) no longer exists in that form.
- **Issue:** superseded pre-2014 wording, and a revoked note with a dead cross-reference.
- **Lean:** `CPR/Part30/Main.lean`, `## Source check` and the r 30.1 section docstring; docstring only.
- **Confidence:** high

#### r 30.2(2)–(3): wrong-county-court power still printed
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "F13(2) . . . ." and "(3) An application for an order under paragraph (1) F14... must be made to the County Court hearing centre where the claim is proceeding."
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): "(2) If proceedings have been started in the wrong county court, a judge of the county court may order that the proceedings – (a) be transferred … (b) continue … or (c) be struck out." and "(3) An application for an order under paragraph (1) or (2) must be made…".
- **History:** r 30.2(2) omitted by S.I. 2014/407 r 15(c)(iii). The words "or (2)" in r 30.2(3) were omitted by r 15(c)(iv)(aa) of the same instrument (22.4.2014).
- **Issue:** justice.gov.uk prints a power that has not existed since 2014, including a power to strike out.
- **Lean:** `CPR/Part30/Main.lean`, section docstring before `applicationVenue`.
- **Confidence:** high

#### r 30.8(1): "of of"
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "raises an issue relating to the application of Chapter I or II of Part I of the Competition Act 1998".
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): "relating to the application of of Chapter I or II of Part I of the Competition Act 1998[2]or to a claim under section 101…".
- **Issue:** a duplicated word, and a footnote marker run into the text. These are misprints on justice.gov.uk only.
- **Lean:** `CPR/Part30/Main.lean`, `## Source check`.
- **Confidence:** high

### Part 31

#### r 31.5: closing note not printed on justice.gov.uk
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): r 31.5 ends with the note quoted above ("(The court may make an order requiring standard disclosure under rule 28.3 …)").
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): r 31.5 ends at "(9) … will apply in addition to paragraphs (3) to (8)." There is no note.
- **Issue:** justice.gov.uk drops a note that is in the official text. The note is itself stale (A2 above), so the practical effect is small.
- **Lean:** `CPR/Part31/Main.lean`, `## Source check`.
- **Confidence:** high

#### rr 31.17(5)(a) and 31.19(3): S.I. 2026/817 gender-neutral wording not applied
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): r 31.17(5)(a) reads "no longer in their control". r 31.19(3) reads "that they have a right or a duty … (a) that they have such a right or duty; and (b) the grounds on which they claim that right or duty".
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): "no longer in his control"; "claim that he has a right … (a) that he has such a right or duty; and (b) the grounds on which he claims that right or duty".
- **History:** substituted by S.I. 2026/817 r 10(11)(b) and r 10(12) (1.10.2026). justice.gov.uk applies the other S.I. 2026/817 substitutions in Part 31, including r 31.17(4)(b).
- **Issue:** partial update. There is no change of substance.
- **Lean:** `CPR/Part31/Main.lean`, `## Source check`
- **Confidence:** high

#### r 31.23(2): Attorney General / permission limb still printed
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): r 31.23 has only paragraph (1) in force ("F60" annotation: r 31.23(2) omitted).
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): "2 Proceedings under this rule may be brought only – a by the Attorney General; or b with the permission of the court."
- **History:** r 31.23(2) omitted by S.I. 2012/2208 r 5(b) (1.10.2012). Permission now comes from r 81.3(5)(b) for any applicant.
- **Issue:** justice.gov.uk prints a limb revoked in 2012. It suggests that the Attorney General needs no permission, and it drops the paragraph brackets.
- **Lean:** `CPR/Part31/Applications.lean`, `FalseStatement`, `FalseStatement.applicationMayProceed`, `needs_permission`.
- **Confidence:** high

### Part 34

#### r 34.16(2): Hague Evidence Convention definition garbled; footnote says it was omitted
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(a) “the 1975 Act” means the Evidence (Proceedings in Other Jurisdictions) Act 1975; and (b) “the Hague Evidence Convention” means the Hague Convention of 18 March 1970 …".
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "(a) ‘the 1975 Act’ means … Act 1975(2); the Hague Evidence Convention” means the Hague Convention of 18 March 1970 …". The footnote reads: "Rule 34.16(2) was amended by S.I. 2019/521 … which omitted sub-paragraph (b) and “and” at the end of sub-paragraph (a)."
- **History:** S.I. 2019/521 reg 12(5)(b) omitted (b). S.I. 2020/747 r 9(3) re-inserted "; and" and (b), both on 31.12.2020, immediately after.
- **Issue:** justice.gov.uk prints the definition without its letter "(b)", without "and", and with an unbalanced quotation mark. Its footnote says the definition was omitted, which leaves out the 2020 re-insertion.
- **Lean:** not affected (`CPR/Part34/Main.lean` `## Source check`).
- **Confidence:** high

### Part 35

#### r 35.4: note on PD 35 para 7 missing from justice.gov.uk
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): after r 35.4(3A), "(Paragraph 7 of Practice Direction 35 sets out some of the circumstances the court will consider when deciding whether expert evidence should be given by a single joint expert.)".
- **justice.gov.uk** (footer "Updated: Monday, 31 May 2021"): r 35.4(3A) is followed directly by (3B). There is no note.
- **History:** "Rule 35.4(3A) and words inserted" by S.I. 2009/2092 r 5(g) (1.10.2009).
- **Issue:** a note that has been in the official text since 2009 is missing.
- **Lean:** `CPR/Part35/Main.lean`, `## Source check`.
- **Confidence:** high

### Part 36

#### r 36.13(1): revoked note on r 36.20 still printed
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): r 36.13(1) is followed directly by (2) (annotation F15: words omitted).
- **justice.gov.uk** (footer "Updated: Tuesday, 17 October 2023"): "(Rule 36.20 makes provision for the costs consequences of accepting a Part 36 offer in certain personal injury claims where the claim no longer proceeds under the RTA or EL/PL Protocol.)"
- **History:** words omitted by S.I. 2023/572 r 12(6) (1.10.2023). r 36.20 is now "Deduction of benefits and lump sum payments".
- **Issue:** a revoked note pointing to the wrong rule.
- **Lean:** `CPR/Part36/Main.lean`, `## Source check`.
- **Confidence:** high

#### r 36.17(8): cross-reference r 36.21 (should be r 36.24)
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(8) Paragraph (3) does not apply to a soft tissue injury claim to which rule 36.24 applies."
- **justice.gov.uk** (footer "Updated: Tuesday, 17 October 2023"): "(8) Paragraph (3) does not apply to a soft tissue injury claim to which rule 36.21 applies."
- **History:** word substituted by S.I. 2023/788 r 19(3) (1.10.2023, immediately after S.I. 2023/572). r 36.21 is now "Cases in which the offeror’s costs have been limited to court fees".
- **Issue:** justice.gov.uk has the pre-renumbering cross-reference.
- **Lean:** `CPR/Part36/Consequences.lean`, field `Exclusions.softTissue36_24`.
- **Confidence:** high

#### r 36.28(b): cross-reference r 45.18 (should be r 45.29)
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(b) has the consequences set out in this Section only in relation to the fixed costs of the Stage 3 Procedure as provided for in rule 45.29, and not in relation to the costs of any appeal…".
- **justice.gov.uk** (footer "Updated: Tuesday, 17 October 2023"): "…as provided for in rule 45.18, and not in relation to…".
- **History:** S.I. 2023/572 r 12(14) (1.10.2023). The current r 45.29 is "Amount of fixed costs" (Tables 10 and 11).
- **Issue:** justice.gov.uk has the pre-2023 Part 45 cross-reference.
- **Lean:** `CPR/Part36/FixedCosts.lean`, docstring of `protocolOfferInclusiveOfInterest`.
- **Confidence:** high

### Part 39

#### r 39.2(4): "that person" for "any person"
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 13 Dec 2026): "(4) The court must order that the identity of any person shall not be disclosed if, and only if, it considers non-disclosure necessary to secure the proper administration of justice and in order to protect the interests of any person."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "4) The court must order … in order to protect the interests of that person."
- **History:** words substituted by S.I. 2023/788 r 21(2) (1.10.2023, immediately after S.I. 2023/572).
- **Issue:** This is a change of substance missing from justice.gov.uk. Under the official text, the person protected need not be the person whose identity is withheld. (The paragraph also lacks its opening bracket.)
- **Lean:** `CPR/Part39/Main.lean`, `AnonymityApplication` and `AnonymityApplication.mustOrder`.
- **Confidence:** high

#### r 39.4: descriptive parentheticals out of date
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 13 Dec 2026): "in accordance with rule 28.5 (fixing or confirming the trial date and giving directions F13...) or rule 29.8 (setting a trial timetable and F14...confirming the trial date or week—multi-track)".
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "rule 28.5 (confirming the trial date and giving directions) or rule 29.8 (setting a trial timetable and fixing or confirming the trial date or week – multi-track)".
- **History:**
  - "28.5" substituted and words ("– fast track") omitted by S.I. 2023/572 r 13 (1.10.2023).
  - "fixing or" in the r 29.8 parenthetical omitted by S.I. 2013/1974 r 16 (1.10.2013).
- **Issue:** Both sites cite rr 28.5 and 29.8, and those references are correct; there is no A item. justice.gov.uk has the "fixing or" words the wrong way round between the two parentheticals.
- **Lean:** `CPR/Part39/Main.lean`, `## Source check`; no effect on the model.
- **Confidence:** high

### Part 40

#### r 40.2(4): revoked note on PD 52 para 4.3B still printed
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 12 Dec 2026): r 40.2(4)(d) is followed by "F18. . . . ." (words omitted).
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "(Paragraph 4.3B of Practice Direction 52 deals with the court’s power to adjourn a hearing where a judgment or order is handed down and no application for permission to appeal is made at that hearing)".
- **History:** omitted by S.I. 2012/2208 r 7 (1.10.2012). PD 52 itself was replaced by PDs 52A–52E in 2012. The adjournment power is now in r 40.2(3) ("or any adjournment of that hearing", S.I. 2021/855 r 8).
- **Issue:** justice.gov.uk prints a revoked note pointing to a practice direction that no longer exists.
- **Lean:** `CPR/Part40/Main.lean`, `## Source check`; notes not modelled.
- **Confidence:** high

### Part 42

#### r 42.2(6)(a): references to the 2000 and 1989 legal aid regulations
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "as soon as the solicitor’s retainer is determined under regulation … 41 of the Civil Legal Aid (Procedure) Regulations 2012; and"
- **justice.gov.uk** (footer "Updated: Wednesday, 6 April 2022"): "as soon as his retainer is determined – (i) under regulation 4 of the Community Legal Service (Costs) Regulations 2000; or (ii) under regulation 83 of the Civil Legal Aid (General) Regulations 1989; and"
- **History:** (6)(a) was substituted by S.I. 2013/534 Sch para 13(a)(i) (1 April 2013). "24 or" was omitted by S.I. 2025/106 r 8(a)(ii) (6 April 2025). r 42.2(7) was omitted by S.I. 2025/106 r 8(b).
- **Issue:** justice.gov.uk prints the pre-April-2013 version of (6)(a), which is more than a decade out of date.
- **Lean:** `CPR/Part42/Main.lean`: module `## Source check`.
- **Confidence:** high.

#### r 42.2(6) lead-in on justice.gov.uk: no verb
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): see the A4 entry above (intended: "… under Part 1 of [LASPO 2012] is withdrawn—").
- **justice.gov.uk** (footer "Updated: Wednesday, 6 April 2022"): "Where the determination that a person qualifies for civil legal services under Part 1 of the Legal Aid, Sentencing and Punishment of Offenders Act 2012 is –"
- **Issue:** justice.gov.uk has taken the 2025 wording of the lead-in but dropped the verb, so the sentence has no condition. This text was never the law. The page's footer (April 2022) is also older than the words it prints.
- **Lean:** `CPR/Part42/Main.lean`: module `## Source check`.
- **Confidence:** high.

### Part 45

#### r 45.7(1): justice.gov.uk still prints "49.50"
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "rules 45.5, 45.6, 45.9, 45.10, 45.11, 45.12, 45.13, 45.43, 45.45, 45.46, 45.49 and 45.50 shall apply as if the counterclaim were a claim."
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): "… 45.46, 45.49 and 49.50 shall apply as if the counterclaim were a claim."
- **History:** "49.50" was an A1 slip in S.I. 2023/572 Sch 3 as made. S.I. 2026/97 r 5(1) corrected it, in force 6 April 2026 (r 1(2)(a)). The instrument describes the place as "rule 45.7(1)(b), in the full-out", and legislation.gov.uk's annotation copies that. The words are in the closing words of r 45.7(1), not in (b).
- **Issue:** The official slip has been fixed. justice.gov.uk has not taken the correction.
- **Lean:** `CPR/Part45/Main.lean`: `counterclaimRules` (read as r 45.50); module `## Source check`.
- **Confidence:** high.

#### r 45.58(e)(ii)(bb): "the Motor Insurance Database"
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(bb)Navigate (Motor Insurance Policy Database); and"
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): "(bb)the Motor Insurance Database; and"
- **History:** Substituted by S.I. 2026/97 r 5(2), in force 6 April 2026.
- **Issue:** justice.gov.uk omits the April 2026 amendment.
- **Lean:** `CPR/Part45/Disbursements.lean` (docstring).
- **Confidence:** high.

#### r 45.2: "fixed in costs"
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "VAT may be recovered in addition to the amount of fixed costs in rules 45.8 and 45.15A and Section IV, Section VI, Section VII, Section VIII or Section X of this Part"
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): "VAT may be recovered in addition to the amount of fixed in costs rules 45.8 and 45.15A and in Section IV, Section VI, …"
- **History:** Words inserted by S.I. 2024/106 r 9 and S.I. 2024/839 r 11.
- **Issue:** justice.gov.uk has transposed "in costs", which garbles the sentence. This wording never was the law.
- **Lean:** `CPR/Part45/Main.lean`: module `## Source check`.
- **Confidence:** high.

### Part 46

#### PD 46 observation: para 3.4 £24 rate shown without its transitional provision
- **Category:** B1 (PD 46, not on legislation.gov.uk)
- **PD 46 text** (justice.gov.uk PD 46 page, footer "Updated: Saturday, 6 April 2024"): "3.4 The amount, which may be allowed to a self represented litigant under rule 46.5(4)(b), is £24 per hour."
- **History:** The 186th PD Update (signed 16 July 2025; PD 46 change in force 1 October 2025) says: "In paragraph 3.4 for “£19” substitute “£24”." Its transitional provision 1 says the amendment "applies only to an amount for the time reasonably spent by a self represented litigant doing the work … on or after the date that the amendment comes into force."
- **Issue:** The PD page shows the new figure with no note that time spent before 1 October 2025 is still paid at £19 an hour. The page footer (April 2024) is also older than the October 2025 content. A reader assessing a litigant in person's costs that span the change would over-allow pre-October-2025 time.
- **Lean:** `CPR/Part46/Main.lean`: `LitigantInPerson.lipHourlyRateOn`, `WorkItem.amountOn`, `lipRateChangeDate`.
- **Confidence:** medium (transitional provisions normally sit in the Update rather than the PD text, but nothing on the PD page signals one).

### Part 47

#### r 47.6(1)(c): truncated on justice.gov.uk
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 11 Dec 2026): "(c)if required by Practice Direction 47, a breakdown of the costs claimed for each phase of the proceedings"
- **justice.gov.uk** (footer "Updated: Wednesday, 6 April 2022"): "(c) if required by Practice Direction 47," and nothing follows.
- **History:** Words substituted by S.I. 2017/889 r 5(a)(ii) (1 October 2017).
- **Issue:** justice.gov.uk drops the object of (c), so the page never says what must be served.
- **Lean:** `CPR/Part47/Main.lean`: `NoticeOfCommencement.breakdownRequired`.
- **Confidence:** high.

### Part 49

#### Part 49 heading: "Specialist" vs "Specific" Proceedings
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "PART 49 SPECIFIC PROCEEDINGS"; rule heading "Practice directions for specific proceedings".
- **justice.gov.uk** (footer "Updated: Saturday, 1 October 2022"): "PART 49 – SPECIALIST PROCEEDINGS". The rules index also says "Part 49 – Specialist Proceedings".
- **History:** Part 49 was substituted on 1.10.2022 by S.I. 2022/783, r 1(1), Sch 2. The printed S.I. reads "PART 49 / SPECIFIC PROCEEDINGS". Before that date the Part was headed "SPECIALIST PROCEEDINGS" (legislation.gov.uk point-in-time version at 30.9.2022). The words added to r 49.1 on 6.4.2025 (S.I. 2025/106, r 11) do appear on justice.gov.uk.
- **Issue:** justice.gov.uk still uses the Part heading from before October 2022. The rule text itself is correct.
- **Lean:** `CPR/Part49/Main.lean`: the module title follows the instrument.
- **Confidence:** high

### Part 50

#### r 50(4)(c): "county court"
- **Category:** B1
- **Official text:** "applies only to proceedings in the [County Court]"
- **justice.gov.uk** (footer 30 January 2017): "applies only to proceedings in the county court."
- **History:** words substituted on 22.4.2014 by S.I. 2014/407, rr 2(1), 4(a)(iii) (with S.I. 2014/954, art 2(a)).
- **Issue:** justice.gov.uk does not show the 2014 amendment.
- **Confidence:** high

#### Schedule 1 page and side menu: revoked RSC and CCR Orders still published
- **Category:** B1
- **Official text** (legislation.gov.uk Sch 1 and Sch 2, current to 14 Dec 2026): "Sch. 1 RSC Order 54 omitted (6.4.2015) by virtue of … S.I. 2014/3299, rules 2(c), 16". RSC Orders 17, 46 and 47 were omitted on 6.4.2014 (S.I. 2014/407, r 37). CCR Orders 22, 24, 25, 26 and 33 were omitted on 6.4.2014 (S.I. 2014/407, r 38), CCR Order 16 on 22.4.2014 (S.I. 2014/867, r 20), and CCR Order 27 on 6.4.2016 (S.I. 2016/234, r 22).
- **justice.gov.uk** (Schedule 1 page, footer "Updated: Monday, 30 January 2017"): the page lists "RSC Order 54 Applications for Writ of Habeas Corpus" and "RSC Order 54 Practice Direction", and the RSC Order 54 page prints the full Order. The site-wide side menu still links RSC Orders 17, 46, 47 and 54 and CCR Orders 16, 22, 24, 25, 26, 27 and 33.
- **Issue:** justice.gov.uk publishes Orders that were revoked between 2014 and 2016 alongside the live ones, with nothing to mark them as revoked. Schedules 1 and 2 on legislation.gov.uk show that only RSC Orders 79, 109 and 115 and CCR Orders 1, 28, 39, 44 and 49 still contain rules in force.
- **Lean:** `CPR/Part50/Main.lean`: `MenuOrder`, `menuOrders_not_in_force`, `habeasCorpus_not_in_schedule`
- **Confidence:** high

#### RSC Orders 79, 109 and 115 pages: "Queen's Bench Division"
- **Category:** B1
- **Official text:** RSC Order 79 r 8(1): "No recognizance acknowledged in or removed into the [King's] Bench Division…". RSC Order 115 r 2: "…by a judge of the [Business and Property Division] or of the [King’s] Bench Division".
- **justice.gov.uk** (Order pages, footer 30 January 2017): Order 79 r 8(1) "…removed into the Queen’s Bench Division…". Order 115 r 2 "…a judge of the Business and Property Division or of the Queen’s Bench Division."
- **History:** "King's" substituted on 6.4.2023 by S.I. 2023/105, r 41 (RSC Order 79 r 8(1)–(2), Order 109 r 2(1), Order 115 rr 2, 12, 25(1)–(2), 38(1)). "Business and Property Division" substituted on 1.10.2026 by S.I. 2026/817, r 28.
- **Issue:** the justice.gov.uk pages include the 2026 amendment but not the 2023 one, so the Order 115 page mixes 2026 wording with pre-2023 wording. All three pages still show the 2017 footer date.
- **Confidence:** high

#### Schedule 2 page: "CCR Order 1 Interpleader"
- **Category:** B2
- **Official text:** "CCR ORDER 1 CITATION, APPLICATION AND INTERPRETATION". Only r 6 remains in force.
- **justice.gov.uk** (Schedule 2 page, footer 30 January 2017): link text "CCR Order 1 Interpleader".
- **Issue:** wrong title. Interpleader was CCR Order 33, which was omitted in 2014.
- **Confidence:** high

#### Side menu and Order page: CCR Order 27 headed "CCR ORDER 26"
- **Category:** B2
- **Official text:** "Sch. 2 CCR Order 27 omitted (6.4.2016) by virtue of … S.I. 2016/234" (Attachment of earnings). CCR Order 26 was "Warrants of execution, delivery and possession".
- **justice.gov.uk:** the menu entry and the page at `/sched_ccr/ccrorder27` are both headed "CCR ORDER 26 – ATTACHMENT OF EARNINGS". The menu therefore shows two different "CCR ORDER 26" entries.
- **Issue:** wrong Order number, on a page for an Order that has also been revoked (see the B1 entry above).
- **Confidence:** high

### Part 52

#### r 52.3(2)–(3): S.I. 2026/817 words placed in the wrong paragraph
- **Category:** B2
- **Official text:** r 52.3(2) "Unless the appeal is within paragraph (1)(c) or the appeal is of a decision that is within rule 62.10A, an application…". r 52.3(3) "Unless the appeal is within paragraph (1)(c), where the lower court refuses…"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): r 52.3(2) "Unless the appeal is within paragraph (1)(c), an application…". r 52.3(3) "Unless the appeal is within paragraph (1)(c) or the appeal is of a decision that is within rule 62.10A, where the lower court refuses…"
- **History:** S.I. 2026/817, r 11(1) (1.10.2026) targets r 52.3(2) (quoted above).
- **Issue:** justice.gov.uk put the inserted words in (3) instead of (2). As printed there, the words never were the law. (See the A3 entry above for why they are arguably also needed in (3).)
- **Lean:** `CPR/Part52/Main.lean`: `venueAllowedArb`
- **Confidence:** high

#### r 52.4(4): "Business and Property Division lists"
- **Category:** B2
- **Official text:** "…nominated to hear cases in the [Business and Property Division]."
- **justice.gov.uk** (footer 1 October 2023): "…nominated to hear cases in the Business and Property Division lists."
- **History:** S.I. 2026/817, r 11(2) (1.10.2026): "for “Circuit Commercial, Chancery or Technology and Construction Court lists” substitute “Business and Property Division”". The substitution replaces the word "lists" as well.
- **Issue:** justice.gov.uk keeps the word "lists", which the substitution removed.
- **Confidence:** high

### Part 54

#### r 54.6(1)(b): revoked "and" still printed
- **Category:** B1
- **Official text:** "(b)that he is requesting permission to proceed with a claim for judicial review; [F38]..."
- **justice.gov.uk:** "(b) that he is requesting permission to proceed with a claim for judicial review; and"
- **Issue:** justice.gov.uk prints the "and" that was omitted when (d) was added (F38). There are now two "and"s, after (b) and after (c).
- **Confidence:** high (cosmetic in effect)

#### Note under r 54.3: "Supreme Court Act" without "1981"
- **Category:** B2
- **Official text:** "(Section 31(4) of the Supreme Court Act 1981 sets out the circumstances in which the court may award damages…)"
- **justice.gov.uk:** "(Section 31(4) of the Supreme Court Act sets out the circumstances…)"
- **Issue:** a dropped word (in a note only).
- **Confidence:** high

### Part 55

#### r 55.11(1)(b): "rule 55.12(1)"
- **Category:** B1
- **Official text:** "(b) . . . all the conditions listed in [rule [55.12]] are satisfied."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "(b) all the conditions listed in rule 55.12(1) are satisfied."
- **History:** "55.12" substituted on 6.4.2020 by S.I. 2020/82, r 8(1)(b)(ii), when r 55.12 was substituted without numbered paragraphs (r 8(2)).
- **Issue:** justice.gov.uk does not show the 2020 amendment (B1). r 55.12 has no paragraph (1).
- **Lean:** `CPR/Part55/Accelerated.lean`: `Claim.maySectionII` (docstring)
- **Confidence:** high

#### r 55.41(c)(iv): "section 19" for "section 191"
- **Category:** B2
- **Official text:** "(iv)section 192 (if the claim is brought under section 191 of that Act); or"
- **justice.gov.uk** (footer 1 October 2023): "(iv) section 192 (if the claim is brought under section 19<sup>24</sup> of that Act); or". The final "1" is lost, and footnote 24 follows directly.
- **Issue:** a wrong section number on the face of the page. Section 191 of the Renting Homes (Wales) Act 2016 is the break-clause possession claim.
- **Confidence:** high

### Part 56

#### r 56.5(1)(b): "section 116(2)" and "section 78(3)"
- **Category:** B2
- **Official text:** "(ii)for a prohibited conduct standard contract order under section 116 of the 2016 Act;" and "and includes an appeal under section 78 of the 2016 Act;"
- **justice.gov.uk** (footer 1 October 2023): "(ii) for a prohibited conduct standard contract order under section 116(2) of the 2016 Act;" and "and includes an appeal under section 78(3) of the 2016 Act;"
- **History:** S.I. 2022/783 (printed) reads "section 116(b)" and "section 78(c)", where (b) and (c) are footnote markers.
- **Issue:** these are not just cosmetic run-ins. justice.gov.uk turned the S.I.'s footnote letters into plain-text subsection numbers, so the page cites s 116(2) and s 78(3), which the rule does not. The rule refers to the whole sections.
- **Lean:** `CPR/Part56/Main.lean`: `RHWClaim.prohibitedConductOrder`, `RHWClaim.appealS78`
- **Confidence:** high

### Part 57

#### r 57.1(1)(d): "Family Dependents"
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(d)claims under the Inheritance (Provision for Family and Dependants) Act 1975"
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): "(d) claims under the Inheritance (Provision for Family Dependents) Act 1975(3);"
- **History:** r 57.1(1)(d) inserted 2 Dec 2002 by S.I. 2002/2058.
- **Issue:** justice.gov.uk misnames the Act: it drops "and" and misspells "Dependants". The same page has the title right in r 57.14.
- **Lean:** `CPR/Part57/Main.lean`: `Proceeding.inheritanceAct`
- **Confidence:** high

### Part 59

#### r 59.9(2) and r 59.10: "mercantile"
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): r 59.9(2) "…applies to [Circuit Commercial claims], except that…"; r 59.10 "…order a [Circuit Commercial claim] to proceed without the filing or service of statements of case."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): r 59.9(2) "…applies to mercantile claims, except that…"; r 59.10 "…order a mercantile claim to proceed without…".
- **History:** S.I. 2017/889, r 7(2)(b)–(c) (1 Oct 2017), substituted the words "in each place" they appear.
- **Issue:** justice.gov.uk still shows the pre-October 2017 wording at these two places, although the rest of the page is updated.
- **Lean:** `CPR/Part59/Main.lean` (module docstring)
- **Confidence:** high

#### r 59.1(1): "Circuit Commercial Court" (singular)
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(1) This Part applies to claims in [Circuit Commercial Courts]."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "(1) This Part applies to claims in Circuit Commercial Court."
- **History:** S.I. 2017/889, r 7(3)(a), as made: 'in paragraph (1) for "Mercantile Courts" substitute "Circuit Commercial Courts"'.
- **Issue:** justice.gov.uk drops the plural. That reading never was the law, and without an article it is ungrammatical.
- **Lean:** `CPR/Part59/Main.lean` (module docstring)
- **Confidence:** high

### Part 61

#### r 61.10(1)–(2): the 2021 amendment applied to the wrong paragraph
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(1) An application for an order for the survey, appraisement or sale of a ship may be made in a claim in rem…" and "(2) Unless the court is satisfied that there is good reason not to do so, if the court makes an order for sale, it must set— (a)… a time within which notice of claims…"
- **justice.gov.uk** (footer "Updated: Wednesday, 12 April 2023"): "(1) An application for an order for the survey, appraisement or sale of a ship must set be made in a claim in rem…" and "(2) Unless the court is satisfied…, it may – (a) a time within which notice of claims…"
- **History:** S.I. 2021/855, r 10 (1 Oct 2021), as made: "In rule 61.10(2)— … (b) for "may" substitute "must set"; (c) in sub-paragraph (a), omit "set"".
- **Issue:** justice.gov.uk made the "may" → "must set" change in paragraph (1) instead of (2). Paragraph (1) is garbled as a result. Paragraph (2) reads "it may – (a) a time…", which has no verb, and it turns the court's duty into a discretion.
- **Lean:** `CPR/Part61/Arrest.lean`: `SaleOrder.compliant` (models "must set")
- **Confidence:** high

#### r 61.4(7) and r 61.11(5): "unless; or"
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): r 61.4(7) "…may not be served out of the jurisdiction unless— (a)…; or (b)…; and the court gives permission in accordance with Section IV of Part 6; or (c) rule 6.33 applies." r 61.11(5) has the same structure, ending "…Section IV of Part 6; or (d) rule 6.33 applies."
- **justice.gov.uk** (footer "Updated: Wednesday, 12 April 2023"): "(7) A claim form in a collision claim in personam may not be served out of the jurisdiction unless; or … the court gives permission in accordance with Section IV of Part 6. (c) rule 6.33 applies." r 61.11(5) likewise: "unless; or … Section IV of Part 6. (d) rule 6.33 applies".
- **History:** S.I. 2019/342, rr 12(a) and 15(a) (6 Apr 2019) put "; or" after "Part 6" and added the r 6.33 limb.
- **Issue:** justice.gov.uk puts the "; or" after "unless" and keeps the full stop after "Part 6". The r 6.33 limb is left unconnected to the rest.
- **Lean:** `CPR/Part61/Main.lean`: `ServiceOut.allowed`
- **Confidence:** high

### Part 62

#### r 62.16(4): shown as "Omitted"
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(4) Rules [6.40 to 6.46] apply to the service of an arbitration claim form under paragraph (1)."
- **justice.gov.uk** (footer "Updated: Saturday, 1 October 2022"): the sentence "Rules 6.40 to 6.46 apply to the service of an arbitration claim form under paragraph (1)." is printed unnumbered, followed by "(4) Omitted".
- **History:** The words in (4) were substituted 1 Oct 2008 by S.I. 2008/2178, r 34(b). Paragraph (4) has never been omitted.
- **Issue:** justice.gov.uk labels a paragraph that is in force as "Omitted". The text is all there, so the effect is presentational, but a reader citing r 62.16(4) would be misled.
- **Lean:** `CPR/Part62/Main.lean` (module docstring)
- **Confidence:** high

### Part 63

#### r 63.18(1)(b): "or" missing
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 13 Dec 2026): "(b)an application for the transfer of proceedings from the County Court or [any list of] the [Business and Property Division] to the Intellectual Property Enterprise Court may be made…"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "(b) an application for the transfer of proceedings from the County Court any list of the Business and Property Division to the Intellectual Property Enterprise Court may be made…"
- **History:** S.I. 2026/817, r 20(4)(b)(i) (1 Oct 2026): 'after "from the County Court or" insert "any list of"'.
- **Issue:** justice.gov.uk has lost "or", so the two courts read as one garbled phrase.
- **Lean:** `CPR/Part63/Main.lean` (module docstring)
- **Confidence:** high

### Part 63A

#### r 63A.2(1): "in London"
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "Claims in the Financial List [must] be commenced in the [Business and Property Division at the Rolls Building]."
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): "Claims in the Financial List must be commenced in the Business and Property Division at the Rolls Building in London."
- **History:** S.I. 2026/817, r 21(1)(a)(ii) (1 Oct 2026): 'for "Commercial Court or the Chancery Division in London" substitute "Business and Property Division at the Rolls Building"'. The old text ended "…in the Commercial Court or the Chancery Division in London."
- **Issue:** justice.gov.uk replaced the old words but left "in London" in place, so its text never was the law. There is no difference of substance, since r 57A.1(a) puts the Rolls Building in London.
- **Lean:** `CPR/Part63A/Main.lean`: `properlyCommenced`
- **Confidence:** high

### Part 65

#### r 65.10(2): still printed
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(2) . . . . . . . . ." (omitted)
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "(2) CCR Order 29, rule 1 shall apply where an application is made in a county court to commit a person for breach of an injunction."
- **History:** Omitted 22 Apr 2014 by S.I. 2014/407, r 28(b).
- **Issue:** justice.gov.uk prints revoked text, which points to a CCR Order that has itself gone.
- **Lean:** `CPR/Part65/Main.lean` (module docstring; `r65_10_applies_only_revoked_rules` notes it)
- **Confidence:** high

#### Section III heading
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "III DEMOTION CLAIMS, PROHIBITED CONDUCT STANDARD CONTRACT ORDER CLAIMS (IN WALES), RELATED PROCEEDINGS AND APPLICATIONS (IN ENGLAND) TO SUSPEND THE RIGHT TO BUY"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "III DEMOTION CLAIMS, PROCEEDINGS RELATED TO DEMOTED TENANCIES AND APPLICATIONS TO SUSPEND THE RIGHT TO BUY" (contents and body).
- **History:** Heading substituted 1 Dec 2022 by S.I. 2022/783, r 29(3).
- **Issue:** justice.gov.uk keeps the old heading although its text of rr 65.11–65.20 has the 2022 Welsh provisions.
- **Lean:** `CPR/Part65/Main.lean` (module docstring)
- **Confidence:** high

#### r 65.48(1)(c): "a justices' clerk"
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(c)a justices' [legal adviser];"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "(c) a justices' clerk;"
- **History:** Substituted 6 Apr 2020 by S.I. 2020/100, reg 1(2), Sch para 5(3).
- **Issue:** justice.gov.uk shows the wording before 2020.
- **Lean:** `CPR/Part65/Injunctions.lean`: r 65.48(1) type (constructor `justicesLegalAdviser`)
- **Confidence:** high

#### r 65.11(1)(c), (2)(bb), (2)(bc): footnote numbers printed as subsection numbers
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(c)claims by a landlord for an order under section 116 of the Renting Homes (Wales) Act 2016." "(bb)… has the meaning provided by section 116(6) of the 2016 Act;" "(bc)… is an order imposed under section 116 of the 2016 Act;"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "section 116(4) of the Renting Homes (Wales) Act 2016", "section 116(6)(5) of the 2016 Act", "section 116(6) of the 2016 Act".
- **History:** Inserted 1 Dec 2022 by S.I. 2022/783, r 29(4). In the S.I. as made, "(4)", "(5)" and "(6)" are footnote markers 4–6 (footnotes on the commencement of s 116).
- **Issue:** justice.gov.uk prints the footnote numbers as part of the text, so it appears to cite s 116(4), s 116(6)(5) and s 116(6). These references are wrong, and "116(6)(5)" does not exist.
- **Lean:** `CPR/Part65/Main.lean` (module docstring)
- **Confidence:** high

#### r 65.12(1): "in the County Court" kept
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "…and Section I of Part 55 applies, except that the claim must be made [in accordance with rule 55.3(1)]."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "…except that the claim must be made in the County Court in accordance with rule 55.3(1)."
- **History:** S.I. 2014/407, r 28(c) (22 Apr 2014): 'for the words from "in the county court" to "is situated", substitute "in accordance with rule 55.3(1)"'.
- **Issue:** justice.gov.uk keeps words that the 2014 amendment removed. There is no practical difference.
- **Lean:** `CPR/Part65/Main.lean` (module docstring)
- **Confidence:** high

#### r 65.29(1): both limbs lettered "(a)"
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(a)must be made in accordance with Part 23; and (b)may be made without notice."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "(a) must be made in accordance with Part 23; and (a) may be made without notice."
- **History:** Wording as made (S.I. 2004/1306).
- **Issue:** Wrong lettering on justice.gov.uk.
- **Lean:** `CPR/Part65/Main.lean`: `WarrantApplication`, `without_notice_permitted`
- **Confidence:** high

### Part 67

#### r 67.3(1)(a)(i) and note: "a county court"
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(i)relates to contentious business done in [the County Court]; and"
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): "(i) relates to contentious business done in a county court; and". The note reads "…to another county court…".
- **History:** S.I. 2014/407, r 4(a)(i)–(ii) (22 Apr 2014).
- **Issue:** justice.gov.uk shows the wording from before the 2014 single County Court, although other words in the same rule are updated.
- **Lean:** `CPR/Part67/Main.lean` (module docstring)
- **Confidence:** high

### Part 70

#### rr 70.2(1), 70.5(2A)(b), (5), (8): "Practice Direction 70"
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): r 70.2(1) "[Practice Direction 70A] sets out methods of enforcing judgments or orders for the payment of money." r 70.5(2A)(b), (5) and (8) also say "Practice Direction 70A".
- **justice.gov.uk** (footer "Updated: Tuesday, 6 April 2021"): "(1) Practice Direction 70 sets out methods of enforcing judgments…", and "Practice Direction 70" at the three r 70.5 sites.
- **History:** S.I. 2021/855, r 11 (1 Oct 2021). The page footer is earlier than that amendment.
- **Issue:** justice.gov.uk shows the wording before October 2021. The PD itself is now published as "Practice Direction 70A".
- **Lean:** `CPR/Part70/Main.lean` (module docstring)
- **Confidence:** high

### Part 72

#### r 72.7(2)(b): "County Court hearing centre proceedings"
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(b)in [County Court] proceedings, to any [County Court hearing centre]."
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): "(b) in County Court hearing centre proceedings, to any County Court hearing centre."
- **History:** As made (S.I. 2001/2792): "(b)in county court proceedings, to any county court." S.I. 2014/407, r 32(b) (22 Apr 2014): 'in rule 72.7, in paragraph (2), in subparagraph (b), for "county court" substitute "County Court hearing centre"'. It does not say which of the two occurrences. legislation.gov.uk applies it to the second and the general r 4(a)(ii) to the first.
- **Issue:** justice.gov.uk applies the substitution to both occurrences, producing "County Court hearing centre proceedings", which is not a meaningful category. The legislation.gov.uk reading is the sensible one. The amending instruction was ambiguous, but the Committee need not act unless it wants to restate the paragraph.
- **Lean:** `CPR/Part72/Main.lean` (module docstring)
- **Confidence:** high

### Part 74

#### r 74.1(4B)(a): revoked limb still printed
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(4B) Section VI applies to— (a). . . . (b)the enforcement in England and Wales of certified protection measures …"
- **justice.gov.uk** (footer "Updated: Wednesday, 14 April 2021"): "(a) the certification in England and Wales of outgoing protection measures; and"
- **History:** (a) omitted from 31 Dec 2020 by S.I. 2019/521 reg 15(3)(b)(i).
- **Issue:** justice.gov.uk prints a revoked sub-paragraph. It also still shows the "outgoing" Section VI rules only as "Rules 74.36 to 74.45 omitted", which is consistent with the revocation.
- **Lean:** `CPR/Part74/Main.lean` docstring (modelled as omitted).
- **Confidence:** high

#### r 74.13(1)(d): Legal Services Commission and r 43.2
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "the applicant was a person to whom legal aid, as defined in rule 44.1, was provided."
- **justice.gov.uk** (footer "Updated: Wednesday, 14 April 2021"): "the applicant was an assisted person or an LSC funded client, as defined in rule 43.2(1)(h) and (i)."
- **History:** substituted 1 Apr 2013 by S.I. 2013/534 Sch para 13(b).
- **Issue:** justice.gov.uk shows the pre-LASPO text, which refers to the abolished Legal Services Commission and to r 43.2, which no longer exists.
- **Lean:** `CPR/Part74/Main.lean` docstring.
- **Confidence:** high

#### r 74.3(1): sub-paragraph (d) misplaced on justice.gov.uk
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(c)section 4B of the 1982 Act; and (d)section 4C of the 1982 Act, for the registration of foreign judgments for enforcement in England and Wales."
- **justice.gov.uk** (footer "Updated: Wednesday, 14 April 2021"): "(c) section 4B of the 1982 Act; for the registration of foreign judgments for enforcement in England and Wales; and (d) section 4C of the 1982 Act."
- **History:** S.I. 2024/595 r 4(3) inserted "and" at the end of (c) and inserted "(d)section 4C of the 1982 Act," after (c). The trailing comma in the S.I. shows that the closing words follow (d).
- **Issue:** justice.gov.uk puts (d) after the closing words and drops the "and" after (c). As printed there, the closing words do not govern 2019 Hague Convention applications.
- **Lean:** `CPR/Part74/Main.lean` docstring (the legislation.gov.uk layout is modelled).
- **Confidence:** high

### Part 75

#### r 75.7: heading
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): heading "Local authority warrant of control".
- **justice.gov.uk** (footer "Updated: Thursday, 1 October 2026"): heading "Warrant of execution" (its own contents table says "Local authority warrant of control").
- **History:** heading substituted 6 Apr 2014 by S.I. 2014/407 r 35(f)(i).
- **Issue:** justice.gov.uk shows the pre-2014 heading.
- **Lean:** `CPR/Part75/Main.lean` docstring.
- **Confidence:** high

### Part 76

#### r 76.12(2)(a): "rule 52.12 (permission)"
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(a)rules 52.3, 52.4 and 52.6 (permission);"
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): "(a) rule 52.12 (permission);" followed by "(b) rule 52.12 (appellant's notice);"
- **History:** S.I. 2016/788 r 13(1)(a) (3 Oct 2016): for "rule 52.3" substitute "rules 52.3, 52.4 and 52.6".
- **Issue:** justice.gov.uk lists r 52.12 twice. The permission limb has never read "rule 52.12".
- **Lean:** `CPR/Part76/Main.lean`: `disappliedPart52`.
- **Confidence:** high

### Part 77

#### r 77.1: paragraph (c) missing on justice.gov.uk
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(a)in Section 1, … sections 9, 17 and 18 of that Act; (b)in Section 2, … an order quashing an acquittal; and (c)in Section 3, referrals of release decisions under section 32ZAA …"
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): "(a) … of that Act; and (b) … for an order quashing an acquittal." with no (c), although the page prints Section 3 itself.
- **History:** S.I. 2025/1229 r 3(2) (31 Dec 2025).
- **Issue:** justice.gov.uk has added Section 3 but not the matching amendments to r 77.1.
- **Lean:** `CPR/Part77/Main.lean` docstring.
- **Confidence:** high

#### r 77.6(3)(d)(ii): "justices' clerk"
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "a note of the evidence made by the justices' legal adviser,"
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): "a note of the evidence made by the justices' clerk,"
- **History:** S.I. 2020/100 Sch para 5(4) (6 Apr 2020).
- **Issue:** justice.gov.uk shows the pre-April 2020 wording.
- **Lean:** `CPR/Part77/Main.lean` docstring.
- **Confidence:** high

### Part 79

#### r 79.11(4): "the appropriate Minister" printed twice
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 10 Dec 2026): "(4) Where a special advocate has been appointed, the appropriate Minister must serve on that special advocate a copy of the grounds and evidence"
- **justice.gov.uk** (footer "Updated: Monday, 6 September 2021"): "(4) Where a special advocate has been appointed the appropriate Minister, the appropriate Minister must serve on that special advocate"
- **History:** "the appropriate Minister" substituted for "the Treasury" by S.I. 2019/147 r 3(9)(a) (1 Mar 2019).
- **Issue:** The words are duplicated on justice.gov.uk, which garbles the sentence.
- **Lean:** `CPR/Part79/Main.lean` docstring.
- **Confidence:** high

#### r 79.15: "specified in rule in Sections 2 and 3"
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 10 Dec 2026): "This Section applies to all proceedings specified in Sections 2 and 3 of this Part."
- **justice.gov.uk** (footer "Updated: Monday, 6 September 2021"): "This Section applies to all proceedings specified in rule in Sections 2 and 3 of this Part."
- **History:** words substituted 24 Dec 2010 by S.I. 2010/3038 r 3(k).
- **Issue:** Stray "in rule" left over from the earlier text ("specified in rule 79.1(1)…").
- **Lean:** `CPR/Part79/Main.lean` docstring.
- **Confidence:** high

#### Part 79 table of contents on justice.gov.uk: rr 79.26 and 79.29
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 10 Dec 2026): "Consideration of the appropriate Minister's application | Rule 79.26"; "Application by appropriate Minister for reconsideration of order, direction or judgment | Rule 79.29"
- **justice.gov.uk** (footer "Updated: Monday, 6 September 2021"): "Consideration of the Treasury's application | Rule 79.26"; "Application by appropriate Minister's for reconsideration of order, direction or judgment | Rule 79.29"
- **History:** S.I. 2019/147 r 3(3)(d)–(e) (1 Mar 2019).
- **Issue:** The r 79.26 entry still names the Treasury (B1). The r 79.29 entry has a stray possessive (a B2 garble). The body headings on justice.gov.uk are correct.
- **Lean:** none
- **Confidence:** high

### Part 80

#### Whole Part: S.I. 2023/1397 amendments missing
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): title "Proceedings under the Terrorism Prevention and Investigation Measures Act 2011 and Part 2 of the National Security Act 2023"; r 80.1(1)(a) "TPIM proceedings and relevant proceedings in the High Court"
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): r 80.1(1)(a) "TPIM proceedings in the High Court"; the title and definitions say nothing about the National Security Act 2023.
- **History:** Civil Procedure (Amendment No. 4) Rules 2023 (S.I. 2023/1397), in force 20 Dec 2023. They amend the title, r 80.1(3) (definitions (a), (c)–(e), (fa), (fb), (g), (ha), (i), (j), (n)), substitute r 80.6(1)–(3), and add "or Part 2 notice / Part 2 subject / relevant proceedings" throughout rr 80.3–80.19.
- **Issue:** justice.gov.uk does not show that Part 80 now also governs prevention and investigation measures under Part 2 of the National Security Act 2023.
- **Lean:** `CPR/Part80/Main.lean` docstring.
- **Confidence:** high

#### r 80.8(1)(a): wrong text
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "Part 52 (appeals) applies to an appeal under section 16 of the TPIM Act or section 52 of the National Security Act, subject to— (a)rule 80.2;"
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): "Part 52 (appeals) applies to an appeal under section 16 of the Act, subject to – (a) rules 52.3, 52.4 and 52.6;"
- **History:** (1)(a) has read "rule 80.2" throughout. "rules 52.3, 52.4 and 52.6" belongs in (2)(a) (S.I. 2016/788 r 14(1)(a)).
- **Issue:** justice.gov.uk repeats the (2)(a) text in (1)(a). As printed, Part 52 would apply "subject to" the very rules that (2)(a) disapplies, and the r 80.2 overriding-objective qualification would be lost.
- **Lean:** `CPR/Part80/Main.lean` docstring.
- **Confidence:** high

### Part 81

#### r 81.8(8): "that judgment i transcribed"
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "that judgment is transcribed and published on the website of the judiciary of England and Wales."
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): "that judgment i transcribed and published on the website of the judiciary of England and Wales."
- **History:** words substituted 1 Oct 2022 by S.I. 2022/783 r 31 (annotation F10).
- **Issue:** Typing slip on justice.gov.uk.
- **Lean:** `CPR/Part81/Main.lean` docstring.
- **Confidence:** high

### Part 82

#### r 82.1(2)(da): definition of "Secretary of State" missing
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(da)"Secretary of State" is to be construed in accordance with section 14(1) of the Act;"
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): goes from "(d) 'relevant person' …" straight to "(e) 'section 6 proceedings' …".
- **History:** inserted 3 May 2023 by S.I. 2023/424 (Transfer of Functions (National Security and Investment Act 2021 etc) Order), Sch para 33.
- **Issue:** justice.gov.uk omits the amendment, although it does carry the 2025 amendments to r 82.23.
- **Lean:** `CPR/Part82/Main.lean` docstring.
- **Confidence:** high

### Part 83

#### r 83.8A(3)–(4): "must each must"
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): (3) "… referred to in paragraph (2)(b) must each— (a)be addressed to—"; (4) "The notice of eviction and any further notice of eviction or further notices of eviction must each be delivered by—"
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): (3) "… referred to in paragraph (2)(b) must each must—"; (4) "… further notices of eviction must each must be delivered by—"
- **History:** r 83.8A inserted by S.I. 2020/747; the words in (3) and (4) were substituted 1 Oct 2024 by S.I. 2024/839 r 19(b)(i) and (c) (annotations F15, F17).
- **Issue:** Duplicated "must" on justice.gov.uk in both paragraphs.
- **Lean:** `CPR/Part83/Main.lean`: `EvictionNotice`.
- **Confidence:** high

#### r 83.9(1)(ca): "in the any other part"
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(ca)where the proceedings are in any other part of the Business and Property Division, the court office at the Rolls Building;"
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): "(ca) where the proceedings are in the any other part of the Business and Property Division, the court office at the Rolls Building;"
- **History:** words substituted 1 Oct 2026 by S.I. 2026/817 r 27.
- **Issue:** Stray "the" on justice.gov.uk.
- **Lean:** `CPR/Part83/Main.lean` docstring.
- **Confidence:** high


### Cosmetic differences (B3), one line per Part

These do not affect meaning. The lists come from automated word comparisons and may not be complete.

- **Part 1:** r 1.1(2)(f) is printed "f)" and has an added "and" (see Section 2); r 1.2(b) reads "76.2, 79.2 and 80.2, 82.2 and 88.2" for "76.2, 79.2, 80.2, 82.2 and 88.2"; r 1.5(1) has footnote numbers run into the Act names.
- **Part 2:** "unless the context requires otherwise" for "otherwise requires" (definition of "jurisdiction"); "fees order" for "Fees Order" (r 2.5(2)); missing space in "followed by'(GL)'" (r 2.2); footnote numbers run into Act years in the r 2.1 table; contents heading "Meaning of 'month'" quote style.
- **Part 3:** the contents entry for r 3.5A reads "Automatic Transfer"; amending-instrument closing marks "'; and" are left at the end of r 3.3(8) and r 3.7(5)(b); "the claimant" for "a claimant" in r 3.7(8)(a); r 3.5(3) drops "the" before "goods"; section headings in capitals; footnote numbers run into Act years.
- **Part 4:** the heading is printed twice ("PART 4 – FORMS PART 4 – FORMS").
- **Part 5:** "This part" for "This Part" (r 5.1); omitted paragraphs shown as "Revoked"/"omitted"; r 5.4C(1B) not shown as omitted; added "and" in r 5.5(2)(c) (see Section 2).
- **Part 6:** the contents entry and heading of r 6.7 read "Service on a solicitor or within the United Kingdom" (the "or" is left from the omitted "or European Lawyer"); r 6.8 has "6.7 except" for "6.7, and except"; the cross-reference note after r 6.8 is placed differently; omitted provisions are labelled "Omitted" and some (rr 6.31(i), 6.33(2)(b)(iv)–(v)) are not shown at all; footnote numbers run into Act years; "Date of personal service" table headings are formatted differently.
- **Part 7:** the notes "(Part 16 sets out what the particulars of claim must include)" and "(Part 22 requires particulars of claim to be verified…)" after r 7.4 are not printed; the contents table reads "Application by defendant for service of claim form" (drops "a"); "1b" for "1B"; a stray closing quote after r 7.1B.
- **Part 8:** the "and" at the end of r 8.9(a)(iii) is missing; the omitted r 8.3(4) is shown as "Omitted"; the heading of r 8.1 is printed "Types of claim in which Part 8 procedure is used" (without "the").
- **Part 10:** the contents column heading reads "Number" for "Rule number".
- **Part 11:** an omitted paragraph is shown as "Omitted"; one comma differs.
- **Part 12:** "t he" (r 12.3(1)(a)); "County court money claims" heading case (r 12.6); r 12.3 paragraph numbers formatted differently; the contents column heading reads "Number"; footnote number run into "1974".
- **Part 13:** r 13.4(1C) is printed after r 13.4(3); "(d) the defendant is an individual; and" has a stray "and"; the heading of revoked r 13.5 is replaced by "Omitted".
- **Part 14:** the contents column heading reads "No." for "Rule number".
- **Part 15:** stray text "of not filing a defence" after the r 15.2 note; the contents column heading.
- **Part 16:** "paragraph (3A) and (3AA)" for "paragraphs" (r 16.3(3)); "the claimant expects" for "they expect" (r 16.3(3A)); r 16.2(1A1) is printed after (1A); "Content" for "Contents".
- **Part 17:** footnote numbers run into Act years.
- **Part 19:** "judgements" in the r 19.13 heading (the contents table on legislation.gov.uk has the same spelling); "(GL)" for "(gl)"; "they" for the remaining "he" in r 19.13(6) (see Section 2) and "them" for "him" in r 19.23(3), where the official text keeps "him"; r 19.7(3) "may order that person" for "may order that that person"; paragraph numbering formatted differently.
- **Part 20:** "their additional claim" for "the additional claim" (r 20.6(2)(a)(ii)); footnote numbers; layout.
- **Part 21:** r 21.7 heading "to prevent person acting" (the contents table on legislation.gov.uk reads "a person"; the body on both sites lacks "a"); r 21.8(3)(a) drops "or" before "appearing to act as such"; "their litigation friend" for "his litigation friend" (r 21.9(4)(a)); "rule 44.4(3) and 46.9" for "rule 44.4(3) and rule 46.9" (r 21.12(5)); r 21.12(2)(b) ends "," for "; or"; footnote numbers.
- **Part 22:** layout and footnote numbers only.
- **Part 23:** straight/curly quotation marks around the definitions in r 23.1; stray `".` after r 23.8(5); stray "with" in the contents entry for r 23.8; glossary marker "(gl)" lower case on legislation.gov.uk in r 23.10(1).
- **Part 24:** "t o be filed" split word in r 24.5; footnote "1196c.31" for 1996 c. 31.
- **Part 25:** footnote markers "(opens in a new tab)" run into the text after Act names.
- **Part 26:** footnote markers run into the text; the tables in rr 26.15–26.16 are laid out differently (same words).
- **Part 27:** r 27.2(1)(h) has no ")" after "proceedings"; r 27.14(2)(g) still ends "; and", although "and" was omitted by S.I. 2012/2208 r 4(b)(i) (superseded text, but the meaning is unchanged); rr 27.12–27.13 are shown as "Rules 27.12 and 27.13 are revoked"; single quotation marks around "the RTA Protocol".
- **Part 28:** r 28.2(2) printed "2)"; r 28.14(3)(a) printed "Omitted".
- **Part 30:** "section 40(2)" for "s.40(2)" in r 30.3(1)(a); "1998or".
- **Part 31:** r 31.14 note "(Rule 35.10(4) …)" placed after (2) rather than after (1)(e); "(e) Revoked" shown; straight quotation marks around "document" and "copy".
- **Part 32:** none of note (glossary markers only).
- **Part 33:** footnote numbers run into years ("19951", "19723").
- **Part 34:** footnote numbers run into the text ("20023", "Section5"); r 34.1(1)(a) "or to produce" for "or produce"; Section III headings shown without the dotted omissions.
- **Part 35:** "1984as".
- **Part 36:** footnote numbers run into years ("19342", "19964"); Section and sub-heading capitalisation differs. (Trivially, the legislation.gov.uk contents entry for r 36.20 reads "Lump sum payments" with a capital L.)
- **Part 37:** justice.gov.uk numbers the single paragraph of r 37.3 "(1)". legislation.gov.uk prints "37.3 Money paid into court … except where— (a) … (b) …".
- **Part 38:** r 38.5(2) drops "the": justice.gov.uk "Subject to rule 38.4, claim is brought to an end" against legislation.gov.uk "Subject to rule 38.4, the claim is brought to an end". The meaning is unchanged.
- **Part 39:** stray `".` after r 39.10(2); "(opens in a new tab)" after www.judiciary.uk; footnote marker after "Contempt of Court Act 1981".
- **Part 40:** footnote numbers run into years ("18381", "19842", "19783"); r 40.2(4)(a) printed "omitted"; straight/single quotation marks around defined terms.
- **Part 41:** justice.gov.uk runs footnote numbers into the Act years ("Supreme Court Act 19811", "Damages Act 19963") and uses single quotes. The official text itself prints "28 days written notice" (r 41.3(3)) without the apostrophe; justice.gov.uk has "28 days' written notice". This is trivial. No other differences.
- **Part 42:** quote style ('solicitor'); footnote markers run into the regulation years ("Regulations 20001").
- **Part 44:** footer date older than the content (the ADR limb of r 44.2(5)(e) and SLAPP r 44.2(9)–(10) are present); single quotes; footnote numbers run into Act years ("Senior Courts Act 19819or"); r 44.3(5)(d) ends with "," where the official text has ";".
- **Part 45:** The rules page footer (6 April 2024) is older than its content, which already includes the October 2024 and April 2025 amendments but not April 2026. The PD 45 page footer "Updated: Thursday, 28 March 2024" is older than its content: it already includes the 171st PD Update (in force 1 October 2024), which omits Table 1 Section D and Table 15A para (3) and inserts Table 17 (the page shows "Costs which the court may allow for a fixed costs determination | £500"). In r 45.5(8) justice.gov.uk has "entitled either to … or to both" where the official text has "entitled to either …, or to both" (same sense). Other B3 points: Section X heading punctuation ("Section X:"); r 45.16(2)(a)(iii) shown as "(iii) Omitted" rather than dots.
- **Part 46:** rules page footer (1 October 2023) older than content (r 46.2(3), S.I. 2025/893, 1 October 2025, is present); "district judge" lower case; "sub-sections"; "(a )£5,000" spacing in r 46.26 and r 46.28; footnote numbers run into Act years.
- **Part 47:** "district judge" lower case (official text: "District Judge") in rr 47.3, 47.22; headings in a different case; single quotes; footnote numbers run into Act years.
- **Part 48:** single quotes; footnote numbers run into Act years ("Insolvency Act 19862").
- **Part 52:** r 52.3(1)(a)(ii) on justice.gov.uk drops the "or" after "habeas corpus;"; r 52.22(1)(a) drops "; or"; r 52.24(1)(a) prints "a barrister; or" although the "or" was omitted (F51); footnote numbers run into the text ("Access to Justice Act 19995", "Senior Courts Act 19816", "Pension Schemes Act 199311"); the contents table and Section headings are formatted differently.
- **Part 53:** none of substance; the contents table is formatted differently.
- **Part 54:** footnote numbers run into the text ("Supreme Court Act 19811", "19814"); r 54.1(2)(b)–(d) are shown as "Revoked" instead of "Omitted"; r 54.19(3) and r 54.32(2)–(3) are left out silently; r 54.1A(1)(a) "a barrister," for "a barrister;"; the contents table reads "Transfer RuleRule 54.20".
- **Part 55:** footnote numbers run into the text ("Housing Act 19882", "1988 Act3", "Housing Act 19806", "Criminal Law Act 19777"); r 55.29 opening words not numbered (1); the contents table is formatted differently.
- **Part 56:** footnote numbers run into the text ("Landlord and Tenant Act 19271", "19854", "19875", "Housing Act 20046", "Chancel Repairs Act 19328", "199311"); a stray link text "#fn10" after r 56.4(c); r 56.2(4) (omitted 1.6.2004) is left out silently (r 56.3(3)(b), omitted 1.10.2008, is correctly shown as "(b) Omitted.").
- **Part 57:** justice.gov.uk drops the ")" closing the parenthesis in r 57.9(2), runs footnote numbers into the text ("Act 20131", "Rules 20107"), adds "(a)" after "Family Procedure Rules 2010" in rr 57.18(2) and 57.26(2), prints Section headings in different case, and adds "To the top" links. (legislation.gov.uk's own contents table omits "Rule" before the r 57.17–57.23 numbers; trivial, not counted.)
- **Part 58:** justice.gov.uk numbers the single paragraph of r 58.9 "(1)", prints no body heading for r 58.16 (the contents table has "Enforcement"), and differs from legislation.gov.uk in punctuation: the dash in the r 58.14 heading and the full stop inside the bracketed note to r 58.4.
- **Part 59:** justice.gov.uk numbers the single paragraph of r 59.8 "(1)". It uses single quotes for the r 59.1(3) definitions and differs in punctuation in the note to r 59.3.
- **Part 60:** justice.gov.uk punctuates r 60.1(5) differently ("will be dealt with:", "otherwise, or") and ends r 60.5(b) with "parties;". It ends r 60.8 with a stray closing quotation mark (".”.") and prints no body heading for r 60.8.
- **Part 61:** justice.gov.uk has "n a claim" for "in a claim" in r 61.9(3)(b) and a stray ")" in r 61.9(1)(a)(ii) ("(ii) )the relevant time limit"). (legislation.gov.uk itself starts r 61.8(6) with a lower-case "the court"; trivial, not counted.) It shows "Omitted" where legislation.gov.uk shows dots, has no body heading for r 61.14, and runs footnote numbers into the text ("Act 19811").
- **Part 62:** justice.gov.uk has a stray footnote marker in the contents entry for r 62.10A ("Decisions under the 1996 Act (1) where…"), prints no body heading for r 62.10A, has "Applications to Judge" in the contents (legislation.gov.uk: "Application to Judge"), prints "2A)" for "(2A)", and runs footnote numbers into the text.
- **Part 63:** The justice.gov.uk contents table misprints the r 63.19 heading as "Enterprise judges and District Judges judge"; the body heading and legislation.gov.uk have "Enterprise judges and District Judges". justice.gov.uk also heads omitted r 63.4 "Omitted" (legislation.gov.uk keeps "Patents judge"), heads Section V "V" rather than "SECTION V", prints r 63.14(2)(a)(i) as "the United Kingdom Patent Office;" without the omission marker, and runs footnote numbers into the text. (legislation.gov.uk's currency statement for this Part is 13 Dec 2026, one day behind the other Parts. Its text of r 63.27(3) also lacks the final full stop, which justice.gov.uk has; trivial, not counted.)
- **Part 63A:** none beyond "To the top" links and contents-table formatting.
- **Part 64:** Section headings ("SECTION I:" on legislation.gov.uk, "I" on justice.gov.uk) and contents-table formatting only.
- **Part 65:** justice.gov.uk still letters the r 65.28(1) venue limb "(b)" and prints "; and –" (S.I. 2014/407 removed the "(b)" label). It adds "MADE" to the Section IV heading and duplicates "or suspension claims" in the contents entry for r 65.12. It does not show the omitted r 65.47(5), leaves "(opens in a new tab)" link artefacts in the Section IX contents entry and in r 65.50(1), and runs footnote numbers into the text ("Act 199614was").
- **Part 66:** justice.gov.uk prints "Omitted" for r 66.6(1)(b) and ends (a) with "; and;".
- **Part 67:** justice.gov.uk adds table-cell separators in the r 67.4(5) table. Footnotes differ (see the A4 item).
- **Part 70:** The justice.gov.uk contents table gives no rule number for "Application for order" (r 70.1A). justice.gov.uk also omits the ";" at the end of r 70.2A(3)(a) and runs footnote numbers into the text.
- **Part 71:** in the r 71.2(7) penal notice, legislation.gov.uk has a full stop after the closing quotation mark and justice.gov.uk has none.
- **Part 72:** Contents-table and "To the top" formatting only.
- **Part 73:** justice.gov.uk does not show spent r 73.3(8) (moved to r 73.7(8)), has no full stop at the end of r 73.7(8), adds a comma after "Civil National Business Centre" in r 73.3(2), prints the contents entry "Rule 73.22 | Rule 73.22", and sets Section headings as "SECTION I – CHARGING ORDERS".
- **Part 74:** "section VI of Part 25" in r 74.5(1) (legislation.gov.uk "Section VI", S.I. 2025/106); an extra "and" after r 74.2(1)(d); omitted provisions printed as "Omitted"; footnote markers run into Act names ("Act 19201"); the footer date (14 April 2021) is older than the 2024–25 amendments the page already contains.
- **Part 75:** r 75.5 numbered "(1)" although it has one paragraph; "The centre" in the contents and r 75.2 heading; "district judge" (lower case) in r 75.5A(1); the footnote marker "(1 (opens in a new tab))" in r 75.1(2)(ba). rr 75.10–75.11 are absent from justice.gov.uk, which is correct: they were replaced by r 75.9 from 1 Oct 2026.
- **Part 76:** Sections numbered I–V (legislation.gov.uk 1–5); Section 2 heading "APPLICATION" (legislation.gov.uk "Applications"); r 76.15 numbered "(1)" although it has one paragraph; omitted r 76.1(3)(g) not shown; closing ")" missing after "Practice Directions 52A to 52E" in rr 76.12(3) and 76.16(3).
- **Part 77:** Sections numbered I/II (legislation.gov.uk "SECTION 1 –", "SECTION 2"); footnote markers run into Act names ("Act 20071"); the footer date (6 April 2023) is older than Section 3 (31 Dec 2025), which the page prints. The S.I. 2026/97 interim-SCPO amendments are not yet in force and are correctly absent from both sites.
- **Part 79:** Sections numbered I–V; Section 4 heading "THAT APPLY TO" (the legislation.gov.uk body says "APPLICABLE TO", although its contents say "THAT APPLY TO"); r 79.23 shows "(iii) omitted" rather than gaps for (1)(b)(iii) and (1A); r 79.29 heading "by the appropriate Minister" (legislation.gov.uk "by appropriate Minister"). On legislation.gov.uk (for TNA), r 79.1(2)(aa) lacks the opening quotation mark before "the 2010 Act", and rr 79.12(4) and 79.29(3) begin with a lower-case "the appropriate Minister" (as substituted by S.I. 2019/147).
- **Part 80:** "section IV" for "section 4" in rr 80.8(1)(b) and 80.12(1)(b); "rule 52.3, 52.4 and 52.6" for "rules …" in r 80.8(2)(a); closing ")" missing after "52A to 52E" in rr 80.8(3) and 80.12(3); Sections numbered I–IV. On legislation.gov.uk (for TNA), the Part title runs words together: "Act 2011and Part 2".
- **Part 81:** none beyond rule-number layout. Otherwise the two texts agree word for word.
- **Part 82:** "Scope of this section" (lower case) in the contents and the rr 82.4, 82.19 and 82.27 headings; Section headings in capitals; r 82.31(2)(a) "or the County Court" (legislation.gov.uk "or County Court").
- **Part 83:** r 83.9(1)(b) has no closing semicolon; r 83.14(2)(c) ends with "." (legislation.gov.uk ";"); footnote markers run into Act names; Section headings in capitals; the footer date (14 August 2023) is older than the S.I. 2026/817 text the page contains.
- **Part 84:** footnote markers run into the text ("Act 20071", "Schedule 125for" in r 84.13(1)); Section headings in capitals. The r 84.18 heading reads "2007 Act" (legislation.gov.uk "2007Act", as in S.I. 2014/482 as made).
- **Part 85:** footnote markers run into the text ("Act 20071", "Schedule 122", "Schedule 125", "Regulations4" and others). Otherwise the two texts agree word for word.
- **Part 86:** quotation-mark style only.
- **Part 87:** Sections numbered I, II, III, and "Sections II and III" in r 87.1(2) (legislation.gov.uk 1, 2, 3). (The r 87.3 contents entry "by a judge" against the heading "by a single judge" is the same on legislation.gov.uk, so it is a cosmetic mismatch in the official text, not a justice.gov.uk difference.)
- **Part 88:** stray closing quotation mark at the end of r 88.33 (".”"); Section headings "I APPLICATION OF THIS PART" and so on, in capitals.
- **Part 89:** r 89.17(4) is printed with an opening quotation mark in place of the bracket ("“4)"); Sections "SECTION I / II / III" (legislation.gov.uk "Section 1 / 2 / 3"); the index links Part 89 at the URL slug `…/civil/rules/art-89-attachment-of-earnings` ("art-89" for "part-89").

## Annex A: Observations that are not findings

### Part 26

Practice Direction 51ZE (justice.gov.uk, "Updated: Thursday, 1 October 2026") is made under r 51.2. It runs a small claims automatic-referral-to-mediation pilot "from 22 May 2024 to 6 April 2027" for claims issued on or after 22 May 2024 (para 2). For pilot claims it modifies rr 26.6, 27.8 (new (7)), 27.14 (new (2A)) and 45.13 (new (2A)), and sets out the modified rules in an annex (paras 4–10).
- The rule text of r 26.6 is unamended on legislation.gov.uk, which does not show practice directions. Neither the legislation.gov.uk Part 26/27 pages nor the justice.gov.uk Part 26/27 pages mention PD 51ZE.
- A reader of either rules page would therefore not learn that, for most small claims issued since 22 May 2024, referral to mediation is automatic.
- **Lean:** modelled alongside the rule text in `CPR/Part26/Procedure.lean` (`pilotApplies`, `referredUnderPilot` …) and `CPR/Part27/Main.lean` (`compliesUnderPilot`, `withPilotMediation`).
- Two defects in the PD's annex, its text of r 27.14 and its r 26.6(2) set against para 6(a), are entries in Section 2, Part 51.

### Part 35

r 35.4(3A) and r 35.5(2) still name only the small claims and fast tracks. That looks deliberate, given r 26.9(7)(c)(ii) (up to two experts per party on the intermediate track), so it is not flagged.

## Annex B: Currency of sources

Both sites were downloaded on 14 December 2026. The second column gives the date to which legislation.gov.uk says each Part is up to date. The third gives the "Updated" footer on the justice.gov.uk page. That footer does not show how current a page is: many pages carry amendments made after their footer date.

| Part | legislation.gov.uk up to date to | justice.gov.uk footer |
|---|---|---|
| 1 | 14 Dec 2026 | Tuesday, 1 October 2024 |
| 2 | 13 Dec 2026 | Sunday, 1 October 2023 |
| 3 | 14 Dec 2026 | Tuesday, 5 September 2023 |
| 4 | 14 Dec 2026 | Thursday, 6 April 2023 |
| 5 | 14 Dec 2026 | Thursday, 6 July 2023 |
| 6 | 14 Dec 2026 | Thursday, 6 April 2023 |
| 7 | 14 Dec 2026 | Monday, 11 March 2024 |
| 8 | 14 Dec 2026 | Saturday, 6 April 2024 |
| 9 | 14 Dec 2026 | Monday, 30 January 2017 |
| 10 | 14 Dec 2026 | Thursday, 6 April 2023 |
| 11 | 14 Dec 2026 | Monday, 30 January 2017 |
| 12 | 14 Dec 2026 | Friday, 17 November 2023 |
| 13 | 14 Dec 2026 | Wednesday, 14 April 2021 |
| 14 | 14 Dec 2026 | Sunday, 1 October 2023 |
| 15 | 14 Dec 2026 | Saturday, 6 April 2024 |
| 16 | 10 Dec 2026 | Sunday, 1 October 2023 |
| 17 | 14 Dec 2026 | Thursday, 6 April 2023 |
| 18 | 14 Dec 2026 | Sunday, 1 October 2023 |
| 19 | 14 Dec 2026 | Saturday, 6 April 2024 |
| 20 | 14 Dec 2026 | Sunday, 1 October 2023 |
| 21 | 14 Dec 2026 | Sunday, 1 October 2023 |
| 22 | 14 Dec 2026 | Sunday, 1 October 2023 |
| 23 | 14 Dec 2026 | Sunday, 1 October 2023 |
| 24 | 14 Dec 2026 | Sunday, 1 October 2023 |
| 25 | 12 Dec 2026 | Friday, 8 December 2023 |
| 26 | 14 Dec 2026 | Saturday, 6 April 2024 |
| 27 | 14 Dec 2026 | Sunday, 1 October 2023 |
| 28 | 14 Dec 2026 | Thursday, 2 May 2024 |
| 29 | 14 Dec 2026 | Sunday, 1 October 2023 |
| 30 | 14 Dec 2026 | Thursday, 6 April 2023 |
| 31 | 14 Dec 2026 | Saturday, 6 April 2024 |
| 32 | 14 Dec 2026 | Wednesday, 14 April 2021 |
| 33 | 14 Dec 2026 | Monday, 30 January 2017 |
| 34 | 14 Dec 2026 | Sunday, 1 October 2023 |
| 35 | 14 Dec 2026 | Monday, 31 May 2021 |
| 36 | 14 Dec 2026 | Tuesday, 17 October 2023 |
| 37 | 14 Dec 2026 | Monday, 30 January 2017 |
| 38 | 14 Dec 2026 | Sunday, 1 October 2023 |
| 39 | 13 Dec 2026 | Sunday, 1 October 2023 |
| 40 | 12 Dec 2026 | Sunday, 1 October 2023 |
| 41 | 14 Dec 2026 | Thursday, 6 April 2023 |
| 42 | 14 Dec 2026 | Wednesday, 6 April 2022 |
| 44 | 14 Dec 2026 | Sunday, 1 October 2023 |
| 45 | 14 Dec 2026 | Saturday, 6 April 2024 (PD 45: Thursday, 28 March 2024) |
| 46 | 14 Dec 2026 | Sunday, 1 October 2023 (PD 46: Saturday, 6 April 2024) |
| 47 | **11 Dec 2026** (not 14 Dec) | Wednesday, 6 April 2022 |
| 48 | 14 Dec 2026 | Monday, 30 January 2017 |
| 49 | 14 Dec 2026 | Saturday, 1 October 2022 |
| 50 + Schs 1–2 | 14 Dec 2026 (Part 50, Sch 1, Sch 2) | Part 50: Monday, 30 January 2017; Schedule pages and RSC/CCR Order pages: Monday, 30 January 2017 |
| 51 | 12 Dec 2026 | Tuesday, 6 April 2021 |
| 52 | 14 Dec 2026 | Sunday, 1 October 2023 |
| 53 | 14 Dec 2026 | Thursday, 6 April 2023 |
| 54 | 14 Dec 2026 | Saturday, 6 April 2024 |
| 55 | 12 Dec 2026 | Sunday, 1 October 2023 |
| 56 | 14 Dec 2026 | Sunday, 1 October 2023 |
| 57 | 14 Dec 2026 | Thursday, 6 April 2023 (text includes S.I. 2026/817) |
| 57A | 14 Dec 2026 | Monday, 1 October 2018 (text is the 2026 substitution) |
| 58 | 14 Dec 2026 | Sunday, 1 October 2023 (text includes r 58.16, 2026) |
| 59 | 14 Dec 2026 | Sunday, 1 October 2023 |
| 60 | 14 Dec 2026 | Monday, 30 January 2017 (text includes r 60.8, 2026) |
| 61 | 14 Dec 2026 | Wednesday, 12 April 2023 (text includes r 61.14, 2026) |
| 62 | 14 Dec 2026 | Saturday, 1 October 2022 (text includes r 62.10A, 2026) |
| 63 | 13 Dec 2026 | Sunday, 1 October 2023 (text includes S.I. 2026/817) |
| 63A | 14 Dec 2026 | Monday, 30 January 2017 (text includes S.I. 2026/817) |
| 64 | 14 Dec 2026 | Monday, 30 January 2017 (text includes S.I. 2026/817) |
| 65 | 14 Dec 2026 | Sunday, 1 October 2023 (text includes Section IX, 26 Oct 2026) |
| 66 | 14 Dec 2026 | Thursday, 6 April 2023 |
| 67 | 14 Dec 2026 | Monday, 30 January 2017 (text includes S.I. 2026/817) |
| 68 | 14 Dec 2026 | Tuesday, 1 October 2024 |
| 69 | 14 Dec 2026 | Monday, 30 January 2017 |
| 70 | 14 Dec 2026 | Tuesday, 6 April 2021 |
| 71 | 14 Dec 2026 | Monday, 14 August 2023 |
| 72 | 14 Dec 2026 | Monday, 14 August 2023 |
| 73 | 14 Dec 2026 | Monday, 14 August 2023 |
| 74 | 14 Dec 2026 | Wednesday, 14 April 2021 (text includes 2024–25 changes) |
| 75 | 14 Dec 2026 | Thursday, 1 October 2026 |
| 76 | 14 Dec 2026 | Monday, 30 January 2017 |
| 77 | 14 Dec 2026 | Thursday, 6 April 2023 (text includes Section 3, Dec 2025) |
| 78 | 14 Dec 2026 (revoked) | no page (index: "Part 78 – European Procedures – REVOKED"; `/part78` returns 404) |
| 79 | 10 Dec 2026 | Monday, 6 September 2021 |
| 80 | 14 Dec 2026 | Monday, 30 January 2017 |
| 81 | 14 Dec 2026 | Saturday, 6 April 2024 |
| 82 | 14 Dec 2026 | Monday, 30 January 2017 (text includes 2025 and 2026 changes, incl. S.I. 2026/97: r 82.26A and words in r 82.23) |
| 83 | 14 Dec 2026 | Monday, 14 August 2023 (text includes S.I. 2026/817) |
| 84 | 14 Dec 2026 | Monday, 14 August 2023 |
| 85 | 14 Dec 2026 | Monday, 30 January 2017 |
| 86 | 14 Dec 2026 | Monday, 30 January 2017 |
| 87 | 14 Dec 2026 | Thursday, 6 April 2023 |
| 88 | 14 Dec 2026 | Monday, 30 January 2017 |
| 89 | 14 Dec 2026 | Monday, 14 August 2023 |

## Annex C: Points considered and not raised

These were checked against the official text and are not defects.

- **r 6.15(4)(c):** periods joined by "or". This is the CPR's usual style (compare r 6.37(5)(a)).
- **Two-item lists with no connector** (for example r 3.2): original 1998 drafting style.
- **r 6.33(2B):** the "or" at the end of (a) was rightly removed when (c) was added after "; or".
- **r 39.4:** the cross-references to rr 28.5 and 29.8 are correct on legislation.gov.uk. Only the bracketed descriptions are out of date on justice.gov.uk (B1).
- **r 45.62(2):** the figures are identical on both sites (S.I. 2025/106 r 10).
- **PD 51ZE annex, other differences from the rules:** the annex's r 26.6(4) and (5) say "will" where r 26.6 says "shall"; its r 27.8(5) omits the glossary marker "(GL)"; its r 27.14 omits the closing note on r 26.7(3); and its r 45.13(3)(b)(ii)–(iii) run together on one line. None changes the meaning. Para 10 (new r 45.13(2A), orders "in any case where rule 26.6(6) applies") reaches only a claim that would normally be on the small claims track but is allocated to a track to which Section VI or VII of Part 45 applies, because r 45.13 is limited to such claims; that is narrow but not empty.
- **r 85.9(4)(b)–(c)** ("any other claimant to controlled goods", "the enforcement agent"): paragraph (4) applies only in the County Court, where writs of execution, and so "executed goods", do not arise and enforcement is by enforcement agents.
- **r 73.1(2)(ea), "relevant Designated Civil Judge":** substituted by S.I. 2024/839 r 16 (1 Oct 2024) for "Designated Civil Judge for Greater Manchester". "Relevant" is not defined, but the consent goes to who may act as a legal adviser, not to any decision in the proceedings, so no party's rights turn on identifying the judge.
- **rr 75.10–75.11:** replaced by the new r 75.9 from 1 October 2026 (S.I. 2026/817 r 25(7)). Both sites are correct.
- **Part 78:** revoked on 31 December 2020. The justice.gov.uk index says so.
- **r 82.17(4)** ("except for paragraphs (6) to (8)" of r 82.14): in rr 76.33(5), 79.29(5), 80.29(4) and 88.32(4) the paragraphs disapplied are the summary and consequences paragraphs of the consideration rule. r 82.17(4) disapplies r 82.14(6) (permission without a hearing after a section 6 finding) and (7)–(8) (summary and non-reliance direction), but leaves (9) (consequences where the relevant person declines to serve) and (10) to apply. The difference is consistent with s 8(2)–(3) of the Justice and Security Act 2013, which requires rules providing for those consequences, and the rule works as written "with any necessary modifications". It cannot be shown to be a slip.
- **r 82.32(2)(b), "Section 2 of this Part":** Part 82 numbers its Sections in Roman numerals, but the reference can only mean Section II (general provisions).
- **r 83.3(3), "12 months beginning with" 29 February:** r 83.3(3) uses the standard formula ("valid for the period of 12 months beginning with the date of its issue"), and the general law on calendar months covers 29 February. The Part 84 period is in reg 9 of the Taking Control of Goods Regulations 2013, not in the CPR.
- **r 87.1(2) and r 87.12(4)(a):** r 87.1(2) defines "judge" as a judge of the High Court "unless otherwise specified". r 87.12(4)(a) specifies otherwise ("a judge of the County Court", for an order under s 57 of the County Courts Act 1984), so the two are consistent.
- **r 87.12(4)(b)** ("supported by a witness statement or affidavit") and s 57(1) of the County Courts Act 1984 ("upon application on affidavit"): r 32.15(1) requires evidence by affidavit where an enactment requires it, so an application for an order under s 57 still needs an affidavit. The rule does not conflict with the Act.
- **rr 87.8(1), 87.12(2) and (3)** ("Practice Form No. 89", "No. 91", "No. 92"): S.I. 2022/783 r 33 omitted "as set out in Practice Direction 4" from 1 October 2022, when r 4 was substituted by the same instrument (r 5). Forms are now those approved by the Committee and published online by HMCTS (r 4(2)). The form numbers still identify the forms.
- **r 87.9(4)(b)** ("proceedings for committal of the party disobeying may be taken"): Part 81 has spoken of a "contempt application" since 1 October 2020, but an order of committal remains the punishment it provides for (r 81.9(1)). The warning is still accurate.
- **rr 87.4(1)(c) and 87.5(c):** "King's Bench Division" was substituted by S.I. 2023/105 r 40 from 6 April 2023. Both sites are correct.
- **r 88.28(3)(a):** the ". . ." after "the date on which" on legislation.gov.uk is The National Archives' usual marker for words omitted by S.I. 2015/877.
- **Trivial heading and contents mismatches:** r 24.4 ("application"/"applications"); r 26.14 ("and intermediate"/"and the intermediate"); r 29.9; r 32.16; r 35.5 and r 35.9 (contents table omits "a"); r 36.20 ("Lump"); r 40.10 ("acknowledgement"/"acknowledgment"); r 87.2 ("the writ"/"a writ"); r 87.3 ("by a judge"/"by a single judge"); r 87.12 ("or answer a charge"/"or to answer a charge").
