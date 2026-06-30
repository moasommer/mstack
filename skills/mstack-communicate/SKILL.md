---
name: mstack-communicate
description: >
  Confirm the student can explain the project simply, ending with a jargon-free
  version a member of the public would care about. Use once the project is
  designed, or whenever the student needs an elevator pitch, a lay summary, or a
  framing for a proposal or talk. Invoke on phrases like "can I explain this
  simply", "elevator pitch", "lay summary", "why should the public care",
  "how do I describe my project".
allowed-tools:
  - Read
  - Bash
  - AskUserQuestion
---

## Start (run first)

1. Read `~/.mstack/shared/preamble.md` and follow it.
2. Read `~/.mstack/shared/gate-protocol.md` and follow it for this whole skill.
3. Run `~/.mstack/bin/mstack-brain load`, then read `$(~/.mstack/bin/mstack-brain path)/project.md`,
   paying attention to the "## Significance" section.

If no significance answers exist, stop and tell the student to run
`mstack-significance-gate` first, since the public framing is checked against them.

## When to invoke

Once the project is designed. This is a hard gate, and it doubles as a
comprehension check: a student who cannot say plainly why anyone should care
usually does not yet fully understand their own project.

## Rubric (evaluate every section, do not skip)

### Section 1: One sentence for a scientist outside the subfield
Ask for a single sentence stating the question and why it matters, understandable
to a scientist in a different field. Flag jargon that a neighbouring field would
not share.

### Section 2: A paragraph for a funder or colleague
Ask for a short paragraph a funder or a departmental colleague would understand:
the problem, the question, why it matters, and what success looks like.

### Section 3: A plain version for the public
Ask for a few sentences with no jargon that a member of the general public would
care about, including a concrete reason the work is worth doing. If the student
cannot produce this, the gate does not pass; that usually signals an unclear
understanding rather than a presentation problem.

### Section 4: Honesty check against significance
Compare the public framing against the recorded significance answers. The simple
version may only claim what the significance section already justified. Flag any
overclaim, and bias towards conservative: if a claim is not directly supported by
the significance answers, mark it as overclaimed and ask the student to soften it
or to strengthen the underlying justification first.

### Section 5: Read it aloud
Have the student read the public version aloud, applying Alon's test: how does it
feel to describe the project this way? Discomfort here often points back to a
weakness in the question or its significance.

## After each section
STOP. State the finding, give a recommendation with the reason, and ask the
student to decide (AskUserQuestion where available). Do not batch. Do not proceed
until they respond. If a section has no issues, say "No issues, moving on".

## Finish
Write the three framings into `$(~/.mstack/bin/mstack-brain path)/project.md` under a "## Communication
framings" heading; they become the opening of any later proposal, talk or summary.
Log the outcome:
`~/.mstack/bin/mstack-brain decide "communicate passed: three framings written, public version honest"`.
