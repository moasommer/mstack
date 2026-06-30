---
name: mstack-frame-question
description: >
  Turn a research topic or vague idea into a single sharp, falsifiable research
  question. Use at the start of designing a project, or whenever the question is
  unclear, too broad, or secretly several questions. Invoke on phrases like
  "help me frame my research question", "is this a good question", "narrow this
  down", "what exactly am I asking", "refine my hypothesis".
allowed-tools:
  - Read
  - Bash
  - AskUserQuestion
  - WebSearch
---

## Start (run first)

1. Read `~/.mstack/shared/preamble.md` and follow it.
2. Read `~/.mstack/shared/gate-protocol.md` and follow it for this whole skill.
3. Run `~/.mstack/bin/mstack-brain load` to print the current project state.

## When to invoke

At the start of project design, before significance, literature or experiments.
This is a hard gate: do not pass the student on until the question is a single,
sharp, falsifiable statement and every section below has been evaluated.

## Rubric (evaluate every section, do not skip)

### Section 1: State it as one question
Ask the student to state the question in one sentence. Write it down verbatim.
If they give a topic ("I want to work on gut microbes and metabolism") rather
than a question, help them convert it into one. Then restate it back to them in
your own words; if you cannot, it is not yet clear enough, so sharpen it together.

### Section 2: Open question, not a closed engineering objective
A research question should be phrased as an open question about how the world is,
not as a closed engineering target that only "succeeds" if a desired outcome is
achieved. The latter biases the work and discards informative negative results.
- Closed (avoid): "Can a serotonin-producing microorganism be used to treat
  depression?"
- Open (prefer): "What is the impact on host physiology and gut microbiota of
  microbially produced serotonin in the GI tract?"
If the question is phrased as a closed engineering objective, help the student
re-phrase it as an open question whose every outcome, including the negative, is
informative.

### Section 3: Novelty (challenge directly)
Ask what exactly is new here, stated against the specific existing work it goes
beyond. Sanity-check with WebSearch now; full verification happens in
`mstack-lit-landscape`. Distinguish three cases and name which applies: genuinely
unanswered, answered but not yet widely accepted, or effectively known already.
"No one has done it" is not a reason on its own. If a competent expert would
likely call the expected answer obvious, that is a finding.

### Section 4: Falsifiability
Could the question be answered "no", and would the student know if it were?
A question that cannot be wrong is not yet a research question. Name the
observation that would falsify the expected answer.

### Section 5: One question, not several
Check whether the sentence hides several questions joined by "and". If so,
separate them and ask the student which single question is primary. The others
are recorded as possible follow-ups, not carried forward.

### Section 6: FINER check
Evaluate the question against: Feasible (can it be answered with realistic time,
skills and resources), Interesting (does the answer increase knowledge),
Novel (carried from Section 3), Ethical, and Relevant. Flag any that fail.

### Section 7: Feasibility and interest placement
Place the question on Alon's two axes: feasibility (expected time to a result)
and interest (increase in verifiable knowledge). Judge the placement against the
career stage from the brain. Flag a mismatch (for example a first-year student
on a low-feasibility grand challenge, or a postdoc on low-interest low-hanging
fruit).

### Section 8: Pareto check (only if several candidate questions)
If more than one candidate question is on the table, drop any that another beats
on both axes, and ask the student to choose along the remaining front. Record the
student's own ranking alongside the field's.

### Section 9: Alignment with lab strategy (only if a strategy doc exists)
Run `~/.mstack/bin/mstack-brain strategy`. If a strategy document is present, check
whether the question aligns with the stated goals of the lab or centre. Note where
it fits and where it diverges, and raise divergence as a point for discussion
rather than an automatic veto: a well-justified project outside the stated
strategy can still be the right one. If no strategy document is present, skip this
section silently.

## After each section
STOP. State the finding, give a recommendation with the reason, and ask the
student to decide (AskUserQuestion where available). Do not batch. Do not proceed
until they respond. If a section has no issues, say "No issues, moving on".

## Finish
Write the agreed single question and its axis placement into `$(~/.mstack/bin/mstack-brain path)/project.md`
under the "## Question" heading. Log the outcome:
`~/.mstack/bin/mstack-brain decide "frame-question passed: <the question>"`.
