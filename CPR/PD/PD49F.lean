import CPR.Part49.Main
import CPR.Part02.Time
import CPR.Part45.Protocols
import CPR.Part36.FixedCosts

/-!
# Practice Direction 49F: Pre-Action Protocol for Low Value Personal Injury Claims in Road Traffic Accidents and Low Value Personal Injury (Employers' Liability and Public Liability) Claims – Stage 3 Procedure

Supplements CPR Part 49.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part49/practice-direction-49f-pre-action-protocol-for-low-value-personal-injury-claims-in-road-traffic-accidents-and-low-value-personal-injury-employers-liability-and-public-liability-claims-stage-3-procedure>,
page "Updated: Sunday, 1 October 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para      | Subject                                                      | Status |
|-----------|--------------------------------------------------------------|--------|
| 1.1–1.2   | The Stage 3 Procedure: when it applies; the County Court     | formalised (`StageThreeCase`) |
| 2.1–2.2   | Part 8 as modified; rules disapplied                         | formalised (`part8RuleApplies`) |
| 3.1–3.5   | Definitions                                                  | formalised (3.2 linked to `Part36.ProtocolOffer`) |
| 4.1       | Part 7 claims continuing under the modified Part 8           | structural |
| 5.1–5.2   | Contents of the claim form                                   | formalised (`ClaimForm`) |
| 6.1–6.8   | Documents filed with the claim form; soft tissue reports; MIB | formalised |
| 7.1–7.3   | Evidence; transfer to Part 7                                 | formalised |
| 8.1–8.5   | Acknowledgment of service in 14 days; certificate; contents  | formalised (`aosInTime`, `Acknowledgment`) |
| 9.1       | Dismissal where the Protocol was not followed                | formalised |
| 10.1      | Withdrawal of a Protocol offer                               | formalised |
| 11.1–11.4 | Papers or hearing; 21 days' notice; certificate 5 days before | formalised (`determinationNoticeInTime`, `certificateInTime`) |
| 12.1–12.5 | Child settlements at Stage 2                                 | formalised (linked to `Part45.Protocols.r45_31`, `r45_32`) |
| 13.1–13.3 | Child settlements at Stage 3                                 | formalised |
| 14.1      | Adjournment: costs under r 45.38                             | formalised (linked to `Part45.Protocols.r45_38Extra`) |
| 15.1      | No application to set aside a paper determination            | formalised |
| 16.1–16.7 | Limitation: claim and stay                                   | formalised (`provisionsInForce`) |
| 17.1      | No allocation; Parts 26 to 29 disapplied                     | formalised |

Counts: 16 formalised, 0 partial, 1 structural, 0 omitted.

## Source check

The rules the practice direction cites are read from the Part files
(`CPR/Part08/Main.lean`, `CPR/Part21/Main.lean`, `CPR/Part36/*.lean`,
`CPR/Part45/*.lean`), which follow legislation.gov.uk to 14 December 2026.
The Part 45 references (rr 45.31(2), 45.31(4)–(6), 45.32, 45.35, 45.38,
45.58, 45.62(2)(b)) and r 21.10(2) match the current numbering. Points in the
text:

* [QA pd49f-para3-2] Para 3.2 says "'Protocol offer' has the meaning given
  by rule 36.17". r 36.17 is "Costs consequences following judgment". The
  term is defined in r 36.26(1) ("An offer to settle which is made in
  accordance with this rule is called a Protocol offer"); r 36.17 was the
  rule before the 2015 substitution of Part 36.
* [QA pd49f-para8-2-note] The notes after paras 8.2 and 11.4 say that
  "certificate" is defined in r 36.15(1)(e)(i) and "deductible amount" in
  r 36.15(1)(d). r 36.15 is "Acceptance of a Part 36 offer made by one or
  more, but not all, defendants"; the definitions are in r 36.20(1)(e)(i) and
  (d), and the note to r 36.31 cites r 36.20(1)(d).
* [QA pd49f-para1-2] Para 1.2 says a claim "must be started in a county
  court". Since 22 April 2014 there is a single County Court.
* [QA pd49f-para3-5] Para 3.5 opens with "Accredited medical expert’" with
  no opening quotation mark.
* [QA pd49f-para3-5-term] Para 3.5 defines "fixed costs medical report".
  Para 6.2(1) uses "fixed cost medical report" three times (`Report`).
* [QA pd49f-para16-4] In a claim started under para 16.1, para 16.4 keeps
  only paras 1.2, 2.1, 2.2 and 16.1 to 16.6. Para 16.7, which requires an
  application to lift the stay where the claim has left the Protocol, applies
  only to such a claim and is not among them (`para16_7_disapplied`).
* [QA pd49f-para7-1] Para 7.1(2) reads "in accordance with paragraph 8.2 and
  11.3: or", with "paragraph" in the singular and a colon where paras 7.1(1)
  and 1.1 use a semicolon. Para 11.2 prints "21 days notice" with no
  apostrophe (`mayRelyOn`, `determinationNoticeInTime`).

Time: under r 2.8(1)(b) the rules on computing time apply to the periods in
this practice direction. The 14 days of para 8.1 and the 21 days of
para 11.2 are over 5 days. The 5 days of para 11.3 are a period of 5 days or
less, so Saturdays, Sundays, bank holidays, Christmas Day and Good Friday do
not count (r 2.8(4)).
-/

namespace CPR
namespace PD49F

open Date Part02 Calendar

/-- The practice direction in the Part 49 list (r 49.1). -/
def pd : Part49.SpecialistPD := .pd49F

/-- The two Protocols, as in Part 45. -/
abbrev Protocol := Part45.Protocols.Protocol

/-! ## Para 1: the Stage 3 Procedure -/

/-- Para 1.1: the three cases in which the Stage 3 Procedure is used. -/
inductive StageThreeCase
  /-- 1.1(1): the Protocol was followed and the parties cannot agree damages
  at the end of Stage 2. -/
  | damagesDispute
  /-- 1.1(2): a child claimant's Stage 2 settlement needs approval under
  r 21.10(2). -/
  | childSettlement
  /-- 1.1(3): the Protocol cannot be complied with before limitation expires
  and the claim is started under para 16. -/
  | limitation
  deriving DecidableEq, Repr

/-- Para 1.1: which case applies, if any. -/
def stageThreeCase (followedProtocol agreedAtStage2 childNeedingApproval
    limitationPressing : Bool) : Option StageThreeCase :=
  if limitationPressing then some .limitation
  else if followedProtocol && agreedAtStage2 && childNeedingApproval then some .childSettlement
  else if followedProtocol && !agreedAtStage2 then some .damagesDispute
  else none

/-- Para 1.2: the claim is started in the County Court and normally heard by a
district judge.

[QA pd49f-para1-2] The paragraph says "a county court"; since 22 April 2014
there is one County Court. -/
def startedIn : String := "the County Court"

/-! ## Para 2: modification of Part 8 -/

/-- Para 2.2: the rules of Part 8 that do not apply (r 8.2A, 8.3, 8.5–8.8 and
r 8.9(c)). Rules are named as strings. -/
def disappliedRules : List String := ["8.2A", "8.3", "8.5", "8.6", "8.7", "8.8", "8.9(c)"]

def part8RuleApplies (r : String) : Bool := !disappliedRules.contains r

/-- Para 2.2(7): r 8.9(c), which treats a Part 8 claim as allocated to the
multi-track, does not apply; para 17.1 says the claim is not allocated at
all. -/
example : part8RuleApplies "8.9(c)" = false := by decide
example : part8RuleApplies "8.2" = true := by decide

/-! ## Para 3: definitions -/

/-- Para 3.2: a Protocol offer has the meaning in Part 36.

[QA pd49f-para3-2] The paragraph cites r 36.17; the definition is in
r 36.26(1), and a Protocol offer must be set out in the Court Proceedings
Pack (Part B) Form with both parties' final totals (r 36.26(2),
`Part36.ProtocolOffer.valid`). -/
abbrev ProtocolOffer := Part36.ProtocolOffer

/-- Para 3.3: a settlement hearing is one at which the court considers a
settlement for a child claimant. -/
def isSettlementHearing (childClaimant settlementAgreed : Bool) : Bool :=
  childClaimant && settlementAgreed

/-- Para 3.4: a Stage 3 hearing is a final hearing to determine the amount of
damages that remain in dispute between the parties. -/
def isStage3Hearing (finalHearing damagesInDispute : Bool) : Bool :=
  finalHearing && damagesInDispute

/-! ## Para 5: the claim form -/

/-- Para 5.2: the statements in the claim form. -/
structure ClaimForm where
  /-- The claimant is a child applying for a settlement hearing. -/
  childSettlementApplication : Bool
  /-- A party is a child. -/
  partyIsChild : Bool
  /-- (1) the relevant Protocol was followed. -/
  followedProtocol : Bool
  /-- (2) the date the Court Proceedings Pack (Part A and Part B) Form was
  sent (not needed for a child settlement application). -/
  cppDate : Bool
  /-- (3) the claimant asks for a decision on the papers. -/
  wantsPapers : Bool
  /-- (3) whether papers or a Stage 3 hearing is wanted is stated. -/
  statesMode : Bool
  /-- (4) dates to avoid, where a hearing is sought. -/
  datesToAvoid : Bool
  /-- (5) the value of the claim. -/
  value : Bool
  deriving DecidableEq, Repr

/-- Para 5.2: the claim form is complete. A decision on the papers cannot be
sought where a party is a child (para 5.2(3)). -/
def ClaimForm.complete (c : ClaimForm) : Bool :=
  c.followedProtocol && (c.childSettlementApplication || c.cppDate) && c.statesMode
    && !(c.wantsPapers && c.partyIsChild)
    && (c.wantsPapers || c.datesToAvoid) && c.value

/-! ## Para 6: documents filed with the claim form -/

/-- Para 6.1: the documents filed with the claim form. -/
structure Filing where
  childSettlementApplication : Bool
  /-- (1) Court Proceedings Pack (Part A) Form. -/
  cppA : Bool
  /-- (2) Court Proceedings Pack (Part B) Form, in a sealed envelope. -/
  cppBSealed : Bool
  /-- (3) medical reports. -/
  medicalReports : Bool
  /-- (4) evidence of special damages. -/
  specialDamages : Bool
  /-- (5) evidence of disbursements under r 45.58. -/
  disbursements : Bool
  /-- Para 6.4: every para 6.1 document filed was sent to the defendant under
  the Protocol. -/
  allSentUnderProtocol : Bool
  deriving DecidableEq, Repr

/-- Paras 6.1 and 6.4: the documents are filed, and each was already sent to
the defendant under the relevant Protocol. Para 6.4 is "subject to paragraph
6.6", which adds documents for a child claimant that need not have been sent
(`ChildDocuments`). -/
def Filing.complete (f : Filing) : Bool :=
  f.cppA && (f.childSettlementApplication || f.cppBSealed) && f.medicalReports
    && f.specialDamages && f.disbursements && f.allSentUnderProtocol

/-- Para 6.2(1): the specialisms whose further reports in a soft tissue claim
must also be fixed cost medical reports. -/
inductive Expert
  | orthopaedicSurgeon
  | accidentAndEmergency
  | generalPractitioner
  | physiotherapist
  | other
  deriving DecidableEq, Repr

def Expert.listed : Expert → Bool
  | .other => false
  | _ => true

/-- A medical report in a soft tissue injury claim.

[QA pd49f-para3-5-term] Para 6.2(1) says "fixed cost medical report"; the
term defined in para 3.5 is "fixed costs medical report". -/
structure Report where
  expert : Expert
  /-- A fixed costs medical report. -/
  fixedCost : Bool
  /-- From an accredited medical expert selected through the MedCo Portal. -/
  viaMedCo : Bool
  deriving DecidableEq, Repr

/-- Para 6.2(1): in a soft tissue injury claim "the claimant may not proceed
unless the medical report is a fixed cost medical report". The second
sentence applies "Where the claimant includes more than one medical report":
the first report obtained must then be a fixed cost medical report from an
accredited medical expert selected via the MedCo Portal, and every further
report from a listed specialism must also be a fixed cost report. The list is
in the order in which the reports were obtained.

Modelling choice: para 6.2(1) states the MedCo selection only in the sentence
that begins "Where the claimant includes more than one medical report", so a
single report is tested for `fixedCost` alone. On the other reading the only
report is also "the first report obtained" and must come from an expert
selected via the MedCo Portal. `CPR.PD16.softTissueOk` reads the same words
of PD 16 para 4.3A(1) in the same way. -/
def softTissueReportsOk : List Report → Bool
  | [] => false
  | [r] => r.fixedCost
  | first :: rest =>
      first.fixedCost && first.viaMedCo && rest.all (fun r => !r.expert.listed || r.fixedCost)

/-- Where more than one report is included, a first report not obtained
through MedCo stops the claim. -/
theorem first_not_medco (r s : Report) (rest : List Report) (h : r.viaMedCo = false) :
    softTissueReportsOk (r :: s :: rest) = false := by
  simp [softTissueReportsOk, h]

/-- Para 6.2(2): a further report from an unlisted specialism is outside the
r 45.62(2)(b) fixed fee, but its use and cost must be justified. -/
def needsJustification (r : Report) : Bool := !r.expert.listed

/-- Para 6.6: the further documents for a child settlement. -/
structure ChildDocuments where
  draftConsentOrder : Bool
  adviceOnQuantum : Bool
  /-- (3) a statement by the litigation friend, verified by a statement of
  truth, on recovery and continuing symptoms. -/
  litigationFriendStatement : Bool
  deriving DecidableEq, Repr

def ChildDocuments.complete (c : ChildDocuments) : Bool :=
  c.draftConsentOrder && c.adviceOnQuantum && c.litigationFriendStatement

/-- Para 6.7: where the defendant is uninsured and the Motor Insurers' Bureau
consented in the CNF Response Form, the MIB is named as second defendant. -/
def mibSecondDefendant (uninsured mibConsented : Bool) : Bool := uninsured && mibConsented

/-! ## Para 7: evidence -/

/-- Para 7.1: the evidence a party may rely on.

[QA pd49f-para7-1] Para 7.1(2) reads "paragraph 8.2 and 11.3: or". -/
def mayRelyOn (servedUnder6_5 filedUnder8_2or11_3 courtOrders : Bool) : Bool :=
  servedUnder6_5 || filedUnder8_2or11_3 || courtOrders

/-- Paras 7.2–7.3: where further evidence is needed and the claim is not
suitable for Stage 3, it continues under Part 7 without Stage 3 fixed
costs. -/
def continuesUnderPart7 (furtherEvidenceNeeded unsuitable : Bool) : Bool :=
  furtherEvidenceNeeded && unsuitable

/-! ## Para 8: acknowledgment of service -/

/-- Para 8.1: the acknowledgment (Form N210B) filed and served on `filed` is
not more than 14 days after service of the claim form on `served`. -/
abbrev aosInTime (cal : Calendar) (served filed : Date) : Prop :=
  withinDaysAfter cal 14 served filed

/-- Para 8.2: the defendant files and serves a certificate that is in force
with the acknowledgment of service, or as soon as possible afterwards. -/
def certificateRequirementMet (withAcknowledgment asSoonAsPossibleAfter inForce : Bool) : Bool :=
  (withAcknowledgment || asSoonAsPossibleAfter) && inForce

/-- Para 8.5: the defendant's insurer may sign and file the acknowledgment of
service and give its own address as the address for service. -/
def insurerMaySignAcknowledgment : Bool := true

/-- Para 8.3: the matters the acknowledgment states. -/
inductive DefendantPosition
  | contestsAmount
  | contestsOrder
  | disputesJurisdiction
  | objectsToProcedure
  deriving DecidableEq, Repr

structure Acknowledgment where
  positions : List DefendantPosition
  /-- 8.3(2): papers or hearing is stated. -/
  statesMode : Bool
  /-- 8.4: reasons given for an objection to the procedure. -/
  reasonsForObjection : Bool
  deriving DecidableEq, Repr

def Acknowledgment.complies (a : Acknowledgment) : Bool :=
  a.statesMode && (!a.positions.contains .objectsToProcedure || a.reasonsForObjection)

/-! ## Paras 9 and 10 -/

/-- Para 9.1: the court dismisses the claim where the defendant opposes it
because the Protocol was not followed or new evidence was filed. The
claimant may start again under Part 7. -/
def dismissed (defendantOpposes protocolNotFollowed newEvidence : Bool) : Bool :=
  defendantOpposes && (protocolNotFollowed || newEvidence)

/-- Para 10.1: a Protocol offer may be withdrawn after proceedings start only
with permission, given only for good reason; the claim then leaves the Stage 3
Procedure. -/
abbrev mayWithdrawOffer (proceedingsStarted permission goodReason : Bool) : Prop :=
  proceedingsStarted = false ∨ (permission = true ∧ goodReason = true)

/-! ## Para 11: consideration of the claim -/

/-- Para 11.1: damages are assessed at a Stage 3 hearing where either party
asks or the court orders, and otherwise on the papers. -/
inductive Mode
  | papers
  | hearing
  deriving DecidableEq, Repr

def mode (claimantAsks defendantAsks courtOrders : Bool) : Mode :=
  if claimantAsks || defendantAsks || courtOrders then .hearing else .papers

/-- Para 11.2: notice given on `notified` is at least 21 days before the
determination or hearing on `date`.

Modelling choice: "at least 21 days notice" is read as 21 clear days
(r 2.8(3)).

[QA pd49f-para7-1] The paragraph prints "21 days notice" with no
apostrophe. -/
abbrev determinationNoticeInTime (cal : Calendar) (date notified : Date) : Prop :=
  atLeastDaysBefore cal 21 date notified

/-- Para 11.3: an up to date certificate filed on `filed` is at least 5 days
before a determination on the papers on `date`. Five days is a short
period, so r 2.8(4) applies. -/
abbrev certificateInTime (cal : Calendar) (date filed : Date) : Prop :=
  atLeastDaysBefore cal 5 date filed

/-! ## Paras 12–14: child settlements and adjournment -/

/-- The course of a child settlement under paras 12 and 13. -/
inductive ChildCourse
  /-- 12.2, 13.2: approved at the (first) settlement hearing. -/
  | approvedFirst
  /-- 12.3: refused at the first, approved at a second settlement hearing. -/
  | approvedSecond
  /-- 12.4: refused at the first hearing and found not suitable for Stage 3. -/
  | unsuitable
  /-- 12.5: refused at the second hearing. -/
  | refusedSecond
  /-- 13.3: a Stage 3 settlement refused, going to a Stage 3 hearing. -/
  | toStage3Hearing
  deriving DecidableEq, Repr

/-- Paras 12.2–12.4 and 13.2: the fixed costs ordered, from Part 45 (pence).
Paras 12.2 and 13.2 apply r 45.31(2); para 12.3 applies r 45.31(4)–(6), whose
mandatory part is the "approved later" sum; para 12.4 applies r 45.32.
Paras 12.5 and 13.3 give directions instead of a costs order (`none`). -/
def childCosts (p : Protocol) (over10000 : Bool) (s : Part45.Protocols.ChildSettlement) :
    ChildCourse → Option Nat
  | .approvedFirst => some (Part45.Protocols.r45_31 p over10000 s .approvedFirstHearing)
  | .approvedSecond => some (Part45.Protocols.r45_31 p over10000 s .approvedLater)
  | .unsuitable => some (Part45.Protocols.r45_32 p over10000)
  | .refusedSecond | .toStage3Hearing => none

/-- For an RTA claim of no more than £10,000 settled for a child at Stage 2
and approved at the first hearing, the fixed costs are Stage 1 £200, Stage 2
£300, and Types A, B and C £250, £250 and £150, a total of £1,150. -/
example : childCosts .rta false .atStage2 .approvedFirst = some 115000 := by decide

/-- Paras 12.2 and 12.4 order the same fixed sums: approval at the first
hearing and a finding that the claim is unsuitable both give Stages 1 and 2
and Types A, B and C. -/
theorem first_approval_eq_unsuitable (p : Protocol) (o : Bool)
    (s : Part45.Protocols.ChildSettlement) :
    childCosts p o s .approvedFirst = childCosts p o s .unsuitable := by
  cases p <;> cases o <;> cases s <;> decide

/-- Para 14.1: on adjourning a settlement hearing or Stage 3 hearing the court
may order costs under r 45.38 (an additional Type B fee and the court
fee). -/
def adjournmentCosts (p : Protocol) (o ordered : Bool) (courtFee : Nat) : Nat :=
  Part45.Protocols.r45_38Extra p o ordered courtFee

/-! ## Paras 15–17 -/

/-- Para 15.1: the court does not consider an application to set aside a
judgment after a determination on the papers; the route is an appeal. -/
def setAsideConsidered (onPapers : Bool) : Bool := !onPapers

/-- Para 16.2: a limitation claim states that it is for damages and that a
stay is sought to comply with the Protocol. -/
def limitationClaimFormComplete (forDamages seeksStay : Bool) : Bool := forDamages && seeksStay

/-- Para 16.4: the paragraphs that apply to a limitation claim while it is
stayed; para 16.6(1) restores the whole practice direction when the stay is
lifted. -/
def provisionsInForce (stayLifted : Bool) (para : String) : Bool :=
  stayLifted || ["1.2", "2.1", "2.2", "16.1", "16.2", "16.3", "16.4", "16.5", "16.6"].contains para

example : provisionsInForce false "8.1" = false := by decide
example : provisionsInForce true "8.1" = true := by decide

/-- Paras 16.5 and 16.7: the two cases in which the claimant must apply to
lift the stay and ask for directions. Under para 16.5 the parties have
complied with the Protocol and the claimant wishes to start the Stage 3
Procedure. Under para 16.7 the claim has left the Protocol during Stage 1 or
Stage 2 and the claimant wishes to start proceedings under Part 7. -/
def mustApplyToLiftStay (stayGranted compliedAndWantsStage3 leftProtocolAndWantsPart7 : Bool) :
    Bool :=
  stayGranted && (compliedAndWantsStage3 || leftProtocolAndWantsPart7)

/-- [QA pd49f-para16-4] Para 16.4 does not keep para 16.7 in force for a
claim started under para 16.1, although para 16.7 speaks of lifting the stay
in such a claim. Para 16.5, the other paragraph on lifting the stay, is
kept. -/
theorem para16_7_disapplied :
    provisionsInForce false "16.7" = false ∧ provisionsInForce false "16.5" = true := by decide

/-- Para 17.1: the claim is not allocated to a track. -/
def allocatedToTrack : Bool := false

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- Where the claim form is served on Monday 5 April 2027, the
acknowledgment is due by Monday 19 April 2027. -/
example : aosInTime ew (ymd 2027 4 5) (ymd 2027 4 19) := by decide
example : ¬ aosInTime ew (ymd 2027 4 5) (ymd 2027 4 20) := by decide
example : (ymd 2027 4 5).weekday = .monday ∧ (ymd 2027 4 19).weekday = .monday := by decide

/-- For a determination on the papers on Tuesday 4 May 2027, the Early May
bank holiday (Monday 3 May) and the weekend do not count, so the 5 clear days
are Monday 26 to Friday 30 April. A certificate filed on or before Sunday
25 April is in time; one filed on Monday 26 April is not. -/
example : certificateInTime ew (ymd 2027 5 4) (ymd 2027 4 25) := by decide
example : ¬ certificateInTime ew (ymd 2027 5 4) (ymd 2027 4 26) := by decide
example : lastDayBefore ew 5 (ymd 2027 5 4) = some (ymd 2027 4 25) := by decide
example : (ymd 2027 5 4).weekday = .tuesday ∧ (ymd 2027 4 25).weekday = .sunday := by decide

/-- For a Stage 3 hearing on Tuesday 1 June 2027, notice must be given by
Monday 10 May 2027. -/
example : determinationNoticeInTime ew (ymd 2027 6 1) (ymd 2027 5 10) := by decide
example : ¬ determinationNoticeInTime ew (ymd 2027 6 1) (ymd 2027 5 11) := by decide

end PD49F
end CPR
