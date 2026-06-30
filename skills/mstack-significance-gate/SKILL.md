---
name: mstack-significance-gate
description: >
  The "so what?" test for a research project. Use after a research question has
  been framed, or whenever the student needs to justify why a project matters,
  who cares about it, what larger problem it serves, who is affected, and what
  the next steps would be. Invoke on phrases like "is this important", "why does
  this matter", "so what", "who cares", "what's the impact".
allowed-tools:
  - Read
  - Bash
  - AskUserQuestion
---

## Start (run first)

1. Read `~/.mstack/shared/preamble.md` and follow it.
2. Read `~/.mstack/shared/gate-protocol.md` and follow it for this whole skill.
3. Run `~/.mstack/bin/mstack-brain load`, then read `$(~/.mstack/bin/mstack-brain path)/project.md` for the
   framed question and career stage.

If no framed question exists, stop and tell the student to run
`mstack-frame-question` first.

## When to invoke

As soon as the question is sharp enough to test, and before the student invests
effort in literature or experimental design. This is a hard gate.

## Rubric (evaluate every section, do not skip)

### Section 1: The core claim of importance
Ask the student, in their own words: why does this project matter? Capture the
answer verbatim. If the only justification is internal to the field ("no one has
measured this yet"), flag it: a gap in the literature is not by itself a reason
the project matters.

### Section 2: Who cares
Identify the specific audiences who would value the answer: other scientists,
clinicians, a patient group, an industry, policy makers, the public. Vague
answers ("the community") are a finding. Push for named, concrete groups.

### Section 3: The larger problem
State the larger problem this project contributes to solving, and the chain from
this result to that problem. If a link in the chain is missing, name it.

### Section 4: Impact and who is affected
Describe, honestly and without overclaiming, what would change in the world if
the project succeeded, and who specifically would be affected. Distinguish what
this project delivers from what would still be needed afterwards.

### Section 5: Magnitude
Push past "this matters" to how much. As far as the field allows, quantify or
bound the size of the contribution: how many people, how large an effect, how
much it would move the field. A small, certain contribution can be fine, but the
student should know which they have. Vague bigness ("this could be huge") is a
finding, not an answer.

### Section 6: The skeptic and the counterfactual
State the strongest case a skeptical reviewer would make that this project does
not matter, and ask the student to answer it. Then ask the counterfactual: if
this project were simply never done, what is actually lost, and would anyone
notice? A project that fails the counterfactual is a finding worth raising before
any effort is spent.

### Section 7: Opportunity cost
Compare the project against the best alternative use of the same time and
resources at this career stage. The question is not whether the project is good
in isolation, but whether it is the best available use of the next phase of the
student's work. If a clearly better use exists, name it.

### Section 8: Next steps under each outcome
Before any data exists, write the realistic next steps under each plausible
outcome, including the null result. A project whose negative result leads nowhere
is a finding worth raising now.

### Section 9: Alignment with lab strategy (only if a strategy doc exists)
Run `~/.mstack/bin/mstack-brain strategy`. If a strategy document is present, judge
whether the project's importance and direction serve the stated goals of the lab
or centre. A project that matters in general but pulls away from the group's
priorities is a point worth raising. If no strategy document is present, skip this
section silently.

## After each section
STOP. State the finding, give a recommendation with the reason, and ask the
student to decide (AskUserQuestion where available). Do not batch. Do not proceed
until they respond. If a section has no issues, say "No issues, moving on".

## Finish
Write the agreed answers to Sections 1 to 8 into `$(~/.mstack/bin/mstack-brain path)/project.md` under a
"## Significance" heading. These answers are reused by `mstack-communicate` to
check the public framing for honesty, and by `mstack-project-plan` as the
Motivation and reasons to do the project. Log the outcome:
`~/.mstack/bin/mstack-brain decide "significance-gate passed: <one-line summary>"`.
