import CPR.Part27.Main

/-!
# Practice Direction 27A: Small Claims Track

Supplements CPR Part 27.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part27/pd_part27>,
page "Updated: Thursday, 6 April 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, Part 27 up to date to
17 Dec 2026).

| Para       | Subject                                                   | Status |
|------------|-----------------------------------------------------------|--------|
| 1          | Judges                                                    | structural |
| 2.1–2.5    | Case management directions; exchange of witness statements | formalised (2.5 as factors) |
| 3.1–3.2    | Representation; lay representatives                       | formalised |
| 4.1        | —                                                         | omitted (marked "OMITTED" on the page) |
| 4.2–4.3    | Hearing room; methods of proceeding                       | formalised |
| 5.1–5.5    | Recording, transcripts and reasons                        | formalised (5.2, 5.5 structural) |
| 6.1–6.2    | Non-attendance                                            | structural |
| 7.1–7.3    | Costs limits: £260, £95 a day, £750 an expert             | formalised (linked to r 27.14(2)) |
| 8.1, 8A, 8.2–8.3 | Appeals                                             | formalised |
| Appendix A | Information the court usually needs                       | formalised |
| Appendix B | Standard directions                                       | formalised (linked to r 27.4(3)) |
| Appendix C | Special directions                                        | structural |

Counts: 8 formalised, 0 partial, 3 structural, 1 omitted (para 4.1).

## Source check

The rules cited in the practice direction (rr 27.4, 27.6, 27.8, 27.9, 27.10,
27.14 and Part 52) are current on legislation.gov.uk to 17 December 2026.
The cross-references to r 27.14(2)(b), (e) and (f) in paras 7.2–7.3 match
the rule as now lettered. Points in the text:

* [QA pd27a-para7-3] The note after para 7.3 refers to "paragraph 7.4 of
  Practice Direction 26" for pre-allocation costs where an admission brings
  the amount in dispute below £10,000. PD 26 was replaced from 1 October
  2023; its para 7 is about stays for settlement and has no sub-paragraph on
  admissions. The point is now in PD 26 para 14(8). The reference to PD 46
  para 7.1(3) is correct.
* [QA pd27a-para8a] A paragraph numbered "8A" stands between paras 8.1 and
  8.2.
* [QA pd27a-para3-2] Para 3.2(2) cites "The Lay Representatives (Right of
  Audience) Order 1999". The title of S.I. 1999/1225 on legislation.gov.uk
  is "The Lay Representatives (Rights of Audience) Order 1999". The three
  cases in para 3.2(2)(a)–(c) are those of art 3(2)(a)–(c) of the Order.
* [QA pd27a-para8-1] Para 8.1 draws attention to "Practice Direction 52".
  Part 52 is supplemented by Practice Directions 52A to 52E; no practice
  direction is numbered 52.

r 2.8 applies to periods set by a practice direction (r 2.8(1)(b)). The
14 days of Appendix B para 1 is a period of more than 5 days, so every day
counts.
-/

namespace CPR
namespace PD27A

open Date Part02 Calendar Part27
open Part16 (pounds)

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-! ## Para 1: judges -/

/-- Para 1: the judges who carry out the court's functions under Part 27. -/
inductive Judge
  | districtJudge
  | circuitJudge
  | other
  deriving DecidableEq, Repr

/-- Para 1: the functions are generally carried out by a District Judge, but
a Circuit Judge may carry them out. -/
def Judge.mayAct : Judge → Bool
  | .other => false
  | _ => true

/-! ## Para 2: case management directions -/

/-- Para 2.5: the matters the court has regard to in deciding whether to
order exchange of witness statements. Each field records that the court had
regard to the matter. -/
structure WitnessStatementFactors where
  /-- (a) whether either or both parties are represented. -/
  representation : Bool
  /-- (b) the amount in dispute. -/
  amount : Bool
  /-- (c) the nature of the matters in dispute. -/
  nature : Bool
  /-- (d) whether a para 2.3 order would better deal with any need to
  clarify a party's case. -/
  para2_3Alternative : Bool
  /-- (e) access to justice without undue formality, cost or delay. -/
  accessToJustice : Bool
  deriving DecidableEq, Repr

def WitnessStatementFactors.allConsidered (f : WitnessStatementFactors) : Bool :=
  f.representation && f.amount && f.nature && f.para2_3Alternative && f.accessToJustice

/-- Para 2.2: the three appendices and what each contains. -/
inductive Appendix
  /-- A: details the court usually needs in particular types of case. -/
  | a
  /-- B: standard directions. -/
  | b
  /-- C: special directions. -/
  | c
  deriving DecidableEq, Repr

/-- Para 2.2 with r 27.4(1)(a)–(b): standard directions come from
Appendix B and special directions from Appendix C. -/
def appendixFor : AfterAllocation → Option Appendix
  | .standardDirections => some .b
  | .specialDirections => some .c
  | .specialDirectionsWithReview => some .c
  | _ => none

/-! ## Para 3: representation -/

/-- Para 3.1–3.2: who presents a party's case. -/
inductive Presenter
  /-- 3.2(1): the party in person. -/
  | self
  /-- 3.1(1): a barrister, solicitor, legal executive employed by a
  solicitor, or other person authorised under the Legal Services Act 2007
  to act as litigator or advocate. -/
  | lawyer
  /-- 3.1(2): any other person. -/
  | layRepresentative
  /-- 3.2(4): an officer or employee of a corporate party. -/
  | corporateOfficer
  deriving DecidableEq, Repr

/-- Para 3.2(2)–(3): a lay representative's right of audience under the Lay
Representatives (Rights of Audience) Order 1999 (S.I. 1999/1225, art 3(2))
does not extend to a hearing the client does not attend, to any stage after
judgment, or to an appeal; the court may still hear the representative in
its general discretion.

[QA pd27a-para3-2] Para 3.2(2) gives the title as "(Right of Audience)". -/
def layRepresentativeHeard (clientAttends afterJudgment appeal courtAllows : Bool) : Bool :=
  courtAllows || (clientAttends && !afterJudgment && !appeal)

/-- Para 3.2(2)(a)–(3): without the court's leave, a lay representative cannot
be heard if the client is absent. -/
theorem absent_client_needs_leave (j a : Bool) :
    layRepresentativeHeard false j a false = false := by
  cases j <;> cases a <;> rfl

/-- Para 3.2(1), (4): who may present a party's case at a hearing. -/
def mayPresent (corporateParty : Bool) : Presenter → Bool
  | .corporateOfficer => corporateParty
  | _ => true

/-! ## Para 4: the hearing -/

/-- Para 4.3: the methods the judge may use under r 27.8. -/
inductive Method
  /-- (1) question any witness first. -/
  | questionWitnessFirst
  /-- (2) question all or any witnesses before others ask questions. -/
  | questionAllFirst
  /-- (3) refuse cross-examination until all evidence in chief is given. -/
  | deferCrossExamination
  /-- (4) limit cross-examination by time, subject or issue, or both. -/
  | limitCrossExamination
  deriving DecidableEq, Repr

/-- Para 4.2: where a hearing at the court takes place. -/
inductive Room
  | judgesRoom
  | courtroom
  deriving DecidableEq, Repr

/-! ## Para 5: recording and reasons -/

/-- Para 5.4: the judge prepares a note of reasons, and the court sends a copy
to each party, where the case is decided without a hearing (r 27.10) or a
party who gave notice under r 27.9(1) does not attend. -/
def noteOfReasonsRequired (withoutHearing absentWithNotice : Bool) : Bool :=
  withoutHearing || absentWithNotice

/-- Para 5.3(2): when reasons are given. -/
inductive ReasonsTiming
  /-- Normally orally at the hearing. -/
  | oralAtHearing
  /-- Later, orally or in writing. -/
  | later (written : Bool)
  deriving DecidableEq, Repr

/-! ## Para 7: costs -/

/-- Paras 7.2–7.3: the sums r 27.14(2)(b), (e) and (f) refer to, as held in
the Part 27 model (`Part27.pd27A`): £260 for legal advice on an injunction
or specific performance claim, £95 a day for each person for loss of
earnings or leave, and £750 for each expert. -/
theorem limits :
    pd27A.injunctionAdvice = pounds 260 ∧ pd27A.lossOfEarningsPerDay = pounds 95 ∧
      pd27A.expertFee = pounds 750 := ⟨rfl, rfl, rfl⟩

/-- Para 7.3(1): the most recoverable for loss of earnings or leave, given
the number of days each person attended. -/
def lossOfEarningsCap (daysPerPerson : List Nat) : Nat :=
  total (daysPerPerson.map (· * pd27A.lossOfEarningsPerDay))

/-- Where a party and one witness each attend a two-day hearing, at most
£380 is recoverable. -/
example : lossOfEarningsCap [2, 2] = pounds 380 := by decide

/-- Para 7.3(2): two experts each charging £900 yield at most £1,500. -/
example : total ([pounds 900, pounds 900].map (min · pd27A.expertFee)) = pounds 1500 := by decide

/-- The note after para 7.3: where an admission brings the amount in dispute
below £10,000, pre-allocation costs are dealt with by PD 46 para 7.1(3).

[QA pd27a-para7-3] The note also cites "paragraph 7.4 of Practice
Direction 26"; the corresponding provision is now PD 26 para 14(8). -/
def preAllocationCostsSources : List String :=
  ["Practice Direction 26, paragraph 14(8)", "Practice Direction 46, paragraph 7.1(3)"]

/-! ## Para 8: appeals -/

/-- Para 8A: an appellant's notice in a small claim is in Form N164.

[QA pd27a-para8a] The paragraph is numbered "8A" and printed between
paras 8.1 and 8.2. -/
def appellantsNoticeForm : String := "N164"

/-- Para 8.2: how the claim was dealt with, as it affects the appellant. -/
inductive Disposal
  /-- (1) without a hearing under r 27.10. -/
  | withoutHearing
  /-- (2) in the appellant's absence after the appellant's r 27.9 notice. -/
  | absentOnNotice
  /-- Any other way. -/
  | other
  deriving DecidableEq, Repr

/-- Para 8.2: where permission to appeal must be sought. -/
inductive PermissionVenue
  /-- From the appeal court. -/
  | appealCourt
  /-- From the lower court or the appeal court (Part 52). -/
  | eitherCourt
  deriving DecidableEq, Repr

def permissionVenue : Disposal → PermissionVenue
  | .withoutHearing | .absentOnNotice => .appealCourt
  | .other => .eitherCourt

/-! ## Appendix A: information the court usually needs -/

/-- Appendix A: road accident cases (where available). -/
structure RoadAccident where
  witnessStatements : Bool
  repairInvoicesEstimates : Bool
  carHireAgreementsInvoices : Bool
  policeReport : Bool
  sketchPlan : Bool
  photographs : Bool
  deriving DecidableEq, Repr

def RoadAccident.complete (r : RoadAccident) : Bool :=
  r.witnessStatements && r.repairInvoicesEstimates && r.carHireAgreementsInvoices &&
    r.policeReport && r.sketchPlan && r.photographs

/-- Appendix A: building disputes, repairs, goods sold and similar
contractual claims (where available). -/
structure Building where
  contract : Bool
  photographs : Bool
  plans : Bool
  worksComplainedOf : Bool
  outstandingWorks : Bool
  defectEstimates : Bool
  invoices : Bool
  completionEstimates : Bool
  valuation : Bool
  deriving DecidableEq, Repr

def Building.complete (b : Building) : Bool :=
  b.contract && b.photographs && b.plans && b.worksComplainedOf && b.outstandingWorks &&
    b.defectEstimates && b.invoices && b.completionEstimates && b.valuation

/-- Appendix A: landlord and tenant, and landlord and contract-holder,
claims (where available). -/
structure Landlord where
  rentCalculation : Bool
  depositBreachDetails : Bool
  deriving DecidableEq, Repr

def Landlord.complete (l : Landlord) : Bool := l.rentCalculation && l.depositBreachDetails

/-- Appendix A: breach of duty cases. These details are not qualified by
"where available". -/
structure BreachOfDuty where
  whatWasDone : Bool
  whyDefendantsFault : Bool
  damageCaused : Bool
  lossesAndCalculation : Bool
  defendantsResponse : Bool
  deriving DecidableEq, Repr

def BreachOfDuty.complete (b : BreachOfDuty) : Bool :=
  b.whatWasDone && b.whyDefendantsFault && b.damageCaused && b.lossesAndCalculation &&
    b.defendantsResponse

/-! ## Appendix B: standard directions -/

/-- Appendix B paras 1–5: compliance with the standard directions. -/
structure StandardDirections where
  /-- 1: date by which each party delivered copies of its documents to every
  other party and the court office. -/
  documentsDelivered : Option Date
  /-- 2: original documents brought to the hearing. -/
  originalsBrought : Bool
  /-- 4: the court was told at once of any settlement (true if there was no
  settlement). -/
  settlementNotified : Bool
  /-- 5: no expert report relied on without prior permission. -/
  expertPermissionObtained : Bool
  deriving DecidableEq, Repr

/-- Appendix B para 1, in its default form "[14 days before the hearing]".
This is the r 27.4(3)(a)(i) standard direction (`Part27.documentsInTime`). -/
abbrev documentsInTime (cal : Calendar) (hearing : Date) (d : StandardDirections) : Prop :=
  ∃ x, d.documentsDelivered = some x ∧ Part27.documentsInTime cal hearing x

/-- Appendix B paras 1, 2, 4 and 5 are met. -/
abbrev StandardDirections.complied (cal : Calendar) (hearing : Date) (d : StandardDirections) :
    Prop :=
  documentsInTime cal hearing d ∧ d.originalsBrought = true ∧ d.settlementNotified = true ∧
    d.expertPermissionObtained = true

/-- Appendix B para 5 is r 27.5: an expert report may be relied on only with
permission. -/
theorem expert_needs_permission (cal : Calendar) (h : Date) (d : StandardDirections)
    (hc : d.complied cal h) : expertEvidenceAdmissible d.expertPermissionObtained :=
  hc.2.2.2

/-- For a hearing on Monday 7 June 2027, documents delivered on Sunday
23 May are in time (14 clear days); on Monday 24 May they are late. -/
example : ((ymd 2027 6 7).weekday, (ymd 2027 5 23).weekday, (ymd 2027 5 24).weekday)
    = (.monday, .sunday, .monday) := by decide
example : documentsInTime ew (ymd 2027 6 7) ⟨some (ymd 2027 5 23), true, true, true⟩ := by
  decide
example : ¬ documentsInTime ew (ymd 2027 6 7) ⟨some (ymd 2027 5 24), true, true, true⟩ := by
  decide

/-! ## Appendix C: special directions (structural) -/

/-- Appendix C: the kinds of special direction set out. -/
inductive SpecialDirection
  | clarifyCase
  | inspection
  | hearingElsewhere
  | bringItemToCourt
  | signedWitnessStatements
  | evidenceMayBeIgnored
  | unlessOrder
  | singleJointExpert
  | video
  deriving DecidableEq, Repr

/-- Appendix C: a single joint expert's fee is subject to the £750 limit of
para 7.3(2). -/
theorem joint_expert_limit : pd27A.expertFee = pounds 750 := rfl

end PD27A
end CPR
