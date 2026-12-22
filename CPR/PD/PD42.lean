import CPR.Part42.Main
import CPR.Part06.OtherDocuments

/-!
# Practice Direction 42: Change of Solicitor

Supplements CPR Part 42.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part42/pd_part42>,
page "Updated: Sunday, 1 October 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para    | Subject                                                     | Status |
|---------|-------------------------------------------------------------|--------|
| 1.1     | Solicitor treated as acting (restates r 42.1)               | formalised (linked to `Part42.History.treatedAsActing`) |
| 1.2     | Former solicitor on the record until notice or r 42.3 order; serve before filing | formalised (linked to `Part42.History.onRecord`) |
| 1.3     | Solicitor appointed only as advocate                         | formalised |
| 2.1     | When notice must be given (refers to r 42.2(1))              | structural |
| 2.2     | Notice where legal aid ends (r 42.2(6))                      | formalised |
| 2.3     | Notice of a change of address for service                    | formalised |
| 2.4     | Party acting in person: UK address for service               | formalised (linked to `Part06.addressForServiceOk`) |
| 2.5, 2.7, 2.7A | Form N434 or MyHMCTS; where the notice is filed     | formalised |
| 2.6     | Omitted                                                     | omitted (no text) |
| 3.1–3.3 | Solicitor's application under r 42.3                        | formalised (linked to `Part42.SolicitorApplication`, `Part42.OrderService`) |
| 4.1–4.3 | Another party's application under r 42.4                    | formalised (linked to `Part42.RemovalApplication`) |
| 5.1     | New address for service after an order under r 42.3 or 42.4 | formalised |

Counts: 10 formalised, 0 partial, 1 structural, 1 omitted.

## Source check

The rules cited (rr 42.1–42.4, 6.7, 6.9, 6.23, 6.24) are current on
legislation.gov.uk to 14 December 2026. The footnotes are correct: r 42.2(2)(a)
and (b) require filing and service of the notice, r 42.2(5) requires the
r 42.3 order to be served, and r 42.3(2) requires notice of the application
to the party. Points in the text:

* [QA pd42-para1-2-legal-aid] Paras 1.2 and 2.2 describe r 42.2(6) as it
  stood before 1 April 2013: "the certificate of a LSC funded client or
  assisted person is revoked or discharged", and the solicitor's retainer
  determined "under regulation 83 of those Regulations", where no
  Regulations have been named. From 1 April 2013 (S.I. 2013/534) r 42.2(6)
  referred to "the certificate of a person to whom legal aid is provided".
  As amended from 6 April 2025 by S.I. 2025/106 r 8(a), it applies where
  the determination that a person qualifies for civil legal services under
  Part 1 of the Legal Aid, Sentencing and Punishment of Offenders Act 2012
  is withdrawn, and the retainer is determined under regulation 41 of the
  Civil Legal Aid (Procedure) Regulations 2012. legislation.gov.uk prints
  the lead-in as "is provided is revoked or withdrawn", keeping words that
  r 8(a)(i) replaced. The Legal Services Commission was abolished on
  1 April 2013 (s 38 of the 2012 Act). See `LegalAidNotice`.
* [QA pd42-para1-2-until] The opening words of para 1.2 end "unless or
  until;", with a semicolon before the list. r 42.2(5), which the paragraph
  restates, reads "unless and until—".
* [QA pd42-para5-1-eea] The note to para 5.1 says that r 6.23(2)(a) allows
  a party for whom a solicitor acts to give an address for service "either
  in the United Kingdom or any other EEA state". The words allowing an EEA
  address were omitted from r 6.23(2) with effect from 31 December 2020 by
  S.I. 2019/521, reg 4(14)(b). r 6.23(2)(a) now requires the business
  address within the United Kingdom of a solicitor acting for the party.
  See `newAddressOk`.
-/

namespace CPR
namespace PD42

open Date Part42 Part06

/-! ## Para 1: solicitor acting for a party -/

/-- Para 1.1 restates r 42.1: the solicitor is treated as acting while the
party's address for service is the solicitor's business address and
Part 42 has not been complied with. -/
abbrev treatedAsActing (h : History) (t : Date) : Bool := h.treatedAsActing t

/-- **Para 1.2**: the former solicitor is treated as the party's solicitor
on day `t` unless, by then, (1) notice of the change has been filed and
served on every other party, or (2) an order under r 42.3 has been made and
served on every other party.

[QA pd42-para1-2-until] The opening words of para 1.2 end "unless or
until;". r 42.2(5), which the paragraph restates, reads "unless and
until—". -/
def para1_2OnRecord (h : History) (t : Date) : Bool :=
  !(by_ h.noticeFiledOn t && by_ h.noticeServedOn t) && !by_ h.rule42_3OrderServedOn t

/-- Para 1.2 agrees with r 42.2(5) as modelled in `Part42.History.onRecord`
wherever there has been no order under r 42.4 and no determination of the
retainer under r 42.2(6). Para 1.2 itself is expressly subject to r 42.2(6). -/
theorem para1_2_matches_rule (h : History) (t : Date)
    (h4 : by_ h.rule42_4OrderServedOn t = false) (hr : by_ h.retainerDeterminedOn t = false) :
    para1_2OnRecord h t = h.onRecord t := by
  simp [para1_2OnRecord, History.onRecord, h4, hr]

/-- Para 1.2, last sentence: the notice should not be filed until every
other party has been served. -/
def filingOrderOk (servedOn filedOn : Date) : Bool := decide (servedOn.num ≤ filedOn.num)

/-- If notice is served before it is filed, as para 1.2 directs, the former
solicitor comes off the record on the day of filing. -/
theorem off_record_on_filing (h : History) (s f : Date)
    (hs : h.noticeServedOn = some s) (hf : h.noticeFiledOn = some f)
    (ho : filingOrderOk s f = true) : h.onRecord f = false := by
  apply History.off_after_notice
  · simp [by_, hf]
  · simp only [filingOrderOk, decide_eq_true_eq] at ho
    simp [by_, hs, ho]

/-- **Para 1.3**: a solicitor appointed only as advocate at a hearing is not
acting for the party within Part 42, so r 42.2 does not apply to the
appointment (r 42.2(1)(b)). -/
theorem advocate_only : (Change.appointsSolicitor true).ruleApplies = false :=
  Part42.advocate_only_exempt

/-! ## Para 2: notice of change -/

/-- Para 2.2 (r 42.2(6)): the facts that require notice of the change and
of the former legally aided person's last known address. -/
structure LegalAidNotice where
  /-- The determination that the person qualifies for civil legal services
  has been withdrawn (r 42.2(6) lead-in).

  [QA pd42-para1-2-legal-aid] Para 2.2(1) reads "the certificate of a LSC
  funded client or assisted person is revoked or discharged"; r 42.2(6) has
  referred to a determination under Part 1 of the Legal Aid, Sentencing and
  Punishment of Offenders Act 2012 since 6 April 2025 (S.I. 2025/106
  r 8(a)), and has not used the words of para 2.2(1) since 1 April 2013
  (S.I. 2013/534). The model follows the rule. -/
  determinationEnded : Bool
  /-- (2) the solicitor ceased to act on determination of the retainer
  (reg 41 of the Civil Legal Aid (Procedure) Regulations 2012; para 2.2(2)
  reads "regulation 83 of those Regulations"). -/
  retainerDetermined : Bool
  /-- (3) the person wishes to act in person or to appoint another
  solicitor. -/
  wishesToContinue : Bool
  deriving DecidableEq, Repr

/-- **Para 2.2**: notice giving the last known address of the former
legally aided person must be filed and served on every party. -/
def LegalAidNotice.required (n : LegalAidNotice) : Bool :=
  n.determinationEnded && n.retainerDetermined && n.wishesToContinue

/-- Para 2.2 asks for notice only once the solicitor has ceased to act
under r 42.2(6)(a), which in the Part 42 model already takes the solicitor
off the record. -/
theorem legal_aid_notice_after_cessation (n : LegalAidNotice) (h : History) (t : Date)
    (hr : by_ h.retainerDeterminedOn t = true) (_ : n.required = true) :
    h.onRecord t = false := History.legal_aid_cessation h t hr

/-- **Para 2.3**: a party or solicitor whose address for service changes
should file and serve notice of the change on every party. -/
def addressChangeNoticeDue (addressChanged : Bool) : Bool := addressChanged

/-- **Para 2.4**: a party who has conducted the claim by a solicitor and
now acts in person must give an address for service within the United
Kingdom (r 6.23). With no solicitor acting, the r 6.23 model accepts only a
United Kingdom address (or another address the court orders). -/
theorem in_person_uk_address (f : AddressFacts) (hs : f.solicitorActing = false)
    (ho : f.courtOrdersOtherwise = false) :
    addressForServiceOk f .outsideUK = false ∧ addressForServiceOk f .solicitorBusinessUK = false := by
  refine ⟨no_foreign_address f ho, ?_⟩
  simp [addressForServiceOk, hs, ho]

/-- Paras 2.5, 2.7 and 2.7A: how the notice of change is given. -/
structure NoticeFiling where
  /-- 2.7A: given by a solicitor with a MyHMCTS account who will conduct
  the claim through that account. -/
  solicitorUsingMyHMCTS : Bool
  /-- The notice was given on practice form N434. -/
  usedN434 : Bool
  /-- The notice was filed using MyHMCTS. -/
  filedViaMyHMCTS : Bool
  /-- 2.5: filed in the court office where the claim is proceeding. -/
  filedInCourtOffice : Bool
  /-- 2.7: the claim is the subject of an appeal to the Court of Appeal. -/
  appealToCourtOfAppeal : Bool
  /-- 2.7: also filed in the Civil Appeals Office. -/
  filedInCivilAppealsOffice : Bool
  deriving DecidableEq, Repr

/-- **Paras 2.5, 2.7, 2.7A**: a solicitor conducting the claim through
MyHMCTS files through MyHMCTS and not on form N434; anyone else uses form
N434, files it in the court office where the claim is proceeding and, if
there is an appeal to the Court of Appeal, also in the Civil Appeals
Office. -/
def NoticeFiling.complies (n : NoticeFiling) : Bool :=
  if n.solicitorUsingMyHMCTS then n.filedViaMyHMCTS && !n.usedN434
  else n.usedN434 && n.filedInCourtOffice
    && (!n.appealToCourtOfAppeal || n.filedInCivilAppealsOffice)

/-- A notice filed through MyHMCTS need not state the new address for
service (r 42.2(3)), so a MyHMCTS notice that complies with para 2.7A and
states no address still meets r 42.2(3). -/
theorem myhmcts_no_address (c : Change) (n : Notice) (hv : n.viaMyHMCTS = true)
    (hf : n.filed = true) (hs : n.servedOnEveryOtherParty = true)
    (hfs : c.serveFormerSolicitor = false ∨ n.servedOnFormerSolicitor = true)
    (hst : n.statesServed = true) : n.complies c = true := by
  rcases hfs with h | h <;> simp [Notice.complies, hv, hf, hs, hst, h]

/-! ## Para 3: solicitor's application under r 42.3 -/

/-- **Para 3.2** (r 42.3(2)): the application is supported by evidence and,
unless the court directs otherwise, the application notice is served on
the party. This is `Part42.SolicitorApplication.properlyMade`. -/
abbrev applicationOk (a : SolicitorApplication) : Bool := a.properlyMade

/-- **Para 3.3**: the order takes effect when it is served on every party;
a person other than the court who serves it files a certificate of service
on form N215. -/
def orderInEffect (s : OrderService) (certificateOnN215 : Bool) : Bool :=
  s.complies && (s.servedBy == .court || certificateOnN215)

/-- An order served by the court needs no certificate of service. -/
theorem court_served_in_effect (s : OrderService) (b : Bool) (h1 : s.servedOnEveryParty = true)
    (h2 : s.servedBy = .court) : orderInEffect s b = true := by
  simp [orderInEffect, OrderService.complies, h1, h2]

/-- An application without evidence never complies with para 3.2. -/
theorem no_evidence_fails (a : SolicitorApplication) (h : a.supportedByEvidence = false) :
    applicationOk a = false := by
  simp [applicationOk, SolicitorApplication.properlyMade, h]

/-! ## Para 4: application by another party under r 42.4 -/

/-- **Para 4.2**: the application is made under Part 23, is supported by
evidence and, unless the court directs otherwise, is served on the party
whose solicitor it concerns. -/
abbrev removalApplicationOk (a : RemovalApplication) (supportedByEvidence : Bool) : Prop :=
  a.mayApply ∧ supportedByEvidence = true

/-- The para 4.2 requirements add evidence to r 42.4; they do not widen the
cases in which the order may be sought. -/
theorem removal_needs_rule (a : RemovalApplication) (e : Bool) (h : removalApplicationOk a e) :
    a.mayApply := h.1

/-! ## Para 5: new address for service -/

/-- **Para 5.1**: after an order under r 42.3 or r 42.4, the party gives a
new address for service complying with rr 6.23(1) and 6.24.

[QA pd42-para5-1-eea] The note to para 5.1 says a party with a solicitor
may give an address "either in the United Kingdom or any other EEA state";
r 6.23(2)(a) has required a United Kingdom address since 31 December 2020.
The model follows the rule (`Part06.addressForServiceOk`). -/
abbrev newAddressOk (f : AddressFacts) (k : AddressKind) : Bool := addressForServiceOk f k

/-- Without an order of the court, an address in another EEA state (or
anywhere else outside the United Kingdom) is not a valid new address. -/
theorem no_eea_address (f : AddressFacts) (ho : f.courtOrdersOtherwise = false) :
    newAddressOk f .outsideUK = false := no_foreign_address f ho

/-! ## Dated examples -/

abbrev ymd := Date.ofYMD

/-- Where notice is served on every other party on Monday 1 March 2027 and
filed on Wednesday 3 March, the steps are in the order para 1.2 sets, and
the former solicitor is on the record on 2 March and off it on 3 March. -/
def history1 : History := ⟨true, some (ymd 2027 3 3), some (ymd 2027 3 1), none, none, none⟩
example : filingOrderOk (ymd 2027 3 1) (ymd 2027 3 3) = true := by decide
example : para1_2OnRecord history1 (ymd 2027 3 2) = true := by decide
example : para1_2OnRecord history1 (ymd 2027 3 3) = false := by decide

/-- Where notice is filed on Monday 1 March 2027 and served on Friday 5 March,
filing first is contrary to para 1.2, and the former solicitor stays on the
record until 5 March. -/
def history2 : History := ⟨true, some (ymd 2027 3 1), some (ymd 2027 3 5), none, none, none⟩
example : filingOrderOk (ymd 2027 3 5) (ymd 2027 3 1) = false := by decide
example : para1_2OnRecord history2 (ymd 2027 3 4) = true := by decide
example : history2.onRecord (ymd 2027 3 5) = false := by decide

/-- A party represented in a Court of Appeal appeal who files form N434 only
in the County Court office has not complied with para 2.7. -/
example : (NoticeFiling.mk false true false true true false).complies = false := by decide

end PD42
end CPR
