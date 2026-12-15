# QA findings — CPR Parts 49–56 (including Schedules 1 and 2)

Range: Parts 49, 50 (with Schedule 1 (RSC) and Schedule 2 (CCR)), 51, 52, 53, 54, 55, 56.
Date checked: 14 December 2026. Every quotation below comes from fresh fetches made on that date.
The legislation.gov.uk text of S.I. 1998/3132 is the definitive text. Amending instruments were checked "as made" on legislation.gov.uk; for S.I. 2014/610 and S.I. 2022/783 the printed PDFs were also checked.

| Part | legislation.gov.uk currency | justice.gov.uk footer date | # A items | # B items |
|---|---|---|---|---|
| 49 | 14 Dec 2026 | Saturday, 1 October 2022 | 0 | 1 |
| 50 + Schs 1–2 | 14 Dec 2026 (Part 50, Sch 1, Sch 2) | Part 50: Monday, 30 January 2017; Schedule pages and RSC/CCR Order pages: Monday, 30 January 2017 | 1 | 5 |
| 51 | 12 Dec 2026 | Tuesday, 6 April 2021 | 2 | 0 |
| 52 | 14 Dec 2026 | Sunday, 1 October 2023 | 2 | 2 |
| 53 | 14 Dec 2026 | Thursday, 6 April 2023 | 1 | 0 |
| 54 | 14 Dec 2026 | Saturday, 6 April 2024 | 5 | 2 |
| 55 | 12 Dec 2026 | Sunday, 1 October 2023 | 6 | 2 |
| 56 | 14 Dec 2026 | Sunday, 1 October 2023 | 2 | 1 |

General note (A4, applies to every Part page): the "Changes to legislation" box on each Part page lists only "rule 77.2A inserted by S.I. 2026/97 rule 7(4)" and "rule 77.1A(c) inserted by S.I. 2026/97 rule 7(3)(c)". It labels these as "Changes and effects yet to be applied to Part 55" (and likewise for Parts 49–56), although they are Part 77 changes. No outstanding change affects Parts 49–56. The footer dates on justice.gov.uk are unreliable: the Part 52 page (1 October 2023) and the Part 54 page (6 April 2024) already carry 2026 amendments.

---

## Part 49 — Specific Proceedings

### Part 49 heading — "Specialist" vs "Specific" Proceedings
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "PART 49 SPECIFIC PROCEEDINGS"; rule heading "Practice directions for specific proceedings".
- **justice.gov.uk** (footer "Updated: Saturday, 1 October 2022"): "PART 49 – SPECIALIST PROCEEDINGS". The rules index also says "Part 49 – Specialist Proceedings".
- **History:** Part 49 was substituted on 1.10.2022 by S.I. 2022/783, r 1(1), Sch 2. The printed S.I. reads "PART 49 / SPECIFIC PROCEEDINGS". Before that date the Part was headed "SPECIALIST PROCEEDINGS" (legislation.gov.uk point-in-time version at 30.9.2022). The words added to r 49.1 on 6.4.2025 (S.I. 2025/106, r 11) do appear on justice.gov.uk.
- **Issue:** justice.gov.uk still uses the Part heading from before October 2022. The rule text itself is correct.
- **Lean:** `CPR/Part49/Main.lean`: the module title already follows the instrument.
- **Confidence:** high

---

## Part 50 — Application of the Schedules (with Schedules 1 and 2)

### r 50(7)(a) — "Supreme Court Act 1981"
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(a)in a provision headed “RSC”, the Supreme Court Act 1981; and"
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): the same.
- **History:** the rule is unchanged since 1999. The Act was renamed the Senior Courts Act 1981 by the Constitutional Reform Act 2005, Sch 11 para 1 (1.10.2009).
- **Issue:** the rule uses the Act's old name. CRA 2005 Sch 11 para 1(2) substitutes "Senior Courts Act 1981" for those words "wherever they occur in any enactment". If "enactment" there covers the CPR, the text has already been amended in law and the error is legislation.gov.uk's for not applying the blanket amendment (which would make it A4). The same old name appears in Part 54 (see below), while other rules use "Senior Courts Act 1981".
- **Suggested fix:** read "the Senior Courts Act 1981".
- **Lean:** `CPR/Part50/Main.lean`: `Origin.theAct`, `theAct_rsc`
- **Confidence:** medium (the text is certain; whether Sch 11 para 1(2) already reaches subordinate legislation is not settled)

### r 50(4)(c) — "county court"
- **Category:** B1
- **Official text:** "applies only to proceedings in the [County Court]"
- **justice.gov.uk** (footer 30 January 2017): "applies only to proceedings in the county court."
- **History:** words substituted on 22.4.2014 by S.I. 2014/407, rr 2(1), 4(a)(iii) (with S.I. 2014/954, art 2(a)).
- **Issue:** justice.gov.uk does not show the 2014 amendment.
- **Confidence:** high

### Schedule 1 page and side menu — revoked RSC and CCR Orders still published
- **Category:** B1
- **Official text** (legislation.gov.uk Sch 1 and Sch 2, current to 14 Dec 2026): "Sch. 1 RSC Order 54 omitted (6.4.2015) by virtue of … S.I. 2014/3299, rules 2(c), 16". RSC Orders 17, 46 and 47 were omitted on 6.4.2014 (S.I. 2014/407, r 37). CCR Orders 22, 24, 25, 26 and 33 were omitted on 6.4.2014 (S.I. 2014/407, r 38), CCR Order 16 on 22.4.2014 (S.I. 2014/867, r 20), and CCR Order 27 on 6.4.2016 (S.I. 2016/234, r 22).
- **justice.gov.uk** (Schedule 1 page, footer "Updated: Monday, 30 January 2017"): the page lists "RSC Order 54 Applications for Writ of Habeas Corpus" and "RSC Order 54 Practice Direction", and the RSC Order 54 page prints the full Order. The site-wide side menu still links RSC Orders 17, 46, 47 and 54 and CCR Orders 16, 22, 24, 25, 26, 27 and 33.
- **Issue:** justice.gov.uk publishes Orders that were revoked between 2014 and 2016 alongside the live ones, with nothing to mark them as revoked. Only RSC Orders 79, 109 and 115 and CCR Orders 1, 28, 39, 44 and 49 still contain rules in force. This was confirmed by parsing both Schedules on legislation.gov.uk.
- **Lean:** `CPR/Part50/Main.lean`: `MenuOrder`, `menuOrders_not_in_force`, `habeasCorpus_not_in_schedule`
- **Confidence:** high

### RSC Orders 79, 109 and 115 pages — "Queen's Bench Division"
- **Category:** B1
- **Official text:** RSC Order 79 r 8(1): "No recognizance acknowledged in or removed into the [King's] Bench Division…". RSC Order 115 r 2: "…by a judge of the [Business and Property Division] or of the [King’s] Bench Division".
- **justice.gov.uk** (Order pages, footer 30 January 2017): Order 79 r 8(1) "…removed into the Queen’s Bench Division…". Order 115 r 2 "…a judge of the Business and Property Division or of the Queen’s Bench Division."
- **History:** "King's" substituted on 6.4.2023 by S.I. 2023/105, r 41 (RSC Order 79 r 8(1)–(2), Order 109 r 2(1), Order 115 rr 2, 12, 25(1)–(2), 38(1)). "Business and Property Division" substituted on 1.10.2026 by S.I. 2026/817, r 28.
- **Issue:** the justice.gov.uk pages include the 2026 amendment but not the 2023 one, so the Order 115 page mixes 2026 wording with pre-2023 wording. All three pages still show the 2017 footer date.
- **Confidence:** high

### Schedule 2 page — "CCR Order 1 Interpleader"
- **Category:** B2
- **Official text:** "CCR ORDER 1 CITATION, APPLICATION AND INTERPRETATION". Only r 6 remains in force.
- **justice.gov.uk** (Schedule 2 page, footer 30 January 2017): link text "CCR Order 1 Interpleader".
- **Issue:** wrong title. Interpleader was CCR Order 33, which was omitted in 2014.
- **Confidence:** high

### Side menu and Order page — CCR Order 27 headed "CCR ORDER 26"
- **Category:** B2
- **Official text:** "Sch. 2 CCR Order 27 omitted (6.4.2016) by virtue of … S.I. 2016/234" (Attachment of earnings). CCR Order 26 was "Warrants of execution, delivery and possession".
- **justice.gov.uk:** the menu entry and the page at `/sched_ccr/ccrorder27` are both headed "CCR ORDER 26 – ATTACHMENT OF EARNINGS". The menu therefore shows two different "CCR ORDER 26" entries.
- **Issue:** wrong Order number, on a page for an Order that has also been revoked (see the B1 entry above).
- **Confidence:** high

---

## Part 51 — Transitional Arrangements and Pilot Schemes

### Part 51 heading — "Transitional Arrangements" with no transitional rule left
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 12 Dec 2026): "PART 51 [Transitional Arrangements and Pilot Schemes]"; "51.1. . . . ." (omitted).
- **History:** the heading was substituted on 15.10.2001 by S.I. 2001/2792, r 5(a). r 51.1, the only transitional provision, was omitted on 6.4.2021 by S.I. 2021/117, r 12(1). What remains is r 51.2 (pilot schemes) and r 51.3 (coronavirus or other emergency).
- **Issue:** the heading describes content that no longer exists, and it does not mention the emergency power in r 51.3.
- **Suggested fix:** retitle, e.g. "Pilot Schemes and Temporary Modifications", when the Part is next amended.
- **Lean:** `CPR/Part51/Main.lean`: module docstring (status table, r 51.1 omitted)
- **Confidence:** medium (harmless, and a matter of tidiness)

### Phantom omitted "rule 51" entry
- **Category:** A4
- **Official text:** "[F2]51. . . . ." annotated "Rule 51 renumbered as rule 51.1 (15.10.2001)", followed by "[F3] 51.1. . . . ." annotated "Rule 51.1 omitted (6.4.2021)".
- **Issue:** legislation.gov.uk shows two omitted rules, "51" and "51.1", for what is one provision that was renumbered and later omitted.
- **Confidence:** high

---

## Part 52 — Appeals

### r 52.3(3) — r 62.10A carve-out added to (2) but not to (3); conflict with r 62.10A(2)
- **Category:** A3
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): r 52.3(2) "Unless the appeal is within paragraph (1)(c) [or the appeal is of a decision that is within rule 62.10A], an application for permission to appeal may be made—". r 52.3(3) "Unless the appeal is within paragraph (1)(c), where the lower court refuses an application for permission to appeal— (a) a further application for permission may be made to the appeal court".
- **History:** S.I. 2026/817, r 11(1) (in force 1.10.2026), as made: "In rule 52.3(2), after “paragraph (1)(c)” insert “or the appeal is of a decision that is within rule 62.10A”." The same instrument inserted r 62.10A(2): "Any application for permission to appeal against a decision within this rule must be made to the court which made that decision".
- **Issue:** for an Arbitration Act 1996 decision within r 62.10A, r 52.3(3)(a) still says that, after the lower court refuses permission, "a further application … may be made to the appeal court". It also requires the refusing order to name the court for that further application. Both conflict with r 62.10A(2) and with the statutory rule that only the court that made the decision may give permission. Worked example: the Commercial Court refuses permission to appeal its s 69 decision. Read literally, r 52.3(3) invites an application to the Court of Appeal that r 62.10A(2) forbids. The specific rule probably prevails, but the text contradicts itself.
- **Suggested fix:** in r 52.3(3), after "paragraph (1)(c)" insert "or the appeal is of a decision that is within rule 62.10A".
- **Lean:** `CPR/Part52/Main.lean`: `venueAllowedArb`, `arb_not_appeal_notice`, `furtherApplicationAvailable` (its docstring notes the gap), `RefusalOrder.complies`
- **Confidence:** medium (the textual conflict is certain; whether it was intended is for the Committee)

### r 52.11(3) — "the test … under rule 52.6(2)"
- **Category:** A1
- **Official text:** "…such a direction shall not be given unless the test for the grant of permission to appeal under rule 52.6(2) is met."
- **justice.gov.uk** (footer 1 October 2023): the same.
- **History:** unchanged since Part 52 was substituted on 3.10.2016 by S.I. 2016/788, Sch. The 2016 Schedule as made has the test in r 52.6(1) ("Except where rule 52.7 applies, permission to appeal may be given only where—") and the reference to "rule 52.6(2)" in r 52.11(3), so the slip dates from 2016.
- **Issue:** r 52.6(2) contains no test. It only lets an order limit the issues or impose conditions. The test is in r 52.6(1).
- **Suggested fix:** read "rule 52.6(1)".
- **Lean:** `CPR/Part52/JudicialReview.lean`: `mayDirectNoEffect`, `noEffect_needs_test`
- **Confidence:** high

### r 52.3(2)–(3) — S.I. 2026/817 words placed in the wrong paragraph
- **Category:** B2
- **Official text:** r 52.3(2) "Unless the appeal is within paragraph (1)(c) or the appeal is of a decision that is within rule 62.10A, an application…". r 52.3(3) "Unless the appeal is within paragraph (1)(c), where the lower court refuses…"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): r 52.3(2) "Unless the appeal is within paragraph (1)(c), an application…". r 52.3(3) "Unless the appeal is within paragraph (1)(c) or the appeal is of a decision that is within rule 62.10A, where the lower court refuses…"
- **History:** S.I. 2026/817, r 11(1) (1.10.2026) targets r 52.3(2) (quoted above).
- **Issue:** justice.gov.uk put the inserted words in (3) instead of (2). As printed there, the words never were the law. (See the A3 entry above for why they are arguably also needed in (3).)
- **Lean:** `CPR/Part52/Main.lean`: `venueAllowedArb`
- **Confidence:** high

### r 52.4(4) — "Business and Property Division lists"
- **Category:** B2
- **Official text:** "…nominated to hear cases in the [Business and Property Division]."
- **justice.gov.uk** (footer 1 October 2023): "…nominated to hear cases in the Business and Property Division lists."
- **History:** S.I. 2026/817, r 11(2) (1.10.2026): "for “Circuit Commercial, Chancery or Technology and Construction Court lists” substitute “Business and Property Division”". The substitution replaces the word "lists" as well.
- **Issue:** justice.gov.uk keeps the word "lists", which the substitution removed.
- **Confidence:** high

B3 (Part 52): r 52.3(1)(a)(ii) on justice.gov.uk drops the "or" after "habeas corpus;"; r 52.22(1)(a) drops "; or"; r 52.24(1)(a) prints "a barrister; or" although the "or" was omitted (F51); footnote numbers run into the text ("Access to Justice Act 19995", "Senior Courts Act 19816", "Pension Schemes Act 199311"); the contents table and Section headings are formatted differently.

---

## Part 53 — Media and Communications Claims

### r 53.5(2) — headings of rr 24.4–24.6 cited in brackets are from the old Part 24
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "In proceedings for summary disposal under sections 8 and 9 of the Act, rules 24.4 (procedure), 24.5 (evidence) and 24.6 (directions) apply."
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): the same.
- **History:** Part 24 was substituted on 1.10.2023 by S.I. 2023/788, r 1(1), Sch 2. (Note: the Lean docstring says S.I. 2023/572; legislation.gov.uk attributes the substitution to S.I. 2023/788.) r 53.5(2) has not been amended since. The current headings are r 24.4 "Timing of applications and hearing", r 24.5 "Application notice and evidence" and r 24.6 "Disposal of applications".
- **Issue:** the descriptions in brackets reflect the pre-2023 Part 24 and no longer match the headings. The numbers still point to roughly the right content (r 24.4(5) notice of hearing, r 24.5 evidence, r 24.6 directions), so the practical effect is small. However, r 24.4(1)–(3) (who may apply, and when) is now also drawn in, which may not have been intended for summary disposal under the 1996 Act.
- **Suggested fix:** update the descriptions in brackets (e.g. "24.4 (timing of applications and hearing), 24.5 (application notice and evidence) and 24.6 (disposal of applications)"), or cite only r 24.4(5)–(6), r 24.5 and r 24.6.
- **Lean:** `CPR/Part53/Main.lean`: `appliedPart24Rules`
- **Confidence:** high (that the descriptions are stale); medium (whether any substantive change is wanted)

B3 (Part 53): none of substance; the contents table is formatted differently.

---

## Part 54 — Judicial Review and Statutory Review

### Part 54 heading — "and Statutory Review" with no statutory review Section
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "PART 54 [JUDICIAL REVIEW AND STATUTORY REVIEW]". The Sections are "I JUDICIAL REVIEW", "II - PLANNING COURT" and "III ENVIRONMENTAL REVIEW UNDER THE ENVIRONMENT ACT 2021".
- **justice.gov.uk** (footer "Updated: Saturday, 6 April 2024"): the same heading.
- **History:** the heading was substituted on 1.4.2003 by S.I. 2003/364, r 3. The statutory review Sections were then removed. Section II (review under s 101(2) Nationality, Immigration and Asylum Act 2002, rr 54.21–54.27) was omitted on 6.4.2008 by S.I. 2007/3543, r 7(d). Section III (review under s 103A of the same Act) was omitted on 15.2.2010 by S.I. 2009/3390, r 29(c). The present Section II (Planning Court, 6.4.2014, S.I. 2014/610) and Section III (environmental review) replaced them under the same numbers.
- **Issue:** "Statutory Review" in the heading referred to the Nationality, Immigration and Asylum Act 2002 review procedures, which have been gone since 2010. Environmental review under s 38 Environment Act 2021, and "statutory challenges" in the Planning Court, could arguably fall under the phrase. If the heading is kept, that is now a coincidence rather than the original design.
- **Suggested fix:** retitle, e.g. "Judicial Review, the Planning Court and Environmental Review".
- **Lean:** `CPR/Part54/Main.lean`: module docstring. (Note: it says "the old Section II on s 103A"; in fact Section II was the s 101(2) review and Section III the s 103A review.)
- **Confidence:** medium (the facts are certain; whether the heading should change is a judgement for the Committee)

### rr 54.2(d), 54.3 and 54.19 — "Supreme Court Act 1981"
- **Category:** A2
- **Official text:** r 54.2(d) "an injunction under section 30 of the Supreme Court Act 1981". The notes under r 54.3: "(Section 31(2) of the Supreme Court Act 1981 sets out…)" and "(Section 31(4) of the Supreme Court Act 1981 sets out…)". The note under r 54.19(2): "(Section 31 of the Supreme Court Act 1981 enables the High Court…)".
- **Issue:** the Act's old name is used here, while the same Part elsewhere says "Senior Courts Act 1981" (the note on s 31(3C), and r 54.11(ai) on s 31(3F)). The same blanket-amendment caveat applies as under r 50(7)(a).
- **Suggested fix:** read "Senior Courts Act 1981" throughout.
- **Confidence:** medium (as for r 50(7)(a))

### r 54.5(7) — "public services contract"
- **Category:** A1
- **Official text:** "…a failure by a competent authority to comply with the Public Service Obligations in Transport Regulations 2023 in deciding to enter into a public services contract or make a general rule, the claim form must be filed within the applicable time period specified in regulation 24(1) of those Regulations."
- **History:** inserted on 6.4.2024 by S.I. 2024/106, r 10(2)(b). The words "public services contract" appear in the S.I. as made. The Regulations are S.I. 2023/1369. Reg 2 defines "public service contract", and reg 24(1) refers to "deciding to enter into a public service contract or make a general rule".
- **Issue:** the rule does not use the defined term from the Regulations it applies. Reg 24(1) itself does exist (an earlier note recorded it as "not found"). It sets one month, extendable by the court under reg 24(2).
- **Suggested fix:** read "public service contract".
- **Lean:** `CPR/Part54/Main.lean`: `Kind.transportPSO`
- **Confidence:** high (the effect is trivial)

### Part 54 contents table — no entries for rr 54.8A and 54.11A
- **Category:** A1
- **Official text:** the contents table runs "Acknowledgment of service Rule 54.8 / Failure to file acknowledgment of service Rule 54.9 / … Service of order giving or refusing permission Rule 54.11 / Permission decision without a hearing Rule 54.12".
- **History:** r 54.11A was inserted on 13.4.2015 (S.I. 2015/670, r 10) and r 54.8A on 6.4.2024 (S.I. 2024/106, r 10(4)). Neither instrument amended the contents table (S.I. 2024/106, r 10 as made contains no amendment to the contents).
- **justice.gov.uk:** its contents table does include "Reply to acknowledgment of service Rule 54.8A" and "Permission decision where court requires a hearing Rule 54.11A".
- **Issue:** the official contents table is incomplete.
- **Suggested fix:** add the two entries at the next amendment.
- **Confidence:** high (trivial)

### r 54.21(2)(a)(ix) — "considers appropriate" printed twice
- **Category:** A4
- **Official text** (legislation.gov.uk revised): "(ix)any other matter the judge appointed under rule 54.22(2) [considers appropriate] considers appropriate; and"
- **justice.gov.uk:** "(ix) any other matter the judge appointed under rule 54.22(2) considers appropriate; and". This is correct.
- **History:** the printed S.I. 2014/610 (PDF) reads "(ix) any other matter the judge appointed under rule 54.22(2); and", without the closing words. S.I. 2014/2044, r 9 (1.10.2014): "after “rule 54.22(2)” insert “considers appropriate”". Its Explanatory Note says the words were "omitted in error". The HTML "as made" version of S.I. 2014/610 on legislation.gov.uk already contains the words, unlike the printed PDF. The revised text therefore has them twice.
- **Issue:** an editorial duplication on legislation.gov.uk, plus a difference between its "as made" HTML and the printed S.I. 2014/610. The law has the words once.
- **Lean:** `CPR/Part54/PlanningAndEnvironmental.lean`: the (ix) field (modelled correctly, once)
- **Confidence:** high

### r 54.6(1)(b) — revoked "and" still printed
- **Category:** B1
- **Official text:** "(b)that he is requesting permission to proceed with a claim for judicial review; [F38]..."
- **justice.gov.uk:** "(b) that he is requesting permission to proceed with a claim for judicial review; and"
- **Issue:** justice.gov.uk prints the "and" that was omitted when (d) was added (F38). There are now two "and"s, after (b) and after (c).
- **Confidence:** high (cosmetic in effect)

### Note under r 54.3 — "Supreme Court Act" without "1981"
- **Category:** B2
- **Official text:** "(Section 31(4) of the Supreme Court Act 1981 sets out the circumstances in which the court may award damages…)"
- **justice.gov.uk:** "(Section 31(4) of the Supreme Court Act sets out the circumstances…)"
- **Issue:** a dropped word (in a note only).
- **Confidence:** high

B3 (Part 54): footnote numbers run into the text ("Supreme Court Act 19811", "19814"); r 54.1(2)(b)–(d) are shown as "Revoked" instead of "Omitted"; r 54.19(3) and r 54.32(2)–(3) are left out silently; r 54.1A(1)(a) "a barrister," for "a barrister;"; the contents table reads "Transfer RuleRule 54.20".

---

## Part 55 — Possession Claims

### Section II (rr 55.11–55.19) — accelerated s 21 procedure after the Renters' Rights Act 2025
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

### rr 55.15(4) and 55.44(4) — a late defence does not prevent the automatic stay
- **Category:** A3
- **Official text:** r 55.15(3): "Where the defence is received after the period set out in rule 55.14 has expired but before a request is filed in accordance with paragraph (2), paragraph (1) will still apply." r 55.15(4): "Where— (a) the period set out in rule 55.14 has expired without the defendant filing a defence; and (b) the claimant has not made a request for an order for possession under paragraph (2) within 3 months after the expiry of the period…, the claim will be stayed." r 55.44(3)–(4) (Wales) is the same apart from "must".
- **Issue:** read literally, (4)(a) is met whenever no defence was filed within the 14-day period, even if a late defence was later filed and the claim and defence were referred to a judge under (3) and (1). Worked example: claim served 1 March; the 14 days end on 15 March; the defence is filed on 20 March and referred to a judge. If the judge has not yet acted and the claimant (who has no reason to file a (2) request) makes no request by 15 June, the claim is stayed under (4). It is unclear whether that is intended. The phrase "without the defendant filing a defence" also appears in (2)(a), where (3) displaces it. Nothing displaces it in (4).
- **Suggested fix:** in r 55.15(4)(a) and r 55.44(4)(a), read "the period … has expired and no defence has been filed", or add "and paragraph (3) does not apply".
- **Lean:** `CPR/Part55/Accelerated.lean`: `Accelerated.Progress.stayedOn` (the literal reading, see its "Modelling choice"), `Progress.mayRequest`, `defence_in_time_no_stay`; Welsh `AcceleratedWales.stayedOn`
- **Confidence:** medium (the result is clear from the literal text; the courts may read the words "without the defendant filing a defence" as "without any defence on file")

### r 55.45 — no paragraph (4); no "or" in (3)
- **Category:** A1
- **Official text:** r 55.45(3)(a) "…has been made (and not disposed of) in connection with the occupation contract…;" (b) "…where the issue of retaliatory possession has been raised under section 217 of the 2016 Act;" (c) "…where a defence based on the defendant’s Convention rights is raised." The text then continues "(5) The court is to give all parties not less than 14 days’ notice…"
- **History:** inserted on 1.12.2022 by S.I. 2022/783. The printed S.I. has the same gap from (3) to (5) and no conjunction between (3)(b) and (3)(c).
- **Issue:** the paragraphs are misnumbered (there is no (4)). The list in (3) has no "or", although the three cases are plainly alternatives.
- **Suggested fix:** renumber (5)–(6) as (4)–(5), and add "or" at the end of (3)(b).
- **Lean:** `CPR/Part55/Accelerated.lean`: r 55.45 block (status table: "the page has no paragraph (4)")
- **Confidence:** high

### rr 55.A1 and 55.29 — spent coronavirus provisions
- **Category:** A2
- **Official text:** r 55.29(1): possession proceedings "…are stayed until [20 September 2020]". r 55.A1(1): "Practice Direction 55C makes provision for how claims under this Part (including appeals) are to proceed following the expiry of the stay provided for by rule 55.29."
- **History:** r 55.29 was inserted on 25.6.2020 (S.I. 2020/582), and r 55.A1 on 23.8.2020 (S.I. 2020/751).
- **Issue:** r 55.29 has been spent since 20 September 2020. r 55.A1 exists only to manage the end of that stay. Both still head the Part and appear in its contents table.
- **Suggested fix:** revoke both rules (and PD 55C) once it is confirmed that no stayed claim still depends on them.
- **Lean:** `CPR/Part55/Main.lean`: r 55.29 block (`stayEnds`)
- **Confidence:** medium (it is a judgement whether any residual claims still need them)

### Part 55 contents table — no entry for r 55.10A
- **Category:** A1
- **Official text:** the contents table goes from "Possession claims relating to mortgaged residential property Rule 55.10" straight to Section II. r 55.10A ("Electronic issue of certain possession claims") is in the body.
- **History:** r 55.10A was inserted on 1.10.2005 by S.I. 2005/2292, r 44. That instrument as made does not amend the Part 55 contents table.
- **Issue:** the official contents table is incomplete (justice.gov.uk has the same omission).
- **Confidence:** high (trivial)

### Parts 55 and 56 marginal citations — footnotes attached to the wrong Acts
- **Category:** A4
- **Official text** (legislation.gov.uk): in Part 55, the footnote marker after "section 21 of the 1988 Act" in r 55.11(1)(a) links to "1984 c. 28. Section 69 was amended by the Courts and Legal Services Act 1990…". The marker after "section 89 of the Housing Act 1980" (r 55.18) links to "1968 c. 48; 1981 c. 9". The markers after "section 59" (r 55.30) and "section 170" (r 55.41(c)(i)) link to the same two notes. In Part 56, r 56.1(1)(a) "Landlord and Tenant Act 1927(1)" links to "1978 c. 33". Footnote (2) is "1981 c. 54. Section 35A was inserted…", footnote (6), for the Chancel Repairs Act 1932, is "1995 c. 21", and footnote (7), for the Leasehold Reform Act 1967, is "1980 c. 58".
- **Issue:** the marginal citations in Parts 55–56 belong to other provisions (they look like Part 16 notes on interest and limitation). The markers also make "section 59(1)" and "section 170(2)" read like subsection references.
- **Confidence:** high

### r 55.11(1)(b) — "rule 55.12(1)"
- **Category:** B1
- **Official text:** "(b) . . . all the conditions listed in [rule [55.12]] are satisfied."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "(b) all the conditions listed in rule 55.12(1) are satisfied."
- **History:** "55.12" substituted on 6.4.2020 by S.I. 2020/82, r 8(1)(b)(ii), when r 55.12 was substituted without numbered paragraphs (r 8(2)).
- **Issue:** justice.gov.uk does not show the 2020 amendment (the candidate finding is confirmed as B1, not an A item). r 55.12 has no paragraph (1).
- **Lean:** `CPR/Part55/Accelerated.lean`: `Claim.maySectionII` (docstring)
- **Confidence:** high

### r 55.41(c)(iv) — "section 19" for "section 191"
- **Category:** B2
- **Official text:** "(iv)section 192 (if the claim is brought under section 191 of that Act); or"
- **justice.gov.uk** (footer 1 October 2023): "(iv) section 192 (if the claim is brought under section 19<sup>24</sup> of that Act); or". The final "1" is lost, and footnote 24 follows directly.
- **Issue:** a wrong section number on the face of the page. Section 191 of the Renting Homes (Wales) Act 2016 is the break-clause possession claim.
- **Confidence:** high

B3 (Part 55): footnote numbers run into the text ("Housing Act 19882", "1988 Act3", "Housing Act 19806", "Criminal Law Act 19777"); r 55.29 opening words not numbered (1); the contents table is formatted differently.

---

## Part 56 — Landlord and Tenant Claims and Miscellaneous Provisions about Land and Claims under the Renting Homes (Wales) Act 2016

### r 56.2(3) — "Practice Direction 55A"
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(3) [Practice Direction 55A] refers to circumstances which may justify starting the claim in the High Court." Annotation F11: "Words in rule 56.2(3) substituted (6.4.2010) by … S.I. 2009/3390, rules 1(2), 31(a)".
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "Practice Direction 56 refers to circumstances…"
- **History:** S.I. 2009/3390, r 31(a), as made: "in rule 56.2(3), for “The practice direction” substitute “Practice Direction 56”". Rule 30 of the same instrument substitutes "Practice Direction 55A" in Part 55, which looks like the source of the error.
- **Issue:** legislation.gov.uk applied the Part 55 wording to r 56.2(3). The law, and justice.gov.uk, say "Practice Direction 56". This is for The National Archives, not the Committee.
- **Lean:** `CPR/Part56/Main.lean`: `Start.proper`
- **Confidence:** high

### Part 56 contents table — old heading for r 56.3
- **Category:** A1
- **Official text:** contents entry "Claims under section 24 of the Landlord and Tenant Act 1954 Rule 56.3". The heading of the rule itself is "Claims for a new tenancy under section 24 and for the termination of a tenancy under section 29(2) of the Landlord and Tenant Act 1954". The contents table also reads "I–LANDLORD AND TENANTS CLAIMS", while the Section heading reads "LANDLORD AND TENANT CLAIMS".
- **History:** r 56.3 was substituted with its new heading on 1.6.2004 by S.I. 2004/1306, r 16. That instrument as made does not amend the contents table (r 15 amends r 56.2, r 16 substitutes r 56.3).
- **justice.gov.uk:** its contents table carries the current heading.
- **Issue:** the official contents table was not updated in 2004.
- **Confidence:** high (trivial)

(The Part 56 marginal-citation error on legislation.gov.uk is recorded with Part 55 above and counted there.)

### r 56.5(1)(b) — "section 116(2)" and "section 78(3)"
- **Category:** B2
- **Official text:** "(ii)for a prohibited conduct standard contract order under section 116 of the 2016 Act;" and "and includes an appeal under section 78 of the 2016 Act;"
- **justice.gov.uk** (footer 1 October 2023): "(ii) for a prohibited conduct standard contract order under section 116(2) of the 2016 Act;" and "and includes an appeal under section 78(3) of the 2016 Act;"
- **History:** S.I. 2022/783 (printed) reads "section 116(b)" and "section 78(c)", where (b) and (c) are footnote markers.
- **Issue:** these are not just cosmetic run-ins. justice.gov.uk turned the S.I.'s footnote letters into plain-text subsection numbers, so the page cites s 116(2) and s 78(3), which the rule does not. The rule refers to the whole sections.
- **Lean:** `CPR/Part56/Main.lean`: `RHWClaim.prohibitedConductOrder`, `RHWClaim.appealS78_3` (docstrings already corrected)
- **Confidence:** high

B3 (Part 56): footnote numbers run into the text ("Landlord and Tenant Act 19271", "19854", "19875", "Housing Act 20046", "Chancel Repairs Act 19328", "199311"); a stray link text "#fn10" after r 56.4(c); r 56.2(4) (omitted 1.6.2004) is left out silently (r 56.3(3)(b), omitted 1.10.2008, is correctly shown as "(b) Omitted.").

---

### Candidates checked and placed
- Part 49 "Specific" vs "Specialist": B1 (justice.gov.uk carries the pre-2022 heading).
- r 52.3(2)/(3): the legislation.gov.uk placement in (2) is correct per S.I. 2026/817, r 11(1), so justice.gov.uk is B2. A new A3 is raised on r 52.3(3).
- r 52.11(3): A1 confirmed (present since S.I. 2016/788).
- r 53.5(2): A2 confirmed (minor).
- Part 54 heading: A2 confirmed (statutory review Sections omitted 2008 and 2010).
- r 55.11(1)(b) "rule 55.12": the legislation.gov.uk text is right, so justice.gov.uk is B1.
- Part 55 Section II and the Renters' Rights Act 2025: A3 confirmed; commencement verified (S.I. 2026/421, reg 2(a); Sch 6 paras 3–4).
- r 55.15(4)(a): A3 (medium).
- r 56.2(3): A4 confirmed. S.I. 2009/3390, r 31(a), as made, says "Practice Direction 56".
- r 56.5 s 116 / s 78: B2 rather than B3 (they appear in plain text as subsection numbers).
- Schedule pages dated 2017: B1 (RSC Order 54 still listed; "Queen's Bench" not updated) plus two B2 labelling errors.
