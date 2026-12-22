import CPR.Part16.Main
import CPR.Part22.Main

/-!
# Practice Direction 16: Statements of case

Supplements CPR Part 16.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part16/pd_part16>,
page "Updated: Sunday, 1 October 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para      | Subject                                                     | Status |
|-----------|-------------------------------------------------------------|--------|
| 1.1–1.2   | Special provisions prevail                                  | structural |
| 1.3       | Summary of a statement of case over 25 pages                | formalised |
| 2.1–2.3   | Addresses in the claim form                                 | formalised |
| 2.4       | Full names of the parties                                   | formalised |
| 3.1–3.3   | Particulars of claim                                        | formalised (3.1 linked to r 7.4; 3.2 to r 22.1) |
| 4.1–4.4   | Personal injury claims; fixed cost medical reports; provisional damages | formalised |
| 5.1–5.3   | Fatal accident claims                                       | formalised |
| 6.1–6.2   | Hire purchase claims                                        | formalised |
| 6.3–6.4   | Hire of a replacement vehicle                               | formalised |
| 7.1–7.6   | Land, goods, written, oral and conduct agreements, consumer credit | formalised |
| 8.1–8.2   | Matters to be set out specifically                          | formalised |
| 9.1–9.3   | Foreign currency; consistency; clinical negligence          | formalised (9.2 structural) |
| 10.1      | Statement of truth in the defence                           | formalised (linked to r 22.1) |
| 11.1–11.3 | Defence in personal injury claims                           | formalised |
| 12.1–12.2 | Tender; points of law, witnesses and documents              | structural |
| 13        | Competition Act 1998                                        | formalised |
| 13A.1     | Digital Markets, Competition and Consumers Act 2024         | formalised |
| 14.1–14.2 | Human Rights Act 1998                                       | formalised |

Counts: 16 formalised, 0 partial, 2 structural, 0 omitted.

## Source check

The rules and enactments cited (rr 7.4, 7.5, 45.62(2)(b); Parts 17, 35, 37,
41, 53, 55, 57; PD 19A, PD 22 para 2.1, PD 37, PD 41A, PD 49C, PD 53B;
s 32A Senior Courts Act 1981, s 51 County Courts Act 1984, ss 11–12 Civil
Evidence Act 1968, ss 76, 98 and 141 Consumer Credit Act 1974, ss 4 and 9
Human Rights Act 1998, s 102 Digital Markets, Competition and Consumers Act
2024) are current to 14 December 2026, except as below. Points in the
text:

* [QA pd16-para4-3b] Para 4.3B(4) refers to "an expert not listed in
  paragraph (4)(a) to (d)". Para 4.3B(4) has no sub-paragraphs; the list of
  disciplines is in para 4.3B(1)(d)(i) to (iv) (`WhiplashReports`).
* [QA pd16-para4-3-terms] Paras 4.3A(1) and 4.3B(1) use "fixed cost medical
  report", while para 4.3A(2) defines "fixed costs medical report"; para
  4.3B(5) opens a quotation mark before "MedCo" and does not close it. Para
  4.3B(5) lists "fixed cost medical report" before "accredited medical
  expert" against "paragraph 1.2(1), (17), (19) and (38), respectively" of
  the RTA Small Claims Protocol. Para 1.2 of the protocol defines
  "accredited medical expert" at (1) and "fixed cost medical report" at
  (17), and r 35.4(3G)(b) gives "fixed cost medical report" as para 1.2(17),
  so the first two terms are paired with each other's paragraphs.
* [QA pd16-para6-4] Para 6.4(2) refers to "the matters in paragraph (3)".
  Para 6.4 has no sub-paragraph (3); the matters are those in para 6.3
  (`CreditHire`).
* [QA pd16-para12-1] Para 12.1 says that "Rule 37.3 and paragraph 2 of
  Practice Direction 37" contain information about a defence of tender. The
  defence of tender is r 37.2; r 37.3 is about payment out of court, and
  PD 37 para 2 is about applications relating to funds in court. Payment
  into court in support of a defence of tender is PD 37 para 1.1
  (`tenderReference`).
* [QA pd16-para13a-1] Para 13A.1 sets out its two requirements without
  letters or numbers (the first as a bullet point, the second as a separate
  paragraph), and has no closing full stop.
* [QA pd16-para14-1] Para 14.1(c)(i) reads "section 4 if that Act" for
  "section 4 of that Act".
* [QA pd16-para14-1-pd19a] The note after para 14.1 says that PD 19A
  provides for notice to be given and parties joined in the circumstances
  in (c), (d) and (f). Practice Direction 19A is headed "Derivative Claims"
  and its four paragraphs concern only derivative claims
  (`CPR/PD/PD19A.lean`). Notice to the Crown and joinder of the Crown in
  Human Rights Act cases are in r 19.5.
-/

namespace CPR
namespace PD16

open Date Part02 Part07 Part16

/-! ## Para 1.3: long statements of case -/

/-- Para 1.3: a statement of case of more than 25 pages, excluding
schedules, must begin with a short summary. -/
def summaryRequired (pagesExcludingSchedules : Nat) : Bool := decide (25 < pagesExcludingSchedules)

example : summaryRequired 25 = false ∧ summaryRequired 26 = true := by decide

/-! ## Paras 2.1–2.4: the claim form -/

/-- Paras 2.1–2.3: the addresses in a claim form. -/
structure Addresses where
  /-- 2.1: the claimant's residential or business address, with postcode
  (even if its address for service is its solicitor's). -/
  claimantAddress : Bool
  /-- 2.2: the defendant is an individual. -/
  defendantIndividual : Bool
  /-- 2.2: the claimant is able to give the defendant's address. -/
  claimantAbleToGive : Bool
  /-- 2.2: the defendant's residential or business address, with postcode. -/
  defendantAddress : Bool
  /-- 2.3: every party's full address, with postcode, is included. -/
  allFullAddresses : Bool
  /-- 2.3: the court has dispensed with the requirement. -/
  dispensed : Bool
  deriving DecidableEq, Repr

/-- Paras 2.1–2.2: the duties met ("must" in 2.1; "should, if able" in 2.2). -/
def Addresses.complies (a : Addresses) : Bool :=
  a.claimantAddress && (!(a.defendantIndividual && a.claimantAbleToGive) || a.defendantAddress)

/-- Para 2.3: the claim form is issued but retained by the court, and not
served, until full addresses are supplied or the requirement is dispensed
with. -/
def Addresses.retained (a : Addresses) : Bool := !a.allFullAddresses && !a.dispensed

/-- Para 2.4: kinds of party, for the full name in the title. -/
inductive PartyKind
  /-- (1) an individual. -/
  | individual
  /-- (2) an individual trading in another name. -/
  | soleTrader
  /-- (3)(a) partners sued in the firm name. -/
  | firm
  /-- (3)(b) partners sued as individuals. -/
  | partnersIndividually
  /-- (4) a company or LLP registered in England and Wales. -/
  | registeredEW
  /-- (5) any other company or corporation. -/
  | otherCorporation
  deriving DecidableEq, Repr

/-- The parts of a party's name the title must give. -/
inductive NamePart
  | fullName
  | title
  | tradingName
  | firmName
  /-- The words "(a Firm)". -/
  | aFirm
  | eachPartnerFullNameAndTitle
  | registeredName
  | suffix
  deriving DecidableEq, Repr

/-- Para 2.4: the parts required for each kind of party. -/
def requiredParts : PartyKind → List NamePart
  | .individual => [.fullName, .title]
  | .soleTrader => [.fullName, .title, .tradingName]
  | .firm => [.firmName, .aFirm]
  | .partnersIndividually => [.eachPartnerFullNameAndTitle]
  | .registeredEW => [.registeredName, .suffix]
  | .otherCorporation => [.fullName, .suffix]

/-- Para 2.4: the title gives every required part. -/
def nameComplete (k : PartyKind) (parts : List NamePart) : Bool :=
  (requiredParts k).all parts.contains

/-- Para 2.4(3)(a): a firm sued in its name needs the words "(a Firm)". -/
example : nameComplete .firm [.firmName] = false ∧ nameComplete .firm [.firmName, .aFirm] = true := by
  decide

/-! ## Paras 3.1–3.3: particulars of claim -/

/-- Para 3.3: the extra contents of particulars of claim served separately
from the claim form. -/
structure SeparateParticulars where
  /-- (1) the name of the court. -/
  courtName : Bool
  /-- (2) the claim number. -/
  claimNumber : Bool
  /-- (3) the title of the proceedings. -/
  title : Bool
  /-- (4) the claimant's address for service. -/
  addressForService : Bool
  /-- 3.2: verified by a statement of truth in the PD 22 para 2.1 form. -/
  verified : Bool
  deriving DecidableEq, Repr

def SeparateParticulars.complete (p : SeparateParticulars) : Bool :=
  p.courtName && p.claimNumber && p.title && p.addressForService && p.verified

/-- Para 3.2 restates r 22.1(1)(a): particulars of claim are a statement of
case and must be verified. -/
theorem particulars_verified (d : Part22.Document) (h : d.kind = .statementOfCase) :
    d.mustBeVerified = true := Part22.statementOfCase_must_be_verified d h

/-- Para 3.1: particulars served later must be served within the periods in
rr 7.4 and 7.5; this is `Part07.particularsInTime`. -/
abbrev para3_1InTime (cal : Calendar) (issued cfServed : Date) (p : Particulars) : Prop :=
  particularsInTime cal issued cfServed p

/-! ## Para 4: personal injury claims -/

/-- Paras 4.1–4.3: the contents of particulars of claim in a personal injury
claim. -/
structure PIParticulars where
  /-- 4.1(1) the claimant's date of birth. -/
  dateOfBirth : Bool
  /-- 4.1(2) brief details of the injuries. -/
  briefDetails : Bool
  /-- 4.2: a schedule of past and future expenses and losses is attached. -/
  schedule : Bool
  /-- 4.3: the claimant relies on evidence from a medical practitioner. -/
  reliesOnMedical : Bool
  /-- 4.3: a report from the medical practitioner is attached. -/
  reportAttached : Bool
  deriving DecidableEq, Repr

def PIParticulars.complete (p : PIParticulars) : Bool :=
  p.dateOfBirth && p.briefDetails && p.schedule && (!p.reliesOnMedical || p.reportAttached)

/-- The disciplines listed in paras 4.3A(1)(a)–(d) and 4.3B(1)(d)(i)–(iv). -/
inductive Discipline
  | orthopaedicSurgeon
  | accidentEmergency
  | generalPractitioner
  | physiotherapist
  /-- Any other discipline. -/
  | other
  deriving DecidableEq, Repr

def Discipline.listed : Discipline → Bool
  | .other => false
  | _ => true

/-- A medical report relied on. -/
structure Report where
  discipline : Discipline
  /-- A fixed cost medical report (paras 4.3A(1), 4.3B(1)).

  [QA pd16-para4-3-terms] Para 4.3A(2) defines "fixed costs medical
  report", but paras 4.3A(1) and 4.3B(1) use "fixed cost medical report". -/
  fixedCost : Bool
  /-- From an accredited medical expert selected via the MedCo Portal. -/
  medCo : Bool
  deriving DecidableEq, Repr

/-- Para 4.3A(1): in a soft tissue injury claim "the claimant may not
proceed unless the medical report is a fixed cost medical report". The
second sentence applies "Where the claimant files more than one medical
report": the first report obtained must then be a fixed cost medical report
from an accredited medical expert selected via the MedCo Portal, and any
further report from a listed discipline must also be fixed cost. The list is
in the order in which the reports were obtained.

Modelling choice: para 4.3A(1) states the MedCo selection only in that second
sentence, so a single report is tested for `fixedCost` alone. On the other
reading the only report is also "the first report obtained" and must come
from an expert selected via the MedCo Portal. -/
def softTissueOk : List Report → Bool
  | [] => false
  | [r] => r.fixedCost
  | r :: rs => r.fixedCost && r.medCo && rs.all (fun x => !x.discipline.listed || x.fixedCost)

/-- Para 4.3A(1): a single fixed cost medical report satisfies the first
sentence whether or not `medCo` is set; with a second report filed, the
first must also be from a MedCo-selected expert. -/
example : softTissueOk [⟨.generalPractitioner, true, false⟩] = true ∧
    softTissueOk [⟨.generalPractitioner, true, false⟩, ⟨.other, false, false⟩] = false := by
  decide

/-- Para 4.3A(1A): a further report from an unlisted discipline is not
subject to the fixed fee in r 45.62(2)(b); its use and cost must be
justified. -/
def outsideFixedFee (r : Report) : Bool := !r.discipline.listed

/-- Para 4.3B: a whiplash injury claim. -/
structure WhiplashReports where
  reports : List Report
  /-- (1)(c), (3): the claimant lives outside England and Wales. -/
  livesAbroad : Bool
  /-- (1)(c): a claimant living abroad chose to be examined in England or
  Wales. -/
  examinedHere : Bool
  /-- (2): a report on a more serious injury from the same occasion, by a
  doctor on the GMC Specialist Register, which evidences the whiplash
  injury, is used instead. -/
  seriousInjuryReport : Bool
  /-- (3): the first report is from a person recognised in their country as a
  medical expert with the required qualifications. -/
  foreignExpertRecognised : Bool
  deriving DecidableEq, Repr

/-- Para 4.3B(1)–(3): the claimant may proceed with the whiplash claim.

Modelling choice: [QA pd16-para4-3b] para 4.3B(4) refers to "paragraph
(4)(a) to (d)", which is read as the list in para 4.3B(1)(d)(i) to (iv).
Reports from other disciplines are allowed, at a justified cost. -/
def WhiplashReports.mayProceed (w : WhiplashReports) : Bool :=
  w.seriousInjuryReport ||
    (if w.livesAbroad && !w.examinedHere then w.foreignExpertRecognised
     else softTissueOk w.reports)

/-- Para 4.3B(1)(a): a claimant in England whose only report is not fixed
cost may not proceed with the whiplash claim. -/
example : WhiplashReports.mayProceed ⟨[⟨.generalPractitioner, false, true⟩], false, false, false, false⟩
    = false := by decide

/-- Para 4.3B(1)(d): a second report from a physiotherapist must be fixed
cost; one from a neurologist need not be. -/
example : softTissueOk [⟨.generalPractitioner, true, true⟩, ⟨.physiotherapist, false, false⟩] = false ∧
    softTissueOk [⟨.generalPractitioner, true, true⟩, ⟨.other, false, false⟩] = true := by decide

/-- Para 4.4: a provisional damages claim. -/
structure ProvisionalDamages where
  /-- (1) seeks provisional damages under s 32A Senior Courts Act 1981 or
  s 51 County Courts Act 1984. -/
  statesStatute : Bool
  /-- (2) there is a chance of a serious disease or serious deterioration. -/
  statesChance : Bool
  /-- (3) specifies the disease or type of deterioration. -/
  specifiesDisease : Bool
  deriving DecidableEq, Repr

def ProvisionalDamages.complete (p : ProvisionalDamages) : Bool :=
  p.statesStatute && p.statesChance && p.specifiesDisease

/-- r 16.4(1)(d) requires the statement and grounds; para 4.4 says what they
must contain. -/
def provisionalComplete (r16_4d : Bool) (p : ProvisionalDamages) : Bool := r16_4d && p.complete

/-! ## Para 5: fatal accident claims -/

/-- Para 5.1: the particulars of a fatal accident claim. -/
structure FatalAccident where
  /-- (1) brought under the Fatal Accidents Act 1976. -/
  underFAA : Bool
  /-- (2) the dependants on whose behalf it is made. -/
  dependants : Bool
  /-- (3) each dependant's date of birth. -/
  datesOfBirth : Bool
  /-- (4) details of the nature of the dependency claim. -/
  natureOfDependency : Bool
  deriving DecidableEq, Repr

def FatalAccident.complete (f : FatalAccident) : Bool :=
  f.underFAA && f.dependants && f.datesOfBirth && f.natureOfDependency

/-! ## Para 6: hire purchase and credit hire -/

/-- Para 6.1(1)–(14): the matters for a claim for delivery of goods under a
hire-purchase or conditional sale agreement. -/
def deliveryItems : List Nat := List.range' 1 14

/-- Para 6.2: the matters for a claim that is not for delivery, which are
items (1)–(6) of para 6.1 and five further matters. -/
def otherHPItems : List String :=
  ["6.1(1)", "6.1(2)", "6.1(3)", "6.1(4)", "6.1(5)", "6.1(6)", "goods let", "total price",
   "paid-up sum", "instalments due and unpaid", "other claims"]

/-- Para 6.1: a claim for delivery of goods, where the hirer is not a company
or other corporation. -/
structure HPDelivery where
  /-- The hirer is a company or other corporation (6.1 does not apply). -/
  hirerCorporate : Bool
  /-- The 6.1 items stated, by number. -/
  stated : List Nat
  deriving DecidableEq, Repr

def HPDelivery.complete (h : HPDelivery) : Bool :=
  h.hirerCorporate || deliveryItems.all h.stated.contains

/-- Para 6.1 has 14 items. -/
theorem fourteen_items : deliveryItems.length = 14 := rfl

/-- Para 6.2 asks for 11 matters, 6 of them taken from para 6.1. -/
theorem eleven_items : otherHPItems.length = 11 := rfl

/-- Para 6.3: a claim for the cost of hiring a replacement vehicle after a
road traffic accident. -/
structure CreditHire where
  /-- (1) the need for the vehicle at the relevant time (6.4(1): at the
  start and throughout the hire). -/
  need : Bool
  /-- (2) the period of hire, with start and end. -/
  period : Bool
  /-- (3) the rate of hire. -/
  rate : Bool
  /-- (4) the reasonableness of the period and rate. -/
  reasonableness : Bool
  /-- (5) the claim relates to credit hire. -/
  isCreditHire : Bool
  /-- (5) whether the claimant could afford to pay in advance, and if not
  why not ("impecuniosity"). -/
  impecuniosity : Bool
  /-- 6.4(2): the relevant facts are stated, not only the conclusions. -/
  factsStated : Bool
  deriving DecidableEq, Repr

/-- Paras 6.3–6.4.

Modelling choice: [QA pd16-para6-4] para 6.4(2) speaks of "the matters in
paragraph (3)"; it is read as the matters in para 6.3. -/
def CreditHire.complete (c : CreditHire) : Bool :=
  c.need && c.period && c.rate && c.reasonableness && (!c.isCreditHire || c.impecuniosity)
    && c.factsStated

/-- Para 6.3(5): impecuniosity need be pleaded only in a credit hire claim. -/
theorem impecuniosity_only_credit_hire :
    CreditHire.complete ⟨true, true, true, true, false, false, true⟩ = true ∧
      CreditHire.complete ⟨true, true, true, true, true, false, true⟩ = false := by decide

/-! ## Para 7: other matters in particulars of claim -/

/-- The basis of a contract claim (paras 7.3–7.5). -/
inductive AgreementBasis
  /-- 7.3: a written agreement, with copies of the contract documents
  attached or served and the general conditions of sale attached. -/
  | written (copiesAttached conditionsAttached : Bool)
  /-- 7.4: an oral agreement, with the words used, by whom, to whom, when and
  where. -/
  | oral (wordsAndCircumstances : Bool)
  /-- 7.5: an agreement made by conduct, with the conduct relied on, by whom,
  when and where. -/
  | conduct (conductSpecified : Bool)
  deriving DecidableEq, Repr

def AgreementBasis.complete : AgreementBasis → Bool
  | .written a b => a && b
  | .oral w => w
  | .conduct c => c

/-- Para 7.1: an injunction or declaration about land. -/
structure LandClaim where
  /-- (1) whether it relates to residential premises. -/
  residentialStated : Bool
  /-- (2) the land identified (with a plan where necessary). -/
  landIdentified : Bool
  deriving DecidableEq, Repr

def LandClaim.complete (l : LandClaim) : Bool := l.residentialStated && l.landIdentified

/-- Para 7.2: a claim to enforce a right to recover possession of goods must
contain a statement showing the value of the goods. -/
def goodsValueStatementRequired (recoveryOfGoods : Bool) : Bool := recoveryOfGoods

/-- Para 7.6: a High Court claim about a consumer credit agreement must state
that the action is not one to which s 141 Consumer Credit Act 1974 applies. -/
def s141StatementRequired (highCourt consumerCreditAgreement : Bool) : Bool :=
  highCourt && consumerCreditAgreement

/-! ## Para 8: matters to be set out specifically -/

/-- Para 8.1: reliance on a conviction (s 11 Civil Evidence Act 1968) or a
finding of adultery or paternity (s 12). -/
structure ConvictionReliance where
  /-- (a) the type of conviction, finding or adjudication and its date. -/
  typeAndDate : Bool
  /-- (b) the court or Court-Martial that made it. -/
  court : Bool
  /-- (c) the issue in the claim to which it relates. -/
  issue : Bool
  deriving DecidableEq, Repr

def ConvictionReliance.complete (c : ConvictionReliance) : Bool :=
  c.typeAndDate && c.court && c.issue

/-- Para 8.2: matters the claimant must set out specifically to rely on
them. -/
inductive SpecificMatter
  | fraud | illegality | misrepresentation | breachesOfTrust | noticeOrKnowledge
  | unsoundMindOrUndueInfluence | wilfulDefault | mitigationExpenditure
  deriving DecidableEq, Repr

/-- Para 8.2: the claimant may rely on such a matter only if it is set out
specifically. -/
def mayRelyOn (setOut : List SpecificMatter) (m : SpecificMatter) : Bool := setOut.contains m

/-! ## Para 9: general -/

/-- Para 9.1: a claim in a foreign currency. -/
structure ForeignCurrency where
  /-- (1) the claim is for payment in a specified foreign currency. -/
  currencyStated : Bool
  /-- (2) why it is for payment in that currency. -/
  why : Bool
  /-- (3) the sterling equivalent at the date of the claim. -/
  sterlingEquivalent : Bool
  /-- (4) the source of the exchange rate. -/
  rateSource : Bool
  deriving DecidableEq, Repr

def ForeignCurrency.complete (f : ForeignCurrency) : Bool :=
  f.currencyStated && f.why && f.sterlingEquivalent && f.rateSource

/-- Para 9.3: the words "clinical negligence" at the top of every statement
of case in a clinical negligence claim. -/
def headingWords (clinicalNegligence : Bool) : Option String :=
  if clinicalNegligence then some "clinical negligence" else none

/-! ## Paras 10–11: the defence -/

/-- Para 10.1: the defence is verified by a statement of truth (r 22.1(1)(a);
form in PD 22 para 2.1). -/
theorem defence_verified (d : Part22.Document) (h : d.kind = .statementOfCase) :
    d.mustBeVerified = true := Part22.statementOfCase_must_be_verified d h

/-- Para 11.1(1) and 11.2(1): the defendant's response to each matter. -/
inductive Stance
  | agrees
  | disputes
  | noKnowledge
  deriving DecidableEq, Repr

/-- Para 11.1: the defence where a medical report is attached to the
particulars. -/
structure MedicalResponse where
  /-- (1) the stance on the matters in the report, if stated. -/
  stance : Option Stance
  /-- (2) reasons for disputing. -/
  reasons : Bool
  /-- (3) the defendant has its own report. -/
  ownReport : Bool
  /-- (3) that report is attached. -/
  ownReportAttached : Bool
  deriving DecidableEq, Repr

def MedicalResponse.complete (m : MedicalResponse) : Bool :=
  m.stance.isSome && (m.stance != some .disputes || m.reasons)
    && (!m.ownReport || m.ownReportAttached)

/-- Para 11.2: a counter-schedule item. -/
structure CounterItem where
  stance : Stance
  /-- (2) alternative figures where appropriate. -/
  alternativeFigure : Bool
  deriving DecidableEq, Repr

/-- Para 11.3: the defendant must give details of the expiry of any
limitation period relied on. -/
def limitationDetailsRequired (reliesOnLimitation : Bool) : Bool := reliesOnLimitation

/-! ## Paras 12–14: other matters -/

/-- Para 12.1: where a defence of tender is described.

[QA pd16-para12-1] The text cites "Rule 37.3 and paragraph 2 of Practice
Direction 37"; the defence of tender is r 37.2, and payment into court in
support of it is PD 37 para 1.1. -/
def tenderReference : String × String := ("r 37.2", "PD 37 para 1.1")

/-- Para 13: where a party relies on a finding of the Competition and Markets
Authority, the statement of case says so and identifies the finding. -/
def para13Complies (relies statesAndIdentifies : Bool) : Bool := !relies || statesAndIdentifies

/-- Para 13A.1: reliance on a CMA breach decision (s 102(5) of the 2024 Act).

[QA pd16-para13a-1] The two requirements are printed without letters. -/
structure CMABreachDecision where
  /-- The statement of case says that the party relies on it. -/
  statesReliance : Bool
  /-- First requirement: identify the decision. -/
  identifies : Bool
  /-- Second requirement: indicate whether it is final (s 102(2)). -/
  statesWhetherFinal : Bool
  deriving DecidableEq, Repr

def CMABreachDecision.complete (c : CMABreachDecision) : Bool :=
  c.statesReliance && c.identifies && c.statesWhetherFinal

/-- Para 14.1: reliance on the Human Rights Act 1998. -/
structure HumanRights where
  /-- (a) details of the Convention right and the infringement. -/
  details : Bool
  /-- (b) the relief sought. -/
  relief : Bool
  /-- (c)(i) the relief includes a declaration of incompatibility under s 4.

  [QA pd16-para14-1] The text reads "section 4 if that Act". -/
  seeksDeclaration : Bool
  /-- (c)(ii) the relief includes damages for a judicial act (s 9(3)). -/
  seeksJudicialActDamages : Bool
  /-- (c) whether either is sought is stated. -/
  cStated : Bool
  /-- (d) the legislative provision and the alleged incompatibility. -/
  incompatibilityDetails : Bool
  /-- (e) the claim is founded on a finding of unlawfulness by another court
  or tribunal. -/
  foundedOnFinding : Bool
  findingDetails : Bool
  /-- (f) the claim is founded on a judicial act (s 9). -/
  foundedOnJudicialAct : Bool
  judicialActDetails : Bool
  deriving DecidableEq, Repr

def HumanRights.complete (h : HumanRights) : Bool :=
  h.details && h.relief && h.cStated && (!h.seeksDeclaration || h.incompatibilityDetails)
    && (!h.foundedOnFinding || h.findingDetails) && (!h.foundedOnJudicialAct || h.judicialActDetails)

/-- Para 14.1 note: PD 19A notice and joinder arise in the cases in (c), (d)
and (f). -/
def pd19ANoticeCase (h : HumanRights) : Bool :=
  h.seeksDeclaration || h.seeksJudicialActDamages || h.foundedOnJudicialAct

/-- Para 14.2: an amendment to add Human Rights Act matters is made as soon as
possible, unless the court orders otherwise (structural). -/
def amendAsSoonAsPossible (courtOrdersOtherwise : Bool) : Bool := !courtOrdersOtherwise

end PD16
end CPR
