import CPR.Part02.Time

/-!
# CPR Part 45, Section IX: disbursements

Sources: Part 45 on legislation.gov.uk (up to date to 14 December 2026),
compared with the justice.gov.uk Part 45 page ("Updated: Saturday, 6 April
2024"), and PD 45
Table 16 (page "Updated: Thursday, 28 March 2024"); see
`CPR/Part45/Main.lean` for URLs and the rule-status table of the whole
Part. This file type-checks on its own. The model includes r 45.58(e)(ii)(bb)
as amended by S.I. 2026/97 r 5(2) and the S.I. 2025/106 r 2(1) transitional
provision for r 45.62. As at 14 December 2026 the sources (both sites and
the PD 45 page) show no difference in Table 16.

## Points in the official text

* [QA r45-58-e-ii-bb] justice.gov.uk still prints r 45.58(e)(ii)(bb) as
  "(bb)the Motor Insurance Database; and"; legislation.gov.uk has
  "(bb) Navigate (Motor Insurance Policy Database); and", as substituted by
  S.I. 2026/97 r 5(2) from 6 April 2026 (see `Kind.midSearch`).
* [QA r45-58-e-ii-aa] r 45.58(e)(ii)(aa) names "the Driver Vehicle
  Licensing Authority"; the body is the Driver and Vehicle Licensing Agency
  (see `Kind.dvlaSearch`).
* [QA r45-59-r45-1-7-b-ii] r 45.59 reads "the court may allow a claim for a
  disbursement of a type in mentioned in paragraphs (a) and (b)—", with a
  surplus "in" (words substituted by S.I. 2024/839 r 11(9), 1 October 2024;
  see `allowedSectionVIProtocol`).
* [QA r45-62-5] r 45.62(5) lists seven terms, "‘accredited medical expert’,
  ‘associate’, ‘associated with’, ‘fixed cost medical report’ ‘MedCo’, ‘soft
  tissue injury claim’ and ‘whiplash injury’", with no comma after "‘fixed
  cost medical report’", against six sub-paragraphs, "paragraph 1.1(A1),
  (1A), (10A), (12A), and (16A) and (20), respectively", with "and" twice
  (see `MedicalItem`).
* [QA r45-62-3] r 45.62(3) bars a fee for "a report to which paragraph (1)
  applies". Paragraph (1) lists the claims to which the rule applies; the
  reports with fixed fees are listed in paragraph (2). PD 27B para 1.14(3)
  has "a report to which sub-paragraph (2) applies". The two readings differ
  for a report from an expert not listed in paragraph (2)
  (`r45_62_3_readings_differ`).

| Rule / table | Status here |
|---|---|
| r 45.57 | formalised: only listed types; amount reasonable and proportionate; VAT in addition |
| r 45.58 | formalised: the Section IV list |
| r 45.59, Table 16 | formalised: the Section VI lists; the loss-of-earnings cap |
| r 45.60 | formalised: Section VII, any reasonably incurred disbursement |
| r 45.61 | formalised: Section VIII |
| r 45.62 | formalised: fixed medical report and records fees in RTA soft tissue / whiplash claims (current and pre-6 April 2025 figures, S.I. 2025/106 r 2(1)); (3) treating-expert bar; (4) |

**Money is in pence.**
-/

namespace CPR
namespace Part45
namespace Disbursements

open Date Part02

/-- `pounds n` is £`n` in pence. -/
def pounds (n : Nat) : Nat := n * 100

/-! ## The types of disbursement named in rr 45.58–45.61 -/

/-- Kinds of disbursement. -/
inductive Kind
  /-- r 45.58(a)(i): medical records. -/
  | medicalRecords
  /-- r 45.58(a)(ii): expert medical reports as provided for in the Protocol. -/
  | medicalReport
  /-- r 45.58(b): non-medical expert reports as provided for in the Protocol. -/
  | nonMedicalReport
  /-- r 45.58(c)(i): court fees payable as a result of Part 21 applying. -/
  | courtFeePart21
  /-- r 45.58(c)(ii): court fees where proceedings are started because
  limitation is about to expire. -/
  | courtFeeLimitation
  /-- r 45.58(c)(iii): court fees for the Stage 3 Procedure. -/
  | courtFeeStage3
  /-- Any other court fee (r 45.59(a)(ii)). -/
  | courtFeeOther
  /-- r 45.58(d): the provider cost of a telephone hearing. -/
  | telephoneHearing
  /-- r 45.58(e)(i): an engineer's report (RTA Protocol). -/
  | engineerReport
  /-- r 45.58(e)(ii)(aa): a search of the records of the DVLA (RTA
  Protocol). [QA r45-58-e-ii-aa] The rule names "the Driver Vehicle
  Licensing Authority"; the body is the Driver and Vehicle Licensing
  Agency. The model reads it as a search of that Agency's records. -/
  | dvlaSearch
  /-- r 45.58(e)(ii)(bb): a search of the records of Navigate (Motor Insurance
  Policy Database) (RTA Protocol).

  [QA r45-58-e-ii-bb] "the Motor Insurance Database" was replaced by
  "Navigate (Motor Insurance Policy Database)" from 6 April 2026 by
  S.I. 2026/97 r 5(2); justice.gov.uk still prints "(bb)the Motor Insurance
  Database; and". The constructor name `midSearch` reflects the former
  wording. -/
  | midSearch
  /-- r 45.58(f): any other disbursement reasonably incurred due to a
  particular feature of the dispute or any requirement of the Rules. -/
  | particularFeature
  /-- r 45.59(a)(iii): a police report (claim arising from an RTA). -/
  | policeReport
  /-- r 45.59(a)(iv): an expert's fee for attending trial with permission. -/
  | expertAtTrial
  /-- r 45.59(a)(v): interpreters' or translators' fees. -/
  | interpreter
  /-- r 45.59(a)(vi): travel and overnight expenses of a party or witness
  attending a hearing. -/
  | travel
  /-- r 45.59(a)(vii): loss of earnings or leave of a party or witness
  attending a hearing (capped by Table 16). -/
  | lossOfEarnings
  /-- r 45.61(1)(a): fees of the intended trial advocate for any step
  reasonably undertaken where the use and cost are justified. -/
  | trialAdvocateFees
  /-- Any other disbursement reasonably incurred (rr 45.59(b), 45.60, 45.61(1)(b)). -/
  | otherReasonable
  deriving DecidableEq, Repr

/-- The regime under which the claim proceeds. -/
inductive Regime
  /-- Section IV (Stage 3 Procedure) under the RTA (`rta = true`) or EL/PL Protocol. -/
  | sectionIV (rta : Bool)
  /-- Section VI, claim started under a Protocol to which Section IV applies
  (r 45.59(a)); `rta` means it arises from a road traffic accident. -/
  | sectionVIProtocol (rta : Bool)
  /-- Section VI, any other claim (r 45.59(b)). -/
  | sectionVIOther
  /-- Section VII (r 45.60). -/
  | sectionVII
  /-- Section VIII (r 45.61). -/
  | sectionVIII
  deriving DecidableEq, Repr

/-- r 45.58: the types of disbursement the court may allow in Section IV. -/
def allowedSectionIV (rta : Bool) : Kind → Bool
  | .medicalRecords | .medicalReport | .nonMedicalReport => true
  | .courtFeePart21 | .courtFeeLimitation | .courtFeeStage3 => true
  | .telephoneHearing => true
  | .engineerReport | .dvlaSearch | .midSearch => rta
  | .particularFeature => true
  | _ => false

/-- r 45.59(a): the types for a Section VI claim started under a Section IV
Protocol: r 45.58(a), (b), (d)–(f); any court fees; a police report (RTA);
an expert at trial; interpreters; travel; loss of earnings.

[QA r45-59-r45-1-7-b-ii] The lead-in of r 45.59 reads "a disbursement of a
type in mentioned in paragraphs (a) and (b)"; the "in" is surplus and has
no effect on the list. -/
def allowedSectionVIProtocol (rta : Bool) : Kind → Bool
  | .medicalRecords | .medicalReport | .nonMedicalReport => true
  | .courtFeePart21 | .courtFeeLimitation | .courtFeeStage3 | .courtFeeOther => true
  | .telephoneHearing => true
  | .engineerReport | .dvlaSearch | .midSearch => rta
  | .particularFeature => true
  | .policeReport => rta
  | .expertAtTrial | .interpreter | .travel | .lossOfEarnings => true
  | .trialAdvocateFees | .otherReasonable => false

/-- rr 45.57–45.61: whether a type of disbursement may be allowed.

Modelling choice: in r 45.59(b), r 45.60 and r 45.61(1)(b) "any disbursement
which has been reasonably incurred" admits every type (the "other than a
disbursement covering work for which costs are already allowed" exclusion
is a separate condition, `coversAllowedWork` in `mayAllow`). Trial advocate
fees are expressly allowable only in Section VIII; elsewhere they are work
covered by the fixed costs. -/
def allowedType : Regime → Kind → Bool
  | .sectionIV rta, k => allowedSectionIV rta k
  | .sectionVIProtocol rta, k => allowedSectionVIProtocol rta k
  | .sectionVIOther, k => k != .trialAdvocateFees
  | .sectionVII, k => k != .trialAdvocateFees
  | .sectionVIII, _ => true

/-- A claimed disbursement. -/
structure Claimed where
  kind : Kind
  /-- The amount claimed (pence, net of VAT). -/
  amount : Nat
  /-- Reasonably incurred (and, for r 45.58(f), due to a particular feature of
  the dispute or a requirement of the Rules). -/
  reasonablyIncurred : Bool
  /-- r 45.59(b), r 45.60: the disbursement covers work for which costs are
  already allowed in the Section. -/
  coversAllowedWork : Bool
  /-- r 45.59(a)(iv): the court gave permission for the expert to attend. -/
  permissionForExpert : Bool
  /-- r 45.61(1)(a): use of the trial advocate and the cost are justified. -/
  advocateJustified : Bool
  deriving DecidableEq, Repr

/-- rr 45.57–45.61: whether the court may allow the claimed disbursement
(the amount then being what is reasonable and proportionate, r 45.57(2)(a)). -/
def mayAllow (r : Regime) (c : Claimed) : Bool :=
  allowedType r c.kind && c.reasonablyIncurred
    && (match r with
        | .sectionVIOther | .sectionVII => !c.coversAllowedWork
        | _ => true)
    && (c.kind != .expertAtTrial || c.permissionForExpert)
    && (c.kind != .trialAdvocateFees || c.advocateJustified)

/-- r 45.57(2)(b): a type not named is never allowed: e.g. an engineer's
report in an EL/PL Stage 3 claim. -/
example : allowedType (.sectionIV false) .engineerReport = false := by decide

/-- Every disbursement type allowable in Section IV is allowable when the
claim continues in Section VI under r 45.59(a). -/
theorem sectionIV_subset_sectionVI (rta : Bool) (k : Kind)
    (h : allowedSectionIV rta k = true) : allowedSectionVIProtocol rta k = true := by
  cases k <;> cases rta <;> simp_all [allowedSectionIV, allowedSectionVIProtocol]

/-- Section VII allows every type allowed in Section VI(a). -/
theorem sectionVIProtocol_subset_sectionVII (rta : Bool) (k : Kind)
    (h : allowedSectionVIProtocol rta k = true) : allowedType .sectionVII k = true := by
  cases k <;> cases rta <;> simp_all [allowedSectionVIProtocol, allowedType]

/-- r 45.57(3): VAT on an allowable disbursement may be recovered in addition. -/
def withVAT (net ratePercent : Nat) : Nat := net + net * ratePercent / 100

/-! ## Table 16 (r 45.59(a)(vii)): loss of earnings or leave -/

/-- **Table 16**: the maximum per day for each person: £95 where the value of
the claim for damages is not more than £10,000, £135 where it is more. -/
def table16 (damages : Nat) : Nat := if damages ≤ pounds 10000 then pounds 95 else pounds 135

/-- r 45.59(a)(vii): the loss of earnings allowed: the sum claimed up to the
Table 16 rate for each person for each day. -/
def lossOfEarningsAllowed (damages claimed personDays : Nat) : Nat :=
  min claimed (personDays * table16 damages)

/-- Table 16 boundary: £10,000 gives £95 and £10,000.01 gives £135. -/
example : table16 (pounds 10000) = pounds 95 := by decide
example : table16 (pounds 10000 + 1) = pounds 135 := by decide
/-- Two witnesses for two days in a £12,000 claim, claiming £700, are capped at £540. -/
example : lossOfEarningsAllowed (pounds 12000) (pounds 700) 4 = pounds 540 := by decide

/-- Table 16 is monotone in the value of the claim. -/
theorem table16_mono (d d' : Nat) (h : d ≤ d') : table16 d ≤ table16 d' := by
  simp only [table16]; (repeat' split) <;> simp only [pounds] at * <;> omega

/-! ## r 45.62: soft tissue and whiplash injury claims arising from RTAs -/

/-- r 45.62(2): the medical evidence items with fixed fees.

[QA r45-62-5] r 45.62(5) gives "accredited medical expert", "fixed cost
medical report", "MedCo" and the other terms of the rule the meaning they
have in paragraph 1.1 of the RTA Protocol. Its list of terms lacks a comma
and its list of sub-paragraphs has "and" twice; neither affects the items
below. -/
inductive MedicalItem
  /-- (a) the first report from an accredited medical expert via MedCo: £226. -/
  | firstMedCoReport
  /-- (b)(i) further report, Consultant Orthopaedic Surgeon (including any
  review of records): £527. -/
  | orthopaedicReport
  /-- (b)(ii) further report, Consultant in A&E Medicine: £451. -/
  | aAndEReport
  /-- (b)(iii) further report, GMC-registered General Practitioner: £226. -/
  | gpReport
  /-- (b)(iv) further report, HCPC-registered Physiotherapist: £226. -/
  | physioReport
  /-- (d) addendum report on medical records (except by a Consultant
  Orthopaedic Surgeon): £63. -/
  | addendum
  /-- (e) answers to Part 35 questions: £100. -/
  | part35Answers
  deriving DecidableEq, Repr

/-- r 45.62(2)(a), (b), (d), (e): the fixed fees (pence, exclusive of VAT),
as substituted from 6 April 2025 by S.I. 2025/106 r 10 (for earlier claims
see `medicalFeeFor`). -/
def medicalFee : MedicalItem → Nat
  | .firstMedCoReport => pounds 226
  | .orthopaedicReport => pounds 527
  | .aAndEReport => pounds 451
  | .gpReport => pounds 226
  | .physioReport => pounds 226
  | .addendum => pounds 63
  | .part35Answers => pounds 100

/-- r 45.62(2)(c): obtaining medical records: no more than £38 plus the direct
cost charged by the holder, limited to £100 in total for each set (the fee
applying to each set where more than one holder is involved). -/
def medicalRecordsFee (directCost : Nat) : Nat := min (pounds 38 + directCost) (pounds 100)

/-- r 45.62(2)(c): records from several holders: each set separately capped. -/
def medicalRecordsFees (directCosts : List Nat) : Nat := (directCosts.map medicalRecordsFee).sum

/-- r 45.62(2)(c): one set of records never costs more than £100. -/
theorem medicalRecordsFee_le (c : Nat) : medicalRecordsFee c ≤ pounds 100 := by
  simp only [medicalRecordsFee, pounds]; omega

/-- r 45.62(2)(c): a direct cost of £50 gives £88, and a direct cost of £80 is
capped at £100. -/
example : medicalRecordsFee (pounds 50) = pounds 88 := by decide
example : medicalRecordsFee (pounds 80) = pounds 100 := by decide

/-- r 45.62(2): the orthopaedic report is the most expensive fixed item. -/
theorem orthopaedic_max (i : MedicalItem) : medicalFee i ≤ medicalFee .orthopaedicReport := by
  cases i <;> decide

/-! ### r 45.62(2) before 6 April 2025 (S.I. 2025/106 r 2(1))

S.I. 2025/106 r 10 uprated every r 45.62(2) figure from
6 April 2025 (£180 → £226, £420 → £527, £360 → £451, records £30 → £38 and
£80 → £100, addendum £50 → £63, Part 35 answers £80 → £100). By r 2(1) of
that instrument the new figures apply only to claims where the claim
notification form or letter of claim was sent on or after 6 April 2025;
the definitions below give the figures for earlier claims. -/

/-- 6 April 2025: commencement of the S.I. 2025/106 uprating. -/
def april2025 : Date := Date.ofYMD 2025 4 6

/-- r 45.62(2)(a), (b), (d), (e) as they stood before 6 April 2025 (pence). -/
def medicalFeePre2025 : MedicalItem → Nat
  | .firstMedCoReport => pounds 180
  | .orthopaedicReport => pounds 420
  | .aAndEReport => pounds 360
  | .gpReport => pounds 180
  | .physioReport => pounds 180
  | .addendum => pounds 50
  | .part35Answers => pounds 80

/-- r 45.62(2)(c) before 6 April 2025: no more than £30 plus the direct cost,
limited to £80 for each set of records. -/
def medicalRecordsFeePre2025 (directCost : Nat) : Nat := min (pounds 30 + directCost) (pounds 80)

/-- S.I. 2025/106 r 2(1): the r 45.62(2) fee for `item` in a claim whose
claim notification form or letter of claim was sent on `sent`.

PD 27B para 1.14(2) gives only the fees as raised on 6 April 2025 and has
no provision keeping the earlier fees for claims notified before that date
[QA pd27b-para1-14]. PD 27B is modelled in `CPR/PD/PD27B/`, where
`PD27B.para1_14_vs_r45_62_transitional` shows the two fees for a claim
notified on 1 March 2025. -/
def medicalFeeFor (sent : Date) (item : MedicalItem) : Nat :=
  if april2025.num ≤ sent.num then medicalFee item else medicalFeePre2025 item

/-- S.I. 2025/106 r 2(1): the r 45.62(2)(c) records fee by date of the
claim notification form or letter of claim. -/
def medicalRecordsFeeFor (sent : Date) (directCost : Nat) : Nat :=
  if april2025.num ≤ sent.num then medicalRecordsFee directCost
  else medicalRecordsFeePre2025 directCost

/-- The 2025 uprating never reduced a fixed medical fee. -/
theorem medicalFeePre2025_le (i : MedicalItem) : medicalFeePre2025 i ≤ medicalFee i := by
  cases i <;> decide

/-- The 2025 uprating never reduced the records fee. -/
theorem medicalRecordsFeePre2025_le (c : Nat) :
    medicalRecordsFeePre2025 c ≤ medicalRecordsFee c := by
  simp only [medicalRecordsFeePre2025, medicalRecordsFee, pounds]; omega

/-- A first MedCo report: £180 where the claim notification form was sent on
5 April 2025, £226 where sent on 6 April 2025. -/
example : medicalFeeFor (Date.ofYMD 2025 4 5) .firstMedCoReport = pounds 180 := by decide
example : medicalFeeFor (Date.ofYMD 2025 4 6) .firstMedCoReport = pounds 226 := by decide
/-- Records with a £60 direct cost: the fee is capped at £80 under the old
figures and is £98 under the new. -/
example : medicalRecordsFeeFor (Date.ofYMD 2024 12 1) (pounds 60) = pounds 80 := by decide
example : medicalRecordsFeeFor (Date.ofYMD 2025 5 1) (pounds 60) = pounds 98 := by decide

/-- r 45.62(3): no fee for a report by an expert who treated the claimant, is
associated with a treatment provider, or proposes or recommends treatment
that they or an associate then provide, save in exceptional circumstances. -/
structure ExpertIndependence where
  treatedClaimant : Bool
  associatedWithTreater : Bool
  recommendsOwnTreatment : Bool
  exceptional : Bool
  deriving DecidableEq, Repr

/-- r 45.62(3): whether a fee may be allowed. -/
def feeAllowable (e : ExpertIndependence) : Bool :=
  e.exceptional || !(e.treatedClaimant || e.associatedWithTreater || e.recommendsOwnTreatment)

/-- r 45.62(1)–(4): the recoverable sum for an item of medical evidence in a
soft tissue / whiplash RTA claim: the fixed fee for listed items (if the
expert is independent), otherwise (an expert not listed in (2)) the
justified cost, which is not fixed (r 45.62(4)).

Modelling choice [QA r45-62-3]: r 45.62(3) bars a fee for "a report to which
paragraph (1) applies". Paragraph (1) says which claims the rule applies to,
so the words are read here as any report in such a claim, and the bar
reaches a report from an expert not listed in paragraph (2). For the reading
"paragraph (2)" see `medicalEvidenceRecoverableListedOnly`. -/
def medicalEvidenceRecoverable (item : Option MedicalItem) (justifiedCost : Nat)
    (e : ExpertIndependence) : Nat :=
  if feeAllowable e then
    match item with
    | some i => medicalFee i
    | none => justifiedCost
  else 0

/-- r 45.62(3) read as referring to paragraph (2), the list of fixed fees:
the bar applies to the listed reports only, and the justified cost of a
report from an expert not listed in paragraph (2) is recoverable under
r 45.62(4) whether or not that expert treated the claimant. PD 27B
para 1.14(3), which has the same three limbs, refers to "a report to which
sub-paragraph (2) applies", and sub-paragraph (2) there is the list of
fees. [QA r45-62-3] -/
def medicalEvidenceRecoverableListedOnly (item : Option MedicalItem) (justifiedCost : Nat)
    (e : ExpertIndependence) : Nat :=
  match item with
  | some i => if feeAllowable e then medicalFee i else 0
  | none => justifiedCost

/-- The two readings of r 45.62(3) give the same sum for every listed
item. -/
theorem r45_62_3_readings_agree_listed (i : MedicalItem) (c : Nat) (e : ExpertIndependence) :
    medicalEvidenceRecoverable (some i) c e = medicalEvidenceRecoverableListedOnly (some i) c e := by
  simp only [medicalEvidenceRecoverable, medicalEvidenceRecoverableListedOnly]

/-- The two readings of r 45.62(3) differ for an expert not listed in
paragraph (2) who treated the claimant: with a justified cost of £400 the
reading "paragraph (1)" allows nothing and the reading "paragraph (2)"
allows £400. [QA r45-62-3] -/
theorem r45_62_3_readings_differ :
    let treating : ExpertIndependence :=
      { treatedClaimant := true, associatedWithTreater := false,
        recommendsOwnTreatment := false, exceptional := false }
    medicalEvidenceRecoverable none (pounds 400) treating = 0 ∧
      medicalEvidenceRecoverableListedOnly none (pounds 400) treating = pounds 400 := by
  decide

end Disbursements
end Part45
end CPR
