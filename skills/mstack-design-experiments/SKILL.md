---
name: mstack-design-experiments
description: >
  Develop the detailed experiments for a research project, organised under
  specific aims. Use after the project is defined, to turn the question into
  concrete, well-controlled experiments with methodology, readouts, controls,
  pilots, and an analysis plan. Invoke on phrases like "design my experiments",
  "develop the experimental plan", "what experiments should I do", "flesh out
  the methodology", "plan the specific aims".
allowed-tools:
  - Read
  - Bash
  - AskUserQuestion
  - WebSearch
---

## Start (run first)

1. Read `~/.mstack/shared/preamble.md` and follow it.
2. Read `~/.mstack/shared/gate-protocol.md` and adopt its "challenge hard" stance.
   This skill is developmental rather than blocking: build with the student, but
   keep pushing on rigour. The hard filtering happens later in
   `mstack-experiment-gate`.
3. Run `~/.mstack/bin/mstack-brain load`, then read `$(~/.mstack/bin/mstack-brain path)/project.md`
   (question, significance, scope) and `$(~/.mstack/bin/mstack-brain path)/lit-map.md` (methods in the
   field, what has and has not worked).

If no scope exists, tell the student to run `mstack-define-project` first.

## When to invoke

After the project is defined and before `mstack-experiment-gate`. The aim is to
produce experiments detailed enough to plan and cost, and rigorous enough to
interpret whatever result they give.

## Method (work through with the student, one experiment at a time)

### Step 1: Specific aims
Decompose the question into two to four specific aims. Each aim is a coherent
piece of the question that a set of experiments can address. State each aim as a
hypothesis or an open question, not as a deliverable.

### Step 2: For each aim, develop the experiments
For every experiment, build the following with the student, pushing for detail:

- **Open-question framing.** Phrase the experiment as an open question whose every
  outcome is informative, not as an engineering target that only succeeds on the
  desired result. Prefer "what is the effect of X on Y?" over "can we make X do Y?"
- **Hypothesis and expected outcomes.** State the hypothesis and what each
  plausible result (positive, negative, ambiguous) would mean. If a negative
  result would teach nothing, redesign the experiment.
- **Methodology in detail.** Describe the experimental or computational approach
  concretely: system, technique, conditions, readouts, and the measurement that
  answers the question.
- **Controls.** Specify positive and negative controls. Argue for each control:
  what it rules in or out, why it is the right control, and its potential
  pitfalls. Think hard here; weak controls are the commonest reason a result
  cannot be interpreted.
- **Replication and scale.** State biological and technical replicates and, where
  relevant, a rough power or sample-size justification.
- **Duration and scheduling.** Estimate the realistic wall-clock time for the
  experiment, not just hands-on hours: setup, the experiment itself including
  unattended time (growth, breeding, incubation, sequencing turnaround), repeats,
  and analysis. Note any timed steps that need weekend work, and check these
  against the weekend availability in the time budget. Note what can run in
  parallel with other experiments.

### Step 3: Build on existing lab data and expertise
Before proposing a wholly new experiment, ask what the lab already has: prior
data, established strains, validated protocols, relevant expertise. An experiment
that extends existing lab work is preferred to one started from zero, both for
reliability and for the head start it gives over competing groups. Note explicitly
where the project builds on existing data.

### Step 4: Pilot and validation
For any new or unproven procedure, define a small pilot or validation experiment
to run before committing to the full-scale version. State what the pilot must show
for the big experiment to proceed. (Skipping pilots to save time is a frequent and
expensive mistake.)

### Step 5: Open-ended analysis plan
Beyond the targeted readout, plan a more open, hypothesis-generating analysis of
the data each experiment will produce. Many experiments yield rich data that goes
unexamined; state what exploratory analysis will be done and on what combined
datasets.

### Step 6: Total timeline and fit to the time budget
Lay the experiments out on a rough timeline, allowing for what can run in parallel
and for the unattended wall-clock time noted per experiment. Sum the realistic
duration and compare it against the time budget in the brain (duration, commitment
fraction, days per week, weekends). Leave slack for failure and repeats; first
attempts often fail. If the set does not fit the budget, say so plainly and work
with the student to cut, stage, or simplify experiments until it does. A plan that
does not fit the available time is not yet a plan. Record a rough schedule with
the experiments so `mstack-project-plan` can turn it into the timeline and stop-go
points.

### After each experiment
STOP. Summarise the experiment as built, note the single weakest point you see
(usually a control or an uninterpretable negative result), give a recommendation,
and let the student decide before moving to the next. Do not batch.

## Finish
Write the specific aims and, under each, the detailed experiments (open question,
hypothesis, methodology, controls with their rationale, replication, estimated
wall-clock duration, pilot, and analysis plan) into `$(~/.mstack/bin/mstack-brain path)/project.md` under
an "## Experiments" heading, followed by the rough overall schedule and whether it
fits the time budget. Note where the project builds on existing lab data. Then tell the student to run
`mstack-experiment-gate` to filter the set. Log the outcome:
`~/.mstack/bin/mstack-brain decide "design-experiments: <N> aims, <M> experiments drafted"`.
