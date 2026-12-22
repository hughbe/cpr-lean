import CPR.Part07.ClaimForm

/-!
# CPR Part 7: how to start proceedings, the claim form (rest of the Part)

Rules 7.4(1)–(2), 7.5 and 7.6 are in `CPR/Part07/ClaimForm.lean`; this file
covers the remaining rules, including r 7.4(3)–(4), which that file leaves out.

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/7>, compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part07>, page
"Updated: Monday, 11 March 2024" (see "Source check").

| Rule | Subject | Status |
|---|---|---|
| 7.1 | Where to start proceedings (practice directions) | structural |
| 7.1A | Claims against Welsh public bodies issued and heard in Wales | formalised |
| 7.1B | Such claims received in England forwarded to Wales | formalised |
| 7.2 | Proceedings start on issue; date of issue | formalised |
| 7.2A | Partnerships (PD 7A) | structural (the content is in PD 7A paras 7–8, which are modelled in `CPR/PD/PD07A.lean`) |
| 7.3 | One claim form for several claims | structural (convenience is a matter for the court) |
| 7.4 | Particulars of claim | partial: (1)–(2) in `ClaimForm.lean`; (3)–(4) here |
| 7.5 | Service of a claim form | formalised in `ClaimForm.lean` (not this file) |
| 7.6 | Extension of time for service | formalised in `ClaimForm.lean` (not this file) |
| 7.7 | Defendant's notice requiring service or discontinuance | formalised |
| 7.8 | Response pack served with particulars | formalised |
| 7.9 | Fixed date and other claims (practice direction) | structural (PD 7D, modelled in `CPR/PD/PD07D.lean` with `PD07D.underR7_9`, is one such practice direction; PD 49D, modelled in `CPR/PD/PD49D.lean`, has the same headings and paragraphs) |
| 7.10 | Production Centre (PD 7B) | structural (`PD07B.toUse` in `CPR/PD/PD07B.lean` computes the r 7.10(2) facts from PD 7B) |
| 7.11 | Human Rights Act claims: which court | formalised |
| 7.12 | Electronic issue (practice direction) | structural |

After the two notes that follow r 7.2(2), legislation.gov.uk shows two
omissions with no text (words omitted (1.10.2013) by S.I. 2013/1974 r 5);
justice.gov.uk shows them as two "(Omitted)" entries.

## Source check

On 14 December 2026 legislation.gov.uk (SI 1998/3132, Part 7) was "up to
date with all changes known to be in force on or before 14 December 2026";
the "outstanding changes" box listed only S.I. 2026/97 insertions in Part 77.
That text and the justice.gov.uk page have no differences of substance. The
2023–2026 amendments to Part 7 are on that page and in this formalisation:

* r 7.4(4): "Civil National Business Centre" substituted (14.8.2023) by S.I.
  2023/788 r 4 (`ParticularsFiling.atCentre`);
* r 7.1B: "rule 7.1A" substituted (1.10.2024) by S.I. 2024/839 r 6
  (`WelshClaim.mustForwardToWales`).

No 2025–2026 instrument amends Part 7. The r 7.5(1) table on
legislation.gov.uk has no fax row and reads "Electronic method" (S.I. 2022/783
r 8(2)), as `CPR/Part06/Service.lean` assumes. `CPR/Part07/ClaimForm.lean`
(rr 7.4(1)–(2), 7.5, 7.6) matches the legislation.gov.uk text.

## Points in the official text

* The contents table ends at "Production Centre for claims | Rule 7.10" and
  has no entry for r 7.2A (inserted by S.I. 2006/1689), r 7.11 ("Human
  Rights") or r 7.12 ("Electronic issue of claims"), all in force.
  justice.gov.uk lists rr 7.11 and 7.12 but not r 7.2A [QA part7-contents].
  The omission has no effect.
* The contents entry for r 7.7 reads "Application by defendant for service
  of a claim form"; the heading over the rule reads "Application by
  defendant for service of claim form". On justice.gov.uk the contents
  entry and the heading both read "service of claim form"
  [QA part7-contents-r7-7]. The difference has no effect.
-/

namespace CPR
namespace Part07

open Date Part02

/-! ## r 7.1: where to start proceedings -/

/-- r 7.1: restrictions on where proceedings may be started are in the
practice directions to Part 7. Structural: the only content is that a
restriction comes from a practice direction. -/
structure StartPlace where
  /-- A practice direction supplementing Part 7 forbids starting the claim
  in this court. -/
  restrictedByPD : Bool
  deriving DecidableEq, Repr

abbrev StartPlace.permitted (s : StartPlace) : Prop := s.restrictedByPD = false

/-! ## rr 7.1A–7.1B: claims against Welsh public bodies -/

/-- The facts that decide whether r 7.1A applies. -/
structure WelshClaim where
  /-- The claim is against a Welsh public body (or bodies). -/
  againstWelshPublicBody : Bool
  /-- It challenges the lawfulness of the body's decisions. -/
  challengesLawfulnessOfDecision : Bool
  /-- An enactment, rule or practice direction requires otherwise. -/
  otherwiseRequired : Bool
  deriving DecidableEq, Repr

/-- r 7.1A: the claim must be issued and heard in Wales. -/
abbrev WelshClaim.mustBeInWales (c : WelshClaim) : Prop :=
  c.againstWelshPublicBody = true ∧ c.challengesLawfulnessOfDecision = true ∧
    c.otherwiseRequired = false

/-- r 7.1B: a court or centre in England that receives a claim which r 7.1A
requires to be issued in Wales must forward it for issue in the Administrative
Court Office in Wales or another appropriate court office in Wales. -/
abbrev WelshClaim.mustForwardToWales (c : WelshClaim) (receivedInEngland : Bool) : Prop :=
  receivedInEngland = true ∧ c.mustBeInWales

/-- r 7.1A: a challenge to the lawfulness of a decision of a Welsh public
body, with no enactment, rule or practice direction to the contrary, received
in England, must be forwarded to Wales. -/
theorem welsh_challenge_forwarded (c : WelshClaim) (h1 : c.againstWelshPublicBody = true)
    (h2 : c.challengesLawfulnessOfDecision = true) (h3 : c.otherwiseRequired = false) :
    c.mustForwardToWales true := ⟨rfl, h1, h2, h3⟩

/-- r 7.1A is confined to challenges to lawfulness: a claim against a Welsh
public body that does not challenge its decisions (e.g. a contract debt) is
not caught. -/
theorem welsh_rule_needs_challenge (c : WelshClaim)
    (h : c.challengesLawfulnessOfDecision = false) : ¬ c.mustBeInWales := by
  simp [WelshClaim.mustBeInWales, h]

/-! ## r 7.2: how to start proceedings -/

/-- The history of a claim form at the court office. -/
structure ClaimFormRecord where
  /-- The day the claimant asked the court to issue the claim form. -/
  requestedOn : Date
  /-- r 7.2(2): the date the court entered on the form as the date of issue,
  if it has issued it. -/
  issueDateEntered : Option Date
  deriving DecidableEq, Repr

/-- r 7.2(1): proceedings have started by day `t` iff the court has issued the
claim form, the date of issue (r 7.2(2)) being no later than `t`.

Modelling choice: "the court issues a claim form" is identified with the
date the court enters on the form (r 7.2(2)); the rule does not separately
date the act of issue. -/
abbrev ClaimFormRecord.startedBy (c : ClaimFormRecord) (t : Date) : Prop :=
  ∃ d, c.issueDateEntered = some d ∧ d.num ≤ t.num

/-- r 7.2(2): the date of issue, if any. -/
def ClaimFormRecord.dateOfIssue (c : ClaimFormRecord) : Option Date := c.issueDateEntered

/-- r 7.2(1): a request alone does not start proceedings. -/
theorem request_does_not_start (c : ClaimFormRecord) (h : c.issueDateEntered = none)
    (t : Date) : ¬ c.startedBy t := by
  rintro ⟨d, hd, -⟩; simp [h] at hd

/-- r 7.2(2) with r 7.5(1): the four months for service run from the date
the court entered on the claim form, not from the date of the claimant's
request; a delay at the court office therefore extends the claimant's time. -/
theorem serviceDeadline_from_entered_date (c : ClaimFormRecord) (d : Date)
    (h : c.issueDateEntered = some d) :
    c.dateOfIssue.map lastDayForStep = some (lastDayForStep d) := by
  simp [ClaimFormRecord.dateOfIssue, h]

/-- For a claim form requested on Friday 28 March 2025 but entered as issued on
Wednesday 2 April 2025, the r 7.5(1) step may be taken up to 2 August 2025. -/
example : lastDayForStep (Date.ofYMD 2025 4 2) = Date.ofYMD 2025 8 2 := by decide

/-! ## r 7.2A: partnerships

Practice Direction 7A governs claims by or against a partnership within the
jurisdiction. The rule has no content of its own. PD 7A paras 7–8
(partnerships and membership statements) are modelled in
`CPR/PD/PD07A.lean`. -/

/-! ## r 7.3: one claim form for several claims -/

/-- r 7.3: the claimant may use one claim form for all claims that "can be
conveniently disposed of in the same proceedings". Structural: convenience is
for the court, so it is recorded as a fact about the group of claims. -/
structure ClaimGroup where
  /-- The number of claims started by the one claim form. -/
  numberOfClaims : Nat
  /-- The claims can conveniently be disposed of in the same proceedings. -/
  convenientlyDisposedTogether : Bool
  deriving DecidableEq, Repr

/-- r 7.3: whether a single claim form may be used.

Modelling choice: a claim form starting a single claim is always in order;
r 7.3 is only engaged when it starts two or more. -/
abbrev ClaimGroup.singleFormPermitted (g : ClaimGroup) : Prop :=
  g.numberOfClaims ≤ 1 ∨ g.convenientlyDisposedTogether = true

/-! ## r 7.4(3)–(4): filing a copy of the particulars of claim -/

/-- Facts relevant to the duty in r 7.4(3) to file a copy of particulars of
claim served by the claimant. -/
structure ParticularsFiling where
  /-- The claimant (not the court) served the particulars. -/
  servedByClaimant : Bool
  /-- Day of service of the particulars on the defendant. -/
  servedOn : Date
  /-- A copy had already been filed before service. -/
  alreadyFiled : Bool
  /-- r 7.4(4): the claim is being dealt with at the Production Centre
  (r 7.10) or the Civil National Business Centre (PD 7C)... -/
  atCentre : Bool
  /-- ...and has been transferred to another court. -/
  transferred : Bool
  /-- When (if ever) the claimant filed a copy after service. -/
  copyFiledOn : Option Date
  deriving DecidableEq, Repr

/-- r 7.4(3)–(4): is the claimant under a duty to file a copy? -/
abbrev ParticularsFiling.mustFileCopy (p : ParticularsFiling) : Prop :=
  p.servedByClaimant = true ∧ p.alreadyFiled = false ∧
    ¬ (p.atCentre = true ∧ p.transferred = false)

/-- r 7.4(3): the duty, if any, is met: a copy is filed "within 7 days of
service on the defendant" (r 2.8: clear days). -/
abbrev ParticularsFiling.complies (cal : Calendar) (p : ParticularsFiling) : Prop :=
  p.mustFileCopy → ∃ d, p.copyFiledOn = some d ∧ withinDaysAfter cal 7 p.servedOn d

/-- r 7.4(3) with r 2.8: a copy filed on day `d` is in time iff `d` is no
earlier than service and no later than 7 days after it. -/
theorem copyInTime_iff (cal : Calendar) (served d : Date) :
    withinDaysAfter cal 7 served d ↔ served.num ≤ d.num ∧ d.num ≤ served.num + 7 :=
  withinDaysAfter_long cal (by decide : 5 < 7) served d

/-- r 7.4(4): a claim kept at the Production Centre or Civil National
Business Centre needs no copy filing, whatever the claimant does. -/
theorem centre_claim_no_copy (cal : Calendar) (p : ParticularsFiling)
    (h1 : p.atCentre = true) (h2 : p.transferred = false) : p.complies cal := by
  intro hm; exact absurd ⟨h1, h2⟩ hm.2.2

/-! ## r 7.7: defendant's notice requiring service or discontinuance -/

/-- A notice under r 7.7(1).

Modelling choice: r 7.7(2) says the specified period "must be at least 14
days after service of the notice". The notice is read as requiring the
claimant to act within a stated number of days after service of the notice
(r 2.8 clear days), and r 7.7(2) as requiring that number to be at least 14.
On this reading the last day for compliance is never earlier than the 14th
day after service of the notice. -/
structure Notice77 where
  /-- r 7.7(1): the claim form has been issued against the defendant. -/
  claimFormIssued : Bool
  /-- r 7.7(1): the claim form had been served on the defendant when the
  notice was served. -/
  claimFormAlreadyServed : Bool
  /-- Day of service of the notice on the claimant. -/
  servedOn : Date
  /-- The period, in days after service of the notice, within which the
  claimant must serve the claim form or discontinue. -/
  periodDays : Nat
  deriving DecidableEq, Repr

namespace Notice77

/-- r 7.7(1)–(2): the notice is one the defendant may serve. -/
abbrev valid (n : Notice77) : Prop :=
  n.claimFormIssued = true ∧ n.claimFormAlreadyServed = false ∧ 14 ≤ n.periodDays

/-- The last day for compliance with the notice. -/
def lastDay (n : Notice77) : Date := n.servedOn + n.periodDays

/-- Has the claimant complied, by serving the claim form or discontinuing on
day `d`?

Modelling choice: the claimant complies by the date of service of the claim
form (or of the notice of discontinuance), not the date of the r 7.5 step. -/
abbrev compliedBy (cal : Calendar) (n : Notice77) (act : Option Date) : Prop :=
  ∃ d, act = some d ∧ withinDaysAfter cal n.periodDays n.servedOn d

/-- An application by the defendant under r 7.7(3). -/
structure Application where
  notice : Notice77
  /-- When (if ever) the claimant served the claim form or discontinued. -/
  claimantActedOn : Option Date
  /-- The day the court deals with the application. -/
  heardOn : Date
  deriving DecidableEq, Repr

/-- r 7.7(3): the orders the court may make on the defendant's application. -/
inductive Order
  /-- r 7.7(3)(a): dismiss the claim. -/
  | dismiss
  /-- r 7.7(3)(b): any other order it thinks just. -/
  | otherJust
  deriving DecidableEq, Repr

/-- r 7.7(3): the court's power to make either order exists iff the notice
was valid and the claimant has failed to comply: the period has expired by
the day the court deals with the application without the claimant having
served or discontinued within it. -/
abbrev Application.powerExists (cal : Calendar) (a : Application) : Prop :=
  a.notice.valid ∧ a.notice.lastDay.num < a.heardOn.num ∧
    ¬ a.notice.compliedBy cal a.claimantActedOn

end Notice77

open Notice77

/-- For a valid notice, compliance means acting on or after service of the
notice and no later than its last day. -/
theorem Notice77.compliedBy_iff (cal : Calendar) (n : Notice77) (h : n.valid) (d : Date) :
    n.compliedBy cal (some d) ↔ n.servedOn.num ≤ d.num ∧ d.num ≤ n.lastDay.num := by
  have h5 : 5 < n.periodDays := by have := h.2.2; omega
  simp only [compliedBy, Option.some.injEq, exists_eq_left', lastDay, add_num]
  exact withinDaysAfter_long cal h5 _ _

/-- r 7.7(2): the last day for compliance under a valid notice is never
earlier than 14 days after service of the notice. -/
theorem Notice77.lastDay_ge (n : Notice77) (h : n.valid) :
    n.servedOn.num + 14 ≤ n.lastDay.num := by
  have := h.2.2; simp [lastDay]; omega

/-- No notice may be served once the claim form has been served. -/
theorem Notice77.not_after_service (n : Notice77) (h : n.claimFormAlreadyServed = true) :
    ¬ n.valid := by
  simp [valid, h]

/-- r 7.7(2)–(3): the court has no power to dismiss on an application dealt
with within 14 days after service of the notice. -/
theorem Notice77.no_power_within_14_days (cal : Calendar) (a : Application)
    (h : a.heardOn.num ≤ a.notice.servedOn.num + 14) : ¬ a.powerExists cal := by
  rintro ⟨hv, hl, -⟩
  have := Notice77.lastDay_ge a.notice hv
  omega

/-- r 7.7(3): a claimant who serves the claim form or discontinues within
the period of a valid notice can never have the claim dismissed under r 7.7. -/
theorem Notice77.compliance_protects (cal : Calendar) (a : Application) (d : Date)
    (hv : a.notice.valid) (hd : a.claimantActedOn = some d)
    (h1 : a.notice.servedOn.num ≤ d.num) (h2 : d.num ≤ a.notice.lastDay.num) :
    ¬ a.powerExists cal := by
  rintro ⟨-, -, hn⟩
  apply hn; rw [hd]
  exact (Notice77.compliedBy_iff cal a.notice hv d).mpr ⟨h1, h2⟩

/-- r 7.7 can shorten the four months allowed by r 7.5. A claim form issued on 6 January
2025 may otherwise be served up to 6 May 2025; a 14-day notice served on
3 February 2025 brings the claimant's last day forward to 17 February 2025. -/
example :
    let n : Notice77 := ⟨true, false, Date.ofYMD 2025 2 3, 14⟩
    n.valid ∧ n.lastDay = Date.ofYMD 2025 2 17 ∧
      lastDayForStep (Date.ofYMD 2025 1 6) = Date.ofYMD 2025 5 6 := by
  decide

/-- A notice giving only 10 days is not a valid r 7.7 notice. -/
example : ¬ (Notice77.valid ⟨true, false, Date.ofYMD 2025 2 3, 10⟩) := by decide

/-- Where a valid notice is served on 3 February 2025, an application heard
on 18 February 2025 with no step taken by the claimant engages r 7.7(3). -/
example : Application.powerExists Calendar.englandWales
    ⟨⟨true, false, Date.ofYMD 2025 2 3, 14⟩, none, Date.ofYMD 2025 2 18⟩ := by
  refine ⟨by decide, by decide, ?_⟩
  rintro ⟨d, h, -⟩; cases h

/-! ## r 7.8: the response pack -/

/-- The forms accompanying the particulars of claim (or, in a Part 8 claim,
the claim form). -/
structure ResponsePack where
  /-- r 7.8(1)(a): a form for defending the claim. -/
  defenceForm : Bool
  /-- r 7.8(1)(b): a form for admitting the claim. -/
  admissionForm : Bool
  /-- r 7.8(1)(c), r 7.8(2)(b): a form for acknowledging service. -/
  acknowledgmentForm : Bool
  deriving DecidableEq, Repr

/-- r 7.8: the pack is complete. In a Part 8 claim r 7.8(1) does not apply and
only an acknowledgment form must accompany the claim form (r 7.8(2)). -/
abbrev ResponsePack.complete (part8 : Bool) (p : ResponsePack) : Prop :=
  if part8 then p.acknowledgmentForm = true
  else p.defenceForm = true ∧ p.admissionForm = true ∧ p.acknowledgmentForm = true

/-- Every pack complete for a Part 7 claim is complete for a Part 8 claim. -/
theorem ResponsePack.complete_part8_of_part7 (p : ResponsePack)
    (h : p.complete false) : p.complete true := by
  simp only [complete] at *; exact h.2.2

/-- An acknowledgment form alone suffices in Part 8 but not in Part 7. -/
example : ResponsePack.complete true ⟨false, false, true⟩ ∧
    ¬ ResponsePack.complete false ⟨false, false, true⟩ := by decide

/-- Whatever the procedure, the acknowledgment form is always required. -/
theorem ResponsePack.complete_has_aos (b : Bool) (p : ResponsePack) (h : p.complete b) :
    p.acknowledgmentForm = true := by
  cases b <;> simp only [complete] at h
  · exact h.2.2
  · exact h

/-! ## r 7.9: fixed date and other claims -/

/-- r 7.9: what a practice direction may do. Structural: the practice
directions (e.g. PD 7D) supply the content. `PD07D.underR7_9` in
`CPR/PD/PD07D.lean` gives the value for PD 7D. -/
structure FixedDatePD where
  /-- (a) circumstances in which the court may give a fixed hearing date on
  issue. -/
  fixedDateCircumstances : Bool
  /-- (b) claims with a specific claim form. -/
  specificClaimForm : Bool
  /-- (c) disapplying or modifying the Rules for such claims. -/
  modifiesRules : Bool
  deriving DecidableEq, Repr

/-- r 7.9(a): the court may give a fixed date on issue only where a practice
direction provides for it. -/
abbrev mayGiveFixedDate (pd : FixedDatePD) (withinPDCircumstances : Bool) : Prop :=
  pd.fixedDateCircumstances = true ∧ withinPDCircumstances = true

/-! ## r 7.10: Production Centre -/

/-- r 7.10(2): matters for Practice Direction 7B. Structural.
`PD07B.toUse` in `CPR/PD/PD07B.lean` computes both fields from PD 7B. -/
structure ProductionCentreUse where
  /-- (a) the claimant is one who may use the Production Centre. -/
  eligibleClaimant : Bool
  /-- (b) the claim is of a type the Production Centre may issue. -/
  eligibleClaimType : Bool
  deriving DecidableEq, Repr

/-- r 7.10(2)(a)–(b): the Production Centre may issue the claim. -/
abbrev ProductionCentreUse.mayIssue (u : ProductionCentreUse) : Prop :=
  u.eligibleClaimant = true ∧ u.eligibleClaimType = true

/-! ## r 7.11: Human Rights Act 1998 claims -/

/-- Civil courts for r 7.11. -/
inductive Court
  | highCourt
  | countyCourt
  deriving DecidableEq, Repr

/-- A claim under s 7(1)(a) Human Rights Act 1998. -/
structure HRAClaim where
  /-- The claim is in respect of a judicial act. -/
  judicialAct : Bool
  deriving DecidableEq, Repr

/-- r 7.11: where the claim may be brought: only the High Court for a judicial
act (r 7.11(1)); any court otherwise (r 7.11(2)). -/
abbrev HRAClaim.mayBringIn (c : HRAClaim) (court : Court) : Prop :=
  c.judicialAct = false ∨ court = .highCourt

/-- r 7.11(1): a s 7(1)(a) claim about a judicial act cannot be brought in the
County Court. -/
theorem HRAClaim.judicial_not_county (c : HRAClaim) (h : c.judicialAct = true) :
    ¬ c.mayBringIn .countyCourt := by
  simp [HRAClaim.mayBringIn, h]

/-- r 7.11: the High Court is always available for a s 7(1)(a) claim. -/
theorem HRAClaim.highCourt_always (c : HRAClaim) : c.mayBringIn .highCourt := Or.inr rfl

/-! ## r 7.12: electronic issue -/

/-- r 7.12(2): what a practice direction on electronic issue may specify.
Structural. -/
structure ElectronicIssuePD where
  /-- (a)(i) the claim is of a type that may be issued electronically. -/
  typePermitted : Bool
  /-- (a)(ii) the claim meets the conditions for electronic issue. -/
  conditionsMet : Bool
  deriving DecidableEq, Repr

/-- r 7.12(1)–(2)(a): a claim may be started by requesting issue
electronically. -/
abbrev ElectronicIssuePD.mayIssueElectronically (pd : ElectronicIssuePD) : Prop :=
  pd.typePermitted = true ∧ pd.conditionsMet = true

end Part07
end CPR
