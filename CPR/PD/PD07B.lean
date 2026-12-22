import CPR.Part07.Rest
import CPR.Part06.Service

/-!
# Practice Direction 7B: Production Centre

Supplements CPR r 7.10.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part07/pd_part07c>,
page "Updated: Sunday, 1 October 2023", as served on 18 December 2026. The
page's heading is "PRACTICE DIRECTION 7B – PRODUCTION CENTRE", and the number
in the heading is used here; the URL ends "pd_part07c" [QA pd07b-url].
r 7.10(2) and (3) and the note in r 6.23(2) refer to this practice direction
as "Practice Direction 7B". Practice directions are not published on
legislation.gov.uk, so the justice.gov.uk page is the only published text.
The rules it refers to are read from legislation.gov.uk (SI 1998/3132, up to
date to 14 Dec 2026).

| Para      | Subject                                                       | Status |
|-----------|---------------------------------------------------------------|--------|
| 1.1–1.2   | Definitions; the Centre as part of the court office           | structural |
| 1.3       | Functions of the Centre; where proceedings are sent           | formalised |
| 1.4       | Data in place of documents; rules and PDs modified            | formalised |
| 2.1–2.3   | Claims the Centre will not issue (£100,000 limit; exclusions) | formalised (linked to `Part07.ProductionCentreUse`) |
| 3.1–3.5   | Centre users; national creditor code                          | formalised |
| 4.1–4.2   | The Code of Practice                                          | structural |
| 5.1       | The officer's powers to set aside judgments                   | formalised |
| 5.2       | Particulars of claim served separately: 14 and 7 days         | formalised |
| 5.2A–5.2D | Online response; 4 p.m. rule; fee remission; address          | formalised |
| 5.3       | Defence: 28-day notice to the Centre user; stay               | formalised |
| 5.4–5.5   | Transfer to the defendant's home court or claimant's centre   | formalised |
| 5.6       | Enforcement                                                   | partial (the sub-paragraph (1) list has no operative words) |

Counts: 9 formalised, 1 partial, 2 structural, 0 omitted.

## Source check

The rules cited (rr 6.4(3), 6.21(4), 7.4(1)(b), 13.4, 26.3(3)–(7), 26.6,
Parts 8, 10, 15, 21, 71, 72; PD 16 para 7.3; PD 22 paras 2.1 and 3) are
current on legislation.gov.uk to 14 December 2026, except as below. Points
in the text:

* [QA pd07b-para2-3-6] Para 2.3(6) excludes claims by "a legally assisted
  person within the meaning of the Legal Aid Act 1988". The definitions in
  s 2 of that Act, and almost all of the rest of it, were repealed on
  2 April 2001 by the Access to Justice Act 1999 (s 106, Sch 15 Pt I)
  (`Exclusion.legallyAssisted`).
* [QA pd07b-para5-2a] Para 5.2A(2) refers to "a part admission under rule
  14.5". Part 14 was substituted from 1 October 2023 (S.I. 2023/788);
  r 14.5 now lists the matters the court considers on an application to
  withdraw an admission, and admissions of part of a money claim are
  covered by r 14.2 (`OnlineResponse`).
* [QA pd07b-para5-6] Para 5.6(1) reads "An application for— (a) … (b) a
  third party debt order under Part 72." and stops. The words that say what
  must be done with the application are missing, and so is the charging
  order limb that PD 7C para 12A.1(c) has (`Enforcement`).
* [QA pd07b-contents] The contents table has no entries for the headings
  "Transfer of Claim" (paras 5.4–5.5) and "Enforcement" (para 5.6).
* [QA pd07b-url] The page is served at a URL ending "pd_part07c"; see also
  [QA pd07c-url] in `CPR/PD/PD07C.lean`.
-/

namespace CPR
namespace PD07B

open Date Calendar Part02 Part06 Part07

/-! ## Paras 2–3: who may use the Centre and which claims it issues -/

/-- Para 2.3(1)–(8): the kinds of claim the Centre will not issue. -/
inductive Exclusion
  /-- (1) more than two defendants. -/
  | moreThanTwoDefendants
  /-- (2) two defendants with a different sum claimed against each. -/
  | differentSums
  /-- (3) a claim against the Crown. -/
  | againstCrown
  /-- (4) an amount in a foreign currency. -/
  | foreignCurrency
  /-- (5) either party known to be a child or protected party (Part 21). -/
  | childOrProtectedParty
  /-- (6) the claimant is "a legally assisted person within the meaning of
  the Legal Aid Act 1988". [QA pd07b-para2-3-6] The definition no longer
  exists: s 2 of the 1988 Act was repealed on 2 April 2001. -/
  | legallyAssisted
  /-- (7) the claimant's address for service on the claim form is not in the
  United Kingdom. -/
  | claimantAddressOutsideUK
  /-- (7A) the defendant's address for service on the claim form is not in
  England and Wales. -/
  | defendantAddressOutsideEW
  /-- (8) a Part 8 claim. -/
  | part8
  deriving DecidableEq, Repr

/-- Paras 2.1–2.3: the facts about a claim that decide whether the Centre
issues it. Money is in pence. -/
structure ClaimFacts where
  /-- Para 2.1: the claim form is to be issued in the High Court. -/
  highCourt : Bool
  /-- Para 2.2: the claim is for a specified sum of money. -/
  specifiedSum : Bool
  /-- The amount claimed, in pence. -/
  amount : Nat
  /-- Para 2.3: the exclusions that apply. -/
  exclusions : List Exclusion
  deriving DecidableEq, Repr

/-- Para 2.2: £100,000, in pence. -/
def limit : Nat := 100000 * 100

/-- Paras 2.1–2.3: the Centre will issue the claim. -/
def ClaimFacts.issuable (c : ClaimFacts) : Bool :=
  !c.highCourt && c.specifiedSum && decide (c.amount < limit) && c.exclusions.isEmpty

/-- Para 2.2: a claim for exactly £100,000 is not issued; the sum must be
less. -/
theorem exactly_limit_not_issued (c : ClaimFacts) (h : c.amount = limit) :
    c.issuable = false := by
  simp [ClaimFacts.issuable, h]

/-- Para 2.3(3): the Centre never issues a claim against the Crown. -/
theorem crown_not_issued (c : ClaimFacts) (h : Exclusion.againstCrown ∈ c.exclusions) :
    c.issuable = false := by
  cases hx : c.exclusions with
  | nil => simp [hx] at h
  | cons _ _ => simp [ClaimFacts.issuable, hx]

/-- Para 3.1–3.3: a Centre user is a person whom the officer has permitted,
and whose permission has not been withdrawn. -/
structure User where
  permitted : Bool
  withdrawn : Bool
  deriving DecidableEq, Repr

def User.isCentreUser (u : User) : Bool := u.permitted && !u.withdrawn

/-- r 7.10(2) with paras 2 and 3: the facts that r 7.10(2) leaves to this
practice direction. -/
def toUse (u : User) (c : ClaimFacts) : ProductionCentreUse :=
  ⟨u.isCentreUser, c.issuable⟩

/-- r 7.10(2) and paras 2.1–3.3: the Centre may issue the claim exactly when
the claimant is a current Centre user and the claim is of a kind the Centre
issues. -/
theorem mayIssue_iff (u : User) (c : ClaimFacts) :
    (toUse u c).mayIssue ↔ u.isCentreUser = true ∧ c.issuable = true := Iff.rfl

/-! ## Para 1.3: functions of the Centre; where proceedings are sent -/

/-- Where the Centre sends proceedings. -/
inductive Destination
  /-- Para 1.3(2)(e)(i), 5.4: the defendant's home court. -/
  | defendantsHomeCourt
  /-- Para 1.3(2)(e)(ii), 5.5: the County Court hearing centre serving the
  claimant's address, or its legal representative's address. -/
  | claimantsCentre
  /-- Para 1.3(2)(e)(iii), (f)(i): as r 26.3(3)–(7) provide. -/
  | underR26_3
  /-- Para 1.3(2)(f)(ii): the Mediation Service (r 26.6). -/
  | mediationService
  deriving DecidableEq, Repr

/-- Para 1.3(2)(e): before directions questionnaires are filed, where
proceedings needing directions or a hearing before judgment are sent. A
counterclaim makes its receipt "the relevant time" for r 26.3 and the
proceedings go under r 26.3(3)–(4).

Modelling choice: sub-paragraphs (i), (ii) and (iii) are joined by "or" and
the text does not say which governs once a counterclaim has been received.
Sub-paragraph (iii) is taken first, because it names the receipt of the
counterclaim as the relevant time for r 26.3. -/
def sendBeforeDQ (defendantIsIndividual counterclaimReceived : Bool) : Destination :=
  if counterclaimReceived then .underR26_3
  else if defendantIsIndividual then .defendantsHomeCourt
  else .claimantsCentre

/-- Paras 5.4–5.5: where the claim is sent when the defendant applies to set
aside or vary judgment under r 13.4, or an application needs a hearing. -/
def sendOnEvent (defendantIsIndividual : Bool) : Destination :=
  if defendantIsIndividual then .defendantsHomeCourt else .claimantsCentre

/-- Before directions questionnaires, and absent a counterclaim, paras
1.3(2)(e)(i)–(ii) and 5.4–5.5 send proceedings to the same place. -/
theorem same_destination (i : Bool) : sendBeforeDQ i false = sendOnEvent i := by
  cases i <;> rfl

/-! ## Para 1.4: data and modifications of the Rules -/

/-- Para 1.4: the requirements that are modified for the Centre. -/
structure Modifications where
  /-- 1.4(1): a filing requirement is met by delivering the data in computer
  readable form under the Code of Practice. -/
  dataInPlaceOfDocument : Bool
  /-- 1.4(3): rr 6.4(3) and 6.21(4) (copies for the court to serve) do not
  apply to electronically produced documents. -/
  noCopiesForCourtService : Bool
  /-- 1.4(3A): PD 16 para 7.3 (documents attached to particulars of a
  contract claim) applies only where particulars are served separately. -/
  pd16Para7_3OnlyIfSeparate : Bool
  /-- 1.4(4)(a): statements of truth and signatures in electronic form, in
  the form in PD 22 para 2.1. -/
  electronicStatementOfTruth : Bool
  deriving DecidableEq, Repr

/-- Para 1.4(3A): whether PD 16 para 7.3 applies to a claim issued by the
Centre. -/
def pd16Para7_3Applies (particularsServedSeparately : Bool) : Bool := particularsServedSeparately

/-! ## Para 5.1: the officer's orders -/

/-- Para 5.1: the orders the officer may make in a claim that remains in the
Centre. -/
inductive OfficerOrder
  /-- (1) set aside a default judgment where the claim form is afterwards
  returned undelivered. -/
  | setAsideDefaultOnReturn
  /-- (2) set aside a judgment on the application of a Centre user. -/
  | setAsideOnUsersApplication
  deriving DecidableEq, Repr

/-- Para 5.1: the facts that give the officer power. -/
def OfficerOrder.available (remainsInCentre : Bool) : OfficerOrder → Bool → Bool
  | .setAsideDefaultOnReturn, returnedAfterJudgment => remainsInCentre && returnedAfterJudgment
  | .setAsideOnUsersApplication, userApplied => remainsInCentre && userApplied

/-! ## Para 5.2: particulars of claim served separately -/

/-- Para 5.2: the timetable where particulars are served separately. -/
structure SeparateParticulars where
  cal : Calendar
  /-- 5.2(1)(a)–(b): the claim form says particulars will follow and gives a
  brief summary. -/
  claimFormSaysFollow : Bool
  claimFormSummary : Bool
  /-- 5.2(2)(b): the day the particulars were served on the defendant. -/
  particularsServed : Date
  /-- 5.2(2)(b): the day the certificate of service (N215) was filed at the
  Centre. -/
  certificateFiled : Date

/-- Para 5.2(1)–(2): the claim form contents, and the certificate of service
filed within 14 days of service of the particulars. -/
abbrev SeparateParticulars.complies (s : SeparateParticulars) : Prop :=
  s.claimFormSaysFollow = true ∧ s.claimFormSummary = true
    ∧ withinDaysAfter s.cal 14 s.particularsServed s.certificateFiled

/-- Para 5.2(3): after the proceedings are sent under para 1.3(2)(e)(iii) or
(f), the particulars are filed at the receiving court within 7 days of
service of the notice that the proceedings have been sent. -/
abbrev particularsFiledInTime (cal : Calendar) (noticeServed filed : Date) : Prop :=
  withinDaysAfter cal 7 noticeServed filed

/-- Para 5.2(4): particulars need be filed at all only if the proceedings
are sent, or the court orders it. -/
def particularsMustBeFiled (sent ordered : Bool) : Bool := sent || ordered

/-- Para 5.2(3): 7 days is more than 5, so weekends count (r 2.8(4)). -/
theorem particularsFiledInTime_iff (cal : Calendar) (n f : Date) :
    particularsFiledInTime cal n f ↔ n.num ≤ f.num ∧ f.num ≤ n.num + 7 :=
  withinDaysAfter_long cal (by decide) n f

/-! ## Paras 5.2A–5.2D: online response -/

/-- Para 5.2A: the documents a defendant may file online. -/
inductive OnlineResponse
  /-- (1) acknowledgment of service (Part 10). -/
  | acknowledgment
  /-- (2) a part admission "under rule 14.5". [QA pd07b-para5-2a] Since
  1 October 2023 r 14.5 concerns applications to withdraw an admission;
  part admissions of a money claim are made under r 14.2. -/
  | partAdmission
  /-- (3) a defence (Part 15). -/
  | defence
  /-- (4) a counterclaim filed with a defence, subject to para 5.2C. -/
  | counterclaimWithDefence
  deriving DecidableEq, Repr

/-- Para 5.2C: a defendant who files a counterclaim and wishes to apply for
fee remission must not use the online form. -/
def mayFileOnline (r : OnlineResponse) (seeksRemission : Bool) : Bool :=
  match r with
  | .counterclaimWithDefence => !seeksRemission
  | _ => true

/-- Para 5.2B(3): 4 p.m., in minutes after midnight. -/
def fourPm : Nat := 16 * 60

/-- The Centre is open on business days. -/
def centreOpen (cal : Calendar) (d : Date) : Bool := cal.isBusinessDay d

/-- Para 5.2B(2)–(3): the day an online form is treated as filed. It is filed
when the Centre receives it; a form received after 4 p.m. is treated as
filed on the next day the Centre is open.

Modelling choice: para 5.2B(3) speaks only of forms received after 4 p.m.
A form received on a day the Centre is closed is treated as filed on the
next day it is open, as under r 2.8(5). -/
def filedOn (cal : Calendar) (received : Instant) : Option Date :=
  if centreOpen cal received.date && decide (received.minute ≤ fourPm) then some received.date
  else findAfter (centreOpen cal) received.date 0 defaultFuel

/-- Para 5.2B(3): a form received after 4 p.m. is never filed on the day it
is received. -/
theorem after_four_not_same_day (cal : Calendar) (t : Instant) (d : Date)
    (hlate : fourPm < t.minute) (h : filedOn cal t = some d) : t.date.num < d.num := by
  unfold filedOn at h
  have : (centreOpen cal t.date && decide (t.minute ≤ fourPm)) = false := by
    simp; intro; omega
  simp only [this, Bool.false_eq_true, ite_false] at h
  have := findAfter_ge _ _ _ _ _ h; omega

/-! ## Para 5.3: procedure on the filing of a defence -/

/-- Para 5.3: a County Court claim in which a defence (to all or part) has
been filed and no counterclaim. -/
structure DefenceNotice where
  cal : Calendar
  /-- 5.3(2): the day the Centre serves the notice on the Centre user. -/
  noticeServed : Date
  /-- 5.3(3): the day the Centre user notifies the Centre that the claim is
  to proceed, if ever. -/
  userNotified : Option Date

/-- Para 5.3(2)–(3): the Centre user's notice is in time if given within 28
days.

Modelling choice: the period is that "specified in the notice", which
para 5.3(2) requires to be 28 days; it is read as 28 days after service of
the notice (r 2.8). -/
abbrev DefenceNotice.inTime (n : DefenceNotice) : Prop :=
  ∃ d, n.userNotified = some d ∧ withinDaysAfter n.cal 28 n.noticeServed d

/-- Para 5.3(3): the claim is stayed if the Centre user does not notify the
Centre in time. -/
abbrev DefenceNotice.stayed (n : DefenceNotice) : Prop := ¬ n.inTime

/-- Para 5.3(4): the proceedings are not sent under para 1.3(2)(f) until the
Centre user has notified the Centre that the claim is to continue. -/
def maySendAfterDQ (userNotified : Bool) : Bool := userNotified

/-- A Centre user who never responds has the claim stayed. -/
theorem silence_stays (n : DefenceNotice) (h : n.userNotified = none) : n.stayed := by
  rintro ⟨d, hd, -⟩; simp [h] at hd

/-! ## Para 5.6: enforcement -/

/-- Para 5.6. [QA pd07b-para5-6] Sub-paragraph (1) lists applications for
an order to attend for questioning (Part 71) and for a third party debt
order (Part 72) but says nothing about them: the operative words, and the
charging order limb that PD 7C para 12A.1 has, are missing. Only (2), on
warrants of control, is modelled. -/
inductive Enforcement
  /-- (1)(a) an order to attend court for questioning (Part 71). -/
  | questioning
  /-- (1)(b) a third party debt order (Part 72). -/
  | thirdPartyDebtOrder
  /-- (2) a warrant of control to enforce a judgment or order made at the
  Centre. -/
  | warrantOfControl
  deriving DecidableEq, Repr

/-- Para 5.6(2): a request for a warrant of control is made to the Centre,
unless the proceedings have already been sent to a County Court hearing
centre. -/
def warrantRequestToCentre (alreadySent : Bool) : Bool := !alreadySent

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- A defence sent online at 4.01 p.m. on Friday 24 December 2027 is
treated as filed on Wednesday 29 December 2027: Christmas Day falls on a
Saturday, so Monday 27 and Tuesday 28 December are bank holidays. Sent at
4 p.m., it is filed that Friday. -/
example : filedOn ew (Instant.at (ymd 2027 12 24) 16 1) = some (ymd 2027 12 29) := by decide
example : filedOn ew (Instant.at (ymd 2027 12 24) 16 0) = some (ymd 2027 12 24) := by decide

/-- Particulars served separately on Friday 5 March 2027: the certificate of
service is due at the Centre by Friday 19 March 2027. -/
example : withinDaysAfter ew 14 (ymd 2027 3 5) (ymd 2027 3 19) := by decide
example : ¬ withinDaysAfter ew 14 (ymd 2027 3 5) (ymd 2027 3 20) := by decide

/-- A notice under para 5.3(2) served on Monday 1 February 2027: the Centre
user must say by Monday 1 March 2027 that the claim is to proceed. -/
example : DefenceNotice.inTime ⟨ew, ymd 2027 2 1, some (ymd 2027 3 1)⟩ := by decide
example : DefenceNotice.stayed ⟨ew, ymd 2027 2 1, some (ymd 2027 3 2)⟩ := by decide

/-- A claim for £99,999.99 by a Centre user against one defendant is
issued; a claim for £100,000 is not. -/
example : (toUse ⟨true, false⟩ ⟨false, true, 9999999, []⟩).mayIssue := by decide
example : ¬ (toUse ⟨true, false⟩ ⟨false, true, 10000000, []⟩).mayIssue := by decide

end PD07B
end CPR
