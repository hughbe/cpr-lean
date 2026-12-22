import CPR.Part02.Time
import CPR.Part39.Main

/-!
# CPR Part 81: Applications and Proceedings in relation to Contempt of Court

Sources: <https://www.legislation.gov.uk/uksi/1998/3132/part/81> (stated to be
up to date to 14 December 2026) and
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part-81-applications-and-proceedings-in-relation-to-contempt-of-court>
(page "Updated: Saturday, 6 April 2024"). This is the Part substituted with
effect from 1 October 2020 by S.I. 2020/747, as later amended (S.I.
2020/1228, 2022/783, 2023/105, 2024/106, 2024/839).

The two texts agree word for word, apart from a typing slip on the
justice.gov.uk page in r 81.8(8) [QA r81-8-8]: "that judgment i transcribed
and published on the website of the judiciary of England and Wales"
(legislation.gov.uk "that judgment is transcribed"). [QA b3-part81] The
justice.gov.uk page also prints "(m )that", "(o)that" and "(p)that" in
r 81.4(2), and the link text "#backf0005" after the last word of
r 81.10(3).

| Rule | Subject | Status |
|---|---|---|
| r 81.1 | Scope; jurisdiction unaltered; subject to the substantive law | structural (`substantiveLawPrevails`) |
| r 81.2 | Definitions (claimant, contempt application, defendant, order of committal, penal notice) | formalised (`Punishment.isCommittal`, `PenalNotice`) |
| r 81.3 | How to make a contempt application: Part 23 / Part 8 route, judge, permission | formalised (`Application`, `procedure`, `permissionRequired`, `permissionJudge`, `determiningJudge`) |
| r 81.4 | Evidence by affidavit or affirmation; the 19 required statements (a)–(s) | formalised (`evidenceOk`, `Item`, `Statements`, `Statements.complete`) |
| r 81.5 | Personal service; service on a legal representative on the record and the 7-day objection | formalised (`Service`, `Service.good`) |
| r 81.6 | Contempt proceedings on the court's own initiative; summons | formalised (`Summons`) |
| r 81.7 | Directions; bench warrant; no direction compelling the defendant to give evidence | formalised (`Direction.permitted`) |
| r 81.8 | Hearing in public (r 39.2); robes; media notice; public judgments; appeal information; publication | formalised (`Hearing`, `mustPublishOnWebsite`, `AppealInformation`) |
| r 81.9 | Punishment; warrant of committal; suspension; personal service; power of arrest; 2-year enforcement limit | formalised (`CommittalOrder`, `mayEnforce`); maximum term from s 14 Contempt of Court Act 1981 (`maxTermMonths`) |
| r 81.10 | Application to discharge a committal order | formalised (`DischargeApplication`) |

Counts: formalised 9, structural 1, partial 0, omitted 0.

Files: this file covers rr 81.1–81.6; `CPR/Part81/Hearing.lean` covers
rr 81.7–81.10, the standard of proof and s 14 Contempt of Court Act 1981.

The standard of proof (criminal standard) is not stated as an operative rule
in Part 81; it appears in the statement the application must contain under
r 81.4(2)(o). `Finding` models it with that citation.

The maximum term of committal is not in the CPR at all: it is fixed by
s 14(1) Contempt of Court Act 1981 (two years for a superior court, one month
for an inferior court), with the county court treated as a superior court by
s 14(4A) and the family court outside the section by s 14(4B).
`maxTermMonths` models it as a bound, following the text of s 14 on
legislation.gov.uk.
-/

namespace CPR
namespace Part81

open Date Part02

/-! ## r 81.1: scope -/

/-- r 81.1(2)–(3): Part 81 neither enlarges nor reduces the jurisdiction to
punish contempt, and yields to the substantive law where they conflict.
The model takes as input whether a procedural step is consistent with the
substantive law; the Part has effect for that step only if it is. The rule
is structural. -/
def substantiveLawPrevails (consistentWithSubstantiveLaw : Bool) : Bool :=
  consistentWithSubstantiveLaw

/-! ## r 81.2: definitions -/

/-- The punishments named in r 81.2 (penal notice), r 81.4(2)(p) and
r 81.9(1). Imprisonment is measured in whole months (see `maxTermMonths`). -/
inductive Punishment
  /-- A period of imprisonment, immediate or suspended. -/
  | imprisonment (months : Nat) (suspended : Bool)
  /-- A fine, in pounds. -/
  | fine (pounds : Nat)
  | confiscationOfAssets
  /-- Any other punishment permitted under the law. -/
  | other
  deriving DecidableEq, Repr

/-- r 81.2: an "order of committal" is the imposition of a sentence of
imprisonment, *whether immediate or suspended*. -/
def Punishment.isCommittal : Punishment → Bool
  | .imprisonment _ _ => true
  | _ => false

/-- A suspended sentence is still an order of committal (r 81.2). -/
theorem suspended_is_committal (m : Nat) : (Punishment.imprisonment m true).isCommittal = true :=
  rfl

/-- r 81.2: a penal notice is a prominent notice on the *front* of an order,
added by or at the request of a party, warning of the consequences of
disobedience (for a corporate body, also of its directors and officers). -/
structure PenalNotice where
  onFrontOfOrder : Bool
  prominent : Bool
  /-- Warns that disobedience may be punished by fine, imprisonment,
  confiscation of assets or other punishment. -/
  warnsOfPunishment : Bool
  /-- For a corporate body: the warning extends to directors and officers. -/
  extendsToDirectorsAndOfficers : Bool
  deriving Repr

/-- Whether a notice meets the r 81.2 definition, for an order against a
corporate body (`corporate = true`) or another person. -/
def PenalNotice.valid (n : PenalNotice) (corporate : Bool) : Bool :=
  n.onFrontOfOrder && n.prominent && n.warnsOfPunishment
    && (!corporate || n.extendsToDirectorsAndOfficers)

/-! ## r 81.3: how to make a contempt application -/

/-- Divisions of the High Court. -/
inductive Division
  | kingsBench
  | chancery
  | family
  deriving DecidableEq, Repr

/-- The proceedings (if any) in relation to which the alleged contempt
arises. -/
inductive Setting
  /-- Existing High Court proceedings, in the given Division. -/
  | highCourt (d : Division)
  /-- Existing county court proceedings. -/
  | countyCourt
  /-- Criminal proceedings. -/
  | criminal
  /-- Proceedings in the Civil Division of the Court of Appeal. -/
  | courtOfAppealCivil
  /-- No existing court proceedings. -/
  | none
  deriving DecidableEq, Repr

/-- "Existing High Court or county court proceedings" (r 81.3(1), (3), (5)(a)). -/
def Setting.existingHCorCC : Setting → Bool
  | .highCourt _ | .countyCourt => true
  | _ => false

/-- The conduct alleged to be a contempt. -/
inductive Conduct
  | breachOfOrder
  | breachOfUndertaking
  | inFaceOfCourt
  /-- Interference with the due administration of justice (r 81.3(3), (5)(a)). -/
  | interferenceWithJustice
  /-- Knowingly making a false statement in an affidavit, affirmation or
  other document verified by a statement of truth, or in a disclosure
  statement (r 81.3(5)(b)). -/
  | falseStatement
  | other
  deriving DecidableEq, Repr

/-- A contempt application, described by the facts on which r 81.3
depends. -/
structure Application where
  setting : Setting
  conduct : Conduct
  deriving DecidableEq, Repr

/-- The procedure by which a contempt application is made. -/
inductive Procedure
  /-- r 81.3(1): an application under Part 23 in the existing proceedings,
  whether or not the defendant is a party to them. -/
  | part23InExisting
  /-- r 81.3(3): an application to the High Court under Part 8. -/
  | part8InHighCourt
  deriving DecidableEq, Repr

/-- r 81.3(1), (3): the procedure for an application.

Modelling choice: r 81.3 prescribes a route only for applications in
existing High Court or county court proceedings (Part 23) and for
interference with the due administration of justice outside them (Part 8).
For any other application (for example a false statement made in criminal
proceedings) Part 81 is silent, and the function returns `none`. -/
def Application.procedure (a : Application) : Option Procedure :=
  if a.setting.existingHCorCC then some .part23InExisting
  else if a.conduct = .interferenceWithJustice then some .part8InHighCourt
  else none

/-- r 81.3(4): on a Part 8 contempt application the defendant is not
required to acknowledge service. (A Part 23 application has no
acknowledgment of service at all.) -/
def acknowledgmentRequired (_ : Procedure) : Bool := false

/-- **r 81.3(5)**: permission is required for an application in relation to
(a) interference with the due administration of justice, except in relation
to existing High Court or county court proceedings, or (b) an allegation of
knowingly making a false statement in an affidavit, affirmation, verified
document or disclosure statement. -/
abbrev Application.permissionRequired (a : Application) : Prop :=
  (a.conduct = .interferenceWithJustice ∧ a.setting.existingHCorCC = false)
    ∨ a.conduct = .falseStatement

/-- r 81.3(6): where permission is needed, the application for permission is
included in the contempt application, which proceeds to a full hearing only
if permission is granted. -/
abbrev Application.mayProceedToFullHearing (a : Application) (permissionGranted : Bool) : Prop :=
  a.permissionRequired → permissionGranted = true

/-- The judges named in r 81.3(2), (7) and (8). -/
inductive Judge
  /-- A High Court judge of the Division. -/
  | highCourtJudge (d : Division)
  /-- A Circuit Judge sitting in the county court, or a District Judge where
  a rule or practice direction allows (r 81.3(2)). -/
  | circuitJudge
  /-- A single judge of the Division. -/
  | singleJudge (d : Division)
  /-- A single judge or Divisional Court of the Division. -/
  | singleJudgeOrDivisionalCourt (d : Division)
  /-- A single judge of the King's Bench Division or a Divisional Court. -/
  | kbJudgeOrDivisionalCourt
  deriving DecidableEq, Repr

/-- r 81.3(7)–(8): who decides permission, where it is needed. -/
def Application.permissionJudge (a : Application) : Option Judge :=
  if decide a.permissionRequired then
    match a.setting with
    | .highCourt d => some (.singleJudge d)
    | _ => some (.singleJudge .kingsBench)
  else none

/-- r 81.3(2), (7), (8): who determines the application. -/
def Application.determiningJudge (a : Application) : Option Judge :=
  if decide a.permissionRequired then
    match a.setting with
    | .highCourt d => some (.singleJudgeOrDivisionalCourt d)
    | _ => some .kbJudgeOrDivisionalCourt
  else
    match a.setting with
    | .highCourt d => some (.highCourtJudge d)
    | .countyCourt => some .circuitJudge
    | _ => none

/-- Breach of an order or undertaking in existing proceedings never needs
permission. -/
theorem breach_no_permission (a : Application) (h : a.conduct = .breachOfOrder ∨
    a.conduct = .breachOfUndertaking) : ¬ a.permissionRequired := by
  rcases h with h | h <;> simp [Application.permissionRequired, h]

/-- An allegation of a knowingly false statement of truth always needs
permission, even in existing proceedings (r 81.3(5)(b)). -/
theorem false_statement_needs_permission (a : Application)
    (h : a.conduct = .falseStatement) : a.permissionRequired := Or.inr h

/-- Without permission, a contempt application that needs it never reaches
a full hearing (r 81.3(6)). -/
theorem no_hearing_without_permission (a : Application) (h : a.permissionRequired) :
    ¬ a.mayProceedToFullHearing false := fun hp => absurd (hp h) (by decide)

/-- Every application for which r 81.3 prescribes a route has an identified
determining judge. -/
theorem routed_has_judge (a : Application) (p : Procedure) (h : a.procedure = some p) :
    a.determiningJudge.isSome = true := by
  rcases a with ⟨s, c⟩
  cases s <;> cases c <;>
    simp_all [Application.procedure, Application.determiningJudge, Setting.existingHCorCC,
      Application.permissionRequired]

/-- A false statement in county court proceedings goes to the King's Bench
Division for permission and determination (r 81.3(8)), not to a Circuit
Judge. -/
example : (Application.mk .countyCourt .falseStatement).determiningJudge
    = some .kbJudgeOrDivisionalCourt := by decide

example : (Application.mk .countyCourt .falseStatement).permissionJudge
    = some (.singleJudge .kingsBench) := by decide

/-- A false statement in Chancery proceedings stays in the Chancery Division
(r 81.3(7)). -/
example : (Application.mk (.highCourt .chancery) .falseStatement).determiningJudge
    = some (.singleJudgeOrDivisionalCourt .chancery) := by decide

/-- Breach of a county court injunction: the application is made under
Part 23, is determined by a Circuit Judge and needs no permission. -/
example : (Application.mk .countyCourt .breachOfOrder).procedure = some .part23InExisting ∧
    (Application.mk .countyCourt .breachOfOrder).determiningJudge = some .circuitJudge := by
  decide

/-- Interference with justice outside existing proceedings: the application
is made under Part 8 in the High Court and needs permission. -/
example : (Application.mk .none .interferenceWithJustice).procedure = some .part8InHighCourt ∧
    (Application.mk .none .interferenceWithJustice).permissionRequired := by decide

/-! ## r 81.4: requirements of a contempt application -/

/-- The form of the written evidence supporting an application. -/
inductive EvidenceForm
  | affidavit
  | affirmation
  | witnessStatement
  | none
  deriving DecidableEq, Repr

/-- r 81.4(1): unless and to the extent that the court directs otherwise,
the application must be supported by written evidence by affidavit or
affirmation. -/
def evidenceOk (f : EvidenceForm) (courtDirectedOtherwise : Bool) : Bool :=
  courtDirectedOtherwise || f == .affidavit || f == .affirmation

/-- r 81.4(2)(a)–(s): the statements a contempt application must include. -/
inductive Item
  /-- (a) the nature of the alleged contempt. -/
  | a
  /-- (b) the date and terms of any order allegedly breached or disobeyed. -/
  | b
  /-- (c) confirmation that any such order was personally served, and the
  date, unless the court or the parties dispensed with personal service. -/
  | c
  /-- (d) if the court dispensed with personal service, the terms and date
  of its order doing so. -/
  | d
  /-- (e) whether a penal notice had been added to the front of the order. -/
  | e
  /-- (f) the date and terms of any undertaking allegedly breached. -/
  | f
  /-- (g) the claimant's belief that the giver of the undertaking understood
  its terms and the consequences of failure to comply. -/
  | g
  /-- (h) a brief numbered chronological summary of the facts. -/
  | h
  /-- (i) the defendant's right to be legally represented. -/
  | i
  /-- (j) a reasonable opportunity to obtain legal representation and to
  apply for legal aid, which may be available without a means test. -/
  | j
  /-- (k) the defendant may be entitled to an interpreter. -/
  | k
  /-- (l) a reasonable time to prepare for the hearing. -/
  | l
  /-- (m) the defendant is entitled but not obliged to give written and oral
  evidence. -/
  | m
  /-- (n) the right to remain silent and to decline to answer incriminating
  questions, but the court may draw adverse inferences. -/
  | n
  /-- (o) the court may proceed in the defendant's absence, but will find
  contempt only if satisfied beyond reasonable doubt. -/
  | o
  /-- (p) the punishments available (fine, imprisonment, confiscation of
  assets, other). -/
  | p
  /-- (q) admission and apology are likely to reduce the punishment. -/
  | q
  /-- (r) findings in writing as soon as practicable. -/
  | r
  /-- (s) the court will sit in public unless it orders otherwise, and its
  findings will be made public. -/
  | s
  deriving DecidableEq, Repr

namespace Item

def all : List Item := [a, b, c, d, e, f, g, h, i, j, k, l, m, n, o, p, q, r, s]

theorem mem_all (x : Item) : x ∈ all := by cases x <;> decide

theorem all_length : all.length = 19 := rfl

theorem all_nodup : all.Nodup := by decide

/-- r 81.4(2): only items (b)–(g) may be omitted, and then only if "wholly
inapplicable". -/
def mayBeInapplicable : Item → Bool
  | b | c | d | e | f | g => true
  | _ => false

/-- Thirteen of the nineteen statements are required in every application:
(a) and (h)–(s). -/
theorem mandatory_count : (all.filter (fun x => !x.mayBeInapplicable)).length = 13 := by decide

end Item

/-- The facts on which the applicability of r 81.4(2)(b)–(g) depends. -/
structure Facts where
  /-- An order is alleged to have been breached or disobeyed. -/
  orderBreached : Bool
  /-- The court dispensed with personal service of that order. -/
  courtDispensedService : Bool
  /-- The parties dispensed with personal service of that order. -/
  partiesDispensedService : Bool
  /-- An undertaking is alleged to have been breached. -/
  undertakingBreached : Bool
  deriving DecidableEq, Repr

/-- r 81.4(2): whether a statement is required on the given facts.

Modelling choice: "wholly inapplicable" is read as follows. (b) and (e)
apply when an order is alleged to have been breached; (c) when, in addition,
neither the court nor the parties dispensed with personal service (the
"unless" in (c) is part of the item); (d) when the court dispensed with
personal service of such an order; (f) and (g) when an undertaking is alleged
to have been breached. Items (a) and (h)–(s) are always required. -/
def Item.applicable (x : Facts) : Item → Bool
  | .b | .e => x.orderBreached
  | .c => x.orderBreached && !x.courtDispensedService && !x.partiesDispensedService
  | .d => x.orderBreached && x.courtDispensedService
  | .f | .g => x.undertakingBreached
  | _ => true

/-- An item that cannot be inapplicable is applicable on every set of facts. -/
theorem Item.applicable_of_mandatory (x : Facts) (it : Item) (h : it.mayBeInapplicable = false) :
    it.applicable x = true := by
  cases it <;> simp_all [Item.mayBeInapplicable, Item.applicable]

/-- The statements actually included in an application (or a r 81.6
summons). -/
structure Statements where
  a : Bool
  b : Bool
  c : Bool
  d : Bool
  e : Bool
  f : Bool
  g : Bool
  h : Bool
  i : Bool
  j : Bool
  k : Bool
  l : Bool
  m : Bool
  n : Bool
  o : Bool
  p : Bool
  q : Bool
  r : Bool
  s : Bool
  deriving DecidableEq, Repr

namespace Statements

/-- Whether the statement for an item is included. -/
def has (st : Statements) : Item → Bool
  | .a => st.a | .b => st.b | .c => st.c | .d => st.d | .e => st.e | .f => st.f
  | .g => st.g | .h => st.h | .i => st.i | .j => st.j | .k => st.k | .l => st.l
  | .m => st.m | .n => st.n | .o => st.o | .p => st.p | .q => st.q | .r => st.r
  | .s => st.s

/-- Every statement included. -/
def full : Statements :=
  ⟨true, true, true, true, true, true, true, true, true, true, true, true, true, true,
    true, true, true, true, true⟩

/-- **r 81.4(2)**: the application includes every statement that is not
wholly inapplicable on the facts. -/
abbrev complete (st : Statements) (x : Facts) : Prop :=
  ∀ it ∈ Item.all, it.applicable x = true → st.has it = true

/-- An application lacking any applicable r 81.4(2) statement is defective. -/
theorem defective_of_missing (st : Statements) (x : Facts) (it : Item)
    (happ : it.applicable x = true) (hmiss : st.has it = false) : ¬ st.complete x := by
  intro hc
  have := hc it (Item.mem_all it) happ
  simp_all

/-- An application lacking any of statements (a) or (h)–(s) is defective
whatever the facts: those items are never inapplicable. -/
theorem defective_of_missing_mandatory (st : Statements) (x : Facts) (it : Item)
    (hm : it.mayBeInapplicable = false) (hmiss : st.has it = false) : ¬ st.complete x :=
  defective_of_missing st x it (Item.applicable_of_mandatory x it hm) hmiss

/-- In particular, an application without the statement of the right to
legal representation (r 81.4(2)(i)) is defective. -/
theorem defective_without_representation_warning (st : Statements) (x : Facts)
    (h : st.i = false) : ¬ st.complete x :=
  defective_of_missing_mandatory st x .i rfl h

/-- An application without the statement of the right to silence and the
privilege against self-incrimination (r 81.4(2)(n)) is defective. -/
theorem defective_without_silence_warning (st : Statements) (x : Facts)
    (h : st.n = false) : ¬ st.complete x :=
  defective_of_missing_mandatory st x .n rfl h

/-- An application without the statement of the criminal standard of proof
(r 81.4(2)(o)) is defective. -/
theorem defective_without_standard_of_proof (st : Statements) (x : Facts)
    (h : st.o = false) : ¬ st.complete x :=
  defective_of_missing_mandatory st x .o rfl h

/-- On a breach of order personally served, omitting confirmation of
personal service (r 81.4(2)(c)) makes the application defective. -/
theorem defective_without_service_confirmation (st : Statements) (x : Facts)
    (ho : x.orderBreached = true) (hc : x.courtDispensedService = false)
    (hp : x.partiesDispensedService = false) (h : st.c = false) : ¬ st.complete x :=
  defective_of_missing st x .c (by simp [Item.applicable, ho, hc, hp]) h

/-- An application containing every statement is always complete. -/
theorem full_complete (x : Facts) : full.complete x := by
  intro it _ _; cases it <;> rfl

end Statements

/-- A contempt in the face of the court with no order or undertaking:
statements (b)–(g) may be left out. -/
example : (Statements.mk true false false false false false false true true true true true
    true true true true true true true).complete ⟨false, false, false, false⟩ := by decide

/-- The same set of statements is defective where an order is alleged to
have been breached. -/
example : ¬ (Statements.mk true false false false false false false true true true true true
    true true true true true true true).complete ⟨true, false, false, false⟩ := by decide

/-! ## r 81.5: service of a contempt application -/

/-- How the application and evidence were served. -/
inductive ServiceRoute
  /-- Personally on the defendant (r 81.5(1)). -/
  | personal
  /-- On the defendant's legal representative on the record (r 81.5(2)). -/
  | onRepresentative
  /-- By another method directed by the court under Part 6 (r 81.5(1)). -/
  | directedByCourt
  deriving DecidableEq, Repr

structure Service where
  route : ServiceRoute
  /-- r 81.5(1): the court has directed otherwise in accordance with Part 6. -/
  courtDirectedOtherwise : Bool
  /-- r 81.5(2): a legal representative for the defendant is on the record
  in the proceedings in which, or in connection with which, the contempt is
  alleged. -/
  representativeOnRecord : Bool
  /-- The day the representative received the application and evidence. -/
  representativeReceived : Date
  /-- The day (if any) the representative objected in writing. -/
  objectedOn : Option Date
  deriving Repr

namespace Service

/-- r 81.5(2)(a): the representative objected in writing within seven days
of receipt. -/
def objectedInTime (cal : Calendar) (sv : Service) : Bool :=
  match sv.objectedOn with
  | some d => decide (withinDaysAfter cal 7 sv.representativeReceived d)
  | none => false

/-- **r 81.5**: whether service of the application is good.

Modelling choice: an objection made more than seven days after receipt does
not undo service on the representative; r 81.5(2)(a) makes the right to
serve the representative yield only to an objection "within seven days".
Where the representative objects in time, service on the representative is
treated as not good: the issue of service goes to a judge on the papers
(r 81.5(2)(c)), whose decision (which may be that service on the
representative stands, or a direction under r 81.5(1)) is entered as
`courtDirectedOtherwise` with the route `directedByCourt`. -/
def good (cal : Calendar) (sv : Service) : Bool :=
  match sv.route with
  | .personal => true
  | .directedByCourt => sv.courtDirectedOtherwise
  | .onRepresentative => sv.representativeOnRecord && !sv.objectedInTime cal

/-- Personal service is always good. -/
theorem personal_good (cal : Calendar) (sv : Service) (h : sv.route = .personal) :
    sv.good cal = true := by simp [good, h]

/-- Service on a representative who objects in writing within seven days is
not good service. -/
theorem timely_objection_defeats (cal : Calendar) (sv : Service)
    (h : sv.route = .onRepresentative) (ho : sv.objectedInTime cal = true) :
    sv.good cal = false := by simp [good, h, ho]

/-- With no court direction, only personal service or unopposed service on
a representative on the record is good. -/
theorem no_direction_personal_or_rep (cal : Calendar) (sv : Service)
    (hd : sv.courtDirectedOtherwise = false) (hg : sv.good cal = true) :
    sv.route = .personal ∨ (sv.route = .onRepresentative ∧ sv.representativeOnRecord = true) := by
  rcases sv with ⟨r, c, rep, _, _⟩
  cases r <;> simp_all [good]

/-- r 81.5(2)(a) as a date rule: an objection is in time if, and only if, it
is made on or after receipt and no later than seven days after it. -/
theorem objection_window (cal : Calendar) (recv d : Date) :
    withinDaysAfter cal 7 recv d ↔ recv.num ≤ d.num ∧ d.num ≤ recv.num + 7 :=
  withinDaysAfter_long cal (by decide) recv d

end Service

/-- Papers received by solicitors on the record on Monday 4 January 2027: a
written objection on Monday 11 January is in time, so service on the
solicitors is not good... -/
example : (Service.mk .onRepresentative false true (ofYMD 2027 1 4) (some (ofYMD 2027 1 11))).good
    Calendar.englandWales = false := by decide

/-- ...but an objection on Tuesday 12 January comes too late and service
stands. -/
example : (Service.mk .onRepresentative false true (ofYMD 2027 1 4) (some (ofYMD 2027 1 12))).good
    Calendar.englandWales = true := by decide

/-- r 81.5(2)(c): a timely objection is referred to a judge of the court
dealing with the application, who decides on written representations
without an oral hearing unless the judge directs otherwise. -/
def objectionDecidedOnPapers (judgeDirectsOralHearing : Bool) : Bool := !judgeDirectsOralHearing

/-! ## r 81.6: proceedings on the court's own initiative -/

/-- r 81.6(3)–(4): the summons the court issues when it proceeds of its own
initiative. -/
structure Summons where
  statements : Statements
  facts : Facts
  /-- Requires the defendant to attend court for directions. -/
  requiresAttendance : Bool
  /-- Served personally on the defendant (r 81.6(4)), or the court directed
  otherwise (including where r 81.5(2) service on a representative is
  followed). -/
  personallyServedOrDirected : Bool
  /-- Served on every other party, or the court directed otherwise. -/
  servedOnOtherParties : Bool
  deriving Repr

/-- r 81.6(3)–(4): the summons includes the r 81.4(2)(a)–(s) matters so far
as applicable, requires attendance for directions, and is served as
required. -/
abbrev Summons.valid (sm : Summons) : Prop :=
  sm.statements.complete sm.facts ∧ sm.requiresAttendance = true
    ∧ sm.personallyServedOrDirected = true ∧ sm.servedOnOtherParties = true

/-- A summons without the right-to-silence warning is no more valid than an
application without it. -/
theorem summons_needs_silence_warning (sm : Summons) (h : sm.statements.n = false) :
    ¬ sm.valid := fun hv => Statements.defective_without_silence_warning _ _ h hv.1

/-- r 81.6(2): a party may be required to give assistance that is
proportionate and reasonable having regard to its resources. The rule is
structural: the model records the factors and decides no outcome. -/
structure AssistanceFactors where
  proportionate : Bool
  reasonable : Bool
  /-- Regard has been had to the resources available to that party. -/
  resourcesConsidered : Bool
  deriving Repr

def AssistanceFactors.mayRequire (x : AssistanceFactors) : Bool :=
  x.proportionate && x.reasonable && x.resourcesConsidered

end Part81
end CPR
