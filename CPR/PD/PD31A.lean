import CPR.Part31.Main
import CPR.Part31.Applications

/-!
# Practice Direction 31A: Disclosure and Inspection

Supplements CPR Part 31.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part31/pd_part31a>,
page "Updated: Thursday, 1 October 2020", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para    | Subject                                                       | Status |
|---------|---------------------------------------------------------------|--------|
| 1.1–1.2 | Reasonable search; list of documents (r 31.6, r 31.8, r 31.10(8)) | formalised |
| 1.3     | Dispensing with or limiting standard disclosure               | formalised |
| 2       | Extent of the search; proportionality                         | structural |
| 2A.1–2A.2 | Electronic documents; PD 31B                                | structural |
| 3.1–3.2 | Form N265; order, numbering and description of documents       | formalised |
| 3.3     | Continuing obligation; supplemental list                       | formalised (linked to r 31.11) |
| 4.1–4.3 | Disclosure statement: contents and maker's details             | formalised (linked to r 31.10(6)–(7)) |
| 4.4     | Legal representative's duty to explain the duty of disclosure  | structural |
| 4.5–4.6 | Claim to withhold inspection                                   | formalised (linked to r 31.19(3)) |
| 4.7–4.8 | Signature by an insurer, the Motor Insurers' Bureau or the Official Solicitor | formalised |
| 5.1–5.3 | Application for specific disclosure                            | formalised |
| 5.4     | How the court decides an application for specific disclosure  | formalised (when the usual order applies) |
| 5.5     | Order to search for and disclose train-of-inquiry documents   | formalised (linked to r 31.12(2)) |
| 6.1–6.2 | Challenging a claim to withhold; public interest applications  | formalised (linked to r 31.19) |
| 7.1–7.2 | Documents mentioned in an expert's report (r 31.14(2))         | formalised |
| 8       | False disclosure statement (r 31.23, Part 81)                  | structural |
| Annex   | Form of disclosure statement                                   | formalised (linked to r 31.10(6)) |

Counts: 13 formalised, 0 partial, 4 structural, 0 omitted.

## Source check

The rules cited in the practice direction (rr 1.1(2)(c), 31.4, 31.6, 31.7(2),
31.8, 31.10(3), (6), (7), (8), 31.12, 31.14(2), 31.19(1), (3), (5), (6),
31.23 and Part 81) are current on legislation.gov.uk to 14 December 2026 and
say what the practice direction says of them. Points in the text:

* [QA pd31a-para8] Para 8 ends with two full stops: "contempt of court..".
* [QA pd31a-contents] The line above the contents table reads "Contents of
  this Practice Direction Para 8". The words "Para 8" belong to no heading.
* [QA pd31b-para3] Para 2A.2 describes PD 31B as applying to "cases that are
  likely to be allocated to the multi-track". r 31.5(9) applies PD 31B to
  every claim within r 31.5(2), which since 6 April 2024 includes
  intermediate-track claims (see `CPR/PD/PD31B.lean`).
* [QA pd31a-para4-3] Paras 4.3 and 4.5 each use "his" and "they" for the
  same person in one sentence: "must include his name and address and the
  office or position they hold" (para 4.3) and "that they have a right or
  duty to withhold a document, or part of a document, in his list of
  documents" (para 4.5). Para 4.4 has "acting for him" and para 5.5(1)(a)
  "his own case" (`StatementExtras`).
* [QA pd28-para3-9] Para 1.3 says that the obligations imposed by an order
  for standard disclosure may be dispensed with or limited "by written
  agreement between the parties". The rule that said so was r 31.5(1)(c)
  ("the parties may agree in writing to dispense with or to limit standard
  disclosure", as substituted by S.I. 2013/262 r 11), and r 31.5(1) was
  omitted on 6 April 2024 by S.I. 2024/106 r 8(a). No rule provides for
  that agreement (`Dispensation`).

Para 3.3 restates the continuing duty in r 31.11, and para 3.2 gives the
usual way of meeting r 31.10(3). Neither sets a time limit. Para 4.2 adds to
r 31.10(6) a statement of belief that the search was reasonable and the
reasons for any limits on it.
-/

namespace CPR
namespace PD31A

open Date Part02 Part31

/-! ## Paras 1.1–1.3: the search, the list, and dispensing with disclosure -/

/-- Para 1.2 (with r 31.10(8)(a)): a list of documents must be made unless
the parties have agreed in writing to disclose without one. -/
def listRequired (agreedNoList : Bool) : Bool := !agreedNoList

/-- Para 1.2 and r 31.10: where there is no written agreement to dispense
with the list, standard disclosure is given properly only by a complete
list. -/
theorem list_needed_without_agreement (s : StandardDisclosure)
    (h : s.agreedNoList = false) (hc : s.complies) :
    s.list.any (·.complete) = true := by
  rcases hc.1 with h' | h'
  · simp_all
  · exact h'

/-- Para 1.2: the documents to be listed are those within r 31.6 which are or
have been in the party's control (r 31.8). This is
`Part31.Document.withinStandardDisclosure`. -/
abbrev toBeListed (d : Document) : Prop := d.withinStandardDisclosure

/-- A document never in the party's control is never listed under para 1.2. -/
theorem never_in_control_not_listed (d : Document) (h : d.everInControl = false) :
    ¬ toBeListed d :=
  Document.not_in_control_not_disclosable d h

/-- Para 1.3: how the obligations of an order for standard disclosure come to
be dispensed with or limited.

[QA pd28-para3-9] The written-agreement route was r 31.5(1)(c) until
6 April 2024, when S.I. 2024/106 r 8(a) omitted r 31.5(1). Para 1.3 is
the only provision that states it. -/
structure Dispensation where
  /-- The court dispenses with or limits the obligations. -/
  byCourt : Bool
  /-- The parties agree in writing to dispense with or limit them. -/
  byWrittenAgreement : Bool
  /-- The written agreement has been lodged with the court ("should be
  lodged"). -/
  agreementLodged : Bool
  deriving DecidableEq, Repr

/-- Para 1.3: the obligations are dispensed with or limited. -/
def Dispensation.effective (x : Dispensation) : Bool := x.byCourt || x.byWrittenAgreement

/-- Para 1.3: the lodging duty arises only for a written agreement.

Modelling choice: "should be lodged" is a duty without a stated sanction.
An agreement that is not lodged is still effective under para 1.3. -/
def Dispensation.lodgingDutyMet (x : Dispensation) : Bool :=
  !x.byWrittenAgreement || x.agreementLodged

/-- An agreement not lodged with the court still limits disclosure under
para 1.3; it is only the lodging duty that is unmet. -/
theorem unlodged_agreement_effective :
    let x : Dispensation := ⟨false, true, false⟩
    x.effective = true ∧ x.lodgingDutyMet = false := by decide

/-! ## Para 2: extent of the search -/

/-- Para 2: the kinds of limit on a search that para 2 gives as examples of
what may be reasonable. Whether a limit is reasonable depends on the r 31.7(2)
factors (`Part31.SearchFactors`) and proportionality (r 1.1(2)(c)), which are
structural. -/
inductive SearchLimit
  /-- Not searching for documents that came into existence before a date. -/
  | before (d : Date)
  /-- Limiting the search to documents in particular places. -/
  | places (where_ : List String)
  /-- Limiting the search to particular categories of document. -/
  | categories (cats : List String)
  deriving DecidableEq, Repr

/-- A date limit excludes exactly the documents created before the date. -/
def SearchLimit.excludesCreatedOn : SearchLimit → Date → Bool
  | .before d, c => c.num < d.num
  | _, _ => false

/-! ## Paras 2A.1–2A.2: electronic documents

Para 2A.1 states that the definition of "document" in r 31.4 covers
electronic documents, including e-mail, word-processed documents, databases,
documents on servers and back-up systems, deleted documents, and metadata.
In the model this is `Part31.Document.recordsInformation`: anything in which
information is recorded is a document, in whatever medium. Para 2A.2 refers
to PD 31B for electronic documents in cases likely to be allocated to the
multi-track ([QA pd31b-para3]). Both paragraphs are structural. -/

/-- Para 2A.1: the electronic forms that para 2A.1 names as within r 31.4. -/
inductive ElectronicForm
  | email
  | otherElectronicCommunication
  | wordProcessed
  | database
  | onServerOrBackUp
  | deleted
  | metadata
  deriving DecidableEq, Repr

/-- Para 2A.1: an item in any of these forms that records information is a
document under r 31.4. -/
theorem electronic_is_document (_f : ElectronicForm) (d : Document)
    (h : d.recordsInformation = true) : d.isDocument := h

/-! ## Paras 3.1–3.3: the list -/

/-- Para 3.1–3.2: how the list is prepared. -/
structure ListPractice where
  /-- 3.1: the list is in Form N265. -/
  formN265 : Bool
  /-- 3.2: documents listed in date order. -/
  dateOrder : Bool
  /-- 3.2: documents numbered consecutively. -/
  numberedConsecutively : Bool
  /-- 3.2: each document given a concise description. -/
  conciseDescriptions : Bool
  deriving DecidableEq, Repr

/-- Para 3.2: the usual way ("will normally be necessary") of meeting
r 31.10(3). -/
def ListPractice.normal (l : ListPractice) : Bool :=
  l.formN265 && l.dateOrder && l.numberedConsecutively && l.conciseDescriptions

/-- Para 3.1 names Form N265 as the practice form required by r 31.10(2), so
a list complete under r 31.10 is in that form. -/
theorem complete_list_in_form (l : ListOfDocuments) (h : l.complete = true) :
    l.inPracticeForm = true := by
  simp only [ListOfDocuments.complete, Bool.and_eq_true] at h
  exact h.1.1.1.1

/-- Para 3.2: a group of documents in the list. -/
inductive ListEntry
  /-- One document, listed individually. -/
  | single (description : String)
  /-- A category of documents listed together, with the number in it. -/
  | category (description : String) (count : Nat)
  deriving DecidableEq, Repr

/-- Para 3.2: documents may be listed as a category only where there is a
large number of documents all falling into that category.

Modelling choice: "a large number" is not defined; the threshold is a
parameter. -/
def ListEntry.permitted (threshold : Nat) : ListEntry → Bool
  | .single _ => true
  | .category _ n => threshold ≤ n

/-- Para 3.2's example: 50 bank statements for one account may be listed as a
category where the threshold is 50 or less. -/
example : (ListEntry.category "bank statements" 50).permitted 20 = true := rfl

/-- The number of documents an entry stands for. -/
def ListEntry.count : ListEntry → Nat
  | .single _ => 1
  | .category _ n => n

/-- Para 3.3: a document to which the order applies comes to the disclosing
party's attention on day `t` after the list has been served: a supplemental
list must be prepared and served. The condition is the one in r 31.11
(`Part31.mustNotify`). -/
abbrev supplementalListRequired (p : Proceedings) (d : Document) (t : Date) : Prop :=
  (∃ l, p.listServedOn = some l ∧ l.num ≤ t.num) ∧ mustNotify p d t

/-- Para 3.3: the duty to serve a supplemental list is the r 31.11 duty, once
a list has been served. -/
theorem supplemental_is_r31_11 (p : Proceedings) (d : Document) (t : Date)
    (h : supplementalListRequired p d t) : mustNotify p d t := h.2

/-- Para 3.3: no supplemental list is required after the proceedings end. -/
theorem no_supplemental_after_end (p : Proceedings) (d : Document) (t e : Date)
    (he : p.concludedOn = some e) (ht : e.num ≤ t.num) :
    ¬ supplementalListRequired p d t :=
  fun h => no_duty_after_conclusion p d t e he ht h.2

/-! ## Paras 4.1–4.8: the disclosure statement -/

/-- Paras 4.2 and 4.3: what the disclosure statement must or should contain
beyond r 31.10(6)–(7).

[QA pd31a-para4-3] Para 4.3 reads "his name and address and the office or
position they hold". -/
structure StatementExtras where
  /-- 4.2(1): an express statement that the party believes the extent of the
  search was reasonable in all the circumstances. -/
  statesBeliefReasonable : Bool
  /-- Whether any limits were adopted on the search for proportionality
  reasons. -/
  limitsAdopted : Bool
  /-- 4.2(2): those limits are drawn to attention. -/
  limitsIdentified : Bool
  /-- 4.2(2): the reasons for them are given. -/
  limitReasonsGiven : Bool
  /-- 4.3: where r 31.10(7) applies, the maker's name. -/
  makerName : Bool
  /-- 4.3: the maker's address. -/
  makerAddress : Bool
  /-- 4.3: the maker's office or position in the party, or the basis on
  which the maker makes the statement for the party. -/
  makerOfficeOrBasis : Bool
  deriving DecidableEq, Repr

/-- Paras 4.2 and 4.3 are met. `organisation` says whether r 31.10(7)
applies. -/
def StatementExtras.complete (x : StatementExtras) (organisation : Bool) : Bool :=
  x.statesBeliefReasonable
    && (!x.limitsAdopted || (x.limitsIdentified && x.limitReasonsGiven))
    && (!organisation || (x.makerName && x.makerAddress && x.makerOfficeOrBasis))

/-- Para 4.1: a disclosure statement complying with r 31.10 and paras 4.2–4.3. -/
def statementComplete (s : DisclosureStatement) (x : StatementExtras) (organisation : Bool) :
    Bool :=
  s.complete organisation && x.complete organisation

/-- Paras 4.1–4.3 only add to r 31.10: a statement complete under them is
complete under r 31.10(6)–(7). -/
theorem complete_implies_rule (s : DisclosureStatement) (x : StatementExtras) (o : Bool)
    (h : statementComplete s x o = true) : s.complete o = true := by
  simp only [statementComplete, Bool.and_eq_true] at h; exact h.1

/-- Para 4.2(2): a statement that adopts a proportionality limit without
giving its reasons does not comply. -/
theorem limit_needs_reasons (x : StatementExtras) (o : Bool) (hl : x.limitsAdopted = true)
    (hr : x.limitReasonsGiven = false) : x.complete o = false := by
  simp [StatementExtras.complete, hl, hr]

/-- Para 4.3: for an organisation, a statement without the maker's address
does not comply, though r 31.10(7) itself asks only for identification. -/
theorem organisation_needs_address (x : StatementExtras) (h : x.makerAddress = false) :
    x.complete true = false := by
  simp [StatementExtras.complete, h]

/-- Para 4.4: where the disclosing party has a legal representative, the
representative must endeavour to ensure that the maker of the statement
understands the duty of disclosure under Part 31 (structural: a duty to
endeavour). -/
def legalRepDutyApplies (hasLegalRep : Bool) : Bool := hasLegalRep

/-- Paras 4.5–4.6: a claim to withhold a document, or part of one, in the list
from inspection. -/
structure WithholdingStatement where
  /-- 4.5(1): states in writing that the party has the right or duty. -/
  statesRightOrDuty : Bool
  /-- 4.5(2): states the grounds. -/
  statesGrounds : Bool
  /-- 4.6: indicates the document or part to which the claim relates. -/
  indicatesDocument : Bool
  /-- 4.6: included in the disclosure statement ("should normally"). -/
  inDisclosureStatement : Bool
  deriving DecidableEq, Repr

/-- Paras 4.5–4.6: the "must" requirements are met (inclusion in the
disclosure statement is the normal place, not a condition). -/
def WithholdingStatement.valid (w : WithholdingStatement) : Bool :=
  w.statesRightOrDuty && w.statesGrounds && w.indicatesDocument

/-- Para 4.5 restates r 31.19(3) for a list of documents. A para 4.5
statement made in the list gives a claim valid under r 31.19(3)–(4). -/
def WithholdingStatement.toRule (w : WithholdingStatement) : WithholdingClaim :=
  { statedInWriting := w.statesRightOrDuty, groundsStated := w.statesGrounds,
    listServed := true, inList := w.inDisclosureStatement,
    toPersonWishingToInspect := false }

theorem valid_gives_rule_claim (w : WithholdingStatement) (h : w.valid = true)
    (hl : w.inDisclosureStatement = true) : w.toRule.valid := by
  simp only [WithholdingStatement.valid, Bool.and_eq_true] at h
  exact ⟨h.1.1, h.1.2, by simp [WithholdingStatement.toRule, hl]⟩

/-- Paras 4.7–4.8: who signs a disclosure statement. -/
inductive Signatory
  /-- The party itself (r 31.10(6)), or for an organisation a person within
  r 31.10(7). -/
  | party
  /-- 4.7: an insurer, with or without a financial interest in the result of
  proceedings brought by or against the party. -/
  | insurer (financialInterest : Bool)
  /-- 4.7: the Motor Insurers' Bureau, with or without such an interest. -/
  | mib (financialInterest : Bool)
  /-- 4.8: the Official Solicitor, acting or not as litigation friend of a
  child or protected party. -/
  | officialSolicitor (litigationFriend : Bool)
  /-- 4.8: the Official Solicitor's legal representative. -/
  | officialSolicitorRep (litigationFriend : Bool)
  /-- Anyone else. -/
  | other
  deriving DecidableEq, Repr

/-- Paras 4.7–4.8: the signatory may sign. -/
def Signatory.maySign : Signatory → Bool
  | .party => true
  | .insurer fi => fi
  | .mib fi => fi
  | .officialSolicitor lf => lf
  | .officialSolicitorRep lf => lf
  | .other => false

/-- Para 4.7: r 31.10(7) and para 4.3 apply to an insurer or the Motor
Insurers' Bureau that makes the statement, as if it were an organisation. -/
def Signatory.treatedAsOrganisation : Signatory → Bool
  | .insurer _ => true
  | .mib _ => true
  | _ => false

/-- Para 4.7: an insurer signing must give the maker's name, address and
position under para 4.3, whatever the party itself is. -/
theorem insurer_must_identify (fi : Bool) (x : StatementExtras) (h : x.makerName = false) :
    x.complete (Signatory.insurer fi).treatedAsOrganisation = false := by
  simp [StatementExtras.complete, Signatory.treatedAsOrganisation, h]

/-- An insurer without a financial interest in the result may not sign. -/
theorem insurer_needs_interest : (Signatory.insurer false).maySign = false := rfl

/-! ## Paras 5.1–5.5: specific disclosure -/

/-- Paras 5.1–5.3: an application for specific disclosure (r 31.12). -/
structure SpecificApplication where
  /-- 5.1: the applicant believes the disclosure given is inadequate. -/
  believesInadequate : Bool
  /-- 5.2: the notice specifies the order the applicant will ask for. -/
  specifiesOrder : Bool
  /-- 5.2: the application is supported by evidence. -/
  supportedByEvidence : Bool
  /-- 5.3: the grounds are set out in the notice. -/
  groundsInNotice : Bool
  /-- 5.3: the grounds are set out in the evidence filed in support. -/
  groundsInEvidence : Bool
  deriving DecidableEq, Repr

/-- Paras 5.2–5.3: the application is properly made. -/
def SpecificApplication.complies (a : SpecificApplication) : Bool :=
  a.specifiesOrder && a.supportedByEvidence && (a.groundsInNotice || a.groundsInEvidence)

/-- Para 5.3: the grounds may be in either place, but must be in one. -/
theorem grounds_somewhere (a : SpecificApplication) (h1 : a.groundsInNotice = false)
    (h2 : a.groundsInEvidence = false) : a.complies = false := by
  simp [SpecificApplication.complies, h1, h2]

/-- Para 5.4: the court decides on all the circumstances and the overriding
objective; where it concludes that the respondent has failed adequately to
comply with an order for disclosure, it "will usually" make the order needed
to secure compliance. The function says whether that usual course applies;
it does not decide the application. -/
def usualOrderApplies (failedAdequatelyToComply : Bool) : Bool := failedAdequatelyToComply

/-- Para 5.5: the parts of an order for a search for documents that may help
the applicant's case or damage the respondent's, or lead to a train of
enquiry. They are the orders in r 31.12(2)(b) and (c). -/
def trainOfInquiryOrder : List SpecificDisclosure := [.search, .discloseFound]

/-- Para 5.5 orders are within the orders r 31.12(2) allows, and do not
include r 31.12(2)(a). -/
theorem para5_5_within_r31_12 :
    SpecificDisclosure.discloseSpecified ∉ trainOfInquiryOrder := by decide

/-- Para 5.5(1): the documents the search is for. -/
def para5_5Target (d : Document) : Bool := d.trainOfInquiry

/-! ## Paras 6.1–6.2: claims to withhold -/

/-- Para 6.1: making a claim to withhold inspection needs no application;
challenging one needs an application under r 31.19(5), which must be
supported by evidence (r 31.19(7), `Part31.mayApplyToChallenge`). -/
def claimNeedsApplication : Bool := false

/-- Para 6.1: a challenge is possible only once a claim has been made. -/
theorem challenge_needs_claim (e : Bool) : ¬ mayApplyToChallenge false e := by
  rintro ⟨h, -⟩; cases h

/-- Para 6.2: the procedure for withholding disclosure of a document's
existence is the public interest application under r 31.19(1) and (6)
(`Part31.PublicInterestApplication`). -/
abbrev para6_2Application := PublicInterestApplication

/-! ## Paras 7.1–7.2: documents mentioned in an expert's report -/

/-- Para 7.1: before applying under r 31.14(2), a party should ask informally;
inspection should be given by agreement unless the request is unreasonable. -/
def inspectionByAgreementExpected (requestUnreasonable : Bool) : Bool := !requestUnreasonable

/-- Para 7.2: where the report refers to a large number or volume of documents
which it would be burdensome to copy or collate, the court will order
inspection only if satisfied that it is necessary for the just disposal of
the proceedings and the party cannot reasonably obtain the documents from
another source. -/
abbrev mayOrderExpertDocInspection (burdensome necessary obtainableElsewhere : Bool) : Prop :=
  burdensome = false ∨ (necessary = true ∧ obtainableElsewhere = false)

/-- Para 7.2: for a burdensome set the court cannot order inspection of
documents the party can reasonably get elsewhere. -/
theorem burdensome_elsewhere_refused (n : Bool) :
    ¬ mayOrderExpertDocInspection true n true := by
  rintro (h | ⟨-, h⟩) <;> cases h

/-- Para 7.1 rests on r 31.14(2): a document mentioned in an expert's report
is not inspectable as of right. -/
theorem expert_docs_not_as_of_right :
    MentionedIn.expertReport.inspectableAsOfRight = false := expert_report_needs_application

/-! ## Para 8: false disclosure statements

Para 8 draws attention to r 31.23 and Part 81 (`Part31.FalseStatement`).
[QA pd31a-para8] The paragraph ends with two full stops. -/

/-- Para 8: an honest statement is outside r 31.23. -/
theorem para8_honest (f : FalseStatement) (h : f.honestBelief = true) :
    ¬ f.mayBringContempt := honest_mistake_no_contempt f h

/-! ## Annex: form of disclosure statement -/

/-- The Annex: the parts of the form of disclosure statement. -/
structure AnnexStatement where
  /-- Identifies the maker, and for an organisation why the maker is the
  appropriate person. -/
  identifiesMaker : Bool
  explainsWhyAppropriate : Bool
  /-- States that a reasonable and proportionate search was carried out under
  the order made on the stated date. -/
  statesReasonableSearch : Bool
  /-- States what was not searched (date, place, category, electronic). -/
  statesLimits : Bool
  /-- Lists what electronic sources were searched and to what extent. -/
  statesElectronicSearch : Bool
  /-- Certifies understanding of the duty of disclosure. -/
  certifiesUnderstanding : Bool
  /-- Certifies that to the best of the maker's knowledge the duty has been
  carried out. -/
  certifiesCompliance : Bool
  /-- Certifies that the list is complete. -/
  certifiesListComplete : Bool
  deriving DecidableEq, Repr

/-- The Annex form as a disclosure statement under r 31.10(6)–(7). -/
def AnnexStatement.toRule (a : AnnexStatement) : DisclosureStatement :=
  { setsOutSearch := a.statesReasonableSearch && a.statesLimits && a.statesElectronicSearch,
    certifiesUnderstanding := a.certifiesUnderstanding,
    certifiesCompliance := a.certifiesCompliance,
    identifiesMaker := a.identifiesMaker,
    explainsWhyAppropriate := a.explainsWhyAppropriate,
    byNonPartyUnderPD := false }

/-- The Annex form, completed in full. -/
def AnnexStatement.full : AnnexStatement := ⟨true, true, true, true, true, true, true, true⟩

/-- A completed Annex form meets r 31.10(6) and, for an organisation,
r 31.10(7). -/
theorem annex_meets_rule (o : Bool) : AnnexStatement.full.toRule.complete o = true := by
  cases o <;> rfl

/-! ## Dated examples -/

/-- A document in the party's possession that adversely affects its own case. -/
def lateLetter : Document :=
  { recordsInformation := true, controlNow := ⟨true, false, false⟩,
    controlPast := ⟨true, false, false⟩, reliedOn := false, adverseToOwnCase := true,
    adverseToAnotherCase := false, supportsAnotherCase := false, requiredByPD := false,
    trainOfInquiry := false }

/-- A list served on Wednesday 3 March 2027; the proceedings end on Wednesday
1 September 2027. -/
def proceedings : Proceedings :=
  ⟨some (Date.ofYMD 2027 3 3), some (Date.ofYMD 2027 9 1)⟩

/-- The letter comes to light on Monday 10 May 2027: a supplemental list is
required (para 3.3). -/
example : supplementalListRequired proceedings lateLetter (Date.ofYMD 2027 5 10) := by decide

/-- If it comes to light on Thursday 2 September 2027, after the end of the
proceedings, none is required. -/
example : ¬ supplementalListRequired proceedings lateLetter (Date.ofYMD 2027 9 2) := by decide

/-- If it comes to light on Monday 1 March 2027, before any list is served, the
duty is the r 31.11 duty to notify, and para 3.3 does not yet apply. -/
example : ¬ supplementalListRequired proceedings lateLetter (Date.ofYMD 2027 3 1) := by decide
example : mustNotify proceedings lateLetter (Date.ofYMD 2027 3 1) := by decide

/-- A search limited to documents created on or after 1 January 2020 does not
reach a letter of 31 December 2019. -/
example : (SearchLimit.before (Date.ofYMD 2020 1 1)).excludesCreatedOn
    (Date.ofYMD 2019 12 31) = true := by decide

end PD31A
end CPR
