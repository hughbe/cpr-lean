import CPR.Part47.Main
import CPR.Part47.Provisional
import CPR.Part47.Rest

/-!
# Practice Direction 47: Procedure for detailed assessment of costs and default provisions

Supplements CPR Part 47.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part-47-procedure-for-detailed-assessment/practice-direction-46-costs-special-cases2>,
page "Updated: Wednesday, 6 April 2022", as served on 18 December 2026. The
page's heading is "PRACTICE DIRECTION 47 – PROCEDURE FOR DETAILED ASSESSMENT
OF COSTS AND DEFAULT PROVISIONS"; the URL says "practice-direction-46". The
number in the heading is used here. Practice directions are not published on
legislation.gov.uk, so the justice.gov.uk page is the only published text.
The rules it refers to are read from legislation.gov.uk (SI 1998/3132, up to
date to 11 Dec 2026 for Part 47) through `CPR/Part47`.

The practice direction is in four files, each of which type-checks on its
own:
* `CPR/PD/PD47/Main.lean` (this file): paras 1–4 and 6–12;
* `CPR/PD/PD47/Hearing.lean`: paras 13–20 (detailed assessment hearing,
  provisional assessment, certificates, legal aid and fund assessments,
  offers, appeals from authorised court officers);
* `CPR/PD/PD47/Bills.lean`: para 5 (commencement, electronic and paper
  bills, form and contents of bills, allowances for work done);
* `CPR/PD/PD47/Schedule.lean`: Schedule 2 (phases, tasks, activities and
  expenses).

`CPR/Part47` already reads two figures from this practice direction: the
£75,000 limit of para 14.1 (`Part47.provisionalAssessmentLimit`) and the £80
fixed costs of para 10.7 (`Part47.dccFixedCosts`). They are reused here.

Money is in **pence** throughout.

| Para | Subject | Status |
|------|---------|--------|
| 1.1–1.4 | When proceedings are concluded; treating them as concluded; challenging a notice of commencement | formalised (linked to `Part47.Timing`) |
| 2 | Where to apply for a stay pending appeal | formalised |
| 3.1–3.3 | Authorised court officers: £35,000 and £110,000 limits; objections | formalised (linked to `Part47.mayOrderJudicialAssessment`) |
| 4.1–4.3 | The appropriate office; London County Court hearing centres; Costs Office directions | formalised |
| 5.1–5.6 | Commencement; electronic bills; documents served; notice of commencement; relevant persons; electronic copies | formalised (`Bills.lean`) |
| 5.7–5.21 | Form and contents of bills of costs | formalised (`Bills.lean`) |
| 5.22 | Allowances for routine communications, travel, postage, copying and agency | formalised (`Bills.lean`) |
| 6.1–6.2 | Varying the commencement period; no permission to commence late | formalised |
| 7 | Application under r 47.8: 7 days' notice | formalised |
| 8.1–8.3 | Points of dispute: varying time, form, open letter | formalised |
| 9.1–9.4 | Agreed costs; consent orders; discontinuance and withdrawal | formalised (9.3 as `consentOrderMayIncludeCosts`) |
| 10.1–10.8 | Default costs certificates: request, form, legal aid, stay, enforcement, fixed costs | formalised (10.7 linked to `Part47.dccFixedCosts`) |
| 11.1–11.3 | Setting aside a default costs certificate | formalised (linked to `Part47.DefaultCostsCertificate`) |
| 12.1–12.2 | Optional reply | formalised |
| 13.1–13.14 | Detailed assessment hearing (there is no para 13.9) | formalised (`Hearing.lean`; 13.13–13.14 structural within the group) |
| 14.1–14.6 | Provisional assessment | formalised (`Hearing.lean`; 14.1 linked to `Part47.provisionalAssessmentLimit`) |
| 15 | Interim certificate on a Part 23 application | structural (`Hearing.lean`) |
| 16.1–16.12 | Completed bill and final costs certificate | formalised (`Hearing.lean`; 16.3 linked to `Part47.completedBillInTime`) |
| 17.1–17.5 | Legal aid assessments: time, request, provisional assessment | formalised (`Hearing.lean`; 17.1 linked to `Part47.fundRequestDeadline`) |
| 17.6–17.11 | Legal aid schedules at prescribed rates | formalised (`Hearing.lean`) |
| 18.1–18.9 | Assessment of costs payable out of another fund | formalised (`Hearing.lean`; 18.6 linked to `Part47.hearingAskedInTime`) |
| 19 | Offers in assessment proceedings: what they include | formalised (`Hearing.lean`) |
| 20.1–20.6 | Appeals from authorised court officers | formalised (`Hearing.lean`; linked to `Part47.acoAppealJudges`, `Part47.acoAppealMode`) |
| Schedule of Costs Precedents | Precedents A to T (the page gives this schedule no number) | structural (`Bills.lean`, `Precedent`) |
| Schedule 2 | Phases, tasks, activities and expenses | formalised (`Schedule.lean`) |

Counts: 23 formalised, 0 partial, 2 structural, 0 omitted (counting the
rows above).

## Source check

The rules cited in the practice direction (rr 2.11, 3.1, 3.7, 3.7A1, 36.5(4),
40.3, 40.4, 40.6, 44.2(8), Part 47 throughout, Parts 6 Section IV, 19, 23, 38,
41 and 52) exist on legislation.gov.uk to 14 December 2026 and say what the
practice direction says they do. r 36.5(4), cited in para 19, makes a Part 36
money offer inclusive of all interest up to the end of the relevant period.
Points in the text:

* [QA pd47-para13-9] There is no para 13.9: the paragraphs run 13.8, 13.10.
  Para 14.2(2) excepts "13.9" from the paragraphs that apply to provisional
  assessments (`Hearing.lean`, `para14_2_cites_missing_13_9`).
* [QA pd47-para10-7] Para 10.7 refers to "paragraph 1.2 of Practice Direction
  45 (Fixed Costs in Small Claims)". PD 45 is now "Tables of Fixed Costs
  (2024)" and has no numbered paragraphs (`includedFixedCosts`).
* [QA pd47-para6-2] Para 6.2 says proceedings are commenced "by service of the
  documents referred to", and refers to nothing (`commencementNeedsNoPermission`).
* [QA pd47-para17-3] Para 17.3 describes Form N253 as "annexed to this
  practice direction"; the schedule annexed lists only Precedents A to T
  (`Hearing.lean`, `provisionalNoticeForm`).
* [QA pd47-para17-9] Para 17.9 reads "If the bill of costs sets costs claimed
  against the LSC", with a word missing, and ends with two full stops
  (`Hearing.lean`, `ScheduleForm`).
* [QA pd47-para5-a4] Para 5.A4 ends with a stray closing quotation mark and
  a second full stop (`Bills.lean`).
* [QA pd47-para5-1b] Para 5.1B refers to "Electronic Working (see Practice
  Direction 51O)". The rules index marks PD 51O "Omitted" and lists PD 5C
  (CE-File electronic filing and case management system) in force from
  1 October 2025 (`Bills.lean`).
* [QA pd47-para5-9] Para 5.9 says Precedents B and C show bills where costs
  are claimed against the LSC only. In the schedule, B is the bill for an
  additional liability only, and D is the form with "separate parts for
  costs payable by the LSC only" (`Bills.lean`).
* [QA pd47-contents] The contents table gives the heading before para 10.7 as
  "Fixed costs on the issue of a detailed costs certificate"; the body heading
  and para 10.7 concern a default costs certificate.
* [QA pd47-schedule2-phase14] Schedule 2 names phase 14 "Costs Management
  Conference" in the table of phases and "Costs Management Hearing" in the
  table of tasks (`Schedule.lean`).
* [QA pd47-justice-url] The page's URL says "practice-direction-46-costs-
  special-cases2", and para 5.A1 prints that URL as the address of the
  online version.
* [QA pd47-justice-precedent-j] The schedule of precedents on the page names
  Precedent J "Solicitors Act 19 ,74" (`Bills.lean`).
* [QA pd47-para14-2-r47-21] Para 14.2(1) applies r 47.21, the right to appeal
  from an authorised court officer, to provisional assessments, without
  r 47.3 or rr 47.22 to 47.24 (`Hearing.lean`, `para14_2_keeps_r47_21_alone`).
* [QA pd47-para17-4] Para 17.4 reads "the provisions of Part 23 applies"
  (`Hearing.lean`).
* [QA pd47-para13-2-l] Para 13.2(l) reads "under arrangement made", where
  paras 5.8(4) and 17.6 read "arrangements" (`Hearing.lean`).
* [QA pd47-punctuation] Paras 5.8(1), 5.11(2), 5.12(7), 5.13(1) and (3),
  13.2(b), 13.12(iv) and (v) and 18.7 have slips of punctuation
  (`Hearing.lean`).

r 2.8 applies to periods in a practice direction (r 2.8(1)(b)). The periods
in this practice direction are all more than 5 days, so every day counts and
the `_long` lemmas of `CPR.Part02.Time` give them as calendar dates.
-/

namespace CPR
namespace PD47

open Date Part02

/-! ## Para 1: time when assessment may be carried out (r 47.1) -/

/-- Para 1.1–1.2: the facts that decide whether proceedings are concluded
for r 47.1. -/
structure Conclusion where
  /-- 1.1: the court has finally determined the matters in issue in the claim. -/
  finallyDetermined : Bool
  /-- 1.1: the court has made an award of provisional damages under Part 41. -/
  provisionalDamagesAwarded : Bool
  /-- 1.1: an appeal is pending. This does not affect whether the proceedings
  are concluded. -/
  appealPending : Bool
  /-- 1.2: the court has ordered that the proceedings be treated as
  concluded. -/
  orderedTreatedConcluded : Bool
  /-- 1.2: the parties have agreed in writing that they be treated as
  concluded. -/
  agreedInWritingTreatedConcluded : Bool
  deriving DecidableEq, Repr

/-- Paras 1.1–1.2: the proceedings are concluded, or treated as concluded. -/
def Conclusion.concluded (c : Conclusion) : Bool :=
  c.finallyDetermined || c.provisionalDamagesAwarded || c.orderedTreatedConcluded
    || c.agreedInWritingTreatedConcluded

/-- The r 47.1 timing facts, with "concluded" read as para 1.1–1.2 define it. -/
def Conclusion.timing (c : Conclusion) (immediateAssessmentOrdered : Bool) : Part47.Timing :=
  ⟨c.concluded, immediateAssessmentOrdered⟩

/-- Para 1.1: a pending appeal does not stop the proceedings being concluded,
so costs may then be assessed under r 47.1. -/
theorem appeal_does_not_prevent (c : Conclusion) (h : c.finallyDetermined = true) :
    (c.timing false).mayAssess := by
  simp [Conclusion.timing, Part47.Timing.mayAssess, Conclusion.concluded, h]

/-- Para 1.3: the orders the court may make on an application to decide
whether the party who served a notice of commencement may commence. The
list is not exhaustive ("include"). -/
inductive EntitlementOrder
  /-- The detailed assessment proceedings continue. -/
  | allowContinue
  /-- The notice of commencement is set aside. -/
  | setAsideNotice
  /-- Any other order. -/
  | other
  deriving DecidableEq, Repr

/-- Para 1.3: a party served with a notice of commencement may apply to decide
whether the party who served it was entitled to commence. -/
def mayChallengeEntitlement (servedWithNotice : Bool) : Bool := servedWithNotice

/-- Para 1.4: a costs judge or District Judge may allow detailed assessment
proceedings to be commenced, although the proceedings continue, where there
is no realistic prospect of the claim continuing. -/
def mayAllowEarlyCommencement (byCostsJudgeOrDJ noRealisticProspect : Bool) : Bool :=
  byCostsJudgeOrDJ && noRealisticProspect

/-! ## Para 2: stay pending appeal (r 47.2) -/

/-- Para 2: the courts to which an application to stay the detailed
assessment pending an appeal may be made. -/
inductive StayCourt
  /-- The court whose order is being appealed. -/
  | courtBelow
  /-- The court which will hear the appeal. -/
  | appealCourt
  /-- Any other court. -/
  | other
  deriving DecidableEq, Repr

def StayCourt.permitted : StayCourt → Bool
  | .other => false
  | _ => true

/-- r 47.2 with para 2: the appeal alone stays nothing; a stay needs an
order from one of the two courts. -/
def stayInForce (appealPending : Bool) (orderFrom : Option StayCourt) : Part47.PendingAppeal :=
  ⟨appealPending, orderFrom.any StayCourt.permitted⟩

theorem no_order_no_stay : ¬ (stayInForce true none).assessmentStayed := by decide

/-! ## Para 3: authorised court officers (r 47.3) -/

/-- Para 3.1: the grades of authorised court officer. -/
inductive OfficerGrade
  /-- Senior executive officers, or their equivalent. -/
  | seniorExecutive
  /-- Principal officers. -/
  | principal
  deriving DecidableEq, Repr

/-- Para 3.1: the most a grade may deal with, measured by base costs
excluding VAT (pence): £35,000 and £110,000. -/
def OfficerGrade.limit : OfficerGrade → Nat
  | .seniorExecutive => 3500000
  | .principal => 11000000

/-- Para 3.1: an authorised court officer in the Costs Office or the
Principal Registry of the Family Division of grade `g` may deal with a claim
whose base costs excluding VAT are `baseExVat`. "Do not exceed" includes the
limit itself. -/
def OfficerGrade.mayDeal (g : OfficerGrade) (baseExVat : Nat) : Bool :=
  decide (baseExVat ≤ g.limit)

/-- A bill a senior executive officer may deal with can also be dealt with
by a principal officer. -/
theorem principal_covers_seo (n : Nat) (h : OfficerGrade.seniorExecutive.mayDeal n = true) :
    OfficerGrade.principal.mayDeal n = true := by
  have h1 : n ≤ 3500000 := of_decide_eq_true h
  exact decide_eq_true (show n ≤ 11000000 by omega)

example : OfficerGrade.seniorExecutive.mayDeal 3500000 = true := by decide
example : OfficerGrade.seniorExecutive.mayDeal 3500001 = false := by decide
example : OfficerGrade.principal.mayDeal 11000000 = true := by decide

/-- Para 3.1 with r 47.3(1): an authorised court officer may exercise a power
on an assessment only if the rule gives it the power and the bill is within
its grade's limit. -/
def officerMayExercise (g : OfficerGrade) (baseExVat : Nat) (p : Part47.Power) : Bool :=
  Part47.Assessor.authorisedCourtOfficer.hasPower p && g.mayDeal baseExVat

/-- Para 3.2: where the receiving party, the paying party and every other
party who has served points of dispute agree that the assessment should not
be made by an authorised court officer, the court lists the hearing before a
costs judge or District Judge without an application. -/
def listedBeforeJudgeByAgreement (receivingAgrees payingAgrees othersWithPointsAgree : Bool) : Bool :=
  receivingAgrees && payingAgrees && othersWithPointsAgree

/-- Para 3.3: in any other case an objecting party applies under Part 23,
giving reasons, and the court may then order assessment by a judge under
r 47.3(2). -/
abbrev objectionProperlyMade (part23Application reasonsGiven : Bool) (to : Part47.Assessor) : Prop :=
  part23Application = true ∧ reasonsGiven = true ∧ Part47.mayOrderJudicialAssessment true to

/-! ## Para 4: venue (r 47.4) -/

/-- Para 4.1: where the right to assessment comes from. -/
inductive Origin
  /-- (a) a case dealt with in a district registry or County Court hearing
  centre (when the order was made, or the event occurred, or after transfer). -/
  | courtCase (inDistrictRegistryOrHearingCentre : Bool)
  /-- (b) an order of a tribunal, person or other body. -/
  | tribunalOrder
  /-- (c) all other cases, including Court of Appeal cases. -/
  | other
  deriving DecidableEq, Repr

/-- The kinds of office para 4.1 names. -/
inductive Office
  /-- The district registry or County Court hearing centre dealing with the
  case. -/
  | caseRegistryOrHearingCentre
  /-- A County Court hearing centre. -/
  | countyCourtHearingCentre
  /-- The Costs Office (Senior Courts Costs Office). -/
  | costsOffice
  deriving DecidableEq, Repr

/-- Para 4.1: the appropriate office for r 47.4(1). -/
def appropriateOffice : Origin → Office
  | .courtCase true => .caseRegistryOrHearingCentre
  | .courtCase false => .costsOffice
  | .tribunalOrder => .countyCourtHearingCentre
  | .other => .costsOffice

/-- Para 4.1(c): Court of Appeal cases go to the Costs Office. -/
example : appropriateOffice .other = .costsOffice := rfl

/-- Para 4.2(1): the London County Court hearing centres. -/
inductive LondonCentre
  | barnet | brentford | bromley | centralLondon | clerkenwellAndShoreditch | croydon
  | edmonton | ilford | kingston | mayorsAndCityOfLondon | romford | uxbridge
  | wandsworth | willesden
  deriving DecidableEq, Repr

def LondonCentre.all : List LondonCentre :=
  [.barnet, .brentford, .bromley, .centralLondon, .clerkenwellAndShoreditch, .croydon,
    .edmonton, .ilford, .kingston, .mayorsAndCityOfLondon, .romford, .uxbridge,
    .wandsworth, .willesden]

/-- Para 4.2(1) names fourteen hearing centres. -/
theorem fourteen_centres : LondonCentre.all.length = 14 := rfl

/-- The steps para 4.2(2) allocates. -/
inductive Step
  /-- (a) requesting a detailed assessment hearing, and every other step. -/
  | hearingRequestOrOther
  /-- (b) issuing a default costs certificate. -/
  | issueDCC
  /-- (b) issuing and hearing an application to set aside a default costs
  certificate. -/
  | setAsideDCC
  deriving DecidableEq, Repr

/-- Para 4.2(2)(a)–(b): where the appropriate office is one of the London
centres, the Costs Office is treated as the appropriate office except for
default costs certificates and applications to set them aside, which stay
with the hearing centre. -/
def londonVenue : Step → Office
  | .hearingRequestOrOther => .costsOffice
  | .issueDCC => .countyCourtHearingCentre
  | .setAsideDCC => .countyCourtHearingCentre

/-- Para 4.2(2)(c): where an appeal from a costs judge goes in a London case. -/
inductive LondonAppeal
  /-- The Designated Civil Judge for the London Group of County Court hearing
  centres, or a judge that judge nominates. -/
  | designatedCivilJudge
  /-- The High Court route, where an order under r 47.4(2) makes the Costs
  Office as part of the High Court the appropriate office. -/
  | highCourt
  deriving DecidableEq, Repr

/-- Para 4.2(2)(c): an appeal from a costs judge lies to the Designated Civil
Judge, or a judge that judge nominates, unless an order under r 47.4(2) makes
the Costs Office as part of the High Court the appropriate office.

Modelling choice: the paragraph does not say where the appeal lies when such
an order has been made. The model sends it by the High Court route. -/
def londonAppealTo (r47_4_2Order : Bool) : LondonAppeal :=
  if r47_4_2Order then .highCourt else .designatedCivilJudge

/-- Para 4.3(2): the matters to which the court has regard before directing
assessment at the Costs Office when it is not already the appropriate
office. -/
structure CostsOfficeFactors where
  /-- The size of the bill (pence). -/
  billSize : Nat
  /-- The difficulty of the issues. -/
  difficulty : String
  /-- The likely length of the hearing (hours). -/
  likelyHours : Nat
  /-- The cost to the parties (pence). -/
  costToParties : Nat
  /-- Any other relevant matter. -/
  other : List String
  deriving DecidableEq, Repr

/-- Para 4.3(1): a direction under r 47.4(2) or (3) may be given on
application or on the court's own initiative; r 47.4 decides which court may
give which direction. -/
def mayGiveVenueDirection (court : Part47.CourtLevel) (v : Part47.Venue) (_onApplication : Bool) :
    Bool :=
  Part47.mayDirectVenue court v

/-! ## Para 6: period for commencing (r 47.7) -/

/-- Para 6.1: the r 47.7 period may be varied by agreement (r 2.11). -/
theorem r47_7_variable_by_agreement :
    (Part02.TimeLimit.mk (.rule "47.7") false false).variableByAgreement = true := by decide

/-- Para 6.2: permission is not needed to commence detailed assessment
proceedings out of time; r 47.8 sanctions delay instead.

[QA pd47-para6-2] Para 6.2 says proceedings are commenced "by service of the
documents referred to" and names no paragraph. The documents are those in
para 5.2 and r 47.6(1) (`Part47.NoticeOfCommencement.commences`). -/
def commencementNeedsNoPermission : Bool := true

/-- Under r 47.6(1) commencement turns on service of the documents, and the
date of service is not one of its conditions. After a judgment on 15 January
2024 the r 47.7 period ends on 15 April 2024. A notice of commencement served
with the bill on 1 August 2024 is out of time and still commences the
proceedings (para 6.2). -/
example :
    ¬ (Part47.Timetable.mk (.judgment (Date.ofYMD 2024 1 15) none) none).commencedInTime
        (Date.ofYMD 2024 8 1)
    ∧ (Part47.NoticeOfCommencement.mk true true false false true).commences := by decide

/-! ## Para 7: application for a sanction for delay (r 47.8) -/

/-- Para 7: an application under r 47.8 is made in writing, issued in the
appropriate office and served at least 7 days before the hearing. -/
abbrev r47_8NoticeInTime (cal : Calendar) (hearing served : Date) : Prop :=
  atLeastDaysBefore cal 7 hearing served

theorem r47_8NoticeInTime_iff (cal : Calendar) (h s : Date) :
    r47_8NoticeInTime cal h s ↔ s.num + 8 ≤ h.num :=
  atLeastDaysBefore_long cal (by decide) h s

/-! ## Para 8: points of dispute (r 47.9) -/

/-- Para 8.1: the r 47.9(2) period may be varied by agreement (r 2.11). -/
theorem r47_9_variable_by_agreement :
    (Part02.TimeLimit.mk (.rule "47.9") false false).variableByAgreement = true := by decide

/-- Paras 8.2–8.3: points of dispute and the paying party's open letter. -/
structure PointsOfDispute where
  /-- 8.2: short and to the point. -/
  short : Bool
  /-- 8.2: follow Precedent G so far as practicable. -/
  followsPrecedentG : Bool
  /-- 8.2(a): general points or matters of principle needing decision first. -/
  generalPointsIdentified : Bool
  /-- 8.2(b): specific points, with the nature and grounds of dispute. -/
  specificPointsIdentified : Bool
  /-- 8.2: a point made once is not repeated; item numbers are given instead. -/
  noRepetition : Bool
  /-- 8.3: an open letter accompanies them stating what sum, if any, the
  paying party offers in settlement of the total costs (pence; `some 0` for
  nothing). -/
  openLetterOffer : Option Nat
  deriving DecidableEq, Repr

def PointsOfDispute.complies (p : PointsOfDispute) : Bool :=
  p.short && p.followsPrecedentG && p.generalPointsIdentified && p.specificPointsIdentified
    && p.noRepetition && p.openLetterOffer.isSome

/-- Para 8.3: points of dispute without an open letter never comply, even if
the paying party offers nothing. -/
theorem needs_open_letter (p : PointsOfDispute) (h : p.openLetterOffer = none) :
    p.complies = false := by
  simp [PointsOfDispute.complies, h]

/-! ## Para 9: agreed costs and discontinuance (r 47.10) -/

/-- Paras 9.1–9.2: how a certificate in agreed terms is obtained. -/
inductive AgreedRoute
  /-- 9.1: both parties apply by consent under r 40.6; a court officer may
  deal with it. -/
  | consentApplication
  /-- 9.2: the paying party will neither pay nor join in; the receiving party
  applies under Part 23. -/
  | part23Application
  deriving DecidableEq, Repr

def agreedRoute (payingPartyJoins : Bool) : AgreedRoute :=
  if payingPartyJoins then .consentApplication else .part23Application

/-- Para 9.3: r 47.10 does not prevent parties who seek a judgment or order by
consent from including in the draft a term that one party pays another a
specified sum in respect of costs. -/
def consentOrderMayIncludeCosts : Bool := true

/-- Para 9.4(1)–(3): the receiving party may discontinue under Part 38;
after a hearing has been requested only with the court's permission. -/
def mayDiscontinue (hearingRequested permission : Bool) : Bool :=
  !hearingRequested || permission

/-- Para 9.4(2): after a discontinuance before a hearing is requested, the
paying party may apply for an order about the costs of the assessment. -/
def payingPartyMayApplyForCosts (hearingRequested : Bool) : Bool := !hearingRequested

/-- Para 9.4(4): a bill may be withdrawn by consent at any stage. -/
def mayWithdrawByConsent (_hearingRequested consent : Bool) : Bool := consent

theorem consent_withdrawal_after_request : mayWithdrawByConsent true true = true := rfl
theorem no_unilateral_discontinuance_after_request : mayDiscontinue true false = false := rfl

/-! ## Para 10: default costs certificates (r 47.11) -/

/-- Para 10.1: a request for a default costs certificate. -/
structure DCCRequest where
  /-- 10.1(1): in Form N254. -/
  formN254 : Bool
  /-- 10.1(1): signed by the receiving party or the legal representative. -/
  signed : Bool
  /-- 10.1(2): with a copy of the document giving the right to detailed
  assessment (para 13.3). -/
  rightDocument : Bool
  /-- 10.1(2): filed at the appropriate office. -/
  filedAtAppropriateOffice : Bool
  deriving DecidableEq, Repr

def DCCRequest.complete (r : DCCRequest) : Bool :=
  r.formN254 && r.signed && r.rightDocument && r.filedAtAppropriateOffice

/-- r 47.11(1) and para 10.1(1): the Part 47 model records whether the request
was in the practice form; para 10.1 names it and adds the other matters. -/
def DCCRequest.inPracticeForm (r : DCCRequest) : Bool := r.formN254

theorem complete_in_practice_form (r : DCCRequest) (h : r.complete = true) :
    r.inPracticeForm = true := by
  simp only [DCCRequest.complete, Bool.and_eq_true] at h
  exact h.1.1.1

/-- Para 10.2: the form of a default costs certificate. -/
def dccForm : String := "N255"

/-- Para 10.4: a default costs certificate does not affect any detailed
assessment of the same costs payable out of the Community Legal Service Fund
or by the Lord Chancellor. -/
def dccAffectsLegalAidAssessment : Bool := false

/-- Paras 10.5 and 16.11: where an application to stay enforcement of a
costs certificate may be made. -/
inductive EnforcementStayCourt
  /-- (a) a costs judge or District Judge of the issuing court office. -/
  | issuingOffice
  /-- (b) the court with general jurisdiction to enforce the certificate. -/
  | enforcingCourt
  deriving DecidableEq, Repr

/-- Paras 10.6 and 16.12: proceedings to enforce a costs certificate may not
be issued in the Costs Office. -/
def mayIssueEnforcementIn (o : Office) : Bool := o != .costsOffice

/-- Paras 10.7–10.8: the fixed costs included in a default costs certificate
(pence). Para 10.7 gives £80 plus the court fee on issue
(`Part47.dccFixedCosts`), and para 10.8 caps them at the maximum sum for
costs and court fee stated in the notice of commencement.

[QA pd47-para10-7] Para 10.7 excepts cases where "paragraph 1.2 of Practice
Direction 45 (Fixed Costs in Small Claims)" applies. PD 45 is now "Tables of
Fixed Costs (2024)" and has no paragraph 1.2. The flag `pd45Para1_2` is kept
as an input, as in `Part47.dccFixedCosts`. -/
def includedFixedCosts (courtFee : Nat) (pd45Para1_2 courtOrdersOtherwise : Bool)
    (noticeMaximum : Nat) : Option Nat :=
  (Part47.dccFixedCosts courtFee pd45Para1_2 courtOrdersOtherwise).map (min · noticeMaximum)

/-- Para 10.8: the fixed costs never exceed the sum stated in the notice. -/
theorem includedFixedCosts_le (fee max : Nat) (a b : Bool) (x : Nat)
    (h : includedFixedCosts fee a b max = some x) : x ≤ max := by
  simp only [includedFixedCosts, Part47.dccFixedCosts] at h
  split at h
  · simp at h
  · simp only [Option.map_some, Option.some.injEq] at h
    omega

/-- Where the notice states at least £80 plus the fee, the full para 10.7
sum is included. -/
theorem includedFixedCosts_full (fee max : Nat) (h : 8000 + fee ≤ max) :
    includedFixedCosts fee false false max = some (8000 + fee) := by
  simp only [includedFixedCosts, Part47.dccFixedCosts, Bool.or_false, Bool.false_eq_true,
    ite_false, Option.map_some, Option.some.injEq]
  omega

/-- Where the notice stated £100 for costs and fee and the fee is £50, the
certificate includes only £100. -/
example : includedFixedCosts 5000 false false 10000 = some 10000 := by decide

/-! ## Para 11: setting aside a default costs certificate (r 47.12) -/

/-- Para 11.1: who deals with setting aside. -/
inductive SetAsideDecider
  /-- A court officer, where the receiving party asks for it under r 47.12. -/
  | courtOfficer
  /-- A costs judge or District Judge, for any other order. -/
  | judge
  deriving DecidableEq, Repr

def setAsideDecider (atReceivingPartysRequest : Bool) : SetAsideDecider :=
  if atReceivingPartysRequest then .courtOfficer else .judge

/-- Para 11.2: an application under r 47.12(2). -/
structure SetAsideApplication where
  /-- 11.2(1): supported by evidence. -/
  evidence : Bool
  /-- 11.2(2): made promptly (a matter the court must consider). -/
  prompt : Bool
  /-- 11.2(3): the applicant shows a good reason. -/
  goodReason : Bool
  /-- 11.2(3): a copy of the bill is filed with the application. -/
  billCopy : Bool
  /-- 11.2(3): a copy of the default costs certificate is filed. -/
  certificateCopy : Bool
  /-- 11.2(3): a draft of the points of dispute is filed. -/
  draftPoints : Bool
  deriving DecidableEq, Repr

/-- Para 11.2(1) and (3): the application is supported by evidence, shows a
good reason for the court to set the certificate aside, and is filed with a
copy of the bill, a copy of the default costs certificate and a draft of the
points of dispute. Promptness (para 11.2(2)) is a matter to which the court
has regard and is not part of this test. -/
def SetAsideApplication.generalRuleMet (a : SetAsideApplication) : Bool :=
  a.evidence && a.goodReason && a.billCopy && a.certificateCopy && a.draftPoints

/-- An application meeting the general rule of para 11.2(3) shows the good
reason r 47.12(2) requires, so the court has power to set aside or vary. -/
theorem generalRule_gives_power (c : Part47.DefaultCostsCertificate) (a : SetAsideApplication)
    (h : a.generalRuleMet = true) : c.maySetAsideOrVary a.goodReason := by
  simp only [SetAsideApplication.generalRuleMet, Bool.and_eq_true] at h
  exact Or.inr h.1.1.1.2

/-- Para 11.3: a costs judge or District Judge may order a payment on
account under r 44.2(8), although another judge made the costs order. -/
def mayOrderPaymentOnAccount (isCostsJudgeOrDJ : Bool) (_madeCostsOrder : Bool) : Bool :=
  isCostsJudgeOrDJ

/-! ## Para 12: optional reply (r 47.13) -/

/-- Para 12: a reply served under r 47.13. -/
structure Reply where
  /-- 12.1: limited to points of principle and concessions. -/
  onlyPrincipleAndConcessions : Bool
  /-- 12.1: contains general denials, specific denials or standard form
  responses. -/
  containsDenials : Bool
  /-- 12.2: set out in Precedent G, where practicable. -/
  inPrecedentG : Bool
  deriving DecidableEq, Repr

def Reply.complies (r : Reply) : Bool :=
  r.onlyPrincipleAndConcessions && !r.containsDenials && r.inPrecedentG

/-! ## Dated examples -/

private abbrev ew := Calendar.englandWales
private abbrev ymd := Date.ofYMD

/-- Para 7: for a r 47.8 hearing on Friday 7 May 2027, the application must be
served by Thursday 29 April 2027, leaving the 7 clear days 30 April to 6 May. -/
example : r47_8NoticeInTime ew (ymd 2027 5 7) (ymd 2027 4 29) := by decide
example : ¬ r47_8NoticeInTime ew (ymd 2027 5 7) (ymd 2027 4 30) := by decide
example : (ymd 2027 5 7).weekday = .friday ∧ (ymd 2027 4 29).weekday = .thursday := by decide

end PD47
end CPR
