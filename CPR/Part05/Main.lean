import CPR.Basic.Date
import CPR.Part02.Interpretation

/-!
# CPR Part 5: court documents

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/5>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part05>,
page "Updated: Thursday, 6 July 2023".

| Rule | Title | Status |
|---|---|---|
| 5.1 | Scope of this Part | structural (describes the Part) |
| 5.2 | Preparation of documents | formalised (r 5.2(1)(b)(i)–(ii) are printed as revoked/omitted; only CCR Ord 28 r 11(1) remains) |
| 5.3 | Signature of documents by mechanical means | formalised |
| 5.4 | Register of claims | formalised (whether a register is kept is the court's choice: an input) |
| 5.4A | Supply of documents to Attorney-General | formalised |
| 5.4B | Supply of documents to a party | formalised: the PD 5A para 4.2A list is an input flag here, which `PD05A.PartyDocument.listed` in `CPR/PD/PD05A.lean` computes |
| 5.4C | Supply of documents to a non-party | formalised: (1) documents obtainable as of right, (1A) pre-2 October 2006 statements of case, (2) permission route, (3) timing conditions with dates, (4)–(6) restriction orders and permission to lift them; the pre-2006 regime that (1A) revives is in PD 5A para 4A, which is modelled in `CPR/PD/PD05A.lean` |
| 5.4D | Supply of documents – general | formalised: fee, application notice or written request, without-notice applications, disapplication |
| 5.5 | Filing and sending documents | structural (enables practice directions) |
| 5.6 | Documents in the Welsh language | formalised |

The statements of case are those of r 2.3(1), from
`CPR.Part02.Interpretation`.

## Source check

On 14 Dec 2026 <https://www.legislation.gov.uk/uksi/1998/3132/part/5> was
"up to date with all changes known to be in force on or before 14 December
2026"; the only outstanding changes it listed were rr 77.1A(c) and 77.2A,
S.I. 2026/97. That text and the justice.gov.uk page have no differences of
substance. The differences of wording are these:
* r 5.4A(1): legislation.gov.uk prints "section 42 of the Supreme Court Act
  1981"; the justice.gov.uk page has "Senior Courts Act 1981", which is
  right. Constitutional Reform Act 2005 Sch 11 para 1(2), read with
  s 140(1)(c), substituted "Senior Courts Act 1981" for those words in any
  enactment, including subordinate legislation, from 1 Oct 2009, and
  legislation.gov.uk has not applied the change [QA r5-4a-1]. The
  provision is the same either way.
* r 5.5: words in (1)(a) ("the use of an electronic filing and case
  management system") substituted and new (2)(d) inserted by S.I. 2025/893
  (1 Oct 2025); both sources agree in substance and `ElectronicFilingPD`
  models (2)(d). S.I. 2025/893 omitted the "and" after (2)(b) and
  inserted none, so the list has no "and" before (d) [QA r5-5-2]; the
  justice.gov.uk page adds one after (c) [QA b3-part5].
* r 5.4C(3)(b): "(i)" and "(ii)" are not joined by "or"
  [QA r5-4c-3-b]; see `NonPartyRequest.conditionWithPermission`.
* Cosmetic differences on the justice.gov.uk page: "This part" for "This
  Part" (r 5.1); omitted paragraphs shown as "Revoked" or "omitted"; r
  5.4C(1B) not shown as omitted [QA b3-part5].
-/

namespace CPR
namespace Part05

open Part02

/-! ## r 5.1: scope

Part 5 contains general provisions about (a) documents used in court
proceedings and (b) the obligations of a court officer in relation to them.
It has no content to model. -/

/-! ## r 5.2: preparation of documents -/

/-- A document which, under the Rules, is to be prepared by the court. -/
structure CourtDocument where
  /-- r 5.2(1)(a): a court officer has directed otherwise. -/
  officerDirectsOtherwise : Bool
  /-- r 5.2(1)(b)(iii): a warrant of committal to which CCR Order 28,
  r 11(1) applies. -/
  warrantOfCommittalCCR28 : Bool
  deriving DecidableEq, Repr

/-- r 5.2(1): the party whose document it is may prepare it, unless (a) a
court officer directs otherwise or (b) CCR Order 28 r 11(1) applies. -/
abbrev CourtDocument.partyMayPrepare (d : CourtDocument) : Prop :=
  d.officerDirectsOtherwise = false ∧ d.warrantOfCommittalCCR28 = false

/-- A document tendered to a court officer. -/
structure Tendered where
  illegible : Bool
  notDulyAuthorised : Bool
  /-- "unsatisfactory for some other similar reason". -/
  otherwiseUnsatisfactory : Bool
  deriving DecidableEq, Repr

/-- r 5.2(2): nothing in r 5.2 requires a court officer to accept such a
document; the officer may refuse it. -/
abbrev Tendered.officerMayRefuse (t : Tendered) : Prop :=
  t.illegible = true ∨ t.notDulyAuthorised = true ∨ t.otherwiseUnsatisfactory = true

/-! ## r 5.3: signatures -/

/-- How a document is signed. -/
inductive SignatureMethod
  | handwritten
  /-- Printed by computer. -/
  | computerPrinted
  /-- Printed by other mechanical means. -/
  | otherMechanical
  deriving DecidableEq, Repr

/-- r 5.3: a requirement that a document be signed is satisfied by a
signature printed by computer or other mechanical means.

Modelling choice: other electronic signatures (e.g. typed names in emails)
are not separately modelled. -/
def SignatureMethod.satisfiesRequirement : SignatureMethod → Bool
  | _ => true

/-! ## r 5.4: register of claims -/

/-- r 5.4(2): any person who pays the prescribed fee may, during office
hours, search any available register of claims. (r 5.4(1): whether a court
keeps a register is a matter for it.) -/
abbrev maySearchRegister (registerKept feePaid duringOfficeHours : Bool) : Prop :=
  registerKept = true ∧ feePaid = true ∧ duringOfficeHours = true

/-! ## Documents on the court file -/

/-- A document in the records of the court, classified as rr 5.4B–5.4C
require. -/
inductive FileDocument
  | statementOfCase (s : StatementOfCase)
  /-- A document filed with or attached to the statement of case, or
  intended by the party whose statement it is to be served with it
  (r 5.4C(1)(a)). -/
  | attachment (s : StatementOfCase)
  /-- A judgment or order; `inPublic` says whether given or made in public
  (whether at a hearing or without one) (r 5.4C(1)(b)). -/
  | judgmentOrOrder (inPublic : Bool)
  /-- Any other document filed by a party. -/
  | otherFiledByParty
  /-- A communication between the court and a party or another person. -/
  | communication
  deriving DecidableEq, Repr

namespace FileDocument

def isStatementOfCase : FileDocument → Bool
  | statementOfCase _ => true
  | _ => false

/-- r 5.4C(1): documents a non-party may obtain under the general rule. -/
def generalRule : FileDocument → Bool
  | statementOfCase _ | judgmentOrOrder true => true
  | _ => false

/-- rr 5.4B(2), 5.4C(2): "any other document filed by a party, or
communication between the court and a party or another person".

Modelling choice: a judgment or order not made in public is neither filed by
a party nor a communication, so no rule in Part 5 gives a route to it (any
access is under the court's inherent jurisdiction, outside this model). -/
def filedByPartyOrCommunication : FileDocument → Bool
  | statementOfCase _ | attachment _ | otherFiledByParty | communication => true
  | judgmentOrOrder _ => false

end FileDocument

/-! ## r 5.4A: the Attorney-General -/

/-- The two statutory powers to restrict vexatious proceedings. -/
inductive VexatiousPower
  /-- s 42 Senior Courts Act 1981.

  [QA r5-4a-1] legislation.gov.uk prints r 5.4A(1) with the former name,
  "an application under section 42 of the Supreme Court Act 1981", but
  Constitutional Reform Act 2005 Sch 11 para 1(2) (with s 140(1)(c))
  substituted "Senior Courts Act 1981" for those words in any enactment from
  1 Oct 2009. legislation.gov.uk has not applied the change; justice.gov.uk's
  "Senior Courts Act 1981" is right. Modelling choice: the constructor uses
  the name in force. -/
  | s42SeniorCourtsAct1981
  /-- s 33 Employment Tribunals Act 1996. -/
  | s33EmploymentTribunalsAct1996
  deriving DecidableEq, Repr

structure AGRequest where
  /-- r 5.4A(1): the application under which power is being prepared or
  considered, if any. -/
  purpose : Option VexatiousPower
  /-- r 5.4A(2)(a). -/
  feePaid : Bool
  /-- r 5.4A(2)(b): a written request is filed ... -/
  writtenRequestFiled : Bool
  /-- (i) confirming the purpose ... -/
  confirmsPurpose : Bool
  /-- (ii) naming the person who would be the subject of the application. -/
  namesSubject : Bool
  deriving DecidableEq, Repr

/-- r 5.4A: the Attorney-General may search for, inspect and copy any
document on a court file (any kind of `FileDocument`). -/
abbrev AGRequest.mayInspect (r : AGRequest) : Prop :=
  r.purpose.isSome = true ∧ r.feePaid = true ∧ r.writtenRequestFiled = true
    ∧ r.confirmsPurpose = true ∧ r.namesSubject = true

/-- The Attorney-General cannot use r 5.4A without naming the person who
would be the subject of the vexatious-litigant application. -/
theorem ag_must_name (r : AGRequest) (h : r.namesSubject = false) : ¬ r.mayInspect := by
  simp [h]

/-! ## r 5.4B: supply to a party -/

structure PartyRequest where
  doc : FileDocument
  /-- r 5.4B(1): the document is listed in para 4.2A of PD 5A.
  `PD05A.PartyDocument.listed` in `CPR/PD/PD05A.lean` computes it from that
  list. -/
  listedInPD5A : Bool
  /-- r 5.4B(1): the court has ordered otherwise. -/
  courtOrderedOtherwise : Bool
  /-- r 5.4B(2): the court has given permission. -/
  permission : Bool
  deriving DecidableEq, Repr

/-- r 5.4B: a party may obtain (1) a PD 5A para 4.2A document unless the
court orders otherwise, or (2) any other document filed by a party or
communication, with permission. -/
abbrev PartyRequest.mayObtain (r : PartyRequest) : Prop :=
  (r.listedInPD5A = true ∧ r.courtOrderedOtherwise = false)
    ∨ (r.listedInPD5A = false ∧ r.doc.filedByPartyOrCommunication = true ∧ r.permission = true)

/-! ## r 5.4C: supply to a non-party -/

/-- r 5.4C(1A): the date from which r 5.4C governs statements of case. -/
def commencement : Date := Date.ofYMD 2006 10 2

/-- r 5.4C(4): an order made on the application of a party or a person
identified in a statement of case. -/
inductive ProtectiveOrder
  /-- No order has been made. -/
  | none
  /-- (a) a non-party may not obtain a copy of the statement of case under
  r 5.4C(1). -/
  | noCopy
  /-- (b) restricting the persons or classes of persons who may obtain a
  copy; `applicantWithin` says whether this non-party is within them. -/
  | restrictedTo (applicantWithin : Bool)
  /-- (c) copies only if edited in accordance with the court's directions. -/
  | editedOnly
  /-- (d) such other order as the court thinks fit; `permitsApplicant` says
  whether it allows this non-party a copy of the kind sought. -/
  | other (permitsApplicant : Bool)
  deriving DecidableEq, Repr

/-- Whether the order lets this non-party obtain the copy sought. -/
def ProtectiveOrder.allows : ProtectiveOrder → (wantsUnedited : Bool) → Bool
  | .none, _ => true
  | .noCopy, _ => false
  | .restrictedTo w, _ => w
  | .editedOnly, u => !u
  | .other p, _ => p

/-- Has a filing happened on or before day `t`? -/
def happenedBy (o : Option Date) (t : Date) : Bool := o.any (·.num ≤ t.num)

theorem happenedBy_mono {o : Option Date} {t t' : Date} (h : happenedBy o t = true)
    (ht : t.num ≤ t'.num) : happenedBy o t' = true := by
  cases o with
  | none => simp [happenedBy] at h
  | some d => simp [happenedBy] at *; omega

/-- A request by a non-party for a copy of a document from the court records. -/
structure NonPartyRequest where
  doc : FileDocument
  /-- When the document was filed (relevant to r 5.4C(1A)). -/
  filedOn : Date
  /-- When the non-party seeks the copy. -/
  requestOn : Date
  /-- For each defendant, the date (if any) on which it first filed an
  acknowledgment of service or a defence. -/
  defendants : List (Option Date)
  /-- When (if ever) the claim was listed for a hearing (r 5.4C(3)(c)). -/
  listedOn : Option Date
  /-- When (if ever) judgment was entered in the claim (r 5.4C(3)(d)). -/
  judgmentOn : Option Date
  /-- Any r 5.4C(4) order affecting the statement of case. -/
  order : ProtectiveOrder
  /-- The non-party wants an unedited copy (relevant to r 5.4C(4)(c)). -/
  wantsUnedited : Bool
  /-- The court has given permission under r 5.4C(2) or r 5.4C(3)(b)(ii). -/
  permission : Bool
  /-- The court has given permission under r 5.4C(6) despite a r 5.4C(4)
  order. -/
  para6Permission : Bool
  /-- r 5.4D(3): a rule or practice direction makes different provision for
  these proceedings (e.g. rr 76.34, 79.30, 80.30, 82.18, 88.33). -/
  disapplied : Bool
  /-- r 5.4D(1): the prescribed fee has been paid. -/
  feePaid : Bool
  /-- r 5.4D(1)(a): an application notice under Part 23 has been filed. -/
  applicationNoticeFiled : Bool
  /-- r 5.4D(1)(b): a written request has been filed. -/
  writtenRequestFiled : Bool
  deriving DecidableEq, Repr

namespace NonPartyRequest

variable (r : NonPartyRequest)

/-- Every defendant has filed an acknowledgment of service or a defence by
the date of the request. -/
def allFiled : Bool := r.defendants.all (happenedBy · r.requestOn)

/-- At least one defendant has done so. -/
def someFiled : Bool := r.defendants.any (happenedBy · r.requestOn)

def listed : Bool := happenedBy r.listedOn r.requestOn
def judgmentEntered : Bool := happenedBy r.judgmentOn r.requestOn

/-- r 5.4C(1A): a statement of case filed before 2 October 2006, to which
r 5.4C does not apply (the pre-October 2006 rules apply instead; those are
not modelled). -/
abbrev legacy : Prop := r.doc.isStatementOfCase = true ∧ r.filedOn.num < commencement.num

/-- r 5.4C(3)(a), (b)(i), (c) and (d): the conditions satisfied without any
permission of the court. -/
abbrev conditionsWithoutPermission : Prop :=
  (r.defendants.length = 1 ∧ r.allFiled = true)          -- (a)
    ∨ (1 < r.defendants.length ∧ r.allFiled = true)       -- (b)(i)
    ∨ r.listed = true                                     -- (c)
    ∨ r.judgmentEntered = true                            -- (d)

/-- r 5.4C(3)(b)(ii): more than one defendant, at least one has filed an
acknowledgment or defence, and the court gives permission.

[QA r5-4c-3-b] Paragraph (3)(b) reads "where there is more than one
defendant, either— (i)all the defendants have filed an acknowledgment of
service or a defence; (ii)at least one defendant has filed an acknowledgment
of service or a defence, and the court gives permission;". Nothing joins (i)
and (ii). "Either" shows they are alternatives, and the model reads them so
(`para3`); since (i) implies the facts of (ii) apart from permission, a
conjunctive reading would make permission always necessary where there is
more than one defendant (`multi_defendant_conjunctive_needs_permission`). -/
abbrev conditionWithPermission : Prop :=
  1 < r.defendants.length ∧ r.someFiled = true ∧ r.permission = true

/-- r 5.4C(3): the conditions on obtaining a statement of case, judgment or
order under r 5.4C(1). -/
abbrev para3 : Prop := r.conditionsWithoutPermission ∨ r.conditionWithPermission

/-- r 5.4C(3)(b) with limbs (i) and (ii) read conjunctively, for comparison
with the alternative reading in `para3` [QA r5-4c-3-b]. -/
abbrev para3bConjunctive : Prop :=
  1 < r.defendants.length ∧ r.allFiled = true ∧ r.someFiled = true ∧ r.permission = true

/-- Read conjunctively, r 5.4C(3)(b) would always require the court's
permission, so that limb (i) would have no effect [QA r5-4c-3-b]. -/
theorem multi_defendant_conjunctive_needs_permission (h : r.para3bConjunctive) :
    r.permission = true := h.2.2.2

/-- r 5.4C(4), (6): no r 5.4C(4) order prevents the non-party obtaining the
copy. Orders under
r 5.4C(4) are modelled as affecting statements of case only, as (a)–(c)
expressly do.

Modelling choice: r 5.4C(4)(d) ("such other order as it thinks fit") is
likewise treated as an order about the statement of case. -/
abbrev orderPermits : Prop :=
  r.doc.isStatementOfCase = false ∨ r.order.allows r.wantsUnedited = true
    ∨ r.para6Permission = true

/-- r 5.4C(1) with (1A), (3) and (4): the substantive entitlement under the
general rule. -/
abbrev underPara1 : Prop :=
  r.doc.generalRule = true ∧ ¬ r.legacy ∧ r.para3 ∧ r.orderPermits

/-- r 5.4C(2): any other document filed by a party, or communication, with
permission.

Modelling choice: a statement of case itself is dealt with under
r 5.4C(1) (and (1A)), not (2), which concerns "other" documents. -/
abbrev underPara2 : Prop :=
  r.doc.filedByPartyOrCommunication = true ∧ r.doc.isStatementOfCase = false
    ∧ r.permission = true

/-- The route requiring no permission at all: a r 5.4C(1) document, not
caught by (1A), meeting one of the (3) conditions that need no permission,
with no (4) order preventing it. -/
abbrev withoutPermission : Prop :=
  r.doc.generalRule = true ∧ ¬ r.legacy ∧ r.conditionsWithoutPermission
    ∧ (r.doc.isStatementOfCase = false ∨ r.order.allows r.wantsUnedited = true)

/-- The routes using some permission of the court. -/
abbrev withPermission : Prop :=
  (r.underPara1 ∧ (r.permission = true ∨ r.para6Permission = true)) ∨ r.underPara2

/-- rr 5.4C and 5.4D: whether the non-party may obtain the copy. r 5.4D(1):
the fee must be paid and, if permission is required, an application notice
filed, otherwise a written request; r 5.4D(3): the rules may be disapplied. -/
abbrev mayObtain : Prop :=
  r.disapplied = false ∧ r.feePaid = true
    ∧ ((r.withoutPermission ∧ r.writtenRequestFiled = true)
      ∨ (r.withPermission ∧ r.applicationNoticeFiled = true))

/-! ### Consequences of r 5.4C -/

/-- r 5.4C(3)(a)–(b)(i) together say: there is at least one defendant and
all defendants have filed an acknowledgment of service or a defence. -/
theorem para3ab_iff :
    ((r.defendants.length = 1 ∧ r.allFiled = true) ∨ (1 < r.defendants.length ∧ r.allFiled = true))
      ↔ (r.defendants ≠ [] ∧ r.allFiled = true) := by
  have : r.defendants ≠ [] ↔ 0 < r.defendants.length := by
    cases r.defendants <;> simp
  rw [this]
  constructor
  · rintro (⟨h1, h2⟩ | ⟨h1, h2⟩)
    · exact ⟨by omega, h2⟩
    · exact ⟨by omega, h2⟩
  · rintro ⟨h1, h2⟩
    by_cases h : r.defendants.length = 1
    · exact Or.inl ⟨h, h2⟩
    · exact Or.inr ⟨by omega, h2⟩

/-- If all of a non-empty list of defendants have responded, some have. -/
theorem someFiled_of_allFiled (h : r.allFiled = true) (hne : r.defendants ≠ []) :
    r.someFiled = true := by
  unfold allFiled at h
  unfold someFiled
  cases hds : r.defendants with
  | nil => exact absurd hds hne
  | cons x xs =>
    rw [hds] at h
    simp only [List.all_cons, List.any_cons, Bool.and_eq_true] at h ⊢
    simp [h.1]

/-- **Main theorem.** A non-party may obtain a statement of case without
the court's permission only when one of the r 5.4C(3) conditions not needing
permission holds: all defendants (and there is at least one) have filed an
acknowledgment of service or defence, or the claim has been listed for a
hearing, or judgment has been entered. -/
theorem soc_without_permission_only_if (s : StatementOfCase) (hd : r.doc = .statementOfCase s)
    (hp : r.permission = false) (h6 : r.para6Permission = false) (h : r.mayObtain) :
    (r.defendants ≠ [] ∧ r.allFiled = true) ∨ r.listed = true ∨ r.judgmentEntered = true := by
  obtain ⟨-, -, ⟨⟨-, -, hc, -⟩, -⟩ | ⟨⟨⟨-, -, -, -⟩, hperm⟩ | ⟨-, hsoc, -⟩, -⟩⟩ := h
  · rcases hc with hab | hab | hc
    · exact Or.inl ((para3ab_iff r).mp (Or.inl hab))
    · exact Or.inl ((para3ab_iff r).mp (Or.inr hab))
    · exact Or.inr hc
  · simp_all
  · simp_all [FileDocument.isStatementOfCase]

/-- Conversely, when one of those conditions holds, the statement of case
was filed on or after 2 October 2006, no r 5.4C(4) order has been made and
r 5.4C is not disapplied, a non-party who pays the fee and files a written
request may obtain it, with no permission. -/
theorem soc_obtainable (s : StatementOfCase) (hd : r.doc = .statementOfCase s)
    (hdate : commencement.num ≤ r.filedOn.num)
    (hc : (r.defendants ≠ [] ∧ r.allFiled = true) ∨ r.listed = true ∨ r.judgmentEntered = true)
    (ho : r.order = .none) (hdis : r.disapplied = false) (hfee : r.feePaid = true)
    (hreq : r.writtenRequestFiled = true) : r.mayObtain := by
  refine ⟨hdis, hfee, Or.inl ⟨⟨?_, ?_, ?_, ?_⟩, hreq⟩⟩
  · simp [hd, FileDocument.generalRule]
  · intro ⟨_, h⟩; omega
  · rcases hc with hab | hc
    · rcases (para3ab_iff r).mpr hab with h | h
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
    · exact Or.inr (Or.inr hc)
  · simp [ho, ProtectiveOrder.allows]

/-- Before any defendant has filed an acknowledgment of service or a
defence, and before listing or judgment, a non-party cannot obtain a
statement of case at all, even with the court's permission. -/
theorem soc_never_before_any_response (s : StatementOfCase) (hd : r.doc = .statementOfCase s)
    (hn : r.someFiled = false) (hl : r.listed = false) (hj : r.judgmentEntered = false) :
    ¬ r.mayObtain := by
  have hne : 0 < r.defendants.length → r.defendants ≠ [] := by
    intro h h3; rw [h3] at h; simp at h
  have key : ¬ r.para3 := by
    rintro ((⟨h1, h2⟩ | ⟨h1, h2⟩ | h | h) | ⟨-, h, -⟩)
    · have := someFiled_of_allFiled r h2 (hne (by omega)); simp_all
    · have := someFiled_of_allFiled r h2 (hne (by omega)); simp_all
    · simp_all
    · simp_all
    · simp_all
  rintro ⟨-, -, ⟨⟨-, -, hc, -⟩, -⟩ | ⟨⟨⟨-, -, hp3, -⟩, -⟩ | ⟨-, hsoc, -⟩, -⟩⟩
  · exact key (Or.inl hc)
  · exact key hp3
  · simp_all [FileDocument.isStatementOfCase]

/-- With a single defendant, the court's permission under r 5.4C(3)(b)(ii)
is never available: the r 5.4C(3) conditions are exactly those needing no
permission. -/
theorem single_defendant (h1 : r.defendants.length = 1) :
    r.para3 ↔ r.conditionsWithoutPermission := by
  constructor
  · rintro (h | ⟨h, -⟩)
    · exact h
    · omega
  · exact Or.inl

/-- Documents filed with or attached to a statement of case can only be
obtained with the court's permission (r 5.4C(1)(a), (2)). -/
theorem attachment_needs_permission (s : StatementOfCase) (hd : r.doc = .attachment s)
    (h : r.mayObtain) : r.permission = true := by
  obtain ⟨-, -, ⟨⟨hg, -⟩, -⟩ | ⟨⟨⟨hg, -⟩, -⟩ | ⟨-, -, hp⟩, -⟩⟩ := h
  · simp [hd, FileDocument.generalRule] at hg
  · simp [hd, FileDocument.generalRule] at hg
  · exact hp

/-- A judgment or order not given or made in public cannot be obtained by a
non-party under r 5.4C. -/
theorem private_judgment_never (hd : r.doc = .judgmentOrOrder false) : ¬ r.mayObtain := by
  rintro ⟨-, -, ⟨⟨hg, -⟩, -⟩ | ⟨⟨⟨hg, -⟩, -⟩ | ⟨hf, -⟩, -⟩⟩ <;>
    simp [hd, FileDocument.generalRule, FileDocument.filedByPartyOrCommunication] at *

/-- r 5.4C(1A): a statement of case filed before 2 October 2006 is not
obtainable under r 5.4C. -/
theorem legacy_never (s : StatementOfCase) (hd : r.doc = .statementOfCase s)
    (hf : r.filedOn.num < commencement.num) : ¬ r.mayObtain := by
  have hl : r.legacy := ⟨by simp [hd, FileDocument.isStatementOfCase], hf⟩
  rintro ⟨-, -, ⟨⟨-, h, -⟩, -⟩ | ⟨⟨⟨-, h, -⟩, -⟩ | ⟨-, hsoc, -⟩, -⟩⟩
  · exact h hl
  · exact h hl
  · simp_all [FileDocument.isStatementOfCase]

/-- r 5.4C(4)(a): after an order that a non-party may not obtain a copy, the
non-party can only obtain it with permission under r 5.4C(6). -/
theorem noCopy_needs_para6 (s : StatementOfCase) (hd : r.doc = .statementOfCase s)
    (ho : r.order = .noCopy) (h : r.mayObtain) : r.para6Permission = true := by
  obtain ⟨_, _, ⟨⟨_, _, _, hop⟩, _⟩ | ⟨⟨⟨_, _, _, hop⟩, _⟩ | ⟨_, hsoc, _⟩, _⟩⟩ := h
  · rcases hop with h | h
    · simp [hd, FileDocument.isStatementOfCase] at h
    · rw [ho] at h; simp [ProtectiveOrder.allows] at h
  · rcases hop with h | h | h
    · simp [hd, FileDocument.isStatementOfCase] at h
    · rw [ho] at h; simp [ProtectiveOrder.allows] at h
    · exact h
  · simp_all [FileDocument.isStatementOfCase]

/-- r 5.4D(3): where a rule or practice direction makes different provision,
r 5.4C gives a non-party nothing. -/
theorem disapplied_never (h : r.disapplied = true) : ¬ r.mayObtain := by
  rintro ⟨h', -⟩; simp_all

end NonPartyRequest

/-- The r 5.4C(3) conditions needing no permission only become easier to
meet with time: once satisfied, they remain satisfied for any later request
(acknowledgments, defences, listing and judgment are never "unfiled"). -/
theorem conditions_mono (r : NonPartyRequest) (t : Date) (ht : r.requestOn.num ≤ t.num)
    (h : r.conditionsWithoutPermission) :
    ({ r with requestOn := t } : NonPartyRequest).conditionsWithoutPermission := by
  have hall : r.allFiled = true → ({ r with requestOn := t } : NonPartyRequest).allFiled = true := by
    simp only [NonPartyRequest.allFiled, List.all_eq_true]
    exact fun h x hx => happenedBy_mono (h x hx) ht
  simp only [NonPartyRequest.conditionsWithoutPermission, NonPartyRequest.listed,
    NonPartyRequest.judgmentEntered] at *
  rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩ | h | h
  · exact Or.inl ⟨h1, hall h2⟩
  · exact Or.inr (Or.inl ⟨h1, hall h2⟩)
  · exact Or.inr (Or.inr (Or.inl (happenedBy_mono h ht)))
  · exact Or.inr (Or.inr (Or.inr (happenedBy_mono h ht)))

/-! ### Worked examples

A claim form (with particulars) is filed on 2 March 2026 against two
defendants. D1 files an acknowledgment of service on 16 March 2026; D2 does
nothing. The claim is listed for a hearing on 1 June 2026. -/

abbrev ymd := Date.ofYMD

/-- A journalist's request for the claim form. -/
def journalist (on : Date) (perm : Bool) : NonPartyRequest where
  doc := .statementOfCase (.base .claimForm)
  filedOn := ymd 2026 3 2
  requestOn := on
  defendants := [some (ymd 2026 3 16), none]
  listedOn := some (ymd 2026 6 1)
  judgmentOn := none
  order := .none
  wantsUnedited := false
  permission := perm
  para6Permission := false
  disapplied := false
  feePaid := true
  applicationNoticeFiled := perm
  writtenRequestFiled := !perm

/-- On 10 March 2026 (no response yet) the claim form cannot be obtained at all. -/
example : ¬ (journalist (ymd 2026 3 10) true).mayObtain := by decide

/-- On 20 March 2026 only D1 has acknowledged service, so no copy may be
obtained without permission (r 5.4C(3)(b)(i) is not met) ... -/
example : ¬ (journalist (ymd 2026 3 20) false).mayObtain := by decide

/-- ... but with permission under r 5.4C(3)(b)(ii) and an application notice,
the copy may be obtained. -/
example : (journalist (ymd 2026 3 20) true).mayObtain := by decide

/-- Once the claim is listed (1 June 2026), a written request suffices. -/
example : (journalist (ymd 2026 6 2) false).mayObtain := by decide

/-- A statement of case filed on 1 October 2006 is caught by r 5.4C(1A). -/
example : ¬ ({ journalist (ymd 2026 6 2) false with filedOn := ymd 2006 10 1 }).mayObtain := by
  decide

/-- One filed on 2 October 2006 is not. -/
example : ({ journalist (ymd 2026 6 2) false with filedOn := ymd 2006 10 2 }).mayObtain := by
  decide

/-- [QA r5-4c-3-b] Both defendants have acknowledged service by 20 March
2026: under r 5.4C(3)(b)(i) read as an alternative a written request
suffices, but the conjunctive reading would also require permission. -/
example :
    let r := { journalist (ymd 2026 3 20) false with
                defendants := [some (ymd 2026 3 16), some (ymd 2026 3 17)] }
    r.mayObtain ∧ ¬ r.para3bConjunctive := by
  decide

/-- An order under r 5.4C(4)(c) that copies be edited prevents supply
of an unedited copy, but not of an edited one. -/
example : ¬ ({ journalist (ymd 2026 6 2) false with order := .editedOnly, wantsUnedited := true }).mayObtain := by
  decide
example : ({ journalist (ymd 2026 6 2) false with order := .editedOnly }).mayObtain := by
  decide

/-! ## r 5.4D: procedure -/

/-- The applications r 5.4D(2) deals with. -/
inductive SupplyApplication
  /-- An application for an order under r 5.4C(4). -/
  | protectiveOrder
  /-- An application by a party for permission under r 5.4B. -/
  | permission54B
  /-- An application by a non-party for permission under r 5.4C(2) or (3). -/
  | permission54C
  /-- An application for permission under r 5.4C(6). -/
  | permission54C6
  deriving DecidableEq, Repr

/-- r 5.4D(2): these applications may be made without notice (though the
court may direct notice to any person affected), except a r 5.4C(6)
application, which r 5.4C(6) requires to be made on notice to the party or
person who requested the order. -/
def SupplyApplication.mayBeWithoutNotice : SupplyApplication → Bool
  | .permission54C6 => false
  | _ => true

/-- r 5.4C(5): an application for an order under r 5.4C(4) must be made by
application notice under Part 23. -/
abbrev protectiveOrderApplicationValid (applicantIsPartyOrIdentifiedPerson
    applicationNoticeFiled : Bool) : Prop :=
  applicantIsPartyOrIdentifiedPerson = true ∧ applicationNoticeFiled = true

/-! ## r 5.5: electronic filing

r 5.5 enables practice directions to provide for electronic filing and case
management systems or other electronic means, and lists what such a practice
direction may do. It is modelled as a structure listing the permitted
provisions. -/

/-- [QA r5-5-2] r 5.5(2) reads "(b)provide that particular provisions only
apply in specific courts; (c)specify the requirements … by such means;
(d)modify or disapply any provision of these rules …". S.I. 2025/893 r 4(b)
omitted the "and" at the end of (b) and inserted (d) without adding one, so
the list has no closing conjunction. The powers are plainly cumulative
options and the structure records each of them; justice.gov.uk adds "and"
after (c). -/
structure ElectronicFilingPD where
  /-- r 5.5(2)(a): only particular categories of document may be filed
  electronically. -/
  restrictsCategories : Bool
  /-- r 5.5(2)(b): particular provisions apply only in specific courts. -/
  specificCourts : Bool
  /-- r 5.5(2)(c): requirements for documents filed electronically. -/
  specifiesRequirements : Bool
  /-- r 5.5(2)(d): modifies or disapplies provisions of the Rules in relation
  to an electronic filing and case management system. -/
  modifiesRules : Bool
  deriving DecidableEq, Repr

/-! ## r 5.6: the Welsh language -/

inductive Language
  | english
  | welsh
  | other
  deriving DecidableEq, Repr

/-- r 5.6(1): a document placed before the court in civil proceedings in or
having a connection with Wales may be in English or Welsh.

Modelling choice: r 5.6 is silent about proceedings with no Welsh
connection; this predicate only records what r 5.6(1) permits, so Welsh is
treated as permitted only where there is such a connection. -/
abbrev languagePermitted (walesConnection : Bool) : Language → Prop
  | .english => True
  | .welsh => walesConnection = true
  | .other => False

/-- Who bears the r 5.6(2) duty to tell the court that Welsh documents will
or may be placed before it. -/
inductive DutyBearer
  | partyInPerson
  | legalRepresentative
  deriving DecidableEq, Repr

/-- r 5.6(2): the party if acting in person, otherwise the party's legal
representative. -/
def welshNoticeDutyBearer (actingInPerson : Bool) : DutyBearer :=
  if actingInPerson then .partyInPerson else .legalRepresentative

/-- A Welsh-language document is permitted in proceedings connected with
Wales. -/
example : languagePermitted true .welsh := rfl

end Part05
end CPR
