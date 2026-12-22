import CPR.Part12.DefaultJudgment

/-!
# CPR Part 10: acknowledgment of service (rr 10.1, 10.2, 10.4–10.6)

r 10.3 (the period) is in `CPR/Part10/Acknowledgment.lean`; this file covers
the rest of the Part.

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/10>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part10>
(page "Updated: Thursday, 6 April 2023").

| Rule | Subject | Status |
|---|---|---|
| r 10.1 | When an acknowledgment must be filed | formalised ((1) scope and (2) Part 8 modifications are structural) |
| r 10.2 | Consequence of not filing | formalised (linked to `Part12.Claim`) |
| r 10.3 | The period | formalised in `Acknowledgment.lean`; partial: r 10.3(2) out-of-jurisdiction variations omitted |
| r 10.4 | Court to notify the claimant | structural |
| r 10.5 | Contents | formalised |
| r 10.6 | Amendment or withdrawal | formalised |

## Source check

On 14 Dec 2026 <https://www.legislation.gov.uk/uksi/1998/3132/part/10> was
"up to date with all changes known to be in force on or before 14 December
2026" (Part 10 as substituted by S.I. 2022/101, with the r 10.5(1)
cross-reference to r 19.13 substituted by S.I. 2023/105). The page's
"outstanding changes" box listed only the insertion of rr 77.1A(c) and 77.2A
by S.I. 2026/97, which do not affect Part 10. That text and the justice.gov.uk
text have no differences of substance (for this file and for
`Acknowledgment.lean`, r 10.3). The r 10.5(1) and r 10.5(3) points below
are the same on both sites.

## Points in the official text

* r 10.5(1): the "and" follows (b) ("be signed by the defendant or their
  legal representative or litigation friend; and"), and nothing joins (c)
  and (d) [QA r10-5-1]. See `Contents.complete`.
* r 10.5(3) lets a senior officer of a company or corporation "sign the
  statement of truth on its behalf", but r 10.5(1)(b) requires a signature
  and no rule in Part 10 requires a statement of truth [QA r10-5-3]. See
  `corporateStatementOfTruthValid`.
-/

namespace CPR
namespace Part10

open Date Part02 Part07

/-! ## r 10.1: when an acknowledgment of service must be filed -/

/-- r 10.1(2): the procedure the claimant has used. Where it is Part 8, this
Part applies subject to the r 8.3 modifications (not modelled here). -/
inductive ClaimProcedure
  | part7
  | part8
  deriving DecidableEq, Repr

/-- The facts that bear on the r 10.1(3) duty. -/
structure DefendantPosition where
  /-- r 10.1(3)(a): the defendant cannot file a defence within the r 15.4
  period. -/
  unableToDefendInTime : Bool
  /-- r 10.1(3)(b): the defendant wishes to dispute the court's jurisdiction
  (procedure in Part 11). -/
  wishesToDisputeJurisdiction : Bool
  deriving Repr

/-- r 10.1(3): the defendant must file an acknowledgment of service. -/
def DefendantPosition.mustAcknowledge (p : DefendantPosition) : Bool :=
  p.unableToDefendInTime || p.wishesToDisputeJurisdiction

/-- A defendant who wishes to dispute jurisdiction must acknowledge service,
even if able to defend in time (r 10.1(3)(b); see also r 11(2)). -/
theorem disputing_jurisdiction_requires_aos (p : DefendantPosition)
    (h : p.wishesToDisputeJurisdiction = true) : p.mustAcknowledge = true := by
  simp [DefendantPosition.mustAcknowledge, h]

/-- r 10.1(3) imposes no duty on a defendant who can defend in time and does
not dispute jurisdiction: such a defendant may simply file a defence. -/
theorem no_duty_otherwise (p : DefendantPosition)
    (h1 : p.unableToDefendInTime = false) (h2 : p.wishesToDisputeJurisdiction = false) :
    p.mustAcknowledge = false := by
  simp [DefendantPosition.mustAcknowledge, h1, h2]

/-- A defendant unable to defend within 14 days acknowledges service because
doing so lengthens the r 15.4 defence period by 14 days (r 15.4(1)(b)). -/
theorem acknowledging_buys_fourteen_days (cf : Date) (p : Particulars)
    (ext : Part15.Extension) :
    (Part15.deadline cf p true ext).num = (Part15.deadline cf p false ext).num + 14 :=
  Part15.aos_adds_fourteen cf p ext

/-! ## r 10.2: consequence of not filing an acknowledgment of service -/

/-- The defendant's responses to the claim and when (if ever) each was
filed or served. -/
structure Responses where
  aosFiledOn : Option Date
  defenceFiledOn : Option Date
  /-- An admission served or filed in accordance with Part 14. -/
  admissionOn : Option Date
  deriving Repr

/-- Was the step taken "within that period", i.e. on or before the last day? -/
def takenBy (o : Option Date) (lastDay : Date) : Bool := o.any (·.num ≤ lastDay.num)

/-- r 10.2: the conditions on which the claimant "may obtain default judgment
if Part 12 allows it": no acknowledgment within the r 10.3 period, and within
that period neither a defence nor an admission. `lastDay` is the r 10.3
deadline.

r 10.2 is a precondition, not a free-standing right: Part 12 still has to allow
judgment (see `Part12.Claim.mayObtainDefaultJudgment`). -/
abbrev defaultGatewayOpen (r : Responses) (lastDay : Date) : Prop :=
  takenBy r.aosFiledOn lastDay = false ∧ takenBy r.defenceFiledOn lastDay = false
    ∧ takenBy r.admissionOn lastDay = false

/-- A document filed by an earlier day was filed by any later day. -/
theorem filedBy_mono (o : Option Date) {s t : Date} (h : s.num ≤ t.num)
    (hs : Part12.Claim.filedBy o s = true) : Part12.Claim.filedBy o t = true := by
  cases o with
  | none => simp [Part12.Claim.filedBy] at hs
  | some d =>
    simp only [Part12.Claim.filedBy, Option.any_some, decide_eq_true_eq] at *
    omega

/-- r 10.2 and r 12.3(1) agree: whenever Part 12 allows judgment in default
of acknowledgment on day `t`, the defendant did not acknowledge service, or
file a defence, within the r 10.3 period. (Admissions are not recorded in a
`Part12.Claim`; r 12.3(3)(c) deals with the admission-with-time-to-pay case.) -/
theorem default_of_aos_within_r10_2 (c : Part12.Claim) (t : Date)
    (h : c.defaultOfAcknowledgment t) :
    takenBy c.aosFiledOn c.aosDeadline = false ∧ takenBy c.defenceFiledOn c.aosDeadline = false := by
  obtain ⟨ha, hd, hlt⟩ := h
  have hle : c.aosDeadline.num ≤ t.num := Nat.le_of_lt hlt
  constructor
  · cases hx : takenBy c.aosFiledOn c.aosDeadline
    · rfl
    · have := filedBy_mono c.aosFiledOn hle hx
      simp [Part12.Claim.aosBy] at ha; simp_all
  · cases hx : takenBy c.defenceFiledOn c.aosDeadline
    · rfl
    · have := filedBy_mono c.defenceFiledOn hle hx
      simp [Part12.Claim.defenceBy] at hd; simp_all

/-- A defendant who files a defence within the acknowledgment period, even
without acknowledging service, is outside r 10.2. -/
theorem defence_in_time_closes_gateway (r : Responses) (lastDay d : Date)
    (hd : r.defenceFiledOn = some d) (hle : d.num ≤ lastDay.num) :
    ¬ defaultGatewayOpen r lastDay := by
  rintro ⟨-, h, -⟩
  simp [takenBy, hd, hle] at h

/-- The same holds for an admission served within the period (r 10.2(b),
Part 14). -/
theorem admission_in_time_closes_gateway (r : Responses) (lastDay d : Date)
    (hd : r.admissionOn = some d) (hle : d.num ≤ lastDay.num) :
    ¬ defaultGatewayOpen r lastDay := by
  rintro ⟨-, -, h⟩
  simp [takenBy, hd, hle] at h

/-! ## r 10.4: notice to the claimant -/

/-- r 10.4: on receipt of an acknowledgment of service the court must notify
the claimant in writing. Structural: only the duty is recorded. -/
structure CourtNotice where
  aosReceived : Bool
  claimantNotifiedInWriting : Bool
  deriving Repr

/-- r 10.4: the court has complied with its duty. -/
def CourtNotice.compliant (n : CourtNotice) : Bool :=
  !n.aosReceived || n.claimantNotifiedInWriting

/-! ## r 10.5: contents of the acknowledgment of service -/

/-- The kind of defendant, for the signing rules in r 10.5(3)–(6). -/
inductive DefendantKind
  | individual
  /-- r 10.5(6): a child or protected party. -/
  | childOrProtectedParty
  /-- r 10.5(4)(a): a registered company or corporation. -/
  | registeredCompany
  /-- r 10.5(4)(b): a corporation which is not a registered company. -/
  | otherCorporation
  /-- r 10.5(5). -/
  | partnership
  deriving DecidableEq, Repr

/-- Who signed the acknowledgment. -/
inductive Signatory
  | defendant
  | legalRepresentative
  | litigationFriend
  /-- r 10.5(5)(b): one of the partners at the time the cause of action
  accrued. -/
  | partner
  /-- r 10.5(5)(b): a person authorised by such a partner. -/
  | authorisedByPartner
  deriving DecidableEq, Repr

/-- r 10.5(1)(b), (5)(b) and (6): is the signatory permitted? `courtOrdered`
is an order under r 10.5(6) ("unless the court otherwise orders").

Modelling choice: a partnership "defendant" signs through a partner or a
person authorised by a partner (r 10.5(5)(b)), and may also sign through its
legal representative (r 10.5(1)(b)). A child or protected party may sign only
by litigation friend or legal representative, unless the court orders
otherwise, in which case any r 10.5(1)(b) signatory is allowed. -/
def validSignatory (k : DefendantKind) (s : Signatory) (courtOrdered : Bool) : Bool :=
  match k, s with
  | .childOrProtectedParty, .defendant => courtOrdered
  | .partnership, .partner => true
  | .partnership, .authorisedByPartner => true
  | .partnership, .legalRepresentative => true
  | .partnership, .litigationFriend => false
  | .partnership, .defendant => false
  | _, .partner => false
  | _, .authorisedByPartner => false
  | _, _ => true

/-- r 10.5(6): without an order, a child or protected party cannot sign
personally. -/
theorem child_cannot_sign_personally :
    validSignatory .childOrProtectedParty .defendant false = false := rfl

/-- r 10.5(1)(a)–(d): the contents requirements. -/
structure Contents where
  /-- (a) on the relevant form. -/
  onRelevantForm : Bool
  /-- (b) signed by a permitted person (`validSignatory`). -/
  properlySigned : Bool
  /-- (c) includes the defendant's address for service (r 6.23). -/
  addressForService : Bool
  /-- (d) sets out the defendant's full name. -/
  fullName : Bool
  /-- (d) the claim form misnamed the defendant. -/
  misnamedInClaimForm : Bool
  /-- (d) the correct name is followed by "described as" and the incorrect
  name. -/
  describedAsIncorrectName : Bool
  deriving Repr

/-- r 10.5(1): is the acknowledgment complete?

[QA r10-5-1] legislation.gov.uk prints "(b) be signed by the defendant or
their legal representative or litigation friend; and (c) include the
defendant’s address for service; (d) set out the defendant’s name in full."
The "and" sits after (b), not after (c). All four requirements are plainly
cumulative, and the model requires all four. -/
def Contents.complete (c : Contents) : Bool :=
  c.onRelevantForm && c.properlySigned && c.addressForService && c.fullName
    && (!c.misnamedInClaimForm || c.describedAsIncorrectName)

/-- An acknowledgment with no address for service is never complete. -/
theorem no_address_incomplete (c : Contents) (h : c.addressForService = false) :
    c.complete = false := by
  simp [Contents.complete, h]

/-- r 10.5(2): the number of acknowledgments required from `n` defendants
(`n ≥ 1`) acknowledging through the same legal representative at the same
time is one; otherwise each defendant files its own. -/
def acknowledgmentsRequired (n : Nat) (sameRepSameTime : Bool) : Nat :=
  if sameRepSameTime then min n 1 else n

theorem joint_acknowledgment_one (n : Nat) (h : 1 ≤ n) :
    acknowledgmentsRequired n true = 1 := by
  simp [acknowledgmentsRequired]; omega

/-- r 10.5(4): office-holders who may hold a "senior position". -/
inductive Office
  | director | treasurer | secretary | chiefExecutive | manager | otherOfficer
  | mayor | chairman | president | townClerk | similarOfficer
  | employee
  deriving DecidableEq, Repr

/-- r 10.5(4): whether the office is a senior position in a corporate
defendant of the given kind. The r 10.5(4)(b) offices count only for a
corporation that is not a registered company. -/
def seniorPosition : DefendantKind → Office → Bool
  | .registeredCompany, o =>
      [Office.director, .treasurer, .secretary, .chiefExecutive, .manager, .otherOfficer].contains o
  | .otherCorporation, o => o != .employee
  | _, _ => false

/-- r 10.5(3): a person holding a senior position may sign the statement of
truth for a corporate defendant but must state the position held.

[QA r10-5-3] r 10.5(3) reads "a person holding a senior position in the
company or corporation may sign the statement of truth on its behalf".
r 10.5(1)(b) requires an acknowledgment of service to "be signed by the
defendant or their legal representative or litigation friend" and Part 10
does not require a statement of truth. r 22.1(1)(c) requires one only for
"an acknowledgement of service in a claim using the Part 8 procedure".
r 10.5(5)(b), for a partnership, says "the acknowledgment of service may be
signed by" a partner. justice.gov.uk has the same words.

Modelling choice: this function gives who may sign for a company or other
corporation, whether the signature is on the acknowledgment (r 10.5(1)(b))
or on a statement of truth in it. -/
def corporateStatementOfTruthValid (k : DefendantKind) (o : Office) (positionStated : Bool) :
    Bool :=
  seniorPosition k o && positionStated

/-- A mayor is a senior officer of a non-company corporation but not of a
registered company (r 10.5(4)(a)–(b)). -/
example : seniorPosition .otherCorporation .mayor = true := rfl
example : seniorPosition .registeredCompany .mayor = false := rfl

/-- r 10.5(5)(a): a partnership acknowledges in the partnership name, on
behalf of all persons who were partners when the cause of action accrued. -/
structure PartnershipAcknowledgment where
  inPartnershipName : Bool
  onBehalfOfPartnersAtAccrual : Bool
  deriving Repr

def PartnershipAcknowledgment.valid (p : PartnershipAcknowledgment) : Bool :=
  p.inPartnershipName && p.onBehalfOfPartnersAtAccrual

/-! ## r 10.6: amendment or withdrawal -/

/-- An application under r 10.6 for permission to amend or withdraw. -/
structure AmendmentApplication where
  /-- r 10.6(2): made in accordance with Part 23. -/
  part23 : Bool
  /-- r 10.6(2): supported by evidence. -/
  supportedByEvidence : Bool
  deriving Repr

def AmendmentApplication.proper (a : AmendmentApplication) : Bool :=
  a.part23 && a.supportedByEvidence

/-- r 10.6(1): an acknowledgment may be amended or withdrawn only with the
court's permission. `permission` is `some true` if granted on an application,
`some false` if refused, `none` if no application. -/
abbrev mayAmendOrWithdraw (permission : Option Bool) : Prop := permission = some true

/-- Whether the court has power to grant permission on the application: it
must be a proper r 10.6(2) application. Whether to grant it is a matter of
discretion, not modelled. -/
abbrev AmendmentApplication.courtMayGrant (a : AmendmentApplication) : Prop :=
  a.proper = true

theorem no_withdrawal_without_permission : ¬ mayAmendOrWithdraw none := by decide

theorem unevidenced_application_fails (a : AmendmentApplication)
    (h : a.supportedByEvidence = false) : ¬ a.courtMayGrant := by
  simp [AmendmentApplication.courtMayGrant, AmendmentApplication.proper, h]

/-! ## Examples -/

/-- Where a claim form with particulars is deemed served on Thursday 6 March
2025, the acknowledgment period ends on 20 March. A defence filed on 18 March
means the r 10.2 conditions are not met; if the defendant does nothing, they
are met. -/
example : deadline (ofYMD 2025 3 6) .withClaimForm = ofYMD 2025 3 20 := by decide
example : defaultGatewayOpen ⟨none, none, none⟩ (ofYMD 2025 3 20) := by decide
example : ¬ defaultGatewayOpen ⟨none, some (ofYMD 2025 3 18), none⟩ (ofYMD 2025 3 20) := by
  decide
/-- An acknowledgment filed late (21 March) does not prevent the r 10.2
conditions being met. -/
example : defaultGatewayOpen ⟨some (ofYMD 2025 3 21), none, none⟩ (ofYMD 2025 3 20) := by
  decide

end Part10
end CPR
