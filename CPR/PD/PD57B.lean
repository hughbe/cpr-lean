import CPR.Part57.OtherSections

/-!
# Practice Direction 57B: Proceedings under the Presumption of Death Act 2013

Supplements CPR Part 57 (Section V).

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part57/practice-direction-57b-proceedings-under-the-presumption-of-death-act-2013>,
page "Updated: Monday, 30 January 2017", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026), and
the Presumption of Death Act 2013 from legislation.gov.uk.

| Para    | Subject                                                       | Status |
|---------|---------------------------------------------------------------|--------|
| 1.1     | Claim form for a declaration of presumed death (r 57.19(2))   | formalised |
| 1.2     | Claim form for a variation order                              | formalised |
| 1.3     | Permission to issue without serving notice (r 8.2A as modified) | formalised (linked to r 57.20) |
| 1.4–1.5 | Listing for case management directions; notice of the date    | formalised (linked to r 57.19(5), (7)) |
| 2.1     | Form of advertisement (s 9(2), r 57.21(1)(a))                 | formalised (linked to r 57.21) |
| 3.1–3.2 | Notice of intention to intervene; application for permission (r 57.22) | formalised (linked to r 57.22) |

Counts: 6 formalised, 0 partial, 0 structural, 0 omitted.

## Source check

The rules cited (rr 8.2A, 57.19, 57.20, 57.21, 57.22) are current on
legislation.gov.uk to 14 December 2026, and ss 9(2), 11(1) and 11(4) of the
2013 Act say what the practice direction says they say. Points in the text:

* [QA pd57b-para1-1-2-i] Para 1.1(2)(i) asks on which of "the grounds in
  section 1(4) of the 2013 Act" the court has jurisdiction. The grounds of
  jurisdiction are in s 1(3); s 1(4) is the condition for the third ground,
  an application by the spouse or civil partner (`JurisdictionGround`).
* [QA pd57b-slips] Para 1.1(2)(h) reads "the date on which missing person is
  thought to have died, or on which the missing person was last known have
  been alive" ("the" and "to" missing); para 1.3 reads "a declaration or
  presumed death" for "a declaration of presumed death".
* [QA pd57b-para2-1] The form in para 2.1 reads "[PROPERTY, TRUSTSAND
  PROBATE LIST)": a square bracket closed by a round one, and no space in
  "TRUSTS AND".

r 2.8 applies to periods set by a practice direction (r 2.8(1)(b)); all the
periods in para 1.4 are more than 5 days, so every day counts.
-/

namespace CPR
namespace PD57B

open Date Part02 Part57

/-! ## Para 1.1: claim for a declaration of presumed death -/

/-- s 1(3) of the 2013 Act: the grounds on which the court has jurisdiction
to hear an application for a declaration. -/
inductive JurisdictionGround
  /-- s 1(3)(a): the missing person was domiciled in England and Wales on
  the day last known to be alive. -/
  | domicile
  /-- s 1(3)(b): the missing person was habitually resident in England and
  Wales for the year ending with that day. -/
  | habitualResidence
  /-- s 1(3)(c) and (4): the applicant is the spouse or civil partner and is
  domiciled, or has been habitually resident for a year, in England and
  Wales. -/
  | spouseApplicant
  deriving DecidableEq, Repr

/-- Whether a ground draws on s 1(4). Every ground is in s 1(3); only the
spouse ground draws on s 1(4). -/
def JurisdictionGround.inSubsection4 : JurisdictionGround → Bool
  | .spouseApplicant => true
  | _ => false

/-- [QA pd57b-para1-1-2-i] Read literally, para 1.1(2)(i) ("the grounds in
section 1(4)") would leave out the two grounds based on the missing person's
own domicile or residence. -/
theorem s1_4_omits_grounds :
    JurisdictionGround.domicile.inSubsection4 = false ∧
      JurisdictionGround.habitualResidence.inSubsection4 = false := ⟨rfl, rfl⟩

/-- s 1(3)(c): the spouse ground is available only to a spouse or civil
partner applicant. -/
def JurisdictionGround.availableTo (g : JurisdictionGround) (claimantIsSpouse : Bool) : Bool :=
  match g with
  | .spouseApplicant => claimantIsSpouse
  | _ => true

/-- Para 1.1: what the claim form for a declaration must include or be
accompanied by, so far as known. A field is `true` where the item is given
or is not known. -/
structure DeclarationClaimForm where
  /-- (1)(a) the claimant's name and address. -/
  claimantNameAddress : Bool
  /-- (1)(b) the claimant's relationship to the missing person. -/
  claimantRelationship : Bool
  /-- The claimant is the missing person's spouse, civil partner, parent,
  child or sibling. -/
  claimantCloseFamily : Bool
  /-- (1)(c) details of the claimant's interest. -/
  claimantInterest : Bool
  /-- (2)(a)–(e) names, gender, maiden surname, date and place of birth,
  occupation. -/
  personalDetails : Bool
  /-- (2)(f)(i) occupation, name and surname of the spouse or civil
  partner. -/
  spouseDetails : Bool
  /-- The missing person was under 16. -/
  under16 : Bool
  /-- (2)(f)(ii) the same details of the parents. -/
  parentsDetails : Bool
  /-- (2)(g) National Insurance number. -/
  niNumber : Bool
  /-- (2)(h) the date on which the missing person is thought to have died,
  or was last known to be alive. -/
  keyDate : Bool
  /-- (2)(i) the ground of jurisdiction relied on. -/
  ground : Option JurisdictionGround
  /-- (2)(j) usual or last known address. -/
  lastAddress : Bool
  /-- (2)(k) names and addresses of close family (other than the
  claimant). -/
  familyAddresses : Bool
  /-- (3)(a)–(b) enquiries and steps taken to trace, and their results. -/
  tracing : Bool
  /-- (4)(a)–(c) value of assets, property, others' interests to be
  determined. -/
  property : Bool
  /-- (5)(a) the newspaper proposed for the advertisement. -/
  newspaper : Bool
  /-- (5)(b) the persons being given notice and, for r 57.20(1)(f) persons,
  the nature of their interest. -/
  noticeRecipients : Bool
  deriving DecidableEq, Repr

/-- Para 1.1 is met. -/
def DeclarationClaimForm.complete (f : DeclarationClaimForm) : Bool :=
  f.claimantNameAddress && f.claimantRelationship && (f.claimantCloseFamily || f.claimantInterest) &&
    f.personalDetails && f.spouseDetails && (!f.under16 || f.parentsDetails) && f.niNumber &&
    f.keyDate && f.ground.isSome && f.lastAddress && f.familyAddresses && f.tracing &&
    f.property && f.newspaper && f.noticeRecipients

/-- A claim form that states no ground of jurisdiction is never complete. -/
theorem no_ground_incomplete (f : DeclarationClaimForm) (h : f.ground = none) :
    f.complete = false := by
  simp [DeclarationClaimForm.complete, h]

/-- A claimant who is the missing person's spouse, civil partner, parent,
child or sibling need not set out their interest (para 1.1(1)(c)). -/
theorem close_family_no_interest (f : DeclarationClaimForm) (h : f.claimantCloseFamily = true) :
    f.complete = (f.claimantNameAddress && f.claimantRelationship && f.personalDetails &&
      f.spouseDetails && (!f.under16 || f.parentsDetails) && f.niNumber && f.keyDate &&
      f.ground.isSome && f.lastAddress && f.familyAddresses && f.tracing && f.property &&
      f.newspaper && f.noticeRecipients) := by
  simp [DeclarationClaimForm.complete, h]

/-! ## Para 1.2: claim for a variation order -/

/-- Para 1.2: the claim form for a variation order, so far as known. -/
structure VariationClaimForm where
  /-- (1)(a)–(c) the claimant's name, address, relationship and interest. -/
  claimant : Bool
  /-- (2)(a) the declaration or previous variation order to be varied or
  revoked. -/
  previousOrder : Bool
  /-- (2)(b) the circumstances said to justify the order, and evidence of
  the enquiries made to verify them. -/
  circumstancesAndEvidence : Bool
  /-- (2)(c) interests in property acquired as a result of the declaration
  or previous order. -/
  acquiredInterests : Bool
  /-- (3)(a) the newspaper proposed. -/
  newspaper : Bool
  /-- (3)(b) the persons given notice and, for r 57.20(2)(g) persons, their
  interest. -/
  noticeRecipients : Bool
  deriving DecidableEq, Repr

def VariationClaimForm.complete (f : VariationClaimForm) : Bool :=
  f.claimant && f.previousOrder && f.circumstancesAndEvidence && f.acquiredInterests &&
    f.newspaper && f.noticeRecipients

/-- r 57.19(2): the claim form includes or is accompanied by the PD 57B
information for the kind of claim. -/
def pdInformationComplete (k : DeathClaim) (d : DeclarationClaimForm) (v : VariationClaimForm) :
    Bool :=
  match k with
  | .declaration => d.complete
  | .variationOrder => v.complete

/-! ## Para 1.3: permission to issue without serving notice -/

/-- Para 1.3: an application for permission to issue a claim form without
serving notice on any person (r 8.2A as modified by r 57.19(4)) may be made
only where the claimant believes there is no person within r 57.20(1)(a)–(f)
or (2)(a)–(g). `believed` is the list of persons the claimant believes to
exist; none of them may be one who must be given notice. -/
def mayApplyWithoutNotice (k : DeathClaim) (believed : List Person) (explains : Bool) : Bool :=
  believed.all (fun p => !mustNotify57_20 k believed p) && explains

/-- A claimant who knows of a living parent of the missing person cannot
apply under para 1.3. -/
theorem parent_bars_application (k : DeathClaim) (ps : List Person) (p : Person) (hp : p ∈ ps)
    (hr : p.relation = .parent) (hc : p.isClaimant = false) (e : Bool) :
    mayApplyWithoutNotice k ps e = false := by
  have : mustNotify57_20 k ps p = true := by simp [mustNotify57_20, hr, hc]
  simp only [mayApplyWithoutNotice, Bool.and_eq_false_iff]
  left
  simp only [List.all_eq_false]
  exact ⟨p, hp, by simp [this]⟩

/-- A claimant who believes the missing person had no relatives or
interested persons at all may apply, if the application explains why. -/
theorem nobody_may_apply (k : DeathClaim) : mayApplyWithoutNotice k [] true = true := rfl

/-! ## Paras 1.4–1.5: listing for directions -/

/-- Para 1.4: the date for the case management directions hearing.
(a) Where the claim form is served within the jurisdiction: more than
28 days after issue and, where practicable, no more than 56 days after
issue. (b) Where it is served out of the jurisdiction: more than 7 days
after the end of the r 57.19(7) period and, where practicable, no more than
35 days after it.

Modelling choice: "the period for filing provided for by rule 57.19(7)" is
counted from service of the claim form on the person served out of the
jurisdiction (`servedOn`), as r 8.3 counts the acknowledgment period
(`interventionPeriod`). -/
abbrev listingOk (route : ServiceRoute) (issued servedOn hearing : Date) (practicable : Bool) :
    Prop :=
  match route with
  | .within => issued.num + 28 < hearing.num ∧ (practicable = true → hearing.num ≤ issued.num + 56)
  | r => servedOn.num + interventionPeriod r + 7 < hearing.num ∧
      (practicable = true → hearing.num ≤ servedOn.num + interventionPeriod r + 35)

/-- Where notice is served within the 7 days after issue that r 57.20(3)
allows, a hearing listed under para 1.4(a) always falls after the last day
for giving notice of intention to intervene (21 days, r 57.19(5)(c)). -/
theorem hearing_after_intervention (cal : Calendar) (issued servedOn hearing : Date) (p : Bool)
    (hs : withinSevenDaysOfIssue cal issued servedOn) (hl : listingOk .within issued servedOn hearing p) :
    servedOn.num + interventionPeriod .within < hearing.num := by
  rw [withinSevenDaysOfIssue, withinDaysAfter_long cal (by decide)] at hs
  simp only [listingOk] at hl
  simp only [interventionPeriod]
  omega

/-- Para 1.5: the court notifies everyone who has filed a notice of
intention to intervene or an application for permission of the date of
the directions hearing. -/
def mustNotifyOfHearing (filedNoticeOrApplication : Bool) : Bool := filedNoticeOrApplication

/-! ## Para 2.1: the advertisement -/

/-- Para 2.1: the form of the advertisement, or equivalent information.

[QA pd57b-para2-1] The form's third line reads "[PROPERTY, TRUSTSAND PROBATE
LIST)". -/
structure AdvertForm where
  /-- The court, Division and (in the Business and Property Division) the
  Property, Trusts and Probate List, and the case number. -/
  heading : Bool
  /-- The missing person's name and last known address. -/
  missingPerson : Bool
  /-- Whether the claim is for a declaration or a variation. -/
  kindOfClaim : Bool
  /-- That any person with an interest may apply to intervene. -/
  mayIntervene : Bool
  /-- Where to apply (the court address) and that it should be done if
  possible within 21 days of the notice. -/
  whereAndWhen : Bool
  /-- The claimant's representative's name and address, or the claimant's
  address for service. -/
  claimantAddress : Bool
  deriving DecidableEq, Repr

def AdvertForm.complete (f : AdvertForm) : Bool :=
  f.heading && f.missingPerson && f.kindOfClaim && f.mayIntervene && f.whereAndWhen &&
    f.claimantAddress

/-- The form invites applications within 21 days of the date of the
notice. -/
def advertDays : Nat := 21

/-- r 57.21 with para 2.1: an advertisement whose content meets para 2.1 is
in the PD 57B form for r 57.21(1)(a). -/
def toAdvertisement (f : AdvertForm) (publishedOn : Date) (localNewspaper : Bool) : Advertisement :=
  ⟨publishedOn, f.complete, localNewspaper⟩

/-- An advertisement in the para 2.1 form, published in a local newspaper
within 7 days of issue, with the page filed 5 clear days before the hearing,
meets r 57.21. -/
theorem advert_compliant (cal : Calendar) (f : AdvertForm) (pub issued hearing filed : Date)
    (hf : f.complete = true) (h7 : withinSevenDaysOfIssue cal issued pub)
    (h5 : atLeastDaysBefore cal 5 hearing filed) :
    (toAdvertisement f pub true).compliant cal issued hearing filed :=
  ⟨hf, rfl, h7, h5⟩

/-! ## Para 3: interveners -/

/-- Paras 3.1–3.2: the content of a notice of intention to intervene or an
application for permission. -/
structure InterventionPaper where
  /-- 3.1(a) the intervener's name and address. -/
  nameAddress : Bool
  /-- 3.1(b), 3.2(a) the relationship to the missing person (for 3.2, or
  other interest). -/
  relationshipOrInterest : Bool
  /-- 3.1(c), 3.2(b) the reasons. -/
  reasons : Bool
  /-- 3.1(d), 3.2(c) particulars of any determination or order sought under
  s 11(4)(b) or (c). -/
  particulars : Bool
  /-- 3.1 filed and served on the claimant; 3.2 served on the claimant. -/
  servedOnClaimant : Bool
  deriving DecidableEq, Repr

/-- Paras 3.1–3.2: the paper is complete for the kind of intervener. The
Attorney General need not state a relationship (3.1(b)); 3.2 does not ask
an applicant for permission for their name and address. -/
def InterventionPaper.complete (k : IntervenerKind) (p : InterventionPaper) : Bool :=
  match requiredStep k with
  | .notifyIntention =>
      p.nameAddress && (k == .attorneyGeneral || p.relationshipOrInterest) && p.reasons &&
        p.particulars && p.servedOnClaimant
  | .applyForPermission => p.relationshipOrInterest && p.reasons && p.particulars && p.servedOnClaimant

/-- The Attorney General's notice is complete without a relationship. -/
theorem attorneyGeneral_no_relationship :
    InterventionPaper.complete .attorneyGeneral ⟨true, false, true, true, true⟩ = true := rfl

/-- A sibling's notice must state the relationship. -/
theorem sibling_needs_relationship :
    InterventionPaper.complete .entitledUnderS11 ⟨true, false, true, true, true⟩ = false := rfl

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- Para 1.4(a): a claim issued on Monday 4 January 2027 is listed for
directions after Monday 1 February 2027 and, where practicable, on or
before Monday 1 March 2027. Where notice is served on Monday 11 January,
the last day to give notice of intention to intervene is Monday
1 February. -/
example : listingOk .within (ymd 2027 1 4) (ymd 2027 1 11) (ymd 2027 2 2) true := by decide
example : ¬ listingOk .within (ymd 2027 1 4) (ymd 2027 1 11) (ymd 2027 2 1) true := by decide
example : ¬ listingOk .within (ymd 2027 1 4) (ymd 2027 1 11) (ymd 2027 3 2) true := by decide
example : ymd 2027 1 11 + interventionPeriod .within = ymd 2027 2 1 := by decide

/-- Para 1.4(b): where the claim form is served in Scotland on Monday
11 January 2027, the period under r 57.19(7) is 28 days and ends on Monday 8 February; the hearing must
be after Monday 15 February and, where practicable, no later than Monday
15 March 2027. -/
example : ymd 2027 1 11 + interventionPeriod .underR632 = ymd 2027 2 8 := by decide
example : listingOk .underR632 (ymd 2027 1 4) (ymd 2027 1 11) (ymd 2027 2 16) true ∧
    ¬ listingOk .underR632 (ymd 2027 1 4) (ymd 2027 1 11) (ymd 2027 2 15) true ∧
    listingOk .underR632 (ymd 2027 1 4) (ymd 2027 1 11) (ymd 2027 3 15) true := by decide

/-- The weekdays named above. -/
example : (ymd 2027 1 4).weekday = .monday ∧ (ymd 2027 1 11).weekday = .monday ∧
    (ymd 2027 2 1).weekday = .monday ∧ (ymd 2027 3 1).weekday = .monday ∧
    (ymd 2027 2 8).weekday = .monday ∧ (ymd 2027 2 15).weekday = .monday ∧
    (ymd 2027 3 15).weekday = .monday := by decide

end PD57B
end CPR
