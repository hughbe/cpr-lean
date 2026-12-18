import CPR.Part48.Main

/-!
# Practice Direction 48: Part 2 of the Legal Aid, Sentencing and Punishment of Offenders Act 2012 relating to civil litigation funding and costs

Supplements CPR Part 48.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part-48-part-2of-the-legal-aid,-sentencing-and-punishment-of-offenders-act-2012-relating-to-civil-litigation-funding-and-costs-transitional-provision-in-relation-to-pre-commencement-funding-arrangements/part-48-part-2of-the-legal-aid,-sentencing-and-punishment-of-offenders-act-2012-relating-to-civil-litigation-funding-and-costs-transitional-provision-in-relation-to-pre-commencement-funding-arrangements2>,
page "Updated: Monday, 30 January 2017", as served on 18 December 2026.
The justice.gov.uk rules index links to this page as "Practice Direction 48
– Part 2 of the Legal Aid, Sentencing and Punishment of Offenders Act 2012,
elating to civil litigation funding and costs: transitional provision and
exceptions". The page itself is headed "PART 48 – PART 2 OF THE LEGAL AID,
SENTENCING AND PUNISHMENT OF OFFENDERS ACT 2012 RELATING TO CIVIL LITIGATION
FUNDING AND COSTS: TRANSITIONAL PROVISION IN RELATION TO PRE-COMMENCEMENT
FUNDING ARRANGEMENTS" and prints rules 48.1 and 48.2, with footnotes to the
2012, 1986 and 1979 Acts. It prints no practice direction paragraphs. The
rules are read from legislation.gov.uk (SI 1998/3132, up to date to
14 Dec 2026) through `CPR/Part48/Main.lean`.

| Para | Subject | Status |
|------|---------|--------|
| 48.1 | The pre-1 April 2013 funding-arrangement provisions apply to pre-commencement funding arrangements | formalised in `CPR/Part48/Main.lean` (`Part48.regime`) |
| 48.2 | Definition of a pre-commencement funding arrangement and of the kinds of proceedings | formalised in `CPR/Part48/Main.lean` (`Part48.isPreCommencement`, `Part48.Proceedings.category`) |

Counts: 2 formalised, 0 partial, 0 structural, 0 omitted. Both are rule
text, which this file links to the Part 48 model rather than restating.

## Source check

* [QA pd48-page] The page linked from the rules index as "Practice
  Direction 48" is headed "PART 48" and prints the text of rules 48.1 and
  48.2. It contains no practice direction. Its URL is a sub-page of the
  Part 48 page (`pdPageIsRuleText`).

The text of rr 48.1 and 48.2 on this page reads as on legislation.gov.uk.
It includes the two slips in r 48.2(2)(c)(v) and (d) [QA r48-2-2-c-v-d],
which are recorded in `CPR/Part48/Main.lean`.
-/

namespace CPR
namespace PD48

open Date Part48

/-- What a page reached from the rules index prints. -/
inductive PageContent
  /-- Rule text of a Part. -/
  | ruleText
  /-- Paragraphs of a practice direction. -/
  | practiceDirection
  deriving DecidableEq, Repr

/-- [QA pd48-page] The page linked as "Practice Direction 48" prints the
rule text of rr 48.1 and 48.2. -/
def pdPageContent : PageContent := .ruleText

/-- The page linked as PD 48 prints no practice direction. -/
theorem pdPageIsRuleText : pdPageContent ≠ .practiceDirection := by decide

/-- The two provisions printed on the page, both rules of Part 48. -/
def printedProvisions : List String := ["48.1", "48.2"]

/-! ## Links to the Part 48 model

The page restates r 48.1(1): the old provisions apply to a
pre-commencement funding arrangement. `Part48.regime` is that rule. -/

/-- r 48.1(1): an arrangement is governed by the old rules exactly when it is
a pre-commencement funding arrangement under r 48.2. -/
theorem old_rules_iff (rd : RelevantDates) (p : Proceedings) (a : Arrangement) :
    regime rd p a = .pre2013Rules ↔ isPreCommencement rd p.category a = true := by
  unfold regime
  split <;> simp_all

/-- r 48.2(1)(a)(iii) and (b): a membership organisation arrangement can be
pre-commencement only in proceedings outside the three special kinds. -/
theorem membership_only_general (rd : RelevantDates) (p : Proceedings) (m : Date) (s : Bool)
    (h : p.category ≠ .general) :
    regime rd p (.membership m s) = .currentRules := by
  simp [regime, isPreCommencement, h]

/-! ## Dated examples, with the actual relevant dates (`laspoRelevantDates`) -/

/-- A trustee in bankruptcy's claim in England and Wales is
insolvency-related (r 48.2(2)(a)(i)(bb)). -/
def trusteeClaim : Proceedings := ⟨.trusteeInBankruptcy, true, .other⟩

example : trusteeClaim.category = .insolvencyRelated := by decide

/-- An after-the-event policy taken out by the trustee on Tuesday 5 April
2016 is pre-commencement; one taken out on Wednesday 6 April 2016 is not. -/
example : regime laspoRelevantDates trusteeClaim (.insurance (Date.ofYMD 2016 4 5)) =
    .pre2013Rules := by decide
example : regime laspoRelevantDates trusteeClaim (.insurance (Date.ofYMD 2016 4 6)) =
    .currentRules := by decide

/-- A company in administration is within r 48.2(2)(a)(iv) wherever the
proceedings are brought. -/
example : (Proceedings.mk .companyInAdministration false .other).category =
    .insolvencyRelated := by decide

/-- A membership organisation arrangement of 1 March 2013 in a misuse of
private information claim is never pre-commencement; in an ordinary claim
it is. -/
example : regime laspoRelevantDates ⟨.other, true, .misuseOfPrivateInformation⟩
    (.membership (Date.ofYMD 2013 3 1) true) = .currentRules := by decide
example : regime laspoRelevantDates ⟨.other, true, .other⟩
    (.membership (Date.ofYMD 2013 3 1) true) = .pre2013Rules := by decide

/-! ## Weekdays named above -/

example : (Date.ofYMD 2016 4 5).weekday = .tuesday ∧ (Date.ofYMD 2016 4 6).weekday = .wednesday := by decide

end PD48
end CPR
