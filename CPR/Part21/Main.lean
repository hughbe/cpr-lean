import CPR.Part02.Time

/-!
# CPR Part 21: Children and Protected Parties

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/21>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part21>,
page "Updated: Sunday, 1 October 2023".

| Rule  | Subject                                                     | Status |
|-------|-------------------------------------------------------------|--------|
| 21.1  | Scope; definitions (child, protected party, protected beneficiary) | formalised |
| 21.2  | Requirement for a litigation friend; order letting a child act alone; titles | formalised |
| 21.3  | Stage at which a litigation friend becomes necessary; steps without one | formalised |
| 21.4  | Who may be a litigation friend without a court order        | formalised |
| 21.5  | How a person becomes a litigation friend without an order   | formalised (certificate contents, filing time, service) |
| 21.6  | Litigation friend by court order                            | formalised |
| 21.7  | Changing / preventing a litigation friend                   | formalised |
| 21.8  | Appointment by court order: service, whom the court may appoint | formalised |
| 21.9  | When an appointment ceases; notice; 28-day period; costs liability | formalised |
| 21.10 | Compromise etc. needs court approval; Part 8; supporting documents | formalised |
| 21.11 | Control of money recovered                                  | partial (fund type, £100,000 rule, payment out at 18; the investment directions themselves are discretionary and only structural) |
| 21.12 | Costs and expenses of a litigation friend                   | partial (caps in (7)–(8) incl. the CRU deduction in (8), conditions in (1), (4), (9), contents in (10); the r 44.4(3) / r 46.9 factors of (5)–(6) are not modelled) |
| 21.13 | Official Solicitor as guardian of a child's estate          | formalised |

Counts: 11 formalised, 2 partial, 0 structural, 0 omitted.

The civil rules index on justice.gov.uk lists Practice Direction 21 as
revoked. Ages are computed with the
corresponding-date rule of `Date.addMonths` (see `eighteenthBirthday`).

## Source check

The definitive text is
<https://www.legislation.gov.uk/uksi/1998/3132/part/21> (up to date with all
changes in force on or before 14 December 2026). The latest amendment to
Part 21 shown there is of 1 October 2023 (S.I. 2023/572, rr 21.10(6) and
21.12(9); S.I. 2023/788, r 21.5(2)(b)); there
are **no 2024–2026 amendments to Part 21**, and the only outstanding changes
listed (rr 77.1A(c), 77.2A by S.I. 2026/97) do not touch it. Differences from
the justice.gov.uk text:

* **r 21.12(7)** [QA r21-12-7]: legislation.gov.uk opens "Subject to
  paragraph (8)" (S.I. 2023/105 r 14(13)(f)); justice.gov.uk prints
  "(7) Subject to paragraph (7)", which pairs the new numbering with the old
  cross-reference, so the paragraph refers to itself. The legislation.gov.uk
  text does not have this defect. The caps apply together, as the official text requires
  (`withinBothCaps`).
* **r 21.12(8)** [QA r21-12-8-b]: the base for the 25% costs cap is general
  damages for PSLA plus damages for past financial loss "net of any sums
  recoverable by the Compensation Recovery Unit of the Department for Work
  and Pensions" (closing words of para (8), kept when S.I. 2023/105
  r 14(13)(g) substituted "past financial loss" in sub-para (b)).
  justice.gov.uk ends sub-para (b) at "damages for past financial loss" and
  omits these words. `withinCostsCapNet` models the net base;
  `withinCostsCap` is the case with nothing recoverable by the CRU
  (`withinCostsCapNet_zero`).
* **r 21.9(6)** [QA r21-9-6-justice]: justice.gov.uk drops the opening
  "If" ("(6) that party does not serve the notice ..."). See
  `mayStayOrStrikeOut`.
* [QA b3-part21] Verbal differences on justice.gov.uk (legislation.gov.uk
  first): r 21.8(3)(a) "or appearing to act as such"; r 21.9(4)(a) "his
  litigation friend"; r 21.12(5) "rule 44.4(3) and rule 46.9";
  r 21.12(2)(b) ends "; or".

Points in the official text itself (justice.gov.uk agrees unless stated):
* [QA r21-3-2-3] r 21.3(2) and (3): "without the the court's permission".
  S.I. 2023/105 r 14(4) substituted "the court's permission" for "permission
  of the court" and left the original "the"; justice.gov.uk reads "without
  the court's permission". See `StepContext.permissionNeeded`.
* [QA r21-12-10-h-ii] r 21.12(10)(h)(ii): "net of any sums recoverable by the
  Compensation Recovery Unit or the Department for Work and Pensions", where
  para (8) has "Compensation Recovery Unit of the Department for Work and
  Pensions" (as inserted by S.I. 2023/105 r 14(13)(i)). See
  `CostsWitnessStatement`.
* [QA r21-11-9-a-e] r 21.11(9)(a) applies where "the amount is £100,000 or
  more"; r 21.11(9)(e) allows "an amount exceeding £100,000" to be retained
  in court. See `mayRetainInCourt` and `retention_readings_differ`.
-/

namespace CPR
namespace Part21

open Date Part02

/-! ## r 21.1: scope and definitions -/

/-- r 21.1(2)(b): a child is a person under 18. `eighteenthBirthday dob` is the
day on which a person born on `dob` reaches 18.

Modelling choice: a person reaches 18 on the corresponding date 216
calendar months after birth (`Date.addMonths`), so a person born on
29 February reaches 18 on 28 February in a common year. Section 9 of the
Family Law Reform Act 1969 (age attained at the start of the anniversary)
does not settle the leap-day case; 1 March is the other possible reading. -/
def eighteenthBirthday (dob : Date) : Date := dob.addMonths (18 * 12)

/-- r 21.1(2)(b): is a person born on `dob` a child on day `t`? -/
def isChildOn (dob t : Date) : Bool := decide (t.num < (eighteenthBirthday dob).num)

/-- The facts about a party (or intended party) that Part 21 turns on, at the
time under consideration. -/
structure Party where
  dob : Date
  /-- r 21.1(2)(c)–(d): lacks capacity, within the meaning of the Mental
  Capacity Act 2005, to conduct the proceedings. -/
  lacksLitigationCapacity : Bool
  /-- r 21.1(2)(e): lacks capacity to manage and control money recovered in
  the proceedings. -/
  lacksCapacityToManageMoney : Bool
  deriving Repr

namespace Party
def isChild (p : Party) (t : Date) : Bool := isChildOn p.dob t
/-- r 21.1(2)(d). -/
def isProtectedParty (p : Party) : Bool := p.lacksLitigationCapacity
/-- r 21.1(2)(e): a protected beneficiary is a protected party who also lacks
capacity to manage the money recovered. -/
def isProtectedBeneficiary (p : Party) : Bool :=
  p.isProtectedParty && p.lacksCapacityToManageMoney
end Party

/-- Every protected beneficiary is a protected party (r 21.1(2)(e)). -/
theorem protectedBeneficiary_isProtected (p : Party) (h : p.isProtectedBeneficiary = true) :
    p.isProtectedParty = true := by
  simp [Party.isProtectedBeneficiary] at h; exact h.1

/-- r 21.1(1)(c): kinds of proceedings. -/
inductive ProceedingsKind
  /-- (i) proceedings under Part 75 (traffic enforcement). -/
  | part75
  /-- (ii) enforcement of specified debts by taking control of goods. -/
  | takingControlOfGoods
  /-- (iii) applications in relation to such enforcement. -/
  | takingControlOfGoodsApplication
  | other
  deriving DecidableEq, Repr

/-- r 21.1(1)(c): whether Part 21 applies.

Modelling choice: the closing words "where one of the parties to the
proceedings is a child" are read as qualifying all three limbs, so Part 21
still applies to such proceedings involving a protected party who is not a
child. -/
def partApplies (k : ProceedingsKind) (aPartyIsChild : Bool) : Bool :=
  match k with
  | .other => true
  | _ => !aPartyIsChild

/-! ## r 21.2: requirement for a litigation friend -/

/-- The status of a party for r 21.2–21.3. -/
structure Status where
  child : Bool
  protectedParty : Bool
  /-- An order under r 21.2(3) permitting the child to act without a
  litigation friend. -/
  orderToActAlone : Bool
  /-- Such an order can only be made for a child. -/
  order_child : orderToActAlone = true → child = true

/-- r 21.2(1)–(2): must the party have a litigation friend? A protected
party always must; a child must unless there is an order under r 21.2(3). -/
def Status.mustHaveLitigationFriend (s : Status) : Bool :=
  s.protectedParty || (s.child && !s.orderToActAlone)

/-- r 21.2(1): a protected party must have a litigation friend, even if
(as a child) they have an order under r 21.2(3). -/
theorem protected_must_have_friend (s : Status) (h : s.protectedParty = true) :
    s.mustHaveLitigationFriend = true := by
  simp [Status.mustHaveLitigationFriend, h]

/-- r 21.2(2): a child must have a litigation friend unless the court has
ordered otherwise. -/
theorem child_must_have_friend_unless_order (s : Status) (hc : s.child = true)
    (ho : s.orderToActAlone = false) : s.mustHaveLitigationFriend = true := by
  simp [Status.mustHaveLitigationFriend, hc, ho]

/-- An adult with capacity never needs a litigation friend. -/
theorem adult_with_capacity_needs_none (s : Status) (hc : s.child = false)
    (hp : s.protectedParty = false) : s.mustHaveLitigationFriend = false := by
  simp [Status.mustHaveLitigationFriend, hc, hp]

/-- r 21.2(4)(b)–(c): an application under r 21.2(3) must be on notice to
the litigation friend if the child has one, and may otherwise be made
without notice. -/
def orderApplicationNeedsNotice (childHasLitigationFriend : Bool) : Bool :=
  childHasLitigationFriend

/-- r 21.2(5): after an r 21.2(3) order, the court may appoint a litigation
friend if it later appears desirable. -/
def mayAppointAfterOrderToActAlone (orderMade desirable : Bool) : Bool :=
  orderMade && desirable

/-- How a party appears in the title to the proceedings (r 21.2(6)–(7)). -/
inductive Representation
  | childByFriend (litigationFriend : String)
  | protectedPartyByFriend (litigationFriend : String)
  | childActingAlone
  | adult

/-- r 21.2(6)–(7): the title. -/
def title (name : String) : Representation → String
  | .childByFriend lf => name ++ " (a child) by " ++ lf ++ " as litigation friend"
  | .protectedPartyByFriend lf => name ++ " (a protected party) by " ++ lf ++ " as litigation friend"
  | .childActingAlone => name ++ " (a child)"
  | .adult => name

example : title "Amy Smith" (.childByFriend "Ben Smith")
    = "Amy Smith (a child) by Ben Smith as litigation friend" := by decide
example : title "Amy Smith" .childActingAlone = "Amy Smith (a child)" := by decide

/-! ## r 21.3: steps before a litigation friend is in place -/

/-- Steps that may be taken in relation to a child or protected party. -/
inductive Step
  /-- r 21.3(2)(a): an application against the child or protected party
  before proceedings have started. -/
  | preActionApplication
  /-- r 21.3(2)(b)(i). -/
  | issueClaimForm
  | serveClaimForm
  /-- r 21.3(2)(b)(ii): applying for the appointment of a litigation friend
  under r 21.6. -/
  | applyForLitigationFriend
  /-- Any other step in the proceedings. -/
  | other
  deriving DecidableEq, Repr

/-- r 21.3(2)(b)(i)–(ii): the steps that may be taken without permission
before a litigation friend is in place. -/
def Step.excepted : Step → Bool
  | .issueClaimForm | .serveClaimForm | .applyForLitigationFriend => true
  | _ => false

/-- The circumstances in which a step is taken. -/
structure StepContext where
  /-- Status of the child or protected party concerned. -/
  status : Status
  /-- Has the child or protected party a litigation friend when the step is
  taken? -/
  hasLitigationFriend : Bool
  /-- r 21.3(3): the party lost capacity during the proceedings. -/
  capacityLostDuringProceedings : Bool
  /-- The court has given permission for the step. -/
  courtPermission : Bool

namespace StepContext

/-- r 21.3(1): the rule applies to a child or protected party unless an
order under r 21.2(3) has been made. -/
def ruleApplies (c : StepContext) : Bool :=
  !c.status.orderToActAlone && (c.status.child || c.status.protectedParty)

/-- r 21.3(2)–(3): does step `s` need the court's permission?

Modelling choice: r 21.3(3) ("no party may take any further step") has no
exceptions, so once a party has lost capacity during the proceedings even an
application for a litigation friend is read as needing permission.

[QA r21-3-2-3] Both paragraphs read "without the the court's permission":
S.I. 2023/105 r 14(4) substituted "the court's permission" for "permission of
the court" and left the original "the". Wording only. -/
def permissionNeeded (c : StepContext) (s : Step) : Bool :=
  c.ruleApplies && !c.hasLitigationFriend &&
    (c.capacityLostDuringProceedings || !s.excepted)

/-- Whether the step may be taken. -/
abbrev mayTakeStep (c : StepContext) (s : Step) : Prop :=
  c.permissionNeeded s = false ∨ c.courtPermission = true

/-- r 21.3(4): any step taken before the child or protected party has a
litigation friend has no effect unless the court orders otherwise.

Modelling choice: "any step" is read literally: it includes the steps that
r 21.3(2)(b) allows without permission (issuing and serving the claim form),
since r 21.3(2) is about permission and r 21.3(4) about effect; the court's
power to "order otherwise" is what gives such steps effect. -/
def stepHasEffect (c : StepContext) (courtOrdersOtherwise : Bool) : Bool :=
  !c.ruleApplies || c.hasLitigationFriend || courtOrdersOtherwise

end StepContext

/-- An adult protected party can never have an order under r 21.2(3). -/
theorem order_false_of_adult (s : Status) (h : s.child = false) : s.orderToActAlone = false := by
  cases ho : s.orderToActAlone
  · rfl
  · have := s.order_child ho; simp_all

/-- r 21.3(4): a step taken against a protected party who has no litigation
friend has no effect unless the court orders otherwise. -/
theorem protected_step_without_friend_ineffective (c : StepContext)
    (hp : c.status.protectedParty = true) (hc : c.status.child = false)
    (hlf : c.hasLitigationFriend = false) :
    c.stepHasEffect false = false := by
  simp [StepContext.stepHasEffect, StepContext.ruleApplies, order_false_of_adult _ hc, hp, hlf]

/-- The same for a child with no r 21.2(3) order. -/
theorem child_step_without_friend_ineffective (c : StepContext)
    (hc : c.status.child = true) (ho : c.status.orderToActAlone = false)
    (hlf : c.hasLitigationFriend = false) :
    c.stepHasEffect false = false := by
  simp [StepContext.stepHasEffect, StepContext.ruleApplies, hc, ho, hlf]

/-- If the court orders otherwise, the step is effective. -/
theorem court_may_validate (c : StepContext) : c.stepHasEffect true = true := by
  simp [StepContext.stepHasEffect]

/-- r 21.3(2)(b)(i): a claim form may be issued and served against a child or
protected party without permission (outside r 21.3(3)). -/
theorem may_issue_and_serve (c : StepContext) (h : c.capacityLostDuringProceedings = false) :
    c.mayTakeStep .issueClaimForm ∧ c.mayTakeStep .serveClaimForm := by
  simp [StepContext.mayTakeStep, StepContext.permissionNeeded, Step.excepted, h]

/-- r 21.3(2)(a): no application against a child or protected party before
proceedings start, without a litigation friend, unless the court permits. -/
theorem preAction_needs_permission (c : StepContext) (ha : c.ruleApplies = true)
    (hlf : c.hasLitigationFriend = false) (hperm : c.courtPermission = false) :
    ¬ c.mayTakeStep .preActionApplication := by
  simp [StepContext.mayTakeStep, StepContext.permissionNeeded, Step.excepted, ha, hlf, hperm]

/-- r 21.3(3): once a party has lost capacity during the proceedings, no
party may take any step at all without permission until a litigation friend
is in place. -/
theorem capacity_lost_blocks_all (c : StepContext) (s : Step) (ha : c.ruleApplies = true)
    (hl : c.capacityLostDuringProceedings = true) (hlf : c.hasLitigationFriend = false)
    (hperm : c.courtPermission = false) : ¬ c.mayTakeStep s := by
  simp [StepContext.mayTakeStep, StepContext.permissionNeeded, ha, hl, hlf, hperm]

/-! ## r 21.4: who may be a litigation friend without a court order -/

/-- A person proposing to act as litigation friend. -/
structure Candidate where
  /-- r 21.4(2): a deputy appointed by the Court of Protection with power to
  conduct these proceedings on the protected party's behalf. -/
  isDeputyWithPower : Bool
  /-- r 21.4(3)(a). -/
  fairAndCompetent : Bool
  /-- r 21.4(3)(b). -/
  adverseInterest : Bool
  /-- r 21.4(3)(c): undertakes to pay costs the claimant is ordered to pay
  (subject to a right to be repaid from the claimant's assets). -/
  costsUndertaking : Bool
  deriving Repr

/-- r 21.4(3)(a)–(c); the costs undertaking matters only where the child or
protected party is a claimant. -/
def meets21_4_3 (forClaimant : Bool) (c : Candidate) : Bool :=
  c.fairAndCompetent && !c.adverseInterest && (!forClaimant || c.costsUndertaking)

/-- The circumstances relevant to r 21.4. -/
structure FriendContext where
  /-- r 21.4(1): the court has appointed a litigation friend. -/
  courtHasAppointed : Bool
  /-- The party is a protected party (as opposed to a child only). -/
  protectedParty : Bool
  /-- r 21.4(3): a deputy with power has been appointed for the protected
  party. -/
  deputyExists : Bool
  /-- The child or protected party is (or is to be) a claimant. -/
  forClaimant : Bool

/-- r 21.4: may the candidate act as litigation friend without a court
order? -/
def mayActWithoutOrder (f : FriendContext) (c : Candidate) : Bool :=
  !f.courtHasAppointed &&
    ((f.protectedParty && c.isDeputyWithPower)                              -- r 21.4(2)
      || (!(f.protectedParty && f.deputyExists) && meets21_4_3 f.forClaimant c))  -- r 21.4(3)

/-- No one with an interest adverse to the child or protected party may act
as litigation friend without a court order, unless they are the Court of
Protection deputy (r 21.4(2)–(3)). -/
theorem adverse_interest_bars_acting (f : FriendContext) (c : Candidate)
    (hd : c.isDeputyWithPower = false) (ha : c.adverseInterest = true) :
    mayActWithoutOrder f c = false := by
  simp [mayActWithoutOrder, meets21_4_3, hd, ha]

/-- r 21.4(3)(c): a litigation friend for a claimant must give the costs
undertaking (unless a deputy). -/
theorem claimant_friend_needs_undertaking (f : FriendContext) (c : Candidate)
    (hcl : f.forClaimant = true) (hd : c.isDeputyWithPower = false)
    (hu : c.costsUndertaking = false) : mayActWithoutOrder f c = false := by
  simp [mayActWithoutOrder, meets21_4_3, hcl, hd, hu]

/-- r 21.4(1): once the court has appointed a litigation friend nobody else
can act under r 21.4. -/
theorem court_appointment_excludes (f : FriendContext) (c : Candidate)
    (h : f.courtHasAppointed = true) : mayActWithoutOrder f c = false := by
  simp [mayActWithoutOrder, h]

/-! ## r 21.5: becoming a litigation friend without a court order -/

/-- r 21.5(4): the certificate of suitability. -/
structure CertificateOfSuitability where
  verifiedByStatementOfTruth : Bool
  /-- (a) -/
  agreesToAct : Bool
  /-- (b) knows or believes the person is a child or lacks capacity. -/
  statesKnowledgeOrBelief : Bool
  /-- (b) in the case of lack of capacity, the grounds. -/
  statesGroundsOfBelief : Bool
  /-- (c) -/
  statesMeets21_4_3 : Bool
  deriving Repr

/-- r 21.5(4): the certificate is complete (grounds are needed only for a
protected party). -/
def CertificateOfSuitability.complete (protectedParty : Bool) (c : CertificateOfSuitability) :
    Bool :=
  c.verifiedByStatementOfTruth && c.agreesToAct && c.statesKnowledgeOrBelief
    && (!protectedParty || c.statesGroundsOfBelief) && c.statesMeets21_4_3

/-- r 21.5(2)–(3): when the deputy's official copy order, or anyone else's
certificate, must be filed: when the claim is made (for a claimant), or when
the person first takes a step for the defendant.

Modelling choice: "at the time when" is read as "on or before that day". -/
def filedInTime (forClaimant : Bool) (claimMadeOn firstStepOn filedOn : Date) : Bool :=
  decide (filedOn.num ≤ (if forClaimant then claimMadeOn else firstStepOn).num)

/-- The filings and service under r 21.5 by a person who is not a deputy. -/
structure NonDeputyFiling where
  protectedParty : Bool
  forClaimant : Bool
  claimMadeOn : Date
  firstStepOn : Date
  certificate : CertificateOfSuitability
  certificateFiledOn : Date
  /-- r 21.5(5)(a): served on every person on whom the claim form should be
  served under r 6.13. -/
  servedOnRule6_13Persons : Bool
  /-- r 21.5(5)(b): certificate of service filed with it. -/
  certificateOfServiceFiled : Bool
  /-- r 21.5(6): belief in lack of capacity rests on expert opinion. -/
  beliefBasedOnExpertOpinion : Bool
  expertOpinionServed : Bool

/-- r 21.5(3)–(6) complied with. -/
def NonDeputyFiling.complies (f : NonDeputyFiling) : Bool :=
  f.certificate.complete f.protectedParty
    && filedInTime f.forClaimant f.claimMadeOn f.firstStepOn f.certificateFiledOn
    && f.servedOnRule6_13Persons && f.certificateOfServiceFiled
    && (!(f.protectedParty && f.beliefBasedOnExpertOpinion) || f.expertOpinionServed)

/-- r 21.5(2): a deputy instead files an official copy of the Court of
Protection order, at the same times. -/
def deputyComplies (forClaimant : Bool) (claimMadeOn firstStepOn : Date)
    (officialCopyFiledOn : Option Date) : Bool :=
  match officialCopyFiledOn with
  | some d => filedInTime forClaimant claimMadeOn firstStepOn d
  | none => false

/-! ## rr 21.6–21.8: litigation friend by court order -/

/-- r 21.6(2): who may apply for an order appointing a litigation friend. -/
inductive Applicant
  | proposedFriend
  | party
  | other
  deriving DecidableEq, Repr

def mayApplyForAppointment : Applicant → Bool
  | .proposedFriend | .party => true
  | .other => false

/-- r 21.6(3): facts which oblige a claimant to apply for an appointment. -/
structure ClaimantDutyFacts where
  /-- (a) a claim against a child or protected party. -/
  claimAgainstChildOrPP : Bool
  /-- (b) -/
  noLitigationFriend : Bool
  /-- (c) no r 21.2(3) order. -/
  noOrderToActAlone : Bool
  /-- (d)(i) someone not entitled to be a litigation friend files a defence. -/
  defenceByNonEntitled : Bool
  /-- (d)(ii) the claimant wishes to take some step. -/
  claimantWishesToTakeStep : Bool

def ClaimantDutyFacts.mustApply (f : ClaimantDutyFacts) : Bool :=
  f.claimAgainstChildOrPP && f.noLitigationFriend && f.noOrderToActAlone
    && (f.defenceByNonEntitled || f.claimantWishesToTakeStep)

/-- An application under r 21.6, 21.7 or 21.8. -/
structure AppointmentApplication where
  forClaimant : Bool
  /-- r 21.6(4) / r 21.7(2): supported by evidence (for r 21.6, of all the
  r 21.4(3) matters). -/
  supportedByEvidence : Bool
  /-- The person the court would appoint. -/
  appointee : Candidate
  /-- r 21.6(6): the appointee is the Official Solicitor. -/
  appointeeIsOfficialSolicitor : Bool
  /-- r 21.6(6): the order provides for the Official Solicitor's charges,
  expenses and disbursements. -/
  orderProvidesForOSCharges : Bool

/-- rr 21.6(4)–(6), 21.7(2)–(3), 21.8(4): the court may appoint only a
person who satisfies r 21.4(3), on an application supported by evidence,
and (for the Official Solicitor) by an order providing for his charges. -/
def AppointmentApplication.courtMayAppoint (a : AppointmentApplication) : Bool :=
  a.supportedByEvidence && meets21_4_3 a.forClaimant a.appointee
    && (!a.appointeeIsOfficialSolicitor || a.orderProvidesForOSCharges)

/-- The court can never appoint a litigation friend with an interest adverse
to the child or protected party. -/
theorem court_never_appoints_adverse (a : AppointmentApplication)
    (h : a.courtMayAppoint = true) : a.appointee.adverseInterest = false := by
  simp [AppointmentApplication.courtMayAppoint, meets21_4_3] at h
  exact h.1.2.1.2

/-- r 21.8(1)–(3): persons to be served with the application. -/
structure ServiceList21_8 where
  rule6_13Persons : Bool
  /-- r 21.8(2): the protected party (r 21.6 only, unless the court directs
  otherwise). -/
  protectedPartyServed : Bool
  /-- r 21.8(3)(a): the current or apparent litigation friend (r 21.7 only). -/
  currentFriendServed : Bool
  /-- r 21.8(3)(b): the proposed litigation friend, if not the applicant
  (r 21.7 only). -/
  proposedFriendServed : Bool

/-- r 21.8(1)–(3): has the application been served on everyone required? -/
def ServiceList21_8.complete (underRule21_7 protectedParty courtDirectsOtherwise
    proposedIsApplicant : Bool) (s : ServiceList21_8) : Bool :=
  s.rule6_13Persons
    && (underRule21_7 || !protectedParty || courtDirectsOtherwise || s.protectedPartyServed)
    && (!underRule21_7 || (s.currentFriendServed && (proposedIsApplicant || s.proposedFriendServed)))

/-! ## r 21.9: when an appointment ceases -/

/-- r 21.9(1)–(2): has the appointment ceased by day `t`? For a child who is
not a protected party it ceases automatically at 18; otherwise (and in any
case) only by court order (r 21.9(2), r 21.7(1)(b)). -/
def appointmentCeased (protectedParty : Bool) (dob : Date) (endedByOrderOn : Option Date)
    (t : Date) : Bool :=
  (!protectedParty && decide ((eighteenthBirthday dob).num ≤ t.num))
    || endedByOrderOn.any (·.num ≤ t.num)

/-- r 21.9(1): the appointment of a child's litigation friend ceases on the
child's 18th birthday, without any order. -/
theorem ceases_at_eighteen (dob : Date) (o : Option Date) :
    appointmentCeased false dob o (eighteenthBirthday dob) = true := by
  simp [appointmentCeased]

/-- … and not before, absent a court order. -/
theorem not_ceased_while_child (dob t : Date) (h : isChildOn dob t = true) :
    appointmentCeased false dob none t = false := by
  simp [appointmentCeased, isChildOn] at *; omega

/-- r 21.9(2): a protected party's litigation friend remains in office,
whatever the party's age and even if capacity is regained, until a court
order ends the appointment. -/
theorem protected_continues_until_order (dob t : Date) :
    appointmentCeased true dob none t = false := by
  simp [appointmentCeased]

/-- r 21.9(4)–(5): the notice that the appointment has ceased. -/
structure CessationNotice where
  /-- (4)(a) -/
  statesCeased : Bool
  /-- (4)(b) -/
  givesAddressForService : Bool
  /-- (4)(c) -/
  statesWhetherContinuing : Bool
  /-- (5) where the party was a child. -/
  statesReached18 : Bool
  signedPersonally : Bool

def CessationNotice.complete (wasChild : Bool) (n : CessationNotice) : Bool :=
  n.statesCeased && n.givesAddressForService && n.statesWhetherContinuing
    && (!wasChild || (n.statesReached18 && n.signedPersonally))

/-- r 21.9(4), (6): was the notice served within 28 days after the day the
appointment ceased? -/
def noticeInTime (cal : Calendar) (ceasedOn : Date) (servedOn : Option Date) : Bool :=
  match servedOn with
  | some d => decide (withinDaysAfter cal 28 ceasedOn d)
  | none => false

/-- r 21.9(6): the court's power, on application made on day `t`, to stay or
strike out that party's claim or defence exists once the 28 days have run
out without the notice having been served within them.

Modelling choice: a notice served late does not remove the power, since the
condition is that the party "does not serve the notice ... within 28 days".

[QA r21-9-6-justice] legislation.gov.uk reads "If that party does not serve
the notice required by paragraph (4) within 28 days ..."; justice.gov.uk
drops "If", so its sentence does not make sense. -/
abbrev mayStayOrStrikeOut (cal : Calendar) (ceasedOn : Date) (servedOn : Option Date)
    (t : Date) : Prop :=
  noticeInTime cal ceasedOn servedOn = false ∧ ceasedOn.num + 28 < t.num

/-- Serving the r 21.9(4) notice no later than 28 days after the appointment
ceased means that the r 21.9(6) power never arises. -/
theorem notice_by_day_28_safe (cal : Calendar) (ceasedOn d t : Date)
    (h1 : ceasedOn.num ≤ d.num) (h2 : d.num ≤ ceasedOn.num + 28) :
    ¬ mayStayOrStrikeOut cal ceasedOn (some d) t := by
  have : withinDaysAfter cal 28 ceasedOn d :=
    (withinDaysAfter_long cal (by decide) ceasedOn d).mpr ⟨h1, h2⟩
  simp [noticeInTime, this]

/-- r 21.9(7): the former litigation friend's liability for costs continues
on day `t` unless the party or the former litigation friend has by then
served notice that the appointment has ceased. -/
def costsLiabilityContinues (partyNoticeOn friendNoticeOn : Option Date) (t : Date) : Bool :=
  !(partyNoticeOn.any (·.num ≤ t.num) || friendNoticeOn.any (·.num ≤ t.num))

/-! ## r 21.10: compromise by or on behalf of a child or protected party -/

/-- r 21.10(1): the transactions caught. -/
inductive Transaction
  | settlement
  | compromise
  | payment
  | voluntaryInterimPayment
  | acceptanceOfMoneyPaidIntoCourt
  deriving DecidableEq, Repr

/-- A settlement (in the wide sense of r 21.10(1)), so far as it relates to
one claim. -/
structure Settlement where
  kind : Transaction
  /-- The claim is by, on behalf of, or against a child or protected party. -/
  claimByOrAgainstChildOrPP : Bool
  courtApproved : Bool
  /-- Whether the parties knew of the incapacity: irrelevant
  (*Dunhill v Burgin* [2014] UKSC 18). -/
  partiesKnewOfIncapacity : Bool
  /-- Whether the litigation friend agreed: also irrelevant to validity. -/
  litigationFriendAgreed : Bool

/-- r 21.10(1): validity. -/
def Settlement.valid (s : Settlement) : Bool :=
  !s.claimByOrAgainstChildOrPP || s.courtApproved

/-- r 21.10(1): no settlement, compromise or payment (including a voluntary
interim payment), and no acceptance of money paid into court, by or on behalf
of or against a child or protected party is valid without the court's
approval. -/
theorem settlement_invalid_without_approval (s : Settlement)
    (h : s.claimByOrAgainstChildOrPP = true) (ha : s.courtApproved = false) :
    s.valid = false := by
  simp [Settlement.valid, h, ha]

/-- Validity does not depend on whether anyone knew of the incapacity or on
the litigation friend's agreement. -/
theorem validity_ignores_knowledge (s : Settlement) (k f : Bool) :
    { s with partiesKnewOfIncapacity := k, litigationFriendAgreed := f }.valid = s.valid := rfl

/-- The part of a settlement relating to an adult co-party with capacity
needs no approval. -/
theorem adult_part_valid (s : Settlement) (h : s.claimByOrAgainstChildOrPP = false) :
    s.valid = true := by
  simp [Settlement.valid, h]

/-- r 21.10(2): a claim whose sole purpose is approval of a pre-action
settlement must use Part 8 and include a request for approval. -/
def mustUsePart8 (agreedBeforeProceedings solePurposeApproval : Bool) : Bool :=
  agreedBeforeProceedings && solePurposeApproval

/-- r 21.10(3), (4), (7): documents supporting a request for approval. -/
structure ApprovalBundle where
  draftConsentOrder : Bool                  -- (a)
  liabilityDetails : Bool                   -- (b)
  ageAndOccupation : Bool                   -- (c)
  friendApprovesConfirmation : Bool         -- (d)
  expertEvidence : Bool                     -- (e)
  /-- (f) only for a personal injury claim arising from an accident. -/
  isPIAccident : Bool
  accidentAndLossDetails : Bool
  liabilityDocuments : Bool                 -- (g)
  /-- (h) a legal opinion, except in very clear cases. -/
  veryClearCase : Bool
  legalOpinion : Bool
  /-- (4) damages for future financial loss: periodical payments considered. -/
  futureFinancialLoss : Bool
  periodicalPaymentsConsidered : Bool
  /-- (7) a sum apportioned to a dependent child. -/
  dependentChildApportionment : Bool
  futureEarningsOfDeceased : Bool
  natureOfDependency : Bool

/-- Modelling choice: r 21.10(4) is a condition on the court's approval, not
on the papers; it is included here because without it the court cannot
approve. -/
def ApprovalBundle.complete (b : ApprovalBundle) : Bool :=
  b.draftConsentOrder && b.liabilityDetails && b.ageAndOccupation
    && b.friendApprovesConfirmation && b.expertEvidence
    && (!b.isPIAccident || b.accidentAndLossDetails) && b.liabilityDocuments
    && (b.veryClearCase || b.legalOpinion)
    && (!b.futureFinancialLoss || b.periodicalPaymentsConsidered)
    && (!b.dependentChildApportionment || (b.futureEarningsOfDeceased && b.natureOfDependency))

/-! ## r 21.11: control of money recovered -/

/-- r 21.11(1): money recovered by or for a child or protected party (or
money in court accepted on their behalf) may be dealt with only in
accordance with the court's directions. -/
def dealingPermitted (recoveredForChildOrPP inAccordanceWithDirections : Bool) : Bool :=
  !recoveredForChildOrPP || inAccordanceWithDirections

/-- How the fund is administered. -/
inductive FundType
  /-- r 21.11(8): a child who is not a protected beneficiary. -/
  | childFund
  /-- r 21.11(4), (9). -/
  | protectedBeneficiaryFund
  /-- A protected party who is not a protected beneficiary (r 21.11(3)):
  only the general directions power applies. -/
  | otherDirected
  deriving DecidableEq, Repr

/-- r 21.11(3)–(4), (8)–(9): the type of fund. -/
def fundType (child protectedBeneficiary childLacksMoneyCapacityBeyond18 : Bool) : FundType :=
  if protectedBeneficiary || (child && childLacksMoneyCapacityBeyond18) then .protectedBeneficiaryFund
  else if child then .childFund
  else .otherDirected

/-- r 21.11(8)(b)–(c): money left invested in court for a child is paid out
when the child reaches 18. -/
def payOutDate (dob : Date) : Date := eighteenthBirthday dob

/-- r 21.11(9)(a)–(b): the court must direct the litigation friend to apply
to the Court of Protection for a deputy where £100,000 or more (whole
pounds) is recovered for a protected beneficiary, unless an attorney under a
registered EPA/LPA or a deputy is already in place. -/
def mustDirectCoPApplication (amountPounds : Nat) (attorneyOrDeputyInPlace : Bool) : Bool :=
  decide (100000 ≤ amountPounds) && !attorneyOrDeputyInPlace

theorem no_CoP_direction_below_100k (a : Nat) (h : a < 100000) (x : Bool) :
    mustDirectCoPApplication a x = false := by
  simp [mustDirectCoPApplication]; omega

example : mustDirectCoPApplication 100000 false = true := by decide
example : mustDirectCoPApplication 99999 false = false := by decide
example : mustDirectCoPApplication 250000 true = false := by decide

/-- r 21.11(9)(a), (e): a fund within r 21.11(9)(a) may be kept in court only
if the Court of Protection so decides.

[QA r21-11-9-a-e] r 21.11(9)(a) applies where "the amount is £100,000 or
more", but r 21.11(9)(e) allows only "an amount exceeding £100,000" to be
retained in court, so on the words a fund of exactly £100,000 goes to the
Court of Protection under (a) but cannot be kept in court under (e).
Modelling choice: the threshold of sub-paragraph (a) is used here: a fund of
exactly £100,000 is to be "dealt with as directed by the Court of
Protection", and may be retained in court if that court so decides.
`mayRetainInCourtLiteral` is the literal reading. -/
def mayRetainInCourt (amountPounds : Nat) (copDecided : Bool) : Bool :=
  decide (amountPounds < 100000) || copDecided

/-- [QA r21-11-9-a-e] r 21.11(9)(e) read literally: only an amount
"exceeding £100,000" may be retained in court on the Court of Protection's
decision; an amount below £100,000 is outside r 21.11(9)(a). -/
def mayRetainInCourtLiteral (amountPounds : Nat) (copDecided : Bool) : Bool :=
  decide (amountPounds < 100000) || (decide (100000 < amountPounds) && copDecided)

/-- [QA r21-11-9-a-e] The two readings differ only at exactly £100,000: a fund
of that amount must go to the Court of Protection under (a), and, read
literally, (e) does not let that court keep it in court. -/
theorem retention_readings_differ :
    mustDirectCoPApplication 100000 false = true
      ∧ mayRetainInCourt 100000 true = true ∧ mayRetainInCourtLiteral 100000 true = false := by
  decide

/-- [QA r21-11-9-a-e] Away from £100,000 the two readings agree. -/
theorem retention_readings_agree (a : Nat) (h : a ≠ 100000) (c : Bool) :
    mayRetainInCourt a c = mayRetainInCourtLiteral a c := by
  simp only [mayRetainInCourt, mayRetainInCourtLiteral]
  by_cases h1 : a < 100000
  · simp [h1]
  · have h2 : 100000 < a := by omega
    simp [h1, h2]

/-- r 21.11(5): where the child or protected beneficiary is publicly funded,
an investment order must direct the s 25 LASPO 2012 statutory charge. -/
def investmentOrderValid (publiclyFunded directsStatutoryCharge : Bool) : Bool :=
  !publiclyFunded || directsStatutoryCharge

/-! ## r 21.12: the litigation friend's costs and expenses (pence) -/

/-- r 21.12(1), (4), (9): may the litigation friend recover an item out of
the money recovered? -/
structure ExpenseClaim where
  reasonablyIncurred : Bool                 -- (1)(a)
  reasonableInAmount : Bool                 -- (1)(b)
  /-- (4) of a type assessable but disallowed on assessment. -/
  disallowedOnAssessment : Bool
  /-- (9) costs payable to the child have been assessed or agreed. -/
  childCostsAssessedOrAgreed : Bool
  /-- (9) a Section IV/VI/VII/VIII Part 45 case, with no r 45.9 / 45.10
  claim. -/
  part45Exception : Bool

def ExpenseClaim.recoverable (e : ExpenseClaim) : Bool :=
  e.reasonablyIncurred && e.reasonableInAmount && !e.disallowedOnAssessment
    && (e.part45Exception || e.childCostsAssessedOrAgreed)

/-- r 21.12(2)(b): the £25,000 personal injury damages threshold. -/
def withinPIThreshold (damagesPence : Nat) : Bool := decide (damagesPence ≤ 2500000)

/-- r 21.12(7): where the sum agreed or awarded is not more than £5,000,
the litigation friend may recover at most 25% of it, or (if the court so
directs) at most 50%.

[QA r21-12-7] legislation.gov.uk reads "Subject to paragraph (8)"
(S.I. 2023/105 r 14(13)(f), 6 April 2023: "in paragraph (7) as renumbered,
for 'paragraph (7)' substitute 'paragraph (8)'"); justice.gov.uk prints
"(7) Subject to paragraph (7)", so on that site the paragraph refers to
itself. On the official text the (7) cap operates subject to the r 21.12(8)
costs cap, and the two are applied together (`withinBothCaps`). -/
abbrev withinSmallSumCap (sumPence recoveredPence : Nat) (courtDirectsOtherwise : Bool) : Prop :=
  sumPence ≤ 500000 → 100 * recoveredPence ≤ (if courtDirectsOtherwise then 50 else 25) * sumPence

/-- r 21.12(8): at first instance costs may not exceed 25% of general damages
plus past financial loss. This is the case where nothing is recoverable by
the Compensation Recovery Unit; see `withinCostsCapNet` for the full rule. -/
abbrev withinCostsCap (generalDamages pastLoss costsPence : Nat) : Prop :=
  100 * costsPence ≤ 25 * (generalDamages + pastLoss)

/-- r 21.12(8): at first instance the costs the litigation friend may recover
under r 21.12(1) may not exceed 25% of (a) general damages for PSLA plus
(b) damages for past financial loss, net of any sums recoverable by the
Compensation Recovery Unit of the DWP (`cruRecoverable`, pence).

[QA r21-12-8-b] The closing words "net of any sums recoverable by the
Compensation Recovery Unit of the Department for Work and Pensions" are in
the legislation.gov.uk text (they survived S.I. 2023/105 r 14(13)(g), which
substituted only "past financial loss" in sub-para (b)). justice.gov.uk ends
sub-para (b) at "damages for past financial loss", so on its text the cap
is higher whenever sums are recoverable by the CRU (`costsCapNet_le_gross`).

Modelling choice: the closing words follow both sub-paragraphs, so the CRU
sums are deducted from the total of (a) and (b) (truncated subtraction, so
the base is never negative). -/
abbrev withinCostsCapNet (generalDamages pastLoss cruRecoverable costsPence : Nat) : Prop :=
  100 * costsPence ≤ 25 * (generalDamages + pastLoss - cruRecoverable)

/-- With nothing recoverable by the CRU, the net cap is the gross cap. -/
theorem withinCostsCapNet_zero (g p c : Nat) :
    withinCostsCapNet g p 0 c ↔ withinCostsCap g p c := by
  simp [withinCostsCapNet, withinCostsCap]

/-- CRU-recoverable sums can only lower the r 21.12(8) cap: costs within the
net cap are always within the gross cap. -/
theorem costsCapNet_le_gross (g p cru c : Nat) (h : withinCostsCapNet g p cru c) :
    withinCostsCap g p c := by
  simp only [withinCostsCapNet, withinCostsCap] at *
  omega

/-- r 21.12(7)–(8) together: the total recovered (costs and expenses,
`recoveredPence`) meets the r 21.12(7) cap on the sum agreed or awarded
(`sumPence`), and the costs element (`costsPence`) meets the r 21.12(8) cap,
to which para (7) is subject ("Subject to paragraph (8)" on
legislation.gov.uk; "paragraph (7)" on justice.gov.uk [QA r21-12-7]). -/
abbrev withinBothCaps (sumPence recoveredPence : Nat) (courtDirectsOtherwise : Bool)
    (generalDamages pastLoss cruRecoverable costsPence : Nat) : Prop :=
  withinSmallSumCap sumPence recoveredPence courtDirectsOtherwise
    ∧ withinCostsCapNet generalDamages pastLoss cruRecoverable costsPence

/-- "Subject to paragraph (8)": even where the court directs otherwise under
r 21.12(7), the costs element stays within 25% of the net (a) + (b) damages. -/
theorem direction_does_not_lift_costs_cap (s r g p cru c : Nat)
    (h : withinBothCaps s r true g p cru c) : 100 * c ≤ 25 * (g + p - cru) := h.2

/-- A £4,000 settlement comprises £3,000 PSLA and £1,000 past loss, of which
£400 is recoverable by the CRU. Costs of £900 are within the r 21.12(8) cap (25% of
£3,600); £901 are not, even though £1,000 would be within 25% of the gross
£4,000. -/
example : withinCostsCapNet 300000 100000 40000 90000 := by decide
example : ¬ withinCostsCapNet 300000 100000 40000 90100 := by decide
example : withinCostsCap 300000 100000 100000 := by decide

/-- For sums of £5,000 or less the litigation friend can never recover more
than half, whatever the court directs. -/
theorem small_sum_never_over_half (s r : Nat) (d : Bool) (hs : s ≤ 500000)
    (h : withinSmallSumCap s r d) : 2 * r ≤ s := by
  have := h hs
  cases d <;> simp at this <;> omega

/-- Where £4,000 is awarded, £1,000 is recoverable without a direction and
£1,001 is not. -/
example : withinSmallSumCap 400000 100000 false := by decide
example : ¬ withinSmallSumCap 400000 100100 false := by decide
example : withinSmallSumCap 400000 200000 true := by decide

/-- r 21.12(10): the supporting witness statement.

[QA r21-12-10-h-ii] Sub-paragraph (h)(ii) reads "damages for past financial
loss, net of any sums recoverable by the Compensation Recovery Unit or the
Department for Work and Pensions"; para (8), which (10)(h) follows, reads
"Compensation Recovery Unit of the Department for Work and Pensions". The
Compensation Recovery Unit is part of that Department. No effect on the
model (`explanationOfDamages`). -/
structure CostsWitnessStatement where
  natureAmountReason : Bool        -- (a)
  fundingAgreement : Bool          -- (b)
  riskAssessment : Bool            -- (c)
  reasonsForFundingModel : Bool    -- (d)
  adviceOnFunding : Bool           -- (e)
  billOrBreakdown : Bool           -- (f)
  costsRecoverableByChild : Bool   -- (g)
  explanationOfDamages : Bool      -- (h)

/-- Modelling choice: "so far as applicable" is left to the caller, who
sets inapplicable items to `true`. -/
def CostsWitnessStatement.complete (w : CostsWitnessStatement) : Bool :=
  w.natureAmountReason && w.fundingAgreement && w.riskAssessment && w.reasonsForFundingModel
    && w.adviceOnFunding && w.billOrBreakdown && w.costsRecoverableByChild && w.explanationOfDamages

/-! ## r 21.13: Official Solicitor as guardian of a child's estate -/

structure GuardianGrounds where
  moneyPaidIntoCourtUnder21_11 : Bool     -- (1)(a)
  ciccAward : Bool                         -- (1)(b)
  foreignCourtOrder : Bool                 -- (1)(c)
  pensionFundEntitlement : Bool            -- (1)(d)
  otherwiseDesirable : Bool                -- (1)(e)
  /-- (2)(a) persons with parental responsibility agree. -/
  parentalResponsibilityAgree : Bool
  /-- (2)(b) the court dispenses with their agreement. -/
  agreementDispensedWith : Bool

/-- r 21.13(1)–(3): may the Official Solicitor be appointed (or continue)
on day `t` for a child born on `dob`? -/
def mayAppointGuardian (g : GuardianGrounds) (dob t : Date) : Bool :=
  (g.moneyPaidIntoCourtUnder21_11 || g.ciccAward || g.foreignCourtOrder
      || g.pensionFundEntitlement || g.otherwiseDesirable)
    && (g.parentalResponsibilityAgree || g.agreementDispensedWith)
    && isChildOn dob t

/-- r 21.13(3): no guardianship of the estate on or after the 18th birthday. -/
theorem guardian_ends_at_18 (g : GuardianGrounds) (dob t : Date)
    (h : (eighteenthBirthday dob).num ≤ t.num) : mayAppointGuardian g dob t = false := by
  simp [mayAppointGuardian, isChildOn]; intros; omega

/-! ## Dated examples -/

/-- A child born 14 March 2007 reaches 18 on 14 March 2025. -/
example : eighteenthBirthday (ofYMD 2007 3 14) = ofYMD 2025 3 14 := by decide
example : isChildOn (ofYMD 2007 3 14) (ofYMD 2025 3 13) = true := by decide
example : isChildOn (ofYMD 2007 3 14) (ofYMD 2025 3 14) = false := by decide
/-- A person born on 29 February 2008 reaches 18 on 28 February 2026
(modelling choice). -/
example : eighteenthBirthday (ofYMD 2008 2 29) = ofYMD 2026 2 28 := by decide

/-- The litigation friend of a child born 14 March 2007 ceases to act on
14 March 2025; the r 21.9(4) notice is due by 11 April 2025, and the
r 21.9(6) power arises from 12 April. -/
example : appointmentCeased false (ofYMD 2007 3 14) none (ofYMD 2025 3 14) = true := by decide
example : appointmentCeased false (ofYMD 2007 3 14) none (ofYMD 2025 3 13) = false := by decide
example : noticeInTime .englandWales (ofYMD 2025 3 14) (some (ofYMD 2025 4 11)) = true := by decide
example : noticeInTime .englandWales (ofYMD 2025 3 14) (some (ofYMD 2025 4 12)) = false := by decide
example : mayStayOrStrikeOut .englandWales (ofYMD 2025 3 14) none (ofYMD 2025 4 12) := by decide
example : ¬ mayStayOrStrikeOut .englandWales (ofYMD 2025 3 14) none (ofYMD 2025 4 11) := by decide

end Part21
end CPR
