import CPR.Part02.Time

/-!
# CPR Part 17: Amendments to Statements of Case

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/17>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part17>
(page "Updated: Thursday, 6 April 2023").

| Rule | Subject | Status |
|---|---|---|
| r 17.1 | When a party may amend: before service freely; after service with written consent of all others or permission; party changes via r 19.4; discontinuance | formalised |
| r 17.2 | Court's power to disallow amendments made without permission; 14-day application | formalised |
| r 17.3 | Directions on permission; power subject to rr 19.2, 19.6, 17.4 | formalised (rr 19.2 and 19.6 taken as inputs; the directions themselves structural) |
| r 17.4 | Amendments after the end of a relevant limitation period | formalised |

Counts: 4 formalised, 0 partial, 0 structural, 0 omitted.

## Source check

The definitive text is
<https://www.legislation.gov.uk/uksi/1998/3132/part/17> (up to date with all
changes in force on or before 14 December 2026; latest amendment shown
6 April 2023). The only outstanding changes listed are the insertion of
rr 77.1A(c) and 77.2A by S.I. 2026/97, which do not touch Part 17. **No
differences of substance** from the justice.gov.uk text, which runs the
footnote numbers into the Act years in r 17.4(1)(b) ("Limitation Act 19801")
[QA b3-part17].

[QA r17-4-2] r 17.4(2) on both sites reads "arises out of the same facts or
substantially the same facts as are already in issue on as a claim in
respect of which ...": S.I. 2023/105, r 11(4)(b), inserted "as are already
in issue on" and left the original "as" in place. See `LateAmendment`.
-/

namespace CPR
namespace Part17

open Date Part02

/-! ## r 17.1: when a statement of case may be amended -/

/-- A proposed amendment to a party's statement of case. -/
structure Amendment where
  /-- Has the statement of case been served on any other party? -/
  served : Bool
  /-- Does the amendment remove, add or substitute a party? -/
  changesParties : Bool
  /-- r 17.1(4): the party has filed a Part 38 notice of discontinuance and the
  amendment only gives effect to the discontinuance. -/
  givesEffectToDiscontinuance : Bool
  /-- r 17.1(2)(a): written consent of all the other parties. -/
  writtenConsentOfAllOthers : Bool
  /-- r 17.1(2)(b): permission of the court (on an application under r 19.4
  where parties change, r 17.1(3)). -/
  courtPermission : Bool
  deriving DecidableEq, Repr

/-- r 17.1: may the amendment be made?

Modelling choice: r 17.1(3) requires an application under r 19.4 to change
parties after service; we read that (with r 19.4) as making the court's
permission necessary, so the written consent of the other parties does not
suffice for a change of parties after service.

Modelling choice: r 17.1(4) dispenses with the court's permission; it is
read as also dispensing with the other parties' consent, since it is the
only route it provides. -/
abbrev Amendment.mayAmend (a : Amendment) : Prop :=
  a.served = false                                                          -- (1)
  ∨ a.givesEffectToDiscontinuance = true                                    -- (4)
  ∨ (a.changesParties = true ∧ a.courtPermission = true)                    -- (3)
  ∨ (a.changesParties = false ∧
      (a.writtenConsentOfAllOthers = true ∨ a.courtPermission = true))      -- (2)

/-- Was the court's permission required for the amendment (r 17.1)? -/
def Amendment.permissionRequired (a : Amendment) : Bool :=
  a.served && !a.givesEffectToDiscontinuance &&
    (a.changesParties || !a.writtenConsentOfAllOthers)

/-- r 17.1(1): before service, any amendment may be made, including a change
of parties. -/
theorem before_service_free (a : Amendment) (h : a.served = false) : a.mayAmend :=
  Or.inl h

/-- r 17.1(2): after service, without consent or permission, no amendment can
be made (except to give effect to a discontinuance). -/
theorem served_needs_consent_or_permission (a : Amendment) (hs : a.served = true)
    (hd : a.givesEffectToDiscontinuance = false) (hc : a.writtenConsentOfAllOthers = false)
    (hp : a.courtPermission = false) : ¬ a.mayAmend := by
  simp [Amendment.mayAmend, hs, hd, hc, hp]

/-- r 17.1(3): after service, a change of parties cannot be made by consent
alone. -/
theorem party_change_needs_permission (a : Amendment) (hs : a.served = true)
    (hd : a.givesEffectToDiscontinuance = false) (hch : a.changesParties = true)
    (hp : a.courtPermission = false) : ¬ a.mayAmend := by
  simp [Amendment.mayAmend, hs, hd, hch, hp]

/-- Where the court's permission is not required, the amendment may be made
without it. -/
theorem not_required_mayAmend (a : Amendment) (h : a.permissionRequired = false) :
    a.mayAmend := by
  unfold Amendment.permissionRequired at h
  unfold Amendment.mayAmend
  cases hs : a.served <;> cases hd : a.givesEffectToDiscontinuance <;>
    cases hch : a.changesParties <;> cases hc : a.writtenConsentOfAllOthers <;>
    simp_all

/-! ## r 17.2: disallowing amendments made without permission -/

/-- An application under r 17.2(2) to disallow an amendment. -/
structure DisallowApplication where
  amendment : Amendment
  /-- The amendment was made without the court's permission. -/
  madeWithoutPermission : Bool
  /-- Date of service of the amended statement of case on the applicant. -/
  servedOnApplicant : Date
  /-- Date of the application. -/
  appliedOn : Date
  deriving Repr

/-- r 17.2: the court has power to disallow the amendment on this application:
the amendment was made without permission where permission was not required
(r 17.2(1)), and the application is made within 14 days of service of the
amended statement of case (r 17.2(2)).

Modelling choice: "within 14 days of service" is read as "within 14 days
after service" (r 2.8). -/
abbrev DisallowApplication.courtMayDisallow (cal : Calendar) (d : DisallowApplication) : Prop :=
  d.madeWithoutPermission = true ∧ d.amendment.permissionRequired = false
  ∧ withinDaysAfter cal 14 d.servedOnApplicant d.appliedOn

theorem courtMayDisallow_iff (cal : Calendar) (d : DisallowApplication) :
    d.courtMayDisallow cal ↔
      d.madeWithoutPermission = true ∧ d.amendment.permissionRequired = false ∧
      d.servedOnApplicant.num ≤ d.appliedOn.num ∧
      d.appliedOn.num ≤ d.servedOnApplicant.num + 14 := by
  simp only [DisallowApplication.courtMayDisallow, withinDaysAfter_long cal (by decide : 5 < 14)]

/-- An amendment made by written consent after service can still be
disallowed by the court on a timely application (r 17.2(1)). -/
theorem consent_amendment_disallowable (cal : Calendar) (d : DisallowApplication)
    (hs : d.amendment.served = true) (hch : d.amendment.changesParties = false)
    (hc : d.amendment.writtenConsentOfAllOthers = true) (hw : d.madeWithoutPermission = true)
    (ht : d.servedOnApplicant.num ≤ d.appliedOn.num ∧
      d.appliedOn.num ≤ d.servedOnApplicant.num + 14) :
    d.courtMayDisallow cal := by
  rw [courtMayDisallow_iff]
  refine ⟨hw, ?_, ht⟩
  simp [Amendment.permissionRequired, hs, hch, hc]

/-- A late r 17.2 application cannot succeed. -/
theorem late_disallow_application_fails (cal : Calendar) (d : DisallowApplication)
    (h : d.servedOnApplicant.num + 14 < d.appliedOn.num) : ¬ d.courtMayDisallow cal := by
  rw [courtMayDisallow_iff]; omega

/-! ## r 17.4: amendments after the end of a relevant limitation period -/

/-- The enactments under which a period of limitation may have expired
(r 17.4(1)(b)). -/
inductive LimitationSource
  | limitationAct1980
  | foreignLimitationPeriodsAct1984
  /-- (iii) any other enactment which allows such an amendment, or under which
  such an amendment is allowed. -/
  | otherEnactment
  deriving DecidableEq, Repr

/-- The kinds of amendment r 17.4 deals with.

[QA r17-4-2] r 17.4(2) prints "the same facts or substantially the same
facts as are already in issue on as a claim in respect of which the party
applying for permission has already claimed a remedy in the proceedings".
The second "as" is surplus: s 35(5)(a) of the Limitation Act 1980 reads "as
are already in issue on any claim previously made in the original action".
Modelling choice: the rule is read without the second "as", so the test is
whether the new claim arises out of the same or substantially the same facts
as are already in issue on a claim for which a remedy is already claimed
(`newClaim`). -/
inductive LateAmendment
  /-- r 17.4(2): adding or substituting a new claim. The flag says whether the
  new claim arises out of the same facts, or substantially the same facts, as
  are already in issue on a claim in respect of which the applicant has
  already claimed a remedy in the proceedings. -/
  | newClaim (sameOrSubstantiallySameFacts : Bool)
  /-- r 17.4(3): correcting a mistake as to the name of a party. -/
  | correctName (genuineMistake causesReasonableDoubtAsToIdentity : Bool)
  /-- r 17.4(4): altering the capacity in which a party claims. -/
  | alterCapacity (heldWhenProceedingsStarted acquiredSince : Bool)
  /-- Any other amendment: r 17.4 does not apply to it. -/
  | other
  deriving DecidableEq, Repr

/-- An application for permission to amend. -/
structure Application where
  kind : LateAmendment
  appliedOn : Date
  /-- The last day of any relevant limitation period and the enactment under
  which it runs (`none` if there is none). -/
  limitation : Option (LimitationSource × Date)
  /-- r 17.3(2)(a): the requirements of r 19.2 are met (where parties change). -/
  rule19_2Satisfied : Bool
  /-- r 17.3(2)(b): the requirements of r 19.6 are met (where a party is added
  or substituted after the end of a relevant limitation period). -/
  rule19_6Satisfied : Bool
  deriving Repr

/-- r 17.4(1)(b): a period of limitation has expired.

Modelling choice: the question is asked at the date of the application to
amend, and a period has expired once its last day has passed. -/
abbrev Application.limitationExpired (a : Application) : Prop :=
  match a.limitation with
  | none => False
  | some (_, last) => last.num < a.appliedOn.num

/-- r 17.4(1): the rule applies. -/
abbrev Application.r17_4Applies (a : Application) : Prop :=
  a.kind ≠ .other ∧ a.limitationExpired

/-- r 17.4(2)–(4): the conditions on which the court may allow each kind of
amendment once the limitation period has expired. -/
abbrev LateAmendment.allowable : LateAmendment → Prop
  | .newClaim same => same = true                                       -- (2)
  | .correctName genuine doubt => genuine = true ∧ doubt = false          -- (3)
  | .alterCapacity held acquired => held = true ∨ acquired = true         -- (4)
  | .other => True

/-- r 17.3(2) with r 17.4: whether the court has power to give permission. -/
abbrev Application.courtMayPermit (a : Application) : Prop :=
  a.rule19_2Satisfied = true ∧ a.rule19_6Satisfied = true
  ∧ (a.r17_4Applies → a.kind.allowable)

/-- r 17.4(2): after limitation has expired, a new claim not arising out of the
same or substantially the same facts can never be added. -/
theorem new_facts_barred (a : Application) (h : a.kind = .newClaim false)
    (he : a.limitationExpired) : ¬ a.courtMayPermit := by
  rintro ⟨-, -, hp⟩
  have := hp ⟨by simp [h], he⟩
  simp [h] at this

/-- r 17.4(3): a name correction that would cause reasonable doubt as to the
identity of the party is barred after limitation, even if the mistake was
genuine. -/
theorem misleading_name_correction_barred (a : Application) (g : Bool)
    (h : a.kind = .correctName g true) (he : a.limitationExpired) : ¬ a.courtMayPermit := by
  rintro ⟨-, -, hp⟩
  have := hp ⟨by simp [h], he⟩
  rw [h] at this
  exact absurd this.2 (by decide)

/-- r 17.4(4): a party may not, after limitation, claim in a capacity it
neither had when the proceedings started nor has acquired since. -/
theorem new_capacity_barred (a : Application) (h : a.kind = .alterCapacity false false)
    (he : a.limitationExpired) : ¬ a.courtMayPermit := by
  rintro ⟨-, -, hp⟩
  have := hp ⟨by simp [h], he⟩
  simp [h] at this

/-- Before a limitation period expires, r 17.4 places no restriction on the
kind of amendment. -/
theorem before_expiry_unrestricted (a : Application) (he : ¬ a.limitationExpired)
    (h1 : a.rule19_2Satisfied = true) (h2 : a.rule19_6Satisfied = true) :
    a.courtMayPermit :=
  ⟨h1, h2, fun h => absurd h.2 he⟩

/-- A new claim on the same facts may be allowed even after limitation
(r 17.4(2)), subject to rr 19.2 and 19.6. -/
theorem same_facts_allowable (a : Application) (h : a.kind = .newClaim true)
    (h1 : a.rule19_2Satisfied = true) (h2 : a.rule19_6Satisfied = true) :
    a.courtMayPermit :=
  ⟨h1, h2, fun _ => by simp [h]⟩

/-- Example: a six-year contract limitation period ends on 14 March 2024. An
application on 15 March 2024 to add a claim on new facts is barred, but the
same application made on 14 March 2024 is outside r 17.4. -/
example :
    let a : Application := ⟨.newClaim false, ofYMD 2024 3 15,
      some (.limitationAct1980, ofYMD 2024 3 14), true, true⟩
    ¬ a.courtMayPermit := by decide
example :
    let a : Application := ⟨.newClaim false, ofYMD 2024 3 14,
      some (.limitationAct1980, ofYMD 2024 3 14), true, true⟩
    a.courtMayPermit := by decide

/-- Example for r 17.2(2): amended particulars are served on 2 May 2024. An
application to disallow made on 16 May 2024 is in time; one made on 17 May 2024
is not. -/
example :
    let am : Amendment := ⟨true, false, false, true, false⟩
    DisallowApplication.courtMayDisallow Calendar.englandWales
        ⟨am, true, ofYMD 2024 5 2, ofYMD 2024 5 16⟩ ∧
      ¬ DisallowApplication.courtMayDisallow Calendar.englandWales
        ⟨am, true, ofYMD 2024 5 2, ofYMD 2024 5 17⟩ := by
  simp only [courtMayDisallow_iff]
  decide

end Part17
end CPR
