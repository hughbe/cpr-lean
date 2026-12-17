import CPR.Part02.Time

/-!
# CPR Part 19 (continued): derivative claims and group litigation
(rr 19.14–19.26)

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/19>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part19>
(page "Updated: Saturday, 6 April 2024"). The rule-status table for the whole
Part is in `CPR/Part19/Main.lean`. This file type-checks on its own (it does
not import `Main`), and its names live in the sub-namespaces
`CPR.Part19.Derivative` and `CPR.Part19.GLO` so the two files do not clash.

Source check: rr 19.14–19.26 as modelled here match in substance the
legislation.gov.uk text (<https://www.legislation.gov.uk/uksi/1998/3132/part/19>,
current to 14 December 2026). The one 2024–2026 change is to r 19.22(2)(d) (S.I. 2026/817 r 7,
1 October 2026), reflected in `GLO.Venue`; see the note there and the
`## Source check` section of `CPR/Part19/Main.lean`.
-/

namespace CPR
namespace Part19

open Date Part02

namespace Derivative

/-! ## r 19.14: how derivative claims are started -/

/-- The body for whose benefit the remedy is sought. -/
inductive Body where
  /-- A company within Chapter 1 of Part 11 of the Companies Act 2006. -/
  | companyCA2006
  /-- r 19.17(1)(a)(i): a body corporate outside Chapter 1 of Part 11. -/
  | otherBodyCorporate
  /-- r 19.17(1)(a)(ii): a trade union. -/
  | tradeUnion
  deriving DecidableEq, Repr

/-- A derivative claim as started. -/
structure Claim where
  body : Body
  /-- r 19.14(1)(b): made pursuant to an order under s 996 CA 2006 (then
  outside rr 19.14–19.18). -/
  underS996Order : Bool
  /-- r 19.14(2): claim form headed "Derivative Claim". -/
  headedDerivativeClaim : Bool
  /-- r 19.14(3): the body is a defendant. -/
  bodyIsDefendant : Bool
  deriving DecidableEq, Repr

/-- r 19.14(1)–(3): the claim is properly started (or r 19.14 does not apply). -/
abbrev properlyStarted (c : Claim) : Prop :=
  c.underS996Order = true ∨ (c.headedDerivativeClaim = true ∧ c.bodyIsDefendant = true)

/-- Steps after issue (r 19.14(4)). -/
inductive Step where
  /-- (a) a step permitted or required by r 19.15 or r 19.17. -/
  | permissionProcedure
  /-- (b) an urgent application for interim relief. -/
  | urgentInterimRelief
  /-- Anything else. -/
  | other
  deriving DecidableEq, Repr

/-- r 19.14(4): after issue, the claimant may take a step without the court's
permission only if it is within (a) or (b). -/
def stepNeedsPermission : Step → Bool
  | .other => true
  | _ => false

theorem only_listed_steps_free (s : Step) :
    stepNeedsPermission s = false ↔ s = .permissionProcedure ∨ s = .urgentInterimRelief := by
  cases s <;> simp [stepNeedsPermission]

/-! ## r 19.15: application for permission (CA 2006) -/

/-- r 19.15(4)(a)–(d): documents sent to the company. -/
structure NoticePack where
  /-- (a) notice in the prescribed form. -/
  prescribedNotice : Bool
  /-- (b) copies of the claim form and particulars of claim. -/
  claimFormAndParticulars : Bool
  /-- (c) the application notice. -/
  applicationNotice : Bool
  /-- (d) the evidence in support. -/
  evidence : Bool
  deriving DecidableEq, Repr

/-- r 19.15(4), and r 19.16(3) which disapplies (4)(b) on a takeover. -/
def NoticePack.complete (p : NoticePack) (takeover : Bool) : Bool :=
  p.prescribedNotice && (takeover || p.claimFormAndParticulars) && p.applicationNotice
    && p.evidence

/-- The claimant's compliance with r 19.15 on the permission application. -/
structure PermissionApplication where
  /-- r 19.15(2)(a): Part 23 application notice filed at issue. -/
  applicationFiledAtIssue : Bool
  /-- r 19.15(2)(b): written evidence filed at issue. -/
  evidenceFiledAtIssue : Bool
  /-- r 19.15(3): the company is (wrongly) a respondent. -/
  companyMadeRespondent : Bool
  /-- r 19.15(4): what was sent to the company. -/
  pack : NoticePack
  /-- r 19.15(7): order that the company need not (yet) be notified. -/
  nonNotificationOrder : Bool
  /-- r 19.15(6): witness statement confirming notification filed. -/
  notificationStatementFiled : Bool
  deriving DecidableEq, Repr

/-- rr 19.15(2)–(7) (with r 19.16(3) for a takeover, which disapplies
r 19.15(2) and (4)(b)). -/
abbrev compliant (a : PermissionApplication) (takeover : Bool) : Prop :=
  (takeover = true ∨ (a.applicationFiledAtIssue = true ∧ a.evidenceFiledAtIssue = true))
    ∧ a.companyMadeRespondent = false
    ∧ (a.nonNotificationOrder = true
        ∨ (a.pack.complete takeover = true ∧ a.notificationStatementFiled = true))

/-- r 19.15(3): making the company a respondent is never compliant. -/
theorem company_never_respondent (a : PermissionApplication) (t : Bool)
    (h : a.companyMadeRespondent = true) : ¬ compliant a t := by
  rintro ⟨-, h', -⟩; simp_all

/-- r 19.15(10)(a): after a dismissal without a hearing, the claimant may ask
in writing for an oral hearing within 7 days of being notified.

Modelling choice: "within seven days of being notified" is read as within 7
days after the day of notification (r 2.8). -/
abbrev mayRequestOralHearing (cal : Calendar) (notified request : Date) (inWriting : Bool) :
    Prop :=
  inWriting = true ∧ withinDaysAfter cal 7 notified request

theorem oralHearing_deadline (cal : Calendar) (notified request : Date) :
    mayRequestOralHearing cal notified request true
      ↔ notified.num ≤ request.num ∧ request.num ≤ notified.num + 7 := by
  simp only [mayRequestOralHearing, true_and]
  exact withinDaysAfter_long cal (by decide) _ _

/-- r 19.15(12): if the application is not dismissed under s 261(2), the
company must be made a respondent, and the bar in r 19.15(3) no longer
applies. -/
def companyRespondentAfter (dismissedUnderS261_2 : Bool) : Bool := !dismissedUnderS261_2

/-! ## rr 19.16–19.18: which procedure applies -/

/-- The procedure for a permission application. -/
inductive Procedure where
  /-- r 19.15. -/
  | r19_15
  /-- r 19.16 (taking over a claim, CA 2006 ss 262(1), 264(1)). -/
  | r19_16
  /-- r 19.17 (other bodies corporate and trade unions). -/
  | r19_17
  /-- None of these (s 996 order). -/
  | none
  deriving DecidableEq, Repr

/-- rr 19.15–19.18: the procedure for a derivative claim, whether started
afresh or arising in other proceedings (r 19.18), and whether the member
starts the claim or takes one over. -/
def procedure (body : Body) (s996 takeover : Bool) : Procedure :=
  if s996 then .none
  else match body with
    | .companyCA2006 => if takeover then .r19_16 else .r19_15
    | _ => .r19_17

/-- r 19.18(b): every non-CA 2006 derivative claim goes through r 19.17. -/
theorem non_company_r19_17 (b : Body) (t : Bool) (h : b ≠ .companyCA2006) :
    procedure b false t = .r19_17 := by
  cases b <;> simp_all [procedure]

/-- r 19.17(2): the member must apply for permission to continue the claim. -/
def r19_17PermissionRequired (_b : Body) : Bool := true

/-! ## rr 19.19–19.20 -/

/-- r 19.19: the court may order the body to indemnify the claimant against
costs of the permission application, the claim, or both; r 19.19(2) says the
request should be stated in the permission application or claim form. -/
inductive IndemnityScope where
  | permissionApplication
  | claim
  | both
  deriving DecidableEq, Repr

/-- r 19.20: once permission to continue has been given, the court may order
that the claim not be discontinued, settled or compromised without its
permission. -/
abbrev mayRestrictSettlement (permissionGiven : Bool) : Prop := permissionGiven = true

/-- r 19.20: whether a discontinuance or settlement needs permission. -/
def settlementNeedsPermission (restrictionOrder : Bool) : Bool := restrictionOrder

end Derivative

namespace GLO

/-! ## rr 19.21–19.22: making a GLO -/

/-- r 19.22(2)(d): where the GLO is made.

Source check: the "Business and Property Division" and "President of the
Business and Property Division" wording was substituted for "Chancery
Division" and "Chancellor of the High Court" by S.I. 2026/817 r 7, in force
1 October 2026, immediately after the Senior Courts (Transfer, Amendment and
Consequential Provision) Order 2026 (S.I. 2026/817 r 1(4)). By S.I. 2026/817
r 2, claims already in the Chancery Division proceed as if in the
appropriate court or list of the Business and Property Division. This
models the current text only. -/
inductive Venue where
  | kingsBenchDivision
  | businessAndPropertyDivision
  | countyCourt
  deriving DecidableEq, Repr

/-- r 19.22(2)(d): whose consent is needed. -/
inductive Consenter where
  | presidentKBD
  | presidentBPD
  | headOfCivilJustice
  deriving DecidableEq, Repr

def consentOf : Venue → Consenter
  | .kingsBenchDivision => .presidentKBD
  | .businessAndPropertyDivision => .presidentBPD
  | .countyCourt => .headOfCivilJustice

/-- r 19.22(2): the mandatory contents of a GLO. -/
structure Contents where
  /-- (a) directions establishing the group register. -/
  registerDirections : Bool
  /-- (b) the GLO issues. -/
  specifiesIssues : Bool
  /-- (c) the management court. -/
  specifiesManagementCourt : Bool
  venue : Venue
  /-- (d) the consent obtained (sought by the court applied to). -/
  consentObtainedFrom : Option Consenter
  deriving DecidableEq, Repr

def Contents.valid (c : Contents) : Bool :=
  c.registerDirections && c.specifiesIssues && c.specifiesManagementCourt
    && c.consentObtainedFrom == some (consentOf c.venue)

/-- r 19.22(1): the court may make a GLO where there are, or are likely to be,
a number of claims giving rise to the GLO issues.

Modelling choice: "a number of claims" is read as at least two. -/
abbrev mayMakeGLO (claimsGivingRiseToIssues : Nat) : Prop := 2 ≤ claimsGivingRiseToIssues

/-- A GLO made in the County Court is valid only with the Head of Civil
Justice's consent. -/
theorem county_court_needs_HCJ (c : Contents) (h : c.venue = .countyCourt) (hv : c.valid = true) :
    c.consentObtainedFrom = some .headOfCivilJustice := by
  simp [Contents.valid, h, consentOf] at hv
  exact hv.2

/-! ## r 19.23: effect of the GLO -/

/-- A claim on the group register. -/
structure RegisteredClaim where
  enteredOn : Date
  removedOn : Option Date
  deriving Repr

/-- On the register at day `t`. -/
def RegisteredClaim.onRegisterAt (c : RegisteredClaim) (t : Date) : Bool :=
  c.enteredOn.num ≤ t.num && c.removedOn.all (fun r => t.num < r.num)

/-- How a judgment on GLO issues affects a claim. -/
inductive Effect where
  /-- r 19.23(1)(a): binding. -/
  | binding
  /-- r 19.23(1)(a): the court ordered otherwise. -/
  | notBinding
  /-- r 19.23(1)(b): entered later; binding to the extent the court directs. -/
  | asDirected
  /-- Not on the register (now or later). -/
  | unaffected
  deriving DecidableEq, Repr

/-- r 19.23(1): the effect of a judgment given on day `j` on a registered
claim. -/
def effect (c : RegisteredClaim) (j : Date) (courtOrdersOtherwise : Bool) : Effect :=
  if c.onRegisterAt j then (if courtOrdersOtherwise then .notBinding else .binding)
  else if j.num < c.enteredOn.num then .asDirected
  else .unaffected

/-- r 19.23(2)–(3): a party adversely affected by a binding judgment may seek
permission to appeal, unless their claim was entered on the register after
the judgment, in which case they may only apply for an order that it does not
bind them. -/
def maySeekPermissionToAppeal (c : RegisteredClaim) (j : Date) (adverselyAffected : Bool) :
    Bool :=
  adverselyAffected && !(j.num < c.enteredOn.num)

def mayApplyNotBinding (c : RegisteredClaim) (j : Date) : Bool := j.num < c.enteredOn.num

/-- A claim on the register when judgment is given is bound by it unless the
court orders otherwise. -/
theorem on_register_bound (c : RegisteredClaim) (j : Date) (h : c.onRegisterAt j = true) :
    effect c j false = .binding := by
  simp [effect, h]

/-- A party whose claim was entered after the judgment can never appeal it
(r 19.23(3)), but can always apply for an order that it does not bind them. -/
theorem late_entrant_cannot_appeal (c : RegisteredClaim) (j : Date) (a : Bool)
    (h : j.num < c.enteredOn.num) :
    maySeekPermissionToAppeal c j a = false ∧ mayApplyNotBinding c j = true := by
  simp [maySeekPermissionToAppeal, mayApplyNotBinding, h]

/-- r 19.23(4): disclosure of a document on GLO issues by a party to a
registered claim is disclosure to the parties to all claims on the register
now or entered later, unless the court orders otherwise. -/
def disclosureReaches (c : RegisteredClaim) (disclosedOn : Date) (courtOrdersOtherwise : Bool) :
    Bool :=
  !courtOrdersOtherwise && (c.onRegisterAt disclosedOn || disclosedOn.num < c.enteredOn.num)

/-! ## r 19.24: case management -/

/-- r 19.24(a)–(f): kinds of management direction. -/
inductive Direction where
  | varyIssues
  | testClaims
  | leadSolicitor
  | statementOfCaseDetails
  | cutOffDate (d : Date)
  | enterParticularClaim
  deriving DecidableEq, Repr

/-- r 19.24(e): with a cut-off date, a claim may be added after that date
only with the court's permission. -/
def mayAddToRegister (cutOff : Option Date) (t : Date) (permission : Bool) : Bool :=
  cutOff.all (fun d => t.num ≤ d.num) || permission

theorem after_cutoff_needs_permission (d t : Date) (h : d.num < t.num) :
    mayAddToRegister (some d) t false = false := by
  simp [mayAddToRegister]; omega

/-! ## r 19.25: removal -/

/-- r 19.25(1): a party to a registered claim may apply to the management
court for removal; (2) the court may then give directions. -/
abbrev mayApplyForRemoval (isPartyToRegisteredClaim : Bool) : Prop :=
  isPartyToRegisteredClaim = true

/-! ## r 19.26: test claims -/

/-- r 19.26(1): substitution of another test claim is possible only when the
test claim has settled. -/
abbrev maySubstituteTestClaim (testClaimSettled : Bool) : Prop := testClaimSettled = true

/-- r 19.26(2): an order made in the test claim on day `o` binds the
substituted claim (substitution on day `s`) if made before substitution,
unless the court orders otherwise. -/
def testOrderBinds (o s : Date) (courtOrdersOtherwise : Bool) : Bool :=
  o.num < s.num && !courtOrdersOtherwise

/-! ## Examples -/

def claimA : RegisteredClaim := ⟨Date.ofYMD 2024 1 10, none⟩
def claimB : RegisteredClaim := ⟨Date.ofYMD 2024 9 1, none⟩

/-- Judgment on a GLO issue is given on 1 June 2024. Claim A (entered in
January) is bound and may seek permission to appeal; claim B (entered in September) is
bound only as directed and may not appeal. -/
example : effect claimA (Date.ofYMD 2024 6 1) false = .binding := by decide
example : effect claimB (Date.ofYMD 2024 6 1) false = .asDirected := by decide
example : maySeekPermissionToAppeal claimA (Date.ofYMD 2024 6 1) true = true := by decide
example : maySeekPermissionToAppeal claimB (Date.ofYMD 2024 6 1) true = false := by decide

example : (Contents.mk true true true .kingsBenchDivision (some .presidentKBD)).valid = true := by
  decide
example : (Contents.mk true true true .countyCourt (some .presidentKBD)).valid = false := by
  decide

end GLO

/-- A permission application is dismissed on paper, and the claimant is
notified on Monday 2 December 2024. A written request on 9 December is in
time; one on 10 December is not. -/
example : Derivative.mayRequestOralHearing Calendar.englandWales (Date.ofYMD 2024 12 2)
    (Date.ofYMD 2024 12 9) true := by decide
example : ¬ Derivative.mayRequestOralHearing Calendar.englandWales (Date.ofYMD 2024 12 2)
    (Date.ofYMD 2024 12 10) true := by decide

end Part19
end CPR
