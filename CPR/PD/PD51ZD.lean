import CPR.Part44.Orders
import CPR.Part36.Consequences
import CPR.Part51.Main

/-!
# Practice Direction 51ZD: Pilot scheme for capping costs in patent cases in the Shorter Trial Scheme

Supplements CPR Part 51 (a pilot scheme under r 51.2), with Part 36,
Part 44 and the Shorter Trial Scheme in Practice Direction 57AB.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/practice-direction-51zd-pilot-scheme-for-capping-costs-in-patent-cases-in-the-shorter-trial-scheme>,
page "Updated: Thursday, 14 December 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to
(rr 36.13, 36.17, 44.12, 51.2) are read from legislation.gov.uk (SI
1998/3132, up to date to 14 Dec 2026) through the Part 36, 44 and 51 files.

| Para      | Subject                                                     | Status |
|-----------|-------------------------------------------------------------|--------|
| 1.1       | Purpose of the pilot                                        | structural |
| 1.2       | The Pilot Period; which claims; cases continuing after it   | formalised |
| 1.3–1.4   | Relation to the STS rules; precedence                       | structural |
| 1.5–1.6   | Caps of £500,000 and £250,000, applied after set-off        | formalised (linked to r 44.12(1)(a)) |
| 1.7–1.8   | Sums recoverable in addition; VAT                           | formalised |
| 1.9       | Apportionment where costs are for part of the proceedings   | formalised (the apportioned cap never exceeds the cap) |
| 1.10–1.14 | Part 36 offers: acceptance, r 36.17(3), r 36.17(4) (125%)   | formalised |
| 1.15      | Certificate of contested validity: 125% of the liability cap | formalised |

Counts: 6 formalised, 0 partial, 2 structural, 0 omitted.

## Source check

The rules cited are current on legislation.gov.uk to 14 December 2026; r 44.12
is the set-off rule, r 36.13 deals with costs on acceptance and r 36.17(3)
and (4) with costs where an offer is not accepted. Points in the text:

* [QA pd51zd-para1-2] Para 1.2 says "The Pilot will last for three years,
  starting on 1 January 2024 and finishing on 6April 2028". Three years from
  1 January 2024 ends on 31 December 2026; 6 April 2028 is four years and
  about three months after the start. A patent claim issued in the Shorter
  Trial Scheme on 1 March 2027 is within the pilot on the dates and outside
  it on the length (`period_readings_differ`). "6April" also lacks a space.
-/

namespace CPR
namespace PD51ZD

open Date

abbrev ymd := Date.ofYMD

/-! ## Para 1.2: the Pilot Period -/

/-- Para 1.2: the Pilot Period as dated. -/
def pilotPeriod : Part51.Period := ⟨ymd 2024 1 1, ymd 2028 4 6⟩

/-- Para 1.2: a period of three years from 1 January 2024 (to 31 December
2026). -/
def threeYearPeriod : Part51.Period := ⟨ymd 2024 1 1, (ymd 2024 1 1).addMonths 36 - 1⟩

example : threeYearPeriod.finish = ymd 2026 12 31 := by decide

/-- [QA pd51zd-para1-2] A claim issued on 1 March 2027 is in the dated
period but not in a three-year one. -/
theorem period_readings_differ :
    pilotPeriod.contains (ymd 2027 3 1) ∧ ¬ threeYearPeriod.contains (ymd 2027 3 1) := by
  decide

/-- Para 1.2: a claim is in the pilot if issued in the STS in the Patents
Court during the Pilot Period. Modelling choice: the dated period is used.
A claim within the pilot stays within it after the period ends. -/
abbrev inPilot (sts patentsCourt : Bool) (issued : Date) : Prop :=
  sts = true ∧ patentsCourt = true ∧ pilotPeriod.contains issued

/-- The courts for r 51.2(b). -/
inductive Court
  | patentsCourtSTS
  | other
  deriving DecidableEq, Repr

/-- The provisions the pilot touches. -/
inductive Provision
  | stsCosts | r36_13 | r36_17 | other
  deriving DecidableEq, Repr

/-- The pilot as a `Part51.TemporaryPD`; the date it was made is a parameter. -/
def pilot (made : Date) : Part51.TemporaryPD Court Provision where
  ground := .pilot
  purpose := ⟨true, false⟩
  made := made
  periods := [pilotPeriod]
  courts := fun c => c == .patentsCourtSTS
  provides := fun
    | .other => .unchanged
    | _ => .modified

/-! ## Paras 1.5–1.9: the caps -/

/-- Para 1.5: the two phases. -/
inductive Phase
  /-- (1) final determination of liability. -/
  | liability
  /-- (2) inquiry as to damages or account of profits. -/
  | inquiry
  deriving DecidableEq, Repr

/-- Para 1.5: the caps, in pounds. -/
def cap : Phase → Nat
  | .liability => 500000
  | .inquiry => 250000

/-- Para 1.6 with r 44.12(1)(a): the net costs after set-off (pounds), then
capped. Where the set-off leaves the party owing, it recovers nothing. -/
def netCapped (ph : Phase) (entitled liable : Nat) : Nat :=
  match Part44.setOff entitled liable with
  | .receives n => min n (cap ph)
  | .pays _ => 0

/-- The cap is applied to the balance, not to the gross figure. -/
example : netCapped .liability 600000 150000 = 450000 := by decide
example : netCapped .liability 700000 0 = 500000 := by decide

theorem netCapped_le (ph : Phase) (e l : Nat) : netCapped ph e l ≤ cap ph := by
  unfold netCapped
  split
  · exact Nat.min_le_right _ _
  · exact Nat.zero_le _

/-- Paras 1.7–1.8: sums recoverable in addition to the capped costs
(pounds). -/
structure Extras where
  /-- 1.7(1) court fees. -/
  courtFees : Nat
  /-- 1.7(2) enforcement costs. -/
  enforcement : Nat
  /-- 1.7(3) wasted costs. -/
  wastedCosts : Nat
  /-- 1.7(4) additional costs for the paying party's unreasonable behaviour. -/
  unreasonableBehaviour : Nat
  /-- 1.8 VAT. -/
  vat : Nat
  deriving DecidableEq, Repr

def Extras.sum (e : Extras) : Nat :=
  e.courtFees + e.enforcement + e.wastedCosts + e.unreasonableBehaviour + e.vat

/-- Para 1.9: the apportioned cap where a party is entitled to costs of part
of the proceedings, given the court's assessment of that part as a share
`part` out of `whole`. Modelling choice: the apportionment is a share of the
cap, rounded down. -/
def apportionedCap (ph : Phase) (part whole : Nat) : Nat :=
  if whole = 0 then cap ph else cap ph * min part whole / whole

theorem apportionedCap_le (ph : Phase) (p w : Nat) : apportionedCap ph p w ≤ cap ph := by
  unfold apportionedCap
  split
  · exact Nat.le_refl _
  · rename_i hw
    have : cap ph * min p w ≤ cap ph * w := Nat.mul_le_mul_left _ (Nat.min_le_right _ _)
    exact Nat.le_trans (Nat.div_le_div_right this) (by rw [Nat.mul_div_cancel _ (by omega)]; exact Nat.le_refl _)

/-! ## Paras 1.10–1.15: Part 36 offers and certificates of contested validity -/

/-- The costs order made. -/
inductive Outcome
  /-- An ordinary costs order. -/
  | ordinary
  /-- Para 1.11: acceptance of a Part 36 offer (r 36.13). -/
  | acceptance
  /-- Para 1.13: an order under r 36.17(3). -/
  | r36_17_3
  /-- Para 1.14: an order under r 36.17(4). -/
  | r36_17_4
  /-- Para 1.15: a certificate of contested validity (Patents Act 1977
  s 65). -/
  | contestedValidity
  deriving DecidableEq, Repr

/-- Paras 1.5, 1.11, 1.13–1.15: the cap on costs (pounds), before the
additional sums of paras 1.7–1.8. -/
def capFor (ph : Phase) : Outcome → Nat
  | .r36_17_4 => cap ph * 125 / 100
  | .contestedValidity => cap .liability * 125 / 100
  | _ => cap ph

/-- Para 1.14: £625,000 on liability and £312,500 on an inquiry. -/
example : capFor .liability .r36_17_4 = 625000 ∧ capFor .inquiry .r36_17_4 = 312500 := by decide

/-- Para 1.15: the certificate raises the cap to £625,000, by reference to the
liability cap. -/
example : capFor .liability .contestedValidity = 625000 := by decide

/-- The raised caps are never below the ordinary cap. -/
theorem capFor_ge (ph : Phase) (o : Outcome) : cap ph ≤ capFor ph o := by
  cases ph <;> cases o <;> decide

/-- The total a party may be ordered to pay: costs within the cap plus the
paras 1.7–1.8 sums. -/
def totalPayable (ph : Phase) (o : Outcome) (costs : Nat) (e : Extras) : Nat :=
  min costs (capFor ph o) + e.sum

theorem total_le (ph : Phase) (o : Outcome) (c : Nat) (e : Extras) :
    totalPayable ph o c e ≤ capFor ph o + e.sum := by
  unfold totalPayable; exact Nat.add_le_add_right (Nat.min_le_right _ _) _

/-- r 36.17(4)(d): the additional amount is not costs, so para 1.14 does not
cap it. On damages of £400,000 a claimant who beats its own offer recovers
up to £625,000 costs and an additional £40,000 (pence below). -/
example : Part36.additionalAmount 40000000 = 4000000 := by decide

end PD51ZD
end CPR
