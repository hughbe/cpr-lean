import CPR.Part02.Time
import CPR.Basic.Track

/-!
# CPR Part 3: The Court's Case Management Powers

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/3>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part03>
(page "Updated: Tuesday, 5 September 2023"; the text on the page already
includes later amendments such as the intermediate track in r 3.1A(3) and the
SLAPP ground in r 3.4(2)(d); the model follows legislation.gov.uk).

This file covers Section I (case management, rr 3.1–3.11). Sections II and
III (costs management, rr 3.12–3.18, and costs capping, rr 3.19–3.21) are in
`CPR/Part03/Costs.lean`, which type-checks on its own. The table below covers
the whole Part.

This file does not import Part 1; where a rule refers to the overriding
objective, the docstring says so and the model does not use it.

| Rule | Subject | Status | Where |
|---|---|---|---|
| r 3.1 | General powers of management | partial: list of powers, r 3.1(2)(a) late extension, r 3.1(5)–(6A) payment into court; the open-ended (2)(p), (4), (7), (8) are structural | Main |
| r 3.1A | Unrepresented parties | formalised (when it applies; standard directions by track); (4)–(5) structural | Main |
| r 3.2 | Court officer may refer to a judge | structural | Main |
| r 3.3 | Orders of the court's own initiative | formalised: 3 days' notice (3), 7-day set-aside application (6), oral hearing unless TWM (7), TWM duties (9); (8) structural | Main |
| r 3.4 | Strike out | formalised: grounds (2)(a)–(d), stay of second claim (4), TWM (6), no defence needed (7); (3), (5) structural | Main |
| r 3.5 | Judgment after striking out under an "unless" order | formalised: when a request (vs Part 23 application) is available | Main |
| r 3.5A | CNBC: claim sent to preferred hearing centre | formalised | Main |
| r 3.6 | Setting aside judgment under r 3.5 | formalised: 14-day limit, mandatory set-aside, r 3.9 otherwise | Main |
| r 3.6A | CNBC: transfer on set-aside application | formalised | Main |
| r 3.7 | Non-payment of fees by claimant | formalised (automatic strike-out, costs, conditional relief period); (1)(a)–(c) omitted on the page | Main |
| r 3.7A1 | Non-payment of trial fee by claimant | formalised (same model); definitions and notice duties (1)–(6) structural | Main |
| r 3.7A | Non-payment of fees by defendant (counterclaim) | formalised (same model) | Main |
| r 3.7AA | Non-payment of trial fee by defendant (counterclaim alone) | formalised (same model) | Main |
| r 3.7B | Dishonoured cheque | formalised | Main |
| r 3.8 | Sanctions have effect unless relief; agreed extensions | formalised: (1)–(4), including the 28-day bound | Main |
| r 3.9 | Relief from sanctions | partial: evidence requirement and mandatory considerations; the weighing is a discretion and is not modelled | Main |
| r 3.10 | Errors of procedure | formalised | Main |
| r 3.11 | Civil restraint orders | structural (content is in PD 3C, which is modelled in `CPR/PD/PD03C.lean`) | Main |
| r 3.12 | Application of costs management | formalised (£10m thresholds, dates, exceptions, r 3.12(1A)) | Costs |
| r 3.13 | Filing budgets and budget discussion reports | formalised (who, when: DQ or 21 days; BDR 7 days; form) | Costs |
| r 3.14 | Failure to file a budget | formalised | Costs |
| r 3.15 | Costs management orders | formalised: when a CMO must be made, r 3.15(5) caps; (3), (4), (6)–(8) structural | Costs |
| r 3.15A | Variation of budgets | partial: contents of particulars, outcomes, (6) window; "significant developments" structural | Costs |
| r 3.16 | Costs management conferences | formalised (definition); (2) omitted by S.I. 2026/817 from 1 Oct 2026 | Costs |
| r 3.17 | Regard to budgets; incurred costs | formalised (3); (1), (2), (4) structural | Costs |
| r 3.18 | Assessment where a CMO has been made | formalised (no departure without good reason; (c) comments under rr 3.15(4), 3.17(3)) | Costs |
| r 3.19 | Costs capping orders | formalised: definitions, conditions (5), factors (6), variation (7), effect | Costs |
| r 3.20 | Application for a costs capping order | formalised (contents of application notice); (3) structural | Costs |
| r 3.21 | Application to vary | structural | Costs |

Counts (29 rule numbers): formalised 23, partial 3, structural 3,
omitted/revoked 0 (sub-paragraphs marked "omitted" on the page are noted
above).

## Source check

On 14 Dec 2026 <https://www.legislation.gov.uk/uksi/1998/3132/part/3> was
"up to date with all changes known to be in force on or before 14 December
2026"; the only outstanding changes it listed were rr 77.1A(c) and 77.2A,
S.I. 2026/97, outside Part 3. Although dated 5 September 2023, the
justice.gov.uk page already carries the later amendments, and the two texts
agree except as follows.
* r 3.18(c): legislation.gov.uk cross-refers to comments under "rule 3.15(4)
  or 3.17(3)"; the justice.gov.uk page has "rule 3.17(3)" only, which was
  never the law [QA r3-18-c-justice]. This is modelled by
  `CostsManagement.StandardBasisAssessment` in `Costs.lean`.
* r 3.16(2) omitted by S.I. 2026/817 (1 Oct 2026); both sources show it as
  omitted. It is not modelled.
* Wording only: r 3.7(8)(a) "at which a claimant" (justice.gov.uk "the
  claimant"); table-of-contents heading of r 3.5A; r 3.5(3) "deliver the
  goods" (justice.gov.uk drops "the"); a stray closing quotation mark and
  "; and" at the end of rr 3.3(8) and 3.7(5)(b) on justice.gov.uk ("…without
  an oral hearing.”; and"); section headings in capitals; footnote numbers
  run into Act years [QA b3-part3].
* [QA part3-contents] The legislation.gov.uk contents table has no entries
  for r 3.6A or r 3.15A, both in force: it runs "Setting aside judgment
  entered after striking out | Rule 3.6" straight to "Sanctions for
  non-payment of certain fees by the claimant | Rule 3.7", and "Costs
  management orders | Rule 3.15" straight to "Costs management conferences
  | Rule 3.16". justice.gov.uk lists r 3.15A ("Revision and variation of
  costs budgets on account of significant developments ('variation costs')")
  but not r 3.6A. r 3.6A has no heading in the body on either site. Both
  rules are modelled (`rule36ADestination`;
  `CostsManagement.VariationParticulars` in `Costs.lean`).
* [QA r3-7a1-1-d] r 3.7A1(1)(d): legislation.gov.uk prints "the multi-track,
  intermediate track fast track or small claims track", with no comma after
  "intermediate track". S.I. 2023/572 r 5(2) inserted ", intermediate track"
  after "multi-track", so the text in force reads "multi-track, intermediate
  track, fast track or small claims track", as justice.gov.uk prints it. The
  definition of "trial fee" is not modelled.
* [QA r3-7b-6] r 3.7B(6) says that "claim form" includes a counterclaim or
  other additional claim, but r 3.7B does not use the words "claim form";
  paragraphs (3)(a) and (4)(a) refer to "the claim". Both sources print the
  paragraph in the same way. See `FeeRule.struckDocument`.
* [QA r3-12-1-d] r 3.12(1)(d) reads "where the proceeding are the subject of
  fixed costs or scale costs"; "proceeding" should be plural. The slip affects
  wording only (`CostsManagement.Claim.fixedOrScaleCosts` in `Costs.lean`).
Both sources agree on the following points.
* r 3.1(2): (bb) renumbered (c), old (c)–(ll) renumbered (d)–(n), new (o)
  "order the parties to engage in alternative dispute resolution" and old
  (m) renumbered (p), all by S.I. 2024/839 (1 Oct 2024); r 3.1(3A)
  cites (2)(c). `Power` follows this lettering.
* r 3.4(2)(d) (SLAPP claim within s 195 Economic Crime and Corporate
  Transparency Act 2023 and claimant not shown more likely than not to
  succeed at trial) inserted by S.I. 2025/106, in force 18 Jun 2025
  (S.I. 2025/718), with the "or" moved from (b) to (c).
* rr 3.7A1(7)–(8): liability for "the defendant's costs in accordance with
  rule 44.9(1)" (S.I. 2024/839).
* rr 3.12–3.15A, 3.17, 3.19–3.21: no differences (thresholds £10m, £50,000,
  £1,000 / 1% / 2%, 21 and 7 days, dates 22 Apr 2014 and 6 Apr 2016 all
  unchanged).
-/

namespace CPR
namespace Part03

open Date Part02

/-! ## Shared vocabulary -/

/-- The sources of an obligation whose breach the rules refer to. -/
inductive ComplianceSource
  | rule
  | practiceDirection
  | courtOrder
  | preActionProtocol
  deriving DecidableEq, Repr

/-- A party, in the sense of rr 3.4 and 3.7B. Rules 20.2–20.3 treat a party
bringing an additional claim (e.g. a counterclaim) as a claimant. -/
inductive Role
  | claimant
  | defendant
  deriving DecidableEq, Repr

/-- `o` happened on or before `d`. -/
def byDate (o : Option Date) (d : Date) : Bool := o.any (·.num ≤ d.num)

/-- An optional act done "within `n` days after `start`" (r 2.8): false if
the act was never done. -/
def doneWithin (cal : Calendar) (n : Nat) (start : Date) : Option Date → Prop
  | none => False
  | some d => withinDaysAfter cal n start d

instance (cal : Calendar) (n : Nat) (start : Date) (o : Option Date) :
    Decidable (doneWithin cal n start o) := by
  cases o <;> unfold doneWithin <;> infer_instance

/-! ## r 3.1: the court's general powers of management -/

/-- r 3.1(2)(a)–(p): the listed powers. By r 3.1(1) the list is in addition
to the court's other powers. -/
inductive Power
  | extendOrShortenTime          -- (a)
  | adjournOrBringForward        -- (b)
  | divisionalCourt              -- (c)
  | requireAttendance            -- (d)
  | remoteHearing                -- (e)
  | separateProceedings          -- (f)
  | stay                         -- (g)
  | consolidate                  -- (h)
  | tryTogether                  -- (i)
  | separateTrialOfIssue         -- (j)
  | orderOfIssues                -- (k)
  | excludeIssue                 -- (l)
  | disposeAfterPreliminaryIssue -- (m)
  | orderCostsBudget             -- (n)
  | orderADR                     -- (o)
  | otherStep                    -- (p) incl. early neutral evaluation
  deriving DecidableEq, Repr

namespace Power

def all : List Power :=
  [extendOrShortenTime, adjournOrBringForward, divisionalCourt, requireAttendance,
   remoteHearing, separateProceedings, stay, consolidate, tryTogether,
   separateTrialOfIssue, orderOfIssues, excludeIssue, disposeAfterPreliminaryIssue,
   orderCostsBudget, orderADR, otherStep]

theorem mem_all (p : Power) : p ∈ all := by cases p <;> decide

theorem all_length : all.length = 16 := rfl

end Power

/-- r 3.1(2): a listed power is available "except where these Rules provide
otherwise". -/
abbrev powerAvailable (rulesProvideOtherwise : Bool) : Prop :=
  rulesProvideOtherwise = false

/-- An application to extend or shorten the time for compliance with a rule,
practice direction or court order (r 3.1(2)(a)). -/
structure TimeApplication where
  /-- Last day of the time for compliance. -/
  deadline : Date
  madeOn : Date
  rulesProvideOtherwise : Bool

/-- r 3.1(2)(a): the power exists "even if an application for extension is
made after the time for compliance has expired". -/
abbrev TimeApplication.powerExists (a : TimeApplication) : Prop :=
  powerAvailable a.rulesProvideOtherwise

/-- Lateness of the application, by itself, never takes away the r 3.1(2)(a)
power: whether it exists does not depend on when the application is made. -/
theorem extension_power_independent_of_lateness (a : TimeApplication) (d : Date) :
    a.powerExists ↔ ({ a with madeOn := d } : TimeApplication).powerExists :=
  Iff.rfl

/-- r 3.1(3A): once a direction under r 3.1(2)(c) is made, the proceedings
are heard by a Divisional Court, not a single judge. -/
inductive Tribunal | divisionalCourt | singleJudge
  deriving DecidableEq, Repr

def tribunal (directionUnder312c : Bool) : Tribunal :=
  if directionUnder312c then .divisionalCourt else .singleJudge

/-- r 3.1(5): a failure that may found an order to pay money into court. -/
structure Failure where
  source : ComplianceSource
  withoutGoodReason : Bool
  deriving DecidableEq, Repr

/-- r 3.1(5): the power to order a payment into court exists where the party
has, without good reason, failed to comply with a rule, practice direction
or relevant pre-action protocol. (Failure to comply with a court order is
dealt with under r 3.1(3) instead: an order may be made subject to a
condition to pay money into court.) -/
abbrev mayOrderPaymentIn (f : Failure) : Prop :=
  f.source ≠ .courtOrder ∧ f.withoutGoodReason = true

/-- r 3.1(6): the matters the court must have regard to under r 3.1(5). -/
structure PaymentInFactors where
  /-- (a) the amount in dispute (pounds). -/
  amountInDispute : Nat
  /-- (b) costs incurred or likely to be incurred by the parties (pounds). -/
  costs : Nat

/-- A failure with good reason never founds an order under r 3.1(5). -/
theorem no_payment_in_with_good_reason (f : Failure) (h : f.withoutGoodReason = false) :
    ¬ mayOrderPaymentIn f := by
  rintro ⟨-, h'⟩; rw [h] at h'; cases h'

/-- Money paid into court under an order under r 3.1(3) or (5). By
r 3.1(6A) it is security for any sum payable by the payer to any other party. -/
structure PaymentIntoCourt where
  amount : Nat
  underRule313or315 : Bool

def PaymentIntoCourt.isSecurity (p : PaymentIntoCourt) : Bool := p.underRule313or315

/-! ## r 3.1A: unrepresented parties -/

/-- r 3.1A(1): the rule applies where at least one party is unrepresented.
`represented` lists, party by party, whether each is represented. -/
abbrev rule31AApplies (represented : List Bool) : Prop :=
  represented.any (fun r => !r) = true

/-- r 3.1A(3): the tracks on which standard directions are the starting
point for drafting case management directions. -/
def standardDirectionsStartingPoint : Track → Bool
  | .smallClaims => false
  | _ => true

theorem small_claims_no_standard_directions_duty :
    standardDirectionsStartingPoint .smallClaims = false := rfl

/-- If everyone is represented, r 3.1A does not apply. -/
theorem rule31A_not_if_all_represented (rs : List Bool) (h : ∀ r ∈ rs, r = true) :
    ¬ rule31AApplies rs := by
  intro h'
  obtain ⟨r, hr, hn⟩ := List.any_eq_true.mp h'
  rw [h r hr] at hn; cases hn

/-! ## r 3.2: court officer's power to refer to a judge

Structural: where a step is to be taken by a court officer, the officer may
consult a judge, and a judge may take the step instead. -/

/-- r 3.2(b): who may take a step allotted to a court officer. -/
inductive Taker | courtOfficer | judge
  deriving DecidableEq, Repr

def mayTakeOfficerStep (_ : Taker) : Bool := true

/-! ## r 3.3: orders of the court's own initiative -/

/-- r 3.3(3): where the court proposes a hearing to decide whether to make an
order of its own initiative, each affected party must have at least 3 days'
notice of the hearing (r 2.8(4) applies: weekends and holidays excluded). -/
abbrev ownInitiativeNoticeOk (cal : Calendar) (hearing notice : Date) : Prop :=
  atLeastDaysBefore cal 3 hearing notice

/-- An application under r 3.3(5)(a) to set aside, vary or stay an order
made of the court's own initiative without a hearing. -/
structure OwnInitiativeChallenge where
  /-- Date the order was served on the applicant. -/
  orderServed : Date
  /-- r 3.3(6)(a): last day of any period specified by the court. -/
  courtSpecifiedLastDay : Option Date
  madeOn : Date

/-- r 3.3(6): within the court's period, or, if none, "not more than 7 days
after the date on which the order was served".

Modelling choice: a period specified by the court is represented by its last
day; "not more than 7 days after" is read as "within 7 days after" (r 2.8). -/
def OwnInitiativeChallenge.inTime (cal : Calendar) (a : OwnInitiativeChallenge) : Prop :=
  match a.courtSpecifiedLastDay with
  | some d => a.madeOn.num ≤ d.num
  | none => withinDaysAfter cal 7 a.orderServed a.madeOn

instance (cal : Calendar) (a : OwnInitiativeChallenge) : Decidable (a.inTime cal) := by
  unfold OwnInitiativeChallenge.inTime; split <;> infer_instance

/-- With no period specified, the application is in time exactly when made
on or before the seventh day after service of the order. -/
theorem ownInitiative_inTime_default (cal : Calendar) (a : OwnInitiativeChallenge)
    (h : a.courtSpecifiedLastDay = none) :
    a.inTime cal ↔ a.orderServed.num ≤ a.madeOn.num ∧ a.madeOn.num ≤ a.orderServed.num + 7 := by
  unfold OwnInitiativeChallenge.inTime
  rw [h]
  exact withinDaysAfter_long cal (by decide) _ _

/-- r 3.3(7): the r 3.3(5)(a) application is heard orally unless the court
decides, and states in an order, that it is totally without merit. -/
def oralHearingRequired (statedTotallyWithoutMerit : Bool) : Bool := !statedTotallyWithoutMerit

/-- rr 3.3(9) and 3.4(6): duties that arise when a claim or application is
found totally without merit (TWM). -/
inductive TWMDuty
  /-- the order must record the finding. -/
  | recordInOrder
  /-- the court must at the same time consider whether to make a civil
  restraint order. -/
  | considerCRO
  deriving DecidableEq, Repr

/-- The event that triggers the TWM duties. -/
inductive TWMEvent
  /-- r 3.3(9): of its own initiative the court strikes out a statement of
  case or dismisses an application (including for permission to appeal or to
  apply for judicial review). -/
  | ownInitiativeStrikeOutOrDismissal
  /-- r 3.4(6): the court strikes out a claimant's statement of case. -/
  | strikeOutClaimant
  /-- Any other disposal (no duty under Part 3). -/
  | other
  deriving DecidableEq, Repr

def twmDuties (e : TWMEvent) (totallyWithoutMerit : Bool) : List TWMDuty :=
  match e, totallyWithoutMerit with
  | .other, _ => []
  | _, false => []
  | _, true => [.recordInOrder, .considerCRO]

/-- Whenever a TWM finding triggers duties, the court must consider a civil
restraint order. -/
theorem twm_considers_cro (e : TWMEvent) (h : e ≠ .other) :
    TWMDuty.considerCRO ∈ twmDuties e true := by
  cases e <;> simp_all [twmDuties]

/-! ## r 3.4: power to strike out a statement of case -/

/-- The facts relevant to the r 3.4(2) grounds. By r 3.4(1) a "statement of
case" includes part of one. -/
structure StatementOfCase where
  /-- Whose statement of case it is (rr 20.2–20.3: an additional claimant is
  a claimant). -/
  of : Role
  /-- (a) discloses no reasonable grounds for bringing or defending the claim. -/
  noReasonableGrounds : Bool
  /-- (b) abuse of process or otherwise likely to obstruct just disposal. -/
  abuseOrObstruction : Bool
  /-- The obligations the party has failed to comply with. -/
  failures : List ComplianceSource
  /-- (d)(i) the claim is a SLAPP claim within s 195 Economic Crime and
  Corporate Transparency Act 2023. -/
  slappClaim : Bool
  /-- (d)(ii) the claimant has shown it is more likely than not the claim
  would succeed at trial. -/
  claimantShowedLikelySuccess : Bool

namespace StatementOfCase

/-- r 3.4(2)(c): failure to comply with a rule, practice direction or court
order (a pre-action protocol is not in the list). -/
abbrev groundC (s : StatementOfCase) : Prop :=
  s.failures.any (· != .preActionProtocol) = true

/-- r 3.4(2)(d): only a claimant's statement of case, and only if both (i)
and (ii) hold. -/
abbrev slappGround (s : StatementOfCase) : Prop :=
  s.of = .claimant ∧ s.slappClaim = true ∧ s.claimantShowedLikelySuccess = false

/-- r 3.4(2): the court may strike out if any ground appears. (By r 3.4(5)
this does not limit other powers to strike out.) -/
abbrev mayStrikeOut (s : StatementOfCase) : Prop :=
  s.noReasonableGrounds = true ∨ s.abuseOrObstruction = true ∨ s.groundC ∨ s.slappGround

/-- The SLAPP ground never applies to a defence. -/
theorem slapp_never_against_defendant (s : StatementOfCase) (h : s.of = .defendant) :
    ¬ s.slappGround := by
  rintro ⟨h', -⟩; rw [h] at h'; cases h'

/-- A claimant who shows the claim is more likely than not to succeed at
trial defeats the SLAPP ground, even for a SLAPP claim. -/
theorem slapp_defeated_by_merits (s : StatementOfCase)
    (h : s.claimantShowedLikelySuccess = true) : ¬ s.slappGround := by
  rintro ⟨-, -, h'⟩; rw [h] at h'; cases h'

/-- Non-compliance with a pre-action protocol, without more, is not a ground
under r 3.4(2)(c). -/
theorem protocol_breach_not_groundC (s : StatementOfCase)
    (h : ∀ f ∈ s.failures, f = .preActionProtocol) : ¬ s.groundC := by
  intro hc
  obtain ⟨f, hf, hne⟩ := List.any_eq_true.mp hc
  rw [h f hf] at hne; cases hne

/-- So a defence that discloses reasonable grounds, is not abusive, and
whose only default is a pre-action protocol breach cannot be struck out
under r 3.4(2). -/
theorem defence_safe (s : StatementOfCase) (hd : s.of = .defendant)
    (ha : s.noReasonableGrounds = false) (hb : s.abuseOrObstruction = false)
    (hc : ∀ f ∈ s.failures, f = .preActionProtocol) : ¬ s.mayStrikeOut := by
  rintro (h | h | h | h)
  · rw [ha] at h; cases h
  · rw [hb] at h; cases h
  · exact protocol_breach_not_groundC s hc h
  · exact slapp_never_against_defendant s hd h

end StatementOfCase

/-- r 3.4(4): facts about a second claim brought by a claimant whose first
statement of case was struck out. -/
structure SecondClaim where
  firstStruckOut : Bool          -- (a)
  orderedToPayCosts : Bool       -- (b)
  /-- (c) the costs were still unpaid when the second claim was started. -/
  costsUnpaidWhenStarted : Bool
  sameDefendant : Bool
  sameOrSubstantiallySameFacts : Bool
  defendantApplied : Bool

/-- r 3.4(4): when the court may stay the second claim until the costs of the
first are paid. -/
abbrev SecondClaim.mayStay (c : SecondClaim) : Prop :=
  c.firstStruckOut = true ∧ c.orderedToPayCosts = true ∧ c.costsUnpaidWhenStarted = true ∧
    c.sameDefendant = true ∧ c.sameOrSubstantiallySameFacts = true ∧ c.defendantApplied = true

/-- Paying the costs before starting the new claim removes the r 3.4(4)
power. -/
theorem no_stay_if_costs_paid (c : SecondClaim) (h : c.costsUnpaidWhenStarted = false) :
    ¬ c.mayStay := by
  rintro ⟨-, -, h', -⟩; rw [h] at h'; cases h'

/-- r 3.4(7): a defendant who applies to strike out the claim form or
particulars need not file a defence before the hearing. -/
def defenceRequiredBeforeHearing (appliedToStrikeOut : Bool) : Bool := !appliedToStrikeOut

/-! ## rr 3.5–3.6A: judgment after striking out -/

/-- r 3.5(2)(b): the remedies for which a claimant may enter judgment by
request. -/
inductive Remedy
  | specifiedSum          -- (i)
  | unspecifiedSum        -- (ii)
  | goodsOrValue          -- (iii) goods, with alternative of paying value
  | other
  deriving DecidableEq, Repr

/-- Default on an "unless" order containing a strike-out term. -/
structure UnlessOrderDefault where
  /-- r 3.5(1)(a): the order provides that the statement of case be struck
  out if the party does not comply. -/
  hasStrikeOutTerm : Bool
  /-- r 3.5(1)(b): the party has not complied. -/
  notComplied : Bool
  /-- r 3.5(2)(a): the order relates to the whole statement of case. -/
  relatesToWhole : Bool
  /-- Whether the party seeking judgment is the claimant. -/
  applicantIsClaimant : Bool
  /-- The remedies claimed (r 3.5(2)(b)). -/
  remedies : List Remedy

namespace UnlessOrderDefault

abbrev applies (d : UnlessOrderDefault) : Prop :=
  d.hasStrikeOutTerm = true ∧ d.notComplied = true

/-- r 3.5(2): judgment with costs by filing a request. Paragraph (iv) ("any
combination") is captured by asking only that every remedy be of kinds
(i)–(iii). -/
abbrev mayRequestJudgment (d : UnlessOrderDefault) : Prop :=
  d.applies ∧ d.relatesToWhole = true ∧
    (d.applicantIsClaimant = true → d.remedies.all (· != .other) = true)

inductive Route | request | part23Application
  deriving DecidableEq, Repr

/-- rr 3.5(2) and (5): how judgment is sought once r 3.5 applies. -/
def route (d : UnlessOrderDefault) : Route :=
  if d.relatesToWhole && (!d.applicantIsClaimant || d.remedies.all (· != .other))
  then .request else .part23Application

/-- An unless order covering only part of a statement of case never
permits judgment by mere request: a Part 23 application is needed. -/
theorem partial_order_needs_application (d : UnlessOrderDefault)
    (h : d.relatesToWhole = false) : d.route = .part23Application ∧ ¬ d.mayRequestJudgment := by
  refine ⟨by simp [route, h], ?_⟩
  rintro ⟨-, h', -⟩; rw [h] at h'; cases h'

/-- The route agrees with the r 3.5(2) conditions whenever r 3.5 applies. -/
theorem route_request_iff (d : UnlessOrderDefault) (h : d.applies) :
    d.route = .request ↔ d.mayRequestJudgment := by
  show _ ↔ d.applies ∧ _
  rw [and_iff_right h]
  unfold route
  cases hw : d.relatesToWhole <;> cases hc : d.applicantIsClaimant <;>
    cases ha : d.remedies.all (· != .other) <;> simp

end UnlessOrderDefault

/-- r 3.5A(1): a request for judgment under r 3.5 in the Civil National
Business Centre, in a claim including an amount to be decided by the court,
sends the claim to the preferred hearing centre. -/
def sentToPreferredHearingCentre (inCNBC claimantRequest includesUnspecifiedSum : Bool) : Bool :=
  inCNBC && claimantRequest && includesUnspecifiedSum

/-- An application under r 3.6(1) to set aside judgment entered under r 3.5. -/
structure SetAsideApplication where
  judgmentServed : Date
  appliedOn : Date
  /-- r 3.6(3): had the right to enter judgment arisen when it was entered? -/
  rightHadArisen : Bool

/-- r 3.6(2): "not more than 14 days after the judgment has been served".

Modelling choice: read as "within 14 days after" (r 2.8), and applied to
applications under both r 3.6(3) and r 3.6(4), since both are applications
under r 3.6(1). -/
abbrev SetAsideApplication.inTime (cal : Calendar) (a : SetAsideApplication) : Prop :=
  withinDaysAfter cal 14 a.judgmentServed a.appliedOn

/-- How a timely r 3.6 application is decided. -/
inductive SetAsideTest
  /-- r 3.6(3): the court must set the judgment aside. -/
  | mustSetAside
  /-- r 3.6(4): r 3.9 (relief from sanctions) applies. -/
  | reliefFromSanctions
  deriving DecidableEq, Repr

def SetAsideApplication.test (a : SetAsideApplication) : SetAsideTest :=
  if a.rightHadArisen then .reliefFromSanctions else .mustSetAside

theorem setAside_inTime_iff (cal : Calendar) (a : SetAsideApplication) :
    a.inTime cal ↔ a.judgmentServed.num ≤ a.appliedOn.num ∧
      a.appliedOn.num ≤ a.judgmentServed.num + 14 :=
  withinDaysAfter_long cal (by decide) _ _

/-- Judgment entered before the right to it had arisen must be set aside:
r 3.9 has no part to play. -/
theorem premature_judgment_set_aside (a : SetAsideApplication) (h : a.rightHadArisen = false) :
    a.test = .mustSetAside := by
  simp [SetAsideApplication.test, h]

/-- r 3.6A: where the conditions (a)–(d) hold, the destination of the claim. -/
inductive Destination | defendantsHomeCourt | preferredHearingCentre
  deriving DecidableEq, Repr

def rule36ADestination (appliedToSetAside specifiedSum startedInCNBC notYetSent
    defendantIsIndividual : Bool) : Option Destination :=
  if appliedToSetAside && specifiedSum && startedInCNBC && notYetSent then
    some (if defendantIsIndividual then .defendantsHomeCourt else .preferredHearingCentre)
  else none

/-! ## rr 3.7–3.7B: sanctions for non-payment of fees

All five rules work in the same way. The court serves a notice fixing a date; if
by that date the fee is neither paid nor (except under r 3.7B) the subject
of an application for remission, the relevant statement of case is struck
out automatically. If remission is refused, or only partly granted, a
second notice fixes a new date for the full fee or the balance. Relief
(reinstatement) is conditional on payment within 2 days of the order (if
made at a hearing where the party was present or represented) or 7 days of
service of the order.

Modelling choice: under rr 3.7A1(7)(b) and 3.7AA(6)(b) ("has not applied to
have the trial fee remitted") an application is treated as counting only if
made on or before the trial fee payment date, as under rr 3.7(4) and 3.7A(4).
-/

/-- The rule under which a fee sanction arises. -/
inductive FeeRule
  | r37      -- claimant: hearing fee, JR permission fee
  | r37A1    -- claimant: trial fee
  | r37A     -- defendant: counterclaim fees
  | r37AA    -- defendant: trial fee where proceedings continue on counterclaim alone
  | r37B (payer : Role)  -- dishonoured cheque
  deriving DecidableEq, Repr

/-- What is struck out. -/
inductive StruckDocument | claim | counterclaim | defence
  deriving DecidableEq, Repr

/-- What each rule strikes out: the claim (rr 3.7(4), (6), 3.7A1(7)–(8)), the
counterclaim (rr 3.7A(4), (6), 3.7AA(6)–(7)), or under r 3.7B(3) the claim
where the fee is payable by the claimant and the defence where it is payable
by the defendant.

[QA r3-7b-6] r 3.7B(6) extends "claimant" to a claimant in a counterclaim or
other additional claim and says that "claim form" includes a counterclaim or
other additional claim. Rule 3.7B refers to "the claim" and never to a "claim
form". Modelling choice: `.r37B .claimant` gives `.claim`, and the model does
not distinguish an additional claim from the main claim. -/
def FeeRule.struckDocument : FeeRule → StruckDocument
  | .r37 | .r37A1 => .claim
  | .r37A | .r37AA => .counterclaim
  | .r37B .claimant => .claim
  | .r37B .defendant => .defence

/-- Whether the rule makes the defaulting party liable for other parties'
costs unless the court orders otherwise (rr 3.7(4)(ii), 3.7(6)(b),
3.7A1(7)–(8), 3.7B(3)); rr 3.7A and 3.7AA contain no costs provision.

Source check: under rr 3.7A1(7)–(8) the liability is for "the defendant's
costs in accordance with rule 44.9(1)" (S.I. 2024/839); the flag is
`true`. -/
def FeeRule.costsConsequence : FeeRule → Bool
  | .r37 | .r37A1 | .r37B _ => true
  | .r37A | .r37AA => false

/-- Whether an application for remission made by the notice date can prevent
strike-out (not under r 3.7B). -/
def FeeRule.remissionRelevant : FeeRule → Bool
  | .r37B _ => false
  | _ => true

/-- The outcome of an application for remission. -/
inductive RemissionDecision
  | pending
  | full
  /-- Refused, or only part granted: a further notice requires the full fee
  or the balance by `payBy` (rr 3.7(5), 3.7A1(5)–(6), 3.7A(5), 3.7AA(4)–(5)). -/
  | refusedOrPartial (payBy : Date)
  deriving DecidableEq, Repr

/-- The facts of a fee default. -/
structure FeeDefault where
  rule : FeeRule
  /-- The date specified in the notice, or the trial fee payment date. -/
  dueBy : Date
  /-- When the fee (in full) was paid, if ever. -/
  paidOn : Option Date
  remissionAppliedOn : Option Date
  remission : RemissionDecision

/-- Is the statement of case automatically struck out "without further order
of the court"? -/
def FeeDefault.struckOut (f : FeeDefault) : Bool :=
  if byDate f.paidOn f.dueBy then false
  else if f.rule.remissionRelevant && byDate f.remissionAppliedOn f.dueBy then
    match f.remission with
    | .pending => false
    | .full => false
    | .refusedOrPartial d => !byDate f.paidOn d
  else true

/-- Paying by the date in the notice always avoids strike-out. -/
theorem paid_in_time_not_struck_out (f : FeeDefault) (h : byDate f.paidOn f.dueBy = true) :
    f.struckOut = false := by
  simp [FeeDefault.struckOut, h]

/-- Under rr 3.7–3.7AA, a timely application for remission that succeeds in
full means the claim (or counterclaim) is never struck out. -/
theorem full_remission_not_struck_out (f : FeeDefault) (hr : f.rule.remissionRelevant = true)
    (ha : byDate f.remissionAppliedOn f.dueBy = true) (hf : f.remission = .full) :
    f.struckOut = false := by
  unfold FeeDefault.struckOut
  split
  · rfl
  · simp [hr, ha, hf]

/-- Doing nothing by the date always leads to strike-out. -/
theorem inaction_struck_out (f : FeeDefault) (hp : byDate f.paidOn f.dueBy = false)
    (ha : byDate f.remissionAppliedOn f.dueBy = false) : f.struckOut = true := by
  simp [FeeDefault.struckOut, hp, ha]

/-- A remission application does not help on a dishonoured cheque
(r 3.7B). -/
theorem cheque_remission_irrelevant (f : FeeDefault) (p : Role) (h : f.rule = .r37B p)
    (hp : byDate f.paidOn f.dueBy = false) : f.struckOut = true := by
  simp [FeeDefault.struckOut, hp, h, FeeRule.remissionRelevant]

/-- r 3.7A1(11): non-payment of the claimant's fee strikes out the claim
only; a counterclaim still stands. -/
theorem trial_fee_strikes_claim_only : FeeRule.r37A1.struckDocument = .claim := rfl

/-- The conditional relief of rr 3.7(7)–(8), 3.7A1(9)–(10), 3.7A(7)–(8),
3.7AA(8)–(9), 3.7B(4)–(5). -/
structure Reinstatement where
  orderMadeOn : Date
  /-- The order was made at a hearing at which the party was present or
  represented. -/
  presentOrRepresented : Bool
  orderServedOn : Date
  /-- When the fee was paid or evidence of remission filed. -/
  compliedOn : Option Date

/-- The number of days allowed: 2 or 7. -/
def Reinstatement.period (r : Reinstatement) : Nat := if r.presentOrRepresented then 2 else 7

/-- The date from which the period runs. -/
def Reinstatement.start (r : Reinstatement) : Date :=
  if r.presentOrRepresented then r.orderMadeOn else r.orderServedOn

/-- Was the condition of relief met?

Modelling choice: "2 days from the date of the order" / "7 days from the
date of service" are read as periods within that many days after the event,
counted under r 2.8 (so the 2-day period skips weekends and bank holidays,
r 2.8(4)). -/
abbrev Reinstatement.conditionMet (cal : Calendar) (r : Reinstatement) : Prop :=
  doneWithin cal r.period r.start r.compliedOn

/-- Where relief is ordered at a hearing on Friday 12 December 2025 with the
party present, the fee must be paid by Tuesday 16 December (the weekend does
not count). -/
example : withinDaysAfter Calendar.englandWales 2 (Date.ofYMD 2025 12 12) (Date.ofYMD 2025 12 16) := by
  decide
example : ¬ withinDaysAfter Calendar.englandWales 2 (Date.ofYMD 2025 12 12) (Date.ofYMD 2025 12 17) := by
  decide

/-- Over Christmas 2025 the 2-day period from an order of Tuesday 23 December
runs to Monday 29 December (Christmas Day, Boxing Day and the weekend do not
count). -/
example : Reinstatement.conditionMet Calendar.englandWales
    ⟨Date.ofYMD 2025 12 23, true, Date.ofYMD 2025 12 23, some (Date.ofYMD 2025 12 29)⟩ := by
  decide
example : ¬ Reinstatement.conditionMet Calendar.englandWales
    ⟨Date.ofYMD 2025 12 23, true, Date.ofYMD 2025 12 23, some (Date.ofYMD 2025 12 30)⟩ := by
  decide

/-- Where the order is served, the condition is met exactly when the party
complies within 7 days after service. -/
theorem reinstatement_by_service (cal : Calendar) (r : Reinstatement) (d : Date)
    (hp : r.presentOrRepresented = false) (hc : r.compliedOn = some d) :
    r.conditionMet cal ↔ r.orderServedOn.num ≤ d.num ∧ d.num ≤ r.orderServedOn.num + 7 := by
  simp only [Reinstatement.conditionMet, Reinstatement.period, Reinstatement.start, hp, hc,
    doneWithin]
  exact withinDaysAfter_long cal (by decide) _ _

/-! ## r 3.8: sanctions have effect unless relief is obtained -/

/-- A sanction for failure to comply (r 3.8(1)). -/
structure Sanction where
  /-- The rule, practice direction or order imposing the sanction. -/
  imposedBy : ComplianceSource
  /-- r 3.8(2): the sanction is the payment of costs. -/
  isCostsPayment : Bool
  /-- The party in default has applied for and obtained relief. -/
  reliefObtained : Bool

/-- r 3.8(1): the sanction has effect unless relief is obtained. -/
abbrev Sanction.hasEffect (s : Sanction) : Prop := s.reliefObtained = false

/-- How relief may be sought. -/
inductive ReliefRoute
  /-- Application under r 3.9. -/
  | application
  /-- r 3.8(2): appeal against the order for costs. -/
  | appealAgainstCostsOrder
  deriving DecidableEq, Repr

def Sanction.reliefRoute (s : Sanction) : ReliefRoute :=
  if s.isCostsPayment then .appealAgainstCostsOrder else .application

/-- r 3.8(3)–(4): an agreed extension of a time limit backed by a specified
consequence of failure. -/
structure AgreedExtension where
  /-- Last day of the original time for doing the act. -/
  originalDeadline : Date
  /-- The new last day agreed. -/
  newDeadline : Date
  /-- The date of the agreement. -/
  agreedOn : Date
  inWriting : Bool
  /-- The extension puts a hearing date at risk. -/
  putsHearingAtRisk : Bool
  /-- The court has ordered otherwise. -/
  courtOrderedOtherwise : Bool

/-- r 3.8(4): when an agreed extension is effective.

Modelling choices:
* "prior written agreement" is read as an agreement in writing made on or
  before the last day of the original time;
* "up to a maximum of 28 days" is measured from the original deadline, so
  successive agreements cannot together exceed 28 days;
* "unless the court orders otherwise" is read as the court being able to
  disapply the facility; where it has done so, no agreed extension is
  effective (any extension must then come from the court, r 3.1(2)(a)). -/
abbrev AgreedExtension.effective (e : AgreedExtension) : Prop :=
  e.courtOrderedOtherwise = false ∧ e.inWriting = true ∧
    e.agreedOn.num ≤ e.originalDeadline.num ∧
    e.newDeadline.num ≤ e.originalDeadline.num + 28 ∧ e.putsHearingAtRisk = false

namespace AgreedExtension

/-- Under the 28-day bound, an effective agreed extension never moves the time
for doing the act more than 28 days past the original deadline. -/
theorem le_28 (e : AgreedExtension) (h : e.effective) :
    e.newDeadline.num ≤ e.originalDeadline.num + 28 := h.2.2.2.1

/-- Parties cannot extend a deadline by agreement after it has passed
(r 3.8(3): only the r 3.8(4) prior agreement is allowed). -/
theorem no_retrospective (e : AgreedExtension) (h : e.originalDeadline.num < e.agreedOn.num) :
    ¬ e.effective := by
  rintro ⟨-, -, h', -⟩; omega

/-- An oral agreement is never effective. -/
theorem no_oral (e : AgreedExtension) (h : e.inWriting = false) : ¬ e.effective := by
  rintro ⟨-, h', -⟩; rw [h] at h'; cases h'

/-- An extension that puts a hearing date at risk is never effective. -/
theorem hearing_risk_bars (e : AgreedExtension) (h : e.putsHearingAtRisk = true) :
    ¬ e.effective := by
  rintro ⟨-, -, -, -, h'⟩; rw [h] at h'; cases h'

/-- An extension of more than 28 days is wholly ineffective (not cut down
to 28). -/
theorem over_28_ineffective (e : AgreedExtension)
    (h : e.originalDeadline.num + 28 < e.newDeadline.num) : ¬ e.effective := by
  intro he; have := le_28 e he; omega

end AgreedExtension

/-- Where the deadline is Friday 6 March 2026, a written agreement of 2 March
extending it to Friday 3 April (28 days) is effective, and one extending it to
Saturday 4 April is not. -/
example : AgreedExtension.effective
    ⟨Date.ofYMD 2026 3 6, Date.ofYMD 2026 4 3, Date.ofYMD 2026 3 2, true, false, false⟩ := by
  decide
example : ¬ AgreedExtension.effective
    ⟨Date.ofYMD 2026 3 6, Date.ofYMD 2026 4 4, Date.ofYMD 2026 3 2, true, false, false⟩ := by
  decide

/-- r 2.11 (Part 2) lets the parties vary time limits by written agreement
with no upper limit, but names r 3.8 among the rules that provide otherwise:
a time limit arising under r 3.8 is not variable under r 2.11. -/
theorem r38_not_variable_under_r211 :
    (TimeLimit.mk (.rule "3.8") false false).variableByAgreement = false := by decide

/-! ## r 3.9: relief from sanctions

Modelling choice: the three-stage approach of *Denton v TH White Ltd* [2014]
EWCA Civ 906 (seriousness of the breach, why it occurred, all the
circumstances) is case law, not rule text, and is not modelled. The model has
only what r 3.9 says: an application must be supported by evidence, and the
court must consider all the circumstances including the two named needs. -/

/-- r 3.9(1): what the court considered when deciding the application. -/
structure ReliefConsideration where
  /-- All the circumstances of the case. -/
  allCircumstances : Bool
  /-- (a) the need for litigation to be conducted efficiently and at
  proportionate cost (cf. r 1.1(1)). -/
  efficientProportionateLitigation : Bool
  /-- (b) the need to enforce compliance with rules, practice directions and
  orders (cf. r 1.1(2)(g)). -/
  enforcingCompliance : Bool

/-- An application for relief from a sanction. -/
structure ReliefApplication where
  sanction : Sanction
  /-- r 3.9(2): supported by evidence. -/
  supportedByEvidence : Bool

/-- When the court may lawfully grant relief on an application under
r 3.9: the sanction is one for which an application is the route (not a costs
sanction, r 3.8(2)), the application is supported by evidence (r 3.9(2)),
and the court has considered everything r 3.9(1) requires. Whether relief is
then granted is a discretion. -/
abbrev ReliefApplication.mayGrant (a : ReliefApplication) (c : ReliefConsideration) : Prop :=
  a.sanction.reliefRoute = .application ∧ a.supportedByEvidence = true ∧
    c.allCircumstances = true ∧ c.efficientProportionateLitigation = true ∧
    c.enforcingCompliance = true

/-- An application for relief that is not supported by evidence can never
succeed. -/
theorem no_relief_without_evidence (a : ReliefApplication) (c : ReliefConsideration)
    (h : a.supportedByEvidence = false) : ¬ a.mayGrant c := by
  rintro ⟨-, h', -⟩; rw [h] at h'; cases h'

/-- Relief from a costs sanction cannot be obtained by an application under
r 3.9 at all; only by appeal (r 3.8(2)). -/
theorem costs_sanction_needs_appeal (a : ReliefApplication) (c : ReliefConsideration)
    (h : a.sanction.isCostsPayment = true) : ¬ a.mayGrant c := by
  rintro ⟨h', -⟩; simp [Sanction.reliefRoute, h] at h'

/-- A grant that ignored the need to enforce compliance is not one r 3.9
permits. -/
theorem must_consider_compliance (a : ReliefApplication) (c : ReliefConsideration)
    (h : c.enforcingCompliance = false) : ¬ a.mayGrant c := by
  rintro ⟨-, -, -, -, h'⟩; rw [h] at h'; cases h'

/-! ## r 3.10: errors of procedure -/

/-- A step taken in the proceedings, with any errors of procedure affecting
it ("such as a failure to comply with a rule or practice direction"). -/
structure Step where
  errors : List ComplianceSource
  /-- r 3.10(a): the court has ordered that the error invalidates the step. -/
  courtOrderedInvalid : Bool

/-- r 3.10(a): the error does not invalidate the step unless the court so
orders. -/
abbrev Step.valid (s : Step) : Prop := s.courtOrderedInvalid = false

/-- However many procedural errors affect a step, it stands unless the court
orders otherwise: validity depends only on the court's order. -/
theorem step_valid_despite_errors (s : Step) (es : List ComplianceSource) :
    ({ s with errors := es } : Step).valid ↔ s.valid := Iff.rfl

/-- r 3.10(b): the power to make an order remedying the error exists
whenever there is an error. -/
abbrev Step.mayRemedy (s : Step) : Prop := s.errors ≠ []

/-! ## r 3.11: orders restraining civil proceedings

Structural: civil proceedings orders and all proceedings orders under
s 42(1A) Senior Courts Act 1981 must include provision for applying to
begin, continue or make an application in civil proceedings; the rest of
the civil restraint order regime is in Practice Direction 3C, which is
modelled in `CPR/PD/PD03C.lean`. -/

inductive Section42Order | civilProceedingsOrder | allProceedingsOrder
  deriving DecidableEq, Repr

/-- r 3.11(1): every such order "shall include provision for applying to
begin, continue or make any application in any civil proceedings". -/
def Section42Order.includesApplicationProvision (_ : Section42Order) : Bool := true

end Part03
end CPR
