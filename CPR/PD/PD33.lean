import CPR.Part33.Main

/-!
# Practice Direction 33: Civil Evidence Act 1995

Supplements CPR Part 33.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part33/pd_part33>,
page "Updated: Monday, 30 January 2017", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The Act is read from
legislation.gov.uk.

| Para | Subject                                                        | Status |
|------|----------------------------------------------------------------|--------|
| 1    | Power in s 16(3A) of the 1995 Act to make transitional provision | structural |
| 2    | The Act applies to claims commenced before 31 January 1997      | formalised |
| 3    | Exceptions: directions about evidence, or trial begun, before 26 April 1999 | formalised |

Counts: 2 formalised, 0 partial, 1 structural, 0 omitted.

The Civil Evidence Act 1995 came into force on 31 January 1997. Section
16(3) says that its provisions do not apply to proceedings begun before
commencement, "Subject to subsection (3A)"; s 16(3A) allows transitional
provision for such proceedings to be made "by rules of court or practice
directions". Para 1 restates that power accurately. 26 April 1999 is the day
the Civil Procedure Rules 1998 came into force.

## Source check

Section 16(3) and (3A) of the Civil Evidence Act 1995 read on
legislation.gov.uk as para 1 describes them. The practice direction cites no
rule. There are no points to record.
-/

namespace CPR
namespace PD33

open Date

/-- The day the Civil Evidence Act 1995 came into force (paras 2 and 3). -/
def commencement : Date := Date.ofYMD 1997 1 31

/-- Para 3: the cut-off day, 26 April 1999. -/
def cutOff : Date := Date.ofYMD 1999 4 26

/-- A claim, with the steps that para 3 looks at. -/
structure Claim where
  /-- The day the claim was commenced. -/
  commenced : Date
  /-- Para 3(a): the day directions were first given, or orders first made,
  as to the evidence to be given at the trial or hearing, if any. -/
  evidenceDirections : Option Date
  /-- Para 3(b): the day the trial or hearing began, if it has. -/
  trialBegan : Option Date
  deriving DecidableEq, Repr

/-- `o` happened before day `d`. -/
def before (o : Option Date) (d : Date) : Bool := o.any (·.num < d.num)

/-- s 16(3) of the Act with paras 2 and 3: the provisions of the Act apply to
the claim. A claim commenced on or after 31 January 1997 is within the Act
by s 16(3). An earlier claim is within it by para 2, unless para 3 takes it
out. -/
def actApplies (c : Claim) : Bool :=
  if commencement.num ≤ c.commenced.num then true
  else !(before c.evidenceDirections cutOff || before c.trialBegan cutOff)

/-- Every claim commenced from 31 January 1997 is within the Act; para 3 does
not touch it. -/
theorem later_claims_within (c : Claim) (h : commencement.num ≤ c.commenced.num) :
    actApplies c = true := by
  simp [actApplies, h]

/-- Para 2: an earlier claim in which nothing listed in para 3 happened
before 26 April 1999 is within the Act. -/
theorem earlier_claim_without_steps (c : Claim) (h1 : before c.evidenceDirections cutOff = false)
    (h2 : before c.trialBegan cutOff = false) : actApplies c = true := by
  unfold actApplies; split <;> simp [h1, h2]

/-- Para 3(b): an earlier claim whose trial began before 26 April 1999 stays
outside the Act, whatever directions were given. -/
theorem earlier_trial_outside (c : Claim) (h : c.commenced.num < commencement.num)
    (ht : before c.trialBegan cutOff = true) : actApplies c = false := by
  have : ¬ commencement.num ≤ c.commenced.num := Nat.not_le.mpr h
  simp [actApplies, this, ht]

/-! ## Effect on Part 33 -/

/-- The duty to give notice of hearsay under s 2(1) of the Act arises only
where the Act applies to the claim (paras 2 and 3) and r 33.3 does not
exclude it. -/
abbrev hearsayNoticeDuty (c : Claim) (e : Part33.NoticeExemptions) : Prop :=
  actApplies c = true ∧ Part33.noticeDutyApplies e

/-- A claim that para 3 keeps outside the Act carries no s 2(1) hearsay notice
duty, so rr 33.2 and 33.3 have nothing to apply to. -/
theorem no_duty_outside_act (c : Claim) (e : Part33.NoticeExemptions)
    (h : actApplies c = false) : ¬ hearsayNoticeDuty c e := by
  rintro ⟨h', -⟩; simp_all

/-! ## Dated examples -/

abbrev ymd := Date.ofYMD

/-- A claim commenced on 1 March 1996, with directions about trial evidence
given on 12 April 1999, remains outside the Act (para 3(a)). -/
example : actApplies ⟨ymd 1996 3 1, some (ymd 1999 4 12), none⟩ = false := by decide

/-- The same claim with its first evidence directions on 26 April 1999 is
within the Act (para 2): the directions were not given "before" that day. -/
example : actApplies ⟨ymd 1996 3 1, some (ymd 1999 4 26), none⟩ = true := by decide

/-- A claim commenced on 30 January 1997 whose trial began on 1 March 1999
is outside the Act (para 3(b)); one commenced on 31 January 1997 is within
it whatever happened. -/
example : actApplies ⟨ymd 1997 1 30, none, some (ymd 1999 3 1)⟩ = false := by decide
example : actApplies ⟨ymd 1997 1 31, none, some (ymd 1999 3 1)⟩ = true := by decide

end PD33
end CPR
