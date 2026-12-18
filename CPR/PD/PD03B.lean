import CPR.Part03.Main
import CPR.Part25.Main

/-!
# Practice Direction 3B: Sanctions for Non-payment of Fees

Supplements CPR rr 3.7, 3.7A1 and 3.7AA.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part03/pd_part03b>,
page "Updated: Monday, 6 March 2017", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para | Subject                                                       | Status |
|------|---------------------------------------------------------------|--------|
| 1    | Who is sent notice of a strike-out under rr 3.7, 3.7A1, 3.7AA | formalised (linked to `Part03.FeeRule`) |
| 2    | The notice explains r 25.10; the defendant's notice of a reinstatement application | formalised (compared with r 25.10) |

Counts: 2 formalised, 0 partial, 0 structural, 0 omitted.

## Source check

The rules cited (rr 3.7, 3.7A1, 3.7AA, 23.4, 25.10) are current on
legislation.gov.uk to 14 December 2026. Part 25 was substituted on
6 April 2025 (S.I. 2025/106); the injunction provision that para 2 describes
is now r 25.10(2)–(3). Points in the text:

* [QA pd03b-para2] Para 2 says that r 25.10 provides for an interim
  injunction to cease 14 days after "the claim is struck out under rule
  3.7", and that it continues if the claimant applies to reinstate "before
  the interim injunction ceases to have effect". Rule 25.10(2) applies to
  any claim that is automatically struck out, including under r 3.7A1 (for
  which para 2 also requires the notice to explain r 25.10) and to
  counterclaims struck out under rr 3.7A and 3.7AA (the note to r 25.10 on
  rr 20.2–20.3). Rule 25.10(3) requires the application to be made "within
  14 days". The description is also narrower than the former r 25.11, which
  covered strike-out under r 3.7A1 from 6 March 2017 (S.I. 2017/95) and
  counterclaims from 1 October 2021 (S.I. 2021/855) (`r25_10Applies`,
  `describedScope`).

The practice direction applies to rr 3.7, 3.7A1 and 3.7AA. It says nothing
about notice of a strike-out under r 3.7A (counterclaim fees) or r 3.7B
(dishonoured cheque); those rules make their own provision.
-/

namespace CPR
namespace PD03B

open Date Part02 Calendar Part03

/-! ## Para 1: notice of the strike-out -/

/-- Para 1: the parties to whom the court sends notice that a claim or
counterclaim has been struck out under the rule. -/
def noticeTo : FeeRule → List Role
  | .r37 => [.defendant]
  | .r37A1 | .r37AA => [.claimant, .defendant]
  | _ => []

/-- Under r 3.7 only the defendant is sent notice; under r 3.7A1 the
claimant is too. -/
theorem r3_7_defendant_only : noticeTo .r37 = [.defendant] := rfl

theorem trial_fee_both : Role.claimant ∈ noticeTo .r37A1 ∧ Role.defendant ∈ noticeTo .r37A1 := by
  decide

/-- Para 1 deals only with rules under which a claim or counterclaim is
struck out, so wherever it requires notice, the document struck out is not a
defence. -/
theorem notice_only_for_claims (f : FeeRule) (h : noticeTo f ≠ []) :
    f.struckDocument ≠ .defence := by
  cases f with
  | r37B p => simp [noticeTo] at h
  | _ => simp [FeeRule.struckDocument]

/-! ## Para 2: interim injunctions -/

/-- Para 2: the notices that must explain the effect of r 25.10, which are
those sent under r 3.7 or r 3.7A1. -/
def explainsR25_10 : FeeRule → Bool
  | .r37 | .r37A1 => true
  | _ => false

/-- r 25.10(2) (with rr 20.2–20.3): an interim injunction granted to the
party whose claim or counterclaim is automatically struck out ceases 14 days
later unless the court orders otherwise or r 25.10(3) applies. Each fee rule
strikes out automatically; r 25.10(2) applies unless what is struck out is a
defence. -/
def r25_10Applies (f : FeeRule) : Bool := f.struckDocument != .defence

/-- [QA pd03b-para2] The scope that para 2 gives to r 25.10, which is a claim
struck out under r 3.7. -/
def describedScope (f : FeeRule) : Bool := f == .r37

/-- Every strike-out para 2 describes is within r 25.10(2). -/
theorem described_within_rule (f : FeeRule) (h : describedScope f = true) :
    r25_10Applies f = true := by
  cases f <;> simp_all [describedScope, r25_10Applies, FeeRule.struckDocument]

/-- [QA pd03b-para2] A claim struck out under r 3.7A1 for non-payment of the
trial fee is within r 25.10(2), and para 2 requires its notice to explain
r 25.10, but para 2's own account of r 25.10 does not cover it. -/
theorem trial_fee_outside_description :
    explainsR25_10 .r37A1 = true ∧ r25_10Applies .r37A1 = true
      ∧ describedScope .r37A1 = false := ⟨rfl, rfl, rfl⟩

/-- A counterclaim struck out under r 3.7AA is within r 25.10(2), but no
notice under para 2 explains it. -/
theorem counterclaim_unexplained :
    r25_10Applies .r37AA = true ∧ explainsR25_10 .r37AA = false := ⟨rfl, rfl⟩

/-- Para 2: the defendant is given notice of a reinstatement application in
the ordinary way under r 23.4 (service of the application notice on each
respondent). -/
def defendantNotifiedOfReinstatement (applicationMade : Bool) : Bool := applicationMade

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- A claim struck out under r 3.7 on Monday 1 March 2027, when the claimant
holds an interim injunction. -/
def struck (applied : Option Date) : Part25.StrikeOutFacts :=
  { cal := ew, struckOut := ymd 2027 3 1, reinstatementAppliedOn := applied,
    reinstatementHearing := ymd 2027 4 12, courtOrder := none }

/-- The injunction lasts to Monday 15 March and has ceased by 16 March. -/
example : (struck none).inForceOn (ymd 2027 3 15) = true := by decide
example : (struck none).inForceOn (ymd 2027 3 16) = false := by decide

/-- An application to reinstate on 15 March keeps it in force until the
hearing on 12 April 2027; one on 16 March does not. -/
example : (struck (some (ymd 2027 3 15))).inForceOn (ymd 2027 4 12) = true := by decide
example : (struck (some (ymd 2027 3 16))).inForceOn (ymd 2027 4 12) = false := by decide

end PD03B
end CPR
