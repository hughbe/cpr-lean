import CPR.Part49.Main
import CPR.Part02.Time

/-!
# Practice Direction 49B: Mesothelioma claims

Supplements CPR Part 49.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part49/pd_part49b>,
page "Updated: Saturday, 1 October 2022", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para    | Subject                                                       | Status |
|---------|---------------------------------------------------------------|--------|
| 1       | Scope: claims for compensation for mesothelioma               | formalised |
| 2       | Definitions                                                   | formalised (`StandardInterimPayment`, `ShowCauseRoute`) |
| 3.1     | "Living" or "Fatal Mesothelioma Claim" marking                | formalised (`ClaimKind.mark`) |
| 3.2     | Liability witness statements: not less than 7 days before the CMC | formalised (`statementsInTime`) |
| 3.3     | Contents of a liability witness statement                     | formalised (`LiabilityStatement`) |
| 3.4     | Attachments to the claim form                                 | formalised (`Attachments`) |
| 4.1–4.2 | Urgent claims: request, explanation, early CMC                | formalised |
| 5.1–5.2 | Fixing the CMC in other claims; priority for living claims    | formalised |
| 6.1–6.4 | The show cause procedure and the order to show cause          | formalised (`showCauseOutcome`) |
| 6.5     | Directions at the first CMC                                   | formalised (`FirstCMCDirection`) |
| 6.6–6.8 | Result of showing cause or failing to                         | formalised (`issueResult`) |
| 7.1–7.2 | Trial within 16 weeks of service in living claims             | formalised (`targetDate`) |
| 8       | Evidence by deposition                                        | formalised (`DepositionOrder`) |
| 9       | Pre-action protocols in living claims                         | structural |

Counts: 13 formalised, 0 partial, 1 structural, 0 omitted.

## Source check

The rules the practice direction cites (Part 3, Part 34) are current on
legislation.gov.uk to 14 December 2026. No point in the text needs to go to
the Committee.

Time: under r 2.8(1)(b) the rules on computing time apply to the periods in
this practice direction. The 7 days of para 3.2 are clear days and every day
counts (r 2.8(3)–(4)): statements served on day `d` are in time for a
conference on day `c` exactly when `d + 8 ≤ c`. The 16 weeks of para 7.1 are
112 days from service of the claim form.
-/

namespace CPR
namespace PD49B

open Date Part02 Calendar

/-- The practice direction in the Part 49 list (r 49.1). -/
def pd : Part49.SpecialistPD := .pd49B

/-! ## Paras 1 and 3.1: scope and marking -/

/-- Para 3.1: the two kinds of mesothelioma claim. -/
inductive ClaimKind
  /-- The person with mesothelioma is alive. -/
  | living
  /-- The claim follows the person's death. -/
  | fatal
  deriving DecidableEq, Repr

/-- Para 3.1: the title marked on the claim form and on every statement of
case. -/
def ClaimKind.mark : ClaimKind → String
  | .living => "Living Mesothelioma Claim"
  | .fatal => "Fatal Mesothelioma Claim"

/-- Para 1: the practice direction applies to claims for compensation for
mesothelioma. -/
def inScope (claimForMesotheliomaCompensation : Bool) : Bool :=
  claimForMesotheliomaCompensation

/-! ## Para 2: definitions -/

/-- Para 2: the standard interim payment, determined from time to time by the
Head of Civil Justice, in pence. It is an input to the model. -/
structure StandardInterimPayment where
  /-- Interim damages. -/
  damages : Nat
  /-- Interim costs and disbursements, where appropriate. -/
  costsAndDisbursements : Nat
  deriving DecidableEq, Repr

def StandardInterimPayment.total (s : StandardInterimPayment) : Nat :=
  s.damages + s.costsAndDisbursements

/-! ## Paras 3.2–3.4: material filed by the claimant -/

/-- Para 3.2(1): when the liability witness statements are filed and
served. -/
inductive StatementTiming
  /-- (a) with the claim form (and particulars of claim). -/
  | withClaimForm
  /-- (b) as soon as possible afterwards. -/
  | soonAfter
  deriving DecidableEq, Repr

/-- Para 3.2(2): statements filed and served on day `served` are in time for a
first case management conference on `cmc`: "not less than 7 days before" it. -/
abbrev statementsInTime (cal : Calendar) (cmc served : Date) : Prop :=
  atLeastDaysBefore cal 7 cmc served

/-- The 7 days are clear days and every day counts (r 2.8(3), (4)). -/
theorem statementsInTime_iff (cal : Calendar) (cmc served : Date) :
    statementsInTime cal cmc served ↔ served.num + 8 ≤ cmc.num :=
  atLeastDaysBefore_long cal (by decide) cmc served

/-- Para 3.3: what a liability witness statement must identify as far as
possible. -/
structure LiabilityStatement where
  /-- (1) employment history and history of exposure to asbestos. -/
  employmentAndExposure : Bool
  /-- (2) any employer where exposure is alleged. -/
  employers : Bool
  /-- (3) any self-employment with possible exposure. -/
  selfEmployment : Bool
  /-- (4) claims and payments under the Pneumoconiosis etc. (Workers'
  Compensation) Act 1979. -/
  act1979Claims : Bool
  deriving DecidableEq, Repr

def LiabilityStatement.complete (s : LiabilityStatement) : Bool :=
  s.employmentAndExposure && s.employers && s.selfEmployment && s.act1979Claims

/-- Para 3.4: what the claimant must attach to the claim form. -/
structure Attachments where
  /-- A work history from HM Revenue and Customs is available. -/
  hmrcHistoryAvailable : Bool
  /-- (1) the HMRC work history is attached. -/
  hmrcHistory : Bool
  /-- A pre-action letter of claim was sent. -/
  letterOfClaimExists : Bool
  /-- (2) the letter of claim is attached. -/
  letterOfClaim : Bool
  deriving DecidableEq, Repr

def Attachments.complete (a : Attachments) : Bool :=
  (!a.hmrcHistoryAvailable || a.hmrcHistory) && (!a.letterOfClaimExists || a.letterOfClaim)

/-! ## Paras 4 and 5: fixing the case management conference -/

/-- Para 4.1: what an urgent claimant does on issue. -/
structure UrgentRequest where
  /-- 4.1(1): a written request that the file go to a nominated judge (the
  claimant "may" make it). -/
  requestedJudge : Bool
  /-- 4.1(2): a written explanation of why the claim is urgent (the claimant
  "must" give it). -/
  explainedUrgency : Bool
  deriving DecidableEq, Repr

/-- Para 4.1: the claimant's duty under para 4.1(2) is met. -/
def UrgentRequest.complies (u : UrgentRequest) : Bool := u.explainedUrgency

/-- Paras 4.2 and 5.1: the event on which the court fixes the case management
conference. -/
inductive CMCTrigger
  /-- 4.2: the court decides the claim is urgent, even before service or a
  defence. -/
  | urgentDecision
  /-- 5.1(1): a defence is filed by a defendant. -/
  | defenceFiled
  /-- 5.1(2): the claimant obtains a default judgment. -/
  | defaultJudgment
  deriving DecidableEq, Repr

/-- Paras 4.2 and 5.1: whether the court fixes a conference. `urgent` says
whether the court has decided the claim is urgent; para 5.1 applies only
where para 4 does not. -/
def fixesCMC (urgent defenceFiled defaultJudgment : Bool) : Option CMCTrigger :=
  if urgent then some .urgentDecision
  else if defenceFiled then some .defenceFiled
  else if defaultJudgment then some .defaultJudgment
  else none

/-- Para 4.2(2): in an urgent claim the court directs a date for service of
the claim form if it has not yet been served. -/
def serviceDirectionNeeded (urgent served : Bool) : Bool := urgent && !served

/-- Para 5.2: living claims are given priority when fixing a conference. -/
def priority : ClaimKind → Nat
  | .living => 1
  | .fatal => 0

/-! ## Para 6: the show cause procedure -/

/-- Para 6.4: the two forms the order to show cause may take. -/
inductive ShowCauseRoute
  /-- 6.4(1): file and serve outline submissions by a specified date. -/
  | outlineSubmissions
  /-- 6.4(2): show cause at a hearing on a date fixed by the court. -/
  | hearing
  deriving DecidableEq, Repr

/-- What follows from the order to show cause. -/
inductive ShowCauseOutcome
  /-- 6.4(1)(a): judgment for a sum to be determined, entered without a
  further order, and a standard interim payment ordered. -/
  | judgmentAndInterimPayment
  /-- 6.4(1)(b), 6.4(2): a show cause hearing. -/
  | showCauseHearing
  deriving DecidableEq, Repr

/-- Para 6.4: the result of the order to show cause, given whether the
outline submissions were filed and served by the specified date (relevant
only on the para 6.4(1) route). -/
def showCauseOutcome (r : ShowCauseRoute) (submissionsInTime : Bool) : ShowCauseOutcome :=
  match r with
  | .outlineSubmissions =>
      if submissionsInTime then .showCauseHearing else .judgmentAndInterimPayment
  | .hearing => .showCauseHearing

/-- Para 6.4(1)(a): on the submissions route, a defendant who files nothing in
time has judgment entered against them. -/
theorem no_submissions_judgment :
    showCauseOutcome .outlineSubmissions false = .judgmentAndInterimPayment := rfl

/-- Judgment without a hearing is possible only on the submissions route. -/
theorem judgment_only_on_submissions_route (r : ShowCauseRoute) (b : Bool)
    (h : showCauseOutcome r b = .judgmentAndInterimPayment) : r = .outlineSubmissions := by
  cases r <;> cases b <;> simp_all [showCauseOutcome]

/-- Para 6.5: the directions given at the first case management conference. -/
inductive FirstCMCDirection
  /-- 6.5(1), (2): a date or trial window for the determination of damages,
  where liability is admitted, judgment is entered or an order to show cause
  is made. -/
  | damagesDate
  /-- 6.5(3): directions for a trial on liability, with a date or window. -/
  | liabilityTrial
  deriving DecidableEq, Repr

/-- Para 6.5: which direction the court gives at the first conference. -/
def firstCMCDirection (liabilityAdmittedOrJudgment showCauseOrdered : Bool) :
    FirstCMCDirection :=
  if liabilityAdmittedOrJudgment || showCauseOrdered then .damagesDate else .liabilityTrial

/-- Paras 6.6–6.8: what happens on an issue of liability after the
defendant's attempt to show cause. -/
inductive IssueResult
  /-- 6.6, 6.7: judgment on the issue. -/
  | judgment
  /-- 6.8: a trial of the issue. -/
  | trial
  deriving DecidableEq, Repr

/-- Paras 6.6–6.8: the issue goes to trial exactly when the defendant shows
cause on it. Para 6.6 says the court will "normally" enter judgment, which
the model records as the default. -/
def issueResult (showedCause : Bool) : IssueResult :=
  if showedCause then .trial else .judgment

/-- Para 6.7: where the defendant fails on every issue, judgment is for a sum
to be determined, and a standard interim payment is normally ordered. -/
def failsOnAllIssues (shown : List Bool) : Bool := shown.all (· == false)

theorem fails_all_judgment (shown : List Bool) (h : failsOnAllIssues shown = true) :
    ∀ b ∈ shown, issueResult b = .judgment := by
  intro b hb
  simp only [failsOnAllIssues, List.all_eq_true] at h
  have := h b hb
  cases b <;> simp_all [issueResult]

/-! ## Para 7: setting the trial date -/

/-- Para 7.1: 16 weeks, in days. -/
def sixteenWeeks : Nat := 16 * 7

/-- Para 7.1: in a living claim the determination of damages or trial is
generally no later than 16 weeks after service of the claim form. -/
def targetDate (served : Date) : Date := served + sixteenWeeks

/-- Paras 7.1–7.2: the hearing date is within the general target. Para 7.2
allows a fatal claim to go beyond it. -/
def withinTarget (k : ClaimKind) (served hearing : Date) : Bool :=
  match k with
  | .living => decide (hearing.num ≤ (targetDate served).num)
  | .fatal => true

/-- A fatal claim is never outside the para 7 target. -/
theorem fatal_within (served hearing : Date) : withinTarget .fatal served hearing = true := rfl

/-! ## Para 8: evidence by deposition -/

/-- Para 8: what an order for evidence by deposition contains. -/
structure DepositionOrder where
  /-- A direction that the evidence be recorded on DVD. -/
  recordedOnDVD : Bool
  /-- A direction for a transcript. -/
  transcript : Bool
  deriving DecidableEq, Repr

def DepositionOrder.complete (o : DepositionOrder) : Bool := o.recordedOnDVD && o.transcript

/-- Para 8: a party may apply at any time, for good reason; the court expects
the request at a case management conference. -/
abbrev mayApplyForDeposition (goodReason : Bool) : Prop := goodReason = true

/-! ## Para 9: pre-action protocols -/

/-- Para 9: in a living mesothelioma claim the court may decide not to
require strict adherence to the Practice Direction (Pre-Action Conduct) and
any relevant pre-action protocol.

Modelling choice: para 9 says nothing about fatal claims. The function
returns `false` for a fatal claim, which records only that para 9 does not
apply to it. -/
def mayRelaxProtocols : ClaimKind → Bool
  | .living => true
  | .fatal => false

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- For a first case management conference on Monday 15 March 2027, the
liability statements are in time if filed and served on or before Sunday
7 March 2027, which leaves the 7 clear days 8 to 14 March. -/
example : (ymd 2027 3 15).weekday = .monday := by decide
example : statementsInTime ew (ymd 2027 3 15) (ymd 2027 3 7) := by decide
example : ¬ statementsInTime ew (ymd 2027 3 15) (ymd 2027 3 8) := by decide

/-- A living claim form served on Monday 4 January 2027 should generally be
tried by Monday 26 April 2027. -/
example : targetDate (ymd 2027 1 4) = ymd 2027 4 26 := by decide
example : (ymd 2027 1 4).weekday = .monday ∧ (ymd 2027 4 26).weekday = .monday := by decide
example : withinTarget .living (ymd 2027 1 4) (ymd 2027 4 26) = true := by decide
example : withinTarget .living (ymd 2027 1 4) (ymd 2027 4 27) = false := by decide

end PD49B
end CPR
