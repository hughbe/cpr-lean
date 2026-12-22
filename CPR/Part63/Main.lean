import CPR.Part26.Main
import CPR.Part15.Defence
import CPR.Part15.Rest

/-!
# CPR Part 63: Intellectual Property Claims

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/63> (stated to be up to
date to 13 December 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part63>
(page "Updated: Sunday, 1 October 2023"). The justice.gov.uk text already carries the
1 October 2026 amendments of S.I. 2026/817 ("Business and Property Division",
"General IP List"). The model follows the legislation.gov.uk text. The two texts differ as follows:

* r 63.18(1)(b) [QA r63-18-1-b]: justice.gov.uk reads "from the County Court
  any list of the Business and Property Division", without "or";
  legislation.gov.uk reads "from the County Court or [any list of] the
  [Business and Property Division]". The legislation.gov.uk wording is
  modelled (`transferApplicationTo` in `CPR/Part63/IPEC.lean`).
* r 63.4: legislation.gov.uk keeps the heading "Patents judge" over the
  omitted rule; justice.gov.uk heads it "Omitted". The rule is omitted on
  both sites [QA b3-part63].
* Section V is headed "SECTION V" on legislation.gov.uk and "V" on
  justice.gov.uk; the justice.gov.uk contents list misprints the r 63.19
  heading as "Enterprise judges and District Judges judge" [QA b3-part63].
* r 63.14(2)(a)(i), (b)(i): legislation.gov.uk marks a word omitted after
  "the United Kingdom Patent Office" (31 December 2020); justice.gov.uk
  prints (a)(i) without the omission marker. The sense is unchanged
  [QA b3-part63].
* r 63.7(c) [QA r60-5-r63-7-c]: the modification is "to rule 15.8", the whole
  rule, although the timing it replaces is now r 15.8(a) and r 15.8(b)
  requires the reply and any defence to counterclaim to form one document
  (see `patentsReplyInTime`, `PatentsReply`).

## Points in the official text

* r 63.1(2)(e) [QA r63-1-2-e]: both texts define "patent" to include a
  supplementary protection certificate granted "under Article 10(1) of
  Council Regulation (EEC) No. 1768/92 or of Regulation (EC) No. 1610/96".
  Article 22 of Regulation (EC) No 469/2009 repealed Regulation (EEC)
  No 1768/92 and provides that references to it are to be construed as
  references to Regulation (EC) No 469/2009. The definition is recorded in
  the r 63.1 section note and `Right.patent` covers such a certificate.
* r 63.17A [QA part63-contents-r63-17a]: the rule has no heading and no
  entry in the contents table, on both sites. It is printed under the
  heading of r 63.17, "Scope of this Section". S.I. 2013/1974 r 26(j)
  inserted the rule without a heading, and r 26(a), which amended the
  contents table, added no entry for it (`DamagesClaim.withinLimit` in
  `CPR/Part63/IPEC.lean`).

Money is in **pence** (`Part16.pounds n = n * 100`), as in Part 26.

| Rule | Subject | Status |
|---|---|---|
| r 63.1 | Scope; the rights; definitions; (3) multi-track and Part 26 disapplied | formalised (definitions in (2) as docstrings) |
| r 63.2 | Section I scope; start in the Patents Court or the IPEC | formalised |
| r 63.3 | Patents Court a specialist list for r 30.5 | structural |
| r 63.4 | (Patents judge) | omitted (1 October 2010, S.I. 2010/1953 r 8(b)) |
| r 63.5 | Start by Part 7 claim form or under Part 20 | formalised |
| r 63.6 | Particulars in infringement / validity claims (PD 63) | structural (contents are in PD 63, which is modelled in `CPR/PD/PD63.lean`) |
| r 63.7 | Defence 42 days; r 15.4(2) longer period; reply 21 days | formalised |
| r 63.8 | No directions questionnaire; which rules of Part 29 apply; CMC | formalised ((3) structural) |
| r 63.9 | Disclosure modified by PD 63 | structural |
| r 63.10 | Amending a patent specification: notice, 7/14/28/7-day steps | formalised ((4)–(5), (9) structural) |
| r 63.11 | Claim within 14 days after the Comptroller declines; deemed abandonment; extension | formalised |
| r 63.12 | Employee's compensation claim: the prescribed period | formalised |
| r 63.13 | Section II: where trade mark and other IP claims start | formalised |
| r 63.14 | Service: Part 6; register address; service on the Comptroller | formalised |
| r 63.15 | Participation by the Comptroller | formalised |
| r 63.16 | Appeals from the Comptroller or registrar | formalised |
| r 63.17 | Section V scope | formalised (via `appliesInIPEC`) |
| r 63.17A | IPEC £500,000 limit on damages / profits | formalised |
| r 63.18 | Transfer to the IPEC | formalised ((2) structural) |
| r 63.19 | Enterprise judges and District Judges; appeals | formalised |
| r 63.20 | Statements of case: all facts and arguments; pre-action statement | formalised |
| r 63.21 | Statement of truth signed by persons with knowledge | formalised |
| r 63.22 | IPEC defence 42 / 70 days; replies 28 / 14 days; extension only by order for good reason | formalised |
| r 63.23 | IPEC case management: no further material save exceptional circumstances; papers | formalised |
| r 63.24 | IPEC disclosure: no standard disclosure | formalised |
| r 63.25 | IPEC applications: 5-day response; paper determination; transfer / stay by the CMC | formalised |
| r 63.26 | IPEC costs of applications; scale costs | formalised (the caps themselves are in r 46.21 and PD 46, not on this page) |
| r 63.27 | IPEC small claims track: £10,000; allocation | formalised |
| r 63.28 | Rules applying to IPEC small claims | formalised |

Counts (29 rules incl. r 63.17A): formalised 25 (rr 63.1, 63.2, 63.5, 63.7,
63.8, 63.10–63.28 incl. 63.17A), partial 0, structural 3 (rr 63.3, 63.6,
63.9), omitted 1 (r 63.4).

Files: this file covers rr 63.1–63.16 (Sections I–IV);
`CPR/Part63/IPEC.lean` covers Section V (rr 63.17–63.28).

**Costs caps.** The IPEC overall caps and stage caps are *not* on the Part 63
page. r 63.26(3) sends summary assessment to Section VII of Part 46, where
r 46.21(1) caps total costs at £60,000 on liability and £30,000 on an inquiry
as to damages or account of profits, and r 46.21(3) leaves the stage caps to
Practice Direction 46 (Tables A and B). They belong to the Part 46
formalisation; this file models only when Section VII applies (`scaleCostsApply`).
-/

namespace CPR
namespace Part63

open Date Part02
open Part16 (pounds)

/-! ## Helper: an optional step done on a qualifying day -/

/-- The optional step `o` was taken, on a day satisfying `p`. -/
def doneOn (o : Option Date) (p : Date → Prop) : Prop := ∃ d, o = some d ∧ p d

instance (o : Option Date) (p : Date → Prop) [DecidablePred p] : Decidable (doneOn o p) :=
  match o with
  | none => isFalse (by rintro ⟨d, h, -⟩; cases h)
  | some d =>
    if h : p d then isTrue ⟨d, rfl, h⟩
    else isFalse (by rintro ⟨d', h', hp⟩; cases h'; exact h hp)

/-- The later of two dates. -/
def later (a b : Date) : Date := if a.num ≤ b.num then b else a

theorem le_later_left (a b : Date) : a.num ≤ (later a b).num := by
  unfold later; split <;> omega

theorem le_later_right (a b : Date) : b.num ≤ (later a b).num := by
  unfold later; split <;> omega

/-! ## r 63.1: scope and interpretation

r 63.1(2) definitions, recorded for reference: "the 1977 Act" is the Patents
Act 1977; "the 1988 Act" the Copyright, Designs and Patents Act 1988; "the
1994 Act" the Trade Marks Act 1994; "the Comptroller" the Comptroller General
of Patents, Designs and Trade Marks; "patent" includes a supplementary
protection certificate and an application for either (the certificate is
described by reference to Council Regulation (EEC) No. 1768/92, which
Regulation (EC) No 469/2009 replaced [QA r63-1-2-e]); the Patents Court is
part of the Business and Property Division (Senior Courts Act 1981 s 6(1));
the Intellectual Property Enterprise Court (IPEC) is a specialist list within
that Division; an "enterprise judge" is a judge authorised by the President of
the Division to sit in it; "the register" and "the registrar" are as listed
in (2)(j)–(k).
-/

/-- r 63.1(1), r 63.2(1): the intellectual property rights a claim may concern.

Modelling choice: a claim is classified by the right it principally concerns.
"Any claim under the 1977 Act" is `patent`; r 63.1(1)(b)(iv) "the other rights
set out in Practice Direction 63" is `otherPD63`, and every right outside
r 63.2 is taken to be one to which r 63.13 applies. -/
inductive Right
  /-- r 63.1(1)(a)(i); claims under the 1977 Act (r 63.2(1)(a)(i)). -/
  | patent
  /-- r 63.1(1)(a)(ii); claims under the Registered Designs Act 1949. -/
  | registeredDesign
  /-- r 63.1(1)(a)(iii); claims under the 1994 Act. -/
  | registeredTradeMark
  /-- r 63.1(1)(b)(i). -/
  | copyright
  /-- r 63.1(1)(b)(ii) (unregistered design right). -/
  | designRight
  /-- r 63.1(1)(b)(iii). -/
  | passingOff
  /-- r 63.1(1)(b)(iv): the other rights set out in PD 63. -/
  | otherPD63
  /-- r 63.2(1)(a)(iii): claims under the Defence Contracts Act 1958. -/
  | defenceContracts
  /-- r 63.2(1)(b)(ii). -/
  | semiconductorTopography
  /-- r 63.2(1)(b)(iii). -/
  | plantVariety
  deriving DecidableEq, Repr

/-- r 63.2(1): Section I (patents and registered designs) applies. -/
def Right.sectionI : Right → Bool
  | .patent | .registeredDesign | .defenceContracts
  | .semiconductorTopography | .plantVariety => true
  | _ => false

/-- r 63.13: Section II applies (trade marks and the other rights in PD 63).
See the modelling choice on `Right`. -/
def Right.sectionII (r : Right) : Bool := !r.sectionI

/-- r 63.14(2), (3): rights registered at the United Kingdom Patent Office
(patents, registered designs, registered trade marks). Plant varieties are on
a register kept by the Controller (r 63.1(2)(j)(vi)), not the Patent Office. -/
def Right.ukipoRegistered : Right → Bool
  | .patent | .registeredDesign | .registeredTradeMark => true
  | _ => false

/-! ## rr 63.2, 63.13: where a claim must be started -/

/-- The courts and lists named in Part 63. -/
inductive Venue
  | patentsCourt
  /-- The Intellectual Property Enterprise Court (r 63.1(2)(g)). -/
  | ipec
  /-- A General IP List of the Business and Property Division. -/
  | generalIPList
  /-- The County Court (r 63.13(b): in accordance with PD 57AA para 4.1(b)). -/
  | countyCourt
  deriving DecidableEq, Repr

/-- r 63.2(2) and r 63.13: the venues in which a claim may be started.

Modelling choice: r 63.13(b) allows the County Court only "in accordance
with paragraph 4.1(b) of Practice Direction 57AA"; that condition is not
modelled and the County Court is listed as available for Section II claims. -/
def startVenues (r : Right) : List Venue :=
  if r.sectionI then [.patentsCourt, .ipec] else [.generalIPList, .ipec, .countyCourt]

abbrev mayStartIn (r : Right) (v : Venue) : Prop := v ∈ startVenues r

/-- Every IP claim may be started in the IPEC. -/
theorem ipec_always_available (r : Right) : mayStartIn r .ipec := by
  cases r <;> decide

/-- **A patent or registered design claim can never be started in the County
Court** (r 63.2(2)). -/
theorem sectionI_not_countyCourt (r : Right) (h : r.sectionI = true) :
    ¬ mayStartIn r .countyCourt := by
  simp [mayStartIn, startVenues, h]

/-- A trade mark claim cannot be started in the Patents Court (r 63.13). -/
theorem tradeMark_not_patentsCourt : ¬ mayStartIn .registeredTradeMark .patentsCourt := by decide

/-! ## r 63.1(3): allocation to the multi-track; Part 26 disapplied -/

/-- r 63.1(3): for a claim allocated to the multi-track by r 63.1(3), whether
rule 26.`n` (paragraph `para`, if given) applies. r 26.4(1) applies (with the
modification that the court sends a notice requiring proposed directions);
r 26.4(2) and rr 26.5–26.18 do not. -/
def part26Applies (n : Nat) (para : Option Nat := none) : Bool :=
  if n = 4 then para != some 2 else !(5 ≤ n && n ≤ 18)

/-- A multi-track IP claim has no complexity band (r 26.14) and no stay for
settlement (r 26.5). -/
example : part26Applies 14 = false ∧ part26Applies 5 = false ∧ part26Applies 4 (some 2) = false
    ∧ part26Applies 4 (some 1) = true ∧ part26Applies 19 = true := by decide

/-! ## rr 63.3, 63.5, 63.6: specialist list, starting, particulars -/

/-- r 63.3: claims in the Patents Court form a specialist list for r 30.5.
Structural: transfers to and from it follow `Part30.ListTransfer`. -/
def patentsCourtIsSpecialistList : Bool := true

/-- How a claim is started. -/
inductive StartMode
  | part7ClaimForm
  /-- In existing proceedings under Part 20 (e.g. a counterclaim for revocation). -/
  | part20
  | part8ClaimForm
  deriving DecidableEq, Repr

/-- r 63.5: a Section I claim must be started by a Part 7 claim form or in
existing proceedings under Part 20. -/
abbrev validStart (r : Right) (m : StartMode) : Prop :=
  r.sectionI = true → (m = .part7ClaimForm ∨ m = .part20)

/-- A patent claim cannot be started by a Part 8 claim form. -/
theorem patent_not_part8 : ¬ validStart .patent .part8ClaimForm := by decide

/-- r 63.6: a statement of case in an infringement claim, or one challenging
validity of a patent or registered design, must contain the particulars set
out in PD 63. Structural: the PD's list is not modelled here. PD 63 is
modelled in `CPR/PD/PD63.lean`, whose paras 4.1–4.6 give the particulars. -/
structure Particulars63_6 where
  infringementOrValidity : Bool
  /-- The statement of case contains the PD 63 particulars. -/
  pd63Particulars : Bool

abbrev Particulars63_6.compliant (p : Particulars63_6) : Prop :=
  p.infringementOrValidity = true → p.pd63Particulars = true

/-! ## r 63.7: defence and reply in the Patents Court -/

/-- r 63.7(a)–(b): the defence period in days for a Section I claim.

* in an infringement claim (r 63.6) where the defendant files an
  acknowledgment of service: 42 days after service of the particulars of
  claim, unless r 15.4(2) gives a longer period, which then applies;
* otherwise Part 15 applies unmodified: 14 or 28 days (r 15.4(1)), or the
  r 15.4(2) period.

`r15_4_2` is the period (if any) provided by a rule listed in r 15.4(2).

Modelling choice: outside r 63.7(a) a r 15.4(2) period replaces the r 15.4(1)
period whether longer or shorter, as r 15.4(2) itself provides. -/
def patentsDefencePeriod (infringement aosFiled : Bool) (r15_4_2 : Option Nat) : Nat :=
  if infringement && aosFiled then
    match r15_4_2 with
    | some n => if 42 < n then n else 42
    | none => 42
  else
    match r15_4_2 with
    | some n => n
    | none => Part15.period aosFiled

/-- The last day for the defence in a Section I claim, with any r 15.5 agreed
extension (r 63.7 does not exclude r 15.5). -/
def patentsDefenceDeadline (particularsServed : Date) (infringement aosFiled : Bool)
    (r15_4_2 : Option Nat) (ext : Part15.Extension) : Date :=
  particularsServed + (patentsDefencePeriod infringement aosFiled r15_4_2 + ext.days)

/-- r 63.7(a)–(b): in an infringement claim with an acknowledgment, the period
is never less than 42 days. -/
theorem patents_infringement_ge_42 (o : Option Nat) :
    42 ≤ patentsDefencePeriod true true o := by
  unfold patentsDefencePeriod
  cases o with
  | none => simp
  | some n => simp only [Bool.and_self, ite_true]; split <;> omega

/-- **r 63.7(a) gives the defendant to an infringement claim exactly 14 days
more than r 15.4(1)(b)** (absent a r 15.4(2) period), whatever the agreed
extension. -/
theorem patents_vs_part15 (cf : Date) (p : Part07.Particulars) (ext : Part15.Extension) :
    (patentsDefenceDeadline (Part15.particularsServed cf p) true true none ext).num
      = (Part15.deadline cf p true ext).num + 14 := by
  simp [patentsDefenceDeadline, patentsDefencePeriod, Part15.deadline, Part15.period]; omega

/-- r 63.7(c): the claimant must file any reply, and serve it on all other
parties, within 21 days of service of the defence.

[QA r60-5-r63-7-c] Rule 63.7(c) modifies "rule 15.8" as a whole. Since Part 15
was substituted on 1 October 2022, the timing that r 63.7(c) replaces is
r 15.8(a); r 15.8(b) separately says the reply "should form one document with
any defence to counterclaim". Rules 58.10(1) and 59.9(1) were amended in 2023
to modify only "rule 15.8(a)"; r 63.7(c) was not. Read literally, the
21-day requirement displaces both paragraphs of r 15.8 in the Patents Court.
`PatentsReply.ok` states both readings. -/
abbrev patentsReplyInTime (cal : Calendar) (defenceServed d : Date) : Prop :=
  withinDaysAfter cal 21 defenceServed d

/-- The two readings of "the modification … to rule 15.8" in r 63.7(c). -/
inductive Rule15_8Modified
  /-- The literal reading: the whole of r 15.8 is replaced, so r 15.8(b) does
  not apply. -/
  | wholeRule
  /-- The reading matching rr 58.10(1) and 59.9(1): only r 15.8(a) is
  replaced, so r 15.8(b) still applies. -/
  | paragraphA
  deriving DecidableEq, Repr

/-- A reply in the Patents Court under r 63.7(c), on each reading: filed and
served within 21 days of service of the defence and, if only r 15.8(a) is
modified, in the form r 15.8(b) expects (`Part15.Reply.formExpected`). -/
abbrev PatentsReply.ok (reading : Rule15_8Modified) (cal : Calendar) (defenceServed : Date)
    (r : Part15.Reply) : Prop :=
  patentsReplyInTime cal defenceServed r.filedOn
    ∧ (∀ s ∈ r.service, ∃ d, s.2 = some d ∧ patentsReplyInTime cal defenceServed d)
    ∧ (reading = .paragraphA → r.formExpected)

/-- The two readings of r 63.7(c) differ. Defence served Monday 1 March 2027;
the reply and a defence to counterclaim, both due Monday 22 March 2027, are
filed and served as separate documents on Friday 19 March 2027. On the
literal reading the reply complies; on the r 15.8(a) reading it does not
take the form r 15.8(b) expects. -/
example :
    let r : Part15.Reply := ⟨ofYMD 2027 3 19, ofYMD 2027 3 19,
      [("D", some (ofYMD 2027 3 19))], some (ofYMD 2027 3 22, ofYMD 2027 3 22), false⟩
    PatentsReply.ok .wholeRule Calendar.englandWales (ofYMD 2027 3 1) r
      ∧ ¬ PatentsReply.ok .paragraphA Calendar.englandWales (ofYMD 2027 3 1) r := by
  decide

/-! ## r 63.8: case management in the Patents Court -/

/-- r 63.8(1): parties need not file a directions questionnaire. -/
def directionsQuestionnaireRequired : Bool := false

/-- A provision of Part 29: rule 29.`rule`, optionally narrowed to paragraph
`para` and sub-paragraph `sub` (1 = (a), 2 = (b), …). -/
structure Part29Provision where
  rule : Nat
  para : Option Nat := none
  sub : Option Nat := none
  deriving DecidableEq, Repr

/-- r 63.8(2): only these provisions of Part 29 apply: r 29.3(2), r 29.4 and
r 29.5 except paragraphs (1)(b) and (c). -/
def part29Applies (p : Part29Provision) : Bool :=
  (p.rule == 3 && p.para == some 2) || p.rule == 4 ||
    (p.rule == 5 && !(p.para == some 1 && (p.sub == some 2 || p.sub == some 3)))

example : part29Applies { rule := 3, para := some 2 } = true ∧
    part29Applies { rule := 3, para := some 1 } = false ∧
    part29Applies { rule := 2 } = false ∧
    part29Applies { rule := 5, para := some 1, sub := some 1 } = true ∧
    part29Applies { rule := 5, para := some 1, sub := some 2 } = false := by decide

/-- r 63.8(3): as soon as practicable the court holds a CMC fixed in
accordance with PD 63. Structural. -/
def cmcHeldAsSoonAsPracticable : Bool := true

/-- r 63.9: Part 31 is modified as set out in PD 63. Structural. -/
def part31ModifiedByPD63 : Bool := true

/-! ## r 63.10: application to amend a patent specification -/

/-- r 63.10: an application under s 75 of the 1977 Act by the proprietor to
amend the specification of a patent. -/
structure AmendmentApplication where
  /-- (1): made by application notice. -/
  byApplicationNotice : Bool
  filed : Date
  /-- (2)(a)(i): particulars of the proposed amendment. -/
  particularsOfAmendment : Bool
  /-- (2)(a)(ii): the grounds on which it is sought. -/
  grounds : Bool
  /-- (2)(b): states whether the applicant will contend that the unamended
  claims are valid. -/
  statesValidityContention : Bool
  /-- (2)(c): the day on which the notice was served on all parties and the
  Comptroller (the later of those services), if done. -/
  servedOnAll : Option Date
  /-- (3): served on the Comptroller electronically. -/
  comptrollerServedElectronically : Bool
  /-- (3): electronic service was reasonably possible. -/
  electronicReasonablyPossible : Bool
  deriving DecidableEq, Repr

/-- r 63.10(1)–(3): the application notice is in order. -/
abbrev AmendmentApplication.compliant (cal : Calendar) (a : AmendmentApplication) : Prop :=
  a.byApplicationNotice = true ∧ a.particularsOfAmendment = true ∧ a.grounds = true ∧
    a.statesValidityContention = true ∧
    doneOn a.servedOnAll (withinDaysAfter cal 7 a.filed) ∧
    (a.electronicReasonablyPossible = true → a.comptrollerServedElectronically = true)

/-- r 63.10(6): an opposition notice (with grounds) must be filed and served
within 14 days of the first appearance of the advertisement. -/
abbrev oppositionInTime (cal : Calendar) (advertised d : Date) : Prop :=
  withinDaysAfter cal 14 advertised d

/-- r 63.10(7): the applicant must apply for directions within 28 days of
the first appearance of the advertisement. -/
abbrev directionsInTime (cal : Calendar) (advertised d : Date) : Prop :=
  withinDaysAfter cal 28 advertised d

/-- r 63.10(8): unless the court otherwise orders, the applicant must serve
any order on the application on the Comptroller within 7 days.

Modelling choice: the 7 days run from the date of the order. -/
abbrev orderServedInTime (cal : Calendar) (orderMade d : Date) : Prop :=
  withinDaysAfter cal 7 orderMade d

/-- The opposition window closes 14 days before the applicant's last day for
seeking directions: every timely opposition is on a day on which the applicant
could still apply for directions. -/
theorem opposition_before_directions (cal : Calendar) (adv d : Date)
    (h : oppositionInTime cal adv d) : directionsInTime cal adv d := by
  unfold oppositionInTime at h
  unfold directionsInTime
  rw [withinDaysAfter_long cal (by decide)] at h
  rw [withinDaysAfter_long cal (by decide)]
  omega

/-! ## r 63.11: the Comptroller declines to deal with a question -/

/-- r 63.11(1): the Comptroller's decisions that trigger the rule. -/
inductive Trigger
  /-- (a) declines a question under s 8(7), 12(2), 37(8) or 61(5) of the 1977 Act. -/
  | declinesQuestion
  /-- (b) declines an application under s 40(5). -/
  | declinesApplication40_5
  /-- (c) certifies under s 72(7)(b) that the court should decide revocation. -/
  | certifies72_7b
  deriving DecidableEq, Repr

/-- A reference the Comptroller has declined (r 63.11(1)). -/
structure Reference where
  trigger : Trigger
  /-- The day the person received notification of the Comptroller's decision. -/
  notified : Date
  /-- When (if ever) a claim was started for the court's determination. -/
  claimStarted : Option Date
  /-- r 63.11(4): the last day as extended by the Comptroller or the court,
  if extended (the application may be made even after the period expired). -/
  extendedTo : Option Date
  deriving DecidableEq, Repr

/-- r 63.11(2), (4): the last day for starting the claim: 14 days after
notification (a period of more than 5 days, so every day counts), or any later day
to which it has been extended. -/
def Reference.lastDay (r : Reference) : Date :=
  match r.extendedTo with
  | some e => later (r.notified + 14) e
  | none => r.notified + 14

/-- The claim was started in time (r 63.11(2), as extended under (4)). -/
abbrev Reference.startedInTime (r : Reference) : Prop :=
  doneOn r.claimStarted (fun d => r.notified.num ≤ d.num ∧ d.num ≤ r.lastDay.num)

/-- r 63.11(3): on day `t` the person is deemed to have abandoned the reference
or application: the period has expired and no claim was started in time. -/
abbrev Reference.deemedAbandonedOn (r : Reference) (t : Date) : Prop :=
  r.lastDay.num < t.num ∧ ¬ r.startedInTime

/-- Without an extension the last day is exactly the last day "within 14 days"
of notification under r 2.8. -/
theorem lastDay_unextended (cal : Calendar) (r : Reference) (h : r.extendedTo = none) (d : Date) :
    withinDaysAfter cal 14 r.notified d ↔ r.notified.num ≤ d.num ∧ d.num ≤ r.lastDay.num := by
  rw [withinDaysAfter_long cal (by decide)]
  simp [Reference.lastDay, h]

/-- **A person who starts the claim within 14 days of notification is never
deemed to have abandoned the reference**, extension or no extension. -/
theorem started_in_time_never_abandoned (cal : Calendar) (r : Reference) (d : Date)
    (hs : r.claimStarted = some d) (hd : withinDaysAfter cal 14 r.notified d) (t : Date) :
    ¬ r.deemedAbandonedOn t := by
  rintro ⟨-, hn⟩
  apply hn
  refine ⟨d, hs, ?_⟩
  rw [withinDaysAfter_long cal (by decide)] at hd
  refine ⟨hd.1, ?_⟩
  unfold Reference.lastDay
  cases r.extendedTo with
  | none => simp; omega
  | some e => have := le_later_left (r.notified + 14) e; simp at this ⊢; omega

/-- r 63.11(4): an extension granted after the 14 days have expired still
saves a claim started by the extended day. -/
theorem late_extension_saves (r : Reference) (e d : Date) (he : r.extendedTo = some e)
    (hs : r.claimStarted = some d) (h1 : r.notified.num ≤ d.num) (h2 : d.num ≤ e.num) (t : Date) :
    ¬ r.deemedAbandonedOn t := by
  rintro ⟨-, hn⟩
  apply hn
  refine ⟨d, hs, h1, ?_⟩
  have := le_later_right (r.notified + 14) e
  simp [Reference.lastDay, he]; omega

/-- Without an extension, a person who has not started a claim is deemed to
have abandoned on the 15th day after notification. -/
example : (⟨.declinesQuestion, Date.ofYMD 2026 3 2, none, none⟩ : Reference).deemedAbandonedOn
    (Date.ofYMD 2026 3 17) := by decide

/-- Notified 2 March 2026, with the claim started on 16 March 2026: the claim
is in time. -/
example : (⟨.certifies72_7b, Date.ofYMD 2026 3 2, some (Date.ofYMD 2026 3 16), none⟩ :
    Reference).startedInTime := by
  decide

/-! ## r 63.12: employee's application for compensation -/

/-- The history of a patent relevant to r 63.12. -/
structure PatentHistory where
  /-- (2): the date of grant. -/
  granted : Date
  /-- The day the patent ceased to have effect, if it has. -/
  ceased : Option Date
  /-- (3): it ceased through failure to pay renewal fees. -/
  ceasedForNonRenewal : Bool
  /-- (3)(a): the renewal fee and any additional fee were paid under s 25(4). -/
  feePaidUnderS25_4 : Bool
  /-- (3)(b): restoration was ordered under s 28. -/
  restorationOrdered : Bool
  /-- (4): the date the Comptroller refused restoration under s 28, if so. -/
  restorationRefused : Option Date
  deriving DecidableEq, Repr

/-- r 63.12(2)–(4): the last day of the prescribed period, or `none` if the
period has not yet begun to run out (the patent is in effect, or treated as
continuously in effect under (3)).

* (2): 1 year after the patent ceased to have effect;
* (3): where the fee is paid late under s 25(4) or restoration is ordered
  under s 28, the period continues as if the patent had remained in effect;
* (4): where restoration is refused, the later of 1 year after cesser and
  6 months after the refusal.

Modelling choice: "1 year" and "6 months" are calendar periods
(`Date.addMonths`, corresponding-date rule); the period ends on that day. -/
def PatentHistory.periodEnd (h : PatentHistory) : Option Date :=
  match h.ceased with
  | none => none
  | some c =>
    if h.ceasedForNonRenewal && (h.feePaidUnderS25_4 || h.restorationOrdered) then none
    else match h.restorationRefused with
      | some r => some (later (c.addMonths 12) (r.addMonths 6))
      | none => some (c.addMonths 12)

/-- r 63.12(1): an application made on day `d` is within the prescribed
period: on or after grant and not after the period's end. -/
abbrev PatentHistory.applicationInTime (h : PatentHistory) (d : Date) : Prop :=
  h.granted.num ≤ d.num ∧ (h.periodEnd.all fun e => decide (d.num ≤ e.num)) = true

/-- **r 63.12(4) never shortens the period**: where restoration is refused
the period ends no earlier than 1 year after cesser. -/
theorem refusal_never_shortens (h : PatentHistory) (c r e : Date) (hc : h.ceased = some c)
    (hr : h.restorationRefused = some r) (he : h.periodEnd = some e) :
    (c.addMonths 12).num ≤ e.num := by
  unfold PatentHistory.periodEnd at he
  rw [hc] at he
  simp only at he
  split at he
  · cases he
  · rw [hr] at he; cases he; exact le_later_left _ _

/-- r 63.12(4): and no earlier than 6 months after the refusal. -/
theorem refusal_six_months (h : PatentHistory) (c r e : Date) (hc : h.ceased = some c)
    (hr : h.restorationRefused = some r) (he : h.periodEnd = some e) :
    (r.addMonths 6).num ≤ e.num := by
  unfold PatentHistory.periodEnd at he
  rw [hc] at he
  simp only at he
  split at he
  · cases he
  · rw [hr] at he; cases he; exact le_later_right _ _

/-- A patent granted 1 June 2015 lapses for non-payment on 1 June 2025;
restoration is refused on 1 May 2026. The period ends on the later of
1 June 2026 and 1 November 2026: an application on 30 October 2026 is in
time, one on 2 November 2026 is not. -/
example :
    let h : PatentHistory := ⟨Date.ofYMD 2015 6 1, some (Date.ofYMD 2025 6 1), true, false, false,
      some (Date.ofYMD 2026 5 1)⟩
    h.periodEnd = some (Date.ofYMD 2026 11 1) ∧ h.applicationInTime (Date.ofYMD 2026 10 30) ∧
      ¬ h.applicationInTime (Date.ofYMD 2026 11 2) := by decide

/-- The same patent, but the fee is paid late under s 25(4): the period has
not ended. -/
example :
    (⟨Date.ofYMD 2015 6 1, some (Date.ofYMD 2025 6 1), true, true, false, none⟩ :
      PatentHistory).applicationInTime (Date.ofYMD 2030 1 1) := by
  decide

/-! ## rr 63.14–63.15: service; participation by the Comptroller -/

/-- r 63.14(2): service of a claim form on the registered proprietor at the
address for service given in the register at the UK Patent Office. -/
structure RegisterAddressService where
  right : Right
  /-- The document is a claim form. -/
  isClaimForm : Bool
  /-- It is served on the party who registered the right, at the register's
  address for service for that right. -/
  onRegistrantAtRegisterAddress : Bool
  addressInUK : Bool
  /-- (2)(b): the conditions of r 6.33(1) or (2) for service out without
  permission are met. -/
  r6_33Met : Bool
  deriving DecidableEq, Repr

/-- r 63.14(2): this method of service is permitted ((a) UK address;
(b) otherwise, in accordance with r 6.33(1) or (2)). Otherwise Part 6
governs (r 63.14(1)). -/
abbrev RegisterAddressService.permitted (s : RegisterAddressService) : Prop :=
  s.isClaimForm = true ∧ s.right.ukipoRegistered = true ∧ s.onRegistrantAtRegisterAddress = true ∧
    (s.addressInUK = true ∨ s.r6_33Met = true)

/-- r 63.14(3): documents to be served on the Comptroller or registrar. -/
inductive ComptrollerDoc
  /-- (a) the claim form, counterclaim or application notice. -/
  | originatingDocument
  /-- (b) any other statement of case where relevant (including amended ones). -/
  | otherStatementsOfCase
  /-- (c) any accompanying documents. -/
  | accompanyingDocuments
  deriving DecidableEq, Repr

/-- r 63.14(3): what must be served on the Comptroller or registrar, given
whether the remedy sought would, if granted, affect an entry in any UK Patent
Office register. -/
def docsForComptroller (affectsRegister : Bool) : List ComptrollerDoc :=
  if affectsRegister then [.originatingDocument, .otherStatementsOfCase, .accompanyingDocuments]
  else []

/-- r 63.15: the Comptroller's position once the r 63.14(3) documents are served. -/
structure ComptrollerPosition where
  docsServed : Bool
  /-- The court has ordered the Comptroller to serve a statement of case. -/
  orderedToServeStatement : Bool
  deriving DecidableEq, Repr

/-- r 63.15(a): the Comptroller may take part. -/
abbrev ComptrollerPosition.mayTakePart (p : ComptrollerPosition) : Prop := p.docsServed = true

/-- r 63.15(b): the Comptroller need not serve a defence or other statement
of case unless the court orders otherwise. -/
abbrev ComptrollerPosition.mustServeStatement (p : ComptrollerPosition) : Prop :=
  p.orderedToServeStatement = true

/-- A revocation counterclaim (which would affect the register) must be
served on the Comptroller with everything listed in r 63.14(3). -/
theorem revocation_served_on_comptroller (d : ComptrollerDoc) : d ∈ docsForComptroller true := by
  cases d <;> decide

/-! ## r 63.16: appeals from the Comptroller or registrar -/

/-- r 63.16(2): appeals about patents and registered designs go to the
Patents Court; all others to a General IP List of the Business and Property
Division (Part 52 applying, r 63.16(1)). -/
def appealVenue (r : Right) : Venue :=
  match r with
  | .patent | .registeredDesign => .patentsCourt
  | _ => .generalIPList

/-- r 63.16(3): a document Part 52 requires to be served must also be served
on the Comptroller or registrar. -/
def alsoServeOnComptroller (part52RequiresService : Bool) : Bool := part52RequiresService

example : appealVenue .registeredTradeMark = .generalIPList ∧
    appealVenue .registeredDesign = .patentsCourt := by decide

end Part63
end CPR
