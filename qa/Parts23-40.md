# QA findings — CPR Parts 23–40

- **Range:** Parts 23–40 (folders `CPR/Part23` … `CPR/Part40`)
- **Date checked:** 14 December 2026
- **Method:** each Part fetched fresh from `https://www.legislation.gov.uk/uksi/1998/3132/part/NN` and `https://www.justice.gov.uk/courts/procedure-rules/civil/rules/partNN`. HTML stripped, annotation markers removed, then a word-level diff of the two texts. Contents tables were compared with body headings, and cross-reference parentheticals with the headings of the rules they cite. Where it mattered, the amending S.I. as made was checked on legislation.gov.uk (S.I. 2000/221, 2000/2092, 2004/1306, 2014/407 r 16, 2023/105 r 19, 2023/788; CPR as made, rr 26.6, 27.1, 31.8).

| Part | legislation.gov.uk currency | justice.gov.uk footer date | # A items | # B items |
|---|---|---|---|---|
| 23 | 14 Dec 2026 | Sunday, 1 October 2023 | 1 | 0 |
| 24 | 14 Dec 2026 | Sunday, 1 October 2023 | 0 | 0 |
| 25 | 12 Dec 2026 | Friday, 8 December 2023 | 1 | 0 |
| 26 | 14 Dec 2026 | Saturday, 6 April 2024 | 3 | 0 |
| 27 | 14 Dec 2026 | Sunday, 1 October 2023 | 3 | 2 |
| 28 | 14 Dec 2026 | Thursday, 2 May 2024 | 0 | 0 |
| 29 | 14 Dec 2026 | Sunday, 1 October 2023 | 1 | 0 |
| 30 | 14 Dec 2026 | Thursday, 6 April 2023 | 1 | 3 |
| 31 | 14 Dec 2026 | Saturday, 6 April 2024 | 3 | 3 |
| 32 | 14 Dec 2026 | Wednesday, 14 April 2021 | 1 | 0 |
| 33 | 14 Dec 2026 | Monday, 30 January 2017 | 1 | 0 |
| 34 | 14 Dec 2026 | Sunday, 1 October 2023 | 1 | 1 |
| 35 | 14 Dec 2026 | Monday, 31 May 2021 | 0 | 1 |
| 36 | 14 Dec 2026 | Tuesday, 17 October 2023 | 0 | 3 |
| 37 | 14 Dec 2026 | Monday, 30 January 2017 | 0 | 0 |
| 38 | 14 Dec 2026 | Sunday, 1 October 2023 | 0 | 0 |
| 39 | 13 Dec 2026 | Sunday, 1 October 2023 | 1 | 2 |
| 40 | 12 Dec 2026 | Sunday, 1 October 2023 | 2 | 1 |

On every Part, the only outstanding effects listed on legislation.gov.uk are rr 77.1A(c) and 77.2A (S.I. 2026/97). Neither is in this range.

**Footer dates.** The justice.gov.uk footer dates do not tell you how current a page is. For example, the Part 30 page ("6 April 2023") carries the S.I. 2025/893 and S.I. 2026/817 wording in r 30.8. The Part 31 page ("6 April 2024") carries r 31.12A (S.I. 2026/97, 6.4.2026) and most of the S.I. 2026/817 wording. The Part 23 page ("1 October 2023") carries the S.I. 2026/817 words in r 23.8(4)–(5).

**Contents tables.** In many Parts the "Contents of this Part" table on legislation.gov.uk no longer matches the body. Where the table was amended, legislation.gov.uk shows an annotation (for example r 31.12A, r 34.7A, r 40.8A). Where there is no annotation, I checked the inserting or substituting S.I. as made. In every case checked, the instrument did not touch the table. So these gaps are in the official text (A1/A2), not editorial slips by The National Archives. The exceptions are r 23.8 and r 40.8A, where legislation.gov.uk itself has gone wrong (A4).

---

## Part 23

### r 23.8 heading: legislation.gov.uk body heading not updated
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): the body heading reads "Applications which may be dealt with without a hearing". The contents entry reads "Applications which may be decided without a hearing".
- **S.I. 2023/788 as made:** r 14(1)(b): "in the entry for rule 23.8, for “dealt with” substitute “decided”". r 14(8): "For rule 23.8 substitute— Applications which may be decided without a hearing".
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): body heading and contents entry both read "Applications which may be decided with without a hearing": "decided" is correct, but a stray "with" appears in both places (B3).
- **History:** r 23.8 substituted by S.I. 2023/788 r 14(8) (1.10.2023, immediately after S.I. 2023/572).
- **Issue:** The substituted r 23.8 carries the heading "…decided without a hearing". legislation.gov.uk still shows the pre-2023 words "dealt with" in the body heading, even though it has annotated the whole rule as substituted. This is an editorial slip for The National Archives.
- **Lean:** `CPR/Part23/Main.lean`, module docstring `## Source check` (lines 50–51). Its statement that the body heading reads "dealt with" "on both sites" is wrong for justice.gov.uk, which reads "decided". It is docstring only; no declaration is affected.
- **Confidence:** high

**B3 (Part 23):** straight/curly quotation marks around the definitions in r 23.1; stray `".` after r 23.8(5); stray "with" in the contents entry for r 23.8; glossary marker "(gl)" lower case on legislation.gov.uk in r 23.10(1).

---

## Part 24

No A or B items. Word-for-word agreement apart from punctuation. The r 24.4 contents entry ("Timing of application and hearing") differs from the body ("Timing of applications and hearing"), but both come from S.I. 2023/788 Sch. 2 and the difference is trivial.

**B3 (Part 24):** "t o be filed" split word in r 24.5; footnote "1196c.31" for 1996 c. 31.

---

## Part 25

### r 25.14(1) and r 25.18(1): model order "approved in accordance with rule 4(1)"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 12 Dec 2026): r 25.14(1) reads "the model order in the form approved in accordance with rule 4(1), modified as appropriate". r 25.18(1) has the same words for the model search and imaging order.
- **History:** Part 25 substituted by S.I. 2025/106 (6.4.2025). Same text on justice.gov.uk.
- **Issue:** Part 4 is a single rule. r 4(1) only says that "“forms” includes model orders". Approval of forms by the Rule Committee is in r 4(2). The cross-reference probably means r 4(2), or r 4 as a whole.
- **Suggested fix:** read "rule 4(2)" (or "rule 4").
- **Lean:** not modelled.
- **Confidence:** medium. A reader could take r 4(1) as the provision that brings model orders within "forms" that are then approved under r 4(2). Committee to decide.

**B3 (Part 25):** footnote markers "(opens in a new tab)" run into the text after Act names.

---

## Part 26

### r 26.9(10)(b): small clinical negligence claims with liability admitted must go to the multi-track
- **Category:** A3
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(10) A claim must be allocated to the multi-track where that claim is— … (b) one which includes a claim for clinical negligence, unless— (i) the claim is one which would normally be allocated to the intermediate track; (ii) there has been an admission of liability in full … and (iii) the admission … is made in the defendant’s letter of response …, provided that the defendant has not raised a defence to the claim under the Limitation Act 1980".
- **History:** Part 26 substituted by S.I. 2023/572 (1.10.2023). (b)(i)–(iii) as amended by S.I. 2024/106 r 6(2) (6.4.2024). Unchanged since. Same text on justice.gov.uk.
- **Issue:** The exception applies only to a claim that "would normally be allocated to the intermediate track". Worked example:
  - A £5,000 clinical negligence claim, with liability admitted in full in the letter of response and no limitation defence, would normally be on the fast track. If the PSLA is £1,500 or less it would be on the small claims track (r 26.9(1)(a)(ii)(cc), r 26.9(5)).
  - r 26.9(5) is "Subject to paragraphs (6) and (10)", and (10) says "must". So the claim must be allocated to the multi-track.
  - A £50,000 claim on the same facts stays on the intermediate track.
  - The smaller, admitted claim therefore gets the heavier track and costs regime.
- **Suggested fix:** read (b)(i) as "the claim is one which would, but for this paragraph, normally be allocated to the small claims track, the fast track or the intermediate track". Alternatively, confirm that sub-£25,000 clinical negligence claims are meant to go to the multi-track.
- **Lean:** `CPR/Part26/Main.lean`, `MultiTrackGrounds.apply` (line 343, with the "Modelling choice" docstring) and the two `example`s after "r 26.9(10)(b) read literally" (around lines 739–750): £50,000 gives `.intermediate`; £5,000 gives `.multi`.
- **Confidence:** high that this is the literal effect. Medium that it is unintended, because the policy for low-value clinical negligence may explain it; the Committee should confirm.

### r 26.9(10)(d): garbled list item ("a claim is one")
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(10) A claim must be allocated to the multi-track where that claim is— … (d) a claim is one the court could order to be tried by jury if satisfied that there is in issue a matter set out in section 66(3) …".
- **History:** S.I. 2023/572 Sch. 1 (1.10.2023). Same on justice.gov.uk.
- **Issue:** Read with the lead-in, this gives "where that claim is … a claim is one the court could order to be tried by jury". The verb is duplicated and the sentence does not parse. The other limbs read "(a) a mesothelioma claim…", "(b) one which includes…", "(c) a claim for damages…".
- **Suggested fix:** read "(d) one which the court could order to be tried by jury …".
- **Lean:** `CPR/Part26/Main.lean`, field `MultiTrackGrounds.juryTriable`. The meaning is clear and the model is unaffected.
- **Confidence:** high

### r 26.15 Table 1, complexity band 2(b): "Protocol … apply"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(b) personal injury claims to which the Pre-action Protocol for Resolution of Package Travel Claims apply".
- **History:** S.I. 2023/572 Sch. 1 (1.10.2023). Same on justice.gov.uk.
- **Issue:** The subject is a single Protocol, so the verb should be "applies". This is grammatical only.
- **Suggested fix:** read "applies".
- **Lean:** not modelled at this level.
- **Confidence:** high

**Observation: PD 51ZE (not a discrepancy).** Practice Direction 51ZE (justice.gov.uk, "Updated: Thursday, 1 October 2026") is made under r 51.2. It runs a small claims automatic-referral-to-mediation pilot "from 22 May 2024 to 6 April 2027" for claims issued on or after 22 May 2024 (para 2). For pilot claims it modifies rr 26.6, 27.8 (new (7)), 27.14 (new (2A)) and 45.13 (new (2A)), and sets out the modified rules in an annex (paras 4–10).
- The rule text of r 26.6 is unamended on legislation.gov.uk, which does not show practice directions. Neither the legislation.gov.uk Part 26/27 pages nor the justice.gov.uk Part 26/27 pages mention PD 51ZE.
- A reader of either rules page would therefore not learn that, for most small claims issued since 22 May 2024, referral to mediation is automatic.
- Lean: modelled alongside the rule text in `CPR/Part26/Procedure.lean` (`pilotApplies`, `referredUnderPilot` …) and `CPR/Part27/Main.lean` (`compliesUnderPilot`, `withPilotMediation`).
- This confirms the PROGRESS.md correction: r 26.6 itself was not amended in May 2024.

**B3 (Part 26):** footnote markers run into the text; the tables in rr 26.15–26.16 are laid out differently (same words).

---

## Part 27

### Note to r 27.1(2): misnamed Act, misplaced bracket, and repair test not matching r 26.9(1)(b)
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
- **Lean:** `CPR/Part27/Main.lean`, `## Source check` (lines 60–64). The operative test is modelled by `Part26.Claim.repairWithinSmall`.
- **Confidence:** high

### Note after r 27.14: stale reference to r 26.7(3) consent allocation
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(Rule 26.7(3) allows the parties to consent to a claim being allocated to a track where the financial value of the claim exceeds the limit for that track)".
- **Current r 26.7(3):** "If— (a) a claim is referred to the Mediation Service pursuant to rule 26.6; and (b) the court has not been notified in writing that a settlement has been agreed, the claim shall be allocated … no later than four weeks from the date on which the last directions questionnaire is filed."
- **justice.gov.uk:** does not print the note (it does print the dangling "unless paragraph (5) applies" in r 27.14(1); see below).
- **History:** the note has been in the text since 1999, when r 26.7(3) required consent to allocate above a track's limit. Part 26 was substituted by S.I. 2023/572 (1.10.2023). The new Part 26 has no consent rule, and r 26.7(3) is now about allocation after mediation. Consent-to-small-claims in r 27.14(5)–(6) was removed in 2013 (S.I. 2013/262 r 9(c)).
- **Issue:** The note points to a power that no longer exists and could mislead parties into thinking that consent allows allocation above a track's limit, or is needed for it. Under the current rules, the parties' views are only a factor (r 26.13(1)(h)).
- **Suggested fix:** omit the note.
- **Lean:** `CPR/Part26/Main.lean`, `Claim.mayAllocate` (line 810, docstring); `CPR/Part27/Main.lean` `## Source check`. The note is not modelled as law.
- **Confidence:** high

### r 27.14: two paragraphs "(3)" shown; annotation typo
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): the live paragraph "(3) A party’s rejection of an offer in settlement will not of itself constitute unreasonable behaviour…" is followed by "F41(3) . . . . ." (the old (3), omitted). Annotation F36 reads "S.I. 2012/2208), rues 1, 4(b)(iii)".
- **History:** On 2.10.2006, S.I. 2006/1689 r 5(b) omitted the old r 27.14(3) and r 5(c) renumbered (2A) as (3).
- **Issue:** Showing the omitted old (3) after the live (3) gives two paragraphs numbered (3) in sequence, which is confusing. The dotted line for an omitted paragraph that has been replaced by a renumbered one adds nothing. "rues" should be "rules". These are for The National Archives.
- **Lean:** n/a
- **Confidence:** high (that the display is confusing; the record itself is accurate)

### r 27.5: note on expert's fees still printed on justice.gov.uk
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): r 27.5 ends "…without the permission of the court." (annotation F15: words omitted).
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "( Rule 27.14(3)(d) provides for the payment of an expert’s fees)".
- **History:** words omitted by S.I. 2012/2208 r 4(a) (1.10.2012). The provision is now r 27.14(2)(f).
- **Issue:** justice.gov.uk prints a revoked note with a cross-reference that no longer works.
- **Lean:** `CPR/Part27/Main.lean`, `## Source check` (lines 65–67); not modelled.
- **Confidence:** high

### r 27.14(1): "unless paragraph (5) applies" (justice.gov.uk relic)
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(1) This rule applies to any case which has been allocated to the small claims track F19...."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "(1) This rule applies to any case which has been allocated to the small claims track unless paragraph (5) applies".
- **History:** words omitted, with r 27.14(5)–(6), by S.I. 2013/262 r 9(c) (1.4.2013). The PD 51ZE annex prints r 27.14(1) without the words as well.
- **Issue:** This is not a slip in the rules. The dangling "(5)" exists only on justice.gov.uk, which has kept words revoked in 2013. Earlier project notes that blamed the rule should be read accordingly.
- **Lean:** `CPR/Part27/Main.lean`, `r27_14Applies` (line 441), `r27_14Applies_iff`.
- **Confidence:** high

**B3 (Part 27):**
- r 27.2(1)(h) missing ")" after "proceedings".
- r 27.14(2)(g) still ends "; and" on justice.gov.uk, although "and" was omitted by S.I. 2012/2208 r 4(b)(i). This is strictly superseded text, but the meaning is unchanged.
- rr 27.12–27.13 shown as "Rules 27.12 and 27.13 are revoked".
- Single quotation marks used around "the RTA Protocol".

---

## Part 28

No A or B items. The 2023 substitution and the S.I. 2024/106 and S.I. 2024/839 changes are on both sites.

**B3 (Part 28):** r 28.2(2) printed "2)"; r 28.14(3)(a) printed "Omitted".

---

## Part 29

### Contents table: headings not updated for rr 29.6, 29.8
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
- **Lean:** `CPR/Part29/Main.lean`, `## Source check` (lines 38–40).
- **Confidence:** high (no table annotation on legislation.gov.uk)

---

## Part 30

### Contents table: r 30.8 still listed as "Certiorari or prohibition"
- **Category:** A2. The candidate list had this as a legislation.gov.uk contents issue; the stale entry is in fact in the official text.
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): the contents table reads "Certiorari or prohibition | Rule 30.8". The body heading is "Transfer of competition law claims".
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): "Transfer of competition law claims | Rule 30.8". This is an editorial correction by the publisher.
- **History:**
  - The original r 30.8 (certiorari or prohibition) was revoked by S.I. 2000/2092 r 14.
  - A new r 30.8 was substituted by S.I. 2004/1306 r 5 (1.6.2004).
  - I checked both instruments as made: neither amends the Part 30 contents table. legislation.gov.uk shows only the S.I. 2014/407 amendment to the r 30.2 entry.
- **Issue:** The official contents table still names a rule revoked in 2000. legislation.gov.uk is reproducing the text faithfully.
- **Suggested fix:** in the contents table, for "Certiorari or prohibition" substitute "Transfer of competition law claims".
- **Lean:** `CPR/Part30/Main.lean`, `## Source check` (lines 53–55).
- **Confidence:** high

### r 30.1 and r 30.3(1)(a): pre-2014 county court wording and revoked note
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): r 30.1(1) reads "between the High Court and the County Court". r 30.3(1)(a) reads "(transfer between the High Court and the County Court)". The note after r 30.1(1) is omitted.
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): r 30.1(1) reads "between the High Court and the county courts". The note reads "(Rule 26.2 provides for automatic transfer in certain cases)". r 30.3(1)(a) reads "(transfer between the High Court and a county court)".
- **History:**
  - "the County Court" substituted by S.I. 2014/407 r 4(a) (22.4.2014).
  - The note was omitted by S.I. 2011/3103 r 10 (19.3.2012). r 26.2 (automatic transfer) no longer exists in that form.
- **Issue:** superseded pre-2014 wording, and a revoked note with a dead cross-reference.
- **Lean:** `CPR/Part30/Main.lean`, `## Source check` (lines 38–41) and the r 30.1 section docstring; docstring only.
- **Confidence:** high

### r 30.2(2)–(3): wrong-county-court power still printed
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "F13(2) . . . ." and "(3) An application for an order under paragraph (1) F14... must be made to the County Court hearing centre where the claim is proceeding."
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): "(2) If proceedings have been started in the wrong county court, a judge of the county court may order that the proceedings – (a) be transferred … (b) continue … or (c) be struck out." and "(3) An application for an order under paragraph (1) or (2) must be made…".
- **History:** r 30.2(2) omitted by S.I. 2014/407 r 15(c)(iii). The words "or (2)" in r 30.2(3) were omitted by r 15(c)(iv)(aa) of the same instrument (22.4.2014).
- **Issue:** justice.gov.uk prints a power that has not existed since 2014, including a power to strike out.
- **Lean:** `CPR/Part30/Main.lean`, section docstring before `applicationVenue` (line 191). `WrongCentreOrder` and `mayMakeWrongCentreOrder` have been removed.
- **Confidence:** high

### r 30.8(1): "of of"
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "raises an issue relating to the application of Chapter I or II of Part I of the Competition Act 1998".
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): "relating to the application of of Chapter I or II of Part I of the Competition Act 1998[2]or to a claim under section 101…".
- **Issue:** a duplicated word, and a footnote marker run into the text. These are misprints on justice.gov.uk only.
- **Lean:** `CPR/Part30/Main.lean`, `## Source check` (line 49).
- **Confidence:** high

**B3 (Part 30):** "section 40(2)" for "s.40(2)" in r 30.3(1)(a); "1998or".

---

## Part 31

### r 31.5 closing note: stale r 28.3 reference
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
- **Lean:** `CPR/Part31/Main.lean`, `## Source check` (lines 79–82); not modelled.
- **Confidence:** high

### Contents table: r 31.5 heading stale; r 31.23 missing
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

### r 31.23 heading: "False, disclosure statements"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): body heading "False, disclosure statements".
- **justice.gov.uk:** "False disclosure statements".
- **History:** S.I. 2000/221 r 16 as made (legislation.gov.uk transcription) reads "False, disclosure statements".
- **Issue:** a stray comma in the heading.
- **Suggested fix:** read "False disclosure statements".
- **Lean:** n/a
- **Confidence:** medium. It is on the legislation.gov.uk transcription of the S.I. as made; I did not check the printed copy.

### r 31.5: closing note not printed on justice.gov.uk
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): r 31.5 ends with the note quoted above ("(The court may make an order requiring standard disclosure under rule 28.3 …)").
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): r 31.5 ends at "(9) … will apply in addition to paragraphs (3) to (8)." There is no note.
- **Issue:** justice.gov.uk drops a note that is in the official text. The note is itself stale (A2 above), so the practical effect is small.
- **Lean:** `CPR/Part31/Main.lean`, `## Source check`.
- **Confidence:** high

### rr 31.17(5)(a) and 31.19(3): S.I. 2026/817 gender-neutral wording not applied
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): r 31.17(5)(a) reads "no longer in their control". r 31.19(3) reads "that they have a right or a duty … (a) that they have such a right or duty; and (b) the grounds on which they claim that right or duty".
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): "no longer in his control"; "claim that he has a right … (a) that he has such a right or duty; and (b) the grounds on which he claims that right or duty".
- **History:** substituted by S.I. 2026/817 r 10(11)(b) and r 10(12) (1.10.2026). justice.gov.uk applies the other S.I. 2026/817 substitutions in Part 31, including r 31.17(4)(b).
- **Issue:** partial update. There is no change of substance.
- **Lean:** `CPR/Part31/Main.lean`, `## Source check` (lines 68–71, 85–86). Its statement that the page carried the gender-neutral wording "throughout" is not quite right.
- **Confidence:** high

### r 31.23(2): Attorney General / permission limb still printed
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): r 31.23 has only paragraph (1) in force ("F60" annotation: r 31.23(2) omitted).
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): "2 Proceedings under this rule may be brought only – a by the Attorney General; or b with the permission of the court."
- **History:** r 31.23(2) omitted by S.I. 2012/2208 r 5(b) (1.10.2012). Permission now comes from r 81.3(5)(b) for any applicant.
- **Issue:** justice.gov.uk prints a limb revoked in 2012. It suggests that the Attorney General needs no permission, and it drops the paragraph brackets.
- **Lean:** `CPR/Part31/Applications.lean`, `FalseStatement` (line 347), `FalseStatement.applicationMayProceed` (line 365), `needs_permission` (line 377).
- **Confidence:** high

**B3 (Part 31):** r 31.14 note "(Rule 35.10(4) …)" placed after (2) rather than after (1)(e); "(e) Revoked" shown; straight quotation marks around "document" and "copy".

---

## Part 32

### Contents table: r 32.20 missing
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): the table ends "Notice to admit or produce documents | Rule 32.19". The body contains r 32.20, "Notarial acts and instruments".
- **justice.gov.uk** (footer "Updated: Wednesday, 14 April 2021"): lists "Notarial acts and instruments | Rule 32.20" (editorial).
- **History:** r 32.20 inserted by S.I. 2005/2292 r 36 (1.10.2005). No amendment to the table is recorded.
- **Suggested fix:** insert the entry. (Trivially, the r 32.16 entry says "Form of affidavit" where the body says "Form of affidavits".)
- **Lean:** n/a
- **Confidence:** high

**B3 (Part 32):** none of note (glossary markers only).

---

## Part 33

### Contents table: r 33.9 missing
- **Category:** A1 (omission in the official table). The candidate list had this as a legislation.gov.uk contents issue; the missing entry is in fact in the official text.
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): the table ends "Evidence of consent of trustee to act | Rule 33.8". The body contains r 33.9, "Human Rights".
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): lists "Human Rights | Rule 33.9" (editorial).
- **History:** r 33.9 inserted by S.I. 2000/2092 r 15 (2.10.2000). Checked as made: the instrument does not amend the Part 33 table.
- **Issue:** The official contents table has never listed r 33.9. legislation.gov.uk reproduces the text faithfully.
- **Suggested fix:** insert "Human Rights | Rule 33.9".
- **Lean:** `CPR/Part33/Main.lean`, `## Source check` (lines 40–42). The rule is modelled from line 409.
- **Confidence:** high

**B3 (Part 33):** footnote numbers run into years ("19951", "19723").

---

## Part 34

### Contents table: Section structure and r 34.13A not shown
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

### r 34.16(2): Hague Evidence Convention definition garbled; footnote says it was omitted
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(a) “the 1975 Act” means the Evidence (Proceedings in Other Jurisdictions) Act 1975; and (b) “the Hague Evidence Convention” means the Hague Convention of 18 March 1970 …".
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "(a) ‘the 1975 Act’ means … Act 1975(2); the Hague Evidence Convention” means the Hague Convention of 18 March 1970 …". The footnote reads: "Rule 34.16(2) was amended by S.I. 2019/521 … which omitted sub-paragraph (b) and “and” at the end of sub-paragraph (a)."
- **History:** S.I. 2019/521 reg 12(5)(b) omitted (b). S.I. 2020/747 r 9(3) re-inserted "; and" and (b), both on 31.12.2020, immediately after.
- **Issue:** justice.gov.uk prints the definition without its letter "(b)", without "and", and with an unbalanced quotation mark. Its footnote says the definition was omitted, which leaves out the 2020 re-insertion.
- **Lean:** not affected (`CPR/Part34/Main.lean` `## Source check`).
- **Confidence:** high

**B3 (Part 34):** footnote numbers run into the text ("20023", "Section5"); r 34.1(1)(a) "or to produce" for "or produce"; Section III headings shown without the dotted omissions.

---

## Part 35

No A items. r 35.4(3A) and r 35.5(2) still name only the small claims and fast tracks. That looks deliberate, given r 26.9(7)(c)(ii) (up to two experts per party on the intermediate track), so it is not flagged.

### r 35.4: note on PD 35 para 7 missing from justice.gov.uk
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): after r 35.4(3A), "(Paragraph 7 of Practice Direction 35 sets out some of the circumstances the court will consider when deciding whether expert evidence should be given by a single joint expert.)".
- **justice.gov.uk** (footer "Updated: Monday, 31 May 2021"): r 35.4(3A) is followed directly by (3B). There is no note.
- **History:** "Rule 35.4(3A) and words inserted" by S.I. 2009/2092 r 5(g) (1.10.2009).
- **Issue:** a note that has been in the official text since 2009 is missing.
- **Lean:** `CPR/Part35/Main.lean`, `## Source check` (lines 38–41).
- **Confidence:** high

**B3 (Part 35):** "1984as".

---

## Part 36

No A items. Section II is rr 36.22–36.24 and Section III is rr 36.25–36.31 on both sites.

### r 36.13(1): revoked note on r 36.20 still printed
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): r 36.13(1) is followed directly by (2) (annotation F15: words omitted).
- **justice.gov.uk** (footer "Updated: Tuesday, 17 October 2023"): "(Rule 36.20 makes provision for the costs consequences of accepting a Part 36 offer in certain personal injury claims where the claim no longer proceeds under the RTA or EL/PL Protocol.)"
- **History:** words omitted by S.I. 2023/572 r 12(6) (1.10.2023). r 36.20 is now "Deduction of benefits and lump sum payments".
- **Issue:** a revoked note pointing to the wrong rule.
- **Lean:** `CPR/Part36/Main.lean`, `## Source check` (lines 92–93).
- **Confidence:** high

### r 36.17(8): cross-reference r 36.21 (should be r 36.24)
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(8) Paragraph (3) does not apply to a soft tissue injury claim to which rule 36.24 applies."
- **justice.gov.uk** (footer "Updated: Tuesday, 17 October 2023"): "(8) Paragraph (3) does not apply to a soft tissue injury claim to which rule 36.21 applies."
- **History:** word substituted by S.I. 2023/788 r 19(3) (1.10.2023, immediately after S.I. 2023/572). r 36.21 is now "Cases in which the offeror’s costs have been limited to court fees".
- **Issue:** justice.gov.uk has the pre-renumbering cross-reference.
- **Lean:** `CPR/Part36/Consequences.lean`, field `Exclusions.softTissue36_21` (line 235). The name is kept for API stability; its docstring is corrected.
- **Confidence:** high

### r 36.28(b): cross-reference r 45.18 (should be r 45.29)
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(b) has the consequences set out in this Section only in relation to the fixed costs of the Stage 3 Procedure as provided for in rule 45.29, and not in relation to the costs of any appeal…".
- **justice.gov.uk** (footer "Updated: Tuesday, 17 October 2023"): "…as provided for in rule 45.18, and not in relation to…".
- **History:** S.I. 2023/572 r 12(14) (1.10.2023). The current r 45.29 is "Amount of fixed costs" (Tables 10 and 11).
- **Issue:** justice.gov.uk has the pre-2023 Part 45 cross-reference.
- **Lean:** `CPR/Part36/FixedCosts.lean`, docstring of `protocolOfferInclusiveOfInterest`.
- **Confidence:** high

**B3 (Part 36):** footnote numbers run into years ("19342", "19964"); Section and sub-heading capitalisation differs. (Trivially, the legislation.gov.uk contents entry for r 36.20 reads "Lump sum payments" with a capital L.)

---

## Part 37

No A or B items.

**B3 (Part 37):** justice.gov.uk numbers the single paragraph of r 37.3 "(1)". legislation.gov.uk prints "37.3 Money paid into court … except where— (a) … (b) …".

---

## Part 38

No A or B items.

**B3 (Part 38):** r 38.5(2) drops "the": justice.gov.uk "Subject to rule 38.4, claim is brought to an end" against legislation.gov.uk "Subject to rule 38.4, the claim is brought to an end". The meaning is unchanged.

---

## Part 39

### r 39.9(4): "rule 39(2)" (both sites)
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 13 Dec 2026): "(4) Where the person requiring the transcript or transcripts is not a party to the proceedings and the hearing or any part of it was held in private under rule 39(2), paragraph (3) of this rule does not apply unless the court so orders."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): identical ("under rule 39(2)").
- **History:** rr 39.8–39.10 inserted by S.I. 2019/342 r 9 (6.4.2019). Not amended since.
- **Issue:** There is no "rule 39"; the CPR number rules "39.N". The power to sit in private is in r 39.2(3), so the intended reference is to r 39.2.
- **Suggested fix:** read "under rule 39.2" (or "rule 39.2(3)").
- **Lean:** `CPR/Part39/Main.lean`, `TranscriptRequest.entitled` (line 613, "Modelling choice" docstring reading it as r 39.2), `nonparty_private_needs_order` (line 617).
- **Confidence:** high

### r 39.2(4): "that person" for "any person"
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 13 Dec 2026): "(4) The court must order that the identity of any person shall not be disclosed if, and only if, it considers non-disclosure necessary to secure the proper administration of justice and in order to protect the interests of any person."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "4) The court must order … in order to protect the interests of that person."
- **History:** words substituted by S.I. 2023/788 r 21(2) (1.10.2023, immediately after S.I. 2023/572).
- **Issue:** This is a change of substance missing from justice.gov.uk. Under the official text, the person protected need not be the person whose identity is withheld. (The paragraph also lacks its opening bracket.)
- **Lean:** `CPR/Part39/Main.lean`, `AnonymityApplication` (line 213) and `AnonymityApplication.mustOrder` (line 225); docstrings corrected.
- **Confidence:** high

### r 39.4: descriptive parentheticals out of date
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 13 Dec 2026): "in accordance with rule 28.5 (fixing or confirming the trial date and giving directions F13...) or rule 29.8 (setting a trial timetable and F14...confirming the trial date or week—multi-track)".
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "rule 28.5 (confirming the trial date and giving directions) or rule 29.8 (setting a trial timetable and fixing or confirming the trial date or week – multi-track)".
- **History:**
  - "28.5" substituted and words ("– fast track") omitted by S.I. 2023/572 r 13 (1.10.2023).
  - "fixing or" in the r 29.8 parenthetical omitted by S.I. 2013/1974 r 16 (1.10.2013).
- **Issue:** Both sites cite rr 28.5 and 29.8, and those references are correct; there is no A item. justice.gov.uk has the "fixing or" words the wrong way round between the two parentheticals.
- **Lean:** `CPR/Part39/Main.lean`, `## Source check` (lines 47–50); no effect on the model.
- **Confidence:** high

**B3 (Part 39):** stray `".` after r 39.10(2); "(opens in a new tab)" after www.judiciary.uk; footnote marker after "Contempt of Court Act 1981".

---

## Part 40

### Contents table: "tay of execution and other relief"
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 12 Dec 2026): the contents entry reads "tay of execution and other relief | Rule 40.8A". The body heading reads "Stay of execution and other relief".
- **S.I. 2014/407 r 16(a)(i) as made:** "after the entry for rule 40.8, insert— “Stay of execution and other relief | Rule 40.8A”".
- **justice.gov.uk:** "Stay of execution and other relief | Rule 40.8A".
- **Issue:** legislation.gov.uk has dropped the initial "S" when applying the amendment. This is for The National Archives.
- **Lean:** n/a
- **Confidence:** high

### Contents table: r 40.20 (Section III, declaratory judgments) missing
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 12 Dec 2026): the table (substituted by S.I. 2000/221 Sch. 4) ends "Party may object to report | Rule 40.19". The body contains "III DECLARATORY JUDGMENTS … 40.20 The court may make binding declarations whether or not any other remedy is claimed."
- **justice.gov.uk:** lists "Declaratory Judgments | Rule 40.20" (editorial).
- **History:** Section III inserted by S.I. 2001/256 r 13 (26.3.2001). No later amendment to the table is recorded.
- **Suggested fix:** insert "III Declaratory judgments" and "Declaratory judgments | Rule 40.20". (Trivially, the r 40.10 entry says "acknowledgement" where the body says "acknowledgment".)
- **Lean:** n/a
- **Confidence:** high

### r 40.2(4): revoked note on PD 52 para 4.3B still printed
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 12 Dec 2026): r 40.2(4)(d) is followed by "F18. . . . ." (words omitted).
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "(Paragraph 4.3B of Practice Direction 52 deals with the court’s power to adjourn a hearing where a judgment or order is handed down and no application for permission to appeal is made at that hearing)".
- **History:** omitted by S.I. 2012/2208 r 7 (1.10.2012). PD 52 itself was replaced by PDs 52A–52E in 2012. The adjournment power is now in r 40.2(3) ("or any adjournment of that hearing", S.I. 2021/855 r 8).
- **Issue:** justice.gov.uk prints a revoked note pointing to a practice direction that no longer exists.
- **Lean:** `CPR/Part40/Main.lean`, `## Source check` (lines 61–64); notes not modelled.
- **Confidence:** high

**B3 (Part 40):** footnote numbers run into years ("18381", "19842", "19783"); r 40.2(4)(a) printed "omitted"; straight/single quotation marks around defined terms.

---

## Candidates checked and not entered as A items

- r 27.14(1) "unless paragraph (5) applies": justice.gov.uk only (B1, Part 27).
- r 30.2(2)–(3), r 31.23(2), r 36.17(8), r 36.28(b), r 39.2(4), r 40.2(4) note: justice.gov.uk only (B1).
- r 39.4 cross-references: correct on legislation.gov.uk; only the parentheticals differ on justice.gov.uk (B1).
- r 30.8 and r 33.9 contents entries: confirmed, but the stale or missing entries are in the official text (A2/A1), not legislation.gov.uk editorial slips.

**Trivial heading and contents mismatches not entered as items:** r 24.4 ("application"/"applications"); r 26.14 ("and intermediate"/"and the intermediate"); r 29.9; r 32.16; r 35.5 and r 35.9 (contents table omits "a"); r 36.20 ("Lump"); r 40.10 ("acknowledgement"/"acknowledgment").
