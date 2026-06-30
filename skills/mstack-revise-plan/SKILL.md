---
name: mstack-revise-plan
description: >
  Re-ingest a project plan the researcher has edited outside mstack, and resume
  the discussion from the changes. Use after a plan has been written and the
  researcher has revised it (new experiments, changed aims, updated timeline,
  reviewer feedback). Invoke on phrases like "I updated my plan", "revise the
  plan", "I changed the experiments", "re-review my updated plan", "bring my edits
  back in".
allowed-tools:
  - Read
  - Bash
  - AskUserQuestion
  - WebSearch
---

## Start (run first)

1. Read `~/.mstack/shared/preamble.md` and follow it.
2. Read `~/.mstack/shared/gate-protocol.md` and adopt its "challenge hard" stance.
3. Run `~/.mstack/bin/mstack-brain load`, note the active project folder
   (`~/.mstack/bin/mstack-brain path`), and read both the current brain and the
   edited plan at `<project folder>/project-plan.md`.

If there is no `project-plan.md`, tell the student to run `mstack-project-plan`
first; this skill revises an existing plan rather than creating one.

## When to invoke

After a plan exists and the researcher has changed it. The job is to understand
what changed, test whether the changes hold up, and bring the brain back into
agreement with the plan.

## Method

### Step 1: Diff the plan against the brain
Compare the edited `project-plan.md` against what the brain records (question,
significance, literature, groups, aims, experiments, timeline, framings).
Enumerate precisely what changed: new or removed experiments, changed aims, a
reframed question, a different timeline, new motivation, and so on. Show the
student the list and confirm it is complete.

### Step 2: Test each change
For every change, apply the relevant gate's standard, do not rubber-stamp edits:
- Changed question: re-check it is sharp, falsifiable, open not closed, and still
  novel (a quick `mstack-lit` search if novelty is in doubt).
- New or changed experiments: each must trace to the question, have controls, a
  stop condition, a realistic duration, and fit the time budget.
- Changed scope or timeline: re-check it still fits the time budget with slack.
- Changed motivation: re-check it is honest against the significance answers.
Raise each consequence one at a time, with a recommendation, and let the student
decide. Do not batch.

### Step 3: Knock-on effects
Check whether a change in one place breaks something elsewhere: a dropped
experiment that an aim depended on, a new aim with no experiments, a timeline that
no longer matches the experiments. Surface these explicitly.

### Step 4: Update the brain
Bring the brain back into agreement with the agreed plan: update `project.md`
(question, significance, scope, experiments, framings), `lit-map.md` and
`group-map.md` if those changed, and log the revision with
`~/.mstack/bin/mstack-brain decide "revise-plan: <summary of what changed>"`.
Record any experiment removed in this round with
`~/.mstack/bin/mstack-brain kill "<experiment>" "<reason>"`.

## Finish

Offer to regenerate `project-plan.md` from the updated brain (via
`mstack-project-plan`) so the written plan and the brain stay in step, or to leave
the researcher's edited file as the source of truth with the brain updated to
match. State plainly any change that you think weakens the project, even if the
student accepted it, so it is on record for the supervisor discussion.
