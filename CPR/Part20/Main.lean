import CPR.Part15.Defence

/-!
# CPR Part 20: counterclaims and other additional claims

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/20>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part20>
(page "Updated: Sunday, 1 October 2023").

| Rule | Subject | Status |
|---|---|---|
| r 20.1 | Purpose | structural |
| r 20.2 | Scope; "additional claim" | formalised |
| r 20.3 | Which rules apply to additional claims | formalised |
| r 20.4 | Counterclaim against the claimant | formalised |
| r 20.5 | Counterclaim against a person other than the claimant | formalised |
| r 20.6 | Contribution or indemnity notice | formalised |
| r 20.7 | Any other additional claim | formalised |
| r 20.8 | Service of the additional claim form | formalised |
| r 20.9 | Matters relevant to separate treatment | structural (factors) |
| r 20.10 | Person served becomes a party | formalised |
| r 20.11 | Default on an additional claim (not counterclaim / r 20.6) | formalised |
| r 20.12 | Documents served on a non-party | formalised |
| r 20.13 | Case management after a defence | structural |

## Source check

The definitive text is
<https://www.legislation.gov.uk/uksi/1998/3132/part/20> (up to date with all
changes in force on or before 14 December 2026). The only outstanding changes
listed are the insertion of rr 77.1A(c) and 77.2A by S.I. 2026/97, which do
not touch Part 20. **No differences of substance** from the justice.gov.uk
text.

* [QA b3-part20] Verbal differences (legislation.gov.uk first):
  r 20.6(2)(a)(ii) "if the additional claim" for "if their additional
  claim"; footnote numbers and layout.
* [QA r20-11-3-b] r 20.11(3)(b) on legislation.gov.uk reads "they wishes to
  obtain judgment for any remedy other than a contribution or indemnity":
  S.I. 2023/105 r 13(8)(b)(ii) substituted "they" for "he" and left the
  verb. justice.gov.uk reads "they wish" without comment. Wording only
  (`r20_11PermissionNeeded`).
* [QA r20-9-1-note] The note after r 20.9(1) on both sites cites
  "Rule 3.1(2)(e) and (j)" for the powers to order that part of proceedings
  be dealt with as separate proceedings and to decide the order in which
  issues are to be tried. S.I. 2024/839, r 5(1)(a), relettered r 3.1(2) from
  1 October 2024, and those powers are now r 3.1(2)(f) and (k). See
  `R20_9Decision`.
-/

namespace CPR
namespace Part20

open Date Part02

/-! ## r 20.1–20.2: scope and kinds of additional claim -/

/-- r 20.1: the purpose of the Part, recorded as a statement only. -/
def purpose : String :=
  "to enable counterclaims and other additional claims to be managed in the most " ++
  "convenient and effective manner"

/-- The kinds of additional claim (r 20.2(2)(a): any claim other than the
claim by the claimant against the defendant).

Modelling choice: a counterclaim against a person other than the claimant
(r 20.5) is modelled for the usual case in which that person is not already
a party, so it falls within r 20.7 (r 20.7(1)(a) excludes only a counterclaim
"only against an existing party"). -/
inductive Kind where
  /-- r 20.2(1)(a), r 20.4: counterclaim against the claimant only. -/
  | counterclaimAgainstClaimant
  /-- r 20.2(1)(a), r 20.5: counterclaim against (the claimant and) a person
  who is not already a party. -/
  | counterclaimAgainstOther
  /-- r 20.2(1)(b), r 20.6: claim for contribution or indemnity against an
  existing party, made by notice. -/
  | contributionNotice
  /-- r 20.2(1)(b)–(c), r 20.7: any other additional claim (e.g. against a
  non-party for contribution, indemnity or another remedy). -/
  | other
  deriving DecidableEq, Repr

namespace Kind

def isCounterclaim : Kind → Bool
  | .counterclaimAgainstClaimant | .counterclaimAgainstOther => true
  | _ => false

/-- r 20.7(1): the additional claims to which r 20.7 applies. -/
def underR20_7 : Kind → Bool
  | .counterclaimAgainstClaimant | .contributionNotice => false
  | _ => true

end Kind

/-! ## r 20.3: rules that do and do not apply -/

/-- Part 14 rules singled out by r 20.3(4). -/
inductive Part14Rule where
  | r14_2_1
  | r14_2_4
  | r14_2_5
  | r14_4_1
  /-- Any other rule of Part 14. -/
  | otherRule
  deriving DecidableEq, Repr

/-- Rules whose application to additional claims is settled by Part 20. -/
inductive RuleRef where
  /-- r 7.5 (time for serving a claim form). -/
  | r7_5
  /-- r 7.6 (extension of time for serving a claim form). -/
  | r7_6
  /-- r 16.3(5) (statement of value, High Court). -/
  | r16_3_5
  /-- Part 26 (case management, preliminary stage). -/
  | part26
  /-- Part 12 (default judgment). -/
  | part12
  /-- A rule of Part 14 (admissions). -/
  | part14 (r : Part14Rule)
  /-- Part 10 (acknowledgment of service), for the party defending the
  additional claim (r 20.4(3)). -/
  | part10
  /-- Any other rule: r 20.3(1) applies it as if the additional claim were a
  claim. -/
  | otherRule (name : String)
  deriving DecidableEq, Repr

/-- rr 20.3 and 20.4(3): whether a rule applies to an additional claim of
kind `k`. -/
def applies (k : Kind) : RuleRef → Bool
  | .r7_5 | .r7_6 | .r16_3_5 | .part26 => false            -- r 20.3(2)
  | .part12 => k.isCounterclaim                            -- r 20.3(3)
  | .part14 r =>                                           -- r 20.3(4)
      k.isCounterclaim || r != .otherRule
  | .part10 => k != .counterclaimAgainstClaimant           -- r 20.4(3)
  | .otherRule _ => true                                   -- r 20.3(1)

/-- r 20.3(2): rr 7.5 and 7.6 never apply to an additional claim, so the
four-month service period does not govern it. -/
theorem no_four_month_rule (k : Kind) :
    applies k .r7_5 = false ∧ applies k .r7_6 = false := ⟨rfl, rfl⟩

/-- r 20.3(3): Part 12 applies to an additional claim iff it is a
counterclaim. -/
theorem part12_iff_counterclaim (k : Kind) :
    applies k .part12 = true ↔ k.isCounterclaim = true := Iff.rfl

/-- r 20.3(4): on a non-counterclaim additional claim only rr 14.2(1), (4),
(5) and 14.4(1) of Part 14 apply. -/
theorem part14_restricted (k : Kind) (h : k.isCounterclaim = false) (r : Part14Rule) :
    applies k (.part14 r) = true ↔ r ≠ .otherRule := by
  simp [applies, h]

/-- r 20.4(3): a claimant defending a counterclaim does not acknowledge
service, but a non-party brought in does. -/
theorem part10_counterclaim :
    applies .counterclaimAgainstClaimant .part10 = false
      ∧ applies .counterclaimAgainstOther .part10 = true := ⟨rfl, rfl⟩

/-! ## Filing and issue dates -/

/-- A defendant's procedural position on the main claim (or the additional
claim it is defending, r 20.2(2)(b)). -/
structure DefendantPosition where
  /-- When (if ever) the defendant filed an acknowledgment of service. -/
  aosFiledOn : Option Date
  /-- When (if ever) the defendant filed a defence. -/
  defenceFiledOn : Option Date
  deriving Repr

/-! ## r 20.4: counterclaim against the claimant -/

/-- r 20.4(2): permission is not needed if the counterclaim is filed with the
defence; it is needed at any other time.

Modelling choice: "files the counterclaim with the defence" is read as filing
both on the same day. -/
def r20_4PermissionNeeded (pos : DefendantPosition) (counterclaimFiled : Date) : Bool :=
  !(pos.defenceFiledOn.any (·.num == counterclaimFiled.num))

/-- A counterclaim filed with the defence needs no permission. -/
theorem counterclaim_with_defence (d : Date) (aos : Option Date) :
    r20_4PermissionNeeded ⟨aos, some d⟩ d = false := by
  simp [r20_4PermissionNeeded]

/-- A counterclaim filed on any day other than the day the defence is filed
(earlier or later) needs permission. -/
theorem counterclaim_other_day (d c : Date) (aos : Option Date) (h : c.num ≠ d.num) :
    r20_4PermissionNeeded ⟨aos, some d⟩ c = true := by
  simp [r20_4PermissionNeeded]; omega

/-- A counterclaim made before any defence is filed needs permission. -/
theorem counterclaim_without_defence (c : Date) (aos : Option Date) :
    r20_4PermissionNeeded ⟨aos, none⟩ c = true := rfl

/-! ## r 20.5: counterclaim against a person other than the claimant -/

/-- r 20.5(1)–(2): to counterclaim against a person other than the claimant,
the defendant must apply for an order adding that person as an additional
party; the application may be without notice unless the court directs
otherwise. r 20.5(1) is "Subject to rule 20.7", which governs how and when
the counterclaim itself is made (`Kind.underR20_7`). -/
abbrev r20_5Satisfied (additionOrderMade : Bool) : Prop := additionOrderMade = true

def r20_5WithoutNoticeAllowed (courtDirectsNotice : Bool) : Bool := !courtDirectsNotice

/-! ## r 20.6: contribution or indemnity against another party -/

/-- A r 20.6 notice. -/
structure ContributionNotice where
  /-- r 20.6(1): the person is already a party. -/
  againstExistingParty : Bool
  /-- r 20.6(1): the notice states the nature and grounds of the claim. -/
  statesNatureAndGrounds : Bool
  /-- The day the notice is filed and served. -/
  filedAndServed : Date
  /-- r 20.6(2)(a)(ii): if the target was added to the claim later, when they
  filed their defence. -/
  addedPartyDefence : Option Date
  deriving Repr

/-- r 20.6(1): the defendant may use the r 20.6 procedure at all only once
they have filed an acknowledgment of service or a defence (judged on the day
of the notice). -/
def r20_6Eligible (pos : DefendantPosition) (n : ContributionNotice) : Bool :=
  (pos.aosFiledOn.any (·.num ≤ n.filedAndServed.num)
    || pos.defenceFiledOn.any (·.num ≤ n.filedAndServed.num))
  && n.againstExistingParty && n.statesNatureAndGrounds

/-- r 20.6(2)(a): no permission needed if filed and served (i) with the
defence, or (ii) for a claim against a party added later, within 28 days
after that party files their defence. -/
def r20_6WithoutPermission (cal : Calendar) (pos : DefendantPosition)
    (n : ContributionNotice) : Bool :=
  pos.defenceFiledOn.any (·.num == n.filedAndServed.num)
    || n.addedPartyDefence.any (fun d => decide (withinDaysAfter cal 28 d n.filedAndServed))

/-- r 20.6: the notice is validly made on its day. -/
abbrev r20_6Valid (cal : Calendar) (pos : DefendantPosition) (n : ContributionNotice)
    (permission : Bool) : Prop :=
  r20_6Eligible pos n = true ∧ (r20_6WithoutPermission cal pos n = true ∨ permission = true)

/-- A defendant who has filed neither an acknowledgment of service nor a
defence cannot use r 20.6 at all, even with permission. -/
theorem r20_6_needs_aos_or_defence (cal : Calendar) (n : ContributionNotice) (p : Bool) :
    ¬ r20_6Valid cal ⟨none, none⟩ n p := by
  rintro ⟨h, -⟩; simp [r20_6Eligible] at h

/-- r 20.6(2)(a)(ii): against a later-added party, no permission is needed
up to 28 days after that party's defence. -/
theorem r20_6_added_party_window (cal : Calendar) (pos : DefendantPosition)
    (n : ContributionNotice) (d : Date) (hd : n.addedPartyDefence = some d)
    (h1 : d.num ≤ n.filedAndServed.num) (h2 : n.filedAndServed.num ≤ d.num + 28) :
    r20_6WithoutPermission cal pos n = true := by
  have : withinDaysAfter cal 28 d n.filedAndServed :=
    (withinDaysAfter_long cal (by decide) _ _).2 ⟨h1, h2⟩
  simp [r20_6WithoutPermission, hd, this]

/-! ## r 20.7: any other additional claim -/

/-- r 20.7(3): an additional claim (made when the court issues the claim
form, r 20.7(2)) needs no permission if issued before or at the same time as
the defendant files their defence; otherwise permission is needed.

Modelling choice: "at the same time" is read as the same day; while no
defence has yet been filed, any issue is "before" it. -/
def r20_7PermissionNeeded (pos : DefendantPosition) (issued : Date) : Bool :=
  pos.defenceFiledOn.any (·.num < issued.num)

/-- An additional claim issued on or before the day of the defence needs no
permission. -/
theorem r20_7_no_permission (d i : Date) (aos : Option Date) (h : i.num ≤ d.num) :
    r20_7PermissionNeeded ⟨aos, some d⟩ i = false := by
  simp [r20_7PermissionNeeded]; omega

/-- An additional claim issued after the defence has been filed needs
permission. -/
theorem r20_7_permission_after_defence (d i : Date) (aos : Option Date) (h : d.num < i.num) :
    r20_7PermissionNeeded ⟨aos, some d⟩ i = true := by
  simp [r20_7PermissionNeeded, h]

/-- Until the defence is filed, a defendant may always issue an additional
claim without permission. -/
theorem r20_7_before_any_defence (i : Date) (aos : Option Date) :
    r20_7PermissionNeeded ⟨aos, none⟩ i = false := rfl

/-- A defendant who files the defence on the last day allowed by
rr 15.4–15.5 may issue an additional claim without permission at any time
up to that day. -/
theorem r20_7_within_defence_period (cf : Date) (p : Part07.Particulars) (ext : Part15.Extension)
    (aos : Option Date) (i : Date) (h : i.num ≤ (Part15.deadline cf p true ext).num) :
    r20_7PermissionNeeded ⟨aos, some (Part15.deadline cf p true ext)⟩ i = false :=
  r20_7_no_permission _ _ _ h

/-- The r 20.7 window is never narrower than the r 20.4 window: whenever a
counterclaim (against the claimant) needs no permission, an additional claim
issued that day needs none either. -/
theorem r20_4_free_imp_r20_7_free (pos : DefendantPosition) (t : Date)
    (h : r20_4PermissionNeeded pos t = false) : r20_7PermissionNeeded pos t = false := by
  rcases pos with ⟨aos, _ | d⟩
  · rfl
  · simp [r20_4PermissionNeeded] at h
    simp [r20_7PermissionNeeded]; omega

/-- r 20.7(4): particulars must be contained in or served with the claim. -/
abbrev particularsOk (containedOrServedWith : Bool) : Prop := containedOrServedWith = true

/-- r 20.7(5): a permission application may be made without notice unless
the court directs otherwise. -/
def r20_7WithoutNoticeAllowed (courtDirectsNotice : Bool) : Bool := !courtDirectsNotice

/-- Permission is needed for an additional claim of kind `k`, made on the
given day, under whichever of rr 20.4, 20.6, 20.7 governs it. -/
def permissionNeeded (cal : Calendar) (k : Kind) (pos : DefendantPosition) (t : Date)
    (addedPartyDefence : Option Date) : Bool :=
  match k with
  | .counterclaimAgainstClaimant => r20_4PermissionNeeded pos t
  | .contributionNotice =>
      !r20_6WithoutPermission cal pos ⟨true, true, t, addedPartyDefence⟩
  | _ => r20_7PermissionNeeded pos t

/-- Whatever its kind, an additional claim made on the same day the defence
is filed needs no permission. -/
theorem with_defence_never_needs_permission (cal : Calendar) (k : Kind) (d : Date)
    (aos addDef : Option Date) :
    permissionNeeded cal k ⟨aos, some d⟩ d addDef = false := by
  cases k <;> simp [permissionNeeded, r20_4PermissionNeeded, r20_6WithoutPermission,
    r20_7PermissionNeeded]

/-! ## r 20.8: service of the additional claim form -/

/-- r 20.8(1): service requirement for an additional claim made without
permission (r 20.8(2): not for r 20.6 notices; r 20.8(3): with permission,
the court's directions govern). -/
inductive ServiceRule where
  /-- (1)(a): a counterclaim against an additional party only is served on
  every other party when a copy of the defence is served. -/
  | withDefence
  /-- (1)(b): any other additional claim is served on the defendant to it
  within 14 days after issue. -/
  | within14DaysOfIssue
  /-- r 20.8(2)–(3): r 20.6 notice, or permission given (court directions). -/
  | notUnderR20_8_1
  deriving DecidableEq, Repr

/-- Modelling choice: `counterclaimAgainstOther` is treated as a
counterclaim "against an additional party only" for r 20.8(1)(a). -/
def serviceRule (k : Kind) (madeWithPermission : Bool) : ServiceRule :=
  if madeWithPermission || k == .contributionNotice then .notUnderR20_8_1
  else if k == .counterclaimAgainstOther then .withDefence
  else .within14DaysOfIssue

/-- r 20.8(1)(b): served in time. -/
abbrev servedInTime (cal : Calendar) (issued served : Date) : Prop :=
  withinDaysAfter cal 14 issued served

theorem servedInTime_iff (cal : Calendar) (issued served : Date) :
    servedInTime cal issued served ↔ issued.num ≤ served.num ∧ served.num ≤ issued.num + 14 :=
  withinDaysAfter_long cal (by decide) _ _

/-! ## r 20.9: matters relevant to separate treatment -/

/-- r 20.9(1): the decisions to which r 20.9 applies.

[QA r20-9-1-note] The note after r 20.9(1) reads "(Rule 3.1(2)(e) and (j)
deal respectively with the court's power to order that part of proceedings be
dealt with as separate proceedings and to decide the order in which issues
are to be tried)". Since r 3.1(2) was relettered on 1 October 2024 those
powers are r 3.1(2)(f) and (k); r 3.1(2)(e) is the power to hold a hearing by
telephone and r 3.1(2)(j) the power to direct a separate trial of any issue.
The note is a cross-reference and has no effect on the model. -/
inductive R20_9Decision where
  | permit
  | dismiss
  | requireSeparate
  deriving DecidableEq, Repr

/-- r 20.9(2): matters the court may consider (not exhaustive: "include"). -/
structure R20_9Factors where
  /-- (a) the connection between the additional claim and the main claim. -/
  connection : String
  /-- (b) the additional claimant seeks substantially the same remedy which
  some other party claims from them. -/
  sameRemedyAsClaimedFromThem : Bool
  /-- (c)(i) wants a connected question decided between existing parties and
  a non-party. -/
  questionWithNonParty : Bool
  /-- (c)(ii) wants it decided against an existing party in a further
  capacity. -/
  questionInFurtherCapacity : Bool
  deriving Repr

/-! ## r 20.10: effect of service -/

/-- r 20.10: a person on whom an additional claim is served becomes a party
(if not one already). -/
def isPartyAfter (alreadyParty servedWithAdditionalClaim : Bool) : Bool :=
  alreadyParty || servedWithAdditionalClaim

theorem served_becomes_party (a : Bool) : isPartyAfter a true = true := by
  cases a <;> rfl

/-! ## r 20.11: default on other additional claims -/

/-- r 20.11(1): the rule applies to an additional claim that is not a
counterclaim or a r 20.6 claim, where the defendant to it has filed neither
an acknowledgment of service nor a defence.

Modelling choice: r 20.11(1)(a)(ii) speaks of a r 20.6 claim "against another
defendant"; all `contributionNotice` claims are treated as excluded.

Modelling choice: r 20.11(1)(b) applies where the party "fails to file an
acknowledgment of service or defence". The words are read as a failure to
file either document, so the rule does not apply once service has been
acknowledged. On the other reading the rule applies whenever no defence is
filed, including where service was acknowledged. The readings differ where
an acknowledgment of service is filed and no defence follows
(`r20_11_readings_differ`). -/
abbrev r20_11Applies (k : Kind) (aosFiled defenceFiled : Bool) : Prop :=
  k.isCounterclaim = false ∧ k ≠ .contributionNotice ∧ aosFiled = false ∧ defenceFiled = false

/-- r 20.11(1)(b) read as applying whenever no defence is filed, whether or
not service was acknowledged. -/
abbrev r20_11AppliesNoDefence (k : Kind) (defenceFiled : Bool) : Prop :=
  k.isCounterclaim = false ∧ k ≠ .contributionNotice ∧ defenceFiled = false

/-- An additional claim against a non-party who acknowledges service and
files no defence: r 20.11 does not apply on the reading adopted, and applies
on the other reading. -/
theorem r20_11_readings_differ :
    ¬ r20_11Applies .other true false ∧ r20_11AppliesNoDefence .other false := by
  decide

/-- The reading adopted is the narrower one. -/
theorem r20_11Applies_imp_noDefence (k : Kind) (a d : Bool) (h : r20_11Applies k a d) :
    r20_11AppliesNoDefence k d :=
  ⟨h.1, h.2.1, h.2.2.2⟩

/-- r 20.11(2)(b)–(3): the additional claimant, having had default judgment
under Part 12 entered against them, may enter judgment on the additional
claim by request without permission only if they have satisfied that
judgment and seek only contribution or indemnity. -/
def r20_11ByRequestWithoutPermission (defaultJudgmentAgainstAdditionalClaimant satisfied
    onlyContributionOrIndemnity : Bool) : Bool :=
  defaultJudgmentAgainstAdditionalClaimant && satisfied && onlyContributionOrIndemnity

/-- r 20.11(3): permission needed.

[QA r20-11-3-b] r 20.11(3)(b) reads "they wishes to obtain judgment for any
remedy other than a contribution or indemnity"; the verb should agree with
"they". No effect on the model (`onlyContributionOrIndemnity`). -/
def r20_11PermissionNeeded (satisfied onlyContributionOrIndemnity : Bool) : Bool :=
  !satisfied || !onlyContributionOrIndemnity

/-- r 20.11 never applies where Part 12 does: the two default regimes are
mutually exclusive. -/
theorem r20_11_excludes_part12 (k : Kind) (a d : Bool) (h : r20_11Applies k a d) :
    applies k .part12 = false := by
  simp [applies, h.1]

/-- An additional claimant who has not satisfied the default judgment against
them needs permission to enter judgment on the additional claim. -/
theorem unsatisfied_needs_permission (c : Bool) :
    r20_11PermissionNeeded false c = true ∧ r20_11ByRequestWithoutPermission true false c = false :=
  by cases c <;> decide

/-- Judgment by request without permission is exactly the case where neither
r 20.11(3) limb applies. -/
theorem byRequest_iff (s c : Bool) :
    r20_11ByRequestWithoutPermission true s c = !r20_11PermissionNeeded s c := by
  cases s <;> cases c <;> rfl

/-- r 20.11(2)(a): the defaulting party is deemed to admit the additional
claim. -/
def deemedAdmission (k : Kind) (aosFiled defenceFiled : Bool) : Bool :=
  !k.isCounterclaim && k != .contributionNotice && !aosFiled && !defenceFiled

/-! ## r 20.12: documents served on a non-party -/

/-- r 20.12(1): what must accompany an additional claim form served on a
non-party. -/
structure R20_12Pack where
  /-- (a) form for defending. -/
  defenceForm : Bool
  /-- (b) form for admitting. -/
  admissionForm : Bool
  /-- (c) form for acknowledging service. -/
  acknowledgmentForm : Bool
  /-- (d)(i) every statement of case already served. -/
  statementsOfCase : Bool
  /-- (d)(ii) other documents as the court directs. -/
  directedDocuments : Bool
  deriving DecidableEq, Repr

def R20_12Pack.complete (p : R20_12Pack) : Bool :=
  p.defenceForm && p.admissionForm && p.acknowledgmentForm && p.statementsOfCase
    && p.directedDocuments

/-- r 20.12(2): a copy is also served on every existing party. -/
abbrev r20_12Satisfied (servedOnNonParty : Bool) (p : R20_12Pack) (copyToAllParties : Bool) :
    Prop :=
  servedOnNonParty = true → p.complete = true ∧ copyToAllParties = true

/-! ## r 20.13: case management -/

/-- r 20.13: once a defence to an additional claim is filed, the court must
consider future conduct and give directions, managing the original claim and
all additional claims together so far as practicable. Modelled as a duty
that arises when that defence is filed. -/
def r20_13DutyTriggered (defenceToAdditionalClaimFiled : Bool) : Bool :=
  defenceToAdditionalClaimFiled

/-! ## Examples -/

/-- Defence filed on Friday 14 March 2025. -/
def pos : DefendantPosition := ⟨some (Date.ofYMD 2025 2 20), some (Date.ofYMD 2025 3 14)⟩

example : r20_4PermissionNeeded pos (Date.ofYMD 2025 3 14) = false := by decide
example : r20_4PermissionNeeded pos (Date.ofYMD 2025 3 17) = true := by decide
/-- A third-party claim issued on 10 March (before the defence) needs no
permission. -/
example : r20_7PermissionNeeded pos (Date.ofYMD 2025 3 10) = false := by decide
example : r20_7PermissionNeeded pos (Date.ofYMD 2025 3 15) = true := by decide

/-- A contribution notice against a co-defendant who was added later and
filed a defence on 1 April 2025 may be filed and served without permission
until 29 April. -/
example : r20_6WithoutPermission Calendar.englandWales pos
    ⟨true, true, Date.ofYMD 2025 4 29, some (Date.ofYMD 2025 4 1)⟩ = true := by decide
example : r20_6WithoutPermission Calendar.englandWales pos
    ⟨true, true, Date.ofYMD 2025 4 30, some (Date.ofYMD 2025 4 1)⟩ = false := by decide

/-- An additional claim issued on 10 March 2025 must be served by 24 March. -/
example : servedInTime Calendar.englandWales (Date.ofYMD 2025 3 10) (Date.ofYMD 2025 3 24) := by
  decide
example : ¬ servedInTime Calendar.englandWales (Date.ofYMD 2025 3 10) (Date.ofYMD 2025 3 25) := by
  decide

example : serviceRule .other false = .within14DaysOfIssue := by decide
example : serviceRule .contributionNotice false = .notUnderR20_8_1 := by decide

end Part20
end CPR
