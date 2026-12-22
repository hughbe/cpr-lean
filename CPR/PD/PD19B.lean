import CPR.Part19.DerivativeAndGroup
import CPR.Part46.Main
import CPR.Basic.Track

/-!
# Practice Direction 19B: Group Litigation

Supplements Section III of CPR Part 19 (rr 19.21–19.26).

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part19/pd_part19b>,
page "Updated: Thursday, 6 April 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026),
through `CPR/Part19/DerivativeAndGroup.lean`. r 19.22(1) refers to this
practice direction for the procedure for applying for a GLO where the
multiple parties are claimants.

| Para      | Subject                                                       | Status |
|-----------|---------------------------------------------------------------|--------|
| 1         | Scope: multiple claimants; directions where they are defendants | formalised |
| 2.1–2.3   | Preliminary steps                                             | formalised (as duties) |
| 3.1–3.4   | Application: Part 23, contents, consent (r 19.22(2)(d))       | formalised (linked to `Part19.GLO.consentOf`); 3.3 omitted on the page |
| 3.5–3.9   | The judge to whom the application is made                     | formalised |
| 4         | GLO of the court's own initiative                             | formalised |
| 5         | Contents of the GLO                                           | formalised (linked to `Part19.GLO.Contents`) |
| 6.1–6.7   | The Group Register: entry, refusal, removal, inspection       | formalised |
| 7         | Allocation to the multi-track                                 | formalised (linked to `CPR.Track`) |
| 8.1–8.2   | Managing judge                                                | structural |
| 9.1–9.2   | Claims to be started in the management court                  | formalised |
| 10        | Transfer from the High Court to a County Court management court | formalised |
| 11        | Publicising the GLO                                           | formalised |
| 12.1–12.4 | Case management                                               | structural |
| 13        | Cut-off dates                                                 | formalised (linked to `Part19.GLO.mayAddToRegister`) |
| 14.1–14.4 | Group Particulars of Claim                                    | formalised |
| 15.1–15.2 | The trial                                                     | structural |
| 16.1–16.2 | Costs: apportionment of mixed costs (r 46.6(5))               | formalised (linked to `Part46.GroupLitigation.Apportionment`) |

Counts: 14 formalised, 0 partial, 3 structural, 0 omitted (para 3.3 is
printed as "Omitted").

## Source check

Section III of Part 19 was renumbered rr 19.21–19.26 on 6 April 2023
(S.I. 2023/105 r 12). Paras 2.2 ("CPR 19.24(c)"), 6.3 ("CPR 19.21") and 16.2
("rule 46.6(5)") use the present numbers, and para 3.4 names the
consenting judges as r 19.22(2)(d) has named them since 1 October 2026.
Points in the text:

* [QA pd19b-para5] Para 5 says "CPR 19.11(2) and (3) set out rules relating
  to the contents of GLOs". Rule 19.11 now concerns applications under the
  Postal Services Act 2000; the contents of a GLO are in r 19.22(2)–(3)
  (`GLOContents`).
* [QA pd19b-para9-2] Para 9.2 refers to "an order under CPR 19.14 removing
  the case from the Register". Rule 19.14 now concerns derivative claims;
  removal from the register is r 19.25 (`RegisterRemoval`).
* [QA pd19b-para6-6] Para 6.6(1) lets a party to a claim on the group
  register request documents relating to another claim "in accordance with
  rule 5.4 as if they were a party to those proceedings". Rule 5.4 concerns
  searching a register of claims; supply of documents to a party is
  r 5.4B, which para 6.6(1) has just named (`Inspection`).
* [QA pd19b-para8-1] Para 8.1 reads "overall responsibility fo the
  management of the claims".
* [QA pd19b-para6-4] Para 6.4 ends "although the case gives rise to one or
  more of the Group issues". The defined term is "GLO issues" (r 19.21 and
  para 3.2(4)), which paras 2.1, 2.2, 6.3, 8.1, 9.1 and 10 use.
-/

namespace CPR
namespace PD19B

open Date Part02 Calendar Part19.GLO

/-! ## Para 1: scope -/

/-- Para 1 and r 19.22(1): the multiple parties may be claimants or
defendants. -/
inductive MultipleParties
  | claimants
  | defendants
  deriving DecidableEq, Repr

/-- Para 1: the practice direction's procedure applies where the multiple
parties are claimants; where they are defendants Section III applies and the
court gives directions. -/
def pdProcedureApplies : MultipleParties → Bool
  | .claimants => true
  | .defendants => false

/-! ## Paras 2–3: preliminary steps and the application -/

/-- Paras 2.1–2.3: steps before applying, which the practice direction says
"should" be taken. -/
structure Preliminaries where
  /-- 2.1: the applicant's solicitor has consulted the Law Society's Multi
  Party Action Information Service. -/
  consultedLawSociety : Bool
  /-- 2.2: the lead solicitor's role is defined in writing (where a
  Solicitors' Group is formed). -/
  leadRoleDefined : Bool
  /-- 2.3: consolidation and a representative claim under Section II of
  Part 19 have been considered. -/
  alternativesConsidered : Bool
  deriving DecidableEq, Repr

def Preliminaries.complete (p : Preliminaries) : Bool :=
  p.consultedLawSociety && p.leadRoleDefined && p.alternativesConsidered

/-- Para 3.2(1)–(5): information to be included in the application notice
or in written evidence. -/
structure ApplicationInfo where
  /-- (1) a summary of the nature of the litigation. -/
  summary : Bool
  /-- (2) the number and nature of claims already issued. -/
  claimsIssued : Bool
  /-- (3) the number of parties likely to be involved. -/
  parties : Bool
  /-- (4) the common issues of fact or law (the GLO issues). -/
  gloIssues : Bool
  /-- (5) any matters distinguishing smaller groups of claims. -/
  subgroups : Bool
  deriving DecidableEq, Repr

def ApplicationInfo.complete (i : ApplicationInfo) : Bool :=
  i.summary && i.claimsIssued && i.parties && i.gloIssues && i.subgroups

/-- Para 3.1: who may apply, and when. -/
inductive Applicant
  | claimant
  | defendant
  deriving DecidableEq, Repr

/-- Para 3.1: the application is made under Part 23. It may be made before or
after any relevant claim is issued, by a claimant or a defendant; so the
only condition is the Part 23 form. -/
def applicationOk (_by : Applicant) (_claimsIssued : Bool) (part23 : Bool) : Bool := part23

/-- Para 3.4: the documents the court sends with its request for consent. -/
structure ConsentPack where
  /-- (1) a copy of the application notice. -/
  applicationNotice : Bool
  /-- (2) a copy of any relevant written evidence. -/
  evidence : Bool
  /-- (3) a written statement of why a GLO is desirable. -/
  statement : Bool
  deriving DecidableEq, Repr

def ConsentPack.complete (p : ConsentPack) : Bool :=
  p.applicationNotice && p.evidence && p.statement

/-- Para 3.4 and r 19.22(2)(d): the judge whose consent the court seeks
depends on where the GLO is to be made. -/
def consentSought (v : Venue) : Consenter := consentOf v

/-- Para 3.4 asks for the same consent as r 19.22(2)(d): a GLO made with the
consent para 3.4 requires has the consent element of r 19.22(2). -/
theorem para3_4_meets_r19_22_2_d (c : Contents) (h : c.consentObtainedFrom = some (consentSought c.venue)) :
    c.consentObtainedFrom == some (consentOf c.venue) := by
  simp [h, consentSought]

/-- Paras 3.5–3.7: where the application is made. -/
inductive Place
  | highCourtLondon
  | highCourtOutsideLondon
  | countyCourt
  deriving DecidableEq, Repr

/-- Paras 3.5–3.7: the judge to whom the application should be made. -/
inductive ApplicationJudge
  /-- 3.5(a): the Senior Master in the King's Bench Division. -/
  | seniorMasterKBD
  /-- 3.5(b): the Chief Master of the Business and Property Division. -/
  | chiefMasterBPD
  /-- 3.5(c): the senior judge of a specialist court or list in which the
  claims are or are likely to be proceeding. -/
  | seniorSpecialistJudge
  /-- 3.6: a King's Bench Division Presiding Judge or Business and Property
  Division Supervising Judge of the Circuit of the issuing District
  Registry. -/
  | presidingOrSupervisingJudge
  /-- 3.7: the Designated Civil Judge for the area of issue. -/
  | designatedCivilJudge
  deriving DecidableEq, Repr

/-- Paras 3.5–3.7: the judges to whom the application may properly be made.
Para 3.5A lets the London judges direct that another judge determine it, and
para 3.9 lets all of them arrange for others to hear it when unavailable;
neither changes to whom the application is made. -/
def properJudges : Place → List ApplicationJudge
  | .highCourtLondon => [.seniorMasterKBD, .chiefMasterBPD, .seniorSpecialistJudge]
  | .highCourtOutsideLondon => [.presidingOrSupervisingJudge]
  | .countyCourt => [.designatedCivilJudge]

/-- Para 3.8: a County Court applicant should ask the hearing centre to refer
the notice to the judge as soon as possible after issue. -/
def referralRequested (countyCourt requested : Bool) : Bool := !countyCourt || requested

/-- Para 4: the court may make a GLO of its own initiative, subject to the
consent of para 3.4. -/
abbrev mayMakeOfOwnInitiative (consentObtained : Bool) : Prop := consentObtained = true

/-! ## Para 5: contents of the GLO -/

/-- Para 5. [QA pd19b-para5] The paragraph cites "CPR 19.11(2) and (3)"; the
contents of a GLO are those required by r 19.22(2) (`Contents.valid`), and
r 19.22(3) lists what a GLO may contain. -/
abbrev GLOContents := Contents

/-! ## Para 6: the Group Register -/

/-- Paras 6.1A–6.4: an application to enter a case on the Group Register. -/
structure EntryApplication where
  /-- 6.1A: the claim has been issued. -/
  issued : Bool
  /-- 6.2: the applicant is a party to the case. -/
  byParty : Bool
  /-- 6.3: the number of GLO issues the case gives rise to. -/
  gloIssuesRaised : Nat
  /-- 6.4: the court is satisfied the case can be conveniently managed with
  the others, and its entry would not harm their management.
  [QA pd19b-para6-4] Para 6.4 calls the issues "the Group issues"; they are
  the GLO issues counted in `gloIssuesRaised`. -/
  manageable : Bool
  deriving DecidableEq, Repr

/-- Paras 6.1A–6.4: the court may order entry. -/
def EntryApplication.mayEnter (a : EntryApplication) : Bool :=
  a.issued && a.byParty && decide (1 ≤ a.gloIssuesRaised) && a.manageable

/-- Para 6.3: a case raising no GLO issue is never entered. -/
theorem no_issue_no_entry (a : EntryApplication) (h : a.gloIssuesRaised = 0) :
    a.mayEnter = false := by
  simp [EntryApplication.mayEnter, h]

/-- Para 6.4: a case that gives rise to GLO issues may still be refused if it
cannot be conveniently managed. -/
theorem issues_not_enough : (EntryApplication.mk true true 3 false).mayEnter = false := rfl

/-- Para 6.5–6.6: who maintains the register, and how it may be inspected. -/
inductive Inspection
  /-- 6.6(1): kept by the court: rr 5.4, 5.4B and 5.4C apply.
  [QA pd19b-para6-6] Para 6.6(1) says a party may request documents relating
  to another registered claim "in accordance with rule 5.4"; the rule on
  supply of documents to a party is r 5.4B. -/
  | byCourt
  /-- 6.6(2): kept by a solicitor (normally the lead claimant solicitors,
  6.5): any person may inspect in business hours on reasonable notice, for a
  fee not exceeding the court's search fee. -/
  | bySolicitor
  deriving DecidableEq, Repr

/-- Para 6.6(2): the solicitor's fee for inspection is within the cap (in
pence). -/
def inspectionFeeOk (fee courtSearchFee : Nat) : Bool := decide (fee ≤ courtSearchFee)

/-! ## Para 7: allocation -/

/-- Para 7(1): once a GLO is made, and unless the management court directs
otherwise, every claim on the register is allocated or reallocated to the
multi-track. -/
def trackAfterGLO (before : Option Track) (managementCourtDirects : Option Track) : Track :=
  match managementCourtDirects with
  | some t => t
  | none => let _ := before; .multi

/-- Without a contrary direction, a small claim entered on the register is
on the multi-track. -/
theorem small_claim_to_multi : trackAfterGLO (some .smallClaims) none = .multi := rfl

/-- Para 7(2)–(3): what happens to existing directions and hearing dates. -/
structure Existing where
  /-- Directions given otherwise than by the management court. -/
  directionsByOtherCourt : Bool
  /-- A hearing date fixed otherwise than for the group litigation. -/
  hearingForOtherPurpose : Bool
  deriving DecidableEq, Repr

/-- Para 7(2): such directions are set aside. -/
def directionsSetAside (e : Existing) (managementCourtDirectsOtherwise : Bool) : Bool :=
  e.directionsByOtherCourt && !managementCourtDirectsOtherwise

/-- Para 7(3): such a hearing date is vacated. -/
def hearingVacated (e : Existing) (managementCourtDirectsOtherwise : Bool) : Bool :=
  e.hearingForOtherPurpose && !managementCourtDirectsOtherwise

/-! ## Para 8: managing judge -/

/-- Para 8.1: the judges who may be appointed. [QA pd19b-para8-1] -/
inductive Appointment
  /-- The managing judge, with overall responsibility for the management of
  the claims, who will generally hear the GLO issues. -/
  | managingJudge
  /-- A Master or District Judge for procedural matters. -/
  | proceduralJudge
  /-- A costs judge, who may be invited to case management hearings. -/
  | costsJudge
  deriving DecidableEq, Repr

/-! ## Paras 9–10: claims started in the management court; transfer -/

/-- Para 9.2: the consequence of starting a GLO-issue claim elsewhere after
an order under para 9.1. -/
structure WrongCourtStart where
  /-- 9.1: an order requires such claims to be started in the management
  court from a date. -/
  orderFrom : Date
  /-- The day the claim was started. -/
  started : Date
  /-- The claim was started in the management court. -/
  inManagementCourt : Bool
  deriving DecidableEq, Repr

/-- Para 9.2: a claim started elsewhere in breach of the order is still
validly started, and should be transferred to the management court and
entered on the register. -/
def WrongCourtStart.validlyStarted (_w : WrongCourtStart) : Bool := true

def WrongCourtStart.shouldTransfer (w : WrongCourtStart) : Bool :=
  decide (w.orderFrom.num ≤ w.started.num) && !w.inManagementCourt

/-- Para 9.2: what a party to the claim may then apply for.
[QA pd19b-para9-2] The paragraph says "an order under CPR 19.14 removing the
case from the Register"; removal is under r 19.25, and the power to apply
for it is `Part19.GLO.mayApplyForRemoval`. -/
inductive RegisterRemoval
  | removal
  | nonEntry
  deriving DecidableEq, Repr

/-- Para 10: where the management court is in the County Court and a claim
raising a GLO issue is proceeding in the High Court, the order transferring
it to the management court and directing its entry on the register "can
only be made in the High Court". The High Court is either Division of
`Venue`. Para 10 says nothing about any other case, so the function is
`true` there. -/
def transferOrderAllowed (managementInCountyCourt claimInHighCourt : Bool)
    (orderMadeIn : Venue) : Bool :=
  !(managementInCountyCourt && claimInHighCourt) || orderMadeIn != .countyCourt

/-- Para 10: the County Court management court cannot make the order itself;
either Division of the High Court can. -/
theorem para10_high_court_only (v : Venue) :
    transferOrderAllowed true true v = true ↔ v ≠ .countyCourt := by
  cases v <;> decide

/-! ## Para 11: publicising the GLO -/

/-- Para 11: where copies of the GLO should be sent. -/
inductive Recipient
  /-- (1) the Law Society. -/
  | lawSociety
  /-- (2)(a) the King's Bench Division address, for a GLO made there. -/
  | kbdMailbox
  /-- (2)(b) the Business and Property Division address, for a GLO made
  there. -/
  | bpdMailbox
  deriving DecidableEq, Repr

/-- Para 11: the recipients for a GLO made in each venue. Para 11 names no
address for a GLO made in the County Court other than the Law Society. -/
def recipients : Venue → List Recipient
  | .kingsBenchDivision => [.lawSociety, .kbdMailbox]
  | .businessAndPropertyDivision => [.lawSociety, .bpdMailbox]
  | .countyCourt => [.lawSociety]

theorem law_society_always (v : Venue) : Recipient.lawSociety ∈ recipients v := by
  cases v <;> decide

/-! ## Paras 12–15: case management, cut-off dates, statements of case, trial -/

/-- Para 12.2: an application to vary the GLO is made to the management
court. -/
def variationToManagementCourt : Bool := true

/-- Para 13 and r 19.24(e): after a cut-off date, a claim may be added to the
register only with the court's permission. -/
abbrev mayAdd (cutOff : Option Date) (t : Date) (permission : Bool) : Bool :=
  mayAddToRegister cutOff t permission

/-- Para 14.1: Group Particulars of Claim. -/
structure GroupParticulars where
  /-- 14.1(1): general allegations relating to all claims. -/
  generalAllegations : Bool
  /-- 14.1(2): a schedule of individual claims; 14.3: the management court
  may direct that approved questionnaires take its place. -/
  scheduleOrQuestionnaires : Bool
  /-- 14.2: the directions say whether, and by whom, they are verified by a
  statement of truth. -/
  verificationDirected : Bool
  deriving DecidableEq, Repr

/-- Para 14.1: the usual contents. -/
def GroupParticulars.usual (g : GroupParticulars) : Bool :=
  g.generalAllegations && g.scheduleOrQuestionnaires

/-- Para 15.2: common issues and test claims are normally tried at the
management court; individual issues may be tried elsewhere. -/
inductive Issue
  | common
  | testClaim
  | individual
  deriving DecidableEq, Repr

def normallyAtManagementCourt : Issue → Bool
  | .individual => false
  | _ => true

/-! ## Para 16: costs -/

/-- Para 16.2: where the court has not directed under r 46.6(5) the
proportion of mixed costs that are common costs, the costs judge decides the
proportion at or before the start of detailed assessment. -/
inductive ProportionSetBy
  | courtUnderR46_6_5 (a : Part46.GroupLitigation.Apportionment)
  | costsJudge (a : Part46.GroupLitigation.Apportionment)

def ProportionSetBy.apportionment : ProportionSetBy → Part46.GroupLitigation.Apportionment
  | .courtUnderR46_6_5 a | .costsJudge a => a

/-- Whoever sets it, the common part never exceeds the costs of the hearing. -/
theorem common_part_bounded (p : ProportionSetBy) (costs : Nat) :
    p.apportionment.commonPart costs ≤ costs :=
  Part46.GroupLitigation.commonPart_le _ costs

/-! ## Dated examples -/

abbrev ymd := Date.ofYMD

/-- A cut-off date of 30 June 2027: a claim added on that day needs no
permission; one added on 1 July 2027 does. -/
example : mayAdd (some (ymd 2027 6 30)) (ymd 2027 6 30) false = true := by decide
example : mayAdd (some (ymd 2027 6 30)) (ymd 2027 7 1) false = false := by decide
example : mayAdd (some (ymd 2027 6 30)) (ymd 2027 7 1) true = true := by decide

/-- An order under para 9.1 from 1 March 2027: a claim started in another
court on 15 March 2027 is valid but should be transferred. -/
example : (WrongCourtStart.mk (ymd 2027 3 1) (ymd 2027 3 15) false).shouldTransfer = true := by
  decide

/-- A GLO in the Business and Property Division needs the consent of its
President, and a copy goes to the Business and Property Division address. -/
example : consentSought .businessAndPropertyDivision = .presidentBPD
    ∧ Recipient.bpdMailbox ∈ recipients .businessAndPropertyDivision := by decide

end PD19B
end CPR
