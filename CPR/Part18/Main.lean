import CPR.Part02.Time

/-!
# CPR Part 18: further information

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/18>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part18>
(page "Updated: Sunday, 1 October 2023").

| Rule | Subject | Status |
|---|---|---|
| r 18.1(1) | Order to clarify / give additional information | formalised (when the power exists) |
| r 18.1(2) | Subject to any rule of law to the contrary | formalised (as a bar) |
| r 18.1(3) | Response to be filed and served within the time specified | formalised |
| r 18.2 | Restriction on collateral use of information | formalised (power and effect of a direction) |

The bracketed notes to r 18.1 (Part 22 statement of truth; Part 53 sources
of information) are cross-references, not rules of this Part. The
first is modelled as an extra, separate check (`Response.verified`); the
second is treated as one instance of a "rule of law to the contrary".

## Source check

The definitive text is
<https://www.legislation.gov.uk/uksi/1998/3132/part/18> (up to date with all
changes in force on or before 14 December 2026; latest amendment shown
1 October 2023, S.I. 2023/788). The only outstanding changes listed are the
insertion of rr 77.1A(c) and 77.2A by S.I. 2026/97, which do not touch
Part 18. **No differences of substance**: the rule text is word-for-word the
same as on justice.gov.uk.

[QA r18-1-note-part53] The second note to r 18.1 on both sites reads "(Part
53 (defamation) restricts requirements for providing further information
about sources of information in defamation claims)". The note was inserted by
S.I. 2000/221, r 8, from 28 February 2000. Part 53 was substituted by
S.I. 2019/1118 from 1 October 2019 and is now headed "Media and
Communications Claims"; its r 53.6 is not confined to defamation claims. See
`Matter.ruleOfLawToContrary`; r 53.6 is modelled in `CPR/Part53/Main.lean`.
-/

namespace CPR
namespace Part18

open Date Part02

/-! ## r 18.1(1)–(2): the power to order further information -/

/-- r 18.1(1)(a)–(b): the two kinds of order. -/
inductive Request where
  /-- (a) clarify the matter. -/
  | clarify
  /-- (b) give additional information in relation to the matter. -/
  | additionalInformation
  deriving DecidableEq, Repr

/-- The facts about the matter on which an order is sought. -/
structure Matter where
  /-- r 18.1(1)(a): the matter is "in dispute in the proceedings". -/
  inDispute : Bool
  /-- Whether the matter is contained or referred to in a statement of case.
  r 18.1(1) says this makes no difference. -/
  inStatementOfCase : Bool
  /-- r 18.1(2): some rule of law to the contrary (privilege, public interest
  immunity, the r 53.6 restriction on further information about the identity
  of the defendant's sources, ...) prevents the order.
  [QA r18-1-note-part53] The note to r 18.1 describes Part 53 as
  "(defamation)" and the restriction as one "in defamation claims". -/
  ruleOfLawToContrary : Bool
  deriving DecidableEq, Repr

/-- r 18.1(1)–(2): the court has power to order a party to clarify, or give
additional information about, the matter. The power exists "at any time",
so no date enters into it.

Modelling choice: the words "any such matter" in r 18.1(1)(b) are read as
referring back to "any matter which is in dispute", so both limbs require the
matter to be in dispute. -/
abbrev courtMayOrder (m : Matter) (_r : Request) : Prop :=
  m.inDispute = true ∧ m.ruleOfLawToContrary = false

/-- r 18.1(1): it does not matter whether the matter is in a statement of
case. -/
theorem statementOfCase_irrelevant (m : Matter) (r : Request) (b : Bool) :
    courtMayOrder { m with inStatementOfCase := b } r ↔ courtMayOrder m r :=
  Iff.rfl

/-- No order can be made about a matter that is not in dispute. -/
theorem no_order_if_not_in_dispute (m : Matter) (r : Request)
    (h : m.inDispute = false) : ¬ courtMayOrder m r := by
  rintro ⟨h', -⟩; simp_all

/-- r 18.1(2): a rule of law to the contrary always prevails. -/
theorem rule_of_law_prevails (m : Matter) (r : Request)
    (h : m.ruleOfLawToContrary = true) : ¬ courtMayOrder m r := by
  rintro ⟨-, h'⟩; simp_all

/-- Both kinds of order are available on exactly the same conditions. -/
theorem clarify_iff_additional (m : Matter) :
    courtMayOrder m .clarify ↔ courtMayOrder m .additionalInformation :=
  Iff.rfl

/-! ## r 18.1(3): the response -/

/-- An order under r 18.1(1), with the time specified by the court for the
response, expressed as a last day. -/
structure Order where
  request : Request
  /-- The last day for filing and serving the response (r 18.1(3)). -/
  deadline : Date
  deriving Repr

/-- What the party against whom the order is made has done. -/
structure Response where
  /-- r 18.1(3)(a): when (if ever) the response was filed. -/
  filedOn : Option Date
  /-- r 18.1(3)(b): when (if ever) it was served on every other party. -/
  servedOnAllOn : Option Date
  /-- Part 22 (noted under r 18.1): verified by a statement of truth. -/
  verified : Bool
  deriving Repr

/-- Done on or before day `t`. -/
def doneBy (o : Option Date) (t : Date) : Bool := o.any (·.num ≤ t.num)

/-- r 18.1(3): the response has been both filed and served on the other
parties within the time specified by the court. -/
abbrev complies (o : Order) (resp : Response) : Prop :=
  doneBy resp.filedOn o.deadline = true ∧ doneBy resp.servedOnAllOn o.deadline = true

/-- r 18.1(3) together with the Part 22 requirement noted under it. -/
abbrev compliesAndVerified (o : Order) (resp : Response) : Prop :=
  complies o resp ∧ resp.verified = true

/-- Filing alone is not compliance: the response must also be served. -/
theorem filing_alone_insufficient (o : Order) (resp : Response)
    (h : resp.servedOnAllOn = none) : ¬ complies o resp := by
  rintro ⟨-, h'⟩; simp [h, doneBy] at h'

/-- Late service is not compliance, even if the response was filed in
time. -/
theorem late_service_not_compliance (o : Order) (resp : Response) (s : Date)
    (hs : resp.servedOnAllOn = some s) (hlate : o.deadline.num < s.num) :
    ¬ complies o resp := by
  rintro ⟨-, h'⟩
  simp [hs, doneBy] at h'; omega

/-- If the court specifies the time as "within `n` days after" the order
(n > 5), compliance means filing and serving by the day `n` days after the
order. -/
theorem complies_days_after (cal : Calendar) (n : Nat) (hn : 5 < n)
    (made f s : Date) (hf : withinDaysAfter cal n made f)
    (hs : withinDaysAfter cal n made s) (req : Request) (v : Bool) :
    complies ⟨req, made + n⟩ ⟨some f, some s, v⟩ := by
  rw [withinDaysAfter_long cal hn] at hf hs
  simp only [complies, doneBy, Option.any_some, decide_eq_true_eq]
  exact ⟨hf.2, hs.2⟩

/-! ## r 18.2: restriction on collateral use -/

/-- How the information came to be provided by one party to another. -/
inductive Source where
  /-- Given voluntarily. -/
  | voluntary
  /-- Given following an order under r 18.1. -/
  | underOrder
  deriving DecidableEq, Repr

/-- The purpose for which a receiving party wishes to use the information. -/
inductive Purpose where
  /-- The proceedings in which the information was given. -/
  | theseProceedings
  /-- Any other purpose. -/
  | other
  deriving DecidableEq, Repr

/-- r 18.2: the court may direct a use restriction for information provided
by a party to another party, however it was given. -/
abbrev courtMayRestrict (_s : Source) (providedByPartyToParty : Bool) : Prop :=
  providedByPartyToParty = true

/-- r 18.2: whether a use is permitted, given whether a direction has been
made. Without a direction, Part 18 itself imposes no restriction.

Modelling choice: Part 18 does not itself impose the implied undertaking
that applies to disclosed documents (r 31.22); absent a r 18.2 direction the
model says nothing restricts use under this Part. -/
def usePermitted (directionMade : Bool) : Purpose → Bool
  | .theseProceedings => true
  | .other => !directionMade

/-- The power under r 18.2 exists whether the information was volunteered or
ordered. -/
theorem restrict_voluntary_or_ordered (s : Source) :
    courtMayRestrict s true := rfl

/-- Use for the proceedings themselves is always permitted. -/
theorem use_in_proceedings_always (d : Bool) :
    usePermitted d .theseProceedings = true := rfl

/-- Once a r 18.2 direction is made, use for any other purpose is barred. -/
theorem direction_bars_other_use :
    usePermitted true .other = false := rfl

/-! ## Examples -/

/-- An order made on Monday 6 January 2025 gives 14 days. A response filed on
17 January and served on 20 January complies; service on 21 January is too
late. -/
example : complies ⟨.clarify, Date.ofYMD 2025 1 20⟩
    ⟨some (Date.ofYMD 2025 1 17), some (Date.ofYMD 2025 1 20), true⟩ := by decide
example : ¬ complies ⟨.clarify, Date.ofYMD 2025 1 20⟩
    ⟨some (Date.ofYMD 2025 1 17), some (Date.ofYMD 2025 1 21), true⟩ := by decide
example : Date.ofYMD 2025 1 6 + 14 = Date.ofYMD 2025 1 20 := by decide

example : courtMayOrder ⟨true, false, false⟩ .additionalInformation := by decide
example : ¬ courtMayOrder ⟨true, true, true⟩ .clarify := by decide

end Part18
end CPR
