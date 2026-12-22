import CPR.Part56.Main

/-!
# Practice Direction 56: Landlord and tenant claims and miscellaneous provisions about land

Supplements CPR Part 56 (Sections I and II, rr 56.1–56.4).

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part56/pd_part56>,
page "Updated: Friday, 1 October 2021", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para       | Subject                                                     | Status |
|------------|-------------------------------------------------------------|--------|
| 1.1        | Definitions of the 1927, 1954, 1985 and 1987 Acts           | structural |
| 2.1–2.1A   | Part 8 or Part 7 procedure                                  | formalised (linked to r 56.3) |
| 2.2–2.6    | County Court or High Court                                  | formalised |
| 3.1        | Unopposed and opposed claims; grounds of opposition         | formalised (linked to r 56.3(2)) |
| 3.2        | Precedence where several 1954 Act applications are made     | formalised |
| 3.3–3.9    | Defendant and claim form contents                           | formalised |
| 3.10–3.13  | Acknowledgment of service and defence                       | formalised |
| 3.14–3.16  | Evidence; preliminary issue                                 | formalised |
| 3.17–3.19  | Interim rent                                                | formalised |
| 3.20–3.32  | Pubs Code tenants                                           | formalised |
| 4.1–4.2    | Other claims under Part II of the 1954 Act                  | structural |
| 5.1–5.9    | Compensation for improvements under the 1927 Act            | formalised |
| 6.1        | Transfer to leasehold valuation tribunal (1985 Act)         | omitted (printed "Omitted") |
| 7.1        | Enforcing obligations under Part I of the 1987 Act          | formalised |
| 8.1–8.6    | Acquisition orders under s 28 of the 1987 Act               | formalised |
| 9.1–9.6    | Orders varying leases under the 1987 Act (Wales only)       | formalised |
| 10.1–10.2  | Service under the 1987 Act                                  | structural |
| 11.1–11.3  | Access to Neighbouring Land Act 1992                        | formalised |
| 12.1–12.3  | Chancel Repairs Act 1932                                    | formalised |
| 13.1–13.5  | Leasehold Reform Act 1967                                   | formalised |
| 14.1–14.6  | Leasehold Reform, Housing and Urban Development Act 1993    | formalised |
| 15.1–16.1  | Transfers to tribunals under the 2002 Act                   | formalised |

Counts: 18 formalised, 0 partial, 3 structural, 1 omitted.

## Source check

The rules cited (rr 7.7, 56.3, Parts 6, 7, 8, 20, 23 and 55) exist and say
what the practice direction attributes to them, on legislation.gov.uk to
14 December 2026. Points in the text:

* [QA pd56-para3-7] Para 3.7 deals with a claim by the landlord. Para
  3.7(3)(a) nevertheless speaks of interests in the reversion "on the
  termination of the claimant's current tenancy"; the current tenancy is the
  defendant's, as para 3.7(2) and para 3.11(4)(a) say (`LandlordClaimForm`).
* [QA pd56-para3-10] Para 3.10(1) letters its two sub-paragraphs "(a)" and
  "(a)".
* [QA pd56-para3-20] Para 3.20(9) opens its defined term with a single
  quotation mark and closes it with a double one ("‘tied pub tenant”"),
  and para 3.20(6) has a stray comma ("‘Pubs Code’, means").
* [QA pd56-para4-1] Para 4.1 reads "The mesne landlord to whose consent a
  claim for the determination of any question arising under paragraph 4(3)
  of Schedule 6 to the 1954 Act shall be made a defendant to the claim".
  The relative clause has no verb; a word such as "relates" is missing after
  "1954 Act".
* [QA pd56-para13-2] Para 13.2(4) defines "the appropriate court for the
  purposes of paragraph (a)". Para 13.2 has no paragraph (a); the
  appropriate court is the one named in sub-paragraph (1), as para 14.5(4)
  says for the same provision.
* [QA pd56-para13-4] Para 13.4(1) reads "his right under paragraph 3(4) of
  Schedule 2 take part in the hearing", without "to".
* [QA pd56-county-court] Paras 13.2(4) and 14.5(4) name "the county court
  for the district in which the property is situated", "any other county
  court" and "the county court in whose district the property is situated",
  and paras 2.2(1) and 2.3 say "the county court". Since 22 April 2014
  there has been a single County Court, without districts; para 2.2(2)
  speaks of the County Court hearing centre serving the address where the
  land is situated (`paymentCourt`).
* [QA pd56-para13-2-2-14-5] Paras 13.2(1) and 14.5(1) require "an
  application notice containing or accompanied by evidence". Paras 13.2(2)
  and 14.5(2) then speak of "the filing of the witness statement" and of the
  persons "whose name and address are given in the witness statement"; no
  witness statement has been mentioned, and the evidence may be in the
  application notice. Para 14.5(1)(e) says "so far as they are known to the
  tenant", although para 14.5 applies to "a person" who pays money into
  court (`PaymentIn`).
* [QA pd56-slips] The note after para 2.6 names the "Small Business
  Enterprise and Employment Act 2015", without the comma that the short
  title has and para 3.20(9) prints. Para 5.6 reads "Evidence need not be
  filed – with the claim form or acknowledgment of service", with a dash
  that belongs to nothing.

Para 2.6 and para 13.5 refer to a Property, Trusts and Probate List of the
Business and Property Division, the Division created on 1 October 2026
(Part 57A).
-/

namespace CPR
namespace PD56

open Date Part02 Calendar

/-! ## Para 2: starting the claim -/

/-- Paras 2.1–2.1A: the procedure for a landlord and tenant claim: Part 7
for an opposed claim for a new tenancy and for a claim to terminate under
s 29(2) of the 1954 Act, otherwise Part 8. `none` stands for a landlord and
tenant claim that is not a 1954 Act claim under r 56.3. -/
def procedure : Option Part56.Claim1954 → Part56.Procedure
  | some (.newTenancy true) => .part7
  | some .termination => .part7
  | _ => .part8

/-- Paras 2.1–2.1A agree with r 56.3(3)–(4) (`Part56.procedure`) for every
1954 Act claim. -/
theorem procedure_matches_r56_3 (c : Part56.Claim1954) :
    procedure (some c) = Part56.procedure c.kind := by
  cases c with
  | newTenancy o => cases o <;> rfl
  | termination => rfl

/-- Para 2.4: the circumstances which may justify the High Court. Para 2.5:
value alone does not normally do so. -/
structure HighCourtCircumstances where
  complicatedFacts : Bool
  importantLaw : Bool
  highValue : Bool
  deriving DecidableEq, Repr

def HighCourtCircumstances.listed (c : HighCourtCircumstances) : Bool :=
  c.complicatedFacts || c.importantLaw

theorem value_alone_not_listed : (HighCourtCircumstances.mk false false true).listed = false := rfl

/-! ## Para 3: claims for a new tenancy or termination under the 1954 Act -/

/-- Para 3.1(1)–(2): unopposed and opposed claims, as r 56.3(2). -/
theorem para3_1_matches_r56_3 :
    (Part56.Claim1954.newTenancy false).kind = .unopposed ∧
      (Part56.Claim1954.newTenancy true).kind = .opposed ∧
      Part56.Claim1954.termination.kind = .opposed := ⟨rfl, rfl, rfl⟩

/-- Para 3.2: who made an application to the court under s 24(1) or
s 29(2). -/
inductive Applicant
  | landlord
  | tenant
  deriving DecidableEq, Repr

/-- An application under s 24(1) (new tenancy) or s 29(2) (termination). -/
structure Application where
  applicant : Applicant
  /-- The application is under s 29(2). -/
  s29_2 : Bool
  served : Date
  deriving DecidableEq, Repr

/-- Para 3.2(2)–(3): of two applications about the same tenancy served on
the same day, which one is stayed: the landlord's where both are under
s 24(1), the tenant's where one is under s 24(1) and the other under
s 29(2). The result is `none` where the paragraph stays neither
application. -/
def stayed (a b : Application) : Option Applicant :=
  if a.served ≠ b.served then none
  else if !a.s29_2 && !b.s29_2 then some .landlord
  else if a.s29_2 != b.s29_2 then some .tenant
  else none

/-- Para 3.2(3): a landlord's s 29(2) application served the same day as a
tenant's s 24(1) application goes ahead; the tenant's is stayed. -/
example (d : Date) : stayed ⟨.tenant, false, d⟩ ⟨.landlord, true, d⟩ = some .tenant := by
  simp [stayed]

/-- Para 3.2(1): once a s 24(1) application has been served on a defendant,
that defendant may serve another application about the same tenancy only
with permission. -/
def needsPermission (servedWithS24 : Bool) : Bool := servedWithS24

/-- Para 3.2(4): service of a s 29(2) application on a defendant who has
already made a s 24(1) application counts as a r 7.7 notice requiring
service or discontinuance of it within 14 days after service of the s 29(2)
application. -/
abbrev s24ApplicationDealtWith (cal : Calendar) (s29Served actedOn : Date) : Prop :=
  withinDaysAfter cal 14 s29Served actedOn

/-- Para 3.3: in a tenant's claim, the landlord under s 44 of the 1954 Act is
a defendant. -/
def landlordIsDefendant (claimantIsTenant s44LandlordJoined : Bool) : Bool :=
  !claimantIsTenant || s44LandlordJoined

/-- Para 3.4: contents of every claim form. -/
structure CommonClaimForm where
  /-- (1) the property. -/
  property : Bool
  /-- (2) the current tenancy, rent, and date and method of termination. -/
  tenancy : Bool
  /-- (3) every notice or request under s 25 or s 26. -/
  notices : Bool
  /-- (4) the expiry of the s 29A(2) period or any agreed extension under
  s 29B. -/
  expiry : Bool
  deriving DecidableEq, Repr

def CommonClaimForm.complete (c : CommonClaimForm) : Bool :=
  c.property && c.tenancy && c.notices && c.expiry

/-- Para 3.5: further contents of a tenant's claim form. -/
structure TenantClaimForm where
  common : CommonClaimForm
  /-- (1) the business. -/
  business : Bool
  /-- (2)–(3) reliance on s 23(1A), 41, 42 or 31A. -/
  sectionsReliedOn : Bool
  /-- (4) parts occupied by neither the claimant nor its employees. -/
  occupation : Bool
  /-- (5) proposed terms. -/
  terms : Bool
  /-- (6) reversioners within 15 years, or else freeholders. -/
  reversioners : Bool
  deriving DecidableEq, Repr

def TenantClaimForm.complete (c : TenantClaimForm) : Bool :=
  c.common.complete && c.business && c.sectionsReliedOn && c.occupation && c.terms && c.reversioners

/-- Para 3.7: further contents of a landlord's claim form for a new tenancy. -/
structure LandlordClaimForm where
  common : CommonClaimForm
  /-- (1) proposed terms. -/
  terms : Bool
  /-- (2) whether s 32(2) applies and whether the whole property is required. -/
  s32_2 : Bool
  /-- (3) reversioners within 15 years, or else freeholders.

  [QA pd56-para3-7] (3)(a) speaks of the termination of "the claimant's
  current tenancy"; the claimant is the landlord and the current tenancy is
  the defendant's. The model reads "defendant's". -/
  reversioners : Bool
  deriving DecidableEq, Repr

def LandlordClaimForm.complete (c : LandlordClaimForm) : Bool :=
  c.common.complete && c.terms && c.s32_2 && c.reversioners

/-- Para 3.9: further contents of a landlord's claim form under s 29(2). -/
structure TerminationClaimForm where
  common : CommonClaimForm
  /-- (1)–(2) grounds of opposition with full details. -/
  grounds : Bool
  /-- (3) the terms proposed if the claim fails. -/
  fallbackTerms : Bool
  deriving DecidableEq, Repr

def TerminationClaimForm.complete (c : TerminationClaimForm) : Bool :=
  c.common.complete && c.grounds && c.fallbackTerms

/-- Paras 3.10–3.13: the form of the acknowledgment of service: N210 in an
unopposed claim (Part 8), N9 in an opposed claim (Part 7). -/
inductive AoSForm
  | n210
  | n9
  deriving DecidableEq, Repr

def aosForm : Part56.Kind → AoSForm
  | .unopposed => .n210
  | .opposed => .n9

/-- The form follows the procedure of r 56.3: N210 exactly when Part 8 is
used. -/
theorem aosForm_matches_procedure (k : Part56.Kind) :
    (aosForm k = .n210) ↔ (Part56.procedure k = .part8) := by
  cases k <;> simp [aosForm, Part56.procedure]

/-- Paras 3.12(2) and 3.13(2): in an opposed claim, what the defendant's
defence states. -/
structure OpposedDefence where
  claimantIsTenant : Bool
  /-- 3.12(2)(a)–(b): grounds of opposition with full details. -/
  grounds : Bool
  /-- 3.12(2)(c): objections to the proposed terms and counter-proposals. -/
  terms : Bool
  /-- 3.12(2)(d)–(f): superior interests, persons affected, s 32(2). -/
  otherInterests : Bool
  /-- 3.13(2)(a)–(b): reliance on ss 23(1A), 41, 42 or 31A. -/
  sectionsReliedOn : Bool
  /-- 3.13(2)(c): terms proposed if the termination claim fails. -/
  fallbackTerms : Bool
  deriving DecidableEq, Repr

def OpposedDefence.complete (d : OpposedDefence) : Bool :=
  if d.claimantIsTenant then d.grounds && d.terms && d.otherInterests
  else d.sectionsReliedOn && d.fallbackTerms

/-- Paras 3.14–3.16: evidence and the preliminary issue. -/
structure EvidenceDirections where
  kind : Part56.Kind
  /-- 3.15: the landlord files first. -/
  landlordFirst : Bool
  /-- 3.16: grounds of opposition tried as a preliminary issue. -/
  preliminaryIssue : Bool
  /-- 3.16: it is unreasonable in the circumstances to do so. -/
  unreasonable : Bool
  deriving DecidableEq, Repr

/-- Para 3.14: no evidence in an unopposed claim until the court directs.
Paras 3.15–3.16: in an opposed claim the landlord files first, and the
grounds of opposition are tried first unless that is unreasonable. -/
def EvidenceDirections.complies (e : EvidenceDirections) : Bool :=
  match e.kind with
  | .unopposed => true
  | .opposed => e.landlordFirst && (e.unreasonable || e.preliminaryIssue)

/-- Paras 3.17–3.19: how a claim for interim rent under s 24A is made. -/
inductive InterimRentRoute
  /-- 3.17: in the existing proceedings, by claim form, acknowledgment or
  defence, or Part 23 application. -/
  | inExistingProceedings
  /-- 3.19: where there are no proceedings (or they are disposed of), by a
  Part 8 claim. -/
  | part8Claim
  deriving DecidableEq, Repr

def interimRentRoute (proceedingsPending : Bool) : InterimRentRoute :=
  if proceedingsPending then .inExistingProceedings else .part8Claim

/-! ### Paras 3.20–3.32: Pubs Code tenants -/

/-- Paras 3.22–3.24: what a claim form states where the tenant is a Pubs
Code tenant. -/
structure PubsCodeClaimForm where
  /-- 3.22: that the tenant is a Pubs Code tenant. -/
  statesPubsCodeTenant : Bool
  /-- 3.23(1)–(2): whether an MRO notice was given or a rent proposal
  requested. -/
  statesMROAndRentProposal : Bool
  /-- 3.24: proposed terms (optional where an MRO notice or rent proposal
  request was made). -/
  terms : Bool
  mroOrRentProposal : Bool
  deriving DecidableEq, Repr

def PubsCodeClaimForm.complete (c : PubsCodeClaimForm) : Bool :=
  c.statesPubsCodeTenant && c.statesMROAndRentProposal && (c.mroOrRentProposal || c.terms)

/-- Paras 3.26, 3.28, 3.30: the points at which the court must consider a
stay pending the end of the MRO procedure (where an MRO notice was given). -/
inductive StayPoint
  /-- 3.26: an unopposed claim, after the acknowledgment is filed. -/
  | afterAcknowledgment
  /-- 3.28: after the court dismisses the grounds of opposition. -/
  | afterGroundsDismissed
  /-- 3.30: the determination of interim rent. -/
  | interimRent
  deriving DecidableEq, Repr

/-- Paras 3.27, 3.29, 3.31: after a stay, the claimant notifies the court
within 28 days following the end of the MRO procedure (the day under
reg 39(4) of the Pubs Code), filing a consent order or proposed directions
at the same time. -/
abbrev notificationInTime (cal : Calendar) (endOfMRO notified : Date) : Prop :=
  withinDaysAfter cal 28 endOfMRO notified

/-! ## Para 5: compensation for improvements under the 1927 Act -/

/-- Para 5.2: contents of the claim form. -/
structure ImprovementsClaimForm where
  /-- (1)–(3) the claim, the property, the business. -/
  basics : Bool
  /-- (4) the lease: parties, duration, rent, assignments. -/
  lease : Bool
  /-- (5)–(6) termination, and the date of leaving. -/
  termination : Bool
  /-- (7) the improvement. -/
  improvement : Bool
  /-- (8) the amount, if compensation is claimed. -/
  compensationClaimed : Bool
  amount : Bool
  deriving DecidableEq, Repr

def ImprovementsClaimForm.complete (c : ImprovementsClaimForm) : Bool :=
  c.basics && c.lease && c.termination && c.improvement && (!c.compensationClaimed || c.amount)

/-- Paras 5.5 and 5.9: copies are passed from each landlord to its own
landlord until they reach the freeholder. Given the chain of landlords from
the immediate landlord upwards, the function returns the number served,
which is every landlord up to and including the first freeholder. -/
def servedChain (chainIsFreeholder : List Bool) : Nat :=
  match chainIsFreeholder.findIdx? id with
  | some i => i + 1
  | none => chainIsFreeholder.length

example : servedChain [false, false, true, false] = 3 := rfl

/-- Para 5.6: no evidence need be filed with the claim form or
acknowledgment. Para 5.7: certification under s 3 of the 1927 Act is by
order.

[QA pd56-slips] Para 5.6 is printed "Evidence need not be filed – with the
claim form or acknowledgment of service". -/
inductive CertificationForm
  | order
  deriving DecidableEq, Repr

/-- Para 5.8: a claim under s 1(1) or s 8(1) of the 1927 Act (not court
proceedings): in writing, signed, with the listed details. -/
structure Section1Claim where
  inWriting : Bool
  signedByClaimantSolicitorOrAgent : Bool
  /-- (1)–(6): names, property, business, nature, improvement, amount. -/
  details : Bool
  deriving DecidableEq, Repr

def Section1Claim.complete (c : Section1Claim) : Bool :=
  c.inWriting && c.signedByClaimantSolicitorOrAgent && c.details

/-! ## Paras 7–9: the 1987 Act -/

/-- Para 7.1: a claim for an order under s 19(1) is accompanied by the
s 19(2)(a) notice. -/
def enforcementClaimProper (noticeAttached : Bool) : Bool := noticeAttached

/-- Paras 8.2–8.4: an acquisition order claim. -/
structure AcquisitionClaim where
  /-- 8.2(1)–(5): property (s 25), requisite majority, names, nominated
  person and affected persons, grounds. -/
  claimForm : Bool
  /-- 8.3: the s 27 notice accompanies the claim form. -/
  s27NoticeAttached : Bool
  /-- 8.3: the court dispensed with the s 27 notice under s 27(3). -/
  noticeDispensed : Bool
  /-- 8.4: the landlord (and the nominated person, if not a claimant) are
  defendants. -/
  defendants : Bool
  /-- 8.5: served on the persons named under 8.2(4)(b) with notice that
  they may apply to be joined. -/
  served : Bool
  deriving DecidableEq, Repr

def AcquisitionClaim.complies (c : AcquisitionClaim) : Bool :=
  c.claimForm && (c.s27NoticeAttached || c.noticeDispensed) && c.defendants && c.served

/-- Paras 9.1–9.6 apply only to proceedings in Wales (note after para 9.6).
Para 9.6(3): Part 20 does not apply to a defendant's application to vary
other leases under s 36. -/
def para9Applies (inWales : Bool) : Bool := inWales

/-! ## Section II: miscellaneous provisions about land -/

/-- Para 11.2: contents of an Access to Neighbouring Land Act 1992 claim
form. -/
structure AccessClaimForm where
  /-- (1) dominant and servient land, and whether residential. -/
  land : Bool
  /-- (2) the work. -/
  work : Bool
  /-- (3) why entry is needed, with plans. -/
  reasons : Bool
  /-- (4) who will do the work. -/
  workers : Bool
  /-- (5) the proposed date. -/
  date : Bool
  /-- (6) insurance provision. -/
  insurance : Bool
  deriving DecidableEq, Repr

def AccessClaimForm.complete (c : AccessClaimForm) : Bool :=
  c.land && c.work && c.reasons && c.workers && c.date && c.insurance

/-- Para 11.3: the owner and the occupier of the servient land are
defendants. -/
def accessDefendantsProper (ownerJoined occupierJoined : Bool) : Bool := ownerJoined && occupierJoined

/-- Para 12.2: a notice to repair under s 2 of the Chancel Repairs Act 1932. -/
structure ChancelNotice where
  /-- (1)(a)–(d): the authority, the chancel, the repairs, and the grounds of
  liability. -/
  statements : Bool
  /-- (2): calls on the person to repair. -/
  callsToRepair : Bool
  /-- 12.3: served under Part 6. -/
  servedUnderPart6 : Bool
  deriving DecidableEq, Repr

def ChancelNotice.complies (n : ChancelNotice) : Bool :=
  n.statements && n.callsToRepair && n.servedUnderPart6

/-- Paras 13.2(4) and 14.5(4): the court into which money is paid under the
1967 and 1993 Acts.

[QA pd56-county-court] The paragraphs name the county court "for the
district in which the property is situated" or "in whose district the
property is situated". The model reads these as the County Court hearing
centre serving the address of the property, the centre r 56.2(1)(c) uses.
Para 13.2(4) also allows "any other county court as specified in the notice"
under s 13(3) of the 1967 Act, and para 14.5(4)(a) allows the court that
made a vesting order.

[QA pd56-para13-2] Para 13.2(4) speaks of "the purposes of paragraph (a)";
the model reads sub-paragraph (1). -/
def paymentCourt {α : Type} (servingAddress : α) (specifiedOrVestingCourt : Option α) : α :=
  specifiedOrVestingCourt.getD servingAddress

/-- The default is the centre to which r 56.2(1)(c) sends a landlord and
tenant claim (`Part56.countyCourtCentres`). -/
theorem paymentCourt_default {α : Type} [DecidableEq α] (madeAt s : α) :
    paymentCourt s none = (Part56.countyCourtCentres madeAt s).2 :=
  (Part56.ends_up_at_local_centre madeAt s).symm

/-- Paras 13.2 and 14.5: an application to pay money into court.

[QA pd56-para13-2-2-14-5] Sub-paragraph (2) of each paragraph calls the
evidence of sub-paragraph (1) "the witness statement". The model treats the
evidence, in whatever form, as one set of statements. -/
structure PaymentIn where
  /-- (1)(a)–(e): reasons, property or interest, vesting order (1993 Act),
  landlord, persons interested. -/
  statements : Bool
  /-- Filed in the appropriate court. -/
  rightCourt : Bool
  /-- (3): a later payment by the landlord is to the same account. -/
  sameAccount : Bool
  deriving DecidableEq, Repr

def PaymentIn.complies (p : PaymentIn) : Bool := p.statements && p.rightCourt && p.sameAccount

/-- Para 13.4: the defendant's steps in a claim under s 17 or s 18 of the
1967 Act. -/
structure LRA1967Defendant where
  claimFormServed : Date
  /-- (1): notice to every sub-tenant in occupation, immediately after
  service.

  [QA pd56-para13-4] The paragraph reads "his right under paragraph 3(4) of
  Schedule 2 take part", without "to". -/
  subTenantsNotified : Bool
  /-- (2): the defence, with the grounds of opposition and every
  sub-tenancy. -/
  defenceFiled : Option Date
  deriving DecidableEq, Repr

/-- Para 13.4(2): the defence is filed within 14 days after service of the
claim form. -/
abbrev LRA1967Defendant.complies (cal : Calendar) (d : LRA1967Defendant) : Prop :=
  d.subTenantsNotified = true ∧
    ∃ f, d.defenceFiled = some f ∧ withinDaysAfter cal 14 d.claimFormServed f

/-- Para 14.4(3): a person served under para 14.4(1) who gives written
notice of a wish to be added must be joined as a defendant. -/
def mustJoin (servedUnder14_4_1 gaveNotice : Bool) : Bool := servedUnder14_4_1 && gaveNotice

/-- Paras 15.1 and 16.1: the tribunal to which a question is transferred
under the Commonhold and Leasehold Reform Act 2002: a leasehold valuation
tribunal in Wales (Sch 12 para 3), the First-tier Tribunal in England
(s 176A). -/
inductive Tribunal
  | leaseholdValuationTribunal
  | firstTierTribunal
  deriving DecidableEq, Repr

def transferTribunal (inWales : Bool) : Tribunal :=
  if inWales then .leaseholdValuationTribunal else .firstTierTribunal

/-- Paras 15.1 and 16.1: what the court sends on a transfer. -/
structure TransferPack where
  noticeToParties : Bool
  order : Bool
  documents : Bool
  records : Bool
  deriving DecidableEq, Repr

def TransferPack.complete (t : TransferPack) : Bool :=
  t.noticeToParties && t.order && t.documents && t.records

/-! ## Dated examples -/

private abbrev ew := Calendar.englandWales
private abbrev ymd := Date.ofYMD

/-- Para 3.2(4): a s 29(2) application served on Monday 4 January 2027
requires the s 24(1) application to be served or discontinued by Monday
18 January 2027. -/
example : s24ApplicationDealtWith ew (ymd 2027 1 4) (ymd 2027 1 18) := by decide
example : ¬ s24ApplicationDealtWith ew (ymd 2027 1 4) (ymd 2027 1 19) := by decide

/-- Para 3.27: where the MRO procedure ends on Tuesday 30 November 2027, the
claimant notifies the court by Tuesday 28 December 2027. r 2.8(4) applies
only to periods of 5 days or less, so the Christmas bank holidays count.
28 December 2027 is itself a substitute bank holiday, so a filing at the
court office due that day may be made on the next day the office is open
(r 2.8(5)). -/
example : notificationInTime ew (ymd 2027 11 30) (ymd 2027 12 28) := by decide
example : ¬ notificationInTime ew (ymd 2027 11 30) (ymd 2027 12 29) := by decide

/-- Para 13.4(2): where the claim form is served on Monday 1 March 2027, the
defence must be filed by Monday 15 March 2027. -/
example : withinDaysAfter ew 14 (ymd 2027 3 1) (ymd 2027 3 15) := by decide

end PD56
end CPR
