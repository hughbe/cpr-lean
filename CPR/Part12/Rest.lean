import CPR.Part12.DefaultJudgment

/-!
# CPR Part 12: default judgment (rr 12.1, 12.4–12.12)

rr 12.2 and 12.3 (with r 6.17(2)(b)) are in `CPR/Part12/DefaultJudgment.lean`;
this file covers the rest of the Part.

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/12>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part12>
(page "Updated: Friday, 17 November 2023"). The page has rules 12.1–12.12
only: there is no r 12.5A or r 12.13, r 12.6 is "County Court Money Claims"
and interest is r 12.7.

| Rule | Subject | Status |
|---|---|---|
| r 12.1 | Meaning of "default judgment" | formalised (`Kind`, `Kind.condition`) |
| r 12.2 | Excluded claims | formalised in `DefaultJudgment.lean` |
| r 12.3 | Conditions | formalised in `DefaultJudgment.lean`; partial: r 12.3(2)(b) counterclaims omitted there |
| r 12.4 | Request or application; forms; date of birth; Crown | formalised |
| r 12.5 | Nature of judgment on a request | formalised; (5) (r 40.14 part owners) structural |
| r 12.6 | County Court: sending to preferred hearing centre | formalised |
| r 12.7 | Interest | formalised |
| r 12.8 | Deciding an amount or value | formalised ((2) directions/allocation structural) |
| r 12.9 | More than one defendant | formalised |
| r 12.10 | Costs only | formalised |
| r 12.11 | Cases needing an application | formalised |
| r 12.12 | Supplementary provisions on applications | formalised: (2)–(9), (11), (12); (1) structural; (10) definitions omitted (they define terms of the statutes and conventions used in r 12.11/12.12, modelled here as `Bool` facts) |

## Source check

On 14 Dec 2026 <https://www.legislation.gov.uk/uksi/1998/3132/part/12> was
"up to date with all changes known to be in force on or before 14 December
2026" (Part 12 as substituted by S.I. 2022/101, amended by S.I. 2022/783,
S.I. 2023/105 and S.I. 2023/788). The page's "outstanding changes" box listed
only the insertion of rr 77.1A(c) and 77.2A by S.I. 2026/97, which do not
affect Part 12. That text and the justice.gov.uk text have no differences of
substance (for this file and `DefaultJudgment.lean`); the justice.gov.uk text
already has the 2023
amendments ("at the time the court is considering the issue" in r 12.3(3),
S.I. 2023/105; "admitted liability to pay all the money claimed ..." in
r 12.3(3)(c)(ii) and r 12.12(6)(d), S.I. 2023/788). The only wording
difference is r 12.12(6)(d): legislation.gov.uk reads "admitted liability to
pay all the money claimed and requested time to pay" where justice.gov.uk
has "but has requested"; `courtSatisfied` models it that way. The
legislation.gov.uk words are exactly those substituted by S.I. 2023/788
r 5(2), so the justice.gov.uk wording was never the law. The meaning is the
same [QA r12-12-6-d-justice].

## Points in the official text

The points below are the same on both sites; where noted they are in
S.I. 2022/101 Sch 2 as made.

* r 12.11(b)(i): "under rule 6.32(1) or 6.33(2B); (service where permission
  of the court is not required under the Civil Jurisdiction and Judgments
  Act 1982);". The ";" before the parenthesis is stray, and the parenthesis
  describes only r 6.32(1) service; r 6.33(2B) service rests on the 2005
  Hague Convention or a jurisdiction clause [QA r12-11-b-i]. See
  `ApplicationCases`.
* r 12.12(7) and (10): wording about the Lugano Convention, the Judgments
  Regulation (Council Regulation (EC) No. 44/2001), Member States, "leave"
  and Schedule 1 to the Civil Jurisdiction and Judgments Order 2001, which
  S.I. 2019/521 had omitted from the former r 12.11 from 31 December 2020,
  is in the Part 12 substituted by S.I. 2022/101 [QA r12-12-7-10]. See
  `ServiceBasis127`.
* r 12.12(9): "the evidence must be way of affidavit"; "by" is missing (as
  made) [QA r12-12-9]. See `ApplicationFacts.affidavit`.
* r 12.12(9)(c)–(d): "sent through the Foreign and Commonwealth Office",
  although the department has been the Foreign, Commonwealth and Development
  Office since 2020 [QA r12-12-9-c-d]. See
  `ApplicationFacts.serviceThroughFCOShown`.
* r 12.12(9)(d): the time for acknowledging service "is extended to two
  months by section 12(2) of the Act"; under s 12(2) of the State Immunity
  Act 1978 the time begins to run two months after receipt [QA r12-12-9-d].
  See `stateAosLastDay`.
* r 12.12(10)(e)–(g): "and" follows (e), not (f), and "(g) ‘the 2005 Hague
  Convention’ means …" runs on in the same paragraph as (f) (as made)
  [QA r12-12-10-e-g]. This has no effect.
* r 12.12(8)(c): service of a judgment or application notice on a State
  follows the procedure "for serving a claim form under Section III of
  Part 6". Since 1 October 2008 service out of the jurisdiction, including
  r 6.44 on service on a State, has been in Section IV; Section III deals
  with documents other than the claim form [QA r12-12-8-c]. This has no effect.
* r 12.12(7)(ii), (7)(iii) and (9)(d) refer to "the Act", which Part 12
  does not define. In (7) it is the Civil Jurisdiction and Judgments Act
  1982 and in (9)(d) the State Immunity Act 1978. r 12.12(7)(iii) also
  cites "Schedule 1 to the Civil Jurisdiction and Judgments Act" without
  the year [QA r12-12-7-the-act]. See `ServiceBasis127`.
* r 12.3(2): nothing joins sub-paragraphs (a) and (b), although the words
  after (b) are "and, in either case" [QA r12-3-2]. See
  `Claim.defaultOfDefence` in `DefaultJudgment.lean`.
-/

namespace CPR
namespace Part12

open Date Part02 Part07

/-! ## r 12.1: meaning of "default judgment" -/

/-- r 12.1: the two kinds of default judgment. -/
inductive Kind
  /-- r 12.1(a): failure to file an acknowledgment of service. -/
  | inDefaultOfAcknowledgment
  /-- r 12.1(b): failure to file a defence (or a document intended to be a
  defence). -/
  | inDefaultOfDefence
  deriving DecidableEq, Repr

/-- The r 12.3(1)/(2)(a) condition for each kind of judgment, on day `t`. -/
abbrev Kind.condition (k : Kind) (c : Claim) (t : Date) : Prop :=
  match k with
  | .inDefaultOfAcknowledgment => c.defaultOfAcknowledgment t
  | .inDefaultOfDefence => c.defaultOfDefence t

/-- The two kinds are mutually exclusive on any day: one requires that an
acknowledgment has been filed, the other that it has not. -/
theorem kinds_exclusive (c : Claim) (t : Date) :
    ¬ (c.defaultOfAcknowledgment t ∧ c.defaultOfDefence t) := by
  rintro ⟨⟨h1, -, -⟩, ⟨h2, -, -⟩⟩
  simp_all

/-! ## r 12.4: request or application -/

/-- The remedies claimed. -/
structure Remedies where
  /-- r 12.4(1)(a): a specified amount of money. -/
  specifiedAmount : Bool
  /-- r 12.4(1)(b): an amount of money to be decided by the court. -/
  unspecifiedAmount : Bool
  /-- r 12.4(1)(c): delivery of goods, the claim form giving the defendant
  the alternative of paying their value. -/
  goodsWithValueAlternative : Bool
  /-- r 12.4(3)(a): any other remedy (injunction, declaration, delivery of
  goods without the value alternative, possession, …). -/
  otherRemedy : Bool
  deriving Repr

/-- r 12.11: the cases in which an application is required.

[QA r12-11-b-i] r 12.11(b)(i) reads "against a defendant who has been served
with the claim out of the jurisdiction under rule 6.32(1) or 6.33(2B);
(service where permission of the court is not required under the Civil
Jurisdiction and Judgments Act 1982);". The ";" before the parenthesis is
stray, and the parenthesis fits r 6.32(1) only. The model takes the two rules
cited (`servedOutWithoutPermission`) and is unaffected. -/
structure ApplicationCases where
  /-- (a)(i) a claim against a child or protected party. -/
  childOrProtectedParty : Bool
  /-- (a)(ii) a claim in tort by one spouse or civil partner against the other. -/
  tortBetweenSpouses : Bool
  /-- (b)(i) served out of the jurisdiction under r 6.32(1) or 6.33(2B). -/
  servedOutWithoutPermission : Bool
  /-- (b)(ii) defendant domiciled in Scotland or Northern Ireland. -/
  domiciledScotlandOrNI : Bool
  /-- (b)(iii) defendant is a State (s 14 State Immunity Act 1978). -/
  state : Bool
  /-- (b)(iv) defendant is a diplomatic agent immune under the Diplomatic
  Privileges Act 1964. -/
  diplomaticAgent : Bool
  /-- (b)(v) defendant immune under the International Organisations Acts
  1968 and 1981. -/
  internationalOrganisation : Bool
  deriving Repr

/-- r 12.11: an application is required. Paragraph (b) applies only to
judgment in default of acknowledgment. -/
def ApplicationCases.required (a : ApplicationCases) (k : Kind) : Bool :=
  a.childOrProtectedParty || a.tortBetweenSpouses ||
    (k == .inDefaultOfAcknowledgment &&
      (a.servedOutWithoutPermission || a.domiciledScotlandOrNI || a.state
        || a.diplomaticAgent || a.internationalOrganisation))

/-- r 12.10: the costs claimed where judgment is sought for costs only. -/
inductive CostsOnly
  | notCostsOnly
  /-- r 12.10(1)(a): fixed costs (Part 45). -/
  | fixed
  /-- r 12.10(1)(b): any other type of costs. -/
  | other
  deriving DecidableEq, Repr

/-- Everything that decides how default judgment is sought. -/
structure Sought where
  kind : Kind
  remedies : Remedies
  /-- r 12.4(4): the claimant abandons the "other remedy" in the request. -/
  otherRemedyAbandoned : Bool
  costsOnly : CostsOnly
  cases : ApplicationCases
  deriving Repr

/-- r 12.4: the two procedures. -/
inductive Procedure
  /-- r 12.4(1): filing a request in the relevant practice form. -/
  | request
  /-- r 12.4(3): an application under Part 23. -/
  | application
  deriving DecidableEq, Repr

/-- r 12.4(3)(a) with r 12.4(4): an "other remedy" that has not been
abandoned means an application is required. -/
def Sought.otherRemedyLive (s : Sought) : Bool :=
  s.remedies.otherRemedy && !s.otherRemedyAbandoned

/-- r 12.4(1), (3), (4), r 12.10(1), r 12.11: the procedure required. -/
def Sought.procedure (s : Sought) : Procedure :=
  if s.otherRemedyLive || s.costsOnly == .other || s.cases.required s.kind then .application
  else .request

/-- r 12.11(a)(i): judgment against a child or protected party can never be
obtained by request. -/
theorem child_needs_application (s : Sought) (h : s.cases.childOrProtectedParty = true) :
    s.procedure = .application := by
  simp [Sought.procedure, ApplicationCases.required, h]

/-- r 12.11(b)(iii): default judgment against a State in default of
acknowledgment needs an application. -/
theorem state_needs_application (s : Sought) (hk : s.kind = .inDefaultOfAcknowledgment)
    (h : s.cases.state = true) : s.procedure = .application := by
  simp [Sought.procedure, ApplicationCases.required, h, hk]

/-- r 12.11(b) is confined to default of acknowledgment: against a State which
has acknowledged but not defended, the request route remains open if nothing
else requires an application. -/
theorem state_default_of_defence_may_request (s : Sought)
    (hk : s.kind = .inDefaultOfDefence) (hc : s.cases.childOrProtectedParty = false)
    (ht : s.cases.tortBetweenSpouses = false) (ho : s.otherRemedyLive = false)
    (hcost : s.costsOnly ≠ .other) : s.procedure = .request := by
  simp [Sought.procedure, ApplicationCases.required, hc, ht, ho, hk, hcost]

/-- r 12.4(4): abandoning the other remedy reopens the request route (if
nothing else requires an application). -/
theorem abandoning_other_remedy (s : Sought) (h : s.otherRemedyAbandoned = true)
    (hcost : s.costsOnly ≠ .other) (hc : s.cases.required s.kind = false) :
    s.procedure = .request := by
  simp [Sought.procedure, Sought.otherRemedyLive, h, hc, hcost]

/-- r 12.4(3)(a): a claim for another remedy (an injunction, say) that has not
been abandoned means an application is required. -/
theorem other_remedy_needs_application (s : Sought) (h : s.otherRemedyLive = true) :
    s.procedure = .application := by
  simp [Sought.procedure, h]

/-- r 12.4(1): the practice forms for a request, by remedy. -/
def requestForms (r : Remedies) : List String :=
  (if r.specifiedAmount || r.goodsWithValueAlternative then ["N205A", "N225"] else [])
    ++ (if r.unspecifiedAmount then ["N205B", "N227"] else [])

example : requestForms ⟨true, false, false, false⟩ = ["N205A", "N225"] := rfl
example : requestForms ⟨false, true, false, false⟩ = ["N205B", "N227"] := rfl

/-- r 12.4(2), (3): the defendant's date of birth must be given (if known)
where the defendant is an individual (in the form, or in Part C of the
application notice). -/
def dateOfBirthComplete (individual dobKnown dobGiven : Bool) : Bool :=
  !(individual && dobKnown) || dobGiven

/-- r 12.4(5): in civil proceedings against the Crown a request must be
considered by a Master or District Judge, who must be satisfied of service
under s 18 Crown Proceedings Act 1947 and r 6.10. -/
structure CrownRequest where
  consideredByMasterOrDJ : Bool
  satisfiedOfProperService : Bool
  deriving Repr

def CrownRequest.mayEnter (r : CrownRequest) : Bool :=
  r.consideredByMasterOrDJ && r.satisfiedOfProperService

/-! ## r 12.5: nature of judgment on a request -/

/-- r 12.5(1): when the judgment debt is to be paid. -/
inductive Payment
  /-- r 12.5(1)(a): the whole by a date. -/
  | byDate (d : Date)
  /-- r 12.5(1)(b): by instalments of `amount` pence every `everyDays` days,
  the first on `firstOn`. -/
  | instalments (amount everyDays : Nat) (firstOn : Date)
  /-- r 12.5(2)(b): immediately. -/
  | immediately
  deriving DecidableEq, Repr

/-- The judgment a request produces. Money is in pence. -/
inductive Judgment
  /-- r 12.5(2): a sum (claim less payments), plus costs and any r 12.7
  interest, payable as specified. -/
  | sum (amount interest : Nat) (interestToBeDecided : Bool) (payment : Payment)
  /-- r 12.5(3): an amount to be decided by the court, plus costs. -/
  | amountToBeDecided
  /-- r 12.5(4): deliver the goods or pay their value as decided by the court
  (less payments), plus costs. -/
  | goodsOrValue (paymentsMade : Nat)
  deriving DecidableEq, Repr

/-- r 12.7(1): the information bearing on interest in a specified-sum
request. Rates are in basis points a year. -/
structure InterestClaim where
  claimed : Bool
  /-- (a) the particulars of claim give the r 16.4 details. -/
  rule16_4Details : Bool
  /-- (b) claimed under s 35A Senior Courts Act 1981 or s 69 County Courts
  Act 1984. -/
  statutory : Bool
  rateBp : Nat
  /-- (b) the judgment-debt rate at the date of issue. -/
  judgmentRateAtIssueBp : Nat
  /-- (c) the request includes a calculation from the date in the claim form
  to the date of the request. -/
  calculationIncluded : Bool
  /-- The amount claimed to the date of judgment, in pence. -/
  amount : Nat
  deriving Repr

/-- r 12.7(1): interest may be included in the judgment. -/
def InterestClaim.includable (i : InterestClaim) : Bool :=
  i.claimed && i.rule16_4Details && (!i.statutory || decide (i.rateBp ≤ i.judgmentRateAtIssueBp))
    && i.calculationIncluded

/-- The rate on judgment debts under s 17 Judgments Act 1838 has been 8% a
year since 1 April 1993 (Judgment Debts (Rate of Interest) Order 1993). It
is not in the rule text and is given here for the examples only. -/
def judgmentsActRateBp : Nat := 800

/-- Simple interest in pence on `principal` pence at `rateBp` for `days`.

Modelling choice: the rules do not prescribe the arithmetic; the model uses
simple interest on a 365-day year, rounded down. -/
def simpleInterest (principal rateBp days : Nat) : Nat :=
  principal * rateBp * days / (10000 * 365)

/-- £10,000 at 8% for 365 days is £800. -/
example : simpleInterest 1000000 800 365 = 80000 := by decide

/-- A specified-sum request. -/
structure SpecifiedRequest where
  /-- The amount of the claim, in pence. -/
  claimAmount : Nat
  /-- Payments made by the defendant, in pence. -/
  paymentsMade : Nat
  /-- r 12.5(1): the claimant's choice, if any. -/
  specifiedPayment : Option Payment
  interest : InterestClaim
  deriving Repr

/-- r 12.5(2) with r 12.7: the judgment on a specified-sum request. -/
def SpecifiedRequest.judgment (r : SpecifiedRequest) : Judgment :=
  .sum (r.claimAmount - r.paymentsMade)
    (if r.interest.includable then r.interest.amount else 0)
    (r.interest.claimed && !r.interest.includable)
    (r.specifiedPayment.getD .immediately)

/-- r 12.5(2)(b): if the request specifies no date or instalments, the
judgment is payable immediately. -/
theorem payable_immediately (r : SpecifiedRequest) (h : r.specifiedPayment = none) :
    ∃ a i b, r.judgment = .sum a i b .immediately := by
  exact ⟨_, _, _, by rw [SpecifiedRequest.judgment, h, Option.getD_none]⟩

/-- r 12.5(2): the principal of the judgment never exceeds the claim. -/
theorem principal_le_claim (r : SpecifiedRequest) :
    ∀ a i b p, r.judgment = .sum a i b p → a ≤ r.claimAmount := by
  intro a i b p h
  simp only [SpecifiedRequest.judgment, Judgment.sum.injEq] at h
  omega

/-- r 12.7(1)(b): statutory interest claimed above the judgment-debt rate at
issue cannot be included on a request; r 12.7(2): it is to be decided by the
court. -/
theorem excessive_statutory_rate (r : SpecifiedRequest) (hc : r.interest.claimed = true)
    (hs : r.interest.statutory = true)
    (hr : r.interest.judgmentRateAtIssueBp < r.interest.rateBp) :
    ∃ a p, r.judgment = .sum a 0 true p := by
  have : r.interest.includable = false := by
    simp [InterestClaim.includable, hs]; omega
  exact ⟨_, _, by rw [SpecifiedRequest.judgment, this, hc]; rfl⟩

/-- r 12.5(3), (4): judgment on an unspecified-sum request, or a goods
request with the value alternative. -/
def unspecifiedJudgment : Judgment := .amountToBeDecided
def goodsJudgment (paymentsMade : Nat) : Judgment := .goodsOrValue paymentsMade

/-- r 12.5(5): the right to judgment for delivery of goods is subject to
r 40.14 (part owners). Structural. -/
structure GoodsRight where
  rule40_14Permits : Bool
  deriving Repr

/-! ## r 12.6: County Court money claims -/

/-- r 12.6(1): a County Court request including an amount to be decided by
the court sends the claim to the preferred hearing centre; r 12.6(2): later
correspondence and requests go there. -/
def sentToPreferredHearingCentre (countyCourt includesAmountToBeDecided : Bool) : Bool :=
  countyCourt && includesAmountToBeDecided

/-! ## r 12.8: deciding an amount or value -/

/-- r 12.8(1): a request judgment calls for the r 12.8 procedure (directions
and, if appropriate, allocation under r 12.8(2)) when the court has
something to decide: an amount, the value of goods, or interest. -/
def Judgment.needsDecision : Judgment → Bool
  | .sum _ _ interestToBeDecided _ => interestToBeDecided
  | .amountToBeDecided => true
  | .goodsOrValue _ => true

/-- r 12.8(2): what the court does on entering such a judgment. Structural. -/
structure Rule12_8Directions where
  directionsGiven : Bool
  /-- "if it considers it appropriate". -/
  allocated : Bool
  deriving Repr

/-- An unspecified claim on request always goes to r 12.8. -/
theorem unspecified_needs_decision : unspecifiedJudgment.needsDecision = true := rfl

/-- A specified-sum judgment with all interest included needs no r 12.8
hearing. -/
theorem specified_with_interest_needs_no_decision (r : SpecifiedRequest)
    (h : r.interest.includable = true) : r.judgment.needsDecision = false := by
  simp [SpecifiedRequest.judgment, Judgment.needsDecision, h]

/-! ## r 12.9: claim against more than one defendant -/

/-- r 12.9(2): on an application for default judgment against one of two or
more defendants, judgment may be entered (and the claim continued against the
others) only if the claim against that defendant can be dealt with
separately; otherwise the court deals with it together with the rest. -/
def mayEnterAgainstOne (separable : Bool) : Bool := separable

/-- r 12.9(3): enforcement of a Part 12 judgment for possession of land or
delivery of goods against one of several defendants. -/
abbrev mayEnforceAgainstOne (judgmentAgainstAll permission : Bool) : Prop :=
  judgmentAgainstAll = true ∨ permission = true

theorem no_enforcement_without_all_or_permission :
    ¬ mayEnforceAgainstOne false false := by decide

/-! ## r 12.10: costs only -/

/-- r 12.10(2): on an application for costs only, judgment is for an amount
to be decided by the court. -/
def costsOnlyApplicationJudgment : Judgment := .amountToBeDecided

/-- r 12.10(1)(a): fixed costs alone may be obtained by request; (b) other
costs need an application. -/
theorem costs_only_procedure (s : Sought) (h : s.costsOnly = .other) :
    s.procedure = .application := by
  simp [Sought.procedure, h]

/-! ## r 12.12: supplementary provisions on applications -/

/-- r 12.12(6): what the court must be satisfied of, on a request or an
application. `particularsServed` is evidence of service of the particulars
other than a certificate of service.

[QA r12-12-6-d-justice] (d) reads "the defendant has not admitted liability
to pay all the money claimed and requested time to pay" (S.I. 2023/788
r 5(2)); justice.gov.uk prints "but has requested time to pay". The meaning
is the same. -/
abbrev courtSatisfied (c : Claim) (t : Date) (particularsServed : Bool) : Prop :=
  -- (a) particulars served (a certificate of service is sufficient)
  (c.certificateOfServiceFiled = true ∨ particularsServed = true)
  -- (b) no acknowledgment, or no defence, and the period has expired
  ∧ (c.defaultOfAcknowledgment t ∨ c.defaultOfDefence t)
  -- (c) the claim has not been satisfied
  ∧ c.bars.claimSatisfied = false
  -- (d) no admission of all the money claimed with a request for time
  ∧ (c.moneyClaim && c.bars.admittedWithRequestForTime) = false

/-- r 12.12(6) adds nothing to Part 12 and r 6.17 where the claimant served:
if Part 12 allows default judgment, the court can be satisfied of everything
in r 12.12(6).

Modelling choice: r 12.12(6)(d) is read as applying only to money claims,
as r 12.3(3)(c) does. -/
theorem satisfied_of_mayObtain (c : Claim) (t : Date) (hs : c.claimantServed = true)
    (h : c.mayObtainDefaultJudgment t) : courtSatisfied c t false := by
  obtain ⟨-, hcert, hdef, hbars⟩ := h
  simp only [Bars.any, Bool.or_eq_false_iff] at hbars
  exact ⟨.inl (hcert hs), hdef, hbars.1.1.2, hbars.1.2⟩

/-- Conversely the court cannot be satisfied where a defence was filed
before judgment. -/
theorem not_satisfied_once_defence_filed (c : Claim) (t : Date) (p : Bool)
    (h : c.defenceBy t = true) : ¬ courtSatisfied c t p := by
  rintro ⟨-, (⟨-, h', -⟩ | ⟨-, h', -⟩), -⟩ <;> simp_all

/-- r 12.12(7)(a)–(b): the ways of service the paragraph lists. "(a) outside
the jurisdiction without leave under the Civil Jurisdiction and Judgments Act
1982, the 2005 Hague Convention, the Lugano Convention or the Judgments
Regulation; or (b) within the jurisdiction but when domiciled in Scotland or
Northern Ireland or in any other Convention territory or Member State".

[QA r12-12-7-10] The Lugano Convention (r 12.12(10)(f)), the Judgments
Regulation (Council Regulation (EC) No. 44/2001, r 12.12(10)(e)), "Convention
territory" (a territory to which "the Brussels Conventions or Lugano
Convention apply", r 12.12(10)(b)) and Member State domicile (determined
under "paragraphs 9 to 12 of Schedule 1 to the Civil Jurisdiction and
Judgments Order 2001", r 12.12(10)(a)(ii)) ceased to apply on 31 December
2020, apart from transitional cases, and that Schedule was omitted on that
date. S.I. 2019/521 had omitted the same wording from the former r 12.11;
S.I. 2022/101 Sch 2 put it in r 12.12(7) and (10).

[QA r12-12-7-the-act] r 12.12(7)(ii) reads "no other court has exclusive
jurisdiction under the Act, the 2005 Hague Convention, the Lugano Convention
or Judgments Regulation", and r 12.12(7)(iii) reads "properly served in
accordance with Article 20 of Schedule 1 to the Civil Jurisdiction and
Judgments Act, Article 9(c) of the 2005 Hague Convention, Article 26 of the
Lugano Convention, paragraph 15 of Schedule 4 to the Act, or Article 26 of
the Judgments Regulation". Part 12 does not define "the Act", and
(7)(iii) names the 1982 Act without its year. r 12.12(9)(d) uses "the Act"
again ("section 12(2) of the Act") for the State Immunity Act 1978.
Schedule 1 to the 1982 Act was omitted on 31 December 2020 by S.I. 2019/479
reg 53. The model reads "the Act" in (7) as the Civil Jurisdiction and
Judgments Act 1982 (`outWithoutLeave1982Act`). -/
inductive ServiceBasis127
  | outWithoutLeave1982Act
  | outWithoutLeaveHague2005
  | outWithoutLeaveLugano
  | outWithoutLeaveJudgmentsRegulation
  | withinDomiciledScotlandOrNI
  | withinDomiciledConventionTerritory
  | withinDomiciledMemberState
  /-- Any other service: r 12.12(7) does not apply. -/
  | other
  deriving DecidableEq, Repr

/-- r 12.12(7) applies to the service basis (read literally). -/
def ServiceBasis127.inR12_12_7 : ServiceBasis127 → Bool
  | .other => false
  | _ => true

/-- The basis rests on a regime that ceased to apply on 31 December 2020
(save in transitional cases). -/
def ServiceBasis127.restsOnEURegime : ServiceBasis127 → Bool
  | .outWithoutLeaveLugano | .outWithoutLeaveJudgmentsRegulation
  | .withinDomiciledConventionTerritory | .withinDomiciledMemberState => true
  | _ => false

/-- Read literally, r 12.12(7) still requires the extra evidence where the
defendant was served in England and Wales while domiciled in a Member State,
a basis that rests on the Judgments Regulation and Schedule 1 to the 2001
Order. -/
theorem r12_12_7_reaches_member_state :
    ServiceBasis127.withinDomiciledMemberState.inR12_12_7 = true ∧
      ServiceBasis127.withinDomiciledMemberState.restsOnEURegime = true := by
  decide

/-- The facts relevant to r 12.12(2)–(5) and (7)–(12) on an application. -/
structure ApplicationFacts where
  cases : ApplicationCases
  kind : Kind
  /-- r 12.12(3): the application is supported by evidence. -/
  evidence : Bool
  /-- r 12.12(4): a litigation friend has been appointed by the court. -/
  litigationFriendAppointed : Bool
  /-- r 12.12(5)(a): served under r 6.32(1)/6.33(2B) under the 1982 Act, the
  2005 Hague Convention or a jurisdiction clause. -/
  servedUnderConventionRules : Bool
  /-- r 12.12(5)(c): notice is required by another rule. -/
  noticeRequiredElsewhere : Bool
  /-- r 12.12(7): served out without leave under the 1982 Act etc., or within
  the jurisdiction while domiciled in Scotland, NI or a Convention territory
  or Member State: `ServiceBasis127.inR12_12_7` holds of the basis of
  service [QA r12-12-7-10]. -/
  conventionServiceCase : Bool
  /-- r 12.12(7)(i)–(iii): the evidence establishes power to hear the claim,
  no other court with exclusive jurisdiction, and proper service. -/
  powerToHear : Bool
  noExclusiveJurisdictionElsewhere : Bool
  properlyServedUnderConvention : Bool
  /-- r 12.12(9): in a case against a State, the evidence is by affidavit and
  sets out the grounds, the facts excepting the State from immunity (s 1 SIA
  1978), service through the FCDO (or as agreed), and expiry of the time for
  acknowledging.

  [QA r12-12-9] The rule reads "the evidence must be way of affidavit"; "by"
  is missing. The meaning is clear. -/
  affidavit : Bool
  groundsSetOut : Bool
  immunityExceptionShown : Bool
  /-- r 12.12(9)(c): "the claim was sent through the Foreign and Commonwealth
  Office to the Ministry of Foreign Affairs of the State" (or served in the
  manner agreed). The department has been the Foreign, Commonwealth and
  Development Office since 2020, before S.I. 2022/101 made this text
  [QA r12-12-9-c-d]. -/
  serviceThroughFCOShown : Bool
  timeExpiredShown : Bool
  /-- r 12.12(12): where delivery of goods is sought without the value
  alternative, the evidence identifies the goods, where they are believed to be and why
  specific delivery is sought. -/
  goodsWithoutValueAlternative : Bool
  goodsIdentified : Bool
  locationStated : Bool
  reasonStated : Bool
  deriving Repr

/-- r 12.12(5): the application may be made without notice. Applications
against a State are dealt with separately by r 12.12(8)(a); see
`ApplicationFacts.stateWithoutNotice`. -/
def ApplicationFacts.withoutNotice (a : ApplicationFacts) : Bool :=
  a.servedUnderConventionRules && a.kind == .inDefaultOfAcknowledgment
    && !a.noticeRequiredElsewhere

/-- r 12.12(8)(a): an application against a State for judgment in default of
acknowledgment of service may be made without notice (the court may still
direct that the application notice be served on the State). -/
def ApplicationFacts.stateWithoutNotice (a : ApplicationFacts) : Bool :=
  a.cases.state && a.kind == .inDefaultOfAcknowledgment

/-- r 12.12(3), (4), (7), (9), (12): whether the court has power to give
judgment on the application.

r 12.12(9) applies "On an application against a State" without limiting
itself to default of acknowledgment (contrast r 12.12(8)), so the State limb
here applies to both kinds of default. -/
abbrev ApplicationFacts.courtMayGiveJudgment (a : ApplicationFacts) : Prop :=
  -- (3) evidence for child / protected party / spouses in tort
  ((a.cases.childOrProtectedParty || a.cases.tortBetweenSpouses) = false ∨ a.evidence = true)
  -- (4) litigation friend appointed before judgment against a child or protected party
  ∧ (a.cases.childOrProtectedParty = false ∨ a.litigationFriendAppointed = true)
  -- (7) Convention cases where there is no acknowledgment
  ∧ ((a.conventionServiceCase && a.kind == .inDefaultOfAcknowledgment) = false ∨
      (a.powerToHear && a.noExclusiveJurisdictionElsewhere && a.properlyServedUnderConvention) = true)
  -- (9) States
  ∧ (a.cases.state = false ∨
      (a.affidavit && a.groundsSetOut && a.immunityExceptionShown && a.serviceThroughFCOShown
        && a.timeExpiredShown) = true)
  -- (12) specific delivery of goods
  ∧ (a.goodsWithoutValueAlternative = false ∨
      (a.goodsIdentified && a.locationStated && a.reasonStated) = true)

/-- r 12.12(4): no default judgment against a child or protected party until
the court has appointed a litigation friend. -/
theorem child_needs_litigation_friend (a : ApplicationFacts)
    (hc : a.cases.childOrProtectedParty = true) (hl : a.litigationFriendAppointed = false) :
    ¬ a.courtMayGiveJudgment := by
  rintro ⟨-, h, -⟩
  simp_all

/-- r 12.12(9): against a State, evidence not on affidavit is fatal,
whichever kind of default is relied on ("must be way of affidavit"
[QA r12-12-9]). -/
theorem state_needs_affidavit (a : ApplicationFacts) (hs : a.cases.state = true)
    (haff : a.affidavit = false) :
    ¬ a.courtMayGiveJudgment := by
  rintro ⟨-, -, -, h, -⟩
  simp_all

/-- r 12.12(9)(d): where the claim is sent through the FCDO, the rule says
the time for acknowledging service "is extended to two months"; the date is
computed from the date the claim is received at the State's Ministry of
Foreign Affairs.

Modelling choice: this follows the rule's wording, reading it as ending on
the corresponding date two months after receipt (r 2.10). That wording
misstates s 12(2) SIA 1978, under which the time "shall begin to run two
months after" receipt, so the ordinary period runs on top of the two months
[QA r12-12-9-d]. The text is from S.I. 2022/101 Sch 2. Under the
statute the last day is later than the date computed here, so an applicant
relying on the rule's wording could seek judgment too early. -/
def stateAosLastDay (receivedAtMinistry : Date) : Date := receivedAtMinistry.addMonths 2

example : stateAosLastDay (ofYMD 2025 12 31) = ofYMD 2026 2 28 := by decide

/-- s 12(2) State Immunity Act 1978: the time for acknowledging service
"shall begin to run two months after" the date of receipt, so the ordinary
period of `periodDays` days (fixed under Part 6 for service out of the
jurisdiction) is counted from the end of the two months. -/
def stateAosLastDayStatute (receivedAtMinistry : Date) (periodDays : Nat) : Date :=
  receivedAtMinistry.addMonths 2 + periodDays

/-- The statutory last day is later than the day the wording of
r 12.12(9)(d) gives, by the whole of the ordinary period. -/
theorem stateAosLastDay_before_statute (d : Date) (n : Nat) (h : 0 < n) :
    (stateAosLastDay d).num < (stateAosLastDayStatute d n).num := by
  simp only [stateAosLastDay, stateAosLastDayStatute, Date.add_num]; omega

/-- Where the claim is received on 31 December 2025 and the period is 22 days,
the rule's wording gives 28 February 2026 and the statute gives 22 March
2026. -/
example : stateAosLastDayStatute (ofYMD 2025 12 31) 22 = ofYMD 2026 3 22 := by decide

/-- r 12.12(2): evidence need not be served on a party who has failed to
acknowledge service. -/
def evidenceMustBeServedOn (partyAcknowledged : Bool) : Bool := partyAcknowledged

/-- r 12.12(11): a judgment for a foreign-currency sum is for that amount
"or the Sterling equivalent at the time of payment". -/
structure ForeignCurrencyJudgment where
  currency : String
  amount : Nat
  orSterlingEquivalentAtPayment : Bool := true
  deriving Repr

/-! ## Examples -/

/-- For a £5,000 debt claim with £1,000 paid on account, no payment terms
specified and interest under s 69 CCA 1984 at 8% (equal to the judgment rate)
properly claimed, judgment is for £4,000 plus £150 interest, payable
immediately. -/
def debtRequest : SpecifiedRequest where
  claimAmount := 500000
  paymentsMade := 100000
  specifiedPayment := none
  interest := ⟨true, true, true, 800, judgmentsActRateBp, true, 15000⟩

example : debtRequest.judgment = .sum 400000 15000 false .immediately := by decide

/-- If the same claim gives the rate as 9%, the interest is for the court to
decide (r 12.7(2)). -/
example : { debtRequest with interest := { debtRequest.interest with rateBp := 900 } }.judgment
    = .sum 400000 0 true .immediately := by decide

end Part12
end CPR
