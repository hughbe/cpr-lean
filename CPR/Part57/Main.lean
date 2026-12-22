import CPR.Part57A.Main
import CPR.Part12.DefaultJudgment
import CPR.Part06.OutOfJurisdiction
import CPR.Part26.Main
import CPR.Part38.Main

/-!
# CPR Part 57: Probate, Inheritance, Presumption of Death and Guardianship of Missing Persons

Source (modelled): <https://www.legislation.gov.uk/uksi/1998/3132/part/57>,
stated to be up to date to 14 December 2026 (latest amendments in force
1 October 2026, S.I. 2026/817 r 13: "Business and Property Division",
"BPD DR", "Property, Trusts and Probate List").
Compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part57>
(page "Updated: Thursday, 6 April 2023", although its text includes the
2026 wording). The two texts differ as follows; the model follows
legislation.gov.uk.

* r 57.1(1)(d): justice.gov.uk prints "Inheritance (Provision for Family
  Dependents) Act 1975"; legislation.gov.uk has the correct short title
  "(Provision for Family and Dependants)" [QA r57-1-1-d].
* r 57.15(2): legislation.gov.uk refers to "the Family Proceedings Rules
  1991", revoked and replaced by the Family Procedure Rules 2010 from
  6 April 2011, while r 57.18(2) and r 57.26(2) cite the 2010 Rules;
  justice.gov.uk prints "Family Proceedings Rules 2010", a title no
  instrument has [QA r57-15-2] (`OrdersRegime`, `r57_15_2_cites_revoked`
  in `CPR/Part57/OtherSections.lean`).
* Footnotes on legislation.gov.uk: the markers after "Supreme Court Act
  1981", "Administration of Justice Act 1982", "Non-Contentious Probate
  Rules 1987", "Administration of Justice Act 1985", "Act 1975" and "Family
  Proceedings Rules 1991" link to four notes ("1983 c. 20.", "1974 c. 39.",
  "1981 c. 54. ...", "1984 c. 28. ..."), none of which is the instrument
  named [QA part57-footnotes].
* Contents table: legislation.gov.uk gives r 57.7 as "Contents of statement
  of case"; the rule heading (and both justice.gov.uk listings) read
  "Contents of statements of case" [QA part57-contents-r57-7].
* Presentation only on justice.gov.uk: Section headings in different case,
  rule numbers in Section V printed without the full stop ("57.17" for
  "57.17."), r 57.9(2) numbered "(2" without its closing bracket, and
  footnote numbers run into the text ("Act 20131", "Rules 20107")
  [QA b3-part57].

Both sources print r 57.4(4) as "Rule 15(4)"; it is read as r 15.4
[QA r57-4-4] (`defenceDeadline`).

Both sources also print the following, none of which affects the model:

* r 57.9(4)(b) begins "if the County Court has jurisdiction, to a County
  Court hearing centre", repeating the "to" of "transfer of the proceedings
  to either—"; r 57.19(7) has "acknowledgement of service", where the Part
  otherwise has "acknowledgment"; r 57.22(1) cites "section 11(1)" without
  naming the 2013 Act [QA part57-wording-slips].
* In Section VI, r 57.25(2)(e) refers to "an application for a
  revocation/variation of a guardianship order", where the term defined in
  r 57.25(2)(d) is "an application for a revocation/variation order";
  r 57.27(2) has "the first hearing of the claim and which shall";
  r 57.27(5) has "part 8 claims"; r 57.30(5) numbers its sub-paragraphs
  "(i)" and "(ii)" and reads "in such manner the court may direct" in (i)
  [QA part57-section-vi-slips].
* The contents table lists r 57.32 as "Requirement to send a copy of all
  orders made to the Public Guardian"; the rule is headed "Requirement to
  send copy of all orders made to the Public Guardian"
  [QA part57-contents-r57-32].

S.I. 2026/817, r 13(6), as made, substitutes in rr 57.15(1)(a), 57.18(1)(a)
and 57.26(1)(a) words that end with a full stop ("... Business and Property
Division."), before the "; or" that follows in each rule. Both sources print
the words without the full stop [QA r57-15-1-a-si-2026-817].

This file covers r 57.1 and Section I (probate claims, rr 57.2–57.11).
Sections II–VI (rr 57.12–57.33) are in `CPR/Part57/OtherSections.lean`.

| Rule | Subject | Status |
|---|---|---|
| r 57.1 | Scope; definitions (probate claim, relevant office, testamentary document, will) | formalised |
| r 57.2 | Section I scope; PTP List (High Court); County Court per PD 57AA para 4.1(b); multi-track | formalised (`CPR.Track`) |
| r 57.3 | Commencement: relevant office, PTP List, Part 7 | formalised |
| r 57.4 | Acknowledgment of service (28 days; out of jurisdiction +14 days on r 6.35); defence period (r 15.4 as modified) | formalised (r 6.33 periods in PD 6B are an input) |
| r 57.5 | Lodging testamentary documents; written evidence; inspection | formalised ((6) structural) |
| r 57.6 | Revocation of a grant: parties; lodging the grant | formalised |
| r 57.7 | Contents of statements of case; solemn-form notice and costs | formalised |
| r 57.8 | Counterclaims; counterclaim in lieu of particulars | formalised |
| r 57.9 | Probate counterclaims in other proceedings: 7-day application, transfer | formalised |
| r 57.10 | No default judgment; proceeding against silent defendants; trial order | formalised ((5) structural) |
| r 57.11 | Part 38 disapplied; discontinuance or dismissal only by order | formalised |

Counts for this file: 11 formalised, 0 partial, 0 structural, 0 omitted
(some paragraphs structural, as noted).
-/

namespace CPR
namespace Part57

open Date Part02 Part07

/-! ## r 57.1: scope and definitions -/

/-- r 57.1(1): the kinds of proceedings Part 57 governs, one per Section. -/
inductive Proceeding
  /-- (a) Section I. -/
  | probateClaim
  /-- (b) Section II. -/
  | rectificationOfWill
  /-- (c) Section III: substitution or removal of a personal representative
  (claim or application). -/
  | substitutionOrRemovalOfPR
  /-- (d) Section IV: Inheritance (Provision for Family and Dependants) Act
  1975. justice.gov.uk prints "Inheritance (Provision for Family
  Dependents) Act 1975" here, though it has the title right in r 57.14
  [QA r57-1-1-d]. -/
  | inheritanceAct
  /-- (e) Section V: Presumption of Death Act 2013. -/
  | presumptionOfDeath
  /-- (f) Section VI: Guardianship (Missing Persons) Act 2017. -/
  | guardianship
  deriving DecidableEq, Repr

/-- The Section of Part 57 that governs each kind of proceeding. -/
def Proceeding.section : Proceeding → Nat
  | .probateClaim => 1
  | .rectificationOfWill => 2
  | .substitutionOrRemovalOfPR => 3
  | .inheritanceAct => 4
  | .presumptionOfDeath => 5
  | .guardianship => 6

/-- r 57.1(2)(a): the remedies that make a claim a probate claim. -/
inductive ProbateRemedy
  /-- (i) the grant of probate of the will, or letters of administration of
  the estate, of a deceased person. -/
  | grant
  /-- (ii) the revocation of such a grant. -/
  | revocation
  /-- (iii) a decree pronouncing for or against the validity of an alleged
  will. -/
  | validityDecree
  deriving DecidableEq, Repr

/-- A claim, as far as r 57.1(2)(a) is concerned. -/
structure ClaimNature where
  /-- The r 57.1(2)(a) remedies claimed. -/
  probateRemedies : List ProbateRemedy
  /-- The claim is non-contentious (common form) probate business.

  [QA r57-1-2-a] Both sites print the note to r 57.1(2)(a) as "(Section 128
  of the Supreme Court Act 1981 defines non-contentious (or common form)
  probate business.)". The Act has been the Senior Courts Act 1981 since
  1 October 2009, and CRA 2005 Sch 11 para 1(2) substitutes the new name
  "wherever they occur in any enactment"; legislation.gov.uk has not
  applied the substitution. -/
  nonContentious : Bool
  deriving DecidableEq, Repr

/-- **r 57.1(2)(a)**: a "probate claim" is a claim for one of the three
remedies that is not non-contentious (common form) probate business. -/
abbrev ClaimNature.isProbateClaim (c : ClaimNature) : Prop :=
  c.probateRemedies ≠ [] ∧ c.nonContentious = false

/-- Common form business is never a probate claim, whatever is sought. -/
theorem ClaimNature.commonForm_not_probate (c : ClaimNature) (h : c.nonContentious = true) :
    ¬ c.isProbateClaim := by
  rintro ⟨-, h'⟩; simp_all

/-- Where proceedings are. `Part57A.HighCourtSeat` supplies the r 57A.1
definitions (Rolls Building, BPD DR). -/
inductive Venue
  /-- The Business and Property Division of the High Court, at a seat, in a
  list. -/
  | bpd (seat : Part57A.HighCourtSeat) (list : Part57A.BPDList)
  /-- The Family Division of the High Court. -/
  | familyDivision (seat : Part57A.HighCourtSeat)
  /-- Any other part of the High Court (e.g. the King's Bench Division). -/
  | otherHighCourt (seat : Part57A.HighCourtSeat)
  /-- The County Court at a hearing centre; the flag says whether the
  centre is one listed in paragraph 4.1(b) of PD 57AA (r 57.2(3), r 57.9(4)(b)). -/
  | countyCourt (centre : String) (listedInPD57AA_4_1b : Bool)
  deriving DecidableEq, Repr

def Venue.isHighCourt : Venue → Bool
  | .countyCourt _ _ => false
  | _ => true

/-- The venue is a Property, Trusts and Probate List of the Business and
Property Division (at the Rolls Building or in a BPD DR). -/
def Venue.inPTPList : Venue → Bool
  | .bpd s .propertyTrustsProbate => s.inBPD
  | _ => false

/-- r 57.1(2)(b): the offices that can be a "relevant office". -/
inductive Office
  /-- (i) a BPD DR. -/
  | bpdDR (r : Part57A.DistrictRegistry)
  /-- (ii) the Business and Property Division at the Rolls Building. -/
  | rollsBuildingBPD
  /-- (iii) the office of a County Court hearing centre. -/
  | countyCourtCentre (centre : String)
  deriving DecidableEq, Repr

/-- The High Court seat of a venue, if it is in the High Court. -/
def Venue.seat? : Venue → Option Part57A.HighCourtSeat
  | .bpd s _ | .familyDivision s | .otherHighCourt s => some s
  | .countyCourt _ _ => none

/-- **r 57.1(2)(b)**: the relevant office is (i) for High Court proceedings
in a BPD DR, that registry; (ii) for any other High Court proceedings, the
Business and Property Division at the Rolls Building; (iii) for County Court
proceedings, the office of the hearing centre in question. -/
def Venue.relevantOffice : Venue → Office
  | .countyCourt c _ => .countyCourtCentre c
  | .bpd (.districtRegistry r) _ | .familyDivision (.districtRegistry r)
  | .otherHighCourt (.districtRegistry r) =>
      if r.specifiedInPD57AA then .bpdDR r else .rollsBuildingBPD
  | _ => .rollsBuildingBPD

/-- For any High Court proceedings, the relevant office is a seat of the
Business and Property Division (r 57.1(2)(b)(i)–(ii) read with r 57A.1(c)). -/
theorem relevantOffice_highCourt_inBPD (v : Venue) (h : v.isHighCourt = true) :
    v.relevantOffice = .rollsBuildingBPD ∨
      ∃ r, v.relevantOffice = .bpdDR r ∧ (Part57A.HighCourtSeat.districtRegistry r).inBPD = true := by
  cases v with
  | countyCourt => simp [Venue.isHighCourt] at h
  | bpd s _ | familyDivision s | otherHighCourt s =>
    cases s with
    | districtRegistry r =>
      by_cases hr : r.specifiedInPD57AA = true
      · right; exact ⟨r, by simp [Venue.relevantOffice, hr],
          by simp [Part57A.HighCourtSeat.inBPD, Part57A.HighCourtSeat.isBPDDR, hr]⟩
      · left; simp [Venue.relevantOffice, hr]
    | _ => left; rfl

/-- r 57.1(2)(c)–(d): kinds of document. -/
inductive DocumentKind
  | will
  /-- r 57.1(2)(d): "will" includes a codicil. -/
  | codicil
  | draftWill
  /-- Written instructions for a will. -/
  | writtenInstructions
  /-- A document purporting to be evidence of the contents, or to be a
  copy, of a will. -/
  | evidenceOfContentsOrCopy
  | other
  deriving DecidableEq, Repr

structure Document where
  kind : DocumentKind
  /-- For written instructions: made by or at the request of, or under the
  instructions of, the testator. -/
  instructionsFromTestator : Bool := false
  /-- For evidence of contents or a copy: the will is alleged to have been
  lost or destroyed. -/
  willAllegedLostOrDestroyed : Bool := false
  deriving DecidableEq, Repr

/-- r 57.1(2)(d): a codicil is a will. -/
def Document.isWill (d : Document) : Bool := d.kind == .will || d.kind == .codicil

/-- **r 57.1(2)(c)**: a "testamentary document" is a will (including a
codicil), a draft of a will, written instructions for a will made by or at
the request of or under the instructions of the testator, or a document
purporting to evidence the contents of, or to copy, a will alleged to have
been lost or destroyed. -/
def Document.isTestamentary (d : Document) : Bool :=
  match d.kind with
  | .will | .codicil | .draftWill => true
  | .writtenInstructions => d.instructionsFromTestator
  | .evidenceOfContentsOrCopy => d.willAllegedLostOrDestroyed
  | .other => false

/-- A copy of a will that is not alleged to be lost or destroyed is not a
testamentary document (the original is). -/
example : (Document.mk .evidenceOfContentsOrCopy false false).isTestamentary = false := by decide
example : (Document.mk .codicil false false).isTestamentary = true := by decide

/-! ## r 57.2: Section I; list; track -/

/-- **r 57.2(4)**: all probate claims are allocated to the multi-track. -/
def probateTrack : Track := .multi

/-- The multi-track ranks highest of the four tracks. -/
theorem probateTrack_rank (t : Track) : t.rank ≤ probateTrack.rank := by
  cases t <;> decide

/-! ## r 57.3: how to start a probate claim -/

inductive Procedure
  | part7
  | part8
  deriving DecidableEq, Repr

/-- How and where a probate claim was started. -/
structure Commencement where
  venue : Venue
  /-- The office in which the claim form was issued. -/
  issuedAt : Office
  procedure : Procedure
  deriving DecidableEq, Repr

/-- The venue is one where a probate claim may proceed: in the High Court, a
Property, Trusts and Probate List of the Business and Property Division
(r 57.2(2), r 57.3(a)); in the County Court, a hearing centre listed in
PD 57AA para 4.1(b) (r 57.2(3)). -/
def Venue.probateOk : Venue → Bool
  | .countyCourt _ listed => listed
  | v => v.inPTPList

/-- **r 57.3** (with r 57.2(2)–(3)): a probate claim must be commenced in the
relevant office (and, in the Business and Property Division, in a Property,
Trusts and Probate List) using the Part 7 procedure. -/
abbrev Commencement.proper (c : Commencement) : Prop :=
  c.venue.probateOk = true ∧ c.issuedAt = c.venue.relevantOffice ∧ c.procedure = .part7

/-- A probate claim can never be started under Part 8. -/
theorem Commencement.not_part8 (c : Commencement) (h : c.procedure = .part8) : ¬ c.proper := by
  rintro ⟨-, -, h'⟩; simp_all

/-- A probate claim cannot be started in the Family Division (contrast
claims under the 1975, 2013 and 2017 Acts, rr 57.15, 57.18, 57.26). -/
theorem Commencement.not_familyDivision (c : Commencement) (s : Part57A.HighCourtSeat)
    (h : c.venue = .familyDivision s) : ¬ c.proper := by
  rintro ⟨h', -⟩; simp [h, Venue.probateOk, Venue.inPTPList] at h'

/-- A properly started High Court probate claim is in a Property, Trusts and
Probate List and was issued in an office of the Business and Property
Division. -/
theorem Commencement.highCourt_in_PTP (c : Commencement) (hp : c.proper)
    (hh : c.venue.isHighCourt = true) :
    c.venue.inPTPList = true ∧ (c.issuedAt = .rollsBuildingBPD ∨
      ∃ r, c.issuedAt = .bpdDR r ∧ (Part57A.HighCourtSeat.districtRegistry r).inBPD = true) := by
  obtain ⟨h1, h2, -⟩ := hp
  refine ⟨?_, h2 ▸ relevantOffice_highCourt_inBPD c.venue hh⟩
  revert h1 hh
  cases c.venue <;> simp [Venue.probateOk, Venue.isHighCourt]

/-- Example: a claim issued at the Rolls Building in the PTP List under
Part 7 is properly started; the same claim issued in Leeds is not (Leeds
would be the relevant office only for proceedings in the Leeds BPD DR). -/
example : (Commencement.mk (.bpd .rollsBuildingBPD .propertyTrustsProbate)
    .rollsBuildingBPD .part7).proper := by decide
example : ¬ (Commencement.mk (.bpd .rollsBuildingBPD .propertyTrustsProbate)
    (.bpdDR ⟨"Leeds", true⟩) .part7).proper := by decide

/-! ## r 57.4: acknowledgment of service and defence -/

/-- How the claim form was served, for the r 57.4(3) extension. -/
inductive ServiceRoute
  /-- Within the jurisdiction. -/
  | within
  /-- Out of the jurisdiction under r 6.32 (Scotland or Northern Ireland):
  the r 6.35(2) periods apply. -/
  | underR632
  /-- Out of the jurisdiction under r 6.33 (out of the United Kingdom): the
  r 6.35(5)/PD 6B period, here an input in days. -/
  | underR633 (pd6bAosDays : Nat)
  deriving DecidableEq, Repr

/-- **r 57.4(2)–(3)**: the acknowledgment period in days. Within the
jurisdiction 28 days (r 57.4(2)); out of it, 14 days longer than the
r 6.35 / PD 6B period for acknowledging service.

Modelling choice: "the relevant period specified in rule 6.35" is read as
the period for filing an acknowledgment of service under r 6.35 (21 days for
service in Scotland or Northern Ireland, `Part06.period635`), which, like the
r 57.4(2) period, runs from service of the particulars of claim. -/
def aosPeriod : ServiceRoute → Nat
  | .within => 28
  | .underR632 => Part06.period635 false .acknowledgment + 14
  | .underR633 n => n + 14

/-- **r 57.4(2)**: the last day for filing an acknowledgment of service:
28 days (or the r 57.4(3) period) after service of the particulars of claim
where the claim form said they were to follow, otherwise after service of
the claim form. -/
def aosDeadline (claimFormServed : Date) (p : Particulars) (r : ServiceRoute) : Date :=
  Part15.particularsServed claimFormServed p + aosPeriod r

/-- **r 57.4(4)**: r 15.4 applies with "under Part 10" omitted from
r 15.4(1)(b): a defendant who files an acknowledgment of service (under
r 57.4) has 28 days after service of the particulars of claim to file a
defence (plus any r 15.5 extension); otherwise 14 days (r 15.4(1)(a)).
This covers service within the jurisdiction only (the r 15.4(2) variations
are out of scope).

[QA r57-4-4] Both sources print r 57.4(4) as "Rule 15(4) (which provides
the period for filing a defence) applies as if the words “under Part 10”
were omitted from rule 15.4(1)(b)". There is no "rule 15(4)".

Modelling choice: "Rule 15(4)" is read as r 15.4, the rule the same sentence
goes on to name. Without the modification a defendant who acknowledges
service under r 57.4, not under Part 10, would have only the 14 days of
r 15.4(1)(a) (`rule15_4_modification_matters`). -/
def defenceDeadline (claimFormServed : Date) (p : Particulars) (aosFiled : Bool)
    (ext : Part15.Extension) : Date :=
  Part15.deadline claimFormServed p aosFiled ext

/-- A probate defendant has twice the ordinary 14 days of r 10.3(1) to
acknowledge service. -/
theorem aos_fourteen_days_longer (cf : Date) (p : Particulars) :
    (aosDeadline cf p .within).num = (Part10.deadline cf p).num + 14 := by
  rw [aosDeadline, Part15.particularsServed_eq_aosStart]
  simp [aosPeriod, Part10.deadline]

/-- In a probate claim, the acknowledgment of service and the defence (of a
defendant who acknowledges) are due on the same day, absent an agreed
extension. -/
theorem aos_and_defence_same_day (cf : Date) (p : Particulars) :
    aosDeadline cf p .within = defenceDeadline cf p true Part15.Extension.none := by
  simp [aosDeadline, defenceDeadline, Part15.deadline, aosPeriod, Part15.period,
    Part15.Extension.none]

/-- The defence is never due before the acknowledgment. -/
theorem aos_le_defence (cf : Date) (p : Particulars) (ext : Part15.Extension) :
    (aosDeadline cf p .within).num ≤ (defenceDeadline cf p true ext).num := by
  simp [aosDeadline, defenceDeadline, Part15.deadline, aosPeriod, Part15.period]

/-- Served in Scotland or Northern Ireland, a probate defendant has 35 days
(21 + 14) after service of the particulars to acknowledge service: 7 days
more than in England and Wales. -/
theorem aos_scotland_ni (cf : Date) (p : Particulars) :
    (aosDeadline cf p .underR632).num = (aosDeadline cf p .within).num + 7 := by
  simp [aosDeadline, aosPeriod, Part06.period635]

/-- r 57.4(2) read with r 2.8 (a period of more than 5 days). -/
theorem aos_inTime_iff (cal : Calendar) (cf d : Date) (p : Particulars) :
    withinDaysAfter cal 28 (Part15.particularsServed cf p) d ↔
      (Part15.particularsServed cf p).num ≤ d.num ∧ d.num ≤ (aosDeadline cf p .within).num := by
  rw [withinDaysAfter_long cal (by decide)]
  simp [aosDeadline, aosPeriod]

/-- r 57.4(4) [QA r57-4-4]: with the modification applied, a defendant who
acknowledges service of a claim form and particulars served on Monday
2 March 2026 has until Monday 30 March 2026 for the defence; under r 15.4
unmodified, the r 57.4 acknowledgment not being one "under Part 10", the
defence would be due on Monday 16 March 2026. -/
theorem rule15_4_modification_matters :
    defenceDeadline (Date.ofYMD 2026 3 2) .withClaimForm true Part15.Extension.none =
        Date.ofYMD 2026 3 30 ∧
      defenceDeadline (Date.ofYMD 2026 3 2) .withClaimForm false Part15.Extension.none =
        Date.ofYMD 2026 3 16 := by decide

/-- Example: claim form and particulars deemed served on Monday 2 March
2026: acknowledgment and defence both due by Monday 30 March 2026. -/
example : aosDeadline (Date.ofYMD 2026 3 2) .withClaimForm .within = Date.ofYMD 2026 3 30 ∧
    defenceDeadline (Date.ofYMD 2026 3 2) .withClaimForm true Part15.Extension.none =
      Date.ofYMD 2026 3 30 := by decide

/-! ## r 57.5: lodging testamentary documents; evidence; inspection -/

inductive Role
  | claimant
  | defendant
  deriving DecidableEq, Repr

/-- Has the step been taken on or before day `t`? -/
def doneBy (o : Option Date) (t : Date) : Bool := o.any (·.num ≤ t.num)

/-- One party's position under r 57.5. -/
structure Lodging where
  role : Role
  /-- Date of issue of the claim form. -/
  issued : Date
  /-- For a defendant: when (if ever) it acknowledged service. -/
  aosFiledOn : Option Date
  /-- r 57.5(1): the party has any testamentary document of the deceased in
  its possession or control. -/
  holdsDocuments : Bool
  docsLodgedOn : Option Date
  /-- r 57.5(3)–(4): when the written evidence about testamentary documents
  was filed. -/
  evidenceFiledOn : Option Date
  /-- r 57.5(2), (4), (6): the court (or a practice direction under Part 57)
  has provided otherwise for the timing. -/
  timingVaried : Bool
  deriving DecidableEq, Repr

/-- r 57.5(2), (4): the day by which documents and evidence are due: the
claimant, when the claim form is issued; a defendant, when it acknowledges
service (`none` until it does: the obligation in (3) falls on "every
defendant who acknowledges service").

Modelling choice: "when the claim form is issued" / "when he acknowledges
service" is read as "on or before that day". -/
def Lodging.dueOn (l : Lodging) : Option Date :=
  match l.role with
  | .claimant => some l.issued
  | .defendant => l.aosFiledOn

/-- **r 57.5(1)–(2)**: testamentary documents in the party's possession or
control were lodged in time (or none were held, or the court varied the
timing). -/
def Lodging.docsInTime (l : Lodging) : Bool :=
  l.timingVaried || !l.holdsDocuments || l.dueOn.all (doneBy l.docsLodgedOn)

/-- **r 57.5(3)–(4)**: the written evidence was filed in time. Unlike the
documents, the evidence is needed even from a party that holds no document
(it must then say so, or describe documents it knows of). -/
def Lodging.evidenceInTime (l : Lodging) : Bool :=
  l.timingVaried || l.dueOn.all (doneBy l.evidenceFiledOn)

/-- A document known to the party giving evidence (r 57.5(3)). -/
structure KnownDocument where
  /-- (a) described in the evidence. -/
  described : Bool
  /-- In the party's own possession or control. -/
  inOwnPossessionOrControl : Bool
  /-- (b) the name and address of the person holding it are given. -/
  holderNameAndAddressGiven : Bool
  /-- (b) the evidence states that the holder's name or address is not
  known. -/
  statesHolderUnknown : Bool
  deriving DecidableEq, Repr

/-- The written evidence about testamentary documents (specimen form annexed
to PD 57). -/
structure TestamentaryEvidence where
  known : List KnownDocument
  /-- (a) states that the party knows of no testamentary document. -/
  statesNoKnowledge : Bool
  deriving DecidableEq, Repr

/-- **r 57.5(3)**: the evidence (a) describes every testamentary document the
party knows of, or states that it knows of none; (b) for each document not in
its possession or control, gives the holder's name and address, or states
that it does not know them. -/
def TestamentaryEvidence.complete (e : TestamentaryEvidence) : Bool :=
  (if e.known.isEmpty then e.statesNoKnowledge else e.known.all (·.described)) &&
    e.known.all (fun k => k.inOwnPossessionOrControl || k.holderNameAndAddressGiven ||
      k.statesHolderUnknown)

/-- A party that knows of no document must say so; evidence that is silent
about documents does not comply. -/
theorem TestamentaryEvidence.silence_incomplete (e : TestamentaryEvidence)
    (h : e.known = []) (hs : e.statesNoKnowledge = false) : e.complete = false := by
  simp [TestamentaryEvidence.complete, h, hs]

/-- **r 57.5(5)**: a party may inspect another party's lodged documents and
filed evidence only once it has itself lodged its documents and filed its
evidence, or with the court's permission.

Modelling choice: a party that holds no testamentary document has nothing to
lodge; `ownDocsLodged` should then be `true`. -/
abbrev mayInspect (ownDocsLodged ownEvidenceFiled permission : Bool) : Prop :=
  (ownDocsLodged = true ∧ ownEvidenceFiled = true) ∨ permission = true

/-- A party that has not filed its own evidence cannot inspect the others'
without permission. -/
theorem no_inspection_without_own_evidence (d : Bool) :
    ¬ mayInspect d false false := by
  rintro (⟨-, h⟩ | h) <;> simp_all

/-! ## r 57.6: revocation of an existing grant -/

/-- A probate claim seeking revocation of a grant. People are identified by
number. -/
structure RevocationClaim where
  /-- r 57.6(1): every person entitled, or claiming to be entitled, to
  administer the estate under the grant. -/
  entitledUnderGrant : List Nat
  parties : List Nat
  /-- r 57.6(2): the claimant is the person to whom the grant was made. -/
  claimantIsGrantee : Bool
  /-- r 57.6(4): the grant is already lodged at the court (including the
  Principal Registry of the Family Division or a district probate
  registry). -/
  grantAlreadyLodged : Bool
  deriving DecidableEq, Repr

/-- **r 57.6(1)**: every such person is a party. -/
def RevocationClaim.partiesComplete (c : RevocationClaim) : Bool :=
  c.entitledUnderGrant.all (c.parties.contains ·)

/-- **r 57.6(2), (4)**: the claimant must lodge the grant in the relevant
office when the claim form is issued. -/
def RevocationClaim.claimantMustLodge (c : RevocationClaim) : Bool :=
  c.claimantIsGrantee && !c.grantAlreadyLodged

/-- **r 57.6(3)–(4)**: a defendant with the grant under its control must
lodge it when acknowledging service. -/
def RevocationClaim.defendantMustLodge (c : RevocationClaim) (hasControl : Bool) : Bool :=
  hasControl && !c.grantAlreadyLodged

/-- Once the grant is at the court (or the Principal Registry or a district
probate registry), nobody need lodge it again. -/
theorem RevocationClaim.no_duty_if_lodged (c : RevocationClaim) (h : c.grantAlreadyLodged = true)
    (hc : Bool) : c.claimantMustLodge = false ∧ c.defendantMustLodge hc = false := by
  simp [RevocationClaim.claimantMustLodge, RevocationClaim.defendantMustLodge, h]

/-! ## r 57.7: contents of statements of case -/

/-- The contentions that r 57.7(3)–(4) single out. -/
inductive Contention
  /-- (3) the testator did not know of and approve the contents. -/
  | wantOfKnowledgeAndApproval
  /-- (4)(a) the will was not duly executed. -/
  | notDulyExecuted
  /-- (4)(b) the testator lacked testamentary capacity. -/
  | lackOfCapacity
  /-- (4)(c) execution obtained by undue influence. -/
  | undueInfluence
  /-- (4)(c) execution obtained by fraud. -/
  | fraud
  deriving DecidableEq, Repr

structure Plea where
  contention : Contention
  /-- The contention is set out specifically. -/
  specificallySetOut : Bool
  /-- Particulars of the facts and matters relied on are given. -/
  particularsGiven : Bool
  deriving DecidableEq, Repr

/-- **r 57.7(3)–(4)**: every contention needs particulars of the facts and
matters relied on; the (4) contentions must also be set out specifically. -/
def Plea.compliant (p : Plea) : Bool :=
  match p.contention with
  | .wantOfKnowledgeAndApproval => p.particularsGiven
  | _ => p.specificallySetOut && p.particularsGiven

/-- A statement of case in a probate claim. -/
structure StatementOfCase where
  isClaimForm : Bool
  /-- (1) the claim form states the nature of the interest of the claimant
  and of each defendant in the estate. -/
  statesInterests : Bool
  /-- (2) the party disputes another party's interest ... -/
  disputesAnInterest : Bool
  /-- ... and states this and sets out its reasons. -/
  disputeStatedWithReasons : Bool
  pleas : List Plea
  deriving DecidableEq, Repr

/-- **r 57.7(1)–(4)**. -/
def StatementOfCase.compliant (s : StatementOfCase) : Bool :=
  (!s.isClaimForm || s.statesInterests) &&
    (!s.disputesAnInterest || s.disputeStatedWithReasons) &&
    s.pleas.all Plea.compliant

/-- An unparticularised plea of undue influence makes the statement of case
non-compliant. -/
theorem StatementOfCase.bare_undue_influence (s : StatementOfCase) (p : Plea) (hp : p ∈ s.pleas)
    (hc : p.contention = .undueInfluence) (hn : p.particularsGiven = false) :
    s.compliant = false := by
  have : p.compliant = false := by simp [Plea.compliant, hc, hn]
  simp only [StatementOfCase.compliant, Bool.and_eq_false_iff]
  right
  simp only [List.all_eq_false]
  exact ⟨p, hp, by simp [this]⟩

/-- r 57.7(5)(a): a defendant's notice that it raises no positive case but
insists on proof in solemn form and will cross-examine the attesting
witnesses. -/
structure SolemnFormNotice where
  givenInDefence : Bool
  /-- The defendant raises a positive case (which the notice disclaims). -/
  raisesPositiveCase : Bool
  deriving DecidableEq, Repr

def SolemnFormNotice.valid (n : SolemnFormNotice) : Bool :=
  n.givenInDefence && !n.raisesPositiveCase

/-- **r 57.7(5)(b)**: where such a notice is given, the court may order costs
against the defendant only if it considers there was no reasonable ground
for opposing the will. (Otherwise the general costs rules apply: `True`.) -/
abbrev mayOrderCostsAgainst (n : SolemnFormNotice) (noReasonableGround : Bool) : Prop :=
  n.valid = true → noReasonableGround = true

/-- A defendant who gives a proper solemn-form notice and had reasonable
ground to oppose the will cannot be ordered to pay costs under
r 57.7(5)(b). -/
theorem solemn_form_costs_protection (n : SolemnFormNotice) (h : n.valid = true) :
    ¬ mayOrderCostsAgainst n false := by
  intro h'; simp_all

/-! ## r 57.8: counterclaim -/

/-- **r 57.8(1)**: a defendant contending it has any claim or is entitled to
any remedy relating to the grant must serve a counterclaim making that
contention. -/
abbrev counterclaimDutyMet (contendsRemedyAsToGrant counterclaimServed : Bool) : Prop :=
  contendsRemedyAsToGrant = true → counterclaimServed = true

/-- **r 57.8(2)**: where the claimant fails to serve particulars of claim in
time, the defendant may, with permission, serve a counterclaim, and the
claim then proceeds as if the counterclaim were the particulars of claim.

Modelling choice: "fails to serve particulars of claim within the time
allowed" is judged against r 7.4 (14 days after service of the claim form,
and no later than the r 7.5 latest time): particulars served late, or not
served by day `t` when either limit has passed. -/
abbrev mayServeCounterclaimInLieu (cal : Calendar) (issued claimFormServed : Date)
    (particularsServedOn : Option Date) (t : Date) (permission : Bool) : Prop :=
  permission = true ∧
    match particularsServedOn with
    -- served, but late under r 7.4
    | some d => ¬ particularsInTime cal issued claimFormServed (.servedLater d)
    -- never served, and the r 7.4 time has run out by day `t`
    | none => (claimFormServed + 14).num < t.num ∨ (lastDayForStep issued).num < t.num

/-- Without permission, the defendant cannot serve a counterclaim in lieu of
particulars. -/
theorem counterclaim_in_lieu_needs_permission (cal : Calendar) (i s : Date) (o : Option Date)
    (t : Date) : ¬ mayServeCounterclaimInLieu cal i s o t false := by
  rintro ⟨h, -⟩; simp_all

/-! ## r 57.9: probate counterclaim in other proceedings -/

/-- Outcome of an application under r 3.1(2)(e) or r 3.4 about the probate
counterclaim (as r 57.9(4) puts it).

[QA r57-9-4] r 57.9(4) still refers to "an order under rule 3.1(2)(e) or
3.4 for the probate counterclaim to be dealt with in separate proceedings".
Since 1 October 2024 (S.I. 2024/839, r 5(1)(a), which relettered
r 3.1(2)) the power to "direct that part of any proceedings (such as a
counterclaim) be dealt with as separate proceedings" is r 3.1(2)(f), and
r 3.1(2)(e) is the power to "hold a hearing and receive evidence by
telephone" (`r57_9_4_cites_remote_hearing`).

Modelling choice: the reference is read as r 3.1(2)(f); the outcome
`separateProceedings` is an order under that power. -/
inductive ApplicationOutcome
  | notDecided
  | refused
  /-- Order that the probate counterclaim be dealt with in separate
  proceedings. -/
  | separateProceedings
  | struckOut
  deriving DecidableEq, Repr

/-- r 57.9(4) as printed [QA r57-9-4]: in the current r 3.1(2) (lettered
(a)–(p), `Part03.Power.all`), paragraph (e) is the remote-hearing power and
the separate-proceedings power is paragraph (f). -/
theorem r57_9_4_cites_remote_hearing :
    Part03.Power.all[4]? = some .remoteHearing ∧
      Part03.Power.all[5]? = some .separateProceedings := ⟨rfl, rfl⟩

/-- r 57.9(1): a "probate counterclaim" is a counterclaim, in a claim other
than a probate claim, for a r 57.1(2)(a) remedy. -/
structure ProbateCounterclaim where
  cal : Calendar
  servedOn : Date
  /-- (3) states the nature of each party's interest in the estate. -/
  statesInterests : Bool
  /-- (4) when an application notice was issued, if at all. -/
  applicationIssuedOn : Option Date
  outcome : ApplicationOutcome
  /-- (4) the proceedings are already in a PTP List of the Business and
  Property Division, or at a County Court hearing centre listed in
  PD 57AA para 4.1(b). -/
  alreadyInPlace : Bool

/-- r 57.9(4): an application issued within 7 days after service of the
probate counterclaim (r 2.8: a period of more than 5 days, every day
counts). -/
def ProbateCounterclaim.applicationInTime (c : ProbateCounterclaim) : Bool :=
  match c.applicationIssuedOn with
  | some d => decide (withinDaysAfter c.cal 7 c.servedOn d)
  | none => false

/-- What r 57.9(4)–(5) require the court to transfer. -/
inductive TransferOrder
  /-- (4) the whole proceedings. -/
  | wholeProceedings
  /-- (5) the probate counterclaim alone, once it is in separate proceedings. -/
  | counterclaimOnly
  | noTransfer
  deriving DecidableEq, Repr

/-- **r 57.9(4)–(5)**: unless an application is issued within 7 days and
granted, the court will order the transfer of the proceedings to a PTP List
(or, if the County Court has jurisdiction, a listed hearing centre); if the
counterclaim is sent to separate proceedings, it alone is transferred; if it
is struck out, nothing is.

Modelling choice: r 57.9(4) speaks of the transfer of "the proceedings"
after an unsuccessful or late application; a successful *strike-out* is read
as removing the need for any transfer, and a separate-proceedings order as
triggering (5) only.

[QA part57-wording-slips] r 57.9(4) reads "transfer of the proceedings to
either— (a) a Property, Trusts and Probate List ...; or (b) if the County
Court has jurisdiction, to a County Court hearing centre": sub-paragraph (b)
repeats the "to" that stands before "either". -/
def ProbateCounterclaim.transfer (c : ProbateCounterclaim) : TransferOrder :=
  if c.alreadyInPlace then .noTransfer
  else if c.applicationInTime then
    match c.outcome with
    | .separateProceedings => .counterclaimOnly
    | .struckOut => .noTransfer
    | _ => .wholeProceedings
  else .wholeProceedings

/-- r 57.9(4)(a)–(b): permissible destinations. -/
def transferDestinations (countyCourtHasJurisdiction : Bool) : List String :=
  "Property, Trusts and Probate List of the Business and Property Division" ::
    (if countyCourtHasJurisdiction then ["County Court hearing centre listed in PD 57AA para 4.1(b)"]
     else [])

/-- With no application at all, the proceedings must go to a PTP List (or a
listed hearing centre) unless already there. -/
theorem ProbateCounterclaim.no_application_transfer (c : ProbateCounterclaim)
    (h : c.applicationIssuedOn = none) (hp : c.alreadyInPlace = false) :
    c.transfer = .wholeProceedings := by
  simp [ProbateCounterclaim.transfer, ProbateCounterclaim.applicationInTime, h, hp]

/-- A late application achieves nothing, even if the court would otherwise
grant it: the whole proceedings are transferred. -/
theorem ProbateCounterclaim.late_application_transfer (c : ProbateCounterclaim) (d : Date)
    (h : c.applicationIssuedOn = some d) (hl : c.servedOn.num + 7 < d.num)
    (hp : c.alreadyInPlace = false) : c.transfer = .wholeProceedings := by
  have : c.applicationInTime = false := by
    simp only [ProbateCounterclaim.applicationInTime, h, withinDaysAfter_long c.cal
      (by decide : 5 < 7), decide_eq_false_iff_not]
    omega
  simp [ProbateCounterclaim.transfer, hp, this]

/-- Example: a probate counterclaim served on Monday 2 March 2026. A
strike-out application issued on Monday 9 March is in time, and if it
succeeds nothing is transferred; issued on Tuesday 10 March it is too late,
and the whole proceedings go to a PTP List even though it succeeded. -/
example :
    let c : ProbateCounterclaim := ⟨Calendar.englandWales, Date.ofYMD 2026 3 2, true,
      some (Date.ofYMD 2026 3 9), .struckOut, false⟩
    c.transfer = .noTransfer ∧
      { c with applicationIssuedOn := some (Date.ofYMD 2026 3 10) }.transfer = .wholeProceedings := by
  decide

/-! ## r 57.10: failure to acknowledge service or to file a defence -/

/-- r 57.10(1) operates through r 12.2(c) (a rule providing that default
judgment is not available): the r 12.2 exclusions for a probate claim. -/
def probateExclusions (consumerCreditGoods part8Claim : Bool) : Part12.Exclusions :=
  ⟨consumerCreditGoods, part8Claim, true⟩

/-- **r 57.10(1)**: default judgment cannot be obtained in a probate claim,
on any day, whatever the defendant's default. -/
theorem no_default_judgment (c : Part12.Claim) (cc p8 : Bool)
    (h : c.exclusions = probateExclusions cc p8) : ∀ t, ¬ c.mayObtainDefaultJudgment t := by
  rintro t ⟨he, -⟩
  simp [h, probateExclusions, Part12.Exclusions.any] at he

/-- Even a defendant who files nothing at all, with every Part 12 condition
otherwise met, cannot suffer default judgment in a probate claim. -/
theorem no_default_judgment_even_in_default (c : Part12.Claim) (t : Date)
    (h : c.exclusions = probateExclusions false false)
    (_hdefault : c.defaultOfAcknowledgment t) (_hbars : c.bars.any c.moneyClaim = false)
    (_hcert : c.certificateOfServiceFiled = true) : ¬ c.mayObtainDefaultJudgment t :=
  no_default_judgment c false false h t

/-- A defendant's position for r 57.10(2)–(4). -/
structure DefendantStatus where
  aosFiledOn : Option Date
  defenceFiledOn : Option Date
  /-- The r 57.4(2) deadline for this defendant. -/
  aosDeadline : Date
  /-- The r 57.4(4) / r 15.4 deadline for this defendant. -/
  defenceDeadline : Date
  /-- Written evidence of service of the claim form on this defendant has
  been filed. -/
  serviceEvidenceFiled : Bool
  /-- The particulars were neither contained in nor served with the claim
  form ... -/
  particularsSeparate : Bool
  /-- ... and written evidence of their service has been filed. -/
  particularsServiceEvidenceFiled : Bool
  deriving DecidableEq, Repr

def DefendantStatus.evidenceOfService (d : DefendantStatus) : Bool :=
  d.serviceEvidenceFiled && (!d.particularsSeparate || d.particularsServiceEvidenceFiled)

/-- **r 57.10(2)**: on day `t` the claimant may proceed as if a defendant
(one of several) who has not acknowledged service had done so, once the time
for acknowledging has expired and evidence of service is filed. -/
abbrev DefendantStatus.mayTreatAsAcknowledged (d : DefendantStatus) (t : Date) : Prop :=
  doneBy d.aosFiledOn t = false ∧ d.aosDeadline.num < t.num ∧ d.evidenceOfService = true

/-- **r 57.10(3)–(4)**: if no defendant acknowledges service, or no
defendant files a defence, the claimant may (unless the court has ordered
discontinuance on the claimant's application), once the relevant time has
expired, apply for an order that the claim proceed to trial, filing evidence
of service on each defendant.

Modelling choice: "If no defendant acknowledges service or files a defence"
is read as two alternative triggers (no acknowledgment from anyone, after the
acknowledgment time; or no defence from anyone, after the defence time),
matching "(as the case may be)". -/
abbrev mayApplyForTrialOrder (ds : List DefendantStatus) (discontinuanceOrdered : Bool)
    (t : Date) : Prop :=
  discontinuanceOrdered = false ∧ ds.all DefendantStatus.evidenceOfService = true ∧
    ((ds.all (fun d => !doneBy d.aosFiledOn t && decide (d.aosDeadline.num < t.num)) = true) ∨
     (ds.all (fun d => !doneBy d.defenceFiledOn t && decide (d.defenceDeadline.num < t.num)) = true))

/-- Before the acknowledgment and defence times of a defendant have expired,
the claimant cannot apply under r 57.10(3). -/
theorem no_trial_application_too_early (ds : List DefendantStatus) (b : Bool) (t : Date)
    (d : DefendantStatus) (hd : d ∈ ds) (ha : t.num ≤ d.aosDeadline.num)
    (hdef : t.num ≤ d.defenceDeadline.num) : ¬ mayApplyForTrialOrder ds b t := by
  rintro ⟨-, -, h | h⟩
  · have := List.all_eq_true.mp h d hd; simp at this; omega
  · have := List.all_eq_true.mp h d hd; simp at this; omega

/-- r 57.10(5): on making a trial order the court may direct trial on
written evidence. Structural: the power has no further conditions. -/
abbrev mayDirectWrittenEvidenceTrial (trialOrderMade : Bool) : Prop := trialOrderMade = true

/-! ## r 57.11: discontinuance and dismissal -/

/-- Who applies under r 57.11(2). -/
inductive Applicant
  | claimant
  | defendant (acknowledgedService : Bool)
  | nonParty
  deriving DecidableEq, Repr

/-- **r 57.11(2)**: the claimant, or a defendant who has acknowledged
service, may apply. -/
def Applicant.mayApply : Applicant → Bool
  | .claimant => true
  | .defendant aos => aos
  | .nonParty => false

/-- **r 57.11(1)–(2)**: how a claim may be brought to an end without trial.
Part 38 does not apply to probate claims; instead the court may, at any
stage, on an application by a person entitled to apply, order the claim to
be discontinued or dismissed (and a grant to the person entitled). Other
claims follow r 38.2. -/
abbrev mayDiscontinue (isProbateClaim : Bool) (r : Part38.Restrictions)
    (applicant : Applicant) (courtOrders : Bool) : Prop :=
  if isProbateClaim then applicant.mayApply = true ∧ courtOrders = true
  else r.mayDiscontinue

/-- A probate claimant can never discontinue unilaterally: even where
Part 38 would allow discontinuance as of right, an order is needed. -/
theorem probate_needs_order (r : Part38.Restrictions) (a : Applicant) (_h : r.unrestricted) :
    ¬ mayDiscontinue true r a false := by
  simp [mayDiscontinue]

/-- ... whereas the same sole claimant in an ordinary claim may discontinue
as of right (r 38.2). -/
theorem ordinary_as_of_right (r : Part38.Restrictions) (a : Applicant) (h : r.unrestricted) :
    mayDiscontinue false r a false := by
  simp only [mayDiscontinue]
  exact Part38.Restrictions.as_of_right r h

/-- A defendant who has not acknowledged service cannot obtain a
discontinuance or dismissal order. -/
theorem silent_defendant_cannot_apply (r : Part38.Restrictions) (o : Bool) :
    ¬ mayDiscontinue true r (.defendant false) o := by
  simp [mayDiscontinue, Applicant.mayApply]

end Part57
end CPR
