import CPR.Part02.Time
import CPR.Part23.Main

/-!
# CPR Part 71: Orders to Obtain Information from Judgment Debtors

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/71> (up to date to
14 December 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part71>
(page "Updated: Monday, 14 August 2023"). The two texts are the same in substance; the
legislation.gov.uk text is modelled. (legislation.gov.uk ends the r 71.2(7)
notice "under the law.”.", with a full stop before the closing quotation mark
and another after it; justice.gov.uk ends it "under the law”", with neither;
nothing turns on it [QA b3-part71].)

## Points in the official text

* r 71.2(2)(b)(ii) [QA r71-2-2-b-ii]: "it must be issued in accordance with
  section 2 of Practice Direction 70". The practice direction is now
  Practice Direction 70A and is divided into Sections I and II; Section II is
  meant. See `IssueCourt.perPD70Section2`, `issueCourt`.

| Rule | Subject | Status |
|---|---|---|
| r 71.1 | Scope | structural |
| r 71.2 | Application for and terms of an order to attend court | formalised ((3) PD 71 form: structural) |
| r 71.3 | Personal service not less than 14 days before the hearing; telling the court of failure to serve 7 days before | formalised |
| r 71.4 | Request for travelling expenses within 7 days of service | formalised |
| r 71.5 | Judgment creditor's affidavit; filed 2 days before or produced at the hearing | formalised |
| r 71.6 | Conduct of the hearing | formalised |
| r 71.7 | Adjournment: court directs how notice is served | structural |
| r 71.8 | Failure to comply: referral; contempt only if rr 71.4, 71.5 complied with; suspended order | formalised |

Counts: 6 formalised, 0 partial, 2 structural, 0 omitted.

Time limits use `CPR.Part02.Time`. The 14- and 7-day periods
(rr 71.3, 71.4) are over 5 days, so every day counts; the 2-day period of
r 71.5(2)(a) is 5 days or less, so Saturdays, Sundays, bank holidays,
Christmas Day and Good Friday do not count (r 2.8(4)). Money is in pence.

Note: the person ordered to attend may be the judgment debtor or, for a
company, one of its officers (r 71.2(1)(b)); "the person ordered to attend
court" is used throughout.
-/

namespace CPR
namespace Part71

open Date Part02

/-! ## r 71.1: scope -/

/-- **r 71.1**: the Part enables a judgment debtor to be required to attend
court to provide information so that the creditor can enforce. -/
def scope : String :=
  "judgment debtor required to attend court to provide information for enforcement"

/-! ## r 71.2: order to attend court -/

/-- The kind of judgment debtor (r 71.2(1)). -/
inductive DebtorKind
  | individual
  /-- A company or other corporation (r 71.2(1)(b)). -/
  | corporation
  deriving DecidableEq, Repr

/-- Who may be ordered to attend (r 71.2(1)). -/
inductive Attendee
  /-- The judgment debtor (r 71.2(1)(a)). -/
  | debtor
  /-- An officer of a corporate judgment debtor (r 71.2(1)(b)). -/
  | officer
  deriving DecidableEq, Repr

/-- **r 71.2(1)**: an officer may be ordered to attend only if the judgment
debtor is a company or other corporation. -/
def mayBeOrdered : DebtorKind → Attendee → Bool
  | _, .debtor => true
  | k, .officer => k == .corporation

/-- What information may be sought (r 71.2(1)(i)–(ii)). -/
inductive Topic
  /-- The judgment debtor's means (r 71.2(1)(i)). -/
  | means
  /-- Any other matter about which information is needed to enforce
  (r 71.2(1)(ii)). -/
  | otherNeededForEnforcement
  /-- Something not needed for enforcement. -/
  | irrelevant
  deriving DecidableEq, Repr

def Topic.permitted : Topic → Bool
  | .irrelevant => false
  | _ => true

/-- Where the application must be issued (r 71.2(2)(b)). -/
inductive IssueCourt
  /-- The court or County Court hearing centre which made the judgment. -/
  | makingCourt
  /-- The court or hearing centre to which proceedings were transferred
  (r 71.2(2)(b)(i)). -/
  | transfereeCourt
  /-- In accordance with "section 2 of Practice Direction 70"
  (r 71.2(2)(b)(ii)): judgments made in the Civil National Business Centre.
  [QA r71-2-2-b-ii] The practice direction is now Practice Direction 70A
  (S.I. 2021/855, r 11, renamed it in Part 70 only), and it is divided into
  "SECTION I – GENERAL" and "SECTION II – ENFORCEMENT PROCEEDINGS IN THE
  CIVIL NATIONAL BUSINESS CENTRE" (paras 8.1 onwards), not numbered
  sections. Modelling choice: read as Section II of Practice Direction
  70A. -/
  | perPD70Section2
  deriving DecidableEq, Repr

/-- **r 71.2(2)(b)**: the issuing court. Transfer takes priority over the CNBC
rule ("subject to subparagraph (b)(i)"). -/
def issueCourt (transferred madeInCNBC : Bool) : IssueCourt :=
  if transferred then .transfereeCourt
  else if madeInCNBC then .perPD70Section2
  else .makingCourt

/-- An application under r 71.2. -/
structure Application where
  debtorKind : DebtorKind
  attendee : Attendee
  topics : List Topic
  /-- The application notice is in the PD 71 form and contains the PD 71
  information (r 71.2(3)). -/
  noticeComplies : Bool
  deriving DecidableEq, Repr

/-- **r 71.2(5)**: if the notice complies with r 71.2(3), an order to attend
"will be issued". It may be dealt with by a court officer without a hearing
(r 71.2(4)) and without notice (r 71.2(2)(a)). -/
def Application.orderIssued (a : Application) : Bool :=
  a.noticeComplies && mayBeOrdered a.debtorKind a.attendee && a.topics.all Topic.permitted

/-- **r 71.2(2)(a), (4)**: the application may be made without notice and
dealt with by a court officer without a hearing. -/
def mayBeWithoutNotice : Bool := true
def officerMayDealWithoutHearing : Bool := true

/-- **r 71.2(6)**: duties of a person served with the order. -/
structure Compliance where
  /-- Attended at the time and place specified (r 71.2(6)(a)). -/
  attended : Bool
  /-- Produced the documents in their control described in the order
  (r 71.2(6)(b)). -/
  producedDocuments : Bool
  /-- Took the oath (r 71.2(6)(c), r 71.8(1)(b)). -/
  tookOath : Bool
  /-- Answered every question required (r 71.2(6)(c)). -/
  answeredAll : Bool
  deriving DecidableEq, Repr

def Compliance.full (c : Compliance) : Bool :=
  c.attended && c.producedDocuments && c.tookOath && c.answeredAll

/-- **r 71.2(7)**: the order carries the penal notice (or one to substantially
the same effect). -/
structure OrderForm where
  penalNotice : Bool
  deriving DecidableEq, Repr

def OrderForm.complies (o : OrderForm) : Bool := o.penalNotice

/-- An officer of an individual debtor can never be ordered to attend. -/
theorem no_officer_of_individual (a : Application) (h1 : a.debtorKind = .individual)
    (h2 : a.attendee = .officer) : a.orderIssued = false := by
  simp [Application.orderIssued, mayBeOrdered, h1, h2]

/-- A compliant notice about the debtor's means always produces an order. -/
theorem compliant_notice_order_issued (k : DebtorKind) :
    (Application.mk k .debtor [.means] true).orderIssued = true := by
  cases k <;> rfl

/-! ## r 71.3: service of the order -/

/-- The facts about service of an order to attend. -/
structure Service where
  hearing : Date
  /-- The day of personal service, if served. -/
  servedPersonallyOn : Option Date
  /-- The court has ordered otherwise (e.g. alternative service or shorter
  notice) (r 71.3(1)). -/
  courtOrderedOtherwise : Bool
  /-- The order is to be served by the judgment creditor (r 71.3(2)). -/
  servedByCreditor : Bool
  /-- The day the creditor told the court it could not serve, if it did. -/
  informedCourtOn : Option Date
  deriving DecidableEq, Repr

/-- **r 71.3(1)**: personal service "not less than 14 days before the
hearing", unless the court orders otherwise. -/
abbrev Service.inTime (cal : Calendar) (s : Service) : Prop :=
  s.courtOrderedOtherwise = true ∨
    match s.servedPersonallyOn with
    | none => False
    | some d => atLeastDaysBefore cal 14 s.hearing d

instance (cal : Calendar) (s : Service) : Decidable (s.inTime cal) := by
  unfold Service.inTime; split <;> infer_instance

/-- **r 71.3(2)**: a creditor serving the order who has been unable to serve it
must tell the court not less than 7 days before the hearing. -/
abbrev Service.failureReportedInTime (cal : Calendar) (s : Service) : Prop :=
  match s.informedCourtOn with
  | none => False
  | some d => atLeastDaysBefore cal 7 s.hearing d

instance (cal : Calendar) (s : Service) : Decidable (s.failureReportedInTime cal) := by
  unfold Service.failureReportedInTime; split <;> infer_instance

/-- **r 71.3(2)**: whether the duty to inform the court arises. -/
def Service.mustInformCourt (s : Service) : Bool :=
  s.servedByCreditor && s.servedPersonallyOn.isNone

/-- Unless the court orders otherwise, service is in time if and only if it is at least
15 days before the hearing by the calendar. -/
theorem service_inTime_iff (cal : Calendar) (s : Service) (d : Date)
    (hc : s.courtOrderedOtherwise = false) (hs : s.servedPersonallyOn = some d) :
    s.inTime cal ↔ d.num + 15 ≤ s.hearing.num := by
  simp only [Service.inTime, hc, hs, Bool.false_eq_true, false_or]
  rw [atLeastDaysBefore_long cal (by decide)]

/-- Without a court order, an unserved order is never served in time. -/
theorem unserved_not_inTime (cal : Calendar) (s : Service)
    (hc : s.courtOrderedOtherwise = false) (hs : s.servedPersonallyOn = none) :
    ¬ s.inTime cal := by
  simp [Service.inTime, hc, hs]

/-! ## r 71.4: travelling expenses -/

/-- A request for travelling expenses (r 71.4). Amounts in pence. -/
structure ExpensesRequest where
  servedOn : Date
  /-- The day the request was made, if any. -/
  requestedOn : Option Date
  /-- The sum reasonably sufficient to cover travel to and from court. -/
  reasonableSum : Nat
  /-- What the creditor has paid in response. -/
  paid : Nat
  deriving DecidableEq, Repr

/-- **r 71.4(1)**: the request may be made "within 7 days of being served".
Modelling choice: read as "within 7 days after" service under r 2.8. -/
abbrev ExpensesRequest.requestInTime (cal : Calendar) (r : ExpensesRequest) : Prop :=
  match r.requestedOn with
  | none => False
  | some d => withinDaysAfter cal 7 r.servedOn d

instance (cal : Calendar) (r : ExpensesRequest) : Decidable (r.requestInTime cal) := by
  unfold ExpensesRequest.requestInTime; split <;> infer_instance

/-- **r 71.4(2)**: the creditor must pay the sum if requested.

Modelling choice: the duty arises only on a request made within the
7 days of r 71.4(1); a late request does not oblige the creditor to pay. -/
abbrev ExpensesRequest.creditorComplied (cal : Calendar) (r : ExpensesRequest) : Prop :=
  r.requestInTime cal → r.reasonableSum ≤ r.paid

/-- The request is in time exactly up to the seventh day after service. -/
theorem request_inTime_iff (cal : Calendar) (r : ExpensesRequest) (d : Date)
    (h : r.requestedOn = some d) :
    r.requestInTime cal ↔ r.servedOn.num ≤ d.num ∧ d.num ≤ r.servedOn.num + 7 := by
  simp only [ExpensesRequest.requestInTime, h]
  exact withinDaysAfter_long cal (by decide) _ _

/-! ## r 71.5: judgment creditor's affidavit -/

/-- The contents of the creditor's affidavit(s) (r 71.5(1)). -/
structure Affidavit where
  /-- By the person who served the order, giving details of how and when it
  was served (r 71.5(1)(a)); not needed if the court served it. -/
  serviceDetails : Bool
  /-- States either that no request for travelling expenses was made or that
  the creditor paid in accordance with a request (r 71.5(1)(b)). -/
  expensesStatement : Bool
  /-- States how much of the judgment debt remains unpaid (r 71.5(1)(c)). -/
  amountUnpaid : Bool
  deriving DecidableEq, Repr

/-- **r 71.5(1)**: the affidavit is complete. -/
def Affidavit.complete (a : Affidavit) (servedByCourt : Bool) : Bool :=
  (servedByCourt || a.serviceDetails) && a.expensesStatement && a.amountUnpaid

/-- When the affidavit reaches the court (r 71.5(2)). -/
inductive Filing
  /-- Filed on a given day (r 71.5(2)(a)). -/
  | filedOn (d : Date)
  /-- Produced at the hearing (r 71.5(2)(b)). -/
  | producedAtHearing
  /-- Neither. -/
  | notProvided
  deriving DecidableEq, Repr

/-- **r 71.5(2)**: filed not less than 2 days before the hearing, or produced
at it. The 2-day period is subject to r 2.8(4). -/
abbrev filingInTime (cal : Calendar) (hearing : Date) : Filing → Prop
  | .filedOn d => atLeastDaysBefore cal 2 hearing d
  | .producedAtHearing => True
  | .notProvided => False

instance (cal : Calendar) (h : Date) (f : Filing) : Decidable (filingInTime cal h f) := by
  cases f <;> unfold filingInTime <;> infer_instance

/-- The creditor can always comply with r 71.5(2) by producing the affidavit
at the hearing, however late it was sworn. -/
theorem production_at_hearing_suffices (cal : Calendar) (h : Date) :
    filingInTime cal h .producedAtHearing := trivial

/-- Filing earlier than an in-time filing is also in time. -/
theorem earlier_filing_inTime (cal : Calendar) (hearing d d' : Date)
    (h : filingInTime cal hearing (.filedOn d)) (hle : d'.num ≤ d.num) :
    filingInTime cal hearing (.filedOn d') :=
  Part23.atLeastDaysBefore_of_le cal 2 hearing d d' h hle

/-! ## r 71.6: conduct of the hearing -/

/-- Who conducts the questioning (r 71.6(2)). -/
inductive Examiner
  | courtOfficer
  | judge
  deriving DecidableEq, Repr

/-- **r 71.6(2)**: a court officer, unless the court ordered a hearing before a
judge. The questioning is on oath (r 71.6(1)). -/
def examiner (orderedBeforeJudge : Bool) : Examiner :=
  if orderedBeforeJudge then .judge else .courtOfficer

/-- The creditor's role at the hearing (r 71.6(3)). -/
inductive CreditorRole
  /-- May attend and ask questions (r 71.6(3)(a)). -/
  | mayAttendAndAsk
  /-- Must attend and conduct the questioning (r 71.6(3)(b)). -/
  | mustAttendAndConduct
  deriving DecidableEq, Repr

def creditorRole : Examiner → CreditorRole
  | .courtOfficer => .mayAttendAndAsk
  | .judge => .mustAttendAndConduct

/-- Before a judge, the creditor must conduct the questioning. -/
theorem judge_hearing_creditor_conducts :
    creditorRole (examiner true) = .mustAttendAndConduct := rfl

/-! ## r 71.7: adjournment -/

/-- **r 71.7**: on adjournment the court gives directions as to how notice of
the new hearing is served on the person ordered to attend. The rule is
modelled as structural. -/
structure Adjournment where
  newHearing : Date
  /-- The manner of service the court directs. -/
  directedManner : String
  deriving DecidableEq, Repr

/-! ## r 71.8: failure to comply -/

/-- The ways of failing to comply (r 71.8(1)). -/
inductive Failure
  /-- Fails to attend court (r 71.8(1)(a)). -/
  | nonAttendance
  /-- Refuses at the hearing to take the oath or answer any question
  (r 71.8(1)(b)). -/
  | refusesOathOrAnswer
  /-- Otherwise fails to comply, e.g. does not produce documents
  (r 71.8(1)(c)). -/
  | otherNonCompliance
  deriving DecidableEq, Repr

/-- The failure (if any) shown by a hearing record. -/
def Compliance.failure (c : Compliance) : Option Failure :=
  if !c.attended then some .nonAttendance
  else if !c.tookOath || !c.answeredAll then some .refusesOathOrAnswer
  else if !c.producedDocuments then some .otherNonCompliance
  else none

theorem failure_none_iff (c : Compliance) : c.failure = none ↔ c.full = true := by
  cases c with
  | mk a p o q => cases a <;> cases p <;> cases o <;> cases q <;> decide

/-- **r 71.8(1)**: any failure is referred to a High Court judge or Circuit
Judge. -/
def referredToJudge (c : Compliance) : Bool := c.failure.isSome

/-- The facts on which the r 71.8(2) power depends. -/
structure CommittalCase where
  compliance : Compliance
  expenses : ExpensesRequest
  /-- The r 71.5 affidavit(s). -/
  affidavit : Affidavit
  servedByCourt : Bool
  hearing : Date
  filing : Filing

/-- The creditor has complied with r 71.4 (paid any in-time request). -/
abbrev CommittalCase.complied71_4 (cal : Calendar) (k : CommittalCase) : Prop :=
  k.expenses.creditorComplied cal

/-- The creditor has complied with r 71.5 (complete affidavit, in time). -/
abbrev CommittalCase.complied71_5 (cal : Calendar) (k : CommittalCase) : Prop :=
  k.affidavit.complete k.servedByCourt = true ∧ filingInTime cal k.hearing k.filing

/-- **r 71.8(2)**: the judge may hold the person in contempt and punish them
(fine, imprisonment, confiscation of assets or other punishment) only if
the matter was referred and the creditor has complied with rr 71.4 and 71.5. -/
abbrev CommittalCase.mayPunish (cal : Calendar) (k : CommittalCase) : Prop :=
  referredToJudge k.compliance = true ∧ k.complied71_4 cal ∧ k.complied71_5 cal

/-- A person who complied fully can never be punished under r 71.8. -/
theorem full_compliance_no_contempt (cal : Calendar) (k : CommittalCase)
    (h : k.compliance.full = true) : ¬ k.mayPunish cal := by
  intro ⟨hr, _⟩
  have : k.compliance.failure = none := (failure_none_iff _).mpr h
  simp [referredToJudge, this] at hr

/-- If the creditor did not pay travelling expenses validly requested in time,
there can be no punishment for contempt, whatever the failure. -/
theorem unpaid_expenses_no_contempt (cal : Calendar) (k : CommittalCase)
    (hreq : k.expenses.requestInTime cal) (hunpaid : k.expenses.paid < k.expenses.reasonableSum) :
    ¬ k.mayPunish cal := by
  intro ⟨_, h4, _⟩
  have := h4 hreq
  omega

/-- If the affidavit was neither filed nor produced, the person cannot be
punished for contempt. -/
theorem no_affidavit_no_contempt (cal : Calendar) (k : CommittalCase)
    (h : k.filing = .notProvided) : ¬ k.mayPunish cal := by
  intro ⟨_, _, _, hf⟩
  rw [h] at hf
  exact hf

/-- **r 71.8(3)**: the terms of the suspended order the judge must make. -/
structure SuspendedOrder where
  /-- Time and place specified for the person to attend (r 71.8(3)(a)(i)). -/
  attendOn : Date
  /-- The order is suspended (r 71.8(3)(a)). -/
  suspended : Bool
  /-- It directs that on breach the person be brought before a judge to
  consider discharge (r 71.8(3)(b)). -/
  breachReturnsToJudge : Bool
  deriving DecidableEq, Repr

/-- **r 71.8(3)**: the order must be suspended on the stated terms. -/
def SuspendedOrder.complies (o : SuspendedOrder) : Bool := o.suspended && o.breachReturnsToJudge

/-- Conduct while the punishment order is suspended. -/
structure SuspensionConduct where
  /-- Attended at the time and place specified (r 71.8(3)(a)(i)). -/
  attended : Bool
  /-- Complied with all terms of the suspended order and the original
  r 71.2 order (r 71.8(3)(a)(ii)). -/
  compliedWithAllTerms : Bool
  deriving DecidableEq, Repr

/-- What happens under the suspended order. -/
inductive SuspensionResult
  /-- The punishment remains suspended. -/
  | remainsSuspended
  /-- The person is brought before a judge to consider whether the order
  should be discharged (r 71.8(3)(b)). -/
  | broughtBeforeJudge
  deriving DecidableEq, Repr

/-- **r 71.8(3)**: the order stays suspended provided the person attends and
complies with every term; failure on any term brings them before a judge.

Modelling choice: r 71.8(3)(b) says the person is brought before a judge
"to consider whether the order should be discharged"; the rule does not say
the punishment is then automatically activated, so the model stops at the
referral. -/
def SuspensionConduct.result (c : SuspensionConduct) : SuspensionResult :=
  if c.attended && c.compliedWithAllTerms then .remainsSuspended else .broughtBeforeJudge

/-- A person who does not attend as required by a suspended order is always
brought back before a judge. -/
theorem nonattendance_returns_to_judge (b : Bool) :
    (SuspensionConduct.mk false b).result = .broughtBeforeJudge := rfl

/-! ## Worked timeline

Hearing on Tuesday 26 January 2027. -/

section Examples

private abbrev ew := Calendar.englandWales
private abbrev ymd := Date.ofYMD

/-- r 71.3(1): personal service on Monday 11 January 2027 (14 clear days:
12–25 January) is in time; Tuesday 12 January is too late. -/
example : (Service.mk (ymd 2027 1 26) (some (ymd 2027 1 11)) false true none).inTime ew := by
  decide
example : ¬ (Service.mk (ymd 2027 1 26) (some (ymd 2027 1 12)) false true none).inTime ew := by
  decide
/-- With a court order for short service, Friday 22 January suffices. -/
example : (Service.mk (ymd 2027 1 26) (some (ymd 2027 1 22)) true true none).inTime ew := by
  decide

/-- r 71.3(2): a creditor unable to serve must tell the court by Monday
18 January 2027. -/
example : (Service.mk (ymd 2027 1 26) none false true (some (ymd 2027 1 18))).failureReportedInTime ew := by
  decide
example : ¬ (Service.mk (ymd 2027 1 26) none false true (some (ymd 2027 1 19))).failureReportedInTime ew := by
  decide

/-- r 71.4(1): if the order is served on 11 January, a request for expenses on
Monday 18 January is in time, and one on Tuesday 19 January is not. -/
example : (ExpensesRequest.mk (ymd 2027 1 11) (some (ymd 2027 1 18)) 2000 0).requestInTime ew := by
  decide
example : ¬ (ExpensesRequest.mk (ymd 2027 1 11) (some (ymd 2027 1 19)) 2000 0).requestInTime ew := by
  decide

/-- r 71.5(2)(a) with r 2.8(4): for a Tuesday 26 January hearing, Friday 22
and Monday 25 January are the two clear days, so the affidavit must be filed
by Thursday 21 January; filing on Friday 22 January is too late (but it can
still be produced at the hearing). -/
example : filingInTime ew (ymd 2027 1 26) (.filedOn (ymd 2027 1 21)) := by decide
example : ¬ filingInTime ew (ymd 2027 1 26) (.filedOn (ymd 2027 1 22)) := by decide
example : Part02.lastDayBefore ew 2 (ymd 2027 1 26) = some (ymd 2027 1 21) := by decide

/-- Over Christmas, for a hearing on Tuesday 29 December 2026, Christmas Day
(Friday), the weekend and the Boxing Day substitute bank holiday (Monday
28 December) do not count; the two clear days are Wednesday 23 and
Thursday 24 December, so the affidavit must be filed by Tuesday
22 December 2026. -/
example : Part02.lastDayBefore ew 2 (ymd 2026 12 29) = some (ymd 2026 12 22) := by decide
example : ¬ filingInTime ew (ymd 2026 12 29) (.filedOn (ymd 2026 12 23)) := by decide

end Examples

end Part71
end CPR
