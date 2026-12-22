import CPR.Part26.Procedure
import CPR.Part03.Costs
import CPR.Part28.Main
import CPR.Part29.Main
import CPR.Part02.Time

/-!
# Practice Direction 51R, Sections 6, 6A and 6C: defended claims

Supplements CPR Part 51 (a pilot under r 51.2). The source, the paragraph
table and the source check are in `CPR/PD/PD51R/Main.lean`. This file covers
the defence of the whole claim where the parties act in person (Section 6) and
where at least one party is represented (Section 6A), and the management of
defended claims after first directions (Section 6C). It type-checks on its
own.

Money is in **pence**; the thresholds are amounts "excluding interest".

Points in the text recorded here:

* [QA pd51r-para6-3-6-a] Paras 6.3(6)(a) and 6A.6(2)(a) let a legal adviser
  consider the forms only where "the amount claimed is £10,000 or less",
  but both paragraphs apply only to claims over £10,000
  (`legal_adviser_never_6_3`, `legal_adviser_never_6A_6`).
* [QA pd51r-para6a-4-5-c] Para 6A.4(5)(c) says "an order will be made under
  CPR 26.4(9)", but r 26.4(9) provides for a further notice and a strike-out
  without further order (`claimantDefault`).
* [QA pd51r-para6c-1] Para 6C.1 applies only after forms are considered
  under paras 6A.5(5) or 6A.6(2), so its limb (c), for claims where no party
  is represented, cannot be reached (`para6C1Applies`, `limb_c_unreachable`).
* [QA pd51r-para6-2] Para 6.2 has no sub-paragraphs (6) or (7) and no
  "Omitted" marker for them, and its closing note has no closing bracket
  (`mediationStayLastDay`).
* [QA pd51r-para6a-5-5-a] Para 6A.5(5)(a) lacks the word "if" before "the
  “preferred court” (as defined) is one of" (`mayConsider`).
* [QA pd51r-para6c-slips] Para 6C.1(c)(v) reads "has not be allocated", para
  6C.3A(3) has an unbalanced bracket, and the insertion in para 6C.4(2) has
  no closing quotation mark (`staysInPilot`, `pd28Para9_4Insertion`).
-/

namespace CPR
namespace PD51R
namespace Defended

open Date Part02 Calendar

/-- `pounds n` is £`n` in pence. -/
def pounds (n : Nat) : Nat := n * 100

/-- £10,000, the boundary between Sub-sections B and C (para 6.1) and
between paras 6A.5 and 6A.6. -/
def tenThousand : Nat := pounds 10000

/-- £25,000 (paras 6.3(6), 6A.6(A2), 7.48). -/
def twentyFiveThousand : Nat := pounds 25000

/-! ## Para 6.1: which sub-section applies -/

/-- Para 6.1(2)–(3): the sub-section of Section 6. -/
inductive SubSection
  /-- Sub-section B: a claim for not more than £10,000 excluding interest. -/
  | b
  /-- Sub-section C: a claim for more than £10,000 excluding interest. -/
  | c
  deriving DecidableEq, Repr

/-- Para 6.1(2)–(3), by the amount claimed excluding interest. -/
def subsection (amount : Nat) : SubSection := if amount ≤ tenThousand then .b else .c

/-! ## Paras 6.2(2)–(5) and 6.3(2)–(5): the claimant's 33 days -/

/-- What follows the court's question to the claimant (paras 6.2(3)–(5),
6.3(3)–(5)). -/
inductive AfterQuestion
  /-- The claim is stayed: the claimant said it does not wish to continue,
  or did not reply online within 33 days. -/
  | stayed
  /-- The claimant said within 33 days that it wishes to continue and
  submitted its online directions questionnaire. -/
  | proceeds
  deriving DecidableEq, Repr

/-- The claimant's reply: the day it was given and whether the claimant
wishes to continue. -/
abbrev Reply := Option (Date × Bool)

/-- Paras 6.2(3)–(5) and 6.3(3)–(5). -/
def afterQuestion (cal : Calendar) (asked : Date) (reply : Reply) : AfterQuestion :=
  match reply with
  | some (d, true) => if decide (withinDaysAfter cal 33 asked d) then .proceeds else .stayed
  | _ => .stayed

/-- A reply on the 33rd day after the question is in time; a reply on the
34th day leaves the claim stayed. -/
theorem day_33_in_time (cal : Calendar) (asked : Date) :
    afterQuestion cal asked (some (asked + 33, true)) = .proceeds := by
  have e : (asked + 33).num = asked.num + 33 := rfl
  have : withinDaysAfter cal 33 asked (asked + 33) := by
    rw [withinDaysAfter_long cal (by decide), e]; omega
  simp [afterQuestion, this]

theorem day_34_stayed (cal : Calendar) (asked : Date) :
    afterQuestion cal asked (some (asked + 34, true)) = .stayed := by
  have e : (asked + 34).num = asked.num + 34 := rfl
  have : ¬ withinDaysAfter cal 33 asked (asked + 34) := by
    rw [withinDaysAfter_long cal (by decide), e]; omega
  simp [afterQuestion, this]

/-! ## Paras 6.2(5A) and 6A.5(3): the mediation stay and referral -/

/-- Paras 6.2(5A)(a) and 6A.5(3)(a): the stay lasts 28 days, counted from and
including the day the court receives the claimant's questionnaire, so its
last day is the 27th day after receipt.

[QA pd51r-para6-2] Para 6.2 goes from sub-paragraph (5A) to (8) with no (6)
or (7) and no "Omitted" marker, and its closing note "(On a claim being sent
out, … see paragraph 19.1(5)." has no closing bracket. -/
def mediationStayLastDay (received : Date) : Date := received + 27

/-- A questionnaire received on Monday 4 January 2027 starts a stay that
ends on Sunday 31 January 2027. -/
example : mediationStayLastDay (ofYMD 2027 1 4) = ofYMD 2027 1 31 := by decide

/-- Paras 6.2(5A)(b) and 6A.5(3)(b): the court refers every claim within
these paragraphs to the Small Claims Mediation Service. The referral does not
depend on the parties' agreement. -/
def pilotReferral (amount : Nat) : Bool := decide (amount ≤ tenThousand)

/-- Under r 26.6 as the rule stands, one party's refusal prevents referral
to the Mediation Service; a claim of up to £10,000 defended in the pilot is
referred whatever the parties indicate. -/
theorem referral_without_agreement (m : Part26.MediationFacts) (h : false ∈ m.agreements)
    (amount : Nat) (ha : amount ≤ tenThousand) :
    ¬ m.referred ∧ pilotReferral amount = true :=
  ⟨Part26.refusal_prevents_referral m h, by simp [pilotReferral, ha]⟩

/-- Paras 6.2(10) and 6A.5(7): a settlement within the 28 days without an
agreement to dismiss or discontinue leads to a stay. -/
def settlementStay (settled agreedToEnd : Bool) : Bool := settled && !agreedToEnd

/-! ## Who considers the forms -/

/-- Who considers the parties' forms and gives directions. -/
inductive Decider
  | legalAdviser
  | judge
  deriving DecidableEq, Repr

/-- The paragraph under which the forms are considered. -/
inductive Para
  /-- Para 6.2(9): Sub-section B, after the mediation stay. -/
  | p6_2_9
  /-- Para 6.3(6): Sub-section C. -/
  | p6_3_6
  /-- Para 6A.5(5): Section 6A, up to £10,000, after the mediation stay. -/
  | p6A_5_5
  /-- Para 6A.6(2): Section 6A, over £10,000. -/
  | p6A_6_2
  deriving DecidableEq, Repr

/-- Para 6A.6(A2): sub-paragraph (2) applies where the amount is £25,000 or
less, or where it is £25,000 or more and all parties are represented and,
if there are two defendants, both defend.

[QA pd51r-section6-slips] Limb (a) has "£25,000 or less" and limb (b)
"£25,000 or more", so a claim for exactly £25,000 is within both. Para
6.1(3) reads "Sub-section C applies –" where para 6.1(2) reads "applies
if –", and para 6.2(8) has the court send "the claim form" out of the
pilot. -/
def para6A6A2 (amount : Nat) (allRepresented bothDefendantsDefend : Bool) : Bool :=
  decide (amount ≤ twentyFiveThousand) || (allRepresented && bothDefendantsDefend)

/-- Who may consider the forms under each paragraph. `laArea` says that the
preferred court is a hearing centre for which pilot legal advisers operate;
`a2` is para 6A.6(A2).

[QA pd51r-para6a-5-5-a] Para 6A.5(5)(a) is read as if it had the "if" that
paras 6.2(9)(a), 6.3(6)(a) and 6A.6(2)(a) have. -/
def mayConsider (p : Para) (amount : Nat) (laArea a2 : Bool) : List Decider :=
  let la := if laArea then [Decider.legalAdviser] else []
  match p with
  | .p6_2_9 | .p6A_5_5 => la ++ [.judge]
  | .p6_3_6 =>
    if amount ≤ twentyFiveThousand then
      (if amount ≤ tenThousand && laArea then [.legalAdviser] else []) ++ [.judge]
    else []
  | .p6A_6_2 =>
    if a2 then (if amount ≤ tenThousand && laArea then [.legalAdviser] else []) ++ [.judge]
    else []

/-- Paras 6.2(9A), 6.3(7), 6A.5(6), 6A.6(3): if the forms are not considered
by a judge or legal adviser, or nobody may consider them, the court sends the
claim out of the pilot to the preferred court. -/
def sentOut (p : Para) (amount : Nat) (laArea a2 : Bool) (consideredBy : Option Decider) : Bool :=
  match consideredBy with
  | none => true
  | some d => !(mayConsider p amount laArea a2).contains d

/-- **[QA pd51r-para6-3-6-a]** Sub-section C applies only to claims over
£10,000, and para 6.3(6)(a) lets a legal adviser act only where the amount is
£10,000 or less. A legal adviser can never consider the forms under para
6.3(6). -/
theorem legal_adviser_never_6_3 (amount : Nat) (laArea a2 : Bool)
    (h : subsection amount = .c) : Decider.legalAdviser ∉ mayConsider .p6_3_6 amount laArea a2 := by
  have hgt : ¬ amount ≤ tenThousand := by
    intro hle; simp [subsection, hle] at h
  simp only [mayConsider]
  split <;> simp [hgt]

/-- [QA pd51r-para6-3-6-a] The same holds for para 6A.6(2)(a), since para
6A.6(1)(b) confines para 6A.6 to claims over £10,000. -/
theorem legal_adviser_never_6A_6 (amount : Nat) (laArea a2 : Bool)
    (h : tenThousand < amount) : Decider.legalAdviser ∉ mayConsider .p6A_6_2 amount laArea a2 := by
  have hgt : ¬ amount ≤ tenThousand := Nat.not_le.mpr h
  simp only [mayConsider]
  split <;> simp [hgt]

/-- A £15,000 claim whose preferred court has legal advisers still goes to a
judge (para 6.3(6)); a £30,000 claim between parties in person is sent out
(para 6.3(7)). -/
example : mayConsider .p6_3_6 (pounds 15000) true false = [.judge] := by decide
example : sentOut .p6_3_6 (pounds 30000) true false (some .judge) = true := by decide
/-- A £4,000 claim after the mediation stay may go to a legal adviser where
the preferred court has them (para 6.2(9)(a)). -/
example : mayConsider .p6_2_9 (pounds 4000) true false = [.legalAdviser, .judge] := by decide

/-- A £25,000 claim meets both limbs of para 6A.6(A2): limb (a) says "£25,000
or less" and limb (b) "£25,000 or more". The overlap makes no difference to
the result. -/
example : para6A6A2 twentyFiveThousand false false = true := by decide

/-! ## Rules that do not apply once a defended claim is sent out -/

/-- The Part 26 rules named in paras 6.2(14), 6.3(8), 6A.5(10) and
6A.6(4). -/
inductive Rule26
  | r26_4 | r26_5 | r26_6 | r26_7
  deriving DecidableEq, Repr

/-- Paras 6.2(14), 6.3(8), 6A.5(10) and 6A.6(4): once the claim is sent out,
rr 26.4, 26.5 and 26.6 do not apply, and r 26.7 does not apply if an order
for allocation was made in the pilot. -/
def appliesAfterSendOut (allocatedInPilot : Bool) : Rule26 → Bool
  | .r26_4 | .r26_5 | .r26_6 => false
  | .r26_7 => !allocatedInPilot

/-- Para 19.1(5): on sending out, each party's online directions
questionnaire is treated as its Form N180 or N181. Since r 26.4 does not
apply, no notice of proposed allocation is served after sending out.

[QA pd51r-para6-3-n180] The notes after paras 6.3(8) and 6A.6(4), which deal
with claims over £10,000, say the questionnaire is treated as "form N180".
Para 19.1(5), to which both notes refer, says "form N180 or N181 as
appropriate". -/
theorem no_allocation_notice_after_send_out (a : Bool) : appliesAfterSendOut a .r26_4 = false :=
  rfl

/-! ## Para 6A.2: time to respond where a party is represented -/

/-- Para 6A.2(1)–(3): the last day for the response, 4pm on the 28th day
after issue, or the last day of an extension of up to 28 days in total
recorded on the website before the original limit expires. -/
def responseLastDay (issued : Date) (extension : Option Nat) : Date :=
  match extension with
  | some n => if n ≤ 28 then issued + (28 + n) else issued + 28
  | none => issued + 28

/-- Para 6A.2(4): a further extension, beyond one of less than 28 days,
needs an application under Section 16B. -/
def furtherExtensionNeedsApplication (agreed : Nat) (wantMore : Bool) : Bool :=
  decide (agreed < 28) && wantMore

/-- Para 6A.3: a defence and counterclaim sends the claim out to the CNBC to
continue as if started under Part 7. -/
def counterclaimSendsOut (counterclaim : Bool) : Bool := counterclaim

/-! ## Para 6A.4: defence of the whole claim -/

/-- Para 6A.4(3): the claimant must say whether it continues, and if so
complete the directions questionnaire, before 4pm on the 28th day after
notification of the defence. -/
def claimantLastDay (notified : Date) : Date := notified + 28

/-- Who is represented. -/
structure Representation where
  claimant : Bool
  defendant : Bool
  deriving DecidableEq, Repr

/-- Para 6A.4(5)–(6): what happens if the claimant does not comply with para
6A.4(3) in time. -/
inductive DefaultOutcome
  /-- (6): where the defendant is represented and the claimant is not, the
  court stays the proceedings. -/
  | stayed
  /-- (5): the claim is sent out to a County Court hearing centre, treated
  as a failure to comply with a notice under r 26.4(1), and "an order will
  be made under CPR 26.4(9)". -/
  | sentOutAsR26_4Default
  deriving DecidableEq, Repr

/-- Para 6A.4(5)–(6).

[QA pd51r-para6a-4-5-c] Rule 26.4(9) makes no order. For a claim to which
r 26.3 applies, it requires the court to serve a further notice to comply
within 7 days ((9)(a)), and if that is not complied with the statement of
case "shall be struck out without further order of the court" ((9)(b)). The
orders the court may make on default are in r 26.4(10), which applies to
claims within r 26.2. -/
def claimantDefault (r : Representation) : DefaultOutcome :=
  if r.defendant && !r.claimant then .stayed else .sentOutAsR26_4Default

/-- [QA pd51r-para6a-4-5-c] Under r 26.4(9) nothing happens to the claimant's
statement of case unless the court first serves the further 7-day notice. -/
theorem r26_4_9_needs_further_notice (cal : Calendar) (d : Part26.DQDefault) (today : Date)
    (h : d.furtherNotice = none) : ¬ d.struckOut cal today :=
  Part26.no_strike_out_without_further_notice cal d today h

/-- Where a claimant in person faces a represented defendant, the claim is
stayed, not struck out. -/
example : claimantDefault ⟨false, true⟩ = .stayed := rfl
example : claimantDefault ⟨true, true⟩ = .sentOutAsR26_4Default := rfl

/-! ## Para 6C.1: leaving the pilot after first directions -/

/-- Para 6C.1 applies to the paragraphs it names.

[QA pd51r-para6c-1] It names only paras 6A.5(5) and 6A.6(2), which are in
Section 6A. -/
def para6C1Applies : Para → Bool
  | .p6A_5_5 | .p6A_6_2 => true
  | .p6_2_9 | .p6_3_6 => false

/-- The facts that decide whether a claim stays in the pilot under para
6C.1. -/
structure AfterDirections where
  representation : Representation
  /-- A party has completed a screen in Welsh. -/
  welshScreen : Bool
  /-- The track the claim is allocated to, if any. -/
  track : Option Track
  deriving DecidableEq, Repr

/-- Whether the claim is allocated to the intermediate track or the
multi-track. -/
def AfterDirections.upperTrack (a : AfterDirections) : Bool :=
  a.track == some .intermediate || a.track == some .multi

/-- Para 6C.1 (a)–(c): the claim stays in the pilot.

[QA pd51r-para6c-slips] Limb (c)(v) reads "has not be allocated". -/
def staysInPilot (a : AfterDirections) : Bool :=
  let r := a.representation
  (r.claimant && r.defendant)
    || ((r.claimant || r.defendant) && !a.welshScreen && !a.upperTrack)
    || (!r.claimant && !r.defendant && !a.welshScreen && !a.upperTrack)

/-- **[QA pd51r-para6c-1]** Paras 6A.5(5) and 6A.6(2) are in Section 6A,
which applies only where at least one party is represented (para 6A.1(1)).
Para 6C.1 applies only after forms are considered under those paragraphs,
so the claim reaches limb (c), for parties all in person, only if the
representation changes later. -/
theorem limb_c_unreachable (p : Para) (r : Representation) (_hp : para6C1Applies p = true)
    (h6A : (r.claimant || r.defendant) = true) : ¬ (!r.claimant && !r.defendant) = true := by
  cases hc : r.claimant <;> cases hd : r.defendant <;> simp_all

/-- Under limb (a) a claim between represented parties stays in the pilot
even on the multi-track; a claim with one party represented on the
multi-track is sent out. -/
example : staysInPilot ⟨⟨true, true⟩, false, some .multi⟩ = true := by decide
example : staysInPilot ⟨⟨true, false⟩, false, some .multi⟩ = false := by decide

/-! ## Para 6C.2: budgets -/

/-- Para 6C.2: in the pilot r 3.13(1)(a) is disapplied, so budgets are
always due not later than 21 days before the first case management
conference (r 3.13(1)(b)). -/
def pilotBudgetTime (_value : Option Nat) : Part03.CostsManagement.BudgetTime :=
  .before21DaysOfFirstCMC

/-- A claim stated at £30,000 would need budgets with the directions
questionnaires under r 3.13(1)(a); in the pilot they are due 21 days before
the first case management conference. -/
example : Part03.CostsManagement.budgetTime (some 30000) = .withDirectionsQuestionnaire ∧
    pilotBudgetTime (some 30000) = .before21DaysOfFirstCMC := by decide

/-- Para 6C.2: litigants in person do not file budgets, as under r 3.13(1). -/
theorem litigant_in_person_no_budget (c : Bool) :
    Part03.CostsManagement.mustFileBudget true c = false := by cases c <;> rfl

/-! ## Para 6C.3: fast track trial readiness -/

/-- Para 6C.3(3): the trial readiness certificate is due within 2 weeks of
the court's notice.

Modelling choice: 2 weeks is read as 14 days, counted under r 2.8 as a
period of more than 5 days. -/
abbrev certificateInTime (cal : Calendar) (notice submitted : Date) : Prop :=
  withinDaysAfter cal 14 notice submitted

/-- Para 6C.3(4): at least 3 weeks' notice of the trial unless, in
exceptional circumstances, the court directs shorter notice. This is the
r 28.5(2) requirement. -/
abbrev trialNoticeOk (notice trial : Date) (exceptional : Bool) : Prop :=
  Part28.noticeOk notice trial exceptional

/-- Paras 6C.3(2), (5)–(6): r 28.4 does not apply unless a judge directs a
pre-trial checklist, and then r 28.4(1) only permits the court to send one.
Under r 28.4(1) the court must send one unless it considers that the claim
can proceed to trial without one. -/
def pilotChecklistSent (judgeDirects : Bool) : Bool := judgeDirects

/-- Where the court has not decided that a fast track claim can do without
a checklist, r 28.4(1) requires one; the pilot does not, unless a judge
directs it. -/
example : Part28.mustSendChecklist false = true ∧ pilotChecklistSent false = false := by decide

/-! ## Para 6C.3A: intermediate track and multi-track -/

/-- What happens when no party files or uploads a pre-trial checklist by the
date. -/
inductive NoChecklist
  /-- r 28.4(3), r 29.6(3): an order that unless a checklist is filed within
  7 days the statements of case are struck out. -/
  | unlessOrder
  /-- Paras 6C.3A(4)(a)(iii), (5)(a)(iii): the claim is referred to a judge
  for directions. -/
  | referToJudge
  deriving DecidableEq, Repr

/-- Para 6C.3A: the consequence of no checklist, inside and outside the
pilot. -/
def noChecklist (inPilot : Bool) : NoChecklist := if inPilot then .referToJudge else .unlessOrder

/-- Para 6C.3A(3): in the pilot the checklist is required only if a judge
directs it; r 29.6(1) requires one unless the court considers that the claim
can proceed without one. -/
example : Part29.mustSendChecklist false = true ∧ pilotChecklistSent false = false := by decide

/-! ## Para 6C.4: fast track trial bundles (structural) -/

/-- Para 6C.4(1): the words inserted into PD 28 para 7.2(2)(c) after "trial
bundle". -/
def pd28Para7_2Insertion : String :=
  "(but only if the parties consider this necessary, in the light of the automatic " ++
    "creation of a trial bundle in Online Civil Money Claims)"

/-- Para 6C.4(2): the words inserted into PD 28 para 9.4 after "base its
order on those forms".

[QA pd51r-para6c-slips] The page opens these words with a quotation mark
that it never closes. -/
def pd28Para9_4Insertion : String :=
  ", save that, in the light of the automatic creation of a trial bundle in Online Civil " ++
    "Money Claims, a direction for the lodging of a trial bundle should only be made if the " ++
    "court considers such a direction to be necessary."

/-! ## Para 6C.5: small claims documents -/

/-- Para 6C.5: the direction the court considers giving: each party uploads
the documents it wants the court to consider not less than 21 days before
the final hearing (21 clear days, r 2.8(3)). -/
abbrev uploadInTime (cal : Calendar) (hearing uploaded : Date) : Prop :=
  atLeastDaysBefore cal 21 hearing uploaded

/-- For a final hearing on Tuesday 2 March 2027 the last day to upload is
Monday 8 February 2027. -/
example : uploadInTime Calendar.englandWales (ofYMD 2027 3 2) (ofYMD 2027 2 8) := by decide
example : ¬ uploadInTime Calendar.englandWales (ofYMD 2027 3 2) (ofYMD 2027 2 9) := by decide

end Defended
end PD51R
end CPR
