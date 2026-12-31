<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Tooling: what the note on tool design rests on

The author shared on 31 December 2026 a note on tool design, written by another assistant. It gives
advice per tool: compiler, language server, linter, solver, plus the protocols that cross them. It
names projects and figures without references. This page keeps what could be traced to a source and
lists the rest, so that no unchecked figure enters a card or the specification. The note itself is not
kept. Nothing here is normative or decided.

## Method

Each named work was looked up in OpenAlex on 31 December 2026 by title, then by keywords. A figure is
marked *in the abstract* only when the abstract of the record states it. Otherwise it is *not checked*:
the work exists, but the figure was not read in the paper. Repositories and tools with no publication
are listed apart. Under the citation rule of 27 December 2026, recorded in #356, such a repository
would only date the state of an implementation.

## Claims traced to a source

| Claim of the note | Source found | Check |
|---|---|---|
| A compiler kept in the repair loop of an LLM agent, with structured feedback from several tools, repairs C better | Shen et al. 2026, « CiL-Agent: Compiler-in-the-loop LLM agent for memory-safe C program repair », ASE, [10.1145/3832783.3837493](https://doi.org/10.1145/3832783.3837493) | In the abstract: GCC, the Clang Static Analyzer and Valgrind give structured feedback; 88.2% Pass@1; toolchain integration is the most critical component (−44.3 points in the ablation). Not checked: the note's 30.8 points, 68.6% and « 48 % des échecs » |
| A patch can compile and pass the tests while still being wrong | the same | In the abstract, for C: a patch can pass every functional test and still add a memory-safety defect |
| A harness specific to compilers helps agents fix compiler bugs | Zheng et al. 2026, « Agentic harness for real-world compilers », [arXiv 2603.20075](https://arxiv.org/abs/2603.20075) | In the abstract: frontier models decline on compiler bugs; the mini agent `llvm-autofix-mini` gains 22% over the enhanced state of the art. Not checked: the note's 60% decline |
| About 22% of LLVM issues resolved, failures dominated by invalid patches and build failures | Tian et al. 2026, « LLVM-Bench », [arXiv 2607.00700](https://arxiv.org/abs/2607.00700) | In the abstract: up to 21.99%; patch invalidity and build failures are the dominant failure modes |
| LLMs underperform the compiler on LLVM IR in the median | Yang et al. 2026, « CIRBench: Evaluating large language models as LLVM IR optimizers », ICML ([OpenAlex W7238558773](https://openalex.org/W7238558773)) | Work exists. Not checked: the median result and the 4.96× peak |
| A conversational interface next to the compiler's messages | Lee Solano, Renzella and Vassar 2024, « DCC Sidekick », SIGCSE, [10.1145/3626253.3635483](https://doi.org/10.1145/3626253.3635483) | The abstract describes the design and a planned deployment. Not found: the source of the deployment figures (959 students, 11,222 sessions, 17,982 explanations) |
| Explanations that use the program's context | Taylor et al. 2024, « dcc --help », SIGCSE, [10.1145/3626252.3630822](https://doi.org/10.1145/3626252.3630822) | Found while checking; not named by the note |
| Context, explanation, transparency and user control in AI-assisted IDEs | Sergeyuk et al. 2026, « Human-AI experience in integrated development environments: a systematic literature review », Empirical Software Engineering, [10.1007/s10664-025-10793-0](https://doi.org/10.1007/s10664-025-10793-0) | Work exists. Not checked: the conclusions the note attributes to it |
| Attack surfaces and schema negotiation as open problems of MCP | Hou et al. 2026, « Model Context Protocol (MCP): Landscape, security threats, and future research directions », TOSEM, [10.1145/3796519](https://doi.org/10.1145/3796519) | Work exists. Whether it is the review the note means is uncertain |
| Developing a solver encoding in dialogue with the solver | Szeider 2025, « MCP-Solver: Integrating language models with constraint programming systems », [arXiv 2501.00539](https://arxiv.org/abs/2501.00539) | Work exists; claim not checked in the paper |
| Training a model to plan and refine solver calls | Sun and Meel 2026, « SAT-RL: Training language models for logical reasoning with symbolic solvers », [arXiv 2610.14402](https://arxiv.org/abs/2610.14402) | Work exists; claim not checked in the paper |
| Compiling an ontology into tools that enforce its constraints | Zhou et al. 2026, « Ontology-to-tools compilation for executable semantic constraint enforcement in LLM agents », [arXiv 2602.03439](https://arxiv.org/abs/2602.03439) | Work exists; claim not checked in the paper |
| Ontology classes as first-class types in C# | Paar and Vrandečić 2011, « Zhi# – OWL aware compilation », ESWC, [10.1007/978-3-642-21064-8_22](https://doi.org/10.1007/978-3-642-21064-8_22) | Likely match |
| The history of programming languages as an interaction between ontology and design | Eden and Turner 2005, « Towards an ontology of software design: the intension/locality hypothesis », technical report CSM-419, University of Essex ([OpenAlex W2194124295](https://openalex.org/W2194124295)); see also Eden and Turner 2007, « Problems in the ontology of computer programs », Applied Ontology, [10.3233/apo-2007-026](https://doi.org/10.3233/apo-2007-026) | Works exist. Not checked: that either states the thesis the note attributes to them |

## Claims without a source found

Not found in OpenAlex, or found only as a project with no publication. They stay out of any card until
a reference is found.

- Lanser-CLI (Selector DSL, Analysis Bundles, process reward) and agent-lsp (66 tools, 32 languages).
- `agentic-mcp-solver` and its « submission gate ».
- Tonto as a VS Code extension for UFO ontologies. A related paper exists: Lenke Coutinho, Almeida and
  Guizzardi 2025, « LLM-based modeling assistance for textual ontology-driven conceptual modeling »,
  CEUR ([OpenAlex W7134024130](https://openalex.org/W7134024130)). It was not read.
- DOL 2.0.
- LLVM pull request #182729, MLIR's remark engine and diagnostics in the MLIR Python bindings. These are
  implementation states, to date from the LLVM repository and documentation.
- Figures with no source: 5 to 34 times more tokens and 92–99% false positives when an agent searches
  with grep; 100–150 classes and several hundred axioms for a JavaScript ontology; 92%, 82% and 65% for
  a model fine-tuned on a language ontology.

## Standards the note relies on

The note relies on two protocols without citing them. Each has a versioned specification: the Language
Server Protocol and the Model Context Protocol. The version to cite is to be fixed when a card uses them.

## What bears on K7PL

Proposals for the dossier on diagnostics and the dialogue with tools, scheduled in #335. Not decided.

- **The shape of a diagnostic.** The traced sources point the same way: structured feedback from
  several tools, with the program's context, helps more than a bare message. Observed in the
  repository: the K readers and the Lean reader of #350 emit stable codes (`ERR-TOP-*`, `ERR-DLM-*` and
  others). Chapter 6 describes what the solver returns. Still to choose: the words of severity, the
  fields of a diagnostic, and which codes belong to the language. The specification already cites
  `beckerCompilerErrorMessages2019` and `dennyDesigningProgrammingError2021` on error messages.
- **Certification stays with the checker.** CiL-Agent shows that passing tests does not establish
  correctness. This agrees with the LCF architecture that [the bootstrap evaluation](README.md)
  proposes: untrusted tools produce certificates, a small kernel checks them.
- **Typed contracts between tools.** If K7PL tools expose a language server or tool interface, the
  protocol version is named and its security limits are stated.
- **Out of scope.** Advice on training, prompting or evaluating LLM agents is not a decision about
  K7PL. It is kept here only as context.
