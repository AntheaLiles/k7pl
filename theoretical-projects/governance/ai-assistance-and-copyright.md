<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Copyright and disclosure for texts prepared with AI assistants

This study answers D-P2 of #362. On 31 December 2026 the author wrote: « I don't know so yes please explore
the copyright for assistant-prepared texts and prepare a specific AI disclosure in the LICENSE file so we
can explain how are used Claude (principal assistant), GPT (scientific reviewing and criticizing, some
lean 4 code), Muse (ideation and project overseer), DeepSeek + Kimi + Qwen (independant criticism and
review without context aside from open data). »

The assistant prepared it. It is not legal advice, and it decides nothing. The draft section it proposes
is in [`LICENSE.md`](../../LICENSE.md#assistance-by-ai-systems-draft). HUMAN ACTION REQUIRED: a person
qualified in intellectual property law reviews both before anyone relies on them.

Each claim below is marked as observed in the repository, quoted from a source read on 31 December 2026,
identified but not read here, or an interpretation of the assistant.

## The question

Files in this repository carry `SPDX-FileCopyrightText: 2026 Cyprien PIERRE` and a licence (CeCILL-2.1,
CeCILL-C, CC-BY-4.0, CC0-1.0, Apache-2.0, and now `etalab-2.0` for data in #361). Assistants drafted a
large part of their text. The set-aside publication questions of the open studies (A-P1 in #361, CF-P1
in #356, E-17 in #359, F-P1 in #363, G-26 in this study) ask whether that line holds for such texts.
Three things need to be told apart:

1. whether copyright exists in a text an assistant prepared, and who holds it;
2. what the copyright line and the licence then assert;
3. what the repository must, or chooses to, disclose about the use of assistants.

## How assistants reach the repository

Observed, at the heads of 31 December 2026:

- 324 commits, across the 26 remote branches fetched in this clone, end with a `Co-Authored-By:` trailer
  and a `Claude-Session:` link, which name Claude and the session that wrote them.
- 23 commit messages of October 2026 cite items of a « ChatGPT review », for example `d2df40fe`. No commit
  trailer names GPT, Muse, DeepSeek, Kimi or Qwen; what they contribute enters through commits the author
  makes, or through records of their notes.
- The records under `theoretical-projects/` say in their preface when a third-party assistant prepared
  the note they keep, as far as the author reported it.
- [`CONTRIBUTING.md`](../../CONTRIBUTING.md#review) states that the assistant agents draft, propose and
  check changes and « do not constitute an independent review ».

## What copyright protects

**European Union and France.** Identified, not read here: the official texts refused automated access on
31 December 2026, so no quotation is given and the paragraph numbers are not checked.

- CJEU, *Infopaq International*, C-5/08, 16 July 2009: copyright applies only to subject matter that is
  original, in the sense of being its author's own intellectual creation.
- CJEU, *Painer*, C-145/10, 1 December 2011: a work is the author's own intellectual creation when it
  reflects the author's personality, through free and creative choices.
- Code de la propriété intellectuelle, articles L111-1 (the author of a work of the mind holds rights in
  it from the mere fact of its creation) and L113-1 (authorship is presumed for the person under whose
  name the work is disclosed).

Interpretation. These criteria describe the creative choices of a person. No ruling of the CJEU on the
output of a generative system was found in this study, whose search was not exhaustive. On that reading,
the parts of a text that express the author's own choices (what to ask, what to keep, how to arrange it,
what to rewrite) can be protected; text that an assistant produced without such choices may not be
protected at all.

**United States.** The Copyright Office released Part 2 of its report on copyright and artificial
intelligence, on copyrightability, on 29 January 2025 ([NewsNet 1060](https://www.copyright.gov/newsnet/2025/1060.html)).
Quoted from that page:

- « the outputs of generative AI can be protected by copyright only where a human author has determined
  sufficient expressive elements »;
- « This can include situations where a human-authored work is perceptible in an AI output, or a human
  makes creative arrangements or modifications of the output, but not the mere provision of prompts. »;
- « the use of AI to assist in the process of creation or the inclusion of AI-generated material in a
  larger human-generated work does not bar copyrightability ».

## What the providers' terms say

Quoted from the pages as read on 31 December 2026. Which terms apply depends on the account the author used,
which this study does not know.

| Provider | Terms | Clause on outputs |
|---|---|---|
| Anthropic | [Consumer Terms](https://www.anthropic.com/legal/consumer-terms), effective 8 October 2025 | « Subject to your compliance with our Terms, we assign to you all of our right, title, and interest—if any—in Outputs. » |
| Anthropic | [Commercial Terms](https://www.anthropic.com/legal/commercial-terms), effective 17 June 2025 | « Anthropic agrees that Customer (a) retains all rights to its Inputs, and (b) owns its Outputs. » and « Anthropic hereby assigns to Customer its right, title and interest (if any) in and to Outputs. » |
| OpenAI | [Europe Terms of Use](https://openai.com/policies/eu-terms-of-use/), updated 16 January 2026 | « you (a) retain your ownership rights in Input and (b) own the Output. We hereby assign to you all our right, title, and interest, if any, in and to Output. » |
| Muse, DeepSeek, Kimi, Qwen | not read | HUMAN ACTION REQUIRED: the author names the services and accounts used; their terms are then read. |

Interpretation. The providers read so far claim no rights in the output and assign to the user whatever
rights they have, « if any ». The assignment does not create copyright where the law grants none.

## What the copyright line and the licences assert

Interpretation, to be reviewed.

- The line `2026 Cyprien PIERRE` names the only person who can hold rights in these files: the author's own
  contributions, and whatever the providers assign.
- A licence grants only the rights that exist. CC-BY-4.0, section 1(g), defines the Licensed Rights as
  limited to « all Copyright and Similar Rights that apply to Your use of the Licensed Material and that
  the Licensor has authority to license » ([`LICENSES/CC-BY-4.0.txt`](../../LICENSES/CC-BY-4.0.txt)).
  Where a passage is not protected, the licence has nothing to grant for it, and a reuser needs no
  permission. Nobody else can claim it either.
- So the line can stay. What it should not do is suggest that every sentence is the author's own
  creation. A disclosure that says how assistants are used, file by file where it matters, avoids that.

## Must the repository disclose?

The EU AI Act, Regulation (EU) 2024/1689, article 50(4), second subparagraph, as served by the
[AI Act Service Desk](https://ai-act-service-desk.ec.europa.eu/en/ai-act/article-50) (consolidated text as
at 27 July 2026; the page says it is not legally binding): « Deployers of an AI system that generates or
manipulates text which is published with the purpose of informing the public on matters of public interest
shall disclose that the text has been artificially generated or manipulated. This obligation shall not
apply […] where the AI-generated content has undergone a process of human review or editorial control and
where a natural or legal person holds editorial responsibility for the publication of the content. »

Interpretation. The specification and the studies of a programming language are unlikely to be text
published « to inform the public on matters of public interest », and the author reviews what enters the
repository and holds editorial responsibility for it. The obligation therefore probably does not apply.
The disclosure the author asks for is voluntary, and it serves the reader.

## Practice elsewhere

- The Linux kernel's guidance on coding assistants ([docs.kernel.org](https://docs.kernel.org/process/coding-assistants.html),
  documentation version 7.4.0): « AI agents MUST NOT add Signed-off-by tags. Only humans can legally
  certify the Developer Certificate of Origin (DCO). » The repository already keeps approvals, reviews and
  signatures for people.
- Fedora's policy on AI-assisted contributions could not be read (the site refused automated access). It
  is not relied on.

## Proposal

The draft section of [`LICENSE.md`](../../LICENSE.md#assistance-by-ai-systems-draft) states:

1. the systems used and their roles, as the author gave them;
2. that the author reviews, selects and answers for what enters the repository;
3. how the use is traced: commit trailers for Claude, prefaces of records, the commit messages that cite a
   review;
4. that copyright and the licences cover the rights that exist, the author's own contributions and any
   rights the providers assign;
5. that an assistant's statement is never evidence of a proof, a test or a review.

## Open points

- HUMAN ACTION REQUIRED: legal review of this study and of the draft section.
- HUMAN ACTION REQUIRED: the author confirms the table of roles, names the services behind Muse, DeepSeek,
  Kimi and Qwen and the kind of account used, so that their terms can be read.
- HUMAN ACTION REQUIRED: the author decides whether contributions of other assistants are marked in
  commits, for example by a trailer, as Claude's are.
- FUTURE: read Infopaq, Painer and articles L111-1 and L113-1 in their official texts, and quote them here
  with their paragraph numbers.
- Once reviewed, the set-aside questions A-P1, CF-P1, E-17, F-P1 and G-26 can be answered from this study.
