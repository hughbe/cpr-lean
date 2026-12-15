# Progress log

## Parts 7 (rest), 8, 9 — done
- Part 7 rest: 15 table entries; rr 7.1A–B, 7.2, 7.7, 7.8, 7.11 formalised; 7.4(3)–(4) added. Theorems on r 7.7 notices (≥14 days), response pack, HRA claims.
- Part 8: links to Part 12 — default judgment impossible in Part 8 claims; evidence timetable closes within 70 days absent order; r 8.9 multi-track.
- Part 9: no default judgment while particulars awaited; acknowledgment protects ≥28 days after particulars.
- Modelling choices to review: r 8.9(b)(i) printed text "rule 14.2 does apply" looks contradictory — flagged; r 7.7(2) notice period counted as clear days; r 8.4 judged at the hearing.
- Local stand-ins to unify later: Part 8 `AdditionalClaim.mayMake` (Part 20), `Track` (Part 26).

## Parts 18, 19, 20 — done
- Part 18: rr 18.1–18.2 formalised.
- Part 19: Main.lean (19.1–19.13) + DerivativeAndGroup.lean (19.14–19.26). Key theorem `add_after_limitation` (r 19.6): after limitation a party can be added only via 19.6(3)(b)/(c) or the PI route in 19.6(4); mistake ground supports substitution only.
- Part 20: rr 20.1–20.13; counterclaim with defence needs no permission; r 20.7 window contains r 20.4 window; 20.11 and Part 12 regimes exclusive.
- To review: r 19.2(4)(a)/(b) printed without "and"/"or" — modelled as alternatives (proved conjunctive reading implies it); r 19.13(9) garbled on page, not modelled; r 19.6(4) read as free-standing PI route.

## Parts 10 (rest), 11, 12 (rest), 13 — done
- Live Part 12 page has rr 12.1–12.12 only (no 12.5A / 12.13); interest is r 12.7.
- Part 10 rest: r 10.2 proved consistent with r 12.3(1); r 10.5 signatures; r 10.6 withdrawal.
- Part 11: `aos_without_application_accepts` — AoS + no application within 14 days ⇒ treated as accepting jurisdiction.
- Part 12 rest: request vs application (12.4, 12.11), interest (12.7), r 12.12 satisfaction; the two default kinds are mutually exclusive.
- Part 13: `wrongly_entered_must_set_aside` — r 13.2 mandatory set aside when r 12.3 conditions failed; r 13.3 promptness is a factor, not a bar.
- To review: State Immunity Act s 12(2) two-month period vs r 12.11 wording; r 12.2/6.17 breaches left to r 13.3; Part 13 has local `Kind`/`AbandonedRemedy` stand-ins for Part12.Rest types.

## Parts 14, 15 (rest), 16, 17 — done
- Current Part 14 (substituted 1 Oct 2023) sets no 14-day time for admitting; the old r 14.2 period is gone.
- Part 14: post-commencement admissions need permission to withdraw; protocol admissions (r 14.3); judgment on admission; r 14.2(8) passed dates.
- Part 15 rest: r 15.11 automatic stay `stayed_iff`; r 15.10 stay from day 29; r 15.8 reply timing.
- Part 16: `takenAsAdmitted_iff` (r 16.5(5)); value bands; amount in money claims admitted only expressly.
- Part 17: after-service amendments need consent/permission; r 17.4 new facts after limitation barred.
- To review: a non-compliant denial (no reasons) still counts as a denial under r 16.5; r 15.10 stay automatic from day 29.

## Parts 2 (rest), 4, 5 — done
- Part 2 Interpretation: r 2.1 scope (7 excluded kinds), r 2.3 definitions incl. statement of case (6 kinds + further info), r 2.4 who may act, r 2.6 sealing.
- Part 4: single rule (printed "4."), forms and variation.
- Part 5: r 5.4C non-party access — `soc_without_permission_only_if`; nothing obtainable before any defendant responds (absent listing/judgment).
- To review: County Court judges list from s 5 CCA 1984 written from memory; "child" defined locally (Part 21 to unify).

## Parts 1, 3 — done
- Part 1: r 1.1(2) elements, proportionality factors, r 1.2 qualified objectives in Parts 76/79/80/82/88.
- Part 3 Main (Section I): strike-out grounds incl. SLAPP r 3.4(2)(d); r 3.8(4) agreed extension ≤ 28 days (`AgreedExtension.le_28`), no oral/retrospective; r 3.9 needs evidence; fee sanctions; r 3.10.
- Part 3 Costs (Sections II–III): costs management under £10m (r 3.12); budget 21/7 days before CMC; r 3.15(5) budgeting cost caps; r 3.18 recovery ≤ budget; costs capping.
- To review: Denton not modelled (case law); r 3.8(4) 28 days measured from original deadline (successive agreements cannot exceed 28 total).

## Part 6 (rest) — done
- ClaimForm.lean (6.1–6.19), OtherDocuments.lean (6.20–6.29), OutOfJurisdiction.lean (6.30–6.52). 40 formalised / 2 partial / 9 structural / 1 omitted (6.41).
- r 6.9 table as function; `permittedTarget`; r 6.17 certificate; r 6.32/6.33 permission; r 6.35(2) Scotland/NI periods = ordinary + 7 days.
- Current r 6.35 has no Convention-territory table (paras (3)–(4) gone).
- To review: r 6.15(4)(c) "or" read as requiring all three periods; LLP served as body corporate under r 6.5(3)(b).
- Duplicate to merge: OtherDocuments.DocAlternativeService vs ClaimForm r 6.15 structure.

## Parts 21, 22, 23 — done (wave 1 complete)
- Part 21: protected party always needs a litigation friend; step without one ineffective unless court orders (r 21.3(4)); settlement invalid without approval (r 21.10); age 18 via 216 calendar months.
- Part 22: what must be verified; unverified statement of case effective but not evidence.
- Part 23: `lastDayBefore_sound` (general r 2.8 soundness lemma — candidate to move into Part02); r 23.7 3-day notice examples incl. Easter 2025; r 23.10 7 days with r 2.8(5) Boxing Day example.
- To review: r 21.12 opens "Subject to paragraph (7)" — looks like slip for (8); 29 Feb birthday reaches 18 on 28 Feb.

## Part 31 — done
- Main (31.1–31.15) + Applications (31.16–31.23); all 24 rows formalised (some paragraphs structural).
- Standard disclosure = three r 31.6 categories; r 31.21 cannot rely without permission; r 31.22 collateral use only under (a)–(c); pre-action disclosure needs all r 31.16(3) conditions.
- To review: fetch gave paraphrased text — fine wording of r 31.5 time limits ("not less than 14 days") rests partly on agent knowledge; check against page. Page silent on PD 57AD.

## Parts 35, 37, 38 — done
- Part 35: no expert without permission; r 35.6 written questions within 28 days; r 35.13 undisclosed report unusable without permission; SJE fees joint & several.
- Part 37: tender defence requires payment in; payment out needs permission.
- Part 38: r 38.2 when consent/permission needed; set-aside ≤ 28 days; r 38.6 default costs up to service; r 38.7 fresh claim needs permission after defence.
- Stand-in to replace: `Part38.Qocs` written from memory of rr 44.14–44.16 → replace with Part 44.
- To review: r 35.14 4-day period computes Sunday as last day (business-day counting).

## Parts 32, 33, 34 — done (72 theorems, 36 dated examples)
- Part 32: r 32.10 late witness statement bars witness without permission; r 32.19 notice to prove (later of WS date and disclosure+7); r 32.14 honest belief defeats contempt.
- Part 33: hearsay notices; r 33.4 14-day window; r 33.6 plans/photos 21 clear days.
- Part 34: witness summons — permission if issued <7 clear days before trial; binds only if served ≥7 clear days before; Section III (EU evidence) revoked.
- Stand-ins: Part 22/23/31/32 facts as plain fields (now built — can be wired up).

## Parts 28, 29, 30 — done
- Part 28: r 28.3 protected dates cannot be varied by agreement; linked to r 2.11 note and r 3.8(4); 30-week figure is PD 28, modelled separately.
- Part 29: r 29.5 counterparts; PTR notice.
- Part 30: transfer criteria; competition claims must transfer (r 30.8).
- Duplicates to merge: Part 29 copies Part 28's timetable-variation model; `Part28.FastTrackLimits` stand-in for r 26.9(6).
- To review (paraphrased fetch): r 30.5(4) consent of "President of the BPD"; r 29.8(b) cross-ref to r 29.6(3); CCA 1984 ss 40–42 transfer directions from memory.

## Parts 39–42 — done
- Part 39: r 39.2(3) exhaustive privacy grounds + necessity; `set_aside_only_if_all_three` (r 39.3(5)); cross-Part: late r 39.3 application never succeeds, unlike r 13.3.
- Part 40: r 40.7 effect; r 40.11 pay within 14 days; slip rule; r 40.9A, 40.13A–40.14B in Rest.lean.
- Part 41: provisional damages; periodical payments security.
- Part 42: solicitor stays on record until notice filed AND served (r 42.2(5)).
- To review: r 42.2(6) lead-in appears to be missing a verb; r 39.4 cites r 28.5 (older versions r 28.6); r 39.9(4) cross-ref "rule 39(2)".

## Parts 24, 25 — done
- Current Part 24 has no admiralty in rem exclusion; only residential possession occupiers. Evidence 7/3 days before hearing; 14 days' notice.
- Part 25 restructured into six Sections: interim payments rr 25.20–25.25, security rr 25.26–25.29. r 25.23 has no (d). r 25.27(b)(i) has no Hague 2005 carve-out on the page.
- Theorems: summary judgment needs both r 24.3 limbs; interim payment ≤ likely net judgment; security only on a listed condition; impecunious individual claimant never a ground.

## Part 36 — done (4 files: Main, Acceptance, Consequences, FixedCosts; 28 formalised / 3 partial)
- Relevant period ≥ 21 days unless made <21 days before trial; never withdrawn within relevant period; accept any time unless withdrawn.
- r 36.13 acceptance costs; r 36.17 "more advantageous" by one penny; additional amount 10% of first £500k + 5% above, cap £75k (`additionalAmount_le_75000`, `_mono`); `enhanced_ge_ordinary`; r 36.17(6) interest cap.
- Section II fixed-costs tables (PD 45 Tables 10–15) abstract; r 36.24 is costs-after-judgment (not deduction of benefits).
- Stand-ins to merge: `Basis` + indemnity ≥ standard (Part 44); abstract FixedTable (Part 45).

## Parts 26, 27 — done (wave 2 complete)
- Part 26: canonical `Part26.Track`; `exactly_one_normal_track`; value ignores interest/costs/CN; £10k/£25k/£100k boundaries; PSLA limits £1,000/£1,500/£5,000; DQ dates; r 26.19 jury 28 days.
- Part 27: r 27.2 Parts 31/36 do not apply; r 27.11 set-aside; costs bounded absent unreasonable behaviour (£4,000 claim ≤ £1,130). PD 27A / PD 45 Table 2 figures kept as separate named data.
- IMPORTANT to review:
  - justice.gov.uk page (updated 6 Apr 2024) shows r 26.6 mediation as opt-in — predates the compulsory small claims mediation from 22 May 2024. The mirror may lag the in-force text; verify against legislation.gov.uk.
  - r 26.9(10) applied literally gives an odd result (£5k clinical negligence with liability admitted → multi-track). Needs legal review.
  - No consent rule for allocating above-limit claims to small claims (old r 26.7(3) gone).
  - r 27.14(1) refers to a non-existent paragraph (5).
- Merge: Part08.Track → Part26.Track (conversion + round-trip proofs provided).

## Parts 49, 50, 51 — done
- r 51.1 omitted from 6 Apr 2021; r 51.3 (emergency PDs) added; pilot PDs time-limited (`eventually_unchanged`); 12 live Part 51 PDs listed.
- r 50(2): CPR apply subject to the Schedules (not vice versa). Remaining RSC Orders 79, 109, 115; CCR Orders 1, 28, 39, 44, 49 (from legislation.gov.uk).
- r 49.1 power to modify/disapply only from 6 Apr 2025.
- KEY SOURCE NOTE: legislation.gov.uk CPR (SI 1998/3132) states it is up to date to 14 Dec 2026; justice.gov.uk Schedule pages last updated 2017 and stale. A verification pass of every Part against legislation.gov.uk is recommended.

## Part 46 — done (Main: rr 46.1–46.14; Review: rr 46.15–46.28)
- Litigant in person rate £24/h (PD 46 para 3.4), not £19; recoverable ≤ ⌊2/3 represented⌋ + disbursements.
- Wasted costs need reasonable opportunity, improper/unreasonable/negligent conduct, causation.
- Aarhus caps £5,000 / £10,000 / £35,000; IPEC scale caps £60,000 / £30,000.
- s 70(9) Solicitors Act 1/5 rule modelled as statute.
- Stand-ins: local `Basis`, `Assessment` (to unify with Part 44/47).
- To review: r 46.23(4)(a) refers to "paragraph (2)" — read as (3).

## Part 44 — done (Main 44.1–44.8, Orders 44.9–44.12 + 44.18, QOCS 44.13–44.17)
- `Bill.standard_le_indemnity`; r 44.7 pay within 14 days; r 44.9 Part 36 acceptance deems a standard-basis order; QOCS: enforceable ≤ aggregate of damages+interest+costs, 0 if nothing recovered; r 44.15/44.16 exceptions; SLAPP r 44.2(9).
- Part38.Qocs stand-in is WRONG beyond the simple case (merges r 44.15/44.16, per-order not shared cap, no timing, no scope). Consolidation task: replace with `Part44.QOCS.Case` via `ofPart38`.
- justice.gov.uk URLs for some Parts changed (e.g. /part-44-general-rules-about-costs); /part44 returns 404.

## Parts 55, 56 — done
- Part 55: Main (Section I + Wales IV), Accelerated (II + V), InterimPossession (III). Hearing window day 29–56 after issue; service ≥21 clear days before; no AoS, defence 14 days, no default judgment (via Part12 Exclusions); accelerated conditions r 55.12; IPO 72-hour rule.
- Part 56: unopposed 1954 Act claims use Part 8 → no default judgment, multi-track.
- To review: r 55.15(4)(a) late defence does not prevent the stay (literal reading); r 55.7(4) applied to accelerated sections too; r 55.9(3) trial-costs cap is a parameter pending Part 45.

## Parts 53, 54 — done
- Part 53: only rr 53.1–53.6 on page (defamation detail in PD 53B); summary disposal bars Part 24.
- Part 54: Main (54.1–54.7A), Procedure (54.8–54.20), Planning & Environmental (Sections II–III). `late_whatever_promptness`: after grounds + 3 calendar months, out of time regardless of promptness or agreement; planning 6 weeks; procurement 30 days via reg 92 PCR 2015 / s 106 Procurement Act 2023; TWM refusal cannot be renewed; acknowledgment 21 days not variable.
- Page has no statutory review section and no UT transfer rule beyond r 54.7A/54.20.
- To review: r 53.5(2) cross-refs use pre-Oct-2023 Part 24 numbering; Transport PSO reg 24(1) not found.
- Duplicates: `doneWithin`/`actWithin` duplicate `Part03.doneWithin`.

## Parts 47, 48 — done
- Part 47: Main (47.1–47.14), Provisional (47.15), Rest (47.16–47.24). Commence within 3 months; points of dispute 21 days; DCC earliest day notice+22 and must be set aside if premature; provisional assessment ≤ £75,000 (PD 47 para 14.1), costs cap £1,500 + VAT/fees; appeal from ACO 21 days.
- Part 48: LASPO cut-off 1 April 2013; special-proceedings relevant dates are inputs (illustrative 2016/2019/2022 — verify against commencement orders).
- Stand-in: local Part 36 in Part47/Rest → replace with Part36 modules.
- To review: r 47.6(1)(c) truncated on page; r 47.18(5) "where paragraph (3) does not apply" possibly slip for (4).

## Part 52 — done (Main, JudicialReview, Appeal, Special)
- Appellant's notice 21 days unless lower court directs; filed day 22 late (unless office closed on day 21 — Easter Monday 2024 example); service within 14 days of sealing (not 7 days after filing); respondent's notice 14 days, served within 7 days of filing.
- `second_implies_first`, `real_prospect_insufficient_for_second_appeal`; `allowed_iff` (r 52.21(3) wrong / serious irregularity); `reopen_requires_all_three` (r 52.30); appeal not a stay.
- To review: r 52.11(3) refers to a test "under rule 52.6(2)" which has none — likely slip for 52.6(1).

## Parts 70, 71, 72 — done (cross-checked with legislation.gov.uk)
- Part 70: methods (PD 70 para 1.1); no attachment of earnings in the High Court; r 70.6 set-aside ends enforcement.
- Part 71: personal service ≥14 clear days before hearing (r 71.3, not 71.5); no contempt if requested expenses unpaid or affidavit missing.
- Part 72: interim TPDO binds only from service; debtor served ≥7 days after third party and ≥7 days before hearing; bank discloses within 7 days; no hardship order for companies. No building-society minimum-balance rule exists.
- justice.gov.uk vs legislation.gov.uk: "PD 70" vs "PD 70A" (S.I. 2021/855); r 72.7(2)(b) wording. S.I. 2026/97 unapplied changes affect Part 77.

## Parts 58, 59, 60 — done (cross-checked with legislation.gov.uk)
- Part 58 (Commercial Court): AoS always required; particulars within 28 days after AoS; default judgment for failure to acknowledge without particulars; defence 28 days after particulars; reply 21 days; check-list date variable by agreement but CMC/PTR/trial protected; parties draw up orders.
- Part 59 (Circuit Commercial): restates Part 58 machinery locally — merge with Part 58 later. r 59.7(1) still cites pre-2022 r 12.10/12.11 numbering; justice.gov.uk still says "mercantile".
- Part 60 (TCC): reply 21 days; check-list date stays protected.
- Text differences: r 58.4(2) "applies applies" on legislation.gov.uk; "Supreme Court Act 1981" still in Part 60.

## Parts 57, 57A — done (legislation.gov.uk text, current to S.I. 2026/817 in force 1 Oct 2026)
- Part 57A replaced from 1 Oct 2026 ("The Business and Property Division"); rules numbered 57.A1–57.A3 in body. Lists live in PD 57AA (out of scope, not fetchable).
- Part 57: probate AoS = r 10.3 + 14 days, same day as defence; no default judgment; probate claimant cannot discontinue without order; 1975 Act response r 8.3 + 7 days; 2013 Act intervention; guardianship first hearing ≥ issue + 57; presumption 7 years = 84 months.
- Text differences: "Dependents" vs "Dependants" r 57.1(1)(d); FPR 2010 vs 1991 r 57.15(2); r 57.4(4) prints "Rule 15(4)" (read as r 15.4).
- Stand-ins: Part57 Venue/Office/ServiceRoute overlap Part 30.

## Parts 63, 63A, 64 — done (legislation.gov.uk text)
- Part 63: patents defence = r 15.4(1)(b) + 14 days (≥42 days); r 63.11 abandonment after 14 days; IPEC: £500,000 limit, no agreed extensions, defence 70 days without pre-action confirmation, small claims ≤ £10,000, never fast/intermediate track. Costs caps live in r 46.21/PD 46 (noted only).
- Part 63A: Financial List — value alone never enough; >£50m + listed subject, or expertise.
- Part 64: trusts/estates Part 8 despite dispute; Beddoe via PD 64B (modelled as r 64.2(a)(ii)); charity permission 21 days, never refused on papers.
- Text: r 63.18(1)(b) "or" missing on justice.gov.uk; Part 64 still cites Charities Act 1993 s 33.

## Part 45 — done (Main, Commencement, Protocols, Tracks, NIHL, Disbursements)
- All PD 45 tables formalised in pence (April 2024 figures, justice.gov.uk). 117 decide examples incl. every PD worked example.
- FINDINGS: Table 12 not monotone in complexity band after issue below £3,615 damages (band 1 B(1) £2,168 > band 2 £1,645 at £1,000; band 3 > band 4 by £6); fast-track can exceed intermediate track (band 4, £100k, 3 extra defendants: £50,510 vs £50,493; stage A £17,684 vs S1 £17,601). r 45.11 escape never yields between FRC and 120% FRC.
- Printed-text defects: r 45.7(1) "49.50"; r 45.37 two "(i)"; r 45.50(4) lettering; r 45.51 "S8 and 9"; r 45.15(b) "apples".
- NOT cross-checked against legislation.gov.uk and figures may be stale (any uprating after April 2024 must be checked). Local Band stand-in → Part26.

## Parts 61, 62 — done (legislation.gov.uk text)
- Part 61 (Admiralty): in rem must be in Admiralty Court; collision defence 28 days; collision offers ≥21 clear days before trial, offeror never worse than apportionment; caution against arrest no bar; payment-out waterfall sound; limitation fund lapse.
- Part 62 (Arbitration): s 70(3)/(3A) 28-day challenge (Arbitration Act 2025 inserted (3A)); private hearing by default displacing r 39.2; no enforcement within 14 days of service of an order; set-aside application stays enforcement.
- Text: r 61.10(2) justice.gov.uk "it may" vs legislation.gov.uk "it must set" (2021) — modelled "must"; r 61.10(1) garbled on justice.gov.uk.
- Stand-ins: admiralty defence deadline an input (Part 58 now built — link later).

## Parts 73, 74, 75 — done (legislation.gov.uk text)
- Part 73: charging orders at CNBC; interim order service by day 21, certificate by day 28; objections; order for sale is r 73.10C (Part 8, not at CNBC); statutory context from Charging Orders Act 1979 s 1, s 3(4A)–(4E) and S.I. 2013/491 (£1,000 consumer credit floor); stop notices r 73.18 14 clear days.
- Part 74: post-Brexit (Sections IV–V omitted); 1920/1933 Acts and Hague 2019; 1933 Act 6-year limit (statutory); no enforcement during set-aside period.
- Part 75: traffic enforcement (S.I. 2022/71 regs 22–23); rr 75.10–75.11 replaced by r 75.9 from 1 Oct 2026.
- To verify: Hague 2019 start date for UK taken as 1 July 2025.
- Text: r 74.13(1)(d) justice.gov.uk still refers to LSC / r 43.2.

## Parts 81, 82, 83 — done (legislation.gov.uk text)
- Part 81 (contempt): r 81.4(2) statements, 13 of 19 always mandatory; breach never needs permission, false statement always does; solicitor's objection within 7 days defeats service; criminal standard; s 14 CCA 1981 two-year cap modelled as bound; warrant unenforceable >2 years without direction.
- Part 82 (closed material, JSA 2013): national-security disclosure never allowed; r 82.21 notice bars default judgment (linked to Part12); application ≥ notice + 15.
- Part 83 (writs & warrants): permission for sequestration / >6 years / change of parties; writ valid 12 months; no execution on Sundays/Christmas/Good Friday without order; eviction notice ≥14 clear days; part warrant ≥ £50; trespasser 3 months.
- Text: r 82.1(2)(da) (3 May 2023) missing from justice.gov.uk.

## Parts 65–69 — done (legislation.gov.uk text)
- Part 65 (anti-social behaviour, harassment): hearing ≥ issue + 29, service ≥ 21 clear days before; no default judgment; police copy only after service. The "8 clear days remand" rule was omitted from CPR in 2018 (S.I. 2018/975) — now Sch 1 para 4 ASBCPA 2014, modelled as statutory context: consent extends only bail remands, never custody.
- Part 66 (Crown): r 66.4(1)–(2) tax set-off bars absolute; no execution against the Crown; no "permission" for default judgment against the Crown — r 12.4(5) Master/DJ consideration + r 24.4(2) instead.
- Part 67 (solicitors): Part 8; s 69(3) SA 1974 £5,000 county-court limit.
- Part 68 (EU (Withdrawal) Act 2018 references, inserted 1 Oct 2024); Part 69 (receivers): individual only; objections to accounts 14 days.
- Text: r 65.10(2) still printed on justice.gov.uk though omitted 2014.

## Parts 76–80 — done (legislation.gov.uk text)
- Part 76 (Prevention of Terrorism Act 2005), 79 (financial restrictions / sanctions), 80 (TPIMs, incl. National Security Act 2023 amendments): shared closed-material pattern — closed material only to special advocate; no reliance without SA; SA gagged after service; must permit withholding where against public interest; governing objective wider than Part01 model (proved divergence).
- Part 77: actually SCPOs, quashing acquittals, release referrals (31 Dec 2025) — NOT restraint/receivership. S.I. 2026/97 interim SCPO rules not yet in force.
- Part 78: revoked 31.12.2020 (S.I. 2019/521); reg 27 saving formalised.
- Stand-ins: closed-material types duplicated across Parts 76/79/80 (and 82) — merge.
- Text: justice.gov.uk Part 80 page lacks S.I. 2023/1397 amendments.

## Parts 87, 88, 89 — done (legislation.gov.uk text)
- Part 87 (habeas corpus): renewal request 7 days; return must state all causes; appeal against refusal needs no permission (via Part 52).
- Part 88 (CTSA 2015 TEOs): directions hearing issue+15 to issue+28; closed-material pattern (another copy — merge).
- Part 89 (attachment of earnings): reply 8 days; £50 floor; objection 14 days; CAO distribution (fees first, shares monotone). Deduction/protected earnings rates are statutory (AEA 1971), not modelled.

## Parts 84, 85, 86 — done (legislation.gov.uk text)
- Part 84 (taking control of goods): notice of enforcement now 14 clear days (TCG Regs reg 6 as amended by S.I. 2026/366 from 1 May 2026; 7 days saved for earlier notices), 28 with debt-advice request; Saturdays count. One 12-month extension only; out-of-hours order agent only.
- Part 85: third-party notice within 7 days of removal; creditor admission releases; barring orders.
- Part 86: stakeholder must have no interest; respondent's statement within 14 days.
- OPEN: "12 months beginning with 29 Feb 2028" — Part 83 `lastDayOf12Months` ends 27 Feb 2029, Part 84 ends 28 Feb 2029. Settle on one rule (corresponding-date reasoning suggests 28 Feb).

# Re-check pass against legislation.gov.uk (Parts 1–56), 14 Dec 2026

## Parts 10–15 — re-checked
- Parts 10, 11, 12, 14, 15: no differences of substance. Part 14: confirmed no 14-day admission period (only r 14.6(5)).
- Part 13: r 13.4(1B)(b) now "Civil National Business Centre" (S.I. 2023/788); r 13.4(1)(c) words "under rule 14.12 … or rule 26.2" removed by S.I. 2011/3103 (justice.gov.uk still prints them); r 13.6(b) still cites r 12.4(3) — read as r 12.4(4) after the 2022 Part 12 substitution (possible drafting slip).
- Docstring/comment changes only; no declarations changed.

## Parts 6–9 — re-checked
- Part 6: r 6.37(5)(b) — justice.gov.uk still prints the old "permission for other documents" limb removed by S.I. 2022/783; model changed (`PermissionOrder.otherDocumentsPermitted` → `methodDirectionsGiven`; no users outside Part 6). FCDO naming; r 6.41 revoked by S.I. 2019/521. No 2024–26 amendments to Part 6.
- Part 7: none of substance. Part 9: none.
- Part 8: r 8.9(b)(i) justice.gov.uk "rule 14.2 does apply" vs legislation.gov.uk "does not apply" — model already followed the latter; new theorem `no_judgment_on_admission`.

## Parts 16–22 — re-checked
- Parts 16, 17, 18, 20, 22: no differences of substance (Part 16 page current to 10 Dec 2026).
- Part 19: r 19.2(4) "and" deliberately omitted by S.I. 2023/105 r 12(2) with nothing substituted — disjunctive reading kept, conjunctive kept as pre-2023 test (judgement call). r 19.13(9) is (a) r 10.4 + (b) r 10.5 with "defendant" read as person served — now formalised (`R19_13_9`, `NoticeAcknowledgment`).
- Part 21: r 21.12(7) "Subject to paragraph (8)" (justice.gov.uk misprints "(7)"); r 21.12(8) 25% cap base is net of CRU-recoverable sums (justice.gov.uk omits) — new `withinCostsCapNet`, `withinBothCaps`, theorems. No 2024–26 amendments to Part 21.

## Parts 1–5 — re-checked
- Part 1, 4, 5: no differences of substance (2024–25 ADR and Part 4/5 changes already modelled).
- Part 2: new r 2.1(4) and "Online Procedure Rules" definition (S.I. 2026/97, in force 7 Sep 2026) — `Proceedings` gains `governedByOPR`/`appliedByOPRProvision`, `rulesApply_ordinary` gains a hypothesis; r 2.1(2) table enactments updated (S.I. 2011/1045 — justice.gov.uk still old); "designated money claim" revoked 2022 (kept, docstring marks revoked). Part 2 page current to 13 Dec 2026. Time.lean comment only.
- Part 3: r 3.18(c) also refers to r 3.15(4) comments (justice.gov.uk drops it) — new `RecordedComment`/`StandardBasisAssessment`; r 3.16(2) omitted from 1 Oct 2026 (S.I. 2026/817). SLAPP r 3.4(2)(d) in force 18 Jun 2025.

## Parts 28–35 — re-checked
- Parts 28, 29, 32, 33, 34, 35: no differences of substance (2023–24 fast/intermediate track and ADR changes already modelled; local stand-ins still match).
- Part 30: r 30.2(2) and "or (2)" in r 30.2(3) omitted 2014 (S.I. 2014/407) but still on justice.gov.uk — removed `WrongCentreOrder`/`mayMakeWrongCentreOrder` (unused elsewhere).
- Part 31: r 31.23(2) (Attorney General / permission) omitted 2012 (S.I. 2012/2208) — permission now comes from r 81.3(5)(b) for everyone; `private_needs_permission` replaced by `needs_permission`, new `applicationMayProceed`. PD 57AD docstring corrected.

## Parts 36–40 — re-checked
- No rule in Parts 36–40 amended since 1 Oct 2023 (Part 39 current to 13 Dec, Part 40 to 12 Dec 2026).
- Part 36: r 36.17(8) now cites r 36.24 (justice.gov.uk r 36.21); r 36.28(b) cites r 45.29 (justice.gov.uk r 45.18). Model fix: r 36.23(4) consequences apply whenever a Protocol offer is accepted after leaving the Protocol — `fixed_within_period` gains hypothesis. Section II is rr 36.22–36.24. r 36.24(7) soft-tissue limit not modelled. Field `softTissue36_21` name kept for API stability.
- Part 39: r 39.2(4) "any person" (S.I. 2023/788); no 2024–26 open-justice amendments.
- Parts 37, 38, 40: no differences of substance. Part38.Qocs docstring now states its limits (replacement still pending).

## Parts 23–27 — re-checked
- Parts 23, 24, 25: no differences of substance (Part 24 substituted 1 Oct 2023; Part 25 substituted 6 Apr 2025, current to 12 Dec 2026).
- CORRECTION to earlier note: r 26.6 itself was NOT amended in May 2024. Compulsory small claims mediation comes from PD 51ZE (pilot under r 51.2; claims issued 22 May 2024 – 6 Apr 2027; specified-sum claims, not RTA/PI), which modifies rr 26.6, 27.8, 27.14, 45.13. Modelled alongside the rule in Part26/Procedure (`pilotApplies`, `referredUnderPilot`, `pilot_refusal_irrelevant` …) and Part27 (`compliesUnderPilot`, `withPilotMediation`). OCMC route via PD 51R and the r 45.13 modification not modelled.
- r 26.9(10): confirmed — current text still sends a £5,000 clinical negligence claim to the multi-track.
- r 27.14(1) "unless paragraph (5) applies" is a justice.gov.uk relic: (5)–(6) removed by S.I. 2013/262.

## Parts 49–56 — re-checked
- Part 49 heading is "Specific Proceedings" (justice.gov.uk "Specialist"). Part 50: CCR Ord 28 r A1 added to in-force list. Part 51: no change; pilot list unchanged.
- Part 52: S.I. 2026/817 r 11(1) words on r 62.10A decisions are in r 52.3(2) (justice.gov.uk puts them in (3)) — `venueAllowedArb`, behaviour of `furtherApplicationAvailable` changed. r 52.11(3) still says "rule 52.6(2)" in the official text (A1 candidate).
- Part 53: r 53.5(2) still uses pre-Oct-2023 Part 24 headings in the official text (A2 candidate).
- Part 54: still headed "Judicial Review and Statutory Review" but no statutory review Section (A2/A3 candidate); r 54.19(3), 54.32(2)–(3) omitted.
- Part 55: no CPR amendment; Renters' Rights Act 2025 s 2 (from 1 May 2026, private assured tenancies in England, S.I. 2026/421) removes s 21 — modelled as statutory context (`rraPermitsS21Claim`, `no_private_claim_after_cutOff`: no new private s 21 claim after 31 Jul 2026). Social housing commencement not made. Accelerated procedure rules unchanged (A3 candidate: Section II now largely spent for English private tenancies).
- Part 56: r 56.2(3) legislation.gov.uk "PD 55A" vs S.I. 2009/3390 as made "PD 56" (A4 candidate); r 56.5 s 116 / s 78 (justice.gov.uk footnote numbers run in).

## Parts 41–48 — re-checked
- Part 41: none. Part 42: r 42.2(6) substituted by S.I. 2025/106 (6 Apr 2025) — legislation.gov.uk prints garbled "is provided is revoked or withdrawn" (A4/A1 candidate); r 42.2(7) omitted.
- Part 44: QOCS 2023 amendments apply only to proceedings issued on/after 6 Apr 2023 (S.I. 2023/105 r 1(3)) — `Case.capPre2023`, `enforceableFor` added.
- Part 45: r 45.7(1) "49.50"→"45.50" fixed by S.I. 2026/97 (6 Apr 2026); "Navigate (Motor Insurance Policy Database)" r 45.58; misprints still in official text: r 45.15(b) "apples", r 45.37 two (i), r 45.50(4) lettering, r 45.51 "S8 and 9", stray ")" r 45.54(1). PD 45 figures unchanged since April 2024 (171st PD Update Oct 2024 removed Table 1 Section D etc.; no uprating to Dec 2026). Pre-Oct-2024 Table 1 Section D wording not found.
- Part 46: LiP rate £24/h only for time on/after 1 Oct 2025 (186th PD Update), £19 before — `lipHourlyRateOn`. r 46.23(4)(a) "paragraph (2)" still in official text.
- Part 47: r 47.6(1)(c) full text confirmed; r 47.18(5) "paragraph (3)" still in official text.
- Part 48: real LASPO dates — insolvency s 44 & s 46 6 Apr 2016 (S.I. 2016/345); publication/privacy s 44 6 Apr 2019 (S.I. 2018/1287), s 46 not in force; mesothelioma neither in force. Model restructured (`CommencementDates`, `cutOff : Option Date`); three theorem statements changed.

## Coordinator fix — "n months beginning with" (14 Dec 2026)
- New canonical `Date.lastDayOfMonthsBeginning` in Basic/Date.lean. Periods beginning on a day with no corresponding date (29 Feb, 31st…) now end on the last day of the later month, not the day before it.
- Fixed one-day-early bug in Part83 `lastDayOfMonthsBeginning`/`lastDayOf12Months` & `tcgExpiry`, Part54 `lastDayOfMonthsBeginningWith`, Part55 `lastDayOfMonthsBeginning`, Part75 `warrantLastValidDay` (all now delegate). Writ issued 29 Feb 2028 now valid to 28 Feb 2029. Full build passes.

## QA note (14 Dec 2026)
- Six range agents wrote `qa/Parts*.md` (fresh fetch of both sites, word diff, amending S.I.s as made where relevant). Merged into `CPR-QA-Note.md`: 237 entries (A1 75, A2 35, A3 9, A4 28, B1 47, B2 44) plus B3 lines per Part, observations, source currency and rejected candidates.
- Lean comments reconciled with the QA record (14 Dec 2026): six agents, one per range, swept every Lean file and corrected each source, history, instrument or category statement that the QA files or a fresh legislation.gov.uk check contradicted (about 100 statements in 77 files; comments only, code verified unchanged). Main themes: which site is wrong; slips in instruments as made vs legislation.gov.uk editorial errors; wrong S.I. numbers (e.g. Part 24 substitution S.I. 2023/788; Part 12 renumbering S.I. 2022/101; Part 48 commencement articles); "Supreme Court Act 1981" settled: CRA 2005 Sch 11 para 1(2) is a textual substitution "wherever they occur in any enactment", and s 140(1)(c) includes subordinate legislation, so occurrences in the CPR on 1 Oct 2009 already read "Senior Courts Act 1981" in law (A4, legislation.gov.uk not applied); only later-inserted words would be A2. All comments and QA note Section 4 now say this.
- Facts additionally verified: Arbitration Act 2025 ss 12(2)–(3) in force 1 Aug 2025 (S.I. 2025/905 reg 2), with s 17(4) transitional limit (Part 62 comment now states the model's scope); 2019 Hague Convention in force for the UK 1 Jul 2025 (HCCH status table); Part 87 inserted and RSC Ord 54 omitted by S.I. 2014/3299 rr 15–16; Part 89 inserted and CCR Ord 27 omitted by S.I. 2016/234 rr 20, 22.
- QA note corrections from the sweep: r 23.8 stray "with" on both justice.gov.uk headings; summary item r 57.9(4) is A2 not A1; Part 56 B3 (r 56.3(3)(b) shown as "Omitted"); r 77.30 Section 3 is rr 77.16–77.33; r 74.2(1)(f) is modelled (`Writ.inAid`); Part 87 r 87.3 contents mismatch is in the official text; Part 82 justice.gov.uk page carries 2026 changes; r 6.7(2) Lean reference.
- Known model gaps (not fixed): Part 62 models only amended s 70(3)–(3A); Part 78 `allRules` omits rr 78.5A–78.5B.
