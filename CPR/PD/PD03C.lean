import CPR.Part03.Main
import CPR.Part23.Main
import CPR.Part52.Appeal
import CPR.Part02.Interpretation

/-!
# Practice Direction 3C: Civil Restraint Orders

Supplements CPR r 3.11.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part03/pd_part03c>,
page "Updated: Sunday, 1 October 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para     | Subject                                                        | Status |
|----------|----------------------------------------------------------------|--------|
| 1        | Scope; the TWM duties in rr 3.3(9), 3.4(6), 23.12, 52.20(6)    | formalised (linked to `Part03.twmDuties`, `Part23.ApplicationOrder`, `Part52.TWMOrder`) |
| 2.1–2.9  | Limited civil restraint orders                                 | formalised |
| 3.1–3.11 | Extended civil restraint orders                                 | formalised (whether a claim or application concerns a matter related to the proceedings, para 3.2(1), is an input) |
| 4.1–4.11 | General civil restraint orders                                 | formalised |
| 5.1–5.3  | Applications by other parties; Part 23; specimen orders        | formalised |
| Forms    | N19, N19A, N19B                                                | structural |

Counts: 5 formalised, 0 partial, 1 structural, 0 omitted.

## Source check

The rules cited (rr 3.3(9), 3.4(6), 3.11, 23.12, 52.20(6), Part 23) are
current on legislation.gov.uk to 14 December 2026; the three kinds of order
are defined in r 2.3(1) (`Part02.CivilRestraintOrder`). Point in the text:

* [QA pd03c-para4-2] Para 4.2(1)(c) restrains a party subject to a general
  civil restraint order made by a Designated Civil Judge in "the County
  Court identified in the order". Since 22 April 2014 there is one County
  Court, so there is nothing to identify; the corresponding words of
  para 3.2(1)(c), for an extended order, are "the County Court"
  (`restrainedIn`).

r 2.8 applies to the notice period in paras 2.5(2), 3.5(2) and 4.5(2): 7 days
is more than 5 days, so weekends and bank holidays count (r 2.8(4)).
-/

namespace CPR
namespace PD03C

open Date Part02 Calendar

/-- The three kinds of order (r 2.3(1); para 1(a)–(c)). -/
abbrev Kind := CivilRestraintOrder

/-! ## Para 1: scope -/

/-- Para 1 and r 3.4(6): when the court strikes out a claimant's statement
of case as totally without merit, it must consider making a civil restraint
order. -/
theorem strike_out_triggers_consideration :
    Part03.TWMDuty.considerCRO ∈ Part03.twmDuties .strikeOutClaimant true := by decide

/-- Para 1 and r 23.12: an order dismissing an application as totally
without merit that complies with the rule shows that the court considered a
civil restraint order. -/
theorem dismissal_triggers_consideration (o : Part23.ApplicationOrder) (hd : o.dismissed = true)
    (ht : o.courtConsidersTotallyWithoutMerit = true) (h : o.complies = true) :
    o.consideredCRO = true :=
  (Part23.twm_duties o hd ht h).2

/-- Para 1 and r 52.20(6): the same in the appeal court. -/
theorem appeal_dismissal_triggers_consideration (o : Part52.TWMOrder)
    (hd : o.disposal = .dismissAppeal) (ht : o.consideredTWM = true) (h : o.complies = true) :
    o.consideredCRO = true :=
  (Part52.twm_dismissal_duties o hd ht h).2

/-! ## Who may make an order, and when -/

/-- The judges named in paras 2.1, 2.7, 3.1, 3.7, 4.1 and 4.7. -/
inductive Judge
  | courtOfAppeal
  | highCourt
  | master
  /-- A Designated Civil Judge or their appointed deputy, in the County
  Court. -/
  | designatedCivilJudge
  /-- Any other judge (a Circuit Judge or District Judge, for example). -/
  | other
  deriving DecidableEq, Repr

/-- The litigant's record of claims and applications that are totally
without merit. -/
structure Record where
  /-- Para 2.1: the number of applications made that are totally without
  merit. -/
  twmApplications : Nat
  /-- Para 3.1: the party has persistently issued claims or made
  applications that are totally without merit. -/
  persistent : Bool
  /-- Para 4.1: an extended order would not be sufficient or appropriate. -/
  extendedInsufficient : Bool
  deriving DecidableEq, Repr

/-- Paras 2.1, 3.1 and 4.1: who may make each kind of order. A limited order
may be made by "a judge of any court". -/
def mayMake : Kind → Judge → Bool
  | .limited, _ => true
  | _, .courtOfAppeal | _, .highCourt | _, .designatedCivilJudge => true
  | _, _ => false

/-- Paras 2.1, 3.1 and 4.1: the condition on the party's record.

Modelling choice: para 4.1 ("persists in issuing claims or making
applications which are totally without merit") is read as the same
persistence as para 3.1, with the addition that an extended order would not
be sufficient or appropriate. -/
def recordSuffices : Kind → Record → Bool
  | .limited, r => decide (2 ≤ r.twmApplications)
  | .extended, r => r.persistent
  | .general, r => r.persistent && r.extendedInsufficient

/-- Paras 2–4: the power to make the order exists. -/
abbrev powerExists (k : Kind) (j : Judge) (r : Record) : Prop :=
  mayMake k j = true ∧ recordSuffices k r = true

/-- Para 2.1: one application totally without merit is never enough for a
limited order. -/
theorem one_application_not_enough (j : Judge) (r : Record) (h : r.twmApplications = 1) :
    ¬ powerExists .limited j r := by
  simp [powerExists, recordSuffices, h]

/-- Where the power to make a general order exists, so does the power to make
an extended order (for the same judge). -/
theorem general_implies_extended (j : Judge) (r : Record) (h : powerExists .general j r) :
    powerExists .extended j r := by
  obtain ⟨hm, hr⟩ := h
  refine ⟨?_, ?_⟩
  · cases j <;> simp_all [mayMake]
  · simp_all [recordSuffices]

/-- Paras 3.11 and 4.11: a Master or District Judge, or a Circuit Judge, who
considers an extended or general order appropriate must transfer the
proceedings: in the High Court to a High Court judge, in the County Court to
the Designated Civil Judge. -/
def transferTo (inHighCourt : Bool) : Judge := if inHighCourt then .highCourt else .designatedCivilJudge

/-- The judge to whom the proceedings are transferred always has power to
make an extended or general order. -/
theorem transferee_has_power (hc : Bool) (k : Kind) (hk : k ≠ .limited) :
    mayMake k (transferTo hc) = true := by
  cases hc <;> cases k <;> simp_all [mayMake, transferTo]

/-! ## The effect of an order -/

/-- Paras 3.2(1) and 4.2(1): the courts in which the party is restrained. -/
inductive Courts
  | anyCourt
  | highCourtOrCountyCourt
  | countyCourt
  /-- Para 2.9(1): the proceedings in which a limited order is made. -/
  | theseProceedings
  deriving DecidableEq, Repr

/-- Paras 2.2(1), 3.2(1)(a)–(c), 4.2(1)(a)–(c): where the restraint
applies, unless the court otherwise orders.

An extended order restrains only claims and applications "concerning any
matter involving or relating to or touching upon or leading to the
proceedings in which the order is made" (para 3.2(1)); a general order
restrains "any claim" and "any application" (para 4.2(1)). This function
gives the courts only; whether a step is within the subject matter
restrained is the `restrained` input of `automaticallyDisposed`.

[QA pd03c-para4-2] For a general order made by a Designated Civil Judge
para 4.2(1)(c) says "the County Court identified in the order". There is one
County Court, so this is read as the County Court, as for an extended order
under para 3.2(1)(c). -/
def restrainedIn : Kind → Judge → Courts
  | .limited, _ => .theseProceedings
  | _, .courtOfAppeal => .anyCourt
  | _, .highCourt => .highCourtOrCountyCourt
  | _, _ => .countyCourt

/-- An order made by a judge of the Court of Appeal restrains the party in
every court. -/
theorem court_of_appeal_any_court (k : Kind) (hk : k ≠ .limited) :
    restrainedIn k .courtOfAppeal = .anyCourt := by
  cases k <;> simp_all [restrainedIn]

/-- Paras 2.3(1), 3.3(1) and 4.3(1): a claim or application made without
the permission required is dismissed or struck out automatically, without a
further order and without the other party having to respond. -/
def automaticallyDisposed (restrained permissionObtained : Bool) : Bool :=
  restrained && !permissionObtained

/-! ## Permission applications -/

/-- Paras 2.4–2.6, 3.4–3.6, 4.4–4.6: an application for permission under
the order (to make an application, issue a claim, or apply to amend or
discharge the order). -/
structure PermissionApplication where
  /-- The day the notice of the application was served on the other party. -/
  noticeServed : Date
  /-- (1) the notice sets out the nature and grounds of the application. -/
  noticeSetsOutGrounds : Bool
  /-- (2) the last day the notice gives the other party to respond. -/
  respondBy : Date
  /-- Paras 2.6(1), 3.6(1), 4.6(1): the application is in writing. -/
  inWriting : Bool
  /-- (2) it includes the other party's written response, if any. -/
  includesResponse : Bool
  deriving DecidableEq, Repr

/-- Paras 2.5(2), 3.5(2), 4.5(2): the notice gives at least 7 days in which
to respond.

Modelling choice: the 7 days run from the day after service (r 2.8(3));
the notice complies if the last day it allows for a response is at least
the 7th day after service. -/
def PermissionApplication.noticePeriodOk (a : PermissionApplication) : Bool :=
  decide (a.noticeServed.num + 7 ≤ a.respondBy.num)

/-- The procedural requirements of the permission application. -/
def PermissionApplication.complies (a : PermissionApplication) : Bool :=
  a.noticeSetsOutGrounds && a.noticePeriodOk && a.inWriting && a.includesResponse

/-- Paras 2.6(3), 3.6(3), 4.6(3), and 2.8, 3.8, 4.8: permission applications,
and applications for permission to appeal a refusal, are decided without a
hearing. -/
def decidedWithoutHearing : Bool := true

/-- Paras 2.3(2), 2.7, 3.3(2), 3.7, 4.3(2), 4.7: the judges who may direct
that a further permission application that is totally without merit will be
dismissed finally, without a right of appeal. A Master may do so only for a
limited order. -/
def mayDirectFinality : Kind → Judge → Bool
  | _, .courtOfAppeal | _, .highCourt | _, .designatedCivilJudge => true
  | .limited, .master => true
  | _, _ => false

theorem master_only_limited :
    mayDirectFinality .limited .master = true ∧ mayDirectFinality .extended .master = false
      ∧ mayDirectFinality .general .master = false := ⟨rfl, rfl, rfl⟩

/-! ## Duration -/

/-- Paras 2.9(2), 3.9(1), 3.10, 4.9(1), 4.10: how long an order lasts. -/
inductive Duration
  /-- Para 2.9(2): a limited order lasts for the proceedings, unless the court
  otherwise orders. -/
  | forTheProceedings
  /-- Paras 3.9(1), 4.9(1): a specified period ending on `ends`. -/
  | specified (ends : Date)
  deriving DecidableEq, Repr

/-- Paras 3.9(1), 4.9(1): a specified period may not exceed 3 years.

Modelling choice: 3 years from the day the order is made is read as 36
months by the corresponding-date rule (`Date.addMonths`). -/
def withinThreeYears (made ends : Date) : Bool := decide (ends.num ≤ (made.addMonths 36).num)

/-- Paras 2.9, 3.9, 4.9: the duration is of the right kind for the order.
A limited order lasts for the proceedings "unless the court otherwise
orders" (para 2.9(2)), so the court may give it a specified period, and
para 2.9 sets no maximum. An extended or general order must be for a
specified period of not more than 3 years. -/
def durationOk (k : Kind) (made : Date) : Duration → Bool
  | .forTheProceedings => k == .limited
  | .specified ends => k == .limited || withinThreeYears made ends

/-- Paras 3.10, 4.10: an extension may not exceed 3 years on any occasion.

Modelling choice: the extension is measured from the end of the current
period; paras 3.10 and 4.10 do not say from when it runs. -/
def extensionOk (currentEnd newEnd : Date) : Bool := withinThreeYears currentEnd newEnd

/-! ## Para 5: general -/

/-- Paras 5.1–5.2: an application by another party for a civil restraint
order. -/
structure OrderApplication where
  /-- Para 5.1: the applicant is another party to the proceedings. -/
  byOtherParty : Bool
  /-- Para 5.2: made under Part 23, unless the court otherwise directs. -/
  part23OrDirected : Bool
  /-- Para 5.2: the kind of order sought is specified. -/
  kindSpecified : Option Kind
  deriving DecidableEq, Repr

def OrderApplication.complies (a : OrderApplication) : Bool :=
  a.byOtherParty && a.part23OrDirected && a.kindSpecified.isSome

/-- Para 5.3: the specimen orders annexed to the practice direction. -/
def specimenForm : Kind → String
  | .limited => "N19"
  | .extended => "N19A"
  | .general => "N19B"

/-! ## Dated examples -/

abbrev ymd := Date.ofYMD

/-- An extended order made on Monday 15 March 2027 may run to 15 March 2030,
not beyond. -/
example : durationOk .extended (ymd 2027 3 15) (.specified (ymd 2030 3 15)) = true := by decide
example : durationOk .extended (ymd 2027 3 15) (.specified (ymd 2030 3 16)) = false := by decide

/-- Para 2.9(2): where the court otherwise orders, a limited order may have
a specified period; an extended order may not last for "the duration of the
proceedings". -/
example : durationOk .limited (ymd 2027 3 15) (.specified (ymd 2031 3 15)) = true ∧
    durationOk .extended (ymd 2027 3 15) .forTheProceedings = false := by decide

/-- An order made on 29 February 2028 may run to 28 February 2031 (there is
no 29 February 2031). -/
example : durationOk .general (ymd 2028 2 29) (.specified (ymd 2031 2 28)) = true := by decide
example : durationOk .general (ymd 2028 2 29) (.specified (ymd 2031 3 1)) = false := by decide

/-- Notice of a permission application served on Friday 5 March 2027 must
allow a response until at least Friday 12 March 2027. -/
example : (PermissionApplication.mk (ymd 2027 3 5) true (ymd 2027 3 12) true true).complies = true := by
  decide
example : (PermissionApplication.mk (ymd 2027 3 5) true (ymd 2027 3 11) true true).complies = false := by
  decide

end PD03C
end CPR
