import CPR.Part56.Main

/-!
# Practice Direction 56A: Renting Homes (Wales) claims

Supplements CPR Part 56, Section III (rr 56.5–56.7; r 56.7 allows a
practice direction to provide for Renting Homes (Wales) claims).

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part56/practice-direction-56a-renting-homes-wales-claims>,
page "Updated: Thursday, 17 November 2022", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para     | Subject                                                       | Status |
|----------|---------------------------------------------------------------|--------|
| 1.1–1.2  | Definitions; claims outside Section III of Part 56            | formalised (linked to r 56.5) |
| 2.1      | Permission to make an out of time application                 | formalised |
| 2.2–2.6  | County Court or High Court                                    | formalised |
| 3.1      | Contents of every claim form                                  | formalised |
| 4.1–4.15 | Particular applications under the 2016 Act                    | formalised |

Counts: 5 formalised, 0 partial, 0 structural, 0 omitted.

## Source check

The rules cited (r 56.5, Section III of Part 56, Part 7) exist and say what
the practice direction attributes to them, on legislation.gov.uk to
14 December 2026. Points in the text:

* [QA pd56a-para3-1-4-13] Para 3.1(a) is printed "(a )the dwelling", and
  para 4.13(a) "(a)t he amount": a space is out of place in each.
* [QA pd56a-para2] Para 2.2 says "the county court" where para 2.3 says
  "the County Court", and para 2.1(3) says "as part of substantive claim",
  without "the".

Para 2.6 refers to a Property, Trusts and Probate List of the Business and
Property Division, the Division created on 1 October 2026 (Part 57A).
-/

namespace CPR
namespace PD56A

open Date Part02 Calendar

/-! ## Para 1: scope -/

/-- Para 1.2 with r 56.5(1)(b): a claim for possession, a prohibited conduct
standard contract order or damages for disrepair, made at the start of
proceedings, is outside Section III of Part 56 and follows its own
procedure. `Part56.RHWClaim.qualifies` decides whether a claim is within
Section III. -/
abbrev followsSectionIII (c : Part56.RHWClaim) : Prop := c.qualifies

/-- Para 1.2: a possession claim (not an s 78 appeal) never follows this
practice direction. -/
theorem possession_outside (c : Part56.RHWClaim) (h1 : c.possession = true)
    (h2 : c.appealS78 = false) : ¬ followsSectionIII c :=
  Part56.possession_excluded c h1 h2

/-! ## Para 2: starting the claim -/

/-- Para 2.1(1): the provisions of the 2016 Act under which permission to
make an application out of time may be sought. -/
inductive OutOfTimeProvision
  /-- (a) s 14(4). -/
  | s14_4
  /-- (b) Sch 2 para 16(4). -/
  | sch2para16_4
  /-- (c) Sch 4 para 5(4). -/
  | sch4para5_4
  /-- (d) Sch 7 para 6(4). -/
  | sch7para6_4
  deriving DecidableEq, Repr

/-- Para 2.1(2)–(3): how permission to apply out of time is sought. -/
inductive OutOfTimeRoute
  /-- (2) before the substantive application: by written request. -/
  | writtenRequest
  /-- (3) with the substantive application: as part of that claim, by its
  procedure. -/
  | withSubstantiveClaim
  deriving DecidableEq, Repr

def outOfTimeRoute (substantiveMadeAtSameTime : Bool) : OutOfTimeRoute :=
  if substantiveMadeAtSameTime then .withSubstantiveClaim else .writtenRequest

/-- Paras 2.4–2.5: the circumstances which may justify the High Court; value
alone does not normally do so. -/
structure HighCourtCircumstances where
  complicatedFacts : Bool
  importantLaw : Bool
  highValue : Bool
  deriving DecidableEq, Repr

def HighCourtCircumstances.listed (c : HighCourtCircumstances) : Bool :=
  c.complicatedFacts || c.importantLaw

theorem value_alone_not_listed : (HighCourtCircumstances.mk false false true).listed = false := rfl

/-- Para 2.2 with r 56.6: a County Court claim is made at any hearing centre
and sent to the centre serving the address of the dwelling
(`Part56.rhwCentres`). -/
theorem ends_at_dwelling_centre {α : Type} [DecidableEq α] (m s : α) :
    (Part56.rhwCentres m s).2 = s :=
  Part56.ends_up_at_local_centre m s

/-! ## Para 3: contents of every claim form -/

/-- Para 3.1: the claim form gives details of these matters. -/
structure ClaimForm where
  /-- (a) the dwelling. -/
  dwelling : Bool
  /-- (b) the current occupation contract, so far as the claimant can
  confirm it. -/
  contract : Bool
  /-- (c) any relevant notice. -/
  notices : Bool
  /-- (d) the provisions of the 2016 Act relied on. -/
  provisions : Bool
  deriving DecidableEq, Repr

def ClaimForm.complete (c : ClaimForm) : Bool := c.dwelling && c.contract && c.notices && c.provisions

/-! ## Para 4: particular claims -/

/-- Para 4: the applications and claims under the 2016 Act for which the
practice direction makes particular provision. -/
inductive Application
  /-- 4.1: s 14(2), review of a decision to give notice of a standard
  contract. -/
  | s14
  /-- 4.2: ss 34, 36, 37, declarations about contract terms. -/
  | s34to37
  /-- 4.3: s 44, return of security. -/
  | s44
  /-- 4.4: s 66, sub-holder ending the contract-holder's contract. -/
  | s66
  /-- 4.5: s 78, appeal about succession. -/
  | s78
  /-- 4.6: s 85, refusal of or conditions on consent. -/
  | s85
  /-- 4.7: s 87, compensation for failure to provide written statements. -/
  | s87
  /-- 4.8: s 140, joint contract-holder to join a transfer. -/
  | s140
  /-- 4.9: s 208, compensation for misrepresentation or concealment. -/
  | s208
  /-- 4.10: ss 222, 226, 228, remedies against the landlord. -/
  | s222to228
  /-- 4.11: Sch 2 para 16, review of an extension. -/
  | sch2para16
  /-- 4.12: Sch 4 para 5, review of extension of an introductory period. -/
  | sch4para5
  /-- 4.13: Sch 5 paras 2–3, deposit schemes. -/
  | sch5
  /-- 4.14: Sch 7 para 6, review of extension of a probation period. -/
  | sch7para6
  /-- 4.15: Sch 7 para 7, ending a probation period early. -/
  | sch7para7
  deriving DecidableEq, Repr

/-- The particular requirements of para 4. -/
inductive Requirement
  /-- A copy of the landlord's notice (4.1: s 13; 4.4: s 66(3) with proof
  of giving it to contract-holder and landlord; 4.11, 4.12, 4.14: notices of
  extension and after review). -/
  | landlordsNotice
  /-- Details of the provisions said not to be incorporated or modified
  (4.2). -/
  | termDetails
  /-- Details of the security and who holds it (4.3). -/
  | securityDetails
  /-- Details of the landlord (4.4). -/
  | landlordDetails
  /-- Details of successors and the landlord's reasons (4.5). -/
  | successors
  /-- Details of the request and the landlord's written reasons (4.6). -/
  | consentReasons
  /-- The rent and the compensation claimed (4.7). -/
  | rentAndCompensation
  /-- A copy of the contract, or its terms and the reason no copy is
  supplied (4.8). -/
  | contract
  /-- The grounds relied on (4.10, 4.13, 4.15). -/
  | grounds
  /-- Copies of notices under ss 220, 225 or 227 (4.10). -/
  | remedyNotices
  /-- The deposit paid (4.13). -/
  | deposit
  /-- The s 116 order, and the lack of social support where Sch 7
  para 7(3)(b) is relied on (4.15). -/
  | probationEvidence
  deriving DecidableEq, Repr

/-- Para 4: what each application requires. -/
def requirements : Application → List Requirement
  | .s14 => [.landlordsNotice]
  | .s34to37 => [.termDetails]
  | .s44 => [.securityDetails]
  | .s66 => [.landlordDetails, .landlordsNotice]
  | .s78 => [.successors]
  | .s85 => [.consentReasons]
  | .s87 => [.rentAndCompensation]
  | .s140 => [.contract]
  | .s208 => []
  | .s222to228 => [.grounds, .remedyNotices]
  | .sch2para16 => [.landlordsNotice]
  | .sch4para5 => [.landlordsNotice]
  | .sch5 => [.deposit, .grounds]
  | .sch7para6 => [.landlordsNotice]
  | .sch7para7 => [.grounds, .probationEvidence]

/-- A claim meets para 4 if it supplies everything the application requires. -/
def meetsPara4 (a : Application) (supplied : List Requirement) : Bool :=
  (requirements a).all (supplied.contains ·)

/-- Paras 4.7, 4.9 and 4.13: the claims that should normally be started
under Part 7 (a claim under s 208 only where it is not made in the original
proceedings). Paras 4.1–4.15 name no procedure for the other
applications. -/
def normallyPart7 (a : Application) (s208InOriginalProceedings : Bool) : Bool :=
  match a with
  | .s87 => true
  | .sch5 => true
  | .s208 => !s208InOriginalProceedings
  | _ => false

/-- Every review of a landlord's decision under the 2016 Act needs a copy of
the landlord's notice. -/
theorem reviews_need_notice :
    ∀ a ∈ [Application.s14, .sch2para16, .sch4para5, .sch7para6],
      Requirement.landlordsNotice ∈ requirements a := by decide

/-- A deposit scheme application without the amount of the deposit does not
meet para 4.13. -/
example : meetsPara4 .sch5 [.grounds] = false := rfl

/-- The out of time provisions of para 2.1 are those of the review
applications in paras 4.1, 4.11, 4.12 and 4.14. -/
def outOfTimeApplication : OutOfTimeProvision → Application
  | .s14_4 => .s14
  | .sch2para16_4 => .sch2para16
  | .sch4para5_4 => .sch4para5
  | .sch7para6_4 => .sch7para6

theorem out_of_time_applications_need_notice (p : OutOfTimeProvision) :
    Requirement.landlordsNotice ∈ requirements (outOfTimeApplication p) := by
  cases p <;> decide

end PD56A
end CPR
