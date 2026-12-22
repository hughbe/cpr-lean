import CPR.Part02.Time
import CPR.Part83.Main

/-!
# CPR Part 85: Claims on Controlled Goods and Executed Goods

Sources: <https://www.legislation.gov.uk/uksi/1998/3132/part/85> (up to date to
14 December 2026; Part 85 has a single version, inserted 6 April 2014 by
S.I. 2014/407) and
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part-85-claims-on-controlled-goods-and-executed-goods>
(page "Updated: Monday, 30 January 2017"). The legislation.gov.uk text is modelled. The rule text is
word-for-word the same on both sites. justice.gov.uk prints defined terms in
single quotation marks, prints the Section headings in capitals, and runs
seven footnote markers into the text ("Act 20071" in r 85.2(1)(a),
"Schedule 122" in (f), "Regulations4" in (k)(i), "Schedule 125" in (n),
"Act6" in (o), "Schedule 127" in (u) and "Schedule 128" in r 85.5(6))
[QA b3-part85].
Both sites share the following slips in the official text:
* [QA part85-contents] Three entries in the contents table differ from the
  headings in the body: "SECTION II MODE OF APPLICATIONS FOR CLAIMS UNDER
  THIS PART" (heading "Mode of Application for Claims under this Part"),
  "SECTION VI POWERS OF THE COURT HEARING AN APPLICATION UNDER THIS PART"
  (heading "Powers of the Court hearing any application under this Part")
  and "85.10 Directions and determinations of claims" (heading "Directions
  and determination of claims").
* [QA r85-8-1-a] r 85.8(1)(a) requires the debtor's notice to include "their
  full name and address and that address is their address for service".
  rr 85.4(1)(a) and 85.6(1)(a) read "their full name and address, and
  confirmation that such address is their address for service" (see
  `NoticeOfClaim`). r 85.4(2)(b) ends with a semi-colon; rr 85.6(2)(b) and
  85.8(2)(b) end with a full stop.
* [QA r85-2-1-u] r 85.2(1)(u) numbers two items "(vi)": "(vi) “money”;
  (vi) “premises”; (vii) “securities”" (modelled as written: the list is
  structural).
* [QA r85-9-2] r 85.9(2) runs the debtor's 7 days from "receiving the
  notice under rule 85.8(3)", a notice the debtor never receives (see
  `exemptApplicationInTime`).
* [QA r85-8-5] r 85.8(5) protects a creditor "admitting a claim to
  controlled goods or to executed goods", although the notice under
  r 85.8(3) admits or disputes a claim to exempt goods (see
  `creditorLiableForFee`).
r 85.9(4)(b)–(c) speak of "any other claimant to controlled goods" and "the
enforcement agent", not executed goods or the enforcement officer. That is
not a slip, because paragraph (4) applies only in the County Court, and
Part 85 gives no County Court procedure for executed goods: r 85.7 has no
County Court limb and refers the application to "a Master or District Judge
of a District Registry".

| Rule | Subject | Status |
|---|---|---|
| 85.1 | Scope: the three kinds of claim | formalised |
| 85.2 | Interpretation (writ of execution, relevant enforcement officer, debtor's home court, …) | formalised (terms defined by reference to Sch 12 and the Courts Act 2003 are structural) |
| 85.3 | Claims made by Part 23 application | structural |
| 85.4 | Claim to controlled goods: 7-day notice, 3-day forwarding, 7-day reply, 3-day notification, fees, release, directions | formalised |
| 85.5 | Disputed claim to controlled goods: application, service, venue, required payments, Master/DJ powers | formalised |
| 85.6 | Claim to executed goods: as r 85.4 for enforcement officers; venue | formalised |
| 85.7 | Disputed claim to executed goods | formalised (the bracketed r 83.3(11) note reuses `Part83.part85Expiry`) |
| 85.8 | Debtor's claim to exempt goods: as r 85.4, release needs every respondent's admission; venue | formalised |
| 85.9 | Disputed exempt goods claim: 7-day application, service, venue, powers | formalised |
| 85.10 | Powers at a hearing; barring order; sale where security claimed | formalised ((1), (4) structural lists) |
| 85.11 | Trial of issue (Part 39; PD 2B) | structural |
| 85.12 | Costs; assessment regimes | formalised ((1) structural) |

Counts: 10 formalised, 0 partial, 2 structural (85.3, 85.11), 0 omitted.

Time: every period here is a CPR period counted by r 2.8. The 7-day
periods count every day; the 3-day periods (rr 85.4(2), (4), 85.6(2), (4),
85.8(2), (4)) are 5 days or less, so Saturdays, Sundays, bank holidays,
Christmas Day and Good Friday do not count (r 2.8(4)).

The r 83.3(11) extension mentioned after r 85.7(6) is taken from
`CPR.Part83.Main` (`Part83.part85Expiry`).
-/

namespace CPR
namespace Part85

open Date Part02 Calendar

/-! ## r 85.1: scope -/

/-- The three kinds of claim to which Part 85 applies (r 85.1(2)). -/
inductive ClaimKind
  /-- (2)(a): goods of which control has been taken belong to the claimant
  and not the debtor (Section III). -/
  | controlledGoods
  /-- (2)(b): goods, money or chattels taken or to be taken under a writ of
  execution, or their proceeds or value, belong to the claimant (Section IV). -/
  | executedGoods
  /-- (2)(c): the debtor claims goods are exempt goods (Section V). -/
  | exemptGoods
  deriving DecidableEq, Repr

/-- r 85.1(1): the Section of the Part governing each kind of claim. -/
def ClaimKind.sectionNo : ClaimKind → Nat
  | .controlledGoods => 3
  | .executedGoods => 4
  | .exemptGoods => 5

/-- Who makes the claim: a third party for (a)–(b), the debtor for (c). -/
def ClaimKind.byDebtor : ClaimKind → Bool
  | .exemptGoods => true
  | _ => false

/-- The person to whom the notice of claim is given and who forwards it:
an enforcement agent (Schedule 12) or an enforcement officer (writ of
execution). -/
inductive Officer
  | enforcementAgent | enforcementOfficer
  deriving DecidableEq, Repr

/-! ## r 85.2: interpretation -/

/-- Writs relevant to r 85.2(1)(s). -/
inductive Writ
  | possession | delivery | sequestration
  /-- (s)(iv)(aa) -/
  | fieriFaciasDeBonisEcclesiasticis
  /-- (s)(iv)(bb) -/
  | sequestrariDeBonisEcclesiasticis
  /-- A further writ in aid of any of the above. -/
  | inAid
  /-- A writ of control (s 62(4) of the Act). -/
  | control
  deriving DecidableEq, Repr

/-- r 85.2(1)(s): a "writ of execution" includes the listed writs and writs
in aid, but not a writ of control. -/
def Writ.isWritOfExecution : Writ → Bool
  | .control => false
  | _ => true

/-- Writs relating to ecclesiastical property (r 85.2(1)(s)(iv)). -/
def Writ.ecclesiastical : Writ → Bool
  | .fieriFaciasDeBonisEcclesiasticis | .sequestrariDeBonisEcclesiasticis => true
  | _ => false

/-- r 85.2(1)(m): the relevant enforcement officer is the single officer
to whom the writ is directed, or, if it is directed to two or more, the one
to whom it is allocated. Officers are numbered. -/
def relevantEnforcementOfficer (directedTo : List Nat) (allocatedTo : Option Nat) : Option Nat :=
  match directedTo with
  | [o] => some o
  | [] => none
  | _ => allocatedTo.filter (fun o => directedTo.contains o)

/-- A writ directed to one officer: that officer, whatever any allocation
says. -/
theorem single_officer (o : Nat) (a : Option Nat) :
    relevantEnforcementOfficer [o] a = some o := rfl

/-- Courts are numbered. -/
abbrev Court := Nat

/-- r 85.2(1)(g): the debtor's home court is the Central Office or District
Registry of the High Court, or the County Court hearing centre, serving the
address where the debtor resides or carries on business. -/
structure HomeCourts where
  highCourt : Court
  countyCourt : Court
  deriving Repr

def HomeCourts.isHomeCourt (h : HomeCourts) (c : Court) : Bool :=
  c == h.highCourt || c == h.countyCourt

/-- Where the power to take control or to execute came from. -/
inductive PowerSource
  /-- A writ or warrant issued by a court (writ or warrant of control, or
  writ of execution). -/
  | instrument (issuingCourt : Court)
  /-- An enactment (enforcement power under Sch 12 conferred directly). -/
  | enactment
  deriving DecidableEq, Repr

/-! ## Notices of claim: rr 85.4(1), 85.6(1), 85.8(1) -/

/-- The contents a notice of claim must include. -/
structure NoticeOfClaim where
  /-- (a) full name and address, confirmed as the address for service.
  [QA r85-8-1-a] r 85.8(1)(a) reads "their full name and address and that
  address is their address for service", without the words "confirmation
  that such" of rr 85.4(1)(a) and 85.6(1)(a). Modelling choice: r 85.8(1)(a)
  is read as requiring the same confirmation. -/
  nameAndAddressForService : Bool
  /-- (b) list of all the goods claimed. -/
  goodsListed : Bool
  /-- (c) grounds of claim for each item. -/
  groundsPerItem : Bool
  /-- The day the goods were removed. -/
  removedOn : Date
  /-- The day the notice was given. -/
  givenOn : Date
  deriving Repr

/-- rr 85.4(1) and 85.6(1): "as soon as practicable but in any event within
7 days of the goods being removed"; r 85.8(1): "as soon as practicable and in
any event within 7 days of the removal of the goods". Modelling choice: "as
soon as practicable" is not modelled separately; the 7-day outer limit is. -/
abbrev NoticeOfClaim.inTime (cal : Calendar) (n : NoticeOfClaim) : Prop :=
  withinDaysAfter cal 7 n.removedOn n.givenOn

abbrev NoticeOfClaim.complies (cal : Calendar) (n : NoticeOfClaim) : Prop :=
  n.nameAndAddressForService = true ∧ n.goodsListed = true ∧ n.groundsPerItem = true ∧
    n.inTime cal

/-- The notice must be given on or before the 7th day after removal. -/
theorem notice_deadline (cal : Calendar) (n : NoticeOfClaim) :
    n.inTime cal ↔ n.removedOn.num ≤ n.givenOn.num ∧ n.givenOn.num ≤ n.removedOn.num + 7 :=
  withinDaysAfter_long cal (by decide) _ _

/-- rr 85.4(2), 85.6(2), 85.8(2): when the agent's or officer's duty to pass
the notice on arises. rr 85.4(2) and 85.6(2) apply only to a notice "which
complies with paragraph (1)"; r 85.8(2) has no such words.

Modelling choice: complying with paragraph (1) includes giving the notice
within its 7 days. -/
abbrev forwardingDutyArises (cal : Calendar) (k : ClaimKind) (n : NoticeOfClaim) : Prop :=
  k = .exemptGoods ∨ n.complies cal

/-- A third party's late notice of claim (to controlled or executed goods)
does not oblige the agent or officer to tell the creditor. -/
theorem late_third_party_notice_no_duty (cal : Calendar) (k : ClaimKind) (n : NoticeOfClaim)
    (hk : k ≠ .exemptGoods) (hl : ¬ n.inTime cal) : ¬ forwardingDutyArises cal k n := by
  rintro (h | ⟨_, _, _, h⟩)
  · exact hk h
  · exact hl h

/-- A debtor's exempt-goods notice must be passed on even if late or
incomplete (r 85.8(2) has no "which complies" qualification). -/
theorem exempt_notice_always_forwarded (cal : Calendar) (n : NoticeOfClaim) :
    forwardingDutyArises cal .exemptGoods n := Or.inl rfl

/-- rr 85.4(2), 85.6(2), 85.8(2): "within 3 days" of receipt (r 2.8(4):
weekends and holidays excluded). -/
abbrev forwardedInTime (cal : Calendar) (received forwarded : Date) : Prop :=
  withinDaysAfter cal 3 received forwarded

/-- rr 85.4(4), 85.6(4), 85.8(4): the agent or officer notifies the claimant
(or debtor) "within 3 days" of receiving the reply. -/
abbrev outcomeNotifiedInTime (cal : Calendar) (received notified : Date) : Prop :=
  withinDaysAfter cal 3 received notified

/-! ## Replies: rr 85.4(3), 85.6(3), 85.8(3) -/

/-- A reply, item by item (goods are numbered). Admission or dispute may be
in whole or in part. -/
structure Reply where
  givenOn : Date
  /-- The day the agent or officer received it. -/
  receivedOn : Date
  admits : Nat → Bool

/-- A person to whom notice of the claim was given: the creditor or another
claimant to the goods. -/
structure Respondent where
  isCreditor : Bool
  /-- The day the respondent received notice of the claim. -/
  noticeReceived : Date
  reply : Option Reply

/-- "within 7 days after receiving the notice of claim". -/
abbrev replyInTime (cal : Calendar) (received replied : Date) : Prop :=
  withinDaysAfter cal 7 received replied

def Respondent.repliedInTime (cal : Calendar) (r : Respondent) : Bool :=
  match r.reply with
  | none => false
  | some x => decide (replyInTime cal r.noticeReceived x.givenOn)

/-- The respondent has failed to give the required notice within the period:
the 7 days are over without an in-time reply. -/
def Respondent.defaulted (cal : Calendar) (asOf : Date) (r : Respondent) : Bool :=
  !r.repliedInTime cal && decide (r.noticeReceived.num + 7 < asOf.num)

/-- rr 85.4(7), 85.6(7), 85.8(7): the agent or officer may seek the court's
directions, and protection from claims, when the creditor or another
claimant given notice has failed to reply within the period. -/
def maySeekDirections (cal : Calendar) (asOf : Date) (rs : List Respondent) : Bool :=
  rs.any (Respondent.defaulted cal asOf)

/-- If everyone replied in time, there is no power to seek directions under
rr 85.4(7), 85.6(7), 85.8(7). -/
theorem no_directions_if_all_replied (cal : Calendar) (asOf : Date) (rs : List Respondent)
    (h : ∀ r ∈ rs, r.repliedInTime cal = true) : maySeekDirections cal asOf rs = false := by
  simp only [maySeekDirections, List.any_eq_false]
  intro r hr
  simp [Respondent.defaulted, h r hr]

/-- Nor is there such a power while no respondent's 7 days have run out. -/
theorem no_directions_too_early (cal : Calendar) (asOf : Date) (rs : List Respondent)
    (h : ∀ r ∈ rs, asOf.num ≤ r.noticeReceived.num + 7) :
    maySeekDirections cal asOf rs = false := by
  simp only [maySeekDirections, List.any_eq_false]
  intro r hr
  have := h r hr
  simp [Respondent.defaulted]
  omega

/-- The reply admits item `i`. -/
def Respondent.admitsItem (r : Respondent) (i : Nat) : Bool :=
  match r.reply with
  | none => false
  | some x => x.admits i

/-- rr 85.4(6), 85.6(6), 85.8(6): the enforcement power (or right to
execute) ceases as to item `i`, and the goods must be made available for
collection. For controlled and executed goods the creditor's admission is
enough; for exempt goods r 85.8(6) needs a notice "from a creditor and from
any other claimant" admitting the claim.

Modelling choice: an admission takes effect whenever it is received, even
after the 7 days. -/
def released (k : ClaimKind) (creditor : Respondent) (others : List Respondent) (i : Nat) : Bool :=
  creditor.admitsItem i && (k != .exemptGoods || others.all (fun r => r.admitsItem i))

/-- For third-party claims another claimant's dispute does not stop the
creditor's admission releasing the goods. -/
theorem third_party_release_creditor_only (k : ClaimKind) (hk : k ≠ .exemptGoods)
    (c : Respondent) (others : List Respondent) (i : Nat) :
    released k c others i = c.admitsItem i := by
  cases k <;> simp_all [released]

/-- For exempt goods, if one other claimant fails to admit, the enforcement
power continues, whatever the creditor says. -/
theorem exempt_release_needs_everyone (c : Respondent) (others : List Respondent) (i : Nat)
    (r : Respondent) (hr : r ∈ others) (hn : r.admitsItem i = false) :
    released .exemptGoods c others i = false := by
  simp only [released, bne_self_eq_false, Bool.false_or, Bool.and_eq_false_iff]
  right
  simp only [List.all_eq_false]
  exact ⟨r, hr, by simp [hn]⟩

/-- rr 85.4(5), 85.6(5), 85.8(5): a creditor who admits is not liable for
the agent's or officer's fees and expenses incurred after the agent or
officer received the admission.

Modelling choice: (i) the protection is given only by an admission of the
whole claim (every item claimed); (ii) a fee incurred on the day of receipt
is treated as incurred before it; (iii) the rules protect a creditor who
gives notice "in accordance with paragraph (3)", which could be read as
requiring the notice to be given within the 7 days; an admission is treated
as protecting the creditor whenever it is given; (iv) [QA r85-8-5]
r 85.8(5) speaks of a creditor "who gives notice in accordance with
paragraph (3) admitting a claim to controlled goods or to executed goods",
but the r 85.8(3) notice says "whether the claim to exempt goods is admitted
or disputed"; it is read as protecting a creditor who admits the claim to
exempt goods (`r85_8_5Protects`). The words match r 85.4(5), which deals
with claims to controlled goods. -/
def creditorLiableForFee (claimed : List Nat) (creditor : Respondent) (feeOn : Date) : Bool :=
  match creditor.reply with
  | some x => !(claimed.all x.admits) || decide (feeOn.num ≤ x.receivedOn.num)
  | none => true

/-- [QA r85-8-5] Whether r 85.8(5) protects a creditor who admits a claim of
kind `k`: `literal` for the words "a claim to controlled goods or to executed
goods", otherwise the modelled reading (the claim to exempt goods that
r 85.8 concerns). -/
def r85_8_5Protects (literal : Bool) (k : ClaimKind) : Bool :=
  if literal then k != .exemptGoods else k == .exemptGoods

/-- [QA r85-8-5] Read literally, r 85.8(5) never protects a creditor who
admits the only claim r 85.8 is about, a claim to exempt goods. -/
theorem r85_8_5_readings_differ :
    r85_8_5Protects true .exemptGoods = false ∧ r85_8_5Protects false .exemptGoods = true :=
  ⟨rfl, rfl⟩

theorem admitting_creditor_not_liable_later (claimed : List Nat) (c : Respondent) (x : Reply)
    (hr : c.reply = some x) (hall : claimed.all x.admits = true) (feeOn : Date)
    (hafter : x.receivedOn.num < feeOn.num) : creditorLiableForFee claimed c feeOn = false := by
  simp [creditorLiableForFee, hr, hall]
  omega

/-! ## Venue: rr 85.5(5), 85.6(8), 85.7(4), 85.8(8), 85.9(5) -/

/-- r 85.5(5) and r 85.9(5): the court that issued the writ or warrant, or,
if the power was conferred by an enactment, the debtor's home court. -/
def mayApplyDisputed (src : PowerSource) (home : HomeCourts) (c : Court) : Bool :=
  match src with
  | .instrument i => c == i
  | .enactment => home.isHomeCourt c

/-- rr 85.6(8), 85.7(4): the court that issued the writ of execution. -/
def mayApplyExecuted (issuingCourt c : Court) : Bool := c == issuingCourt

/-- r 85.8(8): an agent's or officer's application for directions on an
exempt goods claim goes to the issuing court, or, for an enactment, to the
County Court hearing centre which is the debtor's home court. -/
def mayApplyExemptDirections (src : PowerSource) (home : HomeCourts) (c : Court) : Bool :=
  match src with
  | .instrument i => c == i
  | .enactment => c == home.countyCourt

/-- The two exempt-goods venue rules differ: for an enactment power the
debtor's own application (r 85.9(5)) may go to the High Court home court,
but the agent's application for directions (r 85.8(8)) may not. -/
theorem exempt_directions_county_court_only (home : HomeCourts)
    (hd : home.highCourt ≠ home.countyCourt) :
    mayApplyDisputed .enactment home home.highCourt = true ∧
      mayApplyExemptDirections .enactment home home.highCourt = false := by
  simp [mayApplyDisputed, mayApplyExemptDirections, HomeCourts.isHomeCourt, hd]

/-- Where there is a writ or warrant, rr 85.5(5) and 85.9(5) send the
application to the issuing court and nowhere else. -/
theorem instrument_issuing_court (i : Court) (home : HomeCourts) (c : Court) :
    mayApplyDisputed (.instrument i) home c = true ↔ c = i := by
  simp [mayApplyDisputed]

/-- The same holds for an agent's or officer's application for directions
under r 85.8(8). -/
theorem instrument_issuing_court_directions (i : Court) (home : HomeCourts) (c : Court) :
    mayApplyExemptDirections (.instrument i) home c = true ↔ c = i := by
  simp [mayApplyExemptDirections]

/-! ## Service: rr 85.5(3)–(4), 85.7(3), 85.9(3)–(4) -/

inductive CourtLevel
  | highCourt | countyCourt
  deriving DecidableEq, Repr

/-- Who serves the application notice and evidence. -/
inductive Server
  | applicant | court
  deriving DecidableEq, Repr

/-- In the High Court the applicant serves; in the County Court the
applicant gives the court the respondents' addresses and the court serves
(rr 85.5(3)–(4), 85.9(3)–(4)). For executed goods (r 85.7(3)) the claimant
always serves. -/
def server : ClaimKind → CourtLevel → Server
  | .executedGoods, _ => .applicant
  | _, .highCourt => .applicant
  | _, .countyCourt => .court

/-- The respondents to be served (or whose addresses are given):
the creditor, other claimants of whom the applicant is aware, and the
agent or officer. -/
inductive ServiceTarget
  | creditor | knownOtherClaimants | agentOrOfficer
  deriving DecidableEq, Repr

def respondentsToServe : List ServiceTarget := [.creditor, .knownOtherClaimants, .agentOrOfficer]

/-! ## r 85.5: disputed claim to controlled goods -/

/-- r 85.5(2): what supports the application (also r 85.7(2); r 85.9(2)
omits (a)(i), money). -/
structure Evidence where
  /-- (a)(i) specifying any money. -/
  money : Bool
  /-- (a)(ii) describing the goods claimed. -/
  goods : Bool
  /-- (a)(iii) grounds. -/
  grounds : Bool
  /-- (b) copies of supporting documents. -/
  documents : Bool

def Evidence.complete (k : ClaimKind) (e : Evidence) : Bool :=
  (k == .exemptGoods || e.money) && e.goods && e.grounds && e.documents

/-- r 85.5(6): the required payments (Sch 12 para 60(4)(a)) are made on
issue, unless the claimant instead seeks, immediately after issue and on
notice, a direction that a proportion of the value of the goods be paid. -/
structure RequiredPayments where
  paidOnIssue : Bool
  proportionDirectionSought : Bool
  /-- Whether, at the time the Master or District Judge considers the
  application, the required payments have been made. -/
  madeByNow : Bool

def RequiredPayments.complies (p : RequiredPayments) : Bool :=
  p.paidOnIssue || p.proportionDirectionSought

/-- The initial powers of a Master or District Judge on receipt of an
application (rr 85.5(8), 85.7(6), 85.9(7)). -/
inductive InitialPower
  | furtherEvidence | directionsHearing | listHearing
  /-- r 85.5(8)(d): determine or list a hearing on the required payments or
  the value of the goods. -/
  | requiredPaymentsAmount
  /-- r 85.5(8)(e): stay or dismiss if the required payments have not been
  made. -/
  | stayOrDismissForNonPayment
  | retentionSaleDisposal | determineIssues
  deriving DecidableEq, Repr

/-- Which initial powers exist for which kind of claim, given whether the
required payments have been made. The required-payments powers exist only
for claims to controlled goods (Sch 12 para 60), and the power to stay or
dismiss only if the payments have not been made. -/
def InitialPower.available (p : InitialPower) (k : ClaimKind) (paymentsMade : Bool) : Bool :=
  match p with
  | .requiredPaymentsAmount => k == .controlledGoods
  | .stayOrDismissForNonPayment => k == .controlledGoods && !paymentsMade
  | _ => true

/-- r 85.5(8)(e): no stay or dismissal for non-payment once the required
payments are made. -/
theorem no_stay_when_paid (k : ClaimKind) :
    InitialPower.stayOrDismissForNonPayment.available k true = false := by
  simp [InitialPower.available]

/-- rr 85.7(6), 85.9(7): no required-payments powers for executed or exempt
goods. -/
theorem no_payment_powers_outside_controlled (k : ClaimKind) (hk : k ≠ .controlledGoods)
    (b : Bool) :
    InitialPower.requiredPaymentsAmount.available k b = false ∧
      InitialPower.stayOrDismissForNonPayment.available k b = false := by
  cases k <;> simp_all [InitialPower.available]

/-! ## r 85.7: the r 83.3(11) note -/

/-- r 83.3(11), as described in the note to r 85.7: after an application
under r 85.7(2) a writ of execution remains valid "until 12 months from the
conclusion of the application proceedings". This is Part 83's
`part85Expiry` (the corresponding date 12 months after the conclusion). -/
abbrev writValidityExtendedUntil (conclusion : Date) : Date := Part83.part85Expiry conclusion

/-! ## r 85.9: the debtor's application on a disputed exempt goods claim -/

/-- [QA r85-9-2] r 85.9(2): "The debtor must make an application within
7 days of receiving the notice under rule 85.8(3)". The r 85.8(3) notice is
given by the creditor and any other claimant "to the enforcement agent or
relevant enforcement officer", not to the debtor
(`exemptNoticeRecipients`); the debtor learns that the claim is disputed
only from the notification under r 85.8(4). Read literally, the debtor's
7 days never start.

Modelling choice: the period runs from the debtor's receipt of the
r 85.8(4) notification that the claim is disputed. -/
abbrev exemptApplicationInTime (cal : Calendar) (notified applied : Date) : Prop :=
  withinDaysAfter cal 7 notified applied

/-- Parties to the notices in r 85.8 on a claim to exempt goods. -/
inductive ExemptNoticeParty
  | debtor | creditor | otherClaimant | agentOrOfficer
  deriving DecidableEq, Repr

/-- [QA r85-9-2] Who receives each r 85.8 notice: the r 85.8(3) notice goes
to the enforcement agent or relevant enforcement officer; the r 85.8(4)
notification goes to the debtor. -/
def exemptNoticeRecipients : Nat → List ExemptNoticeParty
  | 3 => [.agentOrOfficer]
  | 4 => [.debtor]
  | _ => []

/-- [QA r85-9-2] The debtor never receives the r 85.8(3) notice from which
r 85.9(2), read literally, runs the debtor's 7 days; the debtor does receive
the r 85.8(4) notification. -/
theorem debtor_never_receives_85_8_3 :
    ExemptNoticeParty.debtor ∉ exemptNoticeRecipients 3 ∧
      ExemptNoticeParty.debtor ∈ exemptNoticeRecipients 4 := by decide

/-! ## r 85.10: powers at a hearing -/

/-- r 85.10(1): powers at any hearing. -/
inductive HearingPower
  | summaryDetermination | directionsForIssues | issueTried
  /-- (d), (e) required payments under Sch 12 para 60(5), TCG reg 49. -/
  | requiredPaymentsDirections | requiredPaymentsSummary
  | retentionSaleDisposalProceeds | anyAppropriateOrder
  deriving DecidableEq, Repr

/-- r 85.10(2): a barring order may be made where the claimant (or debtor)
did not appear, or appeared but failed or refused to comply with an order. -/
def mayMakeBarringOrder (didNotAppear failedToComply : Bool) : Bool :=
  didNotAppear || failedToComply

/-- Parties to a claim to goods subject to enforcement. -/
inductive Party
  | creditor
  | claimant (id : Nat)
  deriving DecidableEq, Repr

/-- r 85.10(2): after a barring order against claimant `b`, is the claim of
`x` against `y` barred? Only `b`'s (and those claiming under `b`) claims
against the creditor or any other claimant. -/
def barred (b : Nat) (x y : Party) : Bool :=
  x == .claimant b && y != x

/-- r 85.10(2): a barring order does not affect the rights of other
claimants as between themselves. -/
theorem barring_leaves_others (b i j : Nat) (hi : i ≠ b) :
    barred b (.claimant i) (.claimant j) = false := by
  simp [barred, hi]

/-- r 85.10(2): the barred claimant is barred against the creditor. -/
theorem barred_against_creditor (b : Nat) : barred b (.claimant b) .creditor = true := by
  simp [barred]

/-- r 85.10(3): where a claimant alleges entitlement by way of security for
debt (under a bill of sale or otherwise), the court may order sale and
direct application of the proceeds. -/
def mayOrderSaleForSecurity (claimsBySecurity : Bool) : Bool := claimsBySecurity

/-! ## r 85.12: costs -/

/-- r 85.12(2): on the claimant's (or debtor's) failure to appear, the
court may direct that the agent's or officer's and the creditor's costs be
assessed by a Master, District Judge, Costs Judge or Costs Officer. -/
def mayDirectAssessment (failedToAppear : Bool) : Bool := failedToAppear

/-- The regulations the court applies when the debtor asks it to assess
the enforcement costs (r 85.12(3)–(4)). -/
inductive CostsRegime
  /-- Taking Control of Goods (Fees) Regulations 2014. -/
  | tcgFees2014
  /-- High Court Enforcement Officers Regulations 2004, Sch 3. -/
  | hceoSchedule3
  deriving DecidableEq, Repr

/-- r 85.12(3)–(4). `none`: no regime is prescribed (exempt goods claims;
sequestration and ecclesiastical writs). -/
def costsRegime (k : ClaimKind) (w : Writ) : Option CostsRegime :=
  match k with
  | .controlledGoods => some .tcgFees2014
  | .executedGoods =>
    if w == .sequestration || w.ecclesiastical then none else some .hceoSchedule3
  | .exemptGoods => none

/-- r 85.12(4): the costs of executing a writ of sequestration are never
assessed under HCEO Regulations Sch 3. -/
theorem sequestration_not_schedule3 (k : ClaimKind) :
    costsRegime k .sequestration ≠ some .hceoSchedule3 := by
  cases k <;> simp [costsRegime]

/-! ## Dated examples -/

private abbrev ew := Calendar.englandWales
private abbrev ymd := Date.ofYMD

/-- A debtor's exempt-goods claim over Christmas 2026.

* Goods removed Monday 7 December 2026; the debtor's notice is due by
  Monday 14 December (r 85.8(1)).
* The agent receives it on 14 December and must tell the creditor within
  3 days, i.e. by Thursday 17 December.
* The creditor receives that notice on 17 December and must reply by
  Thursday 24 December (r 85.8(3)).
* The agent receives the reply on 24 December and must notify the debtor
  within 3 days: Christmas Day, the weekend and the Boxing Day substitute
  (Monday 28 December) do not count, so the last day is Thursday
  31 December (r 85.8(4)).
* The debtor receives that on 31 December and must apply by Thursday
  7 January 2027 (r 85.9(2)).
-/
def exemptNotice (d : Date) : NoticeOfClaim := ⟨true, true, true, ymd 2026 12 7, d⟩

example : (exemptNotice (ymd 2026 12 14)).complies ew := by decide
example : ¬ (exemptNotice (ymd 2026 12 15)).complies ew := by decide
example : lastDayWithin ew 3 (ymd 2026 12 14) = some (ymd 2026 12 17) := by decide
example : forwardedInTime ew (ymd 2026 12 14) (ymd 2026 12 17) := by decide
example : ¬ forwardedInTime ew (ymd 2026 12 14) (ymd 2026 12 18) := by decide
example : replyInTime ew (ymd 2026 12 17) (ymd 2026 12 24) := by decide
example : ¬ replyInTime ew (ymd 2026 12 17) (ymd 2026 12 25) := by decide
example : lastDayWithin ew 3 (ymd 2026 12 24) = some (ymd 2026 12 31) := by decide
example : outcomeNotifiedInTime ew (ymd 2026 12 24) (ymd 2026 12 31) := by decide
example : ¬ outcomeNotifiedInTime ew (ymd 2026 12 24) (ymd 2027 1 1) := by decide
example : exemptApplicationInTime ew (ymd 2026 12 31) (ymd 2027 1 7) := by decide
example : ¬ exemptApplicationInTime ew (ymd 2026 12 31) (ymd 2027 1 8) := by decide

/-- A 3-day period starting on a Friday: notice of claim received by the
agent on Friday 11 December 2026 must be passed on by Wednesday
16 December. -/
example : lastDayWithin ew 3 (ymd 2026 12 11) = some (ymd 2026 12 16) := by decide
example : ¬ forwardedInTime ew (ymd 2026 12 11) (ymd 2026 12 17) := by decide

/-- The late exempt-goods notice of 15 December must still be passed on;
a third party's notice given on the same day need not be. -/
example : forwardingDutyArises ew .exemptGoods (exemptNotice (ymd 2026 12 15)) :=
  exempt_notice_always_forwarded ew _
example : ¬ forwardingDutyArises ew .controlledGoods (exemptNotice (ymd 2026 12 15)) := by decide

/-- A creditor who received notice on 17 December and has not replied is in
default on Friday 25 December, but not on Thursday 24 December. -/
def silentCreditor : Respondent := ⟨true, ymd 2026 12 17, none⟩
example : maySeekDirections ew (ymd 2026 12 24) [silentCreditor] = false := by decide
example : maySeekDirections ew (ymd 2026 12 25) [silentCreditor] = true := by decide

/-- An exempt goods claim to items 1 and 2: the creditor admits both, but
another claimant admits only item 1, so only item 1 is released; on a
third-party claim the creditor's admission alone would release both. -/
def creditorAdmits : Respondent :=
  ⟨true, ymd 2026 12 17, some ⟨ymd 2026 12 21, ymd 2026 12 22, fun i => i == 1 || i == 2⟩⟩
def otherAdmitsOne : Respondent :=
  ⟨false, ymd 2026 12 17, some ⟨ymd 2026 12 21, ymd 2026 12 22, fun i => i == 1⟩⟩
example : released .exemptGoods creditorAdmits [otherAdmitsOne] 1 = true := by decide
example : released .exemptGoods creditorAdmits [otherAdmitsOne] 2 = false := by decide
example : released .controlledGoods creditorAdmits [otherAdmitsOne] 2 = true := by decide

/-- The admitting creditor (admission received 22 December) is liable for
fees incurred on 22 December but not on 23 December. -/
example : creditorLiableForFee [1, 2] creditorAdmits (ymd 2026 12 22) = true := by decide
example : creditorLiableForFee [1, 2] creditorAdmits (ymd 2026 12 23) = false := by decide

/-- Executed goods: application proceedings concluded 29 February 2028; the
writ remains valid until 28 February 2029. -/
example : writValidityExtendedUntil (ymd 2028 2 29) = ymd 2029 2 28 := by decide

/-- A writ directed to officers 4 and 9 and allocated to 9. -/
example : relevantEnforcementOfficer [4, 9] (some 9) = some 9 := by decide
example : relevantEnforcementOfficer [4, 9] (some 7) = none := by decide

end Part85
end CPR
