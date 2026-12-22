import CPR.Part03.Main

/-!
# Practice Direction – Pre-Action Conduct and Protocols

The practice direction has no number and supplements no single CPR Part.
rr 3.1(4)–(6) and 44.2(5)(a) refer to it.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/pd_pre-action_conduct>,
page "Updated: Wednesday, 6 April 2022", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para  | Subject                                                       | Status |
|-------|---------------------------------------------------------------|--------|
| 1–2   | Protocols; scope of the practice direction; false statements  | formalised |
| 3     | Objectives of pre-action conduct                             | formalised (as a checklist) |
| 4–5   | Proportionality; disproportionate costs not recoverable       | formalised (`complianceCostsRecoverable`) |
| 6     | Steps: letter of claim; response in 14 days or up to 3 months; key documents | formalised |
| 7     | Experts                                                       | structural |
| 8–11  | Settlement and ADR                                            | structural |
| 12    | Stocktake                                                     | structural |
| 13–16 | Compliance; failure; orders; sanctions; interest up to 10% above base rate | formalised (linked to r 3.1(5)) |
| 17    | Limitation                                                    | structural |
| 18    | Protocols in force                                            | formalised (table) |

Counts: 6 formalised, 0 partial, 4 structural, 0 omitted.

r 2.8 applies to periods in practice directions (r 2.8(1)(b)), so the
14 days of para 6(b) is a period of more than 5 days in which every day
counts; the 3 months are calendar months (r 2.10).

## Source check

The rules cited (rr 3.1(4)–(6), 35.4(1), 44.3(5) and Part 36) say what the
practice direction says of them, except as follows:

* [QA pdpreactionconduct-para13] Para 13 says the court will take
  non-compliance into account "when making orders for costs (see CPR
  44.3(5)(a))". r 44.3(5)(a) lists "the sums in issue in the proceedings"
  as a factor in proportionality. The provision on conduct before the
  proceedings, and compliance with this practice direction and the
  protocols, is r 44.2(5)(a).
* [QA pdpreactionconduct-para2] Para 2 prints "applies.A person who
  knowingly makes a false statement" with no space after the full stop.
* [QA pdpreactionconduct-para10] The note after para 10 opens a bracket,
  "(Information on mediation …", that is never closed.
* [QA pdpreactionconduct-para18] The table in para 18 lists 14 protocols and
  does not list the Pre-action Protocol for Resolution of Package Travel
  Claims, which r 26.15 (Table 1, complexity band 2(b)) names
  (`protocols`, `package_travel_not_listed`).
-/

namespace CPR
namespace PDPreActionConduct

open Date Part02

/-! ## Paras 1–2: scope -/

/-- Para 2: the practice direction applies where no approved pre-action
protocol applies; otherwise the protocol governs (para 6).
[QA pdpreactionconduct-para2] The second sentence of para 2, on false
statements in pre-action documents, is run into the first. -/
def pdApplies (protocolApplies : Bool) : Bool := !protocolApplies

/-! ## Para 3: objectives -/

/-- Para 3: the information exchanged is sufficient for the parties to do
each of these things. -/
structure Objectives where
  understandPositions : Bool  -- (a)
  decideHowToProceed : Bool   -- (b)
  trySettlement : Bool        -- (c)
  considerADR : Bool          -- (d)
  efficientManagement : Bool  -- (e)
  reduceCosts : Bool          -- (f)
  deriving DecidableEq, Repr

def Objectives.met (o : Objectives) : Bool :=
  o.understandPositions && o.decideHowToProceed && o.trySettlement && o.considerADR
    && o.efficientManagement && o.reduceCosts

/-! ## Paras 4–5: proportionality -/

/-- Para 5: the costs of complying with a protocol or the practice direction
are recoverable as costs of the proceedings only if they are proportionate
(r 44.3(5)). Para 4 (no tactical use; only reasonable and proportionate
steps) states a standard of conduct and has no declaration. -/
def complianceCostsRecoverable (proportionate : Bool) : Bool := proportionate

/-- Disproportionate costs of compliance are not recoverable. -/
theorem disproportionate_not_recoverable : complianceCostsRecoverable false = false := rfl

/-! ## Para 6: steps before issue -/

/-- Para 6(a): the letter of claim. -/
structure LetterOfClaim where
  /-- Concise details of the claim, including its basis. -/
  basis : Bool
  /-- A summary of the facts. -/
  facts : Bool
  /-- What the claimant wants from the defendant. -/
  remedy : Bool
  /-- Whether money is claimed. -/
  moneyClaimed : Bool
  /-- If money, how the amount is calculated. -/
  calculation : Bool
  deriving DecidableEq, Repr

def LetterOfClaim.complete (l : LetterOfClaim) : Bool :=
  l.basis && l.facts && l.remedy && (!l.moneyClaimed || l.calculation)

/-- Para 6(b): how complex the case is, for the time to respond. -/
inductive Complexity
  | straightforward
  | veryComplex
  /-- A case between the two, where the response is due within "a reasonable
  time"; the last day of that time is an input. -/
  | other (lastDay : Date)
  deriving DecidableEq, Repr

/-- Para 6(b): the response is within the time expected.

Modelling choice: "14 days in a straightforward case" is read as "within 14
days after" the letter is received; "no more than 3 months in a very complex
one" as no later than the corresponding date 3 months after receipt. For
cases between the two, the reasonable last day is an input. -/
abbrev responseInTime (cal : Calendar) (c : Complexity) (received responded : Date) : Prop :=
  received.num ≤ responded.num ∧
  match c with
  | .straightforward => withinDaysAfter cal 14 received responded
  | .veryComplex => responded.num ≤ (received.addMonths 3).num
  | .other d => responded.num ≤ d.num

/-- Para 6(b): the defendant's response. -/
structure Response where
  /-- Whether the claim is accepted. -/
  acceptedStated : Bool
  accepted : Bool
  /-- If not accepted, the reasons and the facts and parts disputed. -/
  reasonsAndDisputes : Bool
  /-- Whether a counterclaim is made, and its details if so. -/
  counterclaimStated : Bool
  counterclaim : Bool
  counterclaimDetails : Bool
  deriving DecidableEq, Repr

def Response.complete (r : Response) : Bool :=
  r.acceptedStated && (r.accepted || r.reasonsAndDisputes) && r.counterclaimStated
    && (!r.counterclaim || r.counterclaimDetails)

/-- In a straightforward case the 14 days count every day (r 2.8(4) does not
apply to periods over 5 days). -/
theorem straightforward_by_day_14 (cal : Calendar) (r d : Date) :
    responseInTime cal .straightforward r d ↔ r.num ≤ d.num ∧ d.num ≤ r.num + 14 := by
  unfold responseInTime
  rw [withinDaysAfter_long cal (by decide)]
  constructor
  · rintro ⟨h, h'⟩; exact h'
  · rintro h; exact ⟨h.1, h⟩

/-! ## Paras 13–16: compliance and sanctions -/

/-- Para 14: the grounds on which the court may find a failure of
compliance. -/
inductive FailureGround
  /-- (a) insufficient information for the para 3 objectives. -/
  | insufficientInformation
  /-- (b) a protocol time limit, or a reasonable period, not kept. -/
  | timeLimit
  /-- (c) unreasonable refusal of ADR, or no response to an invitation. -/
  | adrRefusal
  deriving DecidableEq, Repr

/-- Para 15: the orders the court may make on non-compliance. -/
inductive Order
  | relieveFromCompliance  -- (a)
  | stayForCompliance      -- (b)
  | sanctions              -- (c)
  deriving DecidableEq, Repr

/-- Para 13: the court looks at compliance in substance; minor or technical
infringements, especially in urgent matters, are not likely to concern it.
The power in para 15 exists only on a finding under para 14. -/
abbrev mayOrder (grounds : List FailureGround) (_ : Order) : Prop := grounds ≠ []

/-- Para 16: the sanctions listed. -/
inductive Sanction
  /-- (a) the party at fault pays the costs, or part of them. -/
  | costs
  /-- (b) costs on the indemnity basis. -/
  | indemnityCosts
  /-- (c) a claimant at fault loses interest, or gets a lower rate. -/
  | reducedInterest
  /-- (d) a defendant at fault pays a higher rate, not more than 10% above
  base rate, for a specified period. -/
  | enhancedInterest (rateBp : Nat)
  deriving DecidableEq, Repr

/-- Para 16(c)–(d): which party may suffer each sanction. -/
def Sanction.against : Sanction → Part03.Role → Bool
  | .reducedInterest, r => r == .claimant
  | .enhancedInterest _, r => r == .defendant
  | _, _ => true

/-- Para 16(d): the enhanced rate must not exceed base rate plus 10%
(rates in basis points). -/
abbrev Sanction.withinCap (s : Sanction) (baseBp : Nat) : Prop :=
  match s with
  | .enhancedInterest r => r ≤ baseBp + 1000
  | _ => True

/-- Para 13 with r 3.1(4)–(5): failing without good reason to comply with
this practice direction is a failure to comply with a practice direction,
on which the court may order a payment into court. -/
theorem noncompliance_may_found_payment_in :
    Part03.mayOrderPaymentIn ⟨.practiceDirection, true⟩ := by
  decide

/-- The same holds for a relevant pre-action protocol. -/
theorem protocol_noncompliance_may_found_payment_in :
    Part03.mayOrderPaymentIn ⟨.preActionProtocol, true⟩ := by
  decide

/-! ## Para 18: protocols in force -/

/-- Para 18: the protocols listed and the date given for each, as printed.
For the low value road traffic protocol the table gives 30 April 2010,
"extended from 31 July 2013"; the first date is recorded. -/
def protocols : List (String × Date) :=
  [("Personal Injury", Date.ofYMD 2015 4 6),
   ("Resolution of Clinical Disputes", Date.ofYMD 2015 4 6),
   ("Construction and Engineering", Date.ofYMD 2016 11 9),
   ("Defamation", Date.ofYMD 2000 10 2),
   ("Professional Negligence", Date.ofYMD 2000 7 16),
   ("Judicial Review", Date.ofYMD 2015 4 6),
   ("Disease and Illness", Date.ofYMD 2003 12 8),
   ("Housing Disrepair", Date.ofYMD 2015 4 6),
   ("Possession Claims by Social Landlords", Date.ofYMD 2015 4 6),
   ("Possession Claims for Mortgage Arrears", Date.ofYMD 2015 4 6),
   ("Dilapidation of Commercial Property", Date.ofYMD 2012 1 1),
   ("Low Value Personal Injury Road Traffic Accident Claims", Date.ofYMD 2010 4 30),
   ("Low Value Personal Injury Employers' and Public Liability Claims", Date.ofYMD 2013 7 31),
   ("Personal Injury Claims Below the Small Claims Limit in Road Traffic Accidents",
     Date.ofYMD 2021 5 31)]

theorem protocols_length : protocols.length = 14 := rfl

/-- [QA pdpreactionconduct-para18] The Package Travel Claims protocol, named
in r 26.15 Table 1, is not in the table. -/
theorem package_travel_not_listed :
    protocols.all (fun p => p.1 != "Resolution of Package Travel Claims") = true := by
  decide

/-! ## Examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- A letter of claim received on Monday 4 January 2027 in a straightforward
case should be answered by Monday 18 January 2027; in a very complex case,
by 4 April 2027. -/
example : responseInTime ew .straightforward (ymd 2027 1 4) (ymd 2027 1 18) := by decide
example : ¬ responseInTime ew .straightforward (ymd 2027 1 4) (ymd 2027 1 19) := by decide
example : responseInTime ew .veryComplex (ymd 2027 1 4) (ymd 2027 4 4) := by decide
example : ¬ responseInTime ew .veryComplex (ymd 2027 1 4) (ymd 2027 4 5) := by decide

/-- With base rate at 4%, para 16(d) allows enhanced interest of up to 14%. -/
example : (Sanction.enhancedInterest 1400).withinCap 400 := by decide
example : ¬ (Sanction.enhancedInterest 1401).withinCap 400 := by decide

end PDPreActionConduct
end CPR
