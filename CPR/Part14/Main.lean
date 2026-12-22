import CPR.Part02.Time

/-!
# CPR Part 14: Admissions

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/14>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part14>
(page "Updated: Sunday, 1 October 2023"; this is the Part as substituted with
effect from 1 October 2023).

| Rule | Subject | Status |
|---|---|---|
| r 14.1 | Pre-action admissions: making, withdrawing before commencement, judgment / permission after | formalised |
| r 14.2(1)–(3) | Admissions after commencement; kinds of money admission; offers | formalised |
| r 14.2(4)–(5) | When the claimant may request judgment; court must enter it | formalised |
| r 14.2(6)–(9) | Amount and terms of payment of the judgment, incl. dates already passed | formalised |
| r 14.2(10) | Child / protected party: approval under r 21.10 | structural |
| r 14.2(11) | Permission needed to amend or withdraw an admission | formalised |
| r 14.3 | Withdrawal of pre-action admissions in RTA, EL/PL and RTA Small Claims Protocol cases | formalised (para 8.9 of the RTA Small Claims Protocol taken as an input) |
| r 14.4 | Application for judgment on an admission; continuing as to the balance | partial (the judgment the court gives is a discretion; only when the r 14.4(2) notice is available is modelled) |
| r 14.5 | Factors on an application for permission to withdraw | structural |
| r 14.6 | Time to pay: notice contents, court-officer determination up to £50,000, 14-day re-determination, variation | formalised (r 14.6(6) structural) |
| r 14.7 | CNBC requests for an amount to be decided: transfer to preferred hearing centre | formalised |

Counts: 8 formalised, 1 partial, 2 structural (r 14.2(10), r 14.5), 0 omitted.

PD 27B para 1.9(3) refers to an application to withdraw a pre-action
admission "in accordance with rule 14.1B and Part 23". Part 14 as
substituted from 1 October 2023 has no r 14.1B, and withdrawal of an
admission made under the RTA Small Claims Protocol is governed by r 14.3
[QA pd27b-para1-9-3]. PD 27B is modelled in `CPR/PD/PD27B/`, where
`PD27B.withdrawalUnderPara1_9` gives the para 1.9(3) withdrawal as a
`Part14.Withdrawal`.

Note on "the time for admitting": the current Part 14 sets **no** period
within which an admission must be made. The former r 14.2 ("Period for
making an admission"), which allowed "14 days after service of the
particulars" or, where no particulars were to follow, "14 days after service
of the claim form", is not in the substituted text. The
only 14-day period in the Part is r 14.6(5) (request for re-determination),
which is formalised below. Money is in pence throughout.

## Source check

The definitive text is
<https://www.legislation.gov.uk/uksi/1998/3132/part/14> ("up to date with all
changes known to be in force on or before 14 December 2026"; Part 14 as
substituted by S.I. 2023/788, Sch. 1, from 1 October 2023, with no later
amendment). The page's "outstanding changes" box lists only the insertion of
rr 77.1A(c) and 77.2A by S.I. 2026/97, which do not touch Part 14. No
differences of substance from the justice.gov.uk text. In particular, on
legislation.gov.uk the current Part 14 sets no
period for making an admission; the only 14-day period is r 14.6(5).
-/

namespace CPR
namespace Part14

open Date Part02

/-! ## r 14.1 and r 14.3: pre-action admissions and their withdrawal -/

/-- The pre-action protocols named in r 14.3(1). -/
inductive Protocol
  /-- r 14.3(1)(a): Low Value Personal Injury Claims in Road Traffic Accidents. -/
  | rta
  /-- r 14.3(1)(b): Low Value Personal Injury (Employers' Liability and Public
  Liability) Claims. -/
  | elpl
  /-- r 14.3(1)(c): Personal Injury Claims below the Small Claims Limit in Road
  Traffic Accidents. -/
  | rtaSmallClaims
  deriving DecidableEq, Repr

/-- When and how an admission was made. -/
inductive AdmissionMade
  /-- r 14.1(1)(a): a pre-action admission, in a case governed by one of the
  r 14.3 protocols (`some p`) or not (`none`). -/
  | preAction (protocol : Option Protocol)
  /-- r 14.2(1): an admission made after commencement of proceedings. -/
  | afterCommencement
  deriving DecidableEq, Repr

/-- The facts relevant to whether an admission may be withdrawn. -/
structure Withdrawal where
  made : AdmissionMade
  /-- Has the withdrawal been attempted after commencement of proceedings? -/
  afterCommencement : Bool
  /-- The withdrawal is by notice in writing (rr 14.1(1), 14.3(2), 14.3(4)). -/
  noticeInWriting : Bool
  /-- The admission withdrawn is an admission of causation (r 14.3(2)). -/
  ofCausation : Bool
  /-- r 14.3(2)(a)(i): the withdrawal is made during the initial consideration
  period (or any extension of it) as defined by the RTA or EL/PL Protocol. -/
  withinInitialConsiderationPeriod : Bool
  /-- The person to whom the admission was made agrees (r 14.1(1)(b),
  r 14.3(2)(a)(ii)). -/
  recipientAgrees : Bool
  /-- All the parties to the proceedings consent (r 14.3(2)(b)(i), r 14.3(4)(a)). -/
  allPartiesConsent : Bool
  /-- The court has given permission (on an application under Part 23 where
  r 14.3 applies) (rr 14.1(2)(b), 14.2(11), 14.3(2)(b)(ii), 14.3(4)(b)). -/
  courtPermission : Bool
  /-- r 14.3(3): the withdrawal complies with paragraph 8.9 of the RTA Small
  Claims Protocol (whose content is outside the Rules and is taken as given). -/
  permittedByPara8_9 : Bool
  deriving Repr

/-- Whether the admission may be withdrawn on the facts given.

Modelling choice: r 14.3 covers only pre-action admissions in protocol cases.
A pre-action admission in any other case may, after commencement, be
withdrawn only with the court's permission (r 14.1(2)(b)); the consent of all
parties is not enough, because Part 14 provides a consent route only in
r 14.3. Before commencement, an admission in a protocol case that r 14.3(2)(a)
does not reach (a non-causation admission) is governed by r 14.1(1)(b).

Modelling choice: r 14.3(3) is read as an additional route, available at any
time, for RTA Small Claims Protocol cases. -/
abbrev Withdrawal.permitted (w : Withdrawal) : Prop :=
  match w.made with
  | .afterCommencement =>
      -- r 14.2(11)
      w.courtPermission = true
  | .preAction none =>
      if w.afterCommencement then
        w.courtPermission = true                                   -- r 14.1(2)(b)
      else
        w.noticeInWriting = true ∧ w.recipientAgrees = true          -- r 14.1(1)(b)
  | .preAction (some p) =>
      (p = .rtaSmallClaims ∧ w.permittedByPara8_9 = true)            -- r 14.3(3)
      ∨ (w.noticeInWriting = true ∧
          if w.afterCommencement then
            -- r 14.3(2)(b) (causation) and r 14.3(4) (other admissions)
            w.allPartiesConsent = true ∨ w.courtPermission = true
          else if w.ofCausation then
            -- r 14.3(2)(a)
            ((p = .rta ∨ p = .elpl) ∧ w.withinInitialConsiderationPeriod = true)
              ∨ w.recipientAgrees = true
          else
            -- r 14.1(1)(b)
            w.recipientAgrees = true)

/-- r 14.2(11): an admission made after commencement can never be withdrawn
without the court's permission, whatever the other parties agree. -/
theorem post_commencement_needs_permission (w : Withdrawal)
    (hm : w.made = .afterCommencement) (hp : w.courtPermission = false) :
    ¬ w.permitted := by
  simp [Withdrawal.permitted, hm, hp]

/-- r 14.1(1)(b): before proceedings start, an ordinary (non-protocol)
pre-action admission cannot be withdrawn unless the recipient agrees. -/
theorem preAction_needs_agreement (w : Withdrawal)
    (hm : w.made = .preAction none) (hc : w.afterCommencement = false)
    (ha : w.recipientAgrees = false) : ¬ w.permitted := by
  simp [Withdrawal.permitted, hm, hc, ha]

/-- r 14.3(2)(a)(i): in an RTA or EL/PL Protocol case, a defendant may withdraw
an admission of causation during the initial consideration period by written
notice, without the claimant's agreement. -/
theorem causation_withdrawable_in_icp (w : Withdrawal) (p : Protocol)
    (hm : w.made = .preAction (some p)) (hp : p = .rta ∨ p = .elpl)
    (hc : w.afterCommencement = false) (hcaus : w.ofCausation = true)
    (hn : w.noticeInWriting = true) (hi : w.withinInitialConsiderationPeriod = true) :
    w.permitted := by
  simp only [Withdrawal.permitted, hm]
  exact Or.inr ⟨hn, by simp [hc, hcaus, hi, hp]⟩

/-- r 14.3(2)(b)(i), r 14.3(4)(a): after commencement, a protocol pre-action
admission can be withdrawn by written notice with all parties' consent,
without the court's permission. Contrast `post_commencement_needs_permission`. -/
theorem protocol_withdrawable_by_consent (w : Withdrawal) (p : Protocol)
    (hm : w.made = .preAction (some p)) (hc : w.afterCommencement = true)
    (hn : w.noticeInWriting = true) (ha : w.allPartiesConsent = true) :
    w.permitted := by
  simp only [Withdrawal.permitted, hm]
  exact Or.inr ⟨hn, by simp [hc, ha]⟩

/-- After commencement, the court's permission always suffices to withdraw any
admission (given written notice where r 14.3 calls for one). -/
theorem permission_suffices_after_commencement (w : Withdrawal)
    (hc : w.afterCommencement = true) (hn : w.noticeInWriting = true)
    (hp : w.courtPermission = true) : w.permitted := by
  unfold Withdrawal.permitted
  rcases hm : w.made with (_ | p) | _
  · simp [hc, hp]
  · exact Or.inr ⟨hn, by simp [hc, hp]⟩
  · exact hp

/-- r 14.1(2): after commencement, any party may apply for judgment on a
pre-action admission, and its maker may apply for permission to withdraw it. -/
structure PreActionApplications where
  /-- r 14.1(2)(a). -/
  anyPartyMayApplyForJudgment : Bool := true
  /-- r 14.1(2)(b). -/
  makerMayApplyToWithdraw : Bool := true

/-! ## r 14.5: permission to withdraw an admission -/

/-- r 14.5: the circumstances the court must consider in deciding whether to
give permission to withdraw an admission (an open list: "all the
circumstances of the case, including"). The decision itself is a discretion
and is not modelled. -/
structure WithdrawalFactors where
  /-- (a) the grounds for seeking to withdraw. -/
  grounds : String
  /-- (b) whether there is new evidence not available when the admission was made. -/
  newEvidence : Bool
  /-- (c) the conduct of the parties. -/
  conduct : String
  /-- (d) prejudice to any person if the admission is withdrawn or not permitted
  to be withdrawn. -/
  prejudice : String
  /-- (e) the stage the proceedings have reached, in particular whether a trial
  date or period has been fixed. -/
  trialDateOrPeriodFixed : Bool
  /-- (f) the prospects of success of the claim or the part admitted. -/
  prospects : String
  /-- (g) the interests of the administration of justice. -/
  administrationOfJustice : String
  /-- Any other circumstances of the case. -/
  other : List String

/-! ## r 14.2(2)–(5): money admissions and requests for judgment -/

/-- An admission by the defendant in a claim for money only (r 14.2(2)–(3)). -/
inductive MoneyAdmission
  /-- r 14.2(2)(a), (4)(a): liability to pay the whole or part of a claim for a
  specified sum: `claimed` and `admitted` in pence. -/
  | specified (claimed admitted : Nat)
  /-- r 14.2(2)(b)–(c), (4)(b): liability to pay the whole of a claim for an
  unspecified amount (amount to be determined). -/
  | wholeUnspecified
  /-- r 14.2(3), (4)(c): liability for an unspecified amount, with an offer of
  `offer` pence in satisfaction. -/
  | unspecifiedWithOffer (offer : Nat)
  /-- r 14.2(2)(b): part of a claim for an unspecified amount, with no offer. -/
  | partUnspecified
  deriving DecidableEq, Repr

/-- r 14.2(4): may the claimant file a request for judgment?

Modelling choice: an admission of part only of an unspecified claim without
an offer is not within r 14.2(4); the claimant's route is then an application
for judgment under r 14.4. -/
def MoneyAdmission.requestAvailable : MoneyAdmission → Bool
  | .specified _ _ => true
  | .wholeUnspecified => true
  | .unspecifiedWithOffer _ => true
  | .partUnspecified => false

/-- The sum for which judgment is entered. -/
inductive JudgmentSum
  /-- A fixed sum (pence), with costs. -/
  | fixed (pence : Nat)
  /-- An amount to be decided by the court, with costs (r 14.2(7), (9)). -/
  | decidedByCourt
  deriving DecidableEq, Repr

/-- How a judgment debt is to be paid. -/
inductive Terms
  | immediately
  | byDate (d : Date)
  /-- Instalments of `amount` pence, the first due on `first`, then every
  `intervalMonths` calendar months. -/
  | instalments (first : Date) (amount : Nat) (intervalMonths : Nat)
  /-- r 14.2(6)(b): at a time and rate decided by the court. -/
  | decidedByCourt
  deriving DecidableEq, Repr

/-- r 14.2(8): adjust agreed or claimant-specified terms whose date has passed
before judgment.

Modelling choice: a date "has passed" if it is strictly before the date of
the judgment. -/
def adjustForPassedDate (judgment : Date) : Terms → Terms
  | .byDate d =>
      if d.num < judgment.num then .immediately else .byDate d            -- (8)(a)
  | .instalments first amt k =>
      if first.num < judgment.num then .instalments (judgment.addMonths 1) amt 1  -- (8)(b)
      else .instalments first amt k
  | t => t

/-- The facts on which r 14.2(6) fixes the terms of payment. -/
structure PaymentFacts where
  /-- Any agreement between the parties on time to pay (r 14.2(6)(a)). -/
  agreed : Option Terms
  /-- The defendant has requested time to pay (r 14.6(1), (3)). -/
  defendantRequestedTime : Bool
  /-- A date or rate specified by the claimant (r 14.2(6)(c)). -/
  claimantSpecified : Option Terms
  /-- The date of the judgment. -/
  judgmentDate : Date
  deriving Repr

/-- r 14.2(6)(a)–(d) with r 14.2(8): the terms of payment. -/
def PaymentFacts.terms (f : PaymentFacts) : Terms :=
  match f.agreed with
  | some t => adjustForPassedDate f.judgmentDate t                       -- (6)(a), (8)
  | none =>
    if f.defendantRequestedTime then .decidedByCourt                    -- (6)(b)
    else match f.claimantSpecified with
      | some t => adjustForPassedDate f.judgmentDate t                   -- (6)(c), (8)
      | none => .immediately                                             -- (6)(d)

/-- A judgment entered on a request under r 14.2(4)–(5). `terms` is `none`
where the rule leaves payment terms to the later decision of the amount. -/
structure Judgment where
  sum : JudgmentSum
  terms : Option Terms
  deriving DecidableEq, Repr

/-- r 14.2(5)–(9): the judgment the court must enter on a request for judgment,
given whether the claimant accepts any offer and payments already made (pence).
`none` if r 14.2(4) gives no right to request judgment. -/
def judgmentOnRequest (a : MoneyAdmission) (claimantAccepts : Bool) (paid : Nat)
    (f : PaymentFacts) : Option Judgment :=
  match a with
  | .specified _ admitted => some ⟨.fixed (admitted - paid), some f.terms⟩   -- (6)
  | .wholeUnspecified => some ⟨.decidedByCourt, none⟩                       -- (7)
  | .unspecifiedWithOffer o =>
      if claimantAccepts then some ⟨.fixed (o - paid), some f.terms⟩         -- (6)
      else some ⟨.decidedByCourt, none⟩                                     -- (9)
  | .partUnspecified => none

/-- r 14.2(5): whenever r 14.2(4) allows a request, the court must enter
judgment. -/
theorem judgment_entered_iff (a : MoneyAdmission) (acc : Bool) (paid : Nat)
    (f : PaymentFacts) :
    (judgmentOnRequest a acc paid f).isSome = a.requestAvailable := by
  cases a <;> (try cases acc) <;> rfl

/-- r 14.2(6): on a specified-sum admission the judgment never exceeds the
amount admitted, and so never exceeds the claim where no more than the claim
is admitted. -/
theorem specified_judgment_le (claimed admitted paid : Nat) (acc : Bool)
    (f : PaymentFacts) (h : admitted ≤ claimed) :
    ∃ n, judgmentOnRequest (.specified claimed admitted) acc paid f
        = some ⟨.fixed n, some f.terms⟩ ∧ n ≤ admitted ∧ n ≤ claimed :=
  ⟨admitted - paid, rfl, Nat.sub_le _ _, Nat.le_trans (Nat.sub_le _ _) h⟩

/-- r 14.2(9): if the claimant rejects the defendant's offer, the amount is for
the court. -/
theorem rejected_offer_court_decides (o paid : Nat) (f : PaymentFacts) :
    judgmentOnRequest (.unspecifiedWithOffer o) false paid f
      = some ⟨.decidedByCourt, none⟩ := rfl

/-- r 14.2(6)(b): where there is no agreement and the defendant has asked for
time, the court decides the terms, not the claimant. -/
theorem request_for_time_court_decides (f : PaymentFacts)
    (ha : f.agreed = none) (hr : f.defendantRequestedTime = true) :
    f.terms = .decidedByCourt := by
  simp [PaymentFacts.terms, ha, hr]

/-- r 14.2(6)(a): an agreement on time to pay prevails over the claimant's own
specification and over the defendant's request for time. -/
theorem agreement_prevails (f : PaymentFacts) (t : Terms) (ha : f.agreed = some t) :
    f.terms = adjustForPassedDate f.judgmentDate t := by
  simp [PaymentFacts.terms, ha]

/-- r 14.2(8): a judgment on an admission never orders payment by a single
date that has already passed; and if the first instalment date has passed,
the first instalment falls one calendar month after judgment, monthly
thereafter. -/
theorem no_passed_dates (f : PaymentFacts) :
    (∀ d, f.terms = .byDate d → f.judgmentDate.num ≤ d.num) ∧
    (∀ first amt k, f.terms = .instalments first amt k →
      f.judgmentDate.num ≤ first.num ∨ (first = f.judgmentDate.addMonths 1 ∧ k = 1)) := by
  have key : ∀ t : Terms,
      (∀ d, adjustForPassedDate f.judgmentDate t = .byDate d → f.judgmentDate.num ≤ d.num) ∧
      (∀ first amt k, adjustForPassedDate f.judgmentDate t = .instalments first amt k →
        f.judgmentDate.num ≤ first.num ∨ (first = f.judgmentDate.addMonths 1 ∧ k = 1)) := by
    intro t
    cases t with
    | immediately => simp [adjustForPassedDate]
    | decidedByCourt => simp [adjustForPassedDate]
    | byDate d =>
      constructor
      · intro d' h
        simp only [adjustForPassedDate] at h
        split at h
        · cases h
        · cases h; omega
      · intro first amt k h
        simp only [adjustForPassedDate] at h
        split at h <;> cases h
    | instalments fst a k =>
      constructor
      · intro d h
        simp only [adjustForPassedDate] at h
        split at h <;> cases h
      · intro first amt k' h
        simp only [adjustForPassedDate] at h
        split at h
        · cases h; exact Or.inr ⟨rfl, rfl⟩
        · cases h; left; omega
  unfold PaymentFacts.terms
  rcases f.agreed with _ | t
  · simp only
    split
    · simp
    · rcases f.claimantSpecified with _ | t
      · simp
      · exact key t
  · exact key t

/-! ## r 14.2(10): children and protected parties -/

/-- r 14.2(10): where the claimant or defendant is a child or protected party,
any settlement, compromise, payment or acceptance of money paid into court
needs the court's approval under r 21.10. -/
abbrev approvalRequired (claimantChildOrProtected defendantChildOrProtected : Bool) : Prop :=
  claimantChildOrProtected = true ∨ defendantChildOrProtected = true

/-! ## r 14.4: application for judgment on an admission -/

/-- r 14.4(2): where the claim is not admitted in full, the claimant may give
written notice that the claim is to continue as to the balance. -/
abbrev mayContinueForBalance (admittedInFull : Bool) : Prop := admittedInFull = false

/-! ## r 14.6: time to pay -/

/-- r 14.6(3): the statement a defendant requesting time to pay must include. -/
structure MeansStatement where
  income : Bool
  outgoings : Bool
  assets : Bool
  liabilities : Bool
  deriving DecidableEq, Repr

/-- A notice under r 14.6(1) by a claimant (with a request for judgment) or a
defendant (with an admission). -/
structure TimeToPayNotice where
  byDefendant : Bool
  /-- r 14.6(1)(a)–(b): a date for payment, or times and rate of instalments. -/
  proposal : Terms
  /-- r 14.6(2): an optional calculation of interest. -/
  interestCalculation : Bool
  means : MeansStatement
  deriving Repr

/-- r 14.6(1), (3): the notice is in proper form. A defendant's request for
time must carry a full statement of means. -/
abbrev TimeToPayNotice.valid (n : TimeToPayNotice) : Prop :=
  (match n.proposal with
   | .byDate _ => True
   | .instalments _ _ _ => True
   | _ => False)
  ∧ (n.byDefendant = true →
      n.means.income = true ∧ n.means.outgoings = true ∧ n.means.assets = true ∧
        n.means.liabilities = true)

/-- r 14.6(4): the limit (pence) up to which a court officer may determine the
rate of payment without a hearing: £50,000. -/
def courtOfficerLimit : Nat := 5000000

/-- r 14.6(4): may the rate of payment be determined by a court officer? -/
abbrev courtOfficerMayDetermine (outstandingInclInterestAndCosts : Nat) : Prop :=
  outstandingInclInterestAndCosts ≤ courtOfficerLimit

example : courtOfficerMayDetermine 5000000 := by decide
example : ¬ courtOfficerMayDetermine 5000001 := by decide

/-- r 14.6(5): a request for re-determination by a judge, made on day `d`,
after a court officer's determination on day `det`, is in time.

Modelling choice: "within 14 days of" the determination is read as "within
14 days after" it (r 2.8, clear days). -/
abbrev redeterminationInTime (cal : Calendar) (det d : Date) : Prop :=
  withinDaysAfter cal 14 det d

theorem redeterminationInTime_iff (cal : Calendar) (det d : Date) :
    redeterminationInTime cal det d ↔ det.num ≤ d.num ∧ d.num ≤ det.num + 14 :=
  withinDaysAfter_long cal (by decide) det d

/-- r 14.6(6): the judge re-determines without a hearing unless the judge
directs otherwise. -/
abbrev hearingOnRedetermination (judgeDirectsHearing : Bool) : Prop :=
  judgeDirectsHearing = true

/-- r 14.6(7): either party may apply to vary the time and rate of payment of
instalments if there has been a relevant change of circumstances since the
court's determination. -/
abbrev mayApplyToVary (relevantChangeSinceDetermination : Bool) : Prop :=
  relevantChangeSinceDetermination = true

/-! ## r 14.7: claims in the Civil National Business Centre -/

/-- Where a claim is administered. -/
inductive Venue
  | cnbc
  | hearingCentre (name : String)
  deriving DecidableEq, Repr

/-- r 14.7(1): a request for judgment for an amount to be decided by the court,
filed in the CNBC, sends the claim to the preferred hearing centre; r 14.7(2):
thereafter correspondence and requests go there. -/
def venueAfterRequest (current : Venue) (preferred : String)
    (amountToBeDecided : Bool) : Venue :=
  if current = .cnbc ∧ amountToBeDecided = true then .hearingCentre preferred else current

theorem cnbc_sends_to_preferred (p : String) :
    venueAfterRequest .cnbc p true = .hearingCentre p := by
  simp [venueAfterRequest]

/-! ## Worked examples with dates -/

/-- The defendant admits £1,200 of a £2,000 specified claim, has paid £200 and
makes no request for time. The claimant specifies payment by 1 March 2024, but
judgment is entered on 4 March 2024. Judgment is for £1,000, payable
immediately (r 14.2(6)(c), (8)(a)). -/
example :
    judgmentOnRequest (.specified 200000 120000) false 20000
      ⟨none, false, some (.byDate (ofYMD 2024 3 1)), ofYMD 2024 3 4⟩
      = some ⟨.fixed 100000, some .immediately⟩ := by decide

/-- The parties agreed monthly instalments from 15 January 2024, and judgment
is entered on 31 January 2024. The first instalment falls on 29 February 2024
(r 14.2(8)(b), applying the corresponding date rule in a leap year). -/
example :
    (PaymentFacts.terms ⟨some (.instalments (ofYMD 2024 1 15) 5000 1), true, none,
      ofYMD 2024 1 31⟩) = .instalments (ofYMD 2024 2 29) 5000 1 := by decide

/-- A court officer's determination on Friday 6 September 2024 may be challenged
until Friday 20 September 2024, but not on 21 September (r 14.6(5)). -/
example : redeterminationInTime Calendar.englandWales (ofYMD 2024 9 6) (ofYMD 2024 9 20) := by
  decide
example : ¬ redeterminationInTime Calendar.englandWales (ofYMD 2024 9 6) (ofYMD 2024 9 21) := by
  decide

end Part14
end CPR
