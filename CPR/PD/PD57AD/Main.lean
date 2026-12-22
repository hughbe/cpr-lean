import CPR.Part31.Main
import CPR.Part57A.Main

/-!
# Practice Direction 57AD: Disclosure in the Business and Property Division

Supplements CPR Part 57A.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part-57a-business-and-property-courts/practice-direction-57ad-disclosure-in-the-business-and-property-courts>,
page "Updated: Thursday, 29 September 2022", as served on 18 December 2026.
The page heading is "PRACTICE DIRECTION 57AD – DISCLOSURE IN THE BUSINESS
AND PROPERTY DIVISION"; the address still says "business-and-property-courts".
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026)
through `CPR/Part31` and `CPR/Part57A`, and for rr 31.16, 31.17, 31.19 and
31.22 from the rule pages on legislation.gov.uk.

The practice direction is in four files, each of which type-checks on its
own:
* `CPR/PD/PD57AD/Main.lean` (this file): paras 1–5 and Appendix 1;
* `CPR/PD/PD57AD/Extended.lean`: paras 6–11 (Extended Disclosure, Issues
  for Disclosure, the Models, the Disclosure Review Document, Disclosure
  Guidance);
* `CPR/PD/PD57AD/Compliance.lean`: paras 12–23 and Section II (the text of
  rr 31.16–31.19 and 31.22);
* `CPR/PD/PD57AD/LessComplex.lean`: Appendices 3, 5 and 7 (Certificate of
  Compliance, Less Complex Claims and the timetable for their Disclosure
  Review Document).

| Para | Subject | Status |
|------|---------|--------|
| 1.1–1.3 | Scope; commencement on 1 October 2022; earlier orders and transfers | formalised |
| 1.4–1.5 | Proceedings excluded unless ordered; the Patents Court | formalised |
| 1.6–1.9 | Precedence; definitions; Part 31 disapplied except Section II | formalised (linked to `Part31`) |
| 1.10–1.12 | Less Complex Claims; multi-party cases; Part 8 claims | formalised (1.11 structural) |
| 2.1–2.6 | Principles; meaning of "document" | formalised (2.1, 2.3 structural) |
| 2.7–2.9 | "Adverse", "known adverse documents", awareness of an organisation | formalised (linked to r 31.6) |
| 3.1–3.4 | Disclosure Duties of parties and of legal representatives | formalised |
| 4.1–4.5 | Preservation of documents | formalised |
| 5.1–5.7 | Initial Disclosure: contents, exceptions, volume limit, service out | formalised |
| 5.8–5.14 | Agreements to dispense; applications; complaints | formalised (5.13–5.14 structural) |
| 6.1–6.7 | Extended Disclosure; reasonable and proportionate; factors | formalised (6.6–6.7 structural) (`Extended.lean`) |
| 6.8–6.11 | Court control; variation of periods | formalised (`Extended.lean`) |
| 7.1–7.16 | Issues for Disclosure: 28, 42 and 21 days | formalised (7.7, 7.8, 7.12, 7.16 structural) (`Extended.lean`) |
| 8.1–8.3 | The Disclosure Models A–E | formalised (`Extended.lean`) |
| 9.1–9.10 | Known adverse documents: timing, 60 days; searches; orders | formalised (`Extended.lean`) |
| 10.1–10.9 | Disclosure Review Document: 14, 5 and 2 days | formalised (`Extended.lean`) |
| 11.1–11.6 | Disclosure Guidance: 60 and 30 minutes | formalised (`Extended.lean`) |
| 12.1–12.6 | Complying with an order for Extended Disclosure | formalised (`Compliance.lean`) |
| 13.1–13.5 | Production of documents | formalised (`Compliance.lean`; 13.2, 13.5 structural) |
| 14.1–14.3 | Right to withhold production | formalised (`Compliance.lean`) |
| 15 | Confidentiality | formalised (`Compliance.lean`) |
| 16.1–16.2 | Redaction | formalised (`Compliance.lean`) |
| 17.1–17.3 | Failure adequately to comply | formalised (`Compliance.lean`) |
| 18.1–18.5 | Varying an order for Extended Disclosure | formalised (`Compliance.lean`) |
| 19.1–19.2 | Privileged document produced inadvertently | formalised (`Compliance.lean`, linked to r 31.20) |
| 20.1–20.2 | Sanctions | formalised (`Compliance.lean`) |
| 21.1–21.4 | Documents referred to in evidence | formalised (`Compliance.lean`, compared with r 31.14) |
| 22.1–22.2 | Cost estimates; the budget form | formalised (`Compliance.lean`) |
| 23.1 | Contempt for a false Disclosure Certificate | structural (`Compliance.lean`) |
| Section II | Text of rr 31.16, 31.17, 31.18, 31.19 (part) and 31.22 | formalised (`Compliance.lean`, linked to `Part31`) |
| App 1 | Definitions for Section I | formalised |
| App 2, 4, 6 | Disclosure Review Document, Disclosure Certificate, Less Complex Claims DRD (PDF forms) | structural |
| App 3 | Certificate of Compliance | formalised (`LessComplex.lean`) |
| App 5 paras 1–9 | Designating Less Complex Claims; £1,000,000 | formalised (`LessComplex.lean`) |
| App 5 paras 10–11 | Simplified procedure: Models A, B and D only | formalised (`LessComplex.lean`) |
| App 7 | Explanatory notes; timetable, Steps 1–7 | formalised (`LessComplex.lean`) |

Counts (rows of the table): 34 formalised, 0 partial, 2 structural, 0
omitted.

## Source check

The rules cited (rr 11(7)(b), 31.6, 31.16–31.22, 35.10(4), 57A.1, 57A.2)
are read from legislation.gov.uk to 14 December 2026. Points in the text:

* [QA pd57ad-para1-8] Paras 1.6 and 1.8 provide that the practice
  direction takes precedence over "other provisions of the rules" and that
  Part 31 (other than the rules set out in Section II) does not apply. No
  rule says so: r 31.1(2) applies Part 31 to all claims except those on the
  small claims track, and r 57A.2(2) requires the parties to comply with
  the practice directions under Part 57A without disapplying any rule.
  Pilot practice directions have r 51.2 for this purpose; PD 57AD is not a
  pilot (`part31Applies`).
* [QA pd57ad-para1-2] Paras 1.2 and 1.3 still say "the Business and
  Property Courts of England and Wales" and "a Business and Property
  Court", where para 1.1, the heading and r 57A.1 (as substituted from
  1 October 2026 by S.I. 2026/817) speak of the Business and Property
  Division (`Proceedings.applies`).
* [QA pd57ad-para5-3] Para 5.3(3) counts "documents referred to at
  paragraph 5.4(3)(a)". Para 5.4(3) has no sub-paragraph (a); the documents
  already provided to the other party are those of para 5.4(2)(a)
  (`volumeExceeded`).
* [QA pd57ad-app1-para1-5] Appendix 1 para 1.5 defines a "Disclosure
  Certificate" by "the form set out in Appendix 3". Appendix 3 is the
  Certificate of Compliance; the Disclosure Certificate is Appendix 4, as
  para 12.1(1) says (`Form`).
* [QA pd57ad-app1-para1-12] Appendix 1 para 1.12 refers to "an adverse
  document (as defined at paragraph 2.6)". "Adverse" is defined in para
  2.7; para 2.6 is about electronic information (`isNarrative`).
* [QA pd57ad-contents] The contents table does not match the body
  headings for para 2 and for Appendices 1, 5, 6 and 7 (`Form`).
* [QA pd57ad-para10-8] Para 10.8 dispenses with the Certificate of
  Compliance "where a Disclosure Review Document has been dispensed with
  under paragraph 10.5". Para 10.5 does not provide for dispensing with
  the Disclosure Review Document (`Extended.lean`:
  `certificateOfComplianceRequired`).
* [QA pd57ad-para22-2] Para 22.2 refers to "Form H". The costs budget form
  is Precedent H (PD 3D para 4(a)) (`Compliance.lean`: `BudgetForm`).
* [QA pd57ad-r31-17-3-b] Section II prints r 31.17(3)(b) as "dispose
  fairly of the proceedings"; r 31.17(3)(b) reads "dispose fairly of the
  claim" (`Compliance.lean`: `NonPartyCondition`).
* [QA pd57ad-section2-wording] Section II prints rr 31.16(4)(b), 31.16(5)(a),
  31.17(4)(b) and 31.17(5)(a) as they read before S.I. 2026/817 substituted
  "them", "their" and "they claim" from 1 October 2026
  (`Compliance.lean`: `section2Wording`).
* [QA pd57ad-r31-22-4] Section II stops r 31.22(4) after "served by another
  party pursuant", omitting "to Practice Direction 31B is to be treated as
  if it is a document which has been disclosed" (`Compliance.lean`:
  `drdTreatedAsDisclosed`).
* [QA pd57ad-app7-para10-1] Appendix 7 says the List of Issues for
  Disclosure must be completed "in all cases where a LCCDRD is required
  under paragraph 10.1 of Appendix 5". Appendix 5 para 10.1 limits the
  Models; it is para 10.2 that requires the Less Complex Claims Disclosure
  Review Document (`LessComplex.lean`: `lccdrdRequired`).
* [QA pd57ad-app7-step3] Step 3 of the Appendix 7 timetable reads "the
  reasons why it disagrees with the Issues for Disclosure or Models
  proposals of the other party the reasons for the alternative proposals it
  is proposing"; a word joining the two phrases is missing
  (`LessComplex.lean`: `Step3Response`).
* [QA pd57ad-app7-step1] Step 1 of the Appendix 7 timetable asks each party
  whether it is likely to request "Extended Disclosure Models A, B and/or
  D". Para 7.1, Appendix 5 para 10.3 and Step 2 depend on a request for
  search-based Extended Disclosure, which in a Less Complex Claim is Model D
  only (`LessComplex.lean`: `Step`).
* [QA pd57ad-slips] Para 9.9 and Appendix 1 para 1.13 end with a semicolon.
  Para 11.2 prints "Disclosure Guidance ." with a space before the full
  stop, para 7.12 prints "need not contain / include a list", and Step 2 of
  the Appendix 7 timetable prints "(i.e. Models D)".

r 2.8 applies to periods in practice directions (r 2.8(1)(b)). The periods
in this practice direction of 5 days or less (para 10.7: 5 days; para 10.8
and Appendix 7 Step 7: two days) exclude Saturdays, Sundays, bank holidays,
Christmas Day and Good Friday (r 2.8(4)). The longer periods (14, 21, 28,
42 and 60 days) count every day.
-/

namespace CPR
namespace PD57AD

open Date Part02 Calendar

/-! ## Para 1: scope -/

/-- Para 1.2: the Commencement Date. -/
def commencementDate : Date := Date.ofYMD 2022 10 1

/-- Para 1.4: proceedings to which the practice direction does not apply
unless the court orders otherwise. -/
inductive Exclusion
  /-- (1) a Competition claim as defined in PD 31C. -/
  | competitionClaim
  /-- (2) a Public Procurement claim. -/
  | publicProcurement
  /-- (3) proceedings within the Intellectual Property and Enterprise
  Court. -/
  | ipec
  /-- (4) proceedings within the Admiralty Court. -/
  | admiraltyCourt
  /-- (5) proceedings within the Shorter and Flexible Trials Schemes
  (PD 57AB). -/
  | shorterFlexibleTrials
  /-- (6) proceedings within a fixed costs or capped costs regime. -/
  | fixedOrCappedCosts
  /-- (7) claims proceeding under Part 8. -/
  | part8
  deriving DecidableEq, Repr

/-- The facts that decide whether the practice direction applies. -/
structure Proceedings where
  /-- Where in the High Court the proceedings are (r 57A.1). -/
  seat : Part57A.HighCourtSeat
  /-- Para 1.4: the exclusions that apply to the proceedings. -/
  exclusions : List Exclusion
  /-- Para 1.4: the court has ordered that the practice direction applies
  despite an exclusion. -/
  orderedToApply : Bool
  deriving DecidableEq, Repr

/-- Paras 1.1, 1.2 and 1.4: the practice direction applies to proceedings in
the Business and Property Division (r 57A.1(c)) that are not excluded by
para 1.4, unless the court orders that it applies to excluded proceedings.

[QA pd57ad-para1-2] Para 1.2 describes the proceedings as those "in the
Business and Property Courts of England and Wales", and para 1.3 speaks of
transfer "into a Business and Property Court". Both are read as referring
to the Business and Property Division of r 57A.1(c). -/
abbrev Proceedings.applies (p : Proceedings) : Prop :=
  p.seat.inBPD = true ∧ (p.exclusions = [] ∨ p.orderedToApply = true)

/-- Proceedings outside the Division (for example in the King's Bench
Division in London) are outside the practice direction. -/
theorem outside_division (p : Proceedings) (h : p.seat = .otherLondon) : ¬ p.applies := by
  rintro ⟨h', -⟩; simp [h, Part57A.HighCourtSeat.inBPD, Part57A.HighCourtSeat.isRollsBuildingBPD,
    Part57A.HighCourtSeat.isBPDDR] at h'

/-- A Part 8 claim in the Division is outside the practice direction unless
the court orders otherwise (para 1.4(7)); para 1.12 then governs an
application for a disclosure order. -/
theorem part8_needs_order (p : Proceedings) (h : Exclusion.part8 ∈ p.exclusions)
    (ho : p.orderedToApply = false) : ¬ p.applies := by
  rintro ⟨-, h' | h'⟩
  · rw [h'] at h; cases h
  · simp_all

/-- Para 1.3: an order for disclosure made before the Commencement Date, or
before transfer into the Division, stands unless varied or set aside. -/
def earlierOrderStands (variedOrSetAside : Bool) : Bool := !variedOrSetAside

/-- Para 1.3: an order made under the practice direction stands after
transfer out of the Division until the transferee court makes another
order. -/
def orderStandsAfterTransferOut (transfereeOrdered : Bool) : Bool := !transfereeOrdered

/-- Para 1.5: in the Patents Court, disclosure may be wider than PD 63
para 6.1 provides only if the court expressly orders it. -/
abbrev patentsDisclosureMayExceedPD63 (expressOrder : Bool) : Prop := expressOrder = true

/-! ## Paras 1.6–1.9: relation to Part 31 -/

/-- Paras 1.8 and Section II: the rules of Part 31 that apply to
proceedings within the practice direction. -/
def section2Rules : List String := ["31.16", "31.17", "31.18", "31.19", "31.22"]

/-- Para 1.8: whether rule `r` of Part 31 applies to proceedings within the
practice direction.

[QA pd57ad-para1-8] On legislation.gov.uk, r 31.1(2) applies the whole of
Part 31 to every claim not on the small claims track. The disapplication is
made by para 1.8 alone. -/
def part31Applies (withinPD : Bool) (r : String) : Bool :=
  !withinPD || section2Rules.contains r

/-- Standard disclosure (r 31.6) and the menu of r 31.5(7) do not apply
within the practice direction. -/
example : part31Applies true "31.6" = false ∧ part31Applies true "31.5" = false ∧
    part31Applies true "31.16" = true ∧ part31Applies false "31.6" = true := by decide

/-- Para 1.8 against r 31.1(2): read by itself, Part 31 applies to a
multi-track claim in the Division, while para 1.8 disapplies r 31.6. -/
example : Part31.partApplies .multi ∧ part31Applies true "31.6" = false := by decide

/-- Para 1.9: in the Section II rules a reference to an Electronic
Documents Questionnaire is read as a reference to the Disclosure Review
Document. -/
inductive Questionnaire
  | electronicDocumentsQuestionnaire
  | disclosureReviewDocument
  deriving DecidableEq, Repr

def readQuestionnaire (withinPD : Bool) : Questionnaire → Questionnaire
  | .electronicDocumentsQuestionnaire =>
    if withinPD then .disclosureReviewDocument else .electronicDocumentsQuestionnaire
  | q => q

/-- Para 1.12: a party seeking a disclosure order in a Part 8 claim serves
and files a List of Issues for Disclosure and the Models proposed for each
issue. -/
structure Part8DisclosureApplication where
  listOfIssues : Bool
  modelsForEachIssue : Bool
  deriving DecidableEq, Repr

def Part8DisclosureApplication.complies (a : Part8DisclosureApplication) : Bool :=
  a.listOfIssues && a.modelsForEachIssue

/-! ## Para 2 and Appendix 1: documents, control, adverse documents -/

/-- Para 2.2 and paras 2.5–2.6: forms that a "document" may take. Every one
is a record containing information (r 31.4). -/
inductive DocumentForm
  | paper
  | electronic
  | email
  | textMessage
  | socialMedia
  | voicemail
  | recording
  /-- 2.6: information on servers and back-up systems. -/
  | backup
  /-- 2.6: electronic information that has been "deleted". -/
  | deleted
  /-- 2.6: metadata and other embedded data. -/
  | metadata
  deriving DecidableEq, Repr

/-- Appendix 1 para 1.1: "control" has the three limbs of r 31.8(2), so the
r 31.8 structure is reused. -/
abbrev Control := Part31.Control

/-- A document, as it stands for one party, with the facts para 2 adds to
those of r 31.6. -/
structure Doc where
  /-- The r 31.4, r 31.6 and r 31.8 facts. -/
  doc : Part31.Document
  /-- The document is privileged. -/
  privileged : Bool
  /-- Para 2.8: the party is actually aware, without further search, that
  the document is or was in its control and is adverse. -/
  partyAware : Bool
  /-- Appendix 1 para 1.12: the document is relevant only to the background
  or context of material facts or events, and not directly to the Issues
  for Disclosure. -/
  backgroundOnly : Bool
  deriving DecidableEq, Repr

namespace Doc

/-- Para 2.7: a document is "adverse" if it contradicts or materially
damages the disclosing party's contention or version of events, or
supports that of an opposing party, on an issue in dispute (whether or not
an agreed Issue for Disclosure). -/
def isAdverse (d : Doc) : Bool := d.doc.adverseToOwnCase || d.doc.supportsAnotherCase

/-- Para 2.8: a "known adverse document" is one that is not privileged and
that the party is actually aware is or was in its control and is
adverse. -/
def isKnownAdverse (d : Doc) : Bool :=
  !d.privileged && d.partyAware && d.doc.everInControl && d.isAdverse

/-- Appendix 1 para 1.12: a Narrative Document. An adverse document is never
a Narrative Document.

[QA pd57ad-app1-para1-12] Para 1.12 says "adverse" is defined "at paragraph
2.6"; the definition is in para 2.7 (`isAdverse`). -/
def isNarrative (d : Doc) : Bool := d.backgroundOnly && !d.isAdverse

theorem adverse_not_narrative (d : Doc) (h : d.isAdverse = true) : d.isNarrative = false := by
  simp [isNarrative, h]

/-- **Para 2.8 against r 31.6**: every known adverse document that is a
document within r 31.4 falls within standard disclosure under r 31.6(b). -/
theorem knownAdverse_within_standard (d : Doc) (hd : d.doc.isDocument)
    (h : d.isKnownAdverse = true) : d.doc.withinStandardDisclosure := by
  simp only [isKnownAdverse, isAdverse, Bool.and_eq_true, Bool.not_eq_eq_eq_not,
    Bool.not_true, Bool.or_eq_true] at h
  obtain ⟨⟨⟨-, -⟩, hc⟩, ha⟩ := h
  refine ⟨hd, hc, ?_⟩
  simp only [Part31.Document.inStandardCategory, Part31.Document.inB, Bool.or_eq_true]
  rcases ha with h | h <;> simp [h]

/-- A document that adversely affects only another party's case (r 31.6(b)(ii))
is within standard disclosure but is not "adverse" under para 2.7. -/
example : let d : Doc :=
    ⟨⟨true, ⟨true, false, false⟩, ⟨false, false, false⟩, false, false, true, false, false, false⟩,
      false, true, false⟩
    d.doc.withinStandardDisclosure ∧ d.isAdverse = false := by decide

/-- A privileged document is never a known adverse document. -/
theorem privileged_not_known (d : Doc) (h : d.privileged = true) : d.isKnownAdverse = false := by
  simp [isKnownAdverse, h]

end Doc

/-- Para 2.9: a company or organisation is aware if any person with
accountability or responsibility for the events, the circumstances or the
conduct of the proceedings is aware. `responsiblePersonsAware` lists, for
each such person, whether that person is aware. Reasonable steps must also
be taken to check with such persons who have left; the model treats that
duty as structural. -/
def organisationAware (responsiblePersonsAware : List Bool) : Bool :=
  responsiblePersonsAware.any id

theorem one_person_enough (l : List Bool) : organisationAware (true :: l) = true := rfl

/-! ## Para 3: Disclosure Duties -/

/-- Para 3.1: the Disclosure Duties of a person who knows that it is or may
become a party. Each field records whether the duty was performed. -/
structure DisclosureDuties where
  /-- (1) reasonable steps to preserve documents in its control that may be
  relevant to any issue. -/
  preserves : Bool
  /-- (2) known adverse documents (not privileged) disclosed by the times in
  paras 9.1–9.3, whether or not any order is made. -/
  disclosesKnownAdverse : Bool
  /-- (3) complies with any order for disclosure. -/
  compliesWithOrders : Bool
  /-- (4) searches in a responsible and conscientious manner. -/
  searchesResponsibly : Bool
  /-- (5) acts honestly in giving disclosure and reviewing the other party's. -/
  actsHonestly : Bool
  /-- (6) uses reasonable efforts to avoid providing documents irrelevant to
  the Issues for Disclosure. -/
  avoidsIrrelevant : Bool
  deriving DecidableEq, Repr

def DisclosureDuties.met (d : DisclosureDuties) : Bool :=
  d.preserves && d.disclosesKnownAdverse && d.compliesWithOrders && d.searchesResponsibly
    && d.actsHonestly && d.avoidsIrrelevant

/-- Para 3.2: the duties of legal representatives. Each field records
whether the duty was performed. -/
structure RepresentativeDuties where
  /-- (1) reasonable steps to preserve documents within their control. -/
  preserves : Bool
  /-- (2) reasonable steps to advise and assist the party to comply. -/
  advisesParty : Bool
  /-- (3) liaise and cooperate with the other parties' representatives. -/
  cooperates : Bool
  /-- (4) act honestly. -/
  actsHonestly : Bool
  /-- (5) review the party's claims to privilege. -/
  reviewsPrivilegeClaims : Bool
  deriving DecidableEq, Repr

def RepresentativeDuties.met (d : RepresentativeDuties) : Bool :=
  d.preserves && d.advisesParty && d.cooperates && d.actsHonestly && d.reviewsPrivilegeClaims

/-- Para 3.3: the duties continue until the proceedings (including any
appeal) are concluded or it is clear there will be no proceedings. -/
def dutiesContinue (concluded noProceedingsClear : Bool) : Bool :=
  !concluded && !noProceedingsClear

/-- Para 3.1(2): the duty to disclose known adverse documents exists
whether or not an order is made. -/
def knownAdverseDutyArises (_orderMade : Bool) (d : Doc) : Bool := d.isKnownAdverse

theorem duty_without_order (d : Doc) (h : d.isKnownAdverse = true) :
    knownAdverseDutyArises false d = true := h

/-- Para 3.4: a known adverse document that has not been located is
disclosed by disclosing that fact, subject to further order. -/
inductive AdverseDisclosure
  /-- The document is produced or listed. -/
  | document
  /-- The fact of the document is disclosed (para 3.4). -/
  | factOnly
  deriving DecidableEq, Repr

def adverseDisclosureSuffices (located : Bool) : AdverseDisclosure → Bool
  | .document => true
  | .factOnly => !located

/-! ## Para 4: preservation of documents -/

/-- Para 4.2: what the preservation duty under paras 3.1(1) and 3.2(1)
includes. -/
structure Preservation where
  /-- (1) relevant deletion or destruction processes are suspended. -/
  processesSuspended : Bool
  /-- (2) reasonable grounds exist for believing that employees or former
  employees hold disclosable documents not also in the party's possession. -/
  employeesMayHold : Bool
  /-- (2) written notification sent to them. -/
  employeesNotified : Bool
  /-- (3) reasonable steps taken so that agents or third parties holding
  documents for the party do not delete or destroy them. -/
  agentsInstructed : Bool
  deriving DecidableEq, Repr

def Preservation.complies (p : Preservation) : Bool :=
  p.processesSuspended && (!p.employeesMayHold || p.employeesNotified) && p.agentsInstructed

/-- Para 4.3: the contents of a written notification under para 4.2. -/
structure PreservationNotice where
  /-- (1) identifies the documents or classes to be preserved. -/
  identifiesDocuments : Bool
  /-- (2) tells the recipient not to delete or destroy them and to take
  reasonable steps to preserve them. -/
  instructsPreservation : Bool
  deriving DecidableEq, Repr

def PreservationNotice.complete (n : PreservationNotice) : Bool :=
  n.identifiesDocuments && n.instructsPreservation

/-- Para 4.4: what legal representatives must do within a reasonable period
of being instructed. -/
structure RepresentativePreservation where
  /-- (1) the client is told of the need to preserve and of para 3.1. -/
  clientNotified : Bool
  /-- (2) written confirmation is obtained that the para 4.2–4.3 steps have
  been taken. -/
  writtenConfirmation : Bool
  deriving DecidableEq, Repr

def RepresentativePreservation.complies (r : RepresentativePreservation) : Bool :=
  r.clientNotified && r.writtenConfirmation

/-- Para 4.5: each party confirms in writing, when serving its particulars
of claim or defence, that steps have been taken to preserve documents.
`confirmedOn` is the date of the written confirmation, if any. -/
abbrev preservationConfirmedInTime (statementServed : Date) (confirmedOn : Option Date) : Prop :=
  confirmedOn = some statementServed

/-! ## Para 5: Initial Disclosure -/

/-- Para 5.1: an Initial Disclosure List of Documents and the copies with
it. -/
structure InitialDisclosure where
  /-- (1) the key documents relied on in support of the claims or defences,
  including those referred to in the statement of case. -/
  keyReliedOn : Bool
  /-- (2) the key documents necessary to enable the other parties to
  understand the claim or defence they have to meet. -/
  keyNecessary : Bool
  /-- The list is accompanied by copies of the documents. -/
  copiesProvided : Bool
  /-- Para 5.5: the copies are in electronic form (unless otherwise ordered
  or agreed). -/
  electronic : Bool
  deriving DecidableEq, Repr

def InitialDisclosure.complete (i : InitialDisclosure) : Bool :=
  i.keyReliedOn && i.keyNecessary && i.copiesProvided && i.electronic

/-- Para 5.3(3): the volume limits, as agreed by the parties (by default
1,000 pages or 200 documents). -/
structure VolumeLimit where
  pages : Nat := 1000
  documents : Nat := 200
  deriving DecidableEq, Repr

/-- Para 5.3(3): whether Initial Disclosure by any party would exceed the
limit. `pages` and `documents` count, after removing duplicates, the
documents in page form that Initial Disclosure would provide, including the
documents already provided to the other party (para 5.4(2)(a)).

[QA pd57ad-para5-3] Para 5.3(3) says "documents referred to at paragraph
5.4(3)(a)"; para 5.4(3) has no sub-paragraph (a), and the documents meant
are those of para 5.4(2)(a).

Modelling choice: "more than ... whichever is the larger of 1000 pages or
200 documents" is read as exceeding both figures, so that the larger of the
two measures is the one that counts. "About" is not modelled. -/
def volumeExceeded (l : VolumeLimit) (pages documents : Nat) : Bool :=
  decide (l.pages < pages) && decide (l.documents < documents)

/-- Two hundred documents or fewer never exceed the default limit, however
many pages they have. -/
theorem few_documents_never_exceed (p n : Nat) (h : n ≤ 200) :
    volumeExceeded {} p n = false := by
  simp [volumeExceeded]; omega

/-- Para 5.3(3): 150 documents running to 3,000 pages stay within the
limit; 250 documents running to 1,200 pages exceed it. -/
example : volumeExceeded {} 3000 150 = false ∧ volumeExceeded {} 1200 250 = true := by decide

/-- Para 5.3: the facts that decide whether Initial Disclosure is
required. -/
structure InitialFacts where
  /-- Para 5.1: the statement of case is a Part 7 claim form without
  particulars of claim. -/
  claimFormWithoutParticulars : Bool
  /-- 5.3(1): the parties have agreed to dispense with it (para 5.8). -/
  agreedToDispense : Bool
  /-- Para 5.8: the court has set the agreement aside. -/
  agreementSetAside : Bool
  /-- 5.3(2): the court has ordered that it is not required (para 5.10). -/
  courtDispensed : Bool
  /-- 5.3(3): a party has stated in writing, in good faith, that the volume
  limit would be exceeded. -/
  volumeStatement : Bool
  /-- Para 5.6: the statement of case is to be served on this defendant out
  of the jurisdiction. -/
  servedOutOfJurisdiction : Bool
  /-- Para 5.6: that defendant has filed an acknowledgment of service not
  contesting jurisdiction, or a further acknowledgment under r 11(7)(b). -/
  acceptedJurisdiction : Bool
  deriving DecidableEq, Repr

/-- Paras 5.1, 5.3 and 5.6: Initial Disclosure is required with this
statement of case. -/
def InitialFacts.required (f : InitialFacts) : Bool :=
  !f.claimFormWithoutParticulars
    && !(f.agreedToDispense && !f.agreementSetAside)
    && !f.courtDispensed
    && !f.volumeStatement
    && (!f.servedOutOfJurisdiction || f.acceptedJurisdiction)

/-- Para 5.3(3): once one party makes the volume statement, the requirement
ceases for all parties. -/
theorem volume_statement_ends_all (f : InitialFacts) (h : f.volumeStatement = true) :
    f.required = false := by
  simp [InitialFacts.required, h]

/-- Para 5.8: an agreement to dispense that the court has set aside does not
remove the requirement. -/
theorem set_aside_restores (f : InitialFacts) (h : f.agreementSetAside = true) :
    f.required = (!f.claimFormWithoutParticulars && !f.courtDispensed && !f.volumeStatement
      && (!f.servedOutOfJurisdiction || f.acceptedJurisdiction)) := by
  simp [InitialFacts.required, h, Bool.and_assoc]

/-- Para 5.1: Initial Disclosure is given "at the same time as" the
statement of case. -/
abbrev initialDisclosureInTime (statementServed givenOn : Date) : Prop := givenOn = statementServed

/-- Para 5.4(2): a document need not be provided by way of Initial
Disclosure unless requested if it has already been provided to the other
party (a) or is known to be or have been in the other party's possession
(b). Para 5.4(3): adverse documents need not be disclosed by way of Initial
Disclosure. -/
def needProvide (requested alreadyProvided inOtherPossession : Bool) : Bool :=
  requested || !(alreadyProvided || inOtherPossession)

/-- Para 5.8: the court may set aside an agreement to dispense with or
defer Initial Disclosure if it is likely to provide significant benefits and
its costs are unlikely to be disproportionate to them. -/
abbrev maySetAsideAgreement (significantBenefits costsNotDisproportionate : Bool) : Prop :=
  significantBenefits = true ∧ costsNotDisproportionate = true

/-- Para 5.10: an application to limit or abrogate Initial Disclosure is
made by application notice and, save in exceptional cases, is dealt with
without a hearing or at a short telephone hearing. -/
inductive ApplicationDisposal
  | withoutHearing
  | shortTelephoneHearing
  | fullHearing
  deriving DecidableEq, Repr

def ApplicationDisposal.permitted (exceptional : Bool) : ApplicationDisposal → Bool
  | .fullHearing => exceptional
  | _ => true

/-- Para 5.11: the court may require a party to disclose documents needed to
enable the other party to understand the case to meet or to formulate a
defence or reply, on application, whether or not Initial Disclosure has
been given. -/
abbrev mayOrderFurtherDocuments (onApplication necessary : Bool) : Prop :=
  onApplication = true ∧ necessary = true

/-- Para 5.12: a complaint about Initial Disclosure is dealt with at the
first case management conference unless, exceptionally and on application,
the court resolves it earlier. -/
def complaintAtFirstCMC (exceptionalEarlierResolution : Bool) : Bool :=
  !exceptionalEarlierResolution

/-! ## Appendix 1: forms named in the practice direction -/

/-- The forms in the appendices, by appendix number.

[QA pd57ad-app1-para1-5] Appendix 1 para 1.5 gives Appendix 3 as the form of
the Disclosure Certificate; para 12.1(1) and the appendix headings give
Appendix 4.

[QA pd57ad-contents] The contents table names Appendix 1 "Definitions for
the purposes of Section I" (body: "Definitions for the purpose of Section
I"), Appendix 5 "Disclosure in
Less Complex Claims" (body: "Less complex claims"), Appendix 6 "... for use
in Less Complex Claims" (body: "... for Extended Disclosure in Less Complex
Claims") and Appendix 7 "Explanatory notes to the Disclosure Review Document
for use in Less Complex Claims" (body: "Explanatory notes for the Disclosure
Review Document for Extended Disclosure in Less Complex Claims"). It also
names para 2 with "documents" where the body heading has "document". -/
inductive Form
  | disclosureReviewDocument
  | certificateOfCompliance
  | disclosureCertificate
  | lessComplexClaimsDRD
  deriving DecidableEq, Repr

def Form.appendix : Form → Nat
  | .disclosureReviewDocument => 2
  | .certificateOfCompliance => 3
  | .disclosureCertificate => 4
  | .lessComplexClaimsDRD => 6

/-- Appendix 1 para 1.5, as printed: the appendix it gives for the
Disclosure Certificate. -/
def appendix1Para1_5 : Nat := 3

/-- Appendix 1 para 1.5 and para 12.1(1) name different forms. -/
theorem para1_5_names_certificate_of_compliance :
    appendix1Para1_5 = Form.certificateOfCompliance.appendix ∧
      appendix1Para1_5 ≠ Form.disclosureCertificate.appendix := by decide

/-- Appendix 1 para 1.10: a List of Documents is in chronological order and
identifies each document with a clear description including the date and,
where applicable, the author, sender or recipient. -/
structure ListEntry where
  date : Date
  hasDescription : Bool
  /-- Author, sender or recipient given where applicable. -/
  partiesGiven : Bool
  /-- The list distinguishes whether the document still exists, where
  appropriate. -/
  existenceStated : Bool
  deriving DecidableEq, Repr

/-- Appendix 1 para 1.10: the list is in chronological order. -/
def chronological : List ListEntry → Bool
  | a :: b :: rest => decide (a.date.num ≤ b.date.num) && chronological (b :: rest)
  | _ => true

def ListEntry.ok (e : ListEntry) : Bool := e.hasDescription && e.partiesGiven && e.existenceStated

def listOfDocumentsComplies (l : List ListEntry) : Bool := chronological l && l.all ListEntry.ok

/-! ## Dated examples -/

namespace MainExamples

abbrev ymd := Date.ofYMD

/-- The Commencement Date, 1 October 2022, was a Saturday. -/
example : commencementDate.weekday = .saturday := by decide

/-- Initial Disclosure served with particulars of claim on Monday
1 March 2027 is in time only if given on that day. -/
example : initialDisclosureInTime (ymd 2027 3 1) (ymd 2027 3 1) ∧
    ¬ initialDisclosureInTime (ymd 2027 3 1) (ymd 2027 3 2) := by decide

end MainExamples

end PD57AD
end CPR
