import CPR.Part08.Main
import CPR.Part23.Main
import CPR.Part40.Main
import CPR.Part02.Time

/-!
# Practice Direction – Application for a Warrant under the Enterprise Act 2002

The practice direction has no number and supplements no single CPR Part. It
modifies the Part 8 procedure (r 8.1(6) allows a practice direction to
disapply or modify the rules of Part 8) and disapplies rr 5.4(2), 5.4B and
5.4C for applications by the Competition and Markets Authority (CMA) for a
warrant under s 194 of the Enterprise Act 2002.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/appforwarrant_comp_act2002>,
page "Updated: Monday, 30 January 2017", as served on 18 December 2026. The
URL says "comp_act2002", but the page heading and the practice direction
concern the Enterprise Act 2002. Practice directions are not published on
legislation.gov.uk, so the justice.gov.uk page is the only published text.
The rules it refers to are read from legislation.gov.uk (SI 1998/3132, up to
date to 14 Dec 2026), and the Act from legislation.gov.uk.

| Para    | Subject                                                     | Status |
|---------|-------------------------------------------------------------|--------|
| 1.1     | Definitions                                                 | structural (the defined terms are used in the field names and docstrings) |
| 2.1–2.3 | Part 8 claim to a BPD judge at the Rolls Building, without notice; rules disapplied | formalised (linked to r 8.2A and r 8.1) |
| 3.1–3.4 | Confidentiality of court documents; permission to inspect  | formalised (3.4 linked to r 23.7(1)) |
| 4.1     | Contents of the claim form                                  | formalised |
| 4.2–4.4 | Affidavit evidence and its contents; written authorisation  | formalised |
| 4.5–4.6 | Documents filed with the claim form                         | formalised |
| 5       | Listing as "An application by [D]"                          | structural |
| 6.1–6.2 | Hearing in private; no warrant without the undertaking      | formalised |
| 7.1–7.3 | Contents of the warrant; r 40.2; documents provided         | formalised (7.2 linked to `Part40.FormOfOrder`; 7.3, what the court provides to the CMA, has no declaration) |
| 8.1–8.5 | Execution of the warrant                                    | formalised (8.3, compliance with any order for service, has no declaration) |
| 9.1–9.4 | Application to vary or discharge                            | formalised |
| 10      | Expiry one month after issue                                | formalised |
| 11      | Section 59 of the Criminal Justice and Police Act 2001      | structural |
| Annex   | Form of Notice of powers and rights                         | partial (the two-hour delay and its conditions; the rest is information for occupiers) |

Counts: 10 formalised, 1 partial, 3 structural, 0 omitted.

## Source check

Section 194 of the Enterprise Act 2002 is read on legislation.gov.uk to
14 December 2026. Under s 194(1) and (1A) the CMA may apply to the High Court
or the Competition Appeal Tribunal; the practice direction governs
applications to the High Court (s 194(4A)(a): "in accordance with rules of
court"). Section 194(2) authorises the named officer and other officers
authorised in writing by the CMA, and s 194(4) persons specified in the
warrant, which matches paras 4.3(6)–(9) and 4.4. The Act sets no period for
which a warrant remains in force; para 10 sets one month. The rules cited
(rr 5.4(2), 5.4B, 5.4C, 8.3–8.8, 23.7(1), 40.2) exist. Points in the text:

* [QA pdenterpriseactwarrant-para2-3] Para 2.3 disapplies "Rules 8.1(3)".
  Since r 8.1 was substituted on 1 October 2022 (S.I. 2022/783), r 8.1(3)
  says that in the County Court a Part 8 claim may be made at any hearing
  centre, and the power to order a claim to continue as if Part 8 had not
  been used is r 8.1(4). The disapplication no longer covers that power
  (`Part8Rule.disapplied`, `continuation_power_not_disapplied`).
* [QA pdenterpriseactwarrant-slips] Para 4.3(10) reads "the CMApursuant",
  without a space. The first paragraph of the Notice reads "references to an
  officer or officers of the CMA’ shall be taken", with a closing quotation
  mark that has no opening one.
* Para 9.4 says that an application to vary or discharge "should be made to
  the judge who issued the warrant"; the annexed Notice tells the occupier
  that the application "must be made to the judge who issued the Warrant".
  `Challenge.rightJudge` follows para 9.4 and is not a condition of
  `Challenge.proper`.

Periods: the 3 days of r 23.7(1)(b), noted under para 3.4, are a period of 5
days or less, so r 2.8(4) applies. The one month of para 10 is a calendar
month (r 2.10, `Date.addMonths`).
-/

namespace CPR
namespace PDEnterpriseActWarrant

open Date Part02 Calendar

/-! ## Para 2: the application -/

/-- Para 2.3: the Part 8 provisions named in para 2.3, and the power of
r 8.1(4) that it does not name. -/
inductive Part8Rule
  /-- r 8.1(3): County Court hearing centres. -/
  | r8_1_3
  /-- r 8.1(4): the court may order the claim to continue as if the claimant
  had not used the Part 8 procedure. -/
  | r8_1_4
  /-- r 8.3: acknowledgment of service. -/
  | r8_3
  /-- r 8.4: consequence of not filing an acknowledgment of service. -/
  | r8_4
  /-- r 8.5(2)–(6): service of evidence, the defendant's evidence and the
  claimant's evidence in reply. -/
  | r8_5_2to6
  /-- r 8.6(1): no reliance on evidence not served under r 8.5 without
  permission. -/
  | r8_6_1
  /-- r 8.7: counterclaims and other additional claims. -/
  | r8_7
  /-- r 8.8: defendant objecting to use of the Part 8 procedure. -/
  | r8_8
  /-- Any other rule of Part 8. -/
  | other
  deriving DecidableEq, Repr

/-- Para 2.3: the rules that do not apply to an application for a warrant
(r 8.1(6) allows a practice direction to disapply them).

[QA pdenterpriseactwarrant-para2-3] The list is read as printed. It names
r 8.1(3), which since 1 October 2022 is the County Court hearing-centre
provision, and does not name r 8.1(4). -/
def Part8Rule.disapplied : Part8Rule → Bool
  | .r8_1_4 => false
  | .other => false
  | _ => true

/-- [QA pdenterpriseactwarrant-para2-3] As printed, para 2.3 does not disapply
the r 8.1(4) power to order the application to continue as an ordinary
claim. -/
theorem continuation_power_not_disapplied : Part8Rule.disapplied .r8_1_4 = false := rfl

/-- Para 2.3 disapplies the whole acknowledgment and evidence timetable of
Part 8. -/
theorem acknowledgment_disapplied :
    Part8Rule.disapplied .r8_3 = true ∧ Part8Rule.disapplied .r8_4 = true ∧
      Part8Rule.disapplied .r8_5_2to6 = true := ⟨rfl, rfl, rfl⟩

/-- Para 2.3 with r 8.2A: the practice direction allows the claim form to be
issued without naming a defendant and requires no prior permission. -/
def unnamedIssue : Part08.UnnamedDefendantIssue where
  pdAllows := true
  permissionRequired := false
  noticeWithCopyClaimForm := false
  permissionGiven := false

/-- r 8.2A is satisfied: the claim form may be issued without naming a
defendant and without an application for permission. -/
theorem may_issue_unnamed : unnamedIssue.mayIssue := ⟨rfl, fun h => nomatch h⟩

/-- Paras 2.1–2.2: the judge to whom the application is made. -/
inductive Judge
  /-- A High Court judge of the Business and Property Division at the Rolls
  Building. -/
  | bpdRollsBuilding
  /-- Any other High Court judge. -/
  | otherHighCourt
  /-- Anyone else. -/
  | other
  deriving DecidableEq, Repr

/-- Paras 2.1–2.2: the application is made to the right judge. -/
def Judge.correct : Judge → Bool
  | .bpdRollsBuilding => true
  | _ => false

/-! ## Para 3: confidentiality -/

/-- Paras 3.2–3.3: rr 5.4(2), 5.4B and 5.4C do not apply, and the court
records relating to the application are available for inspection or copying,
by anyone and at any time, only with the permission of a High Court judge. -/
def recordsAvailable (highCourtJudgePermits : Bool) : Bool := highCourtJudgePermits

/-- Para 3.1: the court serves a claim form, warrant or other document only
in accordance with an order of the judge hearing the application. -/
def courtServes (judgeOrders : Bool) : Bool := judgeOrders

/-- Para 3.4: an application for permission under para 3.3 is made on notice
to the CMA under Part 23, so the notice must be served at least 3 days before
the court deals with it (r 23.7(1)(b)). -/
abbrev permissionNoticeInTime (cal : Calendar) (hearing served : Date) : Prop :=
  Part23.servedInTime cal none hearing served

theorem permissionNotice_three_days (cal : Calendar) (hearing served : Date) :
    permissionNoticeInTime cal hearing served ↔ atLeastDaysBefore cal 3 hearing served :=
  Iff.rfl

/-! ## Para 4: claim form, evidence and documents -/

/-- Para 4.1: the claim form. -/
structure ClaimForm where
  /-- (1) the CMA is applying for a warrant under s 194. -/
  statesS194 : Bool
  /-- (2) the address or other identification of the premises. -/
  premises : Bool
  /-- (3) the anticipated date or dates of execution. -/
  executionDates : Bool
  deriving DecidableEq, Repr

def ClaimForm.complete (c : ClaimForm) : Bool := c.statesS194 && c.premises && c.executionDates

/-- Para 4.3: the affidavit evidence. Items (8)–(10) are needed only where the
intention they describe exists. -/
structure Evidence where
  /-- The evidence is by affidavit and is filed with the claim form (para 4.2). -/
  affidavitFiled : Bool
  /-- All matters relied on and all material facts (para 4.3, opening words). -/
  fullAndFrank : Bool
  /-- (1) the subject matter (the suspected s 188 offence) and the purpose of
  the investigation. -/
  subjectMatter : Bool
  /-- (2) who is suspected. -/
  suspects : Bool
  /-- (3) the grounds and the facts relied on. -/
  grounds : Bool
  /-- (4) the premises and their possible occupiers. -/
  premises : Bool
  /-- (5) the connection between the premises and the suspects. -/
  connection : Bool
  /-- (6) name and position of the intended named officer. -/
  namedOfficer : Bool
  /-- (7) name and position of the officers to accompany the named officer. -/
  officers : Bool
  /-- (8) the named officer is to be a person authorised under s 195(1) who is
  not an officer. -/
  namedOfficerNotOfficer : Bool
  /-- (8) that person's name, job title and the reason. -/
  namedOfficerDetails : Bool
  /-- (9) the warrant is to authorise other persons under s 194(4). -/
  accompanyingPersons : Bool
  /-- (9) their names, job titles and the reason. -/
  accompanyingDetails : Bool
  /-- (10) competent persons who are not officers are to be authorised under
  s 195(1). -/
  authorisedPersons : Bool
  /-- (10) their names, job titles and the reason. -/
  authorisedDetails : Bool
  /-- Para 4.4: the CMA's written authorisation naming everyone in (6)–(10) is
  exhibited. -/
  authorisationExhibited : Bool
  deriving DecidableEq, Repr

/-- Paras 4.2–4.4 are met. -/
def Evidence.complete (e : Evidence) : Bool :=
  e.affidavitFiled && e.fullAndFrank && e.subjectMatter && e.suspects && e.grounds
    && e.premises && e.connection && e.namedOfficer && e.officers
    && (!e.namedOfficerNotOfficer || e.namedOfficerDetails)
    && (!e.accompanyingPersons || e.accompanyingDetails)
    && (!e.authorisedPersons || e.authorisedDetails)
    && e.authorisationExhibited

/-- Without the written authorisation exhibited, the evidence never complies
(para 4.4). -/
theorem needs_authorisation (e : Evidence) (h : e.authorisationExhibited = false) :
    e.complete = false := by
  simp [Evidence.complete, h]

/-- Para 4.5: documents filed with the claim form. -/
structure Filed where
  /-- (1) a draft of the warrant. -/
  draftWarrant : Bool
  /-- (2) the Notice to be produced and served with it. -/
  notice : Bool
  /-- (3) the named officer's written undertaking required by para 6.2. -/
  undertaking : Bool
  /-- Para 4.6: the draft warrant and Notice are also supplied electronically
  ("if possible"; not a condition). -/
  electronic : Bool
  deriving DecidableEq, Repr

def Filed.complete (f : Filed) : Bool := f.draftWarrant && f.notice && f.undertaking

/-! ## Para 6: hearing -/

/-- Para 6.1: the application is heard in private unless the judge directs
otherwise. -/
def heardInPrivate (judgeDirectsOtherwise : Bool) : Bool := !judgeDirectsOtherwise

/-- Para 6.2: the court may issue a warrant only if a written undertaking,
signed by the named officer, to comply with para 8.1 has been filed. -/
abbrev mayIssue (undertakingFiledAndSigned : Bool) : Prop := undertakingFiledAndSigned = true

theorem no_undertaking_no_warrant : ¬ mayIssue false := by decide

/-! ## Para 7: the warrant -/

/-- Para 7.1: the contents of the warrant. -/
structure Warrant where
  /-- (1) the premises. -/
  premises : Bool
  /-- (2)(a) the named officer. -/
  namedOfficer : Bool
  /-- (2)(b) the other officers or persons who may accompany. -/
  companions : Bool
  /-- (3) the action authorised under s 194. -/
  actions : Bool
  /-- (4) the date of issue. -/
  issueDate : Bool
  /-- (5) a statement that the named officer has given the para 6.2
  undertaking. -/
  undertakingStated : Bool
  /-- Para 7.2: the r 40.2 features (name and title of the judge, date, seal). -/
  form : Part40.FormOfOrder
  deriving DecidableEq, Repr

/-- Paras 7.1–7.2 are met. -/
def Warrant.complies (w : Warrant) : Bool :=
  w.premises && w.namedOfficer && w.companions && w.actions && w.issueDate
    && w.undertakingStated && w.form.complies

/-- Para 7.2 with r 40.2(2)(b): an unsealed warrant never complies. -/
theorem unsealed_warrant (w : Warrant) (h : w.form.sealed = false) : w.complies = false := by
  simp [Warrant.complies, Part40.unsealed_never_complies w.form h]

/-! ## Para 8: execution -/

/-- Para 8.1: what the named officer does on arriving at occupied premises. -/
structure Arrival where
  /-- The premises are occupied. -/
  occupied : Bool
  /-- (1) the warrant and Notice are produced immediately on arrival, with an
  explanation of the authority for entry. -/
  produced : Bool
  /-- (2) a copy of the warrant and Notice is served personally as soon as
  possible. -/
  servedPersonally : Bool
  /-- The officer reasonably believes personal service would frustrate the
  search or endanger officers or others. -/
  serviceExcused : Bool
  /-- Para 8.2: where the occupier is absent, copies are left in a prominent
  place with the officer's name and the date and time of the search. -/
  leftProminently : Bool
  /-- Para 8.2: the officer reasonably believes recording the name might put
  them in danger. -/
  nameWithheld : Bool
  /-- Para 8.2: the name of the named officer is recorded. -/
  nameRecorded : Bool
  deriving DecidableEq, Repr

/-- Paras 8.1–8.2 are met.

Modelling choice: para 8.1 applies "if the premises are occupied" and para
8.2 "if the occupier is not present"; `occupied` is read as the occupier
being present. -/
def Arrival.complies (a : Arrival) : Bool :=
  if a.occupied then a.produced && (a.servedPersonally || a.serviceExcused)
  else a.leftProminently && (a.nameRecorded || a.nameWithheld)

/-- Para 8.4: the time of initial production and entry. -/
structure Entry where
  /-- The court has ordered otherwise. -/
  courtOrdered : Bool
  /-- (1) entry is at a reasonable hour. -/
  reasonableHour : Bool
  /-- (1) a reasonable hour might frustrate the purpose of the search. -/
  wouldFrustrate : Bool
  deriving DecidableEq, Repr

def Entry.lawfulTiming (e : Entry) : Bool :=
  e.courtOrdered || e.reasonableHour || e.wouldFrustrate

/-- Para 8.4(2): once in, the persons named may remain or re-enter while the
warrant is in force. -/
def mayRemainOrReenter (entered inForce : Bool) : Bool := entered && inForce

/-- Para 8.5: the steps before removing items. -/
structure Removal where
  /-- (1) a list of all items to be removed is made. -/
  listMade : Bool
  /-- (2) a copy is supplied to the occupier or person in charge. -/
  copySupplied : Bool
  /-- (3) that person has a reasonable opportunity to check it. -/
  chanceToCheck : Bool
  /-- The steps are impracticable. -/
  impracticable : Bool
  deriving DecidableEq, Repr

def Removal.mayRemove (r : Removal) : Bool :=
  r.impracticable || (r.listMade && r.copySupplied && r.chanceToCheck)

/-! ## Para 9: variation and discharge -/

/-- Para 9: an application to vary or discharge the warrant. -/
structure Challenge where
  /-- 9.1: the applicant is the occupier or person in charge of the premises. -/
  occupierOrInCharge : Bool
  /-- 9.2: the application seeks to stop the warrant being executed. -/
  toStopExecution : Bool
  /-- 9.2: the application is made immediately on service. -/
  immediately : Bool
  /-- 9.3: the applicant first informs the named officer. -/
  officerInformed : Bool
  /-- 9.4: made to the issuing judge, or if unavailable to another BPD judge at
  the Rolls Building ("should"). -/
  rightJudge : Bool
  deriving DecidableEq, Repr

/-- Paras 9.1–9.3 are met. -/
def Challenge.proper (c : Challenge) : Bool :=
  c.occupierOrInCharge && c.officerInformed && (!c.toStopExecution || c.immediately)

/-! ## Para 10: expiry -/

/-- Para 10: the warrant expires one month after the date of issue.

Modelling choice: "one month after the date on which it is issued" is the
corresponding date in the next month (r 2.10, `Date.addMonths`), and the
warrant is taken to expire at the start of that date, so it may be executed
up to and including the day before. That is the period para 14.4(6) of the
Civil Recovery practice direction states for a search and seizure warrant
("the period of one month beginning with the day on which it is issued").
On the other reading the warrant expires at the end of the corresponding
date and may be executed on that date too; the two readings differ by one
day. The Act sets no period of its own. -/
def expiry (issued : Date) : Date := issued.addMonths 1

/-- The warrant is in force on day `d`. -/
abbrev inForce (issued d : Date) : Prop := issued.num ≤ d.num ∧ d.num < (expiry issued).num

/-! ## Annex: the Notice -/

/-- The Notice: on an immediate application to stop execution, the named
officer delays starting or continuing the search for a reasonable period,
not exceeding two hours, if the occupier meets four conditions. -/
structure DelayConditions where
  /-- (1) permits officers and accompanying persons to enter and remain. -/
  permitsEntry : Bool
  /-- (2) keeps the named officer informed of the steps taken. -/
  keepsInformed : Bool
  /-- (3) gives contact details of the instructed solicitor, if any. -/
  givesSolicitor : Bool
  /-- (4) complies with any other conditions the named officer imposes. -/
  compliesWithConditions : Bool
  deriving DecidableEq, Repr

/-- The longest delay, in minutes, under the Notice. -/
def maxDelayMinutes : Nat := 120

/-- The Notice: the search is delayed by `minutes`, which is permitted only if
every condition is met and the delay is within two hours. -/
def delayAvailable (c : DelayConditions) (minutes : Nat) : Bool :=
  c.permitsEntry && c.keepsInformed && c.givesSolicitor && c.compliesWithConditions
    && decide (minutes ≤ maxDelayMinutes)

theorem no_delay_beyond_two_hours (c : DelayConditions) (m : Nat) (h : maxDelayMinutes < m) :
    delayAvailable c m = false := by
  simp [delayAvailable, Nat.not_le.mpr h]

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- A warrant issued on Friday 15 January 2027 expires on Monday 15 February
2027, so it is in force on 14 February but not on 15 February. -/
example : expiry (ymd 2027 1 15) = ymd 2027 2 15 := by decide
example : inForce (ymd 2027 1 15) (ymd 2027 2 14) := by decide
example : ¬ inForce (ymd 2027 1 15) (ymd 2027 2 15) := by decide

/-- A warrant issued on 31 January 2028 expires on 29 February 2028, the
last day of the next month. -/
example : expiry (ymd 2028 1 31) = ymd 2028 2 29 := by decide

/-- An application for permission to inspect the records, to be heard on
Monday 5 April 2027, must be served by Tuesday 30 March 2027: the weekend of
3–4 April does not count, so the 3 clear days are Wednesday 31 March,
Thursday 1 April and Friday 2 April. -/
example : Part02.lastDayBefore ew 3 (ymd 2027 4 5) = some (ymd 2027 3 30) := by decide
example : permissionNoticeInTime ew (ymd 2027 4 5) (ymd 2027 3 30) := by decide
example : ¬ permissionNoticeInTime ew (ymd 2027 4 5) (ymd 2027 3 31) := by decide

/-- For a hearing on Wednesday 31 March 2027, Good Friday (26 March), the
weekend and Easter Monday (29 March) do not count, so the 3 clear days are
Wednesday 24, Thursday 25 and Tuesday 30 March and the notice must be served
by Tuesday 23 March. -/
example : Part02.lastDayBefore ew 3 (ymd 2027 3 31) = some (ymd 2027 3 23) := by decide

end PDEnterpriseActWarrant
end CPR
