import CPR.Part26.Procedure
import CPR.Part03.Costs
import CPR.Part02.Time

/-!
# Practice Direction 26: Case Management – Preliminary Stage: Allocation, Reallocation, Assignment and Reassignment

Supplements CPR Part 26.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part26/pd_part26>,
page "Updated: Sunday, 1 October 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, Part 26 up to date to
17 Dec 2026) and from the Lean files of the Parts concerned.

| Para | Subject                                                          | Status |
|------|------------------------------------------------------------------|--------|
| 1    | Reminders of other rule provisions                               | structural |
| 2    | Forms of notice of proposed allocation and questionnaire; costs budgets | formalised |
| 3    | Extra information with the directions questionnaire              | formalised |
| 4    | Consultation between the parties                                 | structural |
| 5    | Hearings before allocation                                       | structural |
| 6    | Failure to file a directions questionnaire                       | formalised (linked to r 26.4(9)–(11), r 26.7(6)) |
| 7    | Extending and lifting a stay for settlement                      | formalised |
| 8    | Small claims mediation: settlement in Form N182                  | structural |
| 9    | Allocation and case management; further information in 14 days; forms; reasons | formalised |
| 10   | Summary disposal powers                                          | structural |
| 11   | Summary disposal on application                                  | formalised |
| 12   | Summary disposal on the court's initiative: 14 days' notice      | formalised |
| 13   | Allocation and assignment hearings: 7 days' notice               | formalised |
| 14   | Allocation principles: amount in dispute; several claims         | formalised (linked to r 26.13(2)–(3)) |
| 15   | The small claims track                                           | formalised |
| 16   | The fast track: a day is 5 hours                                 | formalised (linked to r 26.9(6)) |
| 17   | The intermediate track                                           | structural |
| 18   | The multi-track: venue for case management                       | formalised |
| 19   | London hearing centres for r 26.3(6)(c)                          | formalised (linked to r 26.3(6)) |
| 20   | "Relevant order" and "disposal hearing"                          | formalised |
| 21   | Directions on making a relevant order                            | structural |
| 22   | Allocation on making a relevant order                            | formalised |
| 23   | Disposal hearings: 30 minutes; evidence 3 days before            | formalised |
| 24   | Master or District Judge may decide the amount                   | formalised |

Counts: 17 formalised, 0 partial, 7 structural, 0 omitted.

## Source check

The rules cited in the practice direction (Parts 1, 3, 14, 24, 26, 32, 55
and 65, and PD 46 para 7.1(3)) are read from legislation.gov.uk and, for
PD 46, from its justice.gov.uk page. Points in the text:

* [QA pd26-para6-1] Para 6(1) says that r 26.4(10) "concerns claims other
  than those claims started in the County Court for specified and
  unspecified amounts of money". r 26.4(10) applies only to "a claim to
  which rule 26.2 applies", that is a High Court claim for a specified sum
  against an individual. A County Court claim for an injunction only, or a
  High Court claim for unspecified damages, is within neither r 26.4(9) nor
  r 26.4(10); for such a claim only r 26.7(6) applies (`provisionUnderRules`,
  `provisionAsDescribed`, `injunction_claim_outside_r26_4_10`).
* [QA pd26-para2-2] Para 2(2) says that Part 3 "requires costs budgets in
  all multi-track cases". r 3.12(1) applies costs management to Part 7
  multi-track cases only, and excepts claims of £10 million or more, claims
  by children, cases with fixed or scale costs, and cases where the court
  otherwise orders (`twelve_million_claim_no_budget`,
  `part8_claim_no_budget`).
* [QA pd26-para3-3] Para 3(3)(e) reads "about any particular facts that may
  affect the timetable the court will set". The other items of the list are
  nouns ("a party's intention", "the steps", "the directions", "any
  facts"), so "about" does not fit the opening words of para 3(3).
* [QA pd26-para5] Para 5 joins (a) and (b) with "and". Under (a) the court
  dispenses with directions questionnaires and allocates at the hearing;
  under (b) it fixes a date for them to be filed. The court cannot do both
  (`PreAllocationOutcome`).
* [QA pd26-para7-7] Para 7(7)(b) speaks of "a person under a disability";
  Part 21 now speaks of a child or protected party. Para 7(7)(c) speaks of
  "giving notice of acceptance of money paid into court in satisfaction of
  the claim", the procedure for Part 36 payments, which ended on 6 April
  2007 (the words "and payments into court" were then omitted from
  r 27.2(1)(g)).
* [QA pd26-para10-2] Para 10(2)(b) describes the Part 24 power as "giving
  summary judgment where a claimant or a defendant has no reasonable
  prospect of success". Rule 24.3(a) (legislation.gov.uk, up to date to
  21 December 2026) requires that the party "has no real prospect of
  succeeding on the claim, defence or issue", and r 24.3(b) that there is
  "no other compelling reason why the case or issue should be disposed of
  at a trial" (`SummaryPower`).
* [QA pd26-para13-1] Para 13(1) reads "an allocation hearing or, where
  applicable, an assignment hearing and on its own initiative": the "and"
  is stray.
* [QA pd26-para15-5] Para 15(5) refers to a claim "the value of which is
  above the limits mentioned in rule 26.9(1)". Rule 26.9(1) gives the
  limits for personal injury and housing repair claims. The limit of
  £10,000 for any other claim is in r 26.9(4) (`SmallTrackFacts`).
* [QA pd26-para15-7] Para 15(7) refers to "Practice Direction 27" for the
  standard directions. There are two Part 27 practice directions, 27A and
  27B; the standard directions are in PD 27A Appendix B, and r 27.4(3)(a)(ii)
  names "Practice Direction 27A".
* [QA pd26-para16-4] Para 16(4) reads "or at both or and if necessary at
  other times".
* [QA pd26-para24] Para 24 ends with a closing quotation mark that has no
  opening one.

r 2.8 applies to periods set by a practice direction (r 2.8(1)(b)). The
14 days of paras 9(3) and 12(2)(a) and the 7 days of para 13(2)(a) are
periods of more than 5 days, so every day counts; the 3 days of para 23(5)
is a period of 5 days or less, so Saturdays, Sundays, bank holidays,
Christmas Day and Good Friday do not count (r 2.8(4)).
-/

namespace CPR
namespace PD26

open Date Part02 Calendar Part26
open Part16 (pounds)

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- The weekdays named in the dated examples below. -/
example : [ymd 2027 2 1, ymd 2027 3 1, ymd 2027 3 29, ymd 2027 3 30, ymd 2027 3 15,
    ymd 2027 3 16, ymd 2027 2 28, ymd 2027 3 7, ymd 2027 3 8, ymd 2027 3 2, ymd 2027 3 26,
    ymd 2027 3 22].map Date.weekday
    = [.monday, .monday, .monday, .tuesday, .monday, .tuesday, .sunday, .sunday, .monday,
       .tuesday, .friday, .monday] := by decide

/-! ## Para 2: forms; costs budgets -/

/-- Para 2(1): the form of notice of proposed allocation (r 26.4(1)) for each
track. -/
def proposedAllocationForm : Track → String
  | .smallClaims => "N149A"
  | .fast => "N149B"
  | .intermediate => "N149D"
  | .multi => "N149C"

/-- Para 2(1): the directions questionnaire is in Forms N180 and N181. -/
def questionnaireForms : List String := ["N180", "N181"]

/-- A Part 7 multi-track claim for £12 million, issued in January 2027 by an
adult, with no fixed costs and no order about costs management. -/
def bigClaim : Part03.CostsManagement.Claim :=
  { part7 := true, multiTrack := true, commenced := ymd 2027 1 4,
    value := .quantified 12000000, childClaim := false, childExceptionLifted := false,
    fixedOrScaleCosts := false, courtOrderedDisapplication := false,
    courtOrderedApplication := false }

/-- Para 2(2) says that Part 3 "requires costs budgets in all multi-track
cases".

[QA pd26-para2-2] Under r 3.12(1)(a) a multi-track claim for £10 million or
more is outside costs management unless the court orders otherwise, so no
budget is required for this £12 million claim. -/
theorem twelve_million_claim_no_budget : ¬ bigClaim.sectionApplies := by decide

/-- [QA pd26-para2-2] A Part 8 claim is treated as allocated to the
multi-track (r 8.9(c)), but r 3.12(1) applies costs management only to
Part 7 multi-track cases. -/
theorem part8_claim_no_budget :
    ¬ ({ bigClaim with part7 := false, value := .quantified 50000 }).sectionApplies := by decide

/-! ## Para 3: extra information -/

/-- Para 3(1)–(2): further information given with the directions
questionnaire. Para 3(3) lists examples of information likely to help the
court.

[QA pd26-para3-3] Item (e) of that list begins with a stray "about". -/
structure ExtraInformation where
  /-- 3(1): given when the party files the directions questionnaire. -/
  withQuestionnaire : Bool
  /-- 3(2)(a): the document confirms that all parties agree that the
  information is correct and should be put before the court. -/
  confirmsAgreement : Bool
  /-- 3(2)(b): the document confirms that a copy has been delivered to all
  other parties. -/
  confirmsDelivery : Bool
  deriving DecidableEq, Repr

/-- Para 3(2): the general rule is that the court takes the information into
account only if the document confirms (a) agreement or (b) delivery to all
other parties. -/
def ExtraInformation.generallyConsidered (x : ExtraInformation) : Bool :=
  x.confirmsAgreement || x.confirmsDelivery

/-- A document that confirms neither agreement nor delivery is, as a general
rule, not considered. -/
theorem unconfirmed_not_considered (b : Bool) :
    (ExtraInformation.mk b false false).generallyConsidered = false := rfl

/-! ## Para 5: hearings before allocation -/

/-- Para 5: what the court may do at a hearing held before the claim is
allocated to a track.

[QA pd26-para5] Para 5 joins the two with "and". They are alternatives: a
court that dispenses with directions questionnaires under (a) has no date to
fix for filing them under (b). -/
inductive PreAllocationOutcome
  /-- (a) dispense with directions questionnaires, treat the hearing as an
  allocation hearing (or assignment hearing), allocate, assign and give case
  management directions. -/
  | allocateNow
  /-- (b) fix a date for directions questionnaires to be filed and give other
  directions. -/
  | fixDateForQuestionnaires
  deriving DecidableEq, Repr

/-- Para 5: directions questionnaires are still to be filed only under
(b). -/
def PreAllocationOutcome.questionnairesToBeFiled : PreAllocationOutcome → Bool
  | .allocateNow => false
  | .fixDateForQuestionnaires => true

/-! ## Para 6: failure to file a directions questionnaire -/

/-- The provision that governs a party's failure to comply with the
r 26.4(1) notice. -/
inductive DefaultProvision
  /-- r 26.4(9): further notice, then strike-out after 7 days. -/
  | r26_4_9
  /-- r 26.4(10): such order as the court considers appropriate. -/
  | r26_4_10
  /-- r 26.7(6): only the general power to give any direction. -/
  | r26_7_6
  deriving DecidableEq, Repr

/-- The facts deciding which provision applies. -/
structure DefaultFacts where
  /-- The claim is in the County Court. -/
  countyCourt : Bool
  /-- The claim is for an amount of money, specified or unspecified
  (r 26.3(1)). -/
  moneyClaim : Bool
  /-- r 26.2 applies (`Part26.HighCourtTransfer.applies`): a High Court claim
  for a specified sum against an individual, started outside the
  defendant's home court and not in a specialist list. -/
  r26_2Applies : Bool
  deriving DecidableEq, Repr

/-- The rules: r 26.4(9) governs claims to which r 26.3 applies (County Court
money claims), r 26.4(10) claims to which r 26.2 applies, and r 26.7(6) is
the only provision for any other claim. -/
def provisionUnderRules (f : DefaultFacts) : DefaultProvision :=
  if f.countyCourt && f.moneyClaim then .r26_4_9
  else if f.r26_2Applies then .r26_4_10
  else .r26_7_6

/-- Para 6(1) as worded: r 26.4(9) for County Court money claims and
r 26.4(10) for every other claim. -/
def provisionAsDescribed (f : DefaultFacts) : DefaultProvision :=
  if f.countyCourt && f.moneyClaim then .r26_4_9 else .r26_4_10

/-- The two agree on County Court money claims and on claims to which r 26.2
applies. -/
theorem agree_when_rule_applies (f : DefaultFacts)
    (h : (f.countyCourt && f.moneyClaim) || f.r26_2Applies = true) :
    provisionUnderRules f = provisionAsDescribed f := by
  unfold provisionUnderRules provisionAsDescribed
  cases hc : (f.countyCourt && f.moneyClaim) <;> simp_all

/-- [QA pd26-para6-1] A County Court claim for an injunction only is not a
claim to which r 26.3 or r 26.2 applies. Para 6(1) places it under
r 26.4(10); under the rules only r 26.7(6) applies. -/
theorem injunction_claim_outside_r26_4_10 :
    provisionUnderRules ⟨true, false, false⟩ = .r26_7_6 ∧
      provisionAsDescribed ⟨true, false, false⟩ = .r26_4_10 := by decide

/-- Para 6(3), r 26.4(11): the costs sanction follows a strike-out under
r 26.4(9)(b) or an order under r 26.4(10), unless the court thinks it
unjust. -/
abbrev costsSanctionDue (struckOutOrOrdered unjust : Bool) : Prop :=
  struckOutOrOrdered = true ∧ Part26.mustOrderDefaultCosts unjust

/-! ## Para 7: extending and lifting a stay for settlement -/

/-- Para 7(1)(b): the contents of a letter asking for an extension of a
r 26.5 stay. -/
structure ExtensionLetter where
  /-- (i) confirms that the application is made with the agreement of all
  parties. -/
  allAgree : Bool
  /-- (ii) explains the steps being taken. -/
  explainsSteps : Bool
  /-- (ii) identifies any mediator or expert assisting. -/
  identifiesHelpers : Bool
  deriving DecidableEq, Repr

def ExtensionLetter.complete (l : ExtensionLetter) : Bool :=
  l.allAgree && l.explainsSteps && l.identifiesHelpers

/-- Para 7(2)(b): an extension will generally be for no more than 4 weeks
unless clear reasons justify a longer time.

Modelling choice: 4 weeks is 28 calendar days added to the date the stay
would otherwise end. -/
abbrev extensionWithinGeneralLimit (currentEnd newEnd : Date) (clearReasons : Bool) : Prop :=
  clearReasons = true ∨ newEnd.num ≤ currentEnd.num + 28

/-- A stay agreed by all parties under r 26.5(2) from Monday 1 February 2027
ends on Monday 1 March 2027 (one month). An extension to Monday 29 March is
within the general 4-week limit; an extension to Tuesday 30 March needs
clear reasons. -/
example : Part26.mandatoryStayEnd (ymd 2027 2 1) = ymd 2027 3 1 := by decide
example : extensionWithinGeneralLimit (Part26.mandatoryStayEnd (ymd 2027 2 1))
    (ymd 2027 3 29) false := by decide
example : ¬ extensionWithinGeneralLimit (Part26.mandatoryStayEnd (ymd 2027 2 1))
    (ymd 2027 3 30) false := by decide

/-- Para 7(7): steps that, after the whole proceedings are settled during a
stay, are treated as an application to lift the stay.

[QA pd26-para7-7] Limb (b) uses the former expression "a person under a
disability" (now a child or protected party, Part 21), and limb (c)
describes acceptance of a Part 36 payment into court, a procedure that
ended on 6 April 2007. -/
inductive LiftingStep
  /-- (a) an application for a consent order giving effect to the
  settlement. -/
  | consentOrder
  /-- (b) an application for approval of a settlement where a party is a
  child or protected party. -/
  | approval
  /-- (c) notice of acceptance of money paid into court, or an application
  for payment out. -/
  | paymentInOrOut
  deriving DecidableEq, Repr

/-- Para 7(6)–(7): the stay is treated as the subject of an application to
lift it where a party applies, or a para 7(7) step is taken after the whole
proceedings settle. -/
def treatedAsApplicationToLift (partyApplies wholeSettled : Bool)
    (step : Option LiftingStep) : Bool :=
  partyApplies || (wholeSettled && step.isSome)

/-! ## Para 9: allocation and case management -/

/-- Para 9(3): an order under r 26.7(4) generally requires the further
information within 14 days. -/
abbrev furtherInformationInTime (cal : Calendar) (order provided : Date) : Prop :=
  withinDaysAfter cal 14 order provided

theorem furtherInformationInTime_iff (cal : Calendar) (o p : Date) :
    furtherInformationInTime cal o p ↔ o.num ≤ p.num ∧ p.num ≤ o.num + 14 :=
  withinDaysAfter_long cal (by decide) o p

/-- An order made on Monday 1 March 2027: information given on Monday
15 March is in time; on Tuesday 16 March it is late. -/
example : furtherInformationInTime ew (ymd 2027 3 1) (ymd 2027 3 15) := by decide
example : ¬ furtherInformationInTime ew (ymd 2027 3 1) (ymd 2027 3 16) := by decide

/-- Para 9(4): the forms of notice of allocation where there has been no
allocation or assignment hearing. -/
def allocationNoticeForms : Track → List String
  | .fast => ["N154"]
  | .intermediate => ["N150"]
  | .multi => ["N155"]
  | .smallClaims => ["N157", "N158", "N159", "N160"]

/-- Para 9(5): brief reasons for allocation (and assignment) are given in the
notice of allocation unless every questionnaire filed asked for the track
(and band) the court chose.

Modelling choice: para 9(5)(b) speaks of "all the directions questionnaires
which have been filed". Where none has been filed the condition is met with
nothing to test, and the function returns `false`. On the other reading the
exception needs at least one questionnaire, and reasons are given where
none has been filed. -/
def reasonsGiven (questionnaires : List Bool) : Bool :=
  !(questionnaires.all id)

theorem no_reasons_when_all_asked : reasonsGiven [true, true] = false := rfl

/-- The case on which the two readings of para 9(5)(b) differ: no
questionnaire filed. -/
example : reasonsGiven [] = false := rfl

/-! ## Paras 10–12: summary disposal -/

/-- Para 10(2): the two powers the paragraph names for disposing of issues
summarily.

[QA pd26-para10-2] Para 10(2)(b) describes Part 24 as "giving summary
judgment where a claimant or a defendant has no reasonable prospect of
success". The test in r 24.3(a) is that the party "has no real prospect of
succeeding on the claim, defence or issue". -/
inductive SummaryPower
  /-- (a) r 3.4: striking out a statement of case, or part of one. -/
  | strikeOut
  /-- (b) Part 24: summary judgment. -/
  | summaryJudgment
  deriving DecidableEq, Repr

/-- Para 11(2)–(3): where a summary disposal application is pending, or a
questionnaire states an intention to apply that has not been carried out,
the court will not normally allocate before dealing with it. -/
structure PendingDisposal where
  /-- 11(2): an application was made before allocation. -/
  applicationMade : Bool
  /-- 11(3): a questionnaire states the intention to apply. -/
  intentionStated : Bool
  deriving DecidableEq, Repr

/-- Para 11(2)–(3) and 12(2): the court will normally allocate on paper only
if no summary disposal application is pending or intended. -/
def PendingDisposal.normallyAllocate (p : PendingDisposal) (courtProposesOwnInitiative : Bool) :
    Bool :=
  !p.applicationMade && !p.intentionStated && !courtProposesOwnInitiative

/-- Para 12(2)(a): at least 14 days' notice of a hearing fixed on the court's
initiative. -/
abbrev summaryHearingNoticeOk (cal : Calendar) (notice hearing : Date) : Prop :=
  atLeastDaysBefore cal 14 hearing notice

theorem summaryHearingNoticeOk_iff (cal : Calendar) (n h : Date) :
    summaryHearingNoticeOk cal n h ↔ n.num + 15 ≤ h.num :=
  atLeastDaysBefore_long cal (by decide) h n

/-- For a hearing on Monday 15 March 2027, notice given on Sunday 28 February
leaves 14 clear days; notice on Monday 1 March does not. -/
example : summaryHearingNoticeOk ew (ymd 2027 2 28) (ymd 2027 3 15) := by decide
example : ¬ summaryHearingNoticeOk ew (ymd 2027 3 1) (ymd 2027 3 15) := by decide

/-! ## Para 13: allocation and assignment hearings -/

/-- Para 13(1): the court holds an allocation or assignment hearing on its
own initiative only if it considers it necessary (as r 26.7(5)).

[QA pd26-para13-1] The paragraph reads "an allocation hearing or, where
applicable, an assignment hearing and on its own initiative"; the model
reads it without the stray "and". -/
abbrev mayHoldOwnInitiativeHearing (necessary : Bool) : Prop := necessary = true

/-- Para 13(2)(a): at least 7 days' notice in Form N153. -/
abbrev allocationHearingNoticeOk (cal : Calendar) (notice hearing : Date) : Prop :=
  atLeastDaysBefore cal 7 hearing notice

theorem allocationHearingNoticeOk_iff (cal : Calendar) (n h : Date) :
    allocationHearingNoticeOk cal n h ↔ n.num + 8 ≤ h.num :=
  atLeastDaysBefore_long cal (by decide) h n

/-- For a hearing on Monday 15 March 2027, notice must be given by Sunday
7 March. -/
example : allocationHearingNoticeOk ew (ymd 2027 3 7) (ymd 2027 3 15) := by decide
example : ¬ allocationHearingNoticeOk ew (ymd 2027 3 8) (ymd 2027 3 15) := by decide

/-- Para 13(3): no notice is needed where another hearing is treated as an
allocation or assignment hearing. -/
def noticeNeeded (treatedFromOtherHearing : Bool) : Bool := !treatedFromOtherHearing

/-- Para 13(5): a legal representative attending an allocation or assignment
hearing. -/
structure Attendee where
  /-- Should, if possible, be the person responsible for the case. -/
  responsible : Bool
  /-- Must be familiar with the case. -/
  familiar : Bool
  /-- Must be able to give the information the court is likely to need. -/
  informed : Bool
  /-- Must have sufficient authority. -/
  authority : Bool
  deriving DecidableEq, Repr

/-- Para 13(5): the mandatory requirements ("must in any event"). -/
def Attendee.meetsRequirements (a : Attendee) : Bool := a.familiar && a.informed && a.authority

/-! ## Para 14: allocation principles -/

/-- Para 14(7): one distinct item of a money claim (pence). -/
structure Item where
  amount : Nat
  /-- (a), (c): the part of the item the defendant admits liability to pay. -/
  admitted : Nat
  /-- (b): judgment has been entered on the item (for example summary
  judgment). -/
  judgmentEntered : Bool
  /-- (d): the claimant accepted a sum offered in satisfaction of the item. -/
  offerAccepted : Bool
  deriving DecidableEq, Repr

/-- Para 14(7): the part of an item not in dispute. Everything not admitted
is in dispute (a); an item on which judgment has been entered (b), or which
was settled by an accepted offer (d), is wholly out of dispute; an admitted
sum is out of dispute (c). -/
def Item.notInDispute (i : Item) : Nat :=
  if i.judgmentEntered || i.offerAccepted then i.amount else min i.admitted i.amount

/-- The total of a list. -/
def total (xs : List Nat) : Nat := xs.foldr (· + ·) 0

/-- Para 14(7) with r 26.13(2)(a): the money side of a claim made of items,
as a Part 26 `MoneyClaim`. -/
def toMoneyClaim (items : List Item) : MoneyClaim :=
  ⟨total (items.map Item.amount), total (items.map Item.notInDispute), 0, 0, 0, 0⟩

/-- A claim for repairs (£7,000) and loss of use (£5,000): £12,000. -/
def para14_8Items (admittedRepairs : Nat) : List Item :=
  [⟨pounds 7000, admittedRepairs, false, false⟩, ⟨pounds 5000, 0, false, false⟩]

/-- Para 14(8): before any admission the claim is worth £12,000 and is on
the fast track. If the defendant admits the £7,000 repair item before
allocation, the amount in dispute falls to £5,000 and the normal track
becomes the small claims track. -/
example : ({ Claim.moneyOnly (pounds 12000) with money := toMoneyClaim (para14_8Items 0) }).normalTrack
    = .fast := by decide
example : ({ Claim.moneyOnly (pounds 12000) with
    money := toMoneyClaim (para14_8Items (pounds 7000)) }).normalTrack = .smallClaims := by decide

/-- Para 14(10): with several money claims the court generally takes the
largest as the financial value, without aggregating. -/
def largestClaim (cs : List MoneyClaim) : Nat :=
  cs.foldl (fun acc m => max acc m.financialValue) 0

/-- Para 14(10) gives the same figure as the reading of r 26.13(3) taken in
Part 26 for claimants with separate claims (`Part26.valueForAllocation`).
Para 14(10) also covers additional claims, which r 26.13(3) does not. -/
theorem largestClaim_eq (cs : List MoneyClaim) :
    largestClaim cs = valueForAllocation true cs := rfl

/-! ## Para 15: the small claims track -/

/-- Para 15(4)–(5): matters bearing on allocation to the small claims track
beyond the normal track. -/
structure SmallTrackFacts where
  /-- 15(4): a disputed allegation of dishonesty. -/
  disputedDishonesty : Bool
  /-- 15(5): the value is above the r 26.9 limits.

  [QA pd26-para15-5] Para 15(5) says "the limits mentioned in rule
  26.9(1)"; the general limit of £10,000 is in r 26.9(4). -/
  aboveLimit : Bool
  /-- 15(5): the hearing time allowed, in days. -/
  hearingDays : Nat
  deriving DecidableEq, Repr

/-- Para 15(4)–(5): the claim is of a kind usually suitable for the small
claims track: no disputed dishonesty, and, if above the limit, a hearing of
no more than one day. -/
def SmallTrackFacts.usuallySuitable (s : SmallTrackFacts) : Bool :=
  !s.disputedDishonesty && (!s.aboveLimit || decide (s.hearingDays ≤ 1))

/-- Para 15(7): the standard directions for the small claims track.

[QA pd26-para15-7] The paragraph names "Practice Direction 27"; the
directions are in PD 27A Appendix B (r 27.4(3)(a)(ii)). -/
def standardDirectionsSource : String := "Practice Direction 27A, Appendix B"

/-! ## Para 16: the fast track -/

/-- Para 16(3)(a): a trial day is 5 hours. The number of days for a trial of
`hours` hours, part days counting as whole days. -/
def trialDaysFromHours (hours : Nat) : Nat := (hours + 4) / 5

theorem oneDay_iff (h : Nat) : trialDaysFromHours h ≤ 1 ↔ h ≤ 5 := by
  unfold trialDaysFromHours; omega

/-- A trial estimate whose length is given in hours (para 16(3)(a)). -/
def withHours (t : TrialEstimate) (hours : Nat) : TrialEstimate :=
  { t with days := trialDaysFromHours hours }

/-- Para 16(3)(a) with r 26.9(6)(a): a trial expected to take more than
5 hours never meets the fast track criteria. -/
theorem over_five_hours_not_fast (t : TrialEstimate) (h : Nat) (hh : 5 < h) :
    (withHours t h).fastCriteria = false := by
  have : ¬ (trialDaysFromHours h ≤ 1) := by unfold trialDaysFromHours; omega
  simp [TrialEstimate.fastCriteria, withHours, this]

/-- A £20,000 claim with a 5-hour trial is on the fast track; with a 6-hour
trial it is on the intermediate track. -/
example : (Claim.moneyOnly (pounds 20000) (withHours .simple 5)).normalTrack = .fast := by decide
example : (Claim.moneyOnly (pounds 20000) (withHours .simple 6)).normalTrack
    = .intermediate := by decide

/-- Para 16(3)(e): where a counterclaim or additional claim tried with the
claim takes the trial beyond a day, the claim may not be allocated to the
fast track. Para 16(3)(c) is subject to this. -/
abbrev mayAllocateFastWithCounterclaim (hoursWithCounterclaim : Nat) : Prop :=
  trialDaysFromHours hoursWithCounterclaim ≤ 1

/-- Para 16(4): the stages at which fast track directions are given.

[QA pd26-para16-4] The paragraph reads "or at both or and if necessary at
other times". -/
inductive FastDirectionsStage
  | allocation
  | listing
  | other
  deriving DecidableEq, Repr

/-! ## Para 18: the multi-track: where case management happens -/

/-- Para 18: facts about a claim allocated, or about to be allocated, to the
multi-track. -/
structure MultiVenueFacts where
  /-- 18(1)(a): a County Court claim for possession of land, or a demotion
  claim. -/
  possessionOrDemotion : Bool
  /-- 18(1)(b): a County Court Renting Homes possession claim (r 55.30) or a
  prohibited conduct standard contract order claim (r 65.11). -/
  rentingHomes : Bool
  /-- 18(1)(c): dealt with at the Royal Courts of Justice. -/
  atRCJ : Bool
  /-- 18(3): a claim to which Part 49 or any of Parts 58 to 62 applies. -/
  specialistPart : Bool
  /-- 18(4)–(5): issued in, or automatically transferred to, a Civil Trial
  Centre. -/
  atCivilTrialCentre : Bool
  /-- 18(11): the feeder court judge decides, with the agreement of the
  Designated Civil Judge, that the claim stays at the feeder court. -/
  retainedWithDCJAgreement : Bool
  deriving DecidableEq, Repr

/-- Where a multi-track claim is case managed. -/
inductive CMVenue
  | civilTrialCentre
  | feederCourt
  /-- Para 18(2)–(13) does not apply (18(1)). -/
  | outsidePara18
  deriving DecidableEq, Repr

/-- Para 18(1)–(11): where case management takes place.

Modelling choice: the "normally" of para 18(2) and (6) is taken as the
result unless para 18(11) applies; the Designated Civil Judge's power in
para 18(12) to transfer at any time is not modelled. -/
def MultiVenueFacts.venue (f : MultiVenueFacts) : CMVenue :=
  if f.possessionOrDemotion || f.rentingHomes || f.atRCJ then .outsidePara18
  else if f.specialistPart || f.atCivilTrialCentre then .civilTrialCentre
  else if f.retainedWithDCJAgreement then .feederCourt
  else .civilTrialCentre

/-- Para 18(3): a claim under Part 49 or Parts 58–62 is managed at a Civil
Trial Centre even if the feeder court wished to keep it. -/
theorem specialist_at_trial_centre (f : MultiVenueFacts) (h1 : f.possessionOrDemotion = false)
    (h2 : f.rentingHomes = false) (h3 : f.atRCJ = false) (hs : f.specialistPart = true) :
    f.venue = .civilTrialCentre := by
  simp [MultiVenueFacts.venue, h1, h2, h3, hs]

/-- Para 18(11): a claim stays at a feeder court only with the Designated
Civil Judge's agreement. -/
theorem feeder_needs_agreement (f : MultiVenueFacts) (h : f.venue = .feederCourt) :
    f.retainedWithDCJAgreement = true := by
  unfold MultiVenueFacts.venue at h
  split at h
  · cases h
  · split at h
    · cases h
    · split at h
      · assumption
      · cases h

/-- Para 18(13): a feeder court may fix a hearing date at a Civil Trial
Centre only if a judge or listing officer of that Centre gave or confirmed
it. -/
abbrev feederMayFixDate (confirmedByCentre : Bool) : Prop := confirmedByCentre = true

/-! ## Para 19: London hearing centres (r 26.3(6)(c)) -/

/-- County Court hearing centres, with the fourteen listed in para 19. -/
inductive Centre
  | barnet | brentford | bromley | centralLondon | clerkenwellShoreditch | croydon
  | edmonton | kingston | lambeth | mayorsCity | romford | wandsworth | willesden
  | uxbridge
  /-- Any other hearing centre. -/
  | other (n : Nat)
  deriving DecidableEq, Repr

/-- Para 19: the hearing centres referred to in r 26.3(6)(c). -/
def para19 : Centre → Bool
  | .other _ => false
  | _ => true

/-- The r 26.3 facts for a claim started at the Civil National Business
Centre, against an individual for a specified sum, provisionally assigned
to the multi-track, with no other centre named. -/
def cnbcMultiClaim (home : Centre) : CCTransfer Centre :=
  { defendantIndividual := true, specifiedSum := true, homeCourt := home,
    preferredCentre := home, dqCentre := none, startedAtCNBC := true,
    provisionallyMulti := true, listedInPD26 := para19, centralLondon := .centralLondon }

/-- r 26.3(6) with para 19: such a claim goes to the County Court at Central
London where the defendant's home court is one of the para 19 centres. -/
theorem listed_goes_to_central_london (home : Centre) (h : para19 home = true) :
    (cnbcMultiClaim home).destination = .centralLondon := by
  simp [CCTransfer.destination, cnbcMultiClaim, h]

/-- A defendant whose home court is Bromley: the claim goes to Central
London. A defendant whose home court is elsewhere: it goes to the home
court. -/
example : (cnbcMultiClaim .bromley).destination = .centralLondon := rfl
example : (cnbcMultiClaim (.other 7)).destination = .other 7 := rfl

/-! ## Paras 20–24: relevant orders and disposal hearings -/

/-- Para 20(2): how a relevant order may have been obtained. -/
inductive RelevantOrderSource
  | defaultJudgment
  | admission
  | strikeOut
  | summaryJudgment
  | preliminaryIssueOrLiability
  | trial
  deriving DecidableEq, Repr

/-- Para 20(3): what the court is to decide under an order. -/
inductive AmountToDecide
  | debt
  | damages
  | interest
  /-- the taking of an account. -/
  | account
  /-- an inquiry as to any sum due. -/
  | inquiry
  /-- any similar order. -/
  | similar
  /-- an assessment of costs. -/
  | costs
  deriving DecidableEq, Repr

/-- Para 20(1)(a), (3): an order requiring the court to decide an amount is a
relevant order, except an order for the assessment of costs. -/
def isRelevantOrder : AmountToDecide → Bool
  | .costs => false
  | _ => true

/-- Para 22(1): on making a relevant order in a claim not yet allocated
whose value would put it on the small claims track if defended, the court
will normally allocate it to that track. -/
def normallyAllocateSmall (previouslyAllocated wouldBeSmall : Bool) : Bool :=
  !previouslyAllocated && wouldBeSmall

/-- Para 22(2): otherwise the court will not normally allocate to another
track unless the amount is genuinely disputed on substantial grounds or the
dispute is unsuitable for a disposal hearing. -/
def normallyAllocateOther (wouldBeSmall genuinelyDisputed unsuitable : Bool) : Bool :=
  !wouldBeSmall && (genuinelyDisputed || unsuitable)

/-- Para 23(1): a disposal hearing. -/
structure DisposalHearing where
  minutes : Nat
  oralEvidence : Bool
  deriving DecidableEq, Repr

/-- Para 23(1): the normal shape of a disposal hearing: no more than 30
minutes and no oral evidence. -/
def DisposalHearing.normal (d : DisposalHearing) : Bool :=
  decide (d.minutes ≤ 30) && !d.oralEvidence

/-- Para 23(5): unless the claim is on the small claims track, the court
gives judgment for the amount at a disposal hearing only if the claimant's
written evidence was served at least 3 days before the hearing.
`evidenceServed` is `none` where the claimant relies on no written evidence;
para 23(5) speaks of "any written evidence on which the claimant relies",
so the condition is then met. -/
abbrev mayGiveJudgmentAtDisposal (cal : Calendar) (smallClaims : Bool) (hearing : Date)
    (evidenceServed : Option Date) : Prop :=
  smallClaims = true ∨ ∀ d, evidenceServed = some d → atLeastDaysBefore cal 3 hearing d

/-- The last day for serving the evidence before a disposal hearing. -/
def lastServiceDay (cal : Calendar) (hearing : Date) : Option Date :=
  lastDayBefore cal 3 hearing

/-- For a disposal hearing on Monday 8 March 2027, the weekend does not
count, so the 3 clear days are Wednesday 3 to Friday 5 March and the
evidence must be served by Tuesday 2 March. -/
example : lastServiceDay ew (ymd 2027 3 8) = some (ymd 2027 3 2) := by decide
example : mayGiveJudgmentAtDisposal ew false (ymd 2027 3 8) (some (ymd 2027 3 2)) := by decide
example : ¬ mayGiveJudgmentAtDisposal ew false (ymd 2027 3 8) (some (ymd 2027 3 3)) := by decide

/-- For a disposal hearing on Tuesday 30 March 2027, Good Friday (26 March),
the weekend and Easter Monday (29 March) do not count, so the evidence must
be served by Monday 22 March. -/
example : lastServiceDay ew (ymd 2027 3 30) = some (ymd 2027 3 22) := by decide

/-- On the small claims track the 3-day condition does not apply. -/
theorem small_claims_no_notice (cal : Calendar) (h : Date) (e : Option Date) :
    mayGiveJudgmentAtDisposal cal true h e := Or.inl rfl

/-- Para 24: who may decide the amount under a relevant order. -/
inductive Judge
  | master
  | districtJudge
  | circuitJudge
  | highCourtJudge
  deriving DecidableEq, Repr

/-- Para 24: unless the court otherwise directs, a Master or District Judge
may decide the amount whatever the value and track. Other judges' powers
are outside the paragraph.

[QA pd26-para24] The paragraph ends with a stray closing quotation mark. -/
def mayDecideAmount (j : Judge) (courtDirectsOtherwise : Bool) (_value : Nat) (_track : Track) :
    Bool :=
  !courtDirectsOtherwise && (j == .master || j == .districtJudge)

/-- A District Judge may decide the amount of a £500,000 multi-track claim. -/
example : mayDecideAmount .districtJudge false (pounds 500000) .multi = true := rfl

end PD26
end CPR
