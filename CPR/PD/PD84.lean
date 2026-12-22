import CPR.Part84.Main
import CPR.Part84.Rest

/-!
# Practice Direction 84: Enforcement by Taking Control of Goods

Supplements CPR Part 84.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part-84enforcement-by-taking-control-of-goods/practice-direction-84-enforcement-by-taking-control-of-goods>,
page "Updated: Sunday, 1 October 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026),
through `CPR/Part84/Main.lean` and `CPR/Part84/Rest.lean`, and the Taking
Control of Goods Regulations 2013 (S.I. 2013/1894, "the TCG Regulations")
from their legislation.gov.uk text.

| Para    | Subject                                                        | Status |
|---------|----------------------------------------------------------------|--------|
| 1.1     | Part 84 read with the 2007 Act, the TCG Regulations, the Fees Regulations | formalised |
| 1.2     | Part 83 also relevant                                          | structural |
| 2.1(1)  | Documents with a certificate application (r 84.18(4)(a))       | formalised |
| 2.1(2)  | Documents produced at the hearing                              | formalised |
| 2.2     | Hearing centres for r 84.18(3)                                 | formalised |

Counts: 4 formalised, 0 partial, 1 structural, 0 omitted.

## Source check

The rules cited (rr 84.18, 84.18(3)) exist on legislation.gov.uk and say
what the practice direction attributes to them. The regulations of the TCG
Regulations listed in para 2.1(1)(d) (regs 7, 15, 16(3), 26, 30, 32, 33, 39,
47(3)) are the ones that require each notice or document named. "The
Certification Regulations" are the Certification of Enforcement Agents
Regulations 2014, as r 84.17 defines them; reg 6 of those Regulations
provides for the security that para 2.1(2)(b) refers to. Points in the text:

* [QA pd84-para1-1] Para 1.1(3) names "the Taking Control of Goods (Fees)
  Regulations 2013". The Fees Regulations are S.I. 2014/1, the Taking
  Control of Goods (Fees) Regulations 2014, which is how r 84.2 defines
  "the Fees Regulations" (`Instrument`).

* [QA pd84-para1-1-1] Para 1.1(1) prints the Act's short title as
  "Tribunals Courts and Enforcement Act 2007", without the comma after
  "Tribunals", and defines it as "The Act". The heading over para 2.1 uses
  "the 2007 Act", which the practice direction does not define. r 84.2(a)
  and the Section IV heading of Part 84 have the same two slips
  [QA r84-2-a-r84-18].
-/

namespace CPR
namespace PD84

open Date Part02 Calendar Part84

/-! ## Para 1: legislation read with Part 84 -/

/-- Para 1.1: the legislation read with Part 84 and the practice direction.

[QA pd84-para1-1] Para 1.1(3) gives the Fees Regulations the year 2013; they
are the Taking Control of Goods (Fees) Regulations 2014.
[QA pd84-para1-1-1] Para 1.1(1) prints the Act's title without the comma
after "Tribunals". -/
inductive Instrument
  /-- (1) Part 3 of and Schedule 12 to the Tribunals, Courts and Enforcement
  Act 2007. -/
  | act2007
  /-- (2) the Taking Control of Goods Regulations 2013. -/
  | tcgRegulations
  /-- (3) the Taking Control of Goods (Fees) Regulations 2014. -/
  | feesRegulations
  deriving DecidableEq, Repr

def Instrument.year : Instrument → Nat
  | .act2007 => 2007
  | .tcgRegulations => 2013
  | .feesRegulations => 2014

/-- Para 1.2: Part 83 is also relevant, for writs and warrants of control and
other writs and warrants conferring power to use the Schedule 12 procedure. -/
def alsoRelevant : String := "CPR Part 83"

/-! ## Para 2.1: documents for a certificate application -/

/-- Para 2.1(1)(a): the two references. -/
structure References where
  /-- The number of references supplied; para 2.1(1)(a) requires two. -/
  count : Nat
  /-- (ii) one deals with knowledge of the law and procedure of taking control
  of goods and commercial rent arrears recovery, and with experience and
  conduct in exercising those powers. -/
  oneOnKnowledgeAndConduct : Bool
  deriving DecidableEq, Repr

def References.ok (r : References) : Bool := r.count == 2 && r.oneOnKnowledgeAndConduct

/-- Para 2.1(1)(d): the forms required by the TCG Regulations, by
regulation. -/
inductive TCGForm
  | noticeOfEnforcement
  | controlledGoodsAgreement
  | warningOfImmobilisation
  | noticeOfReEntry
  | noticeAfterEntryOrHighway
  | noticeOfRemoval
  | inventory
  | noticeOfSale
  | noticeOfAbandonment
  deriving DecidableEq, Repr

/-- Para 2.1(1)(d)(i)–(ix): the regulation requiring each form, as
"regulation number × 100 + paragraph" (0 where no paragraph is named). -/
def TCGForm.regulation : TCGForm → Nat
  | .noticeOfEnforcement => 700
  | .controlledGoodsAgreement => 1500
  | .warningOfImmobilisation => 1603
  | .noticeOfReEntry => 2600
  | .noticeAfterEntryOrHighway => 3000
  | .noticeOfRemoval => 3200
  | .inventory => 3300
  | .noticeOfSale => 3900
  | .noticeOfAbandonment => 4703

def TCGForm.all : List TCGForm :=
  [.noticeOfEnforcement, .controlledGoodsAgreement, .warningOfImmobilisation, .noticeOfReEntry,
   .noticeAfterEntryOrHighway, .noticeOfRemoval, .inventory, .noticeOfSale, .noticeOfAbandonment]

/-- Para 2.1(1)(d): the form copies must follow the Schedule to the
Certification Regulations, be on durable paper, and be printed or typed in a
font of at least 10 point. -/
structure FormCopy where
  form : TCGForm
  prescribedLayout : Bool
  durablePaper : Bool
  fontSize : Nat
  deriving DecidableEq, Repr

def FormCopy.ok (c : FormCopy) : Bool := c.prescribedLayout && c.durablePaper && decide (10 ≤ c.fontSize)

/-- Para 2.1(1)(e): proof of competence. -/
inductive Competence
  /-- (i) a Taking Control of Goods qualification at Level 2 of the
  Qualifications and Credit Framework or above, or equivalent. -/
  | level2Qualification (level : Nat)
  /-- (ii) authorised as an enforcement officer under the High Court
  Enforcement Officers Regulations 2004. -/
  | highCourtEnforcementOfficer
  deriving DecidableEq, Repr

def Competence.ok : Competence → Bool
  | .level2Qualification l => decide (2 ≤ l)
  | .highCourtEnforcementOfficer => true

/-- Para 2.1(1)(b) and (2)(a)(iii): a document dated `issued` is "no more than
one month old" on day `d`.

Modelling choice: one month is a calendar month ending on the corresponding
date (`addMonths`). -/
def notMoreThanOneMonthOld (issued d : Date) : Bool := decide (d.num ≤ (issued.addMonths 1).num)

/-- Para 2.1(1): the application and the documents with it. -/
structure Application where
  /-- The applicant's name, and employer if any. -/
  nameAndEmployer : Bool
  references : References
  /-- (b) the date of the register search, and whether it covers the full
  name and the home and business addresses for the last six years. -/
  searchDate : Date
  searchScopeOk : Bool
  applied : Date
  /-- (c) two passport-sized photographs. -/
  photographs : Nat
  /-- (d) copies of the forms the applicant intends to use. -/
  forms : List FormCopy
  /-- The TCG forms the applicant intends to use. -/
  intendedForms : List TCGForm
  competence : Option Competence
  deriving DecidableEq, Repr

/-- Para 2.1(1): the documents required by r 84.18(4)(a) accompany the
application. -/
def Application.documentsComplete (a : Application) : Bool :=
  a.nameAndEmployer && a.references.ok && a.searchScopeOk
    && notMoreThanOneMonthOld a.searchDate a.applied && a.photographs == 2
    && a.intendedForms.all (fun f => a.forms.any (fun c => c.form == f && c.ok))
    && (match a.competence with | none => false | some c => c.ok)

/-- Para 2.1(2): what the applicant produces at the hearing. -/
structure HearingDocuments where
  /-- (a) a criminal conviction certificate, criminal record certificate or
  enhanced criminal record certificate (Part V Police Act 1997), with its
  date. -/
  criminalCertificate : Option Date
  /-- (b) written evidence of the bond lodged as security under reg 6 of the
  Certification Regulations. -/
  bondEvidence : Bool
  deriving DecidableEq, Repr

/-- Para 2.1(2).

Modelling choice: "not more than one month old" at the end of (a)(iii) is
read as applying to whichever certificate is produced, on the hearing day. -/
def HearingDocuments.ok (h : HearingDocuments) (hearing : Date) : Bool :=
  (match h.criminalCertificate with
    | none => false
    | some d => notMoreThanOneMonthOld d hearing) && h.bondEvidence

/-! ## Para 2.2: hearing centres -/

/-- Para 2.2: the County Court hearing centres for r 84.18(3), by region. -/
def hearingCentres : List (String × List String) :=
  [ ("London", ["Central London"]),
    ("Midlands", ["Birmingham", "Northampton", "Nottingham", "Worcester"]),
    ("North-East", ["Gateshead", "Kingston Upon Hull", "Middlesbrough", "York"]),
    ("North-West", ["Liverpool", "Burnley", "Manchester"]),
    ("South-East", ["Brighton", "Chelmsford", "Dartford", "Hertford", "Norwich", "Oxford"]),
    ("South-West", ["Bristol", "Plymouth", "Southampton"]),
    ("Wales", ["Caernarfon", "Cardiff", "Swansea", "Wrexham"]) ]

def isListedCentre (c : String) : Bool := hearingCentres.any (fun r => r.2.contains c)

theorem twenty_five_centres : (hearingCentres.map (fun r => r.2.length)).sum = 25 := by decide

/-- The r 84.18 application built from the para 2.1(1) documents and the
para 2.2 list of hearing centres (r 84.18(2)–(4)(a)). -/
def ruleApplication (a : Application) (centre : String) (hearing : Date) : CertificateApplication :=
  ⟨.civilNationalBusinessCentre, true, isListedCentre centre, true, a.documentsComplete, hearing, none⟩

/-- An application naming a centre outside the list is not validly made. -/
theorem unlisted_centre_invalid (a : Application) (h : Date) :
    (ruleApplication a "Leeds" h).formallyValid = false := by
  simp [ruleApplication, CertificateApplication.formallyValid, isListedCentre, hearingCentres]

/-! ## Dated examples -/

abbrev ymd := Date.ofYMD

/-- Para 2.1(1)(b): a register search of 31 January 2027 is no more than one
month old on 28 February 2027 but is more than one month old on 1 March
2027. -/
example : notMoreThanOneMonthOld (ymd 2027 1 31) (ymd 2027 2 28) = true ∧
    notMoreThanOneMonthOld (ymd 2027 1 31) (ymd 2027 3 1) = false := by decide

/-- Para 2.1(2)(a): an enhanced certificate of 10 December 2026 may be
produced at a hearing on 8 January 2027 but not at one on 11 January 2027. -/
example : (HearingDocuments.mk (some (ymd 2026 12 10)) true).ok (ymd 2027 1 8) = true ∧
    (HearingDocuments.mk (some (ymd 2026 12 10)) true).ok (ymd 2027 1 11) = false := by decide

end PD84
end CPR
