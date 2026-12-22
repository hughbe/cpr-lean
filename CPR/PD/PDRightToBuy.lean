import CPR.Part03.Main

/-!
# Practice Direction – Solicitors' Negligence in Right to Buy Cases (Transfer of Existing and New Claims to the Chancery Division and Appointment of Designated Judge)

The practice direction has no number and supplements no CPR Part.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/practice-direction-solicitors-negligence-in-right-to-buy-cases>,
page "Updated: Monday, 30 January 2017", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026), and
the County Courts Act 1984 from legislation.gov.uk.

| Para    | Subject                                                     | Status |
|---------|-------------------------------------------------------------|--------|
| 1       | Definition of a Right to Buy Claim                          | formalised |
| 2.1–2.2 | Existing High Court claims: assignment and transfer         | formalised |
| 3       | Existing County Court claims: transfer                      | formalised |
| 4.1–4.2 | New claims: where commenced; transfer                       | formalised |
| 5.1–5.2 | Notification to Tandem Law; register                        | formalised |
| 6       | Automatic stay on assignment                                | formalised |
| 7.1–7.3 | Nominated judge; applications; orders across claims         | structural |
| 8       | Substitution of the nominated Master or judge               | structural |
| 9       | Failure to comply: assessment of costs                      | structural |

Counts: 6 formalised, 0 partial, 3 structural, 0 omitted.

The practice direction divides claims by "the date on which this Practice
Direction was issued", which the page does not give; the model takes it as
an input `issued` [QA pdrighttobuy-date].

## Source check

r 30.2(4) (transfer between the Royal Courts of Justice and district
registries) and r 30.5 (transfer between Divisions) are current. Section
42(2) and (3) of the County Courts Act 1984 allow the County Court to
transfer proceedings to the High Court, on its own motion or on a party's
application. Points in the text:

* [QA pdrighttobuy-bpd] The practice direction sends every claim to "the
  general list of the Central Registry of the Chancery Division", assigns
  it to the "Chief Chancery Master" and gives functions to "the
  Chancellor". Since 1 October 2026 the rules refer instead to the
  Business and Property Division and its President (S.I. 2026/817)
  (`Location`).
* [QA pdrighttobuy-sales] The heading of para 7 and its contents entry read
  "Assignment to Mr Justice Sales"; para 7.1 provides for a judge nominated
  by the Chancellor, and Sales J left the Chancery Division on appointment
  to the Court of Appeal in 2014.
* [QA pdrighttobuy-r3-1-2-m] Paras 2.2, 3 and 4.2 cite "CPR Parts 3.1(2)(m)
  and 3.3(1)" for transfer of the court's own initiative. Since 1 October
  2024 r 3.1(2)(m) is the power to dismiss or give judgment after a decision
  on a preliminary issue; the general power to take any other step is
  r 3.1(2)(p) (`citedPower`). The paragraphs also cite rules as "CPR Parts".
* [QA pdrighttobuy-date] Paras 2.1, 2.2, 3 and 4.1 turn on the date on which
  the practice direction was issued, which the page does not state
  (`Claim.existing`).
* [QA pdrighttobuy-para3] Para 3 refers to a claim "commenced in a County
  Court", and paras 3 and 4.2 cite s 42(1) of the County Courts Act 1984 for
  a party's application to transfer to the High Court. There has been a
  single County Court since 22 April 2014, and s 42(1) concerns proceedings
  that an enactment requires to be in the High Court; the general power to
  transfer is s 42(2) (`TransferPower`).
* [QA pdrighttobuy-para5-1] Para 5.1(v) reads "the transfer of any claim",
  with no destination and no paragraph number. Items (ii) and (iii) cover
  the transfers of paras 2.2 and 3, and the transfer of a new claim under
  para 4.2 has no other item (`Event`).
-/

namespace CPR
namespace PDRightToBuy

open Date

/-! ## Para 1: Right to Buy Claims -/

/-- Para 1: the facts that make a claim a Right to Buy Claim. -/
structure ClaimFacts where
  /-- Damages or equitable compensation against a solicitor or firm (or a
  former one). -/
  againstSolicitor : Bool
  /-- The solicitor acted for the claimant on exercising the right to buy a
  council house under the Housing Act 1985. -/
  rightToBuyRetainer : Bool
  /-- The claimant was allegedly advised by a mortgage broker or introducer. -/
  brokerOrIntroducer : Bool
  /-- The claim is concerned solely with an alleged defect in title or
  conveyancing error. -/
  solelyTitleOrConveyancing : Bool
  deriving DecidableEq, Repr

def ClaimFacts.isRightToBuyClaim (f : ClaimFacts) : Bool :=
  f.againstSolicitor && f.rightToBuyRetainer && f.brokerOrIntroducer
    && !f.solelyTitleOrConveyancing

/-- A claim about nothing but a conveyancing error is not a Right to Buy
Claim, even where a broker was involved. -/
theorem conveyancing_only_excluded (f : ClaimFacts) (h : f.solelyTitleOrConveyancing = true) :
    f.isRightToBuyClaim = false := by
  simp [ClaimFacts.isRightToBuyClaim, h]

/-! ## Paras 2–4: where the claim goes -/

/-- Where a claim is proceeding.

[QA pdrighttobuy-bpd] The practice direction names the Central Registry of
the Chancery Division and the Chief Chancery Master. -/
inductive Location
  /-- The general list of the Central Registry of the Chancery Division. -/
  | centralRegistry
  /-- Elsewhere in the High Court. -/
  | otherHighCourt
  /-- The County Court. -/
  | countyCourt
  deriving DecidableEq, Repr

/-- A Right to Buy Claim and where it is. -/
structure Claim where
  /-- The day the claim was commenced. -/
  commenced : Date
  location : Location
  deriving DecidableEq, Repr

/-- Paras 2–3: the claim existed when the practice direction was issued on
`issued`.

[QA pdrighttobuy-date] The page does not give that date.

Modelling choice: para 4.1 speaks of a claim commenced "after the date of
this Practice Direction" and paras 2–3 of one commenced "prior to" it; a
claim commenced on the day itself is treated as new. -/
def Claim.existing (issued : Date) (c : Claim) : Bool := c.commenced.num < issued.num

/-- What the practice direction does with the claim. -/
inductive Action
  /-- Para 2.1: assigned in the first instance to the Chief Chancery Master. -/
  | assign
  /-- Paras 2.2, 3, 4.2: transferred to the Central Registry and assigned. -/
  | transferAndAssign
  deriving DecidableEq, Repr

/-- Paras 2.1, 2.2, 3, 4.1 and 4.2: every Right to Buy Claim ends up in the
Central Registry assigned to the Chief Chancery Master; only those already
there need no transfer. -/
def action (c : Claim) : Action :=
  match c.location with
  | .centralRegistry => .assign
  | _ => .transferAndAssign

/-- Para 6: on assignment the claim is stayed automatically, unless the
Chief Chancery Master directs otherwise, until the court lifts the stay. -/
def stayedOnAssignment (masterDirectsOtherwise : Bool) : Bool := !masterDirectsOtherwise

/-- Paras 2.2, 3 and 4.2: an application to transfer is made by letter
drawing attention to the practice direction; no Part 23 application notice
is needed. -/
def applicationNoticeNeeded : Bool := false

/-- The statutory and rule powers of transfer cited.

[QA pdrighttobuy-para3] Paras 3 and 4.2 cite s 42(1) of the County Courts
Act 1984 for a party's application; on legislation.gov.uk s 42(1) is the
duty to transfer (or strike out) proceedings that an enactment requires to
be in the High Court, and s 42(2) is the general power. -/
inductive TransferPower
  /-- r 30.2(4): between the Royal Courts of Justice and a district registry. -/
  | r30_2_4
  /-- r 30.5: between Divisions. -/
  | r30_5
  /-- s 42(1) CCA 1984, as cited. -/
  | cca42_1
  /-- s 42(3) CCA 1984: on the court's own motion or a party's application. -/
  | cca42_3
  deriving DecidableEq, Repr

/-- The transfer powers the practice direction cites for each location. -/
def citedPowers : Location → List TransferPower
  | .centralRegistry => []
  | .otherHighCourt => [.r30_2_4, .r30_5]
  | .countyCourt => [.cca42_1, .cca42_3]

/-- [QA pdrighttobuy-r3-1-2-m] The power the practice direction cites as
"CPR Parts 3.1(2)(m)" for transfer of the court's own initiative. In the
current lettering (S.I. 2024/839, from 1 October 2024) that letter is the
power to dismiss or give judgment after deciding a preliminary issue. -/
def citedPower : Part03.Power := .disposeAfterPreliminaryIssue

/-- The power now at r 3.1(2)(m) is not the general power to take any other
step for managing the case, which is r 3.1(2)(p). -/
theorem cited_power_not_other_step : citedPower ≠ .otherStep := by decide

/-! ## Para 5: notification and register -/

/-- Para 5.1: the events that the claimant's solicitors notify to Tandem
Law, with the parties' names and the address of the property.

[QA pdrighttobuy-para5-1] Item (v) is printed as "the transfer of any
claim". The constructor `otherTransfer` stands for a transfer that is not
within items (ii) and (iii), which includes the transfer of a new claim
under para 4.2. -/
inductive Event
  | assignment          -- (i)
  | transferHighCourt   -- (ii)
  | transferCountyCourt -- (iii)
  | newClaim            -- (iv)
  | otherTransfer       -- (v)
  | protocolLetter      -- (vi)
  | standstill          -- (vii)
  deriving DecidableEq, Repr

/-- Para 5.1: the notification. -/
structure Notification where
  event : Event
  partiesNamed : Bool
  propertyAddressWithPostcode : Bool
  deriving DecidableEq, Repr

def Notification.complete (n : Notification) : Bool :=
  n.partiesNamed && n.propertyAddressWithPostcode

/-- Para 5.2: a claim is on the register if notified under para 5.1 or if it
is proceeding in the Central Registry assigned to the Chief Chancery Master,
or Tandem Law acts in it (issued or not). -/
def onRegister (notified inCentralRegistryAssigned tandemActs : Bool) : Bool :=
  notified || inCentralRegistryAssigned || tandemActs

/-! ## Examples -/

abbrev ymd := Date.ofYMD

/-- With an issue date of 1 June 2009 (assumed for illustration), a claim
commenced in the County Court on 3 March 2009 is an existing claim to be
transferred; one commenced on 1 June 2009 is a new claim. -/
example : Claim.existing (ymd 2009 6 1) ⟨ymd 2009 3 3, .countyCourt⟩ = true := by decide
example : Claim.existing (ymd 2009 6 1) ⟨ymd 2009 6 1, .countyCourt⟩ = false := by decide
example : action ⟨ymd 2009 3 3, .countyCourt⟩ = .transferAndAssign := rfl

end PDRightToBuy
end CPR
