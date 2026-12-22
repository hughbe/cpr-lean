import CPR.Part02.Time

/-!
# Practice Direction – Proceedings under Enactments relating to Equality

The practice direction has no number and supplements no CPR Part.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/proceedings_under_enactments_equality>,
page "Updated: Monday, 6 April 2020", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026), and
the Equality Acts 2006 and 2010 from legislation.gov.uk.

| Para    | Subject                                                     | Status |
|---------|-------------------------------------------------------------|--------|
| 1.1–1.3 | Scope; definitions; conduct before 1 October 2010           | formalised |
| 2.1–2.3 | Notice of commencement to the Commission; no sanction       | formalised |
| 3       | Assessors (r 35.15; s 114(7) of the 2010 Act)               | structural |
| 4.1–4.5 | Exclusion on national security grounds; special advocate    | formalised |
| 5.1–5.4 | Commission's expenses: notice within 14 days; payment out; assessment | formalised |

Counts: 4 formalised, 0 partial, 1 structural, 0 omitted.

r 2.8 applies to periods in practice directions (r 2.8(1)(b)), so the
14 days of para 5.2 is a period of more than 5 days in which every day
counts.

## Source check

Sections 114, 114(7) and 117 of the Equality Act 2010 and s 28 of the
Equality Act 2006 are as cited, and r 35.15 deals with assessors. Section
117 allows rules of court to confer the powers in para 4.1 (s 117(2)–(4)),
exercisable only where the court thinks it expedient in the interests of
national security (s 117(1), read on legislation.gov.uk to 17 December
2026), and lets the Attorney General appoint a person to represent the
interests of a claimant in proceedings to which an exclusion of the claimant
or of a representative relates (s 117(5)), as paras 4.2–4.3 provide. Points
in the text:

* [QA pdequality-para1-1] Para 1.1 applies the practice direction to
  "certain county court proceedings". Section 114(1) of the 2010 Act gives
  jurisdiction to "the county court"; there has been a single County Court
  since 22 April 2014.
* [QA pdequality-para1-3] Para 1.3 sends proceedings about conduct before
  1 October 2010 to "the Practice Direction on Proceedings Under Enactments
  Relating to Discrimination". justice.gov.uk does not publish a practice
  direction of that name (`governingPD`).
* [QA pdequality-para4-1] Under s 117(1) the powers of s 117(2)–(4) exist
  only if "rules of court" confer them. Para 4.1 of the practice direction
  confers them; no rule in the Civil Procedure Rules does, and none refers
  to the Equality Act 2010 (`mayExercise`).
* [QA pdequality-slips] Para 1.2(3), the last definition, ends with a
  semicolon; para 3 prints "section 114 (7)"; para 5.3(b) reads "costs
  payable by claimant to own solicitor".
-/

namespace CPR
namespace PDEquality

open Date Part02

/-! ## Para 1: scope -/

/-- Para 1.3: 1 October 2010. The practice direction applies to proceedings
about conduct on or after this day. -/
def equalityActDay : Date := Date.ofYMD 2010 10 1

/-- Which practice direction governs proceedings about conduct on a day. -/
inductive Governing
  /-- This practice direction. -/
  | equality
  /-- [QA pdequality-para1-3] "the Practice Direction on Proceedings Under
  Enactments Relating to Discrimination", not published on justice.gov.uk. -/
  | discrimination
  deriving DecidableEq, Repr

/-- Para 1.3. -/
def governingPD (conduct : Date) : Governing :=
  if conduct.num < equalityActDay.num then .discrimination else .equality

/-! ## Para 2: notice to the Commission -/

/-- Para 2.1: on commencing a claim under s 114 of the 2010 Act, the claimant
gives notice to the Commission for Equality and Human Rights and files a
copy. -/
structure NoticeOfCommencement where
  noticeGiven : Bool
  copyFiled : Bool
  deriving DecidableEq, Repr

def NoticeOfCommencement.complies (n : NoticeOfCommencement) : Bool :=
  n.noticeGiven && n.copyFiled

/-- Para 2.3: what may follow a failure under paras 2.1–2.2: an order or step,
but never a sanction (stay, dismissal, striking out) or a costs order
against the claimant. -/
inductive Response
  | orderOrStep
  | sanction
  | costsOrder
  deriving DecidableEq, Repr

def permitted : Response → Bool
  | .orderOrStep => true
  | _ => false

theorem no_strike_out_for_missing_notice : permitted .sanction = false := rfl

/-! ## Para 4: national security -/

/-- Para 4.1: the powers, each exercisable only where the court considers it
expedient in the interests of national security. -/
inductive Power
  /-- (a)(i) exclude the claimant. -/
  | excludeClaimant
  /-- (a)(ii) exclude the claimant's representative. -/
  | excludeRepresentative
  /-- (a)(iii) exclude an assessor. -/
  | excludeAssessor
  /-- (b) permit an excluded claimant or representative to make a statement
  first. -/
  | permitStatement
  /-- (c) keep all or part of the reasons secret. -/
  | secretReasons
  deriving DecidableEq, Repr

/-- Para 4.1: the power exists only in a claim under s 114 and only on the
national security ground.

[QA pdequality-para4-1] The definition takes para 4.1 as conferring the
power. Section 117(1) of the 2010 Act provides for "rules of court" to
confer it, and the only provision that does so is this paragraph of a
practice direction. -/
abbrev mayExercise (section114Claim nationalSecurity : Bool) (_ : Power) : Prop :=
  section114Claim = true ∧ nationalSecurity = true

/-- Para 4.3: the court informs the Attorney General, who may appoint a
special advocate, only where the claimant or the claimant's representative
has been excluded. -/
def attorneyGeneralInvolved (exclusions : List Power) : Bool :=
  exclusions.contains .excludeClaimant || exclusions.contains .excludeRepresentative

/-- Excluding only an assessor does not bring in the Attorney General or a
special advocate (para 4.3; s 117(5) of the 2010 Act). -/
theorem assessor_exclusion_alone : attorneyGeneralInvolved [.excludeAssessor] = false := rfl

/-! ## Para 5: the Commission's expenses -/

/-- Para 5.2: the Commission's notice of a claim for a charge for its
expenses, given to the court and the claimant. -/
abbrev expensesNoticeInTime (cal : Calendar) (determined notified : Date) : Prop :=
  withinDaysAfter cal 14 determined notified

/-- The 14 days count every day: notice may be given up to the 14th day after
determination. -/
theorem expensesNotice_iff (cal : Calendar) (d n : Date) :
    expensesNoticeInTime cal d n ↔ d.num ≤ n.num ∧ n.num ≤ d.num + 14 :=
  withinDaysAfter_long cal (by decide) d n

/-- Para 5.3(a): once notice is given to the court, money paid into court for
the claimant relating to costs and expenses is paid out only by order.
[QA pdequality-slips] Para 5.3(b), on assessment of the expenses, reads
"as if they were costs payable by claimant to own solicitor". -/
def paymentOutNeedsOrder (noticeGivenToCourt : Bool) : Bool := noticeGivenToCourt

/-- Para 5.4: how the expenses are assessed. -/
inductive Assessment
  | summary
  | detailed
  deriving DecidableEq, Repr

/-! ## Examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- Proceedings determined on Friday 10 December 2027: the Commission's
notice is in time on Friday 24 December 2027 but not on Monday 27 December. -/
example : expensesNoticeInTime ew (ymd 2027 12 10) (ymd 2027 12 24) := by decide
example : ¬ expensesNoticeInTime ew (ymd 2027 12 10) (ymd 2027 12 27) := by decide

/-- Conduct on 30 September 2010 falls under the earlier practice direction;
conduct on 1 October 2010 under this one. -/
example : governingPD (ymd 2010 9 30) = .discrimination := by decide
example : governingPD (ymd 2010 10 1) = .equality := by decide

end PDEquality
end CPR
