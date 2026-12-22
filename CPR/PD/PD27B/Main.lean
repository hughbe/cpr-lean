import CPR.Part26.Procedure
import CPR.Part27.Main
import CPR.Part22.Main
import CPR.Part14.Main
import CPR.Part45.Disbursements
import CPR.Part45.Protocols

/-!
# Practice Direction 27B: Claims under the Pre-Action Protocol for Personal Injury Claims below the Small Claims Limit in Road Traffic Accidents – court procedure

Supplements CPR Part 27.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part27/practice-direction-27b-claims-under-the-pre-action-protocol-for-personal-injury-claims-below-the-small-claims-limit-in-road-traffic-accidents-court-procedure>,
page "Updated: Sunday, 1 October 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026),
through `CPR/Part14`, `CPR/Part22`, `CPR/Part26`, `CPR/Part27`,
`CPR/Part45` and `CPR/Part46`, and from the rule pages for rr 14.3, 44.5,
45.41, 45.62 and 46.14.

The practice direction sets out the court stage of the Official Injury Claim
procedure: a claim that has gone through the RTA Small Claims Protocol (the
"Portal") is started or continued in the Civil National Business Centre on
one of four court forms, with the Court Pack produced under section 12 of the
Protocol, and is treated as allocated to the small claims track (r 26.8).

The practice direction is in five files, each of which type-checks on its
own:
* `CPR/PD/PD27B/Main.lean` (this file): Section 1 (paras 1.1–1.15);
* `CPR/PD/PD27B/Terms.lean`: Appendix A (list of terms, and protocol and
  non-protocol vehicle costs);
* `CPR/PD/PD27B/Assessment.lean`: Sections 2–6 (liability and the value
  of the claim) and Appendix C Tables A, B and C;
* `CPR/PD/PD27B/Payments.lean`: Sections 7–11 (interim payments,
  limitation, disputed fees, unpaid settlements) and Appendix C Tables D–G;
* `CPR/PD/PD27B/Directions.lean`: Appendix B (standard directions).

Money is in **pence** (`Part16.pounds n = n * 100`).

| Para | Subject | Status |
|------|---------|--------|
| 1.1 | Application: claims where the parties followed the RTA Small Claims Protocol | formalised |
| 1.2 | The appendices | structural |
| 1.3, Table 27.1 | Which section applies to which type of case | formalised (`table27_1`) |
| 1.4 | Court forms; filing at the Civil National Business Centre; preferred hearing centre | formalised |
| 1.5 | Part 27 applies; treated as allocated to the small claims track; small claims costs | formalised (linked to r 26.8, `Part26.PD27BClaim`) |
| 1.6 | The MIB as second defendant | formalised |
| 1.7 | An RTA Insurer as second defendant | formalised |
| 1.8 | Exit from the practice direction; reallocation | formalised (linked to r 26.8(3)) |
| 1.9 | Admissions made under the Protocol; withdrawal | formalised (linked to r 14.3, `Part14.Withdrawal`) |
| 1.10 | Statements of truth on court and acknowledgment forms | formalised (linked to r 22.1(1)(f), `Part22.Document`) |
| 1.11 | The first medical report: MedCo; claimants outside England and Wales | formalised |
| 1.12 | Further medical reports: when justified; fixed cost disciplines | formalised |
| 1.13 | Costs: r 27.14 with a police report and the compensator's conduct | formalised (linked to `Part27.maxRecoverable`) |
| 1.14 | Experts' fees; fixed fees for medical reports and records | formalised (linked to r 45.62, `Part45.Disbursements`, and PD 27A para 7.3(2), `Part27.pd27A`) |
| 1.15 | Free text fields: 500 characters | formalised |
| 2.1–2.3 | Section 2 (liability denied in full): use; Part 27 as modified; starting the claim | formalised (`Assessment.lean`) |
| 2.4–2.5 | Contents of form RTASC L | formalised (`Assessment.lean`) |
| 2.6–2.8 | Court Pack (Table A); evidence outside it; service by the court | formalised (`Assessment.lean`) |
| 2.9–2.11 | Acknowledgment of service (RTAASL): 14 days; failure to file; contents | formalised (`Assessment.lean`) |
| 2.12–2.13 | Directions; evidence in the Court Pack; r 27.4(3) disapplied | formalised (`Assessment.lean`) |
| 2.14 | Other claims arising out of the same accident | formalised (`Assessment.lean`) |
| 2.15–2.16 | Oral hearing; form of the order on liability; stay; court fee; reallocation | formalised (`Assessment.lean`) |
| 3.1–3.3 | Section 3 (value only): use; "liability is not in dispute"; starting | formalised (`Assessment.lean`) |
| 3.4–3.6 | Contents of form RTASC Q; request for a determination without a hearing | formalised (`Assessment.lean`) |
| 3.7–3.9 | Court Pack (Table C); evidence outside it; service | formalised (`Assessment.lean`) |
| 3.10–3.14 | Acknowledgment of service (RTAASQ); grounds of objection; insurer may sign | formalised (`Assessment.lean`) |
| 3.15–3.18 | Hearing or paper determination; 21 days' notice; evidence; certificate of recoverable benefits | formalised (`Assessment.lean`) |
| 3.19 | r 27.9 disapplied | formalised (`Assessment.lean`) |
| 4.1–4.16 | Section 4 (liability admitted in part but disputed) | formalised (`Assessment.lean`) |
| 5.1–5.15 | Section 5 (non-protocol vehicle costs) | formalised (`Assessment.lean`) |
| 6.1–6.15 | Section 6 (uplift application) | formalised (`Assessment.lean`) |
| 7.1–7.15 | Section 7 (interim payment) | formalised (`Payments.lean`) |
| 8.1–8.14 | Section 8 (non-payment of an agreed interim payment) | formalised (`Payments.lean`) |
| 9.1–9.7 | Section 9 (starting proceedings because of limitation) | formalised (`Payments.lean`) |
| 10.1–10.12 | Section 10 (dispute over fees for medical reports or other disbursements) | formalised (`Payments.lean`; linked to r 46.14(1A)) |
| 11.1–11.12 | Section 11 (non-payment of an agreed settlement sum) | formalised (`Payments.lean`) |
| App A paras 1–2 | Protocol forms; the Court Pack | structural |
| App A para 3 | Defined terms | formalised (`Terms.lean`) |
| App A para 4 | Vehicle costs: protocol and non-protocol | formalised (`Terms.lean`) |
| App B | Standard directions for Sections 2, 4, 5 and 6 | formalised (`Directions.lean`) |
| App C | Tables A–G: Court Pack contents | formalised (`Assessment.lean`, `Payments.lean`) |

Counts: 39 formalised, 0 partial, 2 structural, 0 omitted.

## Source check

The rules cited in the practice direction (rr 22.1(1)(f), 27.4(3), 27.5,
27.8–27.11, 27.14(2)(f) and (g) and 44.5) are current on legislation.gov.uk
to 14 December 2026 and say what the practice direction says of them, as
does PD 27A para 7.3(2) (£750 for each expert's fees). Rule 14.1B, which
para 1.9(3) also cites, is not in the current Part 14.
Points in the text:

* [QA pd27b-para1-9-3] Para 1.9(3) refers to an application to withdraw a
  pre-action admission "in accordance with rule 14.1B and Part 23". Part 14
  was substituted from 1 October 2023 (S.I. 2023/788, Sch. 1) and has no
  r 14.1B; withdrawal of admissions made under the RTA Small Claims Protocol
  is now r 14.3 (`withdrawalUnderPara1_9`).
* [QA pd27b-para1-8-4] Para 1.8(4) reads "Where sub-paragraph (1)(f)
  applies". Para 1.8(1) has no limbs; the reason meant is para 1.8(2)(f),
  "the court has any other good reason so to direct" (`ExitReasons`).
* [QA pd27b-para1-5] Para 1.5(2)(a) says that any claim started under the
  practice direction is treated as allocated to the small claims track when
  it is started. r 26.8(2) is "subject to paragraph (3)", which sends a
  claim whose form values it above £10,000 (or its injury damages above
  £5,000), or to which r 26.10 applies, to a judge for allocation
  (`para1_5_ignores_r26_8_3`).
* [QA pd27b-para1-14] Para 1.14(2) gives the fixed medical report fees as
  raised from 6 April 2025 by S.I. 2025/106 (£226, £527, £451, £38/£100,
  £63). The same figures in r 45.62(2) apply only where the claim
  notification form was sent on or after 6 April 2025 (S.I. 2025/106
  r 2(1)); para 1.14 has no such provision (`para1_14_vs_r45_62_transitional`).
* [QA pd27b-para3-1] Para 3.1(1)(d) defines "uplift application" "in this
  paragraph", but paras 3.4(1)(f) and 3.5(1)(e) use the term. Paras 4.1(2),
  5.1(2) and 6.1(1) say "in this section".
* [QA pd27b-para3-17] Para 3.17(1)(d) allows reliance on "a certificate of
  recoverable benefits which has been filed and served on the claimant in
  accordance with paragraph 3.19". Para 3.19 reads "Rule 27.9 is disapplied
  in hearings conducted under this section"; the duty to file and serve the
  certificate is in para 3.18 (`Assessment.EvidenceItem`).
* [QA pd27b-para5-8] Para 5.8 refers to "any evidence filed in accordance
  with paragraph 5.6"; the further evidence is filed under para 5.7, as in
  paras 4.8 and 6.8.
* [QA pd27b-para6-1] Para 6.1(1) reads "wishes the court  assess the value of
  the claim", without "to".
* [QA pd27b-para7-1-2] Para 7.1(2)(a) reads "an admission of liability in
  full or and admission of liability in part".
* [QA pd27b-para8-9] Para 8.9(3) requires the defendant to state whether
  "they continue to dispute entitlement to an interim payment" or "they
  agree to pay the sum requested", in the words of para 7.9(3). Section 8
  applies where the amount of the interim payment has been agreed in writing
  and not paid (para 8.3(1)); para 11.9(3), for an unpaid agreed settlement,
  asks for "the reasons why an order should not be made"
  (`Payments.section8_ack_same_as_section7`).
* [QA pd27b-para10-2] Para 10.2(a)(ii) refers for the conduct of any hearing
  to "paragraph 10.10 onwards"; para 10.10 deals with objections to the
  procedure, and the provisions on determination and hearings begin at para
  10.11 (compare paras 8.2 and 11.2).
* [QA pd27b-para10-4] Para 10.4(2)(a) requires compliance with "paragraphs
  10.5 to 10.14"; Section 10 ends at para 10.12.
* [QA pd27b-para10-11] Para 10.11 has two sub-paragraphs numbered (3).
* [QA pd27b-appa-para3-9] Appendix A para 3(9)(c) names the "Health Care
  Professions Council"; para 1.12(3)(d) and r 45.62(2)(b)(iv) name the
  Health and Care Professions Council. The "or" stands after (b) instead of
  after (c) (`Terms.Registration`).
* [QA pd27b-appa-para3-16] Appendix A para 3(16) ends "(and “accident” where
  used in this protocol has the same meaning)", in a practice direction
  (`Terms.Accident.isRTA`).
* [QA pd27b-appb-section4] The Appendix B standard directions for Section 4
  make the orders about other claims "Pursuant to PD27B 2.14(1)(a)",
  "2.14(3)(a)", "2.14(3)(b)" and "2.14(1)(b)". Para 2.14 applies to claims
  under Section 2; the power in a Section 4 claim is para 4.14.
* [QA pd27b-appb-forms] The body names the acknowledgment forms "RTAASL",
  "RTAASQ", "RTAASD" and "RTAASO"; Appendix B names them "RTAAS L" and
  "RTAAS D".
* [QA pd27b-appb-punctuation] Appendix B has stray punctuation: a full stop
  in "heard together. pursuant to PD27B 2.14(1)(a)" (Section 4, direction
  1), a closing bracket in "claim number [ ])" (Sections 2 and 4), two full
  stops after "witness statement" (Section 5, direction 3(iv)) and an
  unopened bracket in the heading "the Claimant applies for an uplift)"
  (Section 6).
* [QA pd27b-appc-table-g] Appendix C Table G(2) reads "Section 11”" with a
  closing quotation mark that has no opening one.
* [QA pd27b-footnote] Appendix A para 3(16) has a footnote marker "[1]"
  linking to "#_ftn1", but the page has no footnote.

The two sub-paragraphs (3) of para 10.11 are cited here as para 10.11(3)
(21 days' notice) and para 10.11(3) second (r 44.5 disapplied).

r 2.8 applies to periods in a practice direction (r 2.8(1)(b)). The 14 days
for an acknowledgment of service, the 21 days' notice of a hearing and the
7 days in Appendix B are longer than 5 days, so every day counts. The 5 days
for the certificate of recoverable benefits (paras 3.18, 4.15(2), 5.15(2),
6.15(2)) exclude Saturdays, Sundays, bank holidays, Christmas Day and Good
Friday (r 2.8(4)).
-/

namespace CPR
namespace PD27B

open Date Part02 Calendar
open Part16 (pounds)

/-! ## Para 1.1 and Table 27.1: scope and the sections -/

/-- Para 1.1: the practice direction applies only where the parties have
followed the RTA Small Claims Protocol. r 26.8(1) uses the same condition. -/
abbrev applies (protocolFollowed : Bool) : Prop := protocolFollowed = true

/-- Paras 1.3–1.4: the sections that set out a procedure (Sections 2 to 11). -/
inductive Section
  | s2 | s3 | s4 | s5 | s6 | s7 | s8 | s9 | s10 | s11
  deriving DecidableEq, Repr

/-- The section number. -/
def Section.num : Section → Nat
  | .s2 => 2 | .s3 => 3 | .s4 => 4 | .s5 => 5 | .s6 => 6
  | .s7 => 7 | .s8 => 8 | .s9 => 9 | .s10 => 10 | .s11 => 11

/-- Para 1.4(1): the court forms that start or continue a claim. -/
inductive CourtForm
  /-- Section 2: liability. -/
  | rtascL
  /-- Section 3: quantum. -/
  | rtascQ
  /-- Sections 4–6: disputed liability or other issues with quantum. -/
  | rtascD
  /-- Sections 7–11: other applications. -/
  | rtascO
  deriving DecidableEq, Repr

/-- Paras 2.3(2)(b), 3.3(2)(b), 4.3(2)(b), 5.3(2)(b), 6.3(2)(b), 7.4(2)(b),
8.4(2)(b), 9.2(3)(b), 10.4(2)(b), 11.4(2)(b): the form for each section. -/
def Section.form : Section → CourtForm
  | .s2 => .rtascL
  | .s3 => .rtascQ
  | .s4 | .s5 | .s6 => .rtascD
  | _ => .rtascO

/-- The acknowledgment of service forms (paras 2.9(1), 3.10(1), 4.9(1),
5.9(1), 6.9(1), 7.9(1), 8.9(1), 10.9(1), 11.9(1)). Section 9 has none: the
claim is stayed on receipt (para 9.5).

[QA pd27b-appb-forms] Appendix B spells these "RTAAS L" and "RTAAS D". -/
inductive AckForm
  | rtaasL | rtaasQ | rtaasD | rtaasO
  deriving DecidableEq, Repr

/-- The acknowledgment form for each section (`none` for Section 9). -/
def Section.ackForm : Section → Option AckForm
  | .s2 => some .rtaasL
  | .s3 => some .rtaasQ
  | .s4 | .s5 | .s6 => some .rtaasD
  | .s9 => none
  | _ => some .rtaasO

/-- The acknowledgment form matches the court form letter for letter. -/
theorem ackForm_matches (s : Section) (h : s ≠ .s9) :
    s.ackForm = some (match s.form with
      | .rtascL => .rtaasL | .rtascQ => .rtaasQ | .rtascD => .rtaasD | .rtascO => .rtaasO) := by
  cases s <;> simp_all [Section.ackForm, Section.form]

/-- Table 27.1: what the claimant asks the court to do. -/
inductive Purpose
  /-- Decide liability alone. -/
  | liability
  /-- Assess the value of the claim. -/
  | value
  /-- An interim payment previously requested. -/
  | interimPayment
  /-- Deal with non-payment of an agreed interim payment. -/
  | unpaidInterim
  /-- Start proceedings because of limitation. -/
  | limitation
  /-- Resolve a dispute over fees for medical reports or other disbursements. -/
  | feesDispute
  /-- Deal with non-payment of an agreed settlement sum. -/
  | unpaidSettlement
  deriving DecidableEq, Repr

/-- The state of liability for Table 27.1 and paras 3.1, 4.1, 5.1, 6.1. -/
inductive Liability
  /-- Liability denied in full. -/
  | denied
  /-- Liability admitted in part but still in dispute (the claimant has not
  accepted the part admission: paras 4.4(1)(d), 4.5(c)). -/
  | partDisputed
  /-- "Liability is not in dispute" (paras 3.1(2), 5.1(3), 6.1(2)): an
  admission in full, a part admission the claimant accepted, or a finding
  under Section 2. -/
  | notInDispute
  deriving DecidableEq, Repr

/-- The facts that decide the section under Table 27.1. -/
structure CaseType where
  purpose : Purpose
  liability : Liability
  /-- A claim for non-protocol vehicle costs is made. -/
  npvc : Bool
  /-- The claimant makes an uplift application (Whiplash Injury
  Regulations 2021, reg 3). -/
  uplift : Bool
  deriving DecidableEq, Repr

/-- Table 27.1 (with paras 2.1, 3.1, 4.1, 5.1, 6.1): the section that applies
(`none`: no section, for example a request to value a claim where liability
is denied in full, which must first go through Section 2). -/
def table27_1 (c : CaseType) : Option Section :=
  match c.purpose with
  | .liability => if c.liability == .denied then some .s2 else none
  | .value =>
      match c.liability with
      | .denied => none
      | .partDisputed => some .s4
      | .notInDispute =>
          if c.npvc then some .s5 else if c.uplift then some .s6 else some .s3
  | .interimPayment => some .s7
  | .unpaidInterim => some .s8
  | .limitation => some .s9
  | .feesDispute => some .s10
  | .unpaidSettlement => some .s11

/-- A claim to value with liability not in dispute and no other issues goes
to Section 3. -/
example : table27_1 ⟨.value, .notInDispute, false, false⟩ = some .s3 := rfl
/-- With an uplift application and no non-protocol vehicle costs, Section 6;
with non-protocol vehicle costs (with or without an uplift), Section 5. -/
example : table27_1 ⟨.value, .notInDispute, false, true⟩ = some .s6 := rfl
example : table27_1 ⟨.value, .notInDispute, true, true⟩ = some .s5 := rfl

/-- Table 27.1: every valuation claim in which liability is not denied in
full falls within exactly one of Sections 3 to 6. -/
theorem value_claims_in_3_to_6 (c : CaseType) (hp : c.purpose = .value)
    (hl : c.liability ≠ .denied) :
    ∃ s, table27_1 c = some s ∧ (s = .s3 ∨ s = .s4 ∨ s = .s5 ∨ s = .s6) := by
  obtain ⟨p, l, n, u⟩ := c
  simp only at hp hl; subst hp
  cases l <;> cases n <;> cases u <;> simp_all [table27_1]

/-- Non-protocol vehicle costs or an uplift with liability partly in dispute
stay in Section 4 (para 4.1(2)). -/
theorem part_disputed_section4 (n u : Bool) : table27_1 ⟨.value, .partDisputed, n, u⟩ = some .s4 :=
  rfl

/-! ## Para 1.4: where the claim is filed and when it moves -/

/-- Para 1.4(2): the claim form must be sent to the Civil National Business
Centre (Northampton). -/
inductive FilingPlace
  | cnbc
  | other
  deriving DecidableEq, Repr

/-- Para 1.4(2)–(3): a court form is properly filed. -/
structure Filing where
  place : FilingPlace
  /-- (3): the preferred hearing centre is stated. -/
  preferredCentreStated : Bool
  deriving DecidableEq, Repr

def Filing.complies (f : Filing) : Bool := f.place == .cnbc && f.preferredCentreStated

/-- Para 1.4(4)–(5): the claim is sent to the preferred hearing centre.
For Sections 2–6, when every defendant has acknowledged service or when the
period for the last acknowledgment has expired, whichever is sooner; in any
other section, when the court directs. A court officer may also send it at any
time for a judge's directions (para 1.4(5)). -/
def sendToHearingCentre (s : Section) (allAcknowledged lastPeriodExpired courtDirects
    officerRefers : Bool) : Bool :=
  officerRefers ||
    match s with
    | .s2 | .s3 | .s4 | .s5 | .s6 => allAcknowledged || lastPeriodExpired
    | _ => courtDirects

/-- In Sections 2–6 the claim moves once the time for acknowledging service
has run out, whether or not anyone has acknowledged. -/
theorem sent_after_period (s : Section) (h : s.num ≤ 6) (a c o : Bool) :
    sendToHearingCentre s a true c o = true := by
  cases s <;> simp_all [sendToHearingCentre, Section.num]

/-! ## Para 1.5: Part 27 applies; allocation (r 26.8) -/

/-- Para 1.5(2)(a): the track a claim started under the practice direction is
treated as allocated to when it is started.

[QA pd27b-para1-5] The paragraph has no exception. -/
def para1_5Track : Track := .smallClaims

/-- r 26.8(2)–(3), from `Part26.PD27BClaim`: the claim is treated as
allocated to the small claims track on issue unless the form states more than
£10,000 overall or more than £5,000 for injury, or r 26.10 applies. -/
def r26_8Track (p : Part26.PD27BClaim) : Option Track := p.trackOnIssue

/-- Para 1.5(2)(a) and r 26.8 agree for a claim inside the limits. -/
theorem para1_5_agrees_within_limits (p : Part26.PD27BClaim)
    (h : ¬ p.referToJudge) : r26_8Track p = some para1_5Track := by
  simp [r26_8Track, Part26.PD27BClaim.trackOnIssue, h, para1_5Track]

/-- [QA pd27b-para1-5] A form claiming £12,000 (with £4,000 for injury) is,
on para 1.5(2)(a), treated as allocated to the small claims track when
started; under r 26.8(3) the court officer must refer it to a judge for
allocation instead. -/
theorem para1_5_ignores_r26_8_3 :
    r26_8Track ⟨pounds 12000, pounds 4000, false⟩ = none ∧ para1_5Track = .smallClaims := by
  decide

/-- Para 1.5(2)(b): the small claims costs limits apply, as modified by
paras 1.13–1.14. -/
abbrev costsRuleApplies : Prop := Part27.r27_14Applies para1_5Track

theorem costs_rule_applies : costsRuleApplies := rfl

/-! ## Paras 1.6–1.7: the MIB and RTA Insurers -/

/-- Who may be the second defendant. -/
inductive SecondDefendantKind
  /-- Para 1.6: the Motor Insurers' Bureau, where the defendant is uninsured. -/
  | mib
  /-- Para 1.7: an RTA Insurer (Appendix A para 3(17)). -/
  | rtaInsurer
  deriving DecidableEq, Repr

/-- Paras 1.6(1) and 1.7(1): the facts about a second defendant. -/
structure SecondDefendant where
  kind : SecondDefendantKind
  /-- Para 1.6(1): the defendant is uninsured (needed for the MIB). -/
  defendantUninsured : Bool
  /-- The MIB (or its agents) or the RTA Insurer consented in the
  Compensator's Response to being joined. -/
  consented : Bool
  /-- (a): named on the court form as second defendant. -/
  named : Bool
  /-- (b): a copy of the Compensator's Response it completed is provided (in
  the Court Pack). -/
  responseProvided : Bool
  deriving DecidableEq, Repr

/-- Paras 1.6(1) and 1.7(1): whether the claimant must join it. -/
def SecondDefendant.mustJoin (d : SecondDefendant) : Bool :=
  d.consented && (d.kind != .mib || d.defendantUninsured)

/-- Paras 1.6(1) and 1.7(1): the claimant has done what is required. -/
def SecondDefendant.complies (d : SecondDefendant) : Bool :=
  !d.mustJoin || (d.named && d.responseProvided)

/-- Para 1.6(2)(a): a procedural step required of the defendant may be taken
by the MIB or its agents. Para 1.6(2)(b): they may give the defendant's
written or oral evidence only if the court directs. -/
def mibMayGiveEvidence (courtDirects : Bool) : Bool := courtDirects

/-- Para 1.7(2): the court gives directions on the RTA Insurer's rights once
it has both the claim naming it and its acknowledgment confirming it intends
to be a party. -/
def rtaInsurerDirections (namedInClaim ackConfirmsParty : Bool) : Bool :=
  namedInClaim && ackConfirmsParty

/-- An MIB that has not consented need not be joined. -/
theorem no_consent_no_join (d : SecondDefendant) (h : d.consented = false) :
    d.complies = true := by
  simp [SecondDefendant.complies, SecondDefendant.mustJoin, h]

/-! ## Para 1.8: leaving the practice direction -/

/-- Para 1.8(2): the reasons for which the court may decide the claim should
no longer continue under the practice direction. -/
structure ExitReasons where
  /-- (a) the claim's value (pence). -/
  value : Nat
  /-- (a) the value of the claim for damages for injury (pence). -/
  injuryValue : Nat
  /-- (b) complex issues of fact or law. -/
  complex : Bool
  /-- (c) the defendant alleges fraud or fundamental dishonesty. -/
  fraudAlleged : Bool
  /-- (d) the defendant disputes causation of any injury after service of a
  medical report. -/
  causationDisputed : Bool
  /-- (e) the parties agree the procedure is not suitable. -/
  partiesAgreeUnsuitable : Bool
  /-- (f) any other good reason. -/
  otherGoodReason : Bool
  deriving DecidableEq, Repr

/-- Para 1.8(2)(a): more than £10,000, or more than £5,000 for injury. -/
def ExitReasons.overLimit (r : ExitReasons) : Bool :=
  decide (pounds 10000 < r.value) || decide (pounds 5000 < r.injuryValue)

/-- Para 1.8(3): where any of (2)(a)–(e) applies the court must allocate the
claim to a different track. -/
def ExitReasons.mustReallocate (r : ExitReasons) : Bool :=
  r.overLimit || r.complex || r.fraudAlleged || r.causationDisputed || r.partiesAgreeUnsuitable

/-- Para 1.8(4): where (2)(f) applies the court may allocate the claim to a
different track.

[QA pd27b-para1-8-4] The paragraph reads "sub-paragraph (1)(f)"; para 1.8(1)
has no limbs, and the reason in (f) is para 1.8(2)(f). -/
def ExitReasons.mayReallocate (r : ExitReasons) : Bool :=
  r.mustReallocate || r.otherGoodReason

/-- A reason that obliges the court to reallocate also permits it. -/
theorem must_implies_may (r : ExitReasons) (h : r.mustReallocate = true) :
    r.mayReallocate = true := by
  simp [ExitReasons.mayReallocate, h]

/-- Para 1.8(2)(a) uses the same figures as r 26.8(3)(a): where r 26.10 does
not apply, the value reason exists exactly when the court officer must
refer the claim to a judge on the figures in the form. -/
theorem overLimit_iff_referral (r : ExitReasons) :
    r.overLimit = true ↔ (⟨r.value, r.injuryValue, false⟩ : Part26.PD27BClaim).referToJudge := by
  simp [ExitReasons.overLimit, Part26.PD27BClaim.referToJudge]

/-- Para 1.8(5): a claim joined to or heard with proceedings outside the
practice direction is allocated to their track. -/
def trackAfterJoinder (otherTrack : Track) : Track := otherTrack

/-- A £12,000 claim must leave the practice direction. -/
example : (ExitReasons.mk (pounds 12000) (pounds 2000) false false false false false).mustReallocate
    = true := by decide
/-- An injury claim valued at exactly £5,000 does not have to leave. -/
example : (ExitReasons.mk (pounds 8000) (pounds 5000) false false false false false).mustReallocate
    = false := by decide

/-! ## Para 1.9: admissions -/

/-- Para 1.9(1)–(2): whether an admission of liability made under the
Protocol binds in respect of a claim in the proceedings. It binds for every
claim the claimant makes, and not for a claim by another party or a
counterclaim (for which the court may still give it weight). -/
def admissionBinds (claimByClaimant : Bool) : Bool := claimByClaimant

/-- Para 1.9(3): the withdrawal of a pre-action admission in an RTA Small
Claims Protocol case after the proceedings have started, on an application
under Part 23, as a `Part14.Withdrawal`.

[QA pd27b-para1-9-3] Para 1.9(3) cites "rule 14.1B"; the rule is now r 14.3. -/
def withdrawalUnderPara1_9 (causation permission : Bool) : Part14.Withdrawal :=
  { made := .preAction (some .rtaSmallClaims), afterCommencement := true,
    noticeInWriting := true, ofCausation := causation,
    withinInitialConsiderationPeriod := false, recipientAgrees := false,
    allPartiesConsent := false, courtPermission := permission,
    permittedByPara8_9 := false }

/-- r 14.3(2)(b)(ii) and (4)(b): the court's permission on the application is
enough to withdraw an admission, whether or not of causation. -/
theorem withdrawal_with_permission (c : Bool) :
    (withdrawalUnderPara1_9 c true).permitted := by
  cases c <;> simp [withdrawalUnderPara1_9, Part14.Withdrawal.permitted]

/-- Para 1.9(3): once either party applies to withdraw a pre-action
admission, the claim leaves the practice direction and must be allocated to
a different track. -/
def leavesOnWithdrawalApplication (applicationMade : Bool) : Bool := applicationMade

/-! ## Para 1.10: statements of truth -/

/-- Para 1.10: a court form used by the claimant to start or continue the
claim, as a `Part22.Document` that a practice direction requires to be
verified (r 22.1(1)(f)). -/
def courtFormDocument : Part22.Document := ⟨.other, false, true⟩

/-- Para 1.10: an acknowledgment of service form under the practice
direction, as a `Part22.Document`. -/
def ackDocument : Part22.Document := ⟨.otherAcknowledgment, false, true⟩

/-- Para 1.10 with r 22.1(1)(f): both kinds of form must be verified by a
statement of truth. Without para 1.10, an ordinary acknowledgment of service
need not be (`Part22.otherAcknowledgment_not_required`). -/
theorem forms_verified :
    courtFormDocument.mustBeVerified = true ∧ ackDocument.mustBeVerified = true := by
  decide

/-! ## Paras 1.11–1.12: medical reports -/

/-- Para 1.11: facts about the first (or only) medical report relied on to
start a claim to assess the value of the claim. -/
structure FirstReport where
  /-- The claimant lives in England and Wales. -/
  livesInEW : Bool
  /-- (2) a claimant living abroad chose to be examined in England and Wales. -/
  examinedInEW : Bool
  /-- (1) a fixed cost medical report from an accredited medical expert
  selected via MedCo. -/
  fixedCostMedCo : Bool
  /-- (3) the claim includes a whiplash injury. -/
  whiplash : Bool
  /-- (3) the author is recognised by the country where they practise as a
  medical expert. -/
  recognisedExpert : Bool
  /-- (3)(a)(ii) and as having the qualifications for diagnosis and prognosis
  of a whiplash injury. -/
  recognisedWhiplashQualified : Bool
  deriving DecidableEq, Repr

/-- Para 1.11: the first report permits the claim to be started. -/
def FirstReport.ok (r : FirstReport) : Bool :=
  if r.livesInEW || r.examinedInEW then r.fixedCostMedCo
  else r.recognisedExpert && (!r.whiplash || r.recognisedWhiplashQualified)

/-- Para 1.11(1): a claimant in England and Wales can never start a valuation
claim on a first report that is not a MedCo fixed cost report. -/
theorem resident_needs_medco (r : FirstReport) (h : r.livesInEW = true)
    (hm : r.fixedCostMedCo = false) : r.ok = false := by
  simp [FirstReport.ok, h, hm]

/-- Para 1.12(2): when a further medical report is justified. -/
structure FurtherReportGrounds where
  /-- (a) recommended in the first expert's report. -/
  recommended : Bool
  /-- (b) the first report says more time is needed before a prognosis. -/
  prognosisDeferred : Bool
  /-- (c) the claimant is receiving continuing treatment. -/
  continuingTreatment : Bool
  /-- (d) the claimant has not recovered as the original prognosis expected. -/
  notRecoveredAsExpected : Bool
  deriving DecidableEq, Repr

def FurtherReportGrounds.justified (g : FurtherReportGrounds) : Bool :=
  g.recommended || g.prognosisDeferred || g.continuingTreatment || g.notRecoveredAsExpected

/-- Para 1.12(1): permission for a further report may be given only if it is
justified. -/
abbrev mayPermitFurtherReport (g : FurtherReportGrounds) : Prop := g.justified = true

/-- Paras 1.12(3) and 1.14(2)(b): the disciplines whose further reports must
be fixed cost medical reports, and other experts. -/
inductive Discipline
  | orthopaedicSurgeon
  | aAndEConsultant
  /-- A General Practitioner registered with the General Medical Council. -/
  | gp
  /-- A Physiotherapist registered with the Health and Care Professions
  Council. -/
  | physiotherapist
  /-- Any other discipline. -/
  | other
  deriving DecidableEq, Repr

/-- Para 1.12(3): a further report from this discipline must be a fixed cost
medical report. -/
def Discipline.fixedCost : Discipline → Bool
  | .other => false
  | _ => true

/-! ## Paras 1.13–1.14: costs and fees -/

/-- Para 1.13(b): the compensator's conduct over a further medical report
that the claimant requested and para 1.12 justifies. -/
structure FurtherReportConduct where
  /-- The Protocol required the compensator to arrange the report. -/
  required : Bool
  /-- (i) it failed to arrange it in time or at all. -/
  failed : Bool
  /-- (ii) it raised an objection that was not reasonable. -/
  unreasonableObjection : Bool
  deriving DecidableEq, Repr

/-- Para 1.13(b): the court is likely to treat the conduct as unreasonable
behaviour under r 27.14(2)(g). This is guidance on the exercise of the
discretion; it does not bind the court. -/
def FurtherReportConduct.likelyUnreasonable (c : FurtherReportConduct) : Bool :=
  c.required && (c.failed || c.unreasonableObjection)

/-- Para 1.13 with r 27.14(2): the most the defendant may be ordered to pay,
with the cost of any police accident report (para 1.13(a)) added to the
r 27.14(2) heads as modelled by `Part27.maxRecoverable`. -/
def maxRecoverable (k : Part27.CostsClaim) (c : Part27.Conduct) (policeReport : Nat) : Nat :=
  Part27.maxRecoverable Part27.pd27A k c + policeReport

/-- Para 1.13(a) only adds to what r 27.14(2) allows: the claimant can recover
at least that sum, and exactly that sum where there is no police report. -/
theorem maxRecoverable_ge (k : Part27.CostsClaim) (c : Part27.Conduct) (p : Nat) :
    Part27.maxRecoverable Part27.pd27A k c ≤ maxRecoverable k c p ∧
      maxRecoverable k c 0 = Part27.maxRecoverable Part27.pd27A k c := by
  simp [maxRecoverable]

/-- Para 1.14(2): the items with fixed fees. -/
inductive FixedItem
  /-- (a) the first report from an accredited medical expert selected via
  MedCo. -/
  | firstReport
  /-- (b) a further justified report from a listed discipline. -/
  | further (d : Discipline)
  /-- (d) an addendum report on medical records (except by a Consultant
  Orthopaedic Surgeon). -/
  | addendum
  deriving DecidableEq, Repr

/-- Para 1.14(2)(a), (b) and (d): the fixed fee, exclusive of VAT
(para 1.14(5)); `none` for a further report from a discipline not listed
(para 1.14(4): not fixed). -/
def fixedFee : FixedItem → Option Nat
  | .firstReport => some (pounds 226)
  | .further .orthopaedicSurgeon => some (pounds 527)
  | .further .aAndEConsultant => some (pounds 451)
  | .further .gp => some (pounds 226)
  | .further .physiotherapist => some (pounds 226)
  | .further .other => none
  | .addendum => some (pounds 63)

/-- Para 1.14(2)(c): obtaining one set of medical records: no more than £38
plus the holder's direct cost, and no more than £100 in all. -/
def recordsFee (directCost : Nat) : Nat := min (pounds 38 + directCost) (pounds 100)

/-- The r 45.62(2) item that corresponds to a fixed item of para 1.14(2). -/
def FixedItem.toR45_62 : FixedItem → Option Part45.Disbursements.MedicalItem
  | .firstReport => some .firstMedCoReport
  | .further .orthopaedicSurgeon => some .orthopaedicReport
  | .further .aAndEConsultant => some .aAndEReport
  | .further .gp => some .gpReport
  | .further .physiotherapist => some .physioReport
  | .further .other => none
  | .addendum => some .addendum

/-- Para 1.14(2) repeats r 45.62(2)(a)–(d) as they stand from 6 April 2025:
every fixed fee is the r 45.62 figure, and the records fee is the same
function. (r 45.62(2)(e), answers to Part 35 questions, has no counterpart:
r 35.6 does not apply on the small claims track, r 27.2(1)(e).) -/
theorem fixedFee_eq_r45_62 (i : FixedItem) :
    fixedFee i = (i.toR45_62).map Part45.Disbursements.medicalFee := by
  cases i with
  | further d => cases d <;> rfl
  | _ => rfl

theorem recordsFee_eq_r45_62 (c : Nat) :
    recordsFee c = Part45.Disbursements.medicalRecordsFee c := by
  simp [recordsFee, Part45.Disbursements.medicalRecordsFee, pounds, Part45.Disbursements.pounds]

/-- [QA pd27b-para1-14] For a claim whose claim notification form was sent on
1 March 2025, r 45.62(2)(a) (with S.I. 2025/106 r 2(1)) allows £180 for the
first MedCo report; para 1.14(2)(a) gives £226. -/
theorem para1_14_vs_r45_62_transitional :
    Part45.Disbursements.medicalFeeFor (ofYMD 2025 3 1) .firstMedCoReport = pounds 180 ∧
      fixedFee .firstReport = some (pounds 226) := by
  decide

/-- Para 1.14(1) with r 27.14(2)(f) and PD 27A para 7.3(2): an expert's fee
that is not fixed is limited to £750 for each expert. -/
def unfixedExpertFee (charged : Nat) : Nat := min charged Part27.pd27A.expertFee

/-- Para 1.14(3)–(4): the facts about one item of expert evidence. -/
structure ExpertFee where
  /-- `some i` for an item with a fixed fee under para 1.14(2). -/
  item : Option FixedItem
  /-- The fee charged (pence, exclusive of VAT). -/
  charged : Nat
  /-- (3) the expert's independence from treatment. -/
  independence : Part45.Disbursements.ExpertIndependence
  /-- (4)(b) the use of an expert not listed in (2)(b) is justified. -/
  justified : Bool
  deriving DecidableEq, Repr

/-- Para 1.14: the sum recoverable for the fee, exclusive of VAT. A fixed
item gets its fixed fee, but none (save in exceptional circumstances) where
the expert treated the claimant or is linked to treatment (para 1.14(3),
`Part45.Disbursements.feeAllowable`). Any other expert's fee is limited by
r 27.14(2)(f) and must be justified (para 1.14(1), (4)).

Modelling choice: para 1.14(3) applies only to reports "to which
sub-paragraph (2) applies", so the treating-expert bar is applied to fixed
items only. -/
def ExpertFee.recoverable (e : ExpertFee) : Nat :=
  match e.item.bind fixedFee with
  | some f => if Part45.Disbursements.feeAllowable e.independence then f else 0
  | none => if e.justified then unfixedExpertFee e.charged else 0

/-- No fixed fee exceeds £527 (the orthopaedic report). -/
theorem fixedFee_le (i : FixedItem) (f : Nat) (h : fixedFee i = some f) : f ≤ pounds 527 := by
  cases i with
  | further d => cases d <;> simp [fixedFee] at h <;> subst h <;> decide
  | _ => simp [fixedFee] at h; subst h; decide

/-- A fixed-fee item never yields more than its fixed fee, whatever the
expert charged. -/
theorem fixed_recoverable_le (e : ExpertFee) (i : FixedItem) (f : Nat) (h : e.item = some i)
    (hf : fixedFee i = some f) : e.recoverable ≤ f := by
  unfold ExpertFee.recoverable
  rw [h]
  simp only [Option.bind, hf]
  split <;> omega

/-- A psychologist's further report (a discipline not listed) charged at
£1,200 and justified yields £750. -/
example : (ExpertFee.mk (some (.further .other)) (pounds 1200) ⟨false, false, false, false⟩ true).recoverable
    = pounds 750 := by decide
/-- A first MedCo report by an expert who also treated the claimant yields
nothing, unless the circumstances are exceptional. -/
example : (ExpertFee.mk (some .firstReport) (pounds 226) ⟨true, false, false, false⟩ false).recoverable
    = 0 := by decide
example : (ExpertFee.mk (some .firstReport) (pounds 226) ⟨true, false, false, true⟩ false).recoverable
    = pounds 226 := by decide
/-- The fee for records with a direct cost of £50 is £88, and for records
with a direct cost of £70 it is £100. -/
example : recordsFee (pounds 50) = pounds 88 ∧ recordsFee (pounds 70) = pounds 100 := by decide

/-- r 45.41(2) caps the costs of a claimant who unreasonably left the RTA
Small Claims Protocol at fixed costs plus the disbursements allowed under
paras 1.13 and 1.14 (`Part45.Protocols.r45_41MayLimit`). An overall value
above £10,000 is one of its triggers, as under para 1.8(2)(a). -/
theorem r45_41_and_para1_8 (l : Part45.Protocols.LeftSmallClaimsProtocol)
    (h : Part45.Protocols.overvaluedOutOfProtocol l = true) :
    (ExitReasons.mk l.overallValuation l.injuryValuation false false false false false).overLimit
      = true := by
  simp only [Part45.Protocols.overvaluedOutOfProtocol, Bool.or_eq_true, decide_eq_true_eq] at h
  simp only [ExitReasons.overLimit, Bool.or_eq_true, decide_eq_true_eq]
  simp only [Part45.Protocols.pounds, pounds] at h ⊢
  omega

/-! ## Para 1.15: free text fields -/

/-- Para 1.15(1): a free text field on the Portal holds at most 500
characters, counting spaces. -/
def freeTextLimit : Nat := 500

def fitsField (s : String) : Bool := decide (s.length ≤ freeTextLimit)

/-- Para 1.15(2): the steps for giving more information than fits. -/
structure MoreInformation where
  /-- (a) a brief summary in the field. -/
  summary : Bool
  /-- (b) the field says more is in a named separate document. -/
  pointsToDocument : Bool
  /-- (c) the document is uploaded to the Portal as soon as possible. -/
  uploaded : Bool
  deriving DecidableEq, Repr

def MoreInformation.complies (m : MoreInformation) : Bool :=
  m.summary && m.pointsToDocument && m.uploaded

example : fitsField "The claimant was stationary at traffic lights." = true := by decide

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales

/-- Para 1.8(2)(a) and r 26.8(3)(a): a form valuing the injury at £5,000.01
must be referred to a judge. -/
example : (⟨pounds 9000, pounds 5000 + 1, false⟩ : Part26.PD27BClaim).trackOnIssue = none := by
  decide

end PD27B
end CPR
