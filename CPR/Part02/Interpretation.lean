import CPR.Part21.Main

/-!
# CPR Part 2: application and interpretation of the Rules (rr 2.1–2.7)

The time rules of this Part (rr 2.8–2.11) are in `CPR/Part02/Time.lean`;
this file covers the rest.

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/2>, compared
with <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part02>,
page "Updated: Sunday, 1 October 2023" (see "Source check" below).

| Rule | Title | Status |
|---|---|---|
| 2.1 | Application of the Rules | formalised: the three courts, the seven excluded kinds of proceedings with their enactments, the "applied by another enactment" saving, companies proceedings (r 2.1(3)), proceedings governed by Online Procedure Rules (r 2.1(4)) |
| 2.2 | The glossary | structural: (1) is interpretive only; the four unmarked glossary words of (3) are listed |
| 2.3 | Interpretation | partial: modelled are civil restraint order, claim for personal injuries, claimant, defendant, court officer, defendant's home court, filing, judge, jurisdiction, legal representative, statement of case, child (r 21.1(2), `Part21.isChildOn`) and "the court" (r 2.3(3)); pure cross-references (Business and Property Division / BPD DR / Business and Property Division at the Rolls Building, CCR, RSC, judge of the County Court, litigation friend, MyHMCTS, Online Procedure Rules, preferred hearing centre, protected party, statement of value, summary judgment, tape recorded) and (1A)–(2) are recorded in docstrings only; "justices' legal adviser" is not modelled; "designated money claim" was omitted from r 2.3(1) by S.I. 2014/407 (modelled below as in force before 22 Apr 2014, marked revoked) |
| 2.4 | Power to perform an act of the court | formalised (which judges may act; legal advisers under PD 2E as a flag, which `PD02E.toCourtAct` in `CPR/PD/PD02E.lean` computes) |
| 2.5 | Court staff | formalised (formal or administrative acts; fee condition) |
| 2.6 | Court documents to be sealed | formalised |
| 2.7 | Court's discretion as to where it deals with cases | structural |
| 2.8–2.11 | Time | see `CPR/Part02/Time.lean` |

## Source check

<https://www.legislation.gov.uk/uksi/1998/3132/part/2> states that Part 2
is "up to date with all changes known to be in force on or before
13 December 2026" (most other Parts: 14 December 2026). The only
outstanding changes listed are rr 77.1A(c) and 77.2A (S.I. 2026/97), outside
Part 2. Differences from the justice.gov.uk page (Updated 1 October 2023)
and other points; what is modelled follows the legislation.gov.uk text:
* r 2.1(1), (4): "and (4)" and the new r 2.1(4) (proceedings governed by
  Online Procedure Rules) inserted by S.I. 2026/97, in force 7 Sep 2026
  (S.I. 2026/716); not on the justice.gov.uk page
  [QA r2-1-1-4-r2-3-1-opr]. Modelled by `Proceedings.governedByOPR` and
  `Proceedings.appliedByOPRProvision` in `rulesApply`.
* r 2.1(2) table: row 5 (family) enactment is s 75 Courts Act 2003 (not
  s 40 Matrimonial and Family Proceedings Act 1984), and row 6 (adoption)
  is s 141 Adoption and Children Act 2002 or s 75 Courts Act 2003 (the
  Adoption Act 1976 s 66 alternative omitted), both by S.I. 2011/1045.
  `ExcludedKind.enactments` follows this. The justice.gov.uk page prints
  rows 5 and 6 as they stood before 2011 [QA r2-1-2-table-rows5-6-justice].
  On legislation.gov.uk row 6 begins with a stray "or", which art 18(b)(i)
  of S.I. 2011/1045 omitted [QA r2-1-2-table-row6].
* r 2.1(2) table, row 2: both sources print "Supreme Court Act 1981". By
  Constitutional Reform Act 2005 Sch 11 para 1(2) and s 140(1)(c) the words
  have read "Senior Courts Act 1981" since 1 Oct 2009; legislation.gov.uk
  has not applied the change [QA r2-1-2-table-row2].
* r 2.1(2) table: the justice.gov.uk page runs footnote numbers into the
  Act years ("Supreme Court Act 19812") [QA b3-part2].
* [QA r2-1-3-a-footnote] r 2.1(3)(a): on legislation.gov.uk the footnote
  marker after "the Companies Act 1985" is "(2)" and links to "1981 c. 54",
  the footnote to row 2 of the r 2.1(2) table. S.I. 2022/783 r 3(2), which
  inserted r 2.1(3), has the marker "(1)" there and the footnote "1985 c. 6."
  The justice.gov.uk page prints "(a )the Companies Act 1985(1);" and has no
  footnote for the Act. The footnote has no effect on `companiesPDApplies`.
* r 2.3(1): "designated money claim" omitted by S.I. 2014/407 r 5(a)(ii)
  (22 Apr 2014); the justice.gov.uk page still prints it
  [QA r2-3-1-designated-money-claim]. It is marked revoked below.
* r 2.3(1): "Online Procedure Rules" defined (rules made under Chapter 2 of
  the Judicial Review and Courts Act 2022), S.I. 2026/97 (7 Sep 2026); not
  on the justice.gov.uk page [QA r2-1-1-4-r2-3-1-opr].
* r 2.3(1): "justices' legal adviser" (inserted by S.I. 2020/100 Sch
  para 5(2), in force 6 Apr 2020) is not on the justice.gov.uk page
  [QA r2-3-1-justices-legal-adviser]. It is not modelled.
* r 2.3(1): "jurisdiction" means, "unless the context otherwise requires"
  (justice.gov.uk: "unless the context requires otherwise"); r 2.5(2) "a
  Fees Order" (justice.gov.uk: "a fees order") [QA b3-part2].
* r 2.3(1): "Business and Property Division at the Rolls Building", "BPD DR"
  and "Business and Property Division" (meanings in r 57A.1) inserted by
  S.I. 2026/817 (1 Oct 2026); already on the justice.gov.uk page.
* r 2.5 note: legislation.gov.uk prints "(Rule 3.2 allows a court officer to
  refer a matter for judicial decision taking any step)"; justice.gov.uk has
  "… for judicial decision before taking any step". justice.gov.uk is right:
  S.I. 2022/783 r 3(6) substituted "a matter for judicial decision" for "to
  a judge" only, and did not touch "before", so legislation.gov.uk has
  dropped a word [QA r2-5-note]. The note is not modelled.
* rr 2.3 ("judge") and 2.4(1)(a) (ICC Judge), as substituted by
  S.I. 2024/839, are the same in both sources.
-/

namespace CPR
namespace Part02

/-! ## r 2.1: application of the Rules -/

/-- Courts, for the purposes of r 2.1(1) and r 2.4. -/
inductive Court
  | countyCourt
  | highCourt
  /-- The Civil Division of the Court of Appeal. -/
  | courtOfAppealCivil
  /-- The Criminal Division of the Court of Appeal. -/
  | courtOfAppealCriminal
  | courtOfProtection
  /-- Any other court or tribunal (Crown Court, magistrates' courts,
  tribunals, ...). -/
  | other
  deriving DecidableEq, Repr

/-- r 2.1(1): the courts in whose proceedings the Rules apply. -/
def Court.inScope : Court → Bool
  | .countyCourt | .highCourt | .courtOfAppealCivil => true
  | _ => false

/-- An enactment under which rules may be made (second column of the
r 2.1(2) table). -/
structure Enactment where
  act : String
  year : Nat
  provision : String
  deriving DecidableEq, Repr

/-- r 2.1(2): the seven kinds of proceedings to which the Rules do not apply
(first column of the table). -/
inductive ExcludedKind
  /-- 1. Insolvency proceedings. The Practice Direction on Insolvency
  Proceedings is modelled in `CPR/PD/PDInsolvency/`; its
  `PDInsolvency.insolvency_excluded_from_CPR` restates this exclusion. -/
  | insolvency
  /-- 2. Non-contentious or common form probate proceedings. -/
  | nonContentiousProbate
  /-- 3. Proceedings in the High Court when acting as a Prize Court. -/
  | prizeCourt
  /-- 4. Proceedings before the Court of Protection. -/
  | courtOfProtection
  /-- 5. Family proceedings. -/
  | family
  /-- 6. Adoption proceedings. -/
  | adoption
  /-- 7. Election petitions in the High Court. -/
  | electionPetition
  deriving DecidableEq, Repr

namespace ExcludedKind

def all : List ExcludedKind :=
  [insolvency, nonContentiousProbate, prizeCourt, courtOfProtection, family, adoption,
    electionPetition]

theorem mem_all (k : ExcludedKind) : k ∈ all := by cases k <;> decide

theorem all_length : all.length = 7 := rfl

/-- r 2.1(2), second column: the enactments under which rules may be made for
each excluded kind. Adoption has two alternatives.

Rows 5 and 6 follow legislation.gov.uk. S.I. 2011/1045 art 18 substituted
"Courts Act 2003, s.75" in row 5 (for s 40 Matrimonial and Family
Proceedings Act 1984), omitted the Adoption Act 1976 s 66 alternative in
row 6 and added "or Courts Act 2003, s.75" there; row 6 cites s 141 of the
2002 Act (S.I. 2005/3515).

[QA r2-1-2-table-rows5-6-justice] The justice.gov.uk page prints rows 5 and
6 as they stood before 2011: row 5 "Matrimonial and Family Proceedings Act
19845, s.40", row 6 "Adoption Act 19766, s.66 or Adoption and Children Act
2002, s.141(c)7.", with a stray "(c)".

[QA r2-1-2-table-row6] On legislation.gov.uk the enactments column of row 6
begins with a stray "or": "… or Adoption and Children Act 2002, s.141 or
Courts Act 2003, s.75". Art 18(b)(i) of S.I. 2011/1045 says: omit "Adoption
Act 1976, s.66(1) or". The "(1)" is the Order's footnote marker (the
footnote records the repeal of s 66), so the words omitted are "Adoption Act
1976, s.66 or". They matched the row: S.I. 2005/3515 r 3 had inserted "or
Adoption and Children Act 2002, s.141" after "Adoption Act 1976, s.66". The
text in force therefore has no leading "or". legislation.gov.uk shows only
"Adoption Act 1976, s.66" as omitted and keeps the "or" that begins the
words inserted in 2005 (annotations F8 and F9 on the Part 2 page). The list
here is the text in force, two alternatives with no leading "or".

[QA r2-1-2-table-row2] Row 2: both sites print "Supreme Court Act 1981(2),
s.127". Constitutional Reform Act 2005 Sch 11 para 1(2), read with
s 140(1)(c), substituted "Senior Courts Act 1981" for those words in any
enactment, including subordinate legislation, from 1 Oct 2009, so the text
in force reads "Senior Courts Act 1981"; legislation.gov.uk has not applied
the change. Modelling choice: the string follows the printed wording; the
Act is the same. -/
def enactments : ExcludedKind → List Enactment
  | insolvency => [⟨"Insolvency Act", 1986, "ss 411 and 412"⟩]
  | nonContentiousProbate => [⟨"Supreme Court Act", 1981, "s 127"⟩]
  | prizeCourt => [⟨"Prize Courts Act", 1894, "s 3"⟩]
  | courtOfProtection => [⟨"Mental Capacity Act", 2005, "s 51"⟩]
  | family => [⟨"Courts Act", 2003, "s 75"⟩]
  | adoption => [⟨"Adoption and Children Act", 2002, "s 141"⟩, ⟨"Courts Act", 2003, "s 75"⟩]
  | electionPetition => [⟨"Representation of the People Act", 1983, "s 182"⟩]

/-- Every excluded kind has at least one rule-making enactment. -/
theorem enactments_ne_nil (k : ExcludedKind) : k.enactments ≠ [] := by
  cases k <;> simp [enactments]

end ExcludedKind

/-- The facts about proceedings that decide whether the Rules apply. -/
structure Proceedings where
  court : Court
  /-- Which r 2.1(2) kind, if any, the proceedings are. -/
  excludedKind : Option ExcludedKind
  /-- Whether another enactment applies the Rules to these proceedings
  (r 2.1(2), "except to the extent that they are applied ... by another
  enactment").

  Modelling choice: the "extent" of such application is collapsed to a
  single flag: `true` means the Rules (or the part of them in issue) have
  been applied. -/
  appliedByOtherEnactment : Bool
  /-- r 2.1(3): proceedings under the Companies Act 1985, the Companies Act
  2006 or other legislation relating to companies and LLPs. -/
  companiesLegislation : Bool
  /-- r 2.1(4): the proceedings are governed by Online Procedure Rules
  (r 2.3(1): rules made under Chapter 2 of the Judicial Review and Courts
  Act 2022).

  [QA r2-1-1-4-r2-3-1-opr] r 2.1(4) and the definition of "Online
  Procedure Rules" were inserted by S.I. 2026/97, in force 7 Sep 2026
  (S.I. 2026/716). The justice.gov.uk page still reads "Subject to
  paragraph (2), these Rules apply…" and has neither. -/
  governedByOPR : Bool
  /-- r 2.1(4)(a)–(c): the Rules (or the part of them in issue) are applied
  to such proceedings by (a) the Online Procedure Rules, (b) practice
  directions under para 1 of Sch 3 to the Judicial Review and Courts Act
  2022, or (c) regulations under s 21(1)(b) of that Act.

  Modelling choice: as for `appliedByOtherEnactment`, the extent of the
  application is collapsed to a single flag. -/
  appliedByOPRProvision : Bool
  deriving DecidableEq, Repr

namespace Proceedings

/-- r 2.1(1)–(2), (4): whether the Rules apply to the proceedings.

The third conjunct models r 2.1(4) (Online Procedure Rules), inserted by
S.I. 2026/97 (in force 7 Sep 2026) and not printed on justice.gov.uk
[QA r2-1-1-4-r2-3-1-opr].

Modelling choice: r 2.1(3) (companies proceedings) is read as confirming,
not extending, r 2.1(1): it does not take insolvency proceedings outside the
r 2.1(2) exclusion, and does not bring proceedings outside the three courts
within the Rules. Its effect is that the relevant practice direction governs
such proceedings (`companiesPDApplies`). -/
abbrev rulesApply (p : Proceedings) : Prop :=
  p.court.inScope = true ∧ (p.excludedKind = none ∨ p.appliedByOtherEnactment = true) ∧
    (p.governedByOPR = false ∨ p.appliedByOPRProvision = true)

/-- r 2.1(3): the Rules apply to companies proceedings subject to the
relevant practice direction. -/
abbrev companiesPDApplies (p : Proceedings) : Prop :=
  p.rulesApply ∧ p.companiesLegislation = true

/-- Ordinary civil proceedings in the County Court, High Court or Civil
Division of the Court of Appeal, not governed by Online Procedure Rules, are
governed by the Rules.

Hypothesis `ho` reflects r 2.1(4) (inserted by S.I. 2026/97). -/
theorem rulesApply_ordinary (p : Proceedings) (hc : p.court.inScope = true)
    (hk : p.excludedKind = none) (ho : p.governedByOPR = false) : p.rulesApply :=
  ⟨hc, Or.inl hk, Or.inl ho⟩

/-- Proceedings of an excluded kind are outside the Rules unless another
enactment applies them, whatever court they are in. -/
theorem excluded_outside (p : Proceedings) (k : ExcludedKind) (hk : p.excludedKind = some k)
    (ha : p.appliedByOtherEnactment = false) : ¬ p.rulesApply := by
  rintro ⟨-, h | h, -⟩ <;> simp_all

/-- The Rules never govern proceedings in the Criminal Division of the Court
of Appeal or in courts other than the three named in r 2.1(1). -/
theorem outside_courts (p : Proceedings) (h : p.court.inScope = false) : ¬ p.rulesApply := by
  rintro ⟨h', -⟩; simp_all

/-- r 2.1(4): proceedings governed by Online Procedure Rules are outside the
Rules except so far as the Online Procedure Rules, a practice direction under
Sch 3 para 1 to the Judicial Review and Courts Act 2022 or regulations under
s 21(1)(b) of that Act apply them, whatever court they are in. -/
theorem opr_outside (p : Proceedings) (ho : p.governedByOPR = true)
    (ha : p.appliedByOPRProvision = false) : ¬ p.rulesApply := by
  rintro ⟨-, -, h | h⟩ <;> simp_all

theorem court_inScope_iff (c : Court) :
    c.inScope = true ↔ c = .countyCourt ∨ c = .highCourt ∨ c = .courtOfAppealCivil := by
  cases c <;> simp [Court.inScope]

end Proceedings

/-- Family proceedings in the High Court are outside the Rules unless applied
by another enactment. -/
example : ¬ (Proceedings.rulesApply ⟨.highCourt, some .family, false, false, false, false⟩) := by
  decide

/-- A Companies Act 2006 claim in the High Court is within the Rules,
subject to the relevant practice direction. -/
example : Proceedings.companiesPDApplies ⟨.highCourt, none, false, true, false, false⟩ := by decide

/-- A County Court money claim governed by Online Procedure Rules is outside
the CPR (r 2.1(4)) unless those rules (or a JRCA 2022 practice direction or
regulations) apply them; if they do, the CPR apply to that extent. -/
example : ¬ (Proceedings.rulesApply ⟨.countyCourt, none, false, false, true, false⟩) := by decide
example : Proceedings.rulesApply ⟨.countyCourt, none, false, false, true, true⟩ := by decide

/-! ## r 2.2: the glossary

r 2.2(1): the glossary is a guide only and gives no expression a meaning it
does not have in the general law. r 2.2(2): glossary words are marked
"(GL)", except (r 2.2(3)) the four frequently used words below. -/

/-- r 2.2(3): glossary words not followed by "(GL)". -/
def unmarkedGlossaryWords : List String := ["counterclaim", "damages", "practice form", "service"]

/-! ## r 2.3: definitions -/

/-! ### Claimant and defendant -/

/-- A claim, as made by some persons against others. Counterclaims and other
additional claims are claims too (Part 20). -/
structure Claim (Person : Type) where
  /-- The persons making the claim. -/
  makers : List Person
  /-- The persons against whom the claim is made. -/
  against : List Person

namespace Claim

variable {Person : Type} [DecidableEq Person]

/-- r 2.3(1): "claimant" means a person who makes a claim. -/
def isClaimant (c : Claim Person) (p : Person) : Bool := c.makers.contains p

/-- r 2.3(1): "defendant" means a person against whom a claim is made. -/
def isDefendant (c : Claim Person) (p : Person) : Bool := c.against.contains p

/-- A counterclaim by the given defendants against the given claimants. -/
def counterclaim (byDefendants againstClaimants : List Person) : Claim Person :=
  ⟨byDefendants, againstClaimants⟩

/-- Because "claimant" and "defendant" are defined by reference to a claim,
a defendant who counterclaims is the claimant in respect of the
counterclaim, and the original claimant is its defendant. -/
theorem counterclaim_roles (c : Claim Person) (d p : Person)
    (hd : c.isDefendant d = true) (hp : c.isClaimant p = true) :
    (counterclaim c.against c.makers).isClaimant d = true ∧
      (counterclaim c.against c.makers).isDefendant p = true :=
  ⟨hd, hp⟩

end Claim

/-! ### Statement of case -/

/-- r 2.3(1)(a): the documents that are statements of case. -/
inductive BaseStatement
  | claimForm
  /-- Particulars of claim, where these are not included in a claim form
  (particulars included in the claim form are part of the claim form). -/
  | particularsOfClaim
  | defence
  | counterclaim
  /-- Any additional claim other than a counterclaim (Part 20). -/
  | otherAdditionalClaim
  | replyToDefence
  deriving DecidableEq, Repr

namespace BaseStatement

def all : List BaseStatement :=
  [claimForm, particularsOfClaim, defence, counterclaim, otherAdditionalClaim, replyToDefence]

theorem mem_all (b : BaseStatement) : b ∈ all := by cases b <;> decide

theorem all_length : all.length = 6 := rfl

/-- The additional claims within the definition: a counterclaim or other
additional claim. -/
def isAdditionalClaim : BaseStatement → Bool
  | counterclaim | otherAdditionalClaim => true
  | _ => false

end BaseStatement

/-- How further information came to be given (r 2.3(1)(b)). -/
inductive FurtherInfoBasis
  | voluntary
  /-- By court order under r 18.1. -/
  | courtOrderR18_1
  deriving DecidableEq, Repr

/-- r 2.3(1): a statement of case is one of the r 2.3(1)(a) documents or
(r 2.3(1)(b)) further information given in relation to one of them,
voluntarily or by order under r 18.1. -/
inductive StatementOfCase
  | base (k : BaseStatement)
  | furtherInformation (about : BaseStatement) (basis : FurtherInfoBasis)
  deriving DecidableEq, Repr

namespace StatementOfCase

/-- The listed document a statement of case is, or relates to. -/
def kind : StatementOfCase → BaseStatement
  | base k => k
  | furtherInformation k _ => k

/-- Every statement of case is, or is further information about, one of the
six documents listed in r 2.3(1)(a). -/
theorem kind_mem (s : StatementOfCase) : s.kind ∈ BaseStatement.all := BaseStatement.mem_all _

/-- Every statement of case is either a listed document or further
information given voluntarily or under r 18.1. -/
theorem cases_listed (s : StatementOfCase) :
    (∃ k ∈ BaseStatement.all, s = base k) ∨
      (∃ k ∈ BaseStatement.all, s = furtherInformation k .voluntary ∨
        s = furtherInformation k .courtOrderR18_1) := by
  cases s with
  | base k => exact Or.inl ⟨k, BaseStatement.mem_all k, rfl⟩
  | furtherInformation k b =>
    refine Or.inr ⟨k, BaseStatement.mem_all k, ?_⟩
    cases b
    · exact Or.inl rfl
    · exact Or.inr rfl

end StatementOfCase

/-- The statements of case a claimant files to start a claim: the claim form,
and the particulars if they are not in the claim form. -/
def statementsOnIssue (particularsInClaimForm : Bool) : List StatementOfCase :=
  if particularsInClaimForm then [.base .claimForm]
  else [.base .claimForm, .base .particularsOfClaim]

/-! ### Legal representative -/

/-- r 2.3(1): the five kinds of person who can be a legal representative. -/
inductive LegalRepKind
  | barrister
  | solicitor
  | solicitorsEmployee
  /-- A manager of a body recognised under s 9 Administration of Justice
  Act 1985. -/
  | managerOfRecognisedBody
  /-- A person authorised under the Legal Services Act 2007 to conduct
  litigation. -/
  | authorisedLitigator
  deriving DecidableEq, Repr

def LegalRepKind.all : List LegalRepKind :=
  [.barrister, .solicitor, .solicitorsEmployee, .managerOfRecognisedBody, .authorisedLitigator]

theorem LegalRepKind.mem_all (k : LegalRepKind) : k ∈ LegalRepKind.all := by cases k <;> decide

/-- A person, so far as relevant to being a legal representative. -/
structure Representative where
  /-- Which r 2.3(1) category, if any, the person falls into. -/
  kind : Option LegalRepKind
  /-- Instructed to act for a party in relation to proceedings. -/
  instructedForParty : Bool
  deriving DecidableEq, Repr

/-- r 2.3(1): "legal representative" means a person of one of the five kinds
"who has been instructed to act for a party in relation to proceedings". -/
abbrev Representative.isLegalRepresentative (r : Representative) : Prop :=
  r.kind.isSome = true ∧ r.instructedForParty = true

/-- A solicitor not instructed for a party is not a "legal representative". -/
example : ¬ (Representative.mk (some .solicitor) false).isLegalRepresentative := by decide

/-- A lay person (e.g. a McKenzie friend) is never a legal representative. -/
theorem lay_not_legalRep (b : Bool) : ¬ (Representative.mk none b).isLegalRepresentative := by
  simp

/-! ### Civil restraint orders -/

/-- r 2.3(1): the three kinds of civil restraint order, by what they
restrain a party from doing. -/
inductive CivilRestraintOrder
  /-- Making any further applications in current proceedings. -/
  | limited
  /-- Issuing certain claims or making certain applications in specified
  courts. -/
  | extended
  /-- Issuing any claim or making any application in specified courts. -/
  | general
  deriving DecidableEq, Repr

/-- A step a restrained party might take. -/
structure Step where
  /-- An application in the proceedings in which the order was made
  (as opposed to a new claim). -/
  applicationInCurrentProceedings : Bool
  /-- The step is in one of the courts specified in the order. -/
  inSpecifiedCourt : Bool
  /-- The step is of a kind ("certain claims or applications") identified
  in an extended order. -/
  ofSpecifiedKind : Bool
  deriving DecidableEq, Repr

/-- r 2.3(1): whether the order restrains the step.

Modelling choice: "current proceedings" for a limited order are the
proceedings in which it was made, in whatever court they are. -/
def CivilRestraintOrder.restrains : CivilRestraintOrder → Step → Bool
  | .limited, s => s.applicationInCurrentProceedings
  | .extended, s => s.inSpecifiedCourt && s.ofSpecifiedKind
  | .general, s => s.inSpecifiedCourt

/-- Anything restrained by an extended order is restrained by a general
order covering the same courts. -/
theorem extended_le_general (s : Step) (h : CivilRestraintOrder.extended.restrains s = true) :
    CivilRestraintOrder.general.restrains s = true := by
  simp only [CivilRestraintOrder.restrains, Bool.and_eq_true] at *; exact h.1

/-! ### Claim for personal injuries -/

/-- Kinds of harm for which damages may be claimed. -/
inductive Harm
  | bodilyInjury
  /-- r 2.3(1): "personal injuries" includes any disease ... -/
  | disease
  /-- ... and any impairment of a person's physical or mental condition. -/
  | physicalImpairment
  | mentalImpairment
  | death
  | propertyDamage
  | financialLoss
  deriving DecidableEq, Repr

/-- r 2.3(1): "personal injuries". -/
def Harm.isPersonalInjury : Harm → Bool
  | .bodilyInjury | .disease | .physicalImpairment | .mentalImpairment => true
  | _ => false

/-- A head of claim in proceedings. -/
structure HeadOfClaim where
  /-- Damages are claimed (as opposed to, say, an injunction). -/
  damages : Bool
  harm : Harm
  /-- The harm was suffered by the claimant (rather than another person). -/
  toClaimant : Bool
  deriving DecidableEq, Repr

/-- r 2.3(1): a claim for personal injuries is proceedings in which there is
a claim for damages in respect of personal injuries to the claimant or any
other person, or in respect of a person's death. The victim's identity is
irrelevant. -/
abbrev claimForPersonalInjuries (heads : List HeadOfClaim) : Prop :=
  heads.any (fun h => h.damages && (h.harm.isPersonalInjury || h.harm == .death)) = true

/-- A fatal accident claim is a claim for personal injuries. -/
example : claimForPersonalInjuries [⟨true, .death, false⟩, ⟨true, .financialLoss, true⟩] := by
  decide

/-- A claim for psychiatric harm alone is a claim for personal injuries. -/
example : claimForPersonalInjuries [⟨true, .mentalImpairment, true⟩] := by decide

/-! ### Designated money claim (revoked)

[QA r2-3-1-designated-money-claim] The definition of "designated money
claim" was omitted from r 2.3(1) by S.I. 2014/407 r 5(a)(ii), with effect
from 22 Apr 2014; legislation.gov.uk shows it as omitted (annotation F21 on
the Part 2 page). The justice.gov.uk page still prints it ("'designated
money claim' means any claim which – (a) is started in a county court under
Part 7; …"). The declarations below model the former definition. No rule of
Part 2 in force uses the expression. -/

/-- Remedies sought by a claim. -/
inductive Remedy
  | specifiedSum
  | unspecifiedSum
  | injunction
  | declaration
  | possession
  | other
  deriving DecidableEq, Repr

def Remedy.isMoney : Remedy → Bool
  | .specifiedSum | .unspecifiedSum => true
  | _ => false

structure MoneyClaimFacts where
  /-- (a) Started in the County Court under Part 7. -/
  startedInCountyCourtUnderPart7 : Bool
  remedies : List Remedy
  /-- (c) Special procedures are provided for this claim in the Rules (the
  definition, as it stood, excluded a claim "for which special procedures are
  provided in these Rules"). -/
  specialProcedure : Bool
  deriving DecidableEq, Repr

/-- Former r 2.3(1): "designated money claim", omitted from 22 Apr 2014 but
still printed on justice.gov.uk [QA r2-3-1-designated-money-claim].

Modelling choice: "only a claim for either or both a specified amount ...
or an unspecified amount" is read as requiring at least one money remedy and
no other remedy. -/
abbrev MoneyClaimFacts.designated (c : MoneyClaimFacts) : Prop :=
  c.startedInCountyCourtUnderPart7 = true ∧ c.remedies ≠ [] ∧ c.remedies.all Remedy.isMoney = true
    ∧ c.specialProcedure = false

/-- Adding a claim for an injunction takes a claim out of the designated
money claims. -/
theorem not_designated_with_injunction (c : MoneyClaimFacts) (h : Remedy.injunction ∈ c.remedies) :
    ¬ c.designated := by
  rintro ⟨-, -, hall, -⟩
  have := List.all_eq_true.mp hall _ h
  simp [Remedy.isMoney] at this

/-! ### Filing -/

/-- How a document or information is delivered. -/
inductive DeliveryMethod
  | post
  | documentExchange
  | byHand
  | electronic
  | other
  deriving DecidableEq, Repr

/-- To whom a document is delivered. -/
inductive Recipient
  | courtOffice
  | judge
  | otherParty
  | other
  deriving DecidableEq, Repr

/-- r 2.3(1): "filing" means delivering a document or information, by post
or otherwise, to the court office. The method is irrelevant. -/
abbrev isFiling (_method : DeliveryMethod) (to : Recipient) : Prop := to = .courtOffice

/-- Handing a document to the judge is not, under the definition, filing. -/
example : ¬ isFiling .byHand .judge := by decide

/-! ### Judges and court officers -/

/-- Judicial offices relevant to r 2.3 and r 2.4. -/
inductive JudicialOffice
  /-- A Lord or Lady Justice of Appeal. -/
  | lordJustice
  /-- A puisne judge of the High Court. -/
  | highCourtJudge
  /-- A deputy High Court judge (s 9 Senior Courts Act 1981). -/
  | deputyHighCourtJudge
  | master
  | admiraltyRegistrar
  /-- Insolvency and Companies Court Judge. -/
  | iccJudge
  /-- District Judge (including a district judge of a district registry). -/
  | districtJudge
  | deputyDistrictJudge
  | circuitJudge
  | recorder
  deriving DecidableEq, Repr

/-- Who might perform an act. -/
inductive Actor
  /-- The holder of a judicial office, or a person authorised to act as such. -/
  | judge (o : JudicialOffice)
  /-- r 2.3(1): "court officer" means a member of the court staff. -/
  | courtOfficer
  /-- A legal adviser within para 1.2(b) of Practice Direction 2E. -/
  | legalAdviser
  | other
  deriving DecidableEq, Repr

/-- r 2.3(1): "judge" includes a Master, Admiralty Registrar, ICC Judge or
District Judge, or a person authorised to act as such. -/
def Actor.isJudge : Actor → Bool
  | .judge _ => true
  | _ => false

/-- Judges of the High Court for r 2.4(1)(a): "any judge of that Court,
including a Master, Admiralty Registrar, ICC Judge or District Judge".

Modelling choice: puisne and deputy High Court judges and judges of the
Court of Appeal (who may sit as High Court judges, s 9(1) Senior Courts Act
1981) count; circuit judges and recorders are treated as not being High
Court judges unless authorised (an authorised person is modelled as holding
the office they are authorised to act in). -/
def JudicialOffice.ofHighCourt : JudicialOffice → Bool
  | .lordJustice | .highCourtJudge | .deputyHighCourtJudge | .master | .admiraltyRegistrar
  | .iccJudge | .districtJudge | .deputyDistrictJudge => true
  | .circuitJudge | .recorder => false

/-- Judges of the County Court (r 2.4(1)(b), r 2.3(1) "judge of the County
Court", s 5 County Courts Act 1984).

Modelling choice: every office listed here is treated as being a judge of
the County Court, as s 5(1)–(2) County Courts Act 1984 provide for the senior
judiciary, circuit judges, recorders, masters, registrars and district
judges (this file does not reproduce the statutory list). -/
def JudicialOffice.ofCountyCourt : JudicialOffice → Bool
  | _ => true

/-! ## rr 2.4–2.5: who may perform an act of the court -/

/-- An act that the Rules provide for the court to perform. -/
structure CourtAct where
  /-- The court in whose proceedings the act is done. -/
  court : Court
  /-- r 2.5(1): the act is of a formal or administrative character. -/
  formalOrAdministrative : Bool
  /-- r 2.4(2): the act is within the County Court jurisdiction that
  Practice Direction 2E lets a legal adviser exercise. PD 2E is modelled in
  `CPR/PD/PD02E.lean`, where `PD02E.toCourtAct` sets this flag from the
  Schedule to that practice direction. -/
  withinPD2E : Bool
  /-- r 2.4(1): an enactment, rule or practice direction "provides
  otherwise", stating which judicial offices may perform the act. -/
  specialProvision : Option (JudicialOffice → Bool)

/-- r 2.4(1): whether a judge holding office `o` may perform the act. -/
def CourtAct.judgeMay (a : CourtAct) (o : JudicialOffice) : Bool :=
  match a.specialProvision with
  | some allowed => allowed o
  | none =>
    match a.court with
    | .highCourt => o.ofHighCourt
    | .countyCourt => o.ofCountyCourt
    | _ => false

/-- rr 2.4–2.5: whether the actor may perform the act.

Modelling choice: r 2.5(1) is read as not subject to the r 2.4(1)
"provides otherwise" saving, since it confers a separate power on court
officers; and r 2.4 confers no power in the Court of Appeal (whose
judges' powers come from elsewhere, e.g. Part 52). -/
abbrev CourtAct.mayPerform (a : CourtAct) : Actor → Prop
  | .judge o => a.judgeMay o = true
  | .courtOfficer => a.formalOrAdministrative = true
  | .legalAdviser => a.court = .countyCourt ∧ a.withinPD2E = true
  | .other => False

/-- Absent other provision, a Master may do any act of the High Court. -/
theorem master_may_act_HC (a : CourtAct) (hc : a.court = .highCourt) (hs : a.specialProvision = none) :
    a.mayPerform (.judge .master) := by
  simp [CourtAct.mayPerform, CourtAct.judgeMay, hc, hs, JudicialOffice.ofHighCourt]

/-- Absent other provision, a District Judge may do any act of the County
Court. -/
theorem dj_may_act_CC (a : CourtAct) (hc : a.court = .countyCourt) (hs : a.specialProvision = none) :
    a.mayPerform (.judge .districtJudge) := by
  simp [CourtAct.mayPerform, CourtAct.judgeMay, hc, hs, JudicialOffice.ofCountyCourt]

/-- A court officer may not perform a judicial (non-formal, non-administrative)
act. -/
theorem officer_only_formal (a : CourtAct) (h : a.formalOrAdministrative = false) :
    ¬ a.mayPerform .courtOfficer := by
  simp [CourtAct.mayPerform, h]

/-- A legal adviser has no power in High Court proceedings. -/
theorem legalAdviser_not_HC (a : CourtAct) (h : a.court = .highCourt) :
    ¬ a.mayPerform .legalAdviser := by
  simp [CourtAct.mayPerform, h]

/-- r 2.5(2): a court officer's duty to act at a party's request is
conditional on payment of any fee required by a Fees Order. -/
abbrev officerMustActOnRequest (requested feeRequired feePaid : Bool) : Prop :=
  requested = true ∧ (feeRequired = true → feePaid = true)

theorem no_duty_without_fee : ¬ officerMustActOnRequest true true false := by decide

/-! ## r 2.6: sealing -/

/-- A document issued by the court. -/
structure IssuedDocument where
  isClaimForm : Bool
  /-- r 2.6(1)(b): a rule or practice direction requires the court to seal it. -/
  sealRequiredByRuleOrPD : Bool
  deriving DecidableEq, Repr

/-- r 2.6(1): the court must seal the document on issue. -/
abbrev IssuedDocument.mustSeal (d : IssuedDocument) : Prop :=
  d.isClaimForm = true ∨ d.sealRequiredByRuleOrPD = true

/-- r 2.6(2): the ways the seal may be placed; all are permitted. -/
inductive SealMethod
  | byHand
  | printing
  | electronic
  deriving DecidableEq, Repr

def SealMethod.permitted : SealMethod → Bool
  | _ => true

/-- r 2.6(3): a document appearing to bear the court's seal is admissible in
evidence without further proof. -/
abbrev admissibleWithoutFurtherProof (appearsToBearSeal : Bool) : Prop := appearsToBearSeal = true

/-- Every claim form must be sealed on issue. -/
theorem claimForm_sealed (d : IssuedDocument) (h : d.isClaimForm = true) : d.mustSeal := Or.inl h

/-- An electronically sealed claim form is properly sealed. -/
example : SealMethod.permitted .electronic = true := rfl

/-! ## r 2.7: venue

The court may deal with a case at any place that it considers appropriate.
The power has no condition other than the court's own view. -/

abbrev mayDealWithCaseAt {Place : Type} (consideredAppropriate : Place → Bool) (p : Place) : Prop :=
  consideredAppropriate p = true

/-! ## Other r 2.3 definitions -/

/-- Places, for "jurisdiction" (r 2.3(1)). -/
inductive Territory
  | england
  | wales
  /-- Any part of the territorial waters of the UK adjoining England and Wales. -/
  | adjoiningTerritorialWaters
  | scotland
  | northernIreland
  | otherUKTerritorialWaters
  | abroad
  deriving DecidableEq, Repr

/-- r 2.3(1): "jurisdiction" means, unless the context otherwise requires,
England and Wales and any part of the territorial waters of the UK adjoining
England and Wales. -/
def Territory.inJurisdiction : Territory → Bool
  | .england | .wales | .adjoiningTerritorialWaters => true
  | _ => false

example : Territory.inJurisdiction .scotland = false := rfl

/-- r 2.3(1): "child" has the meaning given by r 21.1(2), a person under 18,
modelled by `Part21.isChildOn`. A person born on 2 June 2008 is a child on
1 June 2026 and not on 2 June 2026. -/
example : Part21.isChildOn (Date.ofYMD 2008 6 2) (Date.ofYMD 2026 6 1) = true ∧
    Part21.isChildOn (Date.ofYMD 2008 6 2) (Date.ofYMD 2026 6 2) = false := by decide

/-- r 2.3(3): where the context requires, "the court" means the County
Court, a District Registry, or the Royal Courts of Justice. -/
inductive CourtVenue
  | countyCourt
  | districtRegistry
  | royalCourtsOfJustice
  deriving DecidableEq, Repr

/-- r 2.3(1): "defendant's home court".

* (a) County Court claims: the hearing centre serving the address where the
  defendant resides or carries on business;
* (b) High Court claims: the district registry for that district or, where
  there is none, the Royal Courts of Justice.

`hearingCentreFor` and `districtRegistryFor` are the court's geography;
the result is `none` outside the County Court and High Court. -/
inductive HomeCourt (Centre Registry : Type)
  | hearingCentre (c : Centre)
  | districtRegistry (r : Registry)
  | royalCourtsOfJustice

def defendantsHomeCourt {Addr Centre Registry : Type} (hearingCentreFor : Addr → Centre)
    (districtRegistryFor : Addr → Option Registry) (court : Court) (addr : Addr) :
    Option (HomeCourt Centre Registry) :=
  match court with
  | .countyCourt => some (.hearingCentre (hearingCentreFor addr))
  | .highCourt =>
    match districtRegistryFor addr with
    | some r => some (.districtRegistry r)
    | none => some .royalCourtsOfJustice
  | _ => none

/-- A High Court defendant whose district has no district registry has the
Royal Courts of Justice as home court. -/
theorem homeCourt_rcj {Addr Centre Registry : Type} (hc : Addr → Centre)
    (dr : Addr → Option Registry) (a : Addr) (h : dr a = none) :
    defendantsHomeCourt hc dr .highCourt a = some (HomeCourt.royalCourtsOfJustice) := by
  simp [defendantsHomeCourt, h]

end Part02
end CPR
