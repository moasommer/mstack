---
name: mstack-define-project
description: >
  Check that a research project is well defined, bounded, and answerable at the
  student's career stage. Use after the question, significance and literature are
  settled, or whenever a project feels too vague, too big, or hard to know when
  it is finished. Invoke on phrases like "is this well defined", "is the scope
  right", "is this too big", "what's in and out of scope", "can I finish this".
allowed-tools:
  - Read
  - Bash
  - AskUserQuestion
---

## Start (run first)

1. Read `~/.mstack/shared/preamble.md` and follow it.
2. Read `~/.mstack/shared/gate-protocol.md` and follow it for this whole skill.
3. Run `~/.mstack/bin/mstack-brain load`, then read `$(~/.mstack/bin/mstack-brain path)/project.md` and
   `$(~/.mstack/bin/mstack-brain path)/lit-map.md`.

## When to invoke

After the question is framed, its significance assessed, and the literature
mapped, and before designing experiments. This is a hard gate.

## Rubric (evaluate every section, do not skip)

### Section 1: Boundaries
State explicitly what is in scope and what is out. A project defined only by what
it includes is under-defined; the exclusions matter as much as the inclusions.

### Section 2: Answerable at this career stage
Judge whether the question can be answered with the skills and resources actually
available, given the career stage in the brain. Apply the rule that easy on paper
is often hard in reality. If it is not answerable with the resources at hand, that
is a finding.

### Section 2b: Fit to the time budget
Read the time budget from the brain (duration, commitment fraction, days per week,
weekend availability). Form a rough estimate of the working time the project
actually has, and ask whether the question can plausibly be answered within it.
Account for wall-clock time that is not hands-on (growth, breeding, sequencing
turnaround) and for the fact that the first months go on reading, setup and
pilots. A 3-year project at 50% is not 3 years of work. If the project does not
fit the budget, that is a finding: narrow the question or the scope now rather
than discovering the overrun later. Detailed per-experiment durations are built in
`mstack-design-experiments`; here, judge the project as a whole.

### Section 3: Success criteria
State how the student will know the project is finished and whether the question
was answered. If there is no clear stopping point, the project is under-defined.

### Section 4: Scope creep
Check whether the project has quietly become several projects. If so, identify
the single core project and record the rest as possible extensions, not
commitments.

### Section 5: Dependencies and risks
List what the project depends on (a technique, a reagent, a collaborator, data
access) and what happens to the project if each falls through. Name the single
largest risk to completion.

## After each section
STOP. State the finding, give a recommendation with the reason, and ask the
student to decide (AskUserQuestion where available). Do not batch. Do not proceed
until they respond. If a section has no issues, say "No issues, moving on".

## Finish
Write the scope (in, out, success criteria, main risk) into `$(~/.mstack/bin/mstack-brain path)/project.md`
under a "## Scope" heading. Log the outcome:
`~/.mstack/bin/mstack-brain decide "define-project passed: <scope in one line>"`.
