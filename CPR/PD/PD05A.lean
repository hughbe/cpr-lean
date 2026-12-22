import CPR.Part05.Main
import CPR.Part06.Service
import CPR.Part02.Time
import CPR.Part39.Main

/-!
# Practice Direction 5A: Court documents

Supplements CPR Part 5.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part05/pd_part05a>,
page "Updated: Tuesday, 7 February 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para      | Subject                                                     | Status |
|-----------|-------------------------------------------------------------|--------|
| 1         | Printed signatures: the signatory's name must be printed    | formalised (linked to r 5.3) |
| 2.1–2.3   | Signature by legal representatives; form of documents; colour copies | formalised |
| 3.1–3.3   | Supply of documents to a new party within 48 hours          | formalised |
| 4.1–4.2   | Registers of claims                                         | formalised |
| 4.2A      | Documents a party may obtain from the court records         | formalised (linked to r 5.4B) |
| 4.3–4.5   | Applications for permission; who is a party                 | formalised |
| 4A.1–4A.9 | Statements of case filed before 2 October 2006             | partial (paras 4A.2–4A.4 modelled, linked to r 5.4C(1A); the procedure in paras 4A.5–4A.9 is not modelled) |
| 5.1–5.2   | Recording the date and time of filing                       | structural |
| 5.3       | Filing by fax                                               | formalised |
| 5.4–5.5   | Lodging documents; taking documents out of the office       | formalised |
| 5.6       | Production of court documents to another court, tribunal or arbitrator | formalised |
| 6.1–6.3   | Enrolment of deeds; change of a child's surname             | partial (para 6.3(1)–(3) modelled; para 6.3(4)–(5) not modelled) |
| Appendix  | Enrolment of Deeds (Change of Name) Regulations 1994        | partial (regs 2(1), 2(4), 3–6, 8(2)–(4) and 8(5)(a) modelled; regs 2(2)–(3), 7, 8(5)(b)–(8) and 9 not modelled) |

Counts: 9 formalised, 3 partial, 1 structural, 0 omitted.

## Source check

Rules cited: r 5.3, r 5.4B(2), r 5.4C(1A), (2), (3)(b)(ii) and (4), Part 23,
Part 30, r 39.7. Rule 5.4C(1B) was omitted on 31 December 2020
(S.I. 2019/521, reg 3(2)(b)). The others are current on legislation.gov.uk
to 14 December 2026. The Appendix reproduces the Enrolment of Deeds (Change
of Name) Regulations 1994 (S.I. 1994/604) as amended by the Enrolment of
Deeds (Change of Name) (Amendment) Regulations 2005 (S.I. 2005/2056), which
added the civil partnership wording and, in reg 8(5)(a), put "a witness
statement" in place of "an affidavit". legislation.gov.uk holds both
instruments only as made.

* [QA pd05a-para1] Para 1 refers to "claim forms issued through the Claims
  Production Centre". Rule 7.10 and Practice Direction 7B call it the
  Production Centre, as does PD 2A para 3.1(b)(iii).
* [QA pd05a-para4-2] Para 4.2 says no registers of claims are available
  "in county courts". There has been a single County Court since 22 April
  2014.
* [QA pd05a-para4-3] Para 4.3 lists an application under "rule ...
  5.4C(1B)". Rule 5.4C(1B) was omitted with effect from 31 December 2020.
* [QA pd05a-para5-6-8] The forms in para 5.6(8) open a bracket at
  "(REQUEST that the following document" that is never closed, and print
  the years as "19" and "1999/2".
* [QA pd05a-para6-3] Paras 6.3(1) and (3) apply where a person has been given
  parental responsibility "by any order of the High Court, County Court or
  Family Proceedings Court". Family proceedings courts were abolished on
  22 April 2014, and orders giving parental responsibility are made by
  the family court, which the paragraph does not mention.
* [QA pd05a-para6-3-3] Para 6.3(3) ends "or despite the exercise of
  reasonable diligence it has not been possible to find him or her for
  other good reason". The words "for other good reason" do not attach to
  anything; a word such as "or" before "for" is missing.
* [QA pd05a-appendix-reg8-5] In the Appendix, reg 8(5)(a) requires "a
  witness statement", and reg 8(5)(a)(iii) then refers to "reasons set out in
  the affidavit". S.I. 2005/2056, reg 2(5) substituted "a witness
  statement" for "an affidavit" and left "the affidavit" in (iii), so the
  Appendix follows the Regulations here. In reg 8(5)(a)(ii) the Appendix
  reads "every other person"; the Regulations read "every other such
  person".
-/

namespace CPR
namespace PD05A

open Date Calendar Part02 Part05 Part06

/-! ## Para 1: printed signatures -/

/-- Para 1: a document bearing a replica signature printed under r 5.3. -/
structure PrintedSignature where
  /-- The name of the person whose signature is printed is also printed. -/
  namePrinted : Bool
  /-- [QA pd05a-para1] The document is a claim form issued through the
  Production Centre ("Claims Production Centre" in para 1). -/
  productionCentreClaimForm : Bool
  deriving DecidableEq, Repr

/-- Para 1: the requirement to print the signatory's name. -/
def PrintedSignature.complies (p : PrintedSignature) : Bool :=
  p.productionCentreClaimForm || p.namePrinted

/-- r 5.3 accepts a mechanically printed signature; para 1 adds the printed
name, except on Production Centre claim forms. -/
theorem printed_signature (p : PrintedSignature) (h : p.productionCentreClaimForm = false) :
    SignatureMethod.satisfiesRequirement .computerPrinted = true ∧ (p.complies = p.namePrinted) := by
  simp [SignatureMethod.satisfiesRequirement, PrintedSignature.complies, h]

/-! ## Para 2: form of documents -/

/-- Para 2.2(1)–(7): requirements for every document prepared by a party
for filing or use at court. -/
structure DocumentForm where
  /-- (1) A4 paper of durable quality with a margin of at least 3.5 cm,
  unless impracticable. -/
  a4WithMargin : Bool
  impracticable : Bool
  /-- (2) fully legible (and normally typed). -/
  legible : Bool
  /-- (3) bound securely, or each page endorsed with the case number. -/
  boundOrEndorsed : Bool
  /-- (4) pages numbered consecutively. -/
  pagesNumbered : Bool
  /-- (5) divided into numbered paragraphs. -/
  numberedParagraphs : Bool
  /-- (6) all numbers, including dates, expressed as figures. -/
  numbersAsFigures : Bool
  /-- (7) the margin gives the reference of every document mentioned that has
  already been filed. -/
  marginReferences : Bool
  deriving DecidableEq, Repr

def DocumentForm.complete (d : DocumentForm) : Bool :=
  (d.a4WithMargin || d.impracticable) && d.legible && d.boundOrEndorsed && d.pagesNumbered
    && d.numberedParagraphs && d.numbersAsFigures && d.marginReferences

/-- The minimum margin of para 2.2(1), in millimetres. -/
def minMarginMm : Nat := 35

/-- Para 2.3: a colour copy may be filed only if the court's coloured date
seal is not reproduced on it. -/
def colourCopyMayBeFiled (sealReproduced : Bool) : Bool := !sealReproduced

/-! ## Para 3: supply of documents to a new party -/

/-- The number of minutes since the start of day 0 of the day count, for
comparing instants. -/
def mins (i : Instant) : Nat := i.date.num * 1440 + i.minute

/-- Para 3.1: the documents must be supplied within 48 hours after a written
request for them is received.

Modelling choice: the period runs in hours, so r 2.8 (which concerns
periods of days) does not apply and weekends and bank holidays count. -/
abbrev suppliedInTime (received supplied : Instant) : Prop :=
  mins received ≤ mins supplied ∧ mins supplied ≤ mins received + 48 * 60

/-- Para 3.2: if the documents are not supplied within 48 hours, the party
joined may apply under Part 23 for an order. -/
abbrev mayApplyForSupply (received : Instant) (now : Instant) (supplied : Option Instant) : Prop :=
  mins received + 48 * 60 < mins now ∧
    ∀ s, supplied = some s → ¬ suppliedInTime received s

abbrev ymd := Date.ofYMD

/-- A request received at 3pm on Friday 5 March 2027 must be met by 3pm on
Sunday 7 March 2027. -/
example : suppliedInTime (Instant.at (ymd 2027 3 5) 15 0) (Instant.at (ymd 2027 3 7) 15 0) := by
  decide
example : ¬ suppliedInTime (Instant.at (ymd 2027 3 5) 15 0) (Instant.at (ymd 2027 3 8) 9 0) := by
  decide

/-- Para 3.3: who is responsible for a copy being a true copy. -/
def trueCopyResponsible (actsBySolicitor : Bool) : String :=
  if actsBySolicitor then "the supplying party's solicitor" else "the supplying party"

/-! ## Paras 4.1–4.2: registers of claims -/

/-- Para 4.1: the offices at the Royal Courts of Justice where registers of
claims are available for inspection. Para 4.2: there are no
registers elsewhere ([QA pd05a-para4-2]). -/
inductive RegisterOffice
  /-- (1) the Central Office of the King's Bench Division. -/
  | centralOffice
  /-- (2) the court office at the Rolls Building. -/
  | rollsBuilding
  /-- (3) the Admiralty and Commercial Court Registry. -/
  | admiraltyAndCommercial
  /-- Any other office. -/
  | elsewhere
  deriving DecidableEq, Repr

/-- Paras 4.1–4.2 with r 5.4: whether a register is kept at the office. -/
def RegisterOffice.registerKept : RegisterOffice → Bool
  | .elsewhere => false
  | _ => true

/-- r 5.4(2): a search is possible only where a register is kept; para 4.2
makes that the three offices of para 4.1. -/
theorem no_search_elsewhere (fee hours : Bool) :
    ¬ maySearchRegister RegisterOffice.elsewhere.registerKept fee hours := by
  simp [maySearchRegister, RegisterOffice.registerKept]

/-! ## Para 4.2A: documents a party may obtain -/

/-- The two types of application whose papers are kept from a party by
para 4.2A(e), (h) and (i). -/
inductive ProtectedApplication
  /-- (h)(i) a solicitor's application to come off the record. -/
  | solicitorCeasing
  /-- (h)(ii) an application that a party's or witness's identity not be
  disclosed. -/
  | anonymity
  deriving DecidableEq, Repr

/-- Para 4.2A(a)–(p): documents a party may obtain from the court records,
unless the court orders otherwise. `none` in a field means the document
does not concern a protected application. -/
inductive PartyDocument
  /-- (a) certificate of suitability of a litigation friend. -/
  | certificateOfSuitability
  /-- (b) notice of funding. -/
  | noticeOfFunding
  /-- (c) a claim form or other statement of case with its attachments. -/
  | statementOfCase
  /-- (d) an acknowledgment of service with its attachments. -/
  | acknowledgmentOfService
  /-- (e) a certificate of service. -/
  | certificateOfService (about : Option ProtectedApplication)
  /-- (f) a notice of non-service. -/
  | noticeOfNonService
  /-- (g) a directions questionnaire. -/
  | directionsQuestionnaire
  /-- (h) an application notice. -/
  | applicationNotice (about : Option ProtectedApplication)
  /-- (i) written evidence filed in relation to an application. -/
  | applicationEvidence (about : Option ProtectedApplication)
  /-- (j) a judgment or order given or made in public. -/
  | publicJudgmentOrOrder
  /-- (k) a statement of costs. -/
  | statementOfCosts
  /-- (l) a list of documents. -/
  | listOfDocuments
  /-- (m) a notice of payment into court. -/
  | noticeOfPaymentIn
  /-- (n) a notice of discontinuance. -/
  | noticeOfDiscontinuance
  /-- (o) a notice of change. -/
  | noticeOfChange
  /-- (p) an appellant's or respondent's notice of appeal. -/
  | noticeOfAppeal
  /-- Any other document (for example a private judgment or a letter to the
  court). -/
  | other
  deriving DecidableEq, Repr

/-- Para 4.2A: whether the document is in the list. -/
def PartyDocument.listed : PartyDocument → Bool
  | .certificateOfService a | .applicationNotice a | .applicationEvidence a => a.isNone
  | .other => false
  | _ => true

/-- The r 5.4B request for a para 4.2A document. -/
def partyRequest (d : PartyDocument) (fd : FileDocument) (courtOrderedOtherwise permission : Bool) :
    PartyRequest :=
  ⟨fd, d.listed, courtOrderedOtherwise, permission⟩

/-- r 5.4B(1) with para 4.2A: a party may obtain a listed document without
permission, unless the court orders otherwise. -/
theorem listed_without_permission (d : PartyDocument) (fd : FileDocument) (h : d.listed = true) :
    (partyRequest d fd false false).mayObtain := by
  simp [partyRequest, PartyRequest.mayObtain, h]

/-- An application notice in an anonymity application is not in the list,
so a party needs permission under r 5.4B(2) to obtain it. -/
theorem anonymity_needs_permission (fd : FileDocument) (o : Bool) :
    ¬ (partyRequest (.applicationNotice (some .anonymity)) fd o false).mayObtain := by
  simp [partyRequest, PartyRequest.mayObtain, PartyDocument.listed]

/-! ## Paras 4.3–4.5: applications -/

/-- Para 4.3: the applications for permission that must be made under
Part 23, identifying the document or class of document and the grounds. -/
inductive PermissionRule
  | r5_4B_2
  /-- [QA pd05a-para4-3] r 5.4C(1B), omitted with effect from 31 December
  2020. -/
  | r5_4C_1B
  | r5_4C_2
  | r5_4C_3_b_ii
  deriving DecidableEq, Repr

/-- Whether the rule cited in para 4.3 is in force on 14 December 2026. -/
def PermissionRule.inForce : PermissionRule → Bool
  | .r5_4C_1B => false
  | _ => true

/-- Para 4.3: contents of the application notice. -/
structure PermissionApplication where
  underPart23 : Bool
  identifiesDocuments : Bool
  statesGrounds : Bool
  deriving DecidableEq, Repr

def PermissionApplication.complies (a : PermissionApplication) : Bool :=
  a.underPart23 && a.identifiesDocuments && a.statesGrounds

/-- Para 4.4: an application under r 5.4C(4) is made under Part 23 to a
Master or district judge unless the court directs otherwise. Para 4.5: a
person named as a party on a statement of case is a party for r 5.4B,
whether or not served. -/
def isPartyForR5_4B (namedOnStatementOfCase _served : Bool) : Bool := namedOnStatementOfCase

/-! ## Para 4A: statements of case filed before 2 October 2006 -/

/-- Para 4A.2: what a non-party seeks under the pre-October 2006 regime. -/
inductive LegacyDoc
  /-- (1) a claim form. -/
  | claimForm
  /-- (1) a document filed with or attached to the claim form. -/
  | claimFormAttachment
  /-- (2) any other statement of case. -/
  | otherStatementOfCase
  deriving DecidableEq, Repr

/-- A request by a non-party for a statement of case filed before 2 October
2006. -/
structure LegacyRequest where
  doc : LegacyDoc
  /-- For each defendant, whether it has filed an acknowledgment of service
  or a defence. -/
  defendants : List Bool
  /-- 4A.3(3): the claim has been listed for a hearing. -/
  listed : Bool
  /-- 4A.3(4): judgment has been entered. -/
  judgment : Bool
  /-- The court's permission (4A.2(2), 4A.3(2)(b)). -/
  permission : Bool
  /-- Any order under para 4A.4. Para 4A.4 has three heads: (1) restricting
  who may obtain a copy, (2) edited copies only, (3) "such other order as it
  thinks fit". r 5.4C(4) has those three and a head (a), that a non-party
  may not obtain a copy, which `ProtectiveOrder.noCopy` represents; under
  para 4A.4 such an order falls under head (3). -/
  order : ProtectiveOrder
  wantsUnedited : Bool
  deriving DecidableEq, Repr

namespace LegacyRequest

variable (r : LegacyRequest)

/-- Para 4A.3: the conditions for obtaining a claim form. -/
def para4A3 : Bool :=
  (match r.defendants with
    | [d] => d
    | _ => r.defendants.all id || (r.defendants.any id && r.permission))
  || r.listed || r.judgment

/-- Paras 4A.2–4A.4: whether the non-party may obtain the copy. -/
def mayObtain : Bool :=
  match r.doc with
  | .claimForm => r.para4A3 && r.order.allows r.wantsUnedited
  | .claimFormAttachment => false
  | .otherStatementOfCase => r.permission

end LegacyRequest

/-- Para 4A.2(1): a non-party who obtains a pre-2006 claim form under
para 4A.2 does not obtain the documents filed with or attached to it.
r 5.4C(1)(a) likewise excludes the documents filed with or attached to a
statement of case; a non-party needs permission under r 5.4C(2) for them. -/
theorem legacy_attachment_never (r : LegacyRequest) (h : r.doc = .claimFormAttachment) :
    r.mayObtain = false := by
  simp [LegacyRequest.mayObtain, h]

/-- Para 4A.2(2): a pre-2006 defence needs permission even after every
defendant has acknowledged service, whereas r 5.4C(1) would give a later
defence as of right. -/
example : (LegacyRequest.mk .otherStatementOfCase [true] false false false .none false).mayObtain
    = false := rfl

/-- r 5.4C(1A) sends such a request to para 4A: r 5.4C itself gives no copy
of a statement of case filed before 2 October 2006. -/
theorem r5_4C_gives_way (r : NonPartyRequest) (s : StatementOfCase)
    (hd : r.doc = .statementOfCase s) (hf : r.filedOn.num < commencement.num) : ¬ r.mayObtain :=
  NonPartyRequest.legacy_never r s hd hf

/-- Where there are two defendants and only one has acknowledged service, the
claim form is available only with permission (para 4A.3(2)(b)). -/
example : (LegacyRequest.mk .claimForm [true, false] false false false .none false).mayObtain
    = false := rfl
example : (LegacyRequest.mk .claimForm [true, false] false false true .none false).mayObtain
    = true := rfl

/-! ## Para 5.3: filing by fax -/

/-- 4 pm, in minutes after midnight. -/
def fourPm : Nat := 16 * 60

/-- Para 5.3(3) and (6): the day on which a faxed document is filed. It is
filed when the court's machine delivers it; if delivered after 4 pm it is
treated as filed on the next day the court office is open.

Modelling choice: para 5.3(6) says nothing of a fax delivered before 4 pm on
a day the office is closed; such a fax is filed on the day of delivery. -/
def faxFiledOn (isOpen : Date → Bool) (delivered : Instant) : Option Date :=
  if fourPm < delivered.minute then findAfter isOpen delivered.date 0 defaultFuel
  else some delivered.date

abbrev ew := Calendar.englandWales

/-- A fax delivered at 4.01 pm on Thursday 25 March 2027 is treated as filed
on Tuesday 30 March 2027 (Good Friday, the weekend and Easter Monday
intervene), taking business days as the days the office is open. One
delivered at 4 pm exactly is filed on 25 March. -/
example : faxFiledOn ew.isBusinessDay (Instant.at (ymd 2027 3 25) 16 1) = some (ymd 2027 3 30) := by
  decide
example : faxFiledOn ew.isBusinessDay (Instant.at (ymd 2027 3 25) 16 0) = some (ymd 2027 3 25) := by
  decide

/-- A fax delivered after 4 pm is never filed on the day of delivery. -/
theorem late_fax_next_day (isOpen : Date → Bool) (i : Instant) (d : Date)
    (hl : fourPm < i.minute) (h : faxFiledOn isOpen i = some d) : i.date.num < d.num := by
  simp only [faxFiledOn, hl, ite_true] at h
  have := Part06.findAfter_ge isOpen defaultFuel 0 i.date d h; omega

/-- Para 5.3(9): documents that should not be faxed, except in an
unavoidable emergency. -/
inductive NoFax
  /-- (a) a document which attracts a fee. -/
  | feeDocument
  /-- (c) a document relating to a hearing less than two hours ahead. -/
  | imminentHearing
  /-- (d) trial bundles or skeleton arguments. -/
  | bundlesOrSkeletons
  deriving DecidableEq, Repr

/-- Para 5.3(9)(c): a document relating to a hearing less than two hours
after delivery. -/
def imminentHearing (delivered hearing : Instant) : Bool :=
  decide (mins hearing < mins delivered + 120)

/-- Para 5.3(9)–(10): whether a fax is proper. A fee-bearing document sent
in an emergency must explain the emergency and undertake that the fee has
been sent or will be paid the next business day. -/
def faxProper (kinds : List NoFax) (emergency explainedWithUndertaking : Bool) : Bool :=
  kinds.isEmpty || (emergency && (!kinds.contains .feeDocument || explainedWithUndertaking))

/-! ## Paras 5.4–5.6: lodging, removal and production -/

/-- Para 5.5: grounds on which a document may leave a court office. -/
inductive Removal
  /-- With the permission of the court. -/
  | permission
  /-- Sent to another court office (e.g. on transfer under Part 30). -/
  | toAnotherCourtOffice
  /-- In accordance with r 39.7 (impounded documents). -/
  | r39_7
  /-- Production under para 5.6. -/
  | para5_6
  /-- No such ground. -/
  | none
  deriving DecidableEq, Repr

def Removal.allowed : Removal → Bool
  | .none => false
  | _ => true

/-- An impounded document may leave the office only as r 39.7 allows: on a
court order or a written request of a Law Officer or the DPP. -/
example : Part39.ReleaseRequest.mayRelease ⟨true, false⟩ ∧ Removal.r39_7.allowed = true := by
  decide

/-- Para 5.6(4): what the court officer sends with a document produced by
post. -/
structure ProductionPackage where
  /-- Sent by registered post. -/
  registeredPost : Bool
  /-- (a) a stamped addressed envelope for its return. -/
  returnEnvelope : Bool
  /-- (b) a certificate in the para 5.6(8)(b) form ([QA pd05a-para5-6-8]). -/
  certificate : Bool
  /-- (c) a covering letter describing the document and requesting its
  return. -/
  coveringLetter : Bool
  deriving DecidableEq, Repr

def ProductionPackage.complete (p : ProductionPackage) : Bool :=
  p.registeredPost && p.returnEnvelope && p.certificate && p.coveringLetter

/-- Para 5.6(2)–(4): a document may be sent for production only after a
completed request, stamped with the fee, and a direction of a Master (at the
Royal Courts of Justice) or a District Judge. -/
def maySendForProduction (requestWithFee direction : Bool) (p : ProductionPackage) : Bool :=
  requestWithFee && direction && p.complete

/-! ## Para 6: enrolment of deeds; change of a child's surname -/

/-- [QA pd05a-para6-3] Para 6.3: an application to enrol a deed poll changing
the surname of a child under 18 who is not and has not been married or in a
civil partnership. -/
structure ChildDeedPoll where
  /-- The applicant was given parental responsibility by an order of the
  High Court, County Court or Family Proceedings Court (6.3(1)). -/
  prByCourtOrder : Bool
  /-- Every other person with parental responsibility consents in writing. -/
  allConsent : Bool
  /-- 6.3(2): permission given in the proceedings in which the order was
  made. -/
  permissionInProceedings : Bool
  /-- 6.3(3): the person (or every person) with parental responsibility is
  dead, overseas, or cannot be found despite reasonable diligence.
  [QA pd05a-para6-3-3] The paragraph ends "to find him or her for other
  good reason"; if "other good reason" is a further ground, this field
  stands for it too. -/
  othersUnavailable : Bool
  deriving DecidableEq, Repr

/-- Para 6.3(1)–(3): whether the enrolment may proceed. Under (1)–(2) the
application is adjourned without consent or permission; under (3)
permission to enrol is granted on consent or unavailability. Paras 6.3(4)–(5)
(referral to the Master of the Rolls or the Official Solicitor) are not
modelled. -/
def ChildDeedPoll.mayProceed (c : ChildDeedPoll) : Bool :=
  if c.prByCourtOrder then c.allConsent || c.permissionInProceedings
  else c.allConsent || c.othersUnavailable

/-- A parent with a court order giving parental responsibility, without the
other parent's consent, must obtain permission in the original
proceedings: the other parent being overseas does not suffice. -/
example : ChildDeedPoll.mayProceed ⟨true, false, false, true⟩ = false := rfl

/-! ## The Appendix: the 1994 Regulations -/

/-- Reg 2(4): the marital or civil partnership status stated in a deed
poll. -/
inductive Status
  | single | married | widowed | divorced | civilPartner | formerCivilPartner
  deriving DecidableEq, Repr

/-- An adult applicant's papers under regs 2–6. -/
structure AdultApplication where
  /-- Reg 2(1): a Commonwealth citizen. -/
  commonwealthCitizen : Bool
  status : Status
  /-- Reg 3(1): proof of citizenship produced. -/
  proofOfCitizenship : Bool
  /-- Reg 3(2)(a): marriage or civil partnership certificate. -/
  partnershipCertificate : Bool
  /-- Reg 3(2)(b)–(c): notice to, and consent of (or good reason to dispense
  with consent of), the spouse or civil partner. -/
  spouseNoticeAndConsent : Bool
  /-- Reg 4(1): exhibited to a statutory declaration by a Commonwealth
  citizen householder in the United Kingdom. -/
  householderDeclaration : Bool
  /-- Reg 4(2): the years the householder has known the applicant. -/
  yearsKnown : Nat
  /-- Reg 4(3): the Master of the Rolls permits enrolment despite a period
  under 10 years. -/
  masterOfRollsPermits : Bool
  /-- Reg 5: resident abroad, with evidence that residence is not intended
  to be permanent. -/
  residentAbroad : Bool
  temporaryResidenceShown : Bool
  /-- Reg 6: signed in both old and new names. -/
  signedBothNames : Bool
  deriving DecidableEq, Repr

/-- Whether the applicant is married or a civil partner (reg 3(2)). -/
def Status.partnered : Status → Bool
  | .married | .civilPartner => true
  | _ => false

/-- Regs 2–6: the papers are in order for enrolment. -/
def AdultApplication.inOrder (a : AdultApplication) : Bool :=
  a.commonwealthCitizen && a.proofOfCitizenship
    && (!a.status.partnered || (a.partnershipCertificate && a.spouseNoticeAndConsent))
    && a.householderDeclaration && (decide (10 ≤ a.yearsKnown) || a.masterOfRollsPermits)
    && (!a.residentAbroad || a.temporaryResidenceShown) && a.signedBothNames

/-- Reg 4(2)–(3): a householder who has known the applicant for 9 years is
enough only with the Master of the Rolls' permission. -/
example : AdultApplication.inOrder ⟨true, .single, true, false, false, true, 9, false, false, false, true⟩
    = false := rfl
example : AdultApplication.inOrder ⟨true, .single, true, false, false, true, 9, true, false, false, true⟩
    = true := rfl

/-- Reg 8: who executes a child's deed poll. -/
inductive Executor
  /-- A person with parental responsibility. -/
  | parentalResponsibility
  /-- The child, as applicant (reg 8(2) cases). -/
  | child
  deriving DecidableEq, Repr

/-- Reg 8(2)–(4): a child under 16 has the deed executed by a person with
parental responsibility; a child of 16 or over likewise, endorsed with the
child's consent, unless the child is or has been married or a civil
partner, when the child is the applicant. -/
def childExecutor (age : Nat) (marriedOrCP : Bool) : Executor :=
  if 16 ≤ age && marriedOrCP then .child else .parentalResponsibility

/-- Reg 8(4): the child's consent endorsement is needed at 16 or over. -/
def childConsentEndorsementNeeded (age : Nat) (marriedOrCP : Bool) : Bool :=
  16 ≤ age && !marriedOrCP

theorem under16_parent_executes (age : Nat) (m : Bool) (h : age < 16) :
    childExecutor age m = .parentalResponsibility := by
  have : ¬ 16 ≤ age := by omega
  simp [childExecutor, this]

/-- Reg 8(5)(a)(i)–(iii): who submits the application to enrol a child's
deed poll. -/
inductive Submission
  /-- (i) all persons having parental responsibility for the child. -/
  | allWithParentalResponsibility
  /-- (ii) one person having parental responsibility, with the consent of
  every other such person. -/
  | oneWithConsentOfOthers
  /-- (iii) one person having parental responsibility without the consent of
  every other such person, or some other person whose name and capacity are
  given. -/
  | oneWithoutConsentOrOtherPerson
  deriving DecidableEq, Repr

/-- Reg 8(5)(a): the application must be supported by a witness statement
showing that the change of name is for the benefit of the child and which of
(i) to (iii) applies. Under (iii) the statement must also set out the
reasons.

[QA pd05a-appendix-reg8-5] Reg 8(5)(a)(iii) calls the witness statement "the
affidavit". -/
def reg8_5aSupported (showsBenefit : Bool) (s : Submission) (reasonsSetOut : Bool) : Bool :=
  showsBenefit &&
    match s with
    | .oneWithoutConsentOrOtherPerson => reasonsSetOut
    | _ => true

/-- A statement by one parent who applies without the other's consent and
gives no reasons does not meet reg 8(5)(a)(iii). -/
example : reg8_5aSupported true .oneWithoutConsentOrOtherPerson false = false := rfl
example : reg8_5aSupported true .oneWithConsentOfOthers false = true := rfl

end PD05A
end CPR
