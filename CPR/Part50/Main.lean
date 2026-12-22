import CPR.Part02.Interpretation

/-!
# CPR Part 50: Application of the Schedules

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/50>, compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part50>
(page "Updated: Monday, 30 January 2017").

What remains in the Schedules is taken from the revised text of
<https://www.legislation.gov.uk/uksi/1998/3132/schedule/1> and
`.../schedule/2` (stated to be up to date with all changes in force on or
before 14 December 2026), compared with the justice.gov.uk Schedule
pages <https://www.justice.gov.uk/courts/procedure-rules/civil/sched_rsc>
and `.../sched_ccr` (both "Updated: Monday, 30 January 2017").

Part 50 consists of a single unnumbered rule, "50", with seven paragraphs.

| Rule | Subject | Status |
|---|---|---|
| r 50(1) | The Schedules set out, with modifications, provisions of the RSC 1965 and CCR 1981 | formalised (`Origin`, `Origin.sourceRules`, `Origin.schedule`) |
| r 50(2) | The Rules apply to Schedule proceedings subject to the Schedules and the relevant practice directions | formalised (`governing`) |
| r 50(3) | RSC provisions: heading, numbering, High Court only unless otherwise stated | formalised |
| r 50(4) | CCR provisions: heading, numbering, County Court only unless otherwise stated | formalised |
| r 50(5) | A reference to a rule by number alone is to that rule of the same Order | formalised (`resolve`) |
| r 50(6) | A reference prefixed "CPR" is to the CPR rule | formalised (`resolve`) |
| r 50(7) | "the Act" means the Supreme Court Act 1981 (RSC) / County Courts Act 1984 (CCR) unless otherwise stated | formalised |

Counts: 7 formalised, 0 partial, 0 structural, 0 omitted (counting
paragraphs; the Part has one rule).

## What remains in the Schedules

Most RSC Orders and CCR Orders have been revoked (the legislation.gov.uk
annotations record about 50 whole-Order revocations or omissions in
Schedule 1 and about 25 in Schedule 2, besides Orders emptied rule by
rule). The Orders containing at least one rule still in force are
enumerated in `InForceOrder`: RSC Orders 79, 109 and 115 (Schedule 1) and
CCR Orders 1, 28, 39, 44 and 49 (Schedule 2).

[QA sch1-revoked-orders] The justice.gov.uk Schedule 1 page still lists
"RSC Order 54 Applications for Writ of Habeas Corpus" and "RSC Order 54
Practice Direction", and the site's side menu still links RSC Orders 17, 46,
47 and 54 and CCR Orders 16, 22, 24, 25, 26, 27 and 33, with nothing to mark
them as revoked. All of those were omitted from the Schedules between 2014
and 2016 (see `MenuOrder`, `menuOrders_not_in_force`). The menu entry for
CCR Order 27 reads "CCR ORDER 26 – ATTACHMENT OF EARNINGS"
[QA ccr-o27-heading], and the Schedule 2 page gives CCR Order 1 the link text
"CCR Order 1 Interpleader" [QA sch2-ccr-o1-title].

The content of the remaining Orders is not formalised here (they would be
separate projects); only the rule numbers still in force are recorded.

## Source check

As at 14 December 2026,
<https://www.legislation.gov.uk/uksi/1998/3132/part/50>, `.../schedule/1` and
`.../schedule/2` all state that they are "up to date with all changes known
to be in force on or before 14 December 2026"; the "outstanding changes" box
lists only rr 77.1A(c) and 77.2A, S.I. 2026/97. Rule 50 has the same wording
on both sites, except that in r 50(4)(c) legislation.gov.uk has
"[County Court]"
(substituted on 22.4.2014 by S.I. 2014/407, rr 2(1), 4(a)(iii)), while the
justice.gov.uk page still reads "applies only to proceedings in the county
court." [QA r50-4-c]. Both sites print "Supreme Court Act 1981" in
r 50(7)(a) [QA r50-7-a] (see `Origin.theAct`). Further points:

* `InForceOrder.rulesInForce` for CCR Order 28 includes r A1
  (interpretation, inserted 6.4.2014 by S.I. 2014/407, r 40(a)), which is in
  force on legislation.gov.uk.
* The Orders with rules in force are RSC Orders 79, 109 and
  115 and CCR Orders 1, 28, 39, 44 and 49. No Order was revoked or added
  between 2023 and 2026.
* Schedule 2 on legislation.gov.uk: the annotation to the rules of CCR Order
  34 (F77) reads "Sch. 2 CCR Order 29 omitted (1.10.2012) by virtue of The
  Civil Procedure (Amendment No.2) Rules 2012 (S.I. 2012/2208), rules 1,
  19(b) (with rule 20)". Rule 19(b) of that instrument reads "omit CCR Order
  34 (penal and disciplinary provisions)"; rule 19(a) omits CCR Order 29, and
  annotation F73 records that omission [QA sch2-ccr-o34-annotation]. Neither
  Order has a rule in force (`isInForce`).
* 2023–2026 amendments to the remaining Orders are to their content, which
  is not modelled: "King's Bench Division" in RSC Order 79 r 8, Order 109
  r 2(1) and Order 115 rr 2, 12, 25(1)–(2), 38(1) (6.4.2023, S.I. 2023/105,
  r 41); "Business and Property Division" for "Chancery Division" in RSC
  Order 115 rr 2 and 25(1) (1.10.2026, S.I. 2026/817, r 28, with the
  transitional provision in r 2 of that instrument). The justice.gov.uk
  Order pages show the 2026 substitution but not the 2023 one: RSC Order 79
  r 8(1) there reads "removed into the Queen’s Bench Division", and RSC
  Order 115 r 2 "a judge of the Business and Property Division or of the
  Queen’s Bench Division" [QA rsc-o79-o109-o115].
-/

namespace CPR
namespace Part50

open Part02 (Court)

/-! ## r 50(1), (3)(a), (4)(a): the two Schedules -/

/-- Where a Schedule provision came from (r 50(1)). -/
inductive Origin
  /-- The Rules of the Supreme Court 1965: Schedule 1. -/
  | rsc
  /-- The County Court Rules 1981: Schedule 2. -/
  | ccr
  deriving DecidableEq, Repr

namespace Origin

/-- r 50(1): the rules the provisions were previously contained in. -/
def sourceRules : Origin → String
  | rsc => "Rules of the Supreme Court 1965 (S.I. 1965/1776)"
  | ccr => "County Court Rules 1981 (S.I. 1981/1687)"

/-- The Schedule in which the provisions are set out. -/
def schedule : Origin → Nat
  | rsc => 1
  | ccr => 2

/-- r 50(3)(a), (4)(a): the heading the provision bears. -/
def heading : Origin → String
  | rsc => "RSC"
  | ccr => "CCR"

/-- r 50(3)(c), (4)(c): the court in whose proceedings the provision
applies "unless otherwise stated in the Schedules or the relevant practice
direction".

[QA r50-4-c] legislation.gov.uk prints r 50(4)(c) as "applies only to
proceedings in the [County Court]" (S.I. 2014/407, 22 April 2014); the
justice.gov.uk page still reads "the county court". -/
def defaultCourt : Origin → Court
  | rsc => .highCourt
  | ccr => .countyCourt

/-- r 50(7): what "the Act" means in a provision with this heading unless
otherwise stated.

[QA r50-7-a] legislation.gov.uk prints r 50(7)(a) as "in a provision headed
“RSC”, the Supreme Court Act 1981; and". That Act has been called the Senior
Courts Act 1981 since 1 October 2009 (Constitutional Reform Act 2005, Sch 11
para 1(1)). CRA 2005 Sch 11 para 1(2) substitutes "Senior Courts Act 1981"
for those words "wherever they occur in any enactment", and s 140(1)(c)
makes "enactment" include subordinate legislation; r 50(7)(a) is unchanged
since 1999, so the law already reads "Senior Courts Act 1981" and
legislation.gov.uk has not applied the substitution. The model keeps the
printed words (`theAct_rsc`). -/
def theAct : Origin → String
  | rsc => "Supreme Court Act 1981"
  | ccr => "County Courts Act 1984"

end Origin

/-! ## r 50(3)(b), (3)(c), (4)(b), (4)(c): individual provisions -/

/-- A provision of a Schedule. -/
structure ScheduleProvision where
  origin : Origin
  /-- r 50(3)(b), (4)(b): the Order number it bore in the RSC or CCR. -/
  order : Nat
  /-- r 50(3)(b), (4)(b): the rule number it bore (a string, since numbers
  such as "1A" or "18A" occur). -/
  rule : String
  /-- r 50(3)(c), (4)(c): the courts the Schedules or the relevant practice
  direction state that the provision applies in, if they say anything. -/
  statedCourts : Option (List Court)
  /-- r 50(7): "the Act" as otherwise stated, if it is. -/
  statedAct : Option String
  deriving DecidableEq, Repr

namespace ScheduleProvision

/-- r 50(3)(a)-(b), (4)(a)-(b): how the provision is headed and numbered,
e.g. "CCR Order 28 r 1". -/
def label (p : ScheduleProvision) : String :=
  s!"{p.origin.heading} Order {p.order} r {p.rule}"

/-- r 50(3)(c), (4)(c): whether the provision applies to proceedings in
court `c`. -/
def appliesIn (p : ScheduleProvision) (c : Court) : Bool :=
  match p.statedCourts with
  | none => decide (c = p.origin.defaultCourt)
  | some cs => decide (c ∈ cs)

/-- r 50(7): the meaning of "the Act" in the provision. -/
def theAct (p : ScheduleProvision) : String := p.statedAct.getD p.origin.theAct

/-- Unless otherwise stated, an RSC provision applies only in the High
Court. -/
theorem rsc_highCourt_only (p : ScheduleProvision) (ho : p.origin = .rsc)
    (hs : p.statedCourts = none) (c : Court) :
    p.appliesIn c = true ↔ c = .highCourt := by
  simp [appliesIn, hs, ho, Origin.defaultCourt]

/-- Unless otherwise stated, a CCR provision applies only in the County
Court. -/
theorem ccr_countyCourt_only (p : ScheduleProvision) (ho : p.origin = .ccr)
    (hs : p.statedCourts = none) (c : Court) :
    p.appliesIn c = true ↔ c = .countyCourt := by
  simp [appliesIn, hs, ho, Origin.defaultCourt]

/-- Unless otherwise stated, no Schedule provision applies in the Court of
Appeal. -/
theorem not_courtOfAppeal (p : ScheduleProvision) (hs : p.statedCourts = none) :
    p.appliesIn .courtOfAppealCivil = false := by
  cases h : p.origin <;> simp [appliesIn, hs, h, Origin.defaultCourt]

/-- r 50(7): in an RSC provision, unless otherwise stated, "the Act" is the
Supreme Court Act 1981. -/
theorem theAct_rsc (p : ScheduleProvision) (ho : p.origin = .rsc) (hs : p.statedAct = none) :
    p.theAct = "Supreme Court Act 1981" := by
  simp [theAct, ho, hs, Origin.theAct]

end ScheduleProvision

/-! ## r 50(5), (6): cross-references within a Schedule -/

/-- A reference to a rule appearing in a Schedule provision. -/
inductive Reference
  /-- A reference by number alone, e.g. "rule 3" (r 50(5)). -/
  | byNumber (rule : String)
  /-- A reference prefixed "CPR", e.g. "CPR rule 35.15" (r 50(6)). -/
  | cpr (rule : String)
  deriving DecidableEq, Repr

/-- What a reference points to. -/
inductive Target
  /-- A rule in the Schedules, identified by heading, Order and rule. -/
  | schedule (origin : Origin) (order : Nat) (rule : String)
  /-- A rule of the CPR proper. -/
  | cprRule (rule : String)
  deriving DecidableEq, Repr

/-- r 50(5), (6): resolve a reference occurring in provision `p`.

Modelling choice: references in a Schedule to another Order by number
(e.g. "Order 79, rule 9" in RSC Order 109 r 3) are outside r 50(5), which
governs references "by number alone"; they are modelled by `Target.schedule`
directly and not by `Reference`. -/
def resolve (p : ScheduleProvision) : Reference → Target
  | .byNumber r => .schedule p.origin p.order r
  | .cpr r => .cprRule r

/-- r 50(5): a bare rule number never leaves the Order it appears in. -/
theorem resolve_byNumber_sameOrder (p : ScheduleProvision) (r : String) :
    ∃ r', resolve p (.byNumber r) = .schedule p.origin p.order r' :=
  ⟨r, rfl⟩

/-- r 50(6): a "CPR" reference never points into the Schedules. -/
theorem resolve_cpr_not_schedule (p : ScheduleProvision) (r : String) (o : Origin)
    (n : Nat) (r' : String) : resolve p (.cpr r) ≠ .schedule o n r' := by
  simp [resolve]

/-! ## r 50(2): relation between the Rules, the Schedules and the PDs -/

/-- r 50(2): in proceedings to which the Schedules apply, the Rules apply
"subject to the provisions in the Schedules and the relevant practice
directions". Given what the Schedule provision (if any), the relevant
practice direction (if any) and the CPR say about a matter, return what
governs.

Modelling choice: r 50(2) puts both the Schedules and the relevant practice
directions above the Rules but does not rank them against each other; the
model lets the Schedule provision prevail over the practice direction, since the
Schedules are part of the rules themselves (a practice direction cannot
override a rule). -/
def governing {α : Type} (schedule practiceDirection : Option α) (cpr : α) : α :=
  match schedule with
  | some s => s
  | none => practiceDirection.getD cpr

/-- Where the Schedule makes provision, it displaces the CPR. -/
theorem governing_schedule {α : Type} (s : α) (pd : Option α) (cpr : α) :
    governing (some s) pd cpr = s := rfl

/-- Where neither the Schedule nor the relevant practice direction makes
provision, the CPR apply. -/
theorem governing_default {α : Type} (cpr : α) : governing none none cpr = cpr := rfl

/-- The CPR govern only where neither the Schedules nor the relevant practice
direction makes provision. -/
theorem governing_eq_cpr_of_silent {α : Type} (pd : Option α) (cpr : α)
    (h : pd = none) : governing none pd cpr = cpr := by
  subst h; rfl

/-! ## What remains in the Schedules (as at 14 December 2026) -/

/-- The RSC and CCR Orders that still contain at least one rule in force,
according to the revised text on legislation.gov.uk. -/
inductive InForceOrder
  /-- RSC Order 79: Criminal proceedings (estreat of recognizances, bail). -/
  | rsc79
  /-- RSC Order 109: The Administration of Justice Act 1960. -/
  | rsc109
  /-- RSC Order 115: Confiscation and forfeiture in connection with
  criminal proceedings (Parts I to IV: Drug Trafficking Act 1994 and
  Criminal Justice (International Co-operation) Act 1990; Part VI of the
  Criminal Justice Act 1988; Terrorism Act 2000; International Criminal
  Court Act 2001). -/
  | rsc115
  /-- CCR Order 1: Citation, application and interpretation (only r 6,
  application of RSC provisions to County Court proceedings).
  [QA sch2-ccr-o1-title] The justice.gov.uk Schedule 2 page links it as "CCR
  Order 1 Interpleader"; interpleader was CCR Order 33, omitted in 2014. -/
  | ccr1
  /-- CCR Order 28: Judgment summonses. -/
  | ccr28
  /-- CCR Order 39: Administration orders. -/
  | ccr39
  /-- CCR Order 44: The Agricultural Holdings Act 1986 (only r 4). -/
  | ccr44
  /-- CCR Order 49: Miscellaneous statutes (only rr 18A and 19). -/
  | ccr49
  deriving DecidableEq, Repr

namespace InForceOrder

def all : List InForceOrder := [rsc79, rsc109, rsc115, ccr1, ccr28, ccr39, ccr44, ccr49]

theorem mem_all (o : InForceOrder) : o ∈ all := by cases o <;> decide

theorem all_length : all.length = 8 := rfl

def origin : InForceOrder → Origin
  | rsc79 | rsc109 | rsc115 => .rsc
  | _ => .ccr

def number : InForceOrder → Nat
  | rsc79 => 79
  | rsc109 => 109
  | rsc115 => 115
  | ccr1 => 1
  | ccr28 => 28
  | ccr39 => 39
  | ccr44 => 44
  | ccr49 => 49

def title : InForceOrder → String
  | rsc79 => "Criminal proceedings"
  | rsc109 => "The Administration of Justice Act 1960"
  | rsc115 => "Confiscation and forfeiture in connection with criminal proceedings"
  | ccr1 => "Citation, application and interpretation"
  | ccr28 => "Judgment summonses"
  | ccr39 => "Administration orders"
  | ccr44 => "The Agricultural Holdings Act 1986"
  | ccr49 => "Miscellaneous statutes"

/-- The rules of the Order still in force, where the Order is short enough
to list; `none` for RSC Order 115, which keeps the bulk of its many rules
(rr 1 to 38 with lettered insertions). -/
def rulesInForce : InForceOrder → Option (List String)
  | rsc79 => some ["8", "9"]
  | rsc109 => some ["1", "2", "3", "4"]
  | rsc115 => none
  | ccr1 => some ["6"]
  -- r A1 (interpretation) was inserted 6.4.2014 by S.I. 2014/407, r 40(a).
  | ccr28 => some ["A1", "1", "1A", "2", "3", "4", "5", "7", "8", "9", "10", "11", "13", "14"]
  | ccr39 => some ["1", "2", "3", "5", "6", "7", "8", "9", "10", "11", "12", "13", "13A",
      "14", "16", "17", "18", "19"]
  | ccr44 => some ["4"]
  | ccr49 => some ["18A", "19"]

end InForceOrder

/-- Three RSC Orders remain in Schedule 1. -/
theorem schedule1_count :
    (InForceOrder.all.filter (fun o => o.origin == .rsc)).length = 3 := by decide

/-- Five CCR Orders remain in Schedule 2. -/
theorem schedule2_count :
    (InForceOrder.all.filter (fun o => o.origin == .ccr)).length = 5 := by decide

/-- Whether an Order of the given origin and number still contains a rule in
force. -/
def isInForce (o : Origin) (n : Nat) : Bool :=
  InForceOrder.all.any (fun x => x.origin == o && x.number == n)

/-- Orders still linked from the justice.gov.uk side menu (or listed on the
Schedule 1 page) that have in fact been omitted from the Schedules, with the
date of omission from the legislation.gov.uk annotations
[QA sch1-revoked-orders]. -/
inductive MenuOrder
  /-- RSC Order 17 (Interpleader): omitted 6.4.2014 (S.I. 2014/407). -/
  | rsc17
  /-- RSC Order 46 (Writs of execution: general): omitted 6.4.2014. -/
  | rsc46
  /-- RSC Order 47 (Writs of fieri facias): omitted 6.4.2014. -/
  | rsc47
  /-- RSC Order 54 (Applications for writ of habeas corpus): omitted
  6.4.2015 (S.I. 2014/3299). -/
  | rsc54
  /-- CCR Order 16 (Transfer of proceedings): omitted 22.4.2014
  (S.I. 2014/867). -/
  | ccr16
  /-- CCR Order 22 (Judgments and orders): omitted 6.4.2014. -/
  | ccr22
  /-- CCR Order 24 (Summary proceedings for the recovery of land): omitted
  6.4.2014. -/
  | ccr24
  /-- CCR Order 25 (Enforcement of judgments and orders: general): omitted
  6.4.2014. -/
  | ccr25
  /-- CCR Order 26 (Warrants of execution, delivery and possession):
  omitted 6.4.2014. -/
  | ccr26
  /-- CCR Order 27 (Attachment of earnings): omitted 6.4.2016
  (S.I. 2016/234). [QA ccr-o27-heading] The justice.gov.uk menu entry and
  the page at `/sched_ccr/ccrorder27` are headed "CCR ORDER 26 – ATTACHMENT
  OF EARNINGS", so the menu shows two "CCR ORDER 26" entries. -/
  | ccr27
  /-- CCR Order 33 (Interpleader proceedings): omitted 6.4.2014. -/
  | ccr33
  deriving DecidableEq, Repr

namespace MenuOrder

def all : List MenuOrder :=
  [rsc17, rsc46, rsc47, rsc54, ccr16, ccr22, ccr24, ccr25, ccr26, ccr27, ccr33]

def origin : MenuOrder → Origin
  | rsc17 | rsc46 | rsc47 | rsc54 => .rsc
  | _ => .ccr

def number : MenuOrder → Nat
  | rsc17 => 17
  | rsc46 => 46
  | rsc47 => 47
  | rsc54 => 54
  | ccr16 => 16
  | ccr22 => 22
  | ccr24 => 24
  | ccr25 => 25
  | ccr26 => 26
  | ccr27 => 27
  | ccr33 => 33

/-- Date of omission (year, month, day). -/
def omitted : MenuOrder → Nat × Nat × Nat
  | rsc54 => (2015, 4, 6)
  | ccr16 => (2014, 4, 22)
  | ccr27 => (2016, 4, 6)
  | _ => (2014, 4, 6)

end MenuOrder

/-- None of the Orders still linked from the justice.gov.uk menu is in
force [QA sch1-revoked-orders]. -/
theorem menuOrders_not_in_force :
    ∀ m ∈ MenuOrder.all, isInForce m.origin m.number = false := by decide

/-- In particular, habeas corpus is no longer governed by Schedule 1. -/
theorem habeasCorpus_not_in_schedule : isInForce .rsc 54 = false := by decide

/-- Every Order in the menu list was omitted in or after April 2014. -/
theorem menuOrders_omitted_since_2014 :
    ∀ m ∈ MenuOrder.all, 2014 ≤ m.omitted.1 := by decide

/-! ## Examples -/

/-- CCR Order 28 r 1 (application for judgment summons), with no statement
displacing r 50(4)(c). -/
def ccr28r1 : ScheduleProvision := ⟨.ccr, 28, "1", none, none⟩

example : ccr28r1.label = "CCR Order 28 r 1" := by decide
example : ccr28r1.appliesIn .countyCourt = true := by decide
example : ccr28r1.appliesIn .highCourt = false := by decide
example : ccr28r1.theAct = "County Courts Act 1984" := by decide
example : resolve ccr28r1 (.byNumber "2") = .schedule .ccr 28 "2" := rfl

/-- RSC Order 79 r 9 (bail) refers to its own rules by number. -/
def rsc79r9 : ScheduleProvision := ⟨.rsc, 79, "9", none, none⟩

example : rsc79r9.appliesIn .highCourt = true := by decide
example : isInForce .rsc 79 = true := by decide
example : isInForce .ccr 33 = false := by decide

end Part50
end CPR
