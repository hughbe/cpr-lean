import CPR.Part52.Main

/-!
# Practice Direction – Insolvency Proceedings, Parts Four to Six: appeals, settlement finality, remuneration

Paras 17–19 (routes of appeal, permission, filing), para 20 (the Financial
Markets and Insolvency (Settlement Finality) Regulations 1999) and para 21
(applications about the remuneration of office-holders). Source, paragraph
table and source check: `CPR/PD/PDInsolvency/Main.lean`. This file
type-checks on its own.

"Rule" means a rule of the Insolvency (England and Wales) Rules 2016
("IR 2016"); "the Act" is the Insolvency Act 1986. IR 2016 r 12.59(2) sets
the routes of appeal in corporate insolvency; s 375(2) of the Act sets them
in personal insolvency.
-/

namespace CPR
namespace PDInsolvency

/-! ## Para 17: routes of appeal -/

/-- Paras 17.2 and 17.4: the two kinds of insolvency matter. -/
inductive Matter
  /-- Personal insolvency (other than an appeal under s 263N, para 17.2(1)). -/
  | personal
  /-- Corporate insolvency under Parts 1 to 7 of the Act (para 17.4(1)). -/
  | corporate
  deriving DecidableEq, Repr

/-- The judge whose decision is appealed. -/
inductive Decider
  /-- A District Judge of the County Court. -/
  | districtJudge
  /-- A District Judge Sitting in a District Registry. -/
  | districtJudgeDR
  | recorder
  | circuitJudge
  /-- An ICC Judge at first instance. -/
  | iccFirstInstance
  /-- An ICC Judge on appeal from a District Judge. -/
  | iccOnAppeal
  | highCourtJudge
  deriving DecidableEq, Repr

/-- Where an application for permission to appeal, or an appeal, lies. -/
inductive Dest
  /-- A High Court Judge; the field says whether a deputy may hear it. -/
  | highCourtJudge (deputyAllowed : Bool)
  /-- A High Court Judge or an ICC Judge, as Schedule 10 to IR 2016
  specifies for the hearing centre; the field says whether a deputy ICC
  Judge may hear it. -/
  | bySchedule10 (deputyIccAllowed : Bool)
  /-- The Civil Division of the Court of Appeal. -/
  | courtOfAppeal
  deriving DecidableEq, Repr

/-- Paras 17.2(2)–(3) and 17.4(2)–(5): where an application for permission
to appeal lies. `none` where the paragraph gives no route.

[QA pdinsolvency-para17-recorder] Neither para 17.2(3) nor para 17.4(3)
names a Recorder, so there is no route for permission to appeal from a
Recorder, though paras 17.2(5) and 17.4(8) give the route of appeal. A
decision of a High Court Judge goes to the Court of Appeal (para 18.2). -/
def permissionLiesTo : Matter → Decider → Option Dest
  | .personal, .districtJudge => some (.highCourtJudge true)
  | .personal, .districtJudgeDR => some (.highCourtJudge false)
  | .personal, .circuitJudge => some (.highCourtJudge false)
  | .personal, .iccFirstInstance => some (.highCourtJudge false)
  | .personal, .iccOnAppeal => some (.highCourtJudge false)
  | .corporate, .districtJudge => some (.bySchedule10 false)
  | .corporate, .districtJudgeDR => some (.highCourtJudge false)
  | .corporate, .circuitJudge => some (.highCourtJudge false)
  | .corporate, .iccFirstInstance => some (.highCourtJudge false)
  | .corporate, .iccOnAppeal => some .courtOfAppeal
  | _, .highCourtJudge => some .courtOfAppeal
  | _, .recorder => none

/-- Paras 17.2(4)–(5) and 17.4(6)–(10): where an appeal lies. Para 17 gives
no route from a High Court Judge. In corporate insolvency r 12.59(2)(d)
sends a decision of a High Court Judge to the Court of Appeal. In personal
insolvency s 375(2) of the Act sends to the Court of Appeal a decision of
the single judge of the High Court made on appeal from the county court or
an Insolvency and Companies Court Judge; the subsection does not deal with
a first-instance decision of a High Court Judge. -/
def appealLiesTo : Matter → Decider → Option Dest
  | .personal, .districtJudge => some (.highCourtJudge true)
  | .personal, .districtJudgeDR => some (.highCourtJudge false)
  | .personal, .recorder => some (.highCourtJudge false)
  | .personal, .circuitJudge => some (.highCourtJudge false)
  | .personal, .iccFirstInstance => some (.highCourtJudge false)
  | .personal, .iccOnAppeal => some (.highCourtJudge false)
  | .corporate, .districtJudge => some (.bySchedule10 true)
  | .corporate, .districtJudgeDR => some (.highCourtJudge false)
  | .corporate, .recorder => some (.highCourtJudge false)
  | .corporate, .circuitJudge => some (.highCourtJudge false)
  | .corporate, .iccFirstInstance => some (.highCourtJudge false)
  | .corporate, .iccOnAppeal => some .courtOfAppeal
  | _, .highCourtJudge => some .courtOfAppeal

/-- [QA pdinsolvency-para17-recorder] An appeal from a Recorder has a route,
but an application for permission to appeal has none. -/
theorem recorder_gap (m : Matter) :
    permissionLiesTo m .recorder = none ∧ appealLiesTo m .recorder = some (.highCourtJudge false) := by
  cases m <;> exact ⟨rfl, rfl⟩

/-- The court a destination names, ignoring whether a deputy may sit. Except
for a decision of a Recorder, permission is sought from the court to which the
appeal lies (`permission_follows_appeal`). -/
def Dest.court : Dest → Nat
  | .highCourtJudge _ => 0
  | .bySchedule10 _ => 1
  | .courtOfAppeal => 2

theorem permission_follows_appeal (m : Matter) (d : Decider) (h : d ≠ .recorder) :
    (permissionLiesTo m d).map Dest.court = (appealLiesTo m d).map Dest.court := by
  cases m <;> cases d <;> simp_all [permissionLiesTo, appealLiesTo, Dest.court]

/-- Para 17.4(2) and (6): a deputy ICC Judge may hear an appeal from a
District Judge in a corporate matter, but not the application for permission
to appeal. -/
theorem deputy_icc_split :
    permissionLiesTo .corporate .districtJudge = some (.bySchedule10 false) ∧
      appealLiesTo .corporate .districtJudge = some (.bySchedule10 true) := ⟨rfl, rfl⟩

/-- The Court of Appeal hears a corporate insolvency appeal only from an ICC
Judge on appeal or from a High Court Judge. -/
theorem corporate_court_of_appeal (d : Decider)
    (h : appealLiesTo .corporate d = some .courtOfAppeal) :
    d = .iccOnAppeal ∨ d = .highCourtJudge := by
  cases d <;> simp_all [appealLiesTo]

/-- IR 2016 r 12.59(2): the routes of appeal in corporate insolvency, as the
rule states them. `none` where the rule names no route (it does not mention
Recorders). Masters (r 12.59(2)(b)(ii)) are not modelled. Every destination
allows a deputy, because r 12.59(4) ends "for the purposes of each
definition a person appointed to act as a deputy for any person holding that
office is included". -/
def rule12_59 : Decider → Option Dest
  | .districtJudge => some (.bySchedule10 true)
  | .circuitJudge => some (.highCourtJudge true)
  | .iccFirstInstance => some (.highCourtJudge true)
  | .districtJudgeDR => some (.highCourtJudge true)
  | .iccOnAppeal => some .courtOfAppeal
  | .highCourtJudge => some .courtOfAppeal
  | .recorder => none

/-- Para 17.4 follows r 12.59(2) as to the court for every decider the rule
names; the practice direction adds the exclusion of deputies and the route
from a Recorder. -/
theorem para17_4_follows_r12_59 (d : Decider) (h : d ≠ .recorder) :
    (appealLiesTo .corporate d).map Dest.court = (rule12_59 d).map Dest.court := by
  cases d <;> simp_all [appealLiesTo, rule12_59, Dest.court]

/-- [QA pdinsolvency-para17-4-deputy] Paras 17.4(7), (8) and (9) send the
appeal to a High Court Judge "but not to a Deputy", and paras 17.4(3) and
(4) say the same of the application for permission to appeal. Rule 12.59(2)(b)
sends the same appeals "to a High Court Judge", and r 12.59(4) includes a
deputy in that term. For a decision of an ICC Judge at first instance the
rule allows a deputy High Court Judge and the practice direction does
not. -/
theorem para17_4_excludes_deputies :
    appealLiesTo .corporate .iccFirstInstance = some (.highCourtJudge false) ∧
      rule12_59 .iccFirstInstance = some (.highCourtJudge true) ∧
      appealLiesTo .corporate .circuitJudge = some (.highCourtJudge false) ∧
      rule12_59 .circuitJudge = some (.highCourtJudge true) ∧
      appealLiesTo .corporate .districtJudgeDR = some (.highCourtJudge false) ∧
      rule12_59 .districtJudgeDR = some (.highCourtJudge true) :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- The Parts of the Act, for the scope of r 12.59. -/
inductive ActPart
  /-- Part A1 (moratoriums), inserted by the Corporate Insolvency and
  Governance Act 2020. -/
  | partA1
  /-- Parts 1 to 7, by number. -/
  | numbered (n : Nat)
  deriving DecidableEq, Repr

/-- Para 17.4(1): the scope the practice direction gives to r 12.59:
"Parts 1 to 7 of the Act". -/
def pdCorporateScope : ActPart → Bool
  | .partA1 => false
  | .numbered n => decide (1 ≤ n ∧ n ≤ 7)

/-- IR 2016 r 12.59(1)–(2): "Part A1 to 7 of the Act" (words substituted
from 1 October 2021 by S.I. 2021/1028).

[QA pdinsolvency-para17-4-1] Para 17.4(1) still describes the rule as
covering Parts 1 to 7, which leaves out moratorium proceedings under
Part A1. -/
def ruleCorporateScope : ActPart → Bool
  | .partA1 => true
  | .numbered n => decide (1 ≤ n ∧ n ≤ 7)

/-- The two scopes differ only on Part A1. -/
theorem scopes_agree_off_A1 (p : ActPart) (h : p ≠ .partA1) :
    pdCorporateScope p = ruleCorporateScope p := by
  cases p with
  | partA1 => exact absurd rfl h
  | numbered n => rfl

theorem partA1_outside_pd : pdCorporateScope .partA1 = false ∧ ruleCorporateScope .partA1 = true :=
  ⟨rfl, rfl⟩

/-! ## Para 17.3: appeals from adjudicators -/

/-- Para 17.3(4): what the applicant obtains from the adjudicator. -/
structure AdjudicatorRecord where
  /-- The original application reviewed by the adjudicator. -/
  originalApplication : Bool
  /-- The notice of refusal and the notice confirming it. -/
  refusalNotices : Bool
  /-- (a) the verification checks under r 10.38. -/
  verificationChecks : Bool
  /-- (b) further information provided under r 10.39(3). -/
  furtherInformation : Bool
  deriving DecidableEq, Repr

def AdjudicatorRecord.complete (r : AdjudicatorRecord) : Bool :=
  r.originalApplication && r.refusalNotices && r.verificationChecks && r.furtherInformation

/-- Para 17.3(2)–(3): an application under s 263N(5) needs no prior
permission and is treated as the first hearing. -/
def adjudicatorAppealNeedsPermission : Bool := false

/-- Para 17.3(5): the court's powers before a final decision. -/
inductive AdjudicatorAppealPower
  /-- (a) direct notice to any interested person. -/
  | directNotice
  /-- (b) permit any interested person and the petitioner to file
  evidence. -/
  | permitEvidence
  /-- (c) any case management order. -/
  | caseManagement
  deriving DecidableEq, Repr

/-! ## Para 18: permission to appeal -/

/-- Para 18.2: the appeals for which the practice direction requires the
Court of Appeal's permission. -/
def courtOfAppealPermissionRequired : Decider → Bool
  | .highCourtJudge | .iccOnAppeal => true
  | _ => false

/-- A first appeal from a High Court Judge sitting at first instance, in the
terms of Part 52. -/
def firstInstanceHCJ : Part52.Decision where
  lower := .highCourt
  to := .courtOfAppeal
  subject := .other
  divisionalCourt := false
  madeOnAppeal := false
  contempt := false
  upperTribunalRefusedPermission := false
  pdRequiresPermission := false
  enactmentRequiresPermission := false

/-- [QA pdinsolvency-para18-2] Para 18.2 requires the permission of the Court
of Appeal for an appeal from a High Court Judge. For a first appeal from a
High Court Judge at first instance, r 52.3(2)(a) allows the application to
be made to the judge at the decision hearing, and the appeal is not a
second appeal under r 52.7. -/
theorem para18_2_conflict :
    courtOfAppealPermissionRequired .highCourtJudge = true ∧
      Part52.venueAllowed firstInstanceHCJ .lowerCourtAtDecisionHearing ∧
      firstInstanceHCJ.isSecondAppeal = false := by
  refine ⟨rfl, ?_, rfl⟩
  simp [Part52.venueAllowed, firstInstanceHCJ, Part52.Decision.within1c, Part52.Decision.c1,
    Part52.Decision.c2, Part52.Decision.c3, Part52.Decision.c4]

/-- A decision of an ICC Judge on appeal, appealed to the Court of Appeal, is
a second appeal under r 52.7(1), so para 18.2 agrees with the rule there. -/
def iccOnAppealDecision : Part52.Decision where
  lower := .highCourt
  to := .courtOfAppeal
  subject := .other
  divisionalCourt := false
  madeOnAppeal := true
  contempt := false
  upperTribunalRefusedPermission := false
  pdRequiresPermission := false
  enactmentRequiresPermission := false

theorem icc_on_appeal_second_appeal : iccOnAppealDecision.isSecondAppeal = true := rfl

/-! ## Para 19: where appeals are filed -/

/-- Para 19: the filing place. -/
inductive FilingPlace
  /-- 19.1: the Royal Courts of Justice. -/
  | royalCourtsOfJustice
  /-- 19.2: the district registry where the decision was made. -/
  | sameDistrictRegistry
  /-- 19.3: the appeal centre that Schedule 10 to IR 2016 gives for the
  hearing centre. -/
  | schedule10Centre
  deriving DecidableEq, Repr

/-- Paras 19.1–19.3: where an application for permission to appeal, or an
appeal, is filed. Para 19.1 covers an ICC Judge's decision appealed to a
High Court Judge; the others are not covered (`none`). -/
def filingPlace (m : Matter) : Decider → Option FilingPlace
  | .iccFirstInstance => some .royalCourtsOfJustice
  | .iccOnAppeal => if m == .personal then some .royalCourtsOfJustice else none
  | .districtJudgeDR => some .sameDistrictRegistry
  | .districtJudge => some .schedule10Centre
  | _ => none

/-! ## Para 20: the Settlement Finality Regulations -/

/-- Para 20.1: the orders to which the practice direction says regulation
22(1) applies, for a participant in a designated system. -/
inductive FinalityOrder
  | administration
  | windingUp
  | bankruptcy
  | sequestration
  | bankInsolvency
  | bankAdministration
  | buildingSocietyInsolvency
  | buildingSocietySpecialAdministration
  | investmentBankSpecialAdministration
  deriving DecidableEq, Repr

/-- Regulation 22(1) of S.I. 1999/2979 itself names "an order for
bankruptcy, sequestration, administration or winding up in respect of a
participant in a designated system". The other orders listed in
para 20.1 come from the legislation that applies the Regulations to banks,
building societies and investment banks, and are taken from the practice
direction. -/
def FinalityOrder.inRegulation22Text : FinalityOrder → Bool
  | .administration | .windingUp | .bankruptcy | .sequestration => true
  | _ => false

/-- Para 20: the statement to be included in the petition or application. -/
structure FinalityStatement where
  /-- A statement that regulation 22(1) applies. -/
  statement : Bool
  /-- The system operator of the designated system. -/
  systemOperator : Bool
  /-- The designating authority. -/
  designatingAuthority : Bool
  /-- The email or other addresses for the court's notice. -/
  addresses : Bool
  deriving DecidableEq, Repr

def FinalityStatement.complete (s : FinalityStatement) : Bool :=
  s.statement && s.systemOperator && s.designatingAuthority && s.addresses

/-- Para 20: a petition or application complies. The statement is needed
only if the order sought is one to which regulation 22(1) applies (the
respondent is a participant in a designated system). -/
def finalityComplies (participant : Bool) (s : FinalityStatement) : Bool :=
  !participant || s.complete

/-! ## Para 21: remuneration of office-holders -/

/-- Para 21.2: the guiding principles. -/
inductive Principle
  | justification
  | benefitOfTheDoubt
  | professionalIntegrity
  | valueOfService
  | fairAndReasonable
  | proportionalityOfInformation
  | proportionalityOfRemuneration
  | professionalGuidance
  | timingOfApplication
  deriving DecidableEq, Repr

def Principle.all : List Principle :=
  [.justification, .benefitOfTheDoubt, .professionalIntegrity, .valueOfService,
    .fairAndReasonable, .proportionalityOfInformation, .proportionalityOfRemuneration,
    .professionalGuidance, .timingOfApplication]

theorem Principle.all_length : Principle.all.length = 9 := rfl

/-- Para 21.2(2): any doubt about the remuneration sought is resolved against
the office-holder. Given the amount (in pounds) that would be fixed without
the doubt and the amount with the doubt resolved against the office-holder,
the court fixes the second. -/
def resolveDoubt (doubt : Bool) (withoutDoubt resolvedAgainst : Nat) : Nat :=
  if doubt then min withoutDoubt resolvedAgainst else withoutDoubt

/-- Resolving a doubt never increases the remuneration. -/
theorem resolveDoubt_le (doubt : Bool) (a b : Nat) : resolveDoubt doubt a b ≤ a := by
  cases doubt <;> simp [resolveDoubt, Nat.min_le_left]

/-- Para 21.3: what the judge may do on a remuneration application. -/
inductive RemunerationHearing
  | summaryDetermination
  /-- Adjourn with a direction that an assessor or costs judge report. -/
  | assessorReport
  /-- Adjourn for the application to be heard by a judge with an assessor or
  costs judge. -/
  | hearingWithAssessor
  /-- Adjourn with other directions. -/
  | otherDirections
  deriving DecidableEq, Repr

/-- IR 2016 r 18.30(3): what a request to exceed the fees estimate must
specify. -/
structure FeesEstimateRequest where
  /-- (a) why the estimate has been or will be exceeded. -/
  reasons : Bool
  /-- (b) the additional work. -/
  additionalWork : Bool
  /-- (c) the hourly rates for it. -/
  rates : Bool
  /-- (d) the time it has taken or will take. -/
  time : Bool
  /-- (e) whether further approval will be needed. -/
  furtherApproval : Bool
  /-- (f) why. -/
  furtherApprovalReasons : Bool
  deriving DecidableEq, Repr

def FeesEstimateRequest.complete (r : FeesEstimateRequest) : Bool :=
  r.reasons && r.additionalWork && r.rates && r.time && r.furtherApproval
    && r.furtherApprovalReasons

/-- Para 21.4: the information and evidence on a remuneration application. -/
structure RemunerationEvidence where
  /-- 21.4.1: narrative of background, work, reasons, time and benefits. -/
  narrative : Bool
  /-- 21.4.2: details for the criteria in IR 2016 and other enactments. -/
  criteriaDetails : Bool
  /-- 21.4.3: total hours, broken down by staff member and task. -/
  hours : Bool
  /-- 21.4.4: total amount, broken down by staff member and task. -/
  amount : Bool
  /-- Whether some remuneration is sought on a basis other than time. -/
  nonTimeBasis : Bool
  /-- 21.4.4, last sentence: the same details on a time basis, for
  comparison.

  [QA pdinsolvency-para21-4-4] The sentence requires "the same details as
  are required by this paragraph 19.4.4"; para 19 has no para 19.4.4, and
  the paragraph meant is 21.4.4. -/
  timeBasisComparison : Bool
  /-- 21.4.5: the individuals engaged and their experience. -/
  individuals : Bool
  /-- 21.4.6: steps to avoid duplication and to match work to seniority. -/
  efficiencySteps : Bool
  /-- 21.4.7: rates charged and the policy behind them. -/
  rates : Bool
  /-- Whether rates increased during the period. -/
  ratesIncreased : Bool
  /-- 21.4.8: the nature, extent, reason and date of any increase. -/
  increaseExplained : Bool
  /-- 21.4.9: remuneration previously fixed or approved. -/
  previousRemuneration : Bool
  /-- Whether the application is to exceed the fees estimate. -/
  exceedsFeesEstimate : Bool
  /-- 21.4.10: the fees estimate exhibited. -/
  feesEstimateExhibited : Bool
  /-- 21.4.10: the r 18.30(3) matters. -/
  r18_30Matters : FeesEstimateRequest
  /-- 21.4.11: interested persons, consultation and their interests. -/
  interestedPersons : Bool
  /-- 21.4.12: other relevant information. -/
  otherInformation : Bool
  /-- 21.6: the evidence explains why any of the para 21.4 matters is left
  out. -/
  omissionsExplained : Bool
  deriving DecidableEq, Repr

/-- Para 21.4: every matter that applies is covered. -/
def RemunerationEvidence.allProvided (e : RemunerationEvidence) : Bool :=
  e.narrative && e.criteriaDetails && e.hours && e.amount
    && (!e.nonTimeBasis || e.timeBasisComparison) && e.individuals && e.efficiencySteps
    && e.rates && (!e.ratesIncreased || e.increaseExplained) && e.previousRemuneration
    && (!e.exceedsFeesEstimate || (e.feesEstimateExhibited && e.r18_30Matters.complete))
    && e.interestedPersons && e.otherInformation

/-- Para 21.6: the evidence may leave out para 21.4 matters if it explains
why.

[QA pdinsolvency-para12-7-1] The paragraph reads "an explanation as to why a
decision to exclude such material should be included in the witness
evidence"; the clause after "why" has no verb. -/
def RemunerationEvidence.acceptable (e : RemunerationEvidence) : Bool :=
  e.allProvided || e.omissionsExplained

/-- Para 21.5: the additional matters where some remuneration is sought on a
basis other than time properly spent. -/
structure NonTimeBasisEvidence where
  /-- (a) the reasons by reference to the basis contended for. -/
  reasons : Bool
  /-- Whether the basis is a percentage of value realised or distributed. -/
  percentageBasis : Bool
  /-- (b) how the percentage rates were chosen. -/
  percentageExplained : Bool
  /-- (c) a statement that the rates are similar to those in comparable
  appointments. -/
  similarityStatement : Bool
  /-- (d) a comparison with the other bases, including r 18.22 and
  Schedule 11 scale fees. -/
  comparison : Bool
  deriving DecidableEq, Repr

def NonTimeBasisEvidence.complete (e : NonTimeBasisEvidence) : Bool :=
  e.reasons && (!e.percentageBasis || e.percentageExplained) && e.similarityStatement
    && e.comparison

/-- Para 21.7: the documents in evidence. -/
structure RemunerationDocuments where
  /-- (a) the latest receipts and payments account. -/
  receiptsAndPayments : Bool
  /-- (b) reports to those interested in the assets for the period. -/
  reports : Bool
  /-- (c) fees estimate, anticipated expenses and other information given to
  creditors. -/
  feesEstimateEtc : Bool
  /-- (d) other schedules or documents giving the para 21.4 information. -/
  schedules : Bool
  /-- (e) evidence of consultation and communications. -/
  consultation : Bool
  deriving DecidableEq, Repr

def RemunerationDocuments.complete (d : RemunerationDocuments) : Bool :=
  d.receiptsAndPayments && d.reports && d.feesEstimateEtc && d.schedules && d.consultation

/-- Para 21.8: the court may allow payments on account subject to final
approval. -/
def paymentsOnAccountPower (remunerationApplication : Bool) : Bool := remunerationApplication

/-- Para 21.9: who bears the costs of a remuneration application, including
an assessor's. -/
inductive CostsSource
  /-- The assets under the office-holder's control. -/
  | assets
  /-- As the court orders or an enactment provides. -/
  | asOrdered
  deriving DecidableEq, Repr

def remunerationCostsSource (courtOrdersOtherwise : Bool) : CostsSource :=
  if courtOrdersOtherwise then .asOrdered else .assets

/-- An application to exceed the fees estimate without the r 18.30(3)
matters, and without an explanation, is not acceptable. -/
theorem fees_estimate_needs_r18_30 (e : RemunerationEvidence) (hx : e.exceedsFeesEstimate = true)
    (hr : e.r18_30Matters.complete = false) (ho : e.omissionsExplained = false) :
    e.acceptable = false := by
  simp [RemunerationEvidence.acceptable, RemunerationEvidence.allProvided, hx, hr, ho]

end PDInsolvency
end CPR
