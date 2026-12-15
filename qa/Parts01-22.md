# QA findings — CPR Parts 1–22

- **Range:** Parts 1–22 (folders `CPR/Part01` … `CPR/Part22`)
- **Date checked:** 14 December 2026
- **Method:** each Part fetched fresh from `https://www.legislation.gov.uk/uksi/1998/3132/part/N` and `https://www.justice.gov.uk/courts/procedure-rules/civil/rules/partNN`. HTML stripped, annotation markers removed, then a word-level diff of the two texts. Contents tables compared with the rules in the body. Every rule-number cross-reference inside Parts 1–22 checked to see that the rule and paragraph exist. Lists checked for missing or stray "and"/"or". Where it mattered, the amending instrument as made was checked on legislation.gov.uk (S.I. 2000/221 Sch 2; 2011/88 r 4; 2011/1045 art 18; 2019/521 reg 4; 2020/747 r 4; 2022/101 Sch 2; 2022/783 r 3; 2023/105 rr 12–14 and explanatory note and memorandum; 2023/788 r 5; 2024/106 r 3; 2024/839 r 3; 2025/893 r 4). Also checked: CPR rr 2.5, 6.7, 6.26, 8.9, 12.4, 12.11, 19.2, 21.3 and 21.12 at earlier dates; State Immunity Act 1978 s 12; Constitutional Reform Act 2005 s 140 and Sch 11 para 1; Civil Jurisdiction and Judgments Order 2001 Sch 1.

| Part | legislation.gov.uk currency | justice.gov.uk footer date | # A items | # B items |
|---|---|---|---|---|
| 1 | 14 Dec 2026 | Tuesday, 1 October 2024 | 1 | 0 |
| 2 | 13 Dec 2026 | Sunday, 1 October 2023 | 3 | 4 |
| 3 | 14 Dec 2026 | Tuesday, 5 September 2023 | 1 | 1 |
| 4 | 14 Dec 2026 | Thursday, 6 April 2023 | 0 | 0 |
| 5 | 14 Dec 2026 | Thursday, 6 July 2023 | 2 | 0 |
| 6 | 14 Dec 2026 | Thursday, 6 April 2023 | 5 | 5 |
| 7 | 14 Dec 2026 | Monday, 11 March 2024 | 1 | 0 |
| 8 | 14 Dec 2026 | Saturday, 6 April 2024 | 1 | 1 |
| 9 | 14 Dec 2026 | Monday, 30 January 2017 | 0 | 0 |
| 10 | 14 Dec 2026 | Thursday, 6 April 2023 | 1 | 0 |
| 11 | 14 Dec 2026 | Monday, 30 January 2017 | 0 | 0 |
| 12 | 14 Dec 2026 | Friday, 17 November 2023 | 6 | 1 |
| 13 | 14 Dec 2026 | Wednesday, 14 April 2021 | 2 | 3 |
| 14 | 14 Dec 2026 | Sunday, 1 October 2023 | 0 | 0 |
| 15 | 14 Dec 2026 | Saturday, 6 April 2024 | 0 | 0 |
| 16 | 10 Dec 2026 | Sunday, 1 October 2023 | 0 | 0 |
| 17 | 14 Dec 2026 | Thursday, 6 April 2023 | 0 | 0 |
| 18 | 14 Dec 2026 | Sunday, 1 October 2023 | 0 | 0 |
| 19 | 14 Dec 2026 | Saturday, 6 April 2024 | 3 | 2 |
| 20 | 14 Dec 2026 | Sunday, 1 October 2023 | 1 | 0 |
| 21 | 14 Dec 2026 | Sunday, 1 October 2023 | 2 | 3 |
| 22 | 14 Dec 2026 | Sunday, 1 October 2023 | 0 | 1 |

On every Part, the only outstanding effects listed on legislation.gov.uk are rr 77.1A(c) and 77.2A (S.I. 2026/97). Neither is in this range.

**Footer dates.** As in other ranges, the justice.gov.uk footer dates do not show how current a page is. For example, the Part 5 page ("6 July 2023") already has the S.I. 2025/893 text of r 5.5, and the Part 3 page ("5 September 2023") already shows r 3.16(2) as omitted (S.I. 2026/817).

**Candidates given in the brief — outcome**

| Candidate | Outcome |
|---|---|
| r 2.1(2) table; "designated money claim" | Confirmed. justice.gov.uk is out of date (B1). It also leaves out "justices' legal adviser" and the S.I. 2026/97 text (B1). Separately, on legislation.gov.uk, row 6 now starts with a stray "or" (A1). |
| r 3.18(c) | Confirmed, but the error is on justice.gov.uk only (B2). legislation.gov.uk is correct. |
| r 6.37(5)(b) | Confirmed, justice.gov.uk only. Its text is a garbled mix of old and new wording (B2). |
| r 8.9(b)(i) | Confirmed, justice.gov.uk only. It drops "not" (B2). |
| r 13.4(1)(c), 13.4(1B)(b) | Confirmed, justice.gov.uk only. It still prints old text (B1). |
| r 13.6(b) reference to r 12.4(3) | Confirmed in the official text. It is a stale cross-reference and should now be r 12.4(4) (A2). |
| r 19.2(4) missing "and"/"or" | Confirmed in the official text. S.I. 2023/105 r 12(2) took out "and" and put nothing in its place. The amending instrument's own explanatory note and memorandum describe the Part 19 changes as simplification only. The rule is now ambiguous on its face (A1 with an A3 effect). |
| r 19.13(9) | Error on justice.gov.uk only. It drops sub-paragraph (a) (B2). legislation.gov.uk is correct. |
| Annotation calling the r 19.2(4) change "19.4(a)" | Confirmed (A4). |
| r 21.12(7)–(8) | Confirmed, justice.gov.uk only (B2 for both). Separately, r 21.12(10)(h)(ii) in the official text reads "Compensation Recovery Unit **or** the Department…" (A1). |
| "Supreme Court Act 1981" in Parts 2 and 5 | Reclassified as A4. Constitutional Reform Act 2005 Sch 11 para 1(2) replaced these words "wherever they occur in any enactment" from 1 Oct 2009, and s 140(1)(c) of that Act makes "enactment" include subordinate legislation. So the current text already reads "Senior Courts Act 1981", and legislation.gov.uk has not applied the change. justice.gov.uk r 5.4A(1) is correct. |
| r 12.12(6)(d) wording | Error on justice.gov.uk only (B2; same meaning). legislation.gov.uk matches S.I. 2023/788 r 5(2) word for word. |

**New items not in the brief:**
- r 2.5 note: legislation.gov.uk drops "before" (A4).
- r 6.26: legislation.gov.uk puts the inserted words in the wrong place (A4).
- r 6.43(5)(c)(iii): legislation.gov.uk did not delete "the Hague Convention" (A4); justice.gov.uk prints "the a" (B2).
- r 6.40 note: still names the Foreign and Commonwealth Office and gives a dead fco.gov.uk link (A2).
- r 12.12(7) and (10): the 2022 Part 12 brings back EU-regime wording that the EU Exit amendments had removed in 2020 (A2).
- r 12.12(9): "must be way of affidavit" (A1).
- r 12.12(9)(d): says the time "is extended to two months", which misdescribes SIA 1978 s 12(2) (A1/A3).
- r 20.11(3)(b): "they wishes" (A1).
- r 21.3(2)–(3): "without the the court's permission" (A1).
- Several contents-table gaps and stray or missing connectors (A1, minor).

**Considered and not raised:**
- r 6.15(4)(c) lists periods joined by "or". This is the CPR's usual style (compare r 6.37(5)(a)), so it is not a slip.
- Two-item lists with no connector (for example r 3.2) are original 1998 drafting style.
- r 6.33(2B): the "or" at the end of (a) was rightly removed when (c) was added after "; or".

---

## Part 1

### r 1.1(2) — no "and" before the last item since (f) was inserted
- **Category:** A1 (trivial)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(e)allotting to it an appropriate share of the court's resources, …; (f)promoting or using alternative dispute resolution; (g)enforcing compliance with rules, practice directions and orders."
- **justice.gov.uk** (footer "Updated: Tuesday, 1 October 2024"): "f) promoting or using alternative dispute resolution; and (g) enforcing compliance…". This adds an "and" that is not in the official text.
- **History:** S.I. 2024/839 r 3(1) (1.10.2024): "(a)at the end of sub-paragraph (e), omit 'and'; (b)…insert— '(f)promoting or using alternative dispute resolution;'". The "and" falls outside the inserted words, so the list now has no conjunction.
- **Issue:** The list of elements has lost its closing "and". The meaning is clear (the list is inclusive), but the text is untidy.
- **Suggested fix:** at the end of r 1.1(2)(f), read "; and".
- **Lean:** `CPR/Part01/Main.lean` — `Element` (models the list; no effect)
- **Confidence:** high

B3 (Part 1): r 1.1(2)(f) is printed "f)" and has an added "and" (see above); r 1.2(b) reads "76.2, 79.2 and 80.2, 82.2 and 88.2" for "76.2, 79.2, 80.2, 82.2 and 88.2"; r 1.5(1) has footnote numbers run into the Act names.

## Part 2

### r 2.1(2) Table, row 2 — "Supreme Court Act 1981"
- **Category:** A4 (would be A2 if TNA's view is that Sch 11 para 1(2) does not reach the CPR)
- **Official text** (legislation.gov.uk, current to 13 Dec 2026): "2. Non-contentious or common form probate proceedings | Supreme Court Act 1981(2), s.127"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "Supreme Court Act 19812, s.127" (the same, with the footnote number run in)
- **History:** Constitutional Reform Act 2005 Sch 11 para 1(2): "For the words 'Supreme Court Act 1981' wherever they occur in any enactment substitute 'Senior Courts Act 1981'." Section 140(1)(c) of the 2005 Act says "enactment" includes "an enactment contained in subordinate legislation". legislation.gov.uk shows the paragraph in force from 1 Oct 2009. Elsewhere the CPR already say "Senior Courts Act 1981" (rr 3.11(1), 12.7(1)(b)).
- **Issue:** The statutory amendment has already changed the words, but legislation.gov.uk has not applied it to the CPR. The same applies in r 5.4A(1) (see Part 5).
- **Suggested fix:** (for TNA) apply CRA 2005 Sch 11 para 1(2). If the Committee prefers, it could make the change expressly at the next tidy-up.
- **Lean:** `CPR/Part02/Interpretation.lean` — `ExcludedKind.enactments`
- **Confidence:** medium-high (the statute is clear; how TNA applies blanket amendments to SIs is a matter for TNA)

### r 2.1(2) Table, row 6 — entry now begins with "or"
- **Category:** A1 (trivial)
- **Official text** (legislation.gov.uk, current to 13 Dec 2026): "6. Adoption proceedings | ... or Adoption and Children Act 2002, s.141 or Courts Act 2003, s.75"
- **History:** Row 6 originally read "Adoption Act 1976, s.66", and S.I. 2005/3515 added "or Adoption and Children Act 2002, s.141". S.I. 2011/1045 art 18(b)(i) says "omit 'Adoption Act 1976, s.66(1) or'". Those words (with "(1)" and "or") do not match the text, so legislation.gov.uk took out only "Adoption Act 1976, s.66" and left the leading "or".
- **Issue:** The enactments column starts with a stray "or".
- **Suggested fix:** read "Adoption and Children Act 2002, s.141 or Courts Act 2003, s.75".
- **Lean:** `CPR/Part02/Interpretation.lean` — `ExcludedKind.enactments` (models the intended list)
- **Confidence:** medium (the result depends on how the mismatched omission is read)

### r 2.5 (note after paragraph (2)) — "before" lost on legislation.gov.uk
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 13 Dec 2026): "(Rule 3.2 allows a court officer to refer a matter for judicial decision taking any step)"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "(Rule 3.2 allows a court officer to refer a matter for judicial decision before taking any step)". This is correct.
- **History:** As made, the note read "refer to a judge before taking any step". S.I. 2022/783 r 3(6) (1.10.2022) said: "for 'to a judge' substitute 'a matter for judicial decision'". It did not touch "before".
- **Issue:** legislation.gov.uk has deleted "before" as part of the substitution.
- **Suggested fix:** (for TNA) restore "before".
- **Lean:** not modelled (note only); `CPR/Part02/Interpretation.lean` module docstring records the difference
- **Confidence:** high

### r 2.1(1) and (4); r 2.3(1) "Online Procedure Rules" — S.I. 2026/97 changes missing
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 13 Dec 2026): r 2.1(1) "Subject to paragraph (2) and (4)"; r 2.1(4) "Where proceedings are governed by Online Procedure Rules, these Rules do not apply to those proceedings except as provided by—"; r 2.3(1) "'Online Procedure Rules' means the rules made under Chapter 2 of the Judicial Review and Courts Act 2022"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "Subject to paragraph (2), these Rules apply…". There is no r 2.1(4) and no definition.
- **History:** S.I. 2026/97 rr 3(1)–(2), in force 7.9.2026 (S.I. 2026/716).
- **Issue:** justice.gov.uk does not show an amendment that has been in force since 7 Sep 2026.
- **Lean:** `CPR/Part02/Interpretation.lean` — `Proceedings.governedByOPR`, `rulesApply`
- **Confidence:** high

### r 2.1(2) Table, rows 5 and 6 — pre-2011 enactments
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 13 Dec 2026): row 5 "Courts Act 2003, s.75"; row 6 "… or Adoption and Children Act 2002, s.141 or Courts Act 2003, s.75"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): row 5 "Matrimonial and Family Proceedings Act 19845, s.40"; row 6 "Adoption Act 19766, s.66 or Adoption and Children Act 2002, s.141(c)7."
- **History:** S.I. 2011/1045 art 18 (6.4.2011).
- **Issue:** justice.gov.uk prints the table as it stood before 2011, and has a stray "(c)" after "s.141".
- **Lean:** `CPR/Part02/Interpretation.lean` — `ExcludedKind.enactments`
- **Confidence:** high

### r 2.3(1) — revoked definition of "designated money claim" still printed
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 13 Dec 2026): the definition has been removed (shown as "…").
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "'designated money claim' means any claim which – (a) is started in a county court under Part 7; …"
- **History:** omitted by S.I. 2022/783 r 3(3)(a) (1.10.2022).
- **Issue:** justice.gov.uk still prints a definition that was revoked in 2022.
- **Lean:** `CPR/Part02/Interpretation.lean` — `MoneyClaimFacts.designated` (kept, marked revoked)
- **Confidence:** high

### r 2.3(1) — definition of "justices' legal adviser" missing
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 13 Dec 2026): "'justices' legal adviser' means a person nominated by the Lord Chancellor who is authorised to exercise functions under section 28(1) of the Courts Act 2003;"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): not printed. The list goes straight from "jurisdiction" to "legal representative".
- **History:** inserted by S.I. 2020/100 Sch para 5(2) (6.4.2020).
- **Issue:** justice.gov.uk leaves out a definition that has been in force since April 2020. The Lean source check had not noticed this either.
- **Lean:** not modelled
- **Confidence:** high

B3 (Part 2): "unless the context requires otherwise" for "otherwise requires" (definition of "jurisdiction"); "fees order" for "Fees Order" (r 2.5(2)); missing space in "followed by'(GL)'" (r 2.2); footnote numbers run into Act years in the r 2.1 table; contents heading "Meaning of 'month'" quote style.

## Part 3

### Contents of Part 3 — no entries for rr 3.6A and 3.15A
- **Category:** A1 (minor; contents table)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): the table goes from "Setting aside judgment entered after striking out | Rule 3.6" to "Sanctions for non-payment of certain fees by the claimant | Rule 3.7", and from "Costs management orders | Rule 3.15" to "Costs management conferences | Rule 3.16".
- **justice.gov.uk** (footer "Updated: Tuesday, 5 September 2023"): lists "Revision and variation of costs budgets on account of significant developments ('variation costs') | Rule 3.15A" (but not r 3.6A).
- **History:** r 3.6A was inserted by S.I. 2014/407 r 6(e) and r 3.15A by S.I. 2020/747 r 4(4). Neither instrument amends the contents table (S.I. 2020/747 r 4 was checked as made; it also says "After rule 3.15A insert", which should read "After rule 3.15").
- **Issue:** The official contents table leaves out two rules that are in force.
- **Suggested fix:** insert table entries for rr 3.6A and 3.15A.
- **Lean:** n/a
- **Confidence:** high for r 3.15A; medium for r 3.6A (no annotation shows a table entry; the inserting S.I. was not opened)

### r 3.18(c) — "rule 3.15(4) or" dropped on justice.gov.uk
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(c)take into account any comments made pursuant to rule 3.15(4) or 3.17(3) and recorded on the face of the order"
- **justice.gov.uk** (footer "Updated: Tuesday, 5 September 2023"): "(c) take into account any comments made pursuant to rule 3.17(3) and recorded on the face of the order."
- **History:** r 3.18(c) inserted by S.I. 2017/95; S.I. 2020/747 r 4(6) substituted "3.17(3)" for "paragraph 7.4 of Practice Direction 3E", so the reference to r 3.15(4) has always been there.
- **Issue:** justice.gov.uk drops the reference to comments recorded under r 3.15(4). Its wording never was the law. This is not a problem in the rules.
- **Lean:** `CPR/Part03/Costs.lean` — `RecordedComment`, `StandardBasisAssessment`, `ignoring_r3_15_4_comment`
- **Confidence:** high

B3 (Part 3): the contents entry for r 3.5A reads "Automatic Transfer"; amending-instrument closing marks "'; and" are left at the end of r 3.3(8) and r 3.7(5)(b); "the claimant" for "a claimant" in r 3.7(8)(a); r 3.5(3) drops "the" before "goods"; section headings in capitals; footnote numbers run into Act years.

## Part 4

No A or B items. B3: the heading is printed twice ("PART 4 – FORMS PART 4 – FORMS").

## Part 5

### r 5.4A(1) — "Supreme Court Act 1981"
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "an application under section 42 of the Supreme Court Act 1981 or section 33 of the Employment Tribunals Act 1996"
- **justice.gov.uk** (footer "Updated: Thursday, 6 July 2023"): "section 42 of the Senior Courts Act 1981". This is correct.
- **History:** r 5.4A inserted by S.I. 2004/1306 (1.6.2004). The words were then substituted by CRA 2005 Sch 11 para 1(2) with s 140(1)(c) (1.10.2009). See Part 2, row 2.
- **Issue:** legislation.gov.uk has not applied the statutory renaming. (The Lean docstring treats this as a wording difference only.)
- **Suggested fix:** (for TNA) read "Senior Courts Act 1981".
- **Lean:** `CPR/Part05/Main.lean` — `VexatiousPower.s42SeniorCourtsAct1981` (docstring says legislation.gov.uk uses the former name)
- **Confidence:** medium-high

### r 5.5(2) — no "and" before the new (d)
- **Category:** A1 (trivial)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(b)provide that particular provisions only apply in specific courts; (c)specify the requirements … by such means; (d)modify or disapply any provision of these rules …"
- **justice.gov.uk** (footer "Updated: Thursday, 6 July 2023"): "(c) … by such means; and (d) modify or disapply …". This adds an "and" that is not in the official text.
- **History:** S.I. 2025/893 r 4(b) (1.10.2025): "(i)in sub-paragraph (b), at the end; omit 'and'; (ii)in sub-paragraph (c), at the end, for '.' substitute ';'". It inserts no "and".
- **Issue:** The same pattern as r 1.1(2): the list of powers has no closing conjunction. No effect on meaning.
- **Suggested fix:** at the end of r 5.5(2)(c), read "; and".
- **Lean:** `CPR/Part05/Main.lean` — `ElectronicFilingPD`
- **Confidence:** high

B3 (Part 5): "This part" for "This Part" (r 5.1); omitted paragraphs shown as "Revoked"/"omitted"; r 5.4C(1B) not shown as omitted; added "and" in r 5.5(2)(c) (above).

## Part 6

### r 6.2(d) — dangling "; and" after paragraph (e) was omitted
- **Category:** A1 (trivial)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(d)'solicitor' includes … (within the meaning of that Act); and (e). . . ."
- **History:** "; and" substituted for the full stop by S.I. 2011/88 r 4(b)(ii); (e) ("European Lawyer") omitted by S.I. 2019/521 reg 4(3) (31.12.2020), which did not omit the "and".
- **Issue:** The definitions list ends with "; and" and nothing follows.
- **Suggested fix:** at the end of r 6.2(d), read "." for "; and".
- **Lean:** n/a
- **Confidence:** high

### r 6.7(2) — no connector between (a) and (aa)
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(a)the defendant has given in writing the business address in Scotland or Northern Ireland of a solicitor …; (aa)a solicitor acting for the defendant has notified the claimant in writing …; (b). . . (c). . . the claim form must be served at the business address of that solicitor."
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): the same; (b) and (c) are shown as "[Omitted]".
- **History:** Before 31.12.2020 the list read "(a)…; (aa)…; (b)…; or (c)…". S.I. 2019/521 reg 4(8)(b) omitted (b) and (c), and with them the only "or".
- **Issue:** This is the same kind of gap as r 19.2(4). Read in parallel with r 6.7(1) ("(a)…; or (b)…"), (a) and (aa) are clearly alternatives, but the text no longer says so.
- **Suggested fix:** at the end of r 6.7(2)(a), read "; or".
- **Lean:** `CPR/Part06/ClaimForm.lean` — `ServiceLocation.scotlandOrNISolicitor` (treated as alternatives)
- **Confidence:** high (fact); low practical risk

### r 6.26 — inserted words placed in the wrong position on legislation.gov.uk
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "A document, other than a claim form within the United Kingdom, served in accordance with these Rules or any relevant practice direction is deemed to be served on the day shown…"
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): "A document, other than a claim form, served within the United Kingdom in accordance with these Rules…". This is correct.
- **History:** S.I. 2011/88 r 4(p) (6.4.2011): "in rule 6.26, after 'claim form, served' insert 'within the United Kingdom'".
- **Issue:** legislation.gov.uk put the words after "claim form" instead of after "served". As shown, "within the United Kingdom" qualifies the excluded claim form, not where the document is served.
- **Suggested fix:** (for TNA) move the words to follow "served".
- **Lean:** n/a
- **Confidence:** high

### r 6.40 (note after paragraph (4)) — Foreign and Commonwealth Office and a dead fco.gov.uk link
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(The texts of the Civil Procedure Treaties … may be found on the Foreign and Commonwealth Office website at http://www.fco.gov.uk/en/publications-and-documents/treaties/lists-treaties/bilateral-civil-procedure.)"
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): the same.
- **History:** note substituted by S.I. 2011/88 r 4(q)(iii). When S.I. 2020/942 changed "Foreign and Commonwealth Office" to "Foreign, Commonwealth and Development Office" in rr 6.43, 6.44, 6.46 and 6.50, it did not change this note.
- **Issue:** The department has been renamed, and the fco.gov.uk site was closed when government sites moved to gov.uk.
- **Suggested fix:** refer to the Foreign, Commonwealth and Development Office and its current gov.uk page, or delete the URL.
- **Lean:** n/a
- **Confidence:** high (that the department name is stale); medium (that the URL is dead — not fetched)

### r 6.43(5)(c)(iii) — "the Hague Convention" not deleted on legislation.gov.uk
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(iii)the authority designated in respect of that country under the Hague Convention a Civil Procedure Convention or Treaty,"
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): "(iii) the authority designated in respect of that country under the a Civil Procedure Convention or Treaty,"
- **History:** S.I. 2011/88 r 4(t)(v) (6.4.2011): "in paragraph (5), for 'the Hague Convention' substitute 'a Civil Procedure Convention or Treaty'". The correct text is "…under a Civil Procedure Convention or Treaty,".
- **Issue:** legislation.gov.uk annotates the words as "substituted" but shows them added after the old words, which are still there. justice.gov.uk deleted "Hague Convention" but left "the" (B2, see below).
- **Suggested fix:** (for TNA) remove "the Hague Convention".
- **Lean:** `CPR/Part06/OutOfJurisdiction.lean` — r 6.43(5)–(6) certificate model (not affected)
- **Confidence:** high

### r 6.31(c) — garbled definition of "Civil Procedure Convention"
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "'Civil Procedure Convention' means any Convention (including the Hague Convention) entered into by the United Kingdom regarding service out of the jurisdiction;"
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): "'Civil Procedure Convention' means any and any other Convention (including the Hague Convention) …"
- **Issue:** justice.gov.uk prints a garble ("any and any other") that never was the law.
- **Lean:** not modelled
- **Confidence:** high

### r 6.37(4)(b)(ii) — "county courts" in Northern Ireland
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "the Sheriff court in Scotland or the County Court or courts of summary jurisdiction in Northern Ireland"
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): "the Sheriff court in Scotland or the county courts or courts of summary jurisdiction in Northern Ireland"
- **History:** S.I. 2014/407 r 4(a)(iii) (22.4.2014).
- **Issue:** justice.gov.uk shows the text before the 2014 amendment.
- **Lean:** `CPR/Part06/OutOfJurisdiction.lean` — docstring only
- **Confidence:** high

### r 6.37(5)(b) — old and new text spliced together
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(b)it may give directions about the method of service."
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): "(b) it may give directions about the method of service- (i) give directions about the method of service; and (ii) give permission for other documents in the proceedings to be served out of the jurisdiction."
- **History:** words substituted by S.I. 2022/783 r 7(5) (1.10.2022). Under r 6.38 as substituted by r 7(6), other documents need no permission.
- **Issue:** justice.gov.uk adds the new words but keeps the old limbs (i)–(ii) underneath. The result never was the law, and limb (ii) contradicts r 6.38.
- **Lean:** `CPR/Part06/OutOfJurisdiction.lean` — `PermissionOrder` (`methodDirectionsGiven`), `other_docs_never_need_permission`
- **Confidence:** high

### rr 6.43(4)(b), 6.44(3)–(5), 6.46, 6.50(a)(ii) — "Foreign and Commonwealth Office"
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): e.g. r 6.43(4)(b) "to the Foreign, Commonwealth and Development Office with a request that it arranges…"
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): "to the Foreign and Commonwealth Office with a request that it…" (also in rr 6.44, 6.46 and 6.50 ("Secretary of State for Foreign and Commonwealth Affairs"))
- **History:** S.I. 2020/942 Sch para 13 (30.9.2020).
- **Issue:** justice.gov.uk still uses the pre-2020 name.
- **Lean:** none affected (the Lean already says FCDO)
- **Confidence:** high

### r 6.43(5)(c)(iii) — "under the a Civil Procedure Convention or Treaty"
- **Category:** B2
- **Official text:** see the A4 entry above. The correct text, from S.I. 2011/88 r 4(t)(v), is "under a Civil Procedure Convention or Treaty".
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): "under the a Civil Procedure Convention or Treaty,"
- **Issue:** justice.gov.uk has a stray "the".
- **Lean:** n/a
- **Confidence:** high

B3 (Part 6): the contents entry and heading of r 6.7 read "Service on a solicitor or within the United Kingdom" (the "or" is left from the omitted "or European Lawyer"); r 6.8 has "6.7 except" for "6.7, and except"; the cross-reference note after r 6.8 is placed differently; omitted provisions are labelled "Omitted" and some (rr 6.31(i), 6.33(2)(b)(iv)–(v)) are not shown at all; footnote numbers run into Act years; "Date of personal service" table headings are formatted differently.

## Part 7

### Contents of Part 7 — no entries for rr 7.2A, 7.11 and 7.12
- **Category:** A1 (minor; contents table)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): the table ends "Production Centre for claims | Rule 7.10" and has no r 7.2A entry. The body contains r 7.2A (S.I. 2006/1689), r 7.11 ("Human Rights") and r 7.12 ("Electronic issue of claims", S.I. 2003/3361).
- **justice.gov.uk** (footer "Updated: Monday, 11 March 2024"): lists "Human Rights | Rule 7.11" and "Electronic issue of claims | Rule 7.12" (not r 7.2A).
- **History:** no annotation records a table entry for these rules. Compare the r 7.1A/7.1B entries, which S.I. 2020/747 r 5(1) did insert.
- **Issue:** The official contents table is incomplete.
- **Suggested fix:** insert table entries for rr 7.2A, 7.11 and 7.12.
- **Lean:** n/a
- **Confidence:** medium (the inserting instruments were not opened)

B3 (Part 7): the notes "(Part 16 sets out what the particulars of claim must include)" and "(Part 22 requires particulars of claim to be verified…)" after r 7.4 are not printed; the contents table reads "Application by defendant for service of claim form" (drops "a"); "1b" for "1B"; a stray closing quote after r 7.1B.

## Part 8

### Contents of Part 8 — no entry for r 8.2A
- **Category:** A1 (minor; contents table)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): the table goes from "Contents of the claim form | Rule 8.2" to "Acknowledgment of service | Rule 8.3". The body has r 8.2A ("A practice direction may set out the circumstances in which a claim form may be issued under this Part without naming a defendant").
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): lists "Issue of claim form without naming defendants | Rule 8.2A".
- **Issue:** The official contents table is incomplete.
- **Suggested fix:** insert a table entry for r 8.2A.
- **Lean:** n/a
- **Confidence:** medium

### r 8.9(b)(i) — "not" dropped on justice.gov.uk
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(b)the claimant may not obtain judgment by request on an admission and therefore— (i)rule 14.2 does not apply; and"
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): "(i) rule 14.2 does apply; and"
- **History:** S.I. 2024/106 r 3 (6.4.2024): "for 'rules 14.4 to 14.7 do' substitute 'rule 14.2 does'". The "not" was never touched.
- **Issue:** justice.gov.uk prints the opposite of the rule, which also contradicts the opening words of (b). This is not a problem in the rules.
- **Lean:** `CPR/Part08/Main.lean` — `appliesInPart8`, `no_judgment_on_admission`
- **Confidence:** high

B3 (Part 8): the contents entry for r 8.1 reads "is used" for "may be followed"; the "and" at the end of r 8.9(a)(iii) is missing; the r 8.5 omitted paragraph is shown as "Omitted".

## Part 9

No A or B items. Texts identical apart from layout.

## Part 10

### r 10.5(1) — "and" after (b) instead of after (c)
- **Category:** A1 (trivial)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(b)be signed by the defendant or their legal representative or litigation friend; and (c)include the defendant's address for service; (d)set out the defendant's name in full."
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): the same.
- **History:** Part 10 substituted by S.I. 2022/101 Sch 1 (6.4.2022) in this form.
- **Issue:** The "and" sits before (c), and (d) follows with nothing joining it. All four are plainly required, so this is drafting tidiness only.
- **Suggested fix:** read "(b)…; (c)…; and (d)…".
- **Lean:** `CPR/Part10/Acknowledgment.lean`, `CPR/Part10/Rest.lean` (all four treated as required)
- **Confidence:** high

B3 (Part 10): the contents column heading reads "Number" for "Rule number".

## Part 11

No A or B items. B3: an omitted paragraph is shown as "Omitted"; one comma differs.

## Part 12

### r 12.11(b)(i) — parenthetical describes only one of the two rules cited
- **Category:** A1 (minor)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(i)against a defendant who has been served with the claim out of the jurisdiction under rule 6.32(1) or 6.33(2B); (service where permission of the court is not required under the Civil Jurisdiction and Judgments Act 1982);"
- **justice.gov.uk** (footer "Updated: Friday, 17 November 2023"): the same.
- **History:** Part 12 substituted by S.I. 2022/101 Sch 2 (6.4.2022); the text is the same as made.
- **Issue:** There is a stray semicolon before the parenthesis. Also, r 6.33(2B) is service under the 2005 Hague Convention or a jurisdiction clause, not under the 1982 Act, so the description covers only r 6.32(1).
- **Suggested fix:** "…under rule 6.32(1) or 6.33(2B) (service where permission of the court is not required);".
- **Lean:** `CPR/Part12/Rest.lean` — `ApplicationCases`
- **Confidence:** medium

### r 12.12(7) and (10) — EU-regime wording reintroduced after IP completion day
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(7)…served with the claim either— (a)outside the jurisdiction without leave under the Civil Jurisdiction and Judgments Act 1982, the 2005 Hague Convention, the Lugano Convention or the Judgments Regulation; or (b)…in any other Convention territory or Member State". Also (10)(a)(ii): "in relation to a Member State, in accordance with the Judgments Regulation and paragraphs 9 to 12 of Schedule 1 to the Civil Jurisdiction and Judgments Order 2001"; (10)(e): "'the Judgments Regulation' means Council Regulation (EC) No. 44/2001…".
- **justice.gov.uk** (footer "Updated: Friday, 17 November 2023"): the same.
- **History:** The old r 12.11 had these definitions (r 12.11(6)(a), (b), (e), (f)) and the references to them. S.I. 2019/521 omitted them from 31.12.2020; the version of r 12.11 in force on 5.4.2022 shows them as omitted. S.I. 2022/101 Sch 2 (6.4.2022), when it substituted Part 12, brought the pre-Brexit wording back as r 12.12(7) and (10). Schedule 1 to the Civil Jurisdiction and Judgments Order 2001 was itself omitted on 31.12.2020 (S.I. 2019/479 reg 75(5)). Regulation 44/2001 had already been replaced by Regulation 1215/2012 in 2015. "Without leave" has elsewhere been "without permission" since 1999.
- **Issue:** The current rule tests default-judgment applications against regimes (Lugano, Brussels I, Brussels Conventions, Member State domicile) that ceased to apply on 31 Dec 2020, apart from transitional cases. It also cites a revoked Schedule. This looks like old text carried over when PD 12 material was moved into the rules, undoing the EU Exit amendments.
- **Suggested fix:** recast r 12.12(7) and (10) on the post-2020 basis (1982 Act Sch 4, the 2005 Hague Convention, jurisdiction clauses — compare r 6.33(2B)). Keep any transitional wording expressly, or rely on S.I. 2019/521 reg 19.
- **Lean:** `CPR/Part12/Rest.lean` — `ApplicationFacts` (r 12.12(7) fields)
- **Confidence:** high

### r 12.12(9) — "must be way of affidavit"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(9) On an application against a State, the evidence must be way of affidavit and must—"
- **justice.gov.uk** (footer "Updated: Friday, 17 November 2023"): the same.
- **History:** S.I. 2022/101 Sch 2 as made has the same words (checked).
- **Issue:** The word "by" is missing.
- **Suggested fix:** read "must be by way of affidavit".
- **Lean:** `CPR/Part12/Rest.lean` — `ApplicationFacts.affidavit`, `state_needs_affidavit`
- **Confidence:** high

### r 12.12(9)(c)–(d) — "Foreign and Commonwealth Office"
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(c)establish that the claim was sent through the Foreign and Commonwealth Office to the Ministry of Foreign Affairs of the State…"; (d) "…when the claim is sent through the Foreign and Commonwealth Office…"
- **justice.gov.uk** (footer "Updated: Friday, 17 November 2023"): the same.
- **History:** The FCO became the Foreign, Commonwealth and Development Office in 2020. S.I. 2020/942 amended SIA 1978 s 12(1) and CPR rr 6.43–6.50 accordingly. This text dates from S.I. 2022/101 (6.4.2022).
- **Issue:** The 2022 text uses the department's old name.
- **Suggested fix:** read "Foreign, Commonwealth and Development Office" in both places.
- **Lean:** `CPR/Part12/Rest.lean` — `ApplicationFacts` (`serviceThroughFCOShown`)
- **Confidence:** high

### r 12.12(9)(d) — the time "is extended to two months" misstates SIA 1978 s 12(2)
- **Category:** A1 (with A3 effect)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(d)establish that the time for acknowledging service (which is extended to two months by section 12(2) of the Act when the claim is sent through the Foreign and Commonwealth Office…) has expired."
- **justice.gov.uk** (footer "Updated: Friday, 17 November 2023"): the same.
- **History:** S.I. 2022/101 Sch 2 (6.4.2022). SIA 1978 s 12(2): "Any time for entering an appearance … shall begin to run two months after the date on which the writ or document is received". Section 12(4) speaks of that time "as extended by subsection (2)".
- **Issue:** The statute does not make the time two months. It delays the start of the ordinary period by two months after receipt at the Ministry. Worked example: the claim is received on 31 Dec 2025. On the rule's wording the time has expired after 28 Feb 2026. Under s 12(2) the ordinary period (at least 14 days, more under PD 6B for service abroad) only starts running then. So an applicant relying on the parenthesis could seek default judgment two weeks or more early.
- **Suggested fix:** read "(which, by section 12(2) of the Act, begins to run two months after the date on which the claim is received at the Ministry of Foreign Affairs of the State)".
- **Lean:** `CPR/Part12/Rest.lean` — `stateAosLastDay` (models the rule's wording; `example : stateAosLastDay (ofYMD 2025 12 31) = ofYMD 2026 2 28`)
- **Confidence:** high (the statute is clear)

### r 12.12(10)(e)–(g) — "and" misplaced; (g) run on
- **Category:** A1 (trivial)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(e)'the Judgments Regulation' means …; and (f)'the Lugano Convention' means … signed by the European Community on 30th October 2007; (g) 'the 2005 Hague Convention' means…"
- **justice.gov.uk** (footer "Updated: Friday, 17 November 2023"): the same.
- **History:** S.I. 2022/101 Sch 2 as made has (g) running on in the same paragraph as (f) (checked).
- **Issue:** The "and" sits after (e), and (g) is not set out as a separate sub-paragraph. This falls away if (10) is recast (see above).
- **Suggested fix:** move "and" to the end of (f) and set (g) out on its own.
- **Lean:** n/a
- **Confidence:** high

### r 12.12(6)(d) — wording
- **Category:** B2 (no difference in meaning)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(d)the defendant has not admitted liability to pay all the money claimed and requested time to pay."
- **justice.gov.uk** (footer "Updated: Friday, 17 November 2023"): "(d) the defendant has not admitted liability to pay all the money claimed but has requested time to pay."
- **History:** S.I. 2023/788 r 5(2) (1.10.2023) substituted exactly "admitted liability to pay all the money claimed and requested time to pay". (r 5(1) used "but has requested" for r 12.3(3)(c)(ii), and justice.gov.uk seems to have copied that.)
- **Issue:** justice.gov.uk wording never was the law. No difference in substance.
- **Lean:** `CPR/Part12/Rest.lean` — `courtSatisfied`
- **Confidence:** high

B3 (Part 12): "t he" (r 12.3(1)(a)); "County court money claims" heading case (r 12.6); r 12.3 paragraph numbers formatted differently; the contents column heading reads "Number"; footnote number run into "1974".

## Part 13

### r 13.6(b) — cross-reference to r 12.4(3) is out of date
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(b)the claimant abandoned his claim for that remedy in order to obtain default judgment on request in accordance with rule 12.4(3); and"
- **justice.gov.uk** (footer "Updated: Wednesday, 14 April 2021"): the same.
- **History:** Before 6.4.2022, r 12.4(3) was the abandonment provision ("Where a claimant (a) claims any other remedy … but (b) abandons that claim in his request for judgment…"). After the substitution of Part 12 by S.I. 2022/101, that provision is r 12.4(4), and r 12.4(3) now requires an application under Part 23. Part 13 was not updated.
- **Issue:** r 13.6(b) now points to the rule that requires an application, not the one that allows abandonment in a request.
- **Suggested fix:** read "rule 12.4(4)" (and, if wished, "their claim").
- **Lean:** `CPR/Part13/Main.lean` — `AbandonedRemedy`, `restored`, `restored_iff` (read as r 12.4(4))
- **Confidence:** high

### Contents of Part 13 — entry for revoked r 13.5
- **Category:** A1 (trivial; contents table)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "Claimant's duty to apply to set aside judgment | Rule 13.5". The body shows r 13.5 as revoked.
- **History:** r 13.5 revoked by S.I. 2004/1306 r 21(a) (30.6.2004). The contents entry was not removed.
- **Issue:** The contents table lists a rule revoked in 2004.
- **Suggested fix:** omit the entry.
- **Lean:** n/a
- **Confidence:** high

### r 13.1 — note on CCR Order 22 r 10 still printed
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): the note has been removed (shown as "…").
- **justice.gov.uk** (footer "Updated: Wednesday, 14 April 2021"): "(CCR Order 22 r.10 sets out the procedure for varying the rate at which a judgment debt must be paid)"
- **History:** omitted by S.I. 2014/407 r 9(a) (22.4.2014).
- **Issue:** justice.gov.uk still prints a note that was removed in 2014.
- **Lean:** n/a
- **Confidence:** high

### r 13.4(1)(c) — words omitted in 2012 still printed
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(c)the claim has not been transferred or, in the County Court, sent to another defendant's home court; and"
- **justice.gov.uk** (footer "Updated: Wednesday, 14 April 2021"): "…sent to another defendant's home court under rule 14.12 (admission – determination of rate of payment by judge) or rule 26.2 (automatic transfer); and"
- **History:** words omitted by S.I. 2011/3103 r 6(a) (19.3.2012).
- **Issue:** justice.gov.uk narrows the condition to two routes (one of them, r 14.12, no longer exists). Any transfer or sending now counts.
- **Lean:** `CPR/Part13/Main.lean` — `Venue.notAlreadyTransferred`
- **Confidence:** high

### r 13.4(1B)(b) — "County Court Money Claims Centre"
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(b)the claim has been started in the Civil National Business Centre ;"
- **justice.gov.uk** (footer "Updated: Wednesday, 14 April 2021"): "(b) the claim has been started in the County Court Money Claims Centre;"
- **History:** S.I. 2023/788 r 6 (14.8.2023).
- **Issue:** justice.gov.uk uses the old name.
- **Lean:** `CPR/Part13/Main.lean` — `Venue.startedInCCMCC` (now means the CNBC)
- **Confidence:** high

B3 (Part 13): r 13.4(1C) is printed after r 13.4(3); "(d) the defendant is an individual; and" has a stray "and"; the heading of revoked r 13.5 is replaced by "Omitted".

## Part 14

No A or B items (Part 14 as substituted by S.I. 2023/788; texts agree). B3: the contents column heading reads "No." for "Rule number".

## Part 15

No A or B items. B3: stray text "of not filing a defence" after the r 15.2 note; the contents column heading.

## Part 16

No A or B items. B3: "paragraph (3A) and (3AA)" for "paragraphs" (r 16.3(3)); "the claimant expects" for "they expect" (r 16.3(3A)); r 16.2(1A1) is printed after (1A); "Content" for "Contents".

## Part 17

No A or B items. B3: footnote numbers run into Act years.

## Part 18

No A or B items. Texts are the same word for word.

## Part 19

### r 19.2(3) — "for that person to be party"
- **Category:** A1 (trivial)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(3) The court may order any person to cease to be a party if it is not desirable for that person to be party to the proceedings."
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): "…for that person to be a party to the proceedings." (silently corrected)
- **History:** as substituted by S.I. 2000/221 Sch 2 (2.5.2000); the instrument as made reads "to be party" (checked).
- **Issue:** The word "a" is missing.
- **Suggested fix:** read "to be a party".
- **Lean:** `CPR/Part19/Main.lean` — `r19_2Power` (`.remove`)
- **Confidence:** high

### r 19.2(4) — no connector between (a) and (b) since 2023
- **Category:** A1 (with A3 effect: the result is ambiguous)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(4) The court may order a new party to be substituted for an existing one if— (a)the existing party's interest or liability has passed to the new party; (b)it is desirable to substitute the new party so that the court can resolve the matters in dispute in the proceedings."
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): the same (no connector).
- **History:** Until 5.4.2023, (a) ended "; and" (version of r 19.2 as at 5.4.2023, checked). S.I. 2023/105 r 12(2) (6.4.2023): "In rule 19.2(4)(a), at the end, omit 'and'". Nothing was inserted. The explanatory note puts the Part 19 changes under the duty to make rules "simple and simply expressed", and the explanatory memorandum (paras 7.2–7.3) calls them a review "for duplication, clarity and modernisation". Neither says the substitution test was meant to change.
- **Issue:** Before 2023 both conditions were required. After the bare omission, a reader cannot tell whether (a) and (b) are now alternatives (compare para (2), "(a)…; or (b)…") or still cumulative. Worked example: an assignee to whom the claimant's interest has passed, where substitution is not needed to resolve the matters in dispute. On a disjunctive reading (a) alone lets the court substitute; on the conjunctive reading it cannot. If the omission was meant to change the law, it is a substantive change made in a simplification exercise. If it was not, the "and" (or an "or") needs restoring.
- **Suggested fix:** decide the intended test and insert "; and" or "; or" at the end of r 19.2(4)(a).
- **Lean:** `CPR/Part19/Main.lean` — `r19_2Power` (disjunctive), `r19_2_4_conjunctive` (pre-2023 test), `conjunctive_imp_disjunctive`
- **Confidence:** high on the facts; medium on which reading was intended

### Annotation F4 to r 19.2 — mislabelled "rule 19.4(a)"
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): annotation F4, attached to the omission marker at the end of r 19.2(4)(a): "Word in rule 19.4(a) omitted (6.4.2023) by virtue of The Civil Procedure (Amendment) Rules 2023 (S.I. 2023/105), rules 1(1), 12(2)"
- **History:** S.I. 2023/105 r 12(2) amends r 19.2(4)(a).
- **Issue:** The annotation names the wrong rule.
- **Suggested fix:** (for TNA) read "rule 19.2(4)(a)".
- **Lean:** n/a
- **Confidence:** high

### r 19.13(7) — "relief" for "remedy"
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): r 19.13(7) uses "the remedy claimed" (word substituted by S.I. 2023/105 r 12(14)(d), 6.4.2023).
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): "relief".
- **Issue:** justice.gov.uk shows the word as it was before April 2023. No difference in substance.
- **Lean:** `CPR/Part19/Main.lean` — docstring only
- **Confidence:** high

### r 19.13(9) — sub-paragraph (a) missing on justice.gov.uk
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(9) The following rules of Part 10 (acknowledgment of service) apply— (a)rule 10.4; and (b)rule 10.5, subject to the modification that references to the defendant are to be read as references to the person served with the notice."
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): "(9) The following rules of Part 10 (acknowledgment of service) apply – (b) rule 10.5, subject to the modification…"
- **Issue:** justice.gov.uk drops (a). The official text is fine, and its references (r 10.4 notice to claimant, r 10.5 contents) still fit the 2022 Part 10.
- **Lean:** `CPR/Part19/Main.lean` — `R19_13_9.applies`, `NoticeAcknowledgment`
- **Confidence:** high

B3 (Part 19): "judgements" in the r 19.13 heading (the contents table on legislation.gov.uk has the same spelling); "(GL)" for "(gl)"; "they"/"them" for "he"/"him" in rr 19.13(6) and 19.23(3) (the official text keeps "he"/"him"); r 19.7(3) "may order that person" for "may order that that person"; paragraph numbering formatted differently.

## Part 20

### r 20.11(3)(b) — "they wishes"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(3) An additional claimant may not enter judgment under paragraph (2)(b) without the court's permission if— (a)they have not satisfied the default judgment…; or (b)they wishes to obtain judgment for any remedy other than a contribution or indemnity."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "(b) they wish to obtain judgment…" (silently corrected)
- **History:** S.I. 2023/105 r 13(8)(b)(ii) (6.4.2023): "in sub-paragraph (b), for 'he' substitute 'they'". The verb was left alone. Compare (a), where "he has" became "they have".
- **Issue:** The pronoun was changed but the verb was not.
- **Suggested fix:** read "they wish".
- **Lean:** `CPR/Part20/Main.lean` (r 20.11 model; no effect)
- **Confidence:** high

B3 (Part 20): "their additional claim" for "the additional claim" (r 20.6(2)(a)(ii)); footnote numbers; layout.

## Part 21

### r 21.3(2) and (3) — "without the the court's permission"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): r 21.3(2) "A person may not, without the the court's permission—"; r 21.3(3) "no party may take any further step in the proceedings without the the court's permission until the protected party has a litigation friend."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "without the court's permission" in both places (silently corrected)
- **History:** Until 5.4.2023 the text read "without the permission of the court" (version as at 5.4.2023, checked). S.I. 2023/105 r 14(4): "for 'permission of the court' where those words appear in paragraphs (2) and (3) substitute 'the court's permission'". This left the original "the" in place.
- **Issue:** A doubled "the" in both paragraphs, caused by the amending instrument.
- **Suggested fix:** read "without the court's permission" in r 21.3(2) and (3).
- **Lean:** `CPR/Part21/Main.lean` (r 21.3 model; no effect)
- **Confidence:** high

### r 21.12(10)(h)(ii) — "Compensation Recovery Unit or the Department for Work and Pensions"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(ii)damages for past financial loss, net of any sums recoverable by the Compensation Recovery Unit or the Department for Work and Pensions."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): the same.
- **History:** r 21.12(10) inserted by S.I. 2023/105 r 14(13)(i) (6.4.2023), with this wording (checked). r 21.12(8), which (10)(h) follows, reads "…recoverable by the Compensation Recovery Unit of the Department for Work and Pensions".
- **Issue:** The CRU is part of the DWP. "or" makes it look like two bodies and does not match para (8).
- **Suggested fix:** read "Compensation Recovery Unit of the Department for Work and Pensions".
- **Lean:** `CPR/Part21/Main.lean` — r 21.12(10) witness-statement checklist (no effect)
- **Confidence:** high

### r 21.9(6) — "If" dropped
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(6) If that party does not serve the notice required by paragraph (4) within 28 days after the day on which the appointment … ceases the court may…"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "(6) that party does not serve the notice required by paragraph (4) within 28 days…"
- **Issue:** Without "If", the sentence does not make sense.
- **Lean:** `CPR/Part21/Main.lean` (r 21.9 model)
- **Confidence:** high

### r 21.12(7) — "Subject to paragraph (7)"
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(7) Subject to paragraph (8), where the claim is settled or compromised, or judgment is given, on terms that an amount not exceeding £5,000 is paid…"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "(7) Subject to paragraph (7), where the claim is settled…"
- **History:** S.I. 2023/105 r 14(13)(d) and (f) (6.4.2023) renumbered the paragraphs, and "in paragraph (7) as renumbered, for 'paragraph (7)' substitute 'paragraph (8)'".
- **Issue:** justice.gov.uk shows the new numbering with the old cross-reference, so the paragraph refers to itself. This is not a problem in the rules (an earlier Lean note had treated it as a slip).
- **Lean:** `CPR/Part21/Main.lean` — `withinBothCaps`
- **Confidence:** high

### r 21.12(8) — closing words "net of any sums recoverable by the CRU" dropped
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(b)damages for past financial loss, net of any sums recoverable by the Compensation Recovery Unit of the Department for Work and Pensions."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "(b) damages for past financial loss" (ends there)
- **History:** Before 2023, (b) read "damages for pecuniary loss other than future pecuniary loss," followed by the full-out words "net of any sums…". S.I. 2023/105 r 14(13)(g) replaced only the words from "pecuniary" to the end of (b).
- **Issue:** justice.gov.uk drops the words that lower the base for the 25% cap on costs. On its text the cap is higher than the law allows whenever CRU-recoverable sums exist.
- **Lean:** `CPR/Part21/Main.lean` — `withinCostsCapNet`, `withinCostsCapNet_zero`, `costsCapNet_le_gross`
- **Confidence:** high

B3 (Part 21): r 21.7 heading "to prevent person acting" (the contents table on legislation.gov.uk reads "a person"; the body on both sites lacks "a"); r 21.8(3)(a) drops "or" before "appearing to act as such"; "their litigation friend" for "his litigation friend" (r 21.9(4)(a)); "rule 44.4(3) and 46.9" for "rule 44.4(3) and rule 46.9" (r 21.12(5)); r 21.12(2)(b) ends "," for "; or"; footnote numbers.

## Part 22

### r 22.4(1) — word order
- **Category:** B2 (no difference in meaning)
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(1) The court may order a person who has failed to verify a document in accordance with rule 22.1 to do so."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "(1) The court may order a person who has failed to do so in accordance with rule 22.1 to verify the document."
- **History:** "do so" substituted by S.I. 2023/788 r 13(4)(a) (1.10.2023).
- **Issue:** justice.gov.uk has rearranged the words, so its text never was the law. No difference in substance.
- **Lean:** `CPR/Part22/Main.lean` (r 22.4 model)
- **Confidence:** high

B3 (Part 22): layout and footnote numbers only.
