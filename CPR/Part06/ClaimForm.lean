import CPR.Part02.Time
import CPR.Part06.Service

/-!
# CPR Part 6: Service of Documents — Sections I and II (rr 6.1–6.19)

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/6>, whose text
is the one modelled, compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part06>, page
"Updated: Thursday, 6 April 2023" (see "Source check" below).

Part 6 is split over four files, each of which type-checks on its own:

* `CPR/Part06/Service.lean`: rr 6.3, 6.14, 6.26;
* `CPR/Part06/ClaimForm.lean` (this file): Sections I–II, rr 6.1–6.19;
* `CPR/Part06/OtherDocuments.lean`: Section III, rr 6.20–6.29;
* `CPR/Part06/OutOfJurisdiction.lean`: Sections IV–V, rr 6.30–6.52.

The page has five Sections (I–V); there is no Section VI in the current text.

## Status of every rule in Part 6

| Rule | Subject | Status | File |
|---|---|---|---|
| 6.1  | Part 6 applies generally | formalised | ClaimForm |
| 6.2  | Interpretation | partial: (a)–(b) are `Calendar.isBusinessDay` (only the England and Wales calendar exists); (c)–(d) are definitions with no computational content | Basic/Calendar, ClaimForm |
| 6.3  | Methods of serving a claim form | formalised (`Method` in Service; `ClaimFormRoute` adds (1)(e), (2), (3)) | Service, ClaimForm |
| 6.4  | Who serves the claim form | formalised | ClaimForm |
| 6.5  | Personal service | formalised | ClaimForm |
| 6.6  | Where to serve: general | formalised | ClaimForm |
| 6.7  | Service on a solicitor | formalised | ClaimForm |
| 6.8  | Address given by defendant | formalised | ClaimForm |
| 6.9  | Table of places of service; current-address steps | formalised | ClaimForm |
| 6.10 | Crown proceedings | formalised | ClaimForm |
| 6.11 | Contractually agreed method | formalised | ClaimForm |
| 6.12 | Service on agent of overseas principal | formalised (power and order contents) | ClaimForm |
| 6.13 | Children and protected parties | formalised | ClaimForm |
| 6.14 | Deemed service of claim form | formalised | Service |
| 6.15 | Alternative method or place | formalised (when the power exists; order contents) | ClaimForm |
| 6.16 | Dispensing with service | structural (exceptional circumstances is a fact) | ClaimForm |
| 6.17 | Notice and certificate of service | formalised (21-day limit, default-judgment bar, contents table) | ClaimForm |
| 6.18 | Returned postal service | formalised | ClaimForm |
| 6.19 | Bailiff non-service notice | structural | ClaimForm |
| 6.20 | Methods for other documents | formalised | OtherDocuments |
| 6.21 | Who serves other documents | formalised | OtherDocuments |
| 6.22 | Personal service of other documents | formalised | OtherDocuments |
| 6.23 | Address for service | formalised | OtherDocuments |
| 6.24 | Change of address | structural | OtherDocuments |
| 6.25 | Children and protected parties | formalised | OtherDocuments |
| 6.26 | Deemed service of other documents | formalised | Service (examples in OtherDocuments) |
| 6.27 | Alternative method or place | formalised (by reference to r 6.15) | OtherDocuments |
| 6.28 | Dispensing with service | formalised | OtherDocuments |
| 6.29 | Certificate of service table | formalised | OtherDocuments |
| 6.30 | Scope of Section IV | structural | OutOfJurisdiction |
| 6.31 | Interpretation | structural (definitions; omitted paras noted) | OutOfJurisdiction |
| 6.32 | No permission: Scotland and NI | formalised | OutOfJurisdiction |
| 6.33 | No permission: out of the UK | formalised ((1), (2)(b)(i), (iv), (v), (2A) omitted by S.I. 2019/521) | OutOfJurisdiction |
| 6.34 | Notice of grounds | formalised | OutOfJurisdiction |
| 6.35 | Response periods (no permission) | formalised: (2) here; (5) refers to PD 6B, whose periods `PD06B.period` in `CPR/PD/PD06B.lean` computes; (3)–(4) omitted by S.I. 2019/521 | OutOfJurisdiction |
| 6.36 | Permission required | formalised (PD 6B para 3.1 ground is a fact) | OutOfJurisdiction |
| 6.37 | Application for permission | formalised (periods in (5) come from PD 6B; (5)(b) as substituted by S.I. 2022/783) | OutOfJurisdiction |
| 6.38 | Other documents: permission | formalised | OutOfJurisdiction |
| 6.39 | Non-party application notices | structural | OutOfJurisdiction |
| 6.40 | Methods out of the jurisdiction | formalised | OutOfJurisdiction |
| 6.41 | (EU Service Regulation) | revoked: omitted (31.12.2020) by S.I. 2019/521 reg 4(19) | — |
| 6.42 | Foreign governments, judicial and consular authorities | formalised | OutOfJurisdiction |
| 6.43 | Procedure through foreign authorities | formalised (filing contents, certificate) | OutOfJurisdiction |
| 6.44 | Service on a State | formalised | OutOfJurisdiction |
| 6.45 | Translations | formalised | OutOfJurisdiction |
| 6.46 | Undertaking as to expenses | formalised | OutOfJurisdiction |
| 6.47 | Proof of service before judgment | formalised | OutOfJurisdiction |
| 6.48 | Scope of Section V | structural | OutOfJurisdiction |
| 6.49 | Interpretation | structural | OutOfJurisdiction |
| 6.50 | Request for service (foreign process) | formalised | OutOfJurisdiction |
| 6.51 | Senior Master decides method | structural | OutOfJurisdiction |
| 6.52 | After service | formalised (contents lists) | OutOfJurisdiction |

Totals over rr 6.1–6.52 (52 rule numbers): formalised 41, partial 1
(6.2), structural 9 (6.16, 6.19, 6.24, 6.30, 6.31, 6.39, 6.48, 6.49,
6.51), revoked 1 (6.41).

Where a rule turns on PD 6A or PD 6B (e.g. the "senior position" of
r 6.5(3)(b), the PD 6B para 3.1 gateways) the PD fact is a `Bool` field
here. PD 6A is modelled in `CPR/PD/PD06A.lean` and PD 6B in
`CPR/PD/PD06B.lean`.

## Source check

On 14 December 2026 legislation.gov.uk (SI 1998/3132, Part 6) was "up to
date with all changes known to be in force on or before 14 December 2026";
its "outstanding changes" box listed only S.I. 2026/97 insertions in Part 77,
none in Part 6. The latest amendment to the text of Part 6 is
S.I. 2023/105 (in force 6 April 2023: rr 6.6, 6.8(b), 6.23), already in the
justice.gov.uk page; no 2024–2026 instrument (including S.I. 2024/106,
2024/839, 2025/893, 2026/97, 2026/366 and 2026/817) amends Part 6. In
particular the rules on electronic service (rr 6.3(1)(d), 6.20(1)(d),
6.23(6), 6.26 row 5, 6.29 row 5) and on service out of the jurisdiction
(rr 6.32–6.47) are unchanged since 2022; any 2025–2026 changes to electronic
service in PD 6A, or to PD 6B, are outside the rules.

Differences between the justice.gov.uk page and legislation.gov.uk:

* r 6.37(5)(b): legislation.gov.uk reads only "it may give directions about
  the method of service" (words substituted by S.I. 2022/783 r 7(5),
  1.10.2022; r 6.38 as substituted by r 7(6) makes permission for other
  documents unnecessary). justice.gov.uk prints those new words and then
  keeps the old limbs "(i) give directions about the method of service; and
  (ii) give permission for other documents in the proceedings to be served
  out of the jurisdiction". This mixes old and new text and was never the
  law [QA r6-37-5-b-justice]. `PermissionOrder` in `OutOfJurisdiction.lean`
  follows legislation.gov.uk.
* r 6.50(a)(ii): legislation.gov.uk reads "from the Secretary of State for
  Foreign, Commonwealth and Development Affairs" (words substituted
  (30.9.2020) by S.I. 2020/942 Sch para 13(3)); justice.gov.uk prints "from
  the Secretary of State for Foreign and Commonwealth Affairs"
  [QA r6-43-r6-50-fcdo-justice]. In rr 6.43(4)(b), 6.44(3)(a), (4), (5),
  (7)(b) and 6.46 both sites read "the Foreign, Commonwealth and Development
  Office" (S.I. 2020/942 Sch para 13(2)). `Requester` uses the name on
  legislation.gov.uk.
* r 6.37(4)(b)(ii): "county courts" in Northern Ireland reads "County Court"
  (S.I. 2014/407); justice.gov.uk shows the pre-2014 text
  [QA r6-37-4-b-ii-justice].
  The docstrings follow legislation.gov.uk.
* Paragraphs shown as omitted on legislation.gov.uk (rr 6.2(e),
  6.7(2)(b)–(c), 6.7(3), 6.23(2)(b), 6.23(2)(c)(ii), 6.31(d)–(e), (g)–(j),
  6.33(1), (2)(b)(i), (iv), (v), (2A), 6.35(3)–(4), 6.40(3)(a)(i), 6.41,
  6.48(b)) were all omitted on 31 December 2020 by S.I. 2019/521 (EU Exit).
  justice.gov.uk labels most of them "Omitted" and does not print rr 6.2(e),
  6.7(3), 6.23(2)(c)(ii), 6.31(i), 6.33(2)(b)(iv)–(v), 6.35(3)–(4) or
  6.48(b) at all [QA b3-part6]; docstrings here follow legislation.gov.uk.
* r 6.26: S.I. 2011/88 r 4(p) inserted "within the United Kingdom" after
  "claim form, served". justice.gov.uk has this right; legislation.gov.uk
  puts the words after "claim form", so that they qualify the excluded claim
  form instead of where the document is served [QA r6-26]. `Service.lean`
  follows the correct text.
* r 6.43(5)(c)(iii): S.I. 2011/88 r 4(t)(v) substituted "a Civil Procedure
  Convention or Treaty" for "the Hague Convention". legislation.gov.uk
  keeps the old words as well ("under the Hague Convention a Civil Procedure
  Convention or Treaty") [QA r6-43-5-c-iii]; justice.gov.uk prints "under
  the a Civil Procedure Convention or Treaty" [QA r6-43-5-c-iii-justice].
  `OfficialCertificate643` does not turn on the words.

r 6.31(c) is the same on both sites: "‘Civil Procedure Convention’ means any
Convention (including the Hague Convention) entered into by the United
Kingdom regarding service out of the jurisdiction". The definition is not
modelled.

In Sections I–III (this file, `Service.lean`, `OtherDocuments.lean`) there
are no differences of substance apart from the r 6.26 placement point above.
`Service.lean`'s reading of the r 7.5(1) table (no fax row) matches
legislation.gov.uk, where the fax row was omitted and "Other electronic
method" became "Electronic method" by S.I. 2022/783 r 8(2).

## Points in the official text

* r 6.2(d) ends "(within the meaning of that Act); and" with nothing after
  it: "; and" was substituted for the full stop by S.I. 2011/88 r 4(b)(ii),
  and (e) ("European Lawyer") was omitted by S.I. 2019/521 reg 4(3) from
  31 December 2020, leaving the "and" [QA r6-2-d]. The stray "and" has no effect.
* r 6.7(2): nothing joins (a) and (aa); S.I. 2019/521 reg 4(8)(b)(ii) omitted
  (b) and (c), and with them the only "or" [QA r6-7-2]. See
  `ScotlandNINomination`.
* r 6.40, note after paragraph (4): "(The texts of the Civil Procedure
  Treaties which the United Kingdom has entered into may be found on the
  Foreign and Commonwealth Office website at
  http://www.fco.gov.uk/en/publications-and-documents/treaties/lists-treaties/bilateral-civil-procedure.)"
  The department has been the Foreign, Commonwealth and Development Office
  since 2020 (S.I. 2020/942 changed the name in rr 6.43, 6.44, 6.46 and 6.50
  but not here), and the fco.gov.uk site has closed [QA r6-40-note]. The
  note is the same on justice.gov.uk. It is not modelled.
-/

namespace CPR
namespace Part06

open Date Calendar Part02

/-! ## Section I: rr 6.1–6.2 -/

/-- r 6.1: facts that displace the general Part 6 regime. -/
structure Displacement where
  /-- r 6.1(a): another Part, any other enactment or a practice direction
  makes different provision. -/
  differentProvision : Bool
  /-- r 6.1(b): the court orders otherwise. -/
  courtOrdersOtherwise : Bool
  deriving DecidableEq, Repr

/-- r 6.1: Part 6 applies to the service of a document unless displaced. -/
abbrev part6Applies (d : Displacement) : Prop :=
  d.differentProvision = false ∧ d.courtOrdersOtherwise = false

/-- r 6.2(b) is `Calendar.isBusinessDay`: Christmas Day is never a business
day, whatever the bank holidays. -/
theorem christmas_not_business_day (cal : Calendar) (d : Date)
    (h : isChristmasDay d = true) : cal.isBusinessDay d = false := by
  simp [Calendar.isBusinessDay, h]

/-! ## r 6.3: routes for serving a claim form

`Method` (Service.lean) covers r 6.3(1)(a)–(d). r 6.3(1)(e) adds any
method authorised under r 6.15, and r 6.3(2)–(3) add the Companies Act 2006
methods for companies and LLPs. -/

/-- The kinds of defendant distinguished by rr 6.5(3) and 6.9(2). -/
inductive DefendantKind
  /-- Table row 1: an individual. -/
  | individual
  /-- Table row 2: an individual sued in the name of a business. -/
  | individualInBusinessName
  /-- Table row 3: an individual sued in the business name of a partnership
  (partners sued in the name of their firm, r 6.5(3)(c)). -/
  | partnerInFirmName
  /-- Table row 4: a limited liability partnership. -/
  | llp
  /-- Table row 5: a corporation (other than a company) incorporated in
  England and Wales. -/
  | corporationEW
  /-- Table row 6: a company registered in England and Wales. -/
  | companyEW
  /-- Table row 7: any other company or corporation. -/
  | otherCompanyOrCorporation
  deriving DecidableEq, Repr

/-- Is the defendant a company (for r 6.3(2))?

Modelling choice: r 6.3(2) says "A company may be served" by a Companies Act
2006 method and does not define "company". Row 7 of the r 6.9(2) table,
"Any other company or corporation", is treated as a company here, although
it also covers corporations that are not companies; row 5 (a corporation
incorporated in England and Wales other than a company) is not. -/
def DefendantKind.isCompany : DefendantKind → Bool
  | .companyEW | .otherCompanyOrCorporation => true
  | _ => false

/-- r 6.3: a route by which a claim form may be served. -/
inductive ClaimFormRoute
  /-- r 6.3(1)(a)–(d). -/
  | method (m : Method)
  /-- r 6.3(1)(e): a method authorised by the court under r 6.15. -/
  | courtAuthorised
  /-- r 6.3(2)(b), (3)(b): a Companies Act 2006 method (as applied to LLPs). -/
  | companiesAct
  deriving DecidableEq, Repr

/-- r 6.3: is the route available at all for this kind of defendant, given
whether the court has made a r 6.15 order? -/
def routeAvailable (k : DefendantKind) (order615 : Bool) : ClaimFormRoute → Bool
  | .method _ => true
  | .courtAuthorised => order615
  | .companiesAct => k.isCompany || k == .llp

/-- r 6.3(2): an individual can never be served by a Companies Act method. -/
theorem companiesAct_not_for_individuals (o : Bool) :
    routeAvailable .individual o .companiesAct = false := rfl

/-! ## r 6.4: who serves the claim form -/

/-- r 6.4(1): facts that make the claimant, not the court, serve. -/
structure WhoServesFacts where
  /-- (a) a rule or practice direction requires the claimant to serve. -/
  claimantMustServe : Bool
  /-- (b) the claimant has notified the court that it wishes to serve. -/
  claimantNotified : Bool
  /-- (c) the court orders or directs otherwise. -/
  courtDirectsOtherwise : Bool
  deriving DecidableEq, Repr

/-- r 6.4(1): the court serves unless one of (a)–(c) applies. -/
def courtServesClaimForm (f : WhoServesFacts) : Bool :=
  !(f.claimantMustServe || f.claimantNotified || f.courtDirectsOtherwise)

/-- r 6.4(4): once the court has sent a r 6.18 notice of returned postal
service, or a r 6.19 notice of bailiff non-service, it will not try again. -/
def courtWillTryToServe (f : WhoServesFacts) (sent618 sent619 : Bool) : Bool :=
  courtServesClaimForm f && !sent618 && !sent619

/-! ## r 6.5: personal service -/

/-- r 6.5(3): the person with whom a claim form may be left for personal
service. -/
inductive PersonalRecipient
  /-- (a) the individual defendant. -/
  | theIndividual
  /-- (b) a person holding a senior position in the company or corporation. -/
  | seniorPerson
  /-- (c)(i) a partner. -/
  | partner
  /-- (c)(ii) a person who at the time of service has the control or
  management of the partnership business at its principal place of business. -/
  | partnershipManager
  deriving DecidableEq, Repr

/-- r 6.5(3): may a claim form be left with recipient `r` to serve a
defendant of kind `k` personally?

Modelling choice: an individual sued in a business name (row 2) is served
under (a); an LLP is a body corporate and is served under (b); partners sued
in the firm's name (row 3) are served under (c). -/
def personalRecipientOk : DefendantKind → PersonalRecipient → Bool
  | .individual, .theIndividual => true
  | .individualInBusinessName, .theIndividual => true
  | .partnerInFirmName, .partner => true
  | .partnerInFirmName, .partnershipManager => true
  | .llp, .seniorPerson => true
  | .corporationEW, .seniorPerson => true
  | .companyEW, .seniorPerson => true
  | .otherCompanyOrCorporation, .seniorPerson => true
  | _, _ => false

/-! ## rr 6.5–6.10: where the claim form may be served

The facts that decide which of rr 6.5, 6.7, 6.8, 6.9 and 6.10 governs. -/

/-- r 6.10: Crown defendants. -/
inductive CrownDefendant
  | attorneyGeneral
  | governmentDepartment
  deriving DecidableEq, Repr

/-- r 6.10: on whom service on the Crown must be effected. -/
inductive CrownRecipient
  | treasurySolicitor
  | departmentSolicitor
  deriving DecidableEq, Repr

/-- r 6.10(a)–(b). -/
def crownRecipient : CrownDefendant → CrownRecipient
  | .attorneyGeneral => .treasurySolicitor
  | .governmentDepartment => .departmentSolicitor

/-- r 6.9(2): the places of service in the table. -/
inductive Place
  /-- Usual or last known residence (rows 1–3). -/
  | usualOrLastKnownResidence
  /-- Principal or last known place of business (row 2). -/
  | principalOrLastKnownPlaceOfBusiness
  /-- Principal or last known place of business of the partnership (row 3). -/
  | partnershipPrincipalOrLastKnownPlaceOfBusiness
  /-- Principal office (rows 4–6). -/
  | principalOffice
  /-- Any place of business within the jurisdiction which has a real
  connection with the claim (rows 4, 6). -/
  | placeOfBusinessWithRealConnection
  /-- Any place within the jurisdiction where the corporation carries on its
  activities and which has a real connection with the claim (row 5). -/
  | placeOfActivitiesWithRealConnection
  /-- Any place within the jurisdiction where the corporation carries on its
  activities (row 7). -/
  | anyPlaceOfActivities
  /-- Any place of business of the company within the jurisdiction (row 7). -/
  | anyPlaceOfBusiness
  deriving DecidableEq, Repr

/-- **r 6.9(2), the table**: the places at which a defendant of each kind
may be served. -/
def tablePlaces : DefendantKind → List Place
  | .individual => [.usualOrLastKnownResidence]
  | .individualInBusinessName =>
      [.usualOrLastKnownResidence, .principalOrLastKnownPlaceOfBusiness]
  | .partnerInFirmName =>
      [.usualOrLastKnownResidence, .partnershipPrincipalOrLastKnownPlaceOfBusiness]
  | .llp => [.principalOffice, .placeOfBusinessWithRealConnection]
  | .corporationEW => [.principalOffice, .placeOfActivitiesWithRealConnection]
  | .companyEW => [.principalOffice, .placeOfBusinessWithRealConnection]
  | .otherCompanyOrCorporation => [.anyPlaceOfActivities, .anyPlaceOfBusiness]

/-- r 6.9(2): is `p` a place in the table for defendant kind `k`? -/
def isTablePlace (k : DefendantKind) (p : Place) : Bool := (tablePlaces k).contains p

/-- Rows 1–3, to which r 6.9(3)–(6) apply. -/
def DefendantKind.isRow1to3 : DefendantKind → Bool
  | .individual | .individualInBusinessName | .partnerInFirmName => true
  | _ => false

/-- r 6.9(3)–(6): what the claimant has found out about whether the table
address is still current. -/
structure AddressInquiry where
  /-- (3) the claimant has reason to believe the defendant no longer resides
  or carries on business at the table address. -/
  reasonToBelieveMoved : Bool
  /-- (3) the claimant has taken reasonable steps to find the current address. -/
  tookReasonableSteps : Bool
  /-- (4)(a) the claimant has ascertained the current address. -/
  currentAddressFound : Bool
  /-- (4)(b) there is an alternative place or method by which service may be
  effected. -/
  alternativeAvailable : Bool
  deriving DecidableEq, Repr

/-- No reason to doubt the table address. -/
def AddressInquiry.noDoubt : AddressInquiry := ⟨false, false, false, false⟩

/-- r 6.9(6): may the claimant still use the usual or last known address? -/
def AddressInquiry.tableAddressUsable (i : AddressInquiry) : Bool :=
  !i.reasonToBelieveMoved ||
    (i.tookReasonableSteps && !i.currentAddressFound && !i.alternativeAvailable)

/-- r 6.9(5): must the claimant apply under r 6.15? -/
def AddressInquiry.mustApplyUnder615 (i : AddressInquiry) : Bool :=
  i.reasonToBelieveMoved && i.tookReasonableSteps && !i.currentAddressFound
    && i.alternativeAvailable

/-- The facts about a defendant that decide where a claim form may be served
within the jurisdiction (rr 6.5–6.10). -/
structure Defendant where
  kind : DefendantKind
  /-- r 6.10: the defendant is the Crown (proceedings against the Crown). -/
  crown : Option CrownDefendant := none
  /-- r 6.5(1): another Part, enactment, PD or order requires personal service. -/
  personalRequired : Bool := false
  /-- r 6.7: the defendant has nominated in writing, or a solicitor has
  notified the claimant in writing that it is instructed to accept service
  at, a solicitor's business address in the given part of the UK. -/
  solicitor : Option UKPart := none
  /-- r 6.8(a): the defendant has given, for the purpose of being served, an
  address within the UK at which it resides or carries on business. -/
  givenAddress : Bool := false
  /-- r 6.8(b): a claim by a tenant or contract-holder against a landlord
  who has given an address under s 48 LTA 1987 or s 39 RH(W)A 2016. -/
  landlordStatutoryAddress : Bool := false
  /-- r 6.9(3)–(6). -/
  inquiry : AddressInquiry := .noDoubt
  deriving DecidableEq, Repr

/-- Where (or on whom) the claimant proposes to serve the claim form. -/
inductive Target
  /-- r 6.5: personal service by leaving it with the given person. -/
  | personally (r : PersonalRecipient)
  /-- r 6.7: the business address of the nominated solicitor. -/
  | solicitorAddress
  /-- r 6.8(a): the address given by the defendant. -/
  | givenAddress
  /-- r 6.8(b): the landlord's statutory address. -/
  | landlordAddress
  /-- r 6.9(2): a place in the table. -/
  | tablePlace (p : Place)
  /-- r 6.9(4)(a): the current address ascertained under r 6.9(3). -/
  | currentAddress
  /-- r 6.10: the Crown's solicitor. -/
  | crownSolicitor (r : CrownRecipient)
  deriving DecidableEq, Repr

/-- r 6.7 applies: a solicitor has been nominated. -/
def Defendant.r67Applies (d : Defendant) : Bool := d.solicitor.isSome

/-- r 6.8 applies. -/
def Defendant.r68Applies (d : Defendant) : Bool :=
  d.givenAddress || d.landlordStatutoryAddress

/-- r 6.9(1): r 6.9 applies where rr 6.5(1), 6.7 and 6.8 do not (and the
proceedings are not against the Crown, which r 6.10 governs).

Modelling choice: the r 6.9(1) condition "the claimant does not wish to
effect personal service under r 6.5(2)" is represented by the claimant's
choice of `Target`; it is not a fact about the defendant. -/
def Defendant.r69Applies (d : Defendant) : Bool :=
  d.crown.isNone && !d.personalRequired && !d.r67Applies && !d.r68Applies

/-- r 6.5(1)–(2): may the claim form be served personally? Required where
r 6.5(1) applies; otherwise permitted except where r 6.7 applies or in
proceedings against the Crown. -/
def Defendant.personalAllowed (d : Defendant) : Bool :=
  d.personalRequired || (!d.r67Applies && d.crown.isNone)

/-- **rr 6.5–6.10**: is service of the claim form on `t` permitted?

Modelling choice: in proceedings against the Crown only r 6.10 is used
(r 6.5(2)(b) excludes personal service and r 6.10 says service "must be
effected" on the named solicitor). r 6.8 is permissive ("may"), so where it
applies the claimant may use the given address, or a solicitor's address
under r 6.7 if that also applies (r 6.8 is "subject to" r 6.7, so r 6.7 takes priority). -/
def permittedTarget (d : Defendant) : Target → Bool
  | .personally r =>
      d.crown.isNone && d.personalAllowed && personalRecipientOk d.kind r
  | .solicitorAddress => d.crown.isNone && !d.personalRequired && d.r67Applies
  | .givenAddress =>
      d.crown.isNone && !d.personalRequired && !d.r67Applies && d.givenAddress
  | .landlordAddress =>
      d.crown.isNone && !d.personalRequired && !d.r67Applies && d.landlordStatutoryAddress
  | .tablePlace p =>
      d.r69Applies && isTablePlace d.kind p &&
        (!d.kind.isRow1to3 || d.inquiry.tableAddressUsable)
  | .currentAddress =>
      d.r69Applies && d.kind.isRow1to3 && d.inquiry.reasonToBelieveMoved
        && d.inquiry.tookReasonableSteps && d.inquiry.currentAddressFound
  | .crownSolicitor r => d.crown.any (fun c => crownRecipient c == r)

/-- An ordinary individual defendant, with no nominated solicitor, no given
address, no requirement of personal service and no doubt about the address. -/
def plainIndividual : Defendant := { kind := .individual }

/-- **r 6.9(2) row 1**: a claim form may be served on an individual by
leaving it at their usual residence. -/
theorem individual_usual_residence :
    permittedTarget plainIndividual (.tablePlace .usualOrLastKnownResidence) = true := rfl

/-- r 6.5(3)(a): ... or by leaving it with them personally. -/
theorem individual_personally :
    permittedTarget plainIndividual (.personally .theIndividual) = true := rfl

/-- r 6.9(2) row 1, generally: any individual defendant to whom r 6.9
applies, with no reason to doubt the address, may be served at their usual
or last known residence. -/
theorem individual_residence_ok (d : Defendant) (hk : d.kind = .individual)
    (h69 : d.r69Applies = true) (hi : d.inquiry.reasonToBelieveMoved = false) :
    permittedTarget d (.tablePlace .usualOrLastKnownResidence) = true := by
  simp [permittedTarget, h69, hk, isTablePlace, tablePlaces, DefendantKind.isRow1to3,
    AddressInquiry.tableAddressUsable, hi]

/-- r 6.9(2) row 6: a company registered in England and Wales cannot be
served at a "residence" under the table. -/
theorem company_no_residence (d : Defendant) (hk : d.kind = .companyEW) :
    permittedTarget d (.tablePlace .usualOrLastKnownResidence) = false := by
  simp [permittedTarget, hk, isTablePlace, tablePlaces]

/-- r 6.9(2) row 6: a company registered in England and Wales may be served
at its principal office where r 6.9 applies. -/
theorem company_principal_office (d : Defendant) (hk : d.kind = .companyEW)
    (h69 : d.r69Applies = true) :
    permittedTarget d (.tablePlace .principalOffice) = true := by
  simp [permittedTarget, hk, h69, isTablePlace, tablePlaces, DefendantKind.isRow1to3]

/-- r 6.7 is mandatory ("must be served at the business address of that
solicitor"): once a solicitor is nominated, the r 6.9 table is unavailable. -/
theorem solicitor_excludes_table (d : Defendant) (h : d.r67Applies = true) (p : Place) :
    permittedTarget d (.tablePlace p) = false := by
  simp [permittedTarget, Defendant.r69Applies, h]

/-- r 6.5(2)(a): once a solicitor is nominated (and r 6.5(1) does not
require personal service), personal service is not permitted. -/
theorem solicitor_excludes_personal (d : Defendant) (h : d.r67Applies = true)
    (hp : d.personalRequired = false) (r : PersonalRecipient) :
    permittedTarget d (.personally r) = false := by
  simp [permittedTarget, Defendant.personalAllowed, h, hp]

/-- r 6.9(3)–(4)(a): where the claimant has reason to believe an individual
has moved and has found the current address, the old address may not be
used. -/
theorem moved_and_found_no_old_address (d : Defendant)
    (hr : d.inquiry.reasonToBelieveMoved = true) (hf : d.inquiry.currentAddressFound = true)
    (hk : d.kind.isRow1to3 = true) (p : Place) :
    permittedTarget d (.tablePlace p) = false := by
  simp [permittedTarget, AddressInquiry.tableAddressUsable, hr, hf, hk]

/-- r 6.10: the Attorney General is served through the Treasury Solicitor,
and nobody else. -/
theorem attorneyGeneral_via_treasury (d : Defendant) (h : d.crown = some .attorneyGeneral)
    (t : Target) : permittedTarget d t = true → t = .crownSolicitor .treasurySolicitor := by
  cases t with
  | crownSolicitor r => cases r <;> simp [permittedTarget, h, crownRecipient]
  | _ => simp [permittedTarget, Defendant.r69Applies, h]

/-- r 6.5(3)(c): a partner may be served through the manager of the firm's
principal place of business; a company may not. -/
example : personalRecipientOk .partnerInFirmName .partnershipManager = true := rfl
example : personalRecipientOk .companyEW .partnershipManager = false := rfl

/-! ## r 6.6: general provisions on where to serve -/

/-- r 6.6(1): where the claim form is to be served. -/
inductive ServiceLocation
  | withinJurisdiction
  /-- r 6.7(2): at the business address of a solicitor in Scotland or
  Northern Ireland (see `ScotlandNINomination`; [QA r6-7-2]). -/
  | scotlandOrNISolicitor
  | contractualOutside     -- r 6.11
  | sectionIV              -- service out under Section IV
  deriving DecidableEq, Repr

/-- r 6.7(2): the facts that bring a solicitor in Scotland or Northern
Ireland within the rule.

[QA r6-7-2] legislation.gov.uk prints "(a) the defendant has given in
writing the business address in Scotland or Northern Ireland of a solicitor
as an address at which the defendant may be served with the claim form;"
and then "(aa) a solicitor acting for the defendant has notified the
claimant in writing that the solicitor is instructed by the defendant to
accept service of the claim form on behalf of the defendant at a business
address within Scotland or Northern Ireland;", followed by the omitted (b)
and (c). No "or" joins (a) and (aa); the matching limbs of r 6.7(1) are
joined by "or".

Modelling choice: (a) and (aa) are alternatives, as in r 6.7(1)
(`applies`). `appliesConjunctive` requires both; `scotlandNI_readings_differ`
shows that the readings differ where only the defendant has given the
address. -/
structure ScotlandNINomination where
  /-- r 6.7(2)(a). -/
  defendantGaveAddress : Bool
  /-- r 6.7(2)(aa). -/
  solicitorNotified : Bool
  deriving DecidableEq, Repr

/-- r 6.7(2), with (a) and (aa) as alternatives. -/
def ScotlandNINomination.applies (n : ScotlandNINomination) : Bool :=
  n.defendantGaveAddress || n.solicitorNotified

/-- r 6.7(2), with (a) and (aa) both required. -/
def ScotlandNINomination.appliesConjunctive (n : ScotlandNINomination) : Bool :=
  n.defendantGaveAddress && n.solicitorNotified

/-- The defendant has given the business address of a solicitor in Scotland,
and the solicitor has not written to the claimant. In that case r 6.7(2)
applies on the alternative reading and not on the conjunctive one. -/
theorem scotlandNI_readings_differ :
    (ScotlandNINomination.mk true false).applies = true ∧
      (ScotlandNINomination.mk true false).appliesConjunctive = false := by
  decide

/-- r 6.6(2)–(3): the claim form must include an address for service on the
defendant with a full postcode, unless the court orders otherwise or a
r 6.15 order specifies the place or method. -/
structure ClaimFormAddress where
  addressIncluded : Bool
  fullPostcode : Bool
  courtDispensedPostcode : Bool
  order615SpecifiesPlaceOrMethod : Bool
  deriving DecidableEq, Repr

/-- r 6.6(2)–(3). -/
abbrev ClaimFormAddress.ok (a : ClaimFormAddress) : Prop :=
  a.order615SpecifiesPlaceOrMethod = true ∨
    (a.addressIncluded = true ∧ (a.fullPostcode = true ∨ a.courtDispensedPostcode = true))

/-! ## r 6.11: contractually agreed method -/

/-- r 6.11: the facts about a contractual service clause. -/
structure ContractualService where
  /-- (1)(a) the contract specifies a method or place of service for claims
  relating to it. -/
  contractSpecifies : Bool
  /-- (1)(b) the claim is solely in respect of that contract. -/
  claimSolelyOnContract : Bool
  /-- (2) the contractual method or place is out of the jurisdiction. -/
  outOfJurisdiction : Bool
  /-- (2)(a) permission granted under r 6.36. -/
  permissionGranted636 : Bool
  /-- (2)(b) service is permitted without permission under r 6.32 or 6.33. -/
  noPermissionNeeded : Bool
  deriving DecidableEq, Repr

/-- r 6.11: may the claim form be served by the contractual method/place? -/
abbrev ContractualService.allowed (c : ContractualService) : Prop :=
  c.contractSpecifies = true ∧ c.claimSolelyOnContract = true ∧
    (c.outOfJurisdiction = true →
      c.permissionGranted636 = true ∨ c.noPermissionNeeded = true)

/-- r 6.11(1)(b): a claim not solely on the contract cannot use the clause. -/
theorem contractual_needs_sole_claim (c : ContractualService)
    (h : c.claimSolelyOnContract = false) : ¬ c.allowed := by
  simp [ContractualService.allowed, h]

/-- r 6.11(2): a contractual place abroad needs permission or a
no-permission ground. -/
theorem contractual_abroad (c : ContractualService) (ho : c.outOfJurisdiction = true)
    (hp : c.permissionGranted636 = false) (hn : c.noPermissionNeeded = false) :
    ¬ c.allowed := by
  simp [ContractualService.allowed, ho, hp, hn]

/-! ## r 6.12: service on an agent of an overseas principal -/

/-- r 6.12(1)–(2): an application to serve on the defendant's agent. -/
structure AgentApplication where
  /-- (1)(a) the defendant is out of the jurisdiction. -/
  defendantOutOfJurisdiction : Bool
  /-- (1)(b) the contract was entered into within the jurisdiction with or
  through the agent. -/
  contractMadeWithinThroughAgent : Bool
  /-- (1)(c) the agent's authority has not been terminated, or the agent is
  still in business relations with the defendant. -/
  agentStillConnected : Bool
  /-- (2)(a)(i) evidence of the contract and where it was made. -/
  evidenceContract : Bool
  /-- (2)(a)(ii) evidence that the principal was and is out of the jurisdiction. -/
  evidencePrincipalAbroad : Bool
  /-- (2)(a)(iii) evidence why service out cannot be effected. -/
  evidenceWhyNotServeOut : Bool
  deriving DecidableEq, Repr

/-- r 6.12(1)–(2): when the court has power to permit service on the agent.
(r 6.12(2)(b): the application may be made without notice.) -/
abbrev AgentApplication.courtMayPermit (a : AgentApplication) : Prop :=
  a.defendantOutOfJurisdiction = true ∧ a.contractMadeWithinThroughAgent = true ∧
    a.agentStillConnected = true ∧ a.evidenceContract = true ∧
    a.evidencePrincipalAbroad = true ∧ a.evidenceWhyNotServeOut = true

/-- r 6.12(3)–(4): an order under r 6.12. -/
structure AgentOrder where
  /-- (3) the period (in days) within which the defendant must respond to
  the particulars of claim. -/
  responsePeriod : Option Nat
  /-- (4)(a) application notice and order served on the agent with the
  claim form. -/
  servedOnAgentWithClaimForm : Bool
  /-- (4)(b) copies sent to the defendant (unless the court orders otherwise). -/
  copiesSentToDefendant : Bool
  courtDispensedCopies : Bool
  deriving DecidableEq, Repr

/-- r 6.12(3): the order must state the response period. -/
abbrev AgentOrder.valid (o : AgentOrder) : Prop := o.responsePeriod.isSome = true

/-- r 6.12(4): the claimant has done what the order requires. -/
abbrev AgentOrder.complied (o : AgentOrder) : Prop :=
  o.servedOnAgentWithClaimForm = true ∧
    (o.copiesSentToDefendant = true ∨ o.courtDispensedCopies = true)

/-! ## r 6.13: children and protected parties -/

/-- The defendant's capacity status (r 21.1 meanings). -/
inductive Capacity
  | adult
  | child
  | protectedParty
  deriving DecidableEq, Repr

/-- r 6.13(1)–(2): the persons on whom the claim form may be served. -/
inductive Recipient613
  | defendantThemself
  | parentOrGuardian
  /-- An adult with whom the child or protected party resides or in whose
  care they are. -/
  | adultCarer
  /-- r 6.13(2)(a): attorney under a registered EPA, donee of an LPA, or
  Court of Protection deputy. -/
  | authorisedPerson
  deriving DecidableEq, Repr

/-- Facts for r 6.13. A child who is also a protected party is recorded as
`protectedParty` (r 6.13(1) covers only a child "who is not also a
protected party"). -/
structure IncapacityFacts where
  capacity : Capacity
  hasParentOrGuardian : Bool
  hasAuthorisedPerson : Bool
  /-- r 6.13(7): a r 21.2(3) order lets the child conduct proceedings
  without a litigation friend. -/
  order212_3 : Bool := false
  /-- r 6.13(4): the court has permitted service on someone else, or on the
  child or protected party. -/
  order613_4 : Option Recipient613 := none
  deriving DecidableEq, Repr

/-- r 6.13: may the claim form be served on `r`? -/
def recipient613Ok (f : IncapacityFacts) (r : Recipient613) : Bool :=
  f.order613_4 == some r ||
  match f.capacity with
  | .adult => r == .defendantThemself
  | .child =>
      if f.order212_3 then r == .defendantThemself
      else if f.hasParentOrGuardian then r == .parentOrGuardian
      else r == .adultCarer
  | .protectedParty =>
      if f.hasAuthorisedPerson then r == .authorisedPerson else r == .adultCarer

/-- r 6.13(1)(a): a child with a parent is not properly served by serving
the child, absent a r 6.13(4) order or a r 21.2(3) order. (r 6.13(6) lets
the court treat it as good service after the event.) -/
theorem child_not_served_directly (f : IncapacityFacts) (hc : f.capacity = .child)
    (hp : f.hasParentOrGuardian = true) (h21 : f.order212_3 = false)
    (ho : f.order613_4 = none) : recipient613Ok f .defendantThemself = false := by
  simp [recipient613Ok, hc, hp, h21, ho]

/-! ## r 6.15: alternative method or place -/

/-- r 6.15(1)–(3): an application for alternative service.

[QA r6-15-2] r 6.15(2) reads "the court may order that steps already taken
to bring the claim form to the attention of the defendant by an alternative
method or at an alternative place is good service". The subject "steps" is
plural and the verb "is" singular. justice.gov.uk has the same words. The
meaning is not affected. -/
structure AlternativeServiceApplication where
  /-- (1) there is a good reason to authorise service by a method or at a
  place not otherwise permitted. -/
  goodReason : Bool
  /-- (3)(a) the application is supported by evidence. -/
  evidence : Bool
  /-- (2) the order sought is retrospective: that steps already taken are
  good service. -/
  retrospective : Bool
  deriving DecidableEq, Repr

/-- r 6.15: when the power to order alternative service exists (prospective
or, under (2), retrospective). The court then has a discretion. -/
abbrev AlternativeServiceApplication.courtMayOrder (a : AlternativeServiceApplication) : Prop :=
  a.goodReason = true ∧ a.evidence = true

/-- r 6.15(4): an order for alternative service. -/
structure AlternativeServiceOrder where
  methodOrPlaceSpecified : Bool
  deemedServed : Option Date
  /-- Periods (in days) for (i) acknowledgment, (ii) admission, (iii) defence. -/
  aosPeriod : Option Nat
  admissionPeriod : Option Nat
  defencePeriod : Option Nat
  deriving DecidableEq, Repr

/-- r 6.15(4): the order must specify all of (a), (b) and (c).

Modelling choice: (c) is read as requiring all three periods although the
rule joins them with "or". -/
abbrev AlternativeServiceOrder.valid (o : AlternativeServiceOrder) : Prop :=
  o.methodOrPlaceSpecified = true ∧ o.deemedServed.isSome = true ∧
    o.aosPeriod.isSome = true ∧ o.admissionPeriod.isSome = true ∧
    o.defencePeriod.isSome = true

/-! ## r 6.16: dispensing with service -/

/-- r 6.16: an application to dispense with service of the claim form. -/
structure DispenseApplication where
  /-- (1) exceptional circumstances. -/
  exceptionalCircumstances : Bool
  /-- (2)(a) supported by evidence. -/
  evidence : Bool
  deriving DecidableEq, Repr

/-- r 6.16: the power exists only in exceptional circumstances, on evidence;
the application may be made at any time and without notice. -/
abbrev DispenseApplication.courtMayDispense (a : DispenseApplication) : Prop :=
  a.exceptionalCircumstances = true ∧ a.evidence = true

/-! ## r 6.17: notice and certificate of service -/

/-- r 6.17(2): facts about a claimant-served claim form. -/
structure CertificateFacts where
  /-- r 6.17(1)–(2): who served the claim form. -/
  claimantServed : Bool
  /-- The date of service of the particulars of claim. -/
  particularsServed : Date
  /-- When (if ever) the certificate of service was filed. -/
  certificateFiled : Option Date
  /-- The date by which every defendant had filed an acknowledgment of
  service (`none` if some defendant has not). -/
  allAoSFiledBy : Option Date
  deriving DecidableEq, Repr

/-- r 6.17(2)(a): the last day for filing the certificate (21 days after
service of the particulars; r 2.8 clear days). -/
def certificateDeadline (particularsServed : Date) : Date := particularsServed + 21

/-- r 6.17(2)(a): has the claimant complied with the certificate duty?
The duty is met if the court served the claim form, or all defendants
acknowledged service within 21 days, or the certificate was filed within 21
days. -/
def CertificateFacts.complied (cal : Calendar) (c : CertificateFacts) : Bool :=
  !c.claimantServed ||
    c.allAoSFiledBy.any (fun d => decide (withinDaysAfter cal 21 c.particularsServed d)) ||
    c.certificateFiled.any (fun d => decide (withinDaysAfter cal 21 c.particularsServed d))

/-- r 6.17(2)(b): no default judgment under Part 12 unless a certificate has
been filed, where the claimant served. -/
def CertificateFacts.defaultJudgmentNotBarred (c : CertificateFacts) : Bool :=
  !c.claimantServed || c.certificateFiled.isSome

/-- r 6.17(2)(b): a claimant who served and filed no certificate can never
get default judgment. -/
theorem no_certificate_no_default (c : CertificateFacts) (hs : c.claimantServed = true)
    (hn : c.certificateFiled = none) : c.defaultJudgmentNotBarred = false := by
  simp [CertificateFacts.defaultJudgmentNotBarred, hs, hn]

/-- r 6.17(2)(a) read with r 2.8: filing the certificate on day `d` is in
time iff it is between service of the particulars and 21 days later. -/
theorem certificate_in_time_iff (cal : Calendar) (ps d : Date) :
    withinDaysAfter cal 21 ps d ↔ ps.num ≤ d.num ∧ d.num ≤ (certificateDeadline ps).num := by
  rw [withinDaysAfter_long cal (by decide)]
  simp [certificateDeadline]

/-- r 6.17(3)(b): the details to be certified for each method. -/
inductive CertifiedDetail
  | dateOfPersonalService
  | dateOfPostingOrHandingToProvider
  | dateDeliveredOrLeft
  | dateTransmissionCompleted
  | dateSent
  | asCourtRequires
  deriving DecidableEq, Repr

/-- r 6.17(3)(b), the table. The table has six rows (personal service; first
class post, document exchange or other next-business-day service; delivery
to or leaving at a permitted place; fax; other electronic method;
alternative method or place) and no row for service by a method permitted
under the Companies Act 2006 (r 6.3(2)(b), (3)(b)), so the result there is
`none`. -/
def certifiedDetail617 : ClaimFormRoute → Option CertifiedDetail
  | .method .personal => some .dateOfPersonalService
  | .method .firstClassPost => some .dateOfPostingOrHandingToProvider
  | .method .documentExchange => some .dateOfPostingOrHandingToProvider
  | .method .leavingAtPlace => some .dateDeliveredOrLeft
  | .method .fax => some .dateTransmissionCompleted
  | .method .otherElectronic => some .dateSent
  | .courtAuthorised => some .asCourtRequires
  | .companiesAct => none

/-- r 6.17(3)(b): every r 6.3(1) method, and an alternative method under
r 6.15, has a row in the table; only the Companies Act route has none. -/
theorem certifiedDetail617_none_iff (r : ClaimFormRoute) :
    certifiedDetail617 r = none ↔ r = .companiesAct := by
  cases r with
  | method m => cases m <;> simp [certifiedDetail617]
  | courtAuthorised => simp [certifiedDetail617]
  | companiesAct => simp [certifiedDetail617]

/-- r 6.17(3)(a): where rr 6.7–6.10 applies the certificate must also state
the category of address at which the claimant believes it served. -/
def certificateNeedsAddressCategory (t : Target) : Bool :=
  match t with
  | .personally _ => false
  | _ => true

/-! ## rr 6.18–6.19: returned post and bailiff non-service -/

/-- r 6.18(2): a claim form served by the court by post and returned is
nonetheless deemed served unless the defendant's address on the claim form
is not the relevant address under rr 6.7–6.10. -/
def deemedServedDespiteReturn (addressIsRelevant : Bool) : Bool := addressIsRelevant

/-- r 6.19 (structural): the court notifies the claimant where its bailiff
could not serve. -/
structure BailiffNonService where
  bailiffToServe : Bool
  unableToServe : Bool
  deriving DecidableEq, Repr

def BailiffNonService.courtNotifies (b : BailiffNonService) : Bool :=
  b.bailiffToServe && b.unableToServe

/-- r 6.4(4) with r 6.18: after a returned-post notice the court will not try
again, even though the claim form may be deemed served. -/
theorem no_second_attempt (f : WhoServesFacts) (s619 : Bool) :
    courtWillTryToServe f true s619 = false := by
  simp [courtWillTryToServe]

/-! ## Worked dates (r 6.14 with r 6.17) -/

/-- A claim form whose r 7.5 step was completed on Friday 6 December 2024 is
deemed served on Tuesday 10 December 2024 (r 6.14). -/
example : deemedServiceClaimForm Calendar.englandWales (Date.ofYMD 2024 12 6)
    = some (Date.ofYMD 2024 12 10) := by decide

/-- Where the particulars are served on 10 December 2024, the r 6.17(2)(a)
certificate is due by 31 December 2024. -/
example : certificateDeadline (Date.ofYMD 2024 12 10) = Date.ofYMD 2024 12 31 := by decide

end Part06
end CPR
