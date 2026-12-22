import CPR.Part02.Time
import CPR.Part70.Main
import CPR.Part71.Main
import CPR.Part72.Main

/-!
# Practice Direction 70A: Enforcement of Judgments and Orders

Supplements CPR Parts 70, 71, 72, 73 and 89.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part70/pd_part70>,
page "Updated: Thursday, 10 August 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026),
through `CPR/Part70/Main.lean`, `CPR/Part71/Main.lean` and
`CPR/Part72/Main.lean`.

| Para        | Subject                                                     | Status |
|-------------|-------------------------------------------------------------|--------|
| A1.1        | "Writ of control" and "writ of execution"                   | formalised |
| 1.1–1.3     | Methods of enforcing money judgments; other orders          | formalised (in `Part70.Method`, `Part70.FurtherOrder`; 1.3 structural) |
| 2.1–2.4     | Enforcement in the County Court; transfer                   | formalised (2.2 omitted in the text) |
| 3.1–3.2     | High Court judgment enforced in the County Court            | formalised |
| 4.1–4.4     | Decisions of other bodies and compromises (r 70.5)          | formalised |
| 5.1–5.2     | Registration in the High Court (r 70.5(8))                  | formalised |
| 6           | Interest on judgment debts                                  | formalised |
| 6A.1–6A.4   | Enforcement against a partnership and its members           | formalised |
| 7.1–7.2     | Payment after enforcement proceedings issue                 | formalised |
| 8.1         | Scope of Section II (Civil National Business Centre)        | structural |
| 9.1         | Applications under Parts 71 and 72: where to file           | formalised (linked to rr 71.2(2)(b)(ii), 72.3(1)(b)(ii)) |
| 10.1–10.2   | Omitted in the text                                         | omitted |
| 11.1        | Transfer to the hearing centre where filed                  | formalised |

Counts: 11 formalised, 0 partial, 1 structural, 1 omitted (rows of the
table; para 2.2 is also marked "Omitted" in the text).

## Source check

The rules cited (rr 70.2, 70.3, 70.5(2A), (3) and (8), 71.2(2)(b)(ii),
72.3(1)(b)(ii)) exist on legislation.gov.uk and say what the practice
direction attributes to them. Rules 71.2(2)(b)(ii) and 72.3(1)(b)(ii) refer
to "section 2 of Practice Direction 70", which is Section II of this
practice direction ([QA r71-2-2-b-ii], [QA r72-3-1-b-ii]). Points in the
text:

* [QA pd70a-para2-1] Para 2.1 reads "may be made an any County Court hearing
  centre" (`countyCourtVenueOk`).
* [QA pd70a-contents] The contents table names para 9.1 "Applications under
  Parts 71, 72 and 73"; the heading over para 9.1 reads "Applications under
  Parts 71 and 72", and para 9.1 cites only rr 71.2(2)(b)(ii) and
  72.3(1)(b)(ii). A County Court charging order application goes to the Civil
  National Business Centre under r 73.3(2) (`section2Venue`).
* [QA pd70a-page-link] Above the line "This Practice Direction supplements
  Parts 70, 71, 72, 73 and 89." the page prints a link whose only text is
  "part70#id4541512". It is not part of the practice direction.

The 7 days of para 4.4 are longer than 5 days, so every day counts
(r 2.8(1)(b), (4)). Filing the certificate is an act done at the court
office, so r 2.8(5) applies where the 7th day is a day on which the office
is closed.
-/

namespace CPR
namespace PD70A

open Date Part02 Calendar

/-! ## Para A1.1: definitions -/

/-- Para A1.1: the writs relevant to the definitions. -/
inductive Writ
  | possession
  | delivery
  | sequestration
  | fieriFaciasDeBonisEcclesiasticis
  /-- A further writ in aid of one of the writs above. -/
  | inAid
  /-- A writ of control (s 62(4) Tribunals, Courts and Enforcement Act
  2007). -/
  | control
  deriving DecidableEq, Repr

/-- Para A1.1(2): a "writ of execution" includes the four listed writs and
writs in aid of them, but not a writ of control. -/
def Writ.isWritOfExecution : Writ → Bool
  | .control => false
  | _ => true

theorem control_not_execution : Writ.control.isWritOfExecution = false := rfl

/-! ## Paras 1.1–1.3: methods of enforcement

Para 1.1 is modelled in `CPR/Part70/Main.lean` as `Part70.Method`, because
r 70.2(1) refers to it, and para 1.2 as `Part70.FurtherOrder`. -/

/-- Para 1.1 lists five methods. -/
theorem five_methods : Part70.Method.all.length = 5 := rfl

/-- Para 1.1(4): attachment of earnings is a County Court method (Part 89). -/
theorem attachment_county_court_only :
    Part70.Method.attachmentOfEarnings.availableIn .highCourt = false ∧
      Part70.Method.attachmentOfEarnings.parts = [89] := ⟨rfl, rfl⟩

/-- Para 1.2(1): an order in contempt proceedings may be made only if the
debtor is found in contempt. -/
theorem contempt_needs_finding (c : Part70.Court) :
    Part70.FurtherOrder.contempt.mayBeMade c false = false := rfl

/-- Para 1.3: things that may affect enforcement. -/
inductive Affecting
  /-- (1) the enactments relating to insolvency. -/
  | insolvency
  /-- (2) County Court administration orders. -/
  | administrationOrder
  deriving DecidableEq, Repr

/-! ## Paras 2.1–2.4: proceedings in the County Court -/

/-- Para 2.1: an application to enforce a judgment in the County Court may be
made at any County Court hearing centre unless an enactment, rule or
practice direction provides otherwise.

[QA pd70a-para2-1] The paragraph reads "made an any County Court hearing
centre"; "at" is meant. -/
def countyCourtVenueOk (isHearingCentre otherwiseProvided : Bool) : Bool :=
  isHearingCentre && !otherwiseProvided

/-- Paras 2.3–2.4: after a transfer the court notifies all parties, and the
parties take further steps in the transferee court unless a rule or practice
direction provides otherwise. -/
structure Transfer where
  /-- 2.3: the court has notified every party. -/
  allPartiesNotified : Bool
  /-- 2.4: the step is taken in the transferee court. -/
  stepInTransfereeCourt : Bool
  /-- 2.4: a rule or practice direction provides otherwise. -/
  otherwiseProvided : Bool
  deriving DecidableEq, Repr

def Transfer.stepProperlyTaken (t : Transfer) : Bool :=
  t.stepInTransfereeCourt || t.otherwiseProvided

/-! ## Para 3: High Court judgment enforced in the County Court -/

/-- Para 3.1: the documents filed in the County Court with the application
notice or request for enforcement. -/
structure TransferredDocs where
  /-- (1) a copy of the judgment or order. -/
  judgmentCopy : Bool
  /-- (2) a certificate verifying the amount due. -/
  amountCertificate : Bool
  /-- (3) whether a writ of execution or of control was issued in the High
  Court. -/
  highCourtWritIssued : Bool
  /-- (3) a copy of the relevant enforcement officer's return to the writ. -/
  officerReturn : Bool
  /-- (4) a copy of the order transferring the proceedings. -/
  transferOrder : Bool
  deriving DecidableEq, Repr

def TransferredDocs.complete (d : TransferredDocs) : Bool :=
  d.judgmentCopy && d.amountCertificate && (!d.highCourtWritIssued || d.officerReturn)
    && d.transferOrder

/-- Para 3.1 supplies the filing requirements for the r 70.3(1) route: they
apply only where a High Court judgment is enforced in the County Court and
r 83.17 does not displace the transfer requirement. -/
abbrev para3_1Applies (madeIn enforceIn : Part70.Court) (r83_17 : Bool) : Prop :=
  Part70.mustApplyToHighCourtForTransfer madeIn enforceIn r83_17 = true

theorem para3_1_not_for_county_court_judgments (e : Part70.Court) (b : Bool) :
    ¬ para3_1Applies .countyCourt e b := by
  simp [para3_1Applies, Part70.mustApplyToHighCourtForTransfer]

/-- Para 3.2(2): the relevant enforcement officer for a writ directed to the
listed officers (identified by number), with the officer to whom it is
allocated where there are two or more. -/
def relevantOfficer (directedTo : List Nat) (allocatedTo : Option Nat) : Option Nat :=
  match directedTo with
  | [o] => some o
  | _ :: _ :: _ => allocatedTo
  | [] => none

example : relevantOfficer [7] none = some 7 := rfl
example : relevantOfficer [7, 9] (some 9) = some 9 := rfl

/-! ## Para 4: decisions of other bodies and compromises (r 70.5) -/

/-- Paras 4.1(a), 4.1A and 4.2: the practice forms. -/
inductive Form
  /-- N322B: the information for a direct application (r 70.5(2A)). -/
  | n322B
  /-- N471: an employment tribunal decision enforced by writ of control. -/
  | n471
  /-- N471A: a compromise sum under s 19A(3) Employment Tribunals Act 1996
  enforced by writ of control. -/
  | n471A
  /-- N322A: an application for an order under r 70.5(3). -/
  | n322A
  deriving DecidableEq, Repr

/-- Para 4.1A(1)(a): what is enforced. -/
inductive Subject
  /-- (i) a decision of an employment tribunal in England and Wales. -/
  | employmentTribunalDecision
  /-- (ii) a compromise sum under s 19A(3) Employment Tribunals Act 1996. -/
  | acasCompromiseSum
  /-- Any other decision or compromise. -/
  | other
  deriving DecidableEq, Repr

/-- Paras 4.1(a), 4.1A(2), 4.2: the form for each r 70.5 procedure. -/
def formFor (proc : Part70.Procedure) (s : Subject) (writOfControl : Bool) : Option Form :=
  match proc with
  | .applyForMethod =>
    match s, writOfControl with
    | .employmentTribunalDecision, true => some .n471
    | .acasCompromiseSum, true => some .n471A
    | _, _ => some .n322B
  | .applyForOrder => some .n322A
  | .applyForRegistration => none

example : formFor .applyForMethod .employmentTribunalDecision true = some .n471 := rfl
example : formFor .applyForMethod .employmentTribunalDecision false = some .n322B := rfl

/-- Para 4.1(b)–(e): the information for a direct application under
r 70.5(2A). -/
structure DirectInformation where
  /-- (b) the statutory provision relied on. -/
  statutoryProvision : Bool
  /-- (c) name and address of the person against whom enforcement is
  sought. -/
  nameAndAddress : Bool
  /-- (d) whether the decision or compromise requires payment of money. -/
  moneyPayable : Bool
  /-- (d) the amount unpaid. -/
  amountUnpaid : Bool
  /-- (e) whether a sum is recovered under a compromise. -/
  compromiseSum : Bool
  /-- (e) confirmation that the compromise is not a conditional compromise. -/
  notConditionalConfirmed : Bool
  deriving DecidableEq, Repr

def DirectInformation.complete (i : DirectInformation) : Bool :=
  i.statutoryProvision && i.nameAndAddress && (!i.moneyPayable || i.amountUnpaid)
    && (!i.compromiseSum || i.notConditionalConfirmed)

/-- Para 4.3: the contents of an application notice under r 70.5(3). -/
structure OrderNotice where
  /-- (a) name and address of the respondent. -/
  nameAndAddress : Bool
  /-- (b) how much remains unpaid or what obligation remains. -/
  outstanding : Bool
  /-- (c) for a conditional compromise, what the applicant had to do and has
  done besides discontinuing or not starting proceedings. -/
  conditionalDetails : Bool
  deriving DecidableEq, Repr

def OrderNotice.complete (m : Part70.OtherBodyMatter) (n : OrderNotice) : Bool :=
  n.nameAndAddress && n.outstanding && (!m.isConditionalCompromise || n.conditionalDetails)

/-- Para 4.4: where the application concerns a conditional compromise and the
applicant serves the notice, the certificate of service is filed within 7
days of service. This counts days only; r 2.8(5) is applied separately
through `Part02.inTimeAtCourtOffice`. -/
abbrev certificateInTime (cal : Calendar) (served filed : Date) : Prop :=
  withinDaysAfter cal 7 served filed

/-- Para 4.4 applies only to a conditional compromise served by the
applicant; r 70.5(4A) makes such an application one on notice. -/
def para4_4Applies (m : Part70.OtherBodyMatter) (servedByApplicant : Bool) : Bool :=
  m.isConditionalCompromise && servedByApplicant

theorem para4_4_only_on_notice (m : Part70.OtherBodyMatter) (b : Bool)
    (h : para4_4Applies m b = true) : m.mayBeWithoutNotice = false := by
  simp only [para4_4Applies, Bool.and_eq_true] at h
  simp [Part70.OtherBodyMatter.mayBeWithoutNotice, h.1]

theorem certificateInTime_iff (cal : Calendar) (s f : Date) :
    certificateInTime cal s f ↔ s.num ≤ f.num ∧ f.num ≤ s.num + 7 :=
  withinDaysAfter_long cal (by decide) s f

/-! ## Para 5: registration in the High Court (r 70.5(8)) -/

/-- Paras 5.1–5.2: an application to the High Court to register a decision. -/
structure Registration where
  /-- 5.1: made in writing to the head clerk of the Action Department at the
  Royal Courts of Justice. -/
  inWritingToActionDepartment : Bool
  /-- 5.2(1) the statutory provision. -/
  statutoryProvision : Bool
  /-- 5.2(2) name and address of the person against whom enforcement is
  sought. -/
  nameAndAddress : Bool
  moneyPayable : Bool
  /-- 5.2(3) the amount unpaid. -/
  amountUnpaid : Bool
  deriving DecidableEq, Repr

def Registration.complete (r : Registration) : Bool :=
  r.inWritingToActionDepartment && r.statutoryProvision && r.nameAndAddress
    && (!r.moneyPayable || r.amountUnpaid)

/-! ## Para 6: interest on judgment debts -/

/-- Para 6: the details of interest claimed in an application or request to
issue enforcement proceedings. -/
structure InterestClaim where
  /-- (1) the amount of interest and the sum on which it is claimed. -/
  amountAndBase : Bool
  /-- (2) the dates from and to which interest has accrued. -/
  dates : Bool
  /-- (3) the rates applied; where there is more than one, each rate with its
  dates. -/
  rates : List (Nat × Date)
  deriving DecidableEq, Repr

def InterestClaim.complete (i : InterestClaim) : Bool :=
  i.amountAndBase && i.dates && !i.rates.isEmpty

/-! ## Para 6A: partnerships -/

/-- The facts about a person against whom a judgment against a partnership is
to be enforced. -/
structure Member where
  limitedPartner : Bool
  /-- Ordinarily resident outside the jurisdiction when the claim form was
  issued. -/
  residentOutside : Bool
  /-- 6A.2(1), 6A.3(1): acknowledged service as a partner. -/
  acknowledgedAsPartner : Bool
  /-- 6A.2(2): served as a partner and failed to acknowledge service. -/
  servedNoAcknowledgment : Bool
  /-- 6A.2(3): admitted in a statement of case being a partner at a material
  time. -/
  admitted : Bool
  /-- 6A.2(4): found by the court to have been a partner at a material time. -/
  foundByCourt : Bool
  /-- 6A.3(2): served within the jurisdiction as a partner. -/
  servedWithin : Bool
  /-- 6A.3(3): served out of the jurisdiction as a partner with permission
  under Section IV of Part 6. -/
  servedOutWithPermission : Bool
  deriving DecidableEq, Repr

/-- Paras 6A.2–6A.3: the judgment may be enforced against the member without
the permission required by para 6A.4.

Modelling choice: para 6A.3 is worded as a restriction, but para 6A.4
treats the circumstances "set out in" 6A.3 as ones in which no permission is
needed. A limited partner, or a member resident abroad, is therefore within
para 6A.3 if one of its three conditions holds; any other member is within
para 6A.2. -/
def Member.enforceableWithoutPermission (m : Member) : Bool :=
  if m.limitedPartner || m.residentOutside then
    m.acknowledgedAsPartner || m.servedWithin || m.servedOutWithPermission
  else
    m.acknowledgedAsPartner || m.servedNoAcknowledgment || m.admitted || m.foundByCourt

/-- Para 6A.4: otherwise the creditor must apply for permission. -/
def Member.permissionNeeded (m : Member) : Bool := !m.enforceableWithoutPermission

/-- A limited partner whom the court found to be a partner, but who was never
served as a partner and did not acknowledge service, can be reached only
with permission. -/
theorem limited_partner_finding_not_enough :
    (Member.mk true false false false false true false false).permissionNeeded = true := rfl

/-- A general partner resident here who admitted being a partner is within
para 6A.2(3). -/
theorem admitted_partner :
    (Member.mk false false false false true false false false).permissionNeeded = false := rfl

/-- Para 6A.1: partnership property within the jurisdiction is always
available. -/
def partnershipPropertyAvailable (withinJurisdiction : Bool) : Bool := withinJurisdiction

/-! ## Para 7: payment after issue -/

/-- Para 7: whom the creditor must notify immediately in writing. -/
inductive Notify
  /-- 7.1: the court. -/
  | court
  /-- 7.2: the relevant enforcement officer. -/
  | enforcementOfficer
  deriving DecidableEq, Repr

/-- Paras 7.1–7.2: the duty to notify on payment of all or part of the
judgment debt. `beforeCompletion` is 7.1(2): before any writ or warrant is
executed or, in any other case, before the hearing date. -/
def mustNotify (paidAfterIssue beforeCompletion appliedForHighCourtWrit : Bool) :
    Option Notify :=
  if appliedForHighCourtWrit && paidAfterIssue then some .enforcementOfficer
  else if paidAfterIssue && beforeCompletion then some .court
  else none

/-- Para 7.2 displaces para 7.1: after an application for a High Court writ of
execution or control, the court is never the person notified. -/
theorem writ_payments_go_to_officer (b : Bool) :
    mustNotify true b true = some .enforcementOfficer := rfl

/-! ## Section II: the Civil National Business Centre -/

/-- Para 9.1: where an application under r 71.2(2)(b)(ii) or r 72.3(1)(b)(ii)
is filed. -/
inductive Venue
  | makingCourt
  | transfereeCourt
  /-- The County Court hearing centre for the district in which the judgment
  debtor resides or carries on business. -/
  | debtorDistrictCentre
  deriving DecidableEq, Repr

/-- Para 9.1 applied to the r 71.2(2)(b) issuing rule.

[QA pd70a-contents] The contents table adds Part 73 to this heading; the
paragraph covers Parts 71 and 72 only. -/
def section2Venue : Part71.IssueCourt → Venue
  | .makingCourt => .makingCourt
  | .transfereeCourt => .transfereeCourt
  | .perPD70Section2 => .debtorDistrictCentre

/-- The same for r 72.3(1)(b). -/
def section2Venue72 : Part72.IssueCourt → Venue
  | .makingCourt => .makingCourt
  | .transfereeCourt => .transfereeCourt
  | .perPD70Section2 => .debtorDistrictCentre

/-- A judgment of the Civil National Business Centre that has not been
transferred: an application for an order to obtain information, or for a
third party debt order, is filed at the debtor's local hearing centre. -/
theorem cnbc_judgment_goes_local :
    section2Venue (Part71.issueCourt false true) = .debtorDistrictCentre ∧
      section2Venue72 (Part72.issueCourt false true) = .debtorDistrictCentre := ⟨rfl, rfl⟩

/-- Transfer takes priority over para 9.1 in both Parts. -/
theorem transfer_first (c : Bool) :
    section2Venue (Part71.issueCourt true c) = .transfereeCourt ∧
      section2Venue72 (Part72.issueCourt true c) = .transfereeCourt := by
  cases c <;> exact ⟨rfl, rfl⟩

/-- Para 11.1: the court transfers the proceedings to the hearing centre where
the application was filed, unless satisfied that the application does not
comply with the Rules; a court officer then informs the Centre. -/
def transferToFilingCentre (satisfiedNonCompliant : Bool) : Bool := !satisfiedNonCompliant

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- Para 4.4: notice of an application about a conditional compromise served
on Monday 21 December 2026. The 7 days end on Monday 28 December 2026 (a
bank holiday counts in a 7-day period), and Tuesday 29 December is outside
them. -/
example : certificateInTime ew (ymd 2026 12 21) (ymd 2026 12 28) := by decide
example : ¬ certificateInTime ew (ymd 2026 12 21) (ymd 2026 12 29) := by decide
example : (ymd 2026 12 21).weekday = .monday ∧ (ymd 2026 12 28).weekday = .monday ∧
    ew.isBankHoliday (ymd 2026 12 28) = true := by decide

/-- r 2.8(5): the court office is closed on the bank holiday, so a
certificate filed on Tuesday 29 December 2026, the next day on which the
office is open, is in time. One filed on Wednesday 30 December is not. The
office is taken to be open on business days. -/
example : inTimeAtCourtOffice ew.isBusinessDay (ymd 2026 12 28) (ymd 2026 12 29) := by decide
example : ¬ inTimeAtCourtOffice ew.isBusinessDay (ymd 2026 12 28) (ymd 2026 12 30) := by decide

end PD70A
end CPR
