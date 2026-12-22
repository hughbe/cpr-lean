import CPR.Part06.ClaimForm
import CPR.Part06.OtherDocuments

/-!
# Practice Direction 6A: Service within the United Kingdom

Supplements CPR Part 6 (Sections II and III, and r 6.40 as to the method of
service on a party in Scotland or Northern Ireland).

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part06/pd_part06a>,
page "Updated: Thursday, 8 June 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para      | Subject                                                     | Status |
|-----------|-------------------------------------------------------------|--------|
| 1.1       | Scope                                                       | structural |
| 2.1       | When service may be by document exchange                    | formalised |
| 3.1       | How service by post, DX or next-day service is effected     | formalised |
| 4.1–4.3   | Service by fax or other electronic means                    | formalised |
| 5.1       | Members of the regular forces and United States Air Force   | structural (the Annex) |
| 6.1–6.2   | Personal service on a company: "senior position"            | formalised (linked to r 6.5(3)(b)) |
| 7.1       | Certificate of service: no further copies                   | formalised |
| 8.1       | Service by the court: normally first class post             | formalised |
| 9.1–9.3   | Evidence for an order for alternative service               | formalised (linked to r 6.15) |
| 10.1–10.7 | Worked examples of r 6.26                                   | formalised (each proved by `decide`)    |
| Annex 1–3 | Scope of the Annex; definitions                             | structural |
| Annex 4–10 | Enquiries to the Ministry of Defence about addresses        | formalised (letter contents; response) |
| Annex 11–13 | Assistance with service; members outside the United Kingdom | structural |
| Annex 14 | Members who have left the regular forces                     | formalised |
| Annex 15–16 | Members of the United States Air Force                     | formalised (para 16 steps) |

Counts: 11 formalised, 0 partial, 4 structural, 0 omitted.

## Source check

The rules cited in the practice direction (rr 6.4, 6.5(3), 6.15, 6.17(2),
6.21(2), 6.23(5)–(6), 6.26, 6.40, 7.4) are current on legislation.gov.uk to
14 December 2026, and the references to them are correct. Points in the
text:

* [QA pd06a-para2-1] Para 2.1 joins its three conditions "(1) ..., or (2)
  ..., and (3) ...". Read literally, the condition in (3) (no written
  refusal of DX) qualifies only (2), so a party whose address includes a DX
  box could be served by DX after refusing DX in writing. The model reads
  (3) as applying to both (`DXFacts.mayServeByDX`); `dx_readings_differ`
  shows where the readings part company.
* [QA pd06a-annex-para2] Annex para 2 says that family proceedings are
  subject to special rules of service "explained in a practice direction
  issued by the Senior District Judge of the Principal Registry on 26 June
  1979". Service in family proceedings is governed by Part 6 of the Family
  Procedure Rules 2010 (S.I. 2010/2955). The same sentence refers to "the
  Family Courts"; there is one family court.
* [QA pd06a-annex-para10] Annex para 10 letters its first addressee "(a)"
  ("Royal Navy and Royal Marine Officers, Ratings and Other Ranks"). The
  Army and Royal Air Force addressees that follow have no letter, and their
  headings end with a dash that the first heading lacks.
* [QA pd06a-annex-para16] Annex para 16 refers to judgment "in the High
  Court or a county court". Since 22 April 2014 there is a single County
  Court (County Courts Act 1984 s A1, inserted by the Crime and Courts Act
  2013 s 17).
* [QA pd06a-annex-para15] Annex para 15 refers to "the information
  contained in the memorandum of 26 July 1979". The practice direction does
  not identify that memorandum; the information on members of the regular
  forces is in Annex paras 1–14.

Para 4.1 is "subject to" r 6.23(5)–(6), under which a fax number given under
the practice direction must be at the address for service and an e-mail
address is deemed to be there; `Part06.serveAtAddressForService` already
treats electronic service as service at the address for service.
-/

namespace CPR
namespace PD06A

open Date Calendar Part06

/-! ## Para 2.1: document exchange -/

/-- Para 2.1: the facts that decide whether a party may be served by DX. -/
structure DXFacts where
  /-- (1) the address at which the party is to be served includes a numbered
  box at a DX. -/
  addressHasDXBox : Bool
  /-- (2) the writing paper of the party, or of its solicitor, sets out a DX
  box number. -/
  writingPaperShowsDX : Bool
  /-- (3) the party or its solicitor has indicated in writing that they are
  unwilling to accept service by DX. -/
  indicatedUnwilling : Bool
  deriving DecidableEq, Repr

/-- Para 2.1: service by DX may take place.

Modelling choice: [QA pd06a-para2-1] the text reads "(1) ..., or (2) ...,
and (3) ...". Condition (3) is read as applying whether the DX number comes
from the address (1) or from the writing paper (2). -/
def DXFacts.mayServeByDX (f : DXFacts) : Bool :=
  (f.addressHasDXBox || f.writingPaperShowsDX) && !f.indicatedUnwilling

/-- Para 2.1 read literally, with (3) attached only to (2). -/
def DXFacts.mayServeByDXLiteral (f : DXFacts) : Bool :=
  f.addressHasDXBox || (f.writingPaperShowsDX && !f.indicatedUnwilling)

/-- For a party whose address includes a DX box but who has refused DX in
writing, the model's reading forbids DX service and the literal reading
allows it. -/
theorem dx_readings_differ :
    DXFacts.mayServeByDX ⟨true, false, true⟩ = false ∧
      DXFacts.mayServeByDXLiteral ⟨true, false, true⟩ = true := by decide

/-- A written refusal always rules out DX service on the model's reading. -/
theorem unwilling_no_dx (f : DXFacts) (h : f.indicatedUnwilling = true) :
    f.mayServeByDX = false := by
  simp [DXFacts.mayServeByDX, h]

/-- Without a DX number from either source, DX service is never available. -/
theorem no_number_no_dx (f : DXFacts) (h1 : f.addressHasDXBox = false)
    (h2 : f.writingPaperShowsDX = false) : f.mayServeByDX = false := by
  simp [DXFacts.mayServeByDX, h1, h2]

/-- The two readings agree whenever the party has not refused DX. -/
theorem readings_agree_without_refusal (f : DXFacts) (h : f.indicatedUnwilling = false) :
    f.mayServeByDX = f.mayServeByDXLiteral := by
  cases f with
  | mk a w u => cases a <;> cases w <;> simp_all [DXFacts.mayServeByDX, DXFacts.mayServeByDXLiteral]

/-! ## Para 3.1: how service by post, DX or next-day service is effected -/

/-- Para 3.1: the steps by which service by post, DX or another next
business day service is effected. -/
inductive PostStep
  /-- (1) placing the document in a post box. -/
  | postBox
  /-- (2) leaving the document with the relevant service provider. -/
  | leftWithProvider
  /-- (2) delivering the document to the relevant service provider. -/
  | deliveredToProvider
  /-- (3) having the document collected by the relevant service provider. -/
  | collectedByProvider
  deriving DecidableEq, Repr

/-- Para 3.1 with r 6.26 rows 1–2: the deemed date of service of a document
other than a claim form, where the para 3.1 step was taken on day `d`. Every
step counts as posting, and the hour of the step does not matter. -/
def deemedAfterPostStep (cal : Calendar) (_s : PostStep) (d : Date) : Option Date :=
  deemedServiceOther cal .firstClassPost (Instant.at d 0 0)

/-- r 6.26 rows 1–2: the hour of posting does not affect the deemed date. -/
theorem post_hour_irrelevant (cal : Calendar) (d : Date) (m m' : Nat) :
    deemedServiceOther cal .firstClassPost ⟨d, m⟩ =
      deemedServiceOther cal .firstClassPost ⟨d, m'⟩ := rfl

/-- The step chosen under para 3.1 does not affect the deemed date. -/
theorem post_step_irrelevant (cal : Calendar) (s s' : PostStep) (d : Date) :
    deemedAfterPostStep cal s d = deemedAfterPostStep cal s' d := rfl

/-- DX is deemed served on the same day as first class post. -/
theorem dx_same_as_post (cal : Calendar) (t : Instant) :
    deemedServiceOther cal .documentExchange t = deemedServiceOther cal .firstClassPost t := rfl

/-! ## Paras 4.1–4.3: fax and other electronic means -/

/-- The electronic method by which a document is to be served. -/
inductive EMethod
  | fax
  | email
  /-- Other electronic identification. -/
  | otherElectronic
  deriving DecidableEq, Repr

/-- Para 4.1: the written indication relied on by the serving party. -/
inductive Indication
  /-- 4.1(1): the party or its solicitor has previously indicated in writing
  that it is willing to accept service by that means, and given the number,
  address or identification to be used. -/
  | expressWritten
  /-- 4.1(2)(a): a fax number on the writing paper of the solicitor acting. -/
  | faxOnSolicitorPaper
  /-- 4.1(2)(b): an e-mail address on the writing paper of the solicitor
  acting, with a statement that it may be used for service. -/
  | emailOnSolicitorPaperForService
  /-- An e-mail address on the solicitor's writing paper without such a
  statement. -/
  | emailOnSolicitorPaperOnly
  /-- 4.1(2)(c): a fax number, e-mail address or electronic identification
  set out on a statement of case or a response to a claim filed with the
  court. -/
  | onStatementOfCase
  /-- Anything else (for example an e-mail address on the party's own
  letters). -/
  | other
  deriving DecidableEq, Repr

/-- Para 4.1(1)–(2): the indication is sufficient for the method. -/
def Indication.sufficientFor : Indication → EMethod → Bool
  | .expressWritten, _ => true
  | .faxOnSolicitorPaper, .fax => true
  | .emailOnSolicitorPaperForService, .email => true
  | .onStatementOfCase, _ => true
  | _, _ => false

/-- Paras 4.1–4.2: the facts about intended electronic service. -/
structure ElectronicService where
  method : EMethod
  indication : Indication
  /-- 4.2: before serving by electronic means other than fax, the serving
  party asked the recipient whether there are limitations on its agreement
  (format, maximum size of attachments). -/
  askedAboutLimitations : Bool
  deriving DecidableEq, Repr

/-- Paras 4.1–4.2: the document may be served by the electronic method. -/
def ElectronicService.permitted (e : ElectronicService) : Bool :=
  e.indication.sufficientFor e.method && (e.method == .fax || e.askedAboutLimitations)

/-- Para 4.1(2)(b): an e-mail address on a solicitor's notepaper, without a
statement that it may be used for service, does not permit service by
e-mail. -/
theorem notepaper_email_not_enough (a : Bool) :
    ElectronicService.permitted ⟨.email, .emailOnSolicitorPaperOnly, a⟩ = false := rfl

/-- Para 4.1(2)(a)–(b): a fax number on notepaper permits fax but not
e-mail. -/
theorem fax_number_not_email (a : Bool) :
    ElectronicService.permitted ⟨.fax, .faxOnSolicitorPaper, a⟩ = true ∧
      ElectronicService.permitted ⟨.email, .faxOnSolicitorPaper, a⟩ = false := by
  cases a <;> decide

/-- Para 4.2: e-mail service needs the prior question about limitations,
whatever the indication; fax does not. -/
theorem email_needs_question (i : Indication) :
    ElectronicService.permitted ⟨.email, i, false⟩ = false := by
  cases i <;> rfl

/-- Para 4.1(3): where the party has said that a document must be sent to
several e-mail addresses (`required` of them), the document is served by
sending it to any 2 of them; `sentTo` counts the distinct addresses used
from that list.

Modelling choice: para 4.1(3) speaks of "multiple" addresses and does not
deal with a party who names only one. The model then requires that one
address. -/
def enoughAddresses (required sentTo : Nat) : Bool :=
  decide (min required 2 ≤ sentTo)

/-- Para 4.1(3): two of the identified addresses always suffice. -/
theorem two_always_enough (required : Nat) : enoughAddresses required 2 = true := by
  simp [enoughAddresses, Nat.min_le_right]

/-- Para 4.1(3): where the party gave five addresses, sending to one is not
enough and sending to two is. -/
example : enoughAddresses 5 1 = false ∧ enoughAddresses 5 2 = true := by decide

/-- Para 4.3: a party serving by electronic means need not also send or
deliver a hard copy. -/
def hardCopyRequired : Bool := false

/-! ## Paras 5.1 and the Annex: members of the forces -/

/-- Annex para 10: the branch of the regular forces. -/
inductive Branch
  | navy
  | army
  | raf
  deriving DecidableEq, Repr

/-- Annex para 10: to whom the letter of enquiry is addressed. Each string
gives the office and town; the Annex prints the full postal address.
[QA pd06a-annex-para10] Only the first addressee is lettered, as "(a)". -/
def enquiryAddressee : Branch → String
  | .navy => "Director Naval Personnel, Fleet Headquarters, Portsmouth"
  | .army => "Army Personnel Centre, Disclosures 1, Glasgow"
  | .raf => "Manning 22E, RAF Disclosures, RAF Cranwell"

/-- Annex paras 5–7: the contents of a letter of enquiry to the Ministry of
Defence. -/
structure EnquiryLetter where
  /-- 5: shows that the writer is a legal representative. -/
  writerIsLegalRepresentative : Bool
  /-- 5: states that the enquiry is made solely with a view to service of
  documents in civil proceedings. -/
  solelyForService : Bool
  /-- 6: gives the member's full name, service number, rank or rate, and
  unit, or as much of this as is available. -/
  identifyingDetails : Bool
  /-- 7: contains the undertaking that the address will be used only for
  issuing and serving documents and disclosed only to the court. -/
  undertaking : Bool
  deriving DecidableEq, Repr

/-- What the Ministry of Defence will give in reply. -/
inductive MoDReply
  /-- Annex para 7: the service address ("normally"). -/
  | serviceAddress
  /-- Annex para 8: only whether the member is serving in England or Wales,
  Scotland, Northern Ireland or overseas. -/
  | locationOnly
  deriving DecidableEq, Repr

/-- Annex paras 5–8: the reply to be expected to a letter of enquiry.

Modelling choice: para 7 says the address is "normally" given on receipt of
the information and undertaking. The model gives the address where the
letter has all the contents of paras 5–7. -/
def EnquiryLetter.reply (l : EnquiryLetter) : MoDReply :=
  if l.writerIsLegalRepresentative && l.solelyForService && l.identifyingDetails && l.undertaking
  then .serviceAddress else .locationOnly

/-- Annex para 8: without the undertaking, only the member's location is
given. -/
theorem no_undertaking_location_only (l : EnquiryLetter) (h : l.undertaking = false) :
    l.reply = .locationOnly := by
  simp [EnquiryLetter.reply, h]

/-- Annex para 14: a member who has left the regular forces. -/
structure FormerMember where
  /-- The legal representative confirms that the proceedings result from an
  occurrence when the member was in the regular forces. -/
  occurrenceWhileServing : Bool
  /-- The para 7 undertaking is given. -/
  undertaking : Bool
  deriving DecidableEq, Repr

/-- Annex para 14: the last known private address after discharge will
normally be provided only where both conditions hold; "in no other case"
will it be disclosed. -/
def FormerMember.addressProvided (f : FormerMember) : Bool :=
  f.occurrenceWhileServing && f.undertaking

/-- Annex para 16: the steps against a member of the United States Air
Force. -/
structure USAFClaim where
  /-- The claim has been admitted by the defendant. -/
  admitted : Bool
  /-- Judgment has been obtained on the claim. -/
  judgmentObtained : Bool
  /-- The claimant has failed to obtain satisfaction within a reasonable
  period. -/
  unsatisfiedAfterReasonablePeriod : Bool
  deriving DecidableEq, Repr

/-- Annex para 16: the claimant may write to the Staff Judge Advocate
(enclosing the admission or judgment) once the claim is admitted or judgment
obtained and satisfaction has not followed within a reasonable period. The
United States authorities do not act as arbitrators, so there is no such
step before admission or judgment. -/
def USAFClaim.mayWriteToStaffJudgeAdvocate (c : USAFClaim) : Bool :=
  (c.admitted || c.judgmentObtained) && c.unsatisfiedAfterReasonablePeriod

/-- Annex para 16: a disputed claim without judgment cannot be referred to
the Staff Judge Advocate. -/
theorem usaf_needs_admission_or_judgment (u : Bool) :
    USAFClaim.mayWriteToStaffJudgeAdvocate ⟨false, false, u⟩ = false := rfl

/-! ## Paras 6.1–6.2: personal service on a company or corporation -/

/-- Para 6.2: the two kinds of body. -/
inductive Body
  /-- 6.2(1): a registered company or corporation. -/
  | registered
  /-- 6.2(2): a corporation which is not a registered company. -/
  | unregisteredCorporation
  deriving DecidableEq, Repr

/-- The office held by the person with whom the document is left. -/
inductive Office
  | director
  | treasurer
  | secretary
  | chiefExecutive
  | manager
  | otherOfficer
  | mayor
  | chairman
  | president
  | townClerk
  | similarOfficer
  /-- Anyone else (an employee who holds no office, for example). -/
  | other
  deriving DecidableEq, Repr

/-- Para 6.2: the person holds a "senior position". The offices in 6.2(1)
count for both kinds of body; those in 6.2(2) count only for a corporation
which is not a registered company. -/
def seniorPosition : Body → Office → Bool
  | _, .director | _, .treasurer | _, .secretary | _, .chiefExecutive
  | _, .manager | _, .otherOfficer => true
  | .unregisteredCorporation, .mayor | .unregisteredCorporation, .chairman
  | .unregisteredCorporation, .president | .unregisteredCorporation, .townClerk
  | .unregisteredCorporation, .similarOfficer => true
  | _, _ => false

/-- The Part 6 kind of defendant for each body. -/
def Body.kind : Body → DefendantKind
  | .registered => .companyEW
  | .unregisteredCorporation => .corporationEW

/-- Paras 6.1–6.2 with r 6.5(3)(b): leaving the document with a person
holding office `o` is personal service on the body. -/
def personallyServed (b : Body) (o : Office) : Bool :=
  personalRecipientOk b.kind .seniorPerson && seniorPosition b o

/-- r 6.5(3)(b) allows personal service on either body through a person in
a senior position, so the test reduces to para 6.2. -/
theorem personallyServed_iff (b : Body) (o : Office) :
    personallyServed b o = seniorPosition b o := by
  cases b <;> rfl

/-- Para 6.2(2): a chairman is in a senior position in a corporation that is
not a registered company, but not (as such) in a registered company. -/
theorem chairman_only_unregistered :
    personallyServed .unregisteredCorporation .chairman = true ∧
      personallyServed .registered .chairman = false := by decide

/-- A director is always in a senior position. -/
theorem director_always (b : Body) : personallyServed b .director = true := by
  cases b <;> rfl

/-! ## Para 7.1: certificate of service filed by the claimant -/

/-- Para 7.1: what accompanies a certificate of service filed under
r 6.17(2). -/
structure CertificateFiling where
  /-- 7.1(1): a further copy of the claim form is filed with it. -/
  claimFormCopy : Bool
  /-- 7.1(2)(a): the particulars of claim are not in the claim form. -/
  particularsSeparate : Bool
  /-- 7.1(2)(a): a further copy of the particulars is filed with it. -/
  particularsCopy : Bool
  /-- 7.1(2)(a): the particulars have already been filed. -/
  particularsAlreadyFiled : Bool
  /-- 7.1(2)(b): a further copy of documents attached to the particulars is
  filed with it. -/
  attachmentsCopy : Bool
  /-- 7.1(2)(b): those documents have already been filed. -/
  attachmentsAlreadyFiled : Bool
  deriving DecidableEq, Repr

/-- Para 7.1: the claimant files no copy that it is told not to file. -/
def CertificateFiling.complies (c : CertificateFiling) : Bool :=
  !c.claimFormCopy
    && !(c.particularsSeparate && c.particularsAlreadyFiled && c.particularsCopy)
    && !(c.attachmentsAlreadyFiled && c.attachmentsCopy)

/-- Para 7.1(1): a further copy of the claim form is never to be filed with
the certificate. -/
theorem no_claim_form_copy (c : CertificateFiling) (h : c.claimFormCopy = true) :
    c.complies = false := by
  simp [CertificateFiling.complies, h]

/-- Para 7.1(2) does not stop the claimant filing particulars that have not
yet been filed (r 7.4(3) requires a copy within 7 days of service). -/
theorem unfiled_particulars_may_accompany :
    CertificateFiling.complies ⟨false, true, true, false, false, false⟩ = true := rfl

/-! ## Para 8.1: service by the court -/

/-- Para 8.1: where the court serves under r 6.4 or r 6.21(2) the method will
normally be first class post. r 6.4(2) and r 6.21(3) leave the choice to the
court; this is the method it normally chooses. -/
def courtNormalMethod : Method := .firstClassPost

/-! ## Paras 9.1–9.3: evidence for alternative service -/

/-- Para 9.1: evidence for an order sought before the document is served. -/
structure ProspectiveEvidence where
  /-- (1) the reason why an order is sought. -/
  reason : Bool
  /-- (2) the alternative method or place proposed. -/
  proposedMethodOrPlace : Bool
  /-- (3) why the applicant believes the document is likely to reach the
  person by that method or at that place. -/
  likelyToReach : Bool
  deriving DecidableEq, Repr

def ProspectiveEvidence.complete (e : ProspectiveEvidence) : Bool :=
  e.reason && e.proposedMethodOrPlace && e.likelyToReach

/-- Para 9.2: evidence for an order sought after steps have already been
taken (r 6.15(2)). -/
structure RetrospectiveEvidence where
  /-- (1) the reason why the order is sought. -/
  reason : Bool
  /-- (2) the alternative method or place used. -/
  methodOrPlaceUsed : Bool
  /-- (3) when it was used. -/
  whenUsed : Bool
  /-- (4) why the applicant believes the document is likely to have reached
  the person. -/
  likelyToHaveReached : Bool
  deriving DecidableEq, Repr

def RetrospectiveEvidence.complete (e : RetrospectiveEvidence) : Bool :=
  e.reason && e.methodOrPlaceUsed && e.whenUsed && e.likelyToHaveReached

/-- An application under r 6.15 (or r 6.27) with the evidence para 9
requires. -/
structure Application where
  rule : AlternativeServiceApplication
  prospective : ProspectiveEvidence
  retrospective : RetrospectiveEvidence
  deriving DecidableEq, Repr

/-- Para 9.1 or 9.2, according to whether the order sought is prospective or
under r 6.15(2). -/
def Application.evidenceComplete (a : Application) : Bool :=
  if a.rule.retrospective then a.retrospective.complete else a.prospective.complete

/-- r 6.15 with para 9: the power exists and the evidence has the contents
para 9 requires. -/
abbrev Application.inOrder (a : Application) : Prop :=
  a.rule.courtMayOrder ∧ a.evidenceComplete = true

/-- Para 9 adds requirements to r 6.15 and removes none, so an application in
order under para 9 meets r 6.15. -/
theorem inOrder_rule (a : Application) (h : a.inOrder) : a.rule.courtMayOrder := h.1

/-- Para 9.2: a retrospective application that does not say when the
alternative method was used is not in order. -/
theorem retrospective_needs_when (a : Application) (hr : a.rule.retrospective = true)
    (hw : a.retrospective.whenUsed = false) : ¬ a.inOrder := by
  rintro ⟨-, h⟩
  simp [Application.evidenceComplete, hr, RetrospectiveEvidence.complete, hw] at h

/-- Para 9.3: the examples of alternative methods. -/
inductive AlternativeExample
  /-- (1) posting or delivering to the address of a person who knows the
  party. -/
  | acquaintanceAddress
  /-- (2) a text message or voicemail saying where the document is. -/
  | textOrVoicemail
  /-- (3) e-mail to a company where para 4.1 does not apply. -/
  | emailToCompany
  deriving DecidableEq, Repr

/-- Para 9.3: what the evidence must show for each example. -/
def AlternativeExample.evidenceShows : AlternativeExample → String
  | .acquaintanceAddress =>
      "the document is likely to be brought to the attention of the other party"
  | .textOrVoicemail =>
      "steps have been or will be taken to ensure the party uses the number and is likely to receive the message"
  | .emailToCompany =>
      "the e-mail address is likely to come to the attention of a person holding a senior position"

/-! ## Paras 10.1–10.7: worked examples of r 6.26 -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- r 6.26 row 1, as in para 10.2: where the second day after posting is a
business day, that day is the day of deemed service. -/
theorem post_second_day (cal : Calendar) (d : Date) (m : Nat)
    (h : cal.isBusinessDay (d + 2) = true) :
    deemedServiceOther cal .firstClassPost ⟨d, m⟩ = some (d + 2) := by
  simp [deemedServiceOther, thatDayIfBusinessElseNext, h]

/-- The days used below fall on the days of the week the examples name. -/
example : (ymd 2027 1 11).weekday = .monday ∧ (ymd 2027 1 15).weekday = .friday ∧
    (ymd 2027 1 16).weekday = .saturday ∧ (ymd 2027 1 17).weekday = .sunday ∧
    (ymd 2027 3 25).weekday = .thursday ∧ (ymd 2027 3 29).weekday = .monday := by decide

/-- Para 10.2 (Example 1): posted first class on Monday 11 January 2027;
deemed served on Wednesday 13 January. -/
example : deemedServiceOther ew .firstClassPost (Instant.at (ymd 2027 1 11) 10 0)
    = some (ymd 2027 1 13) := by decide

/-- Para 10.3 (Example 2): left at the DX on Friday 15 January 2027; deemed
served on Monday 18 January. -/
example : deemedServiceOther ew .documentExchange (Instant.at (ymd 2027 1 15) 10 0)
    = some (ymd 2027 1 18) := by decide

/-- Para 10.4 (Example 3): fax transmission completed at 4.00 p.m. on
Saturday 16 January 2027; deemed served on Monday 18 January. -/
example : deemedServiceOther ew .fax (Instant.at (ymd 2027 1 16) 16 0)
    = some (ymd 2027 1 18) := by decide

/-- Para 10.5 (Example 4): served personally at 11 a.m. on Sunday 17 January
2027; deemed served on Monday 18 January. -/
example : deemedServiceOther ew .personal (Instant.at (ymd 2027 1 17) 11 0)
    = some (ymd 2027 1 18) := by decide

/-- Para 10.6 (Example 5): delivered at 5 p.m. on Thursday 25 March 2027, the
day before Good Friday; Easter Monday (29 March) is a bank holiday, so the
document is deemed served on Tuesday 30 March. -/
example : deemedServiceOther ew .leavingAtPlace (Instant.at (ymd 2027 3 25) 17 0)
    = some (ymd 2027 3 30) := by decide

/-- Para 10.6, by contrast: a document delivered at 4 p.m. on the same
Thursday is deemed served that day. -/
example : deemedServiceOther ew .leavingAtPlace (Instant.at (ymd 2027 3 25) 16 0)
    = some (ymd 2027 3 25) := by decide

/-- Para 10.7 (Example 6): posted on Easter Monday, 29 March 2027; deemed
served on Wednesday 31 March. -/
example : deemedServiceOther ew .firstClassPost (Instant.at (ymd 2027 3 29) 10 0)
    = some (ymd 2027 3 31) := by decide

/-- Para 10.7, with the Early May bank holiday: posted on Monday 3 May 2027;
deemed served on Wednesday 5 May. -/
example : deemedServiceOther ew .firstClassPost (Instant.at (ymd 2027 5 3) 10 0)
    = some (ymd 2027 5 5) := by decide

end PD06A
end CPR
