import CPR.Part36.Main
import CPR.Part37.Main

/-!
# Practice Direction 36: Offers to settle

Supplements CPR Part 36.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part36/pd_part36a>,
page "Updated: Monday, 30 January 2017", as served on 18 December 2026. The
page's heading is "PRACTICE DIRECTION 36 – OFFERS TO SETTLE"; the URL keeps
the former number "36a". The number in the heading is used here.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

The Part 36 navigation on justice.gov.uk links a second page,
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part36/pd_part36b>
(no "Updated" footer, as served on 18 December 2026), whose only heading is
"This Practice Direction supplements CPR Part 36". It is a different
practice direction: it explains the transitional provisions in r 7 of the
Civil Procedure (Amendment No.3) Rules 2006 (S.I. 2006/3435) for offers and
payments into court made before 6 April 2007. It is modelled in the second
half of this file, with its own paragraph numbers ("PD 36B page para 4.3").
r 7 of S.I. 2006/3435 is read from legislation.gov.uk (original version as
made; it has not been amended).

| Para | Subject | Status |
|------|---------|--------|
| 1.1 | Form N242A may be used to make and accept an offer | formalised |
| 1.2 | Service of offers and notices on a party's legal representative | formalised |
| 2.1 | Pointer to r 36.10 | structural |
| 2.2 | How permission to withdraw or change an offer is sought | formalised |
| 3.1 | Notice of acceptance served on the offeror and filed | formalised (linked to r 36.11(1)) |
| 3.2 | How permission to accept is sought | formalised (linked to r 36.11(3)) |
| 3.3 | Contents of an application where r 36.11(3)(b) applies | formalised |
| B intro | Purpose of the transitional practice direction | structural |
| B 1.1–1.2 | Pre-2007 offers have the 2007 consequences (r 7(2)) | formalised |
| B 2.1–2.2 | Permission to accept a pre-2007 offer (r 7(3)) | formalised |
| B 3.1–3.6 | Pre-2007 payments into court and r 37.3 (r 7(4)) | formalised (linked to `Part37.PaymentOut`) |
| B 4.1–4.5 | Offers made less than 21 days before 6 April 2007 (r 7(5)–(6)) | formalised |
| B 5.1–5.4 | Pre-action offers made before 6 April 2007 (r 7(7)) | formalised |

Counts: PD 36, 6 formalised, 0 partial, 1 structural, 0 omitted; the
transitional page, 5 formalised, 0 partial, 1 structural, 0 omitted.

## Source check

The rules cited in PD 36 (rr 36.3, 36.10, 36.11(1), 36.11(3)(b), Part 23)
are current on legislation.gov.uk to 14 December 2026, and say what the
practice direction says they do. Points in the text:

* [QA pd36-para2-1] Para 2.1 reads "the offer or must seek the permission of
  the court" for "the offeror".
* [QA pd36-para2-2] Paras 2.2 and 3.2 list two ways of seeking permission,
  (1) and (2), with no "or" between them (`PermissionRequest.proper`).
* [QA pd36b-para1-1] The transitional page names "rules 36.10, 36.11 and
  36.14", the numbers in the Part 36 substituted on 6 April 2007. Part 36
  was substituted again from 6 April 2015 (S.I. 2014/3299 rr 2(c), 7), and
  rr 36.10, 36.11 and 36.14 now deal with withdrawal before expiry of the
  relevant period, acceptance, and other effects of acceptance.
* [QA pd36b-para5-4] Para 5.4 of the transitional page reads "will not an
  apply".
* [QA pd36-justice-pages] justice.gov.uk shows two pages under Part 36. The
  PD 36 page has a bare link "pd_part36b" above its heading. The second page
  has no number, no title and no "Updated" footer, and the rules index lists
  only PD 36.

Paras 2.2 and 3.2 need the application to go to a judge "other than the
trial judge". r 36.3(f) makes a judge allocated in advance to conduct the
trial a "trial judge", so that judge is excluded too
(`allocated_judge_excluded`). While a trial is in progress r 36.11(3)(d)
always requires permission to accept, so para 3.2 then always sends the
application to another judge (`during_trial_other_judge`).
-/

namespace CPR
namespace PD36

open Date Part02

/-! ## Para 1: formalities -/

/-- The Part 36 documents para 1.2 covers. -/
inductive Part36Document
  /-- A Part 36 offer. -/
  | offer
  /-- A notice of acceptance (r 36.11(1)). -/
  | acceptance
  /-- A notice of withdrawal (r 36.9(2)). -/
  | withdrawal
  /-- A notice of change of terms (r 36.9(2), (5)). -/
  | changeOfTerms
  deriving DecidableEq, Repr

/-- Para 1.1: a Part 36 offer "may" be made and accepted using Form N242A.
The form is optional: r 36.5(1) sets the requirements of form and content. -/
def formN242ARequired : Bool := false

/-- The person on whom a document is served. -/
inductive Recipient
  /-- The party in person. -/
  | party
  /-- The party's legal representative. -/
  | legalRepresentative
  deriving DecidableEq, Repr

/-- Para 1.2: where the party to be served is legally represented, a Part 36
offer, notice of acceptance, or notice of withdrawal or change of terms
must be served on the legal representative. -/
def recipient (_doc : Part36Document) (legallyRepresented : Bool) : Recipient :=
  if legallyRepresented then .legalRepresentative else .party

/-- Para 1.2 is met. -/
abbrev servedOnRightPerson (doc : Part36Document) (legallyRepresented : Bool)
    (servedOn : Recipient) : Prop :=
  servedOn = recipient doc legallyRepresented

/-- Para 1.2: an offer served on a represented party in person is not served
as the practice direction requires. -/
theorem represented_not_in_person (doc : Part36Document) :
    ¬ servedOnRightPerson doc true .party := by
  simp [servedOnRightPerson, recipient]

/-! ## Paras 2 and 3.2: how the court's permission is sought -/

/-- The ways paras 2.2 and 3.2 allow the court's permission to be sought. -/
inductive Route
  /-- (1) an application under Part 23. -/
  | part23Application
  /-- (2) at a trial or other hearing. -/
  | atHearing
  /-- Any other way. -/
  | other
  deriving DecidableEq, Repr

/-- A request for the court's permission to withdraw or adversely change an
offer (para 2.2) or to accept one (para 3.2). -/
structure PermissionRequest where
  route : Route
  /-- The judge who deals with the request (r 36.3(f)). -/
  judge : Part36.Judge
  /-- The parties have agreed that permission be sought in another way. -/
  partiesAgreeOtherwise : Bool

/-- Paras 2.2 and 3.2: unless the parties agree otherwise, permission is
sought by a Part 23 application dealt with by a judge other than the trial
judge, or at a trial or other hearing but not from the trial judge.

[QA pd36-para2-2] There is no "or" between (1) and (2). Modelling choice:
(1) and (2) are read as alternatives; a request cannot be both a Part 23
application and an oral request at a hearing. -/
def PermissionRequest.proper (r : PermissionRequest) : Bool :=
  r.partiesAgreeOtherwise || (r.route != .other && !r.judge.isTrialJudge)

/-- Paras 2.2 and 3.2 with r 36.3(f): without the parties' agreement, a judge
allocated in advance to conduct the trial can never deal with the request,
even before the trial starts. -/
theorem allocated_judge_excluded (route : Route) (c : Bool) :
    (PermissionRequest.mk route ⟨c, true⟩ false).proper = false := by
  cases route <;> cases c <;> rfl

/-- Para 2.1 refers to r 36.10: where notice of withdrawal or adverse change
is served before the relevant period expires and the offeree then accepts
within the period, the offeror needs permission (r 36.10(2)(b)). A request
for that permission must be made in time under r 36.10(2)(b) and in the way
para 2.2 sets. -/
abbrev withdrawalPermissionSoughtProperly (c : Part36.Case) (accepted applied : Date)
    (r : PermissionRequest) : Prop :=
  c.permissionApplicationInTime accepted applied = true ∧ r.proper = true

/-! ## Paras 3.1–3.3: acceptance -/

/-- Para 3.1: what is done with a notice of acceptance. -/
structure AcceptanceNotice where
  /-- r 36.11(1) and para 3.1: the notice is served on the offeror. -/
  servedOnOfferor : Bool
  /-- Para 3.1: the notice is filed with the court where the case is
  proceeding. -/
  filed : Bool
  deriving DecidableEq, Repr

/-- r 36.11(1): an offer is accepted by serving written notice of acceptance
on the offeror. -/
def AcceptanceNotice.acceptsUnderRule (n : AcceptanceNotice) : Bool := n.servedOnOfferor

/-- Para 3.1 is met. -/
def AcceptanceNotice.compliesWithPD (n : AcceptanceNotice) : Bool :=
  n.servedOnOfferor && n.filed

/-- Modelling choice: para 3.1 adds a duty to file but no sanction, and
r 36.11(1) makes service alone the act of acceptance. A notice served but not
filed still accepts the offer. -/
theorem acceptance_without_filing (n : AcceptanceNotice) (h : n.servedOnOfferor = true) :
    n.acceptsUnderRule = true := h

/-- Every notice that complies with para 3.1 accepts the offer under
r 36.11(1). -/
theorem complies_accepts (n : AcceptanceNotice) (h : n.compliesWithPD = true) :
    n.acceptsUnderRule = true := by
  simp only [AcceptanceNotice.compliesWithPD, Bool.and_eq_true] at h
  exact h.1

/-- Para 3.2: the court's permission to accept is needed when r 36.11(3)
says so (`Part36.Case.permissionNeeded`), and must then be sought in the
way para 3.2 sets. -/
abbrev acceptancePermissionSoughtProperly (c : Part36.Case) (o : Part36.Offer)
    (x : Part36.AcceptanceFacts) (a : Date) (r : PermissionRequest) : Prop :=
  c.permissionNeeded o x a = true → r.proper = true

/-- Para 3.2 with r 36.11(3)(d): an offeree who wants to accept while the
trial is in progress must ask a judge other than the trial judge, unless the
parties agree otherwise. -/
theorem during_trial_other_judge (c : Part36.Case) (o : Part36.Offer) (x : Part36.AcceptanceFacts)
    (a : Date) (h : c.trialInProgress a = true) (route : Route) (alloc : Bool)
    (hp : acceptancePermissionSoughtProperly c o x a ⟨route, ⟨true, alloc⟩, false⟩) : False := by
  have := hp (Part36.permission_needed_during_trial c o x a h)
  cases route <;> cases alloc <;> simp [PermissionRequest.proper, Part36.Judge.isTrialJudge] at this

/-- r 36.11(3)(b) applies on day `a`: r 36.20(3)(b) applies (the offer is
intended to include deductible amounts), the relevant period has expired and
further deductible amounts have been paid to the claimant since the offer. -/
def r36_11_3b (c : Part36.Case) (o : Part36.Offer) (x : Part36.AcceptanceFacts) (a : Date) : Bool :=
  x.r36_20_3b && c.expired o a && x.furtherDeductiblesPaid

/-- Where para 3.3 applies, permission to accept is always needed, so
para 3.2 applies as well. -/
theorem para3_3_needs_permission (c : Part36.Case) (o : Part36.Offer) (x : Part36.AcceptanceFacts)
    (a : Date) (h : r36_11_3b c o x a = true) : c.permissionNeeded o x a = true := by
  simp only [r36_11_3b] at h
  simp [Part36.Case.permissionNeeded, h]

/-- Para 3.3: an application for permission to accept where r 36.11(3)(b)
applies. Sums are in pence; `none` means the figure is not stated. -/
structure DeductiblesApplication where
  /-- (1)(a) the net amount offered in the Part 36 offer. -/
  netAmountOffered : Option Nat
  /-- (1)(b) the deductible amounts that had accrued when the offer was made. -/
  deductiblesAtOffer : Option Nat
  /-- (1)(c) the deductible amounts that have accrued since. -/
  deductiblesSince : Option Nat
  /-- (2) a copy of the current certificate of recoverable benefits
  accompanies the application. -/
  certificateCopy : Bool
  deriving DecidableEq, Repr

/-- Para 3.3 is met. -/
def DeductiblesApplication.complete (d : DeductiblesApplication) : Bool :=
  d.netAmountOffered.isSome && d.deductiblesAtOffer.isSome && d.deductiblesSince.isSome
    && d.certificateCopy

/-- The deductible amounts accrued by the date of the application: those
stated under para 3.3(1)(b) and (c) together. -/
def DeductiblesApplication.totalDeductibles (d : DeductiblesApplication) : Option Nat :=
  match d.deductiblesAtOffer, d.deductiblesSince with
  | some a, some b => some (a + b)
  | _, _ => none

/-- An application that omits the deductible amounts accrued since the
offer never complies with para 3.3. -/
theorem needs_later_deductibles (d : DeductiblesApplication) (h : d.deductiblesSince = none) :
    d.complete = false := by
  simp [DeductiblesApplication.complete, h]

/-! ## The transitional page (`pd_part36b`): offers and payments before 6 April 2007 -/

/-- The day the 2007 Part 36 came into force (S.I. 2006/3435 r 7(1)). -/
def commencement2007 : Date := Date.ofYMD 2007 4 6

/-- Which version of Part 36 governs an offer or payment on a given day. -/
inductive Regime
  /-- Part 36 as in force immediately before 6 April 2007, continued by
  r 7(5)(b) (page paras 4.1–4.2, 4.5). -/
  | pre2007
  /-- The 2007 Part 36 with the modifications in r 7(2)–(4) (page paras 1–3,
  4.4). -/
  | modified2007
  /-- The 2007 Part 36 without modification: an offer made on or after
  6 April 2007. -/
  | rules2007
  deriving DecidableEq, Repr

/-- A Part 36 offer or Part 36 payment. -/
structure OldOffer where
  /-- The day the offer or payment was made. -/
  made : Date
  /-- The day the trial started, if it has. -/
  trialStart : Option Date := none
  deriving DecidableEq, Repr

/-- r 7(5) and page para 4.1: the offer or payment was made less than 21 days
before 6 April 2007.

Modelling choice: "less than 21 days before" is read as fewer than 21 days
between the day of making and 6 April 2007, counting 6 April and not the day
of making. -/
def OldOffer.lateMade (o : OldOffer) : Bool :=
  decide (o.made < commencement2007) && decide (commencement2007.num < o.made.num + 21)

/-- r 7(6) and page para 4.3: the last of the 21 days "from the date that
offer or payment was made".

Modelling choice: the day on which the offer or payment was made is not
counted, so the 21 days end on day `made + 21`. -/
def OldOffer.windowEnd (o : OldOffer) : Date := o.made + 21

/-- r 7(6) and page para 4.5: the trial started within the 21 days. -/
def OldOffer.trialWithinWindow (o : OldOffer) : Bool :=
  o.trialStart.any fun t => decide (t ≤ o.windowEnd)

/-- S.I. 2006/3435 r 7(2)–(6) and page paras 1–4: the regime that governs
the offer or payment on day `d`. Before 6 April 2007 the old Part 36 applies
to everything. -/
def OldOffer.regimeOn (o : OldOffer) (d : Date) : Regime :=
  if d < commencement2007 then .pre2007
  else if o.made < commencement2007 then
    if o.lateMade && (decide (d ≤ o.windowEnd) || o.trialWithinWindow) then .pre2007
    else .modified2007
  else .rules2007

/-- Page para 4.4: once 6 April 2007 has come and the 21 days have expired
without the trial starting, the modified 2007 regime applies to a late-made
offer. -/
theorem after_window_modified (o : OldOffer) (d : Date) (hm : o.made < commencement2007)
    (h0 : commencement2007 ≤ d) (hd : o.windowEnd < d) (ht : o.trialWithinWindow = false) :
    o.regimeOn d = .modified2007 := by
  have hc : ¬ d < commencement2007 := by
    simp only [Date.lt_iff, Date.le_iff] at h0 ⊢; omega
  have hd' : ¬ d ≤ o.windowEnd := by
    simp only [Date.lt_iff, Date.le_iff] at hd ⊢; omega
  simp [OldOffer.regimeOn, hc, hm, hd', ht]

/-- Page paras 1.1–1.2: an offer made 21 days or more before 6 April 2007 is
under the modified 2007 regime from that day. -/
theorem early_offer_modified (o : OldOffer) (d : Date) (hm : o.made < commencement2007)
    (hl : o.lateMade = false) (hd : commencement2007 ≤ d) :
    o.regimeOn d = .modified2007 := by
  have hc : ¬ d < commencement2007 := by
    simp only [Date.lt_iff, Date.le_iff] at hd ⊢; omega
  simp [OldOffer.regimeOn, hc, hm, hl]

/-- r 7(3) and page para 2.1: under the modified regime, the court's
permission is required to accept a pre-2007 offer or payment if the old
Part 36 would have required it. Under the old rules themselves the old
requirement applies as it stands. Whether the old rules required permission
is an input. -/
def permissionToAccept (r : Regime) (oldRulesRequired newRulesRequired : Bool) : Bool :=
  match r with
  | .pre2007 => oldRulesRequired
  | .modified2007 => oldRulesRequired
  | .rules2007 => newRulesRequired

/-- Page para 2.2: for a pre-2007 offer, the permission requirement is the
same before and after 6 April 2007. -/
theorem permission_preserved (old new : Bool) :
    permissionToAccept .pre2007 old new = permissionToAccept .modified2007 old new := rfl

/-- r 7(4) and page paras 3.1–3.3: r 37.3 applies to a Part 36 payment made
before 6 April 2007 as if it had been paid in under a court order. Page
para 3.6: where the offer underlying the payment is accepted without
needing permission, the defendant may be assumed to agree that the money is
used to satisfy the offer. -/
def pre2007PaymentOut (acceptedWithoutPermission courtPermission : Bool) : Part37.PaymentOut :=
  ⟨.courtOrder, acceptedWithoutPermission, acceptedWithoutPermission, courtPermission⟩

/-- Page para 3.6: a pre-2007 Part 36 payment whose offer is accepted without
needing permission may be paid out without the court's permission. -/
theorem pre2007_paid_out_on_acceptance :
    (pre2007PaymentOut true false).mayBePaidOut := by decide

/-- Page para 3.3: otherwise the court's permission is needed to take the
money out. -/
theorem pre2007_needs_permission : ¬ (pre2007PaymentOut false false).mayBePaidOut := by decide

/-- Page para 3.6 with PD 37 para 3.4: the statement of the defendant's
agreement in Court Funds Office form 202 is not needed for a pre-2007
payment. -/
def form202Required (pre2007Payment : Bool) : Bool := !pre2007Payment

/-- A pre-action offer made before 6 April 2007 (r 7(7), page para 5). -/
structure PreActionOffer where
  /-- The offer complied with r 36.10 as in force before 6 April 2007. -/
  compliedWithOldRule : Bool
  /-- The day the offer was made. -/
  made : Date
  /-- The day proceedings were commenced, if they have been. -/
  proceedingsCommenced : Option Date
  deriving DecidableEq, Repr

/-- r 7(7) applies to the offer. -/
def PreActionOffer.covered (o : PreActionOffer) : Bool :=
  o.compliedWithOldRule && decide (o.made < commencement2007)
    && o.proceedingsCommenced.all fun p => decide (o.made < p)

/-- r 7(7)(a) and page para 5.2: the court takes the offer into account when
making any order as to costs. -/
def PreActionOffer.takenIntoAccountOnCosts (o : PreActionOffer) : Bool := o.covered

/-- r 7(7)(b) and page para 5.3: permission is required to accept the offer
on day `a` once proceedings have been commenced. -/
def PreActionOffer.permissionNeeded (o : PreActionOffer) (a : Date) : Bool :=
  o.covered && o.proceedingsCommenced.any fun p => decide (p ≤ a)

/-- Page para 5.4: where proceedings are commenced after 6 April 2007, a
defendant's pre-action money offer does not have to be supported by a
payment into court under old r 36.10(3)(a).

[QA pd36b-para5-4] The page reads "will not an apply".

Modelling choice: "after 6th April 2007" is read as on or after that day;
for proceedings commenced on 6 April 2007 itself the 2007 rules were already
in force. -/
def PreActionOffer.paymentInRequired (o : PreActionOffer) : Bool :=
  o.proceedingsCommenced.any fun p => decide (p < commencement2007)

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- Para 3.2 applied to the example case `Part36.exCase`, whose trial runs
from 3 June to 7 June 2024. An acceptance on 5 June 2024 needs permission
(r 36.11(3)(d)). -/
example : Part36.exCase.permissionNeeded Part36.exOffer {} (ymd 2024 6 5) = true := by decide

/-- A request to a judge who is not the trial judge, made by Part 23
application, is proper. -/
example : (PermissionRequest.mk .part23Application ⟨false, false⟩ false).proper = true := rfl

/-- An offer made on Tuesday 20 March 2007, 17 days before 6 April 2007.
The 21 days end on Tuesday 10 April 2007. The old Part 36 governs it to that
day, and the modified 2007 regime from 11 April 2007. -/
example : (OldOffer.mk (ymd 2007 3 20) none).windowEnd = ymd 2007 4 10 := by decide
example : (OldOffer.mk (ymd 2007 3 20) none).lateMade = true := by decide
example : (OldOffer.mk (ymd 2007 3 20) none).regimeOn (ymd 2007 4 10) = .pre2007 := by decide
example : (OldOffer.mk (ymd 2007 3 20) none).regimeOn (ymd 2007 4 11) = .modified2007 := by decide

/-- The weekdays named in these examples. -/
example : (ymd 2007 3 20).weekday = .tuesday ∧ (ymd 2007 4 10).weekday = .tuesday ∧
    (ymd 2007 4 2).weekday = .monday ∧ (ymd 2007 3 15).weekday = .thursday ∧
    (ymd 2007 3 16).weekday = .friday := by decide

/-- If the trial in that case started on Monday 2 April 2007, the old rules
continue to apply after 10 April (page para 4.5). -/
example : (OldOffer.mk (ymd 2007 3 20) (some (ymd 2007 4 2))).regimeOn (ymd 2007 5 1) = .pre2007 := by
  decide

/-- An offer made on Thursday 15 March 2007 is 22 days before 6 April 2007,
so r 7(5) does not apply and the modified regime governs it from 6 April. -/
example : (OldOffer.mk (ymd 2007 3 15) none).lateMade = false := by decide
example : (OldOffer.mk (ymd 2007 3 15) none).regimeOn (ymd 2007 4 6) = .modified2007 := by decide

/-- An offer made on Friday 16 March 2007 is 21 days before 6 April 2007:
not "less than 21 days", so r 7(5) does not apply. -/
example : (OldOffer.mk (ymd 2007 3 16) none).lateMade = false := by decide
example : (OldOffer.mk (ymd 2007 3 17) none).lateMade = true := by decide

/-- A pre-action offer is made on 1 February 2007 and proceedings are issued
on 2 May 2007. Acceptance on 1 June 2007 needs permission, and no payment
into court was required. -/
example : (PreActionOffer.mk true (ymd 2007 2 1) (some (ymd 2007 5 2))).permissionNeeded (ymd 2007 6 1)
    = true := by decide
example : (PreActionOffer.mk true (ymd 2007 2 1) (some (ymd 2007 5 2))).paymentInRequired = false := by
  decide

end PD36
end CPR
