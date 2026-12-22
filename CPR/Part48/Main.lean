import CPR.Basic.Date

/-!
# CPR Part 48: Part 2 of the Legal Aid, Sentencing and Punishment of Offenders Act 2012 relating to civil litigation funding and costs: transitional provision in relation to pre-commencement funding arrangements

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/48>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part-48-part-2of-the-legal-aid,-sentencing-and-punishment-of-offenders-act-2012-relating-to-civil-litigation-funding-and-costs-transitional-provision-in-relation-to-pre-commencement-funding-arrangements>
(page "Updated: Monday, 30 January 2017").

LASPO 2012 ss 44 and 46 ended the recovery from the paying party of
conditional fee agreement success fees and after-the-event insurance
premiums. Part 48 preserves the old regime (CPR Parts 43–48 and the Costs
Practice Direction as in force immediately before 1 April 2013) for
*pre-commencement funding arrangements*. The cut-off is 1 April 2013, except
for insolvency-related proceedings, publication and privacy proceedings and
mesothelioma claims, for which it is "the relevant date": the date ss 44 and
46 came into force for that kind of proceedings.

| Rule | Subject | Status |
|---|---|---|
| r 48.1 | The pre-1 April 2013 funding-arrangement provisions apply to pre-commencement funding arrangements; references in r 48.2 are to rules as then in force | formalised (which regime applies; the content of the old Parts 43–48 is out of scope) |
| r 48.2 | Definition of a pre-commencement funding arrangement; insolvency-related proceedings; news publisher; publication and privacy proceedings; mesothelioma claim; relevant date | formalised (the relevant dates are inputs set by commencement orders; the actual ones are recorded in `laspoRelevantDates`) |

Counts: 2 formalised, 0 partial, 0 structural, 0 omitted.

The three kinds of funding arrangement are those defined by the old
r 43.2(1)(k): (i) a conditional fee agreement providing for a success fee,
(ii) an insurance policy whose premium is sought to be recovered, and (iii)
an arrangement with a membership organisation to meet costs (Access to
Justice Act 1999 s 30). Old Part 43 is revoked and not formalised, so these
are taken as given.

## Source check

As at 14 December 2026,
<https://www.legislation.gov.uk/uksi/1998/3132/part/48> states that it is
"up to date with all changes known to be in force on or before 14 December
2026"; its outstanding-changes box lists only S.I. 2026/97 r 7(3)(c), (4),
inserting rr 77.1A(c) and 77.2A, which do not touch Part 48. The rule text
is the same on the justice.gov.uk page apart from typography (single quotes;
superscript footnote numbers after "Insolvency Act 1986" and
"Pneumoconiosis etc. (Workers’ Compensation) Act 1979")
[QA b3-part48], so there are no differences of substance. Part 48 has not
been amended since its substitution by S.I. 2013/262.

Points in the official text:

* r 48.2(2)(c)(v) ends with a full stop in the middle of the list, and the
  parenthesis opened in (d) before "within the meaning" is never closed
  [QA r48-2-2-c-v-d]; see `ClaimType`.
* r 48.2(2)(e) gives one "relevant date" for ss 44 and 46 of LASPO, which
  came into force on different dates, or not at all, for some kinds of
  proceedings [QA r48-2-2-e]; see `CommencementDates`.

The "relevant dates" (r 48.2(2)(e)), from the LASPO commencement notes and
orders on legislation.gov.uk (14 December 2026): insolvency-related
proceedings 6 April 2016 for both ss 44 and 46 (S.I. 2016/345); publication
and privacy proceedings 6 April 2019 for s 44 only (S.I. 2018/1287), s 46
not in force; mesothelioma claims neither in force. Because the sections
came in on different dates (or not at all), the model keeps a separate
optional date for each section (`CommencementDates`), `cutOff` returns an
`Option Date` (the s 44 date) and `cutOffInsurance` gives the s 46 date;
`laspoRelevantDates` records the actual dates.
-/

namespace CPR
namespace Part48

open Date

/-- The 1 April 2013 cut-off (r 48.1(1), r 48.2(1)(a)). -/
def commencementDate : Date := Date.ofYMD 2013 4 1

/-! ## r 48.2(2): kinds of proceedings -/

/-- The capacity in which the proceedings are brought (r 48.2(2)(a)). -/
inductive Capacity
  /-- (i)(aa) a liquidator of a company being wound up in England and Wales
  or Scotland under Parts IV or V of the Insolvency Act 1986. -/
  | liquidator
  /-- (i)(bb) a trustee of a bankrupt's estate under Part IX of the 1986 Act. -/
  | trusteeInBankruptcy
  /-- (ii) an administrator appointed under Part II of the 1986 Act. -/
  | administrator
  /-- (iii) a company being wound up in England and Wales or Scotland under
  Parts IV or V of the 1986 Act. -/
  | companyBeingWoundUp
  /-- (iv) a company which has entered administration under Part II of the
  1986 Act. -/
  | companyInAdministration
  /-- Any other claimant (including a liquidation outside England and Wales
  and Scotland). -/
  | other
  deriving DecidableEq, Repr

/-- The cause of action (r 48.2(2)(c)–(d)).

[QA r48-2-2-c-v-d] Two slips of punctuation, with no effect on the model:
r 48.2(2)(c)(v) reads "harassment, where the defendant is a news publisher."
with a full stop although (d) and (e) follow; and (d) reads "in respect of
diffuse mesothelioma (within the meaning of the Pneumoconiosis etc.
(Workers’ Compensation) Act 1979; and", the first parenthesis never being
closed. -/
inductive ClaimType
  /-- (c)(i) -/
  | defamation
  /-- (c)(ii) -/
  | maliciousFalsehood
  /-- (c)(iii) breach of confidence; the flag records whether it involves
  publication to the general public. -/
  | breachOfConfidence (publicationToGeneralPublic : Bool)
  /-- (c)(iv) -/
  | misuseOfPrivateInformation
  /-- (c)(v) harassment; the flag records whether the defendant is a news
  publisher (r 48.2(2)(b): a person who publishes a newspaper, magazine or
  website containing news or information about or comment on current
  affairs). -/
  | harassment (defendantIsNewsPublisher : Bool)
  /-- (d) damages for diffuse mesothelioma (Pneumoconiosis etc. (Workers'
  Compensation) Act 1979). -/
  | mesothelioma
  | other
  deriving DecidableEq, Repr

/-- The facts about the proceedings in which the costs order is made. -/
structure Proceedings where
  capacity : Capacity
  /-- The proceedings are in England and Wales (needed for (2)(a)(i) and
  (iii)). -/
  inEnglandAndWales : Bool
  claim : ClaimType
  deriving DecidableEq, Repr

/-- r 48.2(2)(a): insolvency-related proceedings. Heads (i) and (iii) require
proceedings in England and Wales; heads (ii) and (iv) (administration) do
not. -/
def Proceedings.insolvencyRelated (p : Proceedings) : Bool :=
  match p.capacity with
  | .liquidator | .trusteeInBankruptcy | .companyBeingWoundUp => p.inEnglandAndWales
  | .administrator | .companyInAdministration => true
  | .other => false

/-- r 48.2(2)(c): publication and privacy proceedings. -/
def Proceedings.publicationAndPrivacy (p : Proceedings) : Bool :=
  match p.claim with
  | .defamation | .maliciousFalsehood | .misuseOfPrivateInformation => true
  | .breachOfConfidence pub => pub
  | .harassment news => news
  | .mesothelioma | .other => false

/-- r 48.2(2)(d): a mesothelioma claim. -/
def Proceedings.mesotheliomaClaim (p : Proceedings) : Bool := p.claim == .mesothelioma

/-- Which limb of r 48.2(1) governs. -/
inductive Category
  | insolvencyRelated
  | publicationAndPrivacy
  | mesothelioma
  /-- r 48.2(1)(a): everything else. -/
  | general
  deriving DecidableEq, Repr

/-- The category of the proceedings.

Modelling choice: the three special kinds are not mutually exclusive on the
facts (e.g. a liquidator suing for malicious falsehood). The rule does not
say which relevant date then applies; this model takes insolvency first, then
publication and privacy, then mesothelioma. -/
def Proceedings.category (p : Proceedings) : Category :=
  if p.insolvencyRelated then .insolvencyRelated
  else if p.publicationAndPrivacy then .publicationAndPrivacy
  else if p.mesotheliomaClaim then .mesothelioma
  else .general

/-- When LASPO ss 44 and 46 came into force for one kind of proceedings
(`none`: not yet in force for that kind).

[QA r48-2-2-e] r 48.2(2)(e) reads: "“the relevant date” is the date on which
sections 44 and 46 of the Legal Aid, Sentencing and Punishment of Offenders
Act 2012 came into force in relation to proceedings of the sort in
question." That assumes one date for both sections. For publication and
privacy proceedings s 44 came into force on 6 April 2019 and s 46 has not
come into force, so there is no single relevant date
(`publication_relevant_dates_differ`); for mesothelioma claims neither
section is in force, so there is none (`mesothelioma_no_relevant_date`). The
dates appear nowhere in Part 48 or its practice direction. The two dates are
therefore recorded separately.

Modelling choice: s 44 abolished recovery of success fees and s 46 recovery
of insurance premiums, so the CFA limb r 48.2(1)(b)(i) is read against the
s 44 date and the insurance limb r 48.2(1)(b)(ii) against the s 46 date.
Where the relevant section is not yet in force for the proceedings, every
arrangement of that kind is "before the relevant date" (the old regime,
under which the success fee or premium remains recoverable, still applies). -/
structure CommencementDates where
  /-- s 44 (conditional fee agreements: success fees). -/
  s44 : Option Date
  /-- s 46 (recovery of insurance premiums). -/
  s46 : Option Date
  deriving DecidableEq, Repr

/-- r 48.2(2)(e): the relevant dates for each special kind of proceedings.
They are fixed by commencement orders, not by the rule, so they are inputs;
`laspoRelevantDates` records the actual dates. -/
structure RelevantDates where
  insolvencyRelated : CommencementDates
  publicationAndPrivacy : CommencementDates
  mesothelioma : CommencementDates
  deriving DecidableEq, Repr

/-- The dates for a category; in ordinary proceedings both sections came
into force on 1 April 2013 (S.I. 2013/77 art 3(a), (c), with art 4; art 2(1)
had brought them in on 19 January 2013 only for making rules), matching
r 48.2(1)(a). -/
def RelevantDates.forCategory (rd : RelevantDates) : Category → CommencementDates
  | .general => ⟨some commencementDate, some commencementDate⟩
  | .insolvencyRelated => rd.insolvencyRelated
  | .publicationAndPrivacy => rd.publicationAndPrivacy
  | .mesothelioma => rd.mesothelioma

/-- The cut-off for conditional fee agreements (r 48.2(1)(a)(i), (b)(i)):
1 April 2013, or the date s 44 came into force for the proceedings. -/
def cutOff (rd : RelevantDates) (c : Category) : Option Date := (rd.forCategory c).s44

/-- The cut-off for insurance policies (r 48.2(1)(a)(ii), (b)(ii)):
1 April 2013, or the date s 46 came into force for the proceedings. -/
def cutOffInsurance (rd : RelevantDates) (c : Category) : Option Date := (rd.forCategory c).s46

/-- `d` is before the cut-off `co`; with no cut-off (section not in force)
every date is. -/
def beforeCutOff (d : Date) : Option Date → Bool
  | none => true
  | some co => decide (d.num < co.num)

/-! ## r 48.2(1): pre-commencement funding arrangements -/

/-- A funding arrangement within old r 43.2(1)(k), with the dates r 48.2(1)
looks at. -/
inductive Arrangement
  /-- (k)(i) a conditional fee agreement with a success fee:
  `entered` is the date the agreement was entered into;
  `specificallyForMatter` whether it was entered into specifically for
  advocacy or litigation services in the matter that is the subject of the
  proceedings (limb (aa)); `servicesFrom` the date (if any) on which such
  services were first provided under it in connection with that matter
  (limb (bb)). -/
  | cfa (entered : Date) (specificallyForMatter : Bool) (servicesFrom : Option Date)
  /-- (k)(ii) an insurance policy: `takenOut` is the date the party seeking
  to recover the premium took out the policy in relation to the
  proceedings. -/
  | insurance (takenOut : Date)
  /-- (k)(iii) an arrangement with a membership organisation: `made` is the
  date the agreement to meet the costs was made; `specificallyForOtherPartiesCosts`
  whether it was made specifically in respect of the costs of other parties
  to proceedings relating to the matter. -/
  | membership (made : Date) (specificallyForOtherPartiesCosts : Bool)
  deriving DecidableEq, Repr

/-- r 48.2(1): whether `a` is a pre-commencement funding arrangement in
proceedings of category `c`, given the relevant dates.

* CFA ((a)(i), (b)(i)): entered into before the cut-off (`cutOff`, the s 44
  date), and either specifically for the matter (aa) or with services
  provided under it in connection with the matter before the cut-off (bb).
* Insurance ((a)(ii), (b)(ii)): policy taken out before the cut-off
  (`cutOffInsurance`, the s 46 date).
* Membership organisation ((a)(iii)): agreement made before 1 April 2013
  specifically in respect of other parties' costs. Limb (b) has no
  membership-organisation head, so in the special kinds of proceedings such
  an arrangement is never a pre-commencement funding arrangement. -/
def isPreCommencement (rd : RelevantDates) (c : Category) : Arrangement → Bool
  | .cfa entered specific servicesFrom =>
    let d := cutOff rd c
    beforeCutOff entered d &&
      (specific || servicesFrom.any (fun s => beforeCutOff s d))
  | .insurance takenOut => beforeCutOff takenOut (cutOffInsurance rd c)
  | .membership made specific =>
    c == .general && decide (made.num < commencementDate.num) && specific

/-- The regime that governs the funding arrangement's costs consequences. -/
inductive Regime
  /-- r 48.1(1): Parts 43–48 and the Costs Practice Direction as in force
  immediately before 1 April 2013 (with any later practice-direction
  modifications). -/
  | pre2013Rules
  /-- The rules currently in force. -/
  | currentRules
  deriving DecidableEq, Repr

/-- r 48.1(1): the old provisions apply to a pre-commencement funding
arrangement; otherwise the current rules apply. -/
def regime (rd : RelevantDates) (p : Proceedings) (a : Arrangement) : Regime :=
  if isPreCommencement rd p.category a then .pre2013Rules else .currentRules

/-! ## Theorems -/

/-- **r 48.2(1)(a)**: in ordinary proceedings the cut-off is 1 April 2013,
whatever the relevant dates are, for CFAs and insurance alike. -/
theorem cutOff_general (rd : RelevantDates) :
    cutOff rd .general = some (Date.ofYMD 2013 4 1) ∧
      cutOffInsurance rd .general = some (Date.ofYMD 2013 4 1) := ⟨rfl, rfl⟩

/-- **r 48.2(1)(a)(i)–(ii), (b)(i)–(ii)**: a conditional fee agreement
entered into, or an insurance policy taken out, on or after the cut-off for
the proceedings is not a pre-commencement funding arrangement, whatever
services were provided under the agreement. The cut-off must exist (the
relevant section must be in force for the proceedings). -/
theorem not_preCommencement_after_cutOff (rd : RelevantDates) (c : Category) (a : Arrangement)
    (d co : Date)
    (ha : (∃ b s, a = .cfa d b s) ∧ cutOff rd c = some co ∨
      a = .insurance d ∧ cutOffInsurance rd c = some co)
    (hd : co.num ≤ d.num) :
    isPreCommencement rd c a = false := by
  have hb : beforeCutOff d (some co) = false := by
    simp only [beforeCutOff, decide_eq_false_iff_not]
    omega
  rcases ha with ⟨⟨b, s, rfl⟩, h⟩ | ⟨rfl, h⟩
  · simp [isPreCommencement, h, hb]
  · simp [isPreCommencement, h, hb]

/-- **r 48.2(1)(a)(iii)**: an agreement with a membership organisation made
on or after 1 April 2013 is not a pre-commencement funding arrangement in any
proceedings. -/
theorem membership_not_preCommencement_after_commencement (rd : RelevantDates) (c : Category)
    (m : Date) (b : Bool) (hm : commencementDate.num ≤ m.num) :
    isPreCommencement rd c (.membership m b) = false := by
  have hd : decide (m.num < commencementDate.num) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [isPreCommencement, hd]

/-- **r 48.2(1)(a)(i)(bb)**: a CFA entered into before the cut-off but not
specifically for the matter qualifies only if services were provided under
it in connection with the matter before the cut-off. -/
theorem cfa_general_needs_early_services (rd : RelevantDates) (c : Category) (e : Date)
    (he : beforeCutOff e (cutOff rd c) = true) (s : Option Date) :
    isPreCommencement rd c (.cfa e false s) = s.any (fun x => beforeCutOff x (cutOff rd c)) := by
  simp [isPreCommencement, he]

/-- **r 48.2(1)(b)**: a membership-organisation arrangement is never
pre-commencement in insolvency-related, publication and privacy, or
mesothelioma proceedings, however early it was made. -/
theorem membership_special_never (rd : RelevantDates) (c : Category) (hc : c ≠ .general)
    (m : Date) (b : Bool) : isPreCommencement rd c (.membership m b) = false := by
  cases c <;> simp_all [isPreCommencement]

/-! ## Dated examples -/

/-- The actual relevant dates (r 48.2(2)(e)), from the commencement notes
to LASPO ss 44 and 46 on legislation.gov.uk (14 December 2026)
[QA r48-2-2-e]:

* insolvency-related proceedings: ss 44 and 46 in force 6 April 2016
  (LASPO (Commencement No. 12) Order 2016, S.I. 2016/345, art 2; its
  description of the proceedings is the one in r 48.2(2)(a));
* publication and privacy proceedings: s 44 in force 6 April 2019 (LASPO
  (Commencement No. 13) Order 2018, S.I. 2018/1287, art 2); s 46 not in
  force for them;
* mesothelioma claims: neither s 44 nor s 46 in force. -/
def laspoRelevantDates : RelevantDates :=
  ⟨⟨some (Date.ofYMD 2016 4 6), some (Date.ofYMD 2016 4 6)⟩,
   ⟨some (Date.ofYMD 2019 4 6), none⟩,
   ⟨none, none⟩⟩

/-- **r 48.2(2)(e)** [QA r48-2-2-e]: in publication and privacy proceedings
ss 44 and 46 have different commencement dates (s 46 none), so the single
"relevant date" the rule assumes does not exist. -/
theorem publication_relevant_dates_differ :
    laspoRelevantDates.publicationAndPrivacy.s44 = some (Date.ofYMD 2019 4 6) ∧
      laspoRelevantDates.publicationAndPrivacy.s46 = none := ⟨rfl, rfl⟩

/-- **r 48.2(2)(e)** [QA r48-2-2-e]: for mesothelioma claims neither section
has come into force, so there is no relevant date at all. -/
theorem mesothelioma_no_relevant_date :
    laspoRelevantDates.mesothelioma = ⟨none, none⟩ := rfl

/-- With the actual dates, a CFA made specifically for the matter, or an
ATE policy, in a mesothelioma claim is a pre-commencement funding
arrangement however recent (ss 44, 46 not in force for such claims). -/
theorem mesothelioma_always_pre (p : Proceedings) (hp : p.category = .mesothelioma)
    (e : Date) (s : Option Date) :
    regime laspoRelevantDates p (.cfa e true s) = .pre2013Rules ∧
      regime laspoRelevantDates p (.insurance e) = .pre2013Rules := by
  refine ⟨?_, ?_⟩ <;> simp_all [regime, isPreCommencement, cutOff, cutOffInsurance,
    RelevantDates.forCategory, laspoRelevantDates, beforeCutOff]

/-- With the actual dates, an ATE premium in publication and privacy
proceedings is always within the old regime (s 46 not in force for them),
while a CFA success fee is only if the CFA predates 6 April 2019. -/
theorem publication_insurance_always_pre (p : Proceedings)
    (hp : p.category = .publicationAndPrivacy) (d : Date) :
    regime laspoRelevantDates p (.insurance d) = .pre2013Rules := by
  simp [regime, hp, isPreCommencement, cutOffInsurance, RelevantDates.forCategory,
    laspoRelevantDates, beforeCutOff]

/-- An ordinary personal injury claim. -/
def piClaim : Proceedings := ⟨.other, true, .other⟩

/-- A CFA specifically for the matter, signed on Sunday 31 March 2013, is a
pre-commencement funding arrangement; one signed on Monday 1 April 2013 is
not. -/
example : regime laspoRelevantDates piClaim (.cfa (Date.ofYMD 2013 3 31) true none) = .pre2013Rules := by
  decide
example : regime laspoRelevantDates piClaim (.cfa (Date.ofYMD 2013 4 1) true none) = .currentRules := by
  decide

/-- A general retainer CFA signed in 2012, under which work on the matter
first began on 2 April 2013, is not pre-commencement (limb (bb) fails); had
work begun on 28 March 2013 it would be. -/
example : regime laspoRelevantDates piClaim
    (.cfa (Date.ofYMD 2012 6 1) false (some (Date.ofYMD 2013 4 2))) = .currentRules := by decide
example : regime laspoRelevantDates piClaim
    (.cfa (Date.ofYMD 2012 6 1) false (some (Date.ofYMD 2013 3 28))) = .pre2013Rules := by decide

/-- An ATE policy taken out on 15 May 2013 is governed by the current rules
in a PI claim, but by the old rules in a liquidator's claim in England and
Wales, where the cut-off is 6 April 2016. -/
def liquidatorClaim : Proceedings := ⟨.liquidator, true, .other⟩

example : liquidatorClaim.category = .insolvencyRelated := by decide
example : regime laspoRelevantDates piClaim (.insurance (Date.ofYMD 2013 5 15)) = .currentRules := by
  decide
example : regime laspoRelevantDates liquidatorClaim (.insurance (Date.ofYMD 2013 5 15)) = .pre2013Rules := by
  decide

/-- r 48.2(2)(a)(i): a liquidator's claim brought outside England and Wales is
not insolvency-related; r 48.2(2)(c)(v): harassment is publication and
privacy proceedings only against a news publisher. -/
example : (Proceedings.mk .liquidator false .other).category = .general := by decide
example : (Proceedings.mk .other true (.harassment false)).category = .general := by decide
example : (Proceedings.mk .other true (.harassment true)).category = .publicationAndPrivacy := by decide

/-- A libel claimant's CFA of 1 March 2019 is pre-commencement; one of
1 May 2019 is not; an ATE policy of 1 May 2025 still is. -/
def libelClaim : Proceedings := ⟨.other, true, .defamation⟩

example : regime laspoRelevantDates libelClaim
    (.cfa (Date.ofYMD 2019 3 1) true none) = .pre2013Rules := by decide
example : regime laspoRelevantDates libelClaim
    (.cfa (Date.ofYMD 2019 5 1) true none) = .currentRules := by decide
example : regime laspoRelevantDates libelClaim
    (.insurance (Date.ofYMD 2025 5 1)) = .pre2013Rules := by decide

/-- A liquidator's CFA signed on 5 April 2016 is pre-commencement; one
signed on 6 April 2016 is not. -/
example : regime laspoRelevantDates liquidatorClaim
    (.cfa (Date.ofYMD 2016 4 5) true none) = .pre2013Rules := by decide
example : regime laspoRelevantDates liquidatorClaim
    (.cfa (Date.ofYMD 2016 4 6) true none) = .currentRules := by decide

end Part48
end CPR
