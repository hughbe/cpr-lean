import CPR.Part49.Main
import CPR.Part02.Time
import CPR.Part52.Appeal

/-!
# Practice Direction 49H: Enforcement of consumer protection law

Supplements CPR Part 49 (the page itself has no "supplements" line; it is
listed under Part 49 on the rules index).

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part49/practice-direction-49h-enforcement-of-consumer-protection-law>,
page "Updated: Monday, 2 March 2026", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026). The
rules index gives 6 April 2025 as the date the practice direction comes into
force (`Part49.SpecialistPD.statedCommencement`).

| Para      | Subject                                                     | Status |
|-----------|-------------------------------------------------------------|--------|
| 1.1–1.2   | Definitions; scope                                          | formalised (`Proceeding`) |
| 1.3–1.4   | Starting proceedings: Form N244, or Part 7 or Part 8        | formalised (`startingProcess`) |
| 1.5       | Headings of documents                                       | formalised (`heading`) |
| 2.1–2.2   | King's Bench Division; Masters and District Judges          | formalised |
| 3.1–3.3   | Interim remedies: Part 25, without r 25.3(2)                | formalised (`part25RuleApplies`) |
| 3.4–3.6   | CMA applications without a claim; evidence                  | formalised (`CMAEvidence`) |
| 4.1–4.2   | Appeals: King's Bench Division; Part 52 and PD 52D          | formalised |
| 4.3–4.6   | Appellant's notice: no permission; time under the Acts; contents | formalised (`AppellantsNotice`) |
| 4.7–4.9   | Respondent's notice: 21 days; 7 days to serve; contents     | formalised (`respondentsNoticeInTime`) |
| 4.10–4.13 | Transcripts, stay, powers and hearing: rules disapplied     | formalised (`powerAvailable`, `stayRuleApplies`) |
| 4.14–4.16 | Case management and admission of evidence                   | structural (factors as fields) |

Counts: 10 formalised, 0 partial, 1 structural, 0 omitted.

## Source check

The rules the practice direction cites (rr 25.2(2), (4), 25.3(2), 25.8(2),
52.3, 52.12(1)–(2), 52.13, 52.14, 52.16, 52.20(2)(a)–(d) and 52.21(1)–(3))
are read from `CPR/Part25/Main.lean` and `CPR/Part52/*.lean`, which follow
legislation.gov.uk to 14 December 2026, and say what the practice direction
takes them to say. Points in the text:

* [QA pd49h-para3-2] Paras 3.2 and 3.4 speak of "an online interface order"
  alongside interim enforcement orders, and para 3.2 cites s 162 of the 2024
  Act. Section 162 is "Interim online interface orders"; a final online
  interface order is made under s 161. Paras 2.2 and 3.1 say "interim online
  interface order" (`OrderKind`).
* [QA pd49h-para4-11] Para 4.11 disapplies r 52.16 for "appeals to which
  section 202(8) of the 2024 Act and paragraph 16D(7) of Schedule 5 to the
  2015 Act apply". An appeal is brought under one of those Acts, so no
  appeal is one to which both provisions apply; read literally, r 52.16
  applies to every appeal (`stayRuleApplies`, `stay_rule_never_disapplied`).
* [QA pd49h-para4-5] Para 4.5 prints "the Kings Bench Division", with no
  apostrophe; paras 2.1 and 4.1 print "King’s Bench Division".
* [QA pd49h-para4-6-g] Para 4.6(g) prints "the disputed decision penalty or
  direction" with no comma after "decision"; para 4.9(d) has a comma before
  "was made"; para 4.9(e) reads "annexed to appellant’s notice", without
  "the" (`AppellantsNotice`, `RespondentsNotice`).
* [QA pd49h-para4-9-terms] Para 4.6(g) calls the appellant's notice "the
  notice of appeal", and paras 4.9(c) and (d) call the respondent's notice
  "the response". The rest of Section 4 and Part 52 say "appellant’s notice"
  and "respondent’s notice".
* [QA pd49h-para4-12-note] The note to para 4.12 says the appeal court's
  powers are set out in s 202(4) of the 2024 Act. Section 202(4) gives power
  to quash, confirm or vary the notice; s 202(5) adds a power to remit a
  matter to the CMA, except on an appeal relating to a final false
  information enforcement notice (`powerAvailable`).

Time: under r 2.8(1)(b) the rules on computing time apply to the periods in
this practice direction. The 21 days of para 4.8(a) and the 7 days of
para 4.8(b) are over 5 days, so every day counts (r 2.8(4)).
-/

namespace CPR
namespace PD49H

open Date Part02 Calendar

/-- The practice direction in the Part 49 list (r 49.1). -/
def pd : Part49.SpecialistPD := .pd49H

/-! ## Para 1: scope, starting proceedings and headings -/

/-- Para 1.1: the two Acts. -/
inductive Act
  /-- "the 2024 Act": the Digital Markets, Competition and Consumers Act
  2024. -/
  | dmcca2024
  /-- "the 2015 Act": the Consumer Rights Act 2015. -/
  | cra2015
  deriving DecidableEq, Repr

def Act.name : Act → String
  | .dmcca2024 => "the Digital Markets, Competition and Consumers Act 2024"
  | .cra2015 => "the Consumer Rights Act 2015"

/-- Para 1.2: the proceedings to which the practice direction applies. -/
inductive Proceeding
  /-- 1.2(a): an application under Chapter 3 of Part 3 of the 2024 Act or
  para 16A of Sch 5 to the 2015 Act. -/
  | application (a : Act)
  /-- 1.2(b): an appeal under s 202 of the 2024 Act or para 16D of Sch 5 to
  the 2015 Act against a notice issued by the CMA. -/
  | appeal (a : Act)
  deriving DecidableEq, Repr

/-- Paras 1.3–1.4: the process by which proceedings are started. -/
inductive StartingProcess
  /-- 1.3: Form N244 under Parts 23 and 25. -/
  | formN244
  /-- 1.4: a Part 7 or Part 8 claim form, as appropriate. -/
  | claimForm
  deriving DecidableEq, Repr

/-- Para 1.3: the applications referred to in para 3.4 (CMA applications
without a claim) use Form N244; everything else is started by claim form. -/
def startingProcess (cmaWithoutClaim : Bool) : StartingProcess :=
  if cmaWithoutClaim then .formN244 else .claimForm

/-- Para 1.5: the heading of every document. -/
def heading (respondent : String) (a : Act) : String :=
  "In the matter of " ++ respondent ++ " and in the matter of " ++ a.name

/-- Paras 2.1 and 4.1: applications under para 1.2(a) to the High Court, and
appeals under para 1.2(b), are issued in the King's Bench Division. -/
def issuedInKBD (p : Proceeding) (inHighCourt : Bool) : Bool :=
  match p with
  | .application _ => inHighCourt
  | .appeal _ => true

/-! ## Paras 2.2 and 3: interim remedies -/

/-- The orders named in paras 2.2 and 3. -/
inductive OrderKind
  /-- s 159 of the 2024 Act. -/
  | interimEnforcement
  /-- s 162 of the 2024 Act. -/
  | interimOnlineInterface
  /-- s 161 of the 2024 Act: a final online interface order. -/
  | onlineInterface
  deriving DecidableEq, Repr

/-- The section of the 2024 Act under which each order is made. -/
def OrderKind.section : OrderKind → Nat
  | .interimEnforcement => 159
  | .interimOnlineInterface => 162
  | .onlineInterface => 161

/-- Paras 2.2, 3.1 and 3.4: the orders to which the interim provisions apply.

[QA pd49h-para3-2] Paras 3.2 and 3.4 say "an online interface order"; the
model reads them as the interim order under s 162, which para 3.2 cites and
paras 2.2 and 3.1 name. -/
def interimProvisionsApply : OrderKind → Bool
  | .onlineInterface => false
  | _ => true

/-- The order para 3.2 names, read with the section it cites, is the s 162
order and not the s 161 order. -/
theorem para3_2_section : OrderKind.interimOnlineInterface.section = 162
    ∧ OrderKind.onlineInterface.section ≠ 162 := by decide

/-- Para 2.2: a Master or District Judge may determine an application for an
interim order unless otherwise ordered. -/
def masterMayDetermine (k : OrderKind) (otherwiseOrdered : Bool) : Bool :=
  interimProvisionsApply k && !otherwiseOrdered

/-- Paras 3.3 and 3.5: the rules of Part 25 that do not apply. r 25.3(2) (no
remedy without notice without good reasons) never applies; for a CMA
application without a claim, rr 25.2(2) and (4) (remedies before a claim)
and r 25.8(2) (duties at a pre-claim hearing) also do not apply. -/
def part25RuleApplies (cmaWithoutClaim : Bool) (r : String) : Bool :=
  r != "25.3(2)" && !(cmaWithoutClaim && (r == "25.2(2)" || r == "25.2(4)" || r == "25.8(2)"))

example : part25RuleApplies false "25.2(2)" = true := by decide
example : part25RuleApplies true "25.2(2)" = false := by decide
example : part25RuleApplies false "25.3(2)" = false := by decide

/-- Para 3.6: the CMA's evidence on an application without a claim. -/
structure CMAEvidence where
  /-- (a) an indicative timetable by reference to its rules and guidance
  under ss 210 and 212. -/
  timetable : Bool
  /-- (b) the proposed return date on which the CMA reports progress. -/
  returnDate : Bool
  deriving DecidableEq, Repr

def CMAEvidence.complete (e : CMAEvidence) : Bool := e.timetable && e.returnDate

/-! ## Para 4: appeals -/

/-- Para 4.3: no permission to appeal is needed (r 52.3 does not apply). -/
def permissionNeeded : Bool := false

/-- Para 4.6: the documents filed with the appellant's notice (Form N161).

[QA pd49h-para4-6-g] [QA pd49h-para4-9-terms] Para 4.6(g) prints "annexed to
the notice of appeal" and "the disputed decision penalty or direction". -/
structure AppellantsNotice where
  facts : Bool
  /-- (b) details and a copy of the notice containing the decision, penalty or
  direction. -/
  decisionDetails : Bool
  /-- (c) a summary of the grounds under s 202(2)–(3) or para 16D(2)–(3). -/
  grounds : Bool
  /-- (d) the arguments, in pages of double-spaced A4. -/
  argumentPages : Nat
  /-- (e) a schedule of documents. -/
  schedule : Bool
  /-- (f) copies of documents relied on, with witness statements. -/
  documents : Bool
  /-- (g) a statement of new evidence not before the decision-maker. -/
  newEvidenceStatement : Bool
  /-- Para 4.5: the fee is paid. -/
  feePaid : Bool
  deriving DecidableEq, Repr

/-- Para 4.6(d): the arguments take no more than 20 pages. -/
def maxArgumentPages : Nat := 20

def AppellantsNotice.complete (a : AppellantsNotice) : Bool :=
  a.facts && a.decisionDetails && a.grounds && decide (a.argumentPages ≤ maxArgumentPages)
    && a.schedule && a.documents && a.newEvidenceStatement && a.feePaid

/-- Arguments of 21 pages exceed the limit, whatever else is filed. -/
theorem over_twenty_pages (a : AppellantsNotice) (h : a.argumentPages = 21) :
    a.complete = false := by
  simp [AppellantsNotice.complete, maxArgumentPages, h]

/-- Para 4.8(a): the respondent's notice filed on `filed` is within 21 days of
service of the appellant's notice on `served`, unless the court orders
otherwise. Para 4.7 displaces the 14 days of r 52.13. -/
abbrev respondentsNoticeInTime (cal : Calendar) (served filed : Date) : Prop :=
  withinDaysAfter cal 21 served filed

/-- The last day under para 4.8(a), using the Part 52 helper. -/
def respondentsNoticeLastDay (cal : Calendar) (served : Date) : Date :=
  Part52.lastDayAfter cal 21 served

theorem respondentsNoticeLastDay_eq (cal : Calendar) (served : Date) :
    respondentsNoticeLastDay cal served = served + 21 :=
  Part52.lastDayAfter_long cal (by decide) served

/-- Para 4.8(b): the respondent's notice is served not later than 7 days after
it is filed. -/
abbrev respondentsNoticeServedInTime (cal : Calendar) (filed served : Date) : Prop :=
  withinDaysAfter cal 7 filed served

/-- Para 4.9: the documents filed with the respondent's notice.

[QA pd49h-para4-9-terms] Paras 4.9(c) and (d) refer to documents "annexed to
the response". -/
structure RespondentsNotice where
  arguments : Bool
  objectionsToEvidence : Bool
  schedule : Bool
  newEvidenceStatement : Bool
  /-- (e) as far as practicable. -/
  documents : Bool
  deriving DecidableEq, Repr

def RespondentsNotice.complete (r : RespondentsNotice) : Bool :=
  r.arguments && r.objectionsToEvidence && r.schedule && r.newEvidenceStatement && r.documents

/-- Para 4.12: the powers in r 52.20(2)(a) to (d) do not apply; the note
says the appeal court's powers are in s 202(4) or para 16D(4). Of the listed
Part 52 powers, the costs power in r 52.20(2)(e) remains, and the jury powers
in r 52.20(3) are not engaged.

[QA pd49h-para4-12-note] Section 202(5) of the 2024 Act gives a further
power, to remit a matter to the CMA, which the note does not mention. -/
def powerAvailable : Part52.AppealPower → Bool
  | .costsOrder => true
  | _ => false

theorem no_set_aside_power : powerAvailable .affirmSetAsideOrVary = false := rfl

/-- Para 4.11: whether r 52.16 (stay) applies to an appeal, as the paragraph
is printed. It disapplies the rule for appeals to which s 202(8) of the
2024 Act "and" para 16D(7) of Sch 5 to the 2015 Act apply.

[QA pd49h-para4-11] An appeal is brought under one Act, so `s202_8` and
`para16D_7` cannot both be true of it. -/
def stayRuleApplies (s202_8 para16D_7 : Bool) : Bool := !(s202_8 && para16D_7)

/-- The provision a particular appeal comes under. -/
def stayProvisionsFor (a : Act) (statutoryStayApplies : Bool) : Bool × Bool :=
  match a with
  | .dmcca2024 => (statutoryStayApplies, false)
  | .cra2015 => (false, statutoryStayApplies)

/-- Read as printed, para 4.11 never disapplies r 52.16. -/
theorem stay_rule_never_disapplied (a : Act) (b : Bool) :
    stayRuleApplies (stayProvisionsFor a b).1 (stayProvisionsFor a b).2 = true := by
  cases a <;> cases b <;> rfl

/-- Para 4.11 read with "or": r 52.16 is disapplied where either provision
applies. -/
def stayRuleAppliesOr (s202_8 para16D_7 : Bool) : Bool := !(s202_8 || para16D_7)

example : stayRuleAppliesOr (stayProvisionsFor .dmcca2024 true).1
    (stayProvisionsFor .dmcca2024 true).2 = false := rfl

/-- Para 4.15: the factors on admitting or excluding evidence, with justice
and proportionality as the test. -/
structure EvidenceFactors where
  /-- (a) the statutory provision and the standard of review. -/
  provisionAndStandard : Bool
  /-- (b) prejudice to a party. -/
  prejudice : Bool
  /-- (c) whether the evidence is necessary. -/
  necessity : Bool
  /-- Para 4.16: for evidence not available to the respondent before the
  decision, why it was not made available. -/
  reasonNotAvailable : Bool
  deriving DecidableEq, Repr

/-- Paras 4.15–4.16: the factors the appeal court must have regard to. -/
def EvidenceFactors.considered (newToRespondent : Bool) (f : EvidenceFactors) : Bool :=
  f.provisionAndStandard && f.prejudice && f.necessity && (!newToRespondent || f.reasonNotAvailable)

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- Where an appellant's notice is served on Friday 17 December 2027, the
respondent's notice is due by Friday 7 January 2028. Christmas Day and the
bank holidays count, because the period is over 5 days. -/
example : respondentsNoticeLastDay ew (ymd 2027 12 17) = ymd 2028 1 7 := by decide
example : respondentsNoticeInTime ew (ymd 2027 12 17) (ymd 2028 1 7) := by decide
example : ¬ respondentsNoticeInTime ew (ymd 2027 12 17) (ymd 2028 1 8) := by decide
example : (ymd 2027 12 17).weekday = .friday ∧ (ymd 2028 1 7).weekday = .friday := by decide

/-- A respondent's notice filed on Friday 7 January 2028 must be served by
Friday 14 January 2028. -/
example : respondentsNoticeServedInTime ew (ymd 2028 1 7) (ymd 2028 1 14) := by decide
example : ¬ respondentsNoticeServedInTime ew (ymd 2028 1 7) (ymd 2028 1 15) := by decide

end PD49H
end CPR
