import CPR.Part07.Rest
import CPR.Part06.OtherDocuments

/-!
# Practice Direction 7C: Money Claim Online

Supplements CPR Part 7 (r 7.12, electronic issue of claims).

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part07/pd_part07e>,
page "Updated: Sunday, 1 October 2023", as served on 18 December 2026. The
page's heading is "PRACTICE DIRECTION 7C – MONEY CLAIM ONLINE", and the
number in the heading is used here; the URL ends "pd_part07e", and the URL
ending "pd_part07c" serves Practice Direction 7B. Practice directions are not
published on legislation.gov.uk, so the justice.gov.uk page is the only
published text. The rules it refers to are read from legislation.gov.uk
(SI 1998/3132, up to date to 14 Dec 2026).

| Para       | Subject                                                  | Status |
|------------|----------------------------------------------------------|--------|
| 1.1–1.4    | The scheme; steps that may be taken online; the Centre   | formalised |
| 2          | Security                                                 | structural |
| 3.1–3.3    | Fees; remission                                          | formalised |
| 4          | Claims that may be started using Money Claim Online      | formalised (linked to r 6.23(2)) |
| 5.1–5.6    | Starting a claim; particulars; date the claim is brought | formalised |
| 5.7        | Deemed service on the fifth day after issue              | formalised (compared with r 6.14) |
| 6.1–6.4    | Particulars served separately; certificate of service; filing after transfer | formalised (linked to r 7.4) |
| 7.1–7.2    | Online response; filing after 4 p.m.                     | formalised |
| 8          | Fee on a counterclaim                                    | structural |
| 9.1–9.3    | Statement of truth                                       | structural |
| 10         | Signature by entering a name                             | formalised |
| 11.1–11.3  | Requests for judgment and warrants; 9 a.m. rule          | formalised |
| 12.1–12.3  | Transfer of the claim                                    | formalised |
| 12A.1–12A.2 | Enforcement                                             | structural |
| 13.1–13.2  | Viewing the case record                                  | structural |

Counts: 10 formalised, 0 partial, 5 structural, 0 omitted.

## Source check

The rules cited (rr 6.2(b), 7.4(1)(b), 13.4, 14.2, 21.1(2), 26.3(3)–(7),
32.14; Parts 10, 12, 15, 22, 71–73) are current on legislation.gov.uk to
14 December 2026, except as below. The practice directions cited (PD 16
para 7.3; PD 22 paras 2.1 and 3; PD 70A paras 9.1 and 11.1) are read from
their justice.gov.uk pages. The note in r 6.23(2) refers to
"paragraph 4(3A) and (6) of Practice Direction 7C", which are the address
conditions in para 4 (`Eligibility`). Points in the text:

* [QA pd07c-para3-3] Para 3.3 requires a claimant seeking fee remission to
  file the claim form "at the County Court Money Claims Centre". Para 1.4
  and the rest of the practice direction name the Civil National Business
  Centre, which has replaced it (r 7.4(4), as amended by S.I. 2023/788).
* [QA pd07c-para12-1] Para 12.1(2) and (3) refer to rr 14.12 and 26.2. Part
  14 was substituted from 1 October 2023 by S.I. 2023/788 and has no r 14.12;
  re-determination of the rate of payment by a judge is now r 14.6(5)–(6).
  The substituted Part 26 has r 26.2 for automatic transfer in the High
  Court; transfer of County Court money claims is r 26.3, which para 12.3
  already cites.
* [QA pd07c-para12a-1] Para 12A.1 reads "(b) a third party debt order under
  Par (c) a charging order under Part 73;". Words are missing after "Par"
  ("Part 72;"), and (c) is run into (b).
* [QA pd07c-para12a-1-pd70] Para 12A.1 requires the three applications to
  be issued "in accordance with paragraphs 9.1 and 11.1 of section 2 of
  Practice Direction 70". The practice direction is headed "PRACTICE
  DIRECTION 70A – ENFORCEMENT OF JUDGMENTS AND ORDERS" and its second part
  is "SECTION II". Para 9.1 of PD 70A applies to an application "to which
  rule 71.2(2)(b)(ii) or 72.3(1)(b)(ii) applies" and stands under the
  heading "Applications under Parts 71 and 72"; it does not mention the
  charging order applications of para 12A.1(c).
* [QA pd07c-para7-1] Paras 7.1, 11.1 and 11.2 give the address
  "www.hmcourts-service.gov.uk/onlineservices/mcol", on the website of HM
  Courts Service. That body was replaced by HM Courts and Tribunals Service
  on 1 April 2011; paras 1.2, 3.2, 5.1 and 5.6 refer to the "HM Courts and
  Tribunals Service website". PD 7B para 5.2A gives
  "www.moneyclaim.gov.uk/web/mcol/welcome" for the same online forms.
* [QA pd07c-url] The practice direction is served at a URL ending
  "pd_part07e"; the URL ending "pd_part07c" serves Practice Direction 7B.
-/

namespace CPR
namespace PD07C

open Date Calendar Part02 Part06 Part07

/-! ## Paras 1.2–1.4: what may be done online -/

/-- Paras 1.2–1.3: the steps that may be taken using Money Claim Online. -/
inductive OnlineStep
  /-- 1.2(1): request the issue of a claim form. -/
  | requestIssue
  /-- 1.2(2)(a)(i): request judgment in default. -/
  | defaultJudgment
  /-- 1.2(2)(a)(ii): request judgment on admission of the whole amount. -/
  | judgmentOnAdmission
  /-- 1.2(2)(a)(iii): request the issue of a warrant of control. -/
  | warrantOfControl
  /-- 1.3(1)(a): file an acknowledgment of service. -/
  | acknowledgment
  /-- 1.3(1)(b): file a part admission. -/
  | partAdmission
  /-- 1.3(1)(c): file a defence. -/
  | defence
  /-- 1.3(1)(d): file a counterclaim, together with a defence. -/
  | counterclaim
  /-- 1.2(2)(b), 1.3(2): view the electronic record. -/
  | viewRecord
  deriving DecidableEq, Repr

/-- Para 1.3(1)(d): a counterclaim may be filed online only together with a
defence. -/
def counterclaimOnlineAllowed (filedWithDefence : Bool) : Bool := filedWithDefence

/-- Para 1.4: the address for filing anything not filed electronically. -/
def cnbcAddress : String :=
  "Civil National Business Centre, St Katharine's House, 21-27 St Katharine's Street, " ++
  "Northampton, NN1 2LH, DX 702885 Northampton 7"

/-! ## Para 3: fees -/

/-- Para 3.1: methods of paying a fee electronically. -/
inductive Payment
  | creditCard
  | debitCard
  /-- 3.1(3): any other method HM Courts and Tribunals Service permits. -/
  | otherPermitted
  deriving DecidableEq, Repr

/-- Paras 3.2–3.3: a step may be taken online only on payment of the
prescribed fee; a claimant seeking remission must not use Money Claim
Online. -/
def mayTakeStepOnline (feePaid seekingRemission : Bool) : Bool :=
  feePaid && !seekingRemission

/-- Para 3.3: where the claimant seeking remission files the claim form.

[QA pd07c-para3-3] The text says the County Court Money Claims Centre; the
Centre is now the Civil National Business Centre. -/
def remissionFilingPlace : String := "County Court Money Claims Centre"

/-! ## Para 4: claims that may be started online -/

/-- Para 4: the facts that decide whether Money Claim Online may be used. -/
structure Eligibility where
  /-- (1) the only remedy claimed is a specified amount of money. -/
  onlySpecifiedSum : Bool
  /-- (1)(a) the amount, in pence, excluding interest and costs. -/
  amount : Nat
  /-- (1)(b) in sterling. -/
  sterling : Bool
  /-- (2) the Part 7 procedure is used. -/
  part7 : Bool
  /-- (3)(a) the claimant is a child or protected party (r 21.1(2)). -/
  claimantChildOrProtected : Bool
  /-- (3)(b) the claimant is in receipt of legal aid. -/
  claimantLegallyAided : Bool
  /-- (3A) the claimant's address for service is within the United Kingdom. -/
  claimantAddressUK : Bool
  /-- (4) the number of defendants. -/
  defendants : Nat
  /-- (4)(b) with two defendants, the claim is for a single amount against
  each. -/
  singleAmountEach : Bool
  /-- (5)(a) the defendant is the Crown. -/
  defendantCrown : Bool
  /-- (5)(b) the defendant is known to be a child or protected party. -/
  defendantKnownChildOrProtected : Bool
  /-- (6) the defendant's address for service is within England and Wales. -/
  defendantAddressEW : Bool
  deriving DecidableEq, Repr

/-- Para 4: the claim may be started using Money Claim Online. -/
def Eligibility.eligible (e : Eligibility) : Bool :=
  e.onlySpecifiedSum && decide (e.amount < 100000 * 100) && e.sterling && e.part7
    && !e.claimantChildOrProtected && !e.claimantLegallyAided && e.claimantAddressUK
    && (e.defendants == 1 || (e.defendants == 2 && e.singleAmountEach))
    && !e.defendantCrown && !e.defendantKnownChildOrProtected && e.defendantAddressEW

/-- A simple eligible claim for `amount` pence. -/
def simpleClaim (amount : Nat) : Eligibility :=
  ⟨true, amount, true, true, false, false, true, 1, false, false, false, true⟩

/-- Para 4(1)(a) requires "less than £100,000", so a claim of exactly
£100,000 cannot be started online; one of £99,999.99 can. -/
example : (simpleClaim (100000 * 100)).eligible = false ∧
    (simpleClaim (100000 * 100 - 1)).eligible = true := by decide

/-- Para 4(4): a claim against three defendants is never eligible. -/
theorem three_defendants (e : Eligibility) (h : e.defendants = 3) : e.eligible = false := by
  simp [Eligibility.eligible, h]

/-- Para 4(6): the defendant's address for service must be in England and
Wales; one in Scotland is not enough, although it is within the United
Kingdom (contrast para 4(3A) for the claimant). -/
theorem defendant_in_scotland (e : Eligibility) (h : e.defendantAddressEW = false) :
    e.eligible = false := by
  simp [Eligibility.eligible, h]

/-! ## Para 5: starting a claim -/

/-- Para 5.2: how the detailed particulars of claim are given. -/
inductive ParticularsRoute
  /-- 5.2(1): in the online claim form, with this many characters (including
  spaces). -/
  | inForm (characters : Nat)
  /-- 5.2(2): served and filed separately under para 6; the form states that
  particulars will follow and gives a brief summary. -/
  | separately (statesWillFollow briefSummary : Bool)
  deriving DecidableEq, Repr

/-- Para 5.2: the particulars are given by one of the two routes in para 5.2,
and the conditions of that route are met. -/
def ParticularsRoute.ok : ParticularsRoute → Bool
  | .inForm n => decide (n ≤ 1080)
  | .separately w s => w && s

example : (ParticularsRoute.inForm 1080).ok = true ∧ (ParticularsRoute.inForm 1081).ok = false := by
  decide

/-- Para 5.2A: the PD 16 para 7.3 requirement to attach the contract
documents applies only where the particulars are served separately. -/
def contractDocumentsRequired : ParticularsRoute → Bool
  | .inForm _ => false
  | .separately _ _ => true

/-- Para 5.4: the claim is "brought" for the Limitation Act 1980 on the day
the online claim form is received by the court's computer system, once the
court issues the claim form. -/
def broughtOn (receivedBySystem : Date) (issued : Option Date) : Option Date :=
  issued.map (fun _ => receivedBySystem)

/-- Para 5.3: the automatic acknowledgment of receipt is not notice of issue,
and without issue the claim is not brought. -/
theorem not_brought_without_issue (r : Date) : broughtOn r none = none := rfl

/-- Para 5.7: the claim form is deemed served on the fifth day after issue,
whether or not that day is a business day. -/
def deemedServed (issued : Date) : Date := issued + 5

/-- Under para 5.7 the deemed date of service is always 5 days after issue,
whatever the calendar. -/
theorem deemedServed_num (i : Date) : (deemedServed i).num = i.num + 5 := rfl

/-- Para 5.7 against r 6.14 (second business day after the step, the step
here being issue and posting by the court): a claim issued on Monday
4 January 2027 is deemed served on Saturday 9 January under para 5.7, but
would be on Wednesday 6 January under r 6.14. -/
example : deemedServed (ofYMD 2027 1 4) = ofYMD 2027 1 9 ∧
    (ofYMD 2027 1 9).weekday = .saturday ∧
    deemedServiceClaimForm Calendar.englandWales (ofYMD 2027 1 4) = some (ofYMD 2027 1 6) := by
  decide

/-- A claim issued on Wednesday 22 December 2027 is deemed served on Monday
27 December, a bank holiday, under para 5.7; r 6.14 would give Friday
24 December. -/
example : deemedServed (ofYMD 2027 12 22) = ofYMD 2027 12 27 ∧
    deemedServiceClaimForm Calendar.englandWales (ofYMD 2027 12 22) = some (ofYMD 2027 12 24) := by
  decide

/-! ## Para 6: particulars served separately -/

/-- Para 6.1: the claimant's steps where particulars are served separately. -/
structure SeparateParticulars where
  /-- Deemed date of service of the claim form (para 5.7). -/
  claimFormServed : Date
  /-- 6.1(1): the day the particulars were served (r 7.4(1)(b)). -/
  particularsServed : Date
  /-- 6.1(2): the day form N215 was filed at the Centre, if it was. -/
  certificateFiled : Option Date
  deriving DecidableEq, Repr

/-- Para 6.1: the particulars are served within 14 days after service of the
claim form (r 7.4(1)(b)) and the certificate of service on form N215 is filed
within 14 days of service of the particulars. -/
abbrev SeparateParticulars.complies (cal : Calendar) (s : SeparateParticulars) : Prop :=
  withinDaysAfter cal 14 s.claimFormServed s.particularsServed ∧
    ∃ d, s.certificateFiled = some d ∧ withinDaysAfter cal 14 s.particularsServed d

/-- Para 6.1 with r 2.8: the last day for both steps is 14 calendar days
after the previous one. -/
theorem complies_iff (cal : Calendar) (s : SeparateParticulars) :
    s.complies cal ↔
      (s.claimFormServed.num ≤ s.particularsServed.num ∧
        s.particularsServed.num ≤ s.claimFormServed.num + 14) ∧
      ∃ d, s.certificateFiled = some d ∧
        s.particularsServed.num ≤ d.num ∧ d.num ≤ s.particularsServed.num + 14 := by
  simp only [SeparateParticulars.complies, withinDaysAfter_long cal (by decide : 5 < 14)]

/-- Para 6.3: after transfer under para 12.1 or 12.2, the claimant files the
particulars at the receiving court within 7 days of service of the notice of
transfer. -/
abbrev particularsFiledAfterTransfer (cal : Calendar) (noticeServed filed : Date) : Prop :=
  withinDaysAfter cal 7 noticeServed filed

/-- Para 6.4 and r 7.4(4): while the claim stays at the Centre, the claimant
need file no particulars; the r 7.4(3) duty does not arise. -/
theorem no_filing_at_centre (cal : Calendar) (p : ParticularsFiling) (h1 : p.atCentre = true)
    (h2 : p.transferred = false) : p.complies cal :=
  centre_claim_no_copy cal p h1 h2

/-! ## Para 7: online response -/

/-- Para 7.2(3): 4 p.m., in minutes after midnight. -/
def fourPm : Nat := 16 * 60

/-- Para 7.2(2)–(3): the day an online form is treated as filed, given the
moment the court receives it and the days the court office is open. A form
received after 4 p.m., or on a day the office is closed, is filed on the
next day the office is open.

Modelling choice: para 7.2(3) speaks only of forms received after 4 p.m. A
form received on a day the court office is closed is treated as filed on
the next day it is open, as under r 2.8(5) and para 11.3. -/
def filedOn (isOpen : Date → Bool) (t : Instant) : Option Date :=
  if isOpen t.date && decide (t.minute ≤ fourPm) then some t.date
  else findAfter isOpen t.date 0 defaultFuel

/-- The court office is open on business days. -/
def officeOpen (d : Date) : Bool := Calendar.englandWales.isBusinessDay d

/-- A defence sent at 4.01 p.m. on Friday 15 January 2027 is filed on Monday
18 January; one sent at 4 p.m. is filed that Friday. -/
example : filedOn officeOpen (Instant.at (ofYMD 2027 1 15) 16 1) = some (ofYMD 2027 1 18) ∧
    filedOn officeOpen (Instant.at (ofYMD 2027 1 15) 16 0) = some (ofYMD 2027 1 15) := by
  decide

/-- Para 7.2(3): a form received after 4 p.m. is never filed on the day it is
received. -/
theorem after_four_not_same_day (isOpen : Date → Bool) (t : Instant) (d : Date)
    (hlate : fourPm < t.minute) (h : filedOn isOpen t = some d) : t.date.num < d.num := by
  unfold filedOn at h
  have : (isOpen t.date && decide (t.minute ≤ fourPm)) = false := by
    simp; intro; omega
  simp only [this, Bool.false_eq_true, ite_false] at h
  have := findAfter_ge _ _ _ _ _ h; omega

/-! ## Para 10: signature -/

/-- Para 10: a requirement that a document be signed by a person is met by
that person entering their name on an online form. -/
def signatureMet (onlineForm nameEntered handSigned : Bool) : Bool :=
  if onlineForm then nameEntered else handSigned

/-! ## Para 11: requests for judgment and warrants -/

/-- Para 11.3: 9 a.m., in minutes after midnight. -/
def nineAm : Nat := 9 * 60

/-- Para 11.3: a request for judgment or a warrant is treated as filed on the
day the court receives it, if before 9 a.m. on a working day (a day the court
is open); otherwise on the next working day. -/
def requestFiledOn (isOpen : Date → Bool) (t : Instant) : Option Date :=
  if isOpen t.date && decide (t.minute < nineAm) then some t.date
  else findAfter isOpen t.date 0 defaultFuel

/-- A request sent at 8.59 a.m. on Monday 18 January 2027 is filed that day;
one sent at 9 a.m. is filed on Tuesday 19 January. -/
example : requestFiledOn officeOpen (Instant.at (ofYMD 2027 1 18) 8 59) = some (ofYMD 2027 1 18) ∧
    requestFiledOn officeOpen (Instant.at (ofYMD 2027 1 18) 9 0) = some (ofYMD 2027 1 19) := by
  decide

/-- Para 11.2: a warrant of control may be requested online after judgment
entered on a para 11.1 request, where no permission is needed. -/
def warrantOnline (judgmentUnder11_1 noPermissionNeeded feePaid : Bool) : Bool :=
  judgmentUnder11_1 && noPermissionNeeded && feePaid

/-! ## Para 12: transfer -/

/-- Para 12.1: the events that lead to the claim being sent from the
Centre. -/
inductive TransferEvent
  /-- 12.1(1): the defendant applies to set aside or vary judgment (r 13.4). -/
  | setAside
  /-- 12.1(2): a hearing for a judge to determine the time and rate of
  payment ("rule 14.12"; now r 14.6(5)–(6)). -/
  | rateOfPaymentHearing
  /-- 12.1(3): a defence is filed to all or part of the claim ("rule 26.2";
  now r 26.3). -/
  | defence
  /-- 12.1(4): an application that cannot be dealt with without a hearing. -/
  | applicationNeedingHearing
  deriving DecidableEq, Repr

/-- Where the claim is sent. -/
inductive Destination
  /-- 12.1: the defendant's home court. -/
  | defendantHomeCourt
  /-- 12.2: the County Court hearing centre serving the claimant's address
  for service stated on the claim form. -/
  | claimantAddressCentre
  /-- 12.3: under r 26.3(3)–(7), where a defence is filed and directions
  questionnaires have been filed. -/
  | underR26_3
  deriving DecidableEq, Repr

/-- Paras 12.1–12.3: where the claim is sent on event `e`.

Modelling choice: para 12.3 is read as governing where a defence has been
filed and the parties have filed directions questionnaires; paras 12.1–12.2
govern the other cases. [QA pd07c-para12-1] The rule numbers in para
12.1(2)–(3) are read as the current rr 14.6(5)–(6) and 26.3. -/
def destination (defendantIndividual dqsFiled : Bool) (e : TransferEvent) : Destination :=
  if e == .defence && dqsFiled then .underR26_3
  else if defendantIndividual then .defendantHomeCourt
  else .claimantAddressCentre

/-- Para 12.2: a claim against a company that applies to set aside judgment
goes to the centre serving the claimant's address. -/
theorem company_to_claimant_centre (d : Bool) :
    destination false d .setAside = .claimantAddressCentre := by
  cases d <;> rfl

/-- Para 8: the counterclaim fee is paid to the court to which the claim is
transferred under para 12.1 or 12.2 (structural). -/
def counterclaimFeeTo (d : Destination) : Destination := d

end PD07C
end CPR
