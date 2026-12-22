import CPR.Part07.ClaimForm
import CPR.Part06.Service
import CPR.Part02.Time

/-!
# Practice Direction 51R, Sections 4, 4A, 5, 9, 10, 12 and 13: starting a claim and responding to it

Supplements CPR Part 51 (a pilot under r 51.2). The source, the paragraph
table and the source check are in `CPR/PD/PD51R/Main.lean`. This file covers
starting an online claim, issue and service (paras 4.1–4.3), the Welsh
language (Section 4A), the defendant's online response (Section 5),
alternative responses on Form N9B (Section 9), responses on paper (Section
10), the stay after six months without a step (Section 12) and statements of
truth (Section 13). It type-checks on its own.

Times of day are counted in minutes after midnight (`Part06.Instant`). Paras
14.1(A2) and 14.1(1) decide the day on which a document received
electronically is treated as submitted. A document received before 4pm is
treated as submitted that day, and one received from 4pm to 11.59pm on the
next day the court office is open. Para 14.1(3) moves a time limit that ends
on a day the CTSC is closed to the next day the court office is open. Both
rules are restated here (`treatedSubmitted`, `rollForward`) so that the
response deadlines can be computed; `CPR/PD/PD51R/Court.lean` models Section
14 in full.

Points in the text recorded here:

* [QA pd51r-para5-1-4] Para 5.1(4) refers to an extension "agreed and
  recorded under subparagraph," with the sub-paragraph number missing
  (`responseDeadline`).
* [QA pd51r-para10-1-brackets] Para 10.1(1A) is followed by a stray ")" and
  para 10.1(9) ends with a stray closing quotation mark
  (`paperResponseInTime`).
-/

namespace CPR
namespace PD51R
namespace Response

open Date Part02 Calendar Part06

/-! ## Para 4.1: starting an online claim -/

/-- Para 4.1: what the claimant does to start an online claim. -/
structure Start where
  /-- (1)(a) the claim form is completed on the online claim form screens. -/
  completedOnline : Bool
  /-- (1)(b) the fee is paid, or -/
  feePaid : Bool
  /-- (1)(b) an application for Help with Fees has been made. -/
  helpWithFees : Bool
  /-- (1)(c) the completed form is submitted on the OCMC website. -/
  submitted : Bool
  /-- (2)(a) the form sets out every detail the claimant wants to rely on. -/
  detailsSetOut : Bool
  /-- (2)(b) the form lists the documents and evidence the claimant may rely
  on. -/
  documentsListed : Bool
  deriving DecidableEq, Repr

/-- Para 4.1: every requirement is met. -/
def Start.complete (s : Start) : Bool :=
  s.completedOnline && (s.feePaid || s.helpWithFees) && s.submitted && s.detailsSetOut
    && s.documentsListed

/-- Para 4.2: an amendment of the claim or response after submission needs
an application, which the court refers to a judge for directions (which may
send the claim out of the pilot). -/
def amendmentNeedsApplication (afterSubmission : Bool) : Bool := afterSubmission

/-! ## Paras 4.3 and 4A.2: issue -/

/-- The facts that decide when the court must issue the claim. -/
structure IssueFacts where
  /-- The claimant acts in person. -/
  inPerson : Bool
  /-- (1)(a), (1A) the claimant has applied for Help with Fees. -/
  helpWithFees : Bool
  /-- (1)(b), 4A.2 the claimant submitted the claim in Welsh. -/
  welsh : Bool
  /-- (1) the court has received the submitted claim form. -/
  received : Bool
  /-- (1) the issue fee is paid in full. -/
  feePaid : Bool
  /-- (1A) the fee has been remitted, or the part not remitted has been paid
  in full. -/
  remittedOrBalancePaid : Bool
  /-- 4A.2 the claim has been translated into English and the translation
  given to the claimant. -/
  translationProvided : Bool
  deriving DecidableEq, Repr

/-- Paras 4.3(1), (1A) and 4A.2: the court must issue the claim. The claim is
issued in English. -/
def IssueFacts.mustIssue (f : IssueFacts) : Bool :=
  f.received
    && (if f.inPerson && f.helpWithFees then f.remittedOrBalancePaid else f.feePaid)
    && (!(f.inPerson && f.welsh) || f.translationProvided)

/-- A claim submitted in Welsh is never issued before the claimant has the
English translation, however the fee is dealt with. -/
theorem welsh_waits_for_translation (f : IssueFacts) (h1 : f.inPerson = true)
    (h2 : f.welsh = true) (h3 : f.translationProvided = false) : f.mustIssue = false := by
  simp [IssueFacts.mustIssue, h1, h2, h3]

/-- How the court serves the claim form (paras 4.3(3)–(6)). -/
inductive ServiceMethod
  /-- (3)–(5): a paper version of the online claim form, posted to the
  defendant's postal address, with notice of the date of issue. -/
  | paperByPost
  /-- (6)(a): through the OCMC website. -/
  | website
  deriving DecidableEq, Repr

/-- Paras 4.3(3) and (6): the court serves by post where the claimant
believes the defendant will not be represented (para 2.1(3)(d)(i), (iii)) and
through the website where all parties are represented. -/
def serviceMethod (allRepresented : Bool) : ServiceMethod :=
  if allRepresented then .website else .paperByPost

/-- Para 4.3(6)(b): service through the OCMC website is service of the claim
form under r 7.5(1).

Modelling choice: para 4.3(6) does not say when the court serves. The court
is taken to serve on the day of issue, so the r 7.5(1) step is taken on that
day, within the four months the rule allows. -/
def websiteServiceDay (issued : Date) : Date := issued

/-- For a claim issued on Friday 18 December 2026 the r 7.5(1) step, taken by
the court on that day, is in time (the last day is 18 April 2027). -/
example : Part07.stepInTime (ofYMD 2026 12 18) (websiteServiceDay (ofYMD 2026 12 18)) ∧
    Part07.lastDayForStep (ofYMD 2026 12 18) = ofYMD 2027 4 18 := by decide

/-- Para 4.3(7): a pilot claim is brought, for the Limitation Act 1980 and
any other period of limitation, on the day it is issued. PD 7A para 6.1 (the
date the claim form was received at the court office) does not apply. -/
def broughtOn (issued _received : Date) : Date := issued

/-- The PD 7A para 6.1 rule that para 4.3(7) disapplies. -/
def broughtOnPD7A (_issued received : Date) : Date := received

/-- A claim form submitted on Monday 30 November 2026 and issued on Wednesday
2 December 2026 is brought on 2 December; under PD 7A para 6.1 it would be
brought on 30 November. -/
example : broughtOn (ofYMD 2026 12 2) (ofYMD 2026 11 30) = ofYMD 2026 12 2 ∧
    broughtOnPD7A (ofYMD 2026 12 2) (ofYMD 2026 11 30) = ofYMD 2026 11 30 := by decide

/-! ## Para 4A.3: screens completed in Welsh -/

/-- Para 4A.3(2): a period that runs from the submission or notification of
screens starts, for screens submitted in Welsh, on the day the court gives
the English translation to the party subject to the period. -/
def periodStart (welsh : Bool) (submitted translationGiven : Date) : Date :=
  if welsh then translationGiven else submitted

/-! ## Paras 14.1 and 14.1(3), restated for response deadlines -/

/-- 4pm, in minutes after midnight. -/
def fourPm : Nat := 16 * 60

/-- Paras 14.1(A2) and 14.1(1): the day on which a form received
electronically at instant `i` is treated as submitted, while the website or
email software works normally. -/
def treatedSubmitted (cal : Calendar) (i : Instant) : Option Date :=
  if i.minute < fourPm then some i.date else cal.nextBusinessDayAfter i.date

/-- Para 14.1(3): a time limit that ends on a day the CTSC is closed ends on
the next day the court office is open.

Modelling choice: the court office is taken to be closed on the days in PD 2A
para 3.2(a)–(e) other than the "further day over the Christmas period"
(that is, on the days that are not business days under r 6.2(b)). -/
def rollForward (cal : Calendar) (d : Date) : Option Date :=
  if cal.isBusinessDay d then some d else cal.nextBusinessDayAfter d

/-! ## Para 5.1: when and how to respond online -/

/-- Para 5.1(2), Table A: the nature of the response. -/
inductive Nature
  | defendWhole
  | defendPartAdmitPart
  | defenceAndCounterclaim
  | defenceAndNoticeOfAdditionalClaim
  | defenceAndAdditionalClaim
  | admission
  deriving DecidableEq, Repr

/-- Table A, second column: the form used. -/
inductive ResponseForm
  /-- The relevant defence response screens on the OCMC website. -/
  | defenceScreens
  /-- The relevant admission response screens on the OCMC website. -/
  | admissionScreens
  /-- Form N9B (Defence and Counterclaim (specified amount)). -/
  | n9b
  deriving DecidableEq, Repr

/-- Table A, third column: how the form is submitted. -/
inductive How
  | electronically
  | paperToOCMCPostalAddress
  deriving DecidableEq, Repr

/-- Para 5.1(2), Table A. -/
def tableA : Nature → ResponseForm × How
  | .defendWhole | .defendPartAdmitPart => (.defenceScreens, .electronically)
  | .admission => (.admissionScreens, .electronically)
  | .defenceAndCounterclaim | .defenceAndNoticeOfAdditionalClaim
  | .defenceAndAdditionalClaim => (.n9b, .paperToOCMCPostalAddress)

/-- Every response that includes a counterclaim or other additional claim
goes on paper, on Form N9B, and so is an "alternative response" (para
9.1(1)). -/
theorem additional_claims_on_paper (n : Nature)
    (h : n = .defenceAndCounterclaim ∨ n = .defenceAndNoticeOfAdditionalClaim ∨
      n = .defenceAndAdditionalClaim) : tableA n = (.n9b, .paperToOCMCPostalAddress) := by
  rcases h with h | h | h <;> subst h <;> rfl

/-- Para 5.1(3): an extension agreed by the parties. -/
structure Extension where
  /-- The number of days agreed in total (para 5.1(3): up to 28). -/
  days : Nat
  /-- When the defendant recorded it on the OCMC website. -/
  recorded : Instant
  deriving DecidableEq, Repr

/-- Para 5.1(1): the response is due by 4pm on the 28th day after issue. -/
def originalLastDay (issued : Date) : Date := issued + 28

/-- Para 5.1(3): an extension is effective if it is for no more than 28 days
in total and is recorded on the website before the original 28-day limit
expires (before 4pm on the 28th day). -/
def Extension.effective (issued : Date) (e : Extension) : Bool :=
  decide (e.days ≤ 28) &&
    (decide (e.recorded.date.num < (originalLastDay issued).num) ||
      (e.recorded.date == originalLastDay issued && decide (e.recorded.minute < fourPm)))

/-- Paras 5.1(1), (3) and (4): the last day for the response, before para
14.1(3) is applied.

[QA pd51r-para5-1-4] Para 5.1(4) speaks of an extension "agreed and recorded
under subparagraph," without a number; the extension is the one in
sub-paragraph (3). -/
def responseDeadline (issued : Date) (e : Option Extension) : Date :=
  match e with
  | some x => if x.effective issued then issued + (28 + x.days) else originalLastDay issued
  | none => originalLastDay issued

/-- Para 5.1 with paras 14.1 and 14.1(3): a response received at instant `i`
is on time. -/
def responseInTime (cal : Calendar) (issued : Date) (e : Option Extension) (i : Instant) :
    Bool :=
  match treatedSubmitted cal i, rollForward cal (responseDeadline issued e) with
  | some d, some last => decide (d.num ≤ last.num)
  | _, _ => false

/-- An extension, however long the parties agree, never takes the deadline
beyond the 56th day after issue. -/
theorem deadline_le_56 (issued : Date) (e : Option Extension) :
    (responseDeadline issued e).num ≤ issued.num + 56 := by
  unfold responseDeadline originalLastDay
  cases e with
  | none => show issued.num + 28 ≤ issued.num + 56; omega
  | some x =>
    simp only
    by_cases h : x.effective issued = true
    · simp only [h, ↓reduceIte]
      have : x.days ≤ 28 := by
        simp only [Extension.effective, Bool.and_eq_true, decide_eq_true_eq] at h
        exact h.1
      show issued.num + (28 + x.days) ≤ issued.num + 56; omega
    · simp only [h]; show issued.num + 28 ≤ issued.num + 56; omega

/-- A claim issued on Wednesday 3 March 2027 must be answered by 4pm on
Wednesday 31 March 2027. A response at 3.59pm that day is on time; one at
4pm is treated as submitted on 1 April and is late. -/
example : responseDeadline (ofYMD 2027 3 3) none = ofYMD 2027 3 31 := by decide
example : responseInTime Calendar.englandWales (ofYMD 2027 3 3) none
    (Instant.at (ofYMD 2027 3 31) 15 59) = true := by decide
example : responseInTime Calendar.englandWales (ofYMD 2027 3 3) none
    (Instant.at (ofYMD 2027 3 31) 16 0) = false := by decide

/-- A claim issued on Friday 27 November 2026 is due on Friday 25 December
2026, Christmas Day. The CTSC is closed then and on Saturday, Sunday and the
Boxing Day bank holiday (Monday 28 December), so a response before 4pm on
Tuesday 29 December 2026 is on time (para 14.1(3)). -/
example : responseInTime Calendar.englandWales (ofYMD 2026 11 27) none
    (Instant.at (ofYMD 2026 12 29) 15 0) = true := by decide
example : responseInTime Calendar.englandWales (ofYMD 2026 11 27) none
    (Instant.at (ofYMD 2026 12 29) 16 30) = false := by decide

/-- A 14-day extension recorded at 10am on 30 March 2027 moves the deadline
for a claim issued on 3 March 2027 to 14 April. The same extension recorded
at 4.15pm on 31 March, after the original limit expired, has no effect. -/
example : responseDeadline (ofYMD 2027 3 3) (some ⟨14, Instant.at (ofYMD 2027 3 30) 10 0⟩)
    = ofYMD 2027 4 14 := by decide
example : responseDeadline (ofYMD 2027 3 3) (some ⟨14, Instant.at (ofYMD 2027 3 31) 16 15⟩)
    = ofYMD 2027 3 31 := by decide

/-- Para 5.1(5)–(6): where the parties agreed an extension of less than 28
days and want to extend it to 28 days in total, the defendant applies at the
CNBC and the court sends the claim out of the pilot. -/
def furtherExtensionSendsOut (agreedDays : Nat) (wantMore : Bool) : Bool :=
  decide (agreedDays < 28) && wantMore

/-- Para 5.1(7): a defendant who was given time to respond on paper under
para 10.1(6) and then becomes able to respond online must still respond on
time: within 28 days after the court sent the paper response form, or within
up to 28 more days agreed and notified to the court. -/
abbrev onlineAfterPaperInTime (cal : Calendar) (formSent : Date) (extraDays : Nat)
    (received : Date) : Prop :=
  extraDays ≤ 28 ∧ withinDaysAfter cal (28 + extraDays) formSent received

/-- Para 5.1(9): if the response is not received on time, the claimant may
request default judgment under para 11.1. -/
def mayRequestDefault (responseOnTime : Bool) : Bool := !responseOnTime

/-! ## Para 5.2: the defendant's directions questionnaire -/

/-- Para 5.2: a defendant who defends the whole claim, or defends part and
admits part, on the response screens must submit the online directions
questionnaire with the response (with proposed directions if the claim
appears suitable for the fast, intermediate or multi-track). -/
def questionnaireWithResponse : Nature → Bool
  | .defendWhole | .defendPartAdmitPart => true
  | _ => false

/-! ## Section 9: alternative responses -/

/-- Para 9.1: a response on Form N9B is an "alternative response", and the
court sends the claim out of the pilot to the CNBC on receiving it. -/
def alternativeResponse (n : Nature) : Bool := (tableA n).1 == .n9b

theorem alternative_iff_paper (n : Nature) :
    alternativeResponse n = true ↔ (tableA n).2 = .paperToOCMCPostalAddress := by
  cases n <;> decide

/-! ## Section 10: responding on paper (defendant in person) -/

/-- Para 10.1(1): a defendant unable to respond online contacts the court
within 28 days after issue. The paragraph's own example is a claim issued on
3 March, for which the contact must be made on or before 31 March. -/
abbrev contactInTime (cal : Calendar) (issued contacted : Date) (extraDays : Nat) : Prop :=
  extraDays ≤ 28 ∧ withinDaysAfter cal (28 + extraDays) issued contacted

example : contactInTime Calendar.englandWales (ofYMD 2027 3 3) (ofYMD 2027 3 31) 0 := by decide
example : ¬ contactInTime Calendar.englandWales (ofYMD 2027 3 3) (ofYMD 2027 4 1) 0 := by decide

/-- Para 10.1(3): the forms the court sends a defendant who cannot respond
online: Forms N9A and N9B (the paper response form) and Form N180 or
N181. -/
inductive PaperForm
  | n9a | n9b | n180 | n181
  deriving DecidableEq, Repr

/-- Para 10.1(3)(b)–(c). Form N180 is the small claims questionnaire and
N181 the questionnaire for the other tracks. -/
def formsSent (smallClaim : Bool) : List PaperForm :=
  [.n9a, .n9b, if smallClaim then .n180 else .n181]

/-- Paras 10.1(5A), (6), (8) and (9): a paper response form received on
`received` is on time. It must arrive within the original 28 days after
issue unless the parties agreed an extension of up to 28 days and the court
was told of it within the original 28 days.

[QA pd51r-para10-1-brackets] Para 10.1(1A) is followed by a stray ")", and
para 10.1(9) ends with a stray closing quotation mark. -/
abbrev paperResponseInTime (cal : Calendar) (issued : Date) (extension : Option (Nat × Date))
    (received : Date) : Prop :=
  match extension with
  | some (days, notified) =>
    if days ≤ 28 ∧ withinDaysAfter cal 28 issued notified then
      withinDaysAfter cal (28 + days) issued received
    else withinDaysAfter cal 28 issued received
  | none => withinDaysAfter cal 28 issued received

/-- A paper response for a claim issued on 3 March 2027 arrives on 20 April.
It is on time under a 28-day extension notified on 25 March, and late without
one. -/
example : paperResponseInTime Calendar.englandWales (ofYMD 2027 3 3) (some (28, ofYMD 2027 3 25))
    (ofYMD 2027 4 20) := by decide
example : ¬ paperResponseInTime Calendar.englandWales (ofYMD 2027 3 3) none (ofYMD 2027 4 20) := by
  decide

/-- Para 10.1(9A): Form N180 or N181 goes with the paper response unless the
defendant admits the whole claim. -/
def questionnaireWithPaperResponse (admitsWhole : Bool) : Bool := !admitsWhole

/-- Para 10.2(1)–(3): a paper response sends the claim out of the pilot to
the CNBC. For r 26.4 the defence is treated as filed on the day the CNBC
receives the paper response form from the pilot. -/
def defenceFiledForR26_4 (_paperReceivedInPilot cnbcReceived : Date) : Date := cnbcReceived

/-! ## Section 12: no step for 6 months -/

/-- Para 12.1: where the parties act in person and neither has taken a step
for 6 months, the court must stay the proceedings.

Modelling choice: "for 6 months" is read as six calendar months from the
last step by the corresponding date rule (r 2.10), so the stay is due on the
corresponding date or later. -/
def inactivityStayDue (inPerson : Bool) (lastStep today : Date) : Bool :=
  inPerson && decide ((lastStep.addMonths 6).num ≤ today.num)

example : inactivityStayDue true (ofYMD 2026 6 18) (ofYMD 2026 12 18) = true := by decide
example : inactivityStayDue true (ofYMD 2026 6 19) (ofYMD 2026 12 18) = false := by decide

/-! ## Section 13: statements of truth -/

/-- Para 13.1: whose statement is given. -/
inductive Maker
  | party
  | legalRepresentative
  deriving DecidableEq, Repr

/-- Para 13.1(1): the statement of truth on a claim, in the first person
where the party makes it and in the third person where the representative
does. -/
def claimStatement : Maker → String
  | .party => "I believe that the facts stated in this claim are true. I understand that " ++
      "proceedings for contempt of court may be brought against anyone who makes, or causes " ++
      "to be made, a false statement in a document verified by a statement of truth without " ++
      "an honest belief in its truth."
  | .legalRepresentative => "The claimant believes that the facts stated in this claim are " ++
      "true. The claimant understands that proceedings for contempt of court may be brought " ++
      "against anyone who makes, or causes to be made, a false statement in a document " ++
      "verified by a statement of truth without an honest belief in its truth."

/-- Para 13.1(2): the statement of truth on a defence or paper defence. -/
def defenceStatement : Maker → String
  | .party => "I believe that the facts stated in this defence are true. I understand that " ++
      "proceedings for contempt of court may be brought against anyone who makes, or causes " ++
      "to be made, a false statement in a document verified by a statement of truth without " ++
      "an honest belief in its truth."
  | .legalRepresentative => "The defendant believes that the facts stated in this defence are " ++
      "true. The defendant understands that proceedings for contempt of court may be brought " ++
      "against anyone who makes, or causes to be made, a false statement in a document " ++
      "verified by a statement of truth without an honest belief in its truth."

/-- Para 13.1: a claim or defence includes the statement, signed or otherwise
verified (para 1.2(2) for signing). -/
def verified (includesStatement signed : Bool) : Bool := includesStatement && signed

end Response
end PD51R
end CPR
