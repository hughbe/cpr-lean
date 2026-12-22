import CPR.Part02.Time
import CPR.Part06.Service

/-!
# CPR Part 83: Writs and Warrants – General Provisions

Sources: <https://www.legislation.gov.uk/uksi/1998/3132/part/83> (stated to be
up to date to 14 December 2026) and
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part-83-writs-and-warrants-general-provisions>
(page "Updated: Monday, 14 August 2023", although its text already
includes later amendments, down to the substitution in r 83.9(1)(ca) made
with effect from 1 October 2026 by S.I. 2026/817).

The two texts agree in substance. Differences (the model follows
legislation.gov.uk):
* [QA r83-8a-3-4] r 83.8A(3) and (4): justice.gov.uk reads "must each must"
  (a duplicated "must"); legislation.gov.uk "must each".
* [QA r83-9-1-ca] r 83.9(1)(ca): justice.gov.uk reads "where the proceedings
  are in the any other part of the Business and Property Division";
  legislation.gov.uk "in any other part".
* [QA b3-part83] r 83.9(1)(b) lacks its closing semicolon on justice.gov.uk;
  r 83.14(2)(c) ends with "." on justice.gov.uk and ";" on
  legislation.gov.uk; justice.gov.uk carries footnote markers after Act
  names, and in r 83.9(5A) prints "Immigration Act 2014(4)". It also prints
  "(a)identify" in r 83.2(4)(a), "The court may(at the request of any
  person)" in r 83.8A(5) and "(a)wrongful" in r 83.26(9)(a), and its first
  footnote gives the Tribunals, Courts and Enforcement Act 2007 as
  "2001 c.15".

Points in the official text:
* [QA r83-14-2-c] r 83.14(2)(c) ends with a semicolon and nothing follows: a
  sequestration limb may have been lost (see `deliveryMeans` in
  `Writs.lean`).
* [QA r83-7-15] r 83.7(15) speaks of "a warrant of execution" (see
  `StayApplication`); r 83.26(4) reads "which is subject of the judgment or
  order".
* [QA part83-contents-r83-8a] The contents table has no entry for r 83.8A
  ("Notice of execution of writs and warrants of possession"): it goes from
  the r 83.8 entry to "SECTION III WRITS". justice.gov.uk lists it.
* [QA part83-contents] In the legislation.gov.uk contents table eight
  entries lack the space after "Writs" ("83.2Writsand warrants of control",
  "83.11Writsrelating to ecclesiastical property" and others); the body
  headings are correct.
* [QA part83-contents-r83-6] The contents entry for r 83.6 reads "Writs and
  warrants other than those conferring a power to use the TCG procedure –
  levying execution on certain days" on both sites; the heading over
  r 83.6, substituted on 1 October 2014 by S.I. 2014/2044 r 13(a), is
  "Writs and warrants – levying execution on certain days".
* [QA r83-7-2] r 83.7(2) lets a court officer stay execution of a warrant of
  control "where paragraph (10) applies"; paragraph (9) also has the court
  officer suspend the warrant (see `officerNamedInParagraph2`).
* [QA r83-10-1-b-r83-23-2] r 83.10(1)(b) reads "writ of delivery" where
  r 83.10(1)(a) and r 83.18(1)(a)–(b) have the article ("a writ of control",
  "a warrant of delivery"); r 83.23(2) reads "Except where an act or rule
  provides otherwise" (see `describeParty` in `Writs.lean`).
* [QA r83-20-3] r 83.20(3) joins sub-paragraphs (a), (b) and (c) with a
  single "or" (see `InsolvencyEvent` in `Writs.lean`).

"The Act" is the Tribunals, Courts and Enforcement Act 2007; "TCG" means
taking control of goods under Schedule 12 to that Act.

| Rule | Subject | Status |
|---|---|---|
| r 83.1 | Scope and interpretation; Part 81 for confiscation for contempt | formalised (`Process`, `Process.isWritOfExecution`, `partApplies`) |
| r 83.2 | Permission to issue certain writs or warrants (six years, change of parties, ...); contents; lapse after one year | formalised (`PermissionFacts`, `permissionRequired`, `PermissionApplication.complete`, `permissionInForce`) |
| r 83.2A | Application for permission to issue a writ of sequestration | revoked (6 April 2021, S.I. 2021/117; see r 83.14A) |
| r 83.3 | Duration (12 months), extension and priority: writs and warrants without TCG power | formalised (`expiryOf`, `extensionStart`, `Validity`, `Priority`) |
| r 83.4 | Duration and priority: writs and warrants with TCG power | formalised (`tcgExpiry`, priority shared with r 83.3) |
| r 83.5 | Separate enforcement of costs | formalised (`separateCostsWritAvailable`) |
| r 83.6 | No execution on Sunday, Good Friday or Christmas Day | formalised (`mayExecuteOn`) |
| r 83.7 | Stay of execution; County Court procedure | formalised (`StayApplication`, `StayApplication.courtMayStay`, `creditorObjectionInTime`, `hearingNoticeOk`, `officerMaySuspend`, `officerNamedInParagraph2`) |
| r 83.8 | Information about execution within 7 days | formalised (`informationInTime`) |
| r 83.8A | Notice of eviction (14 days; further notice 7 days); delivery; trespassers | formalised (`evictionNoticeApplies`, `evictionNoticeOk`, `DeliveryMethod`) |
| r 83.9 | Issue of writs: appropriate office; sealing conditions | formalised in `Writs.lean` (`appropriateOffice`, `SealingRequest.maySeal`) |
| r 83.10 | Writs: description of parties | formalised in `Writs.lean` (`describeParty`) |
| r 83.11 | Writs relating to ecclesiastical property | formalised in `Writs.lean` (`ecclesiasticalWritAvailable`) |
| r 83.12 | Sale otherwise than by auction (3 days' notice) | formalised in `Writs.lean` (`saleApplicant`, `saleNoticeOk`) |
| r 83.13 | High Court enforcement of possession; trespassers after 3 months; restitution | formalised in `Writs.lean` (`trespasserNeedsPermission`, `PossessionWrit`) |
| r 83.14 | High Court enforcement of delivery of goods | formalised in `Writs.lean` (`deliveryMeans`) |
| r 83.14A | Permission to issue a writ of sequestration | formalised in `Writs.lean` (`SequestrationApplication`) |
| r 83.15 | Warrants of control and delivery: request; part warrants (≥ £50) | formalised in `Writs.lean` (`minimumPartWarrant`, `warrantAmountOk`) |
| r 83.16 | Debtor's opposition and transfer | structural in `Writs.lean` (`mayTransferOnOpposition`) |
| r 83.17 | County Court warrant on a High Court judgment | formalised in `Writs.lean` (`ccPermissionNeeded`) |
| r 83.18 | Warrants: description of parties | formalised in `Writs.lean` (`describeParty`) |
| r 83.19 | Creditor's request for transfer to the High Court for enforcement | formalised in `Writs.lean` (`TransferRequest`; the £600 and £5,000 limits of art 8 of the High Court and County Courts Jurisdiction Order 1991 are in `art8Venue`) |
| r 83.20 | Warrants of control: bankruptcy or winding up | structural in `Writs.lean` (`InsolvencyEvent`) |
| r 83.21 | Debtor a farmer: Land Registry certificate | formalised in `Writs.lean` (`farmerCertificateFresh`) |
| r 83.22 | Withdrawal and suspension at the creditor's request | formalised in `Writs.lean` (`CreditorRequest`) |
| r 83.23 | Warrants of delivery | formalised in `Writs.lean` (`deliveryWarrant`) |
| r 83.24 | Warrants of delivery without TCG power: 7 days' notice, inventory | formalised in `Writs.lean` (`levyInTime`, `inventoryInTime`) |
| r 83.25 | Warrants of delivery with TCG power: 7 clear days excluding Sundays and holidays | formalised in `Writs.lean` (`clearDays83_25`, `warningInTime`) |
| r 83.26 | Warrants of possession; trespassers; restitution | formalised in `Writs.lean` (`PossessionWarrant`) |
| r 83.27 | Saving for contempt proceedings | structural in `Writs.lean` (`contemptRemainsAvailable`) |
| r 83.28 | Suspension of part warrant | formalised in `Writs.lean` (`wholeJudgmentSuspended`) |
| r 83.29 | Concurrent warrants | formalised in `Writs.lean` (`concurrentLevyOk`, `allowedCosts`) |

Counts (32 rules, including r 83.2A, r 83.8A and r 83.14A): formalised 28,
structural 3 (rr 83.16, 83.20, 83.27), revoked 1 (r 83.2A), partial 0.

Files: this file covers Sections I–II (rr 83.1–83.8A);
`CPR/Part83/Writs.lean` covers Sections III–IV (rr 83.9–83.29).
-/

namespace CPR
namespace Part83

open Date Part02

/-! ## r 83.1: scope and interpretation -/

/-- The writs and warrants named in Part 83. -/
inductive Process
  | writOfControl
  | warrantOfControl
  | writOfPossession
  | writOfDelivery
  | writOfSequestration
  | writOfFiFaDeBonisEcclesiasticis
  /-- r 83.11(1)(b). -/
  | writOfSequestrariDeBonisEcclesiasticis
  /-- A writ of restitution (a writ in aid of a writ of possession). -/
  | writOfRestitution
  | warrantOfDelivery
  | warrantOfPossession
  | warrantOfRestitution
  deriving DecidableEq, Repr

namespace Process

/-- r 83.1(2)(l): a "writ of execution" includes writs of possession,
delivery, sequestration and fieri facias de bonis ecclesiasticis and any
writ in aid of them, but not a writ of control.

Modelling choice: r 83.1(2)(l) lists the writ of fieri facias de bonis
ecclesiasticis but not the writ of sequestrari de bonis ecclesiasticis
(r 83.11(1)(b)). The latter issues after the return of a *writ of control*
(r 83.11(2)–(3)), so it is not "in aid of" a listed writ, and it is treated
here as not being a writ of execution. The other possible reading, that it
is a kind of "writ of sequestration" within r 83.1(2)(l)(iii), is not
adopted; the text does not settle the point. -/
def isWritOfExecution : Process → Bool
  | .writOfPossession | .writOfDelivery | .writOfSequestration
  | .writOfFiFaDeBonisEcclesiasticis | .writOfRestitution => true
  | _ => false

def isWrit : Process → Bool
  | .warrantOfControl | .warrantOfDelivery | .warrantOfPossession | .warrantOfRestitution => false
  | _ => true

/-- Writs and warrants of control always confer the power to use the TCG
procedure (r 83.1(2)(j)–(k) with s 62(4) of the Act). -/
def isControl : Process → Bool
  | .writOfControl | .warrantOfControl => true
  | _ => false

/-- A writ of control is never a writ of execution (r 83.1(2)(l)). -/
theorem control_not_execution : writOfControl.isWritOfExecution = false := rfl

end Process

/-- A writ or warrant as issued. Some writs and warrants other than those of
control also confer the power to use the TCG procedure (for example a writ
of possession that includes provision for enforcing a money sum). -/
structure Writ where
  kind : Process
  /-- Confers power to use the TCG procedure, in addition to its kind. -/
  extraTCG : Bool
  deriving DecidableEq, Repr

def Writ.confersTCG (w : Writ) : Bool := w.kind.isControl || w.extraTCG

/-- r 83.1(3): Part 83 does not apply to an application for confiscation of
assets as punishment for contempt, which must be made under Part 81. -/
def partApplies (confiscationForContempt : Bool) : Bool := !confiscationForContempt

/-! ## r 83.2: permission to issue certain writs or warrants -/

/-- r 83.2(1): the "relevant writs or warrants": writs and warrants of
control, writs of execution, warrants of delivery and warrants of
possession. -/
def Process.within83_2 (p : Process) : Bool :=
  p.isControl || p.isWritOfExecution || p == .warrantOfDelivery || p == .warrantOfPossession

/-- The facts relevant to r 83.2(3). -/
structure PermissionFacts where
  judgmentDate : Date
  /-- (b) a change (by death or otherwise) in the parties entitled to enforce
  or liable to enforcement. -/
  partiesChanged : Bool
  /-- (c) against assets of a deceased person coming to the executors or
  administrators after the judgment, and execution is sought against them. -/
  deceasedAssets : Bool
  /-- (d) goods to be seized are in the hands of a court-appointed receiver or
  a sequestrator. -/
  goodsWithReceiver : Bool
  /-- (e) a remedy subject to a condition alleged to have been fulfilled... -/
  conditionAllegedFulfilled : Bool
  /-- ...other than where the condition is non-payment of money under the
  terms of a suspension of enforcement. -/
  conditionIsPaymentUnderSuspension : Bool
  /-- (f) the writ sought is to be in aid of another writ of control or
  execution. -/
  inAidOfAnotherWrit : Bool
  deriving DecidableEq, Repr

/-- r 83.2(3)(a): six years or more have elapsed since the judgment date.

Modelling choice: six years is 72 calendar months under the corresponding
date rule (`Date.addMonths`), and six years have "elapsed" on and from the
sixth anniversary; for a judgment of 29 February the anniversary is
28 February. -/
def sixYearsElapsed (judgment issue : Date) : Bool :=
  decide ((judgment.addMonths 72).num ≤ issue.num)

/-- **r 83.2(3)**: a relevant writ or warrant of kind `p` issued on day
`issue` needs the court's permission. Limb (f) concerns writs only ("the
permission sought is for a writ of control or writ of execution"), so it
never applies to a warrant. -/
abbrev permissionRequired (p : Process) (f : PermissionFacts) (issue : Date) : Prop :=
  p.within83_2 = true ∧
    (sixYearsElapsed f.judgmentDate issue = true                        -- (a)
      ∨ f.partiesChanged = true                                         -- (b)
      ∨ f.deceasedAssets = true                                         -- (c)
      ∨ f.goodsWithReceiver = true                                      -- (d)
      ∨ (f.conditionAllegedFulfilled = true
          ∧ f.conditionIsPaymentUnderSuspension = false)                -- (e)
      ∨ ((p = .writOfControl ∨ p.isWritOfExecution = true)
          ∧ f.inAidOfAnotherWrit = true)                                -- (f)
      ∨ p = .writOfSequestration)                                       -- (g)

/-- A writ of sequestration always needs permission (r 83.2(3)(g)). -/
theorem sequestration_needs_permission (f : PermissionFacts) (d : Date) :
    permissionRequired .writOfSequestration f d :=
  ⟨rfl, Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr rfl)))))⟩

/-- A change of parties (for example the death of the judgment creditor)
always requires permission for a relevant writ. -/
theorem change_of_parties_needs_permission (p : Process) (f : PermissionFacts) (d : Date)
    (hp : p.within83_2 = true) (h : f.partiesChanged = true) : permissionRequired p f d :=
  ⟨hp, Or.inr (Or.inl h)⟩

/-- Default on a suspended possession order by non-payment does not of
itself require permission (the 2018 exception in r 83.2(3)(e)). -/
theorem suspended_payment_default_no_permission (f : PermissionFacts) (d : Date)
    (h6 : sixYearsElapsed f.judgmentDate d = false) (hb : f.partiesChanged = false)
    (hc : f.deceasedAssets = false) (hd : f.goodsWithReceiver = false)
    (he : f.conditionIsPaymentUnderSuspension = true) (hf : f.inAidOfAnotherWrit = false) :
    ¬ permissionRequired .warrantOfPossession f d := by
  rintro ⟨-, h | h | h | h | ⟨-, h⟩ | ⟨-, h⟩ | h⟩ <;> simp_all

/-- A fresh writ of control within six years, with no change of parties and
none of the other grounds, needs no permission. -/
theorem fresh_control_no_permission (f : PermissionFacts) (d : Date)
    (h6 : sixYearsElapsed f.judgmentDate d = false) (hb : f.partiesChanged = false)
    (hc : f.deceasedAssets = false) (hd : f.goodsWithReceiver = false)
    (he : f.conditionAllegedFulfilled = false) (hf : f.inAidOfAnotherWrit = false) :
    ¬ permissionRequired .writOfControl f d := by
  rintro ⟨-, h | h | h | h | ⟨h, -⟩ | ⟨-, h⟩ | h⟩ <;> simp_all

/-- A writ of control in aid of another writ needs permission; limb (f) does
not apply to a warrant of control. -/
theorem writ_in_aid_needs_permission (f : PermissionFacts) (d : Date)
    (h : f.inAidOfAnotherWrit = true) : permissionRequired .writOfControl f d :=
  ⟨rfl, Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨Or.inl rfl, h⟩)))))⟩

/-- No grounds other than the date. -/
def plainFacts (j : Date) : PermissionFacts := ⟨j, false, false, false, false, false, false⟩

/-- Judgment of 1 March 2019: a writ of control issued on 28 February 2025
needs no permission; one issued on 1 March 2025 does. -/
example : ¬ permissionRequired .writOfControl (plainFacts (ofYMD 2019 3 1)) (ofYMD 2025 2 28) := by
  decide

example : permissionRequired .writOfControl (plainFacts (ofYMD 2019 3 1)) (ofYMD 2025 3 1) := by
  decide

/-- Judgment of 29 February 2020: permission is needed from 28 February
2026. -/
example : permissionRequired .warrantOfControl (plainFacts (ofYMD 2020 2 29)) (ofYMD 2026 2 28)
    ∧ ¬ permissionRequired .warrantOfControl (plainFacts (ofYMD 2020 2 29)) (ofYMD 2026 2 27) := by
  decide

/-- r 83.2(4): an application for permission. -/
structure PermissionApplication where
  /-- (a) identifies the judgment or order. -/
  identifiesJudgment : Bool
  moneyJudgment : Bool
  /-- (b) for a money judgment: the amount originally due and (if different)
  the amount due at filing. -/
  statesAmounts : Bool
  /-- (c) the reasons for delay (needed in a (3)(a) case). -/
  reasonsForDelay : Bool
  /-- (d) the change in the parties (needed in a (3)(b) case). -/
  statesChange : Bool
  /-- (e) that a demand was made and refused or not met (needed in a (3)(c)
  or (d) case). -/
  statesDemandRefused : Bool
  /-- (f) such other information as shows entitlement to execution and the
  respondent's liability. -/
  showsEntitlement : Bool
  deriving DecidableEq, Repr

/-- r 83.2(4): the application contains what the grounds on which permission
is needed require. -/
def PermissionApplication.complete (a : PermissionApplication) (f : PermissionFacts)
    (issue : Date) : Bool :=
  a.identifiesJudgment && (!a.moneyJudgment || a.statesAmounts)
    && (!sixYearsElapsed f.judgmentDate issue || a.reasonsForDelay)
    && (!f.partiesChanged || a.statesChange)
    && (!(f.deceasedAssets || f.goodsWithReceiver) || a.statesDemandRefused)
    && a.showsEntitlement

/-- An application for permission on the ground that six years have elapsed
since the judgment must explain the delay. -/
theorem stale_needs_reasons (a : PermissionApplication) (f : PermissionFacts) (d : Date)
    (h6 : sixYearsElapsed f.judgmentDate d = true) (hr : a.reasonsForDelay = false) :
    a.complete f d = false := by
  simp [PermissionApplication.complete, h6, hr]

/-- r 83.2(5): the application may be made without notice unless the court
directs otherwise. -/
def permissionWithoutNotice (courtDirectsNotice : Bool) : Bool := !courtDirectsNotice

/-- r 83.2(6)–(7): one event affecting several judgments needs only one
application under (3)(b), with a schedule of all the judgments. -/
def applicationsNeeded (judgmentsAffectedByOneEvent : Nat) : Nat :=
  if judgmentsAffectedByOneEvent = 0 then 0 else 1

/-- **r 83.2(7A)**: a permission order for a writ of execution or of control
ceases to have effect if the writ is not issued within one year after its
date; r 83.2(7B) allows a fresh order.

Modelling choice: one year is 12 calendar months under the corresponding
date rule, and issue on the anniversary is "within one year after". -/
def permissionInForce (permissionDate issue : Date) : Bool :=
  decide (permissionDate.num ≤ issue.num ∧ issue.num ≤ (permissionDate.addMonths 12).num)

/-- Permission granted on 10 February 2026 supports a writ issued on
10 February 2027 but not one issued on 11 February 2027. -/
example : permissionInForce (ofYMD 2026 2 10) (ofYMD 2027 2 10) = true ∧
    permissionInForce (ofYMD 2026 2 10) (ofYMD 2027 2 11) = false := by decide

/-- r 83.2(8): r 83.2(3) is without prejudice to s 2 Reserve and Auxiliary
Forces (Protection of Civil Interests) Act 1951 and any other requirement of
permission. A writ needs permission if r 83.2(3) *or* any such enactment
requires it. -/
def permissionNeededOverall (under83_2 underOtherEnactment : Bool) : Bool :=
  under83_2 || underOtherEnactment

/-! ## r 83.3: duration and priority (no TCG power) -/

/-- r 83.3(1): writs of execution, warrants of possession and warrants of
delivery, other than those conferring a power to use the TCG procedure. -/
def Writ.under83_3 (w : Writ) : Bool :=
  (w.kind.isWritOfExecution || w.kind == .warrantOfPossession || w.kind == .warrantOfDelivery)
    && !w.confersTCG

/-- r 83.4(1): writs and warrants of control, and any other writ or warrant
conferring power to use the TCG procedure. -/
def Writ.under83_4 (w : Writ) : Bool := w.confersTCG

/-- Rules 83.3 and 83.4 never both apply to the same writ. -/
theorem durations_exclusive (w : Writ) : !(w.under83_3 && w.under83_4) = true := by
  cases h : w.confersTCG <;> simp [Writ.under83_3, Writ.under83_4, h]

/-- The last day of a period of 12 months beginning with day `start`.

Modelling choice: "12 months beginning with" a day ends on the day before
the corresponding date 12 months later or, where there is no corresponding
date (e.g. 29 February), on the last day of the later month
(`Date.lastDayOfMonthsBeginning`). So a writ issued on 15 January 2026 is
valid until 14 January 2027, and one issued on 29 February 2028 until
28 February 2029. -/
def lastDayOf12Months (start : Date) : Date := start.lastDayOfMonthsBeginning 12

/-- **r 83.3(3)**: a writ or warrant is valid for 12 months beginning with
its date of issue. -/
def expiryOf (issue : Date) : Date := lastDayOf12Months issue

example : expiryOf (ofYMD 2026 1 15) = ofYMD 2027 1 14 := by decide
example : expiryOf (ofYMD 2028 2 29) = ofYMD 2029 2 28 := by decide

/-- **r 83.3(4)–(6)**: the first day of an extension. If the application is
made before expiry the extension begins the day after expiry; if made after,
on any day after expiry the court allows (`allowed`). `none` if the day the
court names is not after expiry. -/
def extensionStart (expiry appliedOn allowed : Date) : Option Date :=
  if appliedOn.num ≤ expiry.num then some expiry.succ
  else if expiry.num < allowed.num then some allowed
  else none

/-- Where the application is made before expiry, validity continues without
a break: the extension starts the day after expiry, whatever date the court
might otherwise have chosen. -/
theorem timely_extension_seamless (expiry appliedOn allowed : Date)
    (h : appliedOn.num ≤ expiry.num) :
    extensionStart expiry appliedOn allowed = some expiry.succ := by
  simp [extensionStart, h]

/-- Every extension begins after the expiry of the period it extends. -/
theorem extension_after_expiry (expiry appliedOn allowed s : Date)
    (h : extensionStart expiry appliedOn allowed = some s) : expiry.num < s.num := by
  unfold extensionStart at h
  split at h
  · cases h; simp
  · split at h
    · cases h; assumption
    · cases h

/-- A relevant writ's validity: its issue date and the start dates of any
extensions (each of 12 months, r 83.3(4)). -/
structure Validity where
  issue : Date
  extensions : List Date
  deriving DecidableEq, Repr

/-- Whether the writ is valid for execution on day `t` (r 83.3(3)–(6)). -/
def Validity.validOn (v : Validity) (t : Date) : Bool :=
  (decide (v.issue.num ≤ t.num ∧ t.num ≤ (expiryOf v.issue).num))
    || v.extensions.any (fun s => decide (s.num ≤ t.num ∧ t.num ≤ (lastDayOf12Months s).num))

/-- A writ issued on 15 January 2026 and extended on an application before
expiry is valid without a break: on 14 and 15 January 2027 alike, and until
14 January 2028. -/
example : let v : Validity := ⟨ofYMD 2026 1 15, [(expiryOf (ofYMD 2026 1 15)).succ]⟩
    v.validOn (ofYMD 2027 1 14) && v.validOn (ofYMD 2027 1 15) && v.validOn (ofYMD 2028 1 14)
      && !v.validOn (ofYMD 2028 1 15) = true := by decide

/-- r 83.3(11), r 83.4(7): where an application under Part 85 is made while
the writ is valid, validity continues until 12 months from the conclusion of
the Part 85 proceedings.

Modelling choice: "the expiry of 12 months from" the conclusion falls on
the corresponding date 12 months later, which is the last day of validity. -/
def part85Expiry (conclusion : Date) : Date := conclusion.addMonths 12

/-- r 83.3(7)–(8), (10): evidence of extension: for a writ, the sealed writ
or a sealed notice served on the enforcement officer; for a warrant, the
endorsement. -/
inductive ExtensionEvidence
  | sealedWrit
  | sealedNotice
  | endorsedWarrant
  deriving DecidableEq, Repr

def ExtensionEvidence.fitsWrit (e : ExtensionEvidence) (isWrit : Bool) : Bool :=
  match e with
  | .sealedWrit | .sealedNotice => isWrit
  | .endorsedWarrant => !isWrit

/-! ### Priority (r 83.3(9), r 83.4(5)) -/

/-- The data that fix priority, and the extension history (which does not
affect priority). -/
structure Priority where
  /-- For a writ: when it was originally received by the person under a duty
  to endorse it. -/
  originallyReceived : Part06.Instant
  /-- For a warrant: the date it was originally issued. -/
  originallyIssued : Date
  isWrit : Bool
  timesExtended : Nat
  deriving DecidableEq, Repr

/-- The priority key: the earlier key ranks first. Writs are ordered by minute of
receipt, warrants by day of issue. -/
def Priority.key (p : Priority) : Nat :=
  if p.isWrit then p.originallyReceived.date.num * 1440 + p.originallyReceived.minute
  else p.originallyIssued.num * 1440

/-- `a` ranks ahead of `b`. -/
def Priority.ahead (a b : Priority) : Bool := decide (a.key < b.key)

/-- **r 83.3(9) / r 83.4(5)**: priority is the same "irrespective of
whether it has been extended". -/
theorem priority_ignores_extension (a b : Priority) (m n : Nat) :
    ({ a with timesExtended := m }).ahead ({ b with timesExtended := n }) = a.ahead b := rfl

/-- Two writs received by the enforcement officer at 10.00 and 10.05 on
the same day: the earlier ranks first, however often it is extended. -/
example : (Priority.mk (Part06.Instant.at (ofYMD 2026 3 2) 10 0) (ofYMD 2026 3 1) true 3).ahead
    (Priority.mk (Part06.Instant.at (ofYMD 2026 3 2) 10 5) (ofYMD 2026 3 1) true 0) = true := by
  decide

/-! ## r 83.4: duration (TCG power) -/

/-- r 83.4(3)–(4): validity follows the period for taking control of goods
in reg 9 of the Taking Control of Goods Regulations 2013: 12 months
beginning with the date of the notice of enforcement (reg 9(1)), extended by
12 months if the court so orders (reg 9(3)).

Modelling choice: an extended period is 24 months beginning with the date
of the notice of enforcement. r 84.5(2) lets the court start the extension
on a day later than the day after the first 12 months expire; that case is
modelled in `CPR/Part84/Main.lean` (`Part84.extensionStart`), not here.
reg 9(2) (repayment arrangement breached) and reg 9(5)–(6) (coronavirus
emergency period) are not modelled here. -/
def tcgExpiry (noticeOfEnforcement : Date) (extended : Bool) : Date :=
  noticeOfEnforcement.lastDayOfMonthsBeginning (if extended then 24 else 12)

example : tcgExpiry (ofYMD 2026 5 4) false = ofYMD 2027 5 3 ∧
    tcgExpiry (ofYMD 2026 5 4) true = ofYMD 2028 5 3 := by decide

/-! ## r 83.5: separate enforcement of costs -/

/-- r 83.5(1)–(2): where a lump sum and costs to be assessed are awarded,
a writ or warrant of control may issue for the sum on default before
assessment, and a separate one for the costs on default after
assessment. -/
def separateCostsWritAvailable (sumWritIssued costsAssessed costsDefault : Bool) : Bool :=
  sumWritIssued && costsAssessed && costsDefault

/-- r 83.5(3)–(4): a party entitled to enforce a High Court judgment for
delivery or possession (or a County Court judgment by warrant of delivery)
may issue a separate writ (or warrant) of control for damages or costs. -/
def separateControlForDamagesOrCosts (deliveryOrPossession : Bool) : Bool := deliveryOrPossession

/-! ## r 83.6: days on which execution may not be levied -/

/-- r 83.6(1)–(2): the rule applies to writs and warrants other than writs
and warrants of control and Admiralty claims in rem, and to a TCG-conferring
writ only in its non-TCG parts. -/
def appliesToExecution (w : Writ) (admiraltyInRem tcgPart : Bool) : Bool :=
  !w.kind.isControl && !admiraltyInRem && !tcgPart

/-- r 83.6(3): Sunday, Good Friday or Christmas Day. -/
def forbiddenDay (d : Date) : Bool :=
  d.weekday == .sunday || isGoodFriday d || isChristmasDay d

/-- **r 83.6(3)**: unless the court orders otherwise, a writ or warrant must
not be executed on a forbidden day. -/
def mayExecuteOn (applies courtOrders : Bool) (d : Date) : Bool :=
  !applies || courtOrders || !forbiddenDay d

/-- Christmas Day 2026 (a Friday) and Good Friday 2027 (26 March) are
forbidden; Boxing Day 2026 (a Saturday) is not; Sunday 27 December is. -/
example : mayExecuteOn true false (ofYMD 2026 12 25) = false ∧
    mayExecuteOn true false (ofYMD 2027 3 26) = false ∧
    mayExecuteOn true false (ofYMD 2026 12 26) = true ∧
    mayExecuteOn true false (ofYMD 2026 12 27) = false := by decide

/-- A writ of possession may be executed on a forbidden day only by order. -/
theorem forbidden_needs_order (d : Date) (h : forbiddenDay d = true) :
    mayExecuteOn true false d = false := by simp [mayExecuteOn, h]

/-! ## r 83.7: stay of execution -/

/-- r 83.7: an application by the debtor or other party liable to execution
of "a writ of control or a warrant" for a stay of execution.

[QA r83-7-15] r 83.7(15) reads "Where an order is made by the District Judge
suspending a warrant of execution, the debtor may be ordered to pay the costs
of the warrant". Since 6 April 2014 the County Court warrant against goods is
the "warrant of control" (r 83.1(2)), and Part 83 neither defines nor uses
"warrant of execution" for it; the words come from the former CCR Order 25
r 8. `costsOnSuspensionLiteral` and `costsOnSuspension` show the effect.
Modelling choice: "warrant of execution" in r 83.7(15) is read as a warrant
of control. -/
structure StayApplication where
  /-- (4)(a) special circumstances making enforcement inexpedient. -/
  specialCircumstances : Bool
  /-- (4)(b) the applicant is unable from any reason to pay. -/
  unableToPay : Bool
  /-- (5): made at the time the judgment or order is given or made. -/
  atJudgment : Bool
  /-- (6)(a) grounds set out in the application notice. -/
  groundsInNotice : Bool
  /-- (6)(b) supported by a witness statement substantiating the grounds. -/
  witnessStatement : Bool
  /-- (3) on inability to pay: the witness statement discloses the debtor's
  means. -/
  disclosesMeans : Bool
  /-- (5)(b) the applicant acknowledged service, defended or otherwise took
  part. No condition in the model depends on this field. -/
  tookPart : Bool
  deriving DecidableEq, Repr

namespace StayApplication

/-- r 83.7(3), (5)–(6): the formal requirements of an application. One made
at the time the judgment is given or the order made needs no application
notice; a later one must set out its grounds in the application notice,
supported by a witness statement, which must disclose the debtor's means
where the ground is inability to pay. -/
abbrev formallyValid (a : StayApplication) : Prop :=
  a.atJudgment = true ∨
    (a.groundsInNotice = true ∧ a.witnessStatement = true
      ∧ (a.unableToPay = true → a.disclosesMeans = true))

/-- **r 83.7(4)**: the court has power to stay execution (absolutely or on
terms) where satisfied of special circumstances or inability to pay. The
power exists "notwithstanding anything in paragraph (5) or (6)", so it does
not depend on the application meeting the formal requirements of those
paragraphs (`formallyValid`). -/
abbrev courtMayStay (a : StayApplication) : Prop :=
  a.specialCircumstances = true ∨ a.unableToPay = true

/-- r 83.7(5)(b): a debtor who never acknowledged service or defended may
still apply. -/
theorem participation_irrelevant (a : StayApplication) (b : Bool) :
    (({ a with tookPart := b }).courtMayStay ↔ a.courtMayStay) ∧
      (({ a with tookPart := b }).formallyValid ↔ a.formallyValid) :=
  ⟨Iff.rfl, Iff.rfl⟩

/-- r 83.7(3), (6): a later application pleading inability to pay whose
witness statement does not disclose the debtor's means does not meet the
formal requirements. -/
theorem means_needed (a : StayApplication) (h1 : a.atJudgment = false)
    (h2 : a.unableToPay = true) (h3 : a.disclosesMeans = false) : ¬ a.formallyValid := by
  rintro (h | ⟨-, -, h⟩) <;> simp_all

/-- r 83.7(4): the power to stay is "notwithstanding anything in paragraph
(5) or (6)": a defect in the application notice or witness statement does
not remove it. -/
theorem stay_power_despite_informality (a : StayApplication) (g w m : Bool) :
    ({ a with groundsInNotice := g, witnessStatement := w, disclosesMeans := m }).courtMayStay
      ↔ a.courtMayStay := Iff.rfl

/-- Without special circumstances or inability to pay there is no power to
stay under r 83.7(4), however complete the application. -/
theorem no_ground_no_stay (a : StayApplication) (h1 : a.specialCircumstances = false)
    (h2 : a.unableToPay = false) : ¬ a.courtMayStay := by
  rintro (h | h) <;> simp_all

end StayApplication

/-- [QA r83-7-15] r 83.7(15) read literally: it applies on suspension of a
"warrant of execution", and none of the warrants Part 83 names bears that
name. -/
def costsOnSuspensionLiteral (_ : Process) : Bool := false

/-- r 83.7(15) as modelled: the costs order is available where the District
Judge suspends a warrant of control (the warrant suspended under r 83.7(9),
(10) and (13)). -/
def costsOnSuspension : Process → Bool
  | .warrantOfControl => true
  | _ => false

/-- [QA r83-7-15] The readings differ for a suspended warrant of control. -/
theorem costsOnSuspension_readings_differ :
    costsOnSuspensionLiteral .warrantOfControl = false ∧ costsOnSuspension .warrantOfControl = true :=
  ⟨rfl, rfl⟩

/-- r 83.7(8)(b): in the County Court the creditor must say within 14 days
of service of the notification whether it objects. -/
abbrev creditorObjectionInTime (cal : Calendar) (served objected : Date) : Prop :=
  withinDaysAfter cal 14 served objected

/-- r 83.7(11): a party affected by an order made under paragraph (10) may
apply within 14 days of service of the order for it to be reconsidered. -/
abbrev reconsiderationInTime (cal : Calendar) (served applied : Date) : Prop :=
  withinDaysAfter cal 14 served applied

/-- The two County Court hearings of r 83.7(12) and (14). -/
inductive StayHearing
  /-- r 83.7(12): reconsideration of the court officer's order: not less
  than 8 days' notice. -/
  | reconsideration
  /-- r 83.7(14): the creditor wants execution to proceed: not less than
  2 days' notice. -/
  | creditorWishesToProceed
  deriving DecidableEq, Repr

def StayHearing.noticeDays : StayHearing → Nat
  | .reconsideration => 8
  | .creditorWishesToProceed => 2

/-- r 83.7(12)(b), (14)(b): notice of the hearing day given in time. For 2
days, r 2.8(4) excludes weekends and holidays. -/
abbrev hearingNoticeOk (cal : Calendar) (k : StayHearing) (hearing notice : Date) : Prop :=
  atLeastDaysBefore cal k.noticeDays hearing notice

/-- For a hearing on Monday 7 December 2026, notice on Wednesday 2 December
gives 2 clear business days; notice on Thursday 3 December does not. -/
example : hearingNoticeOk Calendar.englandWales .creditorWishesToProceed
    (ofYMD 2026 12 7) (ofYMD 2026 12 2) := by decide

example : ¬ hearingNoticeOk Calendar.englandWales .creditorWishesToProceed
    (ofYMD 2026 12 7) (ofYMD 2026 12 3) := by decide

/-- r 83.7(9)–(10): the court officer may suspend the warrant on terms if the
creditor does not object in time, or agrees, or objects only to the terms. -/
inductive CreditorStance
  | noObjectionInTime
  | agrees
  | objectsToTermsOnly
  | wantsExecution
  deriving DecidableEq, Repr

def officerMaySuspend : CreditorStance → Bool
  | .wantsExecution => false
  | _ => true

/-- [QA r83-7-2] r 83.7(2): the power to stay execution of a warrant of
control "may be exercised by a District Judge, or a court officer where
paragraph (10) applies". Paragraph (10) covers the creditor who agrees or
objects only to the terms offered. Paragraph (9), where the creditor does
not object in time, is not mentioned, although it too provides that "the
court officer may make an order suspending the warrant on terms of
payment". This function gives the cases in which r 83.7(2), read alone,
names the court officer. -/
def officerNamedInParagraph2 : CreditorStance → Bool
  | .agrees | .objectsToTermsOnly => true
  | _ => false

/-- [QA r83-7-2] Where the creditor does not object in time, paragraph (9)
gives the court officer the power to suspend the warrant, but r 83.7(2)
does not name the court officer for that case. -/
theorem paragraph9_not_named_in_paragraph2 :
    officerMaySuspend .noObjectionInTime = true ∧
      officerNamedInParagraph2 .noObjectionInTime = false := ⟨rfl, rfl⟩

/-! ## r 83.8: information about execution -/

/-- r 83.8(1): the enforcement agent or officer must send reasonable
information within 7 days of service of the creditor's or debtor's
notice. -/
abbrev informationInTime (cal : Calendar) (noticeServed sent : Date) : Prop :=
  withinDaysAfter cal 7 noticeServed sent

/-- r 83.8(2): if the information is not sent within the 7 days, the party
who served the notice may apply for an order to comply. `sent` is the day
the information was sent, if it has been; `today` is the day of the
application. -/
def mayApplyForInformationOrder (cal : Calendar) (noticeServed : Date) (sent : Option Date)
    (today : Date) : Bool :=
  match sent with
  | some d => !decide (informationInTime cal noticeServed d) && decide (noticeServed.num + 7 < today.num)
  | none => decide (noticeServed.num + 7 < today.num)

/-! ## r 83.8A: notice of eviction -/

/-- r 83.8A(1), (6): the rule applies to writs and warrants of possession,
but not against trespassers, unless they entered or remained with the
consent of a person then having an immediate right to possession. -/
def evictionNoticeApplies (againstTrespassers consentedEntry : Bool) : Bool :=
  !againstTrespassers || consentedEntry

/-- **r 83.8A(2)(a)**: the notice of eviction must be delivered not less than
14 days before execution (r 83.8A(2)(b): 7 days for a further notice). The
court may dispense with, extend or shorten this (r 83.8A(5)). -/
abbrev evictionNoticeOk (cal : Calendar) (further : Bool) (execution delivered : Date) : Prop :=
  atLeastDaysBefore cal (if further then 7 else 14) execution delivered

/-- Fourteen clear days: delivery no later than the 15th day before
execution. -/
theorem evictionNotice_iff (cal : Calendar) (execution delivered : Date) :
    evictionNoticeOk cal false execution delivered ↔ delivered.num + 15 ≤ execution.num := by
  simp only [evictionNoticeOk, Bool.false_eq_true, ite_false]
  exact atLeastDaysBefore_long cal (by decide) execution delivered

/-- Eviction fixed for Friday 15 January 2027: notice delivered on Thursday
31 December 2026 is in time; on 1 January 2027 it is not. -/
example : evictionNoticeOk Calendar.englandWales false (ofYMD 2027 1 15) (ofYMD 2026 12 31) := by
  decide

example : ¬ evictionNoticeOk Calendar.englandWales false (ofYMD 2027 1 15) (ofYMD 2027 1 1) := by
  decide

/-- r 83.8A(4): how the notice is delivered. -/
inductive DeliveryMethod
  /-- Through the letter box in a sealed transparent envelope. -/
  | letterBox
  /-- Attached to the main door or other part of the land, clearly visible. -/
  | attached
  /-- On stakes in clearly visible places, each copy in a sealed transparent
  envelope. -/
  | stakes
  deriving DecidableEq, Repr

/-- r 83.8A(4): each fallback is available only if the previous method is
not practicable. -/
def DeliveryMethod.permitted (letterBoxPracticable attachPracticable : Bool) :
    DeliveryMethod → Bool
  | .letterBox => true
  | .attached => !letterBoxPracticable
  | .stakes => !letterBoxPracticable && !attachPracticable

/-- r 83.8A(3): addressed to every person against whom the possession order
was made and to "any other occupiers", in the relevant prescribed form.
[QA r83-8a-3-4] justice.gov.uk prints "must each must" in r 83.8A(3) and
(4); legislation.gov.uk "must each". -/
structure EvictionNotice where
  addressedToDefendants : Bool
  addressedToOtherOccupiers : Bool
  prescribedForm : Bool
  deriving DecidableEq, Repr

def EvictionNotice.complies (n : EvictionNotice) : Bool :=
  n.addressedToDefendants && n.addressedToOtherOccupiers && n.prescribedForm

/-- r 83.8A(5): the court's power under sub-paragraph (b) to extend or
shorten the time for delivering a notice may not be used so as to postpone
the date of execution beyond the last date permitted by or under any
enactment. `newExecution` is the execution date that results from the
order (if it changes); `statutoryLast` is the last date an enactment permits
(if any). -/
def timeVariationPermitted (newExecution statutoryLast : Option Date) : Bool :=
  match newExecution, statutoryLast with
  | some e, some l => decide (e.num ≤ l.num)
  | _, _ => true

end Part83
end CPR
