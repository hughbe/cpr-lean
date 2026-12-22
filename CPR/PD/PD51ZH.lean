import CPR.Part51.Main
import CPR.Part02.Time
import CPR.Part06.Service

/-!
# Practice Direction 51ZH: Access to Public Domain Documents

Supplements CPR Part 51 (a pilot scheme under r 51.2), with rr 5.4B and
5.4C and Part 23.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/practice-direction-51zh-access-to-public-domain-documents>,
page "Updated: Thursday, 1 October 2026", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to
(rr 5.4B, 5.4C, 39.2, 51.2, Part 23) are read from legislation.gov.uk (SI
1998/3132, up to date to 14 Dec 2026).

| Para  | Subject                                                      | Status |
|-------|--------------------------------------------------------------|--------|
| 1     | Made under r 51.2; Pilot Period; Pilot Courts; documents     | formalised (`pilot` as a `Part51.TemporaryPD`) |
| 2     | No filing requirement where a party is unrepresented and not on CE-File | formalised |
| 3     | Other filing duties and access rights unaffected             | structural |
| 4     | Other orders the court may make                              | structural |
| 5     | Only documents in Pilot Court proceedings                    | formalised |
| 6     | Definitions, including the Filing Period                     | formalised (`filingPeriodEnd`) |
| 7–9   | Public Domain Documents                                      | formalised |
| 10    | The Filing Requirement; Table A designations                 | formalised |
| 11    | Order to file                                                | formalised |
| 12    | Access by any person                                         | formalised |
| 13    | Filing Modification Orders                                   | formalised |
| 14    | Who may seek an FMO                                          | formalised |
| 15–17 | Requests before the Filing Period; suspension of the period  | formalised |
| 18    | FMO for a document already in the public domain              | formalised |
| 19    | Non-party application for a copy despite an FMO              | formalised |

Counts: 13 formalised, 0 partial, 2 structural, 0 omitted.

## Source check

rr 5.4B and 5.4C (supply of documents from court records) and Part 23 are
current on legislation.gov.uk to 14 December 2026, and the Commercial Court,
the London Circuit Commercial Court and the Financial List are courts and
lists of the Business and Property Division (Parts 57A, 58, 59 and 63A, as
amended by S.I. 2026/817 from 1 October 2026). Points in the text:

* [QA pd51zh-para6-filing-period] Para 6(a) defines the Filing Period for
  skeleton arguments and written submissions as "two clear days after the
  start of the hearing or hearing day", which names a point in time and not
  a period. It gives no start and no time of day. Para 7 makes a document a
  Public Domain Document "from the start of the Filing Period", and paras 15
  and 16 require a request "before the commencement of the expected Filing
  Period", so for these documents neither moment is fixed
  (`filingPeriodStart`).
* [QA pd51zh-para6-fmo] The definition of an FMO reads "“a Filing
  Modification Order” “FMO” means an order made under paragraph13 …", with
  no word or bracket joining the two terms and no space in "paragraph13".
* [QA pd51zh-para14] Para 14(b) ends "in relation to the document in which
  they are named or referred."; "to" is missing after "referred".
* [QA pd51zh-para16] Para 14(b) lets a Non-party "named or referred to" in a
  document seek an FMO, and para 18 gives the procedure for a Non-party
  "named or referred to" once the document is a Public Domain Document. Para
  16, which gives the procedure before the Filing Period, speaks only of a
  Non-party "named in" the document (`fmoStep`).

r 2.8 applies to periods set by a practice direction (r 2.8(1)(b)). The
"two clear days" of para 6(a) are a period of 5 days or less, so Saturdays,
Sundays, bank holidays, Christmas Day and Good Friday do not count
(r 2.8(4)).
-/

namespace CPR
namespace PD51ZH

open Date Part02 Calendar

abbrev ymd := Date.ofYMD
abbrev ew := Calendar.englandWales

/-! ## Paras 1–5: scope -/

/-- Para 1(a): the Pilot Period, 1 January 2026 to 31 December 2027. -/
def pilotPeriod : Part51.Period := ⟨ymd 2026 1 1, ymd 2027 12 31⟩

/-- Para 1(b): the Pilot Courts, in the Business and Property Division. -/
inductive Court
  /-- (i) the Commercial Court. -/
  | commercialCourt
  /-- (ii) the London Circuit Commercial Court. -/
  | londonCircuitCommercialCourt
  /-- (iii) the Financial List. -/
  | financialList
  | other
  deriving DecidableEq, Repr

def Court.isPilot : Court → Bool
  | .other => false
  | _ => true

/-- The provisions the pilot touches: access to documents on the court file
(rr 5.4B, 5.4C, which para 3(a) leaves in operation) and the filing duties
the pilot adds.

Modelling choice: para 12 adds a right of access beside rr 5.4B and 5.4C and
does not change those rules. `pilot` records the addition as `.modified`. -/
inductive Provision
  | accessToDocuments
  | filing
  | other
  deriving DecidableEq, Repr

/-- Para 1: the pilot as a practice direction under r 51.2. The date it was
made is a parameter. -/
def pilot (made : Date) : Part51.TemporaryPD Court Provision where
  ground := .pilot
  purpose := ⟨true, false⟩
  made := made
  periods := [pilotPeriod]
  courts := Court.isPilot
  provides := fun
    | .other => .unchanged
    | _ => .modified

/-- Para 5: the pilot has no effect outside the Pilot Courts. -/
theorem no_effect_elsewhere (made d : Date) (r : Provision) :
    (pilot made).effectOn d .other r = .unchanged :=
  Part51.TemporaryPD.effectOn_other_court _ _ _ _ rfl

/-- Para 2: a party's position. -/
structure PartyStatus where
  legallyRepresented : Bool
  /-- The party has already filed a document in the proceedings using
  CE-File. -/
  filedOnCEFile : Bool
  deriving DecidableEq, Repr

/-- Para 2: the Filing Requirement applies in the proceedings.

Modelling choice: para 2 says the requirement "does not apply in proceedings
where a party is not legally represented and has not already filed a
document in those proceedings using CE-File". The words are read as they
stand, so one such party takes the whole proceedings out of the requirement,
for every party. -/
def filingRequirementApplies (parties : List PartyStatus) : Bool :=
  parties.all fun p => p.legallyRepresented || p.filedOnCEFile

/-- An unrepresented party who has filed on CE-File does not displace the
requirement. -/
example : filingRequirementApplies [⟨true, true⟩, ⟨false, true⟩] = true := by decide
example : filingRequirementApplies [⟨true, true⟩, ⟨false, false⟩] = false := by decide

/-! ## Paras 6–9: Public Domain Documents and the Filing Period -/

/-- Para 8: the kinds of document that can become Public Domain Documents. -/
inductive DocKind
  /-- (a) skeleton arguments. -/
  | skeleton
  /-- (b) written opening submissions. -/
  | openingSubmissions
  /-- (c) written closing submissions. -/
  | closingSubmissions
  /-- (d) other written submissions provided to the judge and relied on. -/
  | otherSubmissions
  /-- (e) witness statements and affidavits relied on at trial or at a public
  hearing of an application. -/
  | witnessStatement
  /-- (e)(ii) a document appended or annexed to a witness statement or
  affidavit. -/
  | witnessExhibit
  /-- (f) expert reports, including (f)(ii) their annexes and appendices. -/
  | expertReport
  /-- (g) a document critical to understanding the hearing, which the judge
  orders at the hearing to be a Public Domain Document. -/
  | orderedByJudge
  /-- (h) a document the parties agree to be a Public Domain Document. -/
  | agreedByParties
  /-- Any other document. -/
  | other
  deriving DecidableEq, Repr

/-- Para 8: the listed kinds. Exhibits to witness statements are excluded by
(e)(ii), and para 9 keeps out any other document merely referred to. -/
def DocKind.listed : DocKind → Bool
  | .witnessExhibit | .other => false
  | _ => true

/-- Para 6, "the Filing Period", limb (a): the documents it covers. -/
def DocKind.isSubmission : DocKind → Bool
  | .skeleton | .openingSubmissions | .closingSubmissions => true
  | _ => false

/-- A document used or referred to at a hearing. -/
structure Doc where
  kind : DocKind
  /-- Para 7: used or referred to at a hearing in public. -/
  usedAtPublicHearing : Bool
  /-- The day of the hearing (or hearing day) at which it was relied on or
  first used. -/
  hearingDay : Date
  /-- The proceedings are in a Pilot Court (para 5). -/
  inPilotCourt : Bool
  /-- Para 7, 13: an FMO taking the document out of para 7. -/
  excludedByFMO : Bool
  deriving DecidableEq, Repr

/-- Paras 5, 7 and 8: the document is (or will become, at the start of the
Filing Period) a Public Domain Document. -/
def Doc.isPDD (d : Doc) : Bool :=
  d.kind.listed && d.usedAtPublicHearing && d.inPilotCourt && !d.excludedByFMO

/-- Para 8(e)(ii): an exhibit to a witness statement is never a Public Domain
Document. -/
theorem exhibit_not_pdd (d : Doc) (h : d.kind = .witnessExhibit) : d.isPDD = false := by
  simp [Doc.isPDD, DocKind.listed, h]

/-- Para 7: nothing used only at a private hearing becomes a Public Domain
Document. -/
theorem private_not_pdd (d : Doc) (h : d.usedAtPublicHearing = false) : d.isPDD = false := by
  simp [Doc.isPDD, h]

/-- 16.00, in minutes after midnight. -/
def fourPm : Nat := 16 * 60

/-- Para 6, "the Filing Period", limb (a), for skeleton arguments and written
opening and closing submissions.

Modelling choice [QA pd51zh-para6-filing-period]: "two clear days after the
start of the hearing or hearing day" names a point and not a period. It is
read as the end of a period that ends with the second day after the hearing
day that counts under r 2.8(4) (`Part02.lastDayWithin`), at midnight, since
limb (a) gives no time of day. -/
def submissionDeadline (cal : Calendar) (hearingDay : Date) : Option Part06.Instant :=
  (lastDayWithin cal 2 hearingDay).map fun d => ⟨d, 24 * 60⟩

/-- Para 6, limb (b), for the other para 8 documents: 16.00 on the
fourteenth day after the day of use, unless the court orders otherwise or
the parties agree to earlier filing. -/
def otherDeadline (usedOn : Date) : Part06.Instant := ⟨usedOn + 14, fourPm⟩

/-- Para 6, limb (c): an order or agreement for earlier filing fixes the
period's end at 16.00 on the final date ordered or agreed. -/
def earlierDeadline (finalDate : Date) : Part06.Instant := ⟨finalDate, fourPm⟩

/-- Para 6: the end of the Filing Period for a document, with any order or
agreement under limb (c). -/
def filingPeriodEnd (cal : Calendar) (d : Doc) (earlier : Option Date) : Option Part06.Instant :=
  match earlier with
  | some f => some (earlierDeadline f)
  | none => if d.kind.isSubmission then submissionDeadline cal d.hearingDay
            else some (otherDeadline d.hearingDay)

/-- Para 6: the start of the Filing Period. Limb (b) starts it on the day the
document is used; limb (c) on the date of the order or agreement. Limb (a)
gives no start [QA pd51zh-para6-filing-period], so the model returns
`none`, and para 7 then fixes no day on which a skeleton argument becomes a
Public Domain Document. -/
def filingPeriodStart (d : Doc) (orderOrAgreement : Option Date) : Option Date :=
  match orderOrAgreement with
  | some o => some o
  | none => if d.kind.isSubmission then none else some d.hearingDay

theorem skeleton_has_no_start (d : Doc) (h : d.kind = .skeleton) :
    filingPeriodStart d none = none := by
  simp [filingPeriodStart, DocKind.isSubmission, h]

/-! ## Paras 10–12: filing and access -/

/-- Para 10, Table A: the CE-File designation for each kind of document. -/
inductive Designation
  | publicSkeletonArgument
  | publicWrittenSubmissions
  | publicWitnessStatement
  | publicExpertReport
  | publicDocumentOther
  deriving DecidableEq, Repr

/-- Table A. Affidavits share the designation of witness statements. -/
def designation : DocKind → Option Designation
  | .skeleton => some .publicSkeletonArgument
  | .openingSubmissions | .closingSubmissions | .otherSubmissions =>
      some .publicWrittenSubmissions
  | .witnessStatement => some .publicWitnessStatement
  | .expertReport => some .publicExpertReport
  | .orderedByJudge | .agreedByParties => some .publicDocumentOther
  | .witnessExhibit | .other => none

/-- Every Public Domain Document has a Table A designation. -/
theorem pdd_has_designation (d : Doc) (h : d.isPDD = true) : (designation d.kind).isSome := by
  simp [Doc.isPDD, DocKind.listed] at h
  cases hk : d.kind <;> simp_all [designation]

/-- Para 10: the producing party must file a Public Domain Document on the
CE-File website within the Filing Period (whether or not already filed), and
para 11 lets the court order a party in default to file. -/
structure FilingFacts where
  requirementApplies : Bool
  /-- An FMO under para 13(b) waives the requirement. -/
  waivedByFMO : Bool
  /-- Filed within the Filing Period under the right designation. -/
  filedInTime : Bool
  deriving DecidableEq, Repr

/-- Para 10: the duty to file is met. -/
def FilingFacts.complies (f : FilingFacts) : Bool :=
  !f.requirementApplies || f.waivedByFMO || f.filedInTime

/-- Para 11: the court may order filing where the duty was not met. -/
def FilingFacts.mayOrderFiling (f : FilingFacts) : Bool := !f.complies

/-- Para 12: any person, including a non-party, may obtain from Public Access
CE-File a copy of a Public Domain Document filed under the pilot, unless an
FMO under para 13(a) bars non-parties. -/
def mayObtainCopy (isParty filedUnderPilot fmoBarsNonParties : Bool) : Bool :=
  filedUnderPilot && (isParty || !fmoBarsNonParties)

/-! ## Paras 13–19: Filing Modification Orders -/

/-- Para 13(a)–(e): what an FMO may provide. -/
inductive FMOKind
  /-- (a) a non-party may not obtain a copy under para 12. -/
  | barNonPartyAccess
  /-- (b) waiving or restricting the Filing Requirement. -/
  | waiveOrRestrict
  /-- (c) filing only after editing or redaction as directed. -/
  | editFirst
  /-- (d) extending or amending the Filing Period. -/
  | changePeriod
  /-- (e) any other order about the document. -/
  | other
  deriving DecidableEq, Repr

/-- Para 14: who may seek an FMO, besides the court of its own initiative. -/
inductive Seeker
  | party
  /-- (b) a non-party named or referred to in the document. -/
  | namedNonParty
  /-- Any other non-party (may not seek an FMO). -/
  | otherNonParty
  deriving DecidableEq, Repr

def Seeker.maySeek : Seeker → Bool
  | .otherNonParty => false
  | _ => true

/-- Paras 15, 16 and 18: the form of the step needed to seek an FMO. -/
inductive FMOStep
  /-- Para 15: a written request and proposed FMO filed on CE-File (and with
  the judge's clerk where applicable), on notice, with reasons. -/
  | writtenRequest
  /-- Paras 16 and 18: an application notice under Part 23 on notice. -/
  | part23Application
  deriving DecidableEq, Repr

/-- Paras 15, 16 and 18: the step required, given who seeks the FMO and
whether the document is already a Public Domain Document.

[QA pd51zh-para16] Modelling choice: para 16 speaks of a Non-party "named
in" the document. It is applied to every Non-party within para 14(b),
including one who is referred to and not named. -/
def fmoStep (s : Seeker) (alreadyPDD : Bool) : Option FMOStep :=
  if !s.maySeek then none
  else if alreadyPDD then some .part23Application
  else match s with
    | .party => some .writtenRequest
    | _ => some .part23Application

/-- Para 18: once a document is a Public Domain Document, even a party must
apply under Part 23. -/
theorem party_after_pdd : fmoStep .party true = some .part23Application := rfl

/-- Paras 15 and 16: a request or application about a document expected to
become a Public Domain Document must be made before the expected Filing
Period begins. -/
abbrev requestInTime (madeOn periodStart : Date) : Prop := madeOn < periodStart

/-- Para 17: while a request under para 15 or an application under para 16
is undetermined, the Filing Period does not start and the document must not
be filed. -/
def filingPermitted (requestPending : Bool) : Bool := !requestPending

/-- Para 19: after an FMO, a non-party may apply under Part 23, on notice to
all parties and to any named person who obtained the FMO, for a copy or an
unedited copy. -/
structure CopyApplication where
  part23 : Bool
  noticeToAllParties : Bool
  noticeToNamedPersonWhoObtainedFMO : Bool
  deriving DecidableEq, Repr

def CopyApplication.properlyMade (a : CopyApplication) : Bool :=
  a.part23 && a.noticeToAllParties && a.noticeToNamedPersonWhoObtainedFMO

/-! ## Dated examples -/

/-- [QA pd51zh-para6-fmo] [QA pd51zh-para14] The definition of an FMO and
para 14(b) contain slips that do not change the model. -/
example : Seeker.maySeek .namedNonParty = true := rfl

/-- A skeleton argument relied on at a hearing in the Commercial Court on
Monday 1 March 2027: on the reading in `submissionDeadline`, it must be
filed by midnight at the end of Wednesday 3 March. -/
example : submissionDeadline ew (ymd 2027 3 1) = some ⟨ymd 2027 3 3, 24 * 60⟩ := by decide
example : (ymd 2027 3 1).weekday = .monday := by decide

/-- A skeleton argument relied on at a hearing on Thursday 25 March 2027:
Good Friday (26 March), the weekend and Easter Monday (29 March) do not
count, so the two days are Tuesday 30 and Wednesday 31 March. -/
example : submissionDeadline ew (ymd 2027 3 25) = some ⟨ymd 2027 3 31, 24 * 60⟩ := by decide

/-- A witness statement relied on at the same hearing must be filed by 16.00
on Thursday 8 April 2027, the fourteenth day after 25 March. -/
example : otherDeadline (ymd 2027 3 25) = ⟨ymd 2027 4 8, 16 * 60⟩ := by decide
example : (ymd 2027 4 8).weekday = .thursday := by decide

/-- A witness statement used at a hearing on 1 March 2027 is a Public Domain
Document; its exhibits are not. -/
example : (Doc.mk .witnessStatement true (ymd 2027 3 1) true false).isPDD = true := by decide
example : (Doc.mk .witnessExhibit true (ymd 2027 3 1) true false).isPDD = false := by decide

/-- The pilot modifies access in the Financial List on 1 March 2027 and has
no effect after 31 December 2027. -/
example : (pilot (ymd 2025 12 1)).effectOn (ymd 2027 3 1) .financialList .filing = .modified := by
  decide
example : (pilot (ymd 2025 12 1)).effectOn (ymd 2028 1 1) .financialList .filing = .unchanged := by
  decide

/-- The weekdays named in the examples above. -/
example : (ymd 2027 3 3).weekday = .wednesday ∧ (ymd 2027 3 25).weekday = .thursday ∧
    (ymd 2027 3 31).weekday = .wednesday := by decide

end PD51ZH
end CPR
