# QA findings: CPR Parts 57, 57A, 58–63, 63A, 64–72

Range: Parts 57, 57A, 58, 59, 60, 61, 62, 63, 63A, 64, 65, 66, 67, 68, 69, 70,
71, 72. Date checked: 14 December 2026. Every quote comes from a fresh fetch,
made that day, of `https://www.legislation.gov.uk/uksi/1998/3132/part/NN` (the
definitive text) and of the justice.gov.uk page linked from the rules index
(Part 57A: `.../rules/part-57a-business-and-property-courts`; Part 63A:
`.../rules/financial-list`; Part 68:
`.../rules/part-68-proceedings-under-the-european-union-withdrawal-act-2018`;
the rest `.../rules/partNN`). Where an entry says "as made", the amending or
inserting S.I. was also fetched from legislation.gov.uk (`/uksi/YYYY/NNN/.../made`).
A word-level diff of the two texts was run for every Part, and every rule
cross-reference in the range was checked against the current contents of the
CPR.

| Part | legislation.gov.uk currency | justice.gov.uk footer date | # A items | # B items |
|---|---|---|---|---|
| 57 | 14 Dec 2026 | Updated: Thursday, 6 April 2023 (text includes S.I. 2026/817) | 6 | 1 |
| 57A | 14 Dec 2026 | Updated: Monday, 1 October 2018 (text is the 2026 substitution) | 1 | 0 |
| 58 | 14 Dec 2026 | Updated: Sunday, 1 October 2023 (text includes r 58.16, 2026) | 1 | 0 |
| 59 | 14 Dec 2026 | Updated: Sunday, 1 October 2023 | 4 | 2 |
| 60 | 14 Dec 2026 | Updated: Monday, 30 January 2017 (text includes r 60.8, 2026) | 1 | 0 |
| 61 | 14 Dec 2026 | Updated: Wednesday, 12 April 2023 (text includes r 61.14, 2026) | 3 | 2 |
| 62 | 14 Dec 2026 | Updated: Saturday, 1 October 2022 (text includes r 62.10A, 2026) | 1 | 1 |
| 63 | 13 Dec 2026 | Updated: Sunday, 1 October 2023 (text includes S.I. 2026/817) | 0 | 1 |
| 63A | 14 Dec 2026 | Updated: Monday, 30 January 2017 (text includes S.I. 2026/817) | 0 | 1 |
| 64 | 14 Dec 2026 | Updated: Monday, 30 January 2017 (text includes S.I. 2026/817) | 2 | 0 |
| 65 | 14 Dec 2026 | Updated: Sunday, 1 October 2023 (text includes Section IX, 26 Oct 2026) | 5 | 6 |
| 66 | 14 Dec 2026 | Updated: Thursday, 6 April 2023 | 1 | 0 |
| 67 | 14 Dec 2026 | Updated: Monday, 30 January 2017 (text includes S.I. 2026/817) | 3 | 1 |
| 68 | 14 Dec 2026 | Updated: Tuesday, 1 October 2024 | 0 | 0 |
| 69 | 14 Dec 2026 | Updated: Monday, 30 January 2017 | 0 | 0 |
| 70 | 14 Dec 2026 | Updated: Tuesday, 6 April 2021 | 1 | 1 |
| 71 | 14 Dec 2026 | Updated: Monday, 14 August 2023 | 1 | 0 |
| 72 | 14 Dec 2026 | Updated: Monday, 14 August 2023 | 3 | 1 |

Totals: 33 A items (A1: 13, A2: 13, A3: 1, A4: 6) and 17 B items (B1: 6,
B2: 11). The list of candidate findings supplied with the brief, and what
happened to each, is at the end.

---

## Part 57: Probate, inheritance, presumption of death and guardianship of missing persons

### r 57.4(4): "Rule 15(4)"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(4) Rule 15(4) (which provides the period for filing a defence) applies as if the words "under Part 10" were omitted from rule 15.4(1)(b)."
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): same ("Rule 15(4)").
- **History:** Wording as made: Part 57 inserted 15 Oct 2001 by S.I. 2001/1388, Sch (checked as made). Never amended.
- **Issue:** There is no "rule 15(4)". The rule meant is r 15.4, which the same sentence goes on to name.
- **Suggested fix:** read "Rule 15.4".
- **Lean:** `CPR/Part57/Main.lean` — `defenceDeadline` (read as r 15.4)
- **Confidence:** high

### Part 57 contents table: r 57.7 heading
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): contents "Contents of statement of case | Rule 57.7"; body heading "Contents of statements of case".
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): contents and body both "Contents of statements of case".
- **History:** The mismatch is in S.I. 2001/1388, Sch, as made.
- **Issue:** The contents entry does not match the rule heading. Cosmetic.
- **Suggested fix:** read "Contents of statements of case" in the contents table.
- **Lean:** none
- **Confidence:** high

### r 57.9(4): "rule 3.1(2)(e)" now points to the wrong power
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "Unless an application notice is issued within 7 days after the service of a probate counterclaim for an order under rule 3.1(2)(e) or 3.4 for the probate counterclaim to be dealt with in separate proceedings or to be struck out…"
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): same.
- **History:** On 1 Oct 2024 S.I. 2024/839, r 5(1)(a), relettered r 3.1(2): old (bb) became (c), and old (c)–(ll) became (d)–(n). The power to "direct that part of any proceedings (such as a counterclaim) be dealt with as separate proceedings" is now r 3.1(2)(f). Current r 3.1(2)(e) is "hold a hearing and receive evidence by telephone…". S.I. 2026/817, r 13(4), amended r 57.9(4)(a)–(b) from 1 Oct 2026 but did not change this reference.
- **Issue:** The cross-reference names the telephone-hearing power, not the power to order separate proceedings.
- **Suggested fix:** read "rule 3.1(2)(f)".
- **Lean:** `CPR/Part57/Main.lean` — `ApplicationOutcome` (its docstring repeats "r 3.1(2)(e)")
- **Confidence:** high

### r 57.15(2): "Family Proceedings Rules 1991"
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "except that the provisions of the Family Proceedings Rules 1991 relating to the drawing up and service of orders apply instead of the provisions in Part 40 and Practice Direction 40B."
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): "the provisions of the Family Proceedings Rules 2010 relating to the drawing up and service of orders", with footnote "The relevant parts of the FPR 2010 for the purpose of this section are r 29.11-29.14."
- **History:** Section IV was inserted 2 Dec 2002 by S.I. 2002/2058. The words "Practice Direction 40B" were substituted by S.I. 2009/3390 (6 Apr 2010), and the 1991 reference was never updated. The Family Proceedings Rules 1991 were replaced by the Family Procedure Rules 2010 (S.I. 2010/2955) from 6 Apr 2011. The parallel provisions added later already cite the 2010 Rules: r 57.18(2) (2014) and r 57.26(2) (2019).
- **Issue:** The official text points to revoked rules. justice.gov.uk has updated the text unofficially, but it gives the wrong title: no instrument called "Family Proceedings Rules 2010" exists.
- **Suggested fix:** read "Part 29 of the Family Procedure Rules 2010", as in r 57.26(2).
- **Lean:** `CPR/Part57/OtherSections.lean` — `OrdersRegime` (docstring records both readings)
- **Confidence:** high

### r 57.1(2)(a): "Supreme Court Act 1981"
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(Section 128 of the Supreme Court Act 1981 defines non-contentious (or common form) probate business.)"
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): same.
- **History:** Wording as made (S.I. 2001/1388). The Act became the Senior Courts Act 1981 under the Constitutional Reform Act 2005, Sch 11, para 1(1), from 1 Oct 2009. Para 1(2) substitutes the new name "wherever they occur in any enactment", but legislation.gov.uk has not applied it to the CPR. Elsewhere the Committee has used the new name in its own amendments, for example r 12.7(1)(b) (S.I. 2022/783) and r 61.1(2)(bb)–(c) (S.I. 2019/342). The same stale name appears in r 60.1(4), r 61.1(2)(a) and (d), r 61.4(7)(a), r 61.11(5)(a) and r 72.2(3) (see those Parts).
- **Issue:** The text uses the Act's former name. The reference still works, but it is out of date and inconsistent with the rest of the CPR.
- **Suggested fix:** read "Senior Courts Act 1981" (and the same at each site listed).
- **Lean:** `CPR/Part57/Main.lean` — `ClaimNature` (docstring notes the old name)
- **Confidence:** medium. The name is stale beyond doubt. It is not clear whether CRA 2005 Sch 11 para 1(2) has already amended the CPR text (whether "enactment" there covers rules made by S.I.). If it has, this is an A4 item for The National Archives.

### Footnotes to Part 57 on legislation.gov.uk belong to other provisions
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): the footnote markers sit at "Supreme Court Act 1981(1)", "Administration of Justice Act 1982(2)", "Non-Contentious Probate Rules 1987(3)", "Administration of Justice Act 1985(4)", "Act 1975(1)" and "Family Proceedings Rules 1991(2)". The footnotes printed are "(1) 1983 c. 20." "(2) 1974 c. 39." "(3) 1981 c. 54. Section 35A was inserted…" "(4) 1984 c. 28. Section 69 was amended…".
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): correct footnotes (1981 c.54; 1982 c.53; S.I. 1987/2024; 1985 c.61; 1975 c.63).
- **History:** n/a (editorial).
- **Issue:** None of the four footnotes matches its marker: 1983 c. 20 is the Mental Health Act and 1974 c. 39 the Consumer Credit Act. Six markers share four footnotes. The same fault occurs in Parts 64 and 67 (below).
- **Lean:** none
- **Confidence:** high

### r 57.1(1)(d): "Family Dependents"
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(d)claims under the Inheritance (Provision for Family and Dependants) Act 1975"
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): "(d) claims under the Inheritance (Provision for Family Dependents) Act 1975(3);"
- **History:** r 57.1(1)(d) inserted 2 Dec 2002 by S.I. 2002/2058.
- **Issue:** justice.gov.uk misnames the Act: it drops "and" and misspells "Dependants". The same page has the title right in r 57.14.
- **Lean:** `CPR/Part57/Main.lean` — `Proceeding.inheritanceAct`
- **Confidence:** high

**B3 (Part 57):** justice.gov.uk drops the ")" closing the parenthesis in r 57.9(2), runs footnote numbers into the text ("Act 20131", "Rules 20107"), adds "(a)" after "Family Procedure Rules 2010" in rr 57.18(2) and 57.26(2), prints Section headings in different case, and adds "To the top" links. (legislation.gov.uk's own contents table omits "Rule" before the r 57.17–57.23 numbers; trivial, not counted.)

---

## Part 57A: The Business and Property Division

### rr 57.A1–57.A3: body numbering does not match the contents table
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): contents "Interpretation | Rule 57A.1", "… | Rule 57A.2", "… | Rule 57A.3"; body "57.A1. In these Rules—", "57.A2.—(1)…", "57.A3. Proceedings which may be started…".
- **justice.gov.uk** (footer "Updated: Monday, 1 October 2018"): same mismatch (contents "Rule 57A.1"; body "57.A1").
- **History:** Part 57A was substituted from 1 Oct 2026 by S.I. 2026/817, r 1(4), r 14, Sch 1. The mismatch is in Sch 1 as made.
- **Issue:** The rules carry two different numbers. Every other lettered Part uses the form "63A.1" (Part 63A), so "57.A1" looks like a slip. No other rule in this range cites them by number, so nothing breaks yet.
- **Suggested fix:** renumber the body "57A.1"–"57A.3" to match the contents.
- **Lean:** `CPR/Part57A/Main.lean` (module docstring; cited as r 57A.1–57A.3)
- **Confidence:** high

---

## Part 58: Commercial Court

### r 58.4(2): "Rule 30.5 applies applies"
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(2) [Rule 30.5 applies] applies to claims in the commercial list, except that a Commercial Court judge may order a claim to be transferred to any other specialist list."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "(2) Rule 30.5 applies to claims in the commercial list, except that…"
- **History:** The text before 2006 (legislation.gov.uk point-in-time) read "Rule 30.5(3) applies to claims in the commercial list…". S.I. 2005/3515, r 14 (6 Apr 2006), as made: 'for "Rule 30.5(3) applies" substitute "Rule 30.5 applies"'.
- **Issue:** The amendment replaced "Rule 30.5(3) applies" as a whole. legislation.gov.uk has kept the old "applies" after the substituted words, so the word appears twice. The correct text is the justice.gov.uk reading. The same error appears in r 59.3.
- **Lean:** `CPR/Part58/Main.lean` (module docstring)
- **Confidence:** high

**B3 (Part 58):** justice.gov.uk numbers the single paragraph of r 58.9 "(1)", prints no body heading for r 58.16 (the contents table has "Enforcement"), and differs from legislation.gov.uk in punctuation: the dash in the r 58.14 heading and the full stop inside the bracketed note to r 58.4.

---

## Part 59: Circuit Commercial Courts

### Part 59 contents table: rr 59.6 and 59.7 headings swapped
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): contents "Default judgment | Rule 59.6" and "Disputing the court's jurisdiction | Rule 59.7"; body: r 59.6 is "Disputing the court's jurisdiction" and r 59.7 is "Default judgment".
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): contents correct (59.6 Disputing…, 59.7 Default judgment).
- **History:** The swap is in S.I. 2001/4015, Sch 3, as made (Part 59 "Mercantile Courts", 25 Mar 2002). It is not a legislation.gov.uk editorial error, despite the note in the Lean file.
- **Issue:** The contents table gives the wrong heading for both rules. Cosmetic.
- **Suggested fix:** swap the two contents entries.
- **Lean:** `CPR/Part59/Main.lean` (module docstring, which calls this a legislation.gov.uk table point)
- **Confidence:** high

### r 59.7(1): "rules 12.10 and 12.11" (pre-2022 Part 12 numbering)
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(1) Part 12 applies to [Circuit Commercial claims], except that rules 12.10 and 12.11 apply as modified by paragraphs (2) and (3) of this rule."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): same.
- **History:** Wording as made (S.I. 2001/4015, Sch 3). Part 12 was substituted from 6 Apr 2022 by S.I. 2022/101, Sch 2. The rule on default judgment by application (old r 12.10) is now r 12.11, and the supplementary provisions (old r 12.11) are now r 12.12. Current r 12.10 is "Procedure for obtaining a default judgment for costs only". The consequential update was made in r 58.8(2) (S.I. 2022/783, r 24, 1 Oct 2022) and in r 59.4(3) and r 59.8 (S.I. 2023/788, r 28), but not here. (The Lean docstring names S.I. 2022/783 as the renumbering instrument; it was S.I. 2022/101.)
- **Issue:** Paragraphs (2)–(3) (application needed where no particulars and no acknowledgment; application may be made without notice) are said to modify the costs-only rule and the application rule, instead of the application rule and the supplementary rule.
- **Suggested fix:** read "rules 12.11 and 12.12".
- **Lean:** `CPR/Part59/Main.lean` — `procedure`, `no_particulars_needs_application` (r 59.7(2) read as modifying current r 12.11)
- **Confidence:** high

### r 59.3: "Rule 30.5 applies applies"
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "59.3 [Rule 30.5 applies] applies with the modifications that—"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "Rule 30.5 applies with the modifications that –"
- **History:** S.I. 2005/3515, r 15 (6 Apr 2006), as made: 'In rule 59.3, for "Rule 30.5(3) applies" substitute "Rule 30.5 applies"'.
- **Issue:** This is the same editorial error as r 58.4(2), and the Lean files did not flag it. The duplicated "applies" is not in the law.
- **Lean:** none
- **Confidence:** high

### Part 59 annotations mislabelled
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): annotation F8 "Rule 59(3)(a) substituted (2.10.2006) by … S.I. 2006/1689"; annotation F20 "Word in ule 59.11(2)(b) substituted (6.4.2025)…".
- **History:** n/a (editorial).
- **Issue:** F8 should read "Rule 59.1(3)(a)" and F20 "rule 59.11(2)(b)".
- **Lean:** none
- **Confidence:** high

### r 59.9(2) and r 59.10: "mercantile"
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): r 59.9(2) "…applies to [Circuit Commercial claims], except that…"; r 59.10 "…order a [Circuit Commercial claim] to proceed without the filing or service of statements of case."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): r 59.9(2) "…applies to mercantile claims, except that…"; r 59.10 "…order a mercantile claim to proceed without…".
- **History:** S.I. 2017/889, r 7(2)(b)–(c) (1 Oct 2017), substituted the words "in each place" they appear.
- **Issue:** justice.gov.uk still shows the pre-October 2017 wording at these two places, although the rest of the page is updated.
- **Lean:** `CPR/Part59/Main.lean` (module docstring)
- **Confidence:** high

### r 59.1(1): "Circuit Commercial Court" (singular)
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(1) This Part applies to claims in [Circuit Commercial Courts]."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "(1) This Part applies to claims in Circuit Commercial Court."
- **History:** S.I. 2017/889, r 7(3)(a), as made: 'in paragraph (1) for "Mercantile Courts" substitute "Circuit Commercial Courts"'.
- **Issue:** justice.gov.uk drops the plural. That reading never was the law, and without an article it is ungrammatical.
- **Lean:** `CPR/Part59/Main.lean` (module docstring)
- **Confidence:** high

**B3 (Part 59):** justice.gov.uk numbers the single paragraph of r 59.8 "(1)". It uses single quotes for the r 59.1(3) definitions and differs in punctuation in the note to r 59.3.

---

## Part 60: Technology and Construction Court claims

### r 60.1(4): "Supreme Court Act 1981"
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(4) TCC claims include all official referees' business referred to in section 68(1)(a) of the Supreme Court Act 1981."
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): same, with footnote "1981 c.54".
- **History:** Wording as made (S.I. 2001/4015, Sch 4). The Act was renamed the Senior Courts Act 1981 from 1 Oct 2009 (CRA 2005, Sch 11, para 1); see the Part 57 entry for r 57.1(2)(a).
- **Issue:** The Act is cited by its former name.
- **Suggested fix:** read "Senior Courts Act 1981".
- **Lean:** `CPR/Part60/Main.lean` (module docstring)
- **Confidence:** medium (same caveat as the r 57.1(2)(a) entry)

**B3 (Part 60):** justice.gov.uk punctuates r 60.1(5) differently ("will be dealt with:", "otherwise, or") and ends r 60.5(b) with "parties;". It ends r 60.8 with a stray closing quotation mark (".”.") and prints no body heading for r 60.8.

---

## Part 61: Admiralty claims

### r 61.4(6): "A collision statement case must—"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(6) A collision statement case must— (a)be in a form set out in Practice Direction 61 (b)contain the matters set out in Practice Direction 61; and…"
- **justice.gov.uk** (footer "Updated: Wednesday, 12 April 2023"): "(6) A collision statement of case must— (a) be in a form set out in Practice Direction 61 (b) contain…"
- **History:** Paragraph (6) substituted from 6 Apr 2023 by S.I. 2023/105, r 33(3)(b). Both slips are in the S.I. as made.
- **Issue:** "of" is missing from the defined term "collision statement of case" (used correctly in (5), (6A), (6B), (8) and r 61.9(2)). Sub-paragraph (a) also lacks its closing ";". justice.gov.uk has silently corrected the first slip.
- **Suggested fix:** read "A collision statement of case must—" and add ";" at the end of (a).
- **Lean:** `CPR/Part61/Main.lean` (module docstring lists it as punctuation only)
- **Confidence:** high

### r 61.1(2)(bb): "s.91(1) of the Act" with no Act defined
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(bb)"the Admiralty Registrar" means the holder of the office of this name listed in column 1 of Part II of Schedule 2 to the Senior Courts Act 1981 or any person who is authorised to exercise the powers of this office in accordance with s.91(1) of the Act;"
- **justice.gov.uk** (footer "Updated: Wednesday, 12 April 2023"): same.
- **History:** Inserted 6 Apr 2019 by S.I. 2019/342, r 10(a). As made, a footnote explains that s 91(1) is of the 1981 Act.
- **Issue:** Part 61 does not define "the Act". The intended Act (the Senior Courts Act 1981) has to be inferred from the earlier words of the same sub-paragraph.
- **Suggested fix:** read "section 91(1) of that Act".
- **Lean:** none
- **Confidence:** medium (the meaning is clear in context; this is a drafting tidy-up)

### r 61.1(2)(a), (d), r 61.4(7)(a), r 61.11(5)(a): "Supreme Court Act 1981" beside "Senior Courts Act 1981"
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): r 61.1(2)(a) "…as set out in section 20 of the Supreme Court Act 1981;"; (d) "…within section 20(3)(b) of the Supreme Court Act 1981;". The same paragraph uses "Senior Courts Act 1981" in (bb), (bc) and (c). r 61.4(7)(a) and r 61.11(5)(a): "section 22(2)(a), (b) or (c) of the Supreme Court Act 1981".
- **justice.gov.uk** (footer "Updated: Wednesday, 12 April 2023"): r 61.1(2)(a) and (d) read "Senior Courts Act 1981"; r 61.4(7)(a) and r 61.11(5)(a) read "Supreme Court Act 1981".
- **History:** (a), (d) and r 61.4(7)(a) as made (S.I. 2001/4015). (bb)–(c) were added by S.I. 2019/342 using the new name. Renaming: CRA 2005, Sch 11, para 1 (see the Part 57 entry).
- **Issue:** One definition paragraph uses both names for the same Act. justice.gov.uk has modernised two of the four sites without authority on the face of the text.
- **Suggested fix:** read "Senior Courts Act 1981" at all four sites.
- **Lean:** `CPR/Part61/Main.lean` (module docstring)
- **Confidence:** medium (same caveat as the r 57.1(2)(a) entry)

### r 61.10(1)–(2): the 2021 amendment applied to the wrong paragraph
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(1) An application for an order for the survey, appraisement or sale of a ship may be made in a claim in rem…" and "(2) Unless the court is satisfied that there is good reason not to do so, if the court makes an order for sale, it must set— (a)… a time within which notice of claims…"
- **justice.gov.uk** (footer "Updated: Wednesday, 12 April 2023"): "(1) An application for an order for the survey, appraisement or sale of a ship must set be made in a claim in rem…" and "(2) Unless the court is satisfied…, it may – (a) a time within which notice of claims…"
- **History:** S.I. 2021/855, r 10 (1 Oct 2021), as made: "In rule 61.10(2)— … (b) for "may" substitute "must set"; (c) in sub-paragraph (a), omit "set"".
- **Issue:** justice.gov.uk made the "may" → "must set" change in paragraph (1) instead of (2). Paragraph (1) is garbled as a result. Paragraph (2) reads "it may – (a) a time…", which has no verb, and it turns the court's duty into a discretion.
- **Lean:** `CPR/Part61/Arrest.lean` — `SaleOrder.compliant` (models "must set")
- **Confidence:** high

### r 61.4(7) and r 61.11(5): "unless; or"
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): r 61.4(7) "…may not be served out of the jurisdiction unless— (a)…; or (b)…; and the court gives permission in accordance with Section IV of Part 6; or (c) rule 6.33 applies." r 61.11(5) has the same structure, ending "…Section IV of Part 6; or (d) rule 6.33 applies."
- **justice.gov.uk** (footer "Updated: Wednesday, 12 April 2023"): "(7) A claim form in a collision claim in personam may not be served out of the jurisdiction unless; or … the court gives permission in accordance with Section IV of Part 6. (c) rule 6.33 applies." r 61.11(5) likewise: "unless; or … Section IV of Part 6. (d) rule 6.33 applies".
- **History:** S.I. 2019/342, rr 12(a) and 15(a) (6 Apr 2019) put "; or" after "Part 6" and added the r 6.33 limb.
- **Issue:** justice.gov.uk puts the "; or" after "unless" and keeps the full stop after "Part 6". The r 6.33 limb is left unconnected to the rest.
- **Lean:** `CPR/Part61/Main.lean` — `ServiceOut.allowed`
- **Confidence:** high

**B3 (Part 61):** justice.gov.uk has "n a claim" for "in a claim" in r 61.9(3)(b) and a stray ")" in r 61.9(1)(a)(ii) ("(ii) )the relevant time limit"). (legislation.gov.uk itself starts r 61.8(6) with a lower-case "the court"; trivial, not counted.) It shows "Omitted" where legislation.gov.uk shows dots, has no body heading for r 61.14, and runs footnote numbers into the text ("Act 19811").

---

## Part 62: Arbitration claims

### r 62.16(5): "jursidiction"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(5) An order giving permission to serve an arbitration claim form out of the jursidiction must specify the period…"
- **justice.gov.uk** (footer "Updated: Saturday, 1 October 2022"): "…out of the jurisdiction must specify…"
- **History:** The misspelling is in S.I. 2001/4015, Sch 6, as made.
- **Issue:** Spelling slip.
- **Suggested fix:** read "jurisdiction".
- **Lean:** `CPR/Part62/Main.lean` (module docstring)
- **Confidence:** high

### r 62.16(4): shown as "Omitted"
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(4) Rules [6.40 to 6.46] apply to the service of an arbitration claim form under paragraph (1)."
- **justice.gov.uk** (footer "Updated: Saturday, 1 October 2022"): the sentence "Rules 6.40 to 6.46 apply to the service of an arbitration claim form under paragraph (1)." is printed unnumbered, followed by "(4) Omitted".
- **History:** The words in (4) were substituted 1 Oct 2008 by S.I. 2008/2178, r 34(b). Paragraph (4) has never been omitted.
- **Issue:** justice.gov.uk labels a paragraph that is in force as "Omitted". The text is all there, so the effect is presentational, but a reader citing r 62.16(4) would be misled.
- **Lean:** `CPR/Part62/Main.lean` (module docstring)
- **Confidence:** high

**B3 (Part 62):** justice.gov.uk has a stray footnote marker in the contents entry for r 62.10A ("Decisions under the 1996 Act (1) where…"), prints no body heading for r 62.10A, has "Applications to Judge" in the contents (legislation.gov.uk: "Application to Judge"), prints "2A)" for "(2A)", and runs footnote numbers into the text.

---

## Part 63: Intellectual property claims

### r 63.18(1)(b): "or" missing
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 13 Dec 2026): "(b)an application for the transfer of proceedings from the County Court or [any list of] the [Business and Property Division] to the Intellectual Property Enterprise Court may be made…"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "(b) an application for the transfer of proceedings from the County Court any list of the Business and Property Division to the Intellectual Property Enterprise Court may be made…"
- **History:** S.I. 2026/817, r 20(4)(b)(i) (1 Oct 2026): 'after "from the County Court or" insert "any list of"'.
- **Issue:** justice.gov.uk has lost "or", so the two courts read as one garbled phrase.
- **Lean:** `CPR/Part63/Main.lean` (module docstring)
- **Confidence:** high

**B3 (Part 63):** The justice.gov.uk contents table misprints the r 63.19 heading as "Enterprise judges and District Judges judge"; the body heading and legislation.gov.uk have "Enterprise judges and District Judges". justice.gov.uk also heads omitted r 63.4 "Omitted" (legislation.gov.uk keeps "Patents judge"), heads Section V "V" rather than "SECTION V", prints r 63.14(2)(a)(i) as "the United Kingdom Patent Office;" without the omission marker, and runs footnote numbers into the text. (legislation.gov.uk's currency statement for this Part is 13 Dec 2026, one day behind the other Parts. Its text of r 63.27(3) also lacks the final full stop, which justice.gov.uk has; trivial, not counted.)

---

## Part 63A: Financial List

### r 63A.2(1): "in London"
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "Claims in the Financial List [must] be commenced in the [Business and Property Division at the Rolls Building]."
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): "Claims in the Financial List must be commenced in the Business and Property Division at the Rolls Building in London."
- **History:** S.I. 2026/817, r 21(1)(a)(ii) (1 Oct 2026): 'for "Commercial Court or the Chancery Division in London" substitute "Business and Property Division at the Rolls Building"'. The old text ended "…in the Commercial Court or the Chancery Division in London."
- **Issue:** justice.gov.uk replaced the old words but left "in London" in place, so its text never was the law. There is no difference of substance, since r 57A.1(a) puts the Rolls Building in London.
- **Lean:** `CPR/Part63A/Main.lean` — `properlyCommenced`
- **Confidence:** high

**B3 (Part 63A):** none beyond "To the top" links and contents-table formatting.

---

## Part 64: Estates, trusts and charities

### r 64.5(2), r 64.6: Charities Act 1993 s 33 and "the Charity Commissioners"
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): r 64.5(2) "(a)"the Act" means the Charities Act 1993; (b)"charity proceedings" has the same meaning as in section 33(8) of the Act; and (c)"the Commissioners" means the Charity Commissioners for England and Wales." r 64.6(1) "An application to the High Court under section 33(5) of the Act…"
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): same.
- **History:** Section II as made (S.I. 2002/2058). The Charities Act 1993 was repealed and consolidated by the Charities Act 2011 (Sch 10, from 14 Mar 2012). Section 33 is now s 115, and "charity proceedings" is defined in s 115(8). Section 115(5) now gives leave to "one of the judges of the High Court attached to the Business and Property Division" (S.I. 2026/723, from 1 Oct 2026). The Charity Commissioners were replaced by the Charity Commission (Charities Act 2006, s 6; now Charities Act 2011, s 13).
- **Issue:** Section II of Part 64 refers to a repealed Act and an abolished body. It still works through the Interpretation Act 1978 and the transitional provisions, but r 64.6(3)–(5) require "the Commissioners" to be made defendants and to file reasons, and no body of that name exists.
- **Suggested fix:** read "the Charities Act 2011", "section 115(8)", "section 115(5)", and "the Charity Commission for England and Wales" (with "the Commission" for "the Commissioners" throughout r 64.6).
- **Lean:** `CPR/Part64/Main.lean` — r 64.5(2) note and `CharityApplication` (module docstring)
- **Confidence:** high

### Footnotes to Part 64 on legislation.gov.uk belong to other provisions
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): markers at "Variation of Trusts Act 1958(1)", "Administration of Justice Act 1985(2)", "Charities Act 1993(3)"; footnotes "(1) 1981 c. 54. Section 35A was inserted…", "(2) 1984 c. 28. Section 69 was amended…", "(3) 1982 c. 27."
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): correct footnotes (1958; 1985 c.61; 1993 c.10).
- **History:** n/a (editorial).
- **Issue:** None of the three footnotes matches its marker. This is the same fault as in Parts 57 and 67.
- **Lean:** none
- **Confidence:** high

**B3 (Part 64):** Section headings ("SECTION I:" on legislation.gov.uk, "I" on justice.gov.uk) and contents-table formatting only.

---

## Part 65: Proceedings relating to anti-social behaviour and harassment

### r 65.10(1) and (1A): apply only rules that were omitted in 2018
- **Category:** A3
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(1) Where a power of arrest is attached … under section 91(3) of the 2003 Act, the following rules in Section I of this Part shall apply— (a)rule 65.4; and (b)paragraphs (1), (2), (4) and (5) of rule 65.6." Paragraph (1A), for s 27(3) of the 2006 Act, applies "rule 65.4", "rule 65.6" paragraphs (1), (2), (4) and (5), and "rule 65.7" paragraphs (1) and (2). Rules 65.4, 65.6 and 65.7 are shown as ". . . ." (omitted).
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): same text.
- **History:** r 65.10(1) as made (S.I. 2004/1306). (1A) inserted 1 Oct 2007 by S.I. 2007/2204, r 19(f). Rules 65.2–65.7 (Section I) were omitted 1 Oct 2018 by S.I. 2018/975, r 6(a). r 65.10 was left as it was. Section 91 of the Anti-social Behaviour Act 2003 has also been repealed for England (6 Apr 2007, Police and Justice Act 2006, Sch 15 Pt 3). Section 27 of the Police and Justice Act 2006 is still in force.
- **Issue:** Read as written, r 65.10 now does nothing. Every provision it applies has gone, so a local-authority injunction with a power of arrest under s 27(3) PJA 2006 has no CPR procedure for the arrested person: no delivery to the police, no hearing after arrest and no recognizance. Worked example: a constable arrests D under s 27(4) PJA 2006. r 65.10(1A)(b) applies "paragraphs (1), (2), (4) and (5) of rule 65.6", but r 65.6 no longer exists, so no rule governs the hearing within 24 hours. Only s 27(6) and Sch 10 of the 2006 Act do. The 2018 amendment may have meant this result, but leaving the rule in place suggests an oversight.
- **Suggested fix:** either omit r 65.10(1) and (1A) (and consider whether Section II is still needed), or restate the needed provisions in r 65.10, as Section VIII does in rr 65.44–65.48.
- **Lean:** `CPR/Part65/Main.lean` — `r65_10_applies_only_revoked_rules`
- **Confidence:** high

### r 65.28(2): "(a)(i) or (ii)" and the note about "the property"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(2) If the application is commenced at a County Court hearing centre which does not serve the address where— (a)the defendant resides or carries on business; or (b)the claimant resides or carries on business, the claim will be … sent to the hearing centre serving the address at (a)(i) or (ii), as appropriate." The note then reads: "(Practice Direction 65 makes further provision in respect of claims which are not commenced at the County Court hearing centre which serves the address where the property is situated.)"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): same.
- **History:** Inserted 22 Apr 2014 by S.I. 2014/407, r 28(e)(iv). Both slips are in the S.I. as made. The wording follows r 65.43(2A), whose limbs really are (b)(i) and (ii), and the r 65.14(1) note on demotion claims, which concern property.
- **Issue:** Paragraph (2) has limbs (a) and (b), not (a)(i) and (ii). A harassment claim under s 3 of the 1997 Act concerns no property, so the note's test does not fit. The paragraph also says "the application" for what is a "claim".
- **Suggested fix:** read "the address at (a) or (b)". In the note, read "…which serves the address where the defendant or the claimant resides or carries on business."
- **Lean:** `CPR/Part65/Main.lean` — `mustSendOn`
- **Confidence:** high

### Part 65 contents table: "Rule 56.41"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): contents "Evidence | Rule 56.41" (Section VII).
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "Evidence | Rule 65.41".
- **History:** In S.I. 2007/2204, r 19(a), as made.
- **Issue:** Transposed digits: the rule is r 65.41.
- **Suggested fix:** read "Rule 65.41".
- **Lean:** none
- **Confidence:** high

### r 65.42(2)(a): stray closing quotation mark
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(a)"the 2009 Act" means the Policing and Crime Act 2009"; and"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "(a) 'the 2009 Act' means the Policing and Crime Act 200921; and" (no stray quote; the "21" is a footnote number).
- **History:** Paragraph (2) substituted 1 Oct 2014 by S.I. 2014/2044, r 11(c)(ii). The stray mark is in the S.I. as made.
- **Issue:** Typographical slip. (Sub-paragraph (b) also spells the 2014 Act "Anti-Social" where its short title is "Anti-social".)
- **Suggested fix:** delete the closing quotation mark after "2009", and read "Anti-social" in (b).
- **Lean:** none
- **Confidence:** high

### Sections IV and VI: procedure for orders whose statutory basis has been repealed
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): r 65.21(1) "This Section applies to applications in proceedings in [the County Court] under sub-sections (2), (3) or (3B) of section 1B of the Crime and Disorder Act 1998…". r 65.31(1) "…under sub-sections (2), (3) or (5) of section 4 of the Violent Crime Reduction Act 2006…".
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): same.
- **History:** Crime and Disorder Act 1998 ss 1–1K (anti-social behaviour orders) were repealed by the Anti-social Behaviour, Crime and Policing Act 2014, s 185(1), Sch 11 para 24(a) (S.I. 2014/2590). Violent Crime Reduction Act 2006 ss 1–7 (drinking banning orders) were repealed by Sch 11 para 44(a) (20 Oct 2014 for specified purposes, 23 Mar 2015 otherwise). Both repeals were subject to the savings in the 2014 Act. legislation.gov.uk shows the sections as repealed. S.I. 2018/975 removed Section I (Housing Act 1996 injunctions, likewise replaced by the 2014 Act) but kept Sections IV and VI.
- **Issue:** Sections IV (rr 65.21–65.26) and VI (rr 65.31–65.36) give procedure for applications that can no longer be made, except under the transitional savings, which were time-limited.
- **Suggested fix:** the Committee may wish to consider omitting Sections IV and VI (and the matching entries in r 65.1), as was done for Section I in 2018.
- **Lean:** none
- **Confidence:** medium (whether any saved applications can still arise was not checked in detail)

### r 65.10(2): still printed
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(2) . . . . . . . . ." (omitted)
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "(2) CCR Order 29, rule 1 shall apply where an application is made in a county court to commit a person for breach of an injunction."
- **History:** Omitted 22 Apr 2014 by S.I. 2014/407, r 28(b).
- **Issue:** justice.gov.uk prints revoked text, which points to a CCR Order that has itself gone.
- **Lean:** `CPR/Part65/Main.lean` (module docstring; `r65_10_applies_only_revoked_rules` notes it)
- **Confidence:** high

### Section III heading
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "III DEMOTION CLAIMS, PROHIBITED CONDUCT STANDARD CONTRACT ORDER CLAIMS (IN WALES), RELATED PROCEEDINGS AND APPLICATIONS (IN ENGLAND) TO SUSPEND THE RIGHT TO BUY"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "III DEMOTION CLAIMS, PROCEEDINGS RELATED TO DEMOTED TENANCIES AND APPLICATIONS TO SUSPEND THE RIGHT TO BUY" (contents and body).
- **History:** Heading substituted 1 Dec 2022 by S.I. 2022/783, r 29(3).
- **Issue:** justice.gov.uk keeps the old heading although its text of rr 65.11–65.20 has the 2022 Welsh provisions.
- **Lean:** `CPR/Part65/Main.lean` (module docstring)
- **Confidence:** high

### r 65.48(1)(c): "a justices' clerk"
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(c)a justices' [legal adviser];"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "(c) a justices' clerk;"
- **History:** Substituted 6 Apr 2020 by S.I. 2020/100, reg 1(2), Sch para 5(3).
- **Issue:** justice.gov.uk shows the wording before 2020.
- **Lean:** `CPR/Part65/Injunctions.lean` — r 65.48(1) type (constructor `justicesLegalAdviser`)
- **Confidence:** high

### r 65.11(1)(c), (2)(bb), (2)(bc): footnote numbers printed as subsection numbers
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(c)claims by a landlord for an order under section 116 of the Renting Homes (Wales) Act 2016." "(bb)… has the meaning provided by section 116(6) of the 2016 Act;" "(bc)… is an order imposed under section 116 of the 2016 Act;"
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "section 116(4) of the Renting Homes (Wales) Act 2016", "section 116(6)(5) of the 2016 Act", "section 116(6) of the 2016 Act".
- **History:** Inserted 1 Dec 2022 by S.I. 2022/783, r 29(4). In the S.I. as made, "(4)", "(5)" and "(6)" are footnote markers 4–6 (footnotes on the commencement of s 116).
- **Issue:** justice.gov.uk prints the footnote numbers as part of the text, so it appears to cite s 116(4), s 116(6)(5) and s 116(6). These references are wrong, and "116(6)(5)" does not exist.
- **Lean:** `CPR/Part65/Main.lean` (module docstring, which records the numbers but not the cause)
- **Confidence:** high

### r 65.12(1): "in the County Court" kept
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "…and Section I of Part 55 applies, except that the claim must be made [in accordance with rule 55.3(1)]."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "…except that the claim must be made in the County Court in accordance with rule 55.3(1)."
- **History:** S.I. 2014/407, r 28(c) (22 Apr 2014): 'for the words from "in the county court" to "is situated", substitute "in accordance with rule 55.3(1)"'.
- **Issue:** justice.gov.uk keeps words that the 2014 amendment removed. There is no practical difference.
- **Lean:** `CPR/Part65/Main.lean` (module docstring)
- **Confidence:** high

### r 65.29(1): both limbs lettered "(a)"
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(a)must be made in accordance with Part 23; and (b)may be made without notice."
- **justice.gov.uk** (footer "Updated: Sunday, 1 October 2023"): "(a) must be made in accordance with Part 23; and (a) may be made without notice."
- **History:** Wording as made (S.I. 2004/1306).
- **Issue:** Wrong lettering on justice.gov.uk.
- **Lean:** `CPR/Part65/Main.lean` — `WarrantApplication`, `without_notice_permitted`
- **Confidence:** high

**B3 (Part 65):** justice.gov.uk still letters the r 65.28(1) venue limb "(b)" and prints "; and –" (S.I. 2014/407 removed the "(b)" label). It adds "MADE" to the Section IV heading and duplicates "or suspension claims" in the contents entry for r 65.12. It does not show the omitted r 65.47(5), leaves "(opens in a new tab)" link artefacts in the Section IX contents entry and in r 65.50(1), and runs footnote numbers into the text ("Act 199614was").

---

## Part 66: Crown proceedings

### r 66.7(1)(c): "RSC Order 45"
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(1) None of the following orders— … (c)an order for the appointment of a sequestrator under RSC Order 45, may be made or have effect in respect of any money due from the Crown."
- **justice.gov.uk** (footer "Updated: Thursday, 6 April 2023"): same.
- **History:** RSC Order 45 (Sch 1) was omitted 6 Apr 2014 by S.I. 2014/407, r 37(b). Writs of sequestration are now governed by Part 83 (rr 83.2A, 83.14A) and Part 81. r 66.6(1)(a) was updated to refer to "Parts 69 to 73, 81, 83, 84 and 89", but r 66.7(1)(c) was not.
- **Issue:** The paragraph refers to a revoked Order. Read literally, the bar on sequestration of money due from the Crown now attaches to nothing.
- **Suggested fix:** read "(c) a writ of sequestration or an order for the appointment of a sequestrator under Part 81 or Part 83,".
- **Lean:** `CPR/Part66/Main.lean` — r 66.7(1) orders (constructor `sequestrator`, docstring "RSC Order 45")
- **Confidence:** high

**B3 (Part 66):** justice.gov.uk prints "Omitted" for r 66.6(1)(b) and ends (a) with "; and;".

---

## Part 67: Proceedings relating to solicitors

### r 67.3(1), note: "transfer the proceedings to another County Court"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(Rule 30.2 makes provision for [the County Court] to transfer the proceedings to another [County Court] for detailed assessment of costs)"
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): "(Rule 30.2 makes provision for the County Court to transfer the proceedings to another county court for detailed assessment of costs)"
- **History:** The original note read "…for any county court to transfer the proceedings to another county court…". S.I. 2014/407 (22 Apr 2014) changed "any county court" to "the County Court" (r 29(a)(ii)), and its general substitution (r 4(a)) changed "county court" to "County Court".
- **Issue:** Since 2014 there is a single County Court, so "another County Court" is meaningless. r 30.2 now deals with transfer between County Court hearing centres.
- **Suggested fix:** read "…for the County Court to transfer the proceedings to another County Court hearing centre…".
- **Lean:** none
- **Confidence:** high

### r 67.3(2), note: "the Costs Practice Direction"
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(A model form of claim form is annexed to the Costs Practice Direction)"
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): same.
- **History:** The Costs Practice Direction was replaced by Practice Directions 44–48 from 1 Apr 2013. The note in r 67.1 was updated for that change by S.I. 2013/1974, r 27(a), to "Section II of Part 46 and paragraphs 6.4 to 6.19 of Practice Direction 46", but this note was not.
- **Issue:** The note points to a practice direction that no longer exists.
- **Suggested fix:** update the note to the current location of any model form (or delete it).
- **Lean:** none
- **Confidence:** high (that the reference is stale); medium on what should replace it (PDs are out of scope)

### Footnotes to Part 67 on legislation.gov.uk belong to other provisions
- **Category:** A4
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): markers at "Solicitors Act 1974(1)", "Solicitors Act 1974(2)", "section 69(3) of the Act(3)"; footnotes "(1) 1981 c. 54." "(2) 1894 c. 39." "(3) 1983 c. 20."
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): footnotes on the 1974 Act and on the s 69(3) limit (High Court and County Courts Jurisdiction Order 1991).
- **History:** n/a (editorial).
- **Issue:** None of the three footnotes matches its marker. This is the same fault as in Parts 57 and 64.
- **Lean:** `CPR/Part67/Main.lean` (module docstring)
- **Confidence:** high

### r 67.3(1)(a)(i) and note: "a county court"
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(i)relates to contentious business done in [the County Court]; and"
- **justice.gov.uk** (footer "Updated: Monday, 30 January 2017"): "(i) relates to contentious business done in a county court; and". The note reads "…to another county court…".
- **History:** S.I. 2014/407, r 4(a)(i)–(ii) (22 Apr 2014).
- **Issue:** justice.gov.uk shows the wording from before the 2014 single County Court, although other words in the same rule are updated.
- **Lean:** `CPR/Part67/Main.lean` (module docstring)
- **Confidence:** high

**B3 (Part 67):** justice.gov.uk adds table-cell separators in the r 67.4(5) table. Footnotes differ (see the A4 item).

---

## Part 68: Proceedings under the European Union (Withdrawal) Act 2018

No findings. The rule text is identical on both sites, except that justice.gov.uk formats the contents table differently and adds a footnote on the 2018 and 2023 Acts.

---

## Part 69: Court's power to appoint a receiver

No findings. The rule text is identical on both sites.

---

## Part 70: General rules about enforcement of judgments and orders

### r 70.1(2)(ca): "the county court"
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "…and in relation to such an award "the court which made the judgment or order" means the county court or the High Court."
- **justice.gov.uk** (footer "Updated: Tuesday, 6 April 2021"): same.
- **History:** Inserted 6 Apr 2021 by S.I. 2021/117, r 16(2), as made.
- **Issue:** The paragraph was inserted seven years after the single County Court was created, but uses the lower-case "county court", which no longer names any court. Everywhere else the Part says "the County Court".
- **Suggested fix:** read "the County Court or the High Court".
- **Lean:** none
- **Confidence:** medium (the meaning is clear; this is a tidy-up)

### rr 70.2(1), 70.5(2A)(b), (5), (8): "Practice Direction 70"
- **Category:** B1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): r 70.2(1) "[Practice Direction 70A] sets out methods of enforcing judgments or orders for the payment of money." r 70.5(2A)(b), (5) and (8) also say "Practice Direction 70A".
- **justice.gov.uk** (footer "Updated: Tuesday, 6 April 2021"): "(1) Practice Direction 70 sets out methods of enforcing judgments…", and "Practice Direction 70" at the three r 70.5 sites.
- **History:** S.I. 2021/855, r 11 (1 Oct 2021). The page footer is earlier than that amendment.
- **Issue:** justice.gov.uk shows the wording before October 2021. The PD itself is now published as "Practice Direction 70A".
- **Lean:** `CPR/Part70/Main.lean` (module docstring)
- **Confidence:** high

**B3 (Part 70):** The justice.gov.uk contents table gives no rule number for "Application for order" (r 70.1A). justice.gov.uk also omits the ";" at the end of r 70.2A(3)(a) and runs footnote numbers into the text.

---

## Part 71: Orders to obtain information from judgment debtors

### r 71.2(2)(b)(ii): "section 2 of Practice Direction 70"
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(ii)subject to subparagraph (b)(i), if it is to enforce a judgment made in [the [Civil National Business Centre]], it must be issued in accordance with section 2 of Practice Direction 70."
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): same.
- **History:** S.I. 2021/855, r 11 (1 Oct 2021) renamed the reference "Practice Direction 70A" in Part 70 only. The words in (b)(ii) were last amended 14 Aug 2023 (S.I. 2023/788, r 29) without fixing the PD reference. The PD is published as "Practice Direction 70A", alongside a separate PD 70B. Its section 2 as published (page "Updated: Thursday, 10 August 2023") contains para 2.1 and "2.2 Omitted".
- **Issue:** The reference is to a practice direction by its old number. It may also point to content (para 2.2) that has been removed.
- **Suggested fix:** read "section 2 of Practice Direction 70A", and check that the PD still makes the intended provision.
- **Lean:** `CPR/Part71/Main.lean` — `issueCourt`
- **Confidence:** high (stale PD number); medium (whether the PD content survives, as PDs are out of scope)

**B3 (Part 71):** justice.gov.uk inserts "[ ]" in the r 71.2(7) penal notice ("If you [ ] the within-named"); legislation.gov.uk has the closing "." after the quotation.

---

## Part 72: Third party debt orders

### r 72.2(3) and note: "Supreme Court Act 1981"
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "…an account to which section 40 of the Supreme Court Act 1981 or section 108 of the County Courts Act 1984 relates…" and "(Section 40(3) of the Supreme Court Act 1981 and section 108(3) of the County Courts Act 1984 contain a list of other conditions…)".
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): same.
- **History:** As made (S.I. 2001/2792, Sch 3). For the renaming, see the Part 57 entry.
- **Issue:** The Act is cited by its former name, twice. r 70.2A(4)(a), in the neighbouring Part, uses "Senior Courts Act 1981".
- **Suggested fix:** read "Senior Courts Act 1981" in both places.
- **Lean:** none (`CPR/Part72/Main.lean` models s 40 under its current name)
- **Confidence:** medium (same caveat as the r 57.1(2)(a) entry)

### r 72.3(1)(b)(ii): "section 2 of Practice Direction 70"
- **Category:** A2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(ii)subject to subparagraph (b)(i), if it is to enforce a judgment made in [the [Civil National Business Centre]] , it must be issued in accordance with section 2 of Practice Direction 70."
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): same.
- **History:** As for r 71.2(2)(b)(ii). The words in (b)(ii) were last amended 14 Aug 2023 by S.I. 2023/788, r 30.
- **Issue:** Same stale PD number as r 71.2(2)(b)(ii).
- **Suggested fix:** read "section 2 of Practice Direction 70A".
- **Lean:** `CPR/Part72/Main.lean` (docstring at the r 72.3 issuing-court type)
- **Confidence:** high

### Part 72 contents table: r 72.9 heading
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): contents "Effect of final third party debt order | Rule 72.9"; body heading "Effect of final third party order".
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): contents and body both "Effect of final third party order".
- **History:** The mismatch is in S.I. 2001/2792, Sch 3, as made.
- **Issue:** The contents entry does not match the rule heading. Cosmetic. The body heading is the one that departs from the Part's own term, "final third party debt order" (r 72.2(1)).
- **Suggested fix:** read "Effect of final third party debt order" in the body heading.
- **Lean:** none
- **Confidence:** high

### r 72.7(2)(b): "County Court hearing centre proceedings"
- **Category:** B2
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "(b)in [County Court] proceedings, to any [County Court hearing centre]."
- **justice.gov.uk** (footer "Updated: Monday, 14 August 2023"): "(b) in County Court hearing centre proceedings, to any County Court hearing centre."
- **History:** As made (S.I. 2001/2792): "(b)in county court proceedings, to any county court." S.I. 2014/407, r 32(b) (22 Apr 2014): 'in rule 72.7, in paragraph (2), in subparagraph (b), for "county court" substitute "County Court hearing centre"'. It does not say which of the two occurrences. legislation.gov.uk applies it to the second and the general r 4(a)(ii) to the first.
- **Issue:** justice.gov.uk applies the substitution to both occurrences, producing "County Court hearing centre proceedings", which is not a meaningful category. The legislation.gov.uk reading is the sensible one. The amending instruction was ambiguous, but the Committee need not act unless it wants to restate the paragraph.
- **Lean:** `CPR/Part72/Main.lean` (module docstring)
- **Confidence:** high

**B3 (Part 72):** Contents-table and "To the top" formatting only.

---

## Candidate findings supplied with the brief: what happened to each

| Candidate | Outcome |
|---|---|
| r 57.1(1)(d) "Dependents" | Confirmed, B2 (justice.gov.uk only) |
| r 57.15(2) FPR 2010 vs 1991 | Confirmed, A2 (official text cites revoked FPR 1991); justice.gov.uk's "Family Proceedings Rules 2010" is itself a misnomer |
| r 57.4(4) "Rule 15(4)" (both sites) | Confirmed, A1; in the S.I. as made (2001) |
| Part 57A 57.A1–57.A3 vs 57A.1–57A.3 | Confirmed, A1; in S.I. 2026/817 Sch 1 as made |
| r 58.4(2) "applies applies" | Confirmed, A4 (legislation.gov.uk only); the same error is in r 59.3 (new) |
| r 58.9 numbering | justice.gov.uk "(1)" only: B3 |
| r 59.7(1) pre-2022 r 12.10/12.11 | Confirmed, A2 (renumbering was S.I. 2022/101, not 2022/783) |
| r 59.9(2)/59.10 "mercantile" | Confirmed, B1 |
| r 59.1(1) Court/Courts | Confirmed, B2 |
| Swapped rr 59.6/59.7 contents headings | Confirmed, but A1 not A4: the swap is in S.I. 2001/4015 as made |
| Part 60 "Supreme Court Act 1981" | Confirmed, A2 (medium); also rr 57.1(2)(a), 61.1(2), 61.4(7), 61.11(5), 72.2(3) |
| r 61.10(1)–(2) "must set be made" / "it may" | Confirmed, B2 (justice.gov.uk misapplied S.I. 2021/855 r 10) |
| r 61.1(2) Act name | justice.gov.uk modernised (a), (d) only; folded into the Part 61 A2 entry |
| r 62.16(4) | Confirmed, B2 (justice.gov.uk shows "(4) Omitted") |
| r 63.18(1)(b) missing "or" | Confirmed, B2 |
| r 63.19 heading misprint | justice.gov.uk contents only: B3 |
| r 63A.2(1) "in London" | Confirmed, B2 |
| Part 64 Charities Act 1993 s 33 / Charity Commissioners | Confirmed, A2 (both sites) |
| r 65.10(1)–(2) apply only revoked rules | (1), (1A): confirmed, A3. (2): B1 (see next row) |
| r 65.10(2) on justice.gov.uk | Confirmed, B1 |
| r 65.11 section numbers | Confirmed, B2: the cause is footnote markers 4–6 run into the text |
| r 65.29(1) limb labels | Confirmed, B2 |
| r 65.48(1)(c) "justices' clerk" | Confirmed, B1 |
| r 67.3(1)(a)(i) | Confirmed, B1 |
| r 70 "PD 70" vs "PD 70A" | Confirmed, B1; the same stale "Practice Direction 70" is in the official text of rr 71.2 and 72.3 (A2, new) |
| r 72.7(2)(b) | Confirmed, B2 |

New items not in the Lean notes: r 57.9(4) (A2), Part 57/64/67 footnotes
(A4), r 57.7 contents (A1), r 59.3 (A4), Part 59 annotations (A4), r 61.4(6)
(A1, previously called punctuation), r 61.1(2)(bb) (A1), r 61.4(7)/61.11(5) on
justice.gov.uk (B2), r 62.16(5) (A1), r 65.28(2) (A1), Part 65 contents
"56.41" (A1), r 65.42(2)(a) (A1), Part 65 Sections IV/VI (A2), r 65.12(1) on
justice.gov.uk (B2), r 66.7(1)(c) (A2), r 67.3 notes (A1, A2), r 70.1(2)(ca)
(A1), rr 71.2/72.3 PD 70 (A2), r 72.9 contents (A1).
