import CPR.Part30.Main

/-!
# Practice Direction 30: Transfer

Supplements CPR Part 30.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part30/pd_part30>,
page "Updated: Monday, 30 January 2017", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, Part 30 up to date to
17 Dec 2026), and the statutory provisions from legislation.gov.uk (Enterprise
Act 2002 s 16; Digital Markets, Competition and Consumers Act 2024 s 101).

| Para      | Subject                                                     | Status |
|-----------|-------------------------------------------------------------|--------|
| 1–2       | Financial limits; PD 29 para 2                              | structural |
| 3         | Transfer takes effect when the order is made                | formalised |
| 4.1–4.2   | Notice of transfer                                          | formalised |
| 5.1–5.2   | Appeal against a transfer within the County Court           | formalised |
| 6.1–6.2   | Applications to set aside a transfer order                  | formalised |
| 7         | Transfer on the r 30.3(2)(g) criterion                      | formalised (linked to r 30.3(2)(g)) |
| 8.1–8.13  | Transfers to and from the Competition Appeal Tribunal (Enterprise Act 2002) | formalised (8.4 factors as fields) |
| 9.1–9.2   | Transfer to or from the Intellectual Property Enterprise Court | formalised (factors as fields) |
| 10.1–10.4 | Transfers under the Digital Markets, Competition and Consumers Act 2024 | formalised |

Counts: 8 formalised, 0 partial, 1 structural, 0 omitted.

## Source check

The rules cited in the practice direction (rr 23.10, 30.1, 30.3(2)(g), 30.4,
30.5, 58.1(2), 58.2, 58.4(2), 63.18 and Part 52) and the statutory provisions
(Enterprise Act 2002 s 16(1), (4)–(6); Competition Act 1998 s 47A; Digital
Markets, Competition and Consumers Act 2024 s 101(2), (5), (6)) are read from
legislation.gov.uk. s 101(5) of the 2024 Act allows rules of court to
provide for transfers "from the Tribunal to the appropriate court or from
the appropriate court to the Tribunal", and by s 101(6)(a) the appropriate
court in England and Wales is the High Court. Points in the text:

* [QA pd30-para8-9] Para 8.9 allows transfer to the Commercial Court of a
  claim that "falls within the scope of rule 58.2(2)". r 58.2 makes the
  commercial list a specialist list and puts a judge in charge of it; the
  scope of the list (a "commercial claim") is r 58.1(2), which r 30.8(4)
  and para 10.3 cite for the same purpose.
* [QA pd30-para8-4] Para 8.4 reads "the court must consider all the
  circumstances of the case including the wishes of the parties" and then
  lists (1) to (3) with no words, such as "and whether", joining them to
  that sentence. There is no full stop after "parties".
* [QA pd30-contents] The contents table omits the heading "Transfer from the
  High Court to the Competition Appeal Tribunal under section 16(1) of the
  Enterprise Act 2002" (paras 8.10 to 8.13), which is in the body.
-/

namespace CPR
namespace PD30

open Date Part30

/-! ## Paras 3–4: date and notice of transfer -/

/-- Para 3: a transfer order takes effect on the date it is made. -/
def effectiveDate (orderMade : Date) : Date := orderMade

/-- Para 4.1: the notice from the transferring court to the receiving court. -/
structure TransferNotice where
  /-- (1) the name of the case. -/
  caseName : Bool
  /-- (2) the number of the case. -/
  caseNumber : Bool
  deriving DecidableEq, Repr

def TransferNotice.complete (n : TransferNotice) : Bool := n.caseName && n.caseNumber

/-- Paras 4.1–4.2: what the transferring court does on a transfer order:
send notice to the receiving court at once and, at the same time, notify
the parties under r 30.4(1). -/
structure TransferSteps where
  notice : TransferNotice
  sentImmediately : Bool
  partiesNotifiedAtSameTime : Bool
  deriving DecidableEq, Repr

def TransferSteps.complete (s : TransferSteps) : Bool :=
  s.notice.complete && s.sentImmediately && s.partiesNotifiedAtSameTime

/-! ## Paras 5–6: appeals and applications to set aside -/

/-- The two courts involved in a transfer. -/
inductive Side
  | transferring
  | receiving
  deriving DecidableEq, Repr

/-- Para 5.1: an appeal against a District Judge's order transferring
proceedings within the County Court is made in the receiving court. Para
5.2: the receiving court may remit it to the transferring court. -/
def appealHeardIn (remitted : Bool) : Side :=
  if remitted then .transferring else .receiving

/-- Para 6.1: an application to set aside a transfer order (for example under
r 23.10) is made to the court that made the order, which is the transferring
court. -/
def setAsideMadeTo : Side := .transferring

/-- An appeal and a set-aside application go to different courts unless the
appeal is remitted. -/
theorem appeal_and_set_aside_differ : appealHeardIn false ≠ setAsideMadeTo := by decide

/-! ## Para 7: the human rights criterion -/

/-- Para 7: a transfer on the r 30.3(2)(g) criterion (a declaration of
incompatibility under s 4 of the Human Rights Act 1998) only where there is a
real prospect that a declaration will be made. -/
abbrev mayRelyOnCriterion (c : Criterion) (realProspectOfDeclaration : Bool) : Prop :=
  c = .humanRightsDeclaration → realProspectOfDeclaration = true

/-- The other r 30.3(2) criteria are not restricted by para 7. -/
theorem other_criteria_free (c : Criterion) (h : c ≠ .humanRightsDeclaration) :
    mayRelyOnCriterion c false := fun e => absurd e h

/-! ## Paras 8 and 10: the Competition Appeal Tribunal -/

/-- The court ordering a transfer to the Tribunal. -/
inductive Court
  | highCourt
  | countyCourt
  deriving DecidableEq, Repr

/-- The kinds of transfer between the courts and the Competition Appeal
Tribunal (the CAT) for which PD 30 provides. -/
inductive CATTransfer
  /-- Paras 8.3–8.6: court to CAT, a claim to which s 47A of the Competition
  Act 1998 applies (Enterprise Act 2002 s 16(4)). -/
  | toCATs47A
  /-- Paras 8.7–8.9: CAT to High Court, a s 47A claim (Enterprise Act 2002
  s 16(5)). -/
  | fromCATs47A
  /-- Paras 8.10–8.13: High Court to CAT, an infringement issue (Section 16
  Enterprise Act 2002 Regulations 2015, under s 16(1)).

  [QA pd30-contents] The contents table has no entry for the heading of
  these paragraphs. -/
  | toCATInfringement
  /-- Paras 10.2–10.3: CAT to High Court, a claim under s 101 of the 2024 Act
  (s 101(5)). -/
  | fromCATDMCC
  /-- Para 10.4: High Court to CAT, a claim under s 101 of the 2024 Act
  (s 101(5)). -/
  | toCATDMCC
  deriving DecidableEq, Repr

namespace CATTransfer

/-- Whether the transfer is to the Tribunal. -/
def toTribunal : CATTransfer → Bool
  | .toCATs47A | .toCATInfringement | .toCATDMCC => true
  | _ => false

/-- Paras 8.3, 8.10 and 10.4: which courts may order a transfer to the
Tribunal. Para 8.3 names the High Court and the County Court, and para 8.10
the High Court.

Modelling choice: para 10.4 says "The court". It is read as the High Court,
which is the court named in the heading above para 10.4 ("Transfer from the
High Court to the Competition Appeal Tribunal") and the only "appropriate
court" in England and Wales under s 101(5)–(6) of the 2024 Act. -/
def courtMayOrder : CATTransfer → Court → Bool
  | .toCATs47A, _ => true
  | .toCATInfringement, c => c == .highCourt
  | .toCATDMCC, c => c == .highCourt
  | _, _ => false

/-- Paras 8.3, 8.10 and 10.4: a transfer to the Tribunal may be ordered on
the court's own initiative or on the application of the claimant or the
defendant. -/
inductive Initiator
  | court
  | claimant
  | defendant
  | other
  deriving DecidableEq, Repr

def mayInitiate : Initiator → Bool
  | .other => false
  | _ => true

/-- Paras 8.7 and 10.2: a claim the Tribunal transfers to the High Court
goes to the Competition List of the Business and Property Division at the
Rolls Building. -/
def destination : CATTransfer → Option CompetitionVenue
  | .fromCATs47A | .fromCATDMCC => some .competitionList
  | _ => none

/-- Paras 8.6 and 8.13: Part 52 governs an appeal against a transfer order
under para 8.3 or 8.10. -/
def part52Appeal : CATTransfer → Bool
  | .toCATs47A | .toCATInfringement => true
  | _ => false

end CATTransfer

/-- Para 8.4: matters the court considers on a para 8.3 transfer, besides all
the circumstances and the parties' wishes. Each field records whether the
matter is present.

[QA pd30-para8-4] The paragraph has no words joining items (1) to (3) to the
rest of the sentence; they are read as further matters to be considered. -/
structure S47AFactors where
  /-- (1) a similar s 47A claim on the same infringement is before the
  Tribunal. -/
  similarClaimBeforeCAT : Bool
  /-- (2) the Tribunal has decided a similar s 47A claim on the same
  infringement. -/
  similarClaimDecided : Bool
  /-- (3) the Tribunal has considerable expertise from many cases on the same
  or similar infringements. -/
  considerableExpertise : Bool
  deriving DecidableEq, Repr

/-- Paras 8.5 and 8.12: on ordering a transfer to the Tribunal the court must
at once send the Tribunal a notice naming the case and all the papers, and
notify the parties. -/
structure CATSteps where
  noticeWithName : Bool
  allPapers : Bool
  partiesNotified : Bool
  deriving DecidableEq, Repr

def CATSteps.complete (s : CATSteps) : Bool := s.noticeWithName && s.allPapers && s.partiesNotified

/-- Para 8.8: on a transfer in from the Tribunal under para 8.7 the High
Court allocates a case number and lists a case management hearing before a
judge. -/
structure TransferInSteps where
  caseNumber : Bool
  cmHearingListed : Bool
  deriving DecidableEq, Repr

/-- Paras 8.9 and 10.3: a party to a claim transferred in from the Tribunal
may apply to transfer it to the Commercial Court if it is a commercial claim
(r 58.1(2)); the application goes to a judge of the list (r 58.4(2),
r 30.5(3)).

[QA pd30-para8-9] Para 8.9 cites "rule 58.2(2)"; the scope of the
commercial list is r 58.1(2), which para 10.3 and r 30.8(4) cite. -/
def commercialTransferAvailable (k : CATTransfer) (commercialClaim : Bool) : Bool :=
  k.destination == some .competitionList && commercialClaim

/-- Paras 8.2 and 10.1: rr 30.1, 30.4 and 30.5 and paras 3 and 6 apply to
Tribunal transfers. -/
def appliedProvisions : List String := ["r 30.1", "r 30.4", "r 30.5", "para 3", "para 6"]

/-- Every transfer into the High Court from the Tribunal starts in the
Competition List, so a refused Commercial Court application leaves it there,
as r 30.8(4) provides for competition claims raised in other proceedings. -/
theorem from_cat_competition_list (k : CATTransfer) (h : k.toTribunal = false) :
    k.destination = some .competitionList := by
  cases k <;> simp_all [CATTransfer.toTribunal, CATTransfer.destination]

/-- The County Court may order a transfer to the Tribunal under para 8.3 (a
s 47A claim). It has no power under para 8.10 or para 10.4. -/
example : CATTransfer.courtMayOrder .toCATs47A .countyCourt = true ∧
    CATTransfer.courtMayOrder .toCATInfringement .countyCourt = false ∧
    CATTransfer.courtMayOrder .toCATDMCC .countyCourt = false := by decide

/-! ## Para 9: the Intellectual Property Enterprise Court -/

/-- Para 9.1: the matters the court considers on a transfer to or from the
Intellectual Property Enterprise Court (r 63.18). Each field records that
the court considered the matter. -/
structure IPECFactors where
  /-- (1) whether a party can afford to bring or defend the claim only in
  the IPEC. -/
  affordability : Bool
  /-- (2)(a) the value of the claim, including the value of an injunction. -/
  value : Bool
  /-- (2)(b) the complexity of the issues. -/
  complexity : Bool
  /-- (2)(c) the estimated length of the trial. -/
  trialLength : Bool
  deriving DecidableEq, Repr

def IPECFactors.allConsidered (f : IPECFactors) : Bool :=
  f.affordability && f.value && f.complexity && f.trialLength

/-- Para 9.2: what the court may add when ordering an IPEC transfer. -/
structure IPECTerms where
  /-- (1) terms for the transfer. -/
  terms : Bool
  /-- (2) reduced or no costs where it allows the claimant to withdraw. -/
  reducedCostsOnWithdrawal : Bool
  deriving DecidableEq, Repr

/-- Para 9.2(2): the costs power arises only where the claimant is allowed to
withdraw. -/
abbrev mayReduceCosts (claimantAllowedToWithdraw : Bool) : Prop :=
  claimantAllowedToWithdraw = true

end PD30
end CPR
