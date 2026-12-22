import CPR.Part02.Time
import CPR.Part23.Main

/-!
# Practice Direction: Directors Disqualification Proceedings – scope, service, titles and listing

Other entities (para 1.1(8)–(9)), scope and applications about compensation
(para 1.3), rights of audience (para 3), responsibility for service (paras
6.1, 14, 15.2, 16.2, 23.1 and 27.5), service on a person who is not in
England and Wales (paras 6.4, 23.2 and 27.6), the titles of documents (paras
15.3, 16.3, 18, 22 and 26), evidence on a permission application (para 19),
applications in the course of proceedings (para 21), listing outside the
Royal Courts of Justice (para 24.1(2)) and costs on an undertaking (para 25).

The module docstring of `CPR/PD/PDDirectorsDisqualification/Main.lean` has
the source, the paragraph status table and the other points in the text.
This file type-checks on its own (it imports neither `Main` nor `Procedure`)
and shares the namespace `CPR.PDDirectorsDisqualification`, using names that
those files do not use.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/disqualification_proceedings>,
page "Updated: Monday, 30 January 2017", as served on 22 December 2026.

## Source check

Sections 15A to 15C of the Company Directors Disqualification Act 1986 ("the
Act") are read on legislation.gov.uk (the Act is up to date to 17 December
2026), and so are the Compensation Orders (Disqualified Directors)
Proceedings (England and Wales) Rules 2016 (S.I. 2016/890; revised text with
no known outstanding effects). Rules 7, 8 and 10 of the Insolvent Companies
(Disqualification of Unfit Directors) Proceedings Rules 1987 are read as
made. Points in the text:

* [QA pddisqualification-para1-3-compensation] Para 1.3 applies the practice
  direction to "all proceedings brought under the Act". Sections 15A to 15C,
  inserted on 1 October 2015, provide for an application for a compensation
  order and for an application to vary or revoke a compensation undertaking.
  Parts Two to Four and Six to Nine are each addressed to other kinds of
  application, and para 32 names none of ss 15A to 15C
  (`CompensationApplication`, `PDPart.addressesCompensation`).

S.I. 2016/890 r 3(5), as substituted by S.I. 2017/369, applies "Rule 12.49
(appeals and reviews of court orders in corporate insolvency)" of the
Insolvency (England and Wales) Rules 2016. The rule of the 2016 Rules with
that heading is r 12.59.

Periods: the 3 days of r 23.7(1)(b), applied by para 21.1, are a period of
5 days or less, so r 2.8(4) applies.
-/

namespace CPR
namespace PDDirectorsDisqualification

open Date Calendar Part02

/-! ## Para 1.1(8)–(9): other entities -/

/-- Para 1.1(8)–(9): the bodies to whose directors or officers the practice
direction applies. -/
inductive Entity
  | company
  | partnership
  | limitedLiabilityPartnership
  /-- 1.1(9): another entity to which the Act applies as it applies to
  companies. -/
  | other
  deriving DecidableEq, Repr

/-- Para 1.1(8)(b): the person to whom "director" refers. For another entity
para 1.1(9) leaves the term to the legislation that applies the Act. -/
def Entity.directorTerm : Entity → Option String
  | .company => some "director"
  | .partnership => some "officer"
  | .limitedLiabilityPartnership => some "member"
  | .other => none

/-- Para 1.1(8)(c): the person to whom "shadow director" refers. The
paragraph gives a counterpart for a limited liability partnership only. -/
def Entity.shadowDirectorTerm : Entity → Option String
  | .company => some "shadow director"
  | .limitedLiabilityPartnership => some "shadow member"
  | _ => none

/-- Para 1.1(8): "in appropriate cases, the forms annexed to this practice
direction shall be varied accordingly". -/
def Entity.formsVaried : Entity → Bool
  | .partnership | .limitedLiabilityPartnership => true
  | _ => false

/-! ## Para 1.3: scope, and applications about compensation -/

/-- Para 1.3: the practice direction applies to "all proceedings brought
under the Act and/or the Disqualification Rules". -/
def inScope (underAct underDisqualificationRules : Bool) : Bool :=
  underAct || underDisqualificationRules

/-- The applications for which ss 15A to 15C of the Act provide. S.I.
2016/890 r 2(1) applies its own rules to both, r 3(1) applies the CPR "and
any relevant practice direction", and r 3(2) requires a claim form under the
Part 8 procedure. -/
inductive CompensationApplication
  /-- s 15A(1): by the Secretary of State for a compensation order. -/
  | order
  /-- s 15C(1): by a person subject to a compensation undertaking, to reduce
  the amount payable or to provide for the undertaking not to have effect. -/
  | variation
  deriving DecidableEq, Repr

/-- Both applications are brought under the Act, so para 1.3 applies the
practice direction to them. -/
theorem compensation_in_scope (_ : CompensationApplication) (underRules : Bool) :
    inScope true underRules = true := rfl

/-- The nine Parts of the practice direction. -/
inductive PDPart
  /-- Paras 1 to 3: application, multi-track, rights of audience. -/
  | one
  /-- Paras 4 to 14: disqualification applications. -/
  | two
  /-- Paras 15 and 16: applications under s 7(2) and (4). -/
  | three
  /-- Paras 17 to 20: applications for permission to act. -/
  | four
  /-- Paras 21 to 23: applications in the course of proceedings. -/
  | five
  /-- Para 24: proceedings other than in the Royal Courts of Justice. -/
  | six
  /-- Para 25: disqualification undertakings. -/
  | seven
  /-- Paras 26 to 31: applications under s 8A. -/
  | eight
  /-- Para 32: appeals. -/
  | nine
  deriving DecidableEq, Repr

/-- Whether the Part is addressed to an application under s 15A(1) or
15C(1). Parts One and Five are worded for every proceeding or application to
which the practice direction applies. Part Six is confined to "a
disqualification application or a section 8A application", Part Seven to a
disqualification undertaking, and para 32 to proceedings under the sections
it lists.

Modelling choice: each Part is taken as a whole, by its heading. Paras 6.4,
7.1 and 27.6 stand in Parts Two and Eight and are worded for "disqualification
proceedings". On the other reading those paragraphs also apply to a
compensation application, and para 7.1 then requires the annexed form of
acknowledgment of service, where r 6(2) of S.I. 2016/890 prescribes what the
acknowledgment must state.

[QA pddisqualification-para1-3-compensation] No Part provides for the claim
form, the heading, the evidence or an appeal on a compensation application. -/
def PDPart.addressesCompensation : PDPart → Bool
  | .one | .five => true
  | _ => false

/-- The Parts addressed to a compensation application are Parts One and
Five. -/
theorem compensation_parts (p : PDPart) :
    p.addressesCompensation = true ↔ p = .one ∨ p = .five := by
  cases p <;> simp [PDPart.addressesCompensation]

/-! ## Para 3: rights of audience -/

/-- Para 3.1: official receivers and deputy official receivers have a right
of audience in any proceedings to which the practice direction applies,
"including cases where a disqualification application is made by the
Secretary of State or by the official receiver at his direction"
(Disqualification Rules r 10). The right does not depend on who the claimant
is. -/
def officialReceiverHasAudience (_claimantIsSecretaryOfState : Bool) : Bool := true

/-! ## Responsibility for service (paras 6.1, 14, 15.2, 16.2, 23.1 and 27.5) -/

/-- The documents whose service the practice direction allocates. -/
inductive ServedDocument
  /-- 6.1: the claim form in a disqualification application. -/
  | claimForm
  /-- 14.1: an order, including a disqualification order. -/
  | order
  /-- 15.2: a claim form or application notice under s 7(2). -/
  | lateLeaveApplication
  /-- 16.2: a claim form or application notice under s 7(4). -/
  | informationApplication
  /-- 23.1: an application notice in disqualification proceedings. -/
  | applicationNotice
  /-- 27.5: the claim form in an application under s 8A. -/
  | section8AClaimForm
  deriving DecidableEq, Repr

/-- Who serves a document. -/
inductive Server
  | claimant
  | applicant
  /-- "the party making such application" (para 23.1). -/
  | applyingParty
  | court
  deriving DecidableEq, Repr

/-- Paras 6.1, 14.1, 15.2, 16.2, 23.1 and 27.5: the person responsible for
service. -/
def servedBy : ServedDocument → Server
  | .claimForm | .order | .section8AClaimForm => .claimant
  | .lateLeaveApplication | .informationApplication => .applicant
  | .applicationNotice => .applyingParty

/-- The court serves none of these documents. Each of paras 6.1, 15.2, 16.2,
23.1 and 27.5 says that service "will not be undertaken by the court". -/
theorem court_never_serves (d : ServedDocument) : servedBy d ≠ .court := by
  cases d <;> simp [servedBy]

/-! ## Service on a person who is not in England and Wales (paras 6.4, 23.2, 27.6) -/

/-- The paragraphs on service of a document on "any person who is not in
England and Wales". -/
inductive AbroadParagraph
  /-- 6.4: "a claim form or order of the court or other document" in any
  disqualification proceedings. -/
  | para6_4
  /-- 23.2: "any application notice or order of the court or other document"
  in any application. -/
  | para23_2
  /-- 27.6: "a claim form or other document" in any disqualification
  proceedings. -/
  | para27_6
  deriving DecidableEq, Repr

/-- Paras 6.4, 23.2 and 27.6: Section IV of Part 6 (rr 6.30 to 6.47, service
out of the jurisdiction) does not apply. -/
def AbroadParagraph.sectionIVApplies (_ : AbroadParagraph) : Bool := false

/-- What the court may order under each paragraph. -/
structure AbroadPowers where
  /-- Service "within such time and in such manner as it thinks fit". -/
  timeAndManner : Bool
  /-- "such proof of service as it thinks fit". -/
  proofOfService : Bool
  /-- "such directions as to acknowledgment of service as it thinks fit". -/
  acknowledgmentDirections : Bool
  deriving DecidableEq, Repr

/-- Paras 6.4 and 27.6 give all three powers. Para 23.2 gives the first two;
an application notice is not acknowledged. -/
def AbroadParagraph.powers : AbroadParagraph → AbroadPowers
  | .para23_2 => ⟨true, true, false⟩
  | _ => ⟨true, true, true⟩

theorem acknowledgment_directions_iff (p : AbroadParagraph) :
    p.powers.acknowledgmentDirections = true ↔ p ≠ .para23_2 := by
  cases p <;> simp [AbroadParagraph.powers]

/-! ## Titles of documents (paras 15.3, 16.3, 18, 22 and 26) -/

/-- A matter in which a document is entitled. -/
inductive TitleElement
  /-- "in the matter of the company". -/
  | company (name : String)
  /-- "in the matter of a disqualification undertaking and its date". -/
  | undertaking (date : Date)
  /-- "in the matter of the Act". -/
  | theAct
  deriving DecidableEq, Repr

/-- The documents for which a title is prescribed outside para 5.1. Each
paragraph extends to the affidavits, notices and other documents in the same
application. -/
inductive TitledDocument
  /-- 15.3: a claim form or application notice under s 7(2). -/
  | lateLeave
  /-- 16.3: a claim form or application notice under s 7(4). -/
  | information
  /-- 18.1: a claim form for permission to act. -/
  | permissionClaimForm
  /-- 18.2: an application notice for permission to act in an existing
  disqualification application. -/
  | permissionApplicationNotice
  /-- 22.1: a notice of application in the course of proceedings. -/
  | applicationInProceedings
  /-- 26.1: a claim form under s 8A. -/
  | section8A
  deriving DecidableEq, Repr

/-- Paras 15.3, 16.3 and 18.1: "entitled in the matter of the company or
companies in question and in the matter of the Act". -/
def titleByCompanies (companies : List String) : List TitleElement :=
  companies.map .company ++ [.theAct]

/-- The title each paragraph requires. `existing` is the title of the claim
form in the proceedings in which an application notice is issued (paras 18.2
and 22.1). -/
def requiredTitle (companies : List String) (undertakingDate : Date)
    (existing : List TitleElement) : TitledDocument → List TitleElement
  | .lateLeave | .information | .permissionClaimForm => titleByCompanies companies
  | .permissionApplicationNotice | .applicationInProceedings => existing
  | .section8A => [.undertaking undertakingDate, .theAct]

/-- Every prescribed title that does not follow an existing claim form ends
with the Act. -/
theorem title_names_the_act (cs : List String) (d : Date) (ex : List TitleElement)
    (t : TitledDocument) (h : t ≠ .permissionApplicationNotice ∧ t ≠ .applicationInProceedings) :
    TitleElement.theAct ∈ requiredTitle cs d ex t := by
  cases t <;> simp_all [requiredTitle, titleByCompanies]

/-- Para 26.1 does not require a document in a s 8A application to name the
company, and paras 15.3, 16.3 and 18.1 do not mention an undertaking. -/
theorem section8A_title_names_no_company (cs : List String) (d : Date)
    (ex : List TitleElement) (name : String) :
    TitleElement.company name ∉ requiredTitle cs d ex .section8A := by
  simp [requiredTitle]

/-- Para 22.1: a notice of application issued in a s 8A application takes the
title of the s 8A claim form. -/
example (cs : List String) (d : Date) :
    requiredTitle cs d (requiredTitle cs d [] .section8A) .applicationInProceedings
      = [.undertaking d, .theAct] := rfl

/-- Para 15.3: an application under s 7(2) about two companies is entitled in
the matter of each and in the matter of the Act. -/
example : requiredTitle ["A Ltd", "B Ltd"] (Date.ofYMD 2027 1 4) [] .lateLeave
    = [.company "A Ltd", .company "B Ltd", .theAct] := by decide

/-! ## Para 19: evidence on a permission application -/

/-- Para 19.1: evidence in support of an application for permission to act
"shall be by affidavit". -/
def permissionEvidenceAllowed (isAffidavit : Bool) : Bool := isAffidavit

/-! ## Para 21: applications in the course of proceedings -/

/-- Para 21.1: Part 23 applies, so an application notice must be served at
least 3 days before the court deals with it (r 23.7(1)(b)). -/
abbrev applicationNoticeInTime (cal : Calendar) (hearing served : Date) : Prop :=
  Part23.servedInTime cal none hearing served

/-- Para 21.1 with r 23.7(1)(b): an application notice for a hearing on
Monday 5 April 2027 must be served by Tuesday 30 March 2027. -/
example : applicationNoticeInTime Calendar.englandWales (Date.ofYMD 2027 4 5)
    (Date.ofYMD 2027 3 30) := by decide
example : ¬ applicationNoticeInTime Calendar.englandWales (Date.ofYMD 2027 4 5)
    (Date.ofYMD 2027 3 31) := by decide

/-! ## Para 24.1(2): listing before a judge -/

/-- A hearing for which the court allocates a date. -/
inductive ListedHearing
  | trial
  /-- "a Pre Trial Review by the trial judge". -/
  | preTrialReview
  deriving DecidableEq, Repr

/-- Para 24.1(2): where the district judge directs that the case is to be
heard by a High Court judge or an authorised circuit judge, the case is
entered in that judge's list and the court allocates a date for the trial
and, "unless the district judge directs otherwise", a date for a pre-trial
review. -/
def hearingsAllocated (districtJudgeDirectsOtherwise : Bool) : List ListedHearing :=
  [.trial] ++ (if districtJudgeDirectsOtherwise then [] else [.preTrialReview])

theorem trial_date_always_allocated (b : Bool) : ListedHearing.trial ∈ hearingsAllocated b := by
  simp [hearingsAllocated]

theorem pre_trial_review_iff (b : Bool) :
    ListedHearing.preTrialReview ∈ hearingsAllocated b ↔ b = false := by
  cases b <;> simp [hearingsAllocated]

/-! ## Para 25: costs on an undertaking -/

/-- Para 25: the facts on which the general rule about costs turns. -/
structure UndertakingCosts where
  /-- The undertaking was given after the application was commenced. -/
  afterCommencement : Bool
  /-- The claimant accepted it. -/
  accepted : Bool
  /-- 25.2: the court considers the circumstances call for another order. -/
  anotherOrderProper : Bool
  deriving DecidableEq, Repr

/-- Paras 25.1–25.2: the general rule applies, and the court will order the
defendant to pay the costs. -/
def UndertakingCosts.defendantPays (c : UndertakingCosts) : Bool :=
  c.afterCommencement && c.accepted && !c.anotherOrderProper

/-- An undertaking accepted before the application was commenced is outside
the general rule. -/
example : (UndertakingCosts.mk false true false).defendantPays = false := by decide

end PDDirectorsDisqualification
end CPR
