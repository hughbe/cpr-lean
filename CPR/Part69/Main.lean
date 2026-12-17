import CPR.Part66.Main

/-!
# CPR Part 69: Court's Power to Appoint a Receiver

Sources:
* <https://www.legislation.gov.uk/uksi/1998/3132/part/69> (up to date to
  14 December 2026). **This file models the legislation.gov.uk text.**
* <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part69>
  (page "Updated: Monday, 30 January 2017").

There are no differences in the rule text.

This file imports `CPR.Part66.Main` for the Crown restrictions on receivers
(r 66.6(1)(a): Part 69 does not apply to orders against the Crown;
r 66.7(1)(b): no receiver in respect of money due from the Crown).

| Rule | Subject | Status |
|---|---|---|
| r 69.1 | Scope; "receiver" includes a manager | structural |
| r 69.2 | Power to appoint; individuals only; termination and replacement | formalised (with r 66.6, r 66.7 Crown bars) |
| r 69.3 | How to apply | formalised |
| r 69.4 | Service of the appointment order | formalised (`recipients`) |
| r 69.5 | Security | formalised |
| r 69.6 | Receiver's application for directions | structural |
| r 69.7 | Remuneration | formalised ((4) factors structural) |
| r 69.8 | Accounts: objections and examination | formalised (14 + 14 day timetable) |
| r 69.9 | Non-compliance by receiver | formalised ((2) orders structural) |
| r 69.10 | Application for discharge | formalised |
| r 69.11 | Order discharging or terminating appointment | formalised |
-/

namespace CPR
namespace Part69

open Date Part02

/-! ## r 69.1: scope -/

/-- r 69.1(2): "receiver" includes a manager. -/
inductive Office
  | receiver
  | manager
  deriving DecidableEq, Repr

/-! ## r 69.2: the power to appoint -/

/-- r 69.2(1): the stages at which the court may appoint. -/
inductive Stage
  | beforeProceedings
  | inExistingProceedings
  | onOrAfterJudgment
  deriving DecidableEq, Repr

/-- r 69.2(2): the proposed appointee. -/
inductive Appointee
  | individual
  /-- A company, LLP, firm or other body. -/
  | body
  deriving DecidableEq, Repr

/-- A proposed appointment. -/
structure Appointment where
  stage : Stage
  appointee : Appointee
  /-- The property over which the receiver is to be appointed includes money
  due from the Crown in the r 66.7(2) sense. -/
  crownMoney : Part66.CrownMoney
  /-- The appointment is sought by way of enforcing a judgment or order
  against this respondent in this forum (r 66.6), if at all. -/
  enforcing : Option (Part66.Respondent × Part66.Forum)
  deriving DecidableEq, Repr

namespace Appointment

/-- r 69.2(1)–(2) with r 66.6(1)(a) and r 66.7(1)(b): the power to appoint
exists. -/
abbrev mayAppoint (a : Appointment) : Prop :=
  a.appointee = .individual
    ∧ Part66.mayMakeOver .receiver a.crownMoney
    ∧ (∀ r f, a.enforcing = some (r, f) → Part66.available (.part 69) r f = true)

/-- r 69.2(2): a company (or any other body) can never be appointed. -/
theorem body_never (a : Appointment) (h : a.appointee = .body) : ¬ a.mayAppoint := by
  rintro ⟨h', -⟩; rw [h] at h'; cases h'

/-- r 69.2(1): if the court may appoint a receiver at one stage of the
proceedings, it may appoint one at any other stage. -/
theorem any_stage (a : Appointment) (s : Stage) (h : a.mayAppoint) :
    ({ a with stage := s }).mayAppoint := h

/-- r 66.7(1)(b): no receiver may be appointed over money due (or accruing,
or alleged to be due or accruing) from the Crown. -/
theorem not_over_crown_money (a : Appointment) (h : a.crownMoney.isDueFromCrown = true) :
    ¬ a.mayAppoint := by
  rintro ⟨-, h', -⟩
  simp only [Part66.mayMakeOver] at h'
  rw [h] at h'; cases h'

/-- r 66.6(1)(a): Part 69 does not apply to an order against the Crown, so no
receiver may be appointed by way of enforcing one. -/
theorem not_against_crown (a : Appointment) (r : Part66.Respondent) (f : Part66.Forum)
    (he : a.enforcing = some (r, f)) (hc : Part66.isOrderAgainstCrown r f = true) :
    ¬ a.mayAppoint := by
  rintro ⟨-, -, h⟩
  have := h r f he
  simp [Part66.available, hc, Part66.Provision.disappliedAgainstCrown] at this

/-- An individual receiver over ordinary property, not by way of enforcing
an order against the Crown, may be appointed at any stage. -/
theorem ordinary_case (s : Stage) :
    (⟨s, .individual, ⟨false, false, false⟩, none⟩ : Appointment).mayAppoint := by
  refine ⟨rfl, rfl, ?_⟩
  intro r f h; cases h

end Appointment

/-- r 69.2(3): the court may at any time terminate an appointment and appoint
another receiver in place (no conditions). -/
def mayTerminateAtAnyTime : Bool := true

/-! ## r 69.3: the application -/

/-- r 69.3: an application for the appointment of a receiver. -/
structure Application where
  /-- (a) it may be made without notice. -/
  withoutNotice : Bool
  /-- (b) it must be supported by written evidence. -/
  writtenEvidence : Bool
  deriving DecidableEq, Repr

abbrev Application.ok (a : Application) : Prop := a.writtenEvidence = true

/-- r 69.3(a): making the application without notice is never itself a
defect. -/
theorem without_notice_fine (a : Application) (h : a.ok) : ({ a with withoutNotice := true }).ok := h

/-! ## r 69.4: service of the order -/

/-- Persons on whom the appointment order is served. Parties and other
persons are identified by number. -/
inductive Person
  | receiver
  | party (n : Nat)
  | directedPerson (n : Nat)
  deriving DecidableEq, Repr

/-- The facts deciding who must be served. -/
structure ServiceFacts where
  /-- Every other party to the proceedings (besides the applicant). -/
  otherParties : List Nat
  /-- r 69.4(b): the court has ordered otherwise as to the parties. -/
  courtDispensesWithParties : Bool
  /-- r 69.4(c): such other persons as the court directs. -/
  directed : List Nat
  deriving DecidableEq, Repr

/-- r 69.4: the persons the applicant must serve. -/
def recipients (s : ServiceFacts) : List Person :=
  .receiver :: ((if s.courtDispensesWithParties then [] else s.otherParties.map .party)
    ++ s.directed.map .directedPerson)

/-- r 69.4(a): the receiver is always served, whatever the court orders. -/
theorem receiver_always_served (s : ServiceFacts) : Person.receiver ∈ recipients s := by
  simp [recipients]

/-- r 69.4(b): absent an order, every other party is served. -/
theorem parties_served (s : ServiceFacts) (h : s.courtDispensesWithParties = false) (n : Nat)
    (hn : n ∈ s.otherParties) : Person.party n ∈ recipients s := by
  simp [recipients, h, hn]

/-- r 69.10(2): the application notice for discharge is served on the
r 69.4 persons. -/
def dischargeApplicationRecipients (s : ServiceFacts) : List Person := recipients s

/-- r 69.11(2): the discharge or termination order is served on the r 69.4
persons. -/
def dischargeOrderRecipients (s : ServiceFacts) : List Person := recipients s

/-- rr 69.10(2), 69.11(2): everyone served with the appointment is served
with the discharge application and the discharge order, and no one else. -/
theorem discharge_mirrors_appointment (s : ServiceFacts) :
    dischargeApplicationRecipients s = recipients s ∧ dischargeOrderRecipients s = recipients s :=
  ⟨rfl, rfl⟩

/-! ## r 69.5: security -/

/-- r 69.5(1): what the receiver must do if security is directed. -/
inductive SecurityStep
  /-- (a) give such security as the court determines. -/
  | giveSecurity
  /-- (b) file and serve on all parties evidence of sufficient security
  already in force. -/
  | evidenceOfExisting
  deriving DecidableEq, Repr

/-- A security direction and the receiver's response. -/
structure Security where
  /-- The date by which security is to be given, if the court so directed. -/
  dueBy : Option Date
  /-- The day the receiver gave security or satisfied the court about
  existing security, if ever. -/
  compliedOn : Option Date
  deriving DecidableEq, Repr

/-- r 69.5(2): the specific ground for terminating the appointment: a
security direction with a date which has passed without compliance by that
date. (r 69.2(3) separately allows termination at any time.) -/
abbrev Security.terminationGround (s : Security) (today : Date) : Prop :=
  ∃ d, s.dueBy = some d ∧ d.num < today.num
    ∧ ¬ ∃ c, s.compliedOn = some c ∧ c.num ≤ d.num

/-- r 69.5(2): a receiver who complied by the date specified gives no
security ground for termination. -/
theorem complied_safe (s : Security) (d c : Date) (hd : s.dueBy = some d)
    (hc : s.compliedOn = some c) (hle : c.num ≤ d.num) (t : Date) :
    ¬ s.terminationGround t := by
  rintro ⟨d', hd', -, hn⟩
  rw [hd] at hd'; cases hd'
  exact hn ⟨c, hc, hle⟩

/-- If the court has not directed a date for security, there is no security
ground for termination. -/
theorem no_direction_no_ground (s : Security) (h : s.dueBy = none) (t : Date) :
    ¬ s.terminationGround t := by
  rintro ⟨d, hd, -⟩; rw [h] at hd; cases hd

/-! ## r 69.6: directions -/

/-- r 69.6(1): the receiver may apply for directions at any time; (2) the
court may direct service of the directions and the application on any
person (structural). -/
def receiverMayApplyForDirections : Bool := true

/-! ## r 69.7: remuneration -/

/-- The court's remuneration directions. -/
structure Remuneration where
  /-- (1)(a) the court has directed that the receiver may charge. -/
  courtDirects : Bool
  /-- (1)(b) and specified the basis of remuneration. -/
  basisSpecified : Bool
  /-- (3) the court has directed that the amount is to be determined by the
  court. -/
  amountForCourt : Bool
  /-- (3)(a) the court has determined it. -/
  determined : Bool
  deriving DecidableEq, Repr

/-- r 69.7(1), (3)(a): whether the receiver may charge / recover
remuneration. -/
abbrev Remuneration.mayRecover (r : Remuneration) : Prop :=
  r.courtDirects = true ∧ r.basisSpecified = true ∧ (r.amountForCourt = true → r.determined = true)

/-- r 69.7(1): without a direction from the court, the receiver may not
recover remuneration. -/
theorem no_direction_no_fee (r : Remuneration) (h : r.courtDirects = false) : ¬ r.mayRecover := by
  rintro ⟨h', -⟩; rw [h] at h'; cases h'

/-- r 69.7(1)(b): a direction to charge without a specified basis is not
enough. -/
theorem basis_needed (r : Remuneration) (h : r.basisSpecified = false) : ¬ r.mayRecover := by
  rintro ⟨-, h', -⟩; rw [h] at h'; cases h'

/-- r 69.7(3)(a): where the court reserved the amount, nothing is recoverable
before its determination. -/
theorem reserved_needs_determination (r : Remuneration) (ha : r.amountForCourt = true)
    (hd : r.determined = false) : ¬ r.mayRecover := by
  rintro ⟨-, -, h⟩; rw [h ha] at hd; cases hd

/-- r 69.7(4): unless the court orders otherwise, the award is a reasonable
and proportionate sum taking into account these matters (structural). -/
structure RemunerationFactors where
  /-- (a) time properly given by the receiver and staff. -/
  timeProperlyGiven : Bool
  /-- (b) complexity. -/
  complexity : Bool
  /-- (c) exceptional responsibility. -/
  exceptionalResponsibility : Bool
  /-- (d) effectiveness in carrying out the duties. -/
  effectiveness : Bool
  /-- (e) value and nature of the subject matter. -/
  valueAndNature : Bool
  deriving DecidableEq, Repr

/-- r 69.7(3)(b): the receiver or any party may apply at any time for the
determination; (5) the court may refer it to a costs judge. -/
inductive Determiner
  | court
  | costsJudge
  deriving DecidableEq, Repr

/-! ## r 69.8: accounts -/

/-- An objection to the receiver's accounts. -/
structure Objection where
  cal : Calendar
  /-- (3) the day the objecting party was served with the accounts. -/
  accountsServed : Date
  /-- (3) the day the objection notice is served on the receiver. -/
  noticeServed : Date
  /-- (3)(c) the day the receiver receives it. -/
  noticeReceived : Date
  /-- (3)(a)–(b) it specifies the items and the reasons. -/
  specifiesItemsAndReasons : Bool
  /-- (3)(c)(i) the day (if any) the receiver notified all parties served
  with the accounts that he accepts the objection. -/
  acceptedOn : Option Date
  /-- (3)(c)(ii) the day (if any) the receiver applied for an examination
  of the contested item (filing the accounts and the notice, (4)). -/
  appliedOn : Option Date

namespace Objection

/-- r 69.8(3): served within 14 days of service of the accounts. -/
abbrev inTime (o : Objection) : Prop :=
  withinDaysAfter o.cal 14 o.accountsServed o.noticeServed ∧ o.specifiesItemsAndReasons = true

/-- A response on day `d` is within 14 days of receipt of the notice. -/
def respondsInTime (o : Objection) (d : Date) : Bool :=
  decide (withinDaysAfter o.cal 14 o.noticeReceived d)

/-- r 69.8(3)(c): the receiver responded (accepting, or applying for
examination) within 14 days of receipt. -/
abbrev receiverResponded (o : Objection) : Prop :=
  o.acceptedOn.any o.respondsInTime = true ∨ o.appliedOn.any o.respondsInTime = true

/-- r 69.8(5): if the receiver fails to comply with (3)(c), any party may
apply for an examination of the contested item. The receiver has failed to
comply only once the 14 days after receipt of the notice have run without
either response, so the test is applied on a day `today` after the 14th day
after receipt. -/
abbrev partyMayApply (o : Objection) (today : Date) : Prop :=
  o.inTime ∧ o.noticeReceived.num + 14 < today.num ∧ ¬ o.receiverResponded

theorem inTime_deadline (o : Objection) (h : o.inTime) :
    o.noticeServed.num ≤ o.accountsServed.num + 14 :=
  ((withinDaysAfter_long o.cal (by decide) _ _).1 h.1).2

/-- r 69.8(3): an objection served on the 15th day or later is out of time. -/
theorem late_objection (o : Objection) (h : o.accountsServed.num + 14 < o.noticeServed.num) :
    ¬ o.inTime := fun h' => by have := inTime_deadline o h'; omega

/-- r 69.8(3)(c), (5): a receiver who does nothing for 14 days after
receiving the notice may face an application by a party under r 69.8(5). -/
theorem silence_lets_party_apply (o : Objection) (h : o.inTime) (ha : o.acceptedOn = none)
    (hp : o.appliedOn = none) (today : Date) (ht : o.noticeReceived.num + 14 < today.num) :
    o.partyMayApply today := by
  refine ⟨h, ht, ?_⟩
  simp [receiverResponded, ha, hp]

/-- r 69.8(3)(c), (5): while the receiver's 14 days are still running there
is no failure to comply, and no party may yet apply under r 69.8(5). -/
theorem no_party_application_within_14_days (o : Objection) (today : Date)
    (ht : today.num ≤ o.noticeReceived.num + 14) : ¬ o.partyMayApply today := by
  rintro ⟨-, h, -⟩; omega

/-- r 69.8(3)(c), (5): a receiver who applies for examination within 14 days
of receipt prevents a party from applying under r 69.8(5). -/
theorem prompt_application_shuts_out (o : Objection) (d : Date) (hp : o.appliedOn = some d)
    (hd : o.noticeReceived.num ≤ d.num) (hd' : d.num ≤ o.noticeReceived.num + 14)
    (today : Date) : ¬ o.partyMayApply today := by
  rintro ⟨-, -, hn⟩
  apply hn
  right
  simp only [hp, Option.any_some, respondsInTime, decide_eq_true_eq]
  exact (withinDaysAfter_long o.cal (by decide) _ _).2 ⟨hd, hd'⟩

/-- If the objection is received the day it is served, the whole r 69.8(3)
timetable ends no later than 28 days after the accounts were served. -/
theorem whole_timetable (o : Objection) (h : o.inTime) (hr : o.noticeReceived = o.noticeServed)
    (d : Date) (hd : withinDaysAfter o.cal 14 o.noticeReceived d) :
    d.num ≤ o.accountsServed.num + 28 := by
  have h1 := inTime_deadline o h
  have h2 := ((withinDaysAfter_long o.cal (by decide) _ _).1 hd).2
  rw [hr] at h2; omega

end Objection

/-- r 69.8(2): a party served with the accounts may apply to inspect
documents relevant to them; (6) the court certifies the result of its
examination (structural). -/
abbrev mayApplyToInspect (servedWithAccounts : Bool) : Prop := servedWithAccounts = true

/-! ## r 69.9: non-compliance -/

/-- r 69.9(2): orders the court may make at the hearing (an inclusive list;
"any order it considers appropriate"). -/
inductive Sanction
  | terminate
  | reduceOrDisallowRemuneration
  | payCosts
  deriving DecidableEq, Repr

/-- r 69.9(1): the court may order a receiver to attend to explain any
non-compliance with a rule, practice direction or direction. -/
abbrev mayOrderAttendance (nonCompliance : Bool) : Prop := nonCompliance = true

/-- r 69.9(3): interest on a sum the receiver was ordered, and failed, to
pay into court, for the time in default. -/
abbrev mayOrderInterest (orderedToPayIntoCourt failed : Bool) : Prop :=
  orderedToPayIntoCourt = true ∧ failed = true

/-! ## rr 69.10–69.11: discharge -/

/-- r 69.10(1): who may apply for discharge on completion of the duties. -/
inductive DischargeApplicant
  | receiver
  | party
  | other
  deriving DecidableEq, Repr

abbrev mayApplyForDischarge (a : DischargeApplicant) (dutiesComplete : Bool) : Prop :=
  a ≠ .other ∧ dutiesComplete = true

/-- r 69.11(1): what a discharge or termination order may provide. -/
structure DischargeOrder where
  /-- (a) pay into court any money held. -/
  payIntoCourt : Bool
  /-- (b) the person to whom money is to be paid or assets transferred. -/
  payee : Option Nat
  /-- (c) discharge or cancellation of any guarantee given as security. -/
  dischargeGuarantee : Bool
  deriving DecidableEq, Repr

/-! ## Examples -/

section Examples

private def ymd := Date.ofYMD

/-- If the accounts are served on Monday 1 February 2027, an objection may be
served up to Monday 15 February; if received that day, the receiver has until
Monday 1 March 2027 to accept it or apply; if he does neither, a party may
apply for an examination from Tuesday 2 March. -/
private def obj (served : Date) (applied : Option Date) : Objection :=
  ⟨Calendar.englandWales, ymd 2027 2 1, served, served, true, none, applied⟩

example : (obj (ymd 2027 2 15) none).inTime := by decide
example : ¬ (obj (ymd 2027 2 16) none).inTime := by decide
example : ¬ (obj (ymd 2027 2 15) none).partyMayApply (ymd 2027 3 1) := by decide
example : (obj (ymd 2027 2 15) none).partyMayApply (ymd 2027 3 2) := by decide
example : ¬ (obj (ymd 2027 2 15) (some (ymd 2027 3 1))).partyMayApply (ymd 2027 3 2) := by decide
example : (obj (ymd 2027 2 15) (some (ymd 2027 3 2))).partyMayApply (ymd 2027 3 2) := by decide

end Examples

end Part69
end CPR
