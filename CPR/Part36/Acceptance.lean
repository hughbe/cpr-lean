import CPR.Part36.Main
import CPR.Part44.Main

/-!
# CPR Part 36, rr 36.13–36.16: consequences of acceptance, offers by some
defendants, restriction on disclosure

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/36>, compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part36>
(page "Updated: Tuesday, 17 October 2023") on 14 December 2026 (see "Source check" in
`CPR/Part36/Main.lean`; the one difference in rr 36.13–36.16 is the note
after r 36.13(1), which justice.gov.uk prints and legislation.gov.uk does
not, [QA r36-13-1-note]).
The rule-status table for the whole Part is in `CPR/Part36/Main.lean`.
Money is in pence.
-/

namespace CPR
namespace Part36

open Date Calendar Part02

/-! ## r 36.13: costs consequences of acceptance -/

/-- The basis on which the costs of a span of the proceedings are recovered:
assessed on one of the r 44.3 bases (`Part44.Basis`), or fixed by the Rules
(r 36.13(3), "except where the recoverable costs are fixed"). -/
inductive Basis
  | assessed (b : Part44.Basis)
  | fixed
  deriving DecidableEq, Repr

/-- A costs entitlement for a span of the proceedings. `since = none` means
from the start, including recoverable pre-action costs. -/
structure CostsAward where
  payee : Side
  since : Option Date
  upTo : Date
  basis : Basis
  deriving DecidableEq, Repr

/-- The outcome of r 36.13 on acceptance. -/
inductive AcceptanceCosts
  /-- The rule itself fixes the entitlement (r 36.13(1), (5)). -/
  | entitled (awards : List CostsAward)
  /-- r 36.13(2): the claimant is entitled only to the costs of the part of
  the claim the offer related to, unless the court orders otherwise. -/
  | partOnly (upTo : Date) (basis : Basis)
  /-- r 36.13(4): the parties have agreed costs. -/
  | agreed
  /-- r 36.13(4), (6): the court determines liability for costs. -/
  | courtDetermines
  deriving DecidableEq, Repr

/-- The facts of an acceptance relevant to costs. -/
structure Acceptance where
  /-- The day notice of acceptance was served on the offeror. -/
  on : Date
  /-- r 36.13(2)(b): the claimant abandons the balance of the claim. -/
  abandonsBalance : Bool := false
  /-- r 36.13(4): the parties have agreed the costs. -/
  costsAgreed : Bool := false
  /-- r 36.13(3): the recoverable costs are fixed by the Rules. -/
  costsFixed : Bool := false
  /-- r 36.13(5)–(6): the court considers the r 36.13(5) orders unjust. -/
  unjust : Bool := false

/-- r 36.13 (for Section I; Section II offers are governed by r 36.23).

Order of the paragraphs: r 36.13(4)(a) (offer made less than 21 days before
trial) is not subject to (2); (2) (a defendant's offer on part of the
claim, accepted in time with the balance abandoned) displaces (4)(c);
then (4)(b)–(c); then (1).

Modelling choice: r 36.13(5) does not say on which basis its orders are
made; the model uses the standard basis (r 44.3(4)(a): the default where an order
does not specify), or fixed costs where the Rules fix them. -/
def Case.acceptanceCosts (c : Case) (o : Offer) (x : Acceptance) : AcceptanceCosts :=
  let basis : Basis := if x.costsFixed then .fixed else .assessed .standard
  let fallback : AcceptanceCosts := if x.costsAgreed then .agreed else .courtDetermines
  if c.shortOfTrial o.made then fallback                                     -- (4)(a)
  else if o.offeror = .defendant ∧ o.scope ≠ .whole ∧ c.within o x.on ∧ x.abandonsBalance
    then .partOnly x.on basis                                               -- (2)
  else if o.scope ≠ .whole then fallback                                     -- (4)(c)
  else if c.within o x.on then .entitled [⟨.claimant, none, x.on, basis⟩]    -- (1), (3)
  else if x.costsAgreed then .agreed                                         -- (4)(b)
  else if x.unjust then .courtDetermines                                     -- (5)–(6)
  else
    let expiry := o.made + o.periodDays
    .entitled [⟨.claimant, none, expiry, basis⟩,                            -- (5)(a)
               ⟨o.offeror, some expiry, x.on, basis⟩]                       -- (5)(b)

/-- **r 36.13(1), (3)**: an offer on the whole claim, made at least 21 days
before trial and accepted within the relevant period, entitles the claimant
to the costs of the proceedings up to the date of acceptance, assessed on
the standard basis (absent fixed costs). This holds whichever side made the
offer. -/
theorem accept_within_period_standard_costs (c : Case) (o : Offer) (x : Acceptance)
    (hs : c.shortOfTrial o.made = false) (hw : o.scope = .whole) (hin : c.within o x.on = true)
    (hf : x.costsFixed = false) :
    c.acceptanceCosts o x = .entitled [⟨.claimant, none, x.on, .assessed .standard⟩] := by
  simp [Case.acceptanceCosts, hs, hw, hin, hf]

/-- **r 36.13(4)(b), (5)**: where a whole-claim offer is accepted late, costs
are not agreed and the court does not consider the r 36.13(5) orders unjust,
the claimant has costs up to expiry of the relevant period and the offeree
pays the offeror's costs from expiry to acceptance. -/
theorem late_acceptance_default (c : Case) (o : Offer) (x : Acceptance)
    (hs : c.shortOfTrial o.made = false) (hw : o.scope = .whole) (hin : c.within o x.on = false)
    (ha : x.costsAgreed = false) (hu : x.unjust = false) (hf : x.costsFixed = false) :
    c.acceptanceCosts o x =
      .entitled [⟨.claimant, none, o.made + o.periodDays, .assessed .standard⟩,
                 ⟨o.offeror, some (o.made + o.periodDays), x.on, .assessed .standard⟩] := by
  simp [Case.acceptanceCosts, hs, hw, hin, ha, hu, hf]

/-- r 36.13(5)(b): when a claimant accepts a defendant's offer late, the
claimant is the offeree and so pays the defendant's costs after expiry. -/
theorem late_acceptance_claimant_pays (c : Case) (o : Offer) (x : Acceptance)
    (hd : o.offeror = .defendant) (hs : c.shortOfTrial o.made = false) (hw : o.scope = .whole)
    (hin : c.within o x.on = false) (ha : x.costsAgreed = false) (hu : x.unjust = false) :
    ∃ b, ⟨.defendant, some (o.made + o.periodDays), x.on, b⟩ ∈
      (match c.acceptanceCosts o x with | .entitled l => l | _ => []) := by
  refine ⟨if x.costsFixed then .fixed else .assessed .standard, ?_⟩
  simp [Case.acceptanceCosts, hs, hw, hin, ha, hu, hd]

/-- **r 36.13(4)(a)**: an offer made less than 21 days before trial never
carries automatic costs on acceptance; the court decides unless costs are
agreed. -/
theorem short_offer_court_decides (c : Case) (o : Offer) (x : Acceptance)
    (hs : c.shortOfTrial o.made = true) (ha : x.costsAgreed = false) :
    c.acceptanceCosts o x = .courtDetermines := by
  simp [Case.acceptanceCosts, hs, ha]

/-- r 36.13(4)(c): an offer on part of the claim (outside r 36.13(2)) leaves
costs to the court unless agreed. -/
theorem part_offer_court_decides (c : Case) (o : Offer) (x : Acceptance)
    (hs : c.shortOfTrial o.made = false) (hsc : o.scope ≠ .whole) (hb : x.abandonsBalance = false)
    (ha : x.costsAgreed = false) :
    c.acceptanceCosts o x = .courtDetermines := by
  simp [Case.acceptanceCosts, hs, hsc, hb, ha]

/-- r 36.13(7): the claimant's costs include costs of dealing with the
counterclaim if the offer says it takes the counterclaim into account. -/
def Offer.costsIncludeCounterclaim (o : Offer) : Bool := o.takesCounterclaimIntoAccount

/-! ## r 36.14: other effects of acceptance -/

/-- The facts of a settlement by acceptance. -/
structure Settlement where
  /-- r 36.14(2)–(3): whether the offer related to the whole claim. -/
  wholeClaim : Bool
  /-- r 36.14(4): the court's approval is required (e.g. r 21.10). -/
  approvalRequired : Bool := false
  approvalGiven : Option Date := none
  /-- r 36.14(6): the offer is or includes a single sum of money. -/
  singleSum : Bool := true
  /-- r 36.14(6): a different payment period agreed in writing, in days. -/
  agreedPeriod : Option Nat := none
  /-- r 36.14(6)(b): the day of an order under r 41.2 or r 41.8. -/
  order41 : Option Date := none
  /-- The day the sum was paid, if it was. -/
  paid : Option Date := none

namespace Settlement

/-- r 36.14(1), (4): the day the claim is stayed; where approval is
required, only when it is given. -/
def stayFrom (s : Settlement) (accepted : Date) : Option Date :=
  if s.approvalRequired then s.approvalGiven else some accepted

/-- r 36.14(2)–(3): whether the stay covers the whole claim or only the part
the offer related to (it is on the terms of the offer either way). -/
def stayCoversWholeClaim (s : Settlement) : Bool := s.wholeClaim

/-- r 36.14(6): the last day for payment of a single sum: 14 days (or the
period agreed in writing) after acceptance or after the r 41.2 / r 41.8
order. -/
def paymentDue (s : Settlement) (accepted : Date) : Date :=
  s.order41.getD accepted + s.agreedPeriod.getD 14

/-- r 36.14(7): the claimant may enter judgment for the unpaid sum on day
`d` if the time for payment has passed and the sum was not paid in time.

[QA r36-14-6-7] r 36.14(7) says "If such sum is not paid within 14 days of
acceptance of the offer, or such other period as has been agreed, the
claimant may enter judgment for the unpaid sum." It does not mention the
r 36.14(6)(b) case, where the sum is payable "within 14 days of the date
of ... the order when the court makes an order under rule 41.2 ... or rule
41.8", nor a period fixed where "the court orders otherwise". Read
literally (`mayEnterJudgmentLiteral`), it lets the claimant enter judgment
before the sum is due (`literal_judgment_before_payment_due`).

Modelling choice: the time for payment is taken from r 36.14(6) in both
cases (`paymentDue`), so that judgment cannot be entered before the sum is
due. A period fixed by the court is not modelled.

Modelling choice: the condition is that of r 36.14(7), that the sum was not
paid within the time for payment. r 36.14(7) gives judgment "for the unpaid
sum"; the model does not record how much, if any, remains unpaid on day
`d`, so the predicate holds on day `d` even where the sum was paid in full
between the end of the time for payment and day `d`. -/
abbrev mayEnterJudgment (s : Settlement) (accepted d : Date) : Prop :=
  s.singleSum = true ∧ s.paymentDue accepted < d
    ∧ (s.paid.all fun p => decide (s.paymentDue accepted < p)) = true

/-- [QA r36-14-6-7] r 36.14(7) read literally: the 14 days (or the agreed
period) run from acceptance in every case, including the r 36.14(6)(b) case
where payment is due 14 days after the r 41.2 or r 41.8 order. -/
abbrev mayEnterJudgmentLiteral (s : Settlement) (accepted d : Date) : Prop :=
  s.singleSum = true ∧ accepted + s.agreedPeriod.getD 14 < d
    ∧ (s.paid.all fun p => decide (accepted + s.agreedPeriod.getD 14 < p)) = true

/-- [QA r36-14-6-7] A provisional damages offer accepted on Monday 2 March
2026; the court makes the r 41.2 order on Wednesday 1 April 2026, so the sum
is due by Wednesday 15 April (r 36.14(6)(b)). Read literally, r 36.14(7)
lets the claimant enter judgment on Wednesday 18 March, four weeks before
the sum is due; on the reading adopted (`mayEnterJudgment`) it cannot. -/
theorem literal_judgment_before_payment_due :
    let s : Settlement := { wholeClaim := true, order41 := some (Date.ofYMD 2026 4 1) }
    s.paymentDue (Date.ofYMD 2026 3 2) = Date.ofYMD 2026 4 15 ∧
      s.mayEnterJudgmentLiteral (Date.ofYMD 2026 3 2) (Date.ofYMD 2026 3 18) ∧
      ¬ s.mayEnterJudgment (Date.ofYMD 2026 3 2) (Date.ofYMD 2026 3 18) := by
  decide

/-- **r 36.14(6)–(7)**: with no other agreement, no judgment can be entered
for an unpaid single sum within 14 days of acceptance. -/
theorem no_judgment_within_14_days (s : Settlement) (a d : Date) (hp : s.agreedPeriod = none)
    (ho : s.order41 = none) (hd : d.num ≤ a.num + 14) : ¬ s.mayEnterJudgment a d := by
  rintro ⟨-, h, -⟩
  simp only [paymentDue, hp, ho, Option.getD_none, Date.lt_iff, Date.add_num] at h
  omega

/-- The 14 days of r 36.14(6) count every day (r 2.8: more than 5 days). -/
theorem paymentDue_iff (s : Settlement) (cal : Calendar) (a d : Date) (hp : s.agreedPeriod = none)
    (ho : s.order41 = none) :
    withinDaysAfter cal 14 a d ↔ a.num ≤ d.num ∧ d.num ≤ (s.paymentDue a).num := by
  rw [withinDaysAfter_long cal (by decide)]
  simp [paymentDue, hp, ho]

end Settlement

/-- r 36.14(5): a stay does not affect the court's power to enforce the
terms of the offer or to deal with costs (including interest on costs).
r 36.14(8): where an accepted offer (or part of one) is not an offer of a
single sum of money within r 36.14(6), a party who alleges that the other
has not honoured its terms may apply to enforce them without a new claim. -/
structure PowersAfterStay where
  enforceTerms : Bool := true
  dealWithCosts : Bool := true
  enforceWithoutNewClaim : Bool := true

/-! ## r 36.15: offers by some but not all defendants -/

/-- How the defendants are said to be liable. -/
inductive Liability
  /-- r 36.15(2): sued jointly or in the alternative. -/
  | jointOrAlternative
  /-- r 36.15(3): the claimant alleges several liability. -/
  | several
  /-- r 36.15(4): all other cases. -/
  | other
  deriving DecidableEq, Repr

/-- r 36.15(2)–(3): the claimant may accept an offer made by some only of
the defendants without the court's permission. -/
abbrev mayAcceptWithoutPermission (l : Liability) (discontinuesAgainstOthers othersConsentInWriting : Bool) :
    Prop :=
  match l with
  | .jointOrAlternative => discontinuesAgainstOthers = true ∧ othersConsentInWriting = true
  | .several => True
  | .other => False

/-- r 36.15(4) and r 36.11(3)(a): in other cases the court's permission is
needed. -/
def Liability.needsPermission (l : Liability) : Bool := l == .other

/-- r 36.15(3)(b): where liability is several, the claimant may accept and
continue against the other defendants. -/
def Liability.mayContinueAgainstOthers (l : Liability) : Bool := l == .several

theorem other_needs_permission (a b : Bool) : ¬ mayAcceptWithoutPermission .other a b := id

/-! ## r 36.16: restriction on disclosure -/

/-- The facts relevant to telling the trial judge about an offer. -/
structure DisclosureFacts where
  caseDecided : Bool
  /-- r 36.16(3)(a): the defence of tender before claim has been raised. -/
  tenderBeforeClaim : Bool := false
  /-- r 36.16(3)(b): the proceedings were stayed under r 36.14. -/
  stayedOnAcceptance : Bool := false
  /-- r 36.16(3)(c): offeror and offeree agree in writing. -/
  agreedInWriting : Bool := false
  /-- r 36.16(3)(d)(i): some part of or issue in the case is decided. -/
  someIssueDecided : Bool := false
  /-- r 36.16(3)(d)(ii): the offer relates only to decided parts/issues. -/
  offerOnlyDecidedIssues : Bool := false

namespace DisclosureFacts

/-- r 36.16(3)(a)–(c). -/
def generalException (f : DisclosureFacts) : Bool :=
  f.tenderBeforeClaim || f.stayedOnAcceptance || f.agreedInWriting

/-- r 36.16(2)–(3): the fact and terms of this offer may be communicated to
the trial judge. -/
def mayTellTerms (f : DisclosureFacts) : Bool :=
  f.caseDecided || f.generalException || (f.someIssueDecided && f.offerOnlyDecidedIssues)

/-- r 36.16(4)(a): where an issue has been decided, the judge may be told
whether there are other offers ... -/
def mayTellExistenceOfOthers (f : DisclosureFacts) : Bool := f.caseDecided || f.someIssueDecided || f.generalException

/-- **r 36.16(2)**: before the case is decided, an offer relating to undecided
issues cannot be disclosed to the trial judge without tender, a stay or
written agreement. -/
theorem undecided_no_disclosure (f : DisclosureFacts) (hd : f.caseDecided = false)
    (hg : f.generalException = false) (ho : f.offerOnlyDecidedIssues = false) :
    f.mayTellTerms = false := by
  simp [mayTellTerms, hd, hg, ho]

end DisclosureFacts

/-- r 36.16(1): a Part 36 offer is "without prejudice except as to costs". -/
def withoutPrejudiceSaveAsToCosts : Bool := true

/-! ## Dated examples (continuing `exCase` and `exOffer` from `Main.lean`) -/

section Examples

/-- Acceptance on 29 January 2024: claimant's standard costs to that day. -/
example : exCase.acceptanceCosts exOffer { on := Date.ofYMD 2024 1 29 } =
    .entitled [⟨.claimant, none, Date.ofYMD 2024 1 29, .assessed .standard⟩] := by decide

/-- A defendant's offer accepted late on 15 February 2024: the claimant has
costs to 29 January, and pays the defendant's costs from then to
15 February. -/
example : exCase.acceptanceCosts { exOffer with offeror := .defendant } { on := Date.ofYMD 2024 2 15 } =
    .entitled [⟨.claimant, none, Date.ofYMD 2024 1 29, .assessed .standard⟩,
               ⟨.defendant, some (Date.ofYMD 2024 1 29), Date.ofYMD 2024 2 15, .assessed .standard⟩] := by
  decide


/-- Payment of the £20,000 is due by 12 February 2024 (r 36.14(6)). -/
example : ({ wholeClaim := true } : Settlement).paymentDue (Date.ofYMD 2024 1 29) = Date.ofYMD 2024 2 12 := by
  decide


end Examples

end Part36
end CPR
