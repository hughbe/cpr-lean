import CPR.Part02.Time

/-!
# CPR Part 86: Stakeholder Claims and Applications

Sources: <https://www.legislation.gov.uk/uksi/1998/3132/part/86> (up to date to
14 December 2026; Part 86 has a single version, inserted 6 April 2014 by
S.I. 2014/407) and
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part-86-stakeholder-claims-and-applications>
(page "Updated: Monday, 30 January 2017"). The legislation.gov.uk text is modelled. The two texts are
word-for-word identical (only quotation-mark styles differ) [QA b3-part86].
Both print the heading of r 86.3 as "Powers of court hearing a stakeholder
application" and the contents entry as "Powers of the court hearing …"
[QA r86-2-5]. Both also read "on all other persons who, so far as
they are aware, asserts a claim to the subject matter of the stakeholder
application" in r 86.2(5): the verb should agree with "persons" ("assert").
The slip has no effect on the rule (see `servedEveryone`).

| Rule | Subject | Status |
|---|---|---|
| 86.1 | Scope; "stakeholder", "stakeholder application" | formalised |
| 86.2 | The application: court, form, witness statement, service, 14-day reply, referral | formalised |
| 86.3 | Powers at a hearing | formalised ((2) structural) |
| 86.4 | Trial of issue (Part 39 applies; final disposal) | structural |
| 86.5 | Costs; summary assessment on a respondent's non-appearance | formalised ((1) structural) |

Counts: 4 formalised, 0 partial, 1 structural (86.4), 0 omitted.

Time: the only period, 14 days in r 86.2(6), is over 5 days, so every day
counts (r 2.8); filing at court is subject to r 2.8(5) (court office closed).
-/

namespace CPR
namespace Part86

open Date Part02 Calendar

/-! ## r 86.1: scope and interpretation -/

/-- What the person is liable in respect of (r 86.1(1)(a)). -/
inductive Subject
  | debt | money | goodsOrChattels
  deriving DecidableEq, Repr

/-- The facts r 86.1(1) turns on. Claimants are numbered. -/
structure Situation where
  /-- (1)(a) the person is under a liability in respect of the subject. -/
  liable : Bool
  subject : Subject
  /-- (1)(b) persons who have made, or are expected to make, claims against
  the person in respect of the subject. -/
  claimants : List Nat
  /-- (1)(b) the claims compete. -/
  competing : Bool
  deriving Repr

/-- r 86.1(1)(b): claims by "two or more persons": at least two different
claimants.

Modelling choice: competing claims "made or expected to be made" are treated
alike; `claimants` lists both, and several claims by one person count once. -/
def Situation.twoOrMoreClaimants (s : Situation) : Bool :=
  s.claimants.any (fun x => s.claimants.any (fun y => x != y))

/-- r 86.1(2)(a): the person is a "stakeholder". -/
abbrev Situation.isStakeholder (s : Situation) : Prop :=
  s.liable = true ∧ s.competing = true ∧ s.twoOrMoreClaimants = true

/-- One claimant, however many claims it makes, does not make anyone a
stakeholder. -/
theorem single_claimant_not_stakeholder (s : Situation) (c : Nat)
    (h : ∀ x ∈ s.claimants, x = c) : ¬ s.isStakeholder := by
  rintro ⟨_, _, h2⟩
  simp only [Situation.twoOrMoreClaimants, List.any_eq_true, bne_iff_ne] at h2
  obtain ⟨x, hx, y, hy, hne⟩ := h2
  exact hne ((h x hx).trans (h y hy).symm)

/-- A person with no liability is not a stakeholder either. -/
theorem no_liability_not_stakeholder (s : Situation) (h : s.liable = false) :
    ¬ s.isStakeholder := by
  rintro ⟨h1, _⟩; simp_all

/-! ## r 86.2: the stakeholder application -/

/-- r 86.2(1): the direction sought. -/
def directionSought : Subject → String
  | .debt | .money => "to whom the stakeholder should pay the debt or money"
  | .goodsOrChattels => "to whom the stakeholder should give the goods or chattels"

/-- Courts are numbered. -/
abbrev Court := Nat

/-- How the application is made (r 86.2(3)). -/
inductive Form
  | part8ClaimForm | part23ApplicationNotice
  deriving DecidableEq, Repr

structure Application where
  /-- (2) the court where a claim against the stakeholder is pending, if any. -/
  pendingClaimCourt : Option Court
  /-- (2) the court in which the stakeholder might be sued. -/
  mightBeSuedIn : Court → Bool
  /-- The court applied to. -/
  court : Court
  /-- (3) whether the application is made in an existing claim. -/
  inExistingClaim : Bool
  form : Form
  /-- (4)(a) witness statement: no interest other than charges or costs. -/
  noInterest : Bool
  /-- (4)(b) witness statement: no collusion with any claimant. -/
  noCollusion : Bool
  /-- (4)(c) witness statement: willing to pay or transfer into court or
  dispose as directed. -/
  willingToPay : Bool

/-- r 86.2(2): the right court. -/
def Application.rightCourt (a : Application) : Bool :=
  match a.pendingClaimCourt with
  | some c => a.court == c
  | none => a.mightBeSuedIn a.court

/-- r 86.2(3): Part 8 claim form, unless made in an existing claim, when it
is a Part 23 application notice. -/
def Application.requiredForm (a : Application) : Form :=
  if a.inExistingClaim then .part23ApplicationNotice else .part8ClaimForm

/-- r 86.2(4): the witness statement covers all three matters. -/
def Application.witnessStatementComplete (a : Application) : Bool :=
  a.noInterest && a.noCollusion && a.willingToPay

/-- r 86.2(2)–(4): the application is properly made. -/
abbrev Application.properlyMade (a : Application) : Prop :=
  a.rightCourt = true ∧ a.form = a.requiredForm ∧ a.witnessStatementComplete = true

/-- A stakeholder that claims an interest of its own in the subject-matter
(beyond charges or costs) cannot make a proper stakeholder application. -/
theorem interested_stakeholder_cannot_apply (a : Application) (h : a.noInterest = false) :
    ¬ a.properlyMade := by
  rintro ⟨_, _, hw⟩
  simp [Application.witnessStatementComplete, h] at hw

/-- With a claim pending, the application must go to that court. -/
theorem pending_claim_court (a : Application) (c : Court) (h : a.pendingClaimCourt = some c)
    (hp : a.properlyMade) : a.court = c := by
  have := hp.1
  simp [Application.rightCourt, h] at this
  exact this

/-- An application made in an existing claim by Part 8 claim form is not
properly made. -/
theorem existing_claim_not_part8 (a : Application) (h : a.inExistingClaim = true)
    (hf : a.form = .part8ClaimForm) : ¬ a.properlyMade := by
  rintro ⟨_, hform, _⟩
  simp [Application.requiredForm, h, hf] at hform

/-- r 86.2(5): the stakeholder serves everyone who, so far as it is aware,
asserts a claim to the subject-matter.

[QA r86-2-5] The official text reads "all other persons who, so far as they
are aware, asserts a claim"; "asserts" is read as "assert", agreeing with
"persons". -/
def servedEveryone (knownClaimants served : List Nat) : Bool :=
  knownClaimants.all (fun c => served.contains c)

/-- r 86.2(6): a respondent "who is served with a claim form or application
notice under this rule must within 14 days" file at court and serve on the
stakeholder a witness statement specifying any money, describing any goods
and chattels, and setting out the grounds of claim.

Modelling choice: the rule does not say from what the 14 days run; they are
taken to run from service of the claim form or application notice on the
respondent. -/
structure RespondentStatement where
  servedWithApplication : Date
  filedOn : Date
  servedOnStakeholderOn : Date
  specifiesMoney : Bool
  describesGoods : Bool
  grounds : Bool

/-- r 86.2(6) with r 2.8(5): filing is in time if within 14 days, or on the
next day the court office is open after a 14th day on which it is closed;
service on the stakeholder must be within the 14 days. -/
abbrev RespondentStatement.inTime (isOpen : Date → Bool) (cal : Calendar)
    (r : RespondentStatement) : Prop :=
  r.servedWithApplication.num ≤ r.filedOn.num ∧
    inTimeAtCourtOffice isOpen (r.servedWithApplication + 14) r.filedOn ∧
    withinDaysAfter cal 14 r.servedWithApplication r.servedOnStakeholderOn

def RespondentStatement.contentsComplete (r : RespondentStatement) : Bool :=
  r.specifiesMoney && r.describesGoods && r.grounds

/-- Serving the statement on the stakeholder 14 days after being served is
in time; 15 days is late. -/
theorem respondent_service_deadline (cal : Calendar) (served d : Date) :
    withinDaysAfter cal 14 served d ↔ served.num ≤ d.num ∧ d.num ≤ served.num + 14 :=
  withinDaysAfter_long cal (by decide) _ _

/-- r 86.2(7): the claim form or application notice is referred to a Master
or District Judge. -/
inductive Judge
  | master | districtJudge
  deriving DecidableEq, Repr

/-! ## r 86.3: powers at a hearing -/

/-- r 86.3(1). -/
inductive Power
  /-- (a) make a stakeholder or claimant a defendant in a pending claim. -/
  | joinAsDefendant
  /-- (b) order an issue between all parties to be stated and tried,
  directing who is claimant and who defendant. -/
  | issueTried
  /-- (c) determine the application summarily. -/
  | summaryDetermination
  /-- (d) directions for summary determination or for any issue. -/
  | directions
  /-- (e) retention, sale or disposal of the subject-matter and payment of
  proceeds. -/
  | retentionSaleDisposal
  deriving DecidableEq, Repr

/-- r 86.3(1): the power exists at any hearing, except that (a) needs a
claim pending with respect to the subject-matter in dispute. -/
def Power.available (p : Power) (claimPending : Bool) : Bool :=
  match p with
  | .joinAsDefendant => claimPending
  | _ => true

theorem no_joinder_without_pending_claim :
    Power.joinAsDefendant.available false = false := rfl

/-! ## r 86.4: trial of issue (structural)

(1) Part 39 applies, with the necessary modifications, to the trial of a
preliminary issue in a stakeholder application. (2) The trial court may give
judgment or make an order finally disposing of all questions arising. -/

/-- r 86.4(2): the trial court's power to dispose finally of all questions. -/
def mayDisposeFinally (issueTriedByThisCourt : Bool) : Bool := issueTriedByThisCourt

/-! ## r 86.5: costs -/

/-- r 86.5(2): where a respondent fails to appear, the court may direct
summary assessment of the stakeholder's costs. -/
def maySummarilyAssessStakeholderCosts (respondentFailedToAppear : Bool) : Bool :=
  respondentFailedToAppear

/-! ## Dated examples -/

private abbrev ew := Calendar.englandWales
private abbrev ymd := Date.ofYMD

/-- A bank holding a deposit claimed by two rival claimants. -/
def bank : Situation := ⟨true, .money, [7, 8], true⟩
example : bank.isStakeholder := by decide
/-- The same claimant twice is not "two or more persons". -/
example : ¬ ({ bank with claimants := [7, 7] } : Situation).isStakeholder := by decide

/-- A stakeholder application with no pending claim, issued by Part 8 claim
form in a court where the bank might be sued. -/
def app : Application :=
  ⟨none, fun c => c == 3, 3, false, .part8ClaimForm, true, true, true⟩
example : app.properlyMade := by decide
example : ¬ ({ app with inExistingClaim := true } : Application).properlyMade := by decide

/-- A respondent served on Monday 14 December 2026: the 14 days end on
Monday 28 December 2026, the Boxing Day substitute bank holiday. Taking the
court office to be open on business days only, filing on Tuesday
29 December is in time (r 2.8(5)); filing on Wednesday 30 December is not.
Service on the stakeholder has no r 2.8(5) relief: 28 December is the last
day. -/
def resp (filed served : Date) : RespondentStatement :=
  ⟨ymd 2026 12 14, filed, served, true, true, true⟩

example : (resp (ymd 2026 12 29) (ymd 2026 12 28)).inTime ew.isBusinessDay ew := by decide
example : ¬ (resp (ymd 2026 12 30) (ymd 2026 12 28)).inTime ew.isBusinessDay ew := by decide
example : ¬ (resp (ymd 2026 12 29) (ymd 2026 12 29)).inTime ew.isBusinessDay ew := by decide

end Part86
end CPR
