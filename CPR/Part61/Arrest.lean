import CPR.Part02.Time
import CPR.Part12.DefaultJudgment

/-!
# CPR Part 61: Admiralty Claims (arrest, security, cautions, release, sale, limitation)

Rules 61.5–61.8, 61.10 and 61.11. The module docstring of `CPR.Part61.Main`
holds the source, the comparison with justice.gov.uk and the rule-status table
for the whole Part. This file type-checks on its own (it does not import
`CPR.Part61.Main`); "on or before" for optional dates
uses `Part12.Claim.filedBy`.
-/

namespace CPR
namespace Part61

open Date Part02

/-! ## r 61.5: arrest -/

/-- r 61.5(1): who may apply for arrest in a claim in rem. -/
inductive Applicant
  | claimant
  | judgmentCreditor
  | other
  deriving DecidableEq, Repr

/-- The facts relevant to whether a warrant of arrest may be issued on day
`issueOn`. -/
structure ArrestApplication where
  cal : Calendar
  applicant : Applicant
  claimInRem : Bool
  /-- r 61.5(3)(a): a search of the Register for cautions against arrest was
  requested before the warrant is issued. -/
  registerSearchRequested : Bool
  /-- r 61.5(3)(b): declaration in the PD 61 form filed. -/
  declarationFiled : Bool
  /-- r 61.5(4): beneficial ownership has changed since issue of the claim
  form as a result of a sale or disposal by an admiralty court in rem. -/
  ownershipChangedByCourtSale : Bool
  /-- r 61.5(5): a ship owned by a State whose ships the UK has undertaken
  by treaty to minimise the possibility of arresting. -/
  treatyStateShip : Bool
  /-- r 61.5(5)(a)–(b): notice served on the consular officer and a copy
  attached to the declaration. -/
  consularNoticeServedAndAttached : Bool
  /-- r 61.5(6): a foreign ship of a port of a State with an Order in Council
  under s 4 Consular Relations Act 1968. -/
  consularRelationsActShip : Bool
  /-- When appropriate notice was given to the consul (r 61.5(6)). -/
  noticeToConsulOn : Option Date
  /-- The court's permission (r 61.5(4) "as of right"; r 61.5(6)(a)). -/
  courtPermission : Bool
  /-- r 61.7(5): whether a caution against arrest is in the Register. -/
  cautionAgainstArrestInForce : Bool
  issueOn : Date

namespace ArrestApplication

/-- r 61.5(6): the 2-week consular wait has expired on day `issueOn`.

Modelling choice: "until the expiration of 2 weeks from appropriate notice"
is read as at least 14 clear days after the day of notice (r 2.8). -/
abbrev consularWaitExpired (a : ArrestApplication) : Prop :=
  a.noticeToConsulOn.any (fun n => decide (atLeastDaysAfter a.cal 14 n a.issueOn)) = true

/-- r 61.5: a warrant of arrest may be issued.

Modelling choice: r 61.5(4) says only that the warrant may not issue "as of
right"; it is read as requiring the court's permission. -/
abbrev mayIssue (a : ArrestApplication) : Prop :=
  a.claimInRem = true ∧ a.applicant ≠ .other                          -- (1)
  ∧ a.registerSearchRequested = true ∧ a.declarationFiled = true      -- (3)
  ∧ (a.ownershipChangedByCourtSale = true → a.courtPermission = true) -- (4)
  ∧ (a.treatyStateShip = true → a.consularNoticeServedAndAttached = true) -- (5)
  ∧ (a.consularRelationsActShip = true →                              -- (6)
      a.courtPermission = true ∨ a.consularNoticeServedAndAttached = true
        ∨ a.consularWaitExpired)

/-- r 61.7(5): a caution against arrest in the Register does not prevent
arrest. -/
theorem caution_no_bar (a : ArrestApplication) (b : Bool) :
    { a with cautionAgainstArrestInForce := b }.mayIssue ↔ a.mayIssue := Iff.rfl

/-- r 61.5(6): without permission or r 61.5(5) notice, no warrant may issue
against a Consular Relations Act ship within 2 weeks of notice to the
consul. -/
theorem consular_wait (a : ArrestApplication) (n : Date)
    (hs : a.consularRelationsActShip = true) (hp : a.courtPermission = false)
    (hc : a.consularNoticeServedAndAttached = false) (hn : a.noticeToConsulOn = some n)
    (ht : a.issueOn.num ≤ n.num + 14) : ¬ a.mayIssue := by
  rintro ⟨-, -, -, -, -, -, h6⟩
  rcases h6 hs with h | h | h
  · simp_all
  · simp_all
  · simp only [consularWaitExpired, hn, Option.any_some, decide_eq_true_eq,
      atLeastDaysAfter_long a.cal (by decide : 5 < 14)] at h
    omega

end ArrestApplication

/-- r 61.5(7): a warrant of arrest. -/
structure Warrant where
  issued : Date
  claimFormIssued : Date
  claimFormServed : Option Date
  /-- Any extension of time for service under r 7.6 (as modified by
  r 61.3(5)(b)). -/
  serviceExtendedTo : Option Date
  deriving Repr

namespace Warrant

/-- r 61.3(5)(b): the last day on which the claim form remains valid for
service. -/
def validForServiceUntil (w : Warrant) : Date :=
  w.serviceExtendedTo.getD (w.claimFormIssued.addMonths 12)

/-- r 61.5(7): the warrant may be executed on day `t` if it is within its
12 months' validity and the claim form has been served or remains valid for
service. Modelling choice: "valid for 12 months" runs to the corresponding
date 12 months after issue. -/
abbrev mayExecute (w : Warrant) (t : Date) : Prop :=
  w.issued.num ≤ t.num ∧ t.num ≤ (w.issued.addMonths 12).num
  ∧ (Part12.Claim.filedBy w.claimFormServed t = true ∨ t.num ≤ w.validForServiceUntil.num)

/-- A warrant cannot be executed once the claim form is unserved and has
expired for service. -/
theorem no_execution_after_claim_form_expires (w : Warrant) (t : Date)
    (hs : Part12.Claim.filedBy w.claimFormServed t = false) (ht : w.validForServiceUntil.num < t.num) :
    ¬ w.mayExecute t := by
  rintro ⟨-, -, h | h⟩
  · rw [hs] at h; exact Bool.false_ne_true h
  · omega

end Warrant

/-- r 61.5(8): only the Marshal or his substitute may arrest property. -/
inductive Arrester
  | marshal
  | substitute
  | other
  deriving DecidableEq, Repr

abbrev mayArrest (a : Arrester) : Prop := a ≠ .other

/-- r 61.5(10): who may apply for an order as to the amount and form of
security. -/
abbrev maySeekSecurityOrder (inRemClaimIssued securitySought aosFiled : Bool) : Prop :=
  inRemClaimIssued = true ∧ securitySought = true ∧ aosFiled = true

/-- Warrant issued 3 May 2027 on a claim form issued 1 April 2027 and not yet
served: executable until 1 April 2028 (the claim form's last day for
service), not on 2 April 2028. -/
def exWarrant : Warrant := ⟨ofYMD 2027 5 3, ofYMD 2027 4 1, none, none⟩

example : exWarrant.mayExecute (ofYMD 2028 4 1) := by decide
example : ¬ exWarrant.mayExecute (ofYMD 2028 4 2) := by decide

/-! ## r 61.6: security in a claim in rem -/

/-- r 61.6(1)–(3): a proposed variation of security given to release or to
prevent arrest of property. Amounts in pence. -/
structure SecurityVariation where
  /-- r 61.6(2): the terms of the security provide otherwise. -/
  termsProvideOtherwise : Bool
  currentTotal : Nat
  proposedTotal : Nat
  /-- r 61.6(3): value of the property at the original arrest, or (if not
  arrested) when security was first given. -/
  propertyValue : Nat
  deriving Repr

namespace SecurityVariation

/-- r 61.6(2)(a): the court may order a reduction (and stay the claim until
complied with). -/
abbrev mayReduce (s : SecurityVariation) : Prop :=
  s.termsProvideOtherwise = false ∧ s.proposedTotal < s.currentTotal

/-- r 61.6(2)(b), (3): the court may order an increase (and permit
re-arrest) only if the total would not exceed the property's value. -/
abbrev mayIncrease (s : SecurityVariation) : Prop :=
  s.termsProvideOtherwise = false ∧ s.currentTotal < s.proposedTotal
    ∧ s.proposedTotal ≤ s.propertyValue

/-- r 61.6(3): security already equal to the property's value can never be
increased. -/
theorem no_increase_at_value (s : SecurityVariation) (h : s.propertyValue ≤ s.currentTotal) :
    ¬ s.mayIncrease := by
  rintro ⟨-, h1, h2⟩; omega

end SecurityVariation

/-- A ship is worth £2m when arrested: security of £1.5m may be raised to £2m
but not to £2.1m. -/
example : SecurityVariation.mayIncrease ⟨false, 150000000, 200000000, 200000000⟩ := by decide
example : ¬ SecurityVariation.mayIncrease ⟨false, 150000000, 210000000, 200000000⟩ := by decide

/-! ## r 61.7: cautions against arrest -/

/-- r 61.7(2): the basis of a request for a caution against arrest. -/
inductive CautionBasis
  /-- (a): undertakings (i) to file an acknowledgment of service and (ii) to
  give sufficient security for the claim with interest and costs. -/
  | undertakings (aos security : Bool)
  /-- (b): a limitation fund constituted under art 11 of the 1976
  Convention: (i) a statement that it is constituted and (ii) an
  undertaking that the claimant will acknowledge service. -/
  | limitationFund (statesFund undertakesAos : Bool)
  deriving DecidableEq, Repr

def CautionBasis.sufficient : CautionBasis → Bool
  | .undertakings a s => a && s
  | .limitationFund f u => f && u

/-- r 61.7(2), (4): the court will enter the caution (or renewal). -/
abbrev courtWillEnterCaution (pdForm : Bool) (b : CautionBasis) : Prop :=
  pdForm = true ∧ b.sufficient = true

/-- r 61.7(3)(a), r 61.8(3A)(a): a caution (against arrest or release)
entered on `entered` is valid until the corresponding date 12 months later
(modelling choice, as for `Warrant.mayExecute`). -/
def cautionExpiry (entered : Date) : Date := entered.addMonths 12

/-- r 61.7(3)(b), r 61.8(3A)(b): a renewal gives a further 12 months.
Modelling choice: the further 12 months run from the expiry of the current
period, and the renewal request must be filed while the caution is valid. -/
def renewedExpiry (currentExpiry : Date) : Date := currentExpiry.addMonths 12

abbrev cautionValidOn (entered t : Date) : Prop :=
  entered.num ≤ t.num ∧ t.num ≤ (cautionExpiry entered).num

example : cautionExpiry (ofYMD 2027 6 30) = ofYMD 2028 6 30 := by decide
example : renewedExpiry (cautionExpiry (ofYMD 2028 2 29)) = ofYMD 2030 2 28 := by decide

/-! ## r 61.8: release and cautions against release

Parties are identified by `Nat`. -/

structure ReleaseState where
  /-- (4)(a). -/
  soldByCourt : Bool
  /-- (4)(b): the court orders release on an application by any party. -/
  courtOrderedRelease : Bool
  arrestingParty : Nat
  /-- Persons who have entered cautions against release (r 61.8(2)–(3)). -/
  cautioners : List Nat
  /-- (4)(c): persons who have filed a request for release in the PD form. -/
  requesters : List Nat
  /-- (4)(d)(i): a party has filed a request for release containing an
  undertaking. -/
  undertakingRequestFiled : Bool
  /-- (4)(d)(ii): persons whose consent to release has been filed. -/
  consenters : List Nat
  deriving Repr

namespace ReleaseState

/-- r 61.8(4): property is released from arrest. -/
def released (s : ReleaseState) : Bool :=
  s.soldByCourt || s.courtOrderedRelease
  || (s.requesters.contains s.arrestingParty && s.cautioners.all s.requesters.contains)
  || (s.undertakingRequestFiled && s.consenters.contains s.arrestingParty
        && s.cautioners.all s.consenters.contains)

/-- A caution against release gives its holder a veto over release by the
parties (r 61.8(4)(c)–(d)): only a sale or a court order can then release
the property. -/
theorem cautioner_blocks (s : ReleaseState) (c : Nat) (hc : c ∈ s.cautioners)
    (hr : c ∉ s.requesters) (hk : c ∉ s.consenters)
    (hs : s.soldByCourt = false) (ho : s.courtOrderedRelease = false) :
    s.released = false := by
  have h1 : s.cautioners.all s.requesters.contains = false := by
    rw [List.all_eq_false]; exact ⟨c, hc, by simpa using hr⟩
  have h2 : s.cautioners.all s.consenters.contains = false := by
    rw [List.all_eq_false]; exact ⟨c, hc, by simpa using hk⟩
  simp [released, hs, ho, h1, h2]

end ReleaseState

/-- r 61.8(5)–(6): an application for damages for delay in release caused by
a caution against release. -/
structure DelayDamages where
  releaseDelayedByCaution : Bool
  applicantInterested : Bool
  goodReasonToRequest : Bool
  goodReasonToMaintain : Bool
  deriving Repr

/-- r 61.8(5)–(6): the court may order damages unless satisfied there was
good reason both to request the entry of and to maintain the caution. -/
abbrev DelayDamages.mayOrder (d : DelayDamages) : Prop :=
  d.releaseDelayedByCaution = true ∧ d.applicantInterested = true
    ∧ ¬ (d.goodReasonToRequest = true ∧ d.goodReasonToMaintain = true)

/-- Good reason to enter a caution is not enough: maintaining it without good
reason exposes the cautioner to damages. -/
theorem maintaining_without_reason (d : DelayDamages) (h1 : d.releaseDelayedByCaution = true)
    (h2 : d.applicantInterested = true) (h3 : d.goodReasonToMaintain = false) : d.mayOrder := by
  simp [DelayDamages.mayOrder, h1, h2, h3]

/-- r 61.8(7): who may be made a party to a claim in rem. -/
abbrev mayBeMadeParty (interestedInPropertyOrProceeds affectedByOrder : Bool) : Prop :=
  interestedInPropertyOrProceeds = true ∨ affectedByOrder = true

/-- r 61.8(8)–(10): discharge of cargo where ship or cargo (but not both) is
under arrest. -/
structure CargoDischarge where
  shipArrested : Bool
  cargoArrested : Bool
  /-- (9)(a). -/
  marshalConsidersReasonable : Bool
  /-- (9)(b): written undertaking acceptable to the Marshal to pay his fees
  and expenses on demand. -/
  undertakingGiven : Bool
  deriving Repr

/-- r 61.8(8): exactly one of ship and cargo is under arrest. -/
abbrev CargoDischarge.within (c : CargoDischarge) : Prop := c.shipArrested ≠ c.cargoArrested

/-- r 61.8(9): the Marshal will apply to the court for an order permitting
discharge. -/
abbrev CargoDischarge.marshalWillApply (c : CargoDischarge) : Prop :=
  c.within ∧ c.marshalConsidersReasonable = true ∧ c.undertakingGiven = true

/-- r 61.8(10): without the undertaking the persons interested may be made
parties and apply to the court themselves. legislation.gov.uk prints
paragraph (10) after the "Textual Amendments" block of r 61.8
[QA part61-annotation-f9-r61-8-10]. -/
abbrev CargoDischarge.mayApplyAsParties (c : CargoDischarge) : Prop :=
  c.within ∧ c.undertakingGiven = false

/-! ## r 61.10: sale, priorities and payment out -/

/-- r 61.10(2): an order for sale. -/
structure SaleOrder where
  /-- The court is satisfied there is good reason not to set the times. -/
  goodReasonNotToSet : Bool
  /-- (a): time within which notice of claims against proceeds must be
  filed. -/
  claimsDeadline : Option Date
  /-- (b): time and manner of advertising that time limit. -/
  advertisingSet : Bool
  deriving Repr

/-- r 61.10(2): the order complies with the rule: unless the court is
satisfied that there is good reason not to do so, "it must set" the time for
notice of claims and the time and manner of advertising it.

Source check: "must set" was substituted for "may" in r 61.10(2) by
S.I. 2021/855, r 10(b). justice.gov.uk prints the change in paragraph (1)
("... sale of a ship must set be made in a claim in rem ...") and leaves
paragraph (2) reading "it may –" [QA r61-10-1-2]. The model follows
legislation.gov.uk. -/
abbrev SaleOrder.compliant (o : SaleOrder) : Prop :=
  o.goodReasonNotToSet = true ∨ (o.claimsDeadline.isSome = true ∧ o.advertisingSet = true)

/-- r 61.10(3): a party with a judgment against the property or proceeds may
apply for the determination of priorities "at any time after" the time for
filing claims. -/
abbrev mayApplyForPriorities (hasJudgment : Bool) (claimsDeadline t : Date) : Prop :=
  hasJudgment = true ∧ claimsDeadline.num < t.num

/-- A claim against the proceeds, in the order of priority determined by the
court (r 61.10(3), (5)(a)). Amount in pence. -/
structure ProceedsClaim where
  id : Nat
  amount : Nat
  judgmentCreditor : Bool
  deriving Repr

/-- r 61.10(5): payment out of the proceeds of sale in accordance with the
determination of priorities: claims are paid in ranking order, each in full
if the remaining fund allows, and only judgment creditors are paid.

Modelling choice: the ranking itself (Marshal's expenses, maritime liens,
mortgages, statutory rights in rem, etc.) is substantive Admiralty law, not
in the CPR; it is the order of the input list. Payment "as the court orders"
(r 61.10(5)(b)) is not modelled. -/
def payOut : Nat → List ProceedsClaim → List (Nat × Nat)
  | _, [] => []
  | fund, c :: cs =>
    if c.judgmentCreditor then
      (c.id, min fund c.amount) :: payOut (fund - min fund c.amount) cs
    else (c.id, 0) :: payOut fund cs

/-- Total of the payments. -/
def totalPaid : List (Nat × Nat) → Nat
  | [] => 0
  | p :: ps => p.2 + totalPaid ps

/-- The court never pays out more than the proceeds. -/
theorem totalPaid_le (fund : Nat) (cs : List ProceedsClaim) :
    totalPaid (payOut fund cs) ≤ fund := by
  induction cs generalizing fund with
  | nil => simp [payOut, totalPaid]
  | cons c cs ih =>
    unfold payOut
    split
    · have := ih (fund - min fund c.amount)
      simp only [totalPaid]; omega
    · have := ih fund
      simp only [totalPaid]; omega

/-- Each claimant is paid at most its claim, and a claimant without a judgment
is paid nothing (r 61.10(5)). Payments are listed against claims in order. -/
theorem payOut_sound (fund : Nat) (cs : List ProceedsClaim) :
    ∀ x ∈ cs.zip (payOut fund cs),
      x.2.1 = x.1.id ∧ x.2.2 ≤ x.1.amount ∧ (x.1.judgmentCreditor = false → x.2.2 = 0) := by
  induction cs generalizing fund with
  | nil => simp
  | cons c cs ih =>
    intro x hx
    unfold payOut at hx
    split at hx
    · rcases List.mem_cons.mp hx with h | h
      · subst h; simp_all [Nat.min_le_right]
      · exact ih _ x h
    · rcases List.mem_cons.mp hx with h | h
      · subst h; simp
      · exact ih _ x h

/-- Payment strictly by priority: if the fund does not cover a higher-ranking
judgment creditor, every lower-ranking claimant receives nothing. -/
theorem priority_exhausts (fund : Nat) (c : ProceedsClaim) (cs : List ProceedsClaim)
    (hj : c.judgmentCreditor = true) (hf : fund ≤ c.amount) :
    ∀ p ∈ (payOut fund (c :: cs)).tail, p.2 = 0 := by
  have zero : ∀ ds : List ProceedsClaim, ∀ p ∈ payOut 0 ds, p.2 = 0 := by
    intro ds
    induction ds with
    | nil => simp [payOut]
    | cons d ds ih =>
      intro p hp
      unfold payOut at hp
      split at hp <;>
      · rcases List.mem_cons.mp hp with h | h
        · subst h; simp
        · exact ih p h
  simp only [payOut, hj, ite_true, List.tail_cons]
  have : fund - min fund c.amount = 0 := by omega
  rw [this]; exact zero cs

/-- Proceeds of £1m: the Marshal's expenses (£50,000), a judgment
creditor's lien (£700,000) and a mortgagee's judgment (£600,000) in that
order, with an unadjudicated claim (£100,000) last. -/
def exClaims : List ProceedsClaim :=
  [⟨1, 5000000, true⟩, ⟨2, 70000000, true⟩, ⟨3, 60000000, true⟩, ⟨4, 10000000, false⟩]

example : payOut 100000000 exClaims = [(1, 5000000), (2, 70000000), (3, 25000000), (4, 0)] := by
  decide

/-! ## r 61.11: limitation claims -/

/-- r 61.11(7): a defendant's response deadlines, from service of the
limitation claim form. -/
def defenceOrAdmissionLastDay (served : Date) : Date := served + 28

/-- r 61.11(7)(b): acknowledgment to dispute jurisdiction: 14 days after
service, or (if served out of the jurisdiction) the r 6.35 period, supplied
as `outOfJurisdictionDays`. -/
def jurisdictionAosLastDay (served : Date) (outOfJurisdictionDays : Option Nat) : Date :=
  served + outOfJurisdictionDays.getD 14

/-- r 61.11(8): a defendant who files an acknowledgment under (7)(b) is
treated as accepting jurisdiction unless it applies under Part 11 within 14
days after filing the acknowledgment. Judged on day `t`. -/
def treatedAsAcceptingJurisdiction (aosFiled : Date) (part11AppliedOn : Option Date)
    (t : Date) : Bool :=
  decide ((aosFiled + 14).num < t.num) && !Part12.Claim.filedBy part11AppliedOn (aosFiled + 14)

/-- A served defendant's position in a limitation claim. -/
structure LimitationDefendant where
  named : Bool
  served : Date
  admittedOn : Option Date
  defenceFiledOn : Option Date
  deriving Repr

namespace LimitationDefendant

/-- r 61.11(9)–(10)(a): a restricted limitation decree may be obtained on day
`t` against a named defendant who has admitted the right to limit, or who has
failed to file a defence within the 28 days. -/
def restrictedDecreeAvailable (d : LimitationDefendant) (t : Date) : Bool :=
  d.named && (Part12.Claim.filedBy d.admittedOn t
    || (!Part12.Claim.filedBy d.defenceFiledOn (defenceOrAdmissionLastDay d.served)
        && decide ((defenceOrAdmissionLastDay d.served).num < t.num)))

end LimitationDefendant

/-- r 61.11(11)–(12): the kind of general decree application: under (11) to
the Admiralty Registrar where all served defendants admit; otherwise under
(12). Either way the claimant may apply. -/
inductive GeneralDecreeRoute
  | allAdmit
  | notAllAdmit
  deriving DecidableEq, Repr

def generalDecreeRoute (served : List LimitationDefendant) (t : Date) : GeneralDecreeRoute :=
  if served.all (fun d => Part12.Claim.filedBy d.admittedOn t) then .allAdmit else .notAllAdmit

/-- r 61.11(16): who may apply to set aside a general limitation decree, and
when (within the time fixed in the decree). -/
abbrev maySeekSetAside (isServedDefendant : Bool) (fixedTime t : Date) : Prop :=
  isServedDefendant = false ∧ t.num ≤ fixedTime.num

/-- r 61.11(17): the supporting declaration. -/
structure SetAsideDeclaration where
  claimArisingOutOfOccurrence : Bool
  groundsAgainstDecree : Bool
  deriving Repr

/-- r 61.11(18)–(21): a limitation fund. -/
structure LimitationFund where
  established : Date
  /-- When the limitation claim was commenced (before or after the fund:
  r 61.11(19)). -/
  claimCommencedOn : Option Date
  deriving Repr

/-- r 61.11(20): last day to commence the limitation claim. -/
def LimitationFund.commenceLastDay (f : LimitationFund) : Date := f.established + 75

/-- r 61.11(20): the fund has lapsed by day `t` (money repaid, security
discharged): the 75 days have passed without a claim being commenced. -/
abbrev LimitationFund.lapsed (f : LimitationFund) (t : Date) : Prop :=
  f.commenceLastDay.num < t.num ∧ Part12.Claim.filedBy f.claimCommencedOn f.commenceLastDay = false

/-- A fund established after the limitation claim was started never lapses
under r 61.11(20). -/
theorem fund_after_claim_never_lapses (f : LimitationFund) (c : Date)
    (hc : f.claimCommencedOn = some c) (h : c.num ≤ f.established.num) (t : Date) :
    ¬ f.lapsed t := by
  rintro ⟨-, h2⟩
  have : Part12.Claim.filedBy f.claimCommencedOn f.commenceLastDay = true := by
    rw [hc]; simp only [Part12.Claim.filedBy, Option.any_some]
    exact decide_eq_true (by simp only [LimitationFund.commenceLastDay, Date.add_num]; omega)
  rw [this] at h2; exact Bool.noConfusion h2

/-- r 61.11(21): money in court is paid out, and security discharged, only
under a court order (save for the r 61.11(20) lapse). -/
abbrev fundMayBePaidOut (courtOrder : Bool) : Prop := courtOrder = true

/-- r 61.11(22): a limitation claim brought by counterclaim. -/
abbrev counterclaimAllowed (general permission : Bool) : Prop :=
  general = false ∨ permission = true

/-- Fund constituted Friday 5 March 2027: the claim must be commenced by
Wednesday 19 May 2027, else the fund lapses. -/
example : LimitationFund.commenceLastDay ⟨ofYMD 2027 3 5, none⟩ = ofYMD 2027 5 19 := by decide
example : LimitationFund.lapsed ⟨ofYMD 2027 3 5, none⟩ (ofYMD 2027 5 20) := by decide
example : ¬ LimitationFund.lapsed ⟨ofYMD 2027 3 5, some (ofYMD 2027 5 19)⟩ (ofYMD 2027 12 1) := by
  decide
/-- Limitation claim form served 1 February 2027: the defence or admission is
due by 1 March 2027 and a jurisdiction acknowledgment by 15 February. A
restricted decree may be obtained from 2 March against a named defendant who
has done nothing. -/
example : defenceOrAdmissionLastDay (ofYMD 2027 2 1) = ofYMD 2027 3 1 := by decide
example : jurisdictionAosLastDay (ofYMD 2027 2 1) none = ofYMD 2027 2 15 := by decide
example : (LimitationDefendant.mk true (ofYMD 2027 2 1) none none).restrictedDecreeAvailable
    (ofYMD 2027 3 2) = true := by decide
example : (LimitationDefendant.mk true (ofYMD 2027 2 1) none (some (ofYMD 2027 3 1))).restrictedDecreeAvailable
    (ofYMD 2027 3 2) = false := by decide

end Part61
end CPR
