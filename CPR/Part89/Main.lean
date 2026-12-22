import CPR.Part23.Main

/-!
# CPR Part 89: Attachment of Earnings

Sources: <https://www.legislation.gov.uk/uksi/1998/3132/part/89> (up to date to
14 December 2026) and
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/art-89-attachment-of-earnings>
(the index links Part 89 at this "art-89" address), page "Updated: Monday,
14 August 2023". Part 89 was inserted from 6 April 2016 by S.I. 2016/234,
replacing CCR Order 27, and amended by S.I. 2020/747 (rr 89.16(2), 89.17(4)–(8)),
S.I. 2021/117 (r 89.1(1)) and S.I. 2023/788 (Civil National Business
Centre in rr 89.3, 89.15(1), 89.19(4)(a)). The legislation.gov.uk text is
modelled. The rule text is identical in both; the differences are
presentational [QA b3-part89]:

* Section numbering: justice.gov.uk "SECTION I / II / III" (and "SECTION 1"
  in its table of contents), legislation.gov.uk "Section 1 / 2 / 3".
* r 89.17(4): justice.gov.uk prints "“4)" for "(4)": an opening quotation
  mark in place of the bracket (left over from the 2020 substitution).

Both sites share these points in the official text:
* [QA r89-2] r 89.2 has a sub-paragraph "(a)" followed, after "; and", by
  an unlettered line "issue a certificate of the result of the search." The
  "(b)" is missing in S.I. 2016/234 as made (see `SearchRequest`).
* [QA r89-5-5] r 89.5(5) joins its three conditions "(a) …; or (b) …; and
  (c) …", which can be read as "((a) or (b)) and (c)" or as "(a), or ((b)
  and (c))" (see `mayProsecuteForReply`).
* [QA r89-7-10-12] r 89.7(10) begins "Following receipt of a notice in
  accordance with paragraph (9)", and r 89.7(12) "On hearing an application
  under paragraph (10)". Paragraph (9) provides for an application ("apply on
  notice"), and paragraph (10) for the transfer of that application. The
  matching paragraphs (4) and (6) say "an application in accordance with
  paragraph (3)" and "an application under paragraph (3)" (see
  `HearingKind`).
* [QA r89-act-of-1971] rr 89.12(1) and 89.17(1)(a) say "the Act of 1971".
  The term defined in r 89.1(2)(a), and used everywhere else in the Part, is
  "the 1971 Act" (see `showCauseOffences`).
* [QA part89-contents-r89-18] The contents entry for r 89.18 reads "Cases in
  which consolidated attachments orders may be made"; the heading over the
  rule reads "Cases in which consolidated attachment order may be made" (see
  `caoPowerExists`).

"The 1971 Act" is the Attachment of Earnings Act 1971. Money is in pence.
The normal deduction rate and protected earnings rate (which the order
specifies under s 6(5) of the 1971 Act), and the employer's duty to make
deductions (s 6(1) and Sch 3), come from the 1971 Act, not from Part 89, and
are not modelled; the employer's obligations that *are* in the
Part (statement of earnings, r 89.6; service, r 89.11; request for a
consolidated order, r 89.19(9)) are.

| Rule | Subject | Status |
|---|---|---|
| r 89.1 | Part 81 disapplied; definitions | formalised (`part81Applies`, `Role`) |
| r 89.2 | Search of court records and certificate | structural (`SearchRequest`) |
| r 89.3 | Applications to the Civil National Business Centre | formalised (`applicationVenue`) |
| r 89.4 | Contents of the application | formalised (`Application.complete`) |
| r 89.5 | Service by the court; reply within 8 days; offence condition; payment | formalised (`replyInTime`, `mayProsecuteForReply`) |
| r 89.6 | Notice to the employer; statement of earnings | formalised (`EmployerStatement`) |
| r 89.7 | Who makes the order; reconsideration (14 days); notice (2 or 8 days); creditor's absence; £50 minimum | formalised (`decider`, `reconsiderationInTime`, `hearingNoticeDays`, `belowMinimum`) |
| r 89.8 | Debtor's failure: s 14(1) order, transfer, show-cause notice 5 days before hearing | formalised (`showCauseServedInTime`, `mustTransfer`) |
| r 89.9 | Suspended committal; further suspension; 3 days' notice | formalised (`suspensionHearingNoticeInTime`) |
| r 89.10 | Costs | formalised (`CostsItem.allowable`) |
| r 89.11 | Contents and service of the order | formalised (`OrderParticulars`, `servedOn`) |
| r 89.12 | Whether payments are earnings: application to the home court | structural |
| r 89.13 | Notice that an order has ceased to have effect | structural |
| r 89.14 | Variation and discharge of the court's own initiative | formalised (`OwnInitiativeCase`, `ownInitiativePowers`, `mustOfferHearing`) |
| r 89.15 | Transfer for consolidation | formalised (`transferApplies`) |
| r 89.16 | Orders under s 14(1): warning, personal service; (2) evidence direction | formalised (`Section14Order.valid`) |
| r 89.17 | Offences: show-cause notice 14 days before hearing; fines | formalised (`offenceNoticeInTime`, `wholeFineInDefault`, `repaymentValid`) |
| r 89.18 | When a consolidated attachment order may be made | formalised (`caoPowerExists`) |
| r 89.19 | Application for a consolidated order: who, where, objections in 14 days | formalised (`affected`, `caoVenue`, `caoOutcome`) |
| r 89.20 | Consolidated order of the court officer's own initiative | formalised (`ownInitiativeCAO`) |
| r 89.21 | Extension of a consolidated order | formalised (`ExtensionResult`) |
| r 89.22 | Payments under a consolidated order: fees first, then pro rata | formalised (`distribute`) |

Counts (22 rules): formalised 19, partial 0, structural 3, omitted 0.

Time limits use r 2.8 (`CPR.Part02.Time`): the 2-, 3- and 5-day periods of
rr 89.7(5), (11), 89.8(5) and 89.9(6) are 5 days or less, so weekends,
bank holidays, Christmas Day and Good Friday do not count; the 8- and 14-day
periods count every day.
-/

namespace CPR
namespace Part89

open Date Part02

/-! ## r 89.1: scope and interpretation -/

/-- r 89.1(1): Part 81 (contempt) does not apply to proceedings under this
Part. -/
def part81Applies : Bool := false

/-- r 89.1(2)(b)–(d): the persons defined. -/
inductive Role
  /-- (b) the person who has obtained or is entitled to enforce the judgment
  or order. -/
  | creditor
  /-- (c) the person against whom it was given or made. -/
  | debtor
  /-- (d) any person appearing to be the debtor's employer. -/
  | employer
  deriving DecidableEq, Repr

/-- The courts and centres of Part 89. -/
inductive Venue
  | civilNationalBusinessCentre
  /-- r 89.1(2)(e): the County Court hearing centre for the district where
  the debtor resides or carries on business. -/
  | debtorsHomeCourt
  /-- Another named County Court hearing centre. -/
  | hearingCentre (name : String)
  deriving DecidableEq, Repr

/-! ## r 89.2: search of court records -/

/-- r 89.2: anyone with a judgment or order against the debtor may ask for a
search for an attachment of earnings order in force against the debtor; the
court officer must search and certify the result (structural).

[QA r89-2] The duty to certify stands as an unlettered line after "(a) cause
a search to be made …; and": "issue a certificate of the result of the
search." It is read as a second limb, (b), of the court officer's duty, so
`officerMustSearchAndCertify` covers both. -/
structure SearchRequest where
  requesterHasJudgmentAgainstDebtor : Bool
  deriving DecidableEq, Repr

def SearchRequest.officerMustSearchAndCertify (s : SearchRequest) : Bool :=
  s.requesterHasJudgmentAgainstDebtor

/-! ## Section 2: applications for attachment of earnings orders -/

/-- r 89.3: an application to the County Court for an attachment of earnings
order is made to the Civil National Business Centre (since 14 August 2023). -/
def applicationVenue : Venue := .civilNationalBusinessCentre

/-- r 89.4: facts about the application. -/
structure Application where
  /-- (1) certificate of the amount remaining due and that the whole or part
  of an instalment due remains unpaid. -/
  certificate : Bool
  /-- (2) the order to be enforced is a magistrates' court order. -/
  enforcesMagistratesOrder : Bool
  /-- (2)(a) certified copy of the order. -/
  certifiedCopy : Bool
  /-- (2)(b) witness statement verifying the amount due, or (if payments go
  to the designated officer) that officer's certificate. -/
  verification : Bool
  deriving DecidableEq, Repr

abbrev Application.complete (a : Application) : Prop :=
  a.certificate = true ∧
    (a.enforcesMagistratesOrder = true → a.certifiedCopy = true ∧ a.verification = true)

/-- r 89.5(2)–(3): the reply form (N56) must be filed within 8 days after
service of the notice of application and reply form. -/
abbrev replyInTime (cal : Calendar) (served filed : Date) : Prop :=
  withinDaysAfter cal 8 served filed

theorem replyInTime_iff (cal : Calendar) (s f : Date) :
    replyInTime cal s f ↔ s.num ≤ f.num ∧ f.num ≤ s.num + 8 := by
  simp only [replyInTime, withinDaysAfter_long cal (by decide : 5 < 8)]

/-- r 89.5(5): facts about a prosecution for an offence under
s 23(2)(c) or (f) of the 1971 Act concerning the requirement to reply. -/
structure ReplyOffence where
  /-- (a) notice and reply form served personally. -/
  servedPersonally : Bool
  /-- (b) the court is satisfied they came to the debtor's knowledge in time
  to comply. -/
  cameToKnowledgeInTime : Bool
  /-- (c) by the end of the time for replying, the debtor had not paid the
  money remaining due. -/
  unpaidAtEndOfReplyTime : Bool
  deriving DecidableEq, Repr

/-- r 89.5(5): when proceedings for the offence may be brought.

[QA r89-5-5] The official text reads "unless— (a) the notice of application
and reply form have been served personally on the debtor; or (b) the court
is satisfied that the notice and reply form came to the debtor’s knowledge
in sufficient time for the debtor to comply with the requirement; and (c) by
the end of the time for filing the reply, the debtor has not paid to the
creditor the money remaining due under the judgment or order." It can be
read as "((a) or (b)) and (c)" or as "(a), or ((b) and (c))"
(`mayProsecuteForReplyAlt`). The readings differ for a debtor served
personally who pays in full within the time for replying
(`reply_offence_readings_differ`).

Modelling choice: "((a) or (b)) and (c)": non-payment is always required,
as under the former CCR Order 27 r 5(2A). -/
abbrev mayProsecuteForReply (o : ReplyOffence) : Prop :=
  (o.servedPersonally = true ∨ o.cameToKnowledgeInTime = true) ∧ o.unpaidAtEndOfReplyTime = true

/-- [QA r89-5-5] A debtor who paid in full within the reply period can never
be prosecuted for failing to reply, on the modelled reading. -/
theorem paid_debtor_not_prosecuted (o : ReplyOffence) (h : o.unpaidAtEndOfReplyTime = false) :
    ¬ mayProsecuteForReply o := by
  rintro ⟨-, h'⟩; simp_all

/-- [QA r89-5-5] r 89.5(5) on the other reading, "(a), or ((b) and (c))". -/
abbrev mayProsecuteForReplyAlt (o : ReplyOffence) : Prop :=
  o.servedPersonally = true ∨ (o.cameToKnowledgeInTime = true ∧ o.unpaidAtEndOfReplyTime = true)

/-- [QA r89-5-5] A debtor served personally who pays in full within the time
for replying, and files no reply: no proceedings on the modelled reading;
proceedings may be brought on the other. -/
theorem reply_offence_readings_differ :
    ¬ mayProsecuteForReply ⟨true, true, false⟩ ∧ mayProsecuteForReplyAlt ⟨true, true, false⟩ := by
  decide

/-- r 89.6(2): the employer's statement of the debtor's earnings, given in
answer to a court officer's notice under r 89.6(1). -/
structure EmployerStatement where
  /-- (a) the debtor's earnings. -/
  earnings : Bool
  /-- (b) the debtor's anticipated earnings. -/
  anticipatedEarnings : Bool
  /-- (c) the particulars requested in the notice. -/
  requestedParticulars : Bool
  /-- (d) given within the period specified in the notice. -/
  withinNoticePeriod : Bool
  deriving DecidableEq, Repr

abbrev EmployerStatement.complies (s : EmployerStatement) : Prop :=
  s.earnings = true ∧ s.anticipatedEarnings = true ∧ s.requestedParticulars = true ∧
    s.withinNoticePeriod = true

/-! ### r 89.7: the attachment of earnings order -/

/-- Who first decides the application under r 89.7. -/
inductive Decider
  /-- r 89.7(1): the court officer, on the papers. -/
  | courtOfficer
  /-- r 89.7(7): the District Judge, without a hearing or after transfer to
  the debtor's home court. -/
  | districtJudge
  deriving DecidableEq, Repr

/-- r 89.7(1), (7): the court officer may make the order only if the reply
form was received and the information suffices; otherwise the application
must be referred to the District Judge.

Modelling choice: r 89.7(1) is a power ("may"). A court officer who has both
conditions met is treated as making the order, since r 89.7(7) speaks only
of the case where "an order is not made under paragraph (1)". -/
def decider (replyReceived sufficientInformation : Bool) : Decider :=
  if replyReceived && sufficientInformation then .courtOfficer else .districtJudge

/-- Without the debtor's reply, the court officer can never make the order. -/
theorem no_reply_goes_to_judge (s : Bool) : decider false s = .districtJudge := rfl

/-- r 89.7(3), (9): either party may apply on notice for reconsideration
within 14 days of service of an order made by the court officer under (1)
or by the District Judge without a hearing under (7)(a).

Modelling choice: "within 14 days of service" is read as "within 14 days
after service" (r 2.8). -/
abbrev reconsiderationInTime (cal : Calendar) (orderServed applied : Date) : Prop :=
  withinDaysAfter cal 14 orderServed applied

/-- The hearings fixed under r 89.7.

[QA r89-7-10-12] r 89.7(10) speaks of "receipt of a notice in accordance
with paragraph (9)" and r 89.7(12) of "an application under paragraph (10)".
Both are read as referring to the application for reconsideration made under
paragraph (9), as paragraphs (4) and (6) refer to the application under
paragraph (3). -/
inductive HearingKind
  /-- r 89.7(4)–(5): reconsideration of a court officer's order. -/
  | reconsiderOfficerOrder
  /-- r 89.7(7)(b), (8): first hearing at the debtor's home court. -/
  | firstHearingAtHomeCourt
  /-- r 89.7(10)–(11): reconsideration of a District Judge's paper order. -/
  | reconsiderJudgeOrder
  deriving DecidableEq, Repr

/-- r 89.7(5), (8), (11): the minimum days' notice to creditor and debtor. -/
def hearingNoticeDays : HearingKind → Nat
  | .reconsiderOfficerOrder => 2
  | .firstHearingAtHomeCourt => 8
  | .reconsiderJudgeOrder => 2

/-- r 89.7(5), (8), (11): notice given on `noticeDay` for a hearing on
`hearing` is long enough. -/
abbrev hearingNoticeInTime (cal : Calendar) (k : HearingKind) (hearing noticeDay : Date) : Prop :=
  atLeastDaysBefore cal (hearingNoticeDays k) hearing noticeDay

/-- Every r 89.7 hearing is on the debtor's home court (r 89.7(4), (7)(b),
(10)). -/
def hearingVenue (_k : HearingKind) : Venue := .debtorsHomeCourt

/-- r 89.7(6), (12): on reconsideration the District Judge may confirm, or
set aside and make a new order. -/
inductive ReconsiderationOutcome
  | confirm
  | setAsideAndNewOrder
  deriving DecidableEq, Repr

/-- r 89.7(13): the court may proceed in the creditor's absence at a
r 89.7(7)(b) hearing if it has the creditor's witness statement or the
creditor asked in writing for it to proceed. -/
abbrev mayProceedInCreditorsAbsence (witnessStatement writtenRequest : Bool) : Prop :=
  witnessStatement = true ∨ writtenRequest = true

/-- r 89.7(14): the minimum, £50, in pence. -/
def minimumPence : Nat := 5000

/-- r 89.7(14): no order may be made to secure a judgment debt of less than
£50, or where less than £50 remains payable. -/
def belowMinimum (debt remaining : Nat) : Bool :=
  debt < minimumPence || remaining < minimumPence

/-- Since what remains payable can never exceed the debt, the r 89.7(14)
bar depends only on the amount remaining. -/
theorem belowMinimum_iff (debt remaining : Nat) (h : remaining ≤ debt) :
    belowMinimum debt remaining = true ↔ remaining < 5000 := by
  unfold belowMinimum minimumPence
  by_cases hr : remaining < 5000
  · simp [hr]
  · have hd : ¬ debt < 5000 := by omega
    simp [hr, hd]

/-- A £49.99 balance can never be enforced by attachment of earnings. -/
example : belowMinimum 100000 4999 = true := by decide
example : belowMinimum 100000 5000 = false := by decide

/-! ### r 89.8: failure by debtor -/

/-- r 89.8(2)–(3): facts after the debtor's failure. -/
structure DebtorFailure where
  /-- (2) the debtor failed to reply under r 89.5(3) or to pay the creditor. -/
  failedToReplyOrPay : Bool
  /-- (2) the court officer issued a s 14(1) order. -/
  section14OrderIssued : Bool
  /-- (2) the s 14(1) order directs future payments into court. -/
  directsPaymentIntoCourt : Bool
  /-- (3)(a)–(c) the person served then failed to obey the order, file a
  statement of means or pay. -/
  failedAfterOrder : Bool
  deriving DecidableEq, Repr

/-- r 89.8(2): a s 14(1) order is available only after a failure, and must
direct payment into court. -/
abbrev DebtorFailure.orderValid (f : DebtorFailure) : Prop :=
  f.section14OrderIssued = true → f.failedToReplyOrPay = true ∧ f.directsPaymentIntoCourt = true

/-- r 89.8(3): the court officer must then transfer the application to the
debtor's home court. -/
def mustTransfer (f : DebtorFailure) : Bool := f.section14OrderIssued && f.failedAfterOrder

/-- r 89.8(5): the notice to show good reason why the debtor should not be
imprisoned must be served personally not less than 5 days before the
hearing (a short period: business days only). -/
abbrev showCauseServedInTime (cal : Calendar) (hearing served : Date) (personally : Bool) : Prop :=
  personally = true ∧ atLeastDaysBefore cal 5 hearing served

/-! ### r 89.9: suspended committal order -/

/-- r 89.9(6)(b): on an application for a further suspension the debtor and
creditor must have at least 3 days' notice of the hearing. -/
abbrev suspensionHearingNoticeInTime (cal : Calendar) (hearing toDebtor toCreditor : Date) :
    Prop :=
  atLeastDaysBefore cal 3 hearing toDebtor ∧ atLeastDaysBefore cal 3 hearing toCreditor

/-- r 89.9(3): a court officer's certificate of the debtor's failure to
attend as required is sufficient authority for a warrant of committal, but
only where execution was suspended under r 89.9(1). -/
abbrev certificateSufficesForWarrant (suspended failedToAttend : Bool) : Prop :=
  suspended = true ∧ failedToAttend = true

/-! ### r 89.10: costs -/

/-- r 89.10(1): the items that may be allowed when costs are allowed to the
creditor. -/
inductive CostsItem
  /-- (1)(a) legal representative's charge for attending the hearing. -/
  | attendance
  /-- (1)(a) legal representative's charge for serving the application. -/
  | service
  /-- (1)(b) the court fee on issue. -/
  | courtFee
  deriving DecidableEq, Repr

/-- r 89.10(1)–(2): whether the item may be allowed. A legal representative
who prepared the creditor's r 89.7(13) witness statement or request is
treated as having attended. -/
def CostsItem.allowable (attended preparedR89_7_13 courtDirectsService : Bool) :
    CostsItem → Bool
  | .attendance => attended || preparedR89_7_13
  | .service => courtDirectsService
  | .courtFee => true

/-- r 89.10(2): a legal representative who prepares the r 89.7(13)
statement may be allowed the attendance charge without attending. -/
theorem prepared_statement_counts_as_attendance (d : Bool) :
    CostsItem.attendance.allowable false true d = true := rfl

/-! ### r 89.11: contents and service of the order -/

/-- r 89.11(1): the prescribed particulars of the debtor, so far as known
to the court (s 6(3) of the 1971 Act). -/
structure OrderParticulars where
  fullNameAndAddress : Bool
  placeOfWork : Bool
  natureOfWorkAndWorksNumber : Bool
  deriving DecidableEq, Repr

/-- r 89.11(1): every known particular is included. -/
abbrev OrderParticulars.complies (known included : OrderParticulars) : Prop :=
  (known.fullNameAndAddress = true → included.fullNameAndAddress = true) ∧
  (known.placeOfWork = true → included.placeOfWork = true) ∧
  (known.natureOfWorkAndWorksNumber = true → included.natureOfWorkAndWorksNumber = true)

/-- r 89.11(2): an order, and any order varying or discharging it, is served
on the parties and the employer. -/
def servedOn : List Role := [.creditor, .debtor, .employer]

theorem employer_served : Role.employer ∈ servedOn := by decide

/-- r 89.11(4): where the order enforces a High Court or magistrates' court
judgment, the County Court sends a copy of it (and of any discharge) to that
court's officer. -/
inductive OriginatingCourt
  | countyCourt
  | highCourt
  | magistratesCourt
  deriving DecidableEq, Repr

def copySentToOriginatingCourt : OriginatingCourt → Bool
  | .countyCourt => false
  | .highCourt | .magistratesCourt => true

/-! ### r 89.14: variation and discharge of the court's own initiative -/

/-- r 89.14(2)–(10): the circumstances in which the court may act of its
own initiative under s 9(1) of the 1971 Act. -/
inductive OwnInitiativeCase
  /-- (2) the person served does not employ the debtor. -/
  | notEmployer
  /-- (3) a lapsed order is redirected to a new employer. -/
  | lapsedOrderRedirected
  /-- (4)–(5) a second order against the same debtor, not for a judgment
  debt or under an administration order, takes priority. -/
  | priorityOrder
  /-- (6)–(7) the court then makes an administration order or an order under
  s 4(1)(b) of the 1971 Act; `usedSection5_3` says whether the s 5(3) power
  was exercised. -/
  | administrationOrder (usedSection5_3 : Bool)
  /-- (8) the court makes a consolidated attachment order. -/
  | consolidated
  /-- (9) a bankruptcy order against the debtor (judgment debt orders). -/
  | bankruptcy
  /-- (10) permission to issue execution for the judgment debt. -/
  | executionPermitted
  deriving DecidableEq, Repr

/-- What the court may do of its own initiative. -/
inductive OwnInitiativePower
  | discharge
  | vary
  deriving DecidableEq, Repr

/-- r 89.14(2)–(10): the powers available in each case. -/
def ownInitiativePowers : OwnInitiativeCase → List OwnInitiativePower
  | .notEmployer => [.discharge]
  | .lapsedOrderRedirected => [.vary]
  | .priorityOrder => [.discharge, .vary]
  | .administrationOrder s => if s then [.discharge, .vary] else [.discharge]
  | .consolidated => [.discharge]
  | .bankruptcy => [.discharge]
  | .executionPermitted => [.discharge]

/-- In every case at least one power is available to the court. -/
theorem some_power (c : OwnInitiativeCase) : ownInitiativePowers c ≠ [] := by
  cases c with
  | administrationOrder s => cases s <;> simp [ownInitiativePowers]
  | _ => simp [ownInitiativePowers]

/-- After an administration order, variation is available only if the court
exercised the s 5(3) power (r 89.14(7)(b)). -/
theorem vary_after_admin_needs_5_3 (s : Bool)
    (h : OwnInitiativePower.vary ∈ ownInitiativePowers (.administrationOrder s)) : s = true := by
  cases s <;> simp_all [ownInitiativePowers]

/-- r 89.14(11): before varying or discharging of its own initiative, the
court must give the debtor and the applicant creditor an opportunity to be
heard, unless it thinks this unnecessary. -/
def mustOfferHearing (courtThinksUnnecessary : Bool) : Bool := !courtThinksUnnecessary

/-! ### rr 89.15–89.17 -/

/-- r 89.15(1): transfer for consolidation applies where a consolidated
order is being considered at one County Court hearing centre but the
attachment order was made at another hearing centre or at the Civil National
Business Centre. The rule does not apply where the question is being
considered at the Civil National Business Centre itself. -/
def transferApplies (consideredAt madeAt : Venue) : Bool :=
  consideredAt != .civilNationalBusinessCentre && consideredAt != madeAt

/-- r 89.15(1): an order made at the Civil National Business Centre, with
consolidation being considered at the debtor's home court, may be
transferred there; nothing is transferred to the Centre under this rule. -/
example : transferApplies .debtorsHomeCourt .civilNationalBusinessCentre = true ∧
    transferApplies .civilNationalBusinessCentre (.hearingCentre "Leeds") = false ∧
    transferApplies (.hearingCentre "Leeds") (.hearingCentre "Leeds") = false := by decide

/-- r 89.16: an order under s 14(1) of the 1971 Act. -/
structure Section14Order where
  /-- (1)(a) indorsed with or incorporating a penal warning. -/
  penalWarning : Bool
  /-- (1)(b) served personally. -/
  servedPersonally : Bool
  deriving DecidableEq, Repr

abbrev Section14Order.valid (o : Section14Order) : Prop :=
  o.penalWarning = true ∧ o.servedPersonally = true

/-- r 89.16(2): where a person who failed to comply with a s 14(1) order
can show a reason why they should not be fined, the court may direct the
information be given by witness statement, affidavit or otherwise. -/
abbrev evidenceDirectionPower (failedToComply showsReason : Bool) : Prop :=
  failedToComply = true ∧ showsReason = true

/-- r 89.17(1)–(3): the District Judge's show-cause notice for an offence
under s 23(2)(a), (b), (d), (e) or (f), not prosecuted summarily, must be
served personally not less than 14 days before the hearing. -/
abbrev offenceNoticeInTime (cal : Calendar) (hearing served : Date) : Prop :=
  atLeastDaysBefore cal 14 hearing served

theorem offenceNoticeInTime_iff (cal : Calendar) (h s : Date) :
    offenceNoticeInTime cal h s ↔ s.num + 15 ≤ h.num := by
  simp only [offenceNoticeInTime, atLeastDaysBefore_long cal (by decide : 5 < 14)]

/-- r 89.17(1)(a): the offences under s 23(2) to which r 89.17(2) applies
(not (c)).

[QA r89-act-of-1971] r 89.17(1)(a) cites "section 23(2)(a), (b), (d), (e) or
(f) of the Act of 1971", and r 89.12(1) "section 16 of the Act of 1971". The
defined term is "the 1971 Act" (r 89.1(2)(a)); both are read as referring to
the Attachment of Earnings Act 1971. -/
def showCauseOffences : List Char := ['a', 'b', 'd', 'e', 'f']

/-- r 89.17(6): default in any instalment of a fine may be treated as
default in the whole fine. -/
def wholeFineInDefault (instalmentsPaid : List Bool) : Bool := instalmentsPaid.any (· == false)

/-- r 89.17(8): the court may order the whole or part of a paid fine to be
repaid; the amount repaid never exceeds the fine. -/
abbrev repaymentValid (fine repayment : Nat) : Prop := repayment ≤ fine

/-! ## Section 3: consolidated attachment orders -/

/-- Facts bearing on r 89.18. -/
structure CAOFacts where
  /-- Number of attachment of earnings orders in force to secure judgment
  debts by the debtor. -/
  ordersInForce : Nat
  /-- (b) there is an application for an attachment of earnings order for a
  judgment debt, or for a consolidated order for two or more judgment
  debts. -/
  pendingApplication : Bool
  deriving DecidableEq, Repr

/-- r 89.18(a)–(b): when the court may make a consolidated attachment order.

[QA part89-contents-r89-18] The heading over r 89.18 is "Cases in which
consolidated attachment order may be made"; the contents table has "Cases in
which consolidated attachments orders may be made". -/
abbrev caoPowerExists (f : CAOFacts) : Prop :=
  2 ≤ f.ordersInForce ∨ (f.pendingApplication = true ∧ 1 ≤ f.ordersInForce)

/-- No consolidated order is possible where no judgment-debt attachment
order is in force. -/
theorem no_cao_without_existing_order (f : CAOFacts) (h : f.ordersInForce = 0) :
    ¬ caoPowerExists f := by
  rintro (h' | ⟨-, h'⟩) <;> omega

/-- r 89.19(1): a person who may be affected by the application. -/
structure Person where
  isDebtor : Bool
  /-- The creditor in the proceedings in which the application is made. -/
  isCreditorInProceedings : Bool
  /-- Has obtained an attachment of earnings order in force for a judgment
  debt by the debtor. -/
  hasOrderInForce : Bool
  /-- Is known to the applicant to have such an order. -/
  knownToApplicant : Bool
  deriving DecidableEq, Repr

/-- Who applies for a consolidated attachment order (r 89.19(2)). -/
inductive Applicant
  | debtor
  | creditor
  deriving DecidableEq, Repr

/-- r 89.19(1): "a party affected by the application". -/
def affected (a : Applicant) (p : Person) : Bool :=
  match a with
  | .debtor => p.isCreditorInProceedings || (p.hasOrderInForce && !p.isDebtor)
  | .creditor => p.isDebtor || (p.hasOrderInForce && p.knownToApplicant)

/-- On a creditor's application the debtor is always affected. -/
theorem debtor_always_affected_by_creditor (p : Person) (h : p.isDebtor = true) :
    affected .creditor p = true := by
  simp [affected, h]

/-- r 89.19(4): where a consolidated order application is made. -/
def caoVenue (orderMadeAt : Venue) : Venue :=
  match orderMadeAt with
  | .civilNationalBusinessCentre => .debtorsHomeCourt
  | v => v

/-- r 89.19(5): a creditor's application must include the r 89.4(1)-style
certificate and be supported by a statement of truth. -/
abbrev creditorCAOApplicationComplete (certificate statementOfTruth : Bool) : Prop :=
  certificate = true ∧ statementOfTruth = true

/-- r 89.19(6)(b): an affected party's notice of objection, with the date
on which the court's notification was served on them. -/
structure Objection where
  notifiedOn : Date
  objectedOn : Option Date
  deriving DecidableEq, Repr

/-- r 89.19(6)(b): an objection given in writing within 14 days of service
of the notification.

Modelling choice: "within 14 days of service" is read as "within 14 days
after service" (r 2.8). -/
def Objection.inTime (o : Objection) : Bool :=
  match o.objectedOn with
  | some d => decide (o.notifiedOn.num ≤ d.num ∧ d.num ≤ o.notifiedOn.num + 14)
  | none => false

/-- The decidable test agrees with r 2.8. -/
theorem Objection.inTime_iff (cal : Calendar) (o : Objection) (d : Date)
    (h : o.objectedOn = some d) : o.inTime = true ↔ withinDaysAfter cal 14 o.notifiedOn d := by
  simp [Objection.inTime, h, withinDaysAfter_long cal (by decide : 5 < 14)]

/-- r 89.19(7)–(8): what happens to the application. -/
inductive CAOOutcome
  /-- (7) the court officer must make the order. -/
  | officerMustMake
  /-- (8) referred to the District Judge, who may grant it. -/
  | referToDistrictJudge
  deriving DecidableEq, Repr

/-- r 89.19(7)–(8).

Modelling choice: an objection given after the 14 days is not "notice of
… objection … within the time stated", so r 89.19(7) applies and the court
officer must make the order; r 89.19(8) is read as referring to timely
objections. -/
def caoOutcome (objections : List Objection) : CAOOutcome :=
  if objections.any Objection.inTime then .referToDistrictJudge else .officerMustMake

/-- With no timely objection, the order must be made. -/
theorem no_objection_order_made (os : List Objection) (h : ∀ o ∈ os, o.inTime = false) :
    caoOutcome os = .officerMustMake := by
  have : os.any Objection.inTime = false := by
    rw [List.any_eq_false]; intro o ho; simp [h o ho]
  simp [caoOutcome, this]

/-- r 89.19(9)–(10): an employer to whom two or more judgment-debt orders
against the same debtor are directed may ask in writing for a consolidated
order; the request is treated as a creditor's application. -/
def employerRequestTreatedAs : Applicant := .creditor

/-- r 89.20: the court officer may make a consolidated order of their own
initiative where an attachment application is made against a debtor already
subject to a judgment-debt order, no consolidated order is applied for, and
all concerned have had an opportunity to object in writing. -/
abbrev ownInitiativeCAO (newApplication existingOrder caoApplied objectionsInvited : Bool) :
    Prop :=
  newApplication = true ∧ existingOrder = true ∧ caoApplied = false ∧ objectionsInvited = true

/-- r 89.21(3): on granting an extension the court may vary the existing
consolidated order, or discharge it and make a new one for all the debts. -/
inductive ExtensionResult
  | vary
  | dischargeAndReplace
  deriving DecidableEq, Repr

/-- r 89.21(4): an extension application goes to the court that made the
consolidated order and counts as a consolidated order application for
rr 89.19 and 89.20. -/
def extensionVenue (caoMadeAt : Venue) : Venue := caoMadeAt

/-! ### r 89.22: payments under a consolidated order -/

/-- r 89.22(1): the court officer first deducts the permitted court fees,
then divides the remainder in proportion to the amounts payable under each
judgment. Returns each creditor's share, in pence.

Modelling choice: shares are rounded down to the penny; anything left over
is held for a later dividend (r 89.22(2): dividends "may from time to time be
declared"). -/
def distribute (payment fees : Nat) (amounts : List Nat) : List Nat :=
  let rem := payment - fees
  let total := amounts.sum
  amounts.map fun a => rem * a / total

theorem add_div_le (a b c : Nat) : a / c + b / c ≤ (a + b) / c := by
  rcases Nat.eq_zero_or_pos c with rfl | hc
  · simp
  · rw [Nat.le_div_iff_mul_le hc, Nat.add_mul]
    exact Nat.add_le_add (Nat.div_mul_le_self a c) (Nat.div_mul_le_self b c)

theorem sum_shares_le (r t : Nat) (l : List Nat) :
    (l.map fun a => r * a / t).sum ≤ r * l.sum / t := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.map_cons, List.sum_cons, Nat.mul_add]
    exact Nat.le_trans (Nat.add_le_add_left ih _) (add_div_le _ _ _)

/-- The creditors never receive more than the payment less the fees. -/
theorem distribute_sum_le (payment fees : Nat) (amounts : List Nat) :
    (distribute payment fees amounts).sum ≤ payment - fees := by
  unfold distribute
  refine Nat.le_trans (sum_shares_le _ _ _) ?_
  rcases Nat.eq_zero_or_pos amounts.sum with h | h
  · rw [h]; simp
  · rw [Nat.mul_div_cancel _ h]; exact Nat.le_refl _

/-- Fees come first: if the payment does not exceed the fees, no creditor
receives anything. -/
theorem fees_first (payment fees : Nat) (amounts : List Nat) (h : payment ≤ fees) :
    ∀ s ∈ distribute payment fees amounts, s = 0 := by
  intro s hs
  simp only [distribute, List.mem_map] at hs
  obtain ⟨a, -, rfl⟩ := hs
  have : payment - fees = 0 := by omega
  simp [this]

/-- Because the division is pro rata, a creditor owed more never receives
less than a creditor owed less. -/
theorem share_monotone (rem total a b : Nat) (h : a ≤ b) : rem * a / total ≤ rem * b / total :=
  Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-! ## Dated and worked examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- Notice of application served on Friday 18 December 2026: the 8 days of
r 89.5(3) count every day, including Christmas and Boxing Day, so the reply
is due by Saturday 26 December 2026 (r 2.8(5) then allows filing on the next
day the court office is open). -/
example : lastDayWithin ew 8 (ymd 2026 12 18) = some (ymd 2026 12 26) := by decide
example : replyInTime ew (ymd 2026 12 18) (ymd 2026 12 26) := by decide
example : ¬ replyInTime ew (ymd 2026 12 18) (ymd 2026 12 27) := by decide

/-- A show-cause hearing on Monday 4 January 2027: five clear business days
(23, 24, 29, 30, 31 December) must fall between service and the hearing, so
the notice must be served personally by Tuesday 22 December 2026. -/
example : lastDayBefore ew 5 (ymd 2027 1 4) = some (ymd 2026 12 22) := by decide
example : showCauseServedInTime ew (ymd 2027 1 4) (ymd 2026 12 22) true := by decide
example : ¬ showCauseServedInTime ew (ymd 2027 1 4) (ymd 2026 12 23) true := by decide

/-- A further-suspension hearing on Monday 4 January 2027: three clear
business days (29, 30, 31 December) are needed, so notice is due by Monday
28 December 2026. -/
example : lastDayBefore ew 3 (ymd 2027 1 4) = some (ymd 2026 12 28) := by decide

/-- An offence hearing on Monday 4 January 2027: 14 clear days must
intervene, so personal service must be effected by Sunday 20 December
2026. -/
example : lastDayBefore ew 14 (ymd 2027 1 4) = some (ymd 2026 12 20) := by decide
example : offenceNoticeInTime ew (ymd 2027 1 4) (ymd 2026 12 20) := by decide

/-- A court officer's order served on Monday 14 December 2026:
reconsideration may be sought up to Monday 28 December 2026. -/
example : reconsiderationInTime ew (ymd 2026 12 14) (ymd 2026 12 28) := by decide
example : ¬ reconsiderationInTime ew (ymd 2026 12 14) (ymd 2026 12 29) := by decide

/-- r 89.22: a payment of £300 under a consolidated order with £10 fees,
for debts of £1,000, £2,000 and £3,000: £290 is divided 1:2:3, giving
£48.33, £96.66 and £145.00 (1p held over). -/
example : distribute 30000 1000 [100000, 200000, 300000] = [4833, 9666, 14500] := by decide

/-- Objections notified on Tuesday 1 December 2026: one made on Tuesday
15 December (in time) sends the application to the District Judge; one made
on Wednesday 16 December is late, so the court officer must make the order. -/
example : caoOutcome [⟨ymd 2026 12 1, some (ymd 2026 12 15)⟩] = .referToDistrictJudge := by
  decide
example : caoOutcome [⟨ymd 2026 12 1, some (ymd 2026 12 16)⟩, ⟨ymd 2026 12 1, none⟩] =
    .officerMustMake := by decide

end Part89
end CPR
