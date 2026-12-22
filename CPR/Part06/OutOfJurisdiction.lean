import CPR.Part15.Defence

/-!
# CPR Part 6: Service of Documents — Sections IV and V (rr 6.30–6.52)

Section IV: service of the claim form and other documents out of the
jurisdiction. Section V: service in England and Wales of documents from
foreign courts or tribunals. (The current Part 6 has no Section VI.)
Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/6> (current to
14 December 2026), whose text is modelled, compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part06>, page
"Updated: Thursday, 6 April 2023". The status table for the whole of Part 6, and
the Part's "Source check" section, are in `CPR/Part06/ClaimForm.lean`.

| Rule | Subject | Status |
|---|---|---|
| 6.30 | Scope of Section IV | structural |
| 6.31 | Interpretation | structural: (a)–(c), (f), (k) are definitions; (d), (e), (g)–(j) omitted by S.I. 2019/521 |
| 6.32 | No permission needed: Scotland and Northern Ireland | formalised (`noPermission632`) |
| 6.33 | No permission needed: out of the UK | formalised (`noPermission633`); (1), (2)(b)(i), (iv), (v) and (2A) omitted by S.I. 2019/521 |
| 6.34 | Notice of grounds | formalised (`mayServeNow634`) |
| 6.35 | Response periods where no permission needed | formalised: (2) here (`period635`); (5) refers to PD 6B, whose periods `PD06B.period` in `CPR/PD/PD06B.lean` computes; (3)–(4) omitted by S.I. 2019/521 |
| 6.36 | Permission needed | formalised (`permissionRequired`, `mayServeOut`) |
| 6.37 | Application for permission | formalised (`PermissionApplication.courtMayGrant`, `PermissionOrder`); the (5)(a) periods are in PD 6B |
| 6.38 | Other documents | formalised (`otherDocNoPermission`, `r638Applies`) |
| 6.39 | Application notices on non-parties | structural |
| 6.40 | Methods of service out of the jurisdiction | formalised (`methodPermitted`) |
| 6.41 | Service in accordance with the Service Regulation | revoked: omitted (31.12.2020) by S.I. 2019/521 reg 4(19) |
| 6.42 | Foreign governments, judicial and consular authorities | formalised (in `methodPermitted`) |
| 6.43 | Procedure for r 6.42 service | formalised (filing contents; certificate as evidence) |
| 6.44 | Service on a State | formalised |
| 6.45 | Translation | formalised (`translationRequired`, statement contents) |
| 6.46 | Undertaking as to expenses | formalised |
| 6.47 | Proof of service before judgment | formalised |
| 6.48 | Scope of Section V | structural |
| 6.49 | Interpretation | structural |
| 6.50 | Request for service | formalised (`seniorMasterWillServe`) |
| 6.51 | Method of service | structural (the Senior Master decides) |
| 6.52 | After service | formalised (contents of process server's return and certificate) |

Practice Direction 6B (the para 3.1 gateways, the response-period table for
r 6.33 and r 6.37(5)) is modelled in `CPR/PD/PD06B.lean`. In this file the
PD facts are `Bool` fields.
-/

namespace CPR
namespace Part06

open Date Calendar Part02

/-! ## rr 6.30–6.31 (structural)

r 6.31(c) on legislation.gov.uk: "‘Civil Procedure Convention’ means any
Convention (including the Hague Convention) entered into by the United
Kingdom regarding service out of the jurisdiction". justice.gov.uk prints
the same words. The definition is not modelled: whether a Convention or
Treaty provides for service is a fact
(`Country.conventionProvidesService`). -/

/-- Where the defendant (or other party) is to be served. "Jurisdiction"
means England and Wales (r 2.3(1), r 6.30). -/
inductive Location
  | englandAndWales
  | scotland
  | northernIreland
  | outsideUK
  deriving DecidableEq, Repr

/-- Is the location out of the jurisdiction? -/
def Location.outOfJurisdiction : Location → Bool
  | .englandAndWales => false
  | _ => true

/-- Scotland or Northern Ireland. -/
def Location.scotlandOrNI : Location → Bool
  | .scotland | .northernIreland => true
  | _ => false

/-! ## rr 6.32–6.33: when permission is not required

Both rules require that *each* claim made against the defendant and
included in the claim form satisfies the condition, so the per-claim facts
are kept in a list and tested with `List.all`. -/

/-- Facts about one claim in the claim form. -/
structure ClaimBasis where
  /-- r 6.32(1): the court has power to determine it under the Civil
  Jurisdiction and Judgments Act 1982. -/
  power1982Act : Bool := false
  /-- r 6.32(2): power under another enactment notwithstanding that the
  defendant is not within the jurisdiction or the facts did not occur there. -/
  powerOtherEnactmentExtraterritorial : Bool := false
  /-- r 6.33(2): power under ss 15A–15E of the 1982 Act. -/
  power1982ss15A15E : Bool := false
  /-- r 6.33(2B)(a): power under the 2005 Hague Convention and the defendant
  is party to an exclusive choice of court agreement in favour of the court. -/
  hague2005Exclusive : Bool := false
  /-- r 6.33(2B)(b): a contract contains a term that the court shall have
  jurisdiction to determine the claim. -/
  contractualJurisdictionTerm : Bool := false
  /-- r 6.33(2B)(c): the claim is in respect of a contract within (2B)(b). -/
  inRespectOfSuchContract : Bool := false
  /-- r 6.33(3): power other than under the 2005 Hague Convention,
  notwithstanding that the defendant is not within the jurisdiction or the
  facts did not occur there. -/
  powerNotwithstandingForeign : Bool := false
  deriving DecidableEq, Repr

/-- Facts about the defendant and the claim form for Section IV. -/
structure ServiceOut where
  location : Location
  claims : List ClaimBasis
  /-- rr 6.32(1)(a), 6.33(2)(a): proceedings between the parties concerning
  the same claim are pending in the courts of another part of the UK. -/
  pendingElsewhereInUK : Bool := false
  /-- r 6.32(1)(b)(i): the defendant is domiciled in the UK. -/
  domiciledInUK : Bool := false
  /-- r 6.32(1)(b)(ii): the proceedings are within para 11 of Sch 4 to the
  1982 Act. -/
  sch4Para11 : Bool := false
  /-- r 6.32(1)(b)(iii): the defendant is party to an agreement conferring
  jurisdiction within para 12 of Sch 4 to the 1982 Act. -/
  sch4Para12Agreement : Bool := false
  /-- r 6.33(2)(b)(ii): the defendant is not a consumer but is a party to a
  consumer contract within s 15B(1) of the 1982 Act. -/
  nonConsumerPartyToConsumerContract : Bool := false
  /-- r 6.33(2)(b)(iii): the defendant is an employer party to a contract of
  employment within s 15C(1). -/
  employerPartyToEmploymentContract : Bool := false
  /-- r 6.36: a ground in PD 6B para 3.1 applies. -/
  pd6bGround : Bool := false
  deriving DecidableEq, Repr

/-- **r 6.32(1)**. -/
def ServiceOut.r632_1 (s : ServiceOut) : Bool :=
  s.claims.all (·.power1982Act) && !s.pendingElsewhereInUK &&
    (s.domiciledInUK || s.sch4Para11 || s.sch4Para12Agreement)

/-- **r 6.32(2)**. -/
def ServiceOut.r632_2 (s : ServiceOut) : Bool :=
  s.claims.all (·.powerOtherEnactmentExtraterritorial)

/-- **r 6.32**: the claim form may be served on a defendant in Scotland or
Northern Ireland without permission.

Modelling choice: a claim form with no claims against the defendant
(`claims = []`) vacuously satisfies "each claim"; such claim forms do not
arise in practice. -/
def noPermission632 (s : ServiceOut) : Bool :=
  s.location.scotlandOrNI && (s.r632_1 || s.r632_2)

/-- **r 6.33(2)**. -/
def ServiceOut.r633_2 (s : ServiceOut) : Bool :=
  s.claims.all (·.power1982ss15A15E) && !s.pendingElsewhereInUK &&
    (s.nonConsumerPartyToConsumerContract || s.employerPartyToEmploymentContract)

/-- **r 6.33(2B)**: for each claim, one of (a)–(c). -/
def ServiceOut.r633_2B (s : ServiceOut) : Bool :=
  s.claims.all (fun c => c.hague2005Exclusive || c.contractualJurisdictionTerm
    || c.inRespectOfSuchContract)

/-- **r 6.33(3)**. -/
def ServiceOut.r633_3 (s : ServiceOut) : Bool :=
  s.claims.all (·.powerNotwithstandingForeign)

/-- **r 6.33**: the claim form may be served on a defendant out of the UK
without permission. -/
def noPermission633 (s : ServiceOut) : Bool :=
  s.location == .outsideUK && (s.r633_2 || s.r633_2B || s.r633_3)

/-- **r 6.36**: permission is required to serve out of the jurisdiction in
any proceedings to which neither r 6.32 nor r 6.33 applies. -/
def permissionRequired (s : ServiceOut) : Bool :=
  s.location.outOfJurisdiction && !noPermission632 s && !noPermission633 s

/-- Whether the claimant may serve the claim form out of the jurisdiction:
without permission under rr 6.32–6.33, or with permission granted under
r 6.36 (which requires a PD 6B para 3.1 ground). -/
def mayServeOut (s : ServiceOut) (permissionGranted : Bool) : Bool :=
  s.location.outOfJurisdiction &&
    (noPermission632 s || noPermission633 s || (permissionGranted && s.pd6bGround))

/-- A defendant in Scotland who is domiciled in the UK, where every claim is
within the 1982 Act and nothing is pending elsewhere in the UK. -/
def scotsDefendant : ServiceOut :=
  { location := .scotland, claims := [{ power1982Act := true }], domiciledInUK := true }

/-- **r 6.32(1)**: no permission is needed to serve the Scottish defendant. -/
example : noPermission632 scotsDefendant = true := rfl
example : permissionRequired scotsDefendant = false := rfl

/-- **r 6.32(1)**, generally: a defendant in Scotland or Northern Ireland,
domiciled in the UK, where every claim is within the 1982 Act and nothing
is pending in another part of the UK, may be served without permission. -/
theorem scotland_ni_no_permission (s : ServiceOut) (hl : s.location.scotlandOrNI = true)
    (hc : s.claims.all (·.power1982Act) = true) (hp : s.pendingElsewhereInUK = false)
    (hd : s.domiciledInUK = true) :
    noPermission632 s = true ∧ permissionRequired s = false := by
  simp [noPermission632, permissionRequired, ServiceOut.r632_1, hl, hc, hp, hd]

/-- r 6.32(1)(a): concurrent proceedings in another part of the UK take the
case out of r 6.32(1) (though r 6.32(2) may still apply). -/
theorem pending_defeats_632_1 (s : ServiceOut) (hp : s.pendingElsewhereInUK = true) :
    s.r632_1 = false := by
  simp [ServiceOut.r632_1, hp]

/-- r 6.32 is confined to Scotland and Northern Ireland; r 6.33 to places
out of the UK, so they never both apply. -/
theorem not_both_632_633 (s : ServiceOut) :
    ¬ (noPermission632 s = true ∧ noPermission633 s = true) := by
  cases h : s.location <;>
    simp [noPermission632, noPermission633, Location.scotlandOrNI, h]

/-- **r 6.33(2B)(b)**: where every claim is covered by a contractual
jurisdiction clause in favour of the court, a defendant out of the UK may
be served without permission. -/
theorem jurisdiction_clause_no_permission (s : ServiceOut) (hl : s.location = .outsideUK)
    (hc : ∀ c ∈ s.claims, c.contractualJurisdictionTerm = true) :
    noPermission633 s = true ∧ permissionRequired s = false := by
  have h2B : s.r633_2B = true := by
    simp only [ServiceOut.r633_2B, List.all_eq_true]
    intro c hm; simp [hc c hm]
  simp [noPermission633, permissionRequired, hl, h2B, Location.outOfJurisdiction]

/-- **r 6.36**: where permission is required and no PD 6B para 3.1 ground
applies, the claim form cannot be served out of the jurisdiction at all. -/
theorem no_ground_no_service (s : ServiceOut) (hr : permissionRequired s = true)
    (hg : s.pd6bGround = false) (g : Bool) : mayServeOut s g = false := by
  simp only [permissionRequired, Bool.and_eq_true, Bool.not_eq_true'] at hr
  simp [mayServeOut, hr.1.2, hr.2, hg]

/-- Service in England and Wales is never "out of the jurisdiction":
Section IV permission is never required. -/
theorem ew_no_permission (s : ServiceOut) (h : s.location = .englandAndWales) :
    permissionRequired s = false := by
  simp [permissionRequired, h, Location.outOfJurisdiction]

/-! ## r 6.34: notice of grounds -/

/-- r 6.34: where the claimant relies on r 6.32 or 6.33 it must file with
the claim form, and serve with it, a notice of the grounds. If the notice
was not filed with the claim form, the claim form may be served only once the
notice is filed or with permission. -/
structure GroundsNotice where
  filedWithClaimForm : Bool
  filedLater : Bool
  courtPermits : Bool
  copyServedWithClaimForm : Bool
  deriving DecidableEq, Repr

/-- r 6.34(2): may the claim form now be served? -/
def mayServeNow634 (n : GroundsNotice) : Bool :=
  n.filedWithClaimForm || n.filedLater || n.courtPermits

/-- r 6.34(1)(b): service is compliant only if the notice is served with it. -/
def GroundsNotice.complied (n : GroundsNotice) : Bool :=
  mayServeNow634 n && n.copyServedWithClaimForm

/-! ## r 6.35: response periods where permission was not required -/

/-- The responses whose periods r 6.35 sets. -/
inductive Response
  | acknowledgment
  | admission
  | defence
  deriving DecidableEq, Repr

/-- **r 6.35(2)**: on service in Scotland or Northern Ireland under r 6.32,
the period in days after service of the particulars of claim: 21 days for an
acknowledgment or admission; 21 days for a defence, or 35 days where the
defendant files an acknowledgment of service. -/
def period635 (aosFiled : Bool) : Response → Nat
  | .acknowledgment => 21
  | .admission => 21
  | .defence => if aosFiled then 35 else 21

/-- r 6.35(2) and (5): the response period, if fixed by the rule itself.
For r 6.33 service (out of the UK) the period is in PD 6B (`none` here;
`PD06B.period` in `CPR/PD/PD06B.lean` computes it). -/
def responsePeriodServedOut (s : ServiceOut) (aosFiled : Bool) (r : Response) : Option Nat :=
  if noPermission632 s then some (period635 aosFiled r) else none

/-- r 6.35(2): the last day for a response, given the date of service of
the particulars of claim. -/
def deadline635 (particularsServed : Date) (aosFiled : Bool) (r : Response) : Date :=
  particularsServed + period635 aosFiled r

/-- r 6.35(2) read with r 2.8: filing on day `d` is in time iff it is not
before service of the particulars and not after `deadline635`. -/
theorem in_time_635_iff (cal : Calendar) (ps d : Date) (aos : Bool) (r : Response) :
    withinDaysAfter cal (period635 aos r) ps d ↔
      ps.num ≤ d.num ∧ d.num ≤ (deadline635 ps aos r).num := by
  have h : 5 < period635 aos r := by cases r <;> cases aos <;> decide
  rw [withinDaysAfter_long cal h]
  simp [deadline635]

/-- A defendant in Scotland or Northern Ireland gets 7 days more to defend
than a defendant in England and Wales (r 6.35(2)(b) against r 15.4(1)),
whether or not it acknowledges service. -/
theorem defence_seven_days_longer (aos : Bool) :
    period635 aos .defence = Part15.period aos + 7 := by
  cases aos <;> rfl

/-- ... and 7 days more to acknowledge service (r 6.35(2)(a) against the
14 days of r 10.3(1)). -/
theorem aos_seven_days_longer (cf : Date) (p : Part07.Particulars) :
    (deadline635 (Part15.particularsServed cf p) false .acknowledgment).num
      = (Part10.deadline cf p).num + 7 := by
  rw [Part15.particularsServed_eq_aosStart]
  simp [deadline635, period635, Part10.deadline]

/-- Where particulars are served in Edinburgh on Monday 3 March 2025 under
r 6.32, the acknowledgment is due by 24 March and, if one is filed, the defence by
7 April 2025. -/
example : deadline635 (Date.ofYMD 2025 3 3) true .acknowledgment = Date.ofYMD 2025 3 24 := by
  decide
example : deadline635 (Date.ofYMD 2025 3 3) true .defence = Date.ofYMD 2025 4 7 := by decide

/-! ## r 6.37: application for permission -/

/-- r 6.37(1)–(4): an application for permission under r 6.36. -/
structure PermissionApplication where
  /-- (1)(a) the PD 6B para 3.1 ground relied on is stated (and applies). -/
  groundStated : Bool
  /-- (1)(b) a statement that the claimant believes the claim has a
  reasonable prospect of success. -/
  reasonableProspectStated : Bool
  /-- (1)(c) the defendant's address, or where the defendant is or is likely
  to be found. -/
  addressStated : Bool
  /-- (2) the claim is under PD 6B para 3.1(3) (necessary or proper party). -/
  para3_1_3 : Bool
  /-- (2) grounds for believing there is a real issue which it is
  reasonable for the court to try are stated. -/
  realIssueStated : Bool
  /-- (3) the court is satisfied that England and Wales is the proper place
  to bring the claim. -/
  properPlace : Bool
  deriving DecidableEq, Repr

/-- r 6.37(4): matters the court weighs where the defendant is in Scotland
or Northern Ireland and a remedy may also be available there. (Factors,
not conditions.) -/
structure ScotlandNIFactors where
  /-- (4)(b)(i) the comparative cost and convenience of proceeding there. -/
  costAndConvenience : String
  /-- (4)(b)(ii) (where relevant) the powers and jurisdiction of the Sheriff
  court in Scotland or the County Court or courts of summary jurisdiction in
  Northern Ireland.

  [QA r6-37-4-b-ii-justice] legislation.gov.uk reads "the County Court"
  (S.I. 2014/407 r 4(a)(iii)); justice.gov.uk reads "the county courts", the
  text before 2014. The docstring follows legislation.gov.uk. -/
  localCourtPowers : String
  deriving DecidableEq, Repr

/-- r 6.37(1)–(3): when the power to grant permission exists. -/
abbrev PermissionApplication.courtMayGrant (a : PermissionApplication) : Prop :=
  a.groundStated = true ∧ a.reasonableProspectStated = true ∧ a.addressStated = true ∧
    (a.para3_1_3 = true → a.realIssueStated = true) ∧ a.properPlace = true

/-- r 6.37(3): "The court will not give permission unless satisfied that
England and Wales is the proper place in which to bring the claim." -/
theorem no_permission_unless_proper_place (a : PermissionApplication)
    (h : a.properPlace = false) : ¬ a.courtMayGrant := by
  simp [PermissionApplication.courtMayGrant, h]

/-- r 6.37(5): an order giving permission. The periods are in days and
(5)(a)(i)–(iii) come from the PD 6B table.

Source check: r 6.37(5)(b) on legislation.gov.uk reads only "it may give
directions about the method of service" (words substituted by S.I. 2022/783
r 7(5), 1.10.2022). The former limb (5)(b)(ii), permission to serve other
documents out of the jurisdiction, was removed by that substitution: under
r 6.38 (as substituted by S.I. 2022/783 r 7(6)) such documents need no
permission. justice.gov.uk prints the new words followed by the old limbs
"(i) give directions about the method of service; and (ii) give permission
for other documents in the proceedings to be served out of the
jurisdiction", a mixture of old and new text that was never the law
[QA r6-37-5-b-justice]. The model has `methodDirectionsGiven` and no field
for permission to serve other documents. -/
structure PermissionOrder where
  aosPeriod : Option Nat
  admissionPeriod : Option Nat
  defencePeriod : Option Nat
  /-- (5)(b) the court has given directions about the method of service (a
  discretion: "may"). -/
  methodDirectionsGiven : Bool
  deriving DecidableEq, Repr

/-- r 6.37(5)(a): the order specifies the response periods. (r 6.37(5)(b) is
discretionary, so directions about the method of service are not a condition
of validity.) -/
abbrev PermissionOrder.valid (o : PermissionOrder) : Prop :=
  o.aosPeriod.isSome = true ∧ o.admissionPeriod.isSome = true ∧ o.defencePeriod.isSome = true

/-- r 6.37(5): whether or not the court gives directions about the method of
service, an order stating the three response periods satisfies r 6.37(5). -/
theorem PermissionOrder.valid_without_directions (a d f : Nat) :
    PermissionOrder.valid ⟨some a, some d, some f, false⟩ := by
  simp [PermissionOrder.valid]

/-! ## r 6.38: documents other than the claim form -/

/-- How the claim form was (or would be) served. -/
inductive ClaimFormServiceBasis
  | withinJurisdiction
  | withoutPermission   -- rr 6.32, 6.33
  | withPermission      -- r 6.36
  deriving DecidableEq, Repr

/-- **r 6.38**: other documents may be served on a defendant out of the
jurisdiction without permission where the claim form was served out with
permission, or permission was or is not required to serve the claim form
(whether within or out of the jurisdiction). -/
def otherDocNoPermission : ClaimFormServiceBasis → Bool
  | .withinJurisdiction => true
  | .withoutPermission => true
  | .withPermission => true

/-- r 6.38: on each of the three bases on which a claim form is properly
served on a defendant (within the jurisdiction; out of it without permission
under rr 6.32–6.33; out of it with permission under r 6.36), permission is
not needed to serve later documents on that defendant out of the
jurisdiction. The case the rule leaves out is in `r638Applies`. -/
theorem other_docs_never_need_permission (b : ClaimFormServiceBasis) :
    otherDocNoPermission b = true := by cases b <;> rfl

/-- The two facts on which r 6.38 turns. -/
structure ClaimFormPermission where
  /-- Permission is or was required to serve the claim form on the defendant
  (r 6.38(b) is its negation). -/
  permissionRequired : Bool
  /-- r 6.38(a): the claim form has been served on the defendant out of the
  jurisdiction with permission. -/
  servedOutWithPermission : Bool
  deriving DecidableEq, Repr

/-- r 6.38: an application notice, order or other document may be served on
the defendant out of the jurisdiction without permission "where (a) the
claim form has been served on the defendant out of the jurisdiction with
permission; or (b) permission is or was not required to serve the claim
form (whether within or out of the jurisdiction)". -/
abbrev r638Applies (c : ClaimFormPermission) : Prop :=
  c.servedOutWithPermission = true ∨ c.permissionRequired = false

/-- r 6.38 does not reach a defendant for whom permission to serve the claim
form is required but on whom the claim form has not been served out of the
jurisdiction with permission (for example, permission not yet obtained, or
the claim form not yet served). -/
theorem r638_not_before_permitted_service (c : ClaimFormPermission)
    (hreq : c.permissionRequired = true) (hserved : c.servedOutWithPermission = false) :
    ¬ r638Applies c := by
  simp [r638Applies, hreq, hserved]

/-- The facts corresponding to each `ClaimFormServiceBasis`. -/
def ClaimFormServiceBasis.permission : ClaimFormServiceBasis → ClaimFormPermission
  | .withinJurisdiction => ⟨false, false⟩
  | .withoutPermission => ⟨false, false⟩
  | .withPermission => ⟨true, true⟩

/-- `otherDocNoPermission` agrees with the text of r 6.38 on each basis. -/
theorem otherDocNoPermission_iff (b : ClaimFormServiceBasis) :
    otherDocNoPermission b = true ↔ r638Applies b.permission := by
  cases b <;> simp [otherDocNoPermission, r638Applies, ClaimFormServiceBasis.permission]

/-! ## r 6.39 (structural): non-parties -/

/-- r 6.39: where an application notice is served out of the jurisdiction on
a non-party, rr 6.35 and 6.37(5)(a)(i)–(iii) do not apply, and the non-party
may apply under Part 11 as if a defendant. -/
def responsePeriodRulesApply (nonParty : Bool) : Bool := !nonParty

/-! ## rr 6.40–6.42: methods of service out of the jurisdiction -/

/-- A method of service on a party out of the jurisdiction. -/
inductive OutMethod
  /-- r 6.40(2): a Section II or III method (with r 6.23(4)). -/
  | domestic (m : Method)
  /-- r 6.42(1)(a): through the authority designated under the Hague
  Convention or another Civil Procedure Convention or Treaty. -/
  | designatedAuthority
  /-- r 6.42(1)(b)(i): through the judicial authorities of the country. -/
  | judicialAuthorities
  /-- r 6.42(1)(b)(ii), (2)(b): through a British Consular authority. -/
  | britishConsular
  /-- r 6.42(2)(a): through the government of the country. -/
  | foreignGovernment
  /-- r 6.44: on a State, through the FCDO. -/
  | throughFCDOOnState
  /-- r 6.44(7): on a State, by a method it has agreed (s 12(6) SIA 1978). -/
  | agreedWithState
  /-- r 6.40(3)(b): a method permitted by a Civil Procedure Convention or Treaty. -/
  | conventionMethod
  /-- r 6.40(3)(c): any other method permitted by local law (including
  direct service by the party or its agent, r 6.42(3)). -/
  | localLawMethod
  deriving DecidableEq, Repr

/-- Facts about the country of service outside the UK. -/
structure Country where
  /-- A Civil Procedure Convention or Treaty provides for service there. -/
  conventionProvidesService : Bool
  /-- Its law permits service through its judicial authorities. -/
  lawPermitsJudicial : Bool
  /-- Its law permits service through a British Consular authority. -/
  lawPermitsConsular : Bool
  /-- Its law permits service through its government, and it is willing. -/
  governmentWillingAndPermitted : Bool
  /-- A Convention or Treaty permits the `conventionMethod`. -/
  conventionMethodAvailable : Bool
  /-- Local law permits the `localLawMethod`. -/
  localLawMethodAvailable : Bool
  /-- r 6.42(3): a Commonwealth State not party to (or whose accession HMG
  has not accepted to) the Hague Convention; the Isle of Man or Channel
  Islands; or a British overseas territory. -/
  directServiceTerritory : Bool
  /-- r 6.40(4): the method is contrary to the law of the country. -/
  contraryToLocalLaw : OutMethod → Bool := fun _ => false

/-- The party to be served, for r 6.44. -/
structure OutParty where
  location : Location
  /-- r 6.44(2): the party is a State within s 14 SIA 1978. -/
  isState : Bool := false
  /-- r 6.44(7): s 12(6) SIA 1978 applies and the State has agreed a
  method other than through the FCDO. -/
  stateAgreedMethod : Bool := false
  deriving DecidableEq, Repr

/-- **rr 6.40, 6.42, 6.44**: is method `m` permitted for serving `p` in
country `c`?

Modelling choice: r 6.42(3) says that in the listed territories the
methods of r 6.42(1)(b) and (2) are unavailable and the party must serve
direct; direct service is represented by `localLawMethod`. r 6.42(1)(a)
(designated authority) is not mentioned in r 6.42(3) and so remains
available. -/
def methodPermitted (c : Country) (p : OutParty) (m : OutMethod) : Bool :=
  match p.location with
  | .englandAndWales => false
  | .scotland | .northernIreland =>
      match m with
      | .domestic _ => true
      | _ => false
  | .outsideUK =>
      !c.contraryToLocalLaw m &&
      match m with
      | .domestic _ => false
      | .designatedAuthority => c.conventionProvidesService
      | .judicialAuthorities =>
          c.conventionProvidesService && c.lawPermitsJudicial && !c.directServiceTerritory
      | .britishConsular =>
          c.lawPermitsConsular && !c.directServiceTerritory
      | .foreignGovernment =>
          !c.conventionProvidesService && c.governmentWillingAndPermitted
            && !c.directServiceTerritory
      | .throughFCDOOnState => p.isState
      | .agreedWithState => p.isState && p.stateAgreedMethod
      | .conventionMethod => c.conventionMethodAvailable
      | .localLawMethod => c.localLawMethodAvailable

/-- r 6.40(2): in Scotland and Northern Ireland only Section II/III methods
may be used. -/
theorem scotland_domestic_only (c : Country) (p : OutParty) (h : p.location.scotlandOrNI = true)
    (m : OutMethod) (hm : methodPermitted c p m = true) : ∃ m', m = .domestic m' := by
  cases hl : p.location <;> simp [hl, Location.scotlandOrNI] at h <;>
    cases m <;> simp [methodPermitted, hl] at hm ⊢

/-- r 6.42(3): in the Isle of Man, the Channel Islands, a British overseas
territory or a non-Hague Commonwealth State, consular service is never
available. -/
theorem no_consular_in_direct_territory (c : Country) (p : OutParty)
    (h : c.directServiceTerritory = true) : methodPermitted c p .britishConsular = false := by
  cases hl : p.location <;> simp [methodPermitted, hl, h]

/-- r 6.40(4): nothing authorises a method contrary to local law. -/
theorem never_contrary_to_local_law (c : Country) (p : OutParty) (m : OutMethod)
    (h : c.contraryToLocalLaw m = true) (hl : p.location = .outsideUK) :
    methodPermitted c p m = false := by
  simp [methodPermitted, hl, h]

/-! ## r 6.43: procedure for service through foreign authorities -/

/-- r 6.43(2) (with r 6.46): what the party must file. -/
structure Request643 where
  /-- (2)(a) a request specifying one or more r 6.42(1)–(2) methods. -/
  requestSpecifyingMethod : Bool
  /-- (2)(b) a copy of the document. -/
  copyOfDocument : Bool
  /-- (2)(c) other documents required by PD 6B. -/
  pdDocuments : Bool
  /-- (2)(d) any translation required by r 6.45. -/
  translationIfRequired : Bool
  /-- r 6.46: undertaking (a) to be responsible for expenses and (b) to pay
  them on being informed of the amount. -/
  undertakingResponsible : Bool
  undertakingToPay : Bool
  deriving DecidableEq, Repr

abbrev Request643.complete (r : Request643) : Prop :=
  r.requestSpecifyingMethod = true ∧ r.copyOfDocument = true ∧ r.pdDocuments = true ∧
    r.translationIfRequired = true ∧ r.undertakingResponsible = true ∧ r.undertakingToPay = true

/-- r 6.43(4): where the Senior Master sends the documents: to the
designated authority, or "in any other case, to the Foreign, Commonwealth
and Development Office" (S.I. 2020/942). justice.gov.uk prints the same
name here; r 6.50(a)(ii) is the one provision where it keeps the former
name (see `Requester`). -/
inductive Forwardee
  | designatedAuthority
  | fcdo
  deriving DecidableEq, Repr

def forwardTo643 (throughDesignatedAuthority : Bool) : Forwardee :=
  if throughDesignatedAuthority then .designatedAuthority else .fcdo

/-- r 6.43(5)–(6): an official certificate is evidence of the facts stated
if it states the method was performed and the date, which method (if more
than one was requested), and is made by a British Consular authority, the
foreign government or judicial authorities, or the designated authority.

[QA r6-43-5-c-iii] S.I. 2011/88 r 4(t)(v) substituted "a Civil Procedure
Convention or Treaty" for "the Hague Convention" in (5)(c)(iii).
legislation.gov.uk annotates the substitution but prints both: "the
authority designated in respect of that country under the Hague Convention
a Civil Procedure Convention or Treaty,". justice.gov.uk prints "under the a
Civil Procedure Convention or Treaty," [QA r6-43-5-c-iii-justice]. The text
in force reads "under a Civil Procedure Convention or Treaty". The model
takes the authority's standing as a fact (`madeByProperAuthority`) and is
unaffected. -/
structure OfficialCertificate643 where
  statesPerformanceAndDate : Bool
  moreThanOneMethodRequested : Bool
  statesWhichMethod : Bool
  madeByProperAuthority : Bool
  deriving DecidableEq, Repr

abbrev OfficialCertificate643.isEvidence (c : OfficialCertificate643) : Prop :=
  c.statesPerformanceAndDate = true ∧
    (c.moreThanOneMethodRequested = true → c.statesWhichMethod = true) ∧
    c.madeByProperAuthority = true

/-! ## r 6.44: service on a State -/

/-- r 6.44(3) (with r 6.46): what must be filed in the Central Office. The
request is "a request for service to be arranged by the Foreign,
Commonwealth and Development Office" (r 6.44(3)(a); S.I. 2020/942).
justice.gov.uk prints the same name in rr 6.44 and 6.46.

[QA r6-44-note] The note after r 6.44(7) says that s 12(6) of the State
Immunity Act 1978 "provides that section 12(1) enables the service of a
claim form or other document in a manner to which the State has agreed".
Section 12(6) provides that s 12(1) "does not prevent" such service;
s 12(1) itself requires transmission through the Foreign, Commonwealth and
Development Office. `methodPermitted` follows r 6.44(7), under which the
agreed method and the r 6.44 procedure are both available. -/
structure Request644 where
  requestForFCDO : Bool
  copyOfDocument : Bool
  translationIfRequired : Bool
  undertakingResponsible : Bool
  undertakingToPay : Bool
  deriving DecidableEq, Repr

abbrev Request644.complete (r : Request644) : Prop :=
  r.requestForFCDO = true ∧ r.copyOfDocument = true ∧ r.translationIfRequired = true ∧
    r.undertakingResponsible = true ∧ r.undertakingToPay = true

/-- r 6.44(7): a State that has agreed a method under s 12(6) SIA 1978 may
be served either by that method or through the FCDO. -/
example : methodPermitted ⟨false, false, false, false, false, false, false, fun _ => false⟩
    ⟨.outsideUK, true, true⟩ .agreedWithState = true := rfl

/-! ## r 6.45: translations -/

/-- The procedure under which a document is filed for service abroad. -/
inductive Procedure
  | r643   -- foreign governments, judicial authorities etc.
  | r644   -- on a State
  deriving DecidableEq, Repr

/-- Facts for r 6.45. -/
structure TranslationFacts where
  /-- English is an official language of the country (or State). -/
  englishOfficial : Bool
  /-- r 6.45(4)(b): the person to be served is a British citizen. -/
  britishCitizen : Bool
  /-- r 6.45(4): a Civil Procedure Convention or Treaty requires a translation. -/
  conventionRequires : Bool
  deriving DecidableEq, Repr

/-- **r 6.45(1), (4), (5)**: must a translation be filed? -/
def translationRequired (f : TranslationFacts) : Procedure → Bool
  | .r643 => !(f.englishOfficial || f.britishCitizen) || f.conventionRequires
  | .r644 => !f.englishOfficial

/-- r 6.45(4)(b): no translation is needed to serve a British citizen
through foreign authorities, unless a Convention requires one. -/
theorem british_citizen_no_translation (f : TranslationFacts) (h : f.britishCitizen = true)
    (hc : f.conventionRequires = false) : translationRequired f .r643 = false := by
  simp [translationRequired, h, hc]

/-- r 6.45(5): on a State, British citizenship is irrelevant: a translation
is needed unless English is an official language of the State. -/
theorem state_translation (f : TranslationFacts) (h : f.englishOfficial = false) :
    translationRequired f .r644 = true := by
  simp [translationRequired, h]

/-- r 6.45(2)–(3): a translation and its statement. -/
structure Translation where
  /-- (2) in the official language (or an official language appropriate to
  the place of service). -/
  inAppropriateOfficialLanguage : Bool
  /-- (3) a statement by the translator that it is correct, giving name,
  address and qualifications. -/
  statementOfCorrectness : Bool
  translatorName : Bool
  translatorAddress : Bool
  translatorQualifications : Bool
  deriving DecidableEq, Repr

abbrev Translation.complete (t : Translation) : Prop :=
  t.inAppropriateOfficialLanguage = true ∧ t.statementOfCorrectness = true ∧
    t.translatorName = true ∧ t.translatorAddress = true ∧ t.translatorQualifications = true

/-! ## r 6.47: proof of service before judgment -/

/-- r 6.47: the facts on which the rule turns. -/
structure Judgment647 where
  hearingFixedAtIssue : Bool
  servedOutOfJurisdiction : Bool
  defendantDidNotAppear : Bool
  writtenEvidenceOfServiceFiled : Bool
  deriving DecidableEq, Repr

/-- r 6.47: may the claimant obtain judgment against the defendant? (Only the
r 6.47 bar is modelled.) -/
def Judgment647.notBarred (j : Judgment647) : Bool :=
  !(j.hearingFixedAtIssue && j.servedOutOfJurisdiction && j.defendantDidNotAppear)
    || j.writtenEvidenceOfServiceFiled

/-- r 6.47: an absent foreign defendant cannot have judgment entered against
it at a hearing fixed on issue until evidence of service is filed. -/
theorem absent_foreign_defendant (j : Judgment647) (h1 : j.hearingFixedAtIssue = true)
    (h2 : j.servedOutOfJurisdiction = true) (h3 : j.defendantDidNotAppear = true)
    (h4 : j.writtenEvidenceOfServiceFiled = false) : j.notBarred = false := by
  simp [Judgment647.notBarred, h1, h2, h3, h4]

/-! ## Section V: rr 6.48–6.52, documents from foreign courts or tribunals -/

/-- r 6.48 (structural): Section V applies to service in England and Wales
of documents in connection with civil or commercial proceedings in a
foreign court or tribunal, i.e. one in a country outside the UK (r 6.49(b)).

[QA r6-48] r 6.48 reads "This Section— (a) applies to the service in
England and Wales of any document in connection with civil or commercial
proceedings in a foreign court or tribunal;" and nothing follows.
S.I. 2019/521 reg 4(21) omitted "but" at the end of (a) and the whole of
(b), which left a single sub-paragraph (a) that ends with a semicolon. The
meaning is not affected. -/
def sectionVApplies (civilOrCommercial courtOutsideUK servedInEW : Bool) : Bool :=
  civilOrCommercial && courtOutsideUK && servedInEW

/-- Who made the written request (r 6.50(a)). r 6.50(a)(ii) reads "from the
Secretary of State for Foreign, Commonwealth and Development Affairs"
(S.I. 2020/942); justice.gov.uk prints "Secretary of State for Foreign and
Commonwealth Affairs" [QA r6-43-r6-50-fcdo-justice]. -/
inductive Requester
  /-- A consular or other authority of the (convention) country. -/
  | consularOrOtherAuthority
  /-- The Foreign Secretary, with a recommendation that service be effected. -/
  | foreignSecretaryWithRecommendation
  | someoneElse
  deriving DecidableEq, Repr

/-- r 6.50: what the Senior Master has received. -/
structure ForeignRequest where
  /-- r 6.49(a): the foreign court is in a convention country. -/
  conventionCountry : Bool
  requester : Requester
  /-- (b) an English translation of the request. -/
  requestTranslated : Bool
  /-- (c) the number of copies of the document received. -/
  copiesOfDocument : Nat
  /-- (d) the foreign court certifies that the person to be served
  understands the language of the document. -/
  certifiedUnderstands : Bool
  /-- (d) the number of copies of an English translation received. -/
  copiesOfTranslation : Nat
  deriving DecidableEq, Repr

/-- **r 6.50**: the Senior Master will serve on receipt of all of (a)–(d).

Modelling choice: a request from a consular or other authority suffices
only where the foreign court is in a convention country (r 6.50(a)(i)); a
request from the Foreign Secretary with a recommendation suffices in any
case (r 6.50(a)(ii)). -/
def seniorMasterWillServe (r : ForeignRequest) : Bool :=
  (match r.requester with
   | .consularOrOtherAuthority => r.conventionCountry
   | .foreignSecretaryWithRecommendation => true
   | .someoneElse => false)
  && r.requestTranslated && decide (2 ≤ r.copiesOfDocument)
  && (r.certifiedUnderstands || decide (2 ≤ r.copiesOfTranslation))

/-- r 6.50(c): one copy of the document is not enough. -/
theorem one_copy_not_enough (r : ForeignRequest) (h : r.copiesOfDocument = 1) :
    seniorMasterWillServe r = false := by
  simp [seniorMasterWillServe, h]

/-- r 6.51 (structural): the Senior Master determines the method. -/
def methodDecidedBySeniorMaster : Bool := true

/-- r 6.52(1): the process server's return to the Senior Master. -/
structure ProcessServerReturn where
  copyOfDocument : Bool
  /-- (1)(a)(i) proof of service, or (ii) a statement why it could not be served. -/
  proofOrReasons : Bool
  /-- (1)(b) costs, if the Senior Master so directs. -/
  costsDirected : Bool
  costsSpecified : Bool
  deriving DecidableEq, Repr

abbrev ProcessServerReturn.complete (r : ProcessServerReturn) : Prop :=
  r.copyOfDocument = true ∧ r.proofOrReasons = true ∧
    (r.costsDirected = true → r.costsSpecified = true)

/-- r 6.52(2): what the Senior Master sends to the requester. -/
structure SeniorMasterCertificate where
  /-- (2)(a) sealed with the seal of the Senior Courts for use out of the
  jurisdiction. -/
  sealed : Bool
  /-- (2)(a)(i) when and how served, or why not. -/
  whenHowOrWhyNot : Bool
  /-- (2)(a)(ii) where appropriate, costs certified by a costs judge. -/
  costsAppropriate : Bool
  costsCertified : Bool
  /-- (2)(b) a copy of the document. -/
  copyOfDocument : Bool
  deriving DecidableEq, Repr

abbrev SeniorMasterCertificate.complete (c : SeniorMasterCertificate) : Prop :=
  c.sealed = true ∧ c.whenHowOrWhyNot = true ∧
    (c.costsAppropriate = true → c.costsCertified = true) ∧ c.copyOfDocument = true

end Part06
end CPR
