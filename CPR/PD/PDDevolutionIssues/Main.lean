import CPR.Part02.Time
import CPR.Part06.Service

/-!
# Practice Direction – Devolution Issues

The practice direction has no number and supplements no CPR Part. By its
para 2.1 it "supplements the provisions dealing with devolution issues" in
the Government of Wales Act 1998, the Northern Ireland Act 1998 and the
Scotland Act 1998, and it applies to civil, family and criminal proceedings
in England and Wales. It deals with notice of a devolution issue to the
Attorney General and the National Assembly for Wales, references of a
devolution issue to a higher court, and the documents in which a party must
raise one. In civil proceedings its para 16.5 is a provision of the kind
r 12.2(c) refers to (no default judgment where a practice direction says
so).

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/devolution_issues>,
page "Updated: Thursday, 21 December 2017", as served on 22 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules index lists a
Welsh text at
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/devolution_issues_welsh>
(page "Updated: Monday, 30 January 2017"); it is compared with the English
text in the Source check and is not modelled. The rules cited are read from
legislation.gov.uk (S.I. 1998/3132, up to date to 22 December 2026), and
the Acts from legislation.gov.uk.

The practice direction is split into two files, each type-checking on its
own: `CPR/PD/PDDevolutionIssues/Main.lean` (this file: paras 1 to 4, 10 and
11, the Acts and the references between courts) and
`CPR/PD/PDDevolutionIssues/Proceedings.lean` (paras 5 to 9 and 12 to 20:
raising an issue, the devolution issue notice, and the directions for
particular proceedings and appeals).

| Para     | Subject                                                        | Status |
|----------|----------------------------------------------------------------|--------|
| 1        | Definitions                                                    | structural (the Acts are `Act`; the other terms are used in names and docstrings) |
| 2.1      | Scope: the GWA; the NIA and the SA by adaptation               | formalised |
| 3.1–3.3, 3.5 | The schedules and paragraphs of the Acts                   | formalised (`cited`, `inForce`, `notifiedUnderAct`) |
| 3.4      | References between courts; appeal to the Judicial Committee    | formalised |
| 4        | Courts to which Part II applies                                | formalised |
| 5.1–5.2  | Raising the question; the court's own volition                 | formalised |
| 6.1–6.3  | Deciding whether a devolution issue arises                     | formalised (6.1, directions for clarification, has no declaration) |
| 7.1–7.4  | The devolution issue notice and its contents                   | formalised |
| 7.5–7.6  | The date for reply: 14 days, or longer in exceptional circumstances | formalised |
| 7.7–7.8  | Fax and first class post on the date of the notice; additional documents | formalised (7.8 has no declaration) |
| 7.9–7.10 | Orders while the reply is awaited; continuing when there is none | formalised (7.9 has no declaration) |
| 8.1–8.3  | Notices in forms DI 2 and DI 3                                 | formalised (8.2 has no declaration) |
| 9.1–9.6  | Deciding whether to refer: factors, reasons, directions        | formalised (9.2 and 9.3 have no declarations) |
| 10.1–10.2 | References to the Judicial Committee                          | formalised (10.1(2) and 10.2(2) have no declarations) |
| 10.3     | Reference to another court: contents, office, copies, 21 days  | formalised (10.3(3), (7) and (8) have no declarations) |
| 10.4     | After the decision on a reference                              | structural |
| 11       | Adjournment or stay when a reference is made                   | formalised |
| 12.1–12.3 | The Welsh language                                            | partial (12.1 formalised; 12.2 is for the court; 12.3 applies two practice directions that it identifies by date only) |
| 13       | Consent of the Attorney General to transfer and trial at Cardiff | formalised |
| 14.1     | Judicial review: where proceedings are started                 | formalised (linked to PD 54C) |
| 15.1–15.8 | Family proceedings                                            | partial (15.6–15.7 formalised; 15.2–15.5 apply rules of 1991 that the Family Procedure Rules 2010 replaced; 15.1 repeats s 1(2) of the Children Act 1989; 15.8 is for the court) |
| 16.1–16.5 | Civil proceedings in the County Court and the High Court      | formalised (16.5 linked to r 12.2(c)) |
| 17       | Criminal proceedings in the Crown Court                        | formalised |
| 18.1–18.2 | Magistrates' courts                                           | formalised |
| 19.1–19.5 | Appeals to the Court of Appeal                                | formalised (19.1 and 19.2 have no declarations) |
| 20       | Appeals to the Crown Court                                     | formalised |
| Annex 1  | Forms DI 1 to DI 4 and the skeleton reference                  | formalised (`Form`, `Reference`) |
| Annex 2  | Addresses and fax numbers                                      | omitted (addresses only; see the Source check) |
| Footnotes 1–14 | Notes on the Acts and on other legislation               | structural (footnote 4 is `divisional_court_cannot_refer`) |

Counts: 23 formalised, 2 partial, 3 structural, 1 omitted.

## Source check

On legislation.gov.uk, Schedule 8 to the Government of Wales Act 1998 is
shown as repealed by the Government of Wales Act 2006 with effect
immediately after the election of 3 May 2007, and Schedule 9 to the 2006 Act
(up to date to 16 December 2026) is in force. In Schedule 9, Part 1 (paras 1
and 2) defines "devolution issue", Part 2 (paras 3 to 11) governs
proceedings in England and Wales, and Part 5 has the general provisions.
Schedule 10 to the Northern Ireland Act 1998 and Schedule 6 to the Scotland
Act 1998 keep the paragraph numbers that paras 3.3 and 3.4 cite
(`nia_sa_citations_current`), and name the Supreme Court where the practice
direction names the Judicial Committee. Section 1(1) of
the Human Rights Act 1998 lists Article 1 of the Thirteenth Protocol.
Section 19 of the Crown Proceedings Act 1947 was repealed on 1 October 2005
by S.I. 2005/2712. The Family Procedure Rules 2010 (S.I. 2010/2955) replaced
the Family Proceedings Rules 1991 on 6 April 2011. Para 15.1 repeats s 1(2)
of the Children Act 1989 word for word. CPR rr 8.5, 12.2, 16.1 and 52.12
are up to date to 22 December 2026. Points in the text:

* [QA pddevolution-gwa1998] The practice direction is written for Schedule 8
  to the Government of Wales Act 1998, which the Government of Wales Act
  2006 repealed immediately after the election of 3 May 2007. Devolution
  issues about Wales arise under Schedule 9 to the 2006 Act. Paragraphs 1,
  2 and 5 to 11 have the same numbers in both schedules; the paragraphs the
  practice direction cites as 30, 31 and 35 are paragraphs 29, 30 and 31 of
  Schedule 9 (`cited`, `inForce`, `wales_general_numbers_changed`).
* [QA pddevolution-assembly] Notice goes to "the Attorney General and the
  Assembly", and either may require a reference. Under paras 5(1) and 29 of
  Schedule 9 to the 2006 Act those persons are the Attorney General and the
  Counsel General. The National Assembly for Wales has been Senedd Cymru
  since 6 May 2020 (`notifiedAsPrinted`, `notifiedUnderAct`).
* [QA pddevolution-judicial-committee] References and appeals are said to go
  to the Judicial Committee of the Privy Council, with "leave" or "special
  leave", under the Judicial Committee (Devolution Issues) Rules Order 1999.
  In all three Acts they go to the Supreme Court, with permission
  (`Destination.underActs`).
* [QA pddevolution-para3-2] Para 3.2 and footnote 2 treat incompatibility
  with "Community law" as outside a devolved body's powers, and footnote 1
  lists "Articles 1 and 2 of the Sixth Protocol" among the Convention
  rights. Neither statement matches the Acts in force.
* [QA pddevolution-para10-3-6] Para 10.3(6) gives "21 days" and does not say
  from when (`lastDayToNotify`, `lastDayToNotifyFromSending`).
* [QA pddevolution-para12-1] Para 12.1 requires notice of a contention that
  compares the Welsh and English texts of "Assembly subordinate
  legislation". Under s 156(1) of the 2006 Act the two texts of an Assembly
  Measure or an Act of the Senedd have equal standing as well.
* [QA pddevolution-para12-3] Para 12.3 applies two practice directions on
  the Welsh language that it identifies by date only (16 October 1998 and
  26 April 1999). The rules index lists one Welsh-language practice
  direction, for the civil courts, which carries neither date.
* [QA pddevolution-para13] Para 13 is headed "Crown Proceedings Act 1947
  (Section 19)". Section 19 was repealed on 1 October 2005
  (`section19InForce`).
* [QA pddevolution-para14-1] Para 14.1 sends the reader to "Practice
  Direction 54D" for where judicial review proceedings may be started.
  Those provisions are in PD 54C; PD 54D concerns Planning Court claims
  (`para14_1_names_another_pd`).
* [QA pddevolution-para15] Paras 1, 4 and 15 and footnotes 12 to 14 apply
  the Family Proceedings Rules 1991 and the Family Proceedings Courts
  (Children Act 1989) Rules 1991, which the Family Procedure Rules 2010
  replaced on 6 April 2011, and do not mention the family court.
* [QA pddevolution-para16-2] Para 16.2 requires the claimant's facts and
  points of law to be in "the particulars of claim". A Part 8 claimant
  serves none (r 16.1), and the words in brackets cover the defendant only
  (`factsDocument`).
* [QA pddevolution-para17] Para 17 names the "Plea and Directions Hearing".
  Rule 3.21 of the Criminal Procedure Rules 2025 requires a "plea and trial
  preparation hearing" in the Crown Court.
* [QA pddevolution-para18-2] Para 18.2 speaks of proceedings "committed or
  transferred" to the Crown Court. Sections 4 to 8 of the Magistrates'
  Courts Act 1980 (committal for trial) are repealed; under s 51 of the
  Crime and Disorder Act 1998 a magistrates' court sends the case.
* [QA pddevolution-para19-3] Paras 19.3 and 19.4 place the statement in an
  "application notice (or the notice of appeal or notice of motion)", and
  para 19.5 speaks of "leave to appeal". Under r 52.12(1) permission is
  requested in the appellant's notice.
* [QA pddevolution-annex2] Annex 2 numbers its items (1), (2) and (4).
  Footnote 10 says that Annex 2 shows the Cardiff and London addresses of
  the Administrative Court Office; it does not. The Attorney General's
  address in item (2) is not the correspondence address on GOV.UK.
* [QA pddevolution-contents] The contents table has "Civil proceedings in
  the County Courts and the High Court"; the heading in the body has "the
  County Court".
* [QA pddevolution-slips] Form DI 3 reads "blocktextgraph 30"; para 7.5
  reads "a devolution issues"; form DI 4 has an unmatched bracket; para
  13(1) prints the postcode as "CF 10 3PG" and para 13(2) repeats "to";
  para 1 has "schedule 6 of the SA"; paras 16.1 and 16.2 spell
  "acknowledgement"; sentences run together in footnotes 3 and 14; para
  3.3(1) has a full stop inside a closing bracket.
* [QA pddevolution-welsh-text] The Welsh text differs from the English text
  in para 14.1, in the heading above para 15, in Annex 2, in footnote 10
  and in the addressee blocks of forms DI 2 and DI 3.
* [QA pddevolution-welsh-page] The Welsh page prints "P?er", "b?er" and
  "p?er", with a question mark in place of a letter, and "yngln". Its title
  is "CYFARWYDDYD YMARFER", with no subject.
* [QA pddevolution-index-title] The rules index lists the page as
  "Devolution Issues and Crown Office Applications in Wales"; the page is
  headed "PRACTICE DIRECTION – DEVOLUTION ISSUES" and has no provisions
  about Crown Office applications.

Periods: the 14 days of para 7.5 and the 21 days of para 10.3(6) are longer
than 5 days, so every day counts (r 2.8(4) does not apply). r 2.8 applies
only where the CPR govern the proceedings.
-/

namespace CPR
namespace PDDevolutionIssues

open Date Part02 Calendar Part06

/-! ## Paras 1–3: the Acts and the provisions cited -/

/-- Para 1: "the Acts". -/
inductive Act
  /-- "the GWA": the Government of Wales Act 1998. -/
  | gwa
  /-- "the NIA": the Northern Ireland Act 1998. -/
  | nia
  /-- "the SA": the Scotland Act 1998. -/
  | sa
  deriving DecidableEq, Repr

/-- Para 2.1: the practice direction "deals specifically with the position if
a devolution issue arises under the GWA"; for the NIA and the SA its
procedure "should be adapted as required". -/
def dealtWithSpecifically : Act → Bool
  | .gwa => true
  | _ => false

/-- The provisions of the devolution schedules that the practice direction
cites. -/
inductive Topic
  /-- The meaning of "devolution issue" (para 1). -/
  | definition
  /-- A frivolous or vexatious contention (para 6.2). -/
  | frivolous
  /-- The court's duty to order notice (paras 3.3 and 7.1). -/
  | notice
  /-- The right of a person given notice to take part (para 3.3). -/
  | takePart
  /-- The right to require a reference to the Judicial Committee (para 3.3). -/
  | requireReference
  /-- Magistrates' court to High Court in civil proceedings (para 3.4(1)). -/
  | magistratesCivil
  /-- Court to Court of Appeal in civil proceedings (para 3.4(3)). -/
  | civilToCourtOfAppeal
  /-- Tribunal to Court of Appeal (para 3.4(4)). -/
  | tribunal
  /-- References in criminal proceedings (para 3.4(1) and (2)). -/
  | criminal
  /-- Court of Appeal to the Judicial Committee (para 3.4(5)). -/
  | courtOfAppealOnward
  /-- Appeal from a determination on a reference (para 3.4(6)). -/
  | appeal
  /-- Reference of an issue that is not the subject of proceedings
  (footnote 3). -/
  | referOutsideProceedings
  /-- Costs of a law officer's participation (para 3.5). -/
  | costs
  deriving DecidableEq, Repr

/-- The paragraph of Schedule 8 to the GWA, Schedule 10 to the NIA or Schedule
6 to the SA that the practice direction cites for each topic; `none` where
it cites nothing.

[QA pddevolution-gwa1998] The GWA numbers are those of Schedule 8 to the
1998 Act, which is repealed. -/
def cited : Act → Topic → Option Nat
  | .gwa, .definition => some 1
  | .gwa, .frivolous => some 2
  | .gwa, .notice => some 5
  | .gwa, .takePart => some 5
  | .gwa, .requireReference => some 30
  | .gwa, .magistratesCivil => some 6
  | .gwa, .civilToCourtOfAppeal => some 7
  | .gwa, .tribunal => some 8
  | .gwa, .criminal => some 9
  | .gwa, .courtOfAppealOnward => some 10
  | .gwa, .appeal => some 11
  | .gwa, .referOutsideProceedings => some 31
  | .gwa, .costs => some 35
  | .nia, .definition => some 1
  | .nia, .notice => some 13
  | .nia, .takePart => some 14
  | .nia, .requireReference => some 33
  | .nia, .magistratesCivil => some 15
  | .nia, .civilToCourtOfAppeal => some 16
  | .nia, .tribunal => some 17
  | .nia, .criminal => some 18
  | .nia, .courtOfAppealOnward => some 19
  | .nia, .appeal => some 20
  | .sa, .definition => some 1
  | .sa, .notice => some 16
  | .sa, .takePart => some 17
  | .sa, .requireReference => some 33
  | .sa, .magistratesCivil => some 18
  | .sa, .civilToCourtOfAppeal => some 19
  | .sa, .tribunal => some 20
  | .sa, .criminal => some 21
  | .sa, .courtOfAppealOnward => some 22
  | .sa, .appeal => some 23
  | _, _ => none

/-- The paragraph in force for each topic on legislation.gov.uk: for Wales,
Schedule 9 to the Government of Wales Act 2006; Schedule 10 to the NIA;
Schedule 6 to the SA. -/
def inForce : Act → Topic → Nat
  | .gwa, .definition => 1
  | .gwa, .frivolous => 2
  | .gwa, .notice => 5
  | .gwa, .takePart => 5
  | .gwa, .requireReference => 29
  | .gwa, .magistratesCivil => 6
  | .gwa, .civilToCourtOfAppeal => 7
  | .gwa, .tribunal => 8
  | .gwa, .criminal => 9
  | .gwa, .courtOfAppealOnward => 10
  | .gwa, .appeal => 11
  | .gwa, .referOutsideProceedings => 30
  | .gwa, .costs => 31
  | .nia, .definition => 1
  | .nia, .frivolous => 2
  | .nia, .notice => 13
  | .nia, .takePart => 14
  | .nia, .requireReference => 33
  | .nia, .magistratesCivil => 15
  | .nia, .civilToCourtOfAppeal => 16
  | .nia, .tribunal => 17
  | .nia, .criminal => 18
  | .nia, .courtOfAppealOnward => 19
  | .nia, .appeal => 20
  | .nia, .referOutsideProceedings => 34
  | .nia, .costs => 37
  | .sa, .definition => 1
  | .sa, .frivolous => 2
  | .sa, .notice => 16
  | .sa, .takePart => 17
  | .sa, .requireReference => 33
  | .sa, .magistratesCivil => 18
  | .sa, .civilToCourtOfAppeal => 19
  | .sa, .tribunal => 20
  | .sa, .criminal => 21
  | .sa, .courtOfAppealOnward => 22
  | .sa, .appeal => 23
  | .sa, .referOutsideProceedings => 34
  | .sa, .costs => 36

/-- Every paragraph of the NIA and the SA that the practice direction cites
is the paragraph in force. -/
theorem nia_sa_citations_current (a : Act) (t : Topic) (n : Nat) (ha : a ≠ .gwa)
    (h : cited a t = some n) : inForce a t = n := by
  cases a <;> cases t <;> simp_all [cited, inForce]

/-- [QA pddevolution-gwa1998] Paragraphs 1 and 2 (Part 1) and 5 to 11
(Part 2) of Schedule 9 to the 2006 Act have the numbers the practice
direction gives for Schedule 8 to the 1998 Act. -/
theorem wales_part2_numbers_unchanged :
    ∀ t ∈ [Topic.definition, .frivolous, .notice, .takePart, .magistratesCivil,
        .civilToCourtOfAppeal, .tribunal, .criminal, .courtOfAppealOnward, .appeal],
      cited .gwa t = some (inForce .gwa t) := by decide

/-- [QA pddevolution-gwa1998] The three general provisions have other
numbers in Schedule 9: 29, 30 and 31 where the practice direction has 30, 31
and 35. -/
theorem wales_general_numbers_changed :
    (cited .gwa .requireReference, inForce .gwa .requireReference) = (some 30, 29)
      ∧ (cited .gwa .referOutsideProceedings, inForce .gwa .referOutsideProceedings)
          = (some 31, 30)
      ∧ (cited .gwa .costs, inForce .gwa .costs) = (some 35, 31) := by decide

/-- [QA pddevolution-gwa1998] Read against Schedule 9, the "paragraph 30"
of para 3.3(1) and of forms DI 2 and DI 3 is the power to refer an issue
that is not the subject of proceedings, and the "paragraph 31" of footnote 3
is the costs provision. -/
theorem numbers_point_to_other_provisions :
    cited .gwa .requireReference = some (inForce .gwa .referOutsideProceedings)
      ∧ cited .gwa .referOutsideProceedings = some (inForce .gwa .costs) := by decide

/-- A person to whom notice of a devolution issue is given. -/
inductive Person
  | attorneyGeneral
  /-- "the Assembly": the National Assembly for Wales (para 1). -/
  | assembly
  /-- The Counsel General to the Welsh Government (s 45(1)(c) of the 2006
  Act). -/
  | counselGeneral
  | attorneyGeneralForNorthernIreland
  | lordAdvocate
  deriving DecidableEq, Repr

/-- Paras 3.3(1) and 7.1: the persons to whom the court orders notice to be
given, unless already a party. -/
def notifiedAsPrinted : List Person := [.attorneyGeneral, .assembly]

/-- The persons to whom the schedules in force require notice in proceedings
in England and Wales: para 5(1) of Schedule 9 to the 2006 Act, para 13 of
Schedule 10 to the NIA and para 16 of Schedule 6 to the SA. Para 3.3(2)
says that under the NIA and the SA "the persons to be notified are
different". -/
def notifiedUnderAct : Act → List Person
  | .gwa => [.attorneyGeneral, .counselGeneral]
  | .nia => [.attorneyGeneral, .attorneyGeneralForNorthernIreland]
  | .sa => [.attorneyGeneral, .lordAdvocate]

/-- [QA pddevolution-assembly] The 2006 Act does not require notice to the
Assembly, and the practice direction does not name the Counsel General as a
person to be notified. -/
theorem assembly_not_notified_under_2006_act :
    Person.assembly ∉ notifiedUnderAct .gwa ∧ Person.counselGeneral ∉ notifiedAsPrinted := by
  decide

/-! ## Para 3.4: references -/

/-- A court or tribunal in England and Wales before which a devolution issue
may arise. -/
inductive Court
  | magistrates
  | countyCourt
  | crownCourt
  | highCourt
  | courtOfAppeal
  /-- A tribunal from which there is no appeal. -/
  | tribunalNoAppeal
  /-- Any other tribunal. -/
  | tribunalOther
  deriving DecidableEq, Repr

/-- The kind of proceedings in which the issue arises. -/
inductive Kind
  | civil
  /-- Summary criminal proceedings. -/
  | summary
  /-- Criminal proceedings on indictment. -/
  | indictment
  deriving DecidableEq, Repr

/-- The court to which a reference is made. -/
inductive Destination
  | highCourt
  | courtOfAppeal
  /-- [QA pddevolution-judicial-committee] As printed. -/
  | judicialCommittee
  deriving DecidableEq, Repr

/-- Para 3.4(1)–(5): the court to which each court may refer a devolution
issue that has not itself been referred to it.

Modelling choice: para 3.4(4) does not limit the kind of proceedings before
a tribunal, so a tribunal may refer whatever the kind. The High Court is
given a power in civil proceedings only: footnote 4 says that on an appeal
by case stated in criminal proceedings "there appears to be no power" to
refer. -/
def referTo : Court → Kind → Option Destination
  | .magistrates, .civil => some .highCourt
  | .magistrates, .summary => some .highCourt
  | .crownCourt, .summary => some .highCourt
  | .crownCourt, .indictment => some .courtOfAppeal
  | .crownCourt, .civil => some .courtOfAppeal
  | .countyCourt, .civil => some .courtOfAppeal
  | .highCourt, .civil => some .courtOfAppeal
  | .tribunalNoAppeal, _ => some .courtOfAppeal
  | .tribunalOther, _ => some .courtOfAppeal
  | .courtOfAppeal, _ => some .judicialCommittee
  | _, _ => none

/-- Para 3.4(3) and (5): a court to which the issue has been referred may not
refer it on. -/
def mayRefer (c : Court) (k : Kind) (referredToIt : Bool) : Option Destination :=
  if referredToIt then none else referTo c k

/-- Para 3.4(4): a tribunal from which there is no appeal "must" refer; every
other reference is a power. -/
def mustRefer : Court → Bool
  | .tribunalNoAppeal => true
  | _ => false

/-- The order of the courts, used to state that a reference goes upwards. -/
def Court.rank : Court → Nat
  | .magistrates | .tribunalNoAppeal | .tribunalOther => 0
  | .countyCourt | .crownCourt => 1
  | .highCourt => 2
  | .courtOfAppeal => 3

def Destination.rank : Destination → Nat
  | .highCourt => 2
  | .courtOfAppeal => 3
  | .judicialCommittee => 4

/-- Every reference under para 3.4 goes to a higher court. -/
theorem reference_goes_up (c : Court) (k : Kind) (r : Bool) (d : Destination)
    (h : mayRefer c k r = some d) : c.rank < d.rank := by
  cases r <;> cases c <;> cases k <;> simp [mayRefer, referTo] at h <;> subst h <;> decide

/-- Para 3.4(3) and (5): a court to which the issue has been referred has no
power of its own to refer it on. A reference that the Attorney General or
the Assembly requires under para 10.1 is not limited in this way
(`requiredReference`). -/
theorem no_second_reference (c : Court) (k : Kind) : mayRefer c k true = none := rfl

/-- Para 3.4(5): of its own decision, only the Court of Appeal refers to the
Judicial Committee. -/
theorem only_court_of_appeal_refers_to_committee (c : Court) (k : Kind) (r : Bool)
    (h : mayRefer c k r = some .judicialCommittee) : c = .courtOfAppeal := by
  cases r <;> cases c <;> cases k <;> simp_all [mayRefer, referTo]

/-- Footnote 4: the High Court, hearing a criminal appeal by case stated, has
no power to refer the issue to the Court of Appeal. -/
theorem divisional_court_cannot_refer : referTo .highCourt .summary = none := rfl

/-- The courts named in the schedules in force. -/
inductive StatutoryCourt
  | highCourt
  | courtOfAppeal
  | supremeCourt
  deriving DecidableEq, Repr

/-- [QA pddevolution-judicial-committee] The court that para 10 of Schedule 9
to the 2006 Act, para 19 of Schedule 10 to the NIA and para 22 of Schedule 6
to the SA name where the practice direction prints the Judicial
Committee. -/
def Destination.underActs : Destination → StatutoryCourt
  | .highCourt => .highCourt
  | .courtOfAppeal => .courtOfAppeal
  | .judicialCommittee => .supremeCourt

/-- Para 3.4(6): an appeal against the determination of a devolution issue on
a reference lies to the Judicial Committee "with the leave of the court
concerned, or, failing such leave, with special leave of the Judicial
Committee". -/
def appealLies (leaveOfCourt specialLeave : Bool) : Bool := leaveOfCourt || specialLeave

/-- Paras 3.3(1) and 10.1: the Attorney General or the Assembly, if a party,
may require any court or tribunal to refer the issue to the Judicial
Committee. -/
def requiredReference (isParty requiresIt : Bool) : Option Destination :=
  if isParty && requiresIt then some .judicialCommittee else none

/-- A person who has not become a party cannot require a reference. -/
theorem non_party_cannot_require (r : Bool) : requiredReference false r = none := rfl

/-! ## Para 4: scope of Part II -/

/-- Para 4: paras 5 to 13 apply to proceedings in the magistrates' courts,
the County Court, the Crown Court, the High Court and the Court of Appeal.

[QA pddevolution-para15] The family court is not in the list. -/
def Court.partIIApplies : Court → Bool
  | .tribunalNoAppeal | .tribunalOther => false
  | _ => true

/-- Para 4: para 10 "also applies to the form and procedure for a reference
to the Court of Appeal by a tribunal", so it applies to every court and
tribunal that can make a reference. -/
def Court.para10Applies (c : Court) : Bool := c.partIIApplies || mustRefer c || c = .tribunalOther

/-- Para 4: a tribunal is outside paras 5 to 9 and 11 to 13 and within
para 10. The duty to order a devolution issue notice in para 7.1 is
therefore not applied to tribunals by the practice direction, although
para 5(1) of Schedule 9 to the 2006 Act places the duty on "a court or
tribunal". -/
theorem tribunal_within_para10_only (c : Court)
    (h : c = .tribunalNoAppeal ∨ c = .tribunalOther) :
    c.partIIApplies = false ∧ c.para10Applies = true := by
  rcases h with h | h <;> subst h <;> decide

/-! ## Para 10: form and procedure for references -/

/-- Para 10.3(1) and the skeleton reference in Annex 1: the contents of a
reference to another court. -/
structure Reference where
  /-- (a) the question referred. -/
  question : Bool
  /-- (b) the addresses of the parties. -/
  addresses : Bool
  /-- (c)(i) the facts, including findings of fact. -/
  facts : Bool
  /-- (c)(ii) the main issues and the parties' contentions. -/
  issues : Bool
  /-- (d) the relevant law, including the relevant provisions of the GWA. -/
  law : Bool
  /-- (e) why an answer is considered necessary to dispose of the
  proceedings. -/
  reasons : Bool
  /-- 10.3(2): all judgments already given are annexed. -/
  judgmentsAnnexed : Bool
  deriving DecidableEq, Repr

/-- Para 10.3(1)–(2): the reference is complete. In family proceedings the
addresses are not required (para 10.3(1)(b), referring to paras 15.2–15.4). -/
def Reference.complete (family : Bool) (r : Reference) : Bool :=
  r.question && (family || r.addresses) && r.facts && r.issues && r.law && r.reasons
    && r.judgmentsAnnexed

/-- A reference in family proceedings is complete without addresses. -/
theorem family_reference_needs_no_addresses :
    Reference.complete true ⟨true, false, true, true, true, true, true⟩ = true := rfl

/-- Para 10.3(4): the office to which the reference is transmitted. -/
inductive Office
  /-- (a) the Civil Appeals Office Registry. -/
  | civilAppealsOffice
  /-- (b) the Registrar of Criminal Appeals. -/
  | registrarOfCriminalAppeals
  /-- (c) the Administrative Court Office. -/
  | administrativeCourtOffice
  deriving DecidableEq, Repr

/-- Para 10.3(4): the office for each referring court and kind of
proceedings. -/
def transmitTo : Court → Kind → Option Office
  | .countyCourt, .civil => some .civilAppealsOffice
  | .highCourt, .civil => some .civilAppealsOffice
  | .crownCourt, .civil => some .civilAppealsOffice
  | .tribunalNoAppeal, _ => some .civilAppealsOffice
  | .tribunalOther, _ => some .civilAppealsOffice
  | .crownCourt, .indictment => some .registrarOfCriminalAppeals
  | .magistrates, .civil => some .administrativeCourtOffice
  | .magistrates, .summary => some .administrativeCourtOffice
  | .crownCourt, .summary => some .administrativeCourtOffice
  | _, _ => none

/-- Para 10.3(4) names an office for every reference that para 3.4 allows to
the High Court or the Court of Appeal, and for no other case. -/
theorem office_for_every_reference (c : Court) (k : Kind) (h : c ≠ .courtOfAppeal) :
    (transmitTo c k).isSome = (referTo c k).isSome := by
  cases c <;> cases k <;> simp_all [transmitTo, referTo]

/-- A reference goes to the Administrative Court Office exactly when it is a
reference to the High Court. -/
theorem administrative_court_office_iff (c : Court) (k : Kind) :
    transmitTo c k = some .administrativeCourtOffice ↔ referTo c k = some .highCourt := by
  cases c <;> cases k <;> simp [transmitTo, referTo]

/-- Para 10.3(4): the number of copies of the reference filed. Where it is
transmitted to Cardiff "an additional copy" is filed for the Cardiff
Office. -/
def copiesFiled (transmittedToCardiff : Bool) : Nat := if transmittedToCardiff then 2 else 1

/-- Para 10.3(5): a person to whom a copy of the reference is sent by first
class post when the reference is transmitted. -/
inductive CopyRecipient
  | parties
  | attorneyGeneral
  | assembly
  deriving DecidableEq, Repr

/-- Para 10.3(5): the parties, and the Attorney General and the Assembly if
not already parties. Para 7.10(2) keeps this duty where neither replied to
the devolution issue notice. -/
def copyRecipients (attorneyGeneralParty assemblyParty : Bool) : List CopyRecipient :=
  [.parties] ++ (if attorneyGeneralParty then [] else [.attorneyGeneral])
    ++ (if assemblyParty then [] else [.assembly])

/-- Para 7.10(2) with para 10.3(5): an Attorney General who did not take part
is still sent a copy of the reference. -/
theorem silent_attorney_general_gets_copy (a : Bool) :
    CopyRecipient.attorneyGeneral ∈ copyRecipients false a := by
  cases a <;> decide

/-- Para 10.3(6): each person on whom a copy is served "must within 21 days
notify the court ... and the other persons ... whether they wish to be
heard".

[QA pddevolution-para10-3-6] Modelling choice: the paragraph does not say
from when the 21 days run. It identifies the person by service ("each person
on whom a copy of the reference is served"), so the days are taken to run
from the day the copy is served on that person. On the other reading they
run from the day the copy is sent, which is the day the reference is
transmitted (para 10.3(5)); that reading is `lastDayToNotifyFromSending`. -/
abbrev wishToBeHeardInTime (cal : Calendar) (served d : Date) : Prop :=
  withinDaysAfter cal 21 served d

/-- The last day under the reading modelled. -/
def lastDayToNotify (served : Date) : Date := served + 21

theorem wishToBeHeardInTime_iff (cal : Calendar) (served d : Date) :
    wishToBeHeardInTime cal served d
      ↔ served.num ≤ d.num ∧ d.num ≤ (lastDayToNotify served).num :=
  withinDaysAfter_long cal (by decide) served d

/-- The day of service of a copy sent by first class post, where r 6.26
applies: the second day after posting if that is a business day, and
otherwise the next business day. Rule 6.26 is a rule of the CPR; the
practice direction has no rule of its own for the day of service in
criminal proceedings or before a tribunal. -/
def copyDeemedServed (cal : Calendar) (posted : Date) : Option Date :=
  deemedServiceOther cal .firstClassPost (Instant.at posted 0 0)

/-- [QA pddevolution-para10-3-6] The last day on the other reading: 21 days
after the day the copy is sent. -/
def lastDayToNotifyFromSending (sent : Date) : Date := sent + 21

/-- [QA pddevolution-para10-3-6] The two readings never give the same last
day for a copy sent by first class post: the reading modelled gives a day at
least two days later than the other reading. -/
theorem service_reading_is_later (cal : Calendar) (posted served : Date)
    (h : copyDeemedServed cal posted = some served) :
    (lastDayToNotifyFromSending posted).num + 2 ≤ (lastDayToNotify served).num := by
  have := post_deemed_two_days cal .firstClassPost (Instant.at posted 0 0) served (Or.inl rfl) h
  simp [lastDayToNotifyFromSending, lastDayToNotify, Instant.at] at *
  omega

/-! ## Para 11: adjournment or stay -/

/-- Para 11: if a reference is made the court adjourns or stays the
proceedings in which the issue arose, "unless it otherwise orders". -/
def stayedOnReference (otherwiseOrdered : Bool) : Bool := !otherwiseOrdered

/-! ## Dated example -/

/-- A reference is transmitted, and copies are posted, on Thursday 7 January
2027. The second day after posting is a Saturday, so a copy is deemed served
on Monday 11 January. On the reading modelled the last day to say whether a
person wishes to be heard is Monday 1 February 2027. On the other reading it
is Thursday 28 January 2027. A notification on Friday 29 January is in time
on the reading modelled and late on the other. -/
example : copyDeemedServed englandWales (ofYMD 2027 1 7) = some (ofYMD 2027 1 11) := by decide
example : (ofYMD 2027 1 7).weekday = .thursday ∧ (ofYMD 2027 1 9).weekday = .saturday
    ∧ (ofYMD 2027 1 11).weekday = .monday := by decide
example : lastDayToNotify (ofYMD 2027 1 11) = ofYMD 2027 2 1 := by decide
example : (ofYMD 2027 2 1).weekday = .monday := by decide
example : wishToBeHeardInTime englandWales (ofYMD 2027 1 11) (ofYMD 2027 2 1) := by decide
example : ¬ wishToBeHeardInTime englandWales (ofYMD 2027 1 11) (ofYMD 2027 2 2) := by decide
example : lastDayToNotifyFromSending (ofYMD 2027 1 7) = ofYMD 2027 1 28 := by decide
example : (ofYMD 2027 1 28).weekday = .thursday ∧ (ofYMD 2027 1 29).weekday = .friday := by
  decide
example : wishToBeHeardInTime englandWales (ofYMD 2027 1 11) (ofYMD 2027 1 29)
    ∧ (lastDayToNotifyFromSending (ofYMD 2027 1 7)).num < (ofYMD 2027 1 29).num := by decide

end PDDevolutionIssues
end CPR
