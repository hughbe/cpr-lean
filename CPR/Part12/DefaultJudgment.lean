import CPR.Part15.Defence

/-!
# CPR Part 12: default judgment

* r 12.1: default judgment is judgment without trial where a defendant has
  failed to file an acknowledgment of service or a defence.
* r 12.2: no default judgment in (a) consumer credit goods claims, (b) Part 8
  claims, (c) where a rule or practice direction so provides.
* r 12.3(1): in default of acknowledgment, only if on the date judgment is
  entered the defendant has filed neither an acknowledgment nor a defence and
  the relevant time for doing so has expired.
* r 12.3(2)(a): in default of defence, only if an acknowledgment has been
  filed but on the date judgment is entered no defence has been filed, and
  the relevant time has expired.
* r 12.3(3): bars (pending strike-out / summary judgment application; claim
  satisfied; money claim admitted with request for time to pay; pending
  application for a declaration under s 6 Justice and Security Act 2013).
* r 6.17(2)(b): where the claimant served the claim form, no default judgment
  unless a certificate of service has been filed.

Not in this file: counterclaims (r 12.3(2)(b)) and the request/application
split (r 12.4, r 12.11), which are in `CPR/Part12/Rest.lean`; and the
court-office-closed rule (r 2.8(5)) for filings.
-/

namespace CPR
namespace Part12

open Date Part02 Part07

/-- r 12.2: claims in which default judgment is never available. -/
structure Exclusions where
  consumerCreditGoods : Bool    -- r 12.2(a)
  part8Claim : Bool             -- r 12.2(b)
  excludedByRuleOrPD : Bool     -- r 12.2(c)
  deriving Repr

def Exclusions.any (e : Exclusions) : Bool :=
  e.consumerCreditGoods || e.part8Claim || e.excludedByRuleOrPD

/-- r 12.3(3): facts that bar default judgment at the time the court
considers it. -/
structure Bars where
  /-- (a) a strike-out (r 3.4) or summary judgment (Part 24) application by
  the defendant has not yet been dealt with. -/
  pendingStrikeOutOrSummaryJudgment : Bool
  /-- (b) the defendant has satisfied the whole claim, including costs. -/
  claimSatisfied : Bool
  /-- (c) the defendant has admitted liability to pay all the money claimed
  and requested time to pay. -/
  admittedWithRequestForTime : Bool
  /-- (d) notice of an intended application under s 6 Justice and Security
  Act 2013 has been given and the application has not been dealt with. -/
  pendingJSADeclaration : Bool
  deriving Repr

/-- r 12.3(3): whether any bar applies, given whether the claimant seeks
judgment on a money claim (bar (c) concerns money claims only). -/
def Bars.any (b : Bars) (moneyClaim : Bool) : Bool :=
  b.pendingStrikeOutOrSummaryJudgment || b.claimSatisfied
    || (moneyClaim && b.admittedWithRequestForTime) || b.pendingJSADeclaration

/-- The state of a claim relevant to default judgment, served within the
jurisdiction. -/
structure Claim where
  cal : Calendar
  issued : Date
  /-- Date of service of the claim form (deemed, r 6.14). -/
  claimFormServed : Date
  particulars : Particulars
  /-- When (if ever) the defendant filed an acknowledgment of service. -/
  aosFiledOn : Option Date
  /-- When (if ever) the defendant filed a defence (or a document intended to
  be a defence, r 12.1(b)). -/
  defenceFiledOn : Option Date
  /-- Any agreed extension under r 15.5. -/
  defenceExtension : Part15.Extension
  moneyClaim : Bool
  exclusions : Exclusions
  bars : Bars
  /-- r 6.17(2)(b): did the claimant (rather than the court) serve? -/
  claimantServed : Bool
  certificateOfServiceFiled : Bool

namespace Claim

/-- Has the document been filed on or before day `t`? -/
def filedBy (o : Option Date) (t : Date) : Bool := o.any (·.num ≤ t.num)

def aosBy (c : Claim) (t : Date) : Bool := filedBy c.aosFiledOn t
def defenceBy (c : Claim) (t : Date) : Bool := filedBy c.defenceFiledOn t

/-- r 10.3: last day for the acknowledgment of service. -/
def aosDeadline (c : Claim) : Date := Part10.deadline c.claimFormServed c.particulars

/-- r 15.4 / r 15.5: last day for the defence, once an acknowledgment has been
filed (the case relevant to r 12.3(2)).

Modelling choice: r 12.3(2)(a) applies where an acknowledgment "has been
filed", and r 15.4(1)(b) gives 28 days where the defendant "files an
acknowledgment of service under Part 10". An acknowledgment filed after the
r 10.3 period but before judgment is treated here as giving the 28-day
period; the rules do not say so in terms. -/
def defenceDeadline (c : Claim) : Date :=
  Part15.deadline c.claimFormServed c.particulars true c.defenceExtension

/-- r 12.3(1): conditions for judgment in default of acknowledgment, judged
on day `t`. The "relevant time" has expired once `t` is after the r 10.3
deadline. -/
abbrev defaultOfAcknowledgment (c : Claim) (t : Date) : Prop :=
  c.aosBy t = false ∧ c.defenceBy t = false ∧ c.aosDeadline.num < t.num

/-- r 12.3(2)(a): conditions for judgment in default of defence, judged on
day `t`.

[QA r12-3-2] r 12.3(2) reads "(a) where an acknowledgement of service has
been filed but, at the date on which judgment is entered, a defence has not
been filed; (b) in a counterclaim made under rule 20.4, where at the date on
which judgment is entered a defence has not been filed, and, in either case,
the relevant time limit for doing so has expired." Nothing joins (a) and
(b); "in either case" shows that they are alternatives. The paragraph and
the note after it spell "acknowledgement", where r 12.3(1) and the rest of
Part 12 have "acknowledgment". justice.gov.uk has the same words. -/
abbrev defaultOfDefence (c : Claim) (t : Date) : Prop :=
  c.aosBy t = true ∧ c.defenceBy t = false ∧ c.defenceDeadline.num < t.num

/-- Whether the claimant may obtain default judgment on day `t`. -/
abbrev mayObtainDefaultJudgment (c : Claim) (t : Date) : Prop :=
  c.exclusions.any = false                                   -- r 12.2
  ∧ (c.claimantServed = true → c.certificateOfServiceFiled = true)  -- r 6.17(2)(b)
  ∧ (c.defaultOfAcknowledgment t ∨ c.defaultOfDefence t)     -- r 12.3(1)–(2)
  ∧ c.bars.any c.moneyClaim = false                          -- r 12.3(3)

/-! ## Consequences -/

/-- A defence filed at any time before judgment, even late, prevents default
judgment ("on the date judgment is entered", r 12.3(1)–(2)). -/
theorem no_default_once_defence_filed (c : Claim) (t : Date)
    (h : c.defenceBy t = true) : ¬ c.mayObtainDefaultJudgment t := by
  rintro ⟨-, -, (⟨-, h', -⟩ | ⟨-, h', -⟩), -⟩ <;> simp_all

/-- No default judgment of any kind can be entered until the acknowledgment
period has expired. -/
theorem no_default_before_aos_deadline (c : Claim) (t : Date)
    (h : t.num ≤ c.aosDeadline.num) : ¬ c.mayObtainDefaultJudgment t := by
  have := Part15.aosDeadline_le c.claimFormServed c.particulars true c.defenceExtension
  rintro ⟨-, -, (⟨-, -, h'⟩ | ⟨-, -, h'⟩), -⟩
  · omega
  · simp only [defenceDeadline, aosDeadline] at *; omega

/-- With particulars served with the claim form, no default judgment is
possible until 15 days after service of the claim form. -/
theorem no_default_within_14_days (c : Claim) (t : Date)
    (hp : c.particulars = .withClaimForm) (h : t.num ≤ c.claimFormServed.num + 14) :
    ¬ c.mayObtainDefaultJudgment t := by
  apply no_default_before_aos_deadline
  simp [aosDeadline, Part10.deadline, Part10.periodStart, hp]; omega

/-- A defendant who files an acknowledgment of service in time and a
defence within the r 15.4(1)(b) period (as extended under r 15.5) can never
suffer default judgment. -/
theorem diligent_defendant_safe (c : Claim) (a d : Date)
    (ha : c.aosFiledOn = some a) (ha' : a.num ≤ c.aosDeadline.num)
    (hd : c.defenceFiledOn = some d) (hd' : d.num ≤ c.defenceDeadline.num) :
    ∀ t, ¬ c.mayObtainDefaultJudgment t := by
  rintro t ⟨-, -, (⟨h1, -, h3⟩ | ⟨-, h2, h3⟩), -⟩
  · simp [aosBy, filedBy, ha] at h1; omega
  · simp [defenceBy, filedBy, hd] at h2; omega

/-- Under r 12.3(3)(b), paying the whole claim (with costs) prevents default
judgment whatever the procedural default. -/
theorem satisfied_claim_bars (c : Claim) (t : Date)
    (h : c.bars.claimSatisfied = true) : ¬ c.mayObtainDefaultJudgment t := by
  rintro ⟨-, -, -, hb⟩
  simp [Bars.any, h] at hb

end Claim
end Part12
end CPR
