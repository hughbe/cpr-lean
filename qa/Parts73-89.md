# QA findings: CPR Parts 73–89

Range: Parts 73–89. Date checked: 14 December 2026. Every quote comes from a
fresh fetch, made that day, of `https://www.legislation.gov.uk/uksi/1998/3132/part/NN`
(the definitive text) and of the justice.gov.uk page linked from the rules
index. Where an entry says "as made", the amending S.I. was also fetched from
legislation.gov.uk (`/uksi/YYYY/NNN/...made`).

| Part | legislation.gov.uk currency | justice.gov.uk footer date | # A items | # B items |
|---|---|---|---|---|
| 73 | 14 Dec 2026 | Updated: Monday, 14 August 2023 | 3 | 0 |
| 74 | 14 Dec 2026 | Updated: Wednesday, 14 April 2021 (text includes 2024–25 changes) | 2 | 3 |
| 75 | 14 Dec 2026 | Updated: Thursday, 1 October 2026 | 1 | 1 |
| 76 | 14 Dec 2026 | Updated: Monday, 30 January 2017 | 1 | 1 |
| 77 | 14 Dec 2026 | Updated: Thursday, 6 April 2023 (text includes Section 3, Dec 2025) | 2 | 2 |
| 78 | 14 Dec 2026 (revoked) | no page (index: "Part 78 – European Procedures – REVOKED"; `/part78` returns 404) | 0 | 0 |
| 79 | 10 Dec 2026 | Updated: Monday, 6 September 2021 | 1 | 3 |
| 80 | 14 Dec 2026 | Updated: Monday, 30 January 2017 | 0 | 2 |
| 81 | 14 Dec 2026 | Updated: Saturday, 6 April 2024 | 0 | 1 |
| 82 | 14 Dec 2026 | Updated: Monday, 30 January 2017 (text includes 2025 and 2026 changes, incl. S.I. 2026/97: r 82.26A and words in r 82.23) | 3 | 1 |
| 83 | 14 Dec 2026 | Updated: Monday, 14 August 2023 (text includes S.I. 2026/817) | 3 | 2 |
| 84 | 14 Dec 2026 | Updated: Monday, 14 August 2023 | 2 | 0 |
| 85 | 14 Dec 2026 | Updated: Monday, 30 January 2017 | 2 | 0 |
| 86 | 14 Dec 2026 | Updated: Monday, 30 January 2017 | 1 | 0 |
| 87 | 14 Dec 2026 | Updated: Thursday, 6 April 2023 | 1 | 0 |
| 88 | 14 Dec 2026 | Updated: Monday, 30 January 2017 | 0 | 0 |
| 89 | 14 Dec 2026 | Updated: Monday, 14 August 2023 | 0 | 0 |

Totals: 22 A items (A1: 16, A4: 6; there are no A2 or A3 items) and 16 B items.

---

## Part 73: Charging orders, stop orders and stop notices

### r 73.7(2): "judgement"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "a statement of the amount due under the judgement or order including any costs and interest"
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): same ("judgement").
- **History:** r 73.7 as substituted by S.I. 2016/234 (6 Apr 2016).
- **Issue:** Spelling slip. Everywhere else the CPR use "judgment", including the same paragraph ("the judgment creditor").
- **Suggested fix:** read "judgment".
- **Lean:** none (comment only, `CPR/Part73/Main.lean` docstring).
- **Confidence:** high

### r 73.7(7)(e): stray "on"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "The persons to be served … are— … (e)if the order relates to an interest under a trust, on such of the trustees as the court directs;"
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): same.
- **History:** S.I. 2016/234 (6 Apr 2016).
- **Issue:** The list names "the persons to be served", so "on" in (e) does not fit the grammar. It looks like a survival from an earlier "must be served on …" form.
- **Suggested fix:** delete "on".
- **Lean:** none
- **Confidence:** high

### Part 73 table of contents: r 73.15 entry and r 73.22
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): contents "Discharge or variation of order | Rule 73.15"; body heading of r 73.15 "Variation or discharge of order". The contents table ends at "Rule 73.21", and r 73.22 (inserted 2006) has no entry.
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): contents "Variation or discharge of order | Rule 73.15" and "Rule 73.22 | Rule 73.22".
- **History:** S.I. 2016/234 r 15 replaced only the entries for rr 73.1–73.10. The r 73.15 entry and the missing r 73.22 entry come from earlier versions. r 73.22 was inserted by S.I. 2006/1689.
- **Issue:** The contents entry does not match the rule heading, and r 73.22 is not listed. This is cosmetic, and r 73.22 itself has no heading.
- **Suggested fix:** make the r 73.15 entry read "Variation or discharge of order"; add an entry (and heading) for r 73.22, e.g. "Orders under section 23 of the Partnership Act 1890".
- **Lean:** none
- **Confidence:** medium (the origin of the old entries was not traced further back than 2016)

**B3 (Part 73):** justice.gov.uk does not show spent r 73.3(8) (moved to r 73.7(8)), has no full stop at the end of r 73.7(8), adds a comma after "Civil National Business Centre" in r 73.3(2), prints the contents entry "Rule 73.22 | Rule 73.22", and sets Section headings as "SECTION I – CHARGING ORDERS".

---

## Part 74: Enforcement of judgments in different jurisdictions

### r 74.2(1)(f): "any further writ in favour of any such writs"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "and any further writ in favour of any such writs, but does not include a writ of control."
- **justice.gov.uk** (footer "Updated: Wednesday, 14 April 2021"): same.
- **History:** inserted by S.I. 2014/407 r 34(b)(iii) (6 Apr 2014). "In favour of" is the wording of the S.I. as made.
- **Issue:** The same S.I. inserted the same definition of "writ of execution" in r 83.1(2) and r 85.2(1)(s), and both of those say "any further writ in aid of any such writs" (a writ in aid is the term of art). "In favour of" appears to be a slip.
- **Suggested fix:** read "in aid of".
- **Lean:** `CPR/Part74/Main.lean`: `Writ.inAid` (modelled as "a further writ in aid of" one of the other writs, the evident meaning).
- **Confidence:** medium (the meaning is still recoverable)

### r 74.5(1)(b): S.I. 2024/595 instruction inverted (editorial note)
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(a)the application for registration; [F37and] (b)any proceedings brought to set aside the registration[F38, ] … as if the judgment creditor were a claimant." Annotation F38: "comma substituted for word".
- **History:** S.I. 2024/595 r 4(5)(b) as made: "at the end of sub-paragraph (b), substitute '; and' for a comma". Before that amendment, (b) ended "; and" (the 2024-01-01 version on legislation.gov.uk), not with a comma.
- **Issue:** The amending instruction is the wrong way round: read literally there is no comma to replace. legislation.gov.uk has applied the evident intention, which gives a sensible text. No change is needed to the consolidated text. This is recorded so the Committee and TNA are aware that the instruction in S.I. 2024/595 was inverted and the annotation does not describe what the S.I. says.
- **Lean:** none
- **Confidence:** high

### r 74.1(4B)(a): revoked limb still printed
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(4B) Section VI applies to— (a). . . . (b)the enforcement in England and Wales of certified protection measures …"
- **justice.gov.uk** (footer "Updated: Wednesday, 14 April 2021"): "(a) the certification in England and Wales of outgoing protection measures; and"
- **History:** (a) omitted from 31 Dec 2020 by S.I. 2019/521 reg 15(3)(b)(i).
- **Issue:** justice.gov.uk prints a revoked sub-paragraph. It also still shows the "outgoing" Section VI rules only as "Rules 74.36 to 74.45 omitted", which is consistent with the revocation.
- **Lean:** `CPR/Part74/Main.lean` docstring (modelled as omitted).
- **Confidence:** high

### r 74.13(1)(d): Legal Services Commission and r 43.2
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "the applicant was a person to whom legal aid, as defined in rule 44.1, was provided."
- **justice.gov.uk** (footer "Updated: Wednesday, 14 April 2021"): "the applicant was an assisted person or an LSC funded client, as defined in rule 43.2(1)(h) and (i)."
- **History:** substituted 1 Apr 2013 by S.I. 2013/534 Sch para 13(b).
- **Issue:** justice.gov.uk shows the pre-LASPO text, which refers to the abolished Legal Services Commission and to r 43.2, which no longer exists.
- **Lean:** `CPR/Part74/Main.lean` docstring.
- **Confidence:** high

### r 74.3(1): sub-paragraph (d) misplaced on justice.gov.uk
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(c)section 4B of the 1982 Act; and (d)section 4C of the 1982 Act, for the registration of foreign judgments for enforcement in England and Wales."
- **justice.gov.uk** (footer "Updated: Wednesday, 14 April 2021"): "(c) section 4B of the 1982 Act; for the registration of foreign judgments for enforcement in England and Wales; and (d) section 4C of the 1982 Act."
- **History:** S.I. 2024/595 r 4(3) inserted "and" at the end of (c) and inserted "(d)section 4C of the 1982 Act," after (c). The trailing comma in the S.I. shows that the closing words follow (d).
- **Issue:** justice.gov.uk puts (d) after the closing words and drops the "and" after (c). As printed there, the closing words do not govern 2019 Hague Convention applications.
- **Lean:** `CPR/Part74/Main.lean` docstring (the legislation.gov.uk layout is modelled).
- **Confidence:** high

**B3 (Part 74):** "section VI of Part 25" in r 74.5(1) (legislation.gov.uk "Section VI", S.I. 2025/106); an extra "and" after r 74.2(1)(d); omitted provisions printed as "Omitted"; footnote markers run into Act names ("Act 19201"); the footer date (14 April 2021) is older than the 2024–25 amendments the page already contains.

---

## Part 75: Traffic enforcement

### r 75.9(3)(b): defined term not used
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): r 75.9(3)(b) "certify that there has been no relevant return of the warrant of control;". The definition in r 75.1(2)(b) is "'no relevant return to the warrant' means that—".
- **justice.gov.uk** (footer "Updated: Thursday, 1 October 2026"): same.
- **History:** r 75.9 substituted for rr 75.9–75.11 from 1 Oct 2026 by S.I. 2026/817 r 25(7). The old rr 75.9(b) and 75.10(ii) read "no relevant return to the local authority warrant of control".
- **Issue:** The new rule does not use the defined expression ("return of" for "return to"). The meaning is clear, but the defined term should be used.
- **Suggested fix:** read "no relevant return to the warrant".
- **Lean:** `CPR/Part75/Main.lean`: `WarrantOutcome.noRelevantReturn`, `EnforcementApplication`.
- **Confidence:** high (low importance)

### r 75.7: heading
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): heading "Local authority warrant of control".
- **justice.gov.uk** (footer "Updated: Thursday, 1 October 2026"): heading "Warrant of execution" (its own contents table says "Local authority warrant of control").
- **History:** heading substituted 6 Apr 2014 by S.I. 2014/407 r 35(f)(i).
- **Issue:** justice.gov.uk shows the pre-2014 heading.
- **Lean:** `CPR/Part75/Main.lean` docstring.
- **Confidence:** high

**B3 (Part 75):** r 75.5 numbered "(1)" although it has one paragraph; "The centre" in the contents and r 75.2 heading; "district judge" (lower case) in r 75.5A(1); the footnote marker "(1 (opens in a new tab))" in r 75.1(2)(ba). rr 75.10–75.11 are absent from justice.gov.uk, which is correct: they were replaced by r 75.9 from 1 Oct 2026.

---

## Part 76: Proceedings under the Prevention of Terrorism Act 2005

### r 76.12(2)(b)–(c): legislation.gov.uk drops the word "rule"
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(b)[F5 52.12] (appellant's notice); (c)[F6 52.13] (respondent's notice); and (d)rule [F7 52.21]"
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): "(b) rule 52.12 (appellant's notice); (c) rule 52.13 (respondent's notice)"
- **History:** S.I. 2016/788 r 13(1)(b)–(c) as made: "for '52.4' substitute '52.12'" and "for '52.5' substitute '52.13'". Only the numbers were replaced; the pre-2016 text read "rule 52.4" and "rule 52.5".
- **Issue:** legislation.gov.uk has lost the word "rule" from (b) and (c). Compare (d), and r 76.16(2)(a)–(b), which keep it. Also for TNA: S.I. 2016/788 r 13(2) amends "sub-paragraph (b)" and "(c)" of r 76.16(2), which has only (a) and (b). legislation.gov.uk has applied the amendments to (a) and (b) (annotations F13–F14), which is the evident intention.
- **Lean:** `CPR/Part76/Main.lean`: `disappliedPart52`, `s10_no_permission`.
- **Confidence:** high

### r 76.12(2)(a): "rule 52.12 (permission)"
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(a)rules 52.3, 52.4 and 52.6 (permission);"
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): "(a) rule 52.12 (permission);" followed by "(b) rule 52.12 (appellant's notice);"
- **History:** S.I. 2016/788 r 13(1)(a) (3 Oct 2016): for "rule 52.3" substitute "rules 52.3, 52.4 and 52.6".
- **Issue:** justice.gov.uk lists r 52.12 twice. The permission limb has never read "rule 52.12".
- **Lean:** `CPR/Part76/Main.lean`: `disappliedPart52`.
- **Confidence:** high

**B3 (Part 76):** Sections numbered I–V (legislation.gov.uk 1–5); Section 2 heading "APPLICATION" (legislation.gov.uk "Applications"); r 76.15 numbered "(1)" although it has one paragraph; omitted r 76.1(3)(g) not shown; closing ")" missing after "Practice Directions 52A to 52E" in rr 76.12(3) and 76.16(3).

---

## Part 77: Provision in support of criminal justice

### r 77.30(1): "clamant"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "Where the clamant or special advocate fails to comply with a direction of the court, the court may serve on the claimant or the special advocate a notice"
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): "Where the claimant or special advocate fails …" (silently corrected).
- **History:** Section 3 (rr 77.16–77.33) inserted 31 Dec 2025 by S.I. 2025/1229. "Clamant" is in the S.I. as made.
- **Issue:** Typing slip for "claimant".
- **Suggested fix:** read "claimant".
- **Lean:** `CPR/Part77/ReleaseReferrals.lean` (module docstring; modelled as "claimant").
- **Confidence:** high

### Part 77 table of contents: r 77.29 entry cites r 77.27(7)(b)
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): contents "Consideration of the claimant's objection under rule 77.27(7)(b) | Rule 77.29"; body heading "Consideration of the claimant's objection under rule 77.28(7)(b)".
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): same contents entry ("77.27(7)(b)").
- **History:** S.I. 2025/1229 as made (31 Dec 2025) has "77.27(7)(b)" in the contents entry and "77.28(7)(b)" in the heading and in r 77.29(1).
- **Issue:** r 77.27 (appointment of special advocate) has only paragraphs (1)–(3). The objection procedure is in r 77.28(7)(b).
- **Suggested fix:** in the contents, read "rule 77.28(7)(b)".
- **Lean:** none
- **Confidence:** high

### r 77.1: paragraph (c) missing on justice.gov.uk
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(a)in Section 1, … sections 9, 17 and 18 of that Act; (b)in Section 2, … an order quashing an acquittal; and (c)in Section 3, referrals of release decisions under section 32ZAA …"
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): "(a) … of that Act; and (b) … for an order quashing an acquittal." with no (c), although the page prints Section 3 itself.
- **History:** S.I. 2025/1229 r 3(2) (31 Dec 2025).
- **Issue:** justice.gov.uk has added Section 3 but not the matching amendments to r 77.1.
- **Lean:** `CPR/Part77/Main.lean` docstring.
- **Confidence:** high

### r 77.6(3)(d)(ii): "justices' clerk"
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "a note of the evidence made by the justices' legal adviser,"
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): "a note of the evidence made by the justices' clerk,"
- **History:** S.I. 2020/100 Sch para 5(4) (6 Apr 2020).
- **Issue:** justice.gov.uk shows the pre-April 2020 wording.
- **Lean:** `CPR/Part77/Main.lean` docstring.
- **Confidence:** high

**B3 (Part 77):** Sections numbered I/II (legislation.gov.uk "SECTION 1 –", "SECTION 2"); footnote markers run into Act names ("Act 20071"); the footer date (6 April 2023) is older than Section 3 (31 Dec 2025), which the page prints. The S.I. 2026/97 interim-SCPO amendments are not yet in force and are correctly absent from both sites.

---

## Part 78: European procedures (revoked)

No findings. legislation.gov.uk prints only the heading "PART 78 EUROPEAN ... PROCEDURES" and a dotted line, with the annotation "Pt. 78 revoked (31.12.2020) by … S.I. 2019/521 … (with reg. 27)". The justice.gov.uk index lists "Part 78 – European Procedures – REVOKED" without a link, and `/part78` returns 404. That is consistent with the revocation, so the missing page is not a defect.

---

## Part 79: Counter-Terrorism Act 2008, Terrorist Asset-Freezing etc. Act 2010 and Sanctions and Anti-Money Laundering Act 2018

### Part 79 table of contents: notification order rule numbered "79.30"
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 10 Dec 2026): contents "Supply of court documents | Rule 79.30" followed by "5. NOTIFICATION ORDERS | Application for a notification order | Rule 79.30". In the body the rule is "79.31".
- **justice.gov.uk** (footer "Updated: Monday, 6 September 2021"): "Applications for a notification order | Rule 79.31".
- **History:** entry inserted 1 Oct 2009 by S.I. 2009/2092 r 18(a). As made, the S.I. reads "Rule 79.31".
- **Issue:** Transcription error on legislation.gov.uk. The official text has 79.31.
- **Lean:** `CPR/Part79/Main.lean` docstring.
- **Confidence:** high

### r 79.11(4): "the appropriate Minister" printed twice
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 10 Dec 2026): "(4) Where a special advocate has been appointed, the appropriate Minister must serve on that special advocate a copy of the grounds and evidence"
- **justice.gov.uk** (footer "Updated: Monday, 6 September 2021"): "(4) Where a special advocate has been appointed the appropriate Minister, the appropriate Minister must serve on that special advocate"
- **History:** "the appropriate Minister" substituted for "the Treasury" by S.I. 2019/147 r 3(9)(a) (1 Mar 2019).
- **Issue:** The words are duplicated on justice.gov.uk, which garbles the sentence.
- **Lean:** `CPR/Part79/Main.lean` docstring.
- **Confidence:** high

### r 79.15: "specified in rule in Sections 2 and 3"
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 10 Dec 2026): "This Section applies to all proceedings specified in Sections 2 and 3 of this Part."
- **justice.gov.uk** (footer "Updated: Monday, 6 September 2021"): "This Section applies to all proceedings specified in rule in Sections 2 and 3 of this Part."
- **History:** words substituted 24 Dec 2010 by S.I. 2010/3038 r 3(k).
- **Issue:** Stray "in rule" left over from the earlier text ("specified in rule 79.1(1)…").
- **Lean:** `CPR/Part79/Main.lean` docstring.
- **Confidence:** high

### Part 79 table of contents on justice.gov.uk: rr 79.26 and 79.29
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 10 Dec 2026): "Consideration of the appropriate Minister's application | Rule 79.26"; "Application by appropriate Minister for reconsideration of order, direction or judgment | Rule 79.29"
- **justice.gov.uk** (footer "Updated: Monday, 6 September 2021"): "Consideration of the Treasury's application | Rule 79.26"; "Application by appropriate Minister's for reconsideration of order, direction or judgment | Rule 79.29"
- **History:** S.I. 2019/147 r 3(3)(d)–(e) (1 Mar 2019).
- **Issue:** The r 79.26 entry still names the Treasury (B1). The r 79.29 entry has a stray possessive (a B2 garble). The body headings on justice.gov.uk are correct.
- **Lean:** none
- **Confidence:** high

**B3 (Part 79):** Sections numbered I–V; Section 4 heading "THAT APPLY TO" (the legislation.gov.uk body says "APPLICABLE TO", although its contents say "THAT APPLY TO"); r 79.23 shows "(iii) omitted" rather than gaps for (1)(b)(iii) and (1A); r 79.29 heading "by the appropriate Minister" (legislation.gov.uk "by appropriate Minister"). On legislation.gov.uk (for TNA), r 79.1(2)(aa) lacks the opening quotation mark before "the 2010 Act", and rr 79.12(4) and 79.29(3) begin with a lower-case "the appropriate Minister" (as substituted by S.I. 2019/147).

---

## Part 80: Terrorism Prevention and Investigation Measures Act 2011 (and NSA 2023 Part 2)

### Whole Part: S.I. 2023/1397 amendments missing
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): title "Proceedings under the Terrorism Prevention and Investigation Measures Act 2011 and Part 2 of the National Security Act 2023"; r 80.1(1)(a) "TPIM proceedings and relevant proceedings in the High Court"
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): r 80.1(1)(a) "TPIM proceedings in the High Court"; the title and definitions say nothing about the National Security Act 2023.
- **History:** Civil Procedure (Amendment No. 4) Rules 2023 (S.I. 2023/1397), in force 20 Dec 2023. They amend the title, r 80.1(3) (definitions (a), (c)–(e), (fa), (fb), (g), (ha), (i), (j), (n)), substitute r 80.6(1)–(3), and add "or Part 2 notice / Part 2 subject / relevant proceedings" throughout rr 80.3–80.19.
- **Issue:** justice.gov.uk does not show that Part 80 now also governs prevention and investigation measures under Part 2 of the National Security Act 2023.
- **Lean:** `CPR/Part80/Main.lean` docstring.
- **Confidence:** high

### r 80.8(1)(a): wrong text
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "Part 52 (appeals) applies to an appeal under section 16 of the TPIM Act or section 52 of the National Security Act, subject to— (a)rule 80.2;"
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): "Part 52 (appeals) applies to an appeal under section 16 of the Act, subject to – (a) rules 52.3, 52.4 and 52.6;"
- **History:** (1)(a) has read "rule 80.2" throughout. "rules 52.3, 52.4 and 52.6" belongs in (2)(a) (S.I. 2016/788 r 14(1)(a)).
- **Issue:** justice.gov.uk repeats the (2)(a) text in (1)(a). As printed, Part 52 would apply "subject to" the very rules that (2)(a) disapplies, and the r 80.2 overriding-objective qualification would be lost.
- **Lean:** `CPR/Part80/Main.lean` docstring.
- **Confidence:** high

**B3 (Part 80):** "section IV" for "section 4" in rr 80.8(1)(b) and 80.12(1)(b); "rule 52.3, 52.4 and 52.6" for "rules …" in r 80.8(2)(a); closing ")" missing after "52A to 52E" in rr 80.8(3) and 80.12(3); Sections numbered I–IV. On legislation.gov.uk (for TNA), the Part title runs words together: "Act 2011and Part 2".

---

## Part 81: Contempt of court

### r 81.8(8): "that judgment i transcribed"
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "that judgment is transcribed and published on the website of the judiciary of England and Wales."
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): "that judgment i transcribed and published on the website of the judiciary of England and Wales."
- **History:** words substituted 1 Oct 2022 by S.I. 2022/783 r 31 (annotation F10).
- **Issue:** Typing slip on justice.gov.uk.
- **Lean:** `CPR/Part81/Main.lean` docstring.
- **Confidence:** high

**B3 (Part 81):** none beyond rule-number layout. Otherwise the two texts agree word for word.

---

## Part 82: Closed material procedure

### r 82.23(1A)–(1C): placed inside paragraph (1) on legislation.gov.uk
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(c)the special advocate, (1A) If the court considers … (1C) A draft closed defence is not a statement of case. and must give directions for a directions hearing unless it considers that the application can be determined on the papers …"
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): "(c) the special advocate, and must give directions for a directions hearing unless … (1A) If the court considers …"
- **History:** S.I. 2025/893 r 11(2) (12 Sep 2025): "In rule 82.23, after paragraph (1) insert" (1A)–(1C).
- **Issue:** The closing words "and must give directions …" belong to paragraph (1). legislation.gov.uk has put the new paragraphs between (1)(c) and those words, which splits paragraph (1). justice.gov.uk has it right. The Lean docstring's note that this is a justice.gov.uk layout difference with "meaning unchanged" should be read the other way round: the error is on legislation.gov.uk.
- **Lean:** `CPR/Part82/Main.lean` docstring.
- **Confidence:** high

### r 82.23: annotations F12 and F14 cite "rule 83.23"
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): F12 "First occurrence of rule 83.23(3) renumbered as rule 83.23(2) (6.4.2025) by … S.I. 2025/106, rules 1(1), 17(2)(b)"; F14 "Second occurrence of rule 83.23(3) omitted …"
- **Issue:** The annotations are attached to r 82.23 but say "83.23".
- **Lean:** none
- **Confidence:** high

### r 82.23(1A)(b): paragraph ends with a semicolon
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "… as the court considers appropriate ("a draft closed defence"); (1B) A draft closed summary or a draft closed defence—"
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): same.
- **History:** S.I. 2025/893 r 11(2) as made.
- **Issue:** (1A) is a free-standing paragraph, so it should end with a full stop, not a semicolon.
- **Suggested fix:** replace the semicolon with a full stop.
- **Lean:** none
- **Confidence:** high (cosmetic)

### r 82.1(2)(da): definition of "Secretary of State" missing
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(da)"Secretary of State" is to be construed in accordance with section 14(1) of the Act;"
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): goes from "(d) 'relevant person' …" straight to "(e) 'section 6 proceedings' …".
- **History:** inserted 3 May 2023 by S.I. 2023/424 (Transfer of Functions (National Security and Investment Act 2021 etc) Order), Sch para 33.
- **Issue:** justice.gov.uk omits the amendment, although it does carry the 2025 amendments to r 82.23.
- **Lean:** `CPR/Part82/Main.lean` docstring.
- **Confidence:** high

**B3 (Part 82):** "Scope of this section" (lower case) in the contents and the rr 82.4, 82.19 and 82.27 headings; Section headings in capitals; r 82.31(2)(a) "or the County Court" (legislation.gov.uk "or County Court"). Note that the footer date was found ("Updated: Monday, 30 January 2017"), although the Lean docstring says none was.

---

## Part 83: Writs and warrants – general provisions

### r 83.14(2)(c): possible lost sequestration limb
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(2) A judgment or order for the delivery of any goods or payment of their assessed value may be enforced by … (a)writ of delivery to recover the goods or their assessed value; (b)by order of the court, writ of specific delivery; (c)proceedings for contempt of court under Part 81;"
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): same, ending "Part 81."
- **History:** S.I. 2020/747 r 16(3) (1 Oct 2020) substituted r 83.14(1)(b), (1)(c) and (2)(c). Before that, (2)(c) read "in a case in which rule 81.20 applies, writ of sequestration". In (1) the S.I. replaced the committal and sequestration limbs with "(b)proceedings for contempt …; (c)where no such proceedings are brought, by a writ of sequestration." In (2) the only sequestration limb became "proceedings for contempt …;", ending with a semicolon and nothing after it. r 83.13(1) follows the (1) pattern.
- **Issue:** The trailing semicolon, and the contrast with rr 83.13(1)(c) and 83.14(1)(c), suggest that a further item ("(d) where no such proceedings are brought, by a writ of sequestration") was intended. As the text stands, the 2020 amendment removed sequestration as a means of enforcing a delivery-or-value judgment. At the least, the semicolon should be a full stop.
- **Suggested fix:** the Committee to confirm whether sequestration was meant to be removed from r 83.14(2). If not, add "(d)where no such proceedings are brought, by a writ of sequestration."; otherwise end (c) with a full stop.
- **Lean:** `CPR/Part83/Writs.lean`: `deliveryMeans` (models the text as written: sequestration only where there is no assessed-value alternative).
- **Confidence:** medium (the policy intent is not known)

### Part 83 table of contents: r 83.8A missing
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): the contents go from "83.8 | Writs and warrants – information about execution of the writ or warrant" to "SECTION III WRITS"; the body has "Notice of execution of writs and warrants of possession 83.8A".
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): lists "Notice of execution of writs and warrants of possession | Rule 83.8A".
- **History:** r 83.8A inserted by S.I. 2020/747 r 16(1) (in force 23 Aug 2020). The S.I. amended the contents tables of other Parts (rr 5, 9, 12) but not that of Part 83.
- **Issue:** The contents table is incomplete.
- **Suggested fix:** add the entry for r 83.8A.
- **Lean:** none
- **Confidence:** high

### Part 83 table of contents: "Writsand"
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "83.2 | Writsand warrants of control …", "83.3 | Writsand warrants other than …", "83.7 | Writsof control …", "83.11 | Writsrelating to ecclesiastical property" and others.
- **Issue:** Missing spaces in eight contents entries in the legislation.gov.uk HTML. The body headings are correct.
- **Lean:** none
- **Confidence:** high

### r 83.8A(3)–(4): "must each must"
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): (3) "… referred to in paragraph (2)(b) must each— (a)be addressed to—"; (4) "The notice of eviction and any further notice of eviction or further notices of eviction must each be delivered by—"
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): (3) "… referred to in paragraph (2)(b) must each must—"; (4) "… further notices of eviction must each must be delivered by—"
- **History:** r 83.8A inserted by S.I. 2020/747; the words in (3) and (4) were substituted 1 Oct 2024 by S.I. 2024/839 r 19(b)(i) and (c) (annotations F15, F17).
- **Issue:** Duplicated "must" on justice.gov.uk in both paragraphs.
- **Lean:** `CPR/Part83/Main.lean`: `EvictionNotice`.
- **Confidence:** high

### r 83.9(1)(ca): "in the any other part"
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(ca)where the proceedings are in any other part of the Business and Property Division, the court office at the Rolls Building;"
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): "(ca) where the proceedings are in the any other part of the Business and Property Division, the court office at the Rolls Building;"
- **History:** words substituted 1 Oct 2026 by S.I. 2026/817 r 27.
- **Issue:** Stray "the" on justice.gov.uk.
- **Lean:** `CPR/Part83/Main.lean` docstring.
- **Confidence:** high

**B3 (Part 83):** r 83.9(1)(b) has no closing semicolon; r 83.14(2)(c) ends with "." (legislation.gov.uk ";"); footnote markers run into Act names; Section headings in capitals; the footer date (14 August 2023) is older than the S.I. 2026/817 text the page contains.

---

## Part 84: Enforcement by taking control of goods

### r 84.7: "those Regulations-—"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "at times other than those permitted by regulation 22(2), (3) or (4) of those Regulations-—"
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): "… of those Regulations—"
- **History:** S.I. 2014/407 Sch (6 Apr 2014). The stray hyphen is in the S.I. as made.
- **Issue:** Typographical slip: a hyphen before the dash.
- **Suggested fix:** delete the hyphen.
- **Lean:** `CPR/Part84/Main.lean` docstring.
- **Confidence:** high (cosmetic)

### Part 84 table of contents: Section IV missing
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): the contents end at "84.16 | Disputes about the amount of fees or disbursements recoverable under the Fees Regulations"; the body continues with "SECTION IV Proceedings in relation to certificates under section 64 of the 2007 Act" (rr 84.17–84.20).
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): lists Section IV and rr 84.17–84.20.
- **History:** Section IV inserted 6 Apr 2014 by S.I. 2014/482 r 4. That S.I. did not amend the contents table.
- **Issue:** The official contents table was never updated. Because the S.I. itself left the table alone, this is a gap in the rules, not a legislation.gov.uk editorial error.
- **Suggested fix:** add the Section IV heading and entries for rr 84.17–84.20.
- **Lean:** `CPR/Part84/Main.lean` docstring.
- **Confidence:** high

**B3 (Part 84):** footnote markers run into the text ("Act 20071", "Schedule 125for" in r 84.13(1)); Section headings in capitals. On legislation.gov.uk (for TNA), the r 84.18 heading reads "section 64 of the 2007Act".

---

## Part 85: Claims on controlled goods and executed goods

### r 85.9(2): time runs from a notice the debtor never receives
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(2) The debtor must make an application within 7 days of receiving the notice under rule 85.8(3)"
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): same.
- **History:** Part 85 inserted 6 Apr 2014 by S.I. 2014/407; unamended.
- **Issue:** The r 85.8(3) notice is given by the creditor and other claimants "to the enforcement agent or relevant enforcement officer", not to the debtor. The debtor learns that the claim is disputed only from the agent's or officer's notification under r 85.8(4) ("must notify the debtor in writing within 3 days of receiving the notice in paragraph (3)"). Read literally, the debtor's 7 days never start.
- **Suggested fix:** read "within 7 days of receiving notification under rule 85.8(4)".
- **Lean:** `CPR/Part85/Main.lean`: `exemptApplicationInTime` (Modelling choice: time runs from receipt of the r 85.8(4) notification).
- **Confidence:** high

### r 85.2(1)(u): two items numbered "(vi)"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(v)"interest"; (vi)"money"; (vi)"premises"; (vii)"securities"."
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): same.
- **History:** S.I. 2014/407 (6 Apr 2014).
- **Issue:** Duplicated numbering.
- **Suggested fix:** renumber "premises" as (vii) and "securities" as (viii).
- **Lean:** `CPR/Part85/Main.lean` docstring.
- **Confidence:** high

**B3 (Part 85):** footnote markers run into the text ("Act 20071", "Schedule 122", "Schedule 125", "Regulations4" and others). Otherwise the two texts agree word for word.

---

## Part 86: Stakeholder claims and applications

### r 86.2(5): "persons who … asserts"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "on all other persons who, so far as they are aware, asserts a claim to the subject matter of the stakeholder application."
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): same.
- **History:** S.I. 2014/407 (6 Apr 2014).
- **Issue:** Agreement slip: "persons who … assert". Also cosmetic: the r 86.3 heading "Powers of court hearing a stakeholder application" differs from its contents entry "Powers of the court hearing …".
- **Suggested fix:** read "assert".
- **Lean:** `CPR/Part86/Main.lean` docstring.
- **Confidence:** high

**B3 (Part 86):** quotation-mark style only.

---

## Part 87: Applications for writ of habeas corpus

### r 87.1: first paragraph not numbered
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "87.1 This Part contains rules about applications to the court as follows — (a)… (b)… (2) In Sections 2 and 3—"
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): same, apart from "Sections II and III".
- **History:** S.I. 2014/3299 Sch 2 (6 Apr 2015). The text is the same as made.
- **Issue:** The rule has a paragraph (2) but no "(1)".
- **Suggested fix:** number the opening words "(1)".
- **Lean:** none
- **Confidence:** high (cosmetic)

**B3 (Part 87):** Sections numbered I, II, III, and "Sections II and III" in r 87.1(2) (legislation.gov.uk 1, 2, 3). (The r 87.3 contents entry "by a judge" against the heading "by a single judge" is the same on legislation.gov.uk, so it is a cosmetic mismatch in the official text, not a justice.gov.uk difference.)

---

## Part 88: Counter-Terrorism and Security Act 2015

No A or B findings. The r 88.28(3)(a) candidate is rejected: the ". . ." after "the date on which" on legislation.gov.uk is TNA's usual marker for words omitted by S.I. 2015/877, and justice.gov.uk correctly prints the amended text without them.

**B3 (Part 88):** stray closing quotation mark at the end of r 88.33 (".”"); Section headings "I APPLICATION OF THIS PART" and so on, in capitals.

---

## Part 89: Attachment of earnings

No A or B findings.

**B3 (Part 89):** stray opening quotation mark before r 89.17(4); Sections "SECTION I / II / III" (legislation.gov.uk "Section 1 / 2 / 3"); the index links Part 89 at the URL slug `…/civil/rules/art-89-attachment-of-earnings` ("art-89" for "part-89").

---

## Candidates checked and not raised

- **r 85.9(4)(b)–(c)** ("any other claimant to controlled goods", "the enforcement agent"). Not a slip. Paragraph (4) applies only in the County Court, where writs of execution (and so "executed goods") do not arise and enforcement is by enforcement agents. Paragraph (3), which applies in the High Court, rightly uses the wider terms.
- **rr 75.10–75.11.** Replaced by the new r 75.9 from 1 Oct 2026 (S.I. 2026/817 r 25(7)). Both sites are correct.
- **Part 78 missing on justice.gov.uk.** The Part was revoked 31 Dec 2020, and the index says so.
- **r 74.5 wording.** "section VI" / "Section VI" is case only (B3, above).
- **r 83.3(3) / Part 84 "12 months beginning with 29 February".** Not raised for the Committee. r 83.3(3) uses the standard formula ("valid for the period of 12 months beginning with the date of its issue"), and the general law on calendar months resolves the 29 February case. The Part 84 period is in reg 9 of the Taking Control of Goods Regulations 2013, not in the CPR. **For the coordinator (model only):** `CPR/Part83/Main.lean` `lastDayOf12Months` gives 27 Feb 2029 for a writ issued on 29 Feb 2028. `CPR/Part84/Main.lean` `lastDayOfMonthsBeginning` gives 28 Feb 2029, which matches the corresponding-date reasoning. The Part 83 result looks one day short.
