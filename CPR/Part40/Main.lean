import CPR.Part02.Time

/-!
# CPR Part 40: Judgments, Orders, Sale of Land etc.

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/40>
(the definitive text, up to date to 12 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part40>
(page "Updated: Sunday, 1 October 2023").

| Rule | Subject | Status |
|---|---|---|
| **Section I** | **Judgments and orders** | |
| r 40.1 | Scope of Section I | structural |
| r 40.2 | Standard requirements (judge's name, date, seal; appeal statements) | formalised ((4)(a) omitted by S.I. 2016/788 r 7(a)) |
| r 40.3 | Drawing up and filing; 7 days for a party to file | formalised |
| r 40.4 | Service of judgments and orders | formalised |
| r 40.5 | Service on a party as well as the solicitor | formalised |
| r 40.6 | Consent judgments and orders; entry by a court officer | formalised |
| r 40.7 | When a judgment or order takes effect | formalised |
| r 40.8 | Time from which interest begins to run | formalised |
| r 40.8A | Stay of execution or other relief on later matters | formalised |
| r 40.9 | Non-party directly affected may apply to set aside or vary | formalised |
| r 40.9A | County Court: variation of date or rate of payment | formalised (`Rest.lean`) |
| r 40.10 | Default judgment against a State: 2 months after service | formalised |
| r 40.11 | Time for complying with a money judgment: 14 days | formalised |
| r 40.12 | Correction of errors (slip rule) | formalised |
| r 40.13 | Judgment on claim and counterclaim: balance | formalised |
| r 40.13A | County Court: set-off of cross-judgments | formalised (`Rest.lean`) |
| r 40.14 | Part owners: detention of goods | formalised (`Rest.lean`) |
| r 40.14A | County Court: certificate of judgment | formalised (`Rest.lean`) |
| r 40.14B | Order of an appeal court to be deposited | structural (`Rest.lean`) |
| **Section II** | **Sale of land etc. and conveyancing counsel** (supplemented by PD 40D, which is modelled in `CPR/PD/PD40D.lean`) | |
| r 40.15 | Scope; "land" | structural |
| r 40.16 | Power to order sale, mortgage, partition or exchange | formalised |
| r 40.17 | Delivery up of possession or receipt of rents | formalised |
| r 40.18 | Reference to conveyancing counsel | structural |
| r 40.19 | Objection to conveyancing counsel's report | formalised |
| **Section III** | **Declaratory judgments** | |
| r 40.20 | Binding declarations whether or not other remedy claimed | formalised |

Counts: 21 formalised, 0 partial, 4 structural, 0 omitted (r 40.2(4)(a),
omitted by S.I. 2016/788 r 7(a), is not modelled).

The Part is split in two self-contained files (neither imports the other):
this file and `CPR/Part40/Rest.lean` (rr 40.9A, 40.13A, 40.14, 40.14A,
40.14B).

Money is in pence. Time limits use `CPR.Part02.Time`: the 7- and 14-day
periods (rr 40.3(3), 40.11) are over 5 days, so every day counts; months
use `Date.addMonths` (r 2.10).

## Source check

The legislation.gov.uk text,
<https://www.legislation.gov.uk/uksi/1998/3132/part/40>, is "up to date with
all changes known to be in force on or before 12 December 2026"; the only
outstanding changes listed are rr 77.1A(c) and 77.2A, S.I. 2026/97, outside
this Part. There are no differences of substance in this file or in
`Rest.lean`. The last
amendments recorded are of 2023 (S.I. 2023/105: "King's" Bench, r 40.3(4);
r 40.17(aa), Renting Homes (Wales) Act 2016; S.I. 2023/788: "on admission"
and "Part 14 where judgment is entered by a court officer", r 40.2(1)(b);
words omitted from r 40.11), all already on the justice.gov.uk page.

* [QA r40-2-4-note] The justice.gov.uk page still prints, after
  r 40.2(4)(d), the note "(Paragraph 4.3B of Practice Direction 52 deals with
  the court’s power to adjourn a hearing where a judgment or order is handed
  down and no application for permission to appeal is made at that
  hearing)". legislation.gov.uk shows it omitted ("F18. . . .", S.I.
  2012/2208 r 7, 1 October 2012), and PD 52 itself has been replaced. Notes
  are not modelled.
* [QA b3-part40] The other differences are cosmetic. The justice.gov.uk
  page prints r 40.2(4)(a) as "(a) omitted;"; it prints "stay" and "sealed"
  without the "(GL)" marker in r 40.6(3)(b)(iii) and r 40.6(4); it prints a
  heading "Declaratory Judgments" above r 40.20, which on legislation.gov.uk
  has no heading of its own; and it carries footnotes to rr 40.13A, 40.14A
  and 40.15 that legislation.gov.uk does not print.

## Points in the official text

* [QA part40-contents] The contents table ends at r 40.19 ("Party may
  object to report") and has no entry for Section III or r 40.20, "The court
  may make binding declarations whether or not any other remedy is claimed"
  (inserted by S.I. 2001/256 r 13, 26 March 2001). The r 40.10 entry reads
  "acknowledgement" where the body heading reads "acknowledgment".
  justice.gov.uk lists "Declaratory Judgments | Rule 40.20". See
  `mayDeclare` below.
* [QA part40-contents-r40-8a] legislation.gov.uk prints the contents entry
  inserted by S.I. 2014/407 r 16(a)(i) as "tay of execution and other relief
  | Rule 40.8A", without the initial "S"; the body heading reads "Stay of
  execution and other relief". This is a display point on legislation.gov.uk only.
* [QA r40-15-1-note] The note to r 40.15(1) reads "(Section 131 of the
  Supreme Court Act 1981 provides for the appointment of the conveyancing
  counsel of the Supreme Court)" on both sites. The Act has been the Senior
  Courts Act 1981 since 1 October 2009. See `Dealing` below.
-/

namespace CPR
namespace Part40

open Date Part02

/-! ## r 40.1: scope -/

/-- r 40.1: Section I applies to judgments and orders unless another rule or
a practice direction makes different provision. -/
def sectionIApplies (otherProvision : Bool) : Bool := !otherProvision

/-! ## r 40.2: standard requirements -/

/-- Who made the judgment or order, for r 40.2(1). -/
inductive MadeBy
  | judge
  /-- A court officer entering default judgment under r 12.4(1) or a default
  costs certificate under r 47.11 (r 40.2(1)(a)). -/
  | officerDefaultJudgmentOrCostsCertificate
  /-- A court officer entering judgment on an admission under Part 14
  (r 40.2(1)(b)). -/
  | officerAdmission
  /-- A court officer making a consent order under r 40.6(2) (r 40.2(1)(c)). -/
  | officerConsentOrder
  /-- A court officer under r 70.5 (r 40.2(1)(d)). -/
  | officerRule70_5
  /-- A court officer under r 71.2 (r 40.2(1)(e)). -/
  | officerRule71_2
  deriving DecidableEq, Repr

/-- r 40.2(1): the exceptions to the duty to state the maker's name and
judicial title. -/
def MadeBy.nameRequired : MadeBy → Bool
  | .judge => true
  | _ => false

/-- The features of a judgment or order relevant to r 40.2. -/
structure FormOfOrder where
  madeBy : MadeBy
  /-- r 40.2(1): states the name and judicial title of the person who made it. -/
  statesNameAndTitle : Bool
  /-- r 40.2(2)(a): bears the date on which it is given or made. -/
  dated : Bool
  /-- r 40.2(2)(b): sealed by the court. -/
  sealed : Bool
  /-- r 40.2(3): a party applied for permission to appeal at the hearing at
  which the decision was made (or its adjournment). -/
  permissionToAppealSought : Bool
  /-- r 40.2(4)(b): states whether an appeal lies and, if so, to which appeal
  court (and Division). -/
  statesWhetherAppealLies : Bool
  /-- r 40.2(4)(c): states whether permission to appeal is given. -/
  statesWhetherPermissionGiven : Bool
  /-- r 40.2(4)(d): if permission refused, states the appeal court to which a
  further application may be made. -/
  statesFurtherAppealCourt : Bool
  /-- Whether permission was refused. -/
  permissionRefused : Bool
  deriving Repr, DecidableEq

/-- r 40.2: the judgment or order complies with the standard requirements. -/
def FormOfOrder.complies (f : FormOfOrder) : Bool :=
  (!f.madeBy.nameRequired || f.statesNameAndTitle) && f.dated && f.sealed &&
    (!f.permissionToAppealSought ||
      (f.statesWhetherAppealLies && f.statesWhetherPermissionGiven &&
        (!f.permissionRefused || f.statesFurtherAppealCourt)))

/-- r 40.2(2): an unsealed order never complies, whoever made it. -/
theorem unsealed_never_complies (f : FormOfOrder) (h : f.sealed = false) :
    f.complies = false := by
  simp [FormOfOrder.complies, h]

/-! ## r 40.3: drawing up and filing -/

/-- Who draws up a judgment or order. -/
inductive Drafter
  | court
  | party
  /-- r 40.3(1)(c): the court dispenses with drawing it up. -/
  | noneNeeded
  deriving DecidableEq, Repr

/-- The facts relevant to r 40.3(1), (4). -/
structure DrawingUp where
  /-- (1)(a) the court orders a party to draw it up. -/
  partyOrderedToDraw : Bool
  /-- (1)(b) a party, with the court's permission, agrees to draw it up. -/
  partyAgreesWithPermission : Bool
  /-- (1)(c) the court dispenses with the need to draw it up. -/
  dispensed : Bool
  /-- (1)(d) it is a consent order under r 40.6. -/
  consentOrder : Bool
  /-- (4) a claim proceeding in the King's Bench Division at the Royal Courts
  of Justice, other than in the Administrative Court. -/
  kbdRCJ : Bool
  /-- (4) the order was made on the court's own initiative. -/
  ownInitiative : Bool
  /-- (4) the court ordered otherwise. -/
  courtOrderedOtherwise : Bool
  deriving Repr, DecidableEq

/-- r 40.3(1), (4): who draws up.

Modelling choice: under r 40.3(1)(d) a consent order is not drawn up by
the court; r 40.6(7)(a) requires it to be drawn up in the agreed terms, so
the model treats the parties as drafting it. -/
def DrawingUp.drafter (x : DrawingUp) : Drafter :=
  if x.dispensed then .noneNeeded
  else if x.partyOrderedToDraw || x.partyAgreesWithPermission || x.consentOrder then .party
  else if x.kbdRCJ && !x.ownInitiative && !x.courtOrderedOtherwise then .party
  else .court

/-- r 40.3(1): absent any exception the court draws up the order. -/
theorem court_draws_by_default (x : DrawingUp) (h1 : x.dispensed = false)
    (h2 : x.partyOrderedToDraw = false) (h3 : x.partyAgreesWithPermission = false)
    (h4 : x.consentOrder = false) (h5 : x.kbdRCJ = false) : x.drafter = .court := by
  simp [DrawingUp.drafter, h1, h2, h3, h4, h5]

/-- r 40.3(3)(a): a party who draws up must file within 7 days of the date
on which the court ordered or permitted it to do so. -/
abbrev filedInTime (cal : Calendar) (orderedOn filedOn : Date) : Prop :=
  withinDaysAfter cal 7 orderedOn filedOn

/-- r 40.3(3)(b): if that party fails to file in time, any other party may
draw it up and file it. The power arises on any day after the last day. -/
abbrev otherPartyMayDraw (cal : Calendar) (orderedOn : Date) (filedOn : Option Date)
    (today : Date) : Prop :=
  orderedOn.num + 7 < today.num ∧
    match filedOn with
    | none => True
    | some f => ¬ filedInTime cal orderedOn f

theorem filedInTime_iff (cal : Calendar) (o f : Date) :
    filedInTime cal o f ↔ o.num ≤ f.num ∧ f.num ≤ o.num + 7 :=
  withinDaysAfter_long cal (by decide) o f

/-- Ordered to draw up on Friday 7 November 2025: last day Friday 14
November. -/
example : filedInTime Calendar.englandWales (ofYMD 2025 11 7) (ofYMD 2025 11 14) := by decide
example : ¬ filedInTime Calendar.englandWales (ofYMD 2025 11 7) (ofYMD 2025 11 15) := by decide

/-! ## r 40.4, 40.5: service -/

/-- r 40.4(1): a party-drawn order to be served by the court: the drafting
party files a copy for the court's records and copies for service on itself
and every other party; once sealed the court serves each party. -/
def copiesToFile (numberOfParties : Nat) : Nat := 1 + numberOfParties

/-- r 40.4(2): unless the court directs otherwise, an order made otherwise
than at trial is served on the applicant, the respondent and any other
person the court orders. -/
structure ServiceOfOrder where
  madeAtTrial : Bool
  courtDirectedOtherwise : Bool
  servedOnApplicant : Bool
  servedOnRespondent : Bool
  servedOnOthersOrdered : Bool
  deriving Repr

def ServiceOfOrder.complies (s : ServiceOfOrder) : Bool :=
  s.madeAtTrial || s.courtDirectedOtherwise ||
    (s.servedOnApplicant && s.servedOnRespondent && s.servedOnOthersOrdered)

/-- r 40.5: the court may order service on a party as well as the party's
solicitor; the power exists where the party acts by a solicitor. -/
abbrev mayOrderServiceOnPartyToo (actsBySolicitor : Bool) : Prop := actsBySolicitor = true

/-! ## r 40.6: consent judgments and orders -/

/-- r 40.6(3): the kinds of agreed judgment or order a court officer may
enter. -/
inductive ConsentKind
  /-- (a)(i) payment of an amount of money (including damages or the value
  of goods to be decided by the court). -/
  | payment
  /-- (a)(ii) delivery up of goods with or without the option of paying the
  value. -/
  | deliveryUpOfGoods
  /-- (b)(i) dismissal of any proceedings, wholly or in part. -/
  | dismissal
  /-- (b)(ii) stay of proceedings on agreed terms disposing of them (a Tomlin
  order). -/
  | stayOnAgreedTerms
  /-- (b)(iii) stay of enforcement, unconditionally or on payment by
  instalments. -/
  | stayOfEnforcement
  /-- (b)(iv) setting aside under Part 13 a default judgment which has not
  been satisfied. -/
  | setAsideUnsatisfiedDefaultJudgment
  /-- (b)(v) payment out of money paid into court. -/
  | paymentOut
  /-- (b)(vi) discharge from liability of any party. -/
  | discharge
  /-- (b)(vii) payment, assessment or waiver of costs. -/
  | costs
  /-- Anything else (e.g. an injunction, or setting aside a satisfied
  default judgment). -/
  | other
  deriving DecidableEq, Repr

def ConsentKind.inParagraph3 : ConsentKind → Bool
  | .other => false
  | _ => true

/-- A judgment or order whose terms all parties agree (r 40.6(1)). -/
structure ConsentOrder where
  kind : ConsentKind
  /-- r 40.6(2)(b): some party is a litigant in person. -/
  litigantInPerson : Bool
  /-- r 40.6(2)(c): the court's approval is required by a rule, a practice
  direction or an enactment (e.g. r 21.10 for a child or protected party). -/
  approvalRequired : Bool
  /-- r 40.6(7)(a): drawn up in the agreed terms. -/
  agreedTerms : Bool
  /-- r 40.6(7)(b): expressed as "By Consent". -/
  byConsent : Bool
  /-- r 40.6(7)(c): signed by the legal representative of each party (or by
  a litigant in person where r 40.6(5) applies). -/
  signedByEach : Bool
  deriving Repr, DecidableEq

namespace ConsentOrder

/-- **r 40.6(2)**: a court officer may enter and seal the agreed judgment or
order. -/
abbrev officerMayEnter (c : ConsentOrder) : Prop :=
  c.kind.inParagraph3 = true ∧ c.litigantInPerson = false ∧ c.approvalRequired = false

/-- r 40.6(5): otherwise any party may apply for a judgment or order in the
agreed terms (and r 40.6(6) the court may deal with it without a hearing). -/
abbrev mustApplyToCourt (c : ConsentOrder) : Prop := ¬ c.officerMayEnter

/-- r 40.6(7): form of the order. -/
def formComplete (c : ConsentOrder) : Bool := c.agreedTerms && c.byConsent && c.signedByEach

/-- r 40.6(2)(b): where any party acts in person, a consent order cannot be
entered administratively; it must go to the court. -/
theorem litigant_in_person_needs_court (c : ConsentOrder) (h : c.litigantInPerson = true) :
    c.mustApplyToCourt := by
  rintro ⟨-, h2, -⟩
  simp_all

/-- A settlement on behalf of a child requires approval (r 21.10), so cannot
be entered by a court officer. -/
theorem approval_needs_court (c : ConsentOrder) (h : c.approvalRequired = true) :
    c.mustApplyToCourt := by
  rintro ⟨-, -, h3⟩
  simp_all

/-- An agreed injunction is outside r 40.6(3) and needs the court. -/
theorem injunction_needs_court (c : ConsentOrder) (h : c.kind = .other) :
    c.mustApplyToCourt := by
  rintro ⟨h1, -, -⟩
  simp_all [ConsentKind.inParagraph3]

end ConsentOrder

/-- A Tomlin order between represented parties with no approval needed may
be sealed by a court officer. -/
example : (ConsentOrder.mk .stayOnAgreedTerms false false true true true).officerMayEnter := by
  decide

/-! ## r 40.7, 40.10: when a judgment takes effect -/

/-- The facts determining when a judgment or order takes effect. -/
structure Judgment where
  givenOn : Date
  /-- r 40.7(1): a later date specified by the court, if any. -/
  laterDateSpecified : Option Date
  deriving Repr, DecidableEq

/-- **r 40.7(1)**: a judgment or order takes effect from the day it is given
or made, or such later date as the court may specify.

Modelling choice: a "specified" date that is not later than the day of
judgment is not within r 40.7, so the judgment takes effect on the day it is
given. -/
def Judgment.takesEffect (j : Judgment) : Date :=
  match j.laterDateSpecified with
  | some d => if j.givenOn.num < d.num then d else j.givenOn
  | none => j.givenOn

/-- A judgment never takes effect before the day it is given. -/
theorem takesEffect_ge (j : Judgment) : j.givenOn.num ≤ j.takesEffect.num := by
  unfold Judgment.takesEffect
  split
  · split <;> omega
  · omega

/-- With no later date specified, the judgment takes effect the same day. -/
theorem takesEffect_same_day (j : Judgment) (h : j.laterDateSpecified = none) :
    j.takesEffect = j.givenOn := by
  simp [Judgment.takesEffect, h]

/-- r 40.10: default judgment against a State that has not acknowledged
service. -/
structure StateDefaultJudgment where
  givenOn : Date
  /-- (1)(a) service on the State of a copy of the judgment. -/
  judgmentServedOn : Date
  /-- (1)(b) service of the evidence supporting the default judgment
  application, or `none` if it was already served under an order made under
  Part 12. -/
  evidenceServedOn : Option Date
  deriving Repr

/-- **r 40.10(1)**: the judgment does not take effect until 2 months after
service on the State of the judgment and (unless already served) the
evidence. r 40.7 is displaced (r 40.7(2)).

Modelling choice: "2 months after service" is the corresponding date two
calendar months after the later of the two services (r 2.10); the judgment
takes effect on that date. -/
def StateDefaultJudgment.takesEffect (j : StateDefaultJudgment) : Date :=
  let served := match j.evidenceServedOn with
    | some e => if j.judgmentServedOn.num < e.num then e else j.judgmentServedOn
    | none => j.judgmentServedOn
  served.addMonths 2

/-- Judgment against a State given 10 January 2025, served 31 March 2025:
it takes effect on 31 May 2025. -/
example : (StateDefaultJudgment.mk (ofYMD 2025 1 10) (ofYMD 2025 3 31) none).takesEffect
    = ofYMD 2025 5 31 := by decide

/-- Served 31 December 2024: there is no 31 February, so two months later is
the last day of February, 28 February 2025. -/
example : (StateDefaultJudgment.mk (ofYMD 2024 12 1) (ofYMD 2024 12 31) none).takesEffect
    = ofYMD 2025 2 28 := by decide

/-- Where the evidence is served later than the judgment, time runs from
service of the evidence. -/
example : (StateDefaultJudgment.mk (ofYMD 2025 1 10) (ofYMD 2025 1 15)
    (some (ofYMD 2025 2 3))).takesEffect = ofYMD 2025 4 3 := by decide

/-! ## r 40.8: interest -/

/-- r 40.8(1): where interest is payable under s 17 of the Judgments Act 1838
or s 74 of the County Courts Act 1984, it runs from the date the judgment is
given unless a rule or practice direction makes different provision or the
court orders otherwise; r 40.8(2): the court may order an earlier date. -/
def interestRunsFrom (judgmentDate : Date) (otherProvisionOrOrder : Option Date) : Date :=
  otherProvisionOrOrder.getD judgmentDate

theorem interest_default (d : Date) : interestRunsFrom d none = d := rfl

/-! ## r 40.8A, 40.9: relief after judgment and non-parties -/

/-- r 40.8A: an application for a stay of execution or other relief. -/
structure PostJudgmentApplication where
  /-- The applicant is a party against whom the judgment was given or order
  made. -/
  applicantBound : Bool
  /-- The ground is matters which occurred after the date of the judgment or
  order. -/
  groundArosAfterJudgment : Bool
  deriving Repr

/-- **r 40.8A**: the court may grant a stay of execution or other relief, on
such terms as it thinks just, only on matters arising after the judgment. -/
abbrev PostJudgmentApplication.mayGrant (a : PostJudgmentApplication) : Prop :=
  a.applicantBound = true ∧ a.groundArosAfterJudgment = true

/-- r 40.8A cannot be used to reopen matters that pre-date the judgment. -/
theorem no_stay_on_old_matters (a : PostJudgmentApplication)
    (h : a.groundArosAfterJudgment = false) : ¬ a.mayGrant := by
  simp [PostJudgmentApplication.mayGrant, h]

/-- **r 40.9**: a person who is not a party but who is directly affected by a
judgment or order may apply to have it set aside or varied. -/
abbrev nonPartyMayApply (isParty directlyAffected : Bool) : Prop :=
  isParty = false ∧ directlyAffected = true

/-! ## r 40.11: time for complying with a judgment for payment -/

/-- A judgment or order for the payment of money (including costs). -/
structure MoneyJudgment where
  date : Date
  /-- r 40.11(a): the judgment or order specifies a different date for
  compliance "(including specifying payment by instalments)".

  Modelling choice: an order for payment by instalments is represented by
  one date, the date of its first instalment. -/
  specifiedDate : Option Date
  /-- r 40.11(b): any of these Rules specifies a different date. -/
  ruleDate : Option Date
  /-- r 40.11(c): the court has stayed the proceedings or the judgment. -/
  stayed : Bool
  deriving Repr, DecidableEq

/-- **r 40.11**: the last day for compliance, if any: within 14 days of the
date of the judgment unless a different date is specified or the matter is
stayed.

Modelling choice: r 40.11 does not say which date governs where the judgment
specifies one date (r 40.11(a)) and a rule another (r 40.11(b)); the model
takes the date in the judgment. -/
def MoneyJudgment.lastDay (j : MoneyJudgment) : Option Date :=
  if j.stayed then none
  else match j.specifiedDate, j.ruleDate with
    | some d, _ => some d
    | none, some d => some d
    | none, none => some (j.date + 14)

/-- **r 40.11**: payment on day `d` complies.

Modelling choice: "within 14 days of the date of the judgment" is read
as "within 14 days after" under r 2.8, so the last day is the fourteenth
day after the judgment. -/
abbrev MoneyJudgment.paidInTime (cal : Calendar) (j : MoneyJudgment) (d : Date) : Prop :=
  j.stayed = false ∧
    match j.specifiedDate, j.ruleDate with
    | some e, _ => d.num ≤ e.num
    | none, some e => d.num ≤ e.num
    | none, none => withinDaysAfter cal 14 j.date d

instance (cal : Calendar) (j : MoneyJudgment) (d : Date) : Decidable (j.paidInTime cal d) := by
  unfold MoneyJudgment.paidInTime; split <;> infer_instance

/-- With no other date specified and no stay, payment is due within 14
days: in time exactly from the judgment day to the fourteenth day after. -/
theorem default_fourteen_days (cal : Calendar) (j : MoneyJudgment)
    (hs : j.specifiedDate = none) (hr : j.ruleDate = none) (hst : j.stayed = false) (d : Date) :
    j.paidInTime cal d ↔ j.date.num ≤ d.num ∧ d.num ≤ j.date.num + 14 := by
  simp only [MoneyJudgment.paidInTime, hs, hr, hst, true_and]
  exact withinDaysAfter_long cal (by decide) _ _

/-- The computed last day agrees with the r 2.8 reading. -/
theorem lastDay_default (j : MoneyJudgment) (hs : j.specifiedDate = none)
    (hr : j.ruleDate = none) (hst : j.stayed = false) :
    j.lastDay = some (j.date + 14) := by
  simp [MoneyJudgment.lastDay, hs, hr, hst]

/-- A judgment specifying its own date overrides the 14-day default. -/
theorem specified_overrides (j : MoneyJudgment) (e : Date) (h : j.specifiedDate = some e)
    (hst : j.stayed = false) : j.lastDay = some e := by
  simp [MoneyJudgment.lastDay, h, hst]

/-- Judgment on Monday 1 December 2025: last day Monday 15 December. -/
example : (MoneyJudgment.mk (ofYMD 2025 12 1) none none false).lastDay = some (ofYMD 2025 12 15) := by
  decide
example : ¬ (MoneyJudgment.mk (ofYMD 2025 12 1) none none false).paidInTime
    Calendar.englandWales (ofYMD 2025 12 16) := by decide

/-! ## r 40.12: slip rule -/

/-- The kind of error in a judgment or order. -/
inductive ErrorKind
  | accidentalSlip
  | accidentalOmission
  /-- A second thought or change of mind by the judge. -/
  | changeOfMind
  /-- An error of law or of judgment (a matter for appeal). -/
  | errorOfSubstance
  deriving DecidableEq, Repr

/-- **r 40.12(1)**: the court may at any time correct an accidental slip or
omission. The elapsed time is an argument only so that the next theorem can
show that it plays no part. -/
abbrev mayCorrect (e : ErrorKind) (_daysSinceOrder : Nat) : Prop :=
  e = .accidentalSlip ∨ e = .accidentalOmission

/-- r 40.12(1) "at any time": lapse of time never removes the slip-rule
power. -/
theorem slip_rule_any_time (e : ErrorKind) (m n : Nat) : mayCorrect e m ↔ mayCorrect e n :=
  Iff.rfl

/-- The slip rule cannot be used to give effect to a change of mind or to
correct an error of substance. -/
theorem slip_rule_not_for_substance (e : ErrorKind) (n : Nat)
    (h : e = .changeOfMind ∨ e = .errorOfSubstance) : ¬ mayCorrect e n := by
  rcases h with rfl | rfl <;> simp [mayCorrect]

/-- r 40.12(2): a party may apply for a correction without notice. -/
def correctionNeedsNotice : Bool := false

/-! ## r 40.13: claim and counterclaim -/

inductive Side
  | claimant
  | defendant
  deriving DecidableEq, Repr

/-- **r 40.13(2)**: where there is judgment for specified amounts on the
claim (for the claimant) and on the counterclaim (for the defendant), the
court may order the party with the smaller judgment to pay the balance.
Returns the paying side and the balance (pence), or `none` if equal. -/
def balance (onClaim onCounterclaim : Nat) : Option (Side × Nat) :=
  if onCounterclaim < onClaim then some (.defendant, onClaim - onCounterclaim)
  else if onClaim < onCounterclaim then some (.claimant, onCounterclaim - onClaim)
  else none

/-- The balance is paid by the party with the lesser judgment, and the
lesser judgment plus the balance equals the greater. -/
theorem balance_spec (c k : Nat) (s : Side) (b : Nat) (h : balance c k = some (s, b)) :
    (s = .defendant ∧ k < c ∧ k + b = c) ∨ (s = .claimant ∧ c < k ∧ c + b = k) := by
  unfold balance at h
  by_cases h1 : k < c
  · simp only [h1, ite_true, Option.some.injEq, Prod.mk.injEq] at h
    obtain ⟨rfl, rfl⟩ := h
    left; exact ⟨rfl, h1, by omega⟩
  · by_cases h2 : c < k
    · simp only [h1, h2, ite_true, ite_false, Option.some.injEq, Prod.mk.injEq] at h
      obtain ⟨rfl, rfl⟩ := h
      right; exact ⟨rfl, h2, by omega⟩
    · simp [h1, h2] at h

/-- Where the two judgments are equal, there is no balance to pay. -/
theorem balance_equal (c : Nat) : balance c c = none := by simp [balance]

/-- Claimant wins £10,000 on the claim; defendant £2,500 on the counterclaim:
the defendant may be ordered to pay the £7,500 balance. -/
example : balance 1000000 250000 = some (.defendant, 750000) := by decide

/-- r 40.13(3): "in a case to which this rule applies", that is, where the
court gives judgment for specified amounts both for the claimant on the
claim and against the claimant on a counterclaim (r 40.13(1)), the court may
make a separate order as to costs against each party. The power does not
depend on there being a balance under r 40.13(2). -/
abbrev maySeparateCosts (judgmentForClaimantOnClaim judgmentAgainstClaimantOnCounterclaim : Bool) :
    Prop :=
  judgmentForClaimantOnClaim = true ∧ judgmentAgainstClaimantOnCounterclaim = true

/-- r 40.13(3): where the two judgments are for equal amounts there is no
balance to order under r 40.13(2), but the power to make separate costs
orders remains. -/
example (c : Nat) : balance c c = none ∧ maySeparateCosts true true :=
  ⟨balance_equal c, rfl, rfl⟩

/-! ## Section II: sale of land etc. (rr 40.15–40.19)

Practice Direction 40D supplements this Section and is modelled in
`CPR/PD/PD40D.lean`. -/

/-- r 40.15(1)(a), 40.16: the dealings the court may order. r 40.15(2):
"land" includes any interest in, or right over, land.

[QA r40-15-1-note] The note to r 40.15(1) cites "Section 131 of the Supreme
Court Act 1981" and "the conveyancing counsel of the Supreme Court". The Act
has been the Senior Courts Act 1981 since 1 October 2009 (Constitutional
Reform Act 2005 Sch 11 para 1). Notes are not modelled. -/
inductive Dealing
  | sale
  | mortgage
  | exchange
  | partition
  deriving DecidableEq, Repr

/-- **r 40.16**: in proceedings relating to land, the court may order the
land, or part of it, to be sold, mortgaged, exchanged or partitioned. -/
abbrev mayOrderDealing (proceedingsRelateToLand : Bool) (_ : Dealing) : Prop :=
  proceedingsRelateToLand = true

/-- r 40.17: what a party may be ordered to deliver up to the purchaser or
another person. -/
inductive DeliveryUp
  | possession
  /-- (aa) possession of a dwelling where the Renting Homes (Wales) Act 2016
  applies. -/
  | possessionOfDwellingWales
  | receiptOfRentsOrProfits
  | both
  deriving DecidableEq, Repr

/-- **r 40.17**: the power to order delivery up exists only where an order
under r 40.16 has been made. -/
abbrev mayOrderDeliveryUp (rule40_16OrderMade : Bool) (_ : DeliveryUp) : Prop :=
  rule40_16OrderMade = true

theorem delivery_up_needs_sale_order (d : DeliveryUp) : ¬ mayOrderDeliveryUp false d := by
  simp [mayOrderDeliveryUp]

/-- r 40.18: the court may direct conveyancing counsel to investigate and
prepare a report on the title of any land or to draft any document
(r 40.18(1)), and may take the report on title into account when it decides
the issue in question (r 40.18(2)). Structural. -/
inductive ConveyancingReference
  | reportOnTitle
  | draftDocument
  deriving DecidableEq, Repr

/-- r 40.19: any party may object to a report on title; where there is an
objection, the issue is determined by a judge. -/
def determinedByJudge (objectionMade : Bool) : Bool := objectionMade

/-! ## Section III: r 40.20 declaratory judgments -/

/-- **r 40.20**: the court may make binding declarations whether or not any
other remedy is claimed. -/
abbrev mayDeclare (_otherRemedyClaimed : Bool) : Prop := True

theorem declaration_without_other_remedy : mayDeclare false := trivial

end Part40
end CPR
