import CPR.Part02.Time
import CPR.Part23.Main
import CPR.Part70.Main

/-!
# Practice Direction 70B: Debt Respite Scheme under the Financial Guidance and Claims Act 2018

Supplements CPR r 70.7.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part70/practice-direction-70b-debt-respite-scheme-under-the-financial-guidance-and-claims-act-2018>,
page "Updated: Thursday, 8 April 2021", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026), and
the regulations from the legislation.gov.uk text of the Debt Respite Scheme
(Breathing Space Moratorium and Mental Health Crisis Moratorium) (England and
Wales) Regulations 2020 (S.I. 2020/1311, "the 2020 Regulations").

| Para    | Subject                                                     | Status |
|---------|-------------------------------------------------------------|--------|
| 1.1–1.2 | Made under r 70.7; read with the 2020 Regulations; meanings | structural |
| 2.1     | Applications under regs 7 and 19 and appeals under reg 38(9): Part 23 | formalised |
| 2.2–2.3 | Who is given notice; address withheld pending appeal        | formalised |
| 3.1–3.2 | Notifying the court of a moratorium or its cancellation     | formalised |
| 3.3     | Breathing space: enforcement hearings adjourned to after the moratorium | formalised |
| 3.4     | Mental health crisis: enforcement hearings adjourned generally | formalised |
| 3.5     | Mental health crisis: referral to a judge after 6 months    | formalised |

Counts: 6 formalised, 0 partial, 1 structural, 0 omitted.

## Source check

Regulations 7, 10, 18, 19 and 38 of the 2020 Regulations say what the
practice direction attributes to them. Points in the text:

* [QA pd70b-para1-1] Para 1.1 prints the citation as "[(SI 2020/1311]": an
  opening square bracket and an opening round bracket, closed only by a
  square bracket.
* [QA pd70b-para2-1] Para 2.1 applies "Rules 23.2(4) and 23.2(4A)" where a
  claim has not been issued. Rule 23.2(4A) was renumbered r 23.2(5) on
  1 October 2023 (S.I. 2023/788, r 14(3)(b)); there is no r 23.2(4A)
  (`preClaimVenueOk`).
* [QA pd70b-para3-1] Para 3.1(d) asks for "a copy of the notification
  provided by the Secretary of State under regulation 4(4)". Regulation 4(4)
  is the notification to creditors that a debtor has been referred to
  another debt advice provider. The Secretary of State notifies the start of
  a breathing space moratorium under reg 25(2)(b), and of a mental health
  crisis moratorium under reg 31(2)(b) (`StartNotification`).

r 2.8 applies to periods in a practice direction (r 2.8(1)(b)); the
"6 months" of para 3.5 is a period of calendar months (r 2.10).
-/

namespace CPR
namespace PD70B

open Date Part02 Calendar

/-! ## Paras 1.1–1.2 -/

/-- Para 1.1: this practice direction is made under r 70.7, which allows a
practice direction to modify or disapply the Rules for the debt respite
scheme; `Part70.DebtRespite` models the rule. -/
def madeUnder : String := "r 70.7"

/-- The two kinds of moratorium under the 2020 Regulations. -/
inductive Moratorium
  | breathingSpace
  | mentalHealthCrisis
  deriving DecidableEq, Repr

/-! ## Para 2: applications and appeal -/

/-- Para 2.1: the applications and appeal made under Part 23. -/
inductive Proceeding
  /-- (a) reg 7: permission to take certain steps. -/
  | reg7Permission
  /-- (b) reg 19: cancellation of a moratorium. -/
  | reg19Cancellation
  /-- (c) reg 38(9): appeal against an unsuccessful application to a debt
  advice provider for non-disclosure of the debtor's address. -/
  | reg38Appeal
  deriving DecidableEq, Repr

/-- Para 2.1: every such proceeding is made under Part 23. -/
def underPart23 (_ : Proceeding) : Bool := true

/-- Para 2.1: before a claim has been issued, the application is made at the
court that r 23.2 specifies for an application made before a claim is
started.

[QA pd70b-para2-1] The paragraph cites "Rules 23.2(4) and 23.2(4A)"; the
second is now r 23.2(5). `Part23.mayApplyAt` applies r 23.2(4) and (5) when
no claim has started. -/
def preClaimVenueOk (v : Part23.Venue) (c : Part23.Court) : Bool :=
  !v.claimStarted && Part23.mayApplyAt v c

/-- Before a claim is issued, a County Court application under the 2020
Regulations may be made at any County Court hearing centre unless an
enactment, rule or practice direction provides otherwise (r 23.2(5)). -/
theorem any_hearing_centre (v : Part23.Venue) (c : Part23.Court) (hs : v.claimStarted = false)
    (hc : c.isCountyCourtHearingCentre = true) (ho : v.enactmentRuleOrPDOtherwise = false) :
    preClaimVenueOk v c = true := by
  simp [preClaimVenueOk, hs, Part23.preclaim_any_county_court v c hs hc ho]

/-- The persons given notice of a hearing (paras 2.2–2.3). -/
inductive NoticeParty
  | debtor
  | jointDebtor
  | debtAdviceProvider
  deriving DecidableEq, Repr

/-- Paras 2.2–2.3: who must be given notice of the hearing. -/
def onNoticeTo (p : Proceeding) (jointDebtor : Bool) : List NoticeParty :=
  match p with
  | .reg7Permission | .reg19Cancellation =>
    .debtor :: ((if jointDebtor then [.jointDebtor] else []) ++ [.debtAdviceProvider])
  | .reg38Appeal => [.debtAdviceProvider]

/-- The debt advice provider is given notice of every proceeding. -/
theorem provider_always_on_notice (p : Proceeding) (j : Bool) :
    NoticeParty.debtAdviceProvider ∈ onNoticeTo p j := by
  cases p <;> cases j <;> simp [onNoticeTo]

/-- Para 2.3: the debtor's usual residential address is not disclosed to third
parties while a reg 38(9) appeal is pending. -/
def addressMayBeDisclosed (appealPending : Bool) : Bool := !appealPending

/-! ## Paras 3.1–3.2: notifications to the court -/

/-- Para 3.1: a notification under reg 10(1) that a debt is subject to a
moratorium. -/
structure StartNotification where
  /-- (a) in writing. -/
  inWriting : Bool
  /-- (b) states that the debt is subject to a moratorium of either kind. -/
  statesMoratorium : Bool
  /-- (c) where possible, the start date. -/
  startDate : Option Date
  /-- (d) where possible, a copy of the Secretary of State's notification.
  [QA pd70b-para3-1] Para 3.1(d) cites reg 4(4), which concerns referrals
  between debt advice providers; the notification of the start of a
  moratorium is sent under reg 25(2)(b) or reg 31(2)(b). -/
  secretaryOfStateNotice : Bool
  /-- Whether the start date and the Secretary of State's notice were
  available to the creditor ("where possible"). -/
  detailsAvailable : Bool
  deriving DecidableEq, Repr

def StartNotification.complies (n : StartNotification) : Bool :=
  n.inWriting && n.statesMoratorium
    && (!n.detailsAvailable || (n.startDate.isSome && n.secretaryOfStateNotice))

/-- Para 3.2: a notification that a moratorium has been cancelled under
reg 18 (optional for the creditor; if given, in this form). -/
structure CancellationNotification where
  /-- (a) in writing. -/
  inWriting : Bool
  /-- (b) states that the moratorium has been cancelled. -/
  statesCancelled : Bool
  /-- (c) where possible, the date of cancellation. -/
  cancellationDate : Option Date
  /-- (d) where possible, a copy of the reg 18(5)(b) notification. -/
  secretaryOfStateNotice : Bool
  detailsAvailable : Bool
  deriving DecidableEq, Repr

def CancellationNotification.complies (n : CancellationNotification) : Bool :=
  n.inWriting && n.statesCancelled
    && (!n.detailsAvailable || (n.cancellationDate.isSome && n.secretaryOfStateNotice))

/-- An oral notification never complies with para 3.1. -/
theorem oral_notification_fails (n : StartNotification) (h : n.inWriting = false) :
    n.complies = false := by
  simp [StartNotification.complies, h]

/-! ## Paras 3.3–3.5: effect on enforcement hearings -/

/-- What happens to a hearing relating to enforcement of a court order about a
moratorium debt. -/
inductive HearingOutcome
  /-- The hearing goes ahead. -/
  | proceeds
  /-- 3.3: adjourned to the next available date after the moratorium ends. -/
  | adjournedToAfter (moratoriumEnd : Date)
  /-- 3.4: adjourned generally, with permission for either party to restore. -/
  | adjournedGenerally
  deriving DecidableEq, Repr

/-- Paras 3.3–3.4: the outcome for an enforcement hearing fixed for `hearing`,
where the court was notified on `notified` of a moratorium running to
`moratoriumEnd` (inclusive).

Modelling choice: para 3.3 covers a hearing "scheduled to take place during
the moratorium period" and applies where "the court is notified". A hearing
before the day of notification is unaffected, and the moratorium is taken to
have started by that day, so a hearing from the day of notification to
`moratoriumEnd` is adjourned. -/
def hearingOutcome (m : Moratorium) (notified moratoriumEnd hearing : Date) : HearingOutcome :=
  match m with
  | .breathingSpace =>
    if notified ≤ hearing ∧ hearing ≤ moratoriumEnd then .adjournedToAfter moratoriumEnd
    else .proceeds
  | .mentalHealthCrisis =>
    if notified < hearing then .adjournedGenerally else .proceeds

/-- Para 3.3: a hearing re-fixed under para 3.3 is on a day after the
moratorium ends. -/
abbrev refixedDateOk (moratoriumEnd newDate : Date) : Prop := moratoriumEnd < newDate

/-- Para 3.3: no enforcement hearing during a breathing space moratorium goes
ahead once the court has been notified. -/
theorem breathing_space_no_hearing (n e h : Date) (hn : n ≤ h) (hle : h ≤ e) :
    hearingOutcome .breathingSpace n e h = .adjournedToAfter e := by
  simp [hearingOutcome, hn, hle]

/-- Para 3.4: in a mental health crisis moratorium, every later enforcement
hearing is adjourned generally, whatever the moratorium end date. -/
theorem crisis_hearing_adjourned (n e h : Date) (hlt : n < h) :
    hearingOutcome .mentalHealthCrisis n e h = .adjournedGenerally := by
  simp [hearingOutcome, hlt]

/-- Para 3.5: existing proceedings subject to a mental health crisis
moratorium are referred to a judge for directions 6 months after the reg 10(1)
notification is received. -/
def referralDate (notificationReceived : Date) : Date := notificationReceived.addMonths 6

/-! ## Dated examples -/

abbrev ymd := Date.ofYMD

/-- A breathing space moratorium of which the court is notified on 4 January
2027, ending on 4 March 2027: a hearing fixed for 1 March 2027 is adjourned;
one fixed for 8 March 2027 proceeds. -/
example : hearingOutcome .breathingSpace (ymd 2027 1 4) (ymd 2027 3 4) (ymd 2027 3 1)
    = .adjournedToAfter (ymd 2027 3 4) := by decide
example : hearingOutcome .breathingSpace (ymd 2027 1 4) (ymd 2027 3 4) (ymd 2027 3 8)
    = .proceeds := by decide

/-- Para 3.5: notification received on 31 August 2027; the 6 months end on
29 February 2028, the last day of the month in a leap year (r 2.10 and the
corresponding-date rule). -/
example : referralDate (ymd 2027 8 31) = ymd 2028 2 29 := by decide
/-- Notification received on 15 January 2027: referral on 15 July 2027. -/
example : referralDate (ymd 2027 1 15) = ymd 2027 7 15 := by decide

end PD70B
end CPR
