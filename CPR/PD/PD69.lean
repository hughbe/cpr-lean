import CPR.Part02.Time
import CPR.Part69.Main

/-!
# Practice Direction 69: Court's Power to Appoint a Receiver

Supplements CPR Part 69.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part69/pd_part69>,
page "Updated: Monday, 30 January 2017", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026),
through `CPR/Part69/Main.lean`.

| Para      | Subject                                                    | Status |
|-----------|------------------------------------------------------------|--------|
| 1.1       | Statutory sources of the power to appoint                  | structural |
| 2.1–2.2   | Applications before proceedings start                      | formalised |
| 3.1–3.2   | Related injunctions: one claim form or application notice  | formalised (3.2 structural) |
| 4.1       | Contents of the written evidence                           | formalised |
| 4.2–4.4   | The nominee                                                | formalised |
| 5         | Matters considered on an application to enforce a judgment | structural |
| 6.1–6.3   | Directions to the receiver                                 | structural |
| 7.1–7.3   | Security: date, default form, evidence                     | formalised |
| 8.1–8.3   | Receiver's application for directions; letters             | formalised |
| 9.1–9.6   | Remuneration                                               | formalised (9.5 structural) |
| 10.1–10.3 | Accounts and inspection: 7 days                            | formalised |

Counts: 8 formalised, 0 partial, 3 structural, 0 omitted.

## Source check

The rules cited (rr 25.2(2), 35.15, 69.2(1)(a), 69.3, 69.5–69.8 and
Parts 44 to 48) exist on legislation.gov.uk and say what the practice
direction attributes to them. Points in the text:

* [QA pd69-para3-2] Para 3.2 says that Practice Direction 2B "provides that a
  Master or a District Judge may grant an injunction related to an order
  appointing a receiver by way of equitable execution". Practice Direction 2B
  as published (Section II, paras 2 to 3.1A) contains no such provision. It
  lists the orders a Master or District Judge may not make (para 3.1) and
  reserves search and freezing orders to a Judge (para 2).
* [QA pd69-para7-2] Para 7.2(1) names "the Insolvency Practitioner
  Regulations 1990"; the title of S.I. 1990/439 is "the Insolvency
  Practitioners Regulations 1990", as para 7.2(1) itself spells the 2005
  Regulations (`defaultSecurity`).
* [QA pd69-para9-4] Para 9.4(1)(b) requires evidence that the remuneration
  "is justified and in accordance with this Part". A practice direction has
  no Parts; Part 69 is meant (`RemunerationApplication`).

r 2.8 applies to periods in a practice direction (r 2.8(1)(b)). The 7-day
periods of para 10.3 are longer than 5 days, so every day counts.
-/

namespace CPR
namespace PD69

open Date Part02 Calendar

/-! ## Para 1.1: sources of the power -/

/-- Para 1.1: the enactments that confer the court's power to appoint a
receiver. -/
inductive PowerSource
  /-- (1) s 37 Senior Courts Act 1981 (High Court: injunctions and
  receivers). -/
  | sca1981s37
  /-- (2) s 38 County Courts Act 1984 (remedies in the County Court). -/
  | cca1984s38
  /-- (3) s 107 County Courts Act 1984 (receivers by way of equitable
  execution). -/
  | cca1984s107
  deriving DecidableEq, Repr

/-! ## Paras 2.1–2.2: applications before proceedings start -/

/-- Para 2.1: the court normally considers an application made before
proceedings start (r 69.2(1)(a)) only after notice of it has been served.
`exceptional` stands for a case in which the court departs from the normal
course. Para 2.2 refers to r 25.2(2) for the conditions on an order made
before proceedings start, which are not restated here. -/
def preProceedingsConsidered (stage : Part69.Stage) (noticeServed exceptional : Bool) : Bool :=
  match stage with
  | .beforeProceedings => noticeServed || exceptional
  | _ => true

/-- Para 2.1 applies only to the r 69.2(1)(a) stage: in existing proceedings
or after judgment the absence of notice does not stop the court considering
the application (r 69.3(a) allows it to be made without notice). -/
theorem notice_matters_only_before_proceedings (s : Part69.Stage) (h : s ≠ .beforeProceedings) :
    preProceedingsConsidered s false false = true := by
  cases s <;> simp_all [preProceedingsConsidered]

/-! ## Paras 3.1–3.2: related injunctions -/

/-- Para 3.1: a person's applications made together.

[QA pd69-para3-2] Para 3.2 refers to a provision of Practice Direction 2B on
injunctions related to the appointment of a receiver; Practice Direction 2B
has no such provision. -/
structure CombinedApplication where
  /-- (1) an application for the appointment of a receiver. -/
  receiver : Bool
  /-- (2) an application for a related injunction. -/
  relatedInjunction : Bool
  /-- The two applications are made at the same time. -/
  sameTime : Bool
  /-- Both are made in one claim form or application notice. -/
  oneDocument : Bool
  deriving DecidableEq, Repr

/-- Para 3.1: where both applications are made at the same time, the same
claim form or application notice must be used for both. -/
def CombinedApplication.complies (a : CombinedApplication) : Bool :=
  !(a.receiver && a.relatedInjunction && a.sameTime) || a.oneDocument

/-- Applications made at different times may be in separate documents. -/
theorem separate_times_separate_documents (a : CombinedApplication) (h : a.sameTime = false) :
    a.complies = true := by
  simp [CombinedApplication.complies, h]

/-! ## Para 4: written evidence and the nominee -/

/-- Para 4.1: the contents of the written evidence in support of an
application for the appointment of a receiver (r 69.3(b)). -/
structure Evidence where
  /-- (1) the reasons why the appointment is required. -/
  reasons : Bool
  /-- (2) details of the property to be got in or managed. -/
  propertyDetails : Bool
  /-- (2)(a) an estimate of the value of the property. -/
  valueEstimate : Bool
  /-- (2)(b) an estimate of the income it is likely to produce. -/
  incomeEstimate : Bool
  /-- Whether the receiver is sought by way of equitable execution. -/
  equitableExecution : Bool
  /-- (3)(a) the judgment to be enforced. -/
  judgment : Bool
  /-- (3)(b) the extent of the debtor's failure to comply. -/
  extentOfDefault : Bool
  /-- (3)(c) the result of any steps already taken to enforce. -/
  earlierSteps : Bool
  /-- (3)(d) why the judgment cannot be enforced by any other method. -/
  noOtherMethod : Bool
  /-- (4) whether the court is asked to let the receiver act without
  security, or before giving security or showing it is in place. -/
  securityDispensation : Bool
  /-- (4) the reasons why that is necessary. -/
  dispensationReasons : Bool
  deriving DecidableEq, Repr

/-- Para 4.1: the evidence contains everything required. Para 4.1(3)
applies only to equitable execution and para 4.1(4) only where the court is
asked to dispense with or postpone security. -/
def Evidence.complete (e : Evidence) : Bool :=
  e.reasons && e.propertyDetails && e.valueEstimate && e.incomeEstimate
    && (!e.equitableExecution
        || (e.judgment && e.extentOfDefault && e.earlierSteps && e.noOtherMethod))
    && (!e.securityDispensation || e.dispensationReasons)

/-- Evidence for a receiver by way of equitable execution that does not say
why the judgment cannot be enforced by another method is incomplete. -/
theorem equitable_execution_needs_no_other_method (e : Evidence)
    (he : e.equitableExecution = true) (hn : e.noOtherMethod = false) : e.complete = false := by
  simp [Evidence.complete, he, hn]

/-- Para 4.2: what the evidence should normally contain about the proposed
receiver ("the nominee"). -/
structure Nominee where
  /-- (1) name, address and position of the nominee. -/
  nameAddressPosition : Bool
  /-- (2) written evidence by a person who knows the nominee that the nominee
  is suitable, with the basis of that belief. -/
  suitabilityEvidence : Bool
  /-- (3) the nominee's signed written consent to act. -/
  signedConsent : Bool
  deriving DecidableEq, Repr

/-- Para 4.2 (and para 4.4 for a party directed to nominate): all the
information about the nominee is given. -/
def Nominee.complete (n : Nominee) : Bool :=
  n.nameAddressPosition && n.suitabilityEvidence && n.signedConsent

/-- Para 4.3: what the court may do where no one is nominated or it decides
not to appoint the nominee. -/
inductive NomineeFallback
  /-- (1) order that a suitable person be appointed. -/
  | appointSuitablePerson
  /-- (2) direct a party to nominate a suitable individual. -/
  | directNomination
  deriving DecidableEq, Repr

/-- Para 4.3: the fallback powers exist only where there is no nominee or the
court has decided not to appoint the nominee. -/
abbrev fallbackAvailable (nominated courtRejectsNominee : Bool) : Prop :=
  nominated = false ∨ courtRejectsNominee = true

/-- Para 4.4: a party directed to nominate must file written evidence with
the para 4.2 information and the nominee's written consent. Under
r 69.2(2) only an individual may be appointed, so a nomination of a body
cannot lead to an appointment however complete it is. -/
abbrev directedNominationOk (n : Nominee) (a : Part69.Appointment) : Prop :=
  n.complete = true ∧ a.mayAppoint

theorem directed_nomination_of_body_fails (n : Nominee) (a : Part69.Appointment)
    (h : a.appointee = .body) : ¬ directedNominationOk n a :=
  fun ⟨_, hm⟩ => Part69.Appointment.body_never a h hm

/-! ## Para 5: appointment to enforce a judgment -/

/-- Para 5: the matters the court has regard to when a judgment creditor
applies for a receiver as a method of enforcement (amounts in pence). The
weight given to them is for the court. -/
structure EnforcementFactors where
  /-- (1) the amount claimed by the judgment creditor. -/
  amountClaimed : Nat
  /-- (2) the amount likely to be obtained by the receiver. -/
  likelyRecovery : Nat
  /-- (3) the probable costs of the appointment. -/
  probableCosts : Nat
  deriving DecidableEq, Repr

/-! ## Para 6: directions to the receiver -/

/-- Paras 6.2–6.3: matters on which the court gives or may give directions
(para 6.1: on appointment or at any time afterwards). -/
inductive DirectionTopic
  /-- 6.2: security (para 7), normally given on appointment. -/
  | security
  /-- 6.3(1): whether, and on what basis, the receiver is paid. -/
  | remuneration
  /-- 6.3(2): accounts (r 69.8(1), para 10). -/
  | accounts
  /-- 6.3(3): payment of money into court. -/
  | paymentIntoCourt
  /-- 6.3(4): authority to carry on an activity or incur an expense. -/
  | authority
  deriving DecidableEq, Repr

/-! ## Para 7: security -/

/-- Para 7.2: the form security takes unless the court directs otherwise. -/
inductive SecurityForm
  /-- (1) the bond of an authorised insolvency practitioner under the
  Insolvency Practitioners Regulations 1990 or 2005, extended to cover a
  court-appointed receiver. -/
  | insolvencyPractitionerBond
  /-- (2) a guarantee. -/
  | guarantee
  deriving DecidableEq, Repr

/-- Para 7.2: the default form of security.

[QA pd69-para7-2] Para 7.2(1) calls the 1990 Regulations "the Insolvency
Practitioner Regulations 1990"; their title is "the Insolvency
Practitioners Regulations 1990". -/
def defaultSecurity (authorisedInsolvencyPractitioner : Bool) : SecurityForm :=
  if authorisedInsolvencyPractitioner then .insolvencyPractitionerBond else .guarantee

/-- Para 7.3: what must be done once security has been directed. -/
structure SecurityEvidence where
  form : SecurityForm
  /-- 7.3(1): written evidence of the bond, the sufficiency of its cover and
  that it covers appointment as a court-appointed receiver, filed at court. -/
  bondEvidenceFiled : Bool
  /-- 7.3(2): the guarantee is in a form approved by the court. -/
  guaranteeFormApproved : Bool
  /-- 7.3(2): it is entered into with a clearing bank or insurance company
  approved by the court. -/
  guarantorApproved : Bool
  deriving DecidableEq, Repr

/-- Para 7.3: the step for the form of security used is complete. -/
def SecurityEvidence.complete (s : SecurityEvidence) : Bool :=
  match s.form with
  | .insolvencyPractitionerBond => s.bondEvidenceFiled
  | .guarantee => s.guaranteeFormApproved && s.guarantorApproved

/-- Para 7.1 with r 69.5(2): the order normally specifies a date for security.
When it does, failure to comply by that date gives the r 69.5(2) ground for
terminating the appointment; if the order gives no date there is no such
ground. -/
theorem no_date_no_termination_ground (s : Part69.Security) (h : s.dueBy = none) (t : Date) :
    ¬ s.terminationGround t :=
  Part69.no_direction_no_ground s h t

/-! ## Para 8: the receiver's application for directions -/

/-- Paras 8.1–8.2: how the receiver applies for directions (r 69.6). -/
inductive DirectionsRoute
  /-- 8.1: an application notice under Part 23. -/
  | applicationNotice
  /-- 8.2: a letter. -/
  | letter
  deriving DecidableEq, Repr

/-- Para 8.2: a letter may be used only where the directions sought are
unlikely to be contentious or important to the parties. Para 8.3: the court
may still direct an application notice. -/
def routeAvailable (contentiousOrImportant courtDirectsNotice : Bool) : DirectionsRoute → Bool
  | .applicationNotice => true
  | .letter => !contentiousOrImportant && !courtDirectsNotice

/-- Para 8.2: where the receiver applies by letter, the letter and the
court's reply need not be served on the parties unless the court orders. -/
def letterMustBeServed (courtOrders : Bool) : Bool := courtOrders

/-- An application notice is always an available route. -/
theorem notice_always_available (c d : Bool) : routeAvailable c d .applicationNotice = true := rfl

/-! ## Para 9: remuneration -/

/-- Para 9.1: the receiver may charge only if the court gives directions
permitting it and specifying how remuneration is to be determined. This is
r 69.7(1) restated. -/
abbrev mayCharge (r : Part69.Remuneration) : Prop :=
  r.courtDirects = true ∧ r.basisSpecified = true

/-- Para 9.3: unless the court orders otherwise, the receiver is paid or
recovers remuneration only after its amount has been determined. Para 9.3
applies whether or not the court has reserved the amount to itself under
r 69.7(3). -/
abbrev mayBePaid (r : Part69.Remuneration) (courtOrdersOtherwise : Bool) : Prop :=
  mayCharge r ∧ (courtOrdersOtherwise = true ∨ r.determined = true)

/-- Whatever para 9.3 allows, r 69.7 also allows: the practice direction adds
a condition and removes none. -/
theorem pd_within_rule (r : Part69.Remuneration) (b : Bool) (h : mayBePaid r b)
    (hb : b = true → r.amountForCourt = true → r.determined = true) : r.mayRecover := by
  obtain ⟨⟨h1, h2⟩, h3⟩ := h
  refine ⟨h1, h2, fun ha => ?_⟩
  rcases h3 with h3 | h3
  · exact hb h3 ha
  · exact h3

/-- Where the court has not reserved the amount to itself, r 69.7(3)(a) does
not delay payment, but para 9.3 does until the amount is determined. -/
example : (⟨true, true, false, false⟩ : Part69.Remuneration).mayRecover ∧
    ¬ mayBePaid ⟨true, true, false, false⟩ false := by decide

/-- Para 9.4: the support for an application to determine remuneration.

[QA pd69-para9-4] Para 9.4(1)(b) requires evidence that the remuneration is
"in accordance with this Part"; Part 69 is meant. -/
structure RemunerationApplication where
  /-- (1)(a) written evidence of the basis on which it is claimed. -/
  basisEvidence : Bool
  /-- (1)(b) written evidence that it is justified and in accordance with
  Part 69. -/
  justificationEvidence : Bool
  /-- (2) a certificate signed by the receiver that the remuneration claimed
  is reasonable and proportionate. -/
  signedCertificate : Bool
  deriving DecidableEq, Repr

def RemunerationApplication.complete (a : RemunerationApplication) : Bool :=
  a.basisEvidence && a.justificationEvidence && a.signedCertificate

/-- Para 9.2: the court normally applies the r 69.7(4) criteria, and Parts 44
to 48 do not apply to the receiver's remuneration. -/
def costsPartsApplyToRemuneration : Bool := false

/-- Para 9.5: steps the court may take before determining remuneration. -/
inductive PreDeterminationStep
  /-- (1) require further information. -/
  | furtherInformation
  /-- (2) appoint an assessor under r 35.15. -/
  | assessor
  deriving DecidableEq, Repr

/-- Para 9.6: an outlay of the receiver. -/
inductive Outlay
  | remuneration
  /-- Expenses incurred in carrying out the receiver's functions. -/
  | expense
  deriving DecidableEq, Repr

/-- Para 9.6: paras 9.1–9.5 apply to remuneration only; expenses go in the
account of assets recovered. -/
def paras9_1to9_5Apply : Outlay → Bool
  | .remuneration => true
  | .expense => false

/-! ## Para 10: accounts and inspection -/

/-- Para 10.1(1): when the receiver must prepare and serve accounts. -/
inductive AccountsSchedule
  /-- By a specified date. -/
  | byDate (d : Date)
  /-- At specified intervals. Modelling choice: para 10.1(1) does not say in
  what unit an interval is specified; months are used here. -/
  | everyMonths (n : Nat)
  deriving DecidableEq, Repr

/-- Para 10.2: before applying under r 69.8(2) for an order to inspect, a
party should ask the receiver to permit inspection without an order. -/
abbrev mayApplyToInspect (servedWithAccounts askedReceiverFirst : Bool) : Prop :=
  Part69.mayApplyToInspect servedWithAccounts ∧ askedReceiverFirst = true

/-- Para 10.3(1): inspection permitted within 7 days after service of the
order (the normal direction). -/
abbrev inspectionInTime (cal : Calendar) (orderServed inspection : Date) : Prop :=
  withinDaysAfter cal 7 orderServed inspection

/-- Para 10.3(2): a copy requested by the party permitted to inspect. The
receiver must provide it within 7 days after receiving the request, provided
the party has undertaken to pay the reasonable cost of the copy. -/
structure CopyRequest where
  received : Date
  undertakingToPay : Bool
  provided : Option Date
  deriving DecidableEq, Repr

/-- Para 10.3(2): the receiver has complied with the request. Without an
undertaking to pay, the duty does not arise. -/
abbrev CopyRequest.complied (cal : Calendar) (c : CopyRequest) : Prop :=
  c.undertakingToPay = false ∨
    match c.provided with
    | none => False
    | some d => withinDaysAfter cal 7 c.received d

instance (cal : Calendar) (c : CopyRequest) : Decidable (c.complied cal) := by
  unfold CopyRequest.complied; split <;> infer_instance

theorem inspectionInTime_iff (cal : Calendar) (s d : Date) :
    inspectionInTime cal s d ↔ s.num ≤ d.num ∧ d.num ≤ s.num + 7 :=
  withinDaysAfter_long cal (by decide) s d

/-- A party who applies to inspect without first asking the receiver has not
followed para 10.2. -/
theorem must_ask_first (b : Bool) : ¬ mayApplyToInspect b false := by
  rintro ⟨-, h⟩; cases h

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- An order to permit inspection served on Thursday 17 December 2026: the
7 days run to Thursday 24 December 2026, so inspection on Christmas Eve is in
time and inspection on Monday 28 December is not. -/
example : inspectionInTime ew (ymd 2026 12 17) (ymd 2026 12 24) := by decide
example : ¬ inspectionInTime ew (ymd 2026 12 17) (ymd 2026 12 28) := by decide

/-- A copy requested on Friday 5 March 2027 with an undertaking to pay is due
by Friday 12 March 2027. -/
example : (CopyRequest.mk (ymd 2027 3 5) true (some (ymd 2027 3 12))).complied ew := by decide
example : ¬ (CopyRequest.mk (ymd 2027 3 5) true (some (ymd 2027 3 15))).complied ew := by decide
/-- Without the undertaking the 7-day duty does not arise. -/
example : (CopyRequest.mk (ymd 2027 3 5) false none).complied ew := by decide

/-- The weekdays named above. -/
example : (ymd 2026 12 17).weekday = .thursday ∧ (ymd 2026 12 24).weekday = .thursday ∧
    (ymd 2026 12 28).weekday = .monday ∧ (ymd 2027 3 5).weekday = .friday ∧
    (ymd 2027 3 12).weekday = .friday ∧ (ymd 2027 3 15).weekday = .monday := by decide

end PD69
end CPR
