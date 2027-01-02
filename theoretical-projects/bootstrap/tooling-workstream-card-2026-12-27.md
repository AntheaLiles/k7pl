<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Development tools, work stream card, 27 December 2026 (reworded record)

This file restates, in English and in new wording, the card « K7PL, spécification des outils de
développement », which opens the work stream on development tools on 27 December 2026. The author shared it
on 31 December 2026, and asked on the same day that it be reworded and included (B-9,
[the answers](README.md#answers-of-the-author-31-december-2026)); the French text is no longer in this
file. The card as received has the SHA-256
`a8f813c91470875a70323bbff80f874d9da29be9daea56933dbfa2ce4cab76aa`.

The rewording keeps the card's content and adds none. It is not normative and records no decision. The
card was prepared for the author by a third-party assistant, as the author reports; its author is not
recorded here.

Its first paragraph judges an exchange with the DeepSeek assistant without naming a file; it probably
concerns the note on tool design that [the tooling sources](tooling-sources.md) examine (a hypothesis).

---

## Opening and division of work

The work stream belongs to Muse and opened on 27 December 2026. The card divides the work without overlap:
ChatGPT on #350 and #352, with #352 merged before #350; Claude on #335 and on the systematic reviews of the
thesis; Muse on this work stream.

It sums up an exchange with DeepSeek, checked against the documents: a useful reading map, but a programme
that is dangerous as it stands. That programme assumes a compiler, moves the centre towards agents, leaves
out the core of K7PL, and only annotates the raw material.

## Ambitions the tools serve

- Causal diagnostics across layers, naming grade, effect, session, layer, arena, graded hygienic macro and
  the causal chain.
- Repairs, with their cost in guarantees.
- The provenance of agents and the obligations, shown in the editor.
- A REPL per layer, and a playground with profiles that can be replayed.
- Debugging of actors and joins.
- Visualisation of transition systems and counterexamples.
- Time travel over durable execution.
- Memory profiling without a garbage collector or reference counting.

## Deliverable

A diagnostic contract comes first: codes, structure, causal chain, examples for each layer. The
specification of the tools follows, in order of dependency. Constraints the card sets:

- no compiler is assumed, since the current pipeline is prose;
- MLIR and LLVM wait for triggers;
- an embedded DSL comes before a standalone language server;
- MCP is a local exposure, outside the assurance case;
- an ontology may support the work, labelled as such, and is never its foundation;
- no process reward for a diagnostic that disappears unless it is tied to evidence and to non-regression:
  no false green.

## Invariants

No standard is lowered. Execution, bounded verification and proof stay distinct. The author's arbitrations
are offered as contrasted choices. Anchoring is labelled as fact, inference or author's choice. Nothing is
applied to the repository without the author's go-ahead.

## Possible next actions

1. Arbitrate the scope of the contract: layers and macros included, or deferred.
2. Inventory the existing diagnostics: the lexicon and the refusal codes.
3. Write a contract v1 with examples.
4. Review it adversarially, with the error cases of the human interface.
