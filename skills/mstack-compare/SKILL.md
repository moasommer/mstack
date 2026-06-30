---
name: mstack-compare
description: >
  Rank several research projects against each other and recommend which to commit
  to. Works whether the projects are quick sketches from brainstorming or fully
  developed plans, and compares them more deeply the more developed they are. Use
  when more than one candidate project exists and the student must choose. Invoke
  on phrases like "compare my projects", "rank these", "which project should I
  pick", "help me choose", "which idea is best", "compare the finished plans".
allowed-tools:
  - Read
  - Bash
  - AskUserQuestion
---

## Start (run first)

1. Read `~/.mstack/shared/preamble.md` and follow it.
2. Run `~/.mstack/bin/mstack-brain status` to see how far each project has
   progressed through the stack, and `~/.mstack/bin/mstack-brain list` for names.
3. For each candidate, read its full brain: switch with
   `~/.mstack/bin/mstack-brain use <slug>` and read `project.md`, `lit-map.md`,
   `group-map.md` in the folder from `~/.mstack/bin/mstack-brain path`, or read the
   project folders directly under `~/.mstack/bin/mstack-brain home`/projects.
4. Run `~/.mstack/bin/mstack-brain strategy` for the lab/centre strategy, if any.

## Decide what to compare on (equal grounds)

Projects may be at different planning depths, and that is fine. Compare them
fairly by judging only the dimensions that are defined for **every** candidate,
so no project is rewarded or penalised for work another has not done.

From `~/.mstack/bin/mstack-brain status` and each brain, determine for each
dimension below whether it is defined for all candidates:

- If a dimension is defined for every candidate, include it in the ranking.
- If a dimension is missing for one or more candidates, exclude it from the
  ranking and say so explicitly, so the comparison stays on equal grounds.
- List, up front, which dimensions are being used and which are excluded because
  not all candidates reach that depth.

This means a set of sketches is compared on the few dimensions sketches share
(axes, inner voice, strategy), a set of full plans is compared on all dimensions,
and a mixed set is compared on whatever they have in common. The ranking is always
like-for-like.

After the equal-grounds ranking, you may optionally note, separately and clearly
labelled as not part of the ranking, any additional strength a more-developed
project has shown (for example a confirmed novelty check the sketches have not yet
done). This informs the student without distorting the fair comparison.

## The comparison

Build the comparison across the candidates one dimension at a time, using only the
dimensions you determined are defined for all of them. For each included
dimension, state where each project stands and which comes out ahead, drawing on
the actual contents of each brain rather than impressions.

### Dimension 1: Confirmed novelty
Use each project's literature map. Was novelty verified against the published
work (not merely assumed)? A project whose novelty was confirmed beats one where
it is still in doubt.

### Dimension 2: Strength of significance
Compare the significance answers: who cares, the larger problem, the magnitude,
the counterfactual, and the opportunity cost. Which project matters most, to the
most people, with the best-supported case?

### Dimension 3: Feasibility and fit to the time budget
Use the designed experiments and their estimated durations against the time
budget. Which projects actually fit the available time, with slack for failure?
A project that overruns the budget is penalised here regardless of its appeal.

### Dimension 4: Risk
Compare dependencies, single points of failure, and how much rests on unproven
methods or pilots. Lower, better-mitigated risk ranks higher.

### Dimension 5: Experimental rigour
Compare the quality of the experimental designs: controls, interpretable negative
results, and whether each experiment traces to the question. A cleaner, better-
controlled plan ranks higher.

### Dimension 6: Strategic fit and the inner voice
Bring in two things the dimensions above miss: alignment with the lab or centre
strategy (if a document is present), and the student's genuine interest from the
inner-voice notes, which predicts whether they will sustain the work.

### Synthesis: the two axes and the Pareto front
Using the grounded judgements above, place each project on Alon's feasibility and
interest axes. Drop any project another beats on both. Choose along the remaining
front using career stage and time budget. Present a comparison table summarising
the dimensions, then a clear ranking.

## Recommend

Give a single recommended project with the reasons it wins, and state what would
have to be true for the runner-up to win instead. Present it for the student to
decide (AskUserQuestion where available). Note honestly any project that looks
strong on paper but rests on an unconfirmed assumption.

## Finish

Write the full comparison (the per-dimension table, the Pareto result, and the
recommendation with reasoning) to `portfolio.md` in the personal folder
(`~/.mstack/bin/mstack-brain home`). When the student commits, switch to that
project (`~/.mstack/bin/mstack-brain use <slug>`); if it is fully developed, the
next step is `mstack-project-plan` (or revisiting any gate they want to revise).
The other projects stay in the personal folder for later. Log it:
`~/.mstack/bin/mstack-brain decide "compare: ranked <N> projects; committed to <slug>"`.
