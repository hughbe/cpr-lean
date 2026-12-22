import CPR.Part57.Main

/-!
# CPR Part 57, Sections II–VI

Rectification of wills, substitution and removal of personal
representatives, the Inheritance (Provision for Family and Dependants) Act
1975, the Presumption of Death Act 2013 and the Guardianship (Missing
Persons) Act 2017. Source and comparison as in `CPR/Part57/Main.lean`
(legislation.gov.uk text, up to date to 14 December 2026, modelled).

| Rule | Subject | Status |
|---|---|---|
| r 57.12 | Rectification: every personal representative joined; lodging the grant (PD 57) | formalised ((3) structural) |
| r 57.13 | Substitution/removal of PRs: PTP List; every PR joined; applications | formalised ((4) structural) |
| r 57.14 | Section IV scope | structural |
| r 57.15 | 1975 Act: PTP List or Family Division; orders regime in the Family Division | formalised |
| r 57.16 | 1975 Act: Part 8; claimant's evidence; claim without a grant; 21-day response; PR's evidence | formalised (the PD 57 content of (5) is PD 57 para 16, which is modelled in `CPR/PD/PD57.lean`) |
| r 57.17 | Section V scope and definitions | formalised |
| r 57.18 | 2013 Act: PTP List or Family Division | formalised |
| r 57.19 | 2013 Act: Part 8 as modified; intervention 21 days; out of jurisdiction +7 | formalised (the PD 57B content of (2) is PD 57B para 1.1, which is modelled in `CPR/PD/PD57B.lean`) |
| r 57.20 | 2013 Act: who must be given notice; 7 days | formalised |
| r 57.21 | 2013 Act: advertisement within 7 days; newspaper page filed 5 days before hearing | formalised |
| r 57.22 | 2013 Act: interveners | formalised ((3) structural) |
| r 57.23 | 2013 Act: s 12 information orders | formalised |
| r 57.24 | 2013 Act: copy declaration to the Public Guardian | formalised |
| r 57.25 | Section VI scope and definitions | formalised |
| r 57.26 | 2017 Act: PTP List or Family Division | formalised |
| r 57.27 | 2017 Act: guardianship claims under Part 8; first hearing ≥ 56 days; missing person as defendant; rules disapplied | formalised |
| r 57.28 | 2017 Act: applications under Part 23 as modified; first hearing ≥ 56 days | formalised ((5)–(7) structural) |
| r 57.29 | 2017 Act: notice (14 days) and advertisement; witness statement 7 days before hearing | formalised |
| r 57.30 | 2017 Act: notice of applications relating to guardianship orders; court's own motion | formalised ((4)–(5) structural) |
| r 57.31 | 2017 Act: interveners | formalised ((2), (6) structural) |
| r 57.32 | 2017 Act: copies of orders to the Public Guardian | formalised |
| r 57.33 | Death of the missing person; combined claims; continuing under the 2013 Act | formalised ((4) structural) |

Counts for this file: 21 formalised, 0 partial, 1 structural, 0 omitted.

The 6-month time limit for applications under s 1 of the 1975 Act (s 4 of
the Act) is statutory; the rules refer to s 4 only in the note to
r 57.16(3B) (applications before a grant), so it is not modelled.
-/

namespace CPR
namespace Part57

open Date Part02 Part07

/-! ## rr 57.12–57.13: rectification; substitution and removal of personal representatives -/

/-- **r 57.12(2), r 57.13(3)**: every personal representative of the estate
is joined as a party (people identified by number). -/
def allPRsJoined (personalRepresentatives parties : List Nat) : Bool :=
  personalRepresentatives.all (parties.contains ·)

theorem allPRsJoined_iff (prs parties : List Nat) :
    allPRsJoined prs parties = true ↔ ∀ p ∈ prs, p ∈ parties := by
  simp [allPRsJoined]

/-- Whether substitution or removal is sought by claim or by application in
existing proceedings (r 57.13(5)). -/
inductive PRMode
  | claim
  | applicationInExistingProceedings
  deriving DecidableEq, Repr

/-- A claim or application for substitution or removal of a personal
representative (s 50 Administration of Justice Act 1985). -/
structure PRSubstitution where
  mode : PRMode
  venue : Venue
  personalRepresentatives : List Nat
  parties : List Nat
  deriving DecidableEq, Repr

/-- **r 57.13(2)–(3), (5)**: a claim must be started in a PTP List of the
Business and Property Division; every PR is joined. By (5) the joinder rule
applies equally to an application in existing proceedings.

Modelling choice: r 57.13(5) reads "references to claims" as references to
applications; the venue requirement of (2) is not carried over to an
application, which is made in whatever court the existing proceedings are. -/
def PRSubstitution.compliant (s : PRSubstitution) : Bool :=
  (s.mode != .claim || s.venue.inPTPList) && allPRsJoined s.personalRepresentatives s.parties

/-- A substitution claim brought in the Family Division is not properly
started. -/
theorem PRSubstitution.not_familyDivision (s : PRSubstitution) (seat : Part57A.HighCourtSeat)
    (hm : s.mode = .claim) (hv : s.venue = .familyDivision seat) : s.compliant = false := by
  simp [PRSubstitution.compliant, hm, hv, Venue.inPTPList]

/-! ## rr 57.14–57.16: Inheritance (Provision for Family and Dependants) Act 1975 -/

/-- Who draws up and serves orders (r 57.15(2), r 57.18(2), r 57.26(2)).

[QA r57-15-2] r 57.15(2) applies "the provisions of the Family Proceedings
Rules 1991 ... relating to the drawing up and service of orders". Those
rules were revoked and replaced by the Family Procedure Rules 2010
(S.I. 2010/2955) from 6 April 2011; r 57.18(2) cites "the Family Procedure
Rules 2010" and r 57.26(2) "Part 29 of the Family Procedure Rules 2010".
justice.gov.uk prints "Family Proceedings Rules 2010", a title no
instrument has.

Modelling choice: `familyRules` stands for the family rules on drawing up
and serving orders, read in r 57.15(2) as those of the 2010 Rules
(`r57_15_2_cites_revoked`). -/
inductive OrdersRegime
  /-- CPR Part 40 and PD 40B. -/
  | cprPart40
  /-- The family rules on drawing up and serving orders. -/
  | familyRules
  deriving DecidableEq, Repr

/-- The family rules cited in rr 57.15(2), 57.18(2) and 57.26(2). -/
inductive FamilyRulesCited
  /-- The Family Proceedings Rules 1991 (r 57.15(2)). -/
  | fpr1991
  /-- The Family Procedure Rules 2010 (r 57.18(2); Part 29 of them in
  r 57.26(2)). -/
  | fpr2010
  deriving DecidableEq, Repr

/-- The day from which the cited rules are no longer in force: the Family
Proceedings Rules 1991 were revoked from 6 April 2011, when the Family
Procedure Rules 2010 came into force. -/
def FamilyRulesCited.revokedFrom : FamilyRulesCited → Option Date
  | .fpr1991 => some (Date.ofYMD 2011 4 6)
  | .fpr2010 => none

/-- The rules in force on day `t`. -/
def FamilyRulesCited.inForceOn (f : FamilyRulesCited) (t : Date) : Bool :=
  f.revokedFrom.all (t.num < ·.num)

/-- The rules each provision cites, by rule number (15, 18 or 26 in r 57.x(2)). -/
def citedIn : Nat → FamilyRulesCited
  | 15 => .fpr1991
  | _ => .fpr2010

/-- [QA r57-15-2] On any day from 6 April 2011, r 57.15(2) read literally
points to rules no longer in force, while r 57.18(2) and r 57.26(2) point to
rules that are. -/
theorem r57_15_2_cites_revoked (t : Date) (h : (Date.ofYMD 2011 4 6).num ≤ t.num) :
    (citedIn 15).inForceOn t = false ∧ (citedIn 18).inForceOn t = true ∧
      (citedIn 26).inForceOn t = true := by
  simp only [citedIn, FamilyRulesCited.inForceOn, FamilyRulesCited.revokedFrom,
    Option.all_some, Option.all_none, decide_eq_false_iff_not, and_true]
  omega

/-- **r 57.15(1), r 57.18(1), r 57.26(1)**: proceedings under the 1975, 2013
and 2017 Acts in the High Court must be issued in a PTP List of the Business
and Property Division or in the Family Division.

[QA r57-15-1-a-si-2026-817] S.I. 2026/817, r 13(6), as made, substitutes for
"the Chancery Division" in each of the three rules the words "a Property,
Trusts and Probate List of the Business and Property Division.", with a
full stop before the "; or" that follows. legislation.gov.uk and
justice.gov.uk print the words without the full stop, and the model follows
them. -/
def Venue.statutoryHighCourtOk : Venue → Bool
  | .familyDivision _ => true
  | v => v.inPTPList

/-- **r 57.15(2), r 57.18(2), r 57.26(2)**: the CPR apply in the Family
Division, except that the family rules on drawing up and serving orders
replace Part 40 and PD 40B. -/
def Venue.ordersRegime : Venue → OrdersRegime
  | .familyDivision _ => .familyRules
  | _ => .cprPart40

/-- The family rules on orders only ever apply in the Family Division. -/
theorem ordersRegime_family (v : Venue) (h : v.ordersRegime = .familyRules) :
    ∃ s, v = .familyDivision s := by
  cases v <;> simp_all [Venue.ordersRegime]

/-- r 57.16(3)–(3A): the claimant's written evidence under the 1975 Act. -/
structure InheritanceClaimantEvidence where
  /-- A grant of probate or letters of administration has been obtained. -/
  grantObtained : Bool
  /-- (3)(a) an official copy of the grant is exhibited. -/
  grantCopyExhibited : Bool
  /-- (3)(b) official copies of every testamentary document admitted to
  proof are exhibited. -/
  testamentaryDocCopiesExhibited : Bool
  /-- (3A)(a) explains why no grant could be obtained. -/
  explainsNoGrant : Bool
  /-- (3A)(b) the original or a copy of the will is available ... -/
  willOrCopyAvailable : Bool
  /-- ... and accompanies the evidence. -/
  willOrCopyAccompanies : Bool
  /-- (3A)(c)(i)–(iv) details of property, liabilities, holders of documents
  and beneficiaries, so far as known. -/
  estateInformation : Bool
  deriving DecidableEq, Repr

/-- **r 57.16(3)–(3A)**: the evidence is complete. -/
def InheritanceClaimantEvidence.complete (e : InheritanceClaimantEvidence) : Bool :=
  if e.grantObtained then e.grantCopyExhibited && e.testamentaryDocCopiesExhibited
  else e.explainsNoGrant && (!e.willOrCopyAvailable || e.willOrCopyAccompanies) &&
    e.estateInformation

/-- **r 57.16(3A)**: a claim may be made without naming a defendant only
where no grant has been obtained. -/
abbrev mayClaimWithoutDefendant (grantObtained : Bool) : Prop := grantObtained = false

/-- **r 57.16(4)–(4A)**: the defendant's period in days, after service of
the claim form, to file and serve its acknowledgment of service and any
written evidence: 21 days, or out of the jurisdiction 7 days longer than the
r 6.35 / PD 6B acknowledgment period.

Modelling choice: for r 6.32 service the r 6.35(2) period (21 days after
service of the particulars) is applied from service of the claim form,
since a Part 8 claim form contains the claimant's case. -/
def inheritanceResponsePeriod : ServiceRoute → Nat
  | .within => 21
  | .underR632 => Part06.period635 false .acknowledgment + 7
  | .underR633 n => n + 7

def inheritanceResponseDeadline (claimFormServed : Date) (r : ServiceRoute) : Date :=
  claimFormServed + inheritanceResponsePeriod r

/-- A 1975 Act defendant has 7 days more than the 14 of r 8.3(1) to
acknowledge service ... -/
theorem inheritance_aos_seven_days_longer (cf : Date) :
    (inheritanceResponseDeadline cf .within).num = (Part08.aosDeadline cf).num + 7 := by
  simp [inheritanceResponseDeadline, inheritanceResponsePeriod, Part08.aosDeadline]

/-- ... and its evidence is due on the same day as the acknowledgment (not
with the acknowledgment as under r 8.5(3)): the latest day for both is
21 days after service. -/
theorem inheritance_response_inTime_iff (cal : Calendar) (cf d : Date) :
    withinDaysAfter cal 21 cf d ↔
      cf.num ≤ d.num ∧ d.num ≤ (inheritanceResponseDeadline cf .within).num := by
  rw [withinDaysAfter_long cal (by decide)]
  simp [inheritanceResponseDeadline, inheritanceResponsePeriod]

/-- Served in Scotland or Northern Ireland: 28 days. -/
example : inheritanceResponsePeriod .underR632 = 28 := by decide

/-- **r 57.16(1)** with r 8.1(5) / r 12.2(b): a 1975 Act claim is a Part 8
claim, so default judgment is never available. -/
theorem inheritance_no_default_judgment (c : Part12.Claim)
    (h : c.exclusions.part8Claim = true) : ∀ t, ¬ c.mayObtainDefaultJudgment t :=
  Part08.no_default_judgment c h

/-- **r 57.16(5)**: a defendant who is a personal representative of the
deceased must file and serve written evidence (contents in PD 57 para 16,
which is modelled in `CPR/PD/PD57.lean`). -/
abbrev prEvidenceDuty (isPR evidenceFiledAndServed : Bool) : Prop :=
  isPR = true → evidenceFiledAndServed = true

/-! ## rr 57.17–57.24: Presumption of Death Act 2013 -/

/-- **r 57.17(2)(b)–(c)**: the two kinds of claim under the 2013 Act.

[QA r57-17-2] r 57.17(2) opens "In this Section, terms used in the
Presumption of Death Act 2013 Act have the meaning given by that Act":
"Act" is printed twice. The error is in the wording only, and nothing in the model turns on it. -/
inductive DeathClaim
  /-- s 1: a declaration that a missing person is presumed to be dead. -/
  | declaration
  /-- s 5: an order varying or revoking a declaration. -/
  | variationOrder
  deriving DecidableEq, Repr

/-- **r 57.19(5)(c), (7)**: the period, after service of the claim form, for
filing and serving a notice of intention to intervene or an application for
permission to intervene: 21 days instead of the 14 of r 8.3; out of the
jurisdiction 7 days longer than the r 6.35 / PD 6B acknowledgment period.

[QA part57-wording-slips] r 57.19(7) has "acknowledgement of service"; the
rest of Part 57, r 57.19(5) included, has "acknowledgment". -/
def interventionPeriod : ServiceRoute → Nat
  | .within => 21
  | .underR632 => Part06.period635 false .acknowledgment + 7
  | .underR633 n => n + 7

/-- The 2013 Act intervention period and the 1975 Act response period are
the same in every case. -/
theorem interventionPeriod_eq (r : ServiceRoute) :
    interventionPeriod r = inheritanceResponsePeriod r := by
  cases r <;> rfl

/-- The relationship of a person to the missing person, for the notice
lists of rr 57.20, 57.29 and 57.30. -/
inductive Relation
  | spouseOrCivilPartner
  | parent
  | child
  | sibling
  /-- The nearest relative known to the claimant, outside the four classes
  above. -/
  | nearestOtherRelative
  /-- r 57.20(1)(f), (2)(g): any other person (in particular an insurance
  company) appearing to the claimant to have an interest. -/
  | interestedPerson
  /-- r 57.20(2)(a): the claimant for the declaration or previous variation
  order sought to be varied or revoked. -/
  | previousClaimant
  /-- r 57.29(1)(a)(vi), r 57.30(1)(f): a guardian or former guardian. -/
  | guardianOrFormerGuardian
  /-- r 57.29(1)(a)(vii), r 57.30(1)(g): a person who previously intervened
  in or became a party to proceedings for a guardianship order about the
  missing person. -/
  | previousIntervenerOrParty
  | other
  deriving DecidableEq, Repr

/-- The close family classes (r 57.20(1)(a)–(d) etc.). -/
def Relation.closeFamily : Relation → Bool
  | .spouseOrCivilPartner | .parent | .child | .sibling => true
  | _ => false

structure Person where
  relation : Relation
  isClaimant : Bool
  /-- r 57.29(1)(a), r 57.30(1): the person's identity and a current
  residential or e-mail address or nominated address for service are known
  to the claimant or applicant. -/
  identityAndAddressKnown : Bool := true
  deriving DecidableEq, Repr

/-- Whether anyone (claimant included) is in a close family class. -/
def anyCloseFamily (people : List Person) : Bool := people.any (·.relation.closeFamily)

/-- **r 57.20(1)–(2)**: whether the claimant must serve a copy of the claim
on person `p` (one of `people`, the persons known to exist).

Modelling choice: "if there are no persons within sub-paragraphs (a) to (d)"
is read as no such person existing at all, the claimant included (so a
claimant who is the missing person's only sibling need not notify a more
remote relative). -/
def mustNotify57_20 (k : DeathClaim) (people : List Person) (p : Person) : Bool :=
  !p.isClaimant &&
    match p.relation with
    | .spouseOrCivilPartner | .parent | .child | .sibling | .interestedPerson => true
    | .nearestOtherRelative => !anyCloseFamily people
    | .previousClaimant => k == .variationOrder
    | _ => false

/-- The claimant never has to serve itself. -/
theorem claimant_not_notified (k : DeathClaim) (ps : List Person) (p : Person)
    (h : p.isClaimant = true) : mustNotify57_20 k ps p = false := by
  simp [mustNotify57_20, h]

/-- The nearest other relative is served only where there is no spouse or
civil partner, parent, child or sibling. -/
theorem nearest_relative_only_if_no_close_family (k : DeathClaim) (ps : List Person)
    (p : Person) (hp : p.relation = .nearestOtherRelative) (h : mustNotify57_20 k ps p = true) :
    anyCloseFamily ps = false := by
  simp [mustNotify57_20, hp] at h; simp [h.2]

/-- Example: a wife claims a declaration about her missing husband, whose
mother is alive and whose life insurer has an interest. She must serve the
mother and the insurer; the husband's cousin (nearest other relative) need
not be served. -/
example :
    let wife : Person := ⟨.spouseOrCivilPartner, true, true⟩
    let mother : Person := ⟨.parent, false, true⟩
    let insurer : Person := ⟨.interestedPerson, false, true⟩
    let cousin : Person := ⟨.nearestOtherRelative, false, true⟩
    let ps := [wife, mother, insurer, cousin]
    (ps.filter (mustNotify57_20 .declaration ps)) = [mother, insurer] := by decide

/-- **r 57.20(3), r 57.21(1)**: notice must be served, and the advertisement
published, within 7 days after issue (r 2.8: every day counts). -/
abbrev withinSevenDaysOfIssue (cal : Calendar) (issued d : Date) : Prop :=
  withinDaysAfter cal 7 issued d

/-- **r 57.21(1)**: the advertisement (in the PD 57B form, in at least one
newspaper circulating near the missing person's last known address). -/
structure Advertisement where
  publishedOn : Date
  inPD57BForm : Bool
  localNewspaper : Bool
  deriving DecidableEq, Repr

/-- **r 57.21**: the advertisement requirements, with the copy page filed
at least 5 days before the hearing (r 2.8(4): a period of 5 days or less,
so weekends, bank holidays, Christmas Day and Good Friday do not count). -/
abbrev Advertisement.compliant (cal : Calendar) (a : Advertisement) (issued hearing : Date)
    (pageFiledOn : Date) : Prop :=
  a.inPD57BForm = true ∧ a.localNewspaper = true ∧ withinSevenDaysOfIssue cal issued a.publishedOn ∧
    atLeastDaysBefore cal 5 hearing pageFiledOn

/-- Example: for a hearing on Monday 15 June 2026, five clear business days
(8–12 June) must lie between filing and the hearing. The last day that
satisfies the count is Sunday 7 June (when the court office is closed, so in
practice Friday 5 June); Monday 8 June is too late (only 4 clear business
days remain). -/
example : lastDayBefore Calendar.englandWales 5 (Date.ofYMD 2026 6 15) = some (Date.ofYMD 2026 6 7) ∧
    atLeastDaysBefore Calendar.englandWales 5 (Date.ofYMD 2026 6 15) (Date.ofYMD 2026 6 5) ∧
    ¬ atLeastDaysBefore Calendar.englandWales 5 (Date.ofYMD 2026 6 15) (Date.ofYMD 2026 6 8) := by
  decide

/-- r 57.22: who may intervene under the 2013 Act.

[QA part57-wording-slips] r 57.22(1) refers to "a person who is entitled to
intervene in proceedings under section 11(1)" without naming the Act;
r 57.23(1) has "section 12(1) of the 2013 Act". -/
inductive IntervenerKind
  | attorneyGeneral
  /-- A person entitled to intervene under s 11(1) of the 2013 Act. -/
  | entitledUnderS11
  | other
  deriving DecidableEq, Repr

inductive InterventionStep
  /-- r 57.22(1): notify the court of the intention to intervene. -/
  | notifyIntention
  /-- r 57.22(2): apply for permission to intervene. -/
  | applyForPermission
  deriving DecidableEq, Repr

/-- **r 57.22(1)–(2)**: the Attorney General and s 11(1) persons notify;
anyone else needs permission. -/
def requiredStep : IntervenerKind → InterventionStep
  | .attorneyGeneral | .entitledUnderS11 => .notifyIntention
  | .other => .applyForPermission

/-- **r 57.22(4)**: the court may direct that an intervener be joined as a
claimant or defendant, except the Attorney General. -/
def mayDirectJoinder : IntervenerKind → Bool
  | .attorneyGeneral => false
  | _ => true

theorem attorneyGeneral_never_joined : mayDirectJoinder .attorneyGeneral = false := rfl

/-- r 57.23(1): an application for an order under s 12(1) of the 2013 Act
(requirement to provide information). -/
structure InformationApplication where
  supportedByEvidence : Bool
  /-- (a) specifies or describes the information sought. -/
  specifiesInformation : Bool
  /-- (b) sets out why the respondent is believed likely to have it. -/
  reasonsForBelief : Bool
  /-- (c) further details of the missing person, where known. -/
  furtherDetailsOfMissingPerson : Bool
  hearing : Date
  /-- (2) when the application notice was served on the respondent and on
  every other party (s 20(2)); `none` if anyone was not served. -/
  servedOnAllOn : Option Date
  deriving DecidableEq, Repr

/-- **r 57.23(1)–(2)**: the application is in order: complete evidence, and
service on the respondent and every other party at least 14 days before the
hearing (clear days, r 2.8). -/
abbrev InformationApplication.compliant (cal : Calendar) (a : InformationApplication) : Prop :=
  a.supportedByEvidence = true ∧ a.specifiesInformation = true ∧ a.reasonsForBelief = true ∧
    a.furtherDetailsOfMissingPerson = true ∧
    match a.servedOnAllOn with
    | some d => atLeastDaysBefore cal 14 a.hearing d
    | none => False

/-- Service 14 clear days before the hearing means service on or before the
15th day before it. -/
theorem InformationApplication.service_iff (cal : Calendar) (h d : Date) :
    atLeastDaysBefore cal 14 h d ↔ d.num + 15 ≤ h.num := by
  rw [atLeastDaysBefore_long cal (by decide)]

/-- **r 57.23(3)**: an application to discharge or vary a s 12(1) order may
be made without notice unless the court directs otherwise. -/
def mayApplyWithoutNotice (courtDirectsNotice : Bool) : Bool := !courtDirectsNotice

/-- **r 57.24**: the court must send a copy of a declaration of presumed
death to the Public Guardian where it satisfies s 3(3)(a) or (b) of the 2013
Act. -/
def mustSendDeclarationToPublicGuardian (satisfiesS3_3a_or_b : Bool) : Bool := satisfiesS3_3a_or_b

/-! ## rr 57.25–57.33: Guardianship (Missing Persons) Act 2017 -/

/-- **r 57.25(2)(c)–(e)**: the kinds of proceedings in Section VI.

[QA part57-section-vi-slips] r 57.25(2)(e) excludes "an application for a
revocation/variation of a guardianship order"; the term defined in
r 57.25(2)(d), and used in rr 57.28(1), 57.29(1) and 57.31(1), is "an
application for a revocation/variation order". -/
inductive GuardianshipProceeding
  /-- (c) a claim for a guardianship order (s 2). -/
  | claimForGuardianshipOrder
  /-- (d) an application for a variation (s 12) or revocation (s 13)
  order. -/
  | revocationVariation
  /-- (e) any other application relating to the exercise of a guardian's
  functions. -/
  | relatingToGuardianshipOrder
  deriving DecidableEq, Repr

/-- **r 57.27(1), r 57.28(1)**: the procedure. -/
def GuardianshipProceeding.procedure : GuardianshipProceeding → String
  | .claimForGuardianshipOrder => "Part 8"
  | _ => "Part 23 (as modified by r 57.28 and PD 57C para 2)"

/-- **r 57.27(4)(c), (5)**: the rules that do not apply to a claim for a
guardianship order (service of the claim form; Part 8 acknowledgment and
evidence).

[QA part57-section-vi-slips] r 57.27(5) reads "(rules relating to part 8
claims)", with a lower-case "part". -/
def disappliedFor57_27 : List String := ["6.9", "6.15", "6.16", "7.5", "8.3", "8.4", "8.5"]

/-- The four-month limit of r 7.5 does not govern a guardianship claim. -/
theorem r7_5_disapplied : "7.5" ∈ disappliedFor57_27 := by decide

/-- **r 57.27(2), r 57.28(3)**: unless the court otherwise orders, the first
hearing is fixed not less than 56 days from the date of issue (clear days,
r 2.8(3)); any person may apply for an earlier date.

Modelling choice: "not less than 56 days from the date of issue" is counted
in clear days under r 2.8(3) (the day of issue and the hearing day both
excluded), as for "at least n days after".

[QA part57-section-vi-slips] r 57.27(2) reads "the court shall fix a date
for the first hearing of the claim and which shall, unless the court
otherwise orders, be not less than 56 days from the date of issue";
r 57.28(3) has the same sentence without "and". -/
abbrev firstHearingOk (cal : Calendar) (issued hearing : Date) (courtOrderedOtherwise : Bool) :
    Prop :=
  courtOrderedOtherwise = true ∨ atLeastDaysAfter cal 56 issued hearing

/-- Without an order, the first hearing is at least 57 days after issue. -/
theorem firstHearing_57 (cal : Calendar) (i h : Date) (hk : firstHearingOk cal i h false) :
    i.num + 57 ≤ h.num := by
  rcases hk with hk | hk
  · simp at hk
  · rw [atLeastDaysAfter_long cal (by decide)] at hk; omega

/-- Example: a claim issued on Monday 5 January 2026 cannot have its first
hearing before Tuesday 3 March 2026 unless the court orders otherwise. -/
example : earliestDayAfter Calendar.englandWales 56 (Date.ofYMD 2026 1 5) =
    some (Date.ofYMD 2026 3 3) := by decide

/-- **r 57.27(4)**: the missing person is named as defendant but need not be
served unless the court orders; the court considers service at the first
hearing. -/
abbrev mustServeMissingPerson (courtOrdersService : Bool) : Prop := courtOrdersService = true

/-- **r 57.29(1)(a), r 57.30(1)**: whether notice must be sent to person `p`
(one of `people`). Only persons whose identity and address are known count;
the nearest other relative only where there is no spouse or civil partner,
parent, child or sibling. Interested persons such as insurers are not on
these lists (contrast r 57.20).

Modelling choice: as for r 57.20, "no persons within (i) to (iv)" means none
exists, whether or not their address is known. The claimant or applicant
is not required to send notice to themselves, although rr 57.29 and 57.30
(unlike r 57.20) do not say "where not the claimant". -/
def mustNotify2017 (people : List Person) (p : Person) : Bool :=
  !p.isClaimant && p.identityAndAddressKnown &&
    match p.relation with
    | .spouseOrCivilPartner | .parent | .child | .sibling
    | .guardianOrFormerGuardian | .previousIntervenerOrParty => true
    | .nearestOtherRelative => !anyCloseFamily people
    | _ => false

/-- A relative whose address is unknown need not be sent notice. -/
theorem unknown_address_no_notice (ps : List Person) (p : Person)
    (h : p.identityAndAddressKnown = false) : mustNotify2017 ps p = false := by
  simp [mustNotify2017, h]

/-- An insurer with an interest must be served under the 2013 Act
(r 57.20) but is not on the 2017 Act list. -/
theorem insurer_2013_not_2017 (ps : List Person) (p : Person)
    (hr : p.relation = .interestedPerson) (hc : p.isClaimant = false) :
    mustNotify57_20 .declaration ps p = true ∧ mustNotify2017 ps p = false := by
  simp [mustNotify57_20, mustNotify2017, hr, hc]

/-- The timetable for notice under r 57.29 (claims and revocation/variation
applications) and r 57.30 (applications relating to guardianship orders). -/
structure NoticeTimetable where
  cal : Calendar
  /-- When the court notified the date of the first hearing. -/
  hearingNotified : Date
  firstHearing : Date
  /-- When notice was sent (r 57.29(1)(a), r 57.30(1)). -/
  noticeSentOn : Date
  /-- r 57.29(1)(b): when the claim/application was advertised (`none` for
  r 57.30, where advertisement is only by direction, (4)(a)). -/
  advertisedOn : Option Date
  /-- r 57.29(3), r 57.30(3): when the witness statement confirming
  compliance (with Form N215 and evidence of the advertisement) was filed. -/
  witnessStatementOn : Date

/-- **r 57.29(1), (3)**: notice sent and advertisement made within 14 days
of notification of the first hearing date; witness statement filed no later
than 7 days before the first hearing.

Modelling choice: "no later than 7 days before" is read as "at least 7 clear
days before" (r 2.8(3)). -/
abbrev NoticeTimetable.compliant57_29 (t : NoticeTimetable) : Prop :=
  withinDaysAfter t.cal 14 t.hearingNotified t.noticeSentOn ∧
    (match t.advertisedOn with
     | some d => withinDaysAfter t.cal 14 t.hearingNotified d
     | none => False) ∧
    atLeastDaysBefore t.cal 7 t.firstHearing t.witnessStatementOn

/-- **r 57.30(1), (3)**: unless the court dispenses with notice, notice
sent within 14 days after notification of the hearing date and the witness
statement filed no later than 7 days before the first hearing.

[QA part57-section-vi-slips] r 57.30(5) (the court considering a power
without an application, structural) numbers its sub-paragraphs "(i)" and
"(ii)", where r 57.30(1) and (4) letter theirs "(a)", "(b)", and
(5)(i) reads "in such manner the court may direct" where (5)(ii) reads "in
such manner as the court may direct". -/
abbrev NoticeTimetable.compliant57_30 (t : NoticeTimetable) (dispensed : Bool) : Prop :=
  dispensed = true ∨
    (withinDaysAfter t.cal 14 t.hearingNotified t.noticeSentOn ∧
      atLeastDaysBefore t.cal 7 t.firstHearing t.witnessStatementOn)

/-- A r 57.29 claimant who has done everything a r 57.30 applicant must do,
and has also advertised, has complied with r 57.30 (the r 57.29 duties are
the stricter). -/
theorem compliant57_29_implies_57_30 (t : NoticeTimetable) (h : t.compliant57_29) (b : Bool) :
    t.compliant57_30 b :=
  .inr ⟨h.1, h.2.2⟩

/-- r 57.31: a person seeking to intervene under the 2017 Act. -/
structure Intervention where
  cal : Calendar
  /-- Entitled to intervene under s 21(1) of the 2017 Act. -/
  entitledS21 : Bool
  firstHearing : Date
  /-- When the notice of intention (r 57.31(1)) or application for
  permission (r 57.31(4)) was given or filed and served. -/
  steppedOn : Date
  /-- The court granted permission (for non-entitled persons). -/
  permissionGranted : Bool

/-- **r 57.31(1), (4)**: the step is taken not less than 14 days before the
first hearing (clear days, r 2.8). -/
abbrev Intervention.timely (i : Intervention) : Prop :=
  atLeastDaysBefore i.cal 14 i.firstHearing i.steppedOn

/-- **r 57.31(3)–(4), (6)**: who may intervene. An entitled person may
intervene even after failing to give timely notice (lateness is relevant only
to costs); anyone else needs the court's permission. -/
abbrev Intervention.mayIntervene (i : Intervention) : Prop :=
  i.entitledS21 = true ∨ i.permissionGranted = true

/-- **r 57.31(3)**: a late notice may be taken into account on costs. -/
abbrev Intervention.lateNoticeCostsRelevant (i : Intervention) : Prop :=
  i.entitledS21 = true ∧ ¬ i.timely

/-- An entitled person's late notice does not stop it intervening. -/
theorem Intervention.entitled_late_may_intervene (i : Intervention) (h : i.entitledS21 = true)
    (_hl : ¬ i.timely) : i.mayIntervene := .inl h

/-- A person without a s 21(1) entitlement cannot intervene without
permission, however early it applies. -/
theorem Intervention.others_need_permission (i : Intervention) (h : i.entitledS21 = false)
    (hp : i.permissionGranted = false) : ¬ i.mayIntervene := by
  rintro (h' | h') <;> simp_all

/-- **r 57.31(5)**: within 7 days of receiving an application for
permission to intervene, the claimant/applicant (a) serves the claim form or
application, evidence and hearing notice on an applicant not already served,
and (b) files and serves a statement of whether it objects, with evidence. -/
abbrev responseToPermissionApplicationInTime (cal : Calendar) (received : Date)
    (alreadyServed : Bool) (documentsServedOn : Option Date) (statementOn : Date) : Prop :=
  (alreadyServed = false →
    match documentsServedOn with
    | some d => withinDaysAfter cal 7 received d
    | none => False) ∧
  withinDaysAfter cal 7 received statementOn

/-- **r 57.31(7)**: the court may direct that an intervener be added as a
claimant (only with the intervener's written consent) or as a defendant. -/
abbrev mayDirectAddition (asClaimant writtenConsent : Bool) : Prop :=
  asClaimant = true → writtenConsent = true

theorem no_claimant_without_consent : ¬ mayDirectAddition true false := by decide

/-- r 57.32: kinds of order under the 2017 Act. -/
inductive GuardianshipOrderKind
  | guardianshipOrder
  | revocationVariationOrder
  | orderRelatingToGuardianFunctions
  | permissionToInterveneGranted
  | permissionToInterveneRefused
  /-- Any other order (e.g. a case management direction). -/
  | other
  deriving DecidableEq, Repr

/-- **r 57.32**: the court sends a copy of the order to the Public
Guardian. Refusals of permission to intervene are included.

[QA part57-contents-r57-32] The rule is headed "Requirement to send copy of
all orders made to the Public Guardian"; the contents table has "send a
copy". -/
def mustSendToPublicGuardian : GuardianshipOrderKind → Bool
  | .other => false
  | _ => true

/-- **r 57.33(1)**: if the missing person dies (before or after issue), the
claim does not abate and is not stayed, subject to any order; r 19.12 does
not apply. -/
def claimContinuesOnDeath (courtOrdersOtherwise : Bool) : Bool := !courtOrdersOtherwise

/-- **r 57.33(2)**: claims under both the 2013 and 2017 Acts may be combined
in one claim form if the claimant considers there is real doubt whether the
missing person is still alive. -/
abbrev mayCombineClaims (realDoubtWhetherAlive : Bool) : Prop := realDoubtWhetherAlive = true

/-- **r 57.33(3)**: the court may order that the claim continue as if
brought under the 2013 Act once it determines that the missing person has
not been known to be alive for seven years (before or after issue).

Modelling choice: "a period of seven years" is measured in calendar years
(84 calendar months, r 2.10 and `Date.addMonths`) from the last day the
missing person was known to be alive. -/
abbrev mayContinueUnder2013Act (lastKnownAlive determination : Date) : Prop :=
  (lastKnownAlive.addMonths 84).num ≤ determination.num

/-- Once available, the r 57.33(3) power remains available. -/
theorem mayContinueUnder2013Act_mono (l d d' : Date) (h : mayContinueUnder2013Act l d)
    (hd : d.num ≤ d'.num) : mayContinueUnder2013Act l d' := by
  unfold mayContinueUnder2013Act at *; omega

/-- Example: last seen alive on 1 March 2019; not available on 28 February
2026, available from 1 March 2026. -/
example : ¬ mayContinueUnder2013Act (Date.ofYMD 2019 3 1) (Date.ofYMD 2026 2 28) ∧
    mayContinueUnder2013Act (Date.ofYMD 2019 3 1) (Date.ofYMD 2026 3 1) := by decide

end Part57
end CPR
