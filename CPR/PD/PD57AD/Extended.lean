import CPR.Part31.Main
import CPR.Part23.Main

/-!
# Practice Direction 57AD: Extended Disclosure (paras 6–11)

Part of the model of Practice Direction 57AD (Disclosure in the Business and
Property Division). The status table, the source and the source check are
in `CPR/PD/PD57AD/Main.lean`. This file covers paras 6–11: Extended
Disclosure, the List of Issues for Disclosure, the Disclosure Models, the
Disclosure Review Document and Disclosure Guidance.

[QA pd57ad-para10-8] Para 10.8 refers to a Disclosure Review Document
"dispensed with under paragraph 10.5"; para 10.5 contains no such provision
(`certificateOfComplianceRequired`).
-/

namespace CPR
namespace PD57AD

open Date Part02 Calendar

/-! ## Para 8: the Disclosure Models -/

/-- Para 8: the five Disclosure Models. -/
inductive Model
  /-- Model A: disclosure confined to known adverse documents. -/
  | A
  /-- Model B: limited disclosure (key documents and known adverse
  documents). -/
  | B
  /-- Model C: particular documents or narrow classes of documents. -/
  | C
  /-- Model D: narrow search-based disclosure. -/
  | D
  /-- Model E: wide search-based disclosure. -/
  | E
  deriving DecidableEq, Repr

namespace Model

def all : List Model := [A, B, C, D, E]

/-- Paras 6.3, 6.5, 8.2: Models C, D and E are search-based. -/
def searchBased : Model → Bool
  | C | D | E => true
  | _ => false

theorem searchBased_iff (m : Model) : m.searchBased = true ↔ m = .C ∨ m = .D ∨ m = .E := by
  cases m <;> decide

end Model

/-- A document, for deciding what each Model requires a party to disclose.
The r 31.6 facts are those of `Part31.Document`. -/
structure ModelDoc where
  doc : Part31.Document
  /-- Para 2.8: the document is a known adverse document of the party. -/
  knownAdverse : Bool
  /-- The document is likely to support the party's own claim or defence. -/
  supportsOwnCase : Bool
  /-- Model B(1)(a)–(b): a key document relied on, or necessary to enable the
  other parties to understand the case they have to meet. -/
  key : Bool
  /-- Model B(1): already provided by way of Initial Disclosure. -/
  givenInInitial : Bool
  /-- Model C(1): within a request in Section 1B of the Disclosure Review
  Document, or a class defined by the court. -/
  requested : Bool
  /-- Appendix 1 para 1.12: a Narrative Document. -/
  narrative : Bool
  deriving DecidableEq, Repr

/-- Models D(3) and E(4): the court's order about Narrative Documents:
`some true` to include them, `some false` to exclude them, `none` where no
order is made. -/
abbrev NarrativeOrder := Option Bool

/-- Models D(1) and E(1): the document is likely to support or adversely
affect the party's claim or defence or that of another party. -/
def ModelDoc.likelyRelevant (d : ModelDoc) : Bool :=
  d.supportsOwnCase || d.doc.inB

/-- Para 8: whether Model `m`, ordered on the issue to which the document
relates, requires the party to disclose it.

Modelling choice: under Model D with no order about Narrative Documents the
parties are only "encouraged" to exclude them (Model D(3)); a Narrative
Document is then treated as not required. Under Model E they must be
searched for and disclosed unless the court orders otherwise (Model E(4)).
The searches are taken to have found the document; the limits on searches
set by the court (paras 9.6–9.7) are not modelled. -/
def Model.requires (o : NarrativeOrder) (d : ModelDoc) : Model → Bool
  | .A => d.knownAdverse
  | .B => d.knownAdverse || (d.key && !d.givenInInitial)
  | .C => d.knownAdverse || d.requested
  | .D => d.knownAdverse || (d.likelyRelevant && (!d.narrative || o == some true))
  | .E => d.knownAdverse
      || ((d.likelyRelevant || d.doc.trainOfInquiry) && (!d.narrative || o != some false))

/-- Models A–E (with para 3.1(2) and Models C(3), D(4), E(5)): every Model
requires known adverse documents to be disclosed. -/
theorem knownAdverse_every_model (o : NarrativeOrder) (d : ModelDoc) (m : Model)
    (h : d.knownAdverse = true) : m.requires o d = true := by
  cases m <;> simp [Model.requires, h]

private theorem d_within_e_bool (k l t n : Bool) (o : NarrativeOrder)
    (h : (k || (l && (!n || o == some true))) = true) :
    (k || ((l || t) && (!n || o != some false))) = true := by
  rcases o with _ | _ | _ <;> cases k <;> cases l <;> cases t <;> cases n <;> simp_all

/-- Model E is wider than Model D: whatever Model D requires, Model E
requires, whatever order is made about Narrative Documents. -/
theorem modelD_within_E (o : NarrativeOrder) (d : ModelDoc)
    (h : Model.D.requires o d = true) : Model.E.requires o d = true :=
  d_within_e_bool _ _ _ _ o h

/-- A document whose only relevance is that it may lead to a train of
inquiry is required by Model E and not by Model D (Model E(1)). -/
example : let d : ModelDoc :=
    ⟨⟨true, ⟨true, false, false⟩, ⟨false, false, false⟩, false, false, false, false, false, true⟩,
      false, false, false, false, false, false⟩
    Model.E.requires none d = true ∧ Model.D.requires none d = false := by decide

/-- **Model D against r 31.6(b)**: a document within standard disclosure
category (b) that is not a Narrative Document is required by Model D. -/
theorem standard_b_within_D (o : NarrativeOrder) (d : ModelDoc) (hb : d.doc.inB = true)
    (hn : d.narrative = false) : Model.D.requires o d = true := by
  simp [Model.requires, ModelDoc.likelyRelevant, hb, hn]

/-- **Model E against r 31.5(7)(d)**: every document within the scope of a
"train of inquiry" order under r 31.5(7)(d) that is not a Narrative
Document is required by Model E. -/
theorem train_of_inquiry_within_E (o : NarrativeOrder) (d : ModelDoc)
    (h : (Part31.DisclosureOrder.trainOfInquiry.scope.map (· d.doc)) = some true)
    (hn : d.narrative = false) : Model.E.requires o d = true := by
  simp only [Part31.DisclosureOrder.scope, Option.map_some, Option.some.injEq] at h
  simp [Model.requires, h, hn]

/-- Model A requires nothing beyond known adverse documents: a document that
is not one is never required by it. -/
theorem modelA_only_known (o : NarrativeOrder) (d : ModelDoc) (h : d.knownAdverse = false) :
    Model.A.requires o d = false := h

/-- Model B(1): a key document already given by way of Initial Disclosure
need not be disclosed again. -/
theorem modelB_no_repeat (o : NarrativeOrder) (d : ModelDoc) (hk : d.knownAdverse = false)
    (hi : d.givenInInitial = true) : Model.B.requires o d = false := by
  simp [Model.requires, hk, hi]

/-! ## Paras 6, 8.2 and 8.3: orders for Extended Disclosure -/

/-- An order for one Model on one Issue for Disclosure. -/
structure IssueOrder where
  model : Model
  /-- Para 8.2: the court has approved the Model. -/
  courtApproved : Bool
  /-- Para 6.3: the court is persuaded that search-based disclosure is
  appropriate in order fairly to resolve the issue. -/
  persuaded : Bool
  /-- Para 6.4: the order is reasonable and proportionate having regard to
  the overriding objective and the factors in para 6.4. -/
  reasonableAndProportionate : Bool
  /-- Model E(2): the case is exceptional. -/
  exceptional : Bool
  deriving DecidableEq, Repr

/-- Paras 6.3, 6.4, 8.2 and Model E(2): when the court may make the order.
The para 6.4 assessment is an input, and the definition says only when the
power exists. -/
abbrev IssueOrder.mayMake (o : IssueOrder) : Prop :=
  o.courtApproved = true ∧ o.reasonableAndProportionate = true
    ∧ (o.model.searchBased = true → o.persuaded = true)
    ∧ (o.model = .E → o.exceptional = true)

/-- Model E is never ordered in a case that is not exceptional. -/
theorem modelE_needs_exceptional (o : IssueOrder) (hm : o.model = .E)
    (he : o.exceptional = false) : ¬ o.mayMake := by
  rintro ⟨-, -, -, h⟩; simp_all

/-- Para 8.2: there is no presumption of search-based disclosure: without
the court being persuaded, no order for Model C, D or E can be made. -/
theorem searchBased_needs_persuasion (o : IssueOrder) (hm : o.model.searchBased = true)
    (hp : o.persuaded = false) : ¬ o.mayMake := by
  rintro ⟨-, -, h, -⟩; simp_all

/-- Model A and Model B need neither persuasion under para 6.3 nor an
exceptional case. -/
example : IssueOrder.mayMake ⟨.B, true, false, true, false⟩ := by decide

/-- Para 6.4: the factors to which the court has regard (structural). -/
structure Factors where
  /-- (1) the nature and complexity of the issues. -/
  natureAndComplexity : Bool
  /-- (2) the importance of the case, including non-monetary relief. -/
  importance : Bool
  /-- (3) the likelihood of documents with probative value existing. -/
  likelyProbativeDocuments : Bool
  /-- (4) the number of documents involved. -/
  numberOfDocuments : Bool
  /-- (5) the ease and expense of searching for and retrieving documents. -/
  easeAndExpense : Bool
  /-- (6) the financial position of each party. -/
  financialPosition : Bool
  /-- (7) the need to deal with the case expeditiously, fairly and at
  proportionate cost. -/
  expedition : Bool
  deriving DecidableEq, Repr

/-- Para 6.5: a request for search-based Extended Disclosure specifies the
Model proposed for each Issue for Disclosure. Each element is the Model
proposed (if any) for one issue. -/
def requestComplete (proposals : List (Option Model)) : Bool := proposals.all Option.isSome

/-- Para 6.8: the occasions on which the court decides whether to order
Extended Disclosure. -/
inductive DecisionOccasion
  /-- At the first case management conference. -/
  | firstCMC
  /-- At another hearing convened for the purpose, if the court directs. -/
  | otherHearing
  /-- Without a hearing, if the court directs. -/
  | withoutHearing
  deriving DecidableEq, Repr

def DecisionOccasion.permitted (courtDirected : Bool) : DecisionOccasion → Bool
  | .firstCMC => true
  | _ => courtDirected

/-- Para 6.11 (and para 7.15 for the Disclosure Review Document): court
approval of a variation of a period for a disclosure step is not required
where the parties agree it and it does not affect the date set for the
case management conference or trial. -/
def courtApprovalNeeded (agreed affectsCMCOrTrial : Bool) : Bool :=
  !(agreed && !affectsCMCOrTrial)

/-! ## Para 7: the List of Issues for Disclosure -/

/-- Para 7.1: each party states in writing, within 28 days of the final
statement of case, whether it is likely to request search-based Extended
Disclosure. -/
abbrev intentionInTime (cal : Calendar) (finalStatement d : Date) : Prop :=
  withinDaysAfter cal 28 finalStatement d

/-- Paras 7.2–7.3: the claimant serves the draft List of Issues for
Disclosure, with its proposed Models, within 42 days of the final statement
of case. -/
abbrev draftListInTime (cal : Calendar) (finalStatement d : Date) : Prop :=
  withinDaysAfter cal 42 finalStatement d

/-- Para 7.9: a party served with the draft List responds as soon as
practicable and no later than 21 days from service. -/
abbrev responseInTime (cal : Calendar) (served d : Date) : Prop :=
  withinDaysAfter cal 21 served d

theorem intentionInTime_iff (cal : Calendar) (f d : Date) :
    intentionInTime cal f d ↔ f.num ≤ d.num ∧ d.num ≤ f.num + 28 :=
  withinDaysAfter_long cal (by decide) f d

theorem draftListInTime_iff (cal : Calendar) (f d : Date) :
    draftListInTime cal f d ↔ f.num ≤ d.num ∧ d.num ≤ f.num + 42 :=
  withinDaysAfter_long cal (by decide) f d

theorem responseInTime_iff (cal : Calendar) (s d : Date) :
    responseInTime cal s d ↔ s.num ≤ d.num ∧ d.num ≤ s.num + 21 :=
  withinDaysAfter_long cal (by decide) s d

/-- The claimant's 42 days (para 7.2) are 14 more than the parties' 28 days
for stating their intention (para 7.1). -/
theorem list_after_intention (f : Date) : f.num + 28 + 14 = f.num + 42 := rfl

/-- Paras 7.2 and 7.5: the facts that decide whether the claimant must
serve a draft List of Issues for Disclosure. -/
structure ListFacts where
  /-- 7.2: a party has indicated it is likely to request search-based
  Extended Disclosure. -/
  searchBasedIndicated : Bool
  /-- 7.2: an agreed list of issues for trial exists and the parties agree
  it is suitable for disclosure. -/
  agreedTrialListSuitable : Bool
  deriving DecidableEq, Repr

def ListFacts.claimantMustServe (f : ListFacts) : Bool :=
  f.searchBasedIndicated && !f.agreedTrialListSuitable

/-- Para 7.5: a List is not required where the Models are confined to A and
B. -/
def listRequired (models : List Model) : Bool := models.any Model.searchBased

theorem list_not_required_AB : listRequired [.A, .B, .A] = false := rfl

/-- Para 7.4: a defendant may serve its own draft List if the claimant has
not served one within the 42 days. `claimantServed` is the day the
claimant served its draft, if it has. -/
abbrev defendantMayServe (finalStatement today : Date) (claimantServed : Option Date) : Prop :=
  finalStatement.num + 42 < today.num ∧
    ∀ s, claimantServed = some s → finalStatement.num + 42 < s.num

/-- If the claimant served its draft List within the 42 days, a defendant
may not serve one under para 7.4. -/
theorem defendant_shut_out (f t s : Date) (hs : s.num ≤ f.num + 42) :
    ¬ defendantMayServe f t (some s) := by
  rintro ⟨-, h⟩; have := h s rfl; omega

/-- Para 7.15: the parties may agree a revised timetable for the Disclosure
Review Document only if it does not affect the date set for the case
management conference. -/
abbrev revisedTimetablePermitted (affectsCMC : Bool) : Prop := affectsCMC = false

/-- Para 7.14 (and para 10.9): where the claimant acts in person and a
defendant does not, the court may ask the defendant's representatives to
lead. -/
abbrev mayAskDefendantToLead (claimantInPerson defendantRepresented : Bool) : Prop :=
  claimantInPerson = true ∧ defendantRepresented = true

/-! ## Para 9: timing of known adverse documents; searches -/

/-- Paras 9.1–9.2: the last day for disclosing known adverse documents not
already disclosed: the time ordered for Extended Disclosure (Models B–E), or,
where no Extended Disclosure is ordered for the party, 60 days after the
first case management conference. Para 9.3: documents that come to the
party's knowledge later are disclosed without delay. -/
def knownAdverseLastDay (extendedDisclosureBy : Option Date) (firstCMC : Date) : Date :=
  extendedDisclosureBy.getD (firstCMC + 60)

/-- Para 9.2: without an order, the 60 days are counted under r 2.8. Every
day counts, so a disclosure on the 60th day after the conference is in
time. -/
theorem sixty_days (cal : Calendar) (cmc d : Date) :
    withinDaysAfter cal 60 cmc d ↔ cmc.num ≤ d.num ∧ d.num ≤ (knownAdverseLastDay none cmc).num := by
  rw [withinDaysAfter_long cal (by decide)]
  simp [knownAdverseLastDay]

/-- Para 9.6(1): limits on the scope of searches that the parties discuss
and the court may direct. -/
inductive SearchLimit
  | dateRangesAndCustodians
  | classesAndFileTypes
  | repositoriesAndLocations
  | systemsAndDevices
  | keywordOrAutomatedSearches
  deriving DecidableEq, Repr

/-- Para 9.7: provisions that an order for Extended Disclosure may include. -/
inductive OrderProvision
  | specifiedSoftware
  | deduplicationMethods
  | dataSampling
  | format
  | privilegeIdentificationMethods
  | stagedElectronicDisclosure
  | excludedClasses
  deriving DecidableEq, Repr

/-- Para 9.6: the matters apply only where the Model requires searches. -/
def searchMattersApply (m : Model) : Bool := m.searchBased

/-- Para 9.9: in an appropriate case the court may order that the costs of
disclosure are considered separately at a later stage instead of being costs
in the case. Paras 9.10 and 5.7: no document need be translated. -/
def translationRequired : Bool := false

/-! ## Para 10: the Disclosure Review Document -/

/-- Para 10.4: the qualities of a Model C request. -/
structure ModelCRequest where
  limitedInNumber : Bool
  focused : Bool
  concise : Bool
  /-- Uses a broad formulation such as "any or all documents relating
  to ...". -/
  broadFormulation : Bool
  /-- Used in a tactical or oppressive way. -/
  tacticalOrOppressive : Bool
  deriving DecidableEq, Repr

def ModelCRequest.proper (r : ModelCRequest) : Bool :=
  r.limitedInNumber && r.focused && r.concise && !r.broadFormulation && !r.tacticalOrOppressive

/-- Para 10.5: Section 2 of the Disclosure Review Document is completed only
if a party seeks search-based Extended Disclosure. -/
def section2Required (models : List Model) : Bool := models.any Model.searchBased

/-- Para 10.5: drafts of Section 2 are exchanged not later than 14 days
before the case management conference. -/
abbrev section2InTime (cal : Calendar) (cmc d : Date) : Prop := atLeastDaysBefore cal 14 cmc d

/-- Para 10.7: the claimant files the finalised joint Disclosure Review
Document not later than 5 days before the case management conference. Five
days is a period of 5 days or less, so r 2.8(4) applies. -/
abbrev drdFiledInTime (cal : Calendar) (cmc d : Date) : Prop := atLeastDaysBefore cal 5 cmc d

/-- Para 10.8: each party files and serves a signed Certificate of
Compliance not less than two days before the case management conference. -/
abbrev certificateInTime (cal : Calendar) (cmc d : Date) : Prop := atLeastDaysBefore cal 2 cmc d

def section2LastDay (cal : Calendar) (cmc : Date) : Option Date := lastDayBefore cal 14 cmc
def drdLastDay (cal : Calendar) (cmc : Date) : Option Date := lastDayBefore cal 5 cmc
def certificateLastDay (cal : Calendar) (cmc : Date) : Option Date := lastDayBefore cal 2 cmc

theorem drdLastDay_sound (cal : Calendar) (cmc d : Date) (h : drdLastDay cal cmc = some d)
    (hd : 0 < d.num) : drdFiledInTime cal cmc d :=
  Part23.lastDayBefore_sound cal (by decide) cmc d h hd

theorem certificateLastDay_sound (cal : Calendar) (cmc d : Date)
    (h : certificateLastDay cal cmc = some d) (hd : 0 < d.num) : certificateInTime cal cmc d :=
  Part23.lastDayBefore_sound cal (by decide) cmc d h hd

theorem section2InTime_iff (cal : Calendar) (cmc d : Date) :
    section2InTime cal cmc d ↔ d.num + 15 ≤ cmc.num :=
  atLeastDaysBefore_long cal (by decide) cmc d

/-- Para 10.8: whether a Certificate of Compliance is required. It is not
required "where a Disclosure Review Document has been dispensed with under
paragraph 10.5".

[QA pd57ad-para10-8] Para 10.5 does not provide for dispensing with the
Disclosure Review Document; it provides only that Section 2 is completed
where search-based disclosure is sought. Para 7.5 (no List of Issues where
only Models A and B are agreed) and Appendix 5 para 10.3 are the provisions
that relieve the parties of the document.

Modelling choice: `drdDispensed` is an input, true where the parties are
relieved of the Disclosure Review Document under any provision. -/
def certificateOfComplianceRequired (drdDispensed : Bool) : Bool := !drdDispensed

/-- Para 10.3: orders the court may make where a party fails to cooperate
in completing the Disclosure Review Document. -/
inductive NonCooperationOrder
  | dismissExtendedDisclosureApplication
  | adjournCMCWithAdverseCosts
  | otherAppropriateOrder
  deriving DecidableEq, Repr

/-! ## Para 11: Disclosure Guidance -/

/-- Para 11.1: the conditions for seeking Disclosure Guidance. -/
structure GuidanceRequest where
  /-- (1) a significant difference of approach between the parties. -/
  significantDifference : Bool
  /-- (2) guidance is needed without a formal determination. -/
  guidanceWithoutDetermination : Bool
  /-- (3) the point is suitable for guidance on the papers or within the
  maximum hearing and pre-reading times. -/
  suitable : Bool
  /-- Para 11.2: the application notice identifies the point and confirms
  (1) to (3). -/
  noticeStatesPointAndConditions : Bool
  deriving DecidableEq, Repr

abbrev GuidanceRequest.mayApply (g : GuidanceRequest) : Prop :=
  g.significantDifference = true ∧ g.guidanceWithoutDetermination = true ∧ g.suitable = true
    ∧ g.noticeStatesPointAndConditions = true

/-- Para 11.2: the maximum hearing length, in minutes: 60, or a longer time
the court directs. -/
def maxHearingMinutes (directed : Option Nat) : Nat := max 60 (directed.getD 0)

/-- Para 11.2: the maximum pre-reading time, in minutes: 30, or a longer
time the court directs. -/
def maxPreReadingMinutes (directed : Option Nat) : Nat := max 30 (directed.getD 0)

/-- The court may lengthen, never shorten, the maxima. -/
theorem maxima_at_least (o : Option Nat) :
    60 ≤ maxHearingMinutes o ∧ 30 ≤ maxPreReadingMinutes o :=
  ⟨Nat.le_max_left _ _, Nat.le_max_left _ _⟩

example : maxHearingMinutes none = 60 ∧ maxPreReadingMinutes none = 30 ∧
    maxHearingMinutes (some 90) = 90 := by decide

/-- Para 11.5: the costs of an application for Disclosure Guidance are
costs in the case unless otherwise ordered. -/
inductive CostsOutcome
  | costsInTheCase
  | asOrdered
  deriving DecidableEq, Repr

def guidanceCosts (ordered : Bool) : CostsOutcome := if ordered then .asOrdered else .costsInTheCase

/-! ## Dated examples -/

namespace ExtendedExamples

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- Where the final statement of case is served on Monday 11 January 2027,
the parties state their intention by Monday 8 February, the claimant serves
the draft List by Monday 22 February, and a party served that day responds
by Monday 15 March 2027. -/
example : intentionInTime ew (ymd 2027 1 11) (ymd 2027 2 8) ∧
    ¬ intentionInTime ew (ymd 2027 1 11) (ymd 2027 2 9) ∧
    draftListInTime ew (ymd 2027 1 11) (ymd 2027 2 22) ∧
    responseInTime ew (ymd 2027 2 22) (ymd 2027 3 15) := by decide

/-- For a case management conference on Thursday 22 April 2027, Section 2
drafts are exchanged by Wednesday 7 April, the claimant files the
Disclosure Review Document by Wednesday 14 April (5 days excluding the
weekend), and the Certificates of Compliance are filed by Monday 19 April. -/
example : section2LastDay ew (ymd 2027 4 22) = some (ymd 2027 4 7) ∧
    drdLastDay ew (ymd 2027 4 22) = some (ymd 2027 4 14) ∧
    certificateLastDay ew (ymd 2027 4 22) = some (ymd 2027 4 19) := by decide

/-- With no Extended Disclosure ordered at that conference, known adverse
documents are disclosed by Monday 21 June 2027. -/
example : knownAdverseLastDay none (ymd 2027 4 22) = ymd 2027 6 21 := by decide

end ExtendedExamples

end PD57AD
end CPR
