import CPR.Part73.Main

/-!
# CPR Part 73 (continued): further consideration, discharge and sale (rr 73.10–73.10C)

Continues `CPR/Part73/Main.lean`, whose module docstring has the rule-status
table for the whole Part, the sources and the statutory context (Charging
Orders Act 1979 ss 1(6)–(8), 3(4A)–(4E); S.I. 2013/491).
-/

namespace CPR
namespace Part73

open Date Calendar Part02

/-! ## r 73.10: further consideration on the paper track -/

/-- A person served under r 73.7 on the paper track. -/
structure Servee where
  person : Person
  servedOn : Date
  /-- The date written evidence of objection was filed and served, if any. -/
  objected : Option Date
  deriving DecidableEq, Repr

/-- r 73.10(2): an objection must be filed and served not later than 28 days
after service on the objector of the application notice and interim order. -/
abbrev objectionInTime (servedOn objected : Date) : Prop :=
  objected.num ≤ servedOn.num + 28

/-- For an objection made after service, "not later than 28 days after"
coincides with "within 28 days after" under r 2.8. -/
theorem objectionInTime_iff (cal : Calendar) (s o : Date) (h : s ≤ o) :
    objectionInTime s o ↔ withinDaysAfter cal 28 s o := by
  rw [withinDaysAfter_long cal (by decide)]
  simp only [objectionInTime, Date.le_iff] at h ⊢
  omega

/-- The day number of the last service on anyone. -/
def lastServed : List Servee → Nat
  | [] => 0
  | s :: ss => max s.servedOn.num (lastServed ss)

theorem le_lastServed {ss : List Servee} {s : Servee} (h : s ∈ ss) :
    s.servedOn.num ≤ lastServed ss := by
  induction ss with
  | nil => cases h
  | cons t ts ih =>
    simp only [lastServed]
    rcases List.mem_cons.mp h with rfl | h
    · exact Nat.le_max_left _ _
    · exact Nat.le_trans (ih h) (Nat.le_max_right _ _)

theorem lastServed_le {ss : List Servee} {n : Nat} (h : ∀ s ∈ ss, s.servedOn.num ≤ n) :
    lastServed ss ≤ n := by
  induction ss with
  | nil => exact Nat.zero_le _
  | cons t ts ih =>
    simp only [lastServed]
    exact Nat.max_le.mpr ⟨h t List.mem_cons_self,
      ih (fun s hs => h s (List.mem_cons_of_mem _ hs))⟩

/-- r 73.10(4)(b), (6): the last day of the period for objections by the last
person served. -/
def periodEnd (ss : List Servee) : Date := ⟨lastServed ss + 28⟩

/-- The day number of the latest objection (0 if none). -/
def lastObjection : List Servee → Nat
  | [] => 0
  | s :: ss => max (match s.objected with | some d => d.num | none => 0) (lastObjection ss)

/-- r 73.10(3)–(4): the day the matter must be transferred to the home court
for a hearing, if anyone has objected. It is the earlier of the day by which all
persons served have objected and the expiry of the last objection period.

Modelling choice: a period "expires" at the end of its last day, so
transfer under (4)(b) is on the day after `periodEnd`. -/
def transferDay (ss : List Servee) : Option Date :=
  if ss.any (fun s => s.objected.isSome) then
    let expiry := (periodEnd ss).succ
    if ss.all (fun s => s.objected.isSome) then
      some ⟨min (lastObjection ss) expiry.num⟩
    else some expiry
  else none

/-- r 73.10(4): transfer never waits beyond the expiry of the last
objection period. -/
theorem transfer_by_expiry (ss : List Servee) (t : Date) (h : transferDay ss = some t) :
    t.num ≤ (periodEnd ss).num + 1 := by
  unfold transferDay at h
  split at h
  · split at h
    · cases h; exact Nat.min_le_right _ _
    · cases h; exact Nat.le_refl _
  · cases h

/-- r 73.10(3): with no objection there is no transfer. -/
theorem no_objection_no_transfer (ss : List Servee) (h : ∀ s ∈ ss, s.objected = none) :
    transferDay ss = none := by
  have : ss.any (fun s => s.objected.isSome) = false := by
    rw [List.any_eq_false]
    intro s hs
    simp [h s hs]
  simp [transferDay, this]

/-- r 73.10(6): without a transfer, the application is considered by a judge
or legal adviser only after the last objection period has expired. -/
abbrev mayConsiderOnPaper (ss : List Servee) (d : Date) : Prop :=
  transferDay ss = none ∧ (periodEnd ss).num < d.num

/-- No final charging order can be made on the paper track earlier than the
29th day after the interim order, because every objection period is 28 days from a
service that cannot precede the order. -/
theorem paper_final_not_before_day_29 (made : Date) (ss : List Servee) (s : Servee)
    (hs : s ∈ ss) (hafter : made ≤ s.servedOn) (d : Date) (h : mayConsiderOnPaper ss d) :
    made.num + 29 ≤ d.num := by
  have h1 := le_lastServed hs
  have h2 := h.2
  simp only [periodEnd] at h2
  simp only [Date.le_iff] at hafter
  omega

/-- If everyone was served within the 21 days of r 73.7(1), the last
objection period ends no later than the 49th day after the interim order. -/
theorem periodEnd_le_49 (cal : Calendar) (made : Date) (ss : List Servee)
    (h : ∀ s ∈ ss, paperServiceInTime cal made s.servedOn) :
    (periodEnd ss).num ≤ made.num + 49 := by
  have : lastServed ss ≤ made.num + 21 :=
    lastServed_le (fun s hs => ((paperService_iff cal made s.servedOn).mp (h s hs)).2)
  simp only [periodEnd]
  omega

/-! ### r 73.10(6A)–(7): who may decide what -/

/-- The orders available on further consideration (r 73.10(6A), (7)). -/
inductive Decision
  /-- (7)(a) / (6A)(a): final order; `modified` is true if the charge is
  modified other than in the amount secured. -/
  | finalOrder (modified : Bool)
  /-- (7)(b) / (6A)(b). -/
  | dischargeAndDismiss
  /-- (7)(c). -/
  | decideIssues
  /-- (7)(d). -/
  | directTrial
  /-- (7)(e). -/
  | otherOrder
  /-- (6A)(c), (6B)(b). -/
  | referToJudge
  /-- (6B)(a). -/
  | unlessOrder
  deriving DecidableEq, Repr

/-- r 73.10(6A)–(6B): what a legal adviser may do. Where (6B) applies the
adviser must make an unless order or refer to a judge. -/
abbrev legalAdviserMay (sixB applicantRequested : Bool) : Decision → Prop
  | .unlessOrder => sixB = true
  | .referToJudge => True
  | .finalOrder m => sixB = false ∧ m = false
  | .dischargeAndDismiss => sixB = false ∧ applicantRequested = true
  | _ => False

/-- r 73.10(7): what the judge may do (the r 73.10(7) list; an unless order
is "such other order as the court considers appropriate"). -/
abbrev judgeMay : Decision → Prop
  | .referToJudge => False
  | _ => True

/-- r 73.10(6A)(a): a legal adviser can never modify the charge (other than
the amount secured). -/
theorem adviser_cannot_modify (sixB req : Bool) : ¬ legalAdviserMay sixB req (.finalOrder true) := by
  rintro ⟨-, h⟩; cases h

/-- r 73.10(6A)(b): a legal adviser cannot dismiss unless the applicant asked. -/
theorem adviser_cannot_dismiss_unasked (sixB : Bool) :
    ¬ legalAdviserMay sixB false .dischargeAndDismiss := by
  rintro ⟨-, h⟩; cases h

/-- r 73.10(6B): a creditor in default of r 73.7 cannot obtain a final order
from a legal adviser. -/
theorem adviser_no_final_on_default (req m : Bool) : ¬ legalAdviserMay true req (.finalOrder m) := by
  rintro ⟨h, -⟩; cases h

/-- r 73.10(6A): a legal adviser cannot decide disputed issues or direct a
trial. -/
theorem adviser_no_issues (sixB req : Bool) :
    ¬ legalAdviserMay sixB req .decideIssues ∧ ¬ legalAdviserMay sixB req .directTrial :=
  ⟨id, id⟩

/-- r 73.10ZA(5): everything a legal adviser may do (other than referring
to a judge) is within the District Judge's powers on reconsideration. -/
theorem adviser_within_judge (sixB req : Bool) (d : Decision)
    (h : legalAdviserMay sixB req d) (hr : d ≠ .referToJudge) : judgeMay d := by
  cases d <;> simp_all [judgeMay]

/-- r 73.10(8), r 73.10A(4): a final charging order over securities must
include a stop notice unless the court orders otherwise. On the hearing
track the rule is limited to securities other than those held in court; on
the paper track funds in court cannot arise (r 73.3(2)–(3)). -/
def mustIncludeStopNotice (asset : Asset) (courtOrdersOtherwise : Bool) : Bool :=
  match asset with
  | .securities _ => !courtOrdersOtherwise
  | _ => false

/-! ## r 73.10A: further consideration at a hearing -/

/-- r 73.10A(2): an objection must be filed and served not less than 7 days
before the hearing. -/
abbrev hearingObjectionInTime (cal : Calendar) (hearing objected : Date) : Prop :=
  atLeastDaysBefore cal 7 hearing objected

/-- r 73.10A(2): the last day for an objection is 8 days before the hearing. -/
theorem hearingObjection_iff (cal : Calendar) (hearing objected : Date) :
    hearingObjectionInTime cal hearing objected ↔ objected.num + 8 ≤ hearing.num :=
  atLeastDaysBefore_long cal (by decide) hearing objected

/-- On the hearing track, where service is in time under r 73.7(5), the last
day for an objection (8 days before the hearing) is the 14th day after
service or later. -/
theorem hearing_track_objection_window (cal : Calendar) (hearing served : Date)
    (h : hearingServiceInTime cal hearing served) :
    served.num + 14 ≤ (hearing - 8).num := by
  have := (hearingService_iff cal hearing served).mp h
  simp only [Date.sub_num]
  omega

/-! ## r 73.10B: discharge or variation -/

/-- How the final charging order was made. -/
inductive FinalMade
  /-- Without a hearing under r 73.10(6A) or (7). -/
  | withoutHearing
  /-- At a hearing, by the court at the given venue. -/
  | atHearing (v : Venue)
  deriving DecidableEq, Repr

/-- r 73.10B(1), (3): where an application to discharge or vary must be made. -/
def dischargeFiling : FinalMade → Venue
  | .withoutHearing => .cnbc
  | .atHearing v => v

/-- r 73.10B(2): where it is heard. An application filed at the CNBC is
transferred to the debtor's home court. -/
def dischargeHearing (home : Venue) : FinalMade → Venue
  | .withoutHearing => home
  | .atHearing v => v

/-- An application to discharge or vary a paper-made order is never heard at
the CNBC. -/
theorem discharge_not_heard_at_cnbc (f : HomeCourtFacts) :
    dischargeHearing (homeCourt f) .withoutHearing ≠ .cnbc :=
  homeCourt_ne_cnbc f

/-! ## r 73.10C: order for sale, and the statutory restrictions -/

/-- Instalment position under the judgment (1979 Act s 3(4A)). -/
structure Instalments where
  /-- There has been default in payment of an instalment (s 3(4C)). -/
  defaulted : Bool
  /-- At the time of enforcement, the whole or part of an instalment that
  has fallen due remains unpaid (s 3(4E)(b)). -/
  arrearsNow : Bool
  deriving DecidableEq, Repr

/-- A claim for an order for sale. -/
structure SaleClaim where
  /-- The claimant has obtained a charging order over an interest in
  property (r 73.10C(1)). -/
  hasChargingOrder : Bool
  /-- The charging order was made at the CNBC (r 73.10C(2)). -/
  madeAtCnbc : Bool
  /-- The court that made the charging order. -/
  makingCourt : Venue
  /-- That court has jurisdiction to order sale (r 73.10C(3)). -/
  makingCourtHasJurisdiction : Bool
  /-- r 73.10C(4): the Part 8 procedure is used. -/
  part8 : Bool
  /-- r 73.10C(5): a copy of the charging order is filed with the claim form. -/
  orderFiled : Bool
  /-- The judgment is payable by instalments (`none` if not). -/
  instalments : Option Instalments
  /-- The judgment enforces payment under a regulated agreement (Consumer
  Credit Act 1974 s 189(1)), so S.I. 2013/491 applies. -/
  regulatedAgreement : Bool
  /-- The amount sought to be recovered by the sale (pence). -/
  amount : Nat
  /-- The date the application for the order for sale was made. -/
  applied : Date
  deriving DecidableEq, Repr

/-- r 73.10C(2)–(3): where the claim must or should be made. `none` where the
making court lacks jurisdiction and the rule names no court. -/
def SaleClaim.venue (c : SaleClaim) (home : Venue) : Option Venue :=
  if c.madeAtCnbc then some home
  else if c.makingCourtHasJurisdiction then some c.makingCourt
  else none

/-- S.I. 2013/491 reg 1(2), reg 4: in force for applications made on or
after this date. -/
def thresholdCommencement : Date := ofYMD 2013 4 6

/-- S.I. 2013/491 reg 3: the threshold, £1,000, in pence. -/
def consumerCreditThreshold : Nat := 100000

/-- The statutory bars to an order for sale. -/
def SaleClaim.statutoryBar (c : SaleClaim) : Bool :=
  (match c.instalments with
   | some i => !i.defaulted || !i.arrearsNow
   | none => false) ||
  (c.regulatedAgreement && decide (thresholdCommencement ≤ c.applied) &&
    decide (c.amount < consumerCreditThreshold))

/-- r 73.10C(1), (4), (5) with the statutory restrictions: when the power to
order sale exists. Whether to order sale is for the court. -/
abbrev SaleClaim.powerExists (c : SaleClaim) : Prop :=
  c.hasChargingOrder = true ∧ c.part8 = true ∧ c.orderFiled = true ∧
    c.statutoryBar = false

/-- 1979 Act s 3(4C): no order for sale while the instalments are being paid. -/
theorem no_sale_while_instalments_paid (c : SaleClaim) (i : Instalments)
    (h : c.instalments = some i) (hd : i.defaulted = false) : ¬ c.powerExists := by
  rintro ⟨-, -, -, hb⟩
  simp [SaleClaim.statutoryBar, h, hd] at hb

/-- 1979 Act s 3(4E)(b): once arrears are cleared there can be no order for
sale, even after an earlier default. -/
theorem no_sale_when_arrears_cleared (c : SaleClaim) (i : Instalments)
    (h : c.instalments = some i) (ha : i.arrearsNow = false) : ¬ c.powerExists := by
  rintro ⟨-, -, -, hb⟩
  simp [SaleClaim.statutoryBar, h, ha] at hb

/-- S.I. 2013/491 reg 3: no order for sale to recover less than £1,000 of a
consumer credit debt, for applications from 6 April 2013. -/
theorem no_sale_small_consumer_debt (c : SaleClaim) (hr : c.regulatedAgreement = true)
    (hd : thresholdCommencement ≤ c.applied) (ha : c.amount < consumerCreditThreshold) :
    ¬ c.powerExists := by
  rintro ⟨-, -, -, hb⟩
  have h1 : decide (thresholdCommencement ≤ c.applied) = true := decide_eq_true hd
  have h2 : decide (c.amount < consumerCreditThreshold) = true := decide_eq_true ha
  simp only [SaleClaim.statutoryBar, hr, h1, h2, Bool.and_true, Bool.or_true] at hb
  cases hb

/-- r 73.10C(4): a claim not made under Part 8 cannot found an order. -/
theorem sale_needs_part8 (c : SaleClaim) (h : c.part8 = false) : ¬ c.powerExists := by
  rintro ⟨-, hp, -⟩; rw [h] at hp; cases hp

/-- r 73.10C(2): a sale claim on a CNBC charging order goes to the home
court, never the CNBC. -/
theorem sale_claim_not_at_cnbc (c : SaleClaim) (f : HomeCourtFacts) (h : c.madeAtCnbc = true) :
    c.venue (homeCourt f) = some (homeCourt f) ∧ homeCourt f ≠ .cnbc :=
  ⟨by simp [SaleClaim.venue, h], homeCourt_ne_cnbc f⟩

/-- 1979 Act s 1(7): by contrast, the absence of default does not prevent the
charging order itself. -/
def instalmentsBarChargingOrder : Bool := false

/-! ## Dated examples -/

/-- The application notice and interim order are served on the debtor on
10 March and on the co-owner on 20 March 2026, and nobody objects. The last
objection day is Friday 17 April 2026 and the application may be considered
on paper from Saturday 18 April. -/
def exServees : List Servee :=
  [⟨.judgmentDebtor, ymd 2026 3 10, none⟩, ⟨.coOwner, ymd 2026 3 20, none⟩]

example : periodEnd exServees = ymd 2026 4 17 := by decide
example : transferDay exServees = none := by decide
example : mayConsiderOnPaper exServees (ymd 2026 4 18) := by decide
example : ¬ mayConsiderOnPaper exServees (ymd 2026 4 17) := by decide

/-- The co-owner objects on 1 April 2026; the debtor does not. The matter is
transferred to the home court on 18 April, after the co-owner's period
expires. -/
def exObjection : List Servee :=
  [⟨.judgmentDebtor, ymd 2026 3 10, none⟩, ⟨.coOwner, ymd 2026 3 20, some (ymd 2026 4 1)⟩]

example : transferDay exObjection = some (ymd 2026 4 18) := by decide

/-- Both object, on 2 and 6 April 2026. The matter is transferred on 6 April,
without waiting for the objection period to expire. -/
def exBothObject : List Servee :=
  [⟨.judgmentDebtor, ymd 2026 3 10, some (ymd 2026 4 2)⟩,
   ⟨.coOwner, ymd 2026 3 20, some (ymd 2026 4 6)⟩]

example : transferDay exBothObject = some (ymd 2026 4 6) := by decide

/-- A judgment for £800 on a credit card (a regulated agreement) is in
default. No order for sale may be made on an application of 1 June 2026. The same debt at £1,500 can be
enforced by sale. -/
def exSale (amount : Nat) : SaleClaim :=
  { hasChargingOrder := true, madeAtCnbc := true, makingCourt := .cnbc,
    makingCourtHasJurisdiction := false, part8 := true, orderFiled := true,
    instalments := some ⟨true, true⟩, regulatedAgreement := true, amount := amount,
    applied := ymd 2026 6 1 }

example : ¬ (exSale 80000).powerExists := by decide
example : (exSale 150000).powerExists := by decide

end Part73
end CPR
