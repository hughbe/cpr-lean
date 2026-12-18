import CPR.Part60.Main
import CPR.Part02.Time
import CPR.Part23.Main

/-!
# Practice Direction 60: Technology and Construction Court Claims

Supplements CPR Part 60.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part60/pd_part60>,
page "Updated: Thursday, 6 April 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para     | Subject                                                       | Status |
|----------|---------------------------------------------------------------|--------|
| 1        | Scope: TCC claims                                             | structural |
| 2.1–2.2  | Examples of TCC claims; r 60.1(3) still decides               | formalised (linked to `Part60.ClaimFacts.mayBeBroughtAsTCC`) |
| 3.1      | Issue in the High Court or a listed County Court hearing centre | formalised (linked to `Part60.IssueVenue.permitted`) |
| 3.2      | Marking of the claim form                                     | formalised |
| 3.3–3.4  | BPD district registries and County Court hearing centres      | formalised (the two lists) |
| 4.1–4.2  | Applications before issue                                     | formalised |
| 5.1–5.3  | Transfer where no TCC judge is available; notice of transfer applications | formalised (5.2 structural) |
| 6.1–6.2  | Assignment to a named TCC judge; marking of documents         | formalised (6.1 structural) |
| 7.1–7.2  | Which judge hears applications                                | formalised |
| 8.1      | Case management conference fixed within 14 days              | formalised |
| 8.2      | Information sheet and directions form sent with notice of the CMC | structural |
| 8.3      | Documents filed and served at least 2 days before the CMC     | formalised |
| 8.4      | Parties encouraged to agree directions                        | structural |
| 8.5      | Sanction and adjournment on failure to file                   | formalised (when the powers exist) |
| 8.6      | Dates normally fixed at the CMC                               | formalised (as a list) |
| 9.1–9.5  | Pre-trial review: questionnaire 2 days before; sanctions      | formalised (9.3, 9.5 structural) |
| 10       | Part 29 and PD 29 listing provisions do not apply             | formalised (linked to `Part60.part29ProvisionApplies`) |
| 11.1–11.2 | Trial by the assigned judge; place of trial                  | structural |
| App A–C  | Forms TCC/CM1, TCC/CMD and TCC/PTR1                           | formalised (as a list) |

Counts: 15 formalised, 0 partial, 4 structural, 0 omitted.

## Source check

The rules cited in the practice direction (rr 60.1(3), 60.4, 30.5(3), Part
29) are current on legislation.gov.uk to 14 December 2026. The High Court
names in para 3.2 ("Business and Property Division") and para 3.3 ("BPD
DR") are those of Part 57A as substituted from 1 October 2026 by
S.I. 2026/817. Points in the text:

* [QA pd60-para3-2-quote] Para 3.2 opens a quotation with "‘In the High
  Court of Justice" and never closes it, so the text does not show where
  the required High Court marking ends and the sentence about the County
  Court begins.
* [QA pd60-para3-2-county-court] Para 3.2 requires a County Court claim form
  to be marked "Business and Property Division work". The Business and
  Property Division is a Division of the High Court (r 57A.1(c)), and
  PD 57AA para 4.3 marks County Court proceedings of this kind "Business and
  Property work".

r 2.8 applies to periods set by a practice direction (r 2.8(1)(b)). The
14 days of para 8.1 is a period of more than 5 days, so every day counts;
the "two days" of paras 8.3 and 9.2 is a period of 5 days or less, so
Saturdays, Sundays, bank holidays, Christmas Day and Good Friday do not count
(r 2.8(4)), and the days are clear days (r 2.8(3)).
-/

namespace CPR
namespace PD60

open Date Part02 Calendar

/-! ## Paras 2.1–2.2: examples of TCC claims -/

/-- Para 2.1: the examples of claims that it may be appropriate to bring as
TCC claims. -/
inductive Example
  /-- (a) building or other construction disputes, including enforcement of
  adjudicators' decisions under the Housing Grants, Construction and
  Regeneration Act 1996. -/
  | construction
  /-- (b) engineering disputes. -/
  | engineering
  /-- (c) claims by and against engineers, architects, surveyors, accountants
  and other specialised advisers about their services. -/
  | specialisedAdvisers
  /-- (d) claims by and against local authorities about their statutory
  duties concerning the development of land or the construction of
  buildings. -/
  | localAuthorities
  /-- (e) the design, supply and installation of computers, software and
  related network systems. -/
  | computers
  /-- (f) the quality of goods sold or hired, and work done, materials
  supplied or services rendered. -/
  | quality
  /-- (g) landlord and tenant claims for breach of a repairing covenant. -/
  | repairingCovenant
  /-- (ga) landlord and contract-holder claims for breach of the obligation
  to repair dwellings under the Renting Homes (Wales) Act 2016. -/
  | rentingHomesWales
  /-- (h) claims between neighbours, owners and occupiers of land in
  trespass, nuisance and the like. -/
  | neighbours
  /-- (i) environmental claims (for example, pollution). -/
  | environment
  /-- (j) claims arising out of fires. -/
  | fires
  /-- (k) complicated taking of accounts. -/
  | accounts
  /-- (l) challenges to decisions of arbitrators in construction and
  engineering disputes, including applications for permission to appeal and
  appeals. -/
  | arbitrationChallenges
  deriving DecidableEq, Repr

/-- Para 2.1 lists 13 examples, (a) to (l) with (ga). -/
def Example.all : List Example :=
  [.construction, .engineering, .specialisedAdvisers, .localAuthorities, .computers,
   .quality, .repairingCovenant, .rentingHomesWales, .neighbours, .environment, .fires,
   .accounts, .arbitrationChallenges]

example : Example.all.length = 13 := rfl

/-- Para 2.2: a claim is suitable for the TCC list only if it shows the
characteristics in r 60.1(3). The example the claim falls under, if any,
does not affect the result, because the examples are not exhaustive and do
not by themselves make a claim suitable. -/
abbrev suitableForList (c : Part60.ClaimFacts) (_example : Option Example) : Prop :=
  c.mayBeBroughtAsTCC

/-- A claim given as an example in para 2.1 that is neither technically
complex nor one where trial by a TCC judge is desirable is not suitable
(para 2.2). -/
theorem example_not_enough (c : Part60.ClaimFacts) (e : Example)
    (h1 : c.technicallyComplex = false) (h2 : c.tccJudgeTrialDesirable = false) :
    ¬ suitableForList c (some e) := by
  rintro (h | h) <;> simp_all

/-- A claim outside every example may still be suitable (para 2.2). -/
theorem no_example_needed (c : Part60.ClaimFacts) (h : c.technicallyComplex = true) :
    suitableForList c none := Or.inl h

/-! ## Paras 3.1–3.4: where and how a TCC claim is issued -/

/-- Para 3.4: the County Court hearing centres in which a TCC claim may be
issued. These are the centres "specified in Practice Direction 60" for
r 60.4(c). -/
def countyCourtCentres : List String :=
  ["Birmingham", "Bristol", "Cardiff", "Central London", "Chester", "Exeter", "Leeds",
   "Liverpool", "Manchester", "Mold", "Newcastle upon Tyne", "Nottingham"]

/-- Para 3.3: the BPD district registries in which a TCC claim brought in
the High Court outside London may be issued. -/
def districtRegistries : List String :=
  ["Birmingham", "Bristol", "Cardiff", "Chester", "Exeter", "Leeds", "Liverpool",
   "Manchester", "Mold", "Newcastle upon Tyne", "Nottingham"]

example : countyCourtCentres.length = 12 ∧ districtRegistries.length = 11 := ⟨rfl, rfl⟩

/-- The two lists differ only in Central London, which has a County Court
hearing centre but no district registry. -/
theorem lists_differ_by_central_london :
    countyCourtCentres = districtRegistries.insertIdx 3 "Central London" := rfl

/-- Para 3.1 with r 60.4: the venue is permitted, with the PD 60 list of
County Court hearing centres supplied to r 60.4(c). -/
abbrev venuePermitted (v : Part60.IssueVenue) : Prop := v.permitted countyCourtCentres

example : venuePermitted (.countyCourtHearingCentre "Central London") := by decide
example : ¬ venuePermitted (.countyCourtHearingCentre "Truro") := by decide

/-- Every district registry listed in para 3.3 is one in which r 60.4(b)
allows issue. -/
theorem para3_3_within_r60_4 (n : String) (_ : n ∈ districtRegistries) :
    venuePermitted (.districtRegistry n) := trivial

/-- Para 3.2: the marking on the claim form. -/
inductive Marking
  /-- "In the High Court of Justice, Business and Property Division [in …]
  Technology and Construction Court", in the top right-hand corner. -/
  | highCourt
  /-- "Business and Property Division work" in the County Court
  ([QA pd60-para3-2-county-court]). -/
  | countyCourt
  /-- Anything else. -/
  | other
  deriving DecidableEq, Repr

/-- Para 3.2: the marking required for the venue of issue.

[QA pd60-para3-2-quote] The quotation that gives the High Court marking is
not closed. It is read as ending at "Technology and Construction Court". -/
def requiredMarking : Part60.IssueVenue → Marking
  | .countyCourtHearingCentre _ => .countyCourt
  | _ => .highCourt

/-! ## Para 4: applications before issue -/

/-- Paras 4.1–4.2: an application made before a TCC claim is issued. -/
structure PreIssueApplication where
  /-- 4.1: made to a TCC judge. -/
  toTCCJudge : Bool
  /-- 4.2: the written evidence states that the proposed claim is a TCC
  claim. -/
  evidenceStatesTCC : Bool
  deriving DecidableEq, Repr

def PreIssueApplication.complies (a : PreIssueApplication) : Bool :=
  a.toTCCJudge && a.evidenceStatesTCC

/-! ## Para 5: transfer -/

/-- Where a TCC claim is proceeding, for para 5.1. -/
inductive Seat
  /-- The High Court in London. -/
  | london
  /-- A High Court district registry. -/
  | districtRegistry (name : String)
  /-- A County Court hearing centre. -/
  | countyCourt (name : String)
  deriving DecidableEq, Repr

/-- Para 5.1: where no TCC judge is available, a claim issued in a district
registry may go to another district registry or to the High Court in London
(5.1(1)); a claim issued in the County Court may go to another County Court
hearing centre where a TCC judge would be available (5.1(2)).
`judgeAvailableAt` says whether a TCC judge would be available at the
destination. Para 5.2 keeps the court's general powers under Part 30, which
this function does not model. -/
def para5_1Allows (judgeAvailableAt : Seat → Bool) : Seat → Seat → Bool
  | .districtRegistry a, .districtRegistry b => a != b
  | .districtRegistry _, .london => true
  | .countyCourt a, .countyCourt b => a != b && judgeAvailableAt (.countyCourt b)
  | _, _ => false

/-- Para 5.1 applies only where no TCC judge is available to deal with a
claim issued in a district registry or a para 3.4 hearing centre. -/
def para5_1Applies (judgeAvailableHere : Bool) : Seat → Bool
  | .districtRegistry _ => !judgeAvailableHere
  | .countyCourt n => !judgeAvailableHere && countyCourtCentres.contains n
  | .london => false

/-- Para 5.1 never moves a County Court claim into the High Court. -/
theorem county_stays_county (f : Seat → Bool) (a : String) (s : Seat)
    (h : para5_1Allows f (.countyCourt a) s = true) : ∃ b, s = .countyCourt b := by
  cases s with
  | countyCourt b => exact ⟨b, rfl⟩
  | london => simp [para5_1Allows] at h
  | districtRegistry _ => simp [para5_1Allows] at h

/-- Para 5.3: a TCC judge does not order transfer into the TCC list until
satisfied that the applicant has given notice of the application to the
court in which the claim is proceeding. -/
abbrev mayOrderTransferIn (noticeGivenToCurrentCourt : Bool) : Prop :=
  noticeGivenToCurrentCourt = true

/-! ## Paras 6–7: the assigned judge and applications -/

/-- Para 6.2: documents relating to the claim are marked "Technology and
Construction Court" and with the name of the assigned TCC judge. -/
structure DocumentMarking where
  tcc : Bool
  assignedJudgeName : Bool
  deriving DecidableEq, Repr

def DocumentMarking.complies (m : DocumentMarking) : Bool := m.tcc && m.assignedJudgeName

/-- The judge to whom an application is made, for para 7. -/
inductive ApplicationJudge
  /-- The assigned TCC judge (para 6.1). -/
  | assigned
  /-- Another TCC judge. -/
  | otherTCC
  /-- A judge who is not a TCC judge. -/
  | nonTCC
  deriving DecidableEq, Repr

/-- The facts that decide which judge may hear an application under para 7. -/
structure ApplicationFacts where
  /-- The assigned TCC judge is available. -/
  assignedAvailable : Bool
  /-- The court has given permission to apply to another TCC judge. -/
  permission : Bool
  /-- The application is urgent. -/
  urgent : Bool
  /-- Some TCC judge is available to deal with it. -/
  anyTCCAvailable : Bool
  /-- For a judge who is not a TCC judge: the judge would be authorised to
  deal with the application if the claim were not a TCC claim. -/
  otherwiseAuthorised : Bool
  deriving DecidableEq, Repr

/-- Para 7: the application may be made to judge `j`. Para 7.1 says the
assigned judge is "normally" the one; another TCC judge may hear it if the
assigned judge is unavailable or the court gives permission (7.1); a judge
outside the TCC may hear it only if it is urgent, no TCC judge is available
and the judge would otherwise be authorised (7.2).

Modelling choice: "should normally be made to the assigned TCC judge" is
read as always allowing the assigned judge. -/
def mayApplyTo (f : ApplicationFacts) : ApplicationJudge → Bool
  | .assigned => true
  | .otherTCC => !f.assignedAvailable || f.permission
  | .nonTCC => f.urgent && !f.anyTCCAvailable && f.otherwiseAuthorised

/-- A non-urgent application never goes to a judge outside the TCC. -/
theorem nonurgent_stays_in_tcc (f : ApplicationFacts) (h : f.urgent = false) :
    mayApplyTo f .nonTCC = false := by
  simp [mayApplyTo, h]

/-! ## Para 8.1: fixing the case management conference -/

/-- The earliest of a list of dates. -/
def earliest : List Date → Option Date
  | [] => none
  | d :: ds =>
    match earliest ds with
    | none => some d
    | some e => some (if d.num ≤ e.num then d else e)

/-- `earliest` returns a date no later than any date in the list. -/
theorem earliest_le : ∀ (ds : List Date) (e : Date), earliest ds = some e →
    ∀ d ∈ ds, e.num ≤ d.num
  | [], _, h, _, _ => by simp [earliest] at h
  | x :: xs, e, h, d, hd => by
    unfold earliest at h
    cases hr : earliest xs with
    | none =>
      rw [hr] at h
      cases h
      rcases List.mem_cons.mp hd with rfl | hd'
      · exact Nat.le_refl _
      · cases xs with
        | nil => simp at hd'
        | cons y ys =>
          unfold earliest at hr
          split at hr <;> simp at hr
    | some e' =>
      rw [hr] at h
      simp only [Option.some.injEq] at h
      have ih := earliest_le xs e' hr
      rcases List.mem_cons.mp hd with rfl | hd'
      · split at h <;> subst h <;> omega
      · have := ih d hd'
        split at h <;> subst h <;> omega

/-- Para 8.1: the events from which the 14 days run. -/
structure CMCEvents where
  /-- (1) the filing of an acknowledgment of service. -/
  aosFiled : Option Date
  /-- (2) the filing of a defence. -/
  defenceFiled : Option Date
  /-- (3) the date of an order transferring the claim to a TCC. -/
  transferOrder : Option Date
  deriving DecidableEq, Repr

/-- The earliest of the para 8.1 events that has happened. -/
def CMCEvents.first (e : CMCEvents) : Option Date :=
  earliest ([e.aosFiled, e.defenceFiled, e.transferOrder].filterMap id)

/-- Para 8.1: the court fixes the case management conference on day `d`
within 14 days of the earliest event.

Modelling choice: "fix a case management conference within 14 days" is read
as the court fixing it (giving notice of its date) within the 14 days, not as
the conference taking place within them. -/
abbrev cmcFixedInTime (cal : Calendar) (e : CMCEvents) (d : Date) : Prop :=
  ∃ s, e.first = some s ∧ withinDaysAfter cal 14 s d

/-- Every day counts in the 14 days: the court must act on or before the
fourteenth day after the earliest event. -/
theorem cmcFixedInTime_iff (cal : Calendar) (e : CMCEvents) (s d : Date)
    (hs : e.first = some s) :
    cmcFixedInTime cal e d ↔ s.num ≤ d.num ∧ d.num ≤ s.num + 14 := by
  constructor
  · rintro ⟨s', hs', h⟩
    rw [hs] at hs'; cases hs'
    exact (withinDaysAfter_long cal (by decide) s d).1 h
  · intro h
    exact ⟨s, hs, (withinDaysAfter_long cal (by decide) s d).2 h⟩

/-! ## Paras 8.3 and 9.2: documents 2 days before the CMC or PTR -/

/-- Paras 8.3 and 9.2: the last day for filing and serving documents
required "not less than two days before" a hearing on `hearing`. -/
def lastDay (cal : Calendar) (hearing : Date) : Option Date :=
  lastDayBefore cal 2 hearing

/-- Para 8.3: what each party files and serves before the CMC. -/
structure CMCDocuments where
  /-- (1) completed case management information sheet (Appendix A,
  TCC/CM1). -/
  informationSheet : Bool
  /-- (1) completed case management directions form (Appendix B,
  TCC/CMD). -/
  directionsForm : Bool
  /-- The party intends to seek an order at the CMC other than directions
  referred to in the directions form. -/
  seeksOtherOrder : Bool
  /-- (2) an application notice for that order. -/
  applicationNotice : Bool
  deriving DecidableEq, Repr

/-- Para 8.3: the documents are complete. -/
def CMCDocuments.complete (x : CMCDocuments) : Bool :=
  x.informationSheet && x.directionsForm && (!x.seeksOtherOrder || x.applicationNotice)

/-- A party seeking only directions in the directions form needs no
application notice (para 8.3(2)). -/
theorem directions_only_no_notice (x : CMCDocuments) (h : x.seeksOtherOrder = false) :
    x.complete = (x.informationSheet && x.directionsForm) := by
  simp [CMCDocuments.complete, h]

/-- Paras 8.3 and 9.2: documents filed and served on day `d` are in time. -/
abbrev filedInTime (cal : Calendar) (hearing d : Date) : Prop :=
  atLeastDaysBefore cal 2 hearing d

/-- A document filed on or before the computed last day is in time. -/
theorem filed_by_lastDay (cal : Calendar) (hearing d d' : Date) (h : lastDay cal hearing = some d)
    (hpos : 0 < d.num) (hle : d'.num ≤ d.num) : filedInTime cal hearing d' :=
  Part23.atLeastDaysBefore_of_le cal 2 hearing d d'
    (Part23.lastDayBefore_sound cal (by decide) hearing d h hpos) hle

/-! ## Paras 8.5–8.6 and 9.4: failure to file, and the dates fixed -/

/-- Paras 8.5 and 9.4: what the court may do where a party has not filed or
served (or returned or exchanged) the required documents by the date
specified. -/
inductive FailureResponse
  /-- (1) impose such sanction as it sees fit. -/
  | sanction
  /-- (2) proceed with the conference or review. -/
  | proceed
  /-- (2) adjourn it. -/
  | adjourn
  deriving DecidableEq, Repr

/-- Paras 8.5, 9.4: the powers exist only where a party has failed to file
or serve the documents by the date specified. -/
abbrev failurePowerAvailable (partyFailed : Bool) (_r : FailureResponse) : Prop :=
  partyFailed = true

/-- Para 8.6: the dates the CMC directions will normally fix. -/
inductive FixedDate
  | furtherCMC
  | pretrialReview
  | preliminaryIssues
  | trial
  deriving DecidableEq, Repr

def FixedDate.normal : List FixedDate := [.furtherCMC, .pretrialReview, .preliminaryIssues, .trial]

/-! ## Para 10: listing provisions of Part 29 and PD 29 -/

/-- The provisions of Part 29 and PD 29, for r 60.6(2) and para 10. -/
inductive Part29Provision
  /-- Listing questionnaires (pre-trial check lists, r 29.6 and PD 29
  para 8) and listing (r 29.8 and PD 29 para 9). -/
  | listing
  /-- Any other provision of Part 29 or PD 29. -/
  | other
  deriving DecidableEq, Repr

/-- Para 10 varies Part 29 and PD 29 for TCC claims: the listing provisions
do not apply. -/
def variedByPD60 : Part29Provision → Bool
  | .listing => true
  | .other => false

/-- r 60.6(2) with para 10: a Part 29 or PD 29 provision applies to a TCC
claim unless varied by PD 60. -/
abbrev part29Applies (p : Part29Provision) : Prop :=
  Part60.part29ProvisionApplies (variedByPD60 p)

theorem listing_disapplied : ¬ part29Applies .listing := by decide
theorem others_apply : part29Applies .other := by decide

/-! ## Appendices A–C: the forms -/

/-- The forms set out in the appendices. -/
inductive Form
  /-- Appendix A: case management information sheet. -/
  | tccCM1
  /-- Appendix B: case management directions form. -/
  | tccCMD
  /-- Appendix C: pre-trial review questionnaire. -/
  | tccPTR1
  deriving DecidableEq, Repr

def Form.code : Form → String
  | .tccCM1 => "TCC/CM1"
  | .tccCMD => "TCC/CMD"
  | .tccPTR1 => "TCC/PTR1"

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- An acknowledgment filed on Monday 1 March 2027 and a defence on Friday
19 March: the CMC must be fixed by Monday 15 March 2027. -/
example : (CMCEvents.mk (some (ymd 2027 3 1)) (some (ymd 2027 3 19)) none).first =
    some (ymd 2027 3 1) := by decide
example : cmcFixedInTime ew ⟨some (ymd 2027 3 1), some (ymd 2027 3 19), none⟩ (ymd 2027 3 15) := by
  decide
example : ¬ cmcFixedInTime ew ⟨some (ymd 2027 3 1), some (ymd 2027 3 19), none⟩
    (ymd 2027 3 16) := by decide

/-- A transfer order made on Wednesday 22 December 2027, with no
acknowledgment or defence yet filed: the CMC must be fixed by Wednesday
5 January 2028. Christmas and the New Year bank holiday count, the period
being over 5 days. -/
example : cmcFixedInTime ew ⟨none, none, some (ymd 2027 12 22)⟩ (ymd 2028 1 5) := by decide

/-- For a CMC on Tuesday 9 March 2027, the 2 clear days are Friday 5 and
Monday 8 March, so the documents of para 8.3 are due on Thursday 4 March. -/
example : lastDay ew (ymd 2027 3 9) = some (ymd 2027 3 4) := by decide
example : filedInTime ew (ymd 2027 3 9) (ymd 2027 3 4) := by decide
example : ¬ filedInTime ew (ymd 2027 3 9) (ymd 2027 3 5) := by decide

/-- For a pre-trial review on Tuesday 30 March 2027, Good Friday (26 March),
the weekend and Easter Monday (29 March) do not count, so the questionnaire
(para 9.2) is due on Tuesday 23 March. -/
example : lastDay ew (ymd 2027 3 30) = some (ymd 2027 3 23) := by decide

end PD60
end CPR
