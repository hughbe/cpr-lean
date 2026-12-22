import CPR.Part07.Rest

/-!
# Practice Direction 7D: Claims for the Recovery of Taxes and Duties

Supplements CPR r 7.9 (as the page says).

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part07/pd_part07d>,
page "Updated: Tuesday, 2 July 2019", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

[QA pd07d-duplicate] justice.gov.uk also serves "Practice Direction 49D –
Claims for the Recovery of Taxes and Duties", which supplements Part 49 and
is listed under Part 49 (`Part49.SpecialistPD.pd49D`). The two pages have
the same headings and paragraphs. They differ in para 2.2, where this page
excepts "rules 26.2 and 26.2A" from the disapplication of Part 26 and PD 49D
excepts "rules 26.2 and 26.3", and in the lettering of para 1.1 and some
punctuation. Part 26 has had no r 26.2A since it was substituted on
1 October 2023 (S.I. 2023/572); transfer of County Court money claims, which
was r 26.2A, is r 26.3, and r 26.3(7)(c) refers to a claim that "falls
within Practice Direction 49D". PD 49D is therefore the current text, and
this page is the version from before Part 49 was substituted on 1 October
2022.

| Para    | Subject                                                     | Status |
|---------|-------------------------------------------------------------|--------|
| 1.1     | Claims by HM Revenue and Customs: the taxes and duties      | formalised |
| 1.2     | Claims by the Welsh Revenue Authority for a devolved tax    | formalised |
| 2.1     | Hearing fixed when a defence is filed                       | formalised |
| 2.2     | Part 26 disapplied except rr 26.2 and 26.2A                 | formalised (compared with the present Part 26 and PD 49D) |
| 3.1–3.2 | Disposal at the hearing; case management directions; allocation | formalised |

Counts: 5 formalised, 0 partial, 0 structural, 0 omitted.

## Source check

r 7.9 allows a practice direction to disapply or modify the Rules for a
type of claim (`Part07.FixedDatePD`). The statutory notes to para 3.1
(s 25A Commissioners for Revenue and Customs Act 2005; s 168 Tax Collection
and Management (Wales) Act 2016) describe evidence and are not modelled.
The only point in the text is the one above: [QA pd07d-duplicate], which
covers the reference to r 26.2A (`Part26Rule`, `excepted`).
-/

namespace CPR
namespace PD07D

open Date

/-! ## Para 1: scope -/

/-- Para 1.1(a)–(k): the taxes and duties for whose recovery HM Revenue and
Customs may claim under the practice direction. -/
inductive HMRCDebt
  /-- (a) Income Tax. -/
  | incomeTax
  /-- (b) Corporation Tax. -/
  | corporationTax
  /-- (c) Capital Gains Tax. -/
  | capitalGainsTax
  /-- (d) interest, penalties and surcharges on those taxes treated as tax
  by s 69 Taxes Management Act 1970. -/
  | s69Amounts
  /-- (e) National Insurance Contributions, with interest, penalties and
  surcharges. -/
  | nationalInsurance
  /-- (f) student loan repayments recoverable from an employer. -/
  | studentLoanRepayments
  /-- (g) value added tax, with interest and surcharges. -/
  | vat
  /-- (h) insurance premium tax, with interest and penalties. -/
  | insurancePremiumTax
  /-- (i) stamp duty land tax, with interest and penalties. -/
  | stampDutyLandTax
  /-- (j)(i)–(iii) landfill tax, aggregates levy, climate change levy. -/
  | environmentalTax
  /-- (k)(i)–(xiv) the listed duties of customs and excise. -/
  | customsAndExciseDuty
  deriving DecidableEq, Repr

/-- The claimant and the debt claimed. -/
inductive Claim
  /-- Para 1.1: a claim by HM Revenue and Customs. -/
  | hmrc (d : HMRCDebt)
  /-- Para 1.2: a claim by the Welsh Revenue Authority for a devolved tax
  (s 116A(4) Government of Wales Act 2006), with interest and penalties. -/
  | welshRevenueAuthorityDevolvedTax
  /-- Any other claim. -/
  | other
  deriving DecidableEq, Repr

/-- Paras 1.1–1.2: the practice direction applies. -/
def Claim.applies : Claim → Bool
  | .other => false
  | _ => true

/-- Every HMRC claim for a listed debt is within the practice direction. -/
theorem hmrc_applies (d : HMRCDebt) : (Claim.hmrc d).applies = true := rfl

/-! ## Para 2: procedure -/

/-- Para 2.1: the court fixes a hearing date if a defence is filed. -/
def hearingFixed (defenceFiled : Bool) : Bool := defenceFiled

/-- The rules of Part 26 named in para 2.2 of this page or of PD 49D. -/
inductive Part26Rule
  /-- r 26.2 (automatic transfer in the High Court). -/
  | r26_2
  /-- r 26.2A, as named by this page. Part 26 as substituted on 1 October
  2023 has no such rule. -/
  | r26_2A
  /-- r 26.3 (transfer of money claims within the County Court). -/
  | r26_3
  /-- Any other rule of Part 26. -/
  | other
  deriving DecidableEq, Repr

/-- Whether the rule exists in Part 26 as it stands on legislation.gov.uk
(rr 26.1–26.19). -/
def Part26Rule.exists : Part26Rule → Bool
  | .r26_2A => false
  | _ => true

/-- Para 2.2: the rules of Part 26 that still apply to a claim within the
practice direction. -/
def excepted : Part26Rule → Bool
  | .r26_2 | .r26_2A => true
  | _ => false

/-- PD 49D para 2.2: the rules excepted there. -/
def exceptedPD49D : Part26Rule → Bool
  | .r26_2 | .r26_3 => true
  | _ => false

/-- [QA pd07d-duplicate] Read literally, this page disapplies r 26.3, so a
County Court money claim within it would not be sent on to a hearing centre
under r 26.3; PD 49D keeps r 26.3. The two pages part company on r 26.3. -/
theorem pages_differ_on_r26_3 : excepted .r26_3 = false ∧ exceptedPD49D .r26_3 = true :=
  ⟨rfl, rfl⟩

/-- The only rule that this page excepts and PD 49D does not is one that no
longer exists. -/
theorem only_difference_is_missing_rule (r : Part26Rule)
    (h : excepted r = true) (h' : exceptedPD49D r = false) : r.exists = false := by
  cases r <;> simp_all [excepted, exceptedPD49D, Part26Rule.exists]

/-- r 7.9: what this practice direction does under r 7.9. It does not give a
fixed date on issue or prescribe a claim form; it modifies the Rules. -/
def underR7_9 : Part07.FixedDatePD := ⟨false, false, true⟩

/-- r 7.9(a): no fixed date may be given on issue under this practice
direction. The hearing date of para 2.1 is fixed after a defence. -/
theorem no_fixed_date_on_issue (w : Bool) : ¬ Part07.mayGiveFixedDate underR7_9 w := by
  simp [Part07.mayGiveFixedDate, underR7_9]

/-! ## Para 3: at the hearing -/

/-- Paras 3.1–3.2: the outcome of the hearing. -/
inductive Outcome
  /-- Para 3.1: the court disposes of the claim. -/
  | disposed
  /-- Para 3.2: exceptionally, case management directions, with or without
  allocation. -/
  | directions (allocated : Bool)
  deriving DecidableEq, Repr

/-- Para 3.2: directions may include allocation only if the defendant has
filed a defence. -/
def Outcome.permitted (defenceFiled : Bool) : Outcome → Bool
  | .disposed => true
  | .directions allocated => !allocated || defenceFiled

/-- Without a defence the case cannot be allocated at the hearing. -/
theorem no_allocation_without_defence :
    (Outcome.directions true).permitted false = false := rfl

/-! ## Examples -/

/-- Where HM Revenue and Customs claims unpaid VAT and the claim is defended,
a hearing is fixed, and the court may allocate the case if it does not
dispose of it. -/
example : (Claim.hmrc .vat).applies = true ∧ hearingFixed true = true
    ∧ (Outcome.directions true).permitted true = true := ⟨rfl, rfl, rfl⟩

/-- A claim for land transaction tax by the Welsh Revenue Authority is
within para 1.2. -/
example : Claim.welshRevenueAuthorityDevolvedTax.applies = true := rfl

end PD07D
end CPR
