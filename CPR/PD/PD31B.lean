import CPR.Part31.Main
import CPR.Part31.Applications
import CPR.Basic.Track

/-!
# Practice Direction 31B: Disclosure of Electronic Documents

Supplements CPR Part 31.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part31/pd_part31b>,
page "Updated: Thursday, 1 October 2020", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para    | Subject                                                        | Status |
|---------|----------------------------------------------------------------|--------|
| 1–2     | Definition of document; purpose                                | structural |
| 3–4     | Scope: multi-track; proceedings started on or after 1 October 2010 | formalised |
| 5       | Definitions                                                    | formalised (Disclosure Data, Native Format as types) |
| 6       | General principles                                             | structural |
| 7       | Notifying clients of the need to preserve documents            | formalised |
| 8–9     | Discussions before the first case management conference        | formalised |
| 10–13   | The Electronic Documents Questionnaire                         | formalised (linked to r 5.4C(2), r 31.22(4)) |
| 14–16   | Preparation for the first case management conference; 14-day order | formalised |
| 17–19   | Failure to agree; further searches                             | formalised |
| 20–24   | The reasonable search                                          | formalised (factors as a structure; para 24 burden) |
| 25–27   | Keyword and other automated searches                           | formalised (when they may be reasonable); 26–27 structural |
| 28–29   | Disclosure of metadata                                         | formalised (para 28); 29 structural |
| 30      | Lists of documents                                             | formalised |
| 31      | Disclosure data in electronic form; date format                | formalised |
| 32–35   | Electronic copies; Native Format; OCR; redaction               | formalised |
| 36      | Specialised technology                                         | formalised (when the duty arises) |
| Schedule | Electronic Documents Questionnaire, statement of truth, warning, guidance notes | formalised (parts and statement of truth); guidance notes structural |

Counts: 15 formalised, 0 partial, 2 structural, 0 omitted.

## Source check

The rules cited in the practice direction (rr 5.4C(2), 31.3, 31.4, 31.7,
31.12, 31.19, 31.22) are current on legislation.gov.uk to 14 December 2026
and say what the practice direction says of them. r 31.22(4) treats a
completed and served Electronic Documents Questionnaire as a disclosed
document, which is the provision para 13 refers to. Points in the text:

* [QA pd31b-para3] Para 3 says the practice direction applies, unless the
  court orders otherwise, only to proceedings that are or are likely to be
  allocated to the multi-track. r 31.5(9) says PD 31B "will apply" to
  electronic documents in every claim within r 31.5(2), and since 6 April
  2024 (S.I. 2024/106 r 8) r 31.5(2) covers intermediate-track claims. See
  `appliesToClaim` and `intermediate_track_conflict`.
* [QA pd31b-schedule] In the Schedule, footnote 6 reads "For example, .pdf.
  .tif, .jpg." (a full stop for a comma), and the second line of the
  statement of truth opens with a quotation mark that is never closed.
* [QA pd31b-schedule-web] The page shows "(a)>" before the table in
  question 3 of the Schedule, and the text "#fn6" after the footnote mark in
  the table in question 4. Both are markup left on the page.
* [QA pd31b-schedule-q3] The table in question 3 of the Schedule has five
  columns lettered A to E and four column headings. Column E has no heading.
  In the table in question 4 column E is headed "(a) Are back-ups or
  archives of these documents available, and (b) if so, are you searching
  the back-ups or archives?" (`QuestionnaireAnswers`).

Para 4 keeps paras 2A.2 to 2A.5 of PD 31A, as they stood before 1 October
2010, for proceedings started before that date. The PD 31A page prints
paras 2A.1 and 2A.2 only, in their present form, so that part of para 4 is
not modelled beyond the date test.
-/

namespace CPR
namespace PD31B

open Date Part02 Part31

/-! ## Paras 3–4: scope -/

/-- Para 4: 1 October 2010. -/
def commencement : Date := Date.ofYMD 2010 10 1

/-- Paras 3–4: the facts that decide whether PD 31B applies. -/
structure Scope where
  /-- The track the claim is on, or is likely to be allocated to. -/
  track : Track
  /-- The date the proceedings were started. -/
  started : Date
  /-- The court has ordered that PD 31B applies (or does not). -/
  courtOrder : Option Bool
  deriving DecidableEq, Repr

/-- Paras 3–4: unless the court orders otherwise, PD 31B applies only to
multi-track proceedings started on or after 1 October 2010. -/
def Scope.applies (s : Scope) : Bool :=
  match s.courtOrder with
  | some b => b
  | none => s.track == .multi && commencement.num ≤ s.started.num

/-- r 31.5(9): to the extent that the documents to be disclosed are
electronic, PD 31B "will apply" in addition to r 31.5(3)–(8), that is, in
every claim within r 31.5(2). -/
abbrev appliesToClaim (c : Claim) : Prop := c.r31_5Applies

/-- [QA pd31b-para3] An intermediate-track claim with no personal injury
element and no contrary order: r 31.5(9) applies PD 31B to its electronic
documents, but para 3 says PD 31B does not apply. -/
theorem intermediate_track_conflict (c : Claim) (d : Date)
    (ht : c.track = .intermediate) (hp : c.includesPersonalInjury = false)
    (ho : c.courtOrderedOtherwise = false) :
    appliesToClaim c ∧ (⟨.intermediate, d, none⟩ : Scope).applies = false :=
  ⟨⟨.inl ht, hp, ho⟩, by simp [Scope.applies]⟩

/-- On the multi-track the two provisions agree for a claim started on or
after 1 October 2010. -/
theorem multi_track_agree (c : Claim) (d : Date) (hd : commencement.num ≤ d.num)
    (ht : c.track = .multi) (hp : c.includesPersonalInjury = false)
    (ho : c.courtOrderedOtherwise = false) :
    appliesToClaim c ∧ (⟨.multi, d, none⟩ : Scope).applies = true := by
  refine ⟨⟨.inr ht, hp, ho⟩, ?_⟩
  simp [Scope.applies, hd]

/-- The court may always apply PD 31B by order (paras 3 and 4, "Unless the
court orders otherwise"). -/
theorem order_applies (t : Track) (d : Date) : (⟨t, d, some true⟩ : Scope).applies = true := rfl

/-! ## Para 5: definitions -/

/-- Para 5(2): Disclosure Data, the data about a disclosed document. Para 31
gives the columns of a table of it. -/
structure DisclosureData where
  /-- Para 31(1)(a): the disclosure list number (sequential; never blank). -/
  listNumber : Nat
  /-- Para 31(1)(b): the date, if there is one. -/
  date : Option Date
  /-- Para 31(1)(c): the document type. -/
  docType : Option String
  /-- Para 31(1)(d): author or sender. -/
  author : Option String
  /-- Para 31(1)(e): recipient. -/
  recipient : Option String
  /-- Para 31(1)(f): the list number of any parent or covering document. -/
  parent : Option Nat
  deriving DecidableEq, Repr

/-- Para 5(8): the form in which an Electronic Document is held or
provided. -/
inductive Format
  /-- The original form in which the program created it (Native Format). -/
  | native
  /-- An electronic representation of a paper document (Electronic Image,
  para 5(4)). -/
  | image
  /-- An image with searchable text from Optical Character Recognition
  (para 5(9)). -/
  | ocrImage
  /-- Paper. -/
  | paper
  deriving DecidableEq, Repr

/-- Para 5(7): metadata is typically not readily accessible once the native
document has been converted into an image or paper. -/
def Format.metadataAccessible : Format → Bool
  | .native => true
  | _ => false

/-! ## Paras 6–7: general principles; preservation -/

/-- Para 7: as soon as litigation is contemplated, the parties' legal
representatives must notify their clients of the need to preserve
disclosable documents, including Electronic Documents that a retention
policy or the ordinary course of business would otherwise delete. -/
abbrev preservationNoticeDue (contemplatedOn : Option Date) (t : Date) : Prop :=
  ∃ c, contemplatedOn = some c ∧ c.num ≤ t.num

/-- Para 7: no notice is due before litigation is contemplated. -/
theorem no_notice_before_contemplation (t : Date) : ¬ preservationNoticeDue none t := by
  rintro ⟨c, h, -⟩; cases h

/-! ## Paras 8–9: discussions before the first case management conference -/

/-- Paras 8 and 9: the matters the parties and their representatives
discuss before the first case management conference. -/
structure Discussion where
  /-- 8(1)–(3): use of technology for lists, electronic disclosure and
  presenting documents at trial. -/
  technology : Bool
  /-- 9, first sentence: the disclosure of Electronic Documents. -/
  disclosure : Bool
  /-- 9(1): categories of documents, systems, devices, storage and retention
  policies. -/
  categoriesAndSystems : Bool
  /-- 9(2): the scope of the reasonable search under r 31.7. -/
  scopeOfSearch : Bool
  /-- 9(3): tools and techniques to reduce burden and cost (date ranges,
  custodians, keyword searches, software, duplicates, data sampling,
  privilege, staged disclosure). -/
  toolsAndTechniques : Bool
  /-- 9(4): preservation. -/
  preservation : Bool
  /-- 9(5): exchange of data in an agreed electronic format. -/
  dataExchange : Bool
  /-- 9(6): formats for inspection. -/
  inspectionFormats : Bool
  /-- 9(7): charging for or sharing the cost of providing documents. -/
  costSharing : Bool
  /-- 9(8): a neutral electronic repository. -/
  repository : Bool
  /-- The date of the discussion. -/
  heldOn : Date
  deriving DecidableEq, Repr

/-- Para 8 and the first sentence of para 9: technology and the disclosure
of Electronic Documents must be discussed before the first case management
conference. The list in para 9(1)–(8) is what the discussion "should include
(where appropriate)", so only the two mandatory subjects are required here. -/
abbrev Discussion.complies (x : Discussion) (firstCMC : Date) : Prop :=
  x.technology = true ∧ x.disclosure = true ∧ x.heldOn.num < firstCMC.num

/-- A discussion of technology and of the disclosure of Electronic Documents
held before the first case management conference complies, although it
covered none of the matters in para 9(1)–(8). -/
example : Discussion.complies
    ⟨true, true, false, false, false, false, false, false, false, false, Date.ofYMD 2027 3 1⟩
    (Date.ofYMD 2027 3 15) := by decide

/-- r 31.5(5) fixes a time for the disclosure discussion in a claim within
r 31.5(2): at least 7 days before the first case management conference. A
discussion in time under r 31.5(5) is in time under para 8. -/
theorem r31_5_discussion_in_time (c : Claim) (x : Discussion) (h : c.discussionOn = some x.heldOn)
    (hc : c.discussionComplies) : x.heldOn.num < c.firstCMC.num := by
  have := (Claim.discussion_in_time_iff c x.heldOn h).mp hc; omega

/-! ## Paras 10–13: the Electronic Documents Questionnaire -/

/-- Paras 10–12: the facts about an Electronic Documents Questionnaire. -/
structure Questionnaire where
  /-- 10: exchanged (optional unless ordered under para 15 or 18). -/
  exchanged : Bool
  /-- 11: answers verified by a statement of truth. -/
  verified : Bool
  /-- 12: permission given under r 5.4C(2) for a non-party to inspect. -/
  permissionUnderR5_4C2 : Bool
  deriving DecidableEq, Repr

/-- Para 11: answers must be verified by a statement of truth. -/
def Questionnaire.valid (q : Questionnaire) : Bool := q.verified

/-- Para 12: a non-party may inspect answers only with permission under
r 5.4C(2). -/
def Questionnaire.nonPartyMayInspect (q : Questionnaire) : Bool := q.permissionUnderR5_4C2

/-- Para 13: r 31.22(4) treats a completed and served questionnaire as a
disclosed document, so it may be used for other purposes on the same terms
as any disclosed document. -/
theorem para13_collateral_use (u : Use) :
    u.permitted ↔ ({ u with isEDQ := true } : Use).permitted := Use.edq_treated_alike u

/-! ## Paras 14–19: case management -/

/-- Para 14: the documents for the first case management conference should
include summaries of the matters agreed and disagreed. -/
structure CMCDocuments where
  agreedSummary : Bool
  disagreedSummary : Bool
  deriving DecidableEq, Repr

def CMCDocuments.complete (x : CMCDocuments) : Bool := x.agreedSummary && x.disagreedSummary

/-- Paras 15 and 18: the period the court will consider setting for completing
and exchanging the questionnaire, 14 days unless it directs another period. -/
def exchangePeriod (directed : Option Nat) : Nat := directed.getD 14

/-- Paras 15 and 18: an exchange on day `d` after an order on day `o` is in
time. -/
abbrev exchangeInTime (cal : Calendar) (directed : Option Nat) (o d : Date) : Prop :=
  withinDaysAfter cal (exchangePeriod directed) o d

/-- The 14-day default is a period of more than 5 days, so weekends and bank
holidays count and the last day is the 14th day after the order. -/
theorem exchange_14_iff (cal : Calendar) (o d : Date) :
    exchangeInTime cal none o d ↔ o.num ≤ d.num ∧ d.num ≤ o.num + 14 :=
  withinDaysAfter_long cal (by decide) o d

/-- Para 15: the court gives written directions or orders a separate
disclosure hearing where the parties say they cannot agree and no agreement
is likely. -/
def para15Applies (unableToAgree noAgreementLikely : Bool) : Bool :=
  unableToAgree && noAgreementLikely

/-- Para 16: the person who signs the questionnaire should attend the first
case management conference and any later hearing where disclosure is likely
to be considered. -/
def signerShouldAttend (firstCMC disclosureLikelyConsidered : Bool) : Bool :=
  firstCMC || disclosureLikelyConsidered

/-- Para 19: the power to require further searches or repeated steps exists
where a party gave disclosure of Electronic Documents without first
discussing with the other parties how to plan and manage it. -/
abbrev mayRequireFurtherSearches (disclosedWithoutDiscussion : Bool) : Prop :=
  disclosedWithoutDiscussion = true

/-! ## Paras 20–24: the reasonable search -/

/-- Para 21: factors that may be relevant to the reasonableness of a search
for Electronic Documents (the list is not closed). Para 21 enlarges the
r 31.7(2) factors (`Part31.SearchFactors`). -/
structure ElectronicSearchFactors where
  /-- 21(1), r 31.7(2)(a): the number of documents. -/
  numberOfDocuments : Nat
  /-- 21(2), r 31.7(2)(b): the nature and complexity of the proceedings. -/
  natureAndComplexity : String
  /-- 21(3)(a): accessibility of documents across systems and devices. -/
  accessibility : String
  /-- 21(3)(b): location of documents and systems. -/
  location : String
  /-- 21(3)(c): likelihood of locating relevant data. -/
  likelihoodOfLocating : String
  /-- 21(3)(d): cost of recovery. -/
  recoveryCost : Nat
  /-- 21(3)(e): cost of disclosure and inspection. -/
  disclosureCost : Nat
  /-- 21(3)(f): likelihood of material alteration in recovery. -/
  alterationRisk : String
  /-- 21(4): availability from other sources. -/
  otherSources : String
  /-- 21(5), r 31.7(2)(d): significance of any document likely to be
  found. -/
  significance : String

/-- Para 21 contains the r 31.7(2) factors: (a), (b) and (d) by name, and (c)
(ease and expense of retrieval) as para 21(3). -/
def ElectronicSearchFactors.toRule (f : ElectronicSearchFactors) : SearchFactors :=
  { numberOfDocuments := f.numberOfDocuments, natureAndComplexity := f.natureAndComplexity,
    easeAndExpenseOfRetrieval := f.accessibility ++ "; " ++ f.location,
    significance := f.significance }

/-- Para 23: in a staged approach, the categories disclosed first. -/
structure Stage where
  categories : List String
  deriving DecidableEq, Repr

/-- Para 24: a request under r 31.12 for specific disclosure of Electronic
Documents that are not reasonably accessible succeeds only if the requesting
party shows that their relevance and materiality justify the cost and
burden of retrieving and producing them. -/
abbrev inaccessibleRequestMayBeGranted (reasonablyAccessible justified : Bool) : Prop :=
  reasonablyAccessible = true ∨ justified = true

/-- Para 24: without that justification, a request for inaccessible data
fails. -/
theorem inaccessible_needs_justification : ¬ inaccessibleRequestMayBeGranted false false := by
  rintro (h | h) <;> cases h

/-! ## Paras 25–29: automated searches and metadata -/

/-- Para 25: a search by keywords or other automated methods may be
reasonable where a full review of every document would be unreasonable.
Para 26 warns that such searches alone are often insufficient, and para 27
that they should be supplemented (both structural). -/
abbrev automatedSearchMayBeReasonable (fullReviewUnreasonable : Bool) : Prop :=
  fullReviewUnreasonable = true

/-- Para 28: a request for metadata beyond what Native Format copies carry,
or for forensic image copies, must be justified by the relevance and
materiality of what is requested. -/
abbrev additionalMetadataMayBeGranted (justified : Bool) : Prop := justified = true

/-- Para 28: copies provided in Native Format under para 33 carry some
metadata. -/
theorem native_carries_metadata : Format.native.metadataAccessible = true := rfl

/-! ## Para 30: lists of documents -/

/-- Para 30: how a list of Electronic Documents may depart from para 3 of
PD 31A, and what it should do. -/
structure ElectronicList where
  /-- 30(2): the list is an electronic file (.csv or other format). -/
  electronicFile : Bool
  /-- 30(2): the parties agreed to that. -/
  agreedFormat : Bool
  /-- 30(3): not in date order. -/
  notDateOrder : Bool
  /-- 30(3): a different order is more convenient. -/
  differentOrderMoreConvenient : Bool
  /-- 30(4): data exists making individual listing possible. -/
  dataAllowsIndividualListing : Bool
  /-- 30(4): documents listed individually. -/
  listedIndividually : Bool
  /-- 30(4): the parties agreed or the court ordered otherwise. -/
  otherwiseAgreedOrOrdered : Bool
  deriving DecidableEq, Repr

/-- Para 30(2)–(4) are met. -/
def ElectronicList.complies (l : ElectronicList) : Bool :=
  (!l.electronicFile || l.agreedFormat)
    && (!l.notDateOrder || l.differentOrderMoreConvenient)
    && (!l.dataAllowsIndividualListing || l.listedIndividually || l.otherwiseAgreedOrOrdered)

/-- Para 30(7): list numbers in a supplemental list run on from the last
number in the previous list. -/
def supplementalNumbers (lastUsed count : Nat) : List Nat :=
  (List.range count).map (lastUsed + 1 + ·)

/-- Para 30(7): every number in the supplemental list is new. -/
theorem supplemental_numbers_new (lastUsed count n : Nat)
    (h : n ∈ supplementalNumbers lastUsed count) : lastUsed < n := by
  simp only [supplementalNumbers, List.mem_map, List.mem_range] at h
  obtain ⟨i, -, rfl⟩ := h; omega

example : supplementalNumbers 120 3 = [121, 122, 123] := rfl

/-! ## Para 31: disclosure data in electronic form -/

/-- Para 31(3): the three-letter month names in the form "01 Jan 2010". -/
def monthAbbrev : Nat → String
  | 1 => "Jan" | 2 => "Feb" | 3 => "Mar" | 4 => "Apr" | 5 => "May" | 6 => "Jun"
  | 7 => "Jul" | 8 => "Aug" | 9 => "Sep" | 10 => "Oct" | 11 => "Nov" | 12 => "Dec"
  | _ => "???"

/-- A day of the month as two digits. -/
def twoDigits (n : Nat) : String :=
  if n < 10 then "0" ++ toString n else toString n

/-- Para 31(3): dates are set out in the alphanumeric form "01 Jan 2010". -/
def formatDate (d : Date) : String :=
  twoDigits d.day ++ " " ++ monthAbbrev d.month ++ " " ++ toString d.year

/-- Para 31(2): an empty field is left blank, not filled with "Undated". -/
def formatOptionalDate : Option Date → String
  | some d => formatDate d
  | none => ""

/-- Para 31(3)'s own example. -/
example : formatDate (Date.ofYMD 2010 1 1) = "01 Jan 2010" := by decide
example : formatDate (Date.ofYMD 2027 3 15) = "15 Mar 2027" := by decide
example : formatOptionalDate none = "" := rfl

/-- Para 31(2): only the list number may never be blank; `DisclosureData`
has it as a plain `Nat` and every other column as an `Option`. -/
example : DisclosureData := ⟨1, none, none, none, none, none⟩

/-! ## Paras 32–36: electronic copies, OCR, redaction, technology -/

/-- Para 33: unless otherwise agreed or ordered, copies are provided in
Native Format, preserving creation-date metadata. -/
def copyFormat (agreedOrOrdered : Option Format) : Format := agreedOrOrdered.getD .native

/-- Para 34: whether OCR versions should be provided with the original: those
available should be, but a party may choose not to provide OCR versions of
redacted documents. -/
def ocrExpected (available redacted : Bool) : Bool := available && !redacted

/-- Para 35: an alteration made to a document provided in electronic form. -/
inductive Alteration
  /-- 35(2): a change to metadata from the ordinary process of copying or
  accessing the document. -/
  | ordinaryMetadataChange
  /-- 35(2): any other alteration or suppression of metadata. -/
  | otherMetadataChange
  /-- 35(1): redaction or other alteration of content. -/
  | redaction
  deriving DecidableEq, Repr

/-- Para 35(1)–(2): whether the duties to inform the other party (under
r 31.19) and to preserve the original apply. -/
def Alteration.dutiesApply : Alteration → Bool
  | .ordinaryMetadataChange => false
  | _ => true

/-- Para 35(1): what the altering party has done. -/
structure AlterationSteps where
  informedOtherParty : Bool
  originalPreserved : Bool
  deriving DecidableEq, Repr

/-- Para 35 is met for an alteration. -/
def AlterationSteps.complies (a : Alteration) (s : AlterationSteps) : Bool :=
  !a.dutiesApply || (s.informedOtherParty && s.originalPreserved)

/-- Para 35(2): the duties apply where metadata is suppressed other than by
ordinary copying. -/
theorem suppression_needs_steps :
    AlterationSteps.complies .otherMetadataChange ⟨false, true⟩ = false := rfl

/-- Para 36: the duty to co-operate in providing additional inspection
facilities arises where the documents are best accessed using technology not
readily available to the receiving party and that party reasonably requires
additional facilities. -/
def facilitiesDutyArises (technologyUnavailable reasonablyRequired : Bool) : Bool :=
  technologyUnavailable && reasonablyRequired

/-! ## Schedule: the Electronic Documents Questionnaire -/

/-- The Schedule: Part 1 (the answering party's own disclosure, questions
1–17), Part 2 (other parties' disclosure, questions 18–23) and the statement
of truth.

[QA pd31b-schedule-q3] In question 3 the table has columns A to E, and
column E has no heading. -/
structure QuestionnaireAnswers where
  /-- Questions 1–17 answered. -/
  part1 : Bool
  /-- Questions 18–23 answered. -/
  part2 : Bool
  /-- The statement of truth (para 11). -/
  statementOfTruth : Bool
  /-- The signatory's name and, where relevant, firm and position. -/
  signatoryDetails : Bool
  deriving DecidableEq, Repr

def QuestionnaireAnswers.complete (a : QuestionnaireAnswers) : Bool :=
  a.part1 && a.part2 && a.statementOfTruth && a.signatoryDetails

/-- The number of questions in the Schedule. -/
def questionCount : Nat := 23

/-- A complete set of answers satisfies para 11. -/
theorem complete_is_verified (a : QuestionnaireAnswers) (h : a.complete = true) :
    (Questionnaire.mk true a.statementOfTruth false).valid = true := by
  simp only [QuestionnaireAnswers.complete, Bool.and_eq_true] at h
  exact h.1.2

/-- The warning at the end of the Schedule restates r 31.22(1): use beyond the
proceedings needs a public hearing, permission or agreement. Through
r 31.22(4) the questionnaire is treated as a disclosed document. -/
theorem warning_matches_rule (u : Use) (hp : u.forTheseProceedings = false)
    (h : ({ u with isEDQ := true } : Use).permitted) : u.exception := by
  rcases h with h | h
  · simp_all
  · exact h

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- An order made on Friday 10 December 2027 to exchange questionnaires within
14 days: the last day is Friday 24 December 2027. Christmas and the weekend
fall after it, and in a period of more than 5 days they count anyway. -/
example : exchangeInTime ew none (ymd 2027 12 10) (ymd 2027 12 24) := by decide
example : ¬ exchangeInTime ew none (ymd 2027 12 10) (ymd 2027 12 27) := by decide

/-- With a direction of 21 days instead, Monday 27 December 2027 is in time. -/
example : exchangeInTime ew (some 21) (ymd 2027 12 10) (ymd 2027 12 27) := by decide

/-- A multi-track claim started on 30 September 2010 is outside PD 31B unless
the court orders; one started on 1 October 2010 is within it. -/
example : (⟨.multi, ymd 2010 9 30, none⟩ : Scope).applies = false := by decide
example : (⟨.multi, ymd 2010 10 1, none⟩ : Scope).applies = true := by decide

/-- [QA pd31b-para3] An intermediate-track claim started on 1 March 2027 is
outside PD 31B by para 3. -/
example : (⟨.intermediate, ymd 2027 3 1, none⟩ : Scope).applies = false := by decide

end PD31B
end CPR
