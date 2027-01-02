<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Benchmark method questions A-M5, A-M6 and A-M9

> **Provenance.** An AI assistant prepared this research on 31 December 2026, at the author's request
> (« Il y a plein de questions pour lesquelles je n'ai pas de réponse et que tu devrais rechercher
> directement »). Every recommendation is a proposal for the author to ratify; nothing here is decided.
> Local working paths were replaced by the branch and commit they denote. The *declared-only list* is the
> 33 languages of [`genealogy-data/language.csv`](genealogy-data/language.csv) whose evidence is
> « déclaration-seule », joined with their rows in `relation_k7pl.csv` and `language_origin.csv`, in
> code-point order of names; it was extracted for this research and is not committed. Helper scripts are
> not committed either; each computed figure states what it was computed from.

Prepared on 31 December 2026 for the author's arbitration. This is a research note, not a decision: every
recommendation below waits for the author. Nothing was changed in any repository.

## How to read this report

Records read (read-only), in this directory at commit
`6f502610` (branch `claude/benchmark-notes-17987166196173`):

- PROT = `benchmark-protocol-2026-12-27.md` (878 lines)
- SYN = `performance-method-synthesis-2026-12-27.md` (456 lines)
- RES = `benchmark-preparation-resynthesis-2026-12-27.md`
- README = `README.md`

Questions and the author's answers: the arbitration questionnaire of 31 December 2026, quoted in [README.md](README.md).

Status markers for each claim taken from a source:

- **VERIFIED**: I read the passage in the source (full text, or the official document page).
- **VERIFIED (abstract)**: I read the abstract only, through its OpenAlex record; the claim is the abstract's.
- **RECORD-ONLY**: the bibliographic record is checked (OpenAlex, PubMed or doi.org), the content is not read; the
  report says what it relies on.
- **NOT VERIFIED**: neither.
- **COMPUTED**: an exact calculation I ran (exact binomial order statistics), not a literature claim. The scripts
  are not committed.

Inside each question, "Facts" (what the records or sources say), "Interpretation" (my reading) and
"Recommendation" (a proposal for the author) are kept in separate subsections.

## Summary of the recommendations

| Id | Recommended option | In one line |
|---|---|---|
| A-M5 | **Separate named series** | A common hygiene floor for every series, then a *frozen* series for K7PL's own regression tracking and a *randomised and interleaved* series for every comparison and claim. Numbers from different series are never compared. |
| A-M6 | **Baseline and peak, both disclosed**, behind a phase gate | Base is mandatory and is the only configuration that can carry a K7PL claim. Peak is optional, is never published without its base, and is first used to test whether a tuned comparator overturns a result. The pilot runs base only. |
| A-M9 | **Constants proposed per axis** (section A-M9.4) | 95 % intervals by hierarchical bootstrap. Simultaneous level for claim verdicts. A three-way decision against a band ±δ. δ = 0 for correctness counts. Repetition floors from Kalibera and Jones and exact order statistics. Every number is a placeholder to recalibrate from the pilot (A-T1). |

## Context: the three axes and what was already answered

Facts (records). The three axes are low-level native parallel performance, memory safety without a garbage
collector or reference counting, and resilience through durable execution and effective isolation (PROT:37).
Each test sheet has one primary metric that carries the verdict; secondary metrics are diagnostic (PROT:180).
There is no score across axes (PROT:184). The candidate primary metrics are:

- **Parallel**: time to solution at fixed work, throughput at a bounded latency percentile, parallel efficiency
  against both bases, fraction of the bandwidth ceiling, throughput normalised by real work (PROT:188).
- **Memory**: the curve of time against memory budget relative to the measured live set, application latency at
  high percentiles under memory pressure, resident footprint relative to the live set, reclamation delay
  (PROT:196). Application latency is primary and collector pause is diagnostic (PROT:198).
- **Resilience**: invariant violations counted by the oracle, acknowledged work lost, external effects
  duplicated, recovery time split into detection, restart, replay and catch-up, and useful throughput and tail
  latency during the fault relative to the steady state (PROT:206). The resilience tax in the healthy regime
  completes the set (PROT:210).

Answers already given (questions JSON):

- A-M1: cold start, transient and steady state are scored separately.
- A-M2: both fresh processes and iterations within a process.
- A-M3: the memory budget is swept as a curve.
- A-M4: both correctness oracles, by axis.
- A-M7: deterministic simulation and real execution are separate families.
- A-M8: both shared-abstraction and idiomatic workloads.
- A-M10: the common control sheet as drafted.
- A-T1: thresholds are fixed from the pilot's dispersion, before any campaign that claims a result.

---

## A-M5. Environment: randomised, frozen hygiene, or separate named series

### A-M5.1 What the records already say (facts)

- The execution protocol requires written environment hygiene: pinned machine, randomised or paired order, and
  hot or flushed caches depending on the question (PROT:94). Hygiene precedents named: LNT and Google
  Benchmark (PROT:96). Constants that cannot be controlled (turbo frequency, VM neighbours, NUMA placement) are
  declared as limits (PROT:98).
- "The environment is a variable and not a backdrop" (PROT:220, citing Mytkowicz et al.). Every factor known to
  matter is recorded, then randomised, varied systematically or paired, and never frozen silently. STABILIZER
  and Laaber et al. are given as precedents (PROT:222). Reference numbers come from characterised hardware
  (PROT:224). Longitudinal regression tracking on a stable machine comes before rankings (PROT:226).
- The environment threat: "le facteur figé en silence", with record-then-randomise-vary-or-pair as the defence
  (PROT:282).
- Arbitration 5 (PROT:831-837). Option A: randomise the factors that cannot be removed, and keep production
  randomisations such as ASLR (pyperf). Option B: frozen hygiene, ASLR disabled (Google Benchmark).
  **Recommendation of the record**: frozen hygiene for longitudinal regression tracking, randomisation or
  pairing for comparative claims, "en séries nommées séparément" (PROT:837). The same options appear at
  SYN:384-390 and RES:420. SYN:390 and SYN:426 record that the two doctrines are incompatible within one series.
- **A correction to the records.** SYN:71 says Mytkowicz et al. found performance shifts of "environ 10 pour
  cent". The paper does not say this (see S1 below). 10 % is the median speedup reported by the papers its
  authors surveyed. The layout effects they measured range from a 2 % to 8 % average spread to almost 300 % in
  one case.

### A-M5.2 What the sources say (facts, with status)

- **S1, Mytkowicz, Diwan, Hauswirth and Sweeney 2009. VERIFIED** (full text, author copy).
  - Changing the size of an unused environment variable changed one program's run time "frequently by about 33%
    and once by almost 300%" (Core 2). Link order alone gave a median max-min spread of 0.02 (Core 2) and 0.08
    (Pentium 4) on the O3 speedup ratio. For perlbench, the setup decides between "a 7% slowdown" and "a 8%
    speedup". The median speedup reported in the surveyed papers is 10 %, which this bias "can easily
    obfuscate".
  - They propose *setup randomization* to avoid the bias: 484 setups (22 link orders × 22 environment sizes),
    3 runs each, then a t-test, giving 1.007 ± 0.003 at 95 %. They propose *causal analysis* to detect it.
  - They note: "if we do not vary the experimental setup adequately then we may still end up with measurement
    bias". They themselves disabled stack randomisation "because it can make experiments hard to repeat".
- **S2, Curtsinger and Berger 2013 (STABILIZER). VERIFIED** (full text, author copy).
  - "A single binary constitutes just one sample from the space of program layouts, regardless of the number of
    runs."
  - STABILIZER re-randomises code, stack and heap layout every 500 ms by default, with a median overhead of 6.7 %.
    Re-randomisation makes run times approximately Gaussian, which allows ANOVA or t-tests at α = 0.05; 30 runs
    were used per configuration.
  - One-time randomisation, in contrast, left five benchmarks non-normal.
  - It is LLVM-based (LLVM 3.1, with dragonegg for Fortran), for C, C++ and Fortran.
- **S20, STABILIZER README. VERIFIED.** "This project is no longer being actively maintained, and only works on
  quite old versions of LLVM"; "Stabilizer requires LLVM 3.1".
- **S3, Kalibera and Jones 2013 (ISMM). VERIFIED** (Kent author's accepted manuscript).
  - Variables are controlled, random or uncontrolled. "The experimenter's first task is to identify uncontrolled
    variables that impact results and modify the experimental system so that these become either controlled or
    random", for example by randomising link order.
  - They disabled "all system services that might interfere with measurements".
  - Repeating Mytkowicz's link-order experiment, they found higher variation on training sizes (xalancbmk 4 % vs
    1 %). On reference sizes the variation was "quite small overall" (1.7 %, 1.6 %, below 1 % for the rest), but
    two benchmarks were systematically slower by 3.3 % and 6.8 % under randomisation.
  - "An experimenter would clearly have to decide if the goal of their study is performance, independent of code
    layout ..., or the performance of a given layout."
  - They also say their approach "applies to systems where online re-randomisation is not yet available, such as
    JVMs".
- **S6, Barrett, Bolz-Tereick, Killick, Mount and Tratt 2017. VERIFIED** (arXiv v6, October 2017, the authors'
  version).
  - Their tool Krun reboots before each process execution and waits for base temperatures (±3 °C). It sets the
    performance governor with `intel_pstate=disable`, requires a tickless kernel and limits perf sampling to once
    per second. Turbo boost and hyper-threading are disabled in the BIOS.
  - They keep a constant environment size for each ⟨VM, benchmark⟩, because "the diversity of VMs and platforms
    in our setup makes it impossible to set a unified environment size across all VMs".
  - This is the strongest frozen-hygiene precedent in a cross-language setting. It freezes the layout rather
    than randomising it.
- **S18, pyperf documentation. VERIFIED** (pages "Run a benchmark" and "Tune the system").
  - "ASLR must *not* be disabled manually!"
  - Multiple processes reduce "the effect of random factors like randomized address space layer (ASLR) and the
    Python randomized hash function".
  - It recommends isolating at least one core (`isolcpus`), CPU pinning and a fixed frequency when `nohz_full` is
    used; turbo disabling is listed as untested.
- **S19, Google Benchmark, "Reducing variance". VERIFIED.**
  - "you might want to disable the ASLR security hardening feature while running the benchmark". The tool tries
    to disable ASLR and re-execute the binary.
  - It recommends disabling frequency scaling and boost.
- **S13, Abedi and Brecht 2017. VERIFIED (abstract).** Common methodologies "falsely report that the performance
  of two identical systems differ by 38% using a confidence level of 95%" on Amazon EC2 traces. *Randomized
  Multiple Interleaved Trials* (RMIT) allow repeatable, fair comparisons.
- **S12, Laaber, Scheuner and Leitner 2019. VERIFIED (abstract).** The coefficient of variation runs from
  0.03 % to more than 100 %. Running test and control "on the same instances (in randomized order)" detects
  slowdowns of 10 % or less with Wilcoxon rank-sum or overlapping bootstrap intervals.
- **S17, benchstat documentation. VERIFIED.** Interleave runs rather than running all "before" runs then all
  "after" runs, on an otherwise idle machine.
- **S7, Hoefler and Belli 2015. VERIFIED** (author copy).
  - Rule 9: document all varying factors and the complete setup.
  - "If controlling a certain parameter is not possible then we suggest randomization ... Such random
    experiments require to model the randomized parameter as a nondeterministic element."
  - Warm versus cold cache must be considered.
- **S14, Bulej et al. 2020 (duet benchmarking). VERIFIED (abstract).** Running the two compared artefacts in
  parallel on the same shared machine improves accuracy 2.3× to 82.4× in the cloud.
- **S5, Georges, Buytaert and Eeckhout 2007. VERIFIED** (author copy). For start-up they discard the first VM
  invocation so that libraries and the disk cache are loaded. This is a declared cache state.

### A-M5.3 Interpretation

1. The two doctrines answer different questions, as Kalibera and Jones say outright (S3). A frozen setup
   measures *one layout* (S2: one binary is one sample). A randomised setup estimates performance *over layouts*.
   A K7PL claim against a comparator is about the language, not about one lucky or unlucky layout, so it needs
   the second. K7PL's own regression tracking needs the precision of the first.
2. "Hygiene" and "randomisation" are not opposites for most factors. Frequency, boost, SMT, core isolation,
   interrupts, perf sampling, background services and temperature are *noise* sources: removing them helps every
   series (S3, S6, S18, S19). Only the *layout* factors (ASLR, environment size, link or function order) and the
   *run order* are where the doctrines conflict (S18 against S19).
3. STABILIZER (S2) cannot be the randomisation mechanism. It is unmaintained, requires LLVM 3.1 and covers only
   C, C++ and Fortran (S20), while the comparators include GHC, OCaml, SBCL, Chez, Gambit, the BEAM and the JVM
   (PROT:266-270). Language-neutral levers remain:
   - ASLR on;
   - a random environment-size padding per process (S1's factor);
   - randomised link or function order per rebuild, where the toolchain allows it (S3 patched gcc);
   - randomised, interleaved run order across systems (S13, S12, S17).
   Re-randomisation *during* a run is not available for most comparators, so the layout is re-drawn per process.
   That is one-time randomisation in S2's sense, which may leave some distributions non-normal. This argues for
   non-parametric intervals (A-M9).
4. Duet benchmarking (S14) runs the two systems at the same time on one machine. That is incompatible with the
   parallel and memory axes, where the systems would compete for cores and bandwidth. It is at most an option for
   single-threaded diagnostics.
5. The size of layout effects for K7PL's workloads is unknown. S3 found them small on long reference workloads
   and large on short ones. This is exactly what the pilot can measure by running the same workload in both
   series, a form of S1's causal analysis.

### A-M5.4 Recommendation (proposal), fit and cost

**Recommended option: "separate named series"**, specified as follows.

- **Hygiene floor H, for every series.** Dedicated, characterised bare-metal machine; fixed performance governor;
  boost or turbo off; SMT state fixed and declared; benchmark cores isolated and pinned; interrupts and perf
  sampling reduced; services stopped; temperature wait before each batch; full metadata recorded. Sources: S3,
  S6, S18, S19, S7 Rule 9. Page size and transparent huge pages are constants too (PROT:144). Any element the
  machine cannot provide is declared as a limit (PROT:98).
- **Series R, regression (frozen).** H plus frozen layout: ASLR disabled for the measured process, a fixed
  environment of recorded size, a fixed binary. It is used only to track K7PL against its own earlier versions
  on the same machine (PROT:226). No number from R is compared with another language, or carries a claim about
  the language (S1, S2).
- **Series C, comparative (randomised and interleaved).** H plus layout re-drawn per fresh process (ASLR on; a
  random environment padding drawn from a declared range, with its seed recorded) and per rebuild where the
  toolchain allows it (randomised link or function order; absence declared per comparator). The run order of all
  systems and configurations is randomised and interleaved in blocks (RMIT, S13). Every comparison and every
  claim comes from C.
- **Family D, deterministic simulation (A-M7)** is outside the environment question: its randomised factor is
  the seed, and its label already forbids transfer.
- **Rules**:
  - every number carries its series label, and there is no comparison across series (as PROT:110 and PROT:246
    already do for result labels);
  - the cold-start score states the file-cache state, either warm after a discarded first invocation (S5) or
    flushed;
  - the pilot runs the same workload in R and in C, and publishes the spread between them.

**Fit with the answers already given.**

- **A-M2 (both repetition regimes).** In C, the fresh process is the level where the layout is re-drawn. The
  in-process iterations then see one layout and diagnose the regime. This matches the hierarchy of S3, where the
  rebuild is a further level above processes.
- **A-M1.** Cold start is the score most exposed to cache state, hence the declared cache state.
- **A-M3.** The memory budget is an experimental factor, not an environment factor; it is swept within each
  series.
- **A-M7.** See Family D.
- **A-M10.** The control sheet gains two fields: the series, and the hygiene record.
- **A-T1.** The thresholds are fixed per series, since S3 shows that randomisation changes the variance.

**Cost.**

- Series C needs more fresh processes for the same interval width. Variance rose with randomised link order in
  S3, for example 4 % against 1 % on a training size. Rebuilds with randomised order add compile time where
  feasible. Series R is cheap, and runs K7PL only.
- The hygiene floor needs a dedicated machine with BIOS and kernel-parameter access (`isolcpus`, `nohz_full`,
  `intel_pstate=disable`). **HUMAN ACTION REQUIRED**: secure such a machine.
- Rebooting before every process, as Krun does, is the most expensive control. A reboot per batch with a
  temperature wait is a cheaper variant. That is my proposal, not a sourced practice, and it is to be justified
  by the pilot.

Why not the other two options. "Randomised" alone gives up the fine detection of K7PL's own regressions. "Frozen
hygiene" alone would let one layout decide every comparison, which S1 and S2 show can reverse a conclusion.

---

## A-M6. Configuration: baseline only, or baseline and peak, both disclosed

### A-M6.1 What the records already say (facts)

- Disclosure precedent: SPEC distinguishes "configuration de base à mêmes réglages pour toutes les charges" from
  "configuration de pointe à réglages par charge divulgués" (PROT:112, PROT:244, SYN:117, SYN:270). The bans on
  recognising the benchmark and on optimising on the inputs are taken over, with documented cross-review in place
  of an external audit (PROT:244).
- The tuning threat includes "la configuration de pointe lue comme configuration de base", parried by
  disclosure of settings and the recognition ban (PROT:286).
- Arbitration 6 (PROT:839-845). **Recommendation of the record**: base only at first; peak admitted only once
  the cost of a double campaign is shown to be sustainable, and always published next to the base (PROT:845).
  The same options appear at SYN:392-396 and RES:421.
- Comparators carry decisive settings:
  - "options de construction décisives chez Gambit", type declarations and optimisation level for SBCL
    (PROT:266);
  - "des réglages du système d'exécution décisifs" for GHC (PROT:270).
- The global falsification makes a claim fall if an axis holds only through a workaround outside the language
  (PROT:41).
- Using one default heap is listed as an anti-pattern (PROT:312).

### A-M6.2 What the sources say (facts, with status)

- **S9, SPEC CPU 2017 Run and Reporting Rules (`$Id: runrules.html 6644 2021-09-13`). VERIFIED.**
  - Rule 1.5: "Base" metrics "must be produced by building all the benchmarks in the suite with a common set of
    optimizations"; "Peak" metrics may use "a set of optimizations individually selected for that benchmark".
    Base is meant to reflect "a user who is interested in performance, but who prefers not to invest the time
    required for tuning of individual programs", and "In base, the compiler may not make unsafe assumptions that
    are more aggressive than what the language standard allows."
  - Rule 2.3.5: "For base, the compilation system and all flags must be the same within a suite and language",
    and "Base flags must be used in the same order for all compiles of a given language within a suite."
  - Rule 2.3.6: "Feedback directed optimization must not be used in base".
  - Rule 3.4: the run-time environment "Must not differ from benchmark to benchmark during base runs" and "May
    differ in peak".
  - Rule 2.2.1: benchmark names must not be used in optimisation flags.
  - Rule 4.1.4: "Publication of peak results are considered optional"; "It is permitted to publish base-only
    results."
  - Rule 4.1.5: base must be published whenever peak results are published, and supplied on request if peak is
    published elsewhere.
  - Rule 1.2.1: three runs reported by the median, or two runs by the slower.
  - Rule 5.4: in research use, where the rules cannot be followed, deviations must be "clearly disclosed" and any
    SPEC metric "clearly marked as estimated".
- **S10, SPEC CPU 2026 Run and Reporting Rules and Overview. VERIFIED.**
  - The same base and peak wording is kept: common set of optimisations; same flags and order; no feedback-
    directed optimisation in base; run-time environment the same in base; peak optional; base disclosed with
    peak.
  - The Overview's Q22 says that SPEC will stop accepting CPU 2017 results six months after the CPU 2026
    announcement. I did not check the announcement date, so the retirement date given at SYN:316 remains
    **NOT VERIFIED**.
- **S21, MLPerf Inference rules (`inference_rules.adoc`, mlcommons/inference_policies, master). VERIFIED.**
  - The Closed division requires processing and model "equivalent to the reference or alternative
    implementation".
  - The Open division "allows using arbitrary pre- or post-processing and model, including retraining", and must
    be named "MLPerf Open".
  - This is an analogue that bears on *what program* runs (closer to A-M8) rather than on settings.
- **S7, Hoefler and Belli 2015. VERIFIED.**
  - Rule 1: when publishing parallel speedup, report whether the base case is "a single parallel process or best
    serial execution", with its absolute performance.
  - Rule 2: report the reason for reporting subsets, and "report all results, not just the best".
  - Rule 9: document the complete setup.

### A-M6.3 Interpretation

1. SPEC's base is not "defaults". It is one tuned configuration per system, fixed across all workloads. In K7PL
   terms, base would be one configuration per system (compiler version, flags, run-time or RTS options,
   environment variables) declared before the campaign and frozen for every workload of an axis.
2. A base-only rule protects against per-workload tuning of K7PL. It does not protect against a comparator
   handicapped by settings that are poor for a given workload, a real risk given PROT:266-270. That handicap
   would flatter K7PL, the very kind of bias the protocol wants visible rather than decisive (PROT:266,
   PROT:312). Peak, disclosed, is the check that a K7PL result survives a fair tuning of the comparator. This is
   the spirit of S7 Rule 1: compare to the best base, and say which base it is.
3. A distinction SPEC does not need, but K7PL does: some settings *change the property under test* rather than
   tune it.
   - Turning off safety checks (for example a compiler's unsafe mode or a safety-0 declaration) affects the
     memory-safety axis.
   - Relaxing the disk-sync policy or the acknowledgement semantics affects the durability axis (PROT:160–162).
   - Sharing heaps across isolation units affects isolation.
   SPEC already excludes unsafe assumptions from base (S9 Rule 1.5). For K7PL such settings belong to neither
   base nor peak. They are declared constants of the sheet, because changing them changes the claim.
4. Swept variables (memory budget A-M3, worker count, sizes) are factors, not tuning. They take the sweep's
   values in both base and peak. Other run-time knobs of the comparators are frozen in base and free in peak.
5. The claim side. If K7PL needs per-workload settings to meet a discriminant, that is a workaround in the sense
   of PROT:41. So K7PL's claims should rest on base only, while K7PL peak results remain informative about tuning
   potential.

### A-M6.4 Recommendation (proposal), fit and cost

**Recommended option: "baseline and peak, both disclosed"**, with these rules and a phase gate.

- **Base**:
  - mandatory for every result;
  - one configuration per system and axis, declared before the campaign from generally available, documented
    options;
  - no workload recognition, and no settings that weaken a property under test;
  - recorded on the control sheet (A-M10) and pinned at measurement time with the versions (A-T6).
- **Peak**:
  - optional; per-workload settings, all disclosed, found by a declared search procedure with a declared
    tuning budget, so that tuning effort is visible;
  - never published without the base of the same workload, system and series;
  - when peak is run for a workload, it is run for every system on it, and every result is reported (S7 Rule 2).
- **Claims**: K7PL's claims rest on base. Peak's first use is a sensitivity test: does tuning a comparator move
  the verdict out of the "effect" region defined in A-M9?
- **Phase gate**: the pilot and the shared-workload phase run base only (PROT:782-784). Peak enters with the
  local or whole-benchmark comparisons (PROT:786-788), and only on workloads that carry a claim. This keeps the
  record's cost concern (PROT:845) while settling the rule now.

**Fit with the answers already given.**

- **A-M8 (both workload regimes).** The two questions are orthogonal: what program is written against what
  settings. To avoid a 2 × 2 grid everywhere, peak is restricted to the idiomatic regime, which is the one meant
  to carry claims (PROT:861).
- **A-M1.** Peak settings may trade start-up for steady state, so peak results are also scored per phase.
- **A-M3.** The budget stays the swept factor, as above.
- **A-M5.** Base and peak are both measured in series C when compared.
- **A-T6.** Base settings are fixed with the versions at measurement time.

**Cost.**

- Peak means a second campaign on the selected workloads. It also needs a tuning search per system and workload,
  bounded by the declared budget, and a disclosure per configuration.
- The phase gate defers this cost until the pilot shows what a campaign costs.

Why not "baseline only". It forbids the one check that a K7PL result is not an artefact of a comparator's
configuration, a check the protocol's bias rules call for (PROT:266-274). SPEC itself treats peak as legitimate
when disclosed with its base (S9 Rules 4.1.4 and 4.1.5).

---

## A-M9. Statistical constants: noise threshold, confidence level, primary statistic per axis

The note on the question reads: "to be set; harness defaults not to be reused".

### A-M9.1 What the records already say (facts)

- The statistical rule is fixed before measurement:
  - an estimator declared per metric;
  - effect size with an interval as the normal form of the result;
  - ratios aggregated by geometric mean or median with an interval;
  - absolute times published;
  - extremes counted and shown, never removed;
  - latency percentiles never averaged across instances.
  (PROT:102; SYN:167.)
- The constants (noise threshold, confidence level, primary statistic per axis) are an author's arbitration,
  "et les valeurs par défaut des harnais ne se reprennent pas sans justification propre" (PROT:106, SYN:127,
  SYN:171).
- Estimators: the minimum for intrinsic cost without interference; the median and high percentiles for lived
  behaviour (PROT:230). The decision rule is fixed before measurement "sans reprise de leurs constantes par
  défaut" (PROT:232). Outliers are shown (PROT:234). Percentiles are not averaged; absolute times go with every
  ratio (PROT:236).
- Thresholds: a threshold is fixed after the pilot, from the measured dispersion, the effect size that would
  change a design decision, and the cost of a campaign able to resolve it (PROT:774). Procedure: write the
  discriminant, run the pilot, publish the dispersion, propose the threshold, have the author arbitrate, then
  write it into the next protocol version (PROT:776). Every change bumps the version (PROT:878).
- The pilot is one workload per axis plus one shared workload (PROT:782).

### A-M9.2 What the sources say (facts, with status)

Confidence level, interval method and repetitions:

- **S3, Kalibera and Jones 2013. VERIFIED.**
  - "Always provide effect size confidence intervals for results", with Fieller's interval for speedups.
  - The method builds a confidence interval for a ratio of means within a hierarchy of random effects, and
    derives optimal repetition counts per level from an initial dimensioning experiment, where "20 may be a good
    choice but use 30 if possible". Re-dimensioning is needed after any major change of the system.
  - They summarise Georges et al.'s steady-state rule as a window of N (say 10) iterations whose 95 % interval has
    a relative width below 5 %, and show that such heuristics give windows sometimes too long, sometimes too
    short.
- **S4, Kalibera and Jones, "Quantifying performance changes with effect size confidence intervals" (arXiv
  2007.10899, 2020). VERIFIED.**
  - Summaries of the form "system A is faster than system B by 5.5% ± 2.5%, with 95% confidence".
  - A bootstrap for one system and for a ratio of means, "replacement at all levels", which "seems to work best
    (or at least not worse than others), and is a common default"; percentile intervals; examples with 1000
    resampling steps "or more if there is time".
  - Resampling only at the higher levels is cited to Davison and Hinkley.
  - The optimal count for a level depends on the variances and costs of the two adjacent levels.
- **S5, Georges, Buytaert and Eeckhout 2007. VERIFIED.**
  - Start-up: one measurement per VM invocation, then a confidence interval, with the z-statistic above 30
    measurements and Student's t below.
  - Steady state: per invocation, find where the coefficient of variation of the last k iterations falls below
    "a preset threshold, say 0.01 or 0.02"; average those k; then build the interval across invocations. Their
    experiments use k = 10 and CoV < 0.02.
  - The CoV is "around 2%" for most benchmarks.
- **S6, Barrett et al. 2017. VERIFIED.**
  - 30 process executions × 2000 in-process iterations.
  - Steady-state performance reported as means "and 99% confidence intervals calculated via bootstrapping (with
    100,000 iterations)", resampling within changepoint segments only.
  - Time to steady state reported by the median and the 5 % and 95 % percentiles, because the distributions make
    standard intervals misleading.
  - PELT changepoints with penalty 15 log n. Segments are equivalent within ± max(variance, 0.001 s). A steady
    state requires the segments covering the last 500 iterations to be equivalent, a length the authors call
    "somewhat arbitrar[y]".
  - Outliers: median ± 3 × (90th − 10th percentile) in a window of 200 iterations, used for changepoint analysis
    only.
- **S7, Hoefler and Belli 2015. VERIFIED.**
  - Rule 5: report whether values are deterministic; for non-deterministic data report confidence intervals, for
    example "until the 99% confidence interval was within 5% of our reported means".
  - Rule 6: do not assume normality without checks.
  - Rule 7: compare in a statistically sound way.
  - Rule 8: central tendency may be the wrong summary, since worst-case latency "may require other percentiles".
  - Non-parametric intervals for the median and other percentiles come from ranks, citing Le Boudec; "n > 5
    measurements are needed to assess confidence intervals nonparametrically".
  - Effect size is recommended over tests alone.
  - Rule 3: arithmetic mean for costs, harmonic mean for rates. Rule 4: avoid summarising ratios, and use the
    geometric mean only if costs or rates are unavailable.
- **S22, Efron 1987. VERIFIED (abstract).** BCa-type bootstrap intervals give "second-order correctness in a wide
  variety of problems".
- **S23, Davison and Hinkley 1997. RECORD-ONLY.** Cited through S4 for resampling choices; content not read.
- **S24, Efron and Tibshirani 1993. RECORD-ONLY.** General bootstrap reference; nothing relies on its content.

Estimators and summaries:

- **S8, Chen and Revels 2016. VERIFIED.** Under their model, delays never reduce run time. The minimum is "a
  unimodal, robust estimator" and gives the smallest error for a benchmark's location. Median and trimmed mean
  still capture bimodality. Their target is microbenchmarks in continuous-integration regression detection.
- **S11, Fleming and Wallace 1986. VERIFIED (abstract).** The arithmetic mean of normalised results misleads; the
  geometric mean is the preferred method.
- **S2. VERIFIED.** With one-time randomisation, some run-time distributions are not normal.

Decision rules and noise thresholds:

- **S16, Criterion.rs 0.8.2 documentation. VERIFIED.** Defaults: 100 samples; 3 s warm-up; 5 s measurement;
  100 000 bootstrap resamples; noise threshold 0.01 ("changes smaller than 1% will be ignored"); confidence level
  0.95; significance level 0.05.
- **S17, benchstat documentation. VERIFIED.**
  - It reports the median with a 95 % interval and uses the Mann-Whitney U test at α = 0.05.
  - Each benchmark is to be run "at least 10 times", "ideally 20".
  - Rerunning until a change appears is "multiple testing".
  - "'statistically significant' is not the same as 'large'".
- **S18, pyperf. VERIFIED.** Calibration of one value to 100 ms by default.
- **S25, Lakens 2017. VERIFIED (abstract).** Equivalence tests (two one-sided tests) set upper and lower bounds
  from "the smallest effect size of interest", to "statistically reject the presence of effects large enough to
  be considered worthwhile".
- **S26, Schuirmann 1987. RECORD-ONLY.** The origin of the two one-sided tests procedure, cited for the method's
  name only.
- **S29, Holm 1979, and S30, Benjamini and Hochberg 1995. RECORD-ONLY.** Multiple-testing procedures (family-wise
  error and false discovery rate). I rely only on their standard, well-known purpose; content not read.

Tails, counts and load generation:

- **S33, wrk2 README. VERIFIED.** A load generator in which each connection waits for a response before sending
  "exhibits a strong Coordinated Omission effect". wrk2 uses a constant-throughput load, measures from the
  intended send time, and uses HdrHistograms.
- **S32, Zhang, Meisner, Mars and Tang 2016 (Treadmill). VERIFIED (abstract).** Tail-latency evaluation suffers
  from "poor load tester design, statistically inaccurate aggregation, and improper attribution"; they use
  quantile regression.
- **S34, Dean and Barroso 2013. RECORD-ONLY.** Relied on through the protocol's own citation (PROT:234).
- **S27, Clopper and Pearson 1934, and S28, Hanley and Lippman-Hand 1983. RECORD-ONLY** (authors confirmed in
  PubMed for S28). Cited for the exact binomial interval and the "rule of three". The numbers used below are
  COMPUTED, not taken from them.
- **S15, Antoch et al. 2026. VERIFIED (abstract).** For workloads with steady-state segments separated by sudden
  changes, their methodology gives intervals that "miss the true performance over 20 % less often".

Order-statistic results (COMPUTED, exact binomial; i.i.d. units assumed):

- **Median, two-sided 95 %**: with n = 20 units the interval runs from the 6th to the 15th order statistic
  (coverage 0.959); with n = 30, from the 10th to the 21st (0.957).
- **Smallest n for any two-sided 95 % distribution-free interval** (at that n the upper end is the maximum): 72
  for p95, 368 for p99, 3688 for p99.9.
- **An upper end below the maximum** needs about n = 200 for p95 (184th to 197th) and n = 1000 for p99 (983rd to
  997th).
- **Zero events in n trials**: the exact one-sided 95 % upper bound on the rate is 1 − 0.05^(1/n), close to 3/n.
  To bound a rate below 1 % takes n ≥ 299; below 0.1 %, n ≥ 2995.

### A-M9.3 Interpretation

1. The harness defaults are *answers to their own questions*:
   - Criterion: continuous change detection on one machine;
   - benchstat: Go microbenchmarks;
   - pyperf: CPython;
   - Barrett: VM warm-up.
   Where my proposals coincide with a default (95 %), the justification below is independent: convention across
   the method literature (S1, S3, S5, S7) for comparability, plus an explicit multiplicity control that no
   harness provides.
2. The minimum (S8) is valid under a positive-delay noise model on a fixed layout. In series C (A-M5) the layout
   is drawn at random, so the minimum would select the luckiest layout. It must not be the primary statistic in
   a comparative series. It stays a diagnostic, and may suit series R.
3. Significance tests alone cannot carry a verdict (S3, S7, S17). A band of practical equivalence ±δ, compared
   with the interval, does: either an effect, equivalence within δ, or inconclusive (S25's logic, applied to an
   interval). δ then *is* the noise threshold, defined as the smallest effect that matters, not as a harness
   constant.
4. Within-process samples are dependent (S3, S6), so the independent unit is the fresh process (A-M2). Tail
   percentiles must be computed from merged histograms per process, and their intervals obtained by resampling
   processes. The order-statistic minimum applies within a process; the 30-process floor applies across
   processes.
5. Correctness metrics of the resilience axis are counts of events that must not happen. They need no noise
   band: one occurrence falsifies. The statistical question becomes how many trials support "rate below r", which
   the zero-event bound answers.
6. Many simultaneous comparisons are planned (80 constituents, workloads, comparators, sweep points). At 95 % per
   comparison, about 1 in 20 true nulls looks like an effect. A claim-bearing campaign needs a family-level
   control over the comparisons it pre-registers.
7. Hoefler and Belli's precision-based stopping (S7) and benchstat's "fix the count" (S17) are compatible if
   stopping depends only on interval width, never on the observed effect. This is my reading, not a sourced
   statement.

### A-M9.4 Proposed constants (PROPOSALS, to recalibrate from the pilot, A-T1)

Every number below is a placeholder that the pilot's dispersion must confirm or replace, in each series (A-M5)
separately, before any campaign that claims a result. The values are written into the next protocol version
(PROT:776, PROT:878).

#### General rules, all axes

| Constant | Proposal | Grounds |
|---|---|---|
| Independent unit | Fresh process. In series C, add rebuild with randomised order where the toolchain allows it | S3 hierarchy; A-M2; A-M5 |
| Interval method | Hierarchical bootstrap with replacement at every level, percentile interval. BCa as a sensitivity check. Resampling within steady-state segments only (S6). Fieller (S3) as a parametric cross-check for ratios of means | S3, S4, S6, S22 |
| Bootstrap resamples | B ≥ 10 000. Raise B until two seeds give interval ends that differ by less than δ/10. Seeds archived | Own criterion (Monte Carlo error kept below the decision scale), not a harness default |
| Reported intervals | 95 % for every descriptive interval | Convention across S1, S3, S5, S7; comparability |
| Verdict level | Simultaneous level 1 − 0.05/m (Bonferroni) over the m primary comparisons pre-registered in the campaign's protocol version. Alternative for the author: false-discovery-rate control (S30) | Interpretation 6; S29 and S30 RECORD-ONLY |
| Decision rule | On the log-ratio scale, against the band [1/(1+δ), 1+δ]: interval outside the band is an effect; inside, equivalence within δ; straddling, inconclusive (the claim stays open). No verdict from a p-value alone | S25 logic; S3, S7, S17 |
| Noise threshold δ | Per metric. δ ≥ the half-width the pilot achieves at the planned budget. δ ≥ the R-versus-C layout spread measured in the pilot. δ ≤ the smallest effect that would change a design decision (PROT:774). If no δ meets all three, record the claim as not testable at this budget | PROT:774; S1, S3 |
| Absolute floor | Calibrate each timed unit so that timer resolution and quantisation stay below δ/10 of it | S8 (timer error), S6 (0.001 s floor) as precedents |
| Repetitions, pilot | 30 at each level (processes; iterations; rebuilds in C) | S3 ("use 30 if possible") |
| Repetitions, campaign | The S3 optimum computed from the pilot's variances and costs, never below 30 fresh processes per configuration for a primary metric. Counts fixed before the campaign; no rerun-until-significant | S3; S6 (30 processes); S2 (30 runs); S17 |
| Outliers | Never removed from a verdict. S6's rule (median ± 3 × (p90 − p10), window 200) used only as input to changepoint analysis | PROT:234; S6 |
| Steady state (A-M1) | S6's method as initial parameters (PELT, penalty 15 log n, equivalence ± max(variance, 0.001 s), last-500 rule), to recalibrate on K7PL workloads. S15's segmented treatment where segments recur | S6, S15 |
| Aggregation across workloads | None carries a verdict. If shown: geometric mean of ratios with a bootstrap interval, always with the absolute times | S11; S7 Rules 1 and 4; PROT:184 |

#### Parallel axis

| Metric (PROT:188) | Primary statistic | δ (placeholder) | Minimum n |
|---|---|---|---|
| Time to solution at fixed work, steady state | Ratio of means of per-process steady-state means, hierarchical bootstrap interval | Series C 5 %, series R 2 % | 30 processes |
| Cold start (A-M1) | Ratio of medians of first-iteration time over fresh processes; order-statistic interval per system; file-cache state declared | 10 % | 30 processes |
| Transient (A-M1) | Iterations and seconds to steady state: median with 5th and 95th percentiles; counts per class (flat, warm-up, slowdown, no steady state) | Read as distributions, not by δ | Iterations per long process ≥ 500, preferably 2000 where iteration time allows |
| Throughput at bounded latency | Largest open-loop offered load at which p99 latency, from merged per-process histograms, stays at or below the declared bound; interval by process-level bootstrap | 5 % on throughput | ≥ 368 latency samples per process (preferably ≥ 1000); 30 processes |
| Speedup and efficiency | Derived from the time ratios, published with the absolute sequential time (S7 Rule 1) | As time | As time |
| Diagnostics | Median, minimum (series R only for the minimum), per-worker distributions | n/a | n/a |

#### Memory axis

| Metric (PROT:196) | Primary statistic | δ (placeholder) | Minimum n |
|---|---|---|---|
| Time against budget (A-M3) | At each budget multiple of the measured live set, ratio of means with interval. Secondary: the smallest multiple at which each system is within δ of its own largest-budget time | 5 % | 30 processes per budget point |
| Application latency under pressure | p99, and p99.9 where n allows, from merged histograms; interval by process-level bootstrap | 10 % | ≥ 368 samples per process for p99, ≥ 3688 for p99.9 (preferably 1000 and 5000 or more) |
| Resident footprint / live | Peak RSS over the measured live set: median over processes, order-statistic interval | 5 % | 30 processes |
| Reclamation delay | Median and p99 of the death-to-reuse delay | 10 % | As latency |
| Counters (allocations per operation, copies, destructions, reference-count operations) | Exact value if deterministic, checked over at least 3 processes (S7 Rule 5); otherwise median with interval | 0 if deterministic | 3, or 30 if not deterministic |

#### Resilience axis

| Metric (PROT:206-210) | Primary statistic | δ (placeholder) | Minimum n |
|---|---|---|---|
| Invariant violations, acknowledged work lost, duplicated effects | Count per fault class, with the exact one-sided 95 % upper bound on the per-injection rate. Any occurrence falsifies the claim | **0** | 299 injections per fault class to bound the rate below 1 % in real execution. Larger n in family D stays labelled as simulation (A-M7) |
| Recovery time (detection, restart, replay, catch-up) | Median and p95 over injections per phase, order-statistic intervals | 10 % | 30 for the median; ≥ 72 for any p95 interval (preferably ≥ 200) |
| Throughput and tail latency during the fault | Ratio to the undisturbed control over short windows (window length to be fixed by the pilot); median over injections | 10 % | 30 injections |
| Resilience tax in the healthy regime | Ratio of means with and without the mechanisms, where they can be disabled | 5 % | 30 processes |
| Log-length sweep (PROT:158) | Slope of recovery time against log length, with a bootstrap interval. "Constant" if the interval lies within a slope band to be fixed by the pilot | From the pilot | ≥ 5 log lengths × 30 injections |

### A-M9.5 Fit with the answers already given, and cost

**Fit.**

- **A-T1.** The structure is fixed now (methods, decision rule, how δ is derived). Only the numbers wait for the
  pilot.
- **A-M1.** Cold start, transient and steady state get distinct statistics.
- **A-M2.** Processes are the unit, and in-process series feed the regime detection.
- **A-M3.** One interval per budget point.
- **A-M4.** Correctness counts come from the external oracle on resilience sheets; output validation applies
  elsewhere.
- **A-M5.** δ and the repetition counts are per series, and the minimum is excluded from series C.
- **A-M6.** The verdict region defined here is what peak tries to overturn.
- **A-M7.** Large-n correctness counts are cheap in family D, but do not transfer to real execution.

**Cost.**

- The repetition floors are expensive on the resilience axis: 299 injections per fault class and system to bound
  a rate below 1 %. With a smaller n, the bound is weaker and must be stated, for example a 9.5 % upper bound
  with zero events in 30 trials.
- Bonferroni widens intervals as m grows, and with them the processes needed. Keeping one primary metric per
  sheet (PROT:180) keeps m small.
- The S3 dimensioning experiment is itself costly, but its authors amortise it over years unless the system
  changes.

---

## Corrections to the records found along the way (facts)

1. **SYN:71** attributes to Mytkowicz et al. 2009 a shift "d'environ 10 pour cent". In the paper, 10 % is the
   median speedup reported by the surveyed papers. The measured layout effects range from an average 2 % (Core 2)
   or 8 % (Pentium 4) spread for link order, to "about 33%" and "almost 300%" for environment size on one
   program (S1, VERIFIED).
2. **Antoch et al. 2026, double DOI** (SYN:65, SYN:432, RES reference 37). On 31 December 2026, `10.1145/3839448`
   resolves at doi.org, and OpenAlex gives PACMPL 10 (OOPSLA2): 34–61. `10.1145/3798236` returns HTTP 404 at
   doi.org.
3. **Kalibera and Jones 2013 DOI** (SYN:432, RES reference 23). Both `10.1145/2464157.2464160` and
   `10.1145/2491894.2464160` resolve at doi.org. The Kent repository names `10.1145/2464157.2464160` as the
   version of record, and OpenAlex merges both under one work. I did not check what the second record is.
4. **STABILIZER** (PROT:222, SYN:73) is cited as the re-randomisation route. Its repository says it is
   unmaintained and requires LLVM 3.1 (S20), so it cannot serve the comparators.

## Remaining actions

- **HUMAN ACTION REQUIRED.** The author ratifies, amends or rejects each recommendation (A-M5, A-M6, A-M9). They
  remain proposals until then.
- **HUMAN ACTION REQUIRED.** Secure a dedicated bare-metal machine with BIOS and kernel-parameter access for the
  hygiene floor.
- **HUMAN ACTION REQUIRED.** For A-M9, choose between family-wise control (Bonferroni or Holm) and false-discovery-
  rate control; fix the number m of pre-registered primary comparisons per campaign.
- **FUTURE.** The pilot needs an executable K7PL fragment (README, "Remaining actions"). It should run one
  workload in both series R and C, publish the dispersion per level and series, and only then are the δ values
  and counts written into the next protocol version.
- **NOT VERIFIED here**: the retirement date of SPEC CPU 2017 (SYN:316); the full texts of S23, S24, S26 to S30
  and S34.

## Sources

| Id | Reference | DOI or URL | Status |
|---|---|---|---|
| S1 | Mytkowicz, T., Diwan, A., Hauswirth, M., Sweeney, P. F. "Producing wrong data without doing anything obviously wrong!" ASPLOS 2009 | 10.1145/1508244.1508275 (read at users.cs.northwestern.edu/~robby/courses/322-2013-spring/mytkowicz-wrong-data.pdf) | VERIFIED |
| S2 | Curtsinger, C., Berger, E. D. "STABILIZER: statistically sound performance evaluation." ASPLOS 2013 | 10.1145/2451116.2451141 (read at people.cs.umass.edu/~emery/pubs/stabilizer-asplos13.pdf) | VERIFIED |
| S3 | Kalibera, T., Jones, R. E. "Rigorous benchmarking in reasonable time." ISMM 2013, pp. 63–74 | 10.1145/2464157.2464160 (also resolves: 10.1145/2491894.2464160); read at kar.kent.ac.uk/33611/ | VERIFIED (accepted manuscript) |
| S4 | Kalibera, T., Jones, R. "Quantifying performance changes with effect size confidence intervals." arXiv, 2020 | 10.48550/arXiv.2007.10899 | VERIFIED |
| S5 | Georges, A., Buytaert, D., Eeckhout, L. "Statistically rigorous Java performance evaluation." OOPSLA 2007 | 10.1145/1297027.1297033 (read at dri.es/files/oopsla07-georges.pdf) | VERIFIED |
| S6 | Barrett, E., Bolz-Tereick, C. F., Killick, R., Mount, S., Tratt, L. "Virtual machine warmup blows hot and cold." PACMPL 1 (OOPSLA), 2017 | 10.1145/3133876; read at arXiv:1602.00602v6 | VERIFIED (arXiv v6) |
| S7 | Hoefler, T., Belli, R. "Scientific benchmarking of parallel computing systems: twelve ways to tell the masses when reporting performance results." SC 2015 | 10.1145/2807591.2807644 (read at htor.inf.ethz.ch/publications/img/hoefler-scientific-benchmarking.pdf) | VERIFIED |
| S8 | Chen, J., Revels, J. "Robust benchmarking in noisy environments." arXiv, 2016 | 10.48550/arXiv.1608.04295 | VERIFIED |
| S9 | SPEC. "SPEC CPU 2017 Run and Reporting Rules" ($Id 6644, 2021-09-13) | https://www.spec.org/cpu2017/Docs/runrules.html | VERIFIED |
| S10 | SPEC. "SPEC CPU 2026 Run and Reporting Rules"; "SPEC CPU 2026 Overview", Q22 | https://www.spec.org/cpu2026/Docs/runrules.html; https://www.spec.org/cpu2026/Docs/overview.html | VERIFIED |
| S11 | Fleming, P. J., Wallace, J. J. "How not to lie with statistics: the correct way to summarize benchmark results." CACM 29(3): 218–221, 1986 | 10.1145/5666.5673 | VERIFIED (abstract) |
| S12 | Laaber, C., Scheuner, J., Leitner, P. "Software microbenchmarking in the cloud. How bad is it really?" Empirical Software Engineering 24(4): 2469–2508, 2019 | 10.1007/s10664-019-09681-1 | VERIFIED (abstract) |
| S13 | Abedi, A., Brecht, T. "Conducting repeatable experiments in highly variable cloud computing environments." ICPE 2017, pp. 287–292 | 10.1145/3030207.3030229 | VERIFIED (abstract) |
| S14 | Bulej, L., Horký, V., Tůma, P., Farquet, F., Prokopec, A. "Duet benchmarking: improving measurement accuracy in the cloud." ICPE 2020, pp. 100–107 | 10.1145/3358960.3379132 | VERIFIED (abstract) |
| S15 | Antoch, J., Binder, W., Bulej, L., Farquet, F., Horký, V., Prokopec, A., Rosà, A., Tůma, P. "Experimental evaluation methodology for the era of no steady performance." PACMPL 10 (OOPSLA2): 34–61, 2026 | 10.1145/3839448 | VERIFIED (abstract) |
| S16 | Criterion.rs 0.8.2, `Criterion` struct documentation | https://docs.rs/criterion/latest/criterion/struct.Criterion.html | VERIFIED |
| S17 | benchstat documentation (golang.org/x/perf) | https://pkg.go.dev/golang.org/x/perf/cmd/benchstat | VERIFIED |
| S18 | pyperf documentation, "Run a benchmark" and "Tune the system for benchmarks" | https://pyperf.readthedocs.io/en/latest/run_benchmark.html; https://pyperf.readthedocs.io/en/latest/system.html | VERIFIED |
| S19 | Google Benchmark, "Reducing variance" | https://google.github.io/benchmark/reducing_variance.html | VERIFIED |
| S20 | STABILIZER repository README | https://github.com/ccurtsinger/stabilizer | VERIFIED |
| S21 | MLCommons, MLPerf Inference rules (`inference_rules.adoc`, master) | https://github.com/mlcommons/inference_policies | VERIFIED |
| S22 | Efron, B. "Better bootstrap confidence intervals." JASA 82(397): 171–185, 1987 | 10.1080/01621459.1987.10478410 | VERIFIED (abstract) |
| S23 | Davison, A. C., Hinkley, D. V. *Bootstrap Methods and their Application.* Cambridge University Press, 1997 | 10.1017/CBO9780511802843 | RECORD-ONLY (cited through S4) |
| S24 | Efron, B., Tibshirani, R. J. *An Introduction to the Bootstrap.* 1993 | 10.1007/978-1-4899-4541-9 | RECORD-ONLY (general reference) |
| S25 | Lakens, D. "Equivalence tests: a practical primer for t tests, correlations, and meta-analyses." Social Psychological and Personality Science 8(4): 355–362, 2017 | 10.1177/1948550617697177 | VERIFIED (abstract) |
| S26 | Schuirmann, D. J. "A comparison of the two one-sided tests procedure and the power approach for assessing the equivalence of average bioavailability." J. Pharmacokinetics and Biopharmaceutics, 1987 | 10.1007/BF01068419 | RECORD-ONLY (method name) |
| S27 | Clopper, C. J., Pearson, E. S. "The use of confidence or fiducial limits illustrated in the case of the binomial." Biometrika 26(4), 1934 | 10.1093/biomet/26.4.404 | RECORD-ONLY (numbers COMPUTED) |
| S28 | Hanley, J. A., Lippman-Hand, A. "If nothing goes wrong, is everything all right? Interpreting zero numerators." JAMA 249(13): 1743–1745, 1983 (PubMed 6827763) | 10.1001/jama.1983.03330370053031 | RECORD-ONLY (numbers COMPUTED) |
| S29 | Holm, S. "A simple sequentially rejective multiple test procedure." Scandinavian Journal of Statistics, 1979 | No DOI in the OpenAlex record (OpenAlex W2121044470) | RECORD-ONLY |
| S30 | Benjamini, Y., Hochberg, Y. "Controlling the false discovery rate: a practical and powerful approach to multiple testing." JRSS B, 1995 | 10.1111/j.2517-6161.1995.tb02031.x | RECORD-ONLY |
| S31 | Killick, R., Fearnhead, P., Eckley, I. A. "Optimal detection of changepoints with a linear computational cost." JASA, 2012 | 10.1080/01621459.2012.737745 | RECORD-ONLY (PELT; used as in S6) |
| S32 | Zhang, Y., Meisner, D., Mars, J., Tang, L. "Treadmill: attributing the source of tail latency through precise load testing and statistical inference." ISCA 2016, pp. 456–468 | 10.1109/ISCA.2016.47 | VERIFIED (abstract) |
| S33 | Tene, G. wrk2 README ("Coordinated Omission") | https://github.com/giltene/wrk2 | VERIFIED |
| S34 | Dean, J., Barroso, L. A. "The tail at scale." CACM 56(2), 2013 | 10.1145/2408776.2408794 | RECORD-ONLY (through PROT:234) |
| S35 | Hertz, M., Berger, E. D. "Quantifying the performance of garbage collection vs. explicit memory management." OOPSLA 2005 | 10.1145/1094811.1094836 (read at people.cs.umass.edu/~emery/pubs/gcvsmalloc.pdf) | VERIFIED (context for A-M3 only; heap sizes as multiples of the minimum heap; 5×, 3× and 2× results) |
| S36 | Le Boudec, J.-Y. *Performance Evaluation of Computer and Communication Systems.* EPFL Press (OpenAlex year 2011; errata gives ISBN 978-2-940222-40-7, 2010) | 10.1201/b16328 | RECORD-ONLY (cited through S7 for non-parametric quantile intervals) |
