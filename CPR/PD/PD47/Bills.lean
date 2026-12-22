import CPR.Part47.Main

/-!
# Practice Direction 47, para 5: commencement and bills of costs

Supplements CPR Part 47 (r 47.6). Source and paragraph table:
`CPR/PD/PD47/Main.lean`. This file covers para 5 and the schedule of costs
precedents, and type-checks on its own. Money is in pence.

Points in the text recorded here:

* [QA pd47-para5-a4] Para 5.A4 ends "in respect of work done after that
  date.”." with a closing quotation mark that has no opening one and a second
  full stop.
* [QA pd47-para5-1b] Para 5.1B refers to "Electronic Working (see Practice
  Direction 51O)". The justice.gov.uk rules index marks PD 51O "Omitted" and
  lists PD 5C, "CE-File electronic filing and case management system", in
  force from 1 October 2025. PD 5C applies to the Senior Courts Costs Office
  (para 1.3(d)), calls the system "CE-File" and does not use the term
  "Electronic Working" (`ElectronicFiling`).
* [QA pd47-para5-9] Para 5.9 cites Precedents B and C for bills where costs
  are claimed against the LSC only. The schedule describes B as a bill for
  "detailed assessment of additional liability only" and D as having
  "separate parts for costs payable by the LSC only" (`para5_9_cites_B`).
* [QA pd47-justice-precedent-j] The justice.gov.uk schedule of precedents
  names Precedent J "Solicitors Act 19 ,74: Part 8 claim form under Part III
  of the Act" (`Precedent.title`).
-/

namespace CPR
namespace PD47

open Date Part02

/-! ## Schedule of costs precedents -/

/-- The precedents in the Schedule of Costs Precedents annexed to the
practice direction. -/
inductive Precedent
  | A | B | C | D | E | F | G | H | J | K | L | M | P | Q | S | T
  deriving DecidableEq, Repr

/-- The descriptions given in the schedule on the justice.gov.uk page. For
Precedents Q, S and T the page gives only the names of the files to download.

[QA pd47-justice-precedent-j] For Precedent J the page prints "Solicitors Act
19 ,74"; the year of the Act is given here as 1974. -/
def Precedent.title : Precedent → String
  | .A => "Model form of bill of costs"
  | .B => "Model form of bill of costs (detailed assessment of additional liability only)"
  | .C => "Model form of bill of costs (payable by Defendant and the LSC)"
  | .D => "Model form of bill of costs (alternative form, single column for amounts claimed, separate parts for costs payable by the LSC only)"
  | .E => "Legal Aid/ LSC Schedule of Costs"
  | .F => "Certificates for inclusion in bill of costs"
  | .G => "Points of Dispute and Reply"
  | .H => "Costs Budget"
  | .J => "Solicitors Act 1974: Part 8 claim form under Part III of the Act"
  | .K => "Solicitors Act 1974: order for delivery of bill"
  | .L => "Solicitors Act 1974: order for detailed assessment (client)"
  | .M => "Solicitors Act 1974: order for detailed assessment (solicitors)"
  | .P => "Solicitors Act 1974: breakdown of costs"
  | .Q => "Precedent Q"
  | .S => "Precedent S v2.0.1"
  | .T => "Precedent T v15.04.2020 (003)"

/-- The precedents whose descriptions refer to costs payable by the LSC. -/
def Precedent.involvesLSC : Precedent → Bool
  | .C | .D | .E => true
  | _ => false

/-- Para 5.9: the precedents cited as showing bills where costs are claimed
against the LSC only. -/
def para5_9Cited : List Precedent := [.B, .C]

/-- [QA pd47-para5-9] Precedent B, cited in para 5.9, is described in the
schedule as a bill for an additional liability only, with no reference to
the LSC; Precedent D, which has separate parts for costs payable by the LSC
only, is not cited. -/
theorem para5_9_cites_B :
    Precedent.B ∈ para5_9Cited ∧ Precedent.B.involvesLSC = false ∧
      Precedent.D ∉ para5_9Cited ∧ Precedent.D.involvesLSC = true := by decide

/-- Para 5.1: Precedents A, B, C and D are the model forms of paper bill. -/
def paperBillModels : List Precedent := [.A, .B, .C, .D]

/-- Para 5.A1: Precedent S is the model electronic bill. -/
def electronicBillModel : Precedent := .S

/-- Para 5.17: the precedents said to illustrate model forms of bills of costs
set out on paper divided into columns. The paragraph names A, B and C, and
not D, which para 5.1 also calls a model form of paper bill. -/
def para5_17Cited : List Precedent := [.A, .B, .C]

theorem para5_17_omits_D :
    Precedent.D ∈ paperBillModels ∧ Precedent.D ∉ para5_17Cited := by decide

/-! ## Para 5.1 and 5.A1–5.A4: electronic and paper bills -/

/-- Para 5.1(b): "the Transition Date", 6 April 2018. -/
def transitionDate : Date := Date.ofYMD 2018 4 6

/-- Para 5.1(a): the facts that decide whether a bill must be electronic. -/
structure BillCase where
  /-- The case is a Part 7 multi-track claim. -/
  part7MultiTrack : Bool
  /-- (i) the proceedings are subject to fixed costs or scale costs. -/
  fixedOrScaleCosts : Bool
  /-- (ii) the receiving party is unrepresented. -/
  receivingPartyUnrepresented : Bool
  /-- (iii) the court has otherwise ordered. -/
  courtOrderedOtherwise : Bool
  /-- (b) the costs are recoverable between the parties. -/
  betweenParties : Bool
  deriving DecidableEq, Repr

/-- Para 5.1(a): the case falls within para 5.1(a) and (b) apart from the
date of the work. -/
def BillCase.withinPara5_1 (c : BillCase) : Bool :=
  c.part7MultiTrack && !c.fixedOrScaleCosts && !c.receivingPartyUnrepresented
    && !c.courtOrderedOtherwise && c.betweenParties

/-- Para 5.1(b): a bill for work done on day `d` must be an electronic bill.
"After 6 April 2018" excludes that day itself. -/
def BillCase.electronicRequired (c : BillCase) (workDone : Date) : Bool :=
  c.withinPara5_1 && decide (transitionDate < workDone)

/-- The form of bill. -/
inductive BillForm
  | electronic
  | paper
  deriving DecidableEq, Repr

/-- Paras 5.1 and 5.A4: a bill (or the part of it for work done on `d`) is in
a permitted form. Where para 5.A4 applies, work done before the Transition
Date may be in either form and work after it must be electronic. -/
def BillCase.formPermitted (c : BillCase) (workDone : Date) (f : BillForm) : Bool :=
  !c.electronicRequired workDone || f == .electronic

/-- Para 5.1(b): work done on 6 April 2018 itself may be billed on paper. -/
theorem transition_day_paper (c : BillCase) : c.formPermitted transitionDate .paper = true := by
  simp [BillCase.formPermitted, BillCase.electronicRequired, Date.lt_iff]

/-- An electronic bill is always permitted. -/
theorem electronic_always (c : BillCase) (d : Date) : c.formPermitted d .electronic = true := by
  simp [BillCase.formPermitted]

/-- Para 5.1(a)(ii): an unrepresented receiving party may always use paper. -/
theorem unrepresented_paper (c : BillCase) (d : Date) (h : c.receivingPartyUnrepresented = true) :
    c.formPermitted d .paper = true := by
  simp [BillCase.formPermitted, BillCase.electronicRequired, BillCase.withinPara5_1, h]

/-- Para 5.A2: a spreadsheet format other than Precedent S is acceptable if it
does all of (a)–(e). -/
structure SpreadsheetFormat where
  /-- The format is Precedent S. -/
  isPrecedentS : Bool
  /-- (a) reports and aggregates costs by the Schedule 2 phases, tasks,
  activities and expenses. -/
  aggregatesBySchedule2 : Bool
  /-- (b) reports summary totals comparable to Precedent S. -/
  summaryTotals : Bool
  /-- (c) shows the work in each phase in chronological order. -/
  chronological : Bool
  /-- (d) recalculates totals automatically. -/
  recalculates : Bool
  /-- (e) shows all calculations and formulae transparently. -/
  transparent : Bool
  deriving DecidableEq, Repr

def SpreadsheetFormat.acceptable (s : SpreadsheetFormat) : Bool :=
  s.isPrecedentS ||
    (s.aggregatesBySchedule2 && s.summaryTotals && s.chronological && s.recalculates && s.transparent)

/-- Paras 5.1A–5.1B: serving or filing an electronic bill.

[QA pd47-para5-1b] Para 5.1B refers to "Electronic Working (see Practice
Direction 51O)"; the rules index marks PD 51O "Omitted". The model keeps the
requirement as an input (`viaElectronicWorking`). -/
structure ElectronicFiling where
  /-- 5.1A(a): served or filed in hard copy, in the format of the pdf
  version of Precedent S. -/
  hardCopy : Bool
  /-- 5.1A(b): a copy of the full spreadsheet sent at the same time by e-mail
  or other electronic means. -/
  spreadsheetSent : Bool
  /-- 5.1B: the bill is filed at the Costs Office using Electronic Working. -/
  viaElectronicWorking : Bool
  /-- 5.1B(a): the full spreadsheet and a pdf version are uploaded. -/
  spreadsheetAndPdfUploaded : Bool
  /-- 5.1B(b): the bill is also filed by some other means. -/
  alsoFiledOtherwise : Bool
  deriving DecidableEq, Repr

/-- Paras 5.1A–5.1B are met. 5.1A is "subject to" 5.1B, so Electronic Working
filings follow 5.1B only. -/
def ElectronicFiling.complies (e : ElectronicFiling) : Bool :=
  if e.viaElectronicWorking then e.spreadsheetAndPdfUploaded && !e.alsoFiledOtherwise
  else e.hardCopy && e.spreadsheetSent

/-- Para 5.1B(b): filing the same electronic bill by another means as well
breaches para 5.1B. -/
theorem no_double_filing (e : ElectronicFiling) (h1 : e.viaElectronicWorking = true)
    (h2 : e.alsoFiledOtherwise = true) : e.complies = false := by
  simp [ElectronicFiling.complies, h1, h2]

/-! ## Para 5.2: documents served on commencement -/

/-- Para 5.2: what the receiving party serves on the paying party and every
relevant person when commencing. -/
structure CommencementDocuments where
  /-- (a) the notice of commencement in Form N252. -/
  noticeN252 : Bool
  /-- (b) a copy of the bill (copies, where para 5.A4 applies). -/
  bill : Bool
  /-- (c) counsel's and experts' fee notes for fees claimed. -/
  feeNotes : Bool
  /-- (d) the other disbursements claimed (pence), each with whether written
  evidence is served. -/
  otherDisbursements : List (Nat × Bool)
  /-- (e) a statement of the name and address for service of each person on
  whom the notice is to be served. -/
  addressStatement : Bool
  /-- (f) a costs management order has been made. -/
  costsManagementOrder : Bool
  /-- (f) the electronic bill already gives the phase information fully. -/
  electronicBillGivesPhases : Bool
  /-- (f) a breakdown of the costs claimed for each phase (Precedent Q). -/
  phaseBreakdown : Bool
  deriving DecidableEq, Repr

/-- Para 5.2(d): written evidence is needed for a disbursement over £500. -/
def evidenceNeeded (amount : Nat) : Bool := decide (50000 < amount)

/-- Para 5.2(f): the phase breakdown is required. -/
def CommencementDocuments.breakdownRequired (c : CommencementDocuments) : Bool :=
  c.costsManagementOrder && !c.electronicBillGivesPhases

def CommencementDocuments.complete (c : CommencementDocuments) : Bool :=
  c.noticeN252 && c.bill && c.feeNotes
    && c.otherDisbursements.all (fun d => !evidenceNeeded d.1 || d.2)
    && c.addressStatement && (!c.breakdownRequired || c.phaseBreakdown)

/-- The r 47.6 facts that the para 5.2 documents supply. Whether copies went to
every relevant person is a separate input. -/
def CommencementDocuments.toRule (c : CommencementDocuments) (relevantPersonsServed : Bool) :
    Part47.NoticeOfCommencement :=
  ⟨c.noticeN252, c.bill, c.breakdownRequired, c.phaseBreakdown, relevantPersonsServed⟩

/-- Documents that meet para 5.2 commence detailed assessment proceedings
under r 47.6(1). -/
theorem complete_commences (c : CommencementDocuments) (r : Bool) (h : c.complete = true) :
    (c.toRule r).commences := by
  unfold CommencementDocuments.complete at h
  simp only [Bool.and_eq_true] at h
  obtain ⟨⟨⟨⟨⟨hn, hb⟩, _⟩, _⟩, _⟩, hf⟩ := h
  refine ⟨hn, hb, fun hr => ?_⟩
  simp only [CommencementDocuments.toRule] at hr ⊢
  rw [hr] at hf
  simpa using hf

/-- Para 5.2(d): a £500 disbursement needs no written evidence; £500.01 does. -/
example : evidenceNeeded 50000 = false ∧ evidenceNeeded 50001 = true := by decide

/-! ## Paras 5.3–5.6: the notice of commencement; relevant persons; copies -/

/-- Para 5.3: the separate figures in the notice of commencement (pence). -/
structure NoticeFigures where
  /-- (a) the total costs claimed in the bill. -/
  totalClaimed : Nat
  /-- (b) the extra sum for fixed costs and court fees payable if a default
  costs certificate is obtained. -/
  extraSum : Nat
  deriving DecidableEq, Repr

/-- Paras 5.3(b) and 10.7: the extra sum that matches the fixed costs of a
default costs certificate, £80 plus the court fee (`Part47.dccFixedCosts`). -/
def NoticeFigures.extraSumMatches (n : NoticeFigures) (courtFee : Nat) : Bool :=
  Part47.dccFixedCosts courtFee false false == some n.extraSum

/-- Para 5.4: the date for points of dispute in a notice served outside
England and Wales. It follows the period for filing a defence under Section IV
of Part 6 (given in days after service, as an input), and is never less than
21 days.

Modelling choice: "not less than 21 days from the date of service" is read
as at least 21 days after service, so the later of the two dates. -/
def pointsDateAbroad (served : Date) (part6DefenceDays : Nat) : Date :=
  served + max 21 part6DefenceDays

theorem pointsDateAbroad_ge (s : Date) (n : Nat) : s.num + 21 ≤ (pointsDateAbroad s n).num := by
  simp only [pointsDateAbroad, Date.add_num]
  omega

/-- Para 5.5(1): the grounds on which a person is a relevant person for
r 47.6(2). -/
inductive RelevantPersonGround
  /-- (a) took part in the proceedings and is directly liable under a costs
  order. -/
  | liableParticipant
  /-- (b) gave the receiving party written notice of a financial interest in
  the outcome, wishing to be a party. -/
  | noticeOfInterest
  /-- (c) the court orders the person to be treated as one. -/
  | courtOrder
  deriving DecidableEq, Repr

/-- Para 5.5(1). -/
def isRelevantPerson (grounds : List RelevantPersonGround) : Bool := !grounds.isEmpty

/-- Para 5.5(3): the court will generally make an order under 5.5(1)(c) only
if the person applies within the time specified to be joined under Part 19. -/
def orderGenerallyMade (appliedToBeJoinedInTime : Bool) : Bool := appliedToBeJoinedInTime

/-- Para 5.6: where a paper bill can be copied electronically and the paying
party asks before the hearing, the receiving party supplies a copy in its
native format, free, not more than 7 days after receipt of the request. -/
abbrev electronicCopyInTime (cal : Calendar) (requestReceived supplied : Date) : Prop :=
  withinDaysAfter cal 7 requestReceived supplied

theorem electronicCopyInTime_iff (cal : Calendar) (r s : Date) :
    electronicCopyInTime cal r s ↔ r.num ≤ s.num ∧ s.num ≤ r.num + 7 :=
  withinDaysAfter_long cal (by decide) r s

/-! ## Paras 5.7–5.9: sections and parts of a bill -/

/-- Para 5.7: the sections a bill may have. -/
inductive Section
  /-- (1) title page. -/
  | titlePage
  /-- (2) background information. -/
  | background
  /-- (3) items of costs under the para 5.12 heads. -/
  | items
  /-- (4) summary of the total on each page. -/
  | summary
  /-- (5) schedules of time on non-routine attendances. -/
  | schedules
  /-- (6) the para 5.21 certificates. -/
  | certificates
  /-- Para 5.7: a list of the disbursements in issue. -/
  | disbursementList
  /-- Para 5.7: brief written submissions on those disbursements. -/
  | disbursementSubmissions
  deriving DecidableEq, Repr

/-- Para 5.7: where the only dispute is about disbursements, the bill is
limited to the title page, background, a list of the disbursements in issue
and brief submissions. -/
def disbursementOnlyBill : List Section :=
  [.titlePage, .background, .disbursementList, .disbursementSubmissions]

/-- Para 5.7, last sentence: a bill in a disbursement-only dispute uses only
the permitted sections. -/
def sectionsPermitted (onlyDisbursements : Bool) (secs : List Section) : Bool :=
  !onlyDisbursements || secs.all (disbursementOnlyBill.contains ·)

/-- Para 5.8: the facts that require a bill to be divided into parts. -/
structure DivisionFacts where
  /-- (1) the receiving party acted in person during the course of the
  proceedings (whether or not that party also had a legal representative at
  that time). -/
  actedInPerson : Bool
  /-- (2) pro bono representation for part, with a s 194(3) Legal Services
  Act 2007 order. -/
  proBonoPart : Bool
  /-- (3) the number of different legal representatives. -/
  representatives : Nat
  /-- (4) legal aid, LSC funding or civil legal services under LASPO Part 1
  for all or part of the proceedings. -/
  legalAid : Bool
  /-- (5) the number of different paying parties. -/
  payingParties : Nat
  /-- (6) the number of different dates from which interest is claimed. -/
  interestDates : Nat
  /-- (7) the day the case commenced. -/
  caseCommenced : Date
  /-- (7) the bill covers work both before and after 1 April 2013. -/
  workBothSidesOf2013 : Bool
  /-- (7), (8) the costs are to be assessed on the standard basis. -/
  standardBasis : Bool
  /-- (8), (9) a costs management order was made and the budget agreed or
  approved. -/
  budgetAgreedOrApproved : Bool
  deriving DecidableEq, Repr

/-- The divisions para 5.8 requires. -/
inductive Division
  | inPerson | proBono | byRepresentative | legalAidPeriods | byPayingParty | byInterestDate
  | april2013 | byBudgetPhase | precedentH
  deriving DecidableEq, Repr

/-- Para 5.8(7): 1 April 2013. -/
def april2013 : Date := Date.ofYMD 2013 4 1

/-- Para 5.8(1)–(9): the divisions required. -/
def DivisionFacts.required (f : DivisionFacts) : List Division :=
  (if f.actedInPerson then [.inPerson] else []) ++
  (if f.proBonoPart then [.proBono] else []) ++
  (if 1 < f.representatives then [.byRepresentative] else []) ++
  (if f.legalAid then [.legalAidPeriods] else []) ++
  (if 1 < f.payingParties then [.byPayingParty] else []) ++
  (if 1 < f.interestDates then [.byInterestDate] else []) ++
  (if april2013 ≤ f.caseCommenced ∧ f.workBothSidesOf2013 = true ∧ f.standardBasis = true
    then [.april2013] else []) ++
  (if f.budgetAgreedOrApproved && f.standardBasis then [.byBudgetPhase] else []) ++
  (if f.budgetAgreedOrApproved then [.precedentH] else [])

/-- Para 5.8(7) applies only to cases commenced on or after 1 April 2013, so a
case begun on 31 March 2013 needs no division at 1 April 2013. -/
example : Division.april2013 ∉
    (DivisionFacts.mk false false 1 false 1 1 (Date.ofYMD 2013 3 31) true true false).required := by
  decide
example : Division.april2013 ∈
    (DivisionFacts.mk false false 1 false 1 1 (Date.ofYMD 2013 4 1) true true false).required := by
  decide

/-- Para 5.8(9): the costs of initially completing Precedent H are shown
separately whenever a budget was agreed or approved, on any basis of
assessment. -/
theorem precedentH_separate (f : DivisionFacts) (h : f.budgetAgreedOrApproved = true) :
    Division.precedentH ∈ f.required := by
  simp [DivisionFacts.required, h]

/-- Para 5.9: where costs are claimed against another party and against the
LSC or Lord Chancellor only for the same period, the latter go in a separate
part or in additional columns.

[QA pd47-para5-9] The paragraph cites Precedents B and C as showing such
bills (`para5_9Cited`). -/
inductive LSCOnlyLayout
  | separatePart
  | additionalColumns
  deriving DecidableEq, Repr

/-! ## Paras 5.10–5.11: title page and background information -/

/-- Para 5.10: the title page. -/
structure TitlePage where
  /-- (1) the full title of the proceedings. -/
  fullTitle : Bool
  /-- (2) the party whose bill it is and the document giving the right to
  assessment (para 13.3). -/
  partyAndRightDocument : Bool
  /-- (3) VAT is claimed, and the VAT number is given. -/
  vatClaimed : Bool
  vatNumber : Bool
  /-- (4) the legal aid or LSC certificates and determinations are given,
  where costs under them are claimed. -/
  legalAidClaimed : Bool
  certificateDetails : Bool
  deriving DecidableEq, Repr

def TitlePage.complete (t : TitlePage) : Bool :=
  t.fullTitle && t.partyAndRightDocument && (!t.vatClaimed || t.vatNumber)
    && (!t.legalAidClaimed || t.certificateDetails)

/-- Para 5.11: the background information. -/
structure Background where
  /-- (1) a brief description of the proceedings up to the notice of
  commencement. -/
  description : Bool
  /-- (2) the status of the legal representatives' employee in respect of whom
  costs are claimed, and the hourly rates claimed for each such person where
  the costs are calculated on hourly rates. -/
  statusAndRates : Bool
  /-- (3) a brief explanation of any agreement or arrangement with the legal
  representatives that affects the costs claimed. -/
  retainerExplained : Bool
  deriving DecidableEq, Repr

def Background.complete (b : Background) : Bool :=
  b.description && b.statusAndRates && b.retainerExplained

/-! ## Paras 5.12–5.21: heads of costs and the form of the items -/

/-- Para 5.12: the heads of costs, (1)–(10). -/
inductive Head
  | attendancesAtCourt | client | witnesses | inspection | otherPersons | courtAndCounsel
  | documents | negotiations | agents | other
  deriving DecidableEq, Repr

def Head.number : Head → Nat
  | .attendancesAtCourt => 1 | .client => 2 | .witnesses => 3 | .inspection => 4
  | .otherPersons => 5 | .courtAndCounsel => 6 | .documents => 7 | .negotiations => 8
  | .agents => 9 | .other => 10

/-- Para 5.18: in heads (2) to (10), where there are 20 or more non-routine
attendances and communications, the bill claims the total only and refers to
a schedule. -/
def scheduleRequired (h : Head) (nonRoutineItems : Nat) : Bool :=
  decide (2 ≤ h.number) && decide (20 ≤ nonRoutineItems)

example : scheduleRequired .client 19 = false ∧ scheduleRequired .client 20 = true := by decide

/-- Para 5.18 does not apply to head (1), attendances at court and on
counsel. -/
theorem head1_no_schedule (n : Nat) : scheduleRequired .attendancesAtCourt n = false := rfl

/-- Para 5.15: each item claimed in the bill is consecutively numbered.

Modelling choice: the numbering is taken to start at 1. The paragraph does
not give a starting number. -/
def consecutivelyNumbered (items : List Nat) : Bool := items == List.range' 1 items.length

example : consecutivelyNumbered [1, 2, 3] = true ∧ consecutivelyNumbered [1, 3] = false := by decide

/-- Para 5.16: in each part of the bill that claims items under head (1), a
note is made of all relevant events, including events that are not chargeable
items, and of any orders for costs the court made, whether or not those costs
are claimed in the bill. -/
structure Head1Note where
  /-- The part claims items under head (1). -/
  claimsHead1 : Bool
  /-- (1) all relevant events are noted. -/
  eventsNoted : Bool
  /-- (2) the orders for costs are noted. -/
  costsOrdersNoted : Bool
  deriving DecidableEq, Repr

def Head1Note.complete (n : Head1Note) : Bool :=
  !n.claimsHead1 || (n.eventsNoted && n.costsOrdersNoted)

/-- Paras 5.13–5.14: a communication (a letter out, e-mail out or telephone
call). -/
structure Communication where
  /-- Para 5.14: routine, being too simple to count as a letter or e-mail of
  substance or a call that amounts to an attendance. -/
  routine : Bool
  deriving DecidableEq, Repr

/-- Para 5.13(2)–(3): non-routine communications are set out in chronological
order; routine ones as a single item at the end of each head. -/
inductive Placement
  | chronological
  | singleItemAtEnd
  deriving DecidableEq, Repr

def Communication.placement (c : Communication) : Placement :=
  if c.routine then .singleItemAtEnd else .chronological

/-- Para 5.19: the bill claims no costs or court fees that relate only to the
detailed assessment, except for preparing and checking the bill. -/
def assessmentItemAllowed (relatesOnlyToAssessment preparingOrCheckingBill : Bool) : Bool :=
  !relatesOnlyToAssessment || preparingOrCheckingBill

/-- Para 5.20: the summary. -/
structure Summary where
  /-- Profit costs and disbursements shown separately from VAT. -/
  vatSeparate : Bool
  /-- The bill is in parts, and the summary gives a total for each. -/
  inParts : Bool
  partTotals : Bool
  /-- Each page gives a total, and the summary sets out the page totals. -/
  pageTotalsOnPages : Bool
  pageTotalsInSummary : Bool
  deriving DecidableEq, Repr

def Summary.complete (s : Summary) : Bool :=
  s.vatSeparate && (!s.inParts || s.partTotals) && (!s.pageTotalsOnPages || s.pageTotalsInSummary)

/-! ## Para 5.22: work done by legal representatives -/

/-- Para 5.22(1): routine letters out, e-mails out and telephone calls are in
general allowed at 6 minutes each, at the hourly rate (pence per hour). The
charge for letters and e-mails out covers reading the routine ones in. -/
def routineCharge (items hourlyRate : Nat) : Nat := items * hourlyRate / 10

/-- Ten routine items are charged as one hour. -/
theorem ten_routine_one_hour (rate : Nat) : routineCharge 10 rate = rate := by
  simp only [routineCharge]
  omega

/-- At £250 an hour, 7 routine e-mails are allowed at £175. -/
example : routineCharge 7 25000 = 17500 := by decide

/-- Para 5.22(3): local travelling expenses are not allowed; as guidance,
"local" in general means within 10 miles of the court dealing with the case.

Modelling choice: the guidance is taken as the test, with the radius in
miles as an input. The court may apply a different definition. -/
def travelExpensesAllowed (milesFromCourt : Nat) : Bool := decide (10 < milesFromCourt)

example : travelExpensesAllowed 10 = false ∧ travelExpensesAllowed 11 = true := by decide

/-- Para 5.22(3): travelling and waiting time "should be allowed at the rate
agreed with the client unless this is more than the hourly rate on the
assessment" (pence per hour).

Modelling choice: the paragraph does not say what rate is allowed where the
agreed rate is the higher. The model allows the hourly rate on the
assessment. -/
def travelTimeRate (agreedRate assessedRate : Nat) : Nat := min agreedRate assessedRate

/-- Paras 5.22(4)–(5): the cost of postage, couriers, outgoing telephone
calls, fax and telex messages, and the cost of copying documents, are in
general not allowed. The court may exceptionally allow them in unusual
circumstances. The other ground is, for para (4), that the cost is unusually
heavy and, for para (5), that the documents copied are unusually numerous in
relation to the nature of the case. For copying, the bill then sets out the
number of copies, their purpose and the cost claimed.

The first argument stands for "unusual circumstances, or the other ground of
the sub-paragraph concerned". -/
def overheadAllowed (unusualCircumstancesOrHeavyCost courtAllows : Bool) : Bool :=
  unusualCircumstancesOrHeavyCost && courtAllows

/-- Para 5.22(6): where agency charges are entered in the bill. -/
def agencyHead (relatesToHead1 : Bool) : Head :=
  if relatesToHead1 then .attendancesAtCourt else .agents

/-! ## Dated examples -/

/-- Para 5.1 and 5.A4: in a represented Part 7 multi-track claim, work done on
5 April 2018 may go in a paper bill, and work done on 9 April 2018 must go in
an electronic bill. -/
example : (BillCase.mk true false false false true).formPermitted (Date.ofYMD 2018 4 5) .paper = true := by
  decide
example : (BillCase.mk true false false false true).formPermitted (Date.ofYMD 2018 4 9) .paper = false := by
  decide

/-- Para 5.6: a request received on Wednesday 6 January 2027 must be met by
Wednesday 13 January 2027. -/
example : electronicCopyInTime Calendar.englandWales (Date.ofYMD 2027 1 6) (Date.ofYMD 2027 1 13) := by
  decide
example : ¬ electronicCopyInTime Calendar.englandWales (Date.ofYMD 2027 1 6) (Date.ofYMD 2027 1 14) := by
  decide
example : (Date.ofYMD 2027 1 6).weekday = .wednesday ∧ (Date.ofYMD 2027 1 13).weekday = .wednesday := by
  decide

/-- Para 5.4: for a notice served abroad on 1 March 2027 where Part 6 would
give 31 days for a defence, points of dispute are due on 1 April 2027. Where
Part 6 gives fewer than 21 days, the date is 22 March 2027. -/
example : pointsDateAbroad (Date.ofYMD 2027 3 1) 31 = Date.ofYMD 2027 4 1 := by decide
example : pointsDateAbroad (Date.ofYMD 2027 3 1) 14 = Date.ofYMD 2027 3 22 := by decide

end PD47
end CPR
