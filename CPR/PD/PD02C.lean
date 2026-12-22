import CPR.Part02.Interpretation

/-!
# Practice Direction 2C: Starting proceedings in the County Court

Supplements CPR Part 2.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part02/practice-direction-2c-starting-proceedings-in-the-county-court>,
page "Updated: Thursday, 10 August 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para    | Subject                                                       | Status |
|---------|---------------------------------------------------------------|--------|
| 1       | Scope: proceedings in the County Court                         | structural |
| 2       | A claim may be started in any hearing centre unless otherwise provided | formalised |
| 3.1     | Claims that must be started at a particular centre; wrong centre | formalised |
| 3.2     | Part 7 money claims: Civil National Business Centre, Production Centre, Money Claim Online | formalised |
| 3.3     | Companies Acts and LLP Act 2000 proceedings                   | formalised |
| 3.4     | Time orders under s 129 Consumer Credit Act 1974              | formalised |
| 3.5     | Mental Health Act 1983 applications                           | formalised |
| 4(1)    | Sending a claim to a more appropriate centre                   | formalised |
| 4.2     | Court Finder tool                                              | structural |
| 5.1–5.3 | Where applications in existing claims are made                 | formalised |

Counts: 8 formalised, 0 partial, 2 structural, 0 omitted.

## Source check

PD 2C cites Part 7 and Practice Direction 7B. Practice Direction 7B is
"Production Centre" (it supplements r 7.10), and Practice Direction 7C is
"Money Claim Online". r 2.7 lets the court deal with a case at any place it
considers appropriate (`Part02.mayDealWithCaseAt`); PD 2C governs where
proceedings are started, not where they are dealt with. Points in the text:

* [QA pd02c-para3-3] Para 3.3 consists of a single sub-paragraph numbered
  "(1)"; there is no sub-paragraph (2).
* [QA pd02c-para3-4] Para 3.4 refers to a time order under "section
  129(1)(b) or 129(1)(ba) of the Consumer Credit Act 2006". Section 129 is
  in the Consumer Credit Act 1974; para (ba) was inserted into it by the
  Consumer Credit Act 2006.
* [QA pd02c-para4] Para 4 is numbered "4" followed by "(1)", and the next
  paragraph is "4.2". The heading of para 4 is printed twice, the first time
  with a full stop, at the end of para 3.5.
* [QA pd02c-para5-2] Para 5.2 has no full stop.
-/

namespace CPR
namespace PD02C

/-! ## Paras 1–3: where proceedings are started -/

/-- The kinds of claim or application for which para 3 makes provision. -/
inductive ClaimKind
  /-- Para 3.2(1): a Part 7 claim for an amount of money, with no special
  procedure under the Rules or a practice direction. -/
  | part7Money
  /-- Para 3.2(2): a Part 7 claim by a person permitted to use the
  Production Centre under PD 7B. -/
  | productionCentre
  /-- Para 3.2(3): a Part 7 claim to be issued through Money Claim Online. -/
  | moneyClaimOnline
  /-- Para 3.3(1): County Court proceedings under the Companies Acts or the
  Limited Liability Partnerships Act 2000. [QA pd02c-para3-3] Para 3.3 has
  a sub-paragraph (1) and no other. -/
  | companies
  /-- [QA pd02c-para3-4] Para 3.4: a claim by a debtor or hirer for a time
  order under s 129(1)(b) or (ba) of the Consumer Credit Act 1974. -/
  | timeOrder
  /-- Para 3.5(a): an application under the Mental Health Act 1983, other
  than under s 30. -/
  | mentalHealth
  /-- Para 3.5(b): an application under s 30 of the Mental Health Act 1983. -/
  | mentalHealthS30
  /-- Any other claim or application (para 2). -/
  | other
  deriving DecidableEq, Repr

/-- The places to which a claim form may be sent or at which it may be
filed. -/
inductive Place
  /-- A County Court hearing centre, identified by name. -/
  | hearingCentre (name : String)
  /-- The County Court at Central London. -/
  | centralLondon
  /-- The Civil National Business Centre, Northampton. -/
  | cnbc
  /-- The Production Centre at the Civil National Business Centre. -/
  | productionCentre
  /-- Electronic issue through Money Claim Online. -/
  | electronic
  deriving DecidableEq, Repr

/-- The facts that decide the correct place. -/
structure Facts where
  kind : ClaimKind
  /-- Para 3.3: the hearing centres permitted by an enactment. -/
  permittedByEnactment : List String
  /-- Para 3.4: the centre where the debtor or hirer resides or carries on
  business. -/
  debtorCentre : String
  /-- Para 3.5(a): the centre serving the address where the patient lives. -/
  patientCentre : String
  /-- Para 3.5(b): the court or hearing centre that made the s 29 order. -/
  s29Centre : String
  deriving DecidableEq, Repr

/-- Paras 2 and 3: whether starting the proceedings at `p` complies. The
centres of paras 3.3 to 3.5 are given by name, as `Place.hearingCentre`. -/
def Facts.correctPlace (f : Facts) (p : Place) : Bool :=
  match f.kind, p with
  | .part7Money, .cnbc => true
  | .productionCentre, .productionCentre => true
  | .moneyClaimOnline, .electronic => true
  | .companies, .hearingCentre n => f.permittedByEnactment.contains n
  | .companies, .centralLondon => true
  | .timeOrder, .hearingCentre n => n == f.debtorCentre
  | .mentalHealth, .hearingCentre n => n == f.patientCentre
  | .mentalHealthS30, .hearingCentre n => n == f.s29Centre
  | .other, .hearingCentre _ => true
  | .other, .centralLondon => true
  | _, _ => false

/-- Para 3.1(2): what may happen to a claim started at the wrong centre. -/
inductive WrongCentreOutcome
  /-- Sent to the correct centre and issued there. -/
  | sentAndIssued
  /-- Returned to the claimant unissued. -/
  | returnedUnissued
  deriving DecidableEq, Repr

/-- A Part 7 money claim may not be started at a local hearing centre. -/
theorem money_claim_not_local (f : Facts) (h : f.kind = .part7Money) (n : String) :
    f.correctPlace (.hearingCentre n) = false := by
  simp [Facts.correctPlace, h]

/-- Para 2: a claim with no special provision may be started at any hearing
centre. -/
theorem other_any_centre (f : Facts) (h : f.kind = .other) (n : String) :
    f.correctPlace (.hearingCentre n) = true := by
  simp [Facts.correctPlace, h]

/-- Para 3.3: Companies Act proceedings may always be started at Central
London, whatever the enactment permits. -/
theorem companies_central_london (f : Facts) (h : f.kind = .companies) :
    f.correctPlace .centralLondon = true := by
  simp [Facts.correctPlace, h]

/-- Para 3.2(3): any document, application or request, other than a Money
Claim Online application or one filed electronically, goes to the Civil
National Business Centre. -/
def para3_2_3Destination (filedElectronically : Bool) : Place :=
  if filedElectronically then .electronic else .cnbc

/-! ## Para 4: sending to a more appropriate centre -/

/-- [QA pd02c-para4] Para 4(1): where a court officer considers that a claim
or application could more appropriately be determined at a different
hearing centre, it may be sent there. -/
def maySendElsewhere (officerConsidersMoreAppropriate : Bool) : Bool :=
  officerConsidersMoreAppropriate

/-! ## Para 5: applications in existing claims -/

/-- The state of an existing claim, for para 5. -/
structure Existing where
  /-- The centre where the claim was started or to which it has been
  transferred (para 5.1). -/
  currentCentre : Place
  /-- Para 5.2: the court where the trial is to take place, if the parties
  have been notified of a fixed date for the trial. -/
  trialCourt : Option Place
  /-- Para 5.3: the claim was started in the Civil National Business Centre. -/
  startedInCNBC : Bool
  /-- Para 5.3: the hearing centre to which the claim has been sent, if any. -/
  sentTo : Option Place
  deriving DecidableEq, Repr

/-- Paras 5.1–5.3: where an application in an existing claim must be made.

Modelling choice: paras 5.1–5.3 overlap. Para 5.2 (a fixed trial date) is
read as the most specific and applied first; then para 5.3 (claims started
in the Civil National Business Centre); then the general rule of para 5.1.
[QA pd02c-para5-2] Para 5.2 has no full stop. -/
def Existing.applicationVenue (e : Existing) : Place :=
  match e.trialCourt with
  | some t => t
  | none =>
    if e.startedInCNBC then e.sentTo.getD .cnbc else e.currentCentre

/-- Para 5.3: while a CNBC claim has not been sent out, applications go to
the Civil National Business Centre. -/
theorem cnbc_until_sent (c : Place) :
    (Existing.mk c none true none).applicationVenue = .cnbc := rfl

/-- Once a fixed trial date has been notified, the trial court takes the
application wherever the claim started. -/
theorem trial_court_first (e : Existing) (t : Place) (h : e.trialCourt = some t) :
    e.applicationVenue = t := by
  simp [Existing.applicationVenue, h]

example : (Existing.mk .cnbc none true (some (.hearingCentre "Leeds"))).applicationVenue
    = .hearingCentre "Leeds" := rfl

end PD02C
end CPR
