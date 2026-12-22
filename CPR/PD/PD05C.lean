import CPR.Part05.Main
import CPR.Part57.Main
import CPR.Part02.Time

/-!
# Practice Direction 5C: CE-File electronic filing and case management system

Supplements CPR r 5.5 (filing and sending documents) and r 7.12 (electronic
issue of claims).

Source: <https://www.justice.gov.uk/practice-direction-5c-ce-file-electronic-filing-and-case-management-system>,
page "Updated: Thursday, 1 October 2026", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132 and the Insolvency (England and
Wales) Rules 2016, SI 2016/1024).

| Para    | Subject                                                       | Status |
|---------|---------------------------------------------------------------|--------|
| 1.1–1.2 | Purpose; definitions                                           | structural |
| 1.3     | The courts using CE-File                                       | formalised |
| 1.4     | CE-File and r 1.46 IR 2016                                     | structural |
| 1.5     | When a fee has been paid                                       | formalised |
| 1.6     | Relation to other rules; excluded Parts; precedence over PD 5B and PD 52C | partial (para 1.6(2) modelled; para 1.6(1), (3) and (4) not modelled) |
| 2.1–2.2 | Who must or may use CE-File                                    | formalised |
| 2.3–2.5 | Notices of appointment when the court is closed; how to submit; downtime | structural |
| 3.1–3.3 | Requirements for documents submitted                           | partial (para 3.1 modelled; paras 3.2 and 3.3 not modelled) |
| 3.4     | Acceptance and rejection                                       | formalised |
| 3.5     | The date and time of filing                                    | formalised |
| 4       | Urgent applications                                            | structural |
| 5.1–5.2 | Proceedings started without CE-File; hard copies              | partial (paras 5.1 and 5.2(4) modelled; para 5.2(1)–(3) and (5)–(7) not modelled) |
| 6.1–6.2 | Original documents; testamentary documents within 5 days      | partial (para 6.1 modelled, linked to r 57.5(2); para 6.2 not modelled) |
| 7.1–7.2 | Notification of issue; service by the parties                  | partial (para 7.2 modelled; para 7.1 not modelled) |
| 8.1–8.4 | Transfer and file transmission                                 | partial (paras 8.1, 8.3 and 8.4 modelled; para 8.2 not modelled) |
| 9.1–9.2 | Public access by non-parties                                   | formalised |

Counts: 6 formalised, 6 partial, 4 structural, 0 omitted.

## Source check

Rules cited: r 5.4C, r 5.5, r 7.12, r 57.5(2); Parts 74, 76, 79, 80, 82, 88;
IR 2016 rr 1.46, 3.20 and 12.39(12); Practice Directions 3A (para 2.1), 5B,
52C (paras 3(1), 3(4)(a) and (b)), 54A (para 4.4(1)(a)–(h)) and 54B
(paras 1.4 and 1.5). Each exists and says what PD 5C relies on. r 5.5(2)(d)
lets a practice direction for an electronic filing system modify or
disapply provisions of the Rules (`Part05.ElectronicFilingPD`). PD 5C uses
that power in para 6.1(2), which gives 5 days for lodging testamentary
documents where r 57.5(2) requires lodging when the claim form is issued or
service is acknowledged (`para6_1_2_extends`).

* [QA pd05c-bpd-drs] Paras 1.3(c) and 5.1 read "BPD DRS"; para 9.1(c) reads
  "BPD DRs". PD 5C does not define the term, although para 1.3(e) defines
  "KB DRs". Rule 57A.1(b) defines "BPD DR".
* [QA pd05c-slips] Para 1.2(l), the last definition, ends with a semicolon.
  Para 1.2(d) defines "Public access CE-File"; para 9.1 writes "Public Access
  CE-File".
* [QA pd05c-para3-4-4-b] Para 3.4(4)(b) reads "the date and time of filing
  with be the date and time of filing of the new submission"; "with" should
  be "will".
* [QA pd05c-para9-1] The dates in paras 5.1 and 9.1 do not match. Para 5.1
  keeps off CE-File only proceedings started in the KB DRs "before 19 July
  2021", so proceedings started on 19 July 2021 continue on CE-File. Para
  9.1(d) gives Public Access CE-File for the KB DRs only "for proceedings
  commenced after 19 July 2021", which leaves out proceedings started on that
  day. For the BPD DRs, para 9.1(c) says "on or after 25 February 2019",
  which matches para 5.1 (`kbdr_gap`).
-/

namespace CPR
namespace PD05C

open Date Calendar Part02

/-! ## Para 1: the relevant courts and fees -/

/-- Para 1.3: the courts that use CE-File. -/
inductive Court
  /-- (a) the Business and Property Division at the Rolls Building. -/
  | rollsBuilding
  /-- (b) the Central Office of the King's Bench Division. -/
  | kbCentralOffice
  /-- (c) the BPD DRs (district registries of the Business and Property
  Division, r 57A.1(b)). [QA pd05c-bpd-drs] Para 1.3(c) prints "BPD DRS". -/
  | bpdDR
  /-- (d) the Senior Courts Costs Office. -/
  | scco
  /-- (e) the King's Bench district registries in Birmingham, Bristol,
  Cardiff, Leeds, Liverpool, Manchester and Newcastle. -/
  | kbDR
  /-- (f) the Court of Appeal (Civil Division). -/
  | courtOfAppeal
  /-- (g) the Administrative Court. -/
  | administrativeCourt
  /-- A court not operating CE-File. -/
  | other
  deriving DecidableEq, Repr

def Court.relevant : Court → Bool
  | .other => false
  | _ => true

/-- Para 1.5: how a fee may be dealt with. -/
inductive Payment
  /-- (a) paid by any method HMCTS permits. -/
  | paid
  /-- (b) a payment by account number provided when prompted. -/
  | pbaNumber
  /-- (c) a Help with Fees number for full remission. -/
  | fullRemission
  /-- (d) a Help with Fees number for partial remission, with the balance
  paid under (a) or (b) (`balancePaid`). -/
  | partialRemission (balancePaid : Bool)
  /-- Nothing. -/
  | none
  deriving DecidableEq, Repr

/-- Para 1.5: the fee has been paid. -/
def Payment.feePaid : Payment → Bool
  | .partialRemission b => b
  | .none => false
  | _ => true

/-- Para 1.6(2): CPR Parts whose proceedings PD 5C does not apply to. -/
def excludedParts : List Nat := [74, 76, 79, 80, 82, 88]

/-- Para 1.6(2): PD 5C applies unless the proceedings are under an excluded
Part or are enforcement proceedings transferred from the County Court. -/
def pdApplies (part : Option Nat) (enforcementFromCountyCourt : Bool) : Bool :=
  !enforcementFromCountyCourt && match part with
    | some p => !excludedParts.contains p
    | none => true

/-- The closed material procedure Parts (76, 79, 80, 82, 88) are all
excluded. -/
example : [76, 79, 80, 82, 88].all (fun p => !pdApplies (some p) false) = true := by decide

/-! ## Para 2: who must use CE-File -/

/-- Paras 2.1–2.2: whether a party must or may use CE-File to start or
continue proceedings in a relevant court. -/
inductive Use
  | must
  | may
  deriving DecidableEq, Repr

/-- Para 2.1(a): a legally represented party must use CE-File, except in the
Administrative Court; paras 2.1(b) and 2.2(1): otherwise the party may. -/
def use (c : Court) (legallyRepresented : Bool) : Use :=
  if legallyRepresented && c != .administrativeCourt then .must else .may

example : use .rollsBuilding true = .must := rfl
example : use .administrativeCourt true = .may := rfl
example : use .rollsBuilding false = .may := rfl

/-! ## Para 3: filing of documents -/

/-- Para 3.1(1)(c): 100 megabytes (or another limit HMCTS specifies). -/
def maxMB : Nat := 100

/-- The format of a submitted document. -/
inductive Format
  | pdf
  | excel
  | word
  | other
  deriving DecidableEq, Repr

/-- A document submitted on CE-File. -/
structure Submission where
  /-- 3.1(1)(a): the number of copies submitted. -/
  copies : Nat
  /-- A rule, practice direction or order requires more than one copy. -/
  moreCopiesRequired : Bool
  format : Format
  isDraftOrder : Bool
  /-- 3.1(1)(b): the court has directed another format. -/
  formatDirected : Bool
  /-- 3.1(1)(c): size in megabytes. -/
  sizeMB : Nat
  /-- 3.1(1)(d): categorised as to its type. -/
  categorised : Bool
  deriving DecidableEq, Repr

/-- Para 3.1(1)(b): PDF (or Excel if appropriate), or Word for a draft
order, unless the court directs otherwise. -/
def Submission.formatOk (s : Submission) : Bool :=
  s.formatDirected ||
    if s.isDraftOrder then s.format == .word else (s.format == .pdf || s.format == .excel)

/-- Para 3.1(1): the requirements for a submitted document. -/
def Submission.complies (s : Submission) : Bool :=
  (s.copies == 1 || s.moreCopiesRequired) && s.formatOk && decide (s.sizeMB ≤ maxMB)
    && s.categorised

/-- Para 3.1(2): the number of parts a document of `size` megabytes must be
divided into, if it is not referred to the court instead. -/
def partsNeeded (size : Nat) : Nat := (size + maxMB - 1) / maxMB

example : partsNeeded 250 = 3 := by decide
example : partsNeeded 100 = 1 := by decide

/-- A draft order must be in Word unless the court directs otherwise. -/
example : Submission.complies ⟨1, false, .pdf, true, false, 1, true⟩ = false := by decide
example : Submission.complies ⟨1, false, .word, true, false, 1, true⟩ = true := by decide

/-- Para 3.4(3): grounds on which court officers may reject a submission. -/
inductive Rejection
  /-- (a) the correct fee has not been paid. -/
  | feeUnpaid
  /-- (b) the document is corrupted. -/
  | corrupted
  /-- (c) not in PDF, Word or Excel format, unless directed. -/
  | wrongFormat
  /-- (d) submitted on the wrong case file. -/
  | wrongCaseFile
  /-- (e) pages of a court form missing. -/
  | missingPages
  /-- (f) a Part 7 or 8 claim form or Part 23 pre-issue application omits a
  party or an address (with no application for alternative service). -/
  | claimFormParties
  /-- (g) no permission produced under a civil restraint order requiring it. -/
  | civilRestraintOrder
  /-- (h) no box ticked on an acknowledgment of service. -/
  | acknowledgmentBoxes
  /-- (i) an appeal with a party, address, court or decision missing or
  wrong. -/
  | appealDefects
  /-- (j) in the Administrative Court, PD 54A para 4.4(1)(a)–(h) not met. -/
  | pd54A
  deriving DecidableEq, Repr

/-- Para 3.4(3)(j) is available only in the Administrative Court. -/
def Rejection.availableIn (r : Rejection) (c : Court) : Bool :=
  r != .pd54A || c == .administrativeCourt

/-- [QA pd05c-para3-4-4-b] Para 3.4(4)(b): after a rejection, the time of
filing is that of the new submission, not of the rejected one. Times are
minutes on a common scale. -/
def filedAtAfterRejection (_rejected newSubmission : Nat) : Nat := newSubmission

/-! ## Para 3.5: the date of filing -/

/-- Para 3.5: the facts that decide the date of filing. Times are minutes
on a common scale. -/
structure FilingFacts where
  court : Court
  submittedAt : Nat
  /-- A fee is required. -/
  feeRequired : Bool
  /-- When the fee was paid, if it has been. -/
  feePaidAt : Option Nat
  /-- (3) Court of Appeal: when the PD 52C para 3(1), 3(4)(a) and (b)
  documents were submitted. -/
  coaDocumentsAt : Nat
  /-- (3) Court of Appeal: when a fee remission application was made, if it
  was and remission was later granted. -/
  remissionAppliedAt : Option Nat
  /-- (4) an IR 2016 payment outside CE-File (such as the official receiver's
  deposit) is required; the inner value is when it was paid, if it was. -/
  insolvencyDeposit : Option (Option Nat)
  deriving DecidableEq, Repr

/-- Para 3.5(1)–(5): the time of filing, if the document has been filed.

Modelling choice: in para 3.5(3), the date of filing is read as the later of
the document submission and the earlier of fee payment and the remission
application. In para 3.5(4) the document is filed when both the fee and the
deposit have been paid. -/
def FilingFacts.filedAt (f : FilingFacts) : Option Nat :=
  if !f.feeRequired then some f.submittedAt
  else match f.insolvencyDeposit with
    | some none => none
    | some (some dep) => f.feePaidAt.map (max dep)
    | none =>
      if f.court == .courtOfAppeal then
        let feeOrRemission :=
          match f.feePaidAt, f.remissionAppliedAt with
          | some p, some r => some (min p r)
          | some p, none => some p
          | none, some r => some r
          | none, none => none
        feeOrRemission.map (max f.coaDocumentsAt)
      else f.feePaidAt

/-- Para 3.5(1): a fee-bearing document is not filed until the fee is
paid, whenever it was submitted. -/
theorem unpaid_not_filed (f : FilingFacts) (hf : f.feeRequired = true) (hp : f.feePaidAt = none)
    (hc : f.court ≠ .courtOfAppeal) (hd : f.insolvencyDeposit = none) : f.filedAt = none := by
  simp [FilingFacts.filedAt, hf, hp, hd, hc]

/-- Para 3.5(5): a document needing no fee is filed when submitted. -/
theorem no_fee_filed_on_submission (f : FilingFacts) (hf : f.feeRequired = false) :
    f.filedAt = some f.submittedAt := by
  simp [FilingFacts.filedAt, hf]

/-- Para 3.5(3): where an appellant applies for remission before paying, the
documents are filed at the time of the remission application, if they have
been submitted by then. -/
example : FilingFacts.filedAt ⟨.courtOfAppeal, 0, true, some 500, 100, some 200, none⟩ = some 200 := by
  decide

/-! ## Para 5: proceedings started without CE-File -/

abbrev ymd := Date.ofYMD

/-- Para 5.1: proceedings started in a relevant court without CE-File
continue on CE-File, except those started in the BPD DRs before
25 February 2019 and in the KB DRs before 19 July 2021 (and unless the
court orders otherwise). -/
def continuesOnCEFile (c : Court) (started : Date) (courtOrdersOtherwise : Bool) : Bool :=
  c.relevant && !courtOrdersOtherwise &&
    match c with
    | .bpdDR => decide ((ymd 2019 2 25).num ≤ started.num)
    | .kbDR => decide ((ymd 2021 7 19).num ≤ started.num)
    | _ => true

/-- [QA pd05c-para9-1] Para 9.1: where non-parties may request copies
through Public Access CE-File; elsewhere they apply to the court
(para 9.2). [QA pd05c-slips] Para 1.2(d) defines the term as "Public access
CE-File". -/
def publicAccess (c : Court) (started : Date) : Bool :=
  match c with
  | .rollsBuilding | .kbCentralOffice => true
  | .bpdDR => decide ((ymd 2019 2 25).num ≤ started.num)
  | .kbDR => decide ((ymd 2021 7 19).num < started.num)
  | _ => false

/-- For the BPD DRs, paras 5.1 and 9.1(c) use the same date. -/
theorem bpd_dates_agree (d : Date) : continuesOnCEFile .bpdDR d false = publicAccess .bpdDR d := by
  simp [continuesOnCEFile, publicAccess, Court.relevant]

/-- For the KB DRs they do not: a claim started on 19 July 2021 continues on
CE-File under para 5.1 but is outside Public Access CE-File under para 9.1(d),
so a non-party must apply to the court under para 9.2. -/
theorem kbdr_gap :
    continuesOnCEFile .kbDR (ymd 2021 7 19) false = true ∧ publicAccess .kbDR (ymd 2021 7 19) = false := by
  decide

/-- Para 5.2(4): a hard-copy document needing a fee is not sealed until the
fee is paid. -/
def hardCopySealed (feeRequired feePaid : Bool) : Bool := !feeRequired || feePaid

/-! ## Para 6: original documents and testamentary documents -/

/-- Para 6.1(1): an original document required to be filed or lodged cannot
be submitted on CE-File and must be physically lodged. -/
def mayUseCEFileFor (isRequiredOriginal : Bool) : Bool := !isRequiredOriginal

/-- Para 6.1(2): testamentary documents lodged under r 57.5(2) must be lodged
within 5 days of the issue of the claim form or the filing of the
acknowledgment of service. The period is 5 days or less, so by r 2.8(4)
Saturdays, Sundays, bank holidays, Christmas Day and Good Friday do not
count. -/
abbrev lodgedInTime (cal : Calendar) (trigger lodged : Date) : Prop :=
  withinDaysAfter cal 5 trigger lodged

/-- The last day under para 6.1(2). -/
def lastDay (cal : Calendar) (trigger : Date) : Option Date := lastDayWithin cal 5 trigger

/-- The day that starts the para 6.1(2) period for a party under r 57.5:
issue for the claimant, acknowledgment of service for a defendant. -/
def trigger (l : Part57.Lodging) : Option Date := l.dueOn

/-- Para 6.1(2) extends r 57.5(2): lodging on the day r 57.5(2) requires is
always within the 5 days. -/
theorem para6_1_2_extends (cal : Calendar) (l : Part57.Lodging) (d : Date)
    (_h : trigger l = some d) : lodgedInTime cal d d := by
  refine ⟨Nat.le_refl _, ?_⟩
  simp [clearDays]

abbrev ew := Calendar.englandWales

/-- A claim form issued on Thursday 24 December 2026: Christmas Day, the
weekend, the bank holiday on Monday 28 December, New Year's Day and the
following weekend do not count, so the testamentary documents are due by
Tuesday 5 January 2027. Under r 57.5(2) alone they would be due on
24 December. -/
example : lastDay ew (ymd 2026 12 24) = some (ymd 2027 1 5) := by decide
example : lodgedInTime ew (ymd 2026 12 24) (ymd 2027 1 5) := by decide
example : ¬ lodgedInTime ew (ymd 2026 12 24) (ymd 2027 1 6) := by decide

/-- An acknowledgment of service filed on Monday 8 March 2027: the
documents are due by Monday 15 March 2027. -/
example : lastDay ew (ymd 2027 3 8) = some (ymd 2027 3 15) := by decide

/-! ## Paras 7–8: service and transfer -/

/-- Para 7.2: unless the court orders otherwise, documents filed at a
relevant court are served by the parties, not the court. -/
def servedByParties (courtOrdersOtherwise : Bool) : Bool := !courtOrdersOtherwise

/-- Paras 8.1 and 8.3: whether PD 5C governs filings after a transfer to
court `to`. -/
def appliesAfterTransfer (to : Court) : Bool := to.relevant

/-- Para 8.4: after a transfer between relevant courts, documents (other
than an application to set aside the transfer) go to the receiving court
under its claim number.

Modelling choice: para 8.4 does not say where an application to set aside
the transfer is submitted. The model sends it to the transferring court,
following PD 30 para 6.1 ("the application should be made to the court
which made the order"). -/
def submitTo (fromCourt toCourt : Court) (setAsideApplication : Bool) : Court :=
  if setAsideApplication then fromCourt else toCourt

end PD05C
end CPR
