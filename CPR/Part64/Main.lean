import CPR.Part26.Main

/-!
# CPR Part 64: Estates, Trusts and Charities

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/64> (stated to be up to
date to 14 December 2026), compared word by word with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part64>
(page "Updated: Monday, 30 January 2017"). The texts agree; the justice.gov.uk page already
reads "a Property, Trusts and Probate List of the Business and Property
Division" in r 64.1(3) (the wording substituted from 1 October 2026 by
S.I. 2026/817). The only differences are the section headings ("SECTION I:"
on legislation.gov.uk, "I" on justice.gov.uk) [QA b3-part64] and the
footnotes.

## Points in the official text

* Footnotes [QA part64-footnotes]: none of the three legislation.gov.uk
  footnotes matches its marker. The markers follow "Variation of Trusts Act
  1958", "Administration of Justice Act 1985" and "Charities Act 1993"; the
  footnotes printed are "1981 c. 54. Section 35A was inserted …", "1984 c. 28.
  Section 69 was amended …" and "1982 c. 27.". justice.gov.uk prints the
  correct footnotes.
* r 64.5(2), r 64.6 [QA r64-5-2-r64-6]: both texts still define "the Act" as
  "the Charities Act 1993", "charity proceedings" by "section 33(8) of the
  Act" and "the Commissioners" as "the Charity Commissioners for England and
  Wales", and r 64.6(1) still cites "section 33(5) of the Act". The 1993 Act
  was repealed and consolidated by the Charities Act 2011 (s 115 now governs
  charity proceedings) and the Commissioners were replaced by the Charity
  Commission. The references still take effect through the Interpretation Act
  1978 and the transitional provisions, but r 64.6(3)–(5) require "the
  Commissioners" to be made defendants and to file reasons, and no body of
  that name exists. The rule text is modelled as it stands; see
  `CharityApplication`.

**Beddoe applications.** The rules do not mention them. A trustee's
application for directions whether to bring, defend or pursue litigation is
dealt with in PD 64B (para 7, "Applications for directions whether or not to
take or defend or pursue litigation"); in the rules it is a claim "for the
court to determine any question arising in … the execution of a trust"
(r 64.2(a)(ii)). It is modelled as such (`beddoe`), so Section I (Part 8
claim form, parties) applies to it. The content of PD 64A and PD 64B
(e.g. prospective costs orders, PD 64A para 6) is not modelled here; PD 64A
is modelled in `CPR/PD/PD64A.lean` and PD 64B in `CPR/PD/PD64B.lean`.

| Rule | Subject | Status |
|---|---|---|
| r 64.1 | Contents; "trustees" includes executors and administrators; High Court claims in a Property, Trusts and Probate List | formalised |
| r 64.2 | Scope of Section I: questions, administration orders, Variation of Trusts Act 1958, s 48 AJA 1985 | formalised |
| r 64.3 | Section I claims by Part 8 claim form | formalised (linked to `Part08`) |
| r 64.4 | Parties: all trustees; non-consenting trustees as defendants; others; VTA settlors | formalised |
| r 64.5 | Section II scope and definitions | formalised (definitions as docstrings) |
| r 64.6 | Permission to take charity proceedings: 21 days, Part 8, Commissioners as defendants, statement of reasons, disposal | formalised |

Counts (6 rules): formalised 6, partial 0, structural 0, omitted 0.
-/

namespace CPR
namespace Part64

open Date Part02

/-! ## r 64.1: general -/

/-- r 64.1(1): the sections of the Part. -/
inductive Section
  /-- Claims relating to the administration of estates and trusts. -/
  | estatesAndTrusts
  /-- Charity proceedings. -/
  | charity
  deriving DecidableEq, Repr

/-- The capacity in which a person holds property. -/
inductive Capacity
  | trustee
  | executor
  | administrator
  | other
  deriving DecidableEq, Repr

/-- r 64.1(2): where appropriate, references to trustees include executors
and administrators. -/
def Capacity.isTrustee : Capacity → Bool
  | .trustee | .executor | .administrator => true
  | .other => false

/-- The list of the High Court in which proceedings are brought. -/
inductive HighCourtList
  /-- A Property, Trusts and Probate List of the Business and Property Division. -/
  | propertyTrustsProbate
  | other
  deriving DecidableEq, Repr

/-- r 64.1(3): all High Court proceedings to which Part 64 applies must be
brought in a Property, Trusts and Probate List of the Business and Property
Division. -/
abbrev properList (l : HighCourtList) : Prop := l = .propertyTrustsProbate

/-! ## r 64.2: scope of Section I -/

/-- The kinds of claim relevant to Part 64. -/
inductive ClaimKind
  /-- r 64.2(a)(i): a question arising in the administration of the estate of
  a deceased person. -/
  | estateQuestion
  /-- r 64.2(a)(ii): a question arising in the execution of a trust. -/
  | trustQuestion
  /-- r 64.2(b): an administration order (administration of an estate, or
  execution of a trust, under the direction of the court). -/
  | administrationOrder
  /-- r 64.2(c): a claim under the Variation of Trusts Act 1958. -/
  | variationOfTrusts
  /-- r 64.2(d): a claim under s 48 of the Administration of Justice Act 1985. -/
  | s48AJA1985
  /-- r 64.5: charity proceedings (Section II). -/
  | charityProceedings
  /-- Any other claim. -/
  | other
  deriving DecidableEq, Repr

/-- r 64.2: Section I applies. -/
def ClaimKind.sectionI : ClaimKind → Bool
  | .estateQuestion | .trustQuestion | .administrationOrder
  | .variationOfTrusts | .s48AJA1985 => true
  | _ => false

/-- r 64.1(1): the section, if any, of Part 64 governing the claim. -/
def ClaimKind.section? : ClaimKind → Option Section
  | .charityProceedings => some .charity
  | k => if k.sectionI then some .estatesAndTrusts else none

/-- A *Beddoe* application: trustees seek directions whether to bring, defend
or pursue litigation.

Modelling choice: the rules do not name it; it is a question arising in the
execution of a trust (r 64.2(a)(ii)), as PD 64B para 7 treats it (for an
estate, the same application by personal representatives would be
`estateQuestion`). -/
def beddoe : ClaimKind := .trustQuestion

/-! ## r 64.3: the Part 8 claim form -/

/-- r 64.3: a Section I claim must be made by issuing a Part 8 claim form. -/
abbrev properlyIssued (k : ClaimKind) (usedPart8 : Bool) : Prop :=
  k.sectionI = true → usedPart8 = true

/-- The r 8.1 question for a Part 64 claim. For a Section I claim, a rule
(r 64.3) requires the Part 8 procedure. -/
def part8Question (k : ClaimKind) (substantialDisputeOfFact : Bool) : Part08.Question :=
  ⟨if k.sectionI then .requiresOrPermits else .none, substantialDisputeOfFact⟩

/-- **A Section I claim uses Part 8 even if it involves a substantial dispute
of fact** (r 64.3 displaces the r 8.1(2) test). -/
theorem sectionI_part8_despite_dispute (k : ClaimKind) (h : k.sectionI = true) (b : Bool) :
    (part8Question k b).mayUsePart8 := by
  simp [part8Question, Part08.Question.mayUsePart8, h]

/-- **A Section I claim (including a Beddoe application) is on the
multi-track** while the Part 8 procedure governs it (r 64.3 with r 8.9(c)). -/
theorem sectionI_multi_track (s : Part08.Status) (h : s.part8Applies = true)
    (t : Track) : Part08.track s t = .multi :=
  Part26.part8_claim_multi s h t

/-- A Beddoe application is a Section I claim and must be issued by Part 8
claim form. -/
theorem beddoe_part8 : ¬ properlyIssued beddoe false := by decide

/-! ## r 64.4: parties -/

/-- The parties to a Section I claim. People are identified by numbers. -/
structure Parties where
  kind : ClaimKind
  /-- All the trustees (including executors and administrators, r 64.1(2)). -/
  trustees : List Nat
  claimants : List Nat
  defendants : List Nat
  /-- r 64.4(1)(b): whether the claim is made by trustees. -/
  claimByTrustees : Bool
  /-- r 64.4(1)(b): the trustees who consent to being claimants. -/
  consentingTrustees : List Nat
  /-- r 64.4(2): living persons who created the trust or provided property
  for its purposes. -/
  livingSettlors : List Nat
  /-- r 64.4(2): the court has directed otherwise. -/
  courtDirectsOtherwise : Bool
  deriving DecidableEq, Repr

/-- A person is a party (claimant or defendant). -/
abbrev Parties.isParty (p : Parties) (x : Nat) : Prop := x ∈ p.claimants ∨ x ∈ p.defendants

/-- r 64.4(1)(a)–(b): the trustee rules apply (Section I, other than a s 48
application). -/
def Parties.trusteeRulesApply (p : Parties) : Bool :=
  p.kind.sectionI && p.kind != .s48AJA1985

/-- r 64.4(1)(a)–(b): all the trustees are parties, and (in a claim by
trustees) any trustee not consenting to be a claimant is a defendant. -/
abbrev Parties.trusteesJoined (p : Parties) : Prop :=
  p.trusteeRulesApply = true →
    (∀ t ∈ p.trustees, p.isParty t) ∧
    (p.claimByTrustees = true → ∀ t ∈ p.trustees, t ∉ p.consentingTrustees → t ∈ p.defendants)

/-- r 64.4(2): in a Variation of Trusts Act claim, unless the court directs
otherwise, every living settlor or provider of trust property is a party. -/
abbrev Parties.settlorsJoined (p : Parties) : Prop :=
  p.kind = .variationOfTrusts → p.courtDirectsOtherwise = false →
    ∀ s ∈ p.livingSettlors, p.isParty s

/-- r 64.4(1)(a)–(b) and (2): the mandatory party requirements are met.
(1)(c) only confers a power on the claimant (`mayJoin`). -/
def Parties.compliant (p : Parties) : Prop := p.trusteesJoined ∧ p.settlorsJoined

instance (p : Parties) : Decidable p.compliant := instDecidableAnd

/-- r 64.4(1)(c): the claimant may join a person with an interest in or claim
against the estate, or an interest under the trust, whom it is appropriate to
join having regard to the nature of the order sought. -/
abbrev mayJoin (hasInterestOrClaim appropriate : Bool) : Prop :=
  hasInterestOrClaim = true ∧ appropriate = true

/-- **A Section I claim that leaves out a trustee is defective**
(r 64.4(1)(a)), unless it is a s 48 application. -/
theorem missing_trustee (p : Parties) (h : p.trusteeRulesApply = true) (t : Nat)
    (ht : t ∈ p.trustees) (hn : ¬ p.isParty t) : ¬ p.compliant :=
  fun hc => hn ((hc.1 h).1 t ht)

/-- **A trustee who will not join as claimant must be a defendant**
(r 64.4(1)(b)): a claim by trustees which names a dissenting trustee only as
a claimant is defective. -/
theorem dissenting_trustee_defendant (p : Parties) (h : p.trusteeRulesApply = true)
    (hb : p.claimByTrustees = true) (t : Nat) (ht : t ∈ p.trustees)
    (hc : t ∉ p.consentingTrustees) (hd : t ∉ p.defendants) : ¬ p.compliant :=
  fun hcomp => hd ((hcomp.1 h).2 hb t ht hc)

/-- r 64.4(1): a s 48 application is exempt from the trustee rules. -/
theorem s48_exempt (p : Parties) (h : p.kind = .s48AJA1985) : p.trusteeRulesApply = false := by
  simp [Parties.trusteeRulesApply, h]

/-- r 64.4(2): in a Variation of Trusts Act claim, a living settlor must be a
party unless the court directs otherwise. -/
theorem settlor_required (p : Parties) (hk : p.kind = .variationOfTrusts)
    (hd : p.courtDirectsOtherwise = false) (s : Nat) (hs : s ∈ p.livingSettlors)
    (hn : ¬ p.isParty s) : ¬ p.compliant :=
  fun hc => hn (hc.2 hk hd s hs)

/-- Trustees 1, 2 and 3 seek directions (a Beddoe application); trustee 3
declines to be a claimant and is a defendant with beneficiary 4. The parties
comply with r 64.4. If trustee 3 is named as a claimant instead, they do not. -/
example : (⟨beddoe, [1, 2, 3], [1, 2], [3, 4], true, [1, 2], [], false⟩ : Parties).compliant ∧
    ¬ (⟨beddoe, [1, 2, 3], [1, 2, 3], [4], true, [1, 2], [], false⟩ : Parties).compliant := by
  decide

/-- A variation of trusts claim omitting the living settlor (5) is defective
unless the court directs otherwise. -/
example : ¬ (⟨.variationOfTrusts, [1], [1], [4], true, [1], [5], false⟩ : Parties).compliant ∧
    (⟨.variationOfTrusts, [1], [1], [4], true, [1], [5], true⟩ : Parties).compliant := by
  decide

/-! ## r 64.5: Section II, charity proceedings

r 64.5(2): "the Act" is the Charities Act 1993; "charity proceedings" has the
meaning in s 33(8) of that Act; "the Commissioners" are the Charity
Commissioners for England and Wales. The 1993 Act is now the Charities Act
2011 (s 115(8)) and the Commissioners are now the Charity Commission
[QA r64-5-2-r64-6].
-/

/-- r 64.5(1): Section II applies to charity proceedings. -/
theorem charity_section (k : ClaimKind) (h : k = .charityProceedings) :
    k.section? = some .charity := by
  subst h; rfl

/-! ## r 64.6: permission to take charity proceedings -/

/-- An application to the High Court under s 33(5) of the Act for permission
to start charity proceedings.

[QA r64-5-2-r64-6] "section 33(5) of the Act" is now s 115(5) of the
Charities Act 2011, and "the Commissioners" are now the Charity Commission.
Modelling choice: `commissionersDefendants` and the refusal by "the
Commissioners" are read as referring to the Charity Commission, through the
Interpretation Act 1978 and the transitional provisions. -/
structure CharityApplication where
  /-- The day the Commissioners refused an order authorising proceedings. -/
  refusal : Date
  /-- The day the application was made. -/
  made : Date
  /-- (2): made by issuing a Part 8 claim form. -/
  part8ClaimForm : Bool
  /-- (2): the claim form contains the information in PD 64A. -/
  pd64AInformation : Bool
  /-- (3): the Commissioners are defendants. -/
  commissionersDefendants : Bool
  deriving DecidableEq, Repr

/-- r 64.6(1): made within 21 days after the refusal. -/
abbrev CharityApplication.inTime (cal : Calendar) (a : CharityApplication) : Prop :=
  withinDaysAfter cal 21 a.refusal a.made

/-- r 64.6(1)–(3): the application is properly made. -/
abbrev CharityApplication.properlyMade (cal : Calendar) (a : CharityApplication) : Prop :=
  a.inTime cal ∧ a.part8ClaimForm = true ∧ a.pd64AInformation = true ∧
    a.commissionersDefendants = true

/-- r 64.6(1): 21 days is over 5, so the application is in time exactly when
made no later than the 21st day after the refusal. -/
theorem inTime_iff (cal : Calendar) (a : CharityApplication) :
    a.inTime cal ↔ a.refusal.num ≤ a.made.num ∧ a.made.num ≤ a.refusal.num + 21 :=
  withinDaysAfter_long cal (by decide) _ _

/-- **An application made on the 22nd day after the refusal is out of time**,
whatever else is in order. -/
theorem day_22_late (cal : Calendar) (a : CharityApplication)
    (h : a.made.num = a.refusal.num + 22) : ¬ a.properlyMade cal := by
  rintro ⟨hi, -⟩
  rw [inTime_iff] at hi
  omega

/-- r 64.6(3): the claim form need not be served on the Commissioners or on
anyone else. -/
def serviceRequired : Bool := false

/-- r 64.6(4)–(5): the judge may direct the Commissioners to file a written
statement of their reasons; the court serves a copy of any statement filed on
the applicant. -/
def courtServesStatementOnApplicant (statementFiled : Bool) : Bool := statementFiled

/-- r 64.6(6): how the judge disposes of the application. -/
inductive Disposal
  /-- (a) give permission without a hearing. -/
  | permissionWithoutHearing
  /-- (b) fix a hearing. -/
  | fixHearing
  /-- Refuse permission without a hearing. -/
  | refusalWithoutHearing
  deriving DecidableEq, Repr

/-- r 64.6(6): the judge may either give permission without a hearing or fix
a hearing.

Modelling choice: "either … or" is read as exhaustive, so permission cannot
be refused on the papers. -/
abbrev permittedDisposal (d : Disposal) : Prop :=
  d = .permissionWithoutHearing ∨ d = .fixHearing

/-- **Permission to take charity proceedings is never refused without a
hearing** (on the exhaustive reading of r 64.6(6)). -/
theorem no_refusal_on_papers : ¬ permittedDisposal .refusalWithoutHearing := by decide

/-- If the Commissioners refused on Tuesday 1 December 2026, the last day for
the application is Tuesday 22 December 2026 (the Christmas holidays do not
affect a 21-day period), and an application on Wednesday 23 December is late. -/
example :
    (⟨Date.ofYMD 2026 12 1, Date.ofYMD 2026 12 22, true, true, true⟩ :
      CharityApplication).properlyMade Calendar.englandWales ∧
    ¬ (⟨Date.ofYMD 2026 12 1, Date.ofYMD 2026 12 23, true, true, true⟩ :
      CharityApplication).properlyMade Calendar.englandWales := by
  decide

end Part64
end CPR
