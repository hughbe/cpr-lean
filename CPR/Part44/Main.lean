import CPR.Part02.Time

/-!
# CPR Part 44: General rules about costs

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/44>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part-44-general-rules-about-costs>
(page footer "Updated: Sunday, 1 October 2023"; the text served on
14 December 2026 nevertheless already contains later amendments: the ADR limb
of r 44.2(5)(e) and the SLAPP provisions of r 44.2(9)–(10)). The old URL
`.../rules/part44` now returns "Page not found".

This file covers rr 44.1–44.8. Rules 44.9–44.12 and Section III (r 44.18)
are in `CPR/Part44/Orders.lean`; Section II (qualified one-way costs
shifting, rr 44.13–44.17) is in `CPR/Part44/QOCS.lean`. `Orders.lean`
reaches the other two files through `CPR.Part36.Acceptance` and `CPR.Part38.Main`.

| Rule | Subject | Status |
|---|---|---|
| r 44.1 | Interpretation and application | structural: costs officers, paying/receiving party, scope list (2), CFA (3) |
| r 44.2 | Court's discretion; general rule; factors; SLAPP | formalised: when the general rule applies (3), the general-rule order, the SLAPP bar (9)–(10), payment on account (8), the (7) precondition; factors (4)–(5) and order forms (6) structural |
| r 44.3 | Basis of assessment | formalised: standard and indemnity bases as computable allowances with doubt resolution (2)(b), (3); the unreasonable-costs bar (1); default basis (4); 1 April 2013 cut-off (7); proportionality factors (5) structural; (6) structural |
| r 44.4 | Factors in deciding amount | structural |
| r 44.5 | Contractual costs | formalised: when the presumption applies and its effect on an item |
| r 44.6 | Procedure for assessing costs | formalised: which procedures are available; (2) substitute judge |
| r 44.7 | Time for complying | formalised: 14 days from the order, certificate or other date; dated examples |
| r 44.8 | Duty to notify the party | formalised: when the duty arises; 7-day limit |
| r 44.9 | Deemed costs orders | (`Orders.lean`) formalised: the list of rights, (2) pre-action Part 36 exclusion, basis/Part 27/45 proviso, (3) pro bono, (4) interest start; links to `Part03.FeeRule`, `Part36.Case.acceptanceCosts` (r 36.13) and `Part38.CostsCase` |
| r 44.10 | Order silent as to costs | (`Orders.lean`) formalised: (1)–(2) effect, (4) appeal, (5) transfer; (3) structural |
| r 44.11 | Misconduct | (`Orders.lean`) formalised: when the power arises, what may be ordered, 7-day notice |
| r 44.12 | Set-off | (`Orders.lean`) formalised: the computed balance (net position preserved) |
| r 44.13 | QOCS scope | in `QOCS.lean` |
| r 44.14 | QOCS effect | in `QOCS.lean` |
| r 44.15 | QOCS exceptions without permission | in `QOCS.lean` |
| r 44.16 | QOCS exceptions with permission | in `QOCS.lean` |
| r 44.17 | QOCS transitional provision | in `QOCS.lean` |
| r 44.18 | Costs where a damages-based agreement | (`Orders.lean`) formalised: (1) DBA irrelevant to the order; (2) indemnity-principle cap |

Counts over the whole Part (all three files, 18 rules): 16 formalised
(rr 44.2, 44.3, 44.5–44.18; rr 44.13–44.17 in `QOCS.lean`), 0 partial,
2 structural (rr 44.1, 44.4), 0 omitted. Discretionary factor lists inside
formalised rules (r 44.2(4)–(6), r 44.3(5)–(6), r 44.10(3)) are structural,
as the table says.

Money is in **pence** (`Nat`) throughout.

Facts that other Parts decide are inputs in this file: whether an offer is
one to which Part 36 costs consequences apply (r 44.2(4)(c)), whether the
costs are fixed costs under Part 45 (r 44.6), and the date of a Part 47
costs certificate (r 44.7(1)(b)). `CPR/Part46/Main.lean` imports this file
for the bases of assessment (`Basis`, r 44.3).

## Source check

The legislation.gov.uk text
<https://www.legislation.gov.uk/uksi/1998/3132/part/44> is "up to date with
all changes known to be in force on or before 14 December 2026"; its
outstanding-changes box lists only S.I. 2026/97 r 7(3)(c), (4), inserting
rr 77.1A(c) and 77.2A, which do not touch Part 44. The justice.gov.uk text
served on 14 December 2026 contains every amendment shown on
legislation.gov.uk, despite its 2023 footer, so there are no differences of
substance between the two. The recent amendments, all modelled, are:

* r 44.1(1) "summary assessment" ("decided"; "or where rule 44.6(2)
  applies") and r 44.6(1)(b), (2), (3): S.I. 2025/893 r 7, in force
  1 October 2025 (no transitional provision);
* r 44.2(5)(e) (ADR) and the r 44.9(1) Part 27/Part 45 proviso:
  S.I. 2024/839 r 10, in force 1 October 2024;
* r 44.2(9)–(10) (SLAPP claims): S.I. 2025/106 r 9, in force 18 June 2025
  (the day s 194 of the Economic Crime and Corporate Transparency Act 2023
  came fully into force: S.I. 2025/106 r 1(2), S.I. 2025/718 reg 2(a));
* r 44.1(1) "fixed costs": S.I. 2023/572 r 14, 1 October 2023;
* r 44.14 (QOCS): S.I. 2023/105 r 24, 6 April 2023, but only for
  proceedings issued on or after that date (r 1(3) of that instrument).
  `QOCS.lean` models this transitional provision.

Cosmetic justice.gov.uk differences [QA b3-part44]: the footer date is
older than the content; the page uses single quotation marks and runs
footnote numbers into Act years ("County Courts Act 198410", "Solicitors Act
19744"); r 44.3(5)(d) ends with "," where legislation.gov.uk has ";";
r 44.2(5)(e) is printed "(e)whether" without a space; and r 44.12(1)(b)
has no closing full stop.

## Points in the official text

* [QA r44-1-1-authorised-court-officer] legislation.gov.uk numbers the
  heads of "authorised court officer" in r 44.1(1) (i), (ii), (iii),
  (iiia), (v): "(iiia) the High Court; or (v) the Costs Office,". In
  S.I. 2013/262 as made the Costs Office head is "(iv)", and no instrument
  renumbers it; justice.gov.uk prints "(iv)".
* [QA r44-1-1-aco-iii] Head (iii) reads "the the Family Court;": S.I.
  2014/407 r 18(a) substitutes "the Family Court;" for "Principal Registry
  of the Family Division; or", leaving the earlier "the" in place.
  justice.gov.uk prints "(iii) the Family Court;".

Neither point affects the model (`CostsOfficer`).

* [QA r44-3-7] r 44.3(7) ends "rule 44.4.(2)(a) as it was in force
  immediately before 1st April 2013 will apply instead", with a full stop
  after "44.4". S.I. 2013/515 r 5 as made has the same full stop, and
  justice.gov.uk prints it too (see `proportionalityApplies`).
-/

namespace CPR
namespace Part44

open Date Part02

/-! ## r 44.1: interpretation and application -/

/-- r 44.1(1) "costs officer". -/
inductive CostsOfficer
  /-- A taxing master of the Senior Courts. -/
  | costsJudge
  | districtJudge
  /-- An officer of the County Court, a district registry, the Family Court,
  the High Court or the Costs Office authorised by the Lord Chancellor to
  assess costs (r 44.1(1) "authorised court officer", heads (i)–(iii),
  (iiia) and the Costs Office head).

  [QA r44-1-1-aco-iii] Head (iii) is printed "the the Family Court;", the
  article doubled by S.I. 2014/407 r 18(a) as made.
  [QA r44-1-1-authorised-court-officer] legislation.gov.uk numbers the
  Costs Office head "(v)", leaving no "(iv)"; the text as made has "(iv)".
  Neither point changes which officers are included. -/
  | authorisedCourtOfficer
  deriving DecidableEq, Repr

/-- The two parties to a costs liability (r 44.1(1)): the "paying party" is
liable to pay costs, the "receiving party" is entitled to be paid them. -/
inductive CostsRole | paying | receiving
  deriving DecidableEq, Repr

/-- The kinds of costs that r 44.1(2) says Parts 44–47 "include" (a
non-exhaustive list), besides ordinary costs between the parties. -/
inductive CostsKind
  | betweenParties
  /-- r 44.1(2)(a)(i). -/
  | arbitration
  /-- r 44.1(2)(a)(ii). -/
  | tribunal
  /-- r 44.1(2)(a)(iii): costs payable by a client to their legal
  representative. -/
  | solicitorClient
  /-- r 44.1(2)(b): costs payable by one party to another under a contract. -/
  | contractual
  deriving DecidableEq, Repr

/-- r 44.1(2): Parts 44–47 reach the listed kinds of costs. Paragraph (a)
kinds must be costs the court may assess; paragraph (b) contractual costs
need an order for their assessment. -/
abbrev CostsKind.withinParts44to47 (k : CostsKind) (courtMayAssess assessmentOrdered : Bool) :
    Prop :=
  match k with
  | .betweenParties => True
  | .arbitration | .tribunal | .solicitorClient => courtMayAssess = true
  | .contractual => assessmentOrdered = true

/-- r 44.1(3): a conditional fee agreement (client pays only out of sums
recovered) does not stop costs being recoverable under Parts 44–47. In the
model, recoverability does not depend on the CFA. -/
def recoverableUnderParts44to47 (otherwiseRecoverable : Bool) (_underCFA : Bool) : Bool :=
  otherwiseRecoverable

theorem cfa_irrelevant (r : Bool) : recoverableUnderParts44to47 r true = recoverableUnderParts44to47 r false :=
  rfl

/-! ## r 44.2: the court's discretion as to costs -/

/-- A party for the purposes of r 44.2 (rr 20.2–20.3 extend "claimant" and
"defendant" to additional claims). -/
inductive Side | claimant | defendant
  deriving DecidableEq, Repr

def Side.other : Side → Side
  | .claimant => .defendant
  | .defendant => .claimant

/-- An order that one party pay another's costs. -/
structure Award where
  payer : Side
  payee : Side
  deriving DecidableEq, Repr

/-- r 44.2(1): the three matters within the court's discretion. -/
structure DiscretionMatters where
  /-- (a) whether costs are payable by one party to another. -/
  whetherPayable : Bool
  /-- (b) the amount, in pence. -/
  amount : Nat
  /-- (c) when they are to be paid. -/
  when : Option Date
  deriving DecidableEq, Repr

/-- The facts about the proceedings that bear on the general rule. -/
structure Proceedings where
  /-- r 44.2(3)(a): Court of Appeal proceedings on an application or appeal
  connected with proceedings in the Family Division. -/
  caFamilyDivision : Bool
  /-- r 44.2(3)(b): Court of Appeal proceedings from a decision in probate
  or family proceedings. -/
  caFromProbateOrFamily : Bool
  /-- r 44.2(9)–(10): the claim is a SLAPP claim within s 195 of the
  Economic Crime and Corporate Transparency Act 2023. -/
  slapp : Bool
  /-- r 44.2(9): in the court's view, the defendant's misconduct in
  relation to the claim justifies an order that the defendant pay the
  claimant's costs. -/
  defendantMisconductJustifies : Bool
  deriving DecidableEq, Repr

/-- r 44.2(2)–(3): the general rule applies except in the listed Court of
Appeal proceedings. -/
abbrev Proceedings.generalRuleApplies (p : Proceedings) : Prop :=
  p.caFamilyDivision = false ∧ p.caFromProbateOrFamily = false

/-- r 44.2(2)(a): the general-rule order, given who succeeded. -/
def generalRuleOrder (successful : Side) : Award := ⟨successful.other, successful⟩

/-- When the court has power to order `a.payer` to pay `a.payee`'s costs.
r 44.2(9)–(10) were inserted by S.I. 2025/106 r 9, in force 18 June 2025
(legislation.gov.uk). r 44.2(1)–(2)(b) leave the choice open ("the court may
make a different order"). The only restriction in Part 44 Section I is
r 44.2(9): in a SLAPP claim, the court may make no order that the defendant
pay the claimant's costs unless the defendant's misconduct justifies it. -/
abbrev Proceedings.mayOrder (p : Proceedings) (a : Award) : Prop :=
  a.payer ≠ a.payee ∧
    ¬ (p.slapp = true ∧ a.payer = .defendant ∧ a.payee = .claimant ∧
        p.defendantMisconductJustifies = false)

/-- **r 44.2(2)(b)**: outside SLAPP claims, the general-rule order is always
open to the court. -/
theorem generalRuleOrder_available (p : Proceedings) (s : Side) (h : p.slapp = false) :
    p.mayOrder (generalRuleOrder s) := by
  cases s <;> simp [Proceedings.mayOrder, generalRuleOrder, Side.other, h]

/-- **r 44.2(9)**: in a SLAPP claim, even a wholly successful claimant cannot
get the general-rule order unless the defendant's misconduct justifies it. -/
theorem slapp_displaces_general_rule (p : Proceedings) (hs : p.slapp = true)
    (hm : p.defendantMisconductJustifies = false) :
    ¬ p.mayOrder (generalRuleOrder .claimant) := by
  simp [Proceedings.mayOrder, generalRuleOrder, Side.other, hs, hm]

/-- r 44.2(9) restricts only orders against the defendant: a successful
SLAPP defendant may still have the claimant ordered to pay. -/
theorem slapp_defendant_may_recover (p : Proceedings) :
    p.mayOrder (generalRuleOrder .defendant) := by
  simp [Proceedings.mayOrder, generalRuleOrder, Side.other]

/-- r 44.2(4)–(5): the circumstances the court will have regard to (all the
circumstances, including these). Structural: the rule lists the factors and
says nothing of their weight. -/
structure Circumstances where
  /-- (4)(a), (5)(a): conduct before as well as during the proceedings, in
  particular compliance with the Practice Direction – Pre-Action Conduct or
  a relevant pre-action protocol. -/
  preActionCompliance : Bool
  /-- (5)(b): whether it was reasonable to raise, pursue or contest a
  particular allegation or issue. -/
  reasonableToRaiseIssues : Bool
  /-- (5)(c): the manner in which a party pursued or defended its case. -/
  mannerOfConduct : Bool
  /-- (5)(d): whether a successful claimant exaggerated its claim. -/
  claimantExaggerated : Bool
  /-- (5)(e): failure to comply with an order for ADR, or unreasonable
  failure to engage in ADR. -/
  adrFailure : Bool
  /-- (4)(b): success on part of its case though not wholly successful. -/
  partialSuccess : Bool
  /-- (4)(c): an admissible offer to settle drawn to the court's attention,
  which is not one to which Part 36 costs consequences apply. -/
  nonPart36Offer : Bool
  deriving DecidableEq, Repr

/-- r 44.2(6): forms of order the court may make (a non-exhaustive list). -/
inductive OrderForm
  /-- (a) a proportion (per cent) of another party's costs. -/
  | proportion (percent : Nat)
  /-- (b) a stated amount (pence). -/
  | statedAmount (pence : Nat)
  /-- (c) costs from or until a certain date only. -/
  | fromOrUntil (d : Date)
  /-- (d) costs incurred before proceedings began. -/
  | preAction
  /-- (e) costs of particular steps. -/
  | particularSteps
  /-- (f) costs relating only to a distinct part of the proceedings. -/
  | distinctPart
  /-- (g) interest on costs from or until a date, including before
  judgment. -/
  | interest (d : Date)
  deriving DecidableEq, Repr

/-- r 44.2(7): before making a (6)(f) "distinct part" order, the court must
consider whether a (6)(a) proportion or (6)(c) date order is practicable
instead. Other forms need no such consideration. -/
abbrev mayMakeForm (f : OrderForm) (consideredProportionOrDateOrder : Bool) : Prop :=
  f = .distinctPart → consideredProportionOrDateOrder = true

/-- r 44.2(8): when costs are ordered subject to detailed assessment the court
will order a reasonable sum on account unless there is good reason not to. -/
abbrev mustOrderPaymentOnAccount (detailedAssessmentOrdered goodReasonNotTo : Bool) : Prop :=
  detailedAssessmentOrdered = true ∧ goodReasonNotTo = false

/-! ## r 44.3: basis of assessment -/

/-- The two bases (r 44.3(1)). -/
inductive Basis | standard | indemnity
  deriving DecidableEq, Repr

/-- What the costs order says about the basis. -/
inductive OrderedBasis
  | unspecified
  | standard
  | indemnity
  /-- Some basis other than standard or indemnity. -/
  | other
  deriving DecidableEq, Repr

/-- r 44.3(4): an order silent as to basis, or naming some other basis, is
assessed on the standard basis. -/
def OrderedBasis.effective : OrderedBasis → Basis
  | .indemnity => .indemnity
  | _ => .standard

/-- **r 44.3(4)**: costs are assessed on the indemnity basis only if the
order says so. -/
theorem OrderedBasis.indemnity_only_if_ordered (b : OrderedBasis) :
    b.effective = .indemnity ↔ b = .indemnity := by
  cases b <;> simp [OrderedBasis.effective]

/-- The court's view on a yes/no question after hearing argument: it may be
satisfied either way or left in doubt. -/
inductive Finding | yes | doubtful | no
  deriving DecidableEq, Repr

/-- A doubt resolved in favour of the paying party: only a clear "yes"
counts. -/
def Finding.forPaying : Finding → Bool
  | .yes => true
  | _ => false

/-- A doubt resolved in favour of the receiving party: only a clear "no"
counts against. -/
def Finding.forReceiving : Finding → Bool
  | .no => false
  | _ => true

theorem Finding.forPaying_le (f : Finding) : f.forPaying = true → f.forReceiving = true := by
  cases f <;> simp [Finding.forPaying, Finding.forReceiving]

/-- 1 April 2013: r 44.3(7) cut-off for the proportionality test. -/
def jacksonDate : Date := Date.ofYMD 2013 4 1

/-- One item in a bill, with the court's view of it.

Modelling choice: the court's view of the *amount* of an item is a band:
amounts up to `reasonableUpTo` are clearly reasonable, amounts in the next
`reasonableDoubt` pence leave the court in doubt, and anything above is
clearly unreasonable. Likewise for proportionality. Doubt resolution
(r 44.3(2)(b), (3)) then picks the bottom or top of the band. -/
structure Item where
  /-- The sum claimed (pence). -/
  claimed : Nat
  /-- Date the work was done (r 44.3(7)(b)). -/
  workDoneOn : Date
  /-- Was the item reasonably incurred? -/
  reasonablyIncurred : Finding
  /-- Was the item proportionately incurred? (standard basis only) -/
  proportionatelyIncurred : Finding
  reasonableUpTo : Nat
  reasonableDoubt : Nat
  proportionateUpTo : Nat
  proportionateDoubt : Nat
  deriving DecidableEq, Repr

/-- The bill as a whole. -/
structure Bill where
  /-- Date the case was commenced (r 44.3(7)(a)). -/
  commencedOn : Date
  items : List Item
  /-- r 44.3(2)(a), standard basis: the court's figure for the total
  proportionate to the matters in issue (for work subject to the
  proportionality test), if it makes a global reduction. Costs which are
  disproportionate in amount may be reduced "even if they were reasonably or
  necessarily incurred".

  Modelling choice: the global proportionality check is applied after the
  item-by-item assessment, to the total of the items subject to the
  proportionality test, and any doubt is already resolved in the paying
  party's favour in the figure the court chooses. -/
  globalProportionate : Option Nat
  deriving DecidableEq, Repr

/-- r 44.3(7): the proportionality test of r 44.3(2)(a) and (5) applies only
if the case was commenced, and the work done, on or after 1 April 2013.

[QA r44-3-7] The rule cites the earlier provision as "rule 44.4.(2)(a)",
with a surplus full stop; the reference is to r 44.4(2)(a) as in force
immediately before 1 April 2013.

Modelling choice: for earlier cases or work, the old r 44.4(2)(a) (as in
force before 1 April 2013) applies. That rule is not modelled, so for such
cases or work the model applies no proportionality test. -/
def proportionalityApplies (commencedOn workDoneOn : Date) : Bool :=
  decide (jacksonDate ≤ commencedOn) && decide (jacksonDate ≤ workDoneOn)

/-- r 44.3(1)–(2): the amount allowed for one item on the standard basis.
The item must be reasonably and (where the test applies) proportionately
incurred, with doubts resolved for the paying party; the amount is capped by
what is clearly reasonable and (where the test applies) clearly
proportionate. -/
def Item.standard (i : Item) (prop : Bool) : Nat :=
  if i.reasonablyIncurred.forPaying && (!prop || i.proportionatelyIncurred.forPaying) then
    min i.claimed (min i.reasonableUpTo (if prop then i.proportionateUpTo else i.reasonableUpTo))
  else 0

/-- r 44.3(1), (3): the amount allowed on the indemnity basis. Costs clearly
unreasonably incurred are disallowed; doubts go to the receiving party, so
the amount is capped only by what is clearly unreasonable. Proportionality
plays no part. -/
def Item.indemnity (i : Item) : Nat :=
  if i.reasonablyIncurred.forReceiving then min i.claimed (i.reasonableUpTo + i.reasonableDoubt)
  else 0

/-- Sum of a list of amounts. -/
def sum (l : List Nat) : Nat := l.foldr (· + ·) 0

theorem sum_cons (a : Nat) (l : List Nat) : sum (a :: l) = a + sum l := rfl

theorem sum_map_le {α : Type} (f g : α → Nat) (h : ∀ x, f x ≤ g x) :
    ∀ l : List α, sum (l.map f) ≤ sum (l.map g)
  | [] => Nat.le_refl _
  | x :: xs => by
    simp only [List.map_cons, sum_cons]
    have := h x
    have := sum_map_le f g h xs
    omega

/-- Item-by-item standard-basis total. -/
def Bill.standardItems (b : Bill) : Nat :=
  sum (b.items.map fun i => i.standard (proportionalityApplies b.commencedOn i.workDoneOn))

/-- The part of the item-by-item total subject to the proportionality test. -/
def Bill.proportionalityPart (b : Bill) : Nat :=
  sum ((b.items.filter fun i => proportionalityApplies b.commencedOn i.workDoneOn).map
    fun i => i.standard true)

/-- The global reduction for disproportion (r 44.3(2)(a)). -/
def Bill.globalReduction (b : Bill) : Nat :=
  match b.globalProportionate with
  | some g => b.proportionalityPart - g
  | none => 0

/-- **The standard basis** (r 44.3(2)). -/
def Bill.standard (b : Bill) : Nat := b.standardItems - b.globalReduction

/-- **The indemnity basis** (r 44.3(3)). -/
def Bill.indemnity (b : Bill) : Nat := sum (b.items.map Item.indemnity)

/-- The amount allowed on a given basis. -/
def Bill.assess (b : Bill) : Basis → Nat
  | .standard => b.standard
  | .indemnity => b.indemnity

/-- On a single item, the standard basis never allows more than the
indemnity basis. -/
theorem Item.standard_le_indemnity (i : Item) (prop : Bool) : i.standard prop ≤ i.indemnity := by
  unfold Item.standard Item.indemnity
  cases hr : i.reasonablyIncurred <;> cases prop <;> cases hp : i.proportionatelyIncurred <;>
    simp [Finding.forPaying, Finding.forReceiving] <;> omega

/-- **r 44.3(2)–(3)**: on the same bill, the indemnity basis never yields less
than the standard basis. The proof rests on how each basis resolves doubt:
every doubt the standard basis resolves against the receiving party, the
indemnity basis resolves in its favour, and only the standard basis applies the
proportionality test. -/
theorem Bill.standard_le_indemnity (b : Bill) : b.standard ≤ b.indemnity := by
  have h1 : b.standard ≤ b.standardItems := Nat.sub_le _ _
  have h2 : b.standardItems ≤ b.indemnity :=
    sum_map_le _ _ (fun i => Item.standard_le_indemnity i _) b.items
  omega

/-- **r 44.3(1)**: on either basis, an item the court finds was unreasonably
incurred is disallowed. -/
theorem Item.unreasonable_disallowed (i : Item) (h : i.reasonablyIncurred = .no) (prop : Bool) :
    i.standard prop = 0 ∧ i.indemnity = 0 := by
  simp [Item.standard, Item.indemnity, h, Finding.forPaying, Finding.forReceiving]

/-- **r 44.3(1)**: on either basis, nothing is allowed above the amount the
court is not sure is unreasonable, nor above the sum claimed. -/
theorem Item.never_unreasonable_amount (i : Item) (prop : Bool) :
    i.standard prop ≤ min i.claimed (i.reasonableUpTo + i.reasonableDoubt) ∧
      i.indemnity ≤ min i.claimed (i.reasonableUpTo + i.reasonableDoubt) := by
  have := Item.standard_le_indemnity i prop
  refine ⟨Nat.le_trans this ?_, ?_⟩ <;>
  · unfold Item.indemnity; split <;> omega

/-- **r 44.3(2)(b)**: an item whose reasonableness is in doubt is allowed
nothing on the standard basis; **r 44.3(3)**: on the indemnity basis it is
allowed. -/
theorem Item.doubtful_item (i : Item) (h : i.reasonablyIncurred = .doubtful) (prop : Bool) :
    i.standard prop = 0 ∧ i.indemnity = min i.claimed (i.reasonableUpTo + i.reasonableDoubt) := by
  simp [Item.standard, Item.indemnity, h, Finding.forPaying, Finding.forReceiving]

/-- **r 44.3(7)**: work done before 1 April 2013 is not subject to the
proportionality test. -/
theorem pre2013_work_exempt (c w : Date) (h : w.num < jacksonDate.num) :
    proportionalityApplies c w = false := by
  have : ¬ jacksonDate ≤ w := by show ¬ jacksonDate.num ≤ w.num; omega
  simp [proportionalityApplies, this]

/-- **r 44.3(2)(a)**: the global proportionality reduction can only lower the
standard-basis figure. -/
theorem Bill.standard_le_items (b : Bill) : b.standard ≤ b.standardItems := Nat.sub_le _ _

/-- Worked example; the dates are real and the figures invented. Case issued
3 March 2025.
Item 1: £1,000 claimed, clearly reasonable and proportionate. Item 2: £2,000
claimed, reasonably incurred, but the court is sure only £1,200 is reasonable
and in doubt about a further £500. Item 3: £800 claimed for work the court is
in doubt was reasonably incurred at all. Standard: £1,000 + £1,200 + £0 =
£2,200. Indemnity: £1,000 + £1,700 + £800 = £3,500. -/
def exampleBill : Bill :=
  ⟨Date.ofYMD 2025 3 3,
    [⟨100000, Date.ofYMD 2025 2 1, .yes, .yes, 100000, 0, 100000, 0⟩,
     ⟨200000, Date.ofYMD 2025 5 1, .yes, .yes, 120000, 50000, 200000, 0⟩,
     ⟨80000, Date.ofYMD 2025 6 1, .doubtful, .yes, 80000, 0, 80000, 0⟩],
    none⟩

example : exampleBill.standard = 220000 := by decide
example : exampleBill.indemnity = 350000 := by decide

/-- With a global proportionality figure of £1,800 the standard total falls
to £1,800 (a £400 reduction); the indemnity figure is unaffected. -/
example : ({ exampleBill with globalProportionate := some 180000 } : Bill).standard = 180000 := by
  decide
example : ({ exampleBill with globalProportionate := some 180000 } : Bill).indemnity = 350000 := by
  decide

/-- A case commenced in 2012: work done in 2012 is exempt from the
proportionality test (r 44.3(7)); so is later work in that case. -/
example : proportionalityApplies (Date.ofYMD 2012 11 5) (Date.ofYMD 2014 1 6) = false := by decide
example : proportionalityApplies (Date.ofYMD 2013 4 1) (Date.ofYMD 2013 4 1) = true := by decide

/-- r 44.3(5): costs incurred are proportionate if they bear a reasonable
relationship to these matters. Structural: the court's evaluation is the
input `bearsReasonableRelationship`. -/
structure ProportionalityFactors where
  /-- (a) the sums in issue (pence). -/
  sumsInIssue : Nat
  /-- (b) the value of any non-monetary relief in issue (pence). -/
  nonMonetaryReliefValue : Nat
  /-- (c) the complexity of the litigation. -/
  complex : Bool
  /-- (d) additional work generated by the paying party's conduct. -/
  workFromPayingPartyConduct : Bool
  /-- (e) wider factors such as reputation or public importance. -/
  widerFactors : Bool
  /-- (f) additional work or expense due to the vulnerability of a party or
  witness. -/
  vulnerabilityWork : Bool
  /-- The court's conclusion. -/
  bearsReasonableRelationship : Bool
  deriving DecidableEq, Repr

/-- r 44.3(6): non-contentious business regulated by general orders under the
Solicitors Act 1974 is assessed under those orders, not rr 44.3–44.4. -/
abbrev governedByRule44_3 (nonContentiousRegulatedByGeneralOrders : Bool) : Prop :=
  nonContentiousRegulatedByGeneralOrders = false

/-! ## r 44.4: factors in deciding the amount -/

/-- r 44.4(1)–(3): the court has regard to all the circumstances in deciding
the r 44.3 questions; in particular these. Structural. -/
structure AmountFactors where
  /-- (2): give effect to orders already made. -/
  earlierOrders : List String
  /-- (3)(a): conduct of all parties, before and during the proceedings,
  and (a)(ii) efforts to resolve the dispute. -/
  conduct : Bool
  settlementEfforts : Bool
  /-- (3)(b): the amount or value of money or property involved (pence). -/
  valueInvolved : Nat
  /-- (3)(c): importance of the matter to all the parties. -/
  importance : Bool
  /-- (3)(d): complexity, difficulty or novelty. -/
  complexity : Bool
  /-- (3)(e): skill, effort, specialised knowledge and responsibility. -/
  skill : Bool
  /-- (3)(f): time spent (minutes). -/
  timeSpentMinutes : Nat
  /-- (3)(g): place and circumstances of the work. -/
  placeAndCircumstances : Bool
  /-- (3)(h): the receiving party's last approved or agreed budget (pence),
  if any (see `Part03.CostsManagement` for budgets). -/
  lastBudget : Option Nat
  deriving DecidableEq, Repr

/-- r 44.4(1): which questions the factors go to, by basis. -/
def questions : Basis → List String
  | .standard => ["proportionately and reasonably incurred", "proportionate and reasonable in amount"]
  | .indemnity => ["unreasonably incurred", "unreasonable in amount"]

/-! ## r 44.5: costs payable under a contract -/

/-- The facts of a contractual costs assessment. -/
structure ContractCosts where
  /-- r 44.5(1): the contract expressly provides otherwise. -/
  contractExpresslyOtherwise : Bool
  /-- r 44.5(3): the contract is between a solicitor and client. -/
  solicitorAndClient : Bool
  /-- r 44.5(2): the presumptions are rebuttable (PD 44 gives instances). -/
  rebutted : Bool
  deriving DecidableEq, Repr

/-- r 44.5(1), (3): when the presumption arises. -/
abbrev ContractCosts.presumptionApplies (c : ContractCosts) : Prop :=
  c.contractExpresslyOtherwise = false ∧ c.solicitorAndClient = false

/-- r 44.5(1)–(2): where the presumption applies and is not rebutted, the
item is treated as reasonably incurred and reasonable in amount. -/
def ContractCosts.apply (c : ContractCosts) (i : Item) : Item :=
  if !c.contractExpresslyOtherwise && !c.solicitorAndClient && !c.rebutted then
    { i with reasonablyIncurred := .yes, reasonableUpTo := max i.reasonableUpTo i.claimed }
  else i

/-- **r 44.5(1)**: on an unrebutted presumption, a contractual costs item is
allowed in full on the indemnity basis. -/
theorem ContractCosts.allowed_in_full (c : ContractCosts) (i : Item) (h : c.presumptionApplies)
    (hr : c.rebutted = false) : (c.apply i).indemnity = i.claimed := by
  obtain ⟨h1, h2⟩ := h
  simp only [ContractCosts.apply, h1, h2, hr, Bool.not_false, Bool.and_self, ite_true,
    Item.indemnity, Finding.forReceiving]
  omega

/-- **r 44.5(3)**: solicitor–client contracts get no presumption. -/
theorem ContractCosts.solicitor_client_unaffected (c : ContractCosts) (i : Item)
    (h : c.solicitorAndClient = true) : c.apply i = i := by
  simp [ContractCosts.apply, h]

/-! ## r 44.6: procedure for assessing costs -/

/-- r 44.6(1): the three procedures. -/
inductive Procedure
  /-- (a) summary assessment now. -/
  | summaryNow
  /-- (b) directions for a summary assessment at a later date. -/
  | summaryLater
  /-- (c) detailed assessment by a costs officer. -/
  | detailed
  deriving DecidableEq, Repr

structure AssessmentCase where
  /-- The costs are fixed costs (r 44.6(1), (3): recovered under Part 45). -/
  fixedCosts : Bool
  /-- A rule, practice direction or other enactment provides otherwise. -/
  otherProvision : Bool
  deriving DecidableEq, Repr

/-- r 44.6(1): when the court may use a given procedure. -/
abbrev AssessmentCase.mayUse (a : AssessmentCase) (_p : Procedure) : Prop :=
  a.fixedCosts = false ∧ a.otherProvision = false

/-- **r 44.6(1), (3)**: fixed costs are never assessed under r 44.6. -/
theorem AssessmentCase.fixed_not_assessed (a : AssessmentCase) (h : a.fixedCosts = true)
    (p : Procedure) : ¬ a.mayUse p := by
  simp [AssessmentCase.mayUse, h]

/-- r 44.6(2): another judge may make a summary assessment directed under
(1)(b) if that judge could have decided the claim or application and there
is good reason. -/
abbrev otherJudgeMayAssess (directionUnder1b couldHaveDecided goodReason : Bool) : Prop :=
  directionUnder1b = true ∧ couldHaveDecided = true ∧ goodReason = true

/-! ## r 44.7: time for complying with an order for costs -/

/-- An order for the payment of costs. -/
structure CostsOrder where
  /-- Date of the judgment or order. -/
  madeOn : Date
  /-- r 44.7(1)(a): the order states the amount. -/
  statesAmount : Bool
  /-- r 44.7(1)(b): the date of the Part 47 certificate stating the amount,
  if the amount is decided later. -/
  certificateOn : Option Date
  /-- r 44.7(1)(c): another date specified by the court. -/
  courtSpecified : Option Date
  deriving DecidableEq, Repr

/-- The date from which the 14 days run (r 44.7(1)), or `none` if the amount
is still to be decided.

Modelling choice: r 44.7(1)(c) "in either case, such other date as the court
may specify" is read literally, as substituting the date *from which* the 14
days run. Where only part of the costs is decided later, apply this to each
part separately. -/
def CostsOrder.start (o : CostsOrder) : Option Date :=
  match o.courtSpecified with
  | some d => some d
  | none => if o.statesAmount then some o.madeOn else o.certificateOn

/-- r 44.7(1): payment on day `d` complies.

Modelling choice: "within 14 days of" the date is read as within 14 days
after it under r 2.8, as for r 40.11 (`Part40.MoneyJudgment.paidInTime`). -/
def CostsOrder.compliesOn (cal : Calendar) (o : CostsOrder) (d : Date) : Bool :=
  match o.start with
  | some s => decide (withinDaysAfter cal 14 s d)
  | none => false

/-- The last day to comply. -/
def CostsOrder.lastDay (o : CostsOrder) : Option Date := o.start.map (· + 14)

/-- **r 44.7(1)(a)**: by default an order stating the amount must be complied
with on or before the 14th day after the order. -/
theorem CostsOrder.fourteen_days (cal : Calendar) (o : CostsOrder) (hs : o.statesAmount = true)
    (hc : o.courtSpecified = none) (d : Date) :
    o.compliesOn cal d = true ↔ o.madeOn.num ≤ d.num ∧ d.num ≤ o.madeOn.num + 14 := by
  simp only [CostsOrder.compliesOn, CostsOrder.start, hc, hs, ite_true, decide_eq_true_eq]
  exact withinDaysAfter_long cal (by decide) _ _

/-- **r 44.7(1)(b)**: where the amount is left to detailed assessment, the
payer is not in default before the certificate. -/
theorem CostsOrder.nothing_due_before_certificate (cal : Calendar) (o : CostsOrder) (d : Date)
    (hs : o.statesAmount = false) (hc : o.courtSpecified = none) (hcert : o.certificateOn = none) :
    o.compliesOn cal d = false ∧ o.lastDay = none := by
  simp [CostsOrder.compliesOn, CostsOrder.lastDay, CostsOrder.start, hs, hc, hcert]

/-- Dated example: an order of Wednesday 15 January 2025 for £5,000 costs must
be paid by Wednesday 29 January 2025. -/
def exampleOrder : CostsOrder := ⟨Date.ofYMD 2025 1 15, true, none, none⟩

example : exampleOrder.lastDay = some (Date.ofYMD 2025 1 29) := by decide
example : exampleOrder.compliesOn Calendar.englandWales (Date.ofYMD 2025 1 29) = true := by decide
example : exampleOrder.compliesOn Calendar.englandWales (Date.ofYMD 2025 1 30) = false := by decide

/-- Costs left to detailed assessment; final costs certificate dated Monday
23 December 2024. Bank holidays count in a 14-day period (r 2.8(4) applies
only to periods of 5 days or less), so payment is due by Monday 6 January
2025. -/
example : (⟨Date.ofYMD 2024 6 3, false, some (Date.ofYMD 2024 12 23), none⟩ : CostsOrder).lastDay
    = some (Date.ofYMD 2025 1 6) := by decide

/-! ## r 44.8: legal representative's duty to notify the party -/

/-- The facts that trigger the r 44.8 duty (also used for r 44.11(3)). -/
structure NotifyCase where
  /-- (a) the order is against a legally represented party. -/
  legallyRepresented : Bool
  /-- (b) the party was not present when the order was made. -/
  partyPresent : Bool
  /-- When the legal representative received notice of the order. -/
  repReceivedNotice : Date
  /-- When the representative notified the party in writing, if at all. -/
  notifiedInWriting : Option Date
  deriving DecidableEq, Repr

abbrev NotifyCase.dutyArises (n : NotifyCase) : Prop :=
  n.legallyRepresented = true ∧ n.partyPresent = false

/-- r 44.8: notification "no later than 7 days after" receipt of notice. -/
def NotifyCase.complied (cal : Calendar) (n : NotifyCase) : Bool :=
  match n.notifiedInWriting with
  | some d => decide (withinDaysAfter cal 7 n.repReceivedNotice d)
  | none => false

theorem NotifyCase.complied_iff (cal : Calendar) (n : NotifyCase) (d : Date)
    (h : n.notifiedInWriting = some d) :
    n.complied cal = true ↔ n.repReceivedNotice.num ≤ d.num ∧ d.num ≤ n.repReceivedNotice.num + 7 := by
  simp only [NotifyCase.complied, h, decide_eq_true_eq]
  exact withinDaysAfter_long cal (by decide) _ _

/-- Notice received Friday 7 March 2025; a letter on Friday 14 March is in
time, one on Saturday 15 March is not. -/
example : (⟨true, false, Date.ofYMD 2025 3 7, some (Date.ofYMD 2025 3 14)⟩ : NotifyCase).complied
    Calendar.englandWales = true := by decide
example : (⟨true, false, Date.ofYMD 2025 3 7, some (Date.ofYMD 2025 3 15)⟩ : NotifyCase).complied
    Calendar.englandWales = false := by decide

end Part44
end CPR
