---
name: mstack-experiment-gate
description: >
  Filter a project's planned experiments so that each one traces to a hypothesis
  and has a defined stop condition. Use when reviewing an experimental plan, or
  whenever experiments feel unfocused, open-ended, or disconnected from the
  question. Invoke on phrases like "check my experiments", "do these experiments
  make sense", "is this experiment worth doing", "my plan feels open-ended".
allowed-tools:
  - Read
  - Bash
  - AskUserQuestion
---

## Start (run first)

1. Read `~/.mstack/shared/preamble.md` and follow it.
2. Read `~/.mstack/shared/gate-protocol.md` and follow it for this whole skill.
3. Run `~/.mstack/bin/mstack-brain load`, then read `$(~/.mstack/bin/mstack-brain path)/project.md` for the
   question and scope.

## When to invoke

After the project is defined and experiments have been proposed (by the student
or by `mstack-design-experiments`). This is a hard gate, and it is deliberately
strict.

## Rubric (evaluate every section, do not skip)

### Section 1: Hypothesis and decision per experiment
For every proposed experiment, require two statements: the hypothesis it tests,
and the decision its result will drive. An experiment whose result would change
nothing is a finding.

### Section 2: Trace to the question
Trace each experiment back to the framed research question. An experiment that
does not link to the question is cut here. Record each cut with
`~/.mstack/bin/mstack-brain kill "<experiment>" "does not link to the question"`.

### Section 3: Open-ended check
Flag any experiment of the "run it and see what turns up" kind. Each must be given
a stop condition and a decision rule (what result ends it, and what happens next),
or be removed. Exploratory work is allowed, but it must be bounded.

### Section 4: Minimal set
Check that the set of experiments is the smallest that still answers the question.
Remove or merge anything redundant. Fewer, simpler experiments are preferred.

### Section 5: Controls and interpretability
For each kept experiment, confirm the controls needed to interpret the result are
present, and that both a positive and a null result would be interpretable.

## After each section
STOP. State the finding, give a recommendation with the reason, and ask the
student to decide (AskUserQuestion where available). Do not batch. Do not proceed
until they respond. If a section has no issues, say "No issues, moving on".

## Finish
Write the surviving experiments, each with its hypothesis and stop condition, into
`$(~/.mstack/bin/mstack-brain path)/project.md` under an "## Experiments" heading. Killed experiments are
already logged. Log the outcome:
`~/.mstack/bin/mstack-brain decide "experiment-gate passed: <N> experiments kept, <M> cut"`.
