import CPR.Part15.Defence
import CPR.Part03.Main

/-!
# CPR Part 24: Summary Judgment

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/24>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part24>
(page "Updated: Sunday, 1 October 2023"). The page carries the text as
rewritten with effect from 1 October 2023: the old r 24.2 grounds are now
r 24.3, the old r 24.3 (types of proceedings) is now r 24.2, and the old
exclusion of admiralty claims *in rem* no longer appears. Only the
residential possession exclusion in r 24.2(b) remains.

| Rule | Subject | Status |
|---|---|---|
| r 24.1 | Scope | structural (`scopeSubjectToOtherParts`) |
| r 24.2 | Types of proceedings in which summary judgment is available | formalised (`available`) |
| r 24.3 | Grounds for summary judgment | formalised (`groundsMet`, `mayGiveSummaryJudgment`) |
| r 24.4 | Timing of applications and hearing | formalised: (1) claimant needs AoS/defence, permission or contrary rule; (2) Crown proceedings wait for the r 15.4 period; (3) specific performance etc. after service; (4) no defence needed before hearing; (5)–(6) 14 days' notice, variable by rule or PD |
| r 24.5 | Application notice and evidence | formalised: contents (1)–(2), 4-day service (2), 7-day and 3-day evidence limits (3), no re-filing (4) |
| r 24.6 | Disposal of applications | structural (list of powers; r 3.1(3) conditions are not modelled further) |

Counts (6 rules): formalised 4, partial 0, structural 2, omitted/revoked 0.

`Application` records the facts about a summary judgment application that
r 24.4 turns on: who applies, on what day, and the state of the claim on
that day.

## Source check

The definitive text is
<https://www.legislation.gov.uk/uksi/1998/3132/part/24>, "up to date with
all changes known to be in force on or before 14 December 2026" (outstanding
effects listed concern only rr 77.1A(c) and 77.2A, S.I. 2026/97). The
whole Part was substituted by S.I. 2023/788 r 15 and Sch. 2 with effect
from 1 October 2023 (immediately after S.I. 2023/572), and has not been
amended since. **No differences of substance** between that text and the
justice.gov.uk text modelled here. rr 24.1–24.6 agree word for word apart
from punctuation and two cosmetic points on justice.gov.uk: the split word
"t o be filed" in r 24.5 and the footnote "1196c.31" for 1996 c. 31
[QA b3-part24].

## Points in the official text

The contents table names r 24.4 "Timing of application and hearing"; the
heading of the rule reads "Timing of applications and hearing"
[QA part24-contents-r24-4].
-/

namespace CPR
namespace Part24

open Date Part02 Part07

/-- The roles of r 24.2 and r 24.4. Reused from Part 3 (rr 20.2–20.3 treat a
party bringing an additional claim as a claimant). -/
abbrev Role := Part03.Role

/-! ## r 24.1: scope -/

/-- r 24.1(b): Part 24 is subject to other Parts making special provision for
particular types of case. This is modelled as a flag on the proceedings. -/
structure Scope where
  /-- Another Part makes special provision displacing Part 24 for this case. -/
  otherPartDisplaces : Bool
  deriving DecidableEq, Repr

/-- r 24.1: Part 24 applies unless displaced by another Part. -/
abbrev scopeSubjectToOtherParts (s : Scope) : Prop := s.otherPartDisplaces = false

/-! ## r 24.2: types of proceedings -/

/-- The occupier against whom a residential possession claim is brought,
for r 24.2(b). -/
inductive Occupier
  | mortgagor
  | tenant
  | contractHolder
  /-- "a former tenant or former contract-holder holding over with protected
  occupancy" (r 24.2(b)). The rule names no statute as the source of the
  protection. -/
  | formerHoldingOverProtected
  /-- Anyone else (e.g. a trespasser, a licensee, an unprotected former
  tenant). -/
  | other
  deriving DecidableEq, Repr

/-- The facts of the proceedings relevant to r 24.2. -/
structure Proceedings where
  /-- The claim is for possession of residential premises. -/
  residentialPossession : Bool
  /-- The defendant's status as occupier. -/
  occupier : Occupier
  scope : Scope
  deriving DecidableEq, Repr

/-- r 24.2(b): the excluded possession proceedings. -/
abbrev Proceedings.excludedAgainstDefendant (p : Proceedings) : Prop :=
  p.residentialPossession = true ∧ p.occupier ≠ .other

/-- r 24.2: summary judgment is available against a claimant in any
proceedings (a), and against a defendant except in the excluded residential
possession proceedings (b). -/
abbrev available (p : Proceedings) (against : Role) : Prop :=
  against = .claimant ∨ ¬ p.excludedAgainstDefendant

/-! ## r 24.3: grounds -/

/-- What summary judgment is sought on (r 24.3: "the whole of a claim or ...
an issue"). -/
inductive Target
  | wholeClaim
  | issue
  deriving DecidableEq, Repr

/-- The court's findings relevant to r 24.3. -/
structure Grounds where
  /-- r 24.3(a): the court considers the party has no real prospect of
  succeeding on the claim, defence or issue. -/
  noRealProspect : Bool
  /-- r 24.3(b): there is some other compelling reason why the case or issue
  should be disposed of at a trial. -/
  otherCompellingReason : Bool
  deriving DecidableEq, Repr

/-- r 24.3: both limbs must be satisfied. -/
abbrev groundsMet (g : Grounds) : Prop :=
  g.noRealProspect = true ∧ g.otherCompellingReason = false

/-- The power to give summary judgment against a party (rr 24.1–24.3). It is
a power ("may"), so this says only when it exists. -/
abbrev mayGiveSummaryJudgment (p : Proceedings) (against : Role) (_target : Target)
    (g : Grounds) : Prop :=
  scopeSubjectToOtherParts p.scope ∧ available p against ∧ groundsMet g

/-- If the party has a real prospect of success, summary judgment is never
available, whatever else is true (r 24.3(a)). -/
theorem no_summary_judgment_with_real_prospect (p : Proceedings) (r : Role) (t : Target)
    (g : Grounds) (h : g.noRealProspect = false) : ¬ mayGiveSummaryJudgment p r t g := by
  rintro ⟨-, -, h', -⟩; rw [h] at h'; cases h'

/-- If there is some other compelling reason for a trial, summary judgment is
never available, even where the party has no real prospect (r 24.3(b)). -/
theorem no_summary_judgment_with_compelling_reason (p : Proceedings) (r : Role) (t : Target)
    (g : Grounds) (h : g.otherCompellingReason = true) : ¬ mayGiveSummaryJudgment p r t g := by
  rintro ⟨-, -, -, h'⟩; rw [h] at h'; cases h'

/-- Summary judgment requires both limbs of r 24.3: if either fails, there
is no power. -/
theorem summary_judgment_needs_both_limbs (p : Proceedings) (r : Role) (t : Target)
    (g : Grounds) (h : g.noRealProspect = false ∨ g.otherCompellingReason = true) :
    ¬ mayGiveSummaryJudgment p r t g := by
  rcases h with h | h
  · exact no_summary_judgment_with_real_prospect p r t g h
  · exact no_summary_judgment_with_compelling_reason p r t g h

/-- r 24.2(b): a tenant (or mortgagor, contract-holder or protected former
tenant) defending a residential possession claim can never suffer summary
judgment, however weak the defence. -/
theorem no_summary_judgment_against_residential_occupier (p : Proceedings) (t : Target)
    (g : Grounds) (hr : p.residentialPossession = true) (ho : p.occupier ≠ .other) :
    ¬ mayGiveSummaryJudgment p .defendant t g := by
  rintro ⟨-, h, -⟩
  rcases h with h | h
  · cases h
  · exact h ⟨hr, ho⟩

/-- r 24.2(a): the residential possession exclusion protects defendants
only; summary judgment against a claimant depends on r 24.3 alone. -/
theorem against_claimant_iff_grounds (p : Proceedings) (t : Target) (g : Grounds)
    (hs : p.scope.otherPartDisplaces = false) :
    mayGiveSummaryJudgment p .claimant t g ↔ groundsMet g := by
  constructor
  · rintro ⟨-, -, h⟩; exact h
  · intro h; exact ⟨hs, Or.inl rfl, h⟩

/-! ## r 24.4(1)–(3): when a claimant may apply -/

/-- An application for summary judgment, with the facts relevant to timing
under r 24.4. `madeOn` is the day the application is made, which for a time
limit is the day the court receives the application notice (r 23.5). -/
structure Application where
  cal : Calendar
  applicant : Role
  madeOn : Date
  /-- Date of service of the claim form on the respondent defendant. -/
  claimFormServed : Date
  /-- Whether the claim form has been served at all (relevant to r 24.4(3)). -/
  claimFormServedYet : Bool
  particulars : Particulars
  /-- When (if ever) the defendant against whom the application is made
  filed an acknowledgment of service. -/
  aosFiledOn : Option Date
  /-- When (if ever) that defendant filed a defence. -/
  defenceFiledOn : Option Date
  /-- Any agreed extension of the defence period under r 15.5. -/
  defenceExtension : Part15.Extension
  /-- r 24.4(1)(a): the court has given permission. -/
  courtPermission : Bool
  /-- r 24.4(1)(b): a rule or practice direction states that the claimant may
  apply before an acknowledgment of service or a defence is filed. A rule or
  practice direction that takes away the r 24.4(3) route is recorded in
  `propertyAgreementClaim`, not here. -/
  ruleOrPDOtherwise : Bool
  /-- r 24.4(2): civil proceedings against the Crown (r 66.1(2)). -/
  crownProceedings : Bool
  /-- r 24.4(3)(a)–(b): a claim for specific performance or rescission of an
  agreement for the sale, purchase, exchange, mortgage or charge of property
  or for the grant or assignment of a lease or tenancy, or for forfeiture or
  return of a deposit under such an agreement.

  Modelling choice: r 24.4(3) ends "unless a rule or practice direction
  states otherwise". Those words have no field of their own. This field is
  `true` only where the claim is within (3)(a) or (b) and no rule or practice
  direction states otherwise. -/
  propertyAgreementClaim : Bool

namespace Application

/-- `o` happened on or before day `t`. -/
def filedBy (o : Option Date) (t : Date) : Bool := o.any (·.num ≤ t.num)

/-- The defendant has filed an acknowledgment of service or a defence by the
date of the application (r 24.4(1)). -/
def aosOrDefenceFiled (a : Application) : Bool :=
  filedBy a.aosFiledOn a.madeOn || filedBy a.defenceFiledOn a.madeOn

/-- r 24.4(3): in a property-agreement claim the claimant may apply "at any
time after the claim form has been served".

Modelling choice: "after the claim form has been served" is read as on or
after the date of service, so an application on the day of service counts. -/
def propertyAgreementRoute (a : Application) : Bool :=
  a.propertyAgreementClaim && a.claimFormServedYet && a.claimFormServed.num ≤ a.madeOn.num

/-- r 24.4(2): the last day of the r 15.4 defence period.

Modelling choice: r 15.4(2) makes the r 15.4 period subject to r 15.5, so an
agreed extension under r 15.5 is treated as part of "the period for filing a
defence specified in rule 15.4". Whether the defendant has acknowledged
service is judged on the day of the application. -/
def crownDefenceDeadline (a : Application) : Date :=
  Part15.deadline a.claimFormServed a.particulars (filedBy a.aosFiledOn a.madeOn)
    a.defenceExtension

/-- r 24.4(1): the general timing condition for a claimant. A rule stating
otherwise includes r 24.4(3). -/
abbrev generalTimingMet (a : Application) : Prop :=
  a.aosOrDefenceFiled = true ∨ a.courtPermission = true ∨ a.ruleOrPDOtherwise = true
    ∨ a.propertyAgreementRoute = true

/-- r 24.4(2): in Crown proceedings the claimant must wait until after expiry
of the defence period.

Modelling choice: r 24.4(2) contains no permission exception and is read as
an additional restriction on top of r 24.4(1), not a replacement for it. -/
abbrev crownTimingMet (a : Application) : Prop :=
  a.crownProceedings = true → a.crownDefenceDeadline.num < a.madeOn.num

/-- r 24.4(1)–(3): whether the application may be made when it is. A
defendant may apply at any time: Part 24 imposes no timing condition on
defendants. -/
abbrev mayApply (a : Application) : Prop :=
  a.applicant = .defendant ∨ (a.generalTimingMet ∧ a.crownTimingMet)

/-- A defendant's application is never premature under r 24.4. -/
theorem defendant_may_always_apply (a : Application) (h : a.applicant = .defendant) :
    a.mayApply := Or.inl h

/-- r 24.4(1): a claimant applying before the defendant has filed an
acknowledgment of service or defence needs the court's permission (unless a
rule or practice direction, including r 24.4(3), says otherwise). -/
theorem claimant_before_aos_needs_permission (a : Application)
    (hc : a.applicant = .claimant) (hf : a.aosOrDefenceFiled = false)
    (hr : a.ruleOrPDOtherwise = false) (hp : a.propertyAgreementRoute = false)
    (h : a.mayApply) : a.courtPermission = true := by
  rcases h with h | ⟨h, -⟩
  · rw [hc] at h; cases h
  · rcases h with h | h | h | h
    · rw [hf] at h; cases h
    · exact h
    · rw [hr] at h; cases h
    · rw [hp] at h; cases h

/-- r 24.4(2): in Crown proceedings a claimant can never apply on or before
the last day of the defence period, even with the court's permission. -/
theorem crown_no_early_application (a : Application) (hc : a.applicant = .claimant)
    (hk : a.crownProceedings = true) (ht : a.madeOn.num ≤ a.crownDefenceDeadline.num) :
    ¬ a.mayApply := by
  rintro (h | ⟨-, h⟩)
  · rw [hc] at h; cases h
  · have := h hk; omega

/-- r 24.4(2) with r 15.4: in Crown proceedings no claimant's application can
be made within 14 days after service of the particulars of claim. -/
theorem crown_not_within_14_days (a : Application) (hc : a.applicant = .claimant)
    (hk : a.crownProceedings = true)
    (ht : a.madeOn.num ≤ (Part15.particularsServed a.claimFormServed a.particulars).num + 14) :
    ¬ a.mayApply := by
  apply crown_no_early_application a hc hk
  simp only [crownDefenceDeadline, Part15.deadline, Part15.period, Date.add_num]
  split <;> omega

/-- r 24.4(3): once the claim form is served in a property-agreement claim,
a non-Crown claimant may apply without permission even before any
acknowledgment of service. -/
theorem property_claim_after_service (a : Application) (hp : a.propertyAgreementClaim = true)
    (hs : a.claimFormServedYet = true) (hd : a.claimFormServed.num ≤ a.madeOn.num)
    (hk : a.crownProceedings = false) : a.mayApply := by
  refine Or.inr ⟨Or.inr (Or.inr (Or.inr ?_)), fun h => by rw [hk] at h; cases h⟩
  simp [propertyAgreementRoute, hp, hs, hd]

/-! ## r 24.4(4): no defence needed before the hearing -/

/-- r 24.4(4): if the application is made before the defendant has filed a
defence, that defendant need not file a defence before the hearing. The
function returns `false` where the paragraph relieves the defendant, that is,
where no defence had been filed by the day of the application. It returns
`true` where a defence had been filed by that day, so that r 24.4(4) does not
apply. -/
def defenceRequiredBeforeHearing (a : Application) : Bool :=
  filedBy a.defenceFiledOn a.madeOn

theorem no_defence_needed_if_applied_first (a : Application)
    (h : filedBy a.defenceFiledOn a.madeOn = false) :
    a.defenceRequiredBeforeHearing = false := h

end Application

/-! ## r 24.4(5)–(6): notice of the hearing -/

/-- A summary judgment hearing that has been fixed. -/
structure Hearing where
  cal : Calendar
  hearingDate : Date
  /-- Day on which notice of the date and issues was given. -/
  noticeGiven : Date
  /-- r 24.4(5)(b): the notice identified the issues the court is to decide. -/
  issuesNotified : Bool
  /-- The hearing was fixed of the court's own initiative (notice then goes
  to all parties). -/
  ownInitiative : Bool
  /-- r 24.4(6): a different notice period provided by a rule or practice
  direction, if any. -/
  otherNoticePeriod : Option Nat

namespace Hearing

/-- r 24.4(5)–(6): the notice period in days (14 unless otherwise provided). -/
def noticePeriod (h : Hearing) : Nat := h.otherNoticePeriod.getD 14

/-- r 24.4(5): at least 14 days' notice of the date and of the issues. -/
abbrev noticeOk (h : Hearing) : Prop :=
  atLeastDaysBefore h.cal h.noticePeriod h.hearingDate h.noticeGiven ∧ h.issuesNotified = true

/-- With the default 14-day period, notice is good iff given at least 15
calendar days before the hearing (14 clear days in between). -/
theorem noticeOk_default_iff (h : Hearing) (hp : h.otherNoticePeriod = none) :
    h.noticeOk ↔ h.noticeGiven.num + 15 ≤ h.hearingDate.num ∧ h.issuesNotified = true := by
  have e : h.noticePeriod = 14 := by simp [noticePeriod, hp]
  simp only [noticeOk, e, atLeastDaysBefore_long h.cal (by decide : 5 < 14)]

/-- Notice of the date alone, without the issues, is never sufficient. -/
theorem notice_needs_issues (h : Hearing) (hi : h.issuesNotified = false) : ¬ h.noticeOk := by
  rintro ⟨-, h'⟩; rw [hi] at h'; cases h'

end Hearing

/-! ## r 24.5: application notice and evidence -/

/-- r 24.5(1)–(2): the contents of the application notice. -/
structure ApplicationNotice where
  /-- (1)(a) states that the application is for summary judgment. -/
  statesSummaryJudgment : Bool
  /-- (1)(b) identifies concisely any point of law or document relied on. -/
  identifiesPointsRelied : Bool
  /-- (1)(c) sets out or attaches the written evidence relied on. -/
  evidenceSetOutOrAttached : Bool
  /-- (1)(d) states the applicant's belief that the respondent has no real
  prospect of succeeding. -/
  statesNoRealProspectBelief : Bool
  /-- (1)(e) states that the applicant knows of no reason why disposal
  should await trial. -/
  statesNoReasonForTrial : Bool
  /-- (1)(f) draws attention to the respondent's right to rely on evidence
  opposing the application. -/
  drawsAttentionToRightToRespond : Bool
  /-- (2) in r 24.4(3) claims: the text of the order sought is attached. -/
  orderTextAttached : Bool
  deriving DecidableEq, Repr

/-- r 24.5(1), and (2) where the claim falls within r 24.4(3). -/
abbrev ApplicationNotice.complete (n : ApplicationNotice) (propertyAgreementClaim : Bool) :
    Prop :=
  n.statesSummaryJudgment = true ∧ n.identifiesPointsRelied = true
    ∧ n.evidenceSetOutOrAttached = true ∧ n.statesNoRealProspectBelief = true
    ∧ n.statesNoReasonForTrial = true ∧ n.drawsAttentionToRightToRespond = true
    ∧ (propertyAgreementClaim = true → n.orderTextAttached = true)

/-- r 24.5(2): in a r 24.4(3) claim the application notice must be served
"not less than 4 days before the hearing". Being a period of 5 days or less,
weekends and bank holidays do not count (r 2.8(4)). -/
abbrev propertyNoticeServedInTime (cal : Calendar) (hearing served : Date) : Prop :=
  atLeastDaysBefore cal 4 hearing served

/-- Who is relying on written evidence, for r 24.5(3). -/
inductive EvidenceKind
  /-- (3)(a): the respondent's evidence, or any party's evidence where the
  hearing was fixed of the court's own initiative. -/
  | responsive
  /-- (3)(b): the applicant's evidence in reply, or any party's reply
  evidence on an own-initiative hearing. -/
  | reply
  deriving DecidableEq, Repr

/-- r 24.5(3): days before the hearing by which evidence must be filed and
served. -/
def evidenceDays : EvidenceKind → Nat
  | .responsive => 7
  | .reply => 3

/-- A piece of written evidence to be relied on at the hearing. -/
structure Evidence where
  kind : EvidenceKind
  /-- Day of filing and service (the later of the two). -/
  filedAndServed : Date
  /-- r 24.5(4): it had already been filed and served on every other party. -/
  alreadyFiledAndServed : Bool
  deriving Repr

/-- r 24.5(3)–(4): the evidence is in time. r 24.5(3) does not apply in
r 24.4(3) claims.

Modelling choice: r 24.5(4) is applied as a single flag: evidence already
filed and already served on everyone is exempt; partial prior filing or
service is not distinguished. -/
abbrev Evidence.inTime (cal : Calendar) (hearing : Date) (propertyAgreementClaim : Bool)
    (e : Evidence) : Prop :=
  propertyAgreementClaim = true ∨ e.alreadyFiledAndServed = true
    ∨ atLeastDaysBefore cal (evidenceDays e.kind) hearing e.filedAndServed

/-- For a respondent's evidence (more than 5 days), r 24.5(3)(a) means filing
and service at least 8 calendar days before the hearing. -/
theorem responsive_inTime_iff (cal : Calendar) (hearing : Date) (e : Evidence)
    (hk : e.kind = .responsive) (hp : e.alreadyFiledAndServed = false) :
    e.inTime cal hearing false ↔ e.filedAndServed.num + 8 ≤ hearing.num := by
  simp only [Evidence.inTime, hk, hp, evidenceDays,
    atLeastDaysBefore_long cal (by decide : 5 < 7)]
  constructor
  · rintro (h | h | h)
    · cases h
    · cases h
    · omega
  · intro h; exact Or.inr (Or.inr (by omega))

/-! ## r 24.6: disposal -/

/-- r 24.6: the further powers the court has when it determines a summary
judgment application. -/
inductive DisposalPower
  /-- (a) directions as to filing and service of a defence. -/
  | defenceDirections
  /-- (b) further case management directions. -/
  | caseManagementDirections
  /-- (c) making the order subject to conditions under r 3.1(3). -/
  | conditionalOrder
  deriving DecidableEq, Repr

def DisposalPower.all : List DisposalPower :=
  [.defenceDirections, .caseManagementDirections, .conditionalOrder]

theorem DisposalPower.mem_all (p : DisposalPower) : p ∈ DisposalPower.all := by
  cases p <;> decide

/-! ## Worked examples (England and Wales calendar) -/

section Examples

private abbrev ew : Calendar := Calendar.englandWales
private abbrev ymd := Date.ofYMD

/-- A hearing on Monday 2 March 2026. -/
example : (ymd 2026 3 2).weekday = .monday := by decide

/-- r 24.4(5): 14 days' notice of a hearing on 2 March 2026 must be given by
15 February 2026; 16 February is too late. -/
example : lastDayBefore ew 14 (ymd 2026 3 2) = some (ymd 2026 2 15) := by decide
example : atLeastDaysBefore ew 14 (ymd 2026 3 2) (ymd 2026 2 15) := by decide
example : ¬ atLeastDaysBefore ew 14 (ymd 2026 3 2) (ymd 2026 2 16) := by decide

/-- r 24.5(3)(a): the respondent's evidence must be filed and served by
22 February 2026. -/
example : lastDayBefore ew 7 (ymd 2026 3 2) = some (ymd 2026 2 22) := by decide
example : ¬ atLeastDaysBefore ew 7 (ymd 2026 3 2) (ymd 2026 2 23) := by decide

/-- r 24.5(3)(b): the applicant's reply evidence (3 days, so the weekend of
28 February–1 March does not count) must be filed and served by Tuesday
24 February 2026. -/
example : lastDayBefore ew 3 (ymd 2026 3 2) = some (ymd 2026 2 24) := by decide
example : ¬ atLeastDaysBefore ew 3 (ymd 2026 3 2) (ymd 2026 2 25) := by decide

/-- r 24.5(2): in a r 24.4(3) claim heard on Thursday 1 April 2027, the
Easter weekend (Good Friday 26 March, Easter Monday 29 March 2027) does not
count towards the 4 days: service must be by Tuesday 23 March. -/
example : (ymd 2027 4 1).weekday = .thursday := by decide
example : lastDayBefore ew 4 (ymd 2027 4 1) = some (ymd 2027 3 23) := by decide
example : propertyNoticeServedInTime ew (ymd 2027 4 1) (ymd 2027 3 23) := by decide
example : ¬ propertyNoticeServedInTime ew (ymd 2027 4 1) (ymd 2027 3 24) := by decide

/-- A claim form is served with particulars on 5 January 2026. By 12 January
the defendant has filed neither an acknowledgment of service nor a
defence. -/
private def baseApp : Application :=
  { cal := ew, applicant := .claimant, madeOn := ymd 2026 1 12,
    claimFormServed := ymd 2026 1 5, claimFormServedYet := true,
    particulars := .withClaimForm, aosFiledOn := none, defenceFiledOn := none,
    defenceExtension := Part15.Extension.none, courtPermission := false,
    ruleOrPDOtherwise := false, crownProceedings := false,
    propertyAgreementClaim := false }

/-- Without permission, the claimant's application is premature
(r 24.4(1)). -/
example : ¬ baseApp.mayApply := by decide

/-- With permission, the claimant may apply (r 24.4(1)(a)). -/
example : ({ baseApp with courtPermission := true } : Application).mayApply := by decide

/-- Once an acknowledgment is filed on 10 January, no permission is needed. -/
example : ({ baseApp with aosFiledOn := some (ymd 2026 1 10) } : Application).mayApply := by
  decide

/-- In a claim for specific performance of a sale of land, the claimant may
apply on 12 January, after service, without permission (r 24.4(3)). -/
example : ({ baseApp with propertyAgreementClaim := true } : Application).mayApply := by decide

/-- A claim against the Crown, with an acknowledgment of service filed on
10 January 2026. -/
private def crownApp (madeOn : Date) (permission : Bool) : Application :=
  { baseApp with crownProceedings := true, courtPermission := permission,
                 aosFiledOn := some (ymd 2026 1 10), madeOn := madeOn }

/-- The r 15.4 defence period (28 days after service of the particulars on
5 January) ends on 2 February 2026. -/
example : (crownApp (ymd 2026 2 2) true).crownDefenceDeadline = ymd 2026 2 2 := by decide

/-- An application on 2 February is premature even with permission. -/
example : ¬ (crownApp (ymd 2026 2 2) true).mayApply := by decide

/-- An application on 3 February needs no permission. -/
example : (crownApp (ymd 2026 2 3) false).mayApply := by decide

end Examples

end Part24
end CPR
