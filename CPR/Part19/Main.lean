import CPR.Part02.Time

/-!
# CPR Part 19: parties and group litigation (rr 19.1–19.13)

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/19>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part19>
(page "Updated: Saturday, 6 April 2024").

This file covers rr 19.1–19.13. Derivative claims (rr 19.14–19.20) and group
litigation (rr 19.21–19.26) are in `CPR/Part19/DerivativeAndGroup.lean`
(which type-checks on its own); the table below covers the whole Part.

| Rule | Subject | Status |
|---|---|---|
| r 19.1 | Any number of claimants or defendants | structural |
| r 19.2(1) | r 19.2 yields to r 19.6 after limitation | formalised |
| r 19.2(2)–(4) | Adding, removing, substituting: when the power exists | formalised |
| r 19.3 | Persons jointly entitled to a remedy | formalised |
| r 19.4(1) | Permission needed once the claim form is served | formalised |
| r 19.4(2)–(3) | Who applies; evidence; Part 23; without notice | formalised |
| r 19.4(4)–(5) | New claimant's written consent | formalised |
| r 19.4(6) | HMRC added with consent | formalised |
| r 19.4(7)–(8) | Service of the order; consequential directions | partial (service list; directions structural) |
| r 19.4(9) | New defendant a party only once served | formalised |
| r 19.4(10) | Costs of amendment | formalised (default incidence) |
| r 19.4(11) | Court's own initiative | formalised |
| r 19.5(1) | 21 days' notice to the Crown before a declaration of incompatibility | formalised |
| r 19.5(2)–(4) | HRA s 9 claims; notice to the Crown; who is served | formalised |
| r 19.5(5)–(7) | Joinder of the Crown | formalised |
| r 19.6 | Change of parties after limitation | formalised |
| r 19.7 | Wrongful interference with goods | formalised |
| r 19.8 | Representative parties with the same interest | formalised |
| r 19.9 | Representation of unascertained persons | formalised |
| r 19.10 | Trustees, executors, administrators | formalised |
| r 19.11 | Postal Services Act 2000 s 92 | formalised (service list) |
| r 19.12 | Death | formalised |
| r 19.13 | Judgments binding on non-parties | partial (r 19.13(4) form contents structural; r 19.13(9) formalised from the legislation.gov.uk text) |
| r 19.14 | Derivative claims: how started | formalised (other file) |
| r 19.15 | CA 2006 derivative claims: permission | formalised (other file) |
| r 19.16 | Members taking over claims | formalised (other file) |
| r 19.17 | Other bodies corporate and trade unions | formalised (other file) |
| r 19.18 | Derivative claims arising in other proceedings | formalised (other file) |
| r 19.19 | Derivative claims: costs | structural (other file) |
| r 19.20 | Derivative claims: discontinuance and settlement | formalised (other file) |
| r 19.21 | Definition of GLO | structural (other file) |
| r 19.22 | Making a GLO | formalised (other file) |
| r 19.23 | Effect of a GLO | formalised (other file) |
| r 19.24 | Case management | partial (other file: cut-off date formalised, other directions structural) |
| r 19.25 | Removal from the register | structural (other file) |
| r 19.26 | Test claims | formalised (other file) |

## Source check

The definitive text is
<https://www.legislation.gov.uk/uksi/1998/3132/part/19> (up to date with all
changes in force on or before 14 December 2026; amendments shown up to
1 October 2026). The only outstanding changes listed are the insertion of
rr 77.1A(c) and 77.2A by S.I. 2026/97, which do not touch Part 19. The
Section I–III structure and the 2023 renumbering (S.I. 2023/105 r 12) match
this file. Differences from the justice.gov.uk text, and how the model treats them:

* **r 19.2(4)** [QA r19-2-4]: both sites print no connector between (a)
  and (b), so this is a point in the official text, not a difference
  between the sites. S.I. 2023/105 r 12(2) provides "In rule 19.2(4)(a), at
  the end, omit 'and'" and inserts nothing, so the test before 6 April 2023
  was conjunctive. The instrument's explanatory note and memorandum
  describe the Part 19 changes as simplification and do not say the test was
  meant to change, so the rule is now ambiguous on its face. The model
  adopts the disjunctive reading as a modelling choice (`r19_2Power`); the
  conjunctive reading is the pre-2023 rule (`r19_2_4_conjunctive`), and
  `substitution_readings_differ` shows a case on which they differ.
* **r 19.2, annotation F4** [QA r19-2-annotation-f4]: legislation.gov.uk
  annotates the omission at the end of r 19.2(4)(a) as "Word in rule
  19.4(a) omitted (6.4.2023)"; S.I. 2023/105 r 12(2) amends r 19.2(4)(a).
  No effect on the rule.
* **r 19.2(3)** [QA r19-2-3]: legislation.gov.uk reads "if it is not
  desirable for that person to be party to the proceedings", as in
  S.I. 2000/221 Sch 2 as made ("a" missing); justice.gov.uk reads "to be a
  party" without comment. See `r19_2Power`.
* **r 19.13(9)** [QA r19-13-9-justice]: the justice.gov.uk page omits
  sub-paragraph (a); the legislation.gov.uk text is complete. The legislation.gov.uk text
  applies (a) r 10.4 and (b) r 10.5, the latter with references to the
  defendant read as references to the person served. Modelled
  (`R19_13_9.applies`, `NoticeAcknowledgment`).
* **r 19.13(7)** [QA r19-13-7-justice]: legislation.gov.uk reads "so as
  substantially to alter the remedy claimed"; justice.gov.uk reads "relief".
  The version in force on 5 April 2023 (then r 19.8A(7)) already read
  "remedy"; S.I. 2023/105 r 12(14)(d) substituted only "them" for "him".
  No effect on the model (`mayDirectNotBound`).
* **r 19.13(6) and (8)(b)** [QA r19-13-6-8-b]: S.I. 2023/105 r 12(14)(c)
  and (e)(ii)(aa) substituted "they" for "he" once in each paragraph, which
  leaves "they will be bound by any judgment given in the claim as if he were
  a party" in (6) and "provided they acknowledges service" in (8)(b).
  justice.gov.uk prints "as if they were a party" in (6) and "they
  acknowledges" in (8)(b). Grammar only (`noticeStatus`,
  `mayApplyToSetAside`).
* **r 19.22(2)(d)**: "Business and Property Division" / "President of the
  Business and Property Division" substituted for "Chancery Division" /
  "Chancellor of the High Court" by S.I. 2026/817 r 7, in force 1 October
  2026 (immediately after the Senior Courts (Transfer, Amendment and
  Consequential Provision) Order 2026). The justice.gov.uk page shows
  the same text and `GLO.Venue` models it; see the `Source check:` note in
  `DerivativeAndGroup.lean`.
* The r 19.2(1) cross-reference to "19.6" (S.I. 2024/106 r 5, 6 April 2024)
  is modelled as it stands.
* [QA b3-part19] Other differences on justice.gov.uk are cosmetic:
  "judgements" in the r 19.13 heading, "(GL)" for "(gl)", "them" for "him"
  in r 19.23(3) ("not binding on him" on legislation.gov.uk), r 19.7(3) "may
  order that person" for "may order that that person", and the layout of the
  paragraph numbers.
-/

namespace CPR
namespace Part19

open Date Part02

/-! ## r 19.1 -/

/-- r 19.1: any number of claimants or defendants may be joined; there is no
upper limit, so the only constraint is that a claim has at least one of
each. -/
abbrev joinderPermitted (claimants defendants : Nat) : Prop :=
  0 < claimants ∧ 0 < defendants

/-! ## Changes of party: rr 19.2 and 19.6 -/

/-- The three kinds of change. -/
inductive Change where
  | add
  | substitute
  | remove
  deriving DecidableEq, Repr

/-- Which side the new (or removed) party is on. -/
inductive Side where
  | claimant
  | defendant
  deriving DecidableEq, Repr

/-- r 19.2(2)–(4): the matters on which the r 19.2 powers depend. -/
structure Desirability where
  /-- r 19.2(2)(a): adding is desirable so that the court can resolve all the
  matters in dispute. -/
  toResolveAllMatters : Bool
  /-- r 19.2(2)(b): there is an issue involving the new party and an existing
  party connected to the matters in dispute ... -/
  connectedIssue : Bool
  /-- ... and adding is desirable so that the court can resolve it. -/
  toResolveConnectedIssue : Bool
  /-- r 19.2(3): it is not desirable for the person to be a party. -/
  notDesirableAsParty : Bool
  /-- r 19.2(4)(a): the existing party's interest or liability has passed to
  the new party. -/
  interestPassed : Bool
  /-- r 19.2(4)(b): substitution is desirable so that the court can resolve
  the matters in dispute. -/
  toResolveBySubstitution : Bool
  deriving DecidableEq, Repr

/-- r 19.2(2)–(4): when the r 19.2 power exists for each kind of change.

[QA r19-2-4] Modelling choice: r 19.2(4)(a) and (b) are printed with no
"and" or "or" between them: "(a) the existing party’s interest or liability
has passed to the new party; (b) it is desirable to substitute the new party
so that the court can resolve the matters in dispute in the proceedings."
S.I. 2023/105 r 12(2) omitted the "and" at the end of (a) from 6 April 2023
and inserted nothing; the instrument's explanatory material describes the
change as simplification and does not say the test was meant to change. The
rule is therefore ambiguous on its face. The model reads (a) and (b) as
alternatives, as in para (2); `r19_2_4_conjunctive` gives the stricter,
pre-2023 reading, `conjunctive_imp_disjunctive` shows every substitution
allowed on that reading is allowed on this one, and
`substitution_readings_differ` shows the converse fails.

[QA r19-2-3] r 19.2(3) reads "if it is not desirable for that person to be
party to the proceedings" ("a" missing, as in S.I. 2000/221 Sch 2 as made);
the `.remove` case models it. Wording only. -/
def r19_2Power (d : Desirability) : Change → Bool
  | .add => d.toResolveAllMatters || (d.connectedIssue && d.toResolveConnectedIssue)
  | .remove => d.notDesirableAsParty
  | .substitute => d.interestPassed || d.toResolveBySubstitution

/-- The stricter, conjunctive reading of r 19.2(4). This was the test before
6 April 2023, when r 19.2(4)(a) ended "; and" (Source check: S.I. 2023/105
r 12(2) omitted that "and"). -/
def r19_2_4_conjunctive (d : Desirability) : Bool :=
  d.interestPassed && d.toResolveBySubstitution

theorem conjunctive_imp_disjunctive (d : Desirability)
    (h : r19_2_4_conjunctive d = true) : r19_2Power d .substitute = true := by
  simp only [r19_2_4_conjunctive, Bool.and_eq_true] at h
  simp [r19_2Power, h.1]

/-- [QA r19-2-4] The two readings of r 19.2(4) differ: where the claimant's
interest has passed to an assignee ((a) met) but substitution is not needed
to resolve the matters in dispute ((b) not met), the disjunctive reading
allows substitution and the conjunctive reading does not. -/
theorem substitution_readings_differ :
    let d : Desirability := ⟨false, false, false, false, true, false⟩
    r19_2Power d .substitute = true ∧ r19_2_4_conjunctive d = false := by
  decide

/-- r 19.6(1)(a)–(c): the enactment under which the limitation period runs. -/
inductive Enactment where
  /-- Limitation Act 1980. -/
  | limitationAct1980
  /-- Foreign Limitation Periods Act 1984. -/
  | foreignLimitationPeriodsAct1984
  /-- Any other enactment which allows such a change, or under which such a
  change is allowed. -/
  | otherAllowingChange
  deriving DecidableEq, Repr

/-- The relevant limitation period for the claim by or against the new
party. -/
structure Limitation where
  enactment : Enactment
  /-- The last day of the period. -/
  lastDay : Date
  deriving Repr

/-- r 19.6(3): the only grounds on which an addition or substitution is
"necessary". -/
structure NecessityGrounds where
  /-- (a) the new party is to be substituted for a party who was named in the
  claim form in mistake for the new party. -/
  namedInMistake : Bool
  /-- (b) the claim cannot properly be carried on by or against the original
  party unless the new party is added or substituted. -/
  cannotProperlyCarryOn : Bool
  /-- (c) the original party has died or had a bankruptcy order made against
  them ... -/
  diedOrBankrupt : Bool
  /-- ... and their interest or liability has passed to the new party. -/
  interestPassedToNew : Bool
  deriving DecidableEq, Repr

/-- r 19.6(4): the personal injury directions. -/
inductive PIDirection where
  /-- (a)(i) s 11 Limitation Act 1980 shall not apply to the claim by or
  against the new party. -/
  | disapplyS11
  /-- (a)(ii) s 12 Limitation Act 1980 shall not apply. -/
  | disapplyS12
  /-- (b) whether those sections apply is to be determined at trial. -/
  | determineAtTrial
  deriving DecidableEq, Repr

/-- A proposed change of parties, with the facts on which the court's power
depends. -/
structure Proposal where
  change : Change
  side : Side
  /-- The date the proceedings were started. -/
  started : Date
  /-- The date of the proposed order. -/
  orderDate : Date
  /-- The relevant limitation period under an enactment within r 19.6(1), if
  any. -/
  limitation : Option Limitation
  desirability : Desirability
  grounds : NecessityGrounds
  /-- r 19.6(4): is this a claim for personal injuries? -/
  personalInjury : Bool
  /-- r 19.6(4): any direction the court gives. -/
  piDirection : Option PIDirection
  deriving Repr

namespace Proposal

/-- r 19.6(1): the case is one of a change of parties after the end of a
limitation period. r 19.6 speaks only of adding or substituting, so a removal
is never within it.

Modelling choice: whether the period has ended is tested on the date of the
proposed order (`orderDate`). r 19.6(1) speaks of a change of parties "after
the end of a period of limitation" without saying whether the date of the
application or of the order is the one that counts. -/
def afterLimitation (p : Proposal) : Bool :=
  p.change != .remove && p.limitation.any (fun l => l.lastDay.num < p.orderDate.num)

/-- r 19.6(2)(a): the relevant limitation period was current when the
proceedings were started.

Modelling choice: "current" means the proceedings were started on or before
the last day of the period. -/
def currentWhenStarted (p : Proposal) : Bool :=
  p.limitation.all (fun l => p.started.num ≤ l.lastDay.num)

/-- r 19.6(3): the addition or substitution is necessary. Ground (a) speaks
only of substitution, so it can never justify adding a party. -/
def necessary (p : Proposal) : Bool :=
  (p.change == .substitute && p.grounds.namedInMistake)
    || p.grounds.cannotProperlyCarryOn
    || (p.grounds.diedOrBankrupt && p.grounds.interestPassedToNew)

/-- r 19.6(4): the additional personal-injury route.

Modelling choice: r 19.6(4) opens with "In addition", and is read as a
free-standing power that does not also require r 19.6(2)(a)–(b). -/
def piRoute (p : Proposal) : Bool :=
  p.personalInjury && p.piDirection.isSome

/-- r 19.6(2)–(4): when the court may add or substitute after limitation. -/
def r19_6Power (p : Proposal) : Bool :=
  (p.currentWhenStarted && p.necessary) || p.piRoute

/-- rr 19.2(1) and 19.6: the court has power to make the change. Where the
case falls within r 19.6, r 19.2 does not apply at all. -/
abbrev courtMayChange (p : Proposal) : Prop :=
  (if p.afterLimitation then p.r19_6Power else r19_2Power p.desirability p.change) = true

/-! ### Consequences of r 19.6 -/

/-- **After the end of the limitation period, a new party may be added only
if the r 19.6 conditions hold.** The period must have been current when the
proceedings were started (r 19.6(2)(a)), and in addition either the claim
cannot properly be carried on without the new party (r 19.6(3)(b)) or the
original party has died or become bankrupt and their interest or liability
has passed to the new party (r 19.6(3)(c)). The alternative, in a personal
injury claim, is a r 19.6(4) direction. The mistake ground (r 19.6(3)(a)) is
not available for an addition. -/
theorem add_after_limitation (p : Proposal) (l : Limitation)
    (hadd : p.change = .add) (hl : p.limitation = some l)
    (hexp : l.lastDay.num < p.orderDate.num) (h : p.courtMayChange) :
    (p.started.num ≤ l.lastDay.num
      ∧ (p.grounds.cannotProperlyCarryOn = true
          ∨ (p.grounds.diedOrBankrupt = true ∧ p.grounds.interestPassedToNew = true)))
    ∨ (p.personalInjury = true ∧ p.piDirection.isSome = true) := by
  have hafter : p.afterLimitation = true := by
    simp [afterLimitation, hadd, hl, hexp]
  simp only [courtMayChange, hafter, ite_true, r19_6Power, currentWhenStarted, necessary,
    piRoute, hl, hadd, Option.all_some, Bool.or_eq_true, Bool.and_eq_true,
    decide_eq_true_eq, beq_iff_eq, reduceCtorEq, false_and, false_or] at h
  exact h

/-- The same for additions and substitutions together: after limitation, a
change requires one of the three r 19.6(3) grounds (with the period current
at the start), or the r 19.6(4) route. -/
theorem change_after_limitation (p : Proposal)
    (hafter : p.afterLimitation = true) (h : p.courtMayChange) :
    (p.currentWhenStarted = true
      ∧ (p.grounds.namedInMistake = true ∨ p.grounds.cannotProperlyCarryOn = true
          ∨ (p.grounds.diedOrBankrupt = true ∧ p.grounds.interestPassedToNew = true)))
    ∨ p.piRoute = true := by
  simp only [courtMayChange, hafter, ite_true, r19_6Power, necessary, Bool.or_eq_true,
    Bool.and_eq_true, beq_iff_eq] at h
  rcases h with ⟨hc, (⟨-, hm⟩ | hb) | hd⟩ | hpi
  · exact .inl ⟨hc, .inl hm⟩
  · exact .inl ⟨hc, .inr (.inl hb)⟩
  · exact .inl ⟨hc, .inr (.inr hd)⟩
  · exact .inr hpi

/-- In a claim that is not for personal injuries, desirability under r 19.2
is irrelevant once the limitation period has ended: without a r 19.6(3)
ground no party can be added or substituted. -/
theorem desirability_not_enough (p : Proposal)
    (hafter : p.afterLimitation = true) (hpi : p.personalInjury = false)
    (hg : p.grounds = ⟨false, false, false, false⟩) : ¬ p.courtMayChange := by
  simp [courtMayChange, hafter, r19_6Power, necessary, piRoute, hpi, hg]

/-- If the limitation period had already expired when the proceedings were
started, no party can be added or substituted after it (outside the personal
injury route). -/
theorem expired_before_start (p : Proposal) (l : Limitation)
    (hl : p.limitation = some l) (hstart : l.lastDay.num < p.started.num)
    (hafter : p.afterLimitation = true) (hpi : p.personalInjury = false) :
    ¬ p.courtMayChange := by
  have : ¬ p.started.num ≤ l.lastDay.num := by omega
  simp [courtMayChange, hafter, r19_6Power, currentWhenStarted, piRoute, hl, hpi, this]

/-- Removal of a party is never governed by r 19.6: r 19.2(3) always
applies. -/
theorem remove_uses_r19_2 (p : Proposal) (h : p.change = .remove) :
    p.courtMayChange ↔ p.desirability.notDesirableAsParty = true := by
  simp [courtMayChange, afterLimitation, h, r19_2Power]

/-- Before the end of the limitation period, r 19.6 does not apply. -/
theorem before_limitation_uses_r19_2 (p : Proposal) (l : Limitation)
    (hl : p.limitation = some l) (h : p.orderDate.num ≤ l.lastDay.num) :
    p.courtMayChange ↔ r19_2Power p.desirability p.change = true := by
  have : ¬ l.lastDay.num < p.orderDate.num := by omega
  simp [courtMayChange, afterLimitation, hl, this]

end Proposal

/-! ## r 19.3: persons jointly entitled to a remedy -/

/-- A person's position in the claim. -/
inductive Role where
  | claimant
  | defendant
  | notParty
  deriving DecidableEq, Repr

/-- A person jointly entitled to the remedy claimed. -/
structure JointlyEntitled where
  role : Role
  agreesToBeClaimant : Bool
  deriving DecidableEq, Repr

/-- r 19.3(1)–(2): each jointly entitled person is a party, and anyone who
does not agree to be a claimant is a defendant. -/
def JointlyEntitled.ok (j : JointlyEntitled) : Bool :=
  j.role != .notParty && (j.agreesToBeClaimant || j.role == .defendant)

/-- r 19.3: the requirement is met, unless the court orders otherwise or the
proceedings are probate proceedings (r 19.3(3)). -/
abbrev r19_3Satisfied (probate courtOrderedOtherwise : Bool) (js : List JointlyEntitled) :
    Prop :=
  probate = true ∨ courtOrderedOtherwise = true ∨ js.all JointlyEntitled.ok = true

/-- r 19.3(2): absent an order or probate, a jointly entitled person who will
not be a claimant must be a defendant. -/
theorem unwilling_is_defendant (js : List JointlyEntitled)
    (h : r19_3Satisfied false false js) (j : JointlyEntitled) (hj : j ∈ js)
    (hn : j.agreesToBeClaimant = false) : j.role = .defendant := by
  simp only [r19_3Satisfied, reduceCtorEq, false_or, List.all_eq_true] at h
  have := h j hj
  simp [JointlyEntitled.ok, hn] at this
  exact this.2

/-! ## r 19.4: procedure -/

/-- r 19.4(2)(a), (11): who seeks the change. -/
inductive Applicant where
  | existingParty
  | wouldBeParty
  /-- r 19.4(11): the court acting on its own initiative. -/
  | courtOwnInitiative
  deriving DecidableEq, Repr

/-- An application (or own-initiative order) for removal, addition or
substitution. -/
structure ChangeApplication where
  change : Change
  side : Side
  applicant : Applicant
  /-- Has the claim form been served? (r 19.4(1)) -/
  claimFormServed : Bool
  /-- r 19.4(2)(b)(i), (3)(b): supported by evidence. -/
  evidence : Bool
  /-- r 19.4(2)(b)(ii): made under Part 23. -/
  underPart23 : Bool
  /-- r 19.4(3)(a): made without notice. -/
  withoutNotice : Bool
  /-- r 19.4(4)(a)–(b): the new claimant's written consent has been filed. -/
  claimantConsentFiled : Bool
  /-- r 19.4(4)(b): the proposed amended claim form and particulars have been
  filed. -/
  amendedDocumentsFiled : Bool
  deriving DecidableEq, Repr

namespace ChangeApplication

/-- r 19.4(1): the court's permission is needed unless the claim form has not
been served. -/
def permissionRequired (a : ChangeApplication) : Bool := a.claimFormServed

/-- r 19.4(2)–(3): a properly made application for permission. A
without-notice application is allowed only for substitution under
r 19.2(4) (r 19.4(3)(a)).

Modelling choice: an application under r 19.2(4) is still an application for
permission under r 19.4(1) and so also must be made under Part 23. -/
abbrev properlyMade (a : ChangeApplication) : Prop :=
  (a.applicant = .courtOwnInitiative
    ∨ (a.evidence = true ∧ a.underPart23 = true
        ∧ (a.withoutNotice = true → a.change = .substitute)))

/-- r 19.4(4): nobody may be added or substituted as a claimant without their
written consent and the amended documents being filed. -/
abbrev claimantConditions (a : ChangeApplication) : Prop :=
  a.side = .claimant → a.change ≠ .remove →
    a.claimantConsentFiled = true ∧ a.amendedDocumentsFiled = true

end ChangeApplication

/-- Before the claim form is served, parties may be changed without
permission. -/
theorem no_permission_before_service (a : ChangeApplication)
    (h : a.claimFormServed = false) : a.permissionRequired = false := h

/-- A person who has not filed written consent can never be added as a
claimant. -/
theorem no_claimant_without_consent (a : ChangeApplication)
    (hs : a.side = .claimant) (hc : a.change = .add)
    (hn : a.claimantConsentFiled = false) : ¬ a.claimantConditions := by
  intro h
  have := (h hs (by simp [hc])).1
  simp_all

/-- r 19.4(5): an order adding or substituting a claimant made before their
consent is filed takes effect on the day the consent is filed (never
before the order). -/
def claimantOrderEffective (orderDate : Date) (consentFiled : Option Date) : Option Date :=
  consentFiled.map (fun c => if c.num ≤ orderDate.num then orderDate else c)

theorem claimantOrder_not_before_consent (o c e : Date)
    (h : claimantOrderEffective o (some c) = some e) : c.num ≤ e.num ∧ o.num ≤ e.num := by
  simp only [claimantOrderEffective, Option.map_some, Option.some.injEq] at h
  split at h <;> subst h <;> omega

/-- r 19.4(6): HMRC may be added where a dispute between other parties may
have tax consequences, if they consent in writing. -/
abbrev hmrcMayBeAdded (taxConsequences consentInWriting : Bool) : Prop :=
  taxConsequences = true ∧ consentInWriting = true

/-- r 19.4(7): persons on whom an order for removal, addition or substitution
must be served. -/
structure OrderServedOn where
  /-- (a) all parties. -/
  allParties : Bool
  /-- (b) any other person affected by the order. -/
  othersAffected : Bool
  deriving DecidableEq, Repr

def OrderServedOn.complete (s : OrderServedOn) : Bool := s.allParties && s.othersAffected

/-- r 19.4(9): a new defendant becomes a party only once the amended claim
form has been served on them. -/
def newDefendantIsParty (amendedClaimFormServed : Option Date) (t : Date) : Bool :=
  amendedClaimFormServed.any (·.num ≤ t.num)

theorem not_party_before_service (t : Date) : newDefendantIsParty none t = false := rfl

/-- r 19.4(10): who bears the costs of and arising from an amendment to add
a party, absent a different decision by the court. -/
inductive CostsBearer where
  | applyingParty
  | asCourtDecides
  deriving DecidableEq, Repr

def amendmentCosts (courtDecidesOtherwise : Bool) : CostsBearer :=
  if courtDecidesOtherwise then .asCourtDecides else .applyingParty

/-! ## r 19.5: human rights -/

/-- r 19.5(1): a declaration of incompatibility (s 4 HRA 1998) may be made on
day `d` only if notice was given to the Crown by the claimant on day `n`, at
least 21 days before (or the period the court directs, `period`).

Modelling choice: "21 days' notice" is a period expressed in days and is
computed as clear days under r 2.8, i.e. `atLeastDaysBefore`. -/
abbrev mayDeclareIncompatibility (cal : Calendar) (period : Nat) (noticeGiven : Option Date)
    (d : Date) : Prop :=
  ∃ n, noticeGiven = some n ∧ atLeastDaysBefore cal period d n

/-- Without notice to the Crown, there can be no declaration of
incompatibility. -/
theorem no_declaration_without_notice (cal : Calendar) (period : Nat) (d : Date) :
    ¬ mayDeclareIncompatibility cal period none d := by
  rintro ⟨n, h, -⟩; cases h

/-- With the standard 21 days, the declaration may be made only on or after
the 22nd day after notice. -/
theorem declaration_21_days (cal : Calendar) (n d : Date) :
    mayDeclareIncompatibility cal 21 (some n) d ↔ n.num + 22 ≤ d.num := by
  constructor
  · rintro ⟨m, hm, h⟩
    cases hm
    rw [atLeastDaysBefore_long cal (by decide)] at h; omega
  · intro h
    exact ⟨n, rfl, (atLeastDaysBefore_long cal (by decide) d n).2 (by omega)⟩

/-- r 19.5(2): a claim under s 9 HRA 1998 for damages for a judicial act. -/
structure JudicialActClaim where
  /-- (a) set out, with details of the judicial act, in the statement of case
  or appeal notice. -/
  setOutWithDetails : Bool
  /-- (b) notice given to the Crown. -/
  noticeToCrown : Bool
  deriving DecidableEq, Repr

def JudicialActClaim.compliant (j : JudicialActClaim) : Bool :=
  j.setOutWithDetails && j.noticeToCrown

/-- r 19.5(4): persons on whom a notice to the Crown must be served. -/
structure CrownNoticeService where
  /-- (a) the person named in the s 17 Crown Proceedings Act 1947 list. -/
  section17Person : Bool
  /-- (b) Senedd Cymru, in the circumstances in the 2000 Transfer of
  Functions Order (when relevant). -/
  senedd : Bool
  /-- (c) the Treasury Solicitor (for the Lord Chancellor, or for the
  Secretary of State for Defence if the judicial act is of a Court-Martial),
  for a s 9 claim. -/
  treasurySolicitor : Bool
  /-- (d) all parties. -/
  allParties : Bool
  deriving DecidableEq, Repr

/-- r 19.5(4): whether service was complete given which limbs apply. -/
def CrownNoticeService.complete (s : CrownNoticeService)
    (wales section9 : Bool) : Bool :=
  s.section17Person && (!wales || s.senedd) && (!section9 || s.treasurySolicitor)
    && s.allParties

/-- r 19.5(4)(c): on whose behalf the Treasury Solicitor is served in a s 9
claim. -/
inductive TSolPrincipal where
  | lordChancellor
  | secretaryOfStateForDefence
  deriving DecidableEq, Repr

def tsolPrincipal (courtMartial : Bool) : TSolPrincipal :=
  if courtMartial then .secretaryOfStateForDefence else .lordChancellor

/-- r 19.5(5)–(6): a Minister or other permitted person is joined on notifying
consent; a nominee under s 5(2)(a) must attach the written nomination. -/
abbrev crownJoinedOnConsent (noticeGiven consentNotified isNominee nominationAttached : Bool) :
    Prop :=
  noticeGiven = true ∧ consentNotified = true ∧ (isNominee = true → nominationAttached = true)

/-- r 19.5(7): in a s 9 claim, the court may itself join the appropriate
person on day `t` if they have not applied to be joined within `period` days
(21, or as directed) after the notice was served on day `served`, and that
period has run out. -/
abbrev courtMayJoinCrown (cal : Calendar) (period : Nat) (served : Date)
    (appliedOn : Option Date) (t : Date) : Prop :=
  served.num ≤ t.num ∧ ¬ withinDaysAfter cal period served t
    ∧ (∀ a, appliedOn = some a → ¬ withinDaysAfter cal period served a)

theorem courtMayJoinCrown_21 (cal : Calendar) (served t : Date) :
    courtMayJoinCrown cal 21 served none t ↔ served.num + 21 < t.num := by
  simp only [courtMayJoinCrown, withinDaysAfter_long cal (show 5 < 21 by decide)]
  constructor
  · rintro ⟨h1, h2, -⟩; omega
  · intro h; refine ⟨by omega, by omega, ?_⟩; intro a ha; cases ha

/-! ## r 19.7: wrongful interference with goods -/

/-- A person who, to the claimant's knowledge, has or claims an interest in
the goods. -/
structure InterestedPerson where
  isParty : Bool
  /-- Named, with address, in the particulars of claim. -/
  namedWithAddress : Bool
  deriving DecidableEq, Repr

/-- r 19.7(1): the particulars name every known interested non-party. -/
def particularsComply (ps : List InterestedPerson) : Bool :=
  ps.all (fun p => p.isParty || p.namedWithAddress)

/-- r 19.7(2): the purposes for which a defendant may apply to have another
person made a party. -/
structure JoinderPurpose where
  /-- (a) whether the other person has a better right to the goods. -/
  betterRight : Bool
  /-- (b) whether they have a claim which might render the defendant doubly
  liable under s 7 Torts (Interference with Goods) Act 1977. -/
  doubleLiability : Bool
  deriving DecidableEq, Repr

abbrev defendantMayApply (isDefendant : Bool) (p : JoinderPurpose) : Prop :=
  isDefendant = true ∧ (p.betterRight = true ∨ p.doubleLiability = true)

/-- r 19.7(3): the court may deprive the other person of their claim against
the defendant if they fail to attend or to comply with directions. -/
abbrev courtMayDeprive (attended compliedWithDirections : Bool) : Prop :=
  attended = false ∨ compliedWithDirections = false

/-- r 19.7(4): the application notice is served on all parties and the other
person. -/
def r19_7ServiceComplete (allParties otherPerson : Bool) : Bool := allParties && otherPerson

/-! ## r 19.8: representative parties with the same interest -/

/-- Whether a judgment binds, and how it may be enforced, in a representative
claim (r 19.8(4), r 19.9(7)). -/
structure RepresentedPerson where
  isParty : Bool
  deriving DecidableEq, Repr

/-- r 19.8(1): a claim may be begun, or ordered to be continued, by or
against representatives where more than one person has the same interest,
unless r 19.9 applies (r 19.8(5)) or the court directs that the person may
not act (r 19.8(2)). -/
abbrev mayActAsRepresentative (personsWithSameInterest : Nat) (r19_9Applies
    courtDirectedNot : Bool) : Prop :=
  1 < personsWithSameInterest ∧ r19_9Applies = false ∧ courtDirectedNot = false

/-- r 19.8(4)(a) / r 19.9(7)(a): the judgment binds every represented person
unless the court otherwise directs. -/
def judgmentBinds (courtOtherwise : Bool) (_p : RepresentedPerson) : Bool := !courtOtherwise

/-- r 19.8(4)(b) / r 19.9(7)(b): enforcement by or against a represented
person who is not a party needs the court's permission.

Modelling choice: the opening words "Unless the court otherwise directs"
govern both sub-paragraphs. `courtOtherwise` here records a direction that
displaces sub-paragraph (b), so that no permission is needed. It is a
separate input from the `courtOtherwise` of `judgmentBinds`, which records a
direction that displaces sub-paragraph (a). The function does not test
whether the judgment binds the person. -/
def mayEnforce (courtOtherwise : Bool) (p : RepresentedPerson) (permission : Bool) : Bool :=
  courtOtherwise || p.isParty || permission

theorem nonparty_needs_permission (p : RepresentedPerson) (h : p.isParty = false) :
    mayEnforce false p false = false := by
  simp [mayEnforce, h]

/-! ## r 19.9: representation of unascertained persons -/

/-- r 19.9(1): the claims to which r 19.9 applies. -/
structure R19_9Scope where
  /-- (a) about the estate of a deceased person. -/
  estate : Bool
  /-- (b) about property subject to a trust. -/
  trustProperty : Bool
  /-- (c) about the meaning of a document, including a statute. -/
  meaningOfDocument : Bool
  deriving DecidableEq, Repr

def R19_9Scope.applies (s : R19_9Scope) : Bool :=
  s.estate || s.trustProperty || s.meaningOfDocument

/-- r 19.9(2): the persons to be represented. -/
structure ToBeRepresented where
  /-- (a) -/
  unborn : Bool
  /-- (b) -/
  cannotBeFound : Bool
  /-- (c) -/
  notEasilyAscertained : Bool
  /-- (d) a class of persons with the same interest ... -/
  sameInterestClass : Bool
  /-- (d)(i) ... one or more of whom is within (a)–(c) ... -/
  someMemberWithinABC : Bool
  /-- (d)(ii) ... or where appointing a representative would further the
  overriding objective. -/
  furthersOverridingObjective : Bool
  deriving DecidableEq, Repr

/-- r 19.9(1)–(2): when the court may appoint a representative. -/
abbrev mayAppointRepresentative (s : R19_9Scope) (t : ToBeRepresented) : Prop :=
  s.applies = true
    ∧ (t.unborn = true ∨ t.cannotBeFound = true ∨ t.notEasilyAscertained = true
        ∨ (t.sameInterestClass = true
            ∧ (t.someMemberWithinABC = true ∨ t.furthersOverridingObjective = true)))

/-- r 19.9(3)(a): who may apply. -/
inductive R19_9Applicant where
  | personSeekingAppointment
  | partyToClaim
  deriving DecidableEq, Repr

/-- r 19.9(4): service of the application notice. -/
structure R19_9Service where
  /-- (a) all parties, if the claim has started. -/
  allParties : Bool
  /-- (b) the person sought to be appointed, if not the applicant or a party. -/
  proposedRepresentative : Bool
  /-- (c) others as the court directs. -/
  directedPersons : Bool
  deriving DecidableEq, Repr

def R19_9Service.complete (s : R19_9Service) (claimStarted repIsApplicantOrParty : Bool) :
    Bool :=
  (!claimStarted || s.allParties) && (repIsApplicantOrParty || s.proposedRepresentative)
    && s.directedPersons

/-- r 19.9(5)–(6): a settlement of a r 19.9 representative claim is valid only
with the court's approval, and the court may approve only if satisfied that
it is for the benefit of all the represented persons. -/
abbrev courtMayApproveSettlement (benefitsAllRepresented : Bool) : Prop :=
  benefitsAllRepresented = true

abbrev settlementEffective (courtApproved : Bool) : Prop := courtApproved = true

/-- r 19.8(5): r 19.8 does not apply where r 19.9 applies. -/
theorem r19_8_excluded_by_r19_9 (n : Nat) (c : Bool) :
    ¬ mayActAsRepresentative n true c := by
  rintro ⟨-, h, -⟩; cases h

/-! ## r 19.10: trustees, executors and administrators -/

/-- r 19.10(2): a judgment in a claim by or against trustees, executors or
administrators binds the beneficiaries (who need not be joined, r 19.10(1))
unless the court orders otherwise. -/
def bindsBeneficiaries (courtOrdersOtherwise : Bool) : Bool := !courtOrdersOtherwise

/-! ## r 19.11: Postal Services Act 2000 -/

/-- r 19.11: an application under s 92 Postal Services Act 2000 is served on
the universal service provider and on the person in whose name proceedings
are to be brought. -/
def r19_11ServiceComplete (universalServiceProvider namedPerson : Bool) : Bool :=
  universalServiceProvider && namedPerson

/-! ## r 19.12: death -/

/-- r 19.12(1): where a person interested has died with no personal
representative, the court may order the claim to proceed without a
representative or appoint one. -/
inductive R19_12_1Order where
  | proceedWithoutRepresentative
  | appointRepresentative
  deriving DecidableEq, Repr

abbrev r19_12_1Available (diedWithInterest hasPersonalRepresentative : Bool) : Prop :=
  diedWithInterest = true ∧ hasPersonalRepresentative = false

/-- r 19.12(2): the proper defendant where the intended defendant has died. -/
inductive DeceasedDefendant where
  /-- (a) the personal representatives. -/
  | personalRepresentatives
  /-- (b)(i) "the estate of" the deceased. -/
  | estateOf
  deriving DecidableEq, Repr

def properDefendant (grantMade : Bool) : DeceasedDefendant :=
  if grantMade then .personalRepresentatives else .estateOf

/-- r 19.12(2)(b)(ii): with no grant, the claimant must apply for an order
appointing a representative of the estate. -/
def mustApplyForRepresentative (grantMade : Bool) : Bool := !grantMade

/-- r 19.12(3): a claim is treated as brought against "the estate of" the
deceased where it names "personal representatives" but no grant has been
made, or where the defendant was already dead when the claim was started. -/
def treatedAsAgainstEstate (namesPersonalRepresentatives grantMade deadWhenStarted : Bool) :
    Bool :=
  (namesPersonalRepresentatives && !grantMade) || deadWhenStarted

/-- r 19.12(5): judgments bind the estate where an order under r 19.12(1) or
(2)(b)(ii) has been made. -/
def bindsEstate (orderUnder1 orderUnder2bii : Bool) : Bool := orderUnder1 || orderUnder2bii

/-- Whenever a claim is treated as against "the estate of" the deceased
because no grant has been made, the claimant must also apply for a
representative to be appointed. -/
theorem estate_claim_needs_representative (dead : Bool) :
    treatedAsAgainstEstate true false dead = true ∧ mustApplyForRepresentative false = true := by
  cases dead <;> decide

/-! ## r 19.13: judgments binding on non-parties -/

/-- r 19.13(1): the claims to which r 19.13 applies. -/
structure R19_13Scope where
  /-- (a) -/
  estate : Bool
  /-- (b) -/
  trustProperty : Bool
  /-- (c) the sale of any property. -/
  saleOfProperty : Bool
  deriving DecidableEq, Repr

def R19_13Scope.applies (s : R19_13Scope) : Bool :=
  s.estate || s.trustProperty || s.saleOfProperty

/-- r 19.13(3): the application (which may be made without notice) must be
supported by written evidence including the reasons why the person should be
bound. -/
abbrev r19_13ApplicationOk (s : R19_13Scope) (writtenEvidenceWithReasons : Bool) : Prop :=
  s.applies = true ∧ writtenEvidenceWithReasons = true

/-- The position of a non-party served with notice of a claim. -/
inductive NoticeStatus where
  /-- r 19.13(5): acknowledged within 14 days, and so a party. -/
  | party
  /-- r 19.13(6): bound by any judgment as if a party. -/
  | boundAsIfParty
  deriving DecidableEq, Repr

/-- r 19.13(5)–(6): the status of a person served with notice of a claim on
day `served`, given when (if ever) they acknowledged service.

[QA r19-13-6-8-b] r 19.13(6) reads "they will be bound by any judgment given
in the claim as if he were a party": S.I. 2023/105 r 12(14)(c) replaced only
the first "he". Grammar only.

Modelling choice: "within 14 days" is read as within 14 days after service
of the notice; an acknowledgment filed later is treated as no
acknowledgment, so the person is bound under r 19.13(6) without becoming a
party. -/
def noticeStatus (cal : Calendar) (served : Date) (aos : Option Date) : NoticeStatus :=
  if aos.any (fun a => decide (withinDaysAfter cal 14 served a)) then .party
  else .boundAsIfParty

/-- However the person responds, they are bound by the judgment in the
claim, either as a party or as if a party (subject to r 19.13(7)). -/
theorem notice_always_binds (cal : Calendar) (served : Date) (aos : Option Date) :
    noticeStatus cal served aos = .party ∨ noticeStatus cal served aos = .boundAsIfParty := by
  unfold noticeStatus; split <;> simp

/-- Acknowledging no later than 14 days after service makes the person a
party. -/
theorem acknowledge_in_time_party (cal : Calendar) (served a : Date)
    (h1 : served.num ≤ a.num) (h2 : a.num ≤ served.num + 14) :
    noticeStatus cal served (some a) = .party := by
  have : withinDaysAfter cal 14 served a :=
    (withinDaysAfter_long cal (by decide) served a).2 ⟨h1, h2⟩
  simp [noticeStatus, this]

/-- r 19.13(7): if the claim form is amended so as substantially to alter the
remedy claimed, the court may direct that the person is not bound unless
re-served with a further notice and the amended claim form.

[QA r19-13-7-justice] legislation.gov.uk reads "substantially to alter the
remedy claimed"; justice.gov.uk reads "relief". The version in force on
5 April 2023 (then r 19.8A(7)) already read "remedy", and S.I. 2023/105
r 12(14)(d) substituted only "them" for "him" in this paragraph. The model
is unaffected. -/
abbrev mayDirectNotBound (amendedSubstantially : Bool) : Prop := amendedSubstantially = true

/-- r 19.13(8)(b)(i): a person served with notice of a judgment or order on
day `served` may apply on day `app` to set it aside or vary it if they have
acknowledged service by then and apply within 28 days after service.

Modelling choice: the 28 days is read as attaching to the application under
para (8)(b)(i), with the acknowledgment a precondition filed no later than the
application.

[QA r19-13-6-8-b] r 19.13(8)(b) reads "may, provided they acknowledges
service": S.I. 2023/105 r 12(14)(e)(ii)(aa) substituted "they" for "he" and
left the verb. Grammar only. -/
abbrev mayApplyToSetAside (cal : Calendar) (served : Date) (aos : Option Date) (app : Date) :
    Prop :=
  (∃ a, aos = some a ∧ a.num ≤ app.num) ∧ withinDaysAfter cal 28 served app

theorem setAside_deadline (cal : Calendar) (served a app : Date)
    (h : mayApplyToSetAside cal served (some a) app) : app.num ≤ served.num + 28 := by
  have := h.2
  rw [withinDaysAfter_long cal (by decide)] at this
  exact this.2

/-! ### r 19.13(9): Part 10 rules that apply

[QA r19-13-9-justice] The justice.gov.uk page prints only sub-paragraph
(b) of r 19.13(9). The legislation.gov.uk text (current to 14 December 2026)
reads: "(9) The following rules of Part 10
(acknowledgment of service) apply— (a) rule 10.4; and (b) rule 10.5, subject
to the modification that references to the defendant are to be read as
references to the person served with the notice." -/

namespace R19_13_9

/-- Rules of Part 10, for r 19.13(9). -/
inductive Part10Rule where
  /-- r 10.4: on receipt of an acknowledgment of service the court must
  notify the claimant in writing. -/
  | r10_4
  /-- r 10.5: contents of the acknowledgment of service. -/
  | r10_5
  /-- Any other rule of Part 10, e.g. r 10.3 (the period for filing), which
  r 19.13(5) replaces with its own 14 days. -/
  | other
  deriving DecidableEq, Repr

/-- r 19.13(9): only rr 10.4 and 10.5 apply to a r 19.13 notice.
[QA r19-13-9-justice] justice.gov.uk omits "(a) rule 10.4; and". -/
def applies : Part10Rule → Bool
  | .other => false
  | _ => true

/-- r 19.13(9)(b): r 10.5 applies with "the defendant" read as "the person
served with the notice"; r 10.4 applies unmodified. -/
def readsDefendantAsPersonServed : Part10Rule → Bool
  | .r10_5 => true
  | _ => false

/-- r 19.13(9)(a) with r 10.4: on receipt of an acknowledgment of service of
the notice, the court must notify the claimant in writing. -/
def courtMustNotifyClaimant (acknowledgmentReceived : Bool) : Bool := acknowledgmentReceived

/-- Only the two listed rules apply; in particular r 10.3's periods do not
govern the time for acknowledging a r 19.13 notice. -/
theorem applies_iff (r : Part10Rule) : applies r = true ↔ r = .r10_4 ∨ r = .r10_5 := by
  cases r <;> simp [applies]

end R19_13_9

/-- r 19.13(9)(b) with r 10.5(1), reading "the defendant" as "the person
served with the notice": the contents of an acknowledgment of service of a
r 19.13 notice. -/
structure NoticeAcknowledgment where
  /-- r 10.5(1)(a): on the relevant form. -/
  onRelevantForm : Bool
  /-- r 10.5(1)(b): signed by the person served or their legal
  representative or litigation friend. -/
  signed : Bool
  /-- r 10.5(1)(c): includes the person served's address for service. -/
  addressForService : Bool
  /-- r 10.5(1)(d): sets out the person served's name in full (correcting
  any misdescription, followed by "described as" and the incorrect name). -/
  nameInFull : Bool
  deriving DecidableEq, Repr

/-- r 19.13(9)(b), r 10.5(1)(a)–(d): the acknowledgment has the required
contents. -/
def NoticeAcknowledgment.valid (a : NoticeAcknowledgment) : Bool :=
  a.onRelevantForm && a.signed && a.addressForService && a.nameInFull

/-- An acknowledgment of a r 19.13 notice that omits the person's address
for service does not comply with r 10.5 as applied by r 19.13(9)(b). -/
theorem acknowledgment_needs_address (a : NoticeAcknowledgment)
    (h : a.addressForService = false) : a.valid = false := by
  simp [NoticeAcknowledgment.valid, h]

/-! ## Examples -/

/-- A claim against a negligent driver. Limitation expires on 10 March 2024;
the claim was issued on 1 March 2024 against the wrong company, and the
application to substitute the right company (named in mistake) is heard on
1 July 2024. r 19.6 applies and the substitution is permitted. -/
def mistakeCase : Proposal where
  change := .substitute
  side := .defendant
  started := Date.ofYMD 2024 3 1
  orderDate := Date.ofYMD 2024 7 1
  limitation := some ⟨.limitationAct1980, Date.ofYMD 2024 3 10⟩
  desirability := ⟨false, false, false, false, false, true⟩
  grounds := ⟨true, false, false, false⟩
  personalInjury := false
  piDirection := none

example : mistakeCase.afterLimitation = true := by decide
example : mistakeCase.courtMayChange := by decide
/-- The same facts, but seeking to *add* the company rather than substitute
it: the mistake ground is not available, and the court has no power to make
the addition. -/
example : ¬ ({ mistakeCase with change := .add } : Proposal).courtMayChange := by decide
/-- If the claim was issued one day after limitation expired, there can be no
substitution. -/
example : ¬ ({ mistakeCase with started := Date.ofYMD 2024 3 11 } : Proposal).courtMayChange := by
  decide
/-- Before limitation expires, r 19.2(4)(b) governs. This example depends on
the disjunctive reading of r 19.2(4) (see `r19_2Power`): sub-paragraph (b)
alone is taken to be enough. -/
example : ({ mistakeCase with orderDate := Date.ofYMD 2024 3 5 } : Proposal).courtMayChange := by
  decide

/-- If notice to the Crown is given on 1 February 2024, the earliest day for a
declaration of incompatibility is 23 February 2024. -/
example : mayDeclareIncompatibility Calendar.englandWales 21 (some (Date.ofYMD 2024 2 1))
    (Date.ofYMD 2024 2 23) := by decide
example : ¬ mayDeclareIncompatibility Calendar.englandWales 21 (some (Date.ofYMD 2024 2 1))
    (Date.ofYMD 2024 2 22) := by decide

/-- Notice of a claim is served on 2 December 2024. An acknowledgment on
16 December makes the person a party; one on 17 December is too late. -/
example : noticeStatus Calendar.englandWales (Date.ofYMD 2024 12 2)
    (some (Date.ofYMD 2024 12 16)) = .party := by decide
example : noticeStatus Calendar.englandWales (Date.ofYMD 2024 12 2)
    (some (Date.ofYMD 2024 12 17)) = .boundAsIfParty := by decide

end Part19
end CPR
