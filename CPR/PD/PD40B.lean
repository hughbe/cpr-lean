import CPR.Part40.Main
import CPR.Part25.PaymentsAndSecurity
import CPR.Part52.Main
import CPR.Part06.Service
import CPR.Part44.Orders

/-!
# Practice Direction 40B: Judgments and Orders

Supplements CPR Part 40.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part40/pd_part40b>,
page "Updated: Sunday, 1 October 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para      | Subject                                                     | Status |
|-----------|-------------------------------------------------------------|--------|
| 1.1       | Rules 40.2 and 40.3 (pointer)                               | structural |
| 1.2–1.4   | 7 days to file a party's draft, a draft to be checked, or agreed terms | formalised (1.2 linked to `Part40.filedInTime`) |
| 1.5       | Court-drawn orders whose terms are to be agreed             | structural |
| 2.1–2.3   | Deeds or documents under an order; settling their form      | formalised |
| 3.1–3.2   | Consent orders sealed by a court officer                    | formalised (linked to `Part40.ConsentOrder.officerMayEnter`) |
| 3.3       | Consent orders outside r 40.6(2)                            | formalised |
| 3.4       | Form of consent orders                                      | formalised (linked to `Part40.ConsentOrder.formComplete`) |
| 3.5       | Tomlin orders: payment out and costs in the body            | formalised |
| 4.1–4.5   | Correction of errors (slip rule)                            | formalised (linked to `Part40.mayCorrect`) |
| 5.1–5.2   | Compensation recovery: preamble and balance                 | formalised |
| 6.1–6.4   | Interim payments: balance or repayment                      | formalised (6.4 linked to `Part25.overpaid`) |
| 7.1–7.2   | Statement as to service of the claim form                   | formalised |
| 8.1–8.2   | Orders requiring an act: time and unless orders             | formalised |
| 9         | Contempt: pointer to Part 81                                | structural |
| 10        | Judgment in a foreign currency                              | formalised |
| 11.1–11.2 | Costs (pointers to PD 44, r 47.20, r 44.10(1))              | structural |
| 12        | Judgments payable by instalments                            | formalised |
| 13.1–13.3 | Making a Supreme Court order an order of the High Court     | formalised |
| 14.1–14.3 | Forms of trial judgment; preamble                           | formalised |
| 14.4      | Statement that Convention rights were infringed             | formalised (linked to `Part52.Subject`) |
| For information about | Pointers to Parts 21, 36, 37, 41 and PDs        | structural |

Counts: 16 formalised, 0 partial, 5 structural, 0 omitted.

Money is in pence. The 7-day periods are over 5 days, so every day counts
(r 2.8(4) does not apply).

## Source check

The rules cited (rr 3.2, 25.20(6), (8), 36.20(1)(e), 40.2, 40.3(2)(b),
(3)(a), (b), 40.6(2), (3)(b)(ii), (7), 44.10(1), 47.20, 81.4(2)(e)) and
r 52.3(1)(a) are read from legislation.gov.uk, up to date to 14 December
2026. Footnotes 1 to 7
are correct. Points in the text:

* [QA pd40b-fn8] Footnote 8, against para 4.1 (correction of an accidental
  slip or omission), cites "Rule 40.10". r 40.10 deals with default
  judgment against a State. The slip rule is r 40.12. See `mayCorrect`.
* [QA pd40b-fn9] Footnote 9, against "In a final judgment" in para 6.1,
  reads "As in Note 9 above.", so the footnote refers to itself.
* [QA pd40b-para5-1a] Para 5.1A opens a bracket at "(as modified by
  Schedule 1 to the Social Security (Recovery of Benefits)(Lump Sum
  Payments) Regulations 2008" and does not close it.
* [QA pd40b-para7-1] Para 7.1 reads "application should made to the trial
  judge"; the word "be" is missing.
* [QA pd40b-para9] Para 9 says r 81.4(2)(e) requires a statement "that an
  order allegedly breached or disobeyed included a penal notice". Since
  6 April 2024 (S.I. 2024/106 r 11(2)) r 81.4(2)(e) requires a statement of
  "whether a penal notice had been added to the front of" the order. See
  `penalNoticeStatement`.
* [QA pd40b-para11-2] Para 11.2 says r 44.10(1) "provides that if an order
  makes no mention of costs, none are payable in respect of the proceedings
  to which it relates". r 44.10(1)(a) is a general rule "subject to
  paragraphs (2) and (3)", applies "in relation to that order", and
  r 44.10(2) deems three kinds of order to include an order for the
  applicant's costs in the case. See `para11_2Description`.
* [QA pd40b-para6-3] The opening words of para 6.3 end "in a preamble;" and
  those of para 14.1 end "may be used;", where a colon is meant.
* [QA pd40b-para14-4] Para 14.4(iii) reads "a secure accommodation order
  made under section 25 of the Children Act 1989". r 52.3(1)(a)(iii), which
  lists the same three subjects, has since 1 October 2017 (S.I. 2017/889
  r 6(a)) read "section 25 of the Children Act 1989 or section 119 of the
  Social Services and Well-being (Wales) Act 2014". See
  `para14_4CoversBasis`.

The example in para 8.2(1), "4.00 p.m. on Friday, January 22, 1999", names
a day that was a Friday (see the `decide` example below).
-/

namespace CPR
namespace PD40B

open Date Part02 Part06

/-! ## Paras 1.2–1.4: drawing up and filing -/

/-- **Para 1.2**: a party ordered or permitted to draw up an order files it
for sealing within 7 days of the order or permission. -/
abbrev filedForSealingInTime (cal : Calendar) (orderedOn filedOn : Date) : Prop :=
  withinDaysAfter cal 7 orderedOn filedOn

/-- Para 1.2 restates r 40.3(3)(a): the two time limits are the same. -/
theorem para1_2_is_rule40_3 (cal : Calendar) (o f : Date) :
    filedForSealingInTime cal o f ↔ Part40.filedInTime cal o f := Iff.rfl

/-- Para 1.2, second sentence (r 40.3(3)(b)): if the party fails to file in
time, any other party may draw the order up and file it. -/
abbrev otherPartyMayFile (cal : Calendar) (orderedOn : Date) (filedOn : Option Date)
    (today : Date) : Prop :=
  Part40.otherPartyMayDraw cal orderedOn filedOn today

/-- **Para 1.3**: where the court directs under r 40.3(2)(a) that a
party's draft be checked before sealing, the draft is filed, with a request
that it be checked, within 7 days of the date the order was made. -/
abbrev draftForCheckingInTime (cal : Calendar) (madeOn filedOn : Date) (requestMade : Bool) :
    Prop :=
  withinDaysAfter cal 7 madeOn filedOn ∧ requestMade = true

/-- **Para 1.4**: where the court directs under r 40.3(2)(b) that the
parties file an agreed statement of the terms of an order the court is to
draw up, they do so no later than 7 days from the date the order was made,
unless the court directs otherwise. -/
abbrev agreedTermsInTime (cal : Calendar) (madeOn filedOn : Date) (courtDirectsOtherwise : Bool) :
    Prop :=
  courtDirectsOtherwise = true ∨ withinDaysAfter cal 7 madeOn filedOn

/-- Para 1.5: how the court may seek agreement to a court-drawn order. -/
inductive AgreementRoute
  /-- (1) draft sent for the parties to endorse their agreement and return. -/
  | endorseAndReturn
  /-- (2) draft sent with notice of an appointment to agree the terms. -/
  | appointment
  deriving DecidableEq, Repr

/-! ## Para 2: deeds and documents under an order -/

/-- Para 2.1: what an order directing a deed or document to be prepared,
executed or signed states. -/
structure DeedDirection where
  /-- (1) the person who is to prepare the deed or document. -/
  statesPreparer : Bool
  /-- Whether the deed or document is to be approved. -/
  toBeApproved : Bool
  /-- (2) the person who is to approve it. -/
  statesApprover : Bool
  deriving DecidableEq, Repr

/-- **Para 2.1**: the order states the preparer and, where approval is
needed, the approver. -/
def DeedDirection.complete (d : DeedDirection) : Bool :=
  d.statesPreparer && (!d.toBeApproved || d.statesApprover)

/-- Para 2.3: who settles the form of the deed or document where the
parties cannot agree and a party applies under Part 23 (para 2.2). -/
inductive Settler
  /-- (1) the judge. -/
  | judge
  /-- (2)(a) a master. -/
  | master
  /-- (2)(b) a district judge. -/
  | districtJudge
  /-- (2)(c) a conveyancing counsel of the Senior Courts. -/
  | conveyancingCounsel
  deriving DecidableEq, Repr

/-- Para 2.2: an application to settle the form arises only where the
parties cannot agree it. -/
def maySettleApplication (partiesAgreed : Bool) : Bool := !partiesAgreed

/-! ## Para 3: consent orders -/

/-- **Para 3.1**: the court officer may enter and seal a consent judgment
or order of a type listed in r 40.6(3) only if (1) no party is a litigant
in person and (2) no approval of the court is required. -/
abbrev officerMaySeal (c : Part40.ConsentOrder) : Prop :=
  c.kind.inParagraph3 = true ∧ c.litigantInPerson = false ∧ c.approvalRequired = false

/-- Para 3.1 states the same conditions as r 40.6(2). -/
theorem para3_1_is_rule40_6_2 (c : Part40.ConsentOrder) : officerMaySeal c ↔ c.officerMayEnter :=
  Iff.rfl

/-- Para 3.2 (with r 3.2): a court officer may refer an unclear or
incorrect consent order to a judge. -/
def mayReferToJudge (unclearOrIncorrect : Bool) : Bool := unclearOrIncorrect

/-- Para 3.3: what is filed where the consent order is outside r 40.6(2). -/
structure OutsideRule40_6_2 where
  /-- (1) an application notice asking for an order in the agreed terms. -/
  applicationNotice : Bool
  /-- (1) the draft judgment or order filed with it. -/
  draftFiled : Bool
  /-- (2) the draft leaves room for the judge's name and judicial title. -/
  roomForJudgeName : Bool
  deriving DecidableEq, Repr

/-- **Para 3.3** is met: the application notice "should" be filed with the
draft, and the draft "must" leave room for the judge's name. -/
def OutsideRule40_6_2.complies (x : OutsideRule40_6_2) : Bool :=
  x.applicationNotice && x.draftFiled && x.roomForJudgeName

/-- Para 3.3 applies exactly where the consent order must go to the court
under r 40.6(5). -/
theorem para3_3_applies (c : Part40.ConsentOrder) (h : ¬ officerMaySeal c) : c.mustApplyToCourt :=
  h

/-- **Para 3.4**: a consent order is drawn in the agreed terms, marked
"By Consent", and signed by the solicitors or counsel for each party or by
a litigant in person. -/
def para3_4Form (agreedTerms byConsent signed : Bool) : Bool := agreedTerms && byConsent && signed

/-- Para 3.4 restates r 40.6(7). -/
theorem para3_4_is_rule40_6_7 (c : Part40.ConsentOrder) :
    para3_4Form c.agreedTerms c.byConsent c.signedByEach = c.formComplete := rfl

/-- Para 3.5: a Tomlin order (r 40.6(3)(b)(ii)) whose terms are in a
schedule. -/
structure TomlinOrder where
  termsInSchedule : Bool
  /-- (1) a direction for payment of money out of court. -/
  hasPaymentOut : Bool
  /-- (2) a direction for payment and assessment of costs. -/
  hasCostsDirection : Bool
  /-- Where those directions appear: `true` if in the body of the order. -/
  paymentOutInBody : Bool
  costsInBody : Bool
  deriving DecidableEq, Repr

/-- **Para 3.5**: directions for payment out and for costs belong in the
body of the order, not in the schedule. -/
def TomlinOrder.complies (t : TomlinOrder) : Bool :=
  !t.termsInSchedule ||
    ((!t.hasPaymentOut || t.paymentOutInBody) && (!t.hasCostsDirection || t.costsInBody))

/-! ## Para 4: correction of errors -/

/-- **Para 4.1**: a party may apply for an accidental slip or omission to be
corrected. The power is r 40.12.

[QA pd40b-fn8] Footnote 8 to para 4.1 cites "Rule 40.10", which concerns
default judgment against a State; the slip rule is r 40.12
(`Part40.mayCorrect`). -/
abbrev mayCorrect (e : Part40.ErrorKind) (days : Nat) : Prop := Part40.mayCorrect e days

/-- Para 4.2: the grounds on which an application may be dealt with
without a hearing. -/
structure PaperGrounds where
  /-- (1) the applicant so requests. -/
  applicantRequests : Bool
  /-- (2) the parties consent. -/
  partiesConsent : Bool
  /-- (3) the court does not consider a hearing appropriate. -/
  hearingInappropriate : Bool
  deriving DecidableEq, Repr

/-- **Para 4.2**: the application may be dealt with without a hearing. -/
def PaperGrounds.withoutHearing (g : PaperGrounds) : Bool :=
  g.applicantRequests || g.partiesConsent || g.hearingInappropriate

/-- **Para 4.3** (with r 40.12(2)): the judge may deal with the application
without notice where the slip or omission is obvious; otherwise the judge
may direct notice to the other parties. -/
def mayDealWithoutNotice (obvious : Bool) : Bool := obvious

/-- A judge's change of mind is not an accidental slip, so para 4 gives no
route to it. -/
theorem no_change_of_mind (n : Nat) : ¬ mayCorrect .changeOfMind n :=
  Part40.slip_rule_not_for_substance _ n (Or.inl rfl)

/-! ## Para 5: compensation recovery -/

/-- Para 5.1: one head of damage in Schedule 2 to the Social Security
(Recovery of Benefits) Act 1997, in pence. -/
structure Head where
  /-- The amount awarded under the head. -/
  awarded : Nat
  /-- The recoverable benefits in column 2 set against that head. -/
  benefits : Nat
  deriving DecidableEq, Repr

/-- Para 5.1: the amount under a head after reduction under s 8 of and
Schedule 2 to the 1997 Act. A head is never reduced below nil.

Modelling choice: the reduction under each head is the benefits listed
against it, capped at the amount awarded under that head; benefits do not
carry over to other heads. -/
def Head.reduced (h : Head) : Nat := h.awarded - h.benefits

/-- Sum of a list of pence. -/
def total (l : List Nat) : Nat := l.foldr (· + ·) 0

/-- **Para 5.2**: the balance for which judgment is entered and paid. -/
def compensationBalance (heads : List Head) : Nat := total (heads.map Head.reduced)

theorem reduced_le (h : Head) : h.reduced ≤ h.awarded := Nat.sub_le _ _

/-- The balance never exceeds the total awarded. -/
theorem balance_le_awarded (heads : List Head) :
    compensationBalance heads ≤ total (heads.map Head.awarded) := by
  induction heads with
  | nil => simp [compensationBalance, total]
  | cons h t ih =>
    simp only [compensationBalance, total, List.map_cons, List.foldr_cons] at ih ⊢
    exact Nat.add_le_add (reduced_le h) ih

/-- Para 5.1: the preamble states, for each head, the amount awarded and
the amount by which it is reduced. -/
def preambleLine (h : Head) : Nat × Nat := (h.awarded, h.awarded - h.reduced)

/-! ## Para 6: interim payments -/

/-- What the final judgment provides after interim payments (pence). -/
inductive InterimOutcome
  /-- Paras 6.1–6.2: judgment for the balance. -/
  | balance (amount : Nat)
  /-- Paras 6.3–6.4: an order for repayment of the overpayment under
  r 25.20(6), with interest under r 25.20(8). -/
  | repayment (amount : Nat)
  /-- Interim payments equal to the award: nothing further to pay.

  Modelling choice: para 6.1 deals with interim payments "less than the
  total amount awarded" and para 6.3 with payments "more than" it. Neither
  mentions payments equal to the award; the model then gives neither a
  balance nor a repayment. -/
  | nothing
  deriving DecidableEq, Repr

/-- **Paras 6.1–6.4**: the total awarded is reduced by the total of the
interim payments. -/
def interimOutcome (awarded : Nat) (interims : List Nat) : InterimOutcome :=
  let paid := total interims
  if paid < awarded then .balance (awarded - paid)
  else if awarded < paid then .repayment (Part25.overpaid paid awarded)
  else .nothing

/-- Interest on an overpayment is available under r 25.20(8) exactly in the
para 6.3 case. -/
theorem repayment_interest (awarded : Nat) (interims : List Nat) (n : Nat)
    (h : interimOutcome awarded interims = .repayment n) :
    Part25.mayAwardInterestOnOverpayment (total interims) awarded := by
  unfold interimOutcome at h
  simp only at h
  split at h
  · cases h
  · split at h
    · assumption
    · cases h

/-- The balance plus the interim payments equals the total awarded. -/
theorem balance_adds_up (awarded : Nat) (interims : List Nat) (n : Nat)
    (h : interimOutcome awarded interims = .balance n) : n + total interims = awarded := by
  unfold interimOutcome at h
  simp only at h
  split at h
  · cases h; omega
  · split at h <;> cases h

/-- Para 6.1 and 6.3: what the preamble states.

[QA pd40b-para6-3] The opening words of para 6.3 end "in a preamble;" and
those of para 14.1 end "may be used;". Para 6.1, in the same words as
para 6.3, ends with a colon. -/
structure InterimPreamble where
  /-- (1) the total amount awarded by the judge. -/
  statesTotal : Bool
  /-- (2) the amount and date of each interim payment. -/
  statesAmountsAndDates : Bool
  deriving DecidableEq, Repr

def InterimPreamble.complete (p : InterimPreamble) : Bool := p.statesTotal && p.statesAmountsAndDates

/-! ## Para 7: statement as to service of the claim form -/

/-- **Paras 7.1–7.2**: a statement of where and how the claim form was
served appears in the preamble to the judgment as entered only if a party
applied to the trial judge when judgment was given and the judge so
ordered. -/
def serviceStatementIncluded (appliedAtJudgment judgeOrdered : Bool) : Bool :=
  appliedAtJudgment && judgeOrdered

/-! ## Para 8: orders requiring an act to be done -/

/-- Para 8.1: an order that requires an act to be done. -/
structure ActOrder where
  /-- The order is for the payment of money (outside para 8.1). -/
  moneyOrder : Bool
  /-- The order specifies the time for doing the act. -/
  specifiesTime : Bool
  deriving DecidableEq, Repr

/-- **Para 8.1**: an order requiring an act (other than payment of money)
must specify the time within which the act is to be done. -/
def ActOrder.complies (o : ActOrder) : Bool := o.moneyOrder || o.specifiesTime

/-- Para 8.2: the two forms of unless order. -/
inductive UnlessDeadline
  /-- Example (1): a stated time on a stated date. -/
  | fixed (at_ : Instant)
  /-- Example (2): within a number of days of service of the order. -/
  | daysAfterService (days : Nat) (servedOn : Date)
  deriving DecidableEq, Repr

/-- Para 8.2: the act done at instant `i` meets the deadline in the unless
order, so the sanction does not take effect. -/
abbrev UnlessDeadline.met (cal : Calendar) (u : UnlessDeadline) (i : Instant) : Prop :=
  match u with
  | .fixed t => i.date.num < t.date.num ∨ (i.date = t.date ∧ i.minute ≤ t.minute)
  | .daysAfterService n s => withinDaysAfter cal n s i.date

/-- Para 8.2, last sentence: example (1), a fixed date and time, should be
used wherever possible. -/
def UnlessDeadline.preferred : UnlessDeadline → Bool
  | .fixed _ => true
  | .daysAfterService _ _ => false

/-! ## Para 9: contempt -/

/-- Para 9 (r 81.4(2)(e)): the statement a contempt application makes about
the penal notice.

[QA pd40b-para9] Para 9 says the statement is that the order "included a
penal notice". Since 6 April 2024 r 81.4(2)(e) requires a statement of
"whether a penal notice had been added to the front of" the order, so the
statement may say that none was added. -/
inductive PenalNoticeStatement
  | addedToFront
  | notAdded
  deriving DecidableEq, Repr

/-- Under the current r 81.4(2)(e) either statement satisfies the
requirement; the para 9 description allows only the first. -/
def penalNoticeStatement (_ : PenalNoticeStatement) : Bool := true

def para9Description : PenalNoticeStatement → Bool
  | .addedToFront => true
  | .notAdded => false

/-- [QA pd40b-para9] The two descriptions give different results where no
penal notice was added to the order. -/
theorem para9_differs :
    penalNoticeStatement .notAdded = true ∧ para9Description .notAdded = false := ⟨rfl, rfl⟩

/-! ## Para 11.2: orders that do not mention costs -/

/-- Para 11.2 on its words: r 44.10(1) "provides that if an order makes no
mention of costs, none are payable in respect of the proceedings to which
it relates".

[QA pd40b-para11-2] r 44.10(1)(a) states a general rule "subject to
paragraphs (2) and (3)", and r 44.10(2) deems an order granting permission
to appeal, an order granting permission to apply for judicial review, and
any other order sought on an application without notice to include an
order for the applicant's costs in the case
(`Part44.SilentOrderKind.effect`). -/
def para11_2Description (_ : Part44.SilentOrderKind) : Part44.SilentEffect := .noEntitlement

/-- [QA pd40b-para11-2] For an order granting permission to appeal that does
not mention costs, para 11.2 and r 44.10(2) give different results. -/
theorem para11_2_omits_deemed_orders :
    para11_2Description .permissionToAppeal ≠
      Part44.SilentOrderKind.permissionToAppeal.effect := by decide

/-- For an order outside r 44.10(2), para 11.2 states the effect of
r 44.10(1)(a). -/
theorem para11_2_matches_general_rule :
    para11_2Description .other = Part44.SilentOrderKind.other.effect := rfl

/-! ## Para 10: foreign currency -/

/-- **Para 10**: a judgment in a foreign currency orders payment of the sum
in that currency or its sterling equivalent at the time of payment. -/
structure ForeignCurrencyOrder where
  statesForeignSum : Bool
  sterlingEquivalentAtPayment : Bool
  deriving DecidableEq, Repr

def ForeignCurrencyOrder.inForm (o : ForeignCurrencyOrder) : Bool :=
  o.statesForeignSum && o.sterlingEquivalentAtPayment

/-! ## Para 12: judgments paid by instalments -/

/-- Para 12: what an instalment judgment sets out. -/
structure InstalmentJudgment where
  /-- (1) the total amount of the judgment. -/
  statesTotal : Bool
  /-- (2) the amount of each instalment. -/
  statesInstalment : Bool
  /-- (3) the number of instalments and the date each is to be paid. -/
  statesNumberAndDates : Bool
  /-- (4) to whom the instalments are to be paid. -/
  statesPayee : Bool
  deriving DecidableEq, Repr

def InstalmentJudgment.complete (j : InstalmentJudgment) : Bool :=
  j.statesTotal && j.statesInstalment && j.statesNumberAndDates && j.statesPayee

/-- The instalments stated (pence) add up to the total stated. -/
def instalmentsAddUp (totalAmount : Nat) (instalments : List Nat) : Bool :=
  total instalments == totalAmount

/-! ## Para 13: Supreme Court orders -/

/-- Para 13.2: the evidence in support of an application to make an order
of the Supreme Court an order of the High Court. -/
structure SupremeCourtEvidence where
  /-- (1) details of the order appealed to the Supreme Court. -/
  orderAppealed : Bool
  /-- (2) details of the Supreme Court's order, with a copy annexed. -/
  supremeCourtOrderWithCopy : Bool
  /-- (3) a copy of the Registrar's certificate of assessment of the costs of
  the appeal. -/
  costsCertificate : Bool
  deriving DecidableEq, Repr

def SupremeCourtEvidence.complete (e : SupremeCourtEvidence) : Bool :=
  e.orderAppealed && e.supremeCourtOrderWithCopy && e.costsCertificate

/-- **Para 13.1**: the application may be made without notice unless the
court directs otherwise. -/
def noticeRequired (courtDirectsNotice : Bool) : Bool := courtDirectsNotice

/-- Para 13.3: the order is in form PF68. -/
def supremeCourtOrderForm : String := "PF68"

/-! ## Para 14: forms of trial judgment -/

/-- Para 14.1: how the trial was conducted. -/
inductive TrialKind
  | judgeAlone
  | judgeWithJury
  | masterOrDistrictJudge
  | tcc
  deriving DecidableEq, Repr

/-- **Para 14.1**: the general form for each kind of trial (form 47, with
any necessary modifications, for the Technology and Construction Court). -/
def TrialKind.form : TrialKind → Nat
  | .judgeAlone => 45
  | .judgeWithJury => 46
  | .masterOrDistrictJudge => 47
  | .tcc => 47

/-- Para 14.3: a trial judgment against an estate uses form 49. -/
def estateForm : Nat := 49

/-- Para 14.2: the matters a trial judgment sets out in a preamble, in
addition to those in paras 5, 6 and 7. -/
structure TrialPreamble where
  jury : Bool
  personalInjury : Bool
  /-- (1) questions put to the jury and their answers. -/
  juryQuestions : Bool
  /-- (2) the jury's findings and whether unanimous or by a majority. -/
  juryFindings : Bool
  /-- (3) orders made during the trial about the use of evidence. -/
  evidenceOrders : Bool
  /-- (4) matters agreed about liability, contribution or damages. -/
  agreedMatters : Bool
  /-- (5) the judge's findings on each head of damage. -/
  findingsPerHead : Bool
  deriving DecidableEq, Repr

/-- **Para 14.2**: the jury matters are needed only where there was a jury,
and the findings on each head only in a personal injury case. -/
def TrialPreamble.complete (p : TrialPreamble) : Bool :=
  (!p.jury || (p.juryQuestions && p.juryFindings)) && p.evidenceOrders && p.agreedMatters
    && (!p.personalInjury || p.findingsPerHead)

/-- **Para 14.4**: the subjects of an application or appeal on which a
court ordering release states that Convention rights were infringed. They
are the three subjects that r 52.3(1)(a)(i)–(iii) excepts from the
permission requirement, in the words those sub-paragraphs had before
1 October 2017. -/
def para14_4Subject : Part52.Subject → Bool
  | .other => false
  | _ => true

/-- The enactment under which a secure accommodation order is made. -/
inductive SecureAccommodationBasis
  /-- Section 25 of the Children Act 1989. -/
  | childrenAct1989
  /-- Section 119 of the Social Services and Well-being (Wales) Act 2014. -/
  | walesAct2014
  deriving DecidableEq, Repr

/-- r 52.3(1)(a)(iii): an order under either enactment is within the
exception. -/
def rule52_3CoversBasis (_ : SecureAccommodationBasis) : Bool := true

/-- Para 14.4(iii) on its words: "a secure accommodation order made under
section 25 of the Children Act 1989".

[QA pd40b-para14-4] Para 14.4(iii) does not mention section 119 of the
Social Services and Well-being (Wales) Act 2014, which r 52.3(1)(a)(iii)
has included since 1 October 2017 (S.I. 2017/889 r 6(a)). -/
def para14_4CoversBasis : SecureAccommodationBasis → Bool
  | .childrenAct1989 => true
  | .walesAct2014 => false

/-- [QA pd40b-para14-4] An order under section 119 of the 2014 Act is within
r 52.3(1)(a)(iii) and outside the words of para 14.4(iii). -/
theorem para14_4_omits_wales_orders :
    rule52_3CoversBasis .walesAct2014 = true ∧ para14_4CoversBasis .walesAct2014 = false :=
  ⟨rfl, rfl⟩

/-- Para 14.4: the judgment or order should state that the person's
Convention rights were infringed where the court orders release on that
ground. -/
def statementExpected (s : Part52.Subject) (ordersRelease rightsInfringed : Bool) : Bool :=
  para14_4Subject s && ordersRelease && rightsInfringed

/-- Para 14.4, last sentence: a failure to make the statement does not
prevent another court deciding the matter. -/
def failureBarsOtherCourt (_statementMade : Bool) : Bool := false

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- Para 8.2(1): 22 January 1999 was a Friday. -/
example : (ymd 1999 1 22).weekday = .friday := by decide

/-- Under an unless order requiring a list of documents by 4.00 p.m. on Friday
22 January 1999, service at 3.59 p.m. that day avoids the sanction and
service at 4.01 p.m. does not. -/
example : UnlessDeadline.met ew (.fixed (Instant.at (ymd 1999 1 22) 16 0))
    (Instant.at (ymd 1999 1 22) 15 59) := by decide
example : ¬ UnlessDeadline.met ew (.fixed (Instant.at (ymd 1999 1 22) 16 0))
    (Instant.at (ymd 1999 1 22) 16 1) := by decide

/-- Para 8.2(2): where the order says "within 14 days of service of this
order" and is served on Monday 1 February 2027, the last day is Monday
15 February. -/
example : UnlessDeadline.met ew (.daysAfterService 14 (ymd 2027 2 1))
    (Instant.at (ymd 2027 2 15) 17 0) := by decide
example : ¬ UnlessDeadline.met ew (.daysAfterService 14 (ymd 2027 2 1))
    (Instant.at (ymd 2027 2 16) 9 0) := by decide

/-- Para 1.2: where a party is ordered on Thursday 23 December 2027 to draw up
an order, the 7 days include Christmas and the bank holidays, so the last day is Thursday
30 December. -/
example : filedForSealingInTime ew (ymd 2027 12 23) (ymd 2027 12 30) := by decide
example : ¬ filedForSealingInTime ew (ymd 2027 12 23) (ymd 2027 12 31) := by decide

/-- Para 6: where £50,000 is awarded after interim payments of £10,000 and
£5,000, judgment is for the balance of £35,000. -/
example : interimOutcome 5000000 [1000000, 500000] = .balance 3500000 := by decide

/-- Para 6.3–6.4: where £20,000 is awarded after interim payments of £25,000,
the order is for repayment of £5,000. -/
example : interimOutcome 2000000 [2500000] = .repayment 500000 := by decide

/-- Para 5: where £30,000 is awarded for loss of earnings against £12,000 of
benefits, and £4,000 for care against £6,000 of benefits, the care head is
reduced to nil, not below, and the balance is £18,000. -/
example : compensationBalance [⟨3000000, 1200000⟩, ⟨400000, 600000⟩] = 1800000 := by decide

end PD40B
end CPR
