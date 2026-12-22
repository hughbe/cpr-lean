import CPR.Part49.Main
import CPR.Basic.Date

/-!
# Practice Direction 49D: Claims for the recovery of taxes and duties

Supplements CPR Part 49.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part49/practice-direction-49d-claims-for-the-recovery-of-taxes-and-duties>,
page "Updated: Sunday, 1 October 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para    | Subject                                                     | Status |
|---------|-------------------------------------------------------------|--------|
| 1.1     | Claims by HM Revenue and Customs for listed taxes and duties | formalised (`Tax`, `Claim.inScope`) |
| 1.2     | Claims by the Welsh Revenue Authority for devolved taxes    | formalised |
| 2.1     | Hearing fixed if a defence is filed                         | formalised (`hearingFixed`) |
| 2.2     | Part 26 disapplied except rr 26.2 and 26.3                  | formalised (`part26RuleApplies`) |
| 3.1–3.2 | Disposal at the hearing; case management directions        | formalised (`hearingOutcome`) |

Counts: 5 formalised, 0 partial, 0 structural, 0 omitted.

The notes after para 3.1 summarise s 25A(1)–(2) of the Commissioners for
Revenue and Customs Act 2005 and s 168(1) of the Tax Collection and
Management (Wales) Act 2016 (certificates of non-payment as evidence); they
are recorded in `certificateIsEvidence`.

## Source check

Rules 26.2 and 26.3, which para 2.2 keeps, are the two transfer rules of
Part 26 as substituted from 1 October 2023 (automatic transfer in the High
Court, and transfer of money claims within the County Court; see
`CPR/Part26/Main.lean`). Points in the text:

* [QA pd49d-para1-1-lettering] The sub-paragraphs of para 1.1 run (a), (b),
  (c), (d), (g), (f), (g): National Insurance contributions are lettered
  "(g)" where "(e)" is meant, so the list has two items (g)
  (`printedLetter`, `printed_letters_duplicate`).
* [QA pd49d-para1-1-alcohol] Para 1.1(k) lists beer duty, cider and perry
  duty, spirits duty and wine and made-wine duty. From 1 August 2023 those
  duties were replaced by alcohol duty under Part 2 of the Finance (No. 2)
  Act 2023. Alcohol duty is not in the list, so a claim for it is outside
  the practice direction (`alcohol_duty_outside`).
* [QA pd49d-para1-1-f] Para 1.1(f) refers to repayments recoverable from an
  employer "under Part IV of the Education (Student Loans) (Repayment)
  Regulations 2000 (S.I. 2000/944)". Regulation 2(1) of the Education
  (Student Loans) (Repayment) Regulations 2009 (S.I. 2009/470) revoked the
  2000 Regulations on 6 April 2009. Deduction by employers is in Part 4 of
  the 2009 Regulations, and recovery from the employer in reg 57
  (`Tax.studentLoanRepayments`).
* [QA pd49d-para1-2] Para 1.2 prints "the Welsh revenue Authority", with a
  lower-case "r". The note after para 3.1 prints "Welsh Revenue Authority"
  (`Claimant.welshRevenueAuthority`).
-/

namespace CPR
namespace PD49D

open Date

/-- The practice direction in the Part 49 list (r 49.1). -/
def pd : Part49.SpecialistPD := .pd49D

/-! ## Para 1: scope -/

/-- Para 1.1: the taxes and duties for whose recovery HM Revenue and Customs
claims, with interest, penalties and surcharges where the paragraph says so. -/
inductive Tax
  | incomeTax            -- (a)
  | corporationTax       -- (b)
  | capitalGainsTax      -- (c)
  /-- (d) interest, penalties and surcharges treated as tax by s 69 of the
  Taxes Management Act 1970. -/
  | tma1970s69Charges
  /-- (e), printed "(g)": National Insurance contributions. -/
  | nationalInsurance
  /-- (f) student loan repayments recoverable from an employer. -/
  | studentLoanRepayments
  | vat                  -- (g)
  | insurancePremiumTax  -- (h)
  | stampDutyLandTax     -- (i)
  | landfillTax          -- (j)(i)
  | aggregatesLevy       -- (j)(ii)
  | climateChangeLevy    -- (j)(iii)
  | amusementMachineLicenceDuty -- (k)(i)
  | airPassengerDuty     -- (k)(ii)
  | beerDuty             -- (k)(iii)
  | bingoDuty            -- (k)(iv)
  | ciderAndPerryDuty    -- (k)(v)
  | exciseAndSpiritsDuty -- (k)(vi)
  | exciseWineDuty       -- (k)(vii)
  | gamingDuty           -- (k)(viii)
  | generalBettingDuty   -- (k)(ix)
  | lotteryDuty          -- (k)(x)
  | redsDuty             -- (k)(xi)
  | roadFuelDuty         -- (k)(xii)
  | tobaccoDuty          -- (k)(xiii)
  | wineAndMadeWineDuty  -- (k)(xiv)
  /-- A tax or duty not in the list (for example alcohol duty under the
  Finance (No. 2) Act 2023). -/
  | other (name : String)
  deriving DecidableEq, Repr

/-- Para 1.1: the tax or duty is in the list. -/
def Tax.listed : Tax → Bool
  | .other _ => false
  | _ => true

/-- Who brings the claim. -/
inductive Claimant
  /-- Para 1.1: HM Revenue and Customs. -/
  | hmrc
  /-- Para 1.2: the Welsh Revenue Authority. -/
  | welshRevenueAuthority
  | other
  deriving DecidableEq, Repr

/-- A claim for the recovery of a tax or duty. -/
structure Claim where
  claimant : Claimant
  /-- For an HMRC claim, the tax or duty. -/
  tax : Tax
  /-- For a Welsh Revenue Authority claim: the tax is a devolved tax within
  s 116A(4) of the Government of Wales Act 2006 (with interest and
  penalties). -/
  devolvedWelshTax : Bool
  deriving DecidableEq, Repr

/-- Paras 1.1–1.2: the practice direction applies. -/
def Claim.inScope (c : Claim) : Bool :=
  match c.claimant with
  | .hmrc => c.tax.listed
  | .welshRevenueAuthority => c.devolvedWelshTax
  | .other => false

/-- [QA pd49d-para1-1-alcohol] A claim by HM Revenue and Customs for alcohol
duty, which since 1 August 2023 has replaced the beer, cider, spirits and
wine duties in para 1.1(k), is outside the practice direction. -/
theorem alcohol_duty_outside (d : Bool) :
    Claim.inScope ⟨.hmrc, .other "alcohol duty", d⟩ = false := rfl

/-- A claim for beer duty is within it. -/
example : Claim.inScope ⟨.hmrc, .beerDuty, false⟩ = true := rfl

/-- Land transaction tax is a devolved tax (s 116L of the Government of Wales
Act 2006), so a Welsh Revenue Authority claim for it is within para 1.2. -/
example : Claim.inScope ⟨.welshRevenueAuthority, .other "land transaction tax", true⟩ = true := rfl

/-- The date from which alcohol duty replaced the duties on beer, cider and
perry, spirits, and wine and made-wine. -/
def alcoholDutyFrom : Date := ofYMD 2023 8 1

/-- The lettering of the first seven sub-paragraphs of para 1.1 as printed.

[QA pd49d-para1-1-lettering] The fifth item, National Insurance
contributions, is lettered "(g)" where "(e)" is meant. -/
def printedLetter : Tax → Option Char
  | .incomeTax => some 'a'
  | .corporationTax => some 'b'
  | .capitalGainsTax => some 'c'
  | .tma1970s69Charges => some 'd'
  | .nationalInsurance => some 'g'
  | .studentLoanRepayments => some 'f'
  | .vat => some 'g'
  | _ => none

/-- Two items of para 1.1 are lettered "(g)", and none "(e)". -/
theorem printed_letters_duplicate :
    printedLetter .nationalInsurance = printedLetter .vat ∧
    ([Tax.incomeTax, .corporationTax, .capitalGainsTax, .tma1970s69Charges,
      .nationalInsurance, .studentLoanRepayments, .vat].map printedLetter).all
      (· != some 'e') = true := by decide

/-! ## Para 2: procedure -/

/-- Para 2.1: the court fixes a hearing date if a defence is filed. -/
def hearingFixed (defenceFiled : Bool) : Bool := defenceFiled

/-- Para 2.2: the rules of Part 26 (as substituted from 1 October 2023,
rr 26.1–26.19) that apply to a claim within the practice direction: only
r 26.2 (automatic transfer in the High Court) and r 26.3 (transfer of money
claims within the County Court). -/
def part26RuleApplies (rule : Nat) : Bool := rule == 2 || rule == 3

/-- Allocation under r 26.7 is not among the Part 26 rules that apply. -/
theorem no_r26_7 : part26RuleApplies 7 = false := rfl

/-! ## Para 3: at the hearing -/

/-- Para 3: what the court does on the hearing date. -/
inductive HearingOutcome
  /-- 3.1: the claim is disposed of. -/
  | disposed
  /-- 3.2: case management directions, including allocation where a defence
  has been filed. -/
  | directionsWithAllocation
  /-- 3.2: case management directions without allocation. -/
  | directions
  deriving DecidableEq, Repr

/-- Para 3.2: allocation is possible only where the defendant has filed a
defence ("exceptionally", where the claim is not disposed of). -/
def hearingOutcome (disposedOf defenceFiled : Bool) : HearingOutcome :=
  if disposedOf then .disposed
  else if defenceFiled then .directionsWithAllocation else .directions

/-- The notes after para 3.1: a certificate of non-payment by an officer of
Revenue and Customs (s 25A CRCA 2005) or by the Welsh Revenue Authority
(s 168(1) TCMA 2016) is sufficient evidence that the sum is unpaid. The
Welsh provision adds "unless the contrary is proved". -/
def certificateIsEvidence (c : Claimant) (certificateGiven : Bool) : Bool :=
  certificateGiven && c != .other

/-- Without a defence the court cannot allocate at the hearing. -/
theorem no_defence_no_allocation (d : Bool) :
    hearingOutcome d false ≠ .directionsWithAllocation := by
  cases d <;> simp [hearingOutcome]

end PD49D
end CPR
