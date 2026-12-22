import CPR.Part02.Time

/-!
# CPR Part 52: Appeals

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/52> (see "Source check"
below), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part52>
(page "Updated: Sunday, 1 October 2023"). This Part's files model the
rules only. The routes of appeal are in PD 52A and the Access to Justice
Act 1999 (Destination of Appeals) Order 2016, so here the court *to* which
an appeal lies is an input, never computed. Practice Directions 52A, 52B,
52C, 52D and 52E are modelled in `CPR/PD/PD52A.lean`, `CPR/PD/PD52B.lean`,
`CPR/PD/PD52C.lean`, `CPR/PD/PD52D/` and `CPR/PD/PD52E.lean`; Tables 1–3 of
PD 52A are `PD52A.table1`, `PD52A.table2` and `PD52A.table3`. The routes of
appeal in insolvency proceedings are modelled in
`CPR/PD/PDInsolvency/Appeals.lean`.

The Part is split into four files, each of which type-checks on its own
(they share no definitions, and their names are distinct so they can be
imported together):

* `Main.lean` (this file): Sections I–II (rr 52.1–52.7A) and r 52.23
  (transfer to the Court of Appeal), which uses the same "important point of
  principle or practice / other compelling reason" criteria as r 52.7.
* `JudicialReview.lean`: Section III (rr 52.8–52.11): judicial review,
  planning statutory review and Employment Appeal Tribunal routes and their
  7-day limits.
* `Appeal.lean`: Section IV (rr 52.12–52.22): appeal notices and their time
  limits, variation of time, stay, striking out, costs-limiting orders, the
  appeal court's powers and the hearing of appeals.
* `Special.lean`: Sections V–VII except r 52.23 (rr 52.24–52.30): Civil
  Appeals Office officers, statutory appeals, and reopening final appeals.

| Rule | Subject | Status | File |
|---|---|---|---|
| r 52.1 | Scope and interpretation | formalised (scope (1)–(2); definitions of appeal court, lower court, respondent, appeal notice, contempt appeal; (3)(a) and (4) structural) | Main |
| r 52.2 | Compliance with PDs 52A–52E | structural | Main |
| r 52.3 | Permission to appeal | formalised: when required (1), where to apply (2) (with the r 62.10A exclusion, `venueAllowedArb`), further application after refusal and contents of the refusing order (3) | Main |
| r 52.3A | Permission in certain contempt proceedings | formalised (forum, 28 days from reasons) | Main |
| r 52.3B | Permission from the CA to the Supreme Court | formalised (forum, 28 days); Part 52 states no test | Main |
| r 52.4 | Determination of permission applications (County Court, High Court) | formalised (paper default, oral renewal in 7 days, TWM bar and who may impose it, r 3.3(5) disapplied) | Main |
| r 52.5 | Determination of permission applications (Court of Appeal) | formalised (paper default, mandatory oral direction, 14-day listing before the same judge); (4) structural | Main |
| r 52.6 | Permission test: first appeals | formalised ((1)); (2) structural | Main |
| r 52.7 | Permission test: second appeals | formalised (what is a second appeal; only the CA grants; the test) | Main |
| r 52.7A | Contempt appeals to the Supreme Court | formalised (when it applies; the certificate test) | Main |
| r 52.8 | Judicial review appeals from the High Court | formalised (routes, 7 days, preclusion by s 18(1) SCA 1981, CA may grant JR permission instead) | JudicialReview |
| r 52.9 | Judicial review appeals from the Upper Tribunal | formalised (routes, 7 days) | JudicialReview |
| r 52.10 | Planning statutory review appeals | formalised (routes, 7 days, CA may grant permission instead) | JudicialReview |
| r 52.11 | Appeals from the Employment Appeal Tribunal | formalised (triggers, 7 days, (3) power conditional on the permission test) | JudicialReview |
| r 52.12 | Appellant's notice | formalised (permission requested in notice; 21 days or lower-court period; r 2.8(5); 14-day service where the appellant serves; s 41 PCA 2009 exception) | Appeal |
| r 52.13 | Respondent's notice | formalised (when compulsory; 14 days from the (5) trigger date; 7-day service; (7)) | Appeal |
| r 52.14 | Transcripts at public expense | formalised | Appeal |
| r 52.15 | Variation of time | formalised (appeal court only; no agreed extensions) | Appeal |
| r 52.15A | Variation of time in contempt proceedings | structural | Appeal |
| r 52.16 | Stay | formalised | Appeal |
| r 52.17 | Amendment of appeal notice | formalised | Appeal |
| r 52.18 | Striking out appeal notices; setting aside or conditioning permission | formalised | Appeal |
| r 52.19 | Orders limiting recoverable costs of an appeal | partial: when the power exists, the mandatory factors, (4); the weighing and (3) are structural | Appeal |
| r 52.19A | Aarhus Convention appeals | formalised (duty to consider and to limit) | Appeal |
| r 52.20 | Appeal court's powers | partial: list of powers (2)–(4), TWM duties (5)–(6); "all the powers of the lower court" (1) structural | Appeal |
| r 52.21 | Hearing of appeals | formalised (review vs rehearing, evidence, the two grounds for allowing an appeal, reliance on matters outside the notice); (4) structural | Appeal |
| r 52.22 | Non-disclosure of Part 36 offers and payments | formalised | Appeal |
| r 52.23 | Assignment of appeals to the Court of Appeal | formalised (transfer criteria); (2) remittal structural | Main |
| r 52.24 | Who may exercise the powers of the Court of Appeal | formalised (qualified officers, permitted and excluded matters, review/reconsideration, 7 days) | Special |
| r 52.25 | Statutory appeals: court's power to hear any person | structural ("promptly" is not a fixed period) | Special |
| r 52.26 | Appeals under the Law of Property Act 1922 | structural (states a route of appeal) | Special |
| r 52.27 | Appeals from certain tribunals | formalised (who may appeal, on what; case stated) | Special |
| r 52.28 | Appeals under certain planning legislation | formalised (who may appeal under each limb; point of law only) | Special |
| r 52.29 | Pensions appeals | formalised (High Court permission required) | Special |
| r 52.30 | Reopening of final appeals | formalised (three cumulative conditions, permission always needed, no County Court reopening, service before grant, finality) | Special |

Counts (35 rule numbers): formalised 29, partial 2, structural 4,
omitted/revoked 0.

Time limits use r 2.8 via `CPR.Part02.Time`. Every Part 52 period is more
than 5 days (7, 14, 21, 28), so every day counts and each limit reduces to
plain date arithmetic by the `_long` lemmas.

## Source check

As at 14 December 2026, the legislation.gov.uk revised text of Part 52
states that it is "up to date with all changes known to be in force on or
before 14 December 2026". Its "outstanding changes" box lists only rr 77.1A(c)
and 77.2A (S.I. 2026/97), which are not in Part 52. Differences from the
justice.gov.uk page (updated 1 October 2023, but carrying the
2024–2026 amendments):

* r 52.3(2)–(3): legislation.gov.uk has the words "or the appeal is of a
  decision that is within rule 62.10A" in r 52.3(2) (inserted 1.10.2026 by
  S.I. 2026/817, r 11(1)); justice.gov.uk has them in r 52.3(3).
  legislation.gov.uk is right, because S.I. 2026/817, r 11(1) as made amends
  r 52.3(2); the words as printed on justice.gov.uk were never the law
  [QA r52-3-2-3]. The words are not in r 52.3(3), which therefore still
  offers a further application to the appeal court for a r 62.10A decision,
  in conflict with r 62.10A(2) [QA r52-3-3]. Modelled as in
  legislation.gov.uk: `venueAllowedArb`, `furtherApplicationAvailable` (which
  does not depend on its r 62.10A argument) and
  `arb_further_application_conflict`.
* r 52.4(4): "[Business and Property Division]" (S.I. 2026/817, r 11(2),
  1.10.2026, substituted for "Circuit Commercial, Chancery or Technology and
  Construction Court lists"); justice.gov.uk reads "Business and Property
  Division lists", keeping the word "lists" that the substitution removed
  [QA r52-4-4]; no effect on the model.
* r 52.3A(2): omitted 1.10.2024 (S.I. 2024/839, r 13(2)); the
  justice.gov.uk page omits it and the model does not use it.
* r 52.11(3) (in `JudicialReview.lean`): both sites refer to "the test for
  the grant of permission to appeal under rule 52.6(2)", but the test is in
  r 52.6(1); the words are in S.I. 2016/788, Sch, as made [QA r52-11-3]. The
  model uses the r 52.6(1) test.
* r 52.12(2) "Except where rule 62.10A(3) applies" (words substituted
  1.10.2026 by S.I. 2026/817, r 11(3)) and r 52.12(3) as amended by
  S.I. 2025/893 (1.10.2025): same on both sites; no effect on the model.
* Contents table [QA part52-contents]: on both sites the table has no entry
  for r 52.19A, its entry for r 52.19 reads "Orders to limit recoverable
  costs of an appeal" (the heading is "Orders to limit the recoverable costs
  of an appeal – general"), and its entries for rr 52.4 and 52.5 read
  "Determination of application for …" (the headings read "Determination of
  applications for …"). S.I. 2017/95, r 9, which amended the heading of
  r 52.19 and inserted r 52.19A, made no amendment to the table.
* Contents table on justice.gov.uk [QA part52-contents-section-iii]: the
  Section III heading is placed above the entry for r 52.7A and has
  "Rule 52.7" in its number column. r 52.7A is in Section II in the body of
  both pages and in the legislation.gov.uk contents table; see
  `Test.contemptSupremeCourt`.
* r 52.15A (in `Appeal.lean`): both sites refer to "the time set out at rule
  52.3A(1)(a) and (b)"; only r 52.3A(1)(b) sets a time [QA r52-15a].
* Punctuation and typography only [QA b3-part52]: justice.gov.uk drops the
  "; or" in r 52.22(1)(a) and prints "a barrister; or" in r 52.24(1)(a),
  where the "or" was omitted on legislation.gov.uk (F51). justice.gov.uk
  also prints "Rule 52.7A" with a capital in r 52.6(1), "(g )reference" in
  r 52.1(3)(g) and "an appeal;" for "an appeal," in r 52.22(1)(b), and has
  no full stop at the end of r 52.1(1)(e), r 52.1(4), r 52.7A(2)(b) and
  r 52.15A. None of these affects the model.

## Reading "within n days of"

rr 52.3A(1)(b), 52.8(3)–(4), 52.9(3), 52.10(3)–(4) and 52.11(2) say "within
7 (or 28) days *of*" an event; r 52.3B(b), r 52.4(6), r 52.12(2)(b) and
r 52.13(4)(b) say "days *after*".

Modelling choice: "within n days of" an event is read as "within n days
after" it (r 2.8: the day of the event is excluded, the act may be done on
the event day itself up to the n-th day after). The event is always a
decision or service that the application responds to, so a period running
before it makes no sense.
-/

namespace CPR
namespace Part52

open Date Part02

/-! ## Section I: scope and interpretation (rr 52.1–52.2) -/

/-- The courts and bodies that appear in Part 52. -/
inductive Court
  | countyCourt
  | highCourt
  | familyCourt
  | courtOfAppeal
  | supremeCourt
  | upperTribunal
  /-- Any other tribunal, person or body whose decision is appealed
  (r 52.1(3)(c)). -/
  | otherTribunalOrBody
  deriving DecidableEq, Repr

/-- r 52.1(1)(a)–(c) and (3)(b): the appeal courts of Part 52 are the civil
division of the Court of Appeal, the High Court and the County Court. The
Supreme Court is never an "appeal court" for Part 52. -/
def Court.isAppealCourt : Court → Bool
  | .courtOfAppeal | .highCourt | .countyCourt => true
  | _ => false

/-- r 52.1(3)(c): a "lower court" is the court, tribunal, person or body from
whose decision an appeal is brought, but never the Court of Appeal. -/
def Court.canBeLowerCourt : Court → Bool
  | .courtOfAppeal => false
  | _ => true

/-- The matters that r 52.1(1)–(2) brings within or keeps out of Part 52. -/
inductive Matter
  /-- r 52.1(1)(a)–(c): an appeal to the given court. -/
  | appeal (to : Court)
  /-- r 52.1(1)(d): an application, made in the given court, for permission
  to appeal to the Supreme Court in contempt proceedings. -/
  | contemptSupremeCourtPermission (madeIn : Court)
  /-- r 52.1(1)(e): an application, made in the given court, for permission
  to appeal to the Supreme Court in other proceedings. -/
  | otherSupremeCourtPermission (madeIn : Court)
  /-- r 52.1(2): an appeal in detailed assessment proceedings against a
  decision of an authorised court officer. -/
  | authorisedCourtOfficerAssessmentAppeal
  deriving DecidableEq, Repr

/-- r 52.1(1)–(2): whether Part 52 applies. -/
def Matter.inScope : Matter → Bool
  | .appeal c => c.isAppealCourt
  | .contemptSupremeCourtPermission c => c == .highCourt || c == .courtOfAppeal
  | .otherSupremeCourtPermission c => c == .courtOfAppeal
  | .authorisedCourtOfficerAssessmentAppeal => false

/-- An appeal to the Supreme Court itself is outside Part 52; only certain
applications for permission to make one are within it. -/
theorem supremeCourt_appeal_out_of_scope : (Matter.appeal .supremeCourt).inScope = false := rfl

/-- Outside contempt proceedings, only the Court of Appeal entertains an
application for permission to appeal to the Supreme Court under Part 52. -/
theorem otherSupremeCourtPermission_only_CA (c : Court)
    (h : (Matter.otherSupremeCourtPermission c).inScope = true) : c = .courtOfAppeal := by
  simpa [Matter.inScope] using h

/-- r 52.1(3)(e): facts about a person for the definition of "respondent". -/
structure Person where
  isAppellant : Bool
  /-- Was a party to the proceedings in the lower court. -/
  partyBelow : Bool
  /-- Is affected by the appeal. -/
  affectedByAppeal : Bool
  /-- Is permitted by the appeal court to be a party to the appeal. -/
  permittedByAppealCourt : Bool
  deriving Repr

/-- r 52.1(3)(e): (i) a party below, other than the appellant, affected by
the appeal; or (ii) a person the appeal court permits to be a party. -/
def Person.isRespondent (p : Person) : Bool :=
  (!p.isAppellant && p.partyBelow && p.affectedByAppeal) || p.permittedByAppealCourt

/-- A party below who is not affected by the appeal is a respondent only
with the appeal court's permission. -/
theorem unaffected_needs_permission (p : Person) (h : p.affectedByAppeal = false)
    (hr : p.isRespondent = true) : p.permittedByAppealCourt = true := by
  simpa [Person.isRespondent, h] using hr

/-- r 52.1(3)(f): an appeal notice is an appellant's or respondent's notice. -/
inductive AppealNoticeKind
  | appellants
  | respondents
  deriving DecidableEq, Repr

/-- r 52.1(3)(g): facts about an appeal for the definition of "an appeal in
contempt proceedings". -/
structure ContemptAppealFacts where
  /-- The appellant was the defendant (the alleged contemnor). -/
  byDefendant : Bool
  /-- (i) The order was made in the exercise of the jurisdiction to punish
  for contempt, under an enactment allowing an offence to be dealt with as a
  contempt, or under s 14, 92 or 118 of the County Courts Act 1984. -/
  orderInContemptJurisdiction : Bool
  /-- (ii) The appellant was the applicant, and the order was made on an
  application for committal or attachment. -/
  byApplicantOnCommittalApplication : Bool
  deriving Repr

def ContemptAppealFacts.isContemptAppeal (f : ContemptAppealFacts) : Bool :=
  (f.byDefendant && f.orderInContemptJurisdiction) || f.byApplicantOnCommittalApplication

/-- r 52.2: all parties must comply with these practice directions
(structural: their content is not modelled here). PD 52A is modelled in
`CPR/PD/PD52A.lean`, PD 52B in `CPR/PD/PD52B.lean`, PD 52C in
`CPR/PD/PD52C.lean`, PD 52D in `CPR/PD/PD52D/` and PD 52E in
`CPR/PD/PD52E.lean`. -/
def practiceDirections : List String := ["52A", "52B", "52C", "52D", "52E"]

/-! ## Section II: permission to appeal (rr 52.3–52.7A) -/

/-- The subject of the decision appealed, for the exceptions in
r 52.3(1)(a). -/
inductive Subject
  /-- (i) a committal order. -/
  | committalOrder
  /-- (ii) a refusal to grant habeas corpus. -/
  | refusalOfHabeasCorpus
  /-- (iii) a secure accommodation order under s 25 Children Act 1989 or
  s 119 Social Services and Well-being (Wales) Act 2014. -/
  | secureAccommodationOrder
  | other
  deriving DecidableEq, Repr

/-- The facts about a decision under appeal on which the permission rules
turn. -/
structure Decision where
  /-- The court (or tribunal) whose decision is appealed. -/
  lower : Court
  /-- The court to which the appeal lies. Routes of appeal are in PD 52A and
  the Destination of Appeals Order, not in the rules, so this is an input.
  PD 52A Tables 1–3 are `PD52A.table1`, `PD52A.table2` and `PD52A.table3` in
  `CPR/PD/PD52A.lean`; the insolvency routes are
  `PDInsolvency.appealLiesTo` in `CPR/PD/PDInsolvency/Appeals.lean`. -/
  to : Court
  subject : Subject
  /-- A High Court decision made by a Divisional Court (not a single judge). -/
  divisionalCourt : Bool
  /-- The decision was itself made on appeal. -/
  madeOnAppeal : Bool
  /-- The proceedings are contempt proceedings. -/
  contempt : Bool
  /-- r 52.7(1): for an Upper Tribunal decision on appeal from the First-tier
  Tribunal on a point of law, the Upper Tribunal has refused permission to
  appeal to the Court of Appeal. -/
  upperTribunalRefusedPermission : Bool
  /-- r 52.3(1)(b): Practice Directions 52A–52E require permission. -/
  pdRequiresPermission : Bool
  /-- Note to r 52.3(1): another enactment requires permission. -/
  enactmentRequiresPermission : Bool
  deriving Repr

namespace Decision

/-- r 52.3(1)(a), head: a decision of a judge in the County Court or the
High Court, or an appeal to the Court of Appeal from a judge in the family
court.

Modelling choice: a Divisional Court is "the High Court" for this purpose
(it is composed of High Court judges). -/
def withinHead1a (d : Decision) : Bool :=
  d.lower == .countyCourt || d.lower == .highCourt
    || (d.lower == .familyCourt && d.to == .courtOfAppeal)

/-- r 52.3(1)(a)(i)–(iii): the excepted decisions. A committal order is
excepted only if made in the County Court or by a single judge of the High
Court not sitting on an appeal (so not one made in the family court, by a
Divisional Court, or by a High Court judge on appeal). -/
def excepted1a (d : Decision) : Bool :=
  match d.subject with
  | .committalOrder =>
      d.lower == .countyCourt || (d.lower == .highCourt && !d.divisionalCourt && !d.madeOnAppeal)
  | .refusalOfHabeasCorpus => true
  | .secureAccommodationOrder => true
  | .other => false

/-- r 52.3(1)(c)(i): a decision of a Divisional Court in contempt proceedings. -/
def c1 (d : Decision) : Bool := d.lower == .highCourt && d.divisionalCourt && d.contempt
/-- r 52.3(1)(c)(ii): a decision of a single High Court judge made on appeal
in contempt proceedings. -/
def c2 (d : Decision) : Bool :=
  d.lower == .highCourt && !d.divisionalCourt && d.madeOnAppeal && d.contempt
/-- r 52.3(1)(c)(iii): a decision of the Court of Appeal in contempt proceedings. -/
def c3 (d : Decision) : Bool := d.lower == .courtOfAppeal && d.contempt
/-- r 52.3(1)(c)(iv): a decision of the Court of Appeal in other proceedings. -/
def c4 (d : Decision) : Bool := d.lower == .courtOfAppeal && !d.contempt

/-- r 52.3(1)(c): any of the four. -/
def within1c (d : Decision) : Bool := d.c1 || d.c2 || d.c3 || d.c4

/-- r 52.3(1): whether permission to appeal is required. -/
def permissionRequired (d : Decision) : Bool :=
  (d.withinHead1a && !d.excepted1a) || d.pdRequiresPermission || d.within1c
    || d.enactmentRequiresPermission

/-- An appeal against a County Court committal order needs no permission
(unless a practice direction or another enactment requires it). -/
theorem committal_cc_no_permission (d : Decision) (hl : d.lower = .countyCourt)
    (hs : d.subject = .committalOrder) (hp : d.pdRequiresPermission = false)
    (he : d.enactmentRequiresPermission = false) : d.permissionRequired = false := by
  simp [permissionRequired, withinHead1a, excepted1a, within1c, c1, c2, c3, c4, hl, hs, hp, he]

/-- A committal order made by a High Court judge who was sitting on an appeal
is not within the exception: permission is required. -/
theorem committal_on_appeal_needs_permission (d : Decision) (hl : d.lower = .highCourt)
    (hs : d.subject = .committalOrder) (ha : d.madeOnAppeal = true) :
    d.permissionRequired = true := by
  simp [permissionRequired, withinHead1a, excepted1a, hl, hs, ha]

/-- A committal order made in the family court is not within the exception
(which names only the County Court and the High Court). -/
theorem family_committal_needs_permission (d : Decision) (hl : d.lower = .familyCourt)
    (ht : d.to = .courtOfAppeal) (hs : d.subject = .committalOrder) :
    d.permissionRequired = true := by
  simp [permissionRequired, withinHead1a, excepted1a, hl, ht, hs]

/-- No permission is needed to appeal against a refusal of habeas corpus, or
a secure accommodation order, made by a County Court or High Court judge,
outside contempt proceedings and absent a PD or statutory requirement. -/
theorem excepted_subject_no_permission (d : Decision)
    (hs : d.subject = .refusalOfHabeasCorpus ∨ d.subject = .secureAccommodationOrder)
    (hl : d.lower ≠ .courtOfAppeal) (hc : d.contempt = false)
    (hp : d.pdRequiresPermission = false) (he : d.enactmentRequiresPermission = false) :
    d.permissionRequired = false := by
  have h4 : d.c4 = false := by simp [c4, hl]
  have h3 : d.c3 = false := by simp [c3, hl]
  rcases hs with hs | hs <;>
    simp [permissionRequired, excepted1a, within1c, c1, c2, hs, hp, he, hc, h3, h4]

/-- Apart from PD or statutory requirements and contempt appeals, the three
listed exceptions are the *only* County Court / High Court decisions
appealable without permission. -/
theorem permission_needed_unless_excepted (d : Decision) (h : d.withinHead1a = true)
    (hs : d.subject = .other) : d.permissionRequired = true := by
  simp [permissionRequired, excepted1a, h, hs]

/-- Every appeal from a decision of the Court of Appeal needs permission
(r 52.3(1)(c)(iii)–(iv)). -/
theorem from_CA_needs_permission (d : Decision) (h : d.lower = .courtOfAppeal) :
    d.permissionRequired = true := by
  cases hc : d.contempt <;> simp [permissionRequired, within1c, c3, c4, h, hc]

end Decision

/-! ### r 52.3(2)–(3), r 52.3A, r 52.3B: where and when to apply -/

/-- Where an application for permission to appeal is made. -/
inductive Venue
  /-- The lower court, at the hearing at which the decision was made or any
  adjournment of it (r 52.3(2)(a)). -/
  | lowerCourtAtDecisionHearing
  /-- The court whose decision is appealed, on a later occasion. -/
  | lowerCourtLater
  /-- The appeal court, in an appeal notice (r 52.3(2)(b)). -/
  | appealCourtInAppealNotice
  /-- The appeal court, otherwise than in an appeal notice. -/
  | appealCourtOtherwise
  deriving DecidableEq, Repr

/-- r 52.3(2), r 52.3A(1)(a), r 52.3B(a): the permissible venues, for a
decision that is not within r 62.10A (see `venueAllowedArb` for those).

Modelling choice: for r 52.3(1)(c) appeals, rr 52.3A(1)(a) and 52.3B(a)
require the application to be made to the court whose decision is appealed
(the Divisional Court, the single judge or the Court of Appeal) and do not
confine it to the decision hearing, so both "lower court" venues qualify
(within the 28-day limits below). -/
abbrev venueAllowed (d : Decision) (v : Venue) : Prop :=
  if d.within1c then v = .lowerCourtAtDecisionHearing ∨ v = .lowerCourtLater
  else v = .lowerCourtAtDecisionHearing ∨ v = .appealCourtInAppealNotice

/-- Outside r 52.3(1)(c), once the decision hearing (and any adjournment) is
over, permission can be sought only from the appeal court, in the appeal
notice. -/
theorem after_hearing_only_appeal_notice (d : Decision) (h : d.within1c = false) (v : Venue)
    (hv : venueAllowed d v) (hn : v ≠ .lowerCourtAtDecisionHearing) :
    v = .appealCourtInAppealNotice := by
  simp only [venueAllowed, h] at hv
  simp_all

/-- Permission to appeal from the Court of Appeal to the Supreme Court is
sought from the Court of Appeal itself, never in an appeal notice
(r 52.3B(a)). -/
theorem from_CA_seek_permission_from_CA (d : Decision) (h : d.lower = .courtOfAppeal)
    (v : Venue) (hv : venueAllowed d v) :
    v = .lowerCourtAtDecisionHearing ∨ v = .lowerCourtLater := by
  have : d.within1c = true := by
    cases hc : d.contempt <;> simp [Decision.within1c, Decision.c3, Decision.c4, h, hc]
  simpa [venueAllowed, this] using hv

/-- r 52.3(2) and r 62.10A(2): the permissible venues where the decision may
be within r 62.10A (a decision under a section of the Arbitration Act 1996
for which the permission of the court that made it is required).

Source check: r 52.3(2), words "or the appeal is of a decision that is
within rule 62.10A" inserted with effect from 1 October 2026 by
S.I. 2026/817, rr 1(3), 11(1). legislation.gov.uk places these words in
r 52.3(2), as r 11(1) of the instrument as made directs ("In rule 52.3(2),
after “paragraph (1)(c)” insert …"); the justice.gov.uk page prints r 52.3(2)
as "Unless the appeal is within paragraph (1)(c), an application…" and puts
the words in r 52.3(3) instead [QA r52-3-2-3]. The model follows the
legislation.gov.uk text, so r 52.3(2) does not apply to a r 62.10A decision,
and r 62.10A(2) instead requires the application to be
made to the court which made the decision (at the decision hearing or an
adjournment of it if there was one, otherwise within 14 days after the
decision; the 14-day limit is not modelled here). -/
abbrev venueAllowedArb (d : Decision) (within6210A : Bool) (v : Venue) : Prop :=
  if within6210A then v = .lowerCourtAtDecisionHearing ∨ v = .lowerCourtLater
  else venueAllowed d v

/-- A r 62.10A decision: permission can never be sought from the appeal court
in an appeal notice. -/
theorem arb_not_appeal_notice (d : Decision) :
    ¬ venueAllowedArb d true .appealCourtInAppealNotice := by
  simp [venueAllowedArb]

/-- Outside r 62.10A, `venueAllowedArb` is exactly `venueAllowed`. -/
theorem venueAllowedArb_false (d : Decision) (v : Venue) :
    venueAllowedArb d false v ↔ venueAllowed d v := by
  simp [venueAllowedArb]

/-- r 52.3(3)(a): after the lower court refuses permission, a further
application may be made to the appeal court, unless the appeal is within
r 52.3(1)(c).

[QA r52-3-3] r 52.3(3) reads "Unless the appeal is within paragraph (1)(c),
where the lower court refuses an application for permission to appeal— (a) a
further application for permission may be made to the appeal court; and
(b) the order refusing permission must specify— (i) the court to which any
further application for permission should be made; …". S.I. 2026/817, r 11(1)
added the r 62.10A exception to r 52.3(2) but not to (3). r 62.10A(2),
inserted by the same instrument, says "Any application for permission to
appeal against a decision within this rule must be made to the court which
made that decision". Read literally, r 52.3(3) still invites a further
application to the appeal court for a r 62.10A decision, and requires the
refusing order to name the court for it (`arb_further_application_conflict`).
The specific rule probably prevails, but the text contradicts itself.
[QA r52-3-2-3] The justice.gov.uk page prints the r 62.10A words in r 52.3(3).

Modelling choice: the text as printed is modelled; the `within6210A`
argument does not affect the result. -/
def furtherApplicationAvailable (d : Decision) (_within6210A : Bool) : Bool :=
  !d.within1c

/-- r 52.3(3)(b): what an order refusing permission must specify. -/
structure RefusalOrder where
  /-- (i) the court to which any further application should be made. -/
  specifiesCourt : Bool
  /-- (ii) the level of judge who should hear it. -/
  specifiesJudgeLevel : Bool
  deriving Repr

def RefusalOrder.complies (d : Decision) (within6210A : Bool) (o : RefusalOrder) : Bool :=
  !furtherApplicationAvailable d within6210A || (o.specifiesCourt && o.specifiesJudgeLevel)

/-- **r 52.3(3) against r 62.10A(2)** [QA r52-3-3]: for a decision within
r 62.10A (and outside r 52.3(1)(c)), r 52.3(3)(a) as printed still makes a
further application to the appeal court available, and r 52.3(3)(b) requires
the refusing order to name the court for it; yet r 62.10A(2) allows an
application only to the court that made the decision, so no appeal-court
venue is permitted. -/
theorem arb_further_application_conflict (d : Decision) (h : d.within1c = false) :
    furtherApplicationAvailable d true = true ∧
      RefusalOrder.complies d true ⟨false, false⟩ = false ∧
      ¬ venueAllowedArb d true .appealCourtInAppealNotice ∧
      ¬ venueAllowedArb d true .appealCourtOtherwise := by
  simp [furtherApplicationAvailable, RefusalOrder.complies, venueAllowedArb, h]

/-- The Commercial Court refuses permission to appeal its s 69 decision
[QA r52-3-3]: r 52.3(3) offers a further application to the Court of Appeal
that r 62.10A(2) forbids. -/
example :
    let d : Decision :=
      { lower := .highCourt, to := .courtOfAppeal, subject := .other, divisionalCourt := false,
        madeOnAppeal := false, contempt := false, upperTribunalRefusedPermission := false,
        pdRequiresPermission := false, enactmentRequiresPermission := false }
    furtherApplicationAvailable d true = true ∧ ¬ venueAllowedArb d true .appealCourtOtherwise := by
  decide

/-- r 52.3A(1)(b): an application for permission in a r 52.3(1)(c)(i)–(iii)
contempt appeal must be made within 28 days of the date on which the court
gives reasons for its decision. -/
abbrev contemptApplicationInTime (cal : Calendar) (reasonsGiven applied : Date) : Prop :=
  withinDaysAfter cal 28 reasonsGiven applied

/-- r 52.3B(b): an application to the Court of Appeal for permission to
appeal to the Supreme Court must be made within 28 days after the date of
the decision. -/
abbrev supremeCourtApplicationInTime (cal : Calendar) (decided applied : Date) : Prop :=
  withinDaysAfter cal 28 decided applied

theorem supremeCourtApplicationInTime_iff (cal : Calendar) (decided applied : Date) :
    supremeCourtApplicationInTime cal decided applied ↔
      decided.num ≤ applied.num ∧ applied.num ≤ decided.num + 28 :=
  withinDaysAfter_long cal (by decide) _ _

theorem contemptApplicationInTime_iff (cal : Calendar) (reasons applied : Date) :
    contemptApplicationInTime cal reasons applied ↔
      reasons.num ≤ applied.num ∧ applied.num ≤ reasons.num + 28 :=
  withinDaysAfter_long cal (by decide) _ _

/-- A Court of Appeal judgment handed down on Tuesday 2 July 2024: the last
day to ask the Court of Appeal for permission to go to the Supreme Court is
Tuesday 30 July 2024. -/
example : supremeCourtApplicationInTime Calendar.englandWales
    (Date.ofYMD 2024 7 2) (Date.ofYMD 2024 7 30) := by decide
example : ¬ supremeCourtApplicationInTime Calendar.englandWales
    (Date.ofYMD 2024 7 2) (Date.ofYMD 2024 7 31) := by decide

/-! ### r 52.4: permission applications in the County Court and High Court -/

/-- The judge who refused permission on paper in the appeal court. -/
inductive Judge
  | highCourtJudge
  | designatedCivilJudge
  /-- r 52.4(4): a Circuit Judge in the County Court nominated to hear cases
  in the Business and Property Division.

  Source check: r 52.4(4), "Business and Property Division" substituted
  for "Circuit Commercial, Chancery or Technology and Construction Court
  lists" with effect from 1 October 2026 by S.I. 2026/817, rr 1(4), 11(2)
  (the new Business and Property Division of the High Court). The
  justice.gov.uk page reads "nominated to hear cases in the Business and
  Property Division lists", keeping the word "lists" that the substitution
  removed [QA r52-4-4]. The substitution does not change the class of judge
  in the model. -/
  | specialistCircuitJudge
  | otherCircuitJudge
  | other
  deriving DecidableEq, Repr

/-- r 52.4(3)–(4): only these judges may bar oral renewal. -/
def Judge.mayBarRenewal : Judge → Bool
  | .highCourtJudge | .designatedCivilJudge | .specialistCircuitJudge => true
  | _ => false

/-- A refusal of permission on paper by an appeal court other than the
Court of Appeal (r 52.4(1): paper determination is the default). -/
structure PaperRefusal where
  judge : Judge
  /-- The judge considered the application totally without merit. -/
  consideredTWM : Bool
  /-- The judge made an order under r 52.4(3) that oral reconsideration may
  not be requested. -/
  noRenewalOrder : Bool
  /-- A rule or practice direction provides otherwise (r 52.4(2)). -/
  otherwiseProvided : Bool
  /-- Date of service of the notice that permission has been refused. -/
  noticeServed : Date
  deriving Repr

namespace PaperRefusal

/-- r 52.4(3): the power to bar oral renewal exists. -/
abbrev barPowerExists (r : PaperRefusal) : Prop :=
  r.judge.mayBarRenewal = true ∧ r.consideredTWM = true

/-- An r 52.4(3) order is effective only if made within the power. -/
abbrev renewalBarred (r : PaperRefusal) : Prop :=
  r.noRenewalOrder = true ∧ r.barPowerExists

/-- r 52.4(2), (6): the applicant may request oral reconsideration by a
request filed on day `filed`. -/
abbrev mayRequestOral (cal : Calendar) (r : PaperRefusal) (filed : Date) : Prop :=
  r.otherwiseProvided = false ∧ ¬ r.renewalBarred ∧ withinDaysAfter cal 7 r.noticeServed filed

/-- r 52.4(5): r 3.3(5) (setting aside an own-initiative order) does not
apply to an order barring oral renewal. -/
def rule335Applies (r : PaperRefusal) : Bool := !r.noRenewalOrder

/-- A totally-without-merit order made within the power prevents oral
renewal however promptly the request is filed. -/
theorem barred_no_oral (cal : Calendar) (r : PaperRefusal) (h : r.renewalBarred) (d : Date) :
    ¬ r.mayRequestOral cal d := fun ⟨_, hb, _⟩ => hb h

/-- A Circuit Judge who is not a Specialist Circuit Judge (and is not a
Designated Civil Judge) cannot bar oral renewal. -/
theorem otherCircuitJudge_cannot_bar (r : PaperRefusal) (h : r.judge = .otherCircuitJudge) :
    ¬ r.barPowerExists := by
  simp [barPowerExists, h, Judge.mayBarRenewal]

/-- Without an effective bar, oral renewal is available if and only if the
request is filed on or within 7 days after service of the notice of
refusal. -/
theorem mayRequestOral_iff (cal : Calendar) (r : PaperRefusal) (ho : r.otherwiseProvided = false)
    (hb : ¬ r.renewalBarred) (d : Date) :
    r.mayRequestOral cal d ↔ r.noticeServed.num ≤ d.num ∧ d.num ≤ r.noticeServed.num + 7 := by
  rw [← withinDaysAfter_long cal (by decide : 5 < 7)]
  exact ⟨fun h => h.2.2, fun h => ⟨ho, hb, h⟩⟩

end PaperRefusal

/-- Where notice of a paper refusal by a Circuit Judge is served on Wednesday
1 May 2024, an oral renewal request filed on Wednesday 8 May is in time and
one filed on Thursday 9 May is too late. -/
example : PaperRefusal.mayRequestOral Calendar.englandWales
    ⟨.otherCircuitJudge, true, false, false, Date.ofYMD 2024 5 1⟩ (Date.ofYMD 2024 5 8) := by
  decide
example : ¬ PaperRefusal.mayRequestOral Calendar.englandWales
    ⟨.otherCircuitJudge, true, false, false, Date.ofYMD 2024 5 1⟩ (Date.ofYMD 2024 5 9) := by
  decide
/-- If the same refusal is made by a High Court judge who certifies the
application totally without merit and bars renewal, there can be no oral
reconsideration. -/
example : ¬ PaperRefusal.mayRequestOral Calendar.englandWales
    ⟨.highCourtJudge, true, true, false, Date.ofYMD 2024 5 1⟩ (Date.ofYMD 2024 5 2) := by
  decide

/-! ### r 52.5: permission applications in the Court of Appeal -/

/-- r 52.5(1)–(2): the paper judge's handling of an application. -/
structure CAPaperConsideration where
  /-- The judge considers that the application cannot be fairly determined
  on paper without an oral hearing. -/
  cannotFairlyDetermineOnPaper : Bool
  /-- The judge directed an oral hearing. -/
  directedOralHearing : Bool
  deriving Repr

/-- r 52.5(2): the judge *must* direct an oral hearing if the application
cannot be fairly determined on paper. -/
abbrev CAPaperConsideration.complies (c : CAPaperConsideration) : Prop :=
  c.cannotFairlyDetermineOnPaper = true → c.directedOralHearing = true

/-- r 52.5(1): unlike r 52.4(2), the applicant has no right to an oral
hearing in the Court of Appeal: there is one only if the judge directs it. -/
def CAPaperConsideration.oralHearing (c : CAPaperConsideration) : Bool := c.directedOralHearing

/-- r 52.5(3): listing of a directed oral hearing. -/
structure OralListing where
  directionDate : Date
  hearingDate : Date
  beforeDirectingJudge : Bool
  courtDirectedOtherwise : Bool
  deriving Repr

/-- r 52.5(3): unless the court directs otherwise, the hearing is listed no
later than 14 days from the direction, before the judge who directed it.

Modelling choice: "no later than 14 days from the date of the direction" is
read as on or before the 14th day after it (`withinDaysAfter`). -/
abbrev OralListing.complies (cal : Calendar) (l : OralListing) : Prop :=
  l.courtDirectedOtherwise = true ∨
    (withinDaysAfter cal 14 l.directionDate l.hearingDate ∧ l.beforeDirectingJudge = true)

/-- An oral hearing directed on Friday 6 December 2024 must (absent another
direction) be listed by Friday 20 December 2024. -/
example : OralListing.complies Calendar.englandWales
    ⟨Date.ofYMD 2024 12 6, Date.ofYMD 2024 12 20, true, false⟩ := by decide
example : ¬ OralListing.complies Calendar.englandWales
    ⟨Date.ofYMD 2024 12 6, Date.ofYMD 2024 12 23, true, false⟩ := by decide

/-! ### rr 52.6, 52.7, 52.7A: the permission tests -/

/-- The court's assessment of the proposed appeal. -/
structure Merits where
  /-- The appeal would have a real prospect of success. -/
  realProspect : Bool
  /-- There is some other compelling reason for the appeal to be heard
  (r 52.6(1)(b)) / for the Court of Appeal to hear it (r 52.7(2)(b),
  r 52.23(1)(b)).

  Modelling choice: one field for both phrasings; a compelling reason for
  the Court of Appeal to hear an appeal is a compelling reason for the
  appeal to be heard. -/
  otherCompellingReason : Bool
  /-- The appeal would raise an important point of principle or practice. -/
  importantPoint : Bool
  /-- r 52.7A(2)(a): the court certifies that a point of general public
  importance is involved. -/
  certifiedGeneralPublicImportance : Bool
  /-- r 52.7A(2)(b): the point ought to be considered by the Supreme Court. -/
  oughtToBeConsideredBySupremeCourt : Bool
  /-- r 52.3B: Part 52 states no test for the Court of Appeal granting
  permission to appeal to the Supreme Court; this field stands for whatever
  standard the court applies (not modelled). -/
  unstatedSupremeCourtStandardMet : Bool
  deriving Repr

/-- r 52.6(1): the first-appeal test. -/
abbrev firstAppealTest (m : Merits) : Prop :=
  m.realProspect = true ∨ m.otherCompellingReason = true

/-- r 52.7(2): the second-appeal test. -/
abbrev secondAppealTest (m : Merits) : Prop :=
  (m.realProspect = true ∧ m.importantPoint = true) ∨ m.otherCompellingReason = true

/-- r 52.7A(2): the test for contempt appeals to the Supreme Court. -/
abbrev contemptSupremeCourtTest (m : Merits) : Prop :=
  m.certifiedGeneralPublicImportance = true ∧ m.oughtToBeConsideredBySupremeCourt = true

namespace Decision

/-- r 52.7(1): a second appeal is an appeal to the Court of Appeal from a
decision of the County Court, the family court or the High Court made on
appeal, or from an Upper Tribunal decision made on appeal from the
First-tier Tribunal on a point of law where the Upper Tribunal has refused
permission to appeal to the Court of Appeal. -/
def isSecondAppeal (d : Decision) : Bool :=
  d.to == .courtOfAppeal &&
    (((d.lower == .countyCourt || d.lower == .familyCourt || d.lower == .highCourt)
        && d.madeOnAppeal)
      || (d.lower == .upperTribunal && d.madeOnAppeal && d.upperTribunalRefusedPermission))

/-- r 52.7A(1): (a) a r 52.3(1)(c)(ii) appeal, or (b) one from a
r 52.3(1)(c)(i) or (iii) decision itself made on appeal. -/
def rule527AApplies (d : Decision) : Bool := d.c2 || ((d.c1 || d.c3) && d.madeOnAppeal)

/-- r 52.3B applies to r 52.3(1)(c)(iv) appeals. -/
def rule523BApplies (d : Decision) : Bool := d.c4

end Decision

/-- Which permission test governs. -/
inductive Test
  | firstAppeal          -- r 52.6
  | secondAppeal         -- r 52.7
  | contemptSupremeCourt -- r 52.7A
  | caToSupremeCourt     -- r 52.3B (no test stated in Part 52)
  deriving DecidableEq, Repr

/-- r 52.6(1) "Except where rule 52.3B, rule 52.7 or rule 52.7A applies".

Modelling choice: r 52.7A is checked first. Its text says it applies to any
r 52.3(1)(c)(ii) appeal; if such an appeal were also framed as an appeal to
the Court of Appeal (so within r 52.7(1)), r 52.7A's heading ("where the
appeal lies to the Supreme Court") and its specific subject are taken to
prevail. -/
def testFor (d : Decision) : Test :=
  if d.rule527AApplies then .contemptSupremeCourt
  else if d.rule523BApplies then .caToSupremeCourt
  else if d.isSecondAppeal then .secondAppeal
  else .firstAppeal

/-- Whether the applicable permission test is met. Permission "may be
given only where" it is (r 52.6(1), r 52.7(2), r 52.7A(2)): this is a
necessary condition, and granting it remains a discretion. -/
abbrev permissionTestMet (d : Decision) (m : Merits) : Prop :=
  (testFor d = .firstAppeal → firstAppealTest m)
  ∧ (testFor d = .secondAppeal → secondAppealTest m)
  ∧ (testFor d = .contemptSupremeCourt → contemptSupremeCourtTest m)
  ∧ (testFor d = .caToSupremeCourt → m.unstatedSupremeCourtStandardMet = true)

/-- r 52.7(1): for a second appeal permission is required *from the Court
of Appeal*; otherwise the lower court (at the decision hearing) or the
appeal court may give it (r 52.3(2)); for r 52.3(1)(c) appeals only the
court that made the decision may (rr 52.3A(1)(a), 52.3B(a)). -/
def grantingCourts (d : Decision) : List Court :=
  if d.isSecondAppeal then [.courtOfAppeal]
  else if d.within1c then [d.lower]
  else [d.lower, d.to]

/-- The lower court can never give permission for a second appeal. -/
theorem second_appeal_lower_cannot_grant (d : Decision) (h : d.isSecondAppeal = true)
    (hl : d.lower ≠ .courtOfAppeal) : d.lower ∉ grantingCourts d := by
  simp [grantingCourts, h, hl]

theorem secondAppeal_not_523B (d : Decision) (h : d.isSecondAppeal = true) :
    d.rule523BApplies = false := by
  simp only [Decision.isSecondAppeal, Bool.and_eq_true, beq_iff_eq, Bool.or_eq_true] at h
  simp only [Decision.rule523BApplies, Decision.c4]
  rcases h with ⟨-, (⟨(h | h) | h, -⟩ | ⟨⟨h, -⟩, -⟩)⟩ <;> simp [h]

/-- **A second appeal is governed by the r 52.7 test.** -/
theorem testFor_second (d : Decision) (h : d.isSecondAppeal = true)
    (h7a : d.rule527AApplies = false) : testFor d = .secondAppeal := by
  simp [testFor, h, h7a, secondAppeal_not_523B d h]

theorem second_appeal_iff (d : Decision) (m : Merits) (h : d.isSecondAppeal = true)
    (h7a : d.rule527AApplies = false) : permissionTestMet d m ↔ secondAppealTest m := by
  simp [permissionTestMet, testFor_second d h h7a]

/-- The second-appeal test is at least as strict as the first-appeal test. -/
theorem second_implies_first (m : Merits) (h : secondAppealTest m) : firstAppealTest m := by
  rcases h with ⟨h, -⟩ | h
  · exact Or.inl h
  · exact Or.inr h

/-- **The r 52.6 test is not enough for a second appeal**: a real prospect
of success, without an important point of principle or practice and
without some other compelling reason, never satisfies r 52.7(2). -/
theorem real_prospect_insufficient_for_second_appeal (d : Decision) (m : Merits)
    (h : d.isSecondAppeal = true) (h7a : d.rule527AApplies = false)
    (hi : m.importantPoint = false) (hc : m.otherCompellingReason = false) :
    ¬ permissionTestMet d m := by
  rw [second_appeal_iff d m h h7a]
  rintro (⟨-, h'⟩ | h') <;> simp_all

/-- A second appeal from a circuit judge who heard an appeal from a district
judge in the County Court. -/
def exampleSecondAppeal : Decision :=
  { lower := .countyCourt, to := .courtOfAppeal, subject := .other, divisionalCourt := false,
    madeOnAppeal := true, contempt := false, upperTribunalRefusedPermission := false,
    pdRequiresPermission := false, enactmentRequiresPermission := false }

/-- A proposed appeal with a real prospect of success and nothing more. -/
def realProspectOnly : Merits :=
  { realProspect := true, otherCompellingReason := false, importantPoint := false,
    certifiedGeneralPublicImportance := false, oughtToBeConsideredBySupremeCourt := false,
    unstatedSupremeCourtStandardMet := false }

/-- Such an appeal passes the r 52.6 test as a first appeal but fails as a
second appeal. -/
example : firstAppealTest realProspectOnly ∧ ¬ permissionTestMet exampleSecondAppeal realProspectOnly := by
  decide

/-- The same appeal as a first appeal (from the district judge to the
circuit judge) satisfies the applicable test. -/
example : permissionTestMet { exampleSecondAppeal with to := .countyCourt, madeOnAppeal := false }
    realProspectOnly := by decide

/-- A first appeal (not within rr 52.3B, 52.7, 52.7A) is governed by r 52.6. -/
theorem first_appeal_iff (d : Decision) (m : Merits) (h7a : d.rule527AApplies = false)
    (h3b : d.rule523BApplies = false) (h2 : d.isSecondAppeal = false) :
    permissionTestMet d m ↔ firstAppealTest m := by
  have ht : testFor d = .firstAppeal := by simp [testFor, h7a, h3b, h2]
  simp [permissionTestMet, ht]

/-- r 52.7A: a contempt appeal to the Supreme Court needs the certificate
and the "ought to be considered" finding, however strong the merits. -/
theorem contempt_supreme_court_needs_certificate (d : Decision) (m : Merits)
    (h : d.rule527AApplies = true) (hc : m.certifiedGeneralPublicImportance = false) :
    ¬ permissionTestMet d m := by
  have ht : testFor d = .contemptSupremeCourt := by simp [testFor, h]
  rintro ⟨-, -, h3, -⟩
  simp_all

/-! ### r 52.23: transfer of an appeal to the Court of Appeal

(Section V, placed here because it shares the r 52.7 criteria.) -/

/-- r 52.23(1): the court from or to which an appeal is made, or from which
permission is sought, may order an appeal that would be heard by the County
Court or the High Court to be transferred to the Court of Appeal if it would
raise an important point of principle or practice or there is some other
compelling reason for the Court of Appeal to hear it. (r 52.23(2), remittal
by the Master of the Rolls or the Court of Appeal, is structural.) -/
abbrev mayTransferToCA (d : Decision) (m : Merits) : Prop :=
  (d.to = .countyCourt ∨ d.to = .highCourt)
    ∧ (m.importantPoint = true ∨ m.otherCompellingReason = true)

/-- Any appeal that would meet the second-appeal test, but is due to be
heard in the County Court or High Court, meets the transfer criteria. -/
theorem second_test_implies_transfer (d : Decision) (m : Merits)
    (hto : d.to = .countyCourt ∨ d.to = .highCourt) (h : secondAppealTest m) :
    mayTransferToCA d m := by
  refine ⟨hto, ?_⟩
  rcases h with ⟨-, h⟩ | h
  · exact Or.inl h
  · exact Or.inr h

/-- A mere real prospect of success is no ground for transfer. -/
theorem real_prospect_no_transfer (d : Decision) :
    ¬ mayTransferToCA d realProspectOnly := by
  rintro ⟨-, h | h⟩ <;> simp [realProspectOnly] at h

end Part52
end CPR
