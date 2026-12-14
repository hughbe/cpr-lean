import CPR.Part12.DefaultJudgment

/-!
# CPR Part 9: responding to particulars of claim (general)

Source: first written from
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part09>, page
"Updated: Monday, 30 January 2017"; re-checked against
<https://www.legislation.gov.uk/uksi/1998/3132/part/9>.

| Rule | Subject | Status |
|---|---|---|
| 9.1 | Scope; particulars to follow | formalised ((1) structural: it only describes the Part) |
| 9.2 | Defence, admission or acknowledgment of service | formalised (the timing of an admission under Part 14 is not modelled: Part 14 is not built) |

The response periods themselves come from r 10.3 (`CPR.Part10`) and
rr 15.4–15.5 (`CPR.Part15`); their consequences from Part 12
(`CPR.Part12`). This file ties them to r 9.1(2) and r 9.2.

## Source check

Checked 14 December 2026 against legislation.gov.uk (SI 1998/3132, Part 9
"up to date with all changes known to be in force on or before 14 December
2026"; the "outstanding changes" box lists only S.I. 2026/97 insertions in
Part 77). No differences of substance: the text of rr 9.1–9.2 is identical
on both sites. The only amendment since 1999 is the omission of words at the
end of r 9.2 (6.4.2010) by S.I. 2009/3390 r 8; no 2023–2026 instrument
amends Part 9.
-/

namespace CPR
namespace Part09

open Date Part02 Part07

/-! ## r 9.1(2): particulars of claim to follow -/

/-- r 9.1(2): on day `t`, may the defendant still hold back any response?
Where the claim form states that particulars of claim are to follow (modelled
as `Particulars.servedLater d`), the defendant need not respond until the
particulars have been served on day `d`.

Modelling choice: "until the particulars of claim have been served" is read
as "before the day of their service"; on and after that day the r 10.3(1)(a)
and r 15.4(1) periods are running. -/
abbrev needNotRespondYet (p : Particulars) (t : Date) : Prop :=
  match p with
  | .withClaimForm => False
  | .servedLater d => t.num < d.num

/-- r 9.1(2) with r 10.3(1)(a) and r 15.4(1): where particulars follow, both
the acknowledgment period and the defence period run from service of the
particulars, not of the claim form. -/
theorem periods_run_from_particulars (cf d : Date) (aos : Bool) (ext : Part15.Extension) :
    Part10.deadline cf (.servedLater d) = d + 14 ∧
      Part15.deadline cf (.servedLater d) aos ext = d + (Part15.period aos + ext.days) :=
  ⟨rfl, rfl⟩

/-- r 9.1(2): however long after the claim form the particulars are served, no
default judgment can be entered before the particulars have been served, nor
within 14 days after their service. -/
theorem no_default_before_particulars_plus_14 (c : Part12.Claim) (d t : Date)
    (hp : c.particulars = .servedLater d) (ht : t.num ≤ d.num + 14) :
    ¬ c.mayObtainDefaultJudgment t := by
  apply Part12.Claim.no_default_before_aos_deadline
  simp [Part12.Claim.aosDeadline, Part10.deadline, Part10.periodStart, hp, ht]

/-- In particular, no default judgment while the defendant need not yet
respond under r 9.1(2). -/
theorem no_default_while_waiting (c : Part12.Claim) (t : Date)
    (h : needNotRespondYet c.particulars t) : ¬ c.mayObtainDefaultJudgment t := by
  cases hp : c.particulars with
  | withClaimForm => rw [hp] at h; exact h.elim
  | servedLater d =>
    rw [hp] at h
    exact no_default_before_particulars_plus_14 c d t hp (by simp at h; omega)

/-! ## r 9.2: the defendant's options -/

/-- The defendant's response once particulars of claim are served. -/
structure Response where
  /-- r 9.2(a): file or serve an admission under Part 14. -/
  admission : Bool
  /-- r 9.2(b): file a defence under Part 15. -/
  defence : Bool
  /-- r 9.2(c): file an acknowledgment of service under Part 10. -/
  acknowledgment : Bool
  /-- The admission (if any) is of part of the claim only. -/
  admitsOnlyPart : Bool
  deriving DecidableEq, Repr

/-- r 9.2: the response takes one of the permitted forms. The defendant may
admit, defend, or "do both, if he admits only part of the claim", or
acknowledge service.

Modelling choice: r 9.2 lists the defendant's first step. An acknowledgment
of service does not shut out a later defence or admission (r 10.1(3),
r 15.4(1)(b)), so we do not treat (c) as exclusive of (a) and (b); the only
combination ruled out is admitting the whole claim while defending it. -/
abbrev Response.permitted (r : Response) : Prop :=
  (r.admission = true ∨ r.defence = true ∨ r.acknowledgment = true) ∧
    (r.admission = true ∧ r.defence = true → r.admitsOnlyPart = true)

/-- r 9.2: a defendant cannot both admit the whole claim and defend it. -/
theorem Response.no_full_admission_with_defence (r : Response)
    (ha : r.admission = true) (hd : r.defence = true) (hp : r.admitsOnlyPart = false) :
    ¬ r.permitted := by
  rintro ⟨-, h⟩; simp [h ⟨ha, hd⟩] at hp

/-- r 9.2: a part admission with a defence of the rest is a permitted
response, as are each of the three options alone. -/
example : Response.permitted ⟨true, true, false, true⟩ ∧ Response.permitted ⟨true, false, false, false⟩ ∧
    Response.permitted ⟨false, true, false, false⟩ ∧ Response.permitted ⟨false, false, true, false⟩ ∧
    ¬ Response.permitted ⟨false, false, false, false⟩ := by
  decide

/-- r 9.2(b): choosing to file a defence, at any time before judgment,
prevents default judgment (r 12.3). -/
theorem defence_option_protects (c : Part12.Claim) (t : Date)
    (h : c.defenceBy t = true) : ¬ c.mayObtainDefaultJudgment t :=
  Part12.Claim.no_default_once_defence_filed c t h

/-- r 9.2(c): a defendant who chooses to acknowledge service, and does so
within the r 10.3 period, cannot suffer default judgment until the defence
period (r 15.4(1)(b), extended under r 15.5) has expired. -/
theorem acknowledgment_option_buys_time (c : Part12.Claim) (a t : Date)
    (ha : c.aosFiledOn = some a) (ha' : a.num ≤ c.aosDeadline.num)
    (ht : t.num ≤ c.defenceDeadline.num) : ¬ c.mayObtainDefaultJudgment t := by
  rintro ⟨-, -, (⟨h1, -, h3⟩ | ⟨-, -, h3⟩), -⟩
  · simp [Part12.Claim.aosBy, Part12.Claim.filedBy, ha] at h1; omega
  · omega

/-- r 9.2(c) with r 15.4(1)(b): acknowledging service in time protects the
defendant from default judgment for at least 28 days after service of the
particulars of claim. -/
theorem acknowledgment_protects_28_days (c : Part12.Claim) (a t : Date)
    (ha : c.aosFiledOn = some a) (ha' : a.num ≤ c.aosDeadline.num)
    (ht : t.num ≤ (Part15.particularsServed c.claimFormServed c.particulars).num + 28) :
    ¬ c.mayObtainDefaultJudgment t := by
  apply acknowledgment_option_buys_time c a t ha ha'
  simp only [Part12.Claim.defenceDeadline, Part15.deadline, Part15.period, add_num]
  simp; omega

/-- A worked timeline. The claim form, stating that particulars are to
follow, is deemed served on Monday 6 January 2025; the particulars are served
on Monday 20 January 2025. The acknowledgment is due by 3 February 2025; a
defendant who acknowledges has until 17 February 2025 to file a defence, or
until 17 March 2025 with the maximum agreed r 15.5 extension. -/
example :
    needNotRespondYet (.servedLater (Date.ofYMD 2025 1 20)) (Date.ofYMD 2025 1 19) ∧
    Part10.deadline (Date.ofYMD 2025 1 6) (.servedLater (Date.ofYMD 2025 1 20))
      = Date.ofYMD 2025 2 3 ∧
    Part15.deadline (Date.ofYMD 2025 1 6) (.servedLater (Date.ofYMD 2025 1 20)) true
      Part15.Extension.none = Date.ofYMD 2025 2 17 ∧
    Part15.deadline (Date.ofYMD 2025 1 6) (.servedLater (Date.ofYMD 2025 1 20)) true
      ⟨28, by decide, true⟩ = Date.ofYMD 2025 3 17 := by
  decide

end Part09
end CPR
