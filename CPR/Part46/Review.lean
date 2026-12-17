import CPR.Part02.Time

/-!
# CPR Part 46, Sections V–IX: judicial review, IPEC, environmental review
# and Aarhus Convention costs (rr 46.15–46.28)

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/46>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part-46-costs-special-cases>
(page "Updated: Sunday, 1 October 2023"); the IPEC stage maxima are from
Practice Direction 46 para 11.1, Tables A and B (page "Updated: Saturday,
6 April 2024"), because r 46.21(3) cannot be applied without them.

The rule-status table for the whole Part is in `CPR/Part46/Main.lean`. This
file type-checks on its own and does not import it. All sums are in whole
**pounds** (`Nat`).

## Source check

The model follows the legislation.gov.uk text of Sections V–IX
(<https://www.legislation.gov.uk/uksi/1998/3132/part/46>, current to
14 December 2026). Section IX was inserted by S.I. 2023/572 r 16(6),
1 October 2023. The IPEC overall caps (r 46.21(1): £60,000 / £30,000) and the PD 46 para 11.1 Tables A and B
match the current PD 46 page.

## Points in the official text

* [QA r46-23-3] r 46.23(3): "The court may make an order for costs against
  a party if satisfied that the conduct of a party or that party’s legal
  representative, before or during the proceedings, was unreasonable or
  improper." The second "a party" is indefinite, so read literally any
  party's conduct would found an order against any other party
  (`EnvironmentalReview.Proposed.mayOrder`,
  `EnvironmentalReview.conduct_readings_differ`).
* [QA r46-23-4-a] r 46.23(4)(a): "the court makes an order under paragraph
  (2) against a legally represented party". Paragraph (2) confers no
  power: it provides that no party "is entitled to an order for costs
  against any other party"; the power is in paragraph (3). Present in S.I.
  2022/783 r 18(2) as made (`EnvironmentalReview.notifiedInTime`,
  `EnvironmentalReview.literal_duty_never_arises`).

Sections V–IX are each in their own namespace (`Interveners`,
`CostsCapping`, `IPEC`, `EnvironmentalReview`, `Aarhus`) so that nothing here
clashes with `Main.lean`.
-/

namespace CPR
namespace Part46

open Date Part02

/-! # Section V: r 46.15, costs against interveners in judicial review -/

namespace Interveners

/-- r 46.15: an application for an intervener to pay costs under s 87
Criminal Justice and Courts Act 2015. -/
structure Application where
  /-- r 46.15(1): the applicant is a "relevant party" within s 87. -/
  applicantIsRelevantParty : Bool
  /-- The respondent to the application is an "intervener" within s 87. -/
  respondentIsIntervener : Bool
  deriving Repr

/-- r 46.15(2): who may apply. (Whether to order costs is governed by s 87
itself and is not modelled.) -/
def Application.mayApply (a : Application) : Bool :=
  a.applicantIsRelevantParty && a.respondentIsIntervener

end Interveners

/-! # Section VI: judicial review costs capping orders (rr 46.16–46.19) -/

namespace CostsCapping

/-- r 46.16: the two kinds of costs capping order. -/
inductive Kind
  /-- r 46.16(1)(a): made by the High Court or Court of Appeal under ss 88–90
  CJCA 2015. -/
  | judicialReview
  /-- r 46.16(2): an order under r 3.19. -/
  | rule3_19
  deriving DecidableEq, Repr

/-- r 46.16(2): Section VI applies to JR costs capping orders only. -/
def sectionApplies : Kind → Bool
  | .judicialReview => true
  | .rule3_19 => false

/-- r 46.17: an application for a JR costs capping order. -/
structure Application where
  /-- r 46.17(1)(a). -/
  onNotice : Bool
  /-- r 46.17(1)(a): in accordance with Part 23 (subject to (2)–(3)). -/
  part23 : Bool
  /-- r 46.17(1)(b)(i): why an order should be made, having regard to
  s 88(6)–(8) and s 89(1) CJCA 2015. -/
  evidenceWhy : Bool
  /-- r 46.17(1)(b)(ii): summary of the applicant's financial resources. -/
  financialSummary : Bool
  /-- r 46.17(1)(b)(iii): the costs and disbursements the parties are likely
  to incur. -/
  likelyCosts : Bool
  /-- r 46.17(1)(b)(iv) applies only to a body corporate. -/
  bodyCorporate : Bool
  /-- r 46.17(1)(b)(iv): whether it can demonstrate that it is likely to have
  resources to meet liabilities. -/
  resourcesStatement : Bool
  /-- r 46.17(2): application notice and supporting documents (other than the
  financial summary) served on every other party. -/
  servedOnEveryParty : Bool
  /-- r 46.17(2)–(3): the financial summary was served on every other party,
  or the court dispensed with serving it on those it was not served on. -/
  summaryServedOrDispensed : Bool
  /-- r 46.18: the evidence says the body corporate is *unable* to
  demonstrate that it is likely to have the resources. -/
  statesUnable : Bool
  deriving Repr

namespace Application

/-- r 46.17(1)(b): the evidence is complete. -/
def evidenceComplete (a : Application) : Bool :=
  a.evidenceWhy && a.financialSummary && a.likelyCosts
    && (!a.bodyCorporate || a.resourcesStatement)

/-- r 46.17(1)–(3): the application is properly made. -/
def valid (a : Application) : Bool :=
  a.onNotice && a.part23 && a.evidenceComplete && a.servedOnEveryParty
    && a.summaryServedOrDispensed

/-- r 46.18: the court must consider directions about the applicant's members
and their ability to provide financial support. -/
def mustConsiderMemberDirections (a : Application) : Bool :=
  a.bodyCorporate && a.resourcesStatement && a.statesUnable

end Application

/-- An individual applicant need not address r 46.17(1)(b)(iv). -/
theorem individual_no_resources_statement (a : Application) (h : a.bodyCorporate = false) :
    a.evidenceComplete = (a.evidenceWhy && a.financialSummary && a.likelyCosts) := by
  simp [Application.evidenceComplete, h]

/-- r 46.18 never applies to an individual. -/
theorem no_member_directions_for_individual (a : Application) (h : a.bodyCorporate = false) :
    a.mustConsiderMemberDirections = false := by
  simp [Application.mustConsiderMemberDirections, h]

/-- An application without notice is never properly made. -/
theorem without_notice_invalid (a : Application) (h : a.onNotice = false) :
    a.valid = false := by
  simp [Application.valid, h]

/-- r 46.19: an application to vary a JR costs capping order. -/
structure VariationApplication where
  onNotice : Bool
  part23 : Bool
  /-- r 46.19(2): notice and supporting documents served on every other
  party (apart from any financial summary). -/
  servedOnEveryParty : Bool
  /-- r 46.19(3): any financial summary served, or service dispensed with. -/
  summaryServedOrDispensed : Bool
  deriving Repr

def VariationApplication.valid (v : VariationApplication) : Bool :=
  v.onNotice && v.part23 && v.servedOnEveryParty && v.summaryServedOrDispensed

end CostsCapping

/-! # Section VII: IPEC scale costs (rr 46.20–46.22) -/

namespace IPEC

/-- r 46.20(2): the facts that take a case outside Section VII. -/
structure Case where
  /-- r 46.20(2)(a): a party's conduct amounts to an abuse of process. -/
  abuse : Bool
  /-- r 46.20(2)(b): a patent, registered design or registered trade mark
  whose validity was certified in earlier proceedings. -/
  certifiedValidity : Bool
  deriving Repr

/-- r 46.20(1)–(2). -/
def Case.sectionApplies (c : Case) : Bool := !c.abuse && !c.certifiedValidity

/-- r 46.21(1): the two phases. -/
inductive Phase
  /-- r 46.21(1)(a): final determination of liability. -/
  | liability
  /-- r 46.21(1)(b): inquiry as to damages or account of profits. -/
  | inquiry
  deriving DecidableEq, Repr

/-- r 46.21(1): the overall caps, in pounds. -/
def overallCap : Phase → Nat
  | .liability => 60000
  | .inquiry => 30000

/-- PD 46 para 11.1, Table A: stages up to the determination of liability. -/
inductive StageA
  | particularsOfClaim
  | defenceAndCounterclaim
  | replyAndDefenceToCounterclaim
  | replyToDefenceToCounterclaim
  | cmc
  | application
  | disclosure
  | experiments
  | witnessStatements
  | expertsReport
  | trialAndJudgment
  | paperDetermination
  deriving DecidableEq, Repr

/-- Table A maxima (pounds). -/
def StageA.max : StageA → Nat
  | .particularsOfClaim => 9000
  | .defenceAndCounterclaim => 8000
  | .replyAndDefenceToCounterclaim => 7000
  | .replyToDefenceToCounterclaim => 3500
  | .cmc => 6000
  | .application => 4000
  | .disclosure => 6000
  | .experiments => 3000
  | .witnessStatements => 8000
  | .expertsReport => 9000
  | .trialAndJudgment => 20000
  | .paperDetermination => 5500

def StageA.all : List StageA :=
  [.particularsOfClaim, .defenceAndCounterclaim, .replyAndDefenceToCounterclaim,
   .replyToDefenceToCounterclaim, .cmc, .application, .disclosure, .experiments,
   .witnessStatements, .expertsReport, .trialAndJudgment, .paperDetermination]

/-- PD 46 para 11.1, Table B: stages of an inquiry or account. -/
inductive StageB
  | pointsOfClaim
  | pointsOfDefence
  | cmc
  | application
  | disclosure
  | witnessStatements
  | expertsReport
  | trialAndJudgment
  | paperDetermination
  deriving DecidableEq, Repr

/-- Table B maxima (pounds). -/
def StageB.max : StageB → Nat
  | .pointsOfClaim => 4000
  | .pointsOfDefence => 4000
  | .cmc => 5000
  | .application => 3000
  | .disclosure => 3000
  | .witnessStatements => 6000
  | .expertsReport => 7000
  | .trialAndJudgment => 10000
  | .paperDetermination => 3000

def StageB.all : List StageB :=
  [.pointsOfClaim, .pointsOfDefence, .cmc, .application, .disclosure,
   .witnessStatements, .expertsReport, .trialAndJudgment, .paperDetermination]

/-- Sum of a list of amounts. -/
def total : List Nat → Nat
  | [] => 0
  | x :: xs => x + total xs

/-- r 46.21(3)–(4): the scale costs for a list of (stage, amount the court
would otherwise award), each capped at the stage maximum.

Modelling choice: a stage may appear more than once (e.g. several
applications), each occurrence capped separately. -/
def stageCapped {σ : Type} (max : σ → Nat) (claims : List (σ × Nat)) : Nat :=
  total (claims.map fun p => min p.2 (max p.1))

/-- r 46.21(1)–(2): the net scale costs a party may be ordered to pay in a
phase. Set-off under r 44.12(a) is applied first (`owed` against
`setOff`), and the overall cap then applies to the net figure. -/
def netCapped (ph : Phase) (owed setOff : Nat) : Nat := min (owed - setOff) (overallCap ph)

/-- r 46.21(5)–(6), r 46.22: amounts recoverable in addition to the capped
scale costs. -/
structure Extras where
  /-- r 46.21(5)(a). -/
  courtFees : Nat
  /-- r 46.21(5)(b). -/
  enforcement : Nat
  /-- r 46.21(5)(c). -/
  wastedCosts : Nat
  /-- r 46.21(6): VAT on the scale costs. -/
  vat : Nat
  /-- r 46.22: costs under r 63.26(2) (unreasonable behaviour on an
  application). -/
  rule63_26 : Nat
  deriving Repr

def Extras.sum (e : Extras) : Nat :=
  e.courtFees + e.enforcement + e.wastedCosts + e.vat + e.rule63_26

/-- The total a party may be ordered to pay for a phase. -/
def totalPayable (ph : Phase) (owed setOff : Nat) (e : Extras) : Nat :=
  netCapped ph owed setOff + e.sum

/-- **r 46.21(1)**: scale costs on liability never exceed £60,000. -/
theorem liability_cap (owed setOff : Nat) : netCapped .liability owed setOff ≤ 60000 :=
  Nat.min_le_right _ _

/-- **r 46.21(1)**: scale costs on an inquiry never exceed £30,000. -/
theorem inquiry_cap (owed setOff : Nat) : netCapped .inquiry owed setOff ≤ 30000 :=
  Nat.min_le_right _ _

/-- Only the extras can take the total above the cap. -/
theorem total_le (ph : Phase) (owed setOff : Nat) (e : Extras) :
    totalPayable ph owed setOff e ≤ overallCap ph + e.sum := by
  unfold totalPayable netCapped; omega

/-- The Table A maxima add up to £89,000, so the £60,000 cap stops every
stage being recovered in full; Table B adds up to £45,000 against
£30,000. -/
example : total (StageA.all.map StageA.max) = 89000 := by decide
example : total (StageB.all.map StageB.max) = 45000 := by decide

/-- A claimant who wins on liability after a full trial, with every stage at
its maximum, recovers £60,000 (plus extras). -/
example : netCapped .liability (stageCapped StageA.max (StageA.all.map fun s => (s, 100000))) 0
    = 60000 := by decide

/-- £70,000 owed on liability, £15,000 owed back on an application: net
£55,000, under the cap. Without the set-off the cap would have applied. -/
example : netCapped .liability 70000 15000 = 55000 := by decide
example : netCapped .liability 70000 0 = 60000 := by decide

/-- A particulars of claim stage costing £12,000 is allowed at £9,000. -/
example : stageCapped StageA.max [(.particularsOfClaim, 12000)] = 9000 := by decide

end IPEC

/-! # Section VIII: environmental review costs (r 46.23) -/

namespace EnvironmentalReview

/-- r 46.23(1): "party" includes an intervener or interested party. -/
inductive Role
  | claimant
  | defendant
  | intervener
  | interestedParty
  deriving DecidableEq, Repr

/-- A proposed costs order in a claim for environmental review (Part 54
Section III). -/
structure Proposed where
  /-- The party who would pay (any `Role` counts as a party, r 46.23(1)). -/
  payer : Role
  /-- r 46.23(3): the court is satisfied that the conduct of the paying party
  or its legal representative, before or during the proceedings, was
  unreasonable or improper.

  [QA r46-23-3] Modelling choice: the rule says "an order for costs against
  a party if satisfied that the conduct of a party or that party’s legal
  representative, before or during the proceedings, was unreasonable or
  improper". The second "a party" is read as the party against whom the
  order is made; read literally it could be any party
  (`conduct_readings_differ`). -/
  unreasonableOrImproper : Bool
  deriving Repr

/-- r 46.23(2)–(3): a costs order between parties may be made only on
unreasonable or improper conduct. -/
def Proposed.mayOrder (p : Proposed) : Bool := p.unreasonableOrImproper

/-- The default is no order for costs, whoever wins. -/
theorem no_costs_without_misconduct (p : Proposed) (h : p.unreasonableOrImproper = false) :
    p.mayOrder = false := h

/-- [QA r46-23-3] Whose conduct was unreasonable or improper. -/
structure Conduct where
  /-- The party against whom the order is sought, or its representative. -/
  payingParty : Bool
  /-- Some other party, or its representative. -/
  otherParty : Bool
  deriving DecidableEq, Repr

/-- [QA r46-23-3] r 46.23(3) read literally: "the conduct of a party" is the
conduct of any party. -/
def Conduct.mayOrderLiteral (c : Conduct) : Bool := c.payingParty || c.otherParty

/-- [QA r46-23-3] The reading the model adopts: the paying party's own
conduct. -/
def Conduct.mayOrderIntended (c : Conduct) : Bool := c.payingParty

/-- [QA r46-23-3] Where only another party behaved unreasonably, the literal
words allow an order against a party whose own conduct was proper; the
adopted reading does not. -/
theorem conduct_readings_differ :
    (Conduct.mk false true).mayOrderLiteral = true ∧
      (Conduct.mk false true).mayOrderIntended = false := ⟨rfl, rfl⟩

/-- r 46.23(4): a represented party absent when the order is made must be
notified in writing by the representative within 7 days after the
representative receives notice of the order.

[QA r46-23-4-a] Modelling choice: r 46.23(4)(a) reads "the court makes an
order under paragraph (2) against a legally represented party", but
paragraph (2) confers no power; it is read as an order made under
paragraph (3). The same cross-reference is in S.I. 2022/783 r 18(2) as
made (`literal_duty_never_arises`). -/
abbrev notifiedInTime (cal : Calendar) (repReceived notified : Date) : Prop :=
  withinDaysAfter cal 7 repReceived notified

/-- Received on Thursday 24 December 2026; notification by Thursday
31 December (Christmas Day counts, the period exceeding 5 days). -/
example : notifiedInTime Calendar.englandWales (Date.ofYMD 2026 12 24) (Date.ofYMD 2026 12 31) := by
  decide
example : ¬ notifiedInTime Calendar.englandWales (Date.ofYMD 2026 12 24) (Date.ofYMD 2027 1 1) := by
  decide

/-- [QA r46-23-4-a] The paragraph of r 46.23 under which a costs order is
said to be made. -/
inductive Para
  | two
  | three
  deriving DecidableEq, Repr

/-- [QA r46-23-4-a] Only paragraph (3) confers a power to order costs;
paragraph (2) says no party "is entitled to an order for costs". -/
def Para.confersPower : Para → Bool
  | .two => false
  | .three => true

/-- [QA r46-23-4-a] r 46.23(4)(a) as printed: the duty attaches to "an order
under paragraph (2)". -/
def Para.dutyLiteral (p : Para) : Bool := p == .two

/-- [QA r46-23-4-a] The reading the model adopts: an order under
paragraph (3). -/
def Para.dutyIntended (p : Para) : Bool := p == .three

/-- [QA r46-23-4-a] Read as printed, the notification duty never attaches to
an order the court has power to make; on the adopted reading it attaches
to every such order. -/
theorem literal_duty_never_arises (p : Para) (h : p.confersPower = true) :
    p.dutyLiteral = false ∧ p.dutyIntended = true := by
  cases p <;> simp_all [Para.confersPower, Para.dutyLiteral, Para.dutyIntended]

end EnvironmentalReview

/-! # Section IX: costs limits in Aarhus Convention claims (rr 46.24–46.28) -/

namespace Aarhus

/-! ## r 46.24: scope -/

/-- The form of the proceedings. -/
inductive Form
  | judicialReview
  | statutoryReview
  /-- r 46.24(3): an appeal under s 289(1) Town and Country Planning Act
  1990, treated as a review under statute. -/
  | appealTCPA289
  /-- r 46.24(3): an appeal under s 65(1) Planning (Listed Buildings and
  Conservation Areas) Act 1990, treated as a review under statute. -/
  | appealListedBuildings65
  /-- Any other appeal: outside Section IX (r 46.24(3)). -/
  | otherAppeal
  deriving DecidableEq, Repr

def Form.inScope : Form → Bool
  | .otherAppeal => false
  | _ => true

/-- r 46.24(2)(a): the elements of an Aarhus Convention claim. -/
structure ClaimFacts where
  /-- Brought by one or more members of the public (r 46.24(2)(b)). -/
  byMembersOfPublic : Bool
  form : Form
  /-- Challenges the legality of a decision, act or omission of a body
  exercising public functions. -/
  challengesPublicBody : Bool
  /-- Within the scope of Article 9(1), 9(2) or 9(3) of the Convention. -/
  withinArticle9 : Bool
  deriving Repr

def ClaimFacts.isAarhusClaim (c : ClaimFacts) : Bool :=
  c.byMembersOfPublic && c.form.inScope && c.challengesPublicBody && c.withinArticle9

/-! ## r 46.25: which claimants are protected -/

/-- r 46.26(2): the capacity in which a claimant claims. -/
inductive Capacity
  /-- r 46.26(2)(a): only as an individual, not as or for a business or other
  legal person. -/
  | individual
  /-- r 46.26(2)(b): all other cases. -/
  | other
  deriving DecidableEq, Repr

structure Claimant where
  memberOfPublic : Bool
  capacity : Capacity
  /-- r 46.25(1)(a): stated in the claim form that the claim is an Aarhus
  Convention claim. -/
  statedAarhus : Bool
  /-- r 46.25(1)(b): filed and served a schedule of financial resources with
  the claim form. -/
  scheduleFiledAndServed : Bool
  /-- r 46.25(1)(b): verified by a statement of truth. -/
  scheduleVerified : Bool
  /-- r 46.25(1)(b)(i): significant assets, liabilities, income, expenditure. -/
  scheduleHasMeans : Bool
  /-- r 46.25(1)(b)(ii): aggregate financial support provided and likely. -/
  scheduleHasSupport : Bool
  /-- r 46.25(2): stated that the claimant does not wish rr 46.26–46.28 to
  apply. -/
  optedOut : Bool
  deriving Repr

namespace Claimant

/-- r 46.25(1). -/
def compliedWith46_25_1 (c : Claimant) : Bool :=
  c.statedAarhus && c.scheduleFiledAndServed && c.scheduleVerified
    && c.scheduleHasMeans && c.scheduleHasSupport

/-- r 46.25(1)–(3): rr 46.26–46.28 apply to costs payable by or to this
claimant. -/
def isProtected (c : Claimant) : Bool :=
  c.memberOfPublic && c.compliedWith46_25_1 && !c.optedOut

end Claimant

/-! ## r 46.28(1): a defendant's challenge -/

structure Challenge where
  /-- r 46.28(1)(a)(i): denied in the acknowledgment of service. -/
  deniedInAoS : Bool
  /-- r 46.28(1)(a)(ii): grounds set out there. -/
  groundsGiven : Bool
  /-- r 46.28(1)(b): the court has determined the claim is not an Aarhus
  Convention claim. -/
  determinedNotAarhus : Bool
  deriving Repr

def Challenge.succeeds (ch : Challenge) : Bool :=
  ch.deniedInAoS && ch.groundsGiven && ch.determinedNotAarhus

/-- No challenge at all. -/
def Challenge.none : Challenge := ⟨false, false, false⟩

/-- rr 46.25, 46.28(1): the limits apply between this claimant and the
defendants. -/
def limitsApply (c : Claimant) (ch : Challenge) : Bool := c.isProtected && !ch.succeeds

/-- A denial made only later (not in the acknowledgment of service) cannot
displace the limits under r 46.28(1). -/
theorem late_denial_ineffective (c : Claimant) (ch : Challenge) (hp : c.isProtected = true)
    (h : ch.deniedInAoS = false) : limitsApply c ch = true := by
  simp [limitsApply, Challenge.succeeds, hp, h]

/-- A claimant who opts out loses the limits (and so does the defendant, in
relation to costs payable to that claimant: r 46.25(2)–(3)). -/
theorem opt_out_no_limits (c : Claimant) (ch : Challenge) (h : c.optedOut = true) :
    limitsApply c ch = false := by
  simp [limitsApply, Claimant.isProtected, h]

/-! ## r 46.26: the limits -/

/-- The party whose liability is limited. -/
inductive Payer
  | claimant (cap : Capacity)
  | defendant
  deriving DecidableEq, Repr

/-- **r 46.26(2)–(3)**: the default limits, in pounds. -/
def defaultLimit : Payer → Nat
  | .claimant .individual => 5000
  | .claimant .other => 10000
  | .defendant => 35000

/-- A limit after any r 46.27 variation. -/
inductive Limit
  | pounds (n : Nat)
  /-- r 46.27(1): the limit removed altogether. -/
  | removed
  deriving DecidableEq, Repr

/-- The limit for a payer, after any variation. -/
def effectiveLimit (p : Payer) (variation : Option Limit) : Limit :=
  variation.getD (.pounds (defaultLimit p))

/-- What the payer can be made to pay against an aggregate liability. -/
def Limit.apply : Limit → Nat → Nat
  | .pounds c, x => min x c
  | .removed, x => x

/-- Sum of a list of amounts. -/
def total : List Nat → Nat
  | [] => 0
  | x :: xs => x + total xs

/-- **r 46.26(1), (4)**: the total a payer can be made to pay across all the
costs orders in favour of the receiving parties (`orders`), where the limits
apply; otherwise the orders in full. -/
def payable (applies : Bool) (p : Payer) (variation : Option Limit) (orders : List Nat) : Nat :=
  if applies then (effectiveLimit p variation).apply (total orders) else total orders

/-- **r 46.26(2)(a), (4)**: an individual claimant (with no variation) never
pays more than £5,000, however many defendants and interested parties
recover costs against her. -/
theorem individual_claimant_cap (orders : List Nat) :
    payable true (.claimant .individual) none orders ≤ 5000 := by
  simp [payable, effectiveLimit, defaultLimit, Limit.apply]; omega

/-- r 46.26(2)(b): any other claimant never pays more than £10,000. -/
theorem other_claimant_cap (orders : List Nat) :
    payable true (.claimant .other) none orders ≤ 10000 := by
  simp [payable, effectiveLimit, defaultLimit, Limit.apply]; omega

/-- r 46.26(3): a defendant never pays more than £35,000 under the limit. -/
theorem defendant_cap (orders : List Nat) :
    payable true .defendant none orders ≤ 35000 := by
  simp [payable, effectiveLimit, defaultLimit, Limit.apply]; omega

/-- The limits are never more generous to a claimant than to a defendant
(£5,000 ≤ £10,000 ≤ £35,000). -/
theorem limits_ordered :
    defaultLimit (.claimant .individual) ≤ defaultLimit (.claimant .other) ∧
    defaultLimit (.claimant .other) ≤ defaultLimit .defendant := by decide

/-- A limit never increases what a party pays. -/
theorem limit_never_increases (applies : Bool) (p : Payer) (v : Option Limit)
    (orders : List Nat) : payable applies p v orders ≤ total orders := by
  unfold payable
  split
  · cases effectiveLimit p v with
    | pounds c => simp [Limit.apply]; omega
    | removed => simp [Limit.apply]
  · exact Nat.le_refl _

/-- r 46.28(3)(b): where the court holds the claim *is* an Aarhus Convention
claim, the defendant's liability for the claimant's costs of that issue is
enforceable on top of the r 46.26(3) limit. -/
def defendantTotal (variation : Option Limit) (orders : List Nat)
    (determinationCosts : Nat) : Nat :=
  payable true .defendant variation orders + determinationCosts

/-! ### Worked examples (pounds) -/

/-- An individual ordered to pay £12,000 to the defendant and £3,000 to an
interested party pays £5,000 in total. -/
example : payable true (.claimant .individual) none [12000, 3000] = 5000 := by decide
/-- An environmental charity (not claiming as an individual) with the same
orders pays £10,000. -/
example : payable true (.claimant .other) none [12000, 3000] = 10000 := by decide
/-- A defendant ordered to pay £50,000 pays £35,000. -/
example : payable true .defendant none [50000] = 35000 := by decide
/-- A defendant whose challenge to Aarhus status failed pays £35,000 plus the
claimant's £4,000 costs of the challenge. -/
example : defendantTotal none [50000] 4000 = 39000 := by decide
/-- Under the limit, the order is paid in full. -/
example : payable true (.claimant .individual) none [3200] = 3200 := by decide
/-- Where the limit is varied down to £2,000 for an individual of modest
means, the individual pays £2,000. -/
example : payable true (.claimant .individual) (some (.pounds 2000)) [12000] = 2000 := by decide
/-- A claimant who opted out pays in full. -/
example : payable false (.claimant .individual) none [12000] = 12000 := by decide

/-! ## r 46.27: varying the limits -/

/-- r 46.27(3)–(4): the facts on which "prohibitively expensive" turns, in
one scenario (with or without the proposed variation). -/
structure CostsScenario where
  /-- r 46.27(3): likely costs, including court fees payable by the claimant. -/
  likelyCosts : Nat
  /-- The claimant's own financial resources. -/
  resources : Nat
  /-- r 46.27(4): financial support any person has provided or is likely to
  provide. -/
  support : Nat
  /-- r 46.27(3)(b): the likely costs are objectively unreasonable having
  regard to (i) the situation of the parties, (ii) prospects of success,
  (iii) importance to the claimant, (iv) importance for the environment,
  (v) complexity of law and procedure, (vi) whether the claim is frivolous. -/
  objectivelyUnreasonable : Bool
  deriving Repr

/-- r 46.27(3): proceedings are prohibitively expensive. -/
def CostsScenario.prohibitive (s : CostsScenario) : Bool :=
  decide (s.resources + s.support < s.likelyCosts) || s.objectivelyUnreasonable

inductive Applicant
  | claimant
  | defendant
  deriving DecidableEq, Repr

/-- When the application is made (r 46.27(5)–(6)). -/
inductive Timing
  /-- r 46.27(5)(a): in the claim form. -/
  | claimForm
  /-- r 46.27(5)(b): in the acknowledgment of service. -/
  | acknowledgment
  /-- r 46.27(6): at a later stage; the flag says whether there has been a
  significant change in circumstances. -/
  | later (significantChange : Bool)
  deriving DecidableEq, Repr

/-- An application to vary (r 46.27(2)). -/
structure Variation where
  applicant : Applicant
  timing : Timing
  /-- r 46.27(5)(a)–(b), (7)(a)(ii), (7)(b): the required reasons are given. -/
  reasonsGiven : Bool
  /-- r 46.27(7)(a)(i): a revised schedule of resources, or confirmation that
  they have not changed (claimant's later application). -/
  revisedSchedule : Bool
  /-- r 46.27(2)(b): the variation would reduce a claimant's maximum
  liability or increase a defendant's. -/
  favoursClaimant : Bool
  /-- The position if the variation is made. -/
  withVariation : CostsScenario
  /-- The position if it is not. -/
  withoutVariation : CostsScenario
  deriving Repr

namespace Variation

/-- r 46.27(5)–(7): the application is properly made. -/
def properlyMade (v : Variation) : Bool :=
  match v.applicant, v.timing with
  | .claimant, .claimForm => v.reasonsGiven
  | .defendant, .acknowledgment => v.reasonsGiven
  | .claimant, .later sc => sc && v.reasonsGiven && v.revisedSchedule
  | .defendant, .later sc => sc && v.reasonsGiven
  | _, _ => false

/-- **r 46.27(2)**: the court may vary (or remove) a limit only on a proper
application and if satisfied of (a) and, for a variation favouring the
claimant, (b). -/
def mayVary (v : Variation) : Bool :=
  v.properlyMade && !v.withVariation.prohibitive
    && (!v.favoursClaimant || v.withoutVariation.prohibitive)

end Variation

/-- A variation can never make the proceedings prohibitively expensive for
the claimant. -/
theorem never_prohibitive (v : Variation) (h : v.mayVary = true) :
    v.withVariation.prohibitive = false := by
  simp [Variation.mayVary] at h; simp [h.1.2]

/-- A claimant who seeks a lower limit must show that without it the
proceedings would be prohibitively expensive. -/
theorem reduction_needs_prohibitive (v : Variation) (hf : v.favoursClaimant = true)
    (h : v.mayVary = true) : v.withoutVariation.prohibitive = true := by
  simp [Variation.mayVary, hf] at h; exact h.2

/-- A late application without a significant change of circumstances fails. -/
theorem late_without_change (v : Variation) (h : v.timing = .later false) :
    v.mayVary = false := by
  cases ha : v.applicant <;>
    simp [Variation.mayVary, Variation.properlyMade, ha, h]

/-- A claimant cannot apply to vary in the acknowledgment of service (nor a
defendant in the claim form). -/
theorem wrong_document (v : Variation) (ha : v.applicant = .claimant)
    (ht : v.timing = .acknowledgment) : v.mayVary = false := by
  simp [Variation.mayVary, Variation.properlyMade, ha, ht]

/-- Third-party support counts: £20,000 likely costs against £8,000 of the
claimant's own money and £15,000 promised by supporters is not prohibitive
on the financial test. -/
example : (CostsScenario.mk 20000 8000 15000 false).prohibitive = false := by decide
example : (CostsScenario.mk 20000 8000 0 false).prohibitive = true := by decide

/-! ## r 46.28(2)–(3): determining whether the claim is an Aarhus claim -/

/-- r 46.28(3): the presumptive costs order on the determination ("except
for good reason"). -/
inductive DeterminationCosts
  /-- (a): no order for costs. -/
  | noOrder
  /-- (b): defendant pays the claimant's costs on the standard basis,
  enforceable beyond the r 46.26(3) limit. -/
  | defendantPaysStandardBasis
  deriving DecidableEq, Repr

def determinationCosts (heldAarhus : Bool) : DeterminationCosts :=
  if heldAarhus then .defendantPaysStandardBasis else .noOrder

/-- A defendant who loses the challenge can end up paying more than £35,000. -/
theorem failed_challenge_can_exceed_cap :
    ∃ orders d, 35000 < defendantTotal none orders d := ⟨[35000], 1, by decide⟩

end Aarhus

end Part46
end CPR
