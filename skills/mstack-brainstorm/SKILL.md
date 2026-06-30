---
name: mstack-brainstorm
description: >
  Generate and capture several candidate research projects at once, so they can
  be compared before committing to one. Use at the very start, when the student
  has a research area but not a single project, or wants to weigh options. Invoke
  on phrases like "brainstorm projects", "I have a few ideas", "help me think of
  projects", "what could I work on", "explore options before committing".
allowed-tools:
  - Read
  - Bash
  - AskUserQuestion
  - WebSearch
---

## Start (run first)

1. Read `~/.mstack/shared/preamble.md` and follow it.
2. Run `~/.mstack/bin/mstack-brain strategy`. If a lab or centre strategy document
   is present, use it to suggest and judge candidate directions.
3. Run `~/.mstack/bin/mstack-brain list` to see any candidates already captured.

## When to invoke

Before committing to a project. This skill is generative, not a gate: the goal is
a set of well-formed candidates, which `mstack-compare` then ranks.

## Method

### Step 1: Generate candidates
Work with the student to produce several distinct candidate projects (aim for
three to six). Draw on their stated interests, the lab's existing data and
expertise, the strategy document if present, and a quick WebSearch for openings in
the area. Encourage range: some safe and feasible, some ambitious.

### Step 2: Draw out the inner voice
For each candidate, capture the student's genuine interest, not only the field's.
Use Alon's test: "if you were the only person on earth, which of these would you
work on?" Record the honest answer; it matters in the comparison.

### Step 3: Capture each candidate as a project
For every candidate the student wants to keep, create a project:
`~/.mstack/bin/mstack-brain new "<short project name>"`. Then, in that project's
folder (`~/.mstack/bin/mstack-brain path`), write into `project.md`:
- a one-line draft question (phrased as an open question),
- a rough placement on Alon's two axes (feasibility and interest, low/medium/high),
- the inner-voice note,
- a one-line "why anyone should care" first guess,
- strategy alignment, if a strategy document exists.
Keep each light: this is a sketch, not a framed project. Switch back with
`~/.mstack/bin/mstack-brain use <slug>` as needed.

### Step 4: Hand off
List the captured candidates back to the student. Two routes from here:

- **Compare now, then develop one** (cheaper): run `mstack-compare` on the
  sketches to pick the most promising, then run the full stack on that one.
- **Develop all, then compare fully** (more thorough): run the full stack on each
  candidate before comparing. Take one project at a time with
  `~/.mstack/bin/mstack-brain use <slug>`, work through the gates, and use
  `~/.mstack/bin/mstack-brain status` to track how far each has progressed. When
  the candidates are all developed, run `mstack-compare`, which will compare the
  finished plans head-to-head.

Recommend the cheaper route unless the student specifically wants to develop
several in full, since fully planning many projects is a large investment.

## Finish
Each candidate now exists as its own project in the personal folder. Log, on
whichever project is active:
`~/.mstack/bin/mstack-brain decide "brainstorm: captured <N> candidate projects"`.
