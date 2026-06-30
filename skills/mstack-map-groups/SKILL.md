---
name: mstack-map-groups
description: >
  Identify the research groups active in a project's space: competitors,
  potential collaborators, and who owns which method. Use after the literature is
  mapped, or whenever the student needs to know who else works on this, who might
  publish first, and who they might collaborate with. Invoke on phrases like
  "who else works on this", "competing groups", "who might scoop me", "potential
  collaborators", "map the field".
allowed-tools:
  - Read
  - Bash
  - AskUserQuestion
  - WebSearch
---

## Start (run first)

1. Read `~/.mstack/shared/preamble.md` and follow it.
2. Run `~/.mstack/bin/mstack-brain load`, then read `$(~/.mstack/bin/mstack-brain path)/project.md`
   (the question) and `$(~/.mstack/bin/mstack-brain path)/lit-map.md` (recurring authors and groups).

## When to invoke

After `mstack-lit-landscape`. This is not a gate; it is a mapping exercise whose
output feeds the project plan's "Competing and related groups" section.

## Method

### Step 1: Gather the groups from the data
Run `~/.mstack/bin/mstack-lit --groups "<query>"` for the core queries from the
literature survey. This aggregates authors and institutions from OpenAlex by
output and citations, giving a data-driven list of active groups rather than a
recalled one. Cross-check against the recurring names noted in `lit-map.md`, and
use WebSearch to find current lab pages where useful.

### Step 2: Characterise each group
For each significant group, note: the principal investigator and institution,
what they work on in this space, the methods or systems they own, and their
recent and most-cited work. Aim for the handful that genuinely matter, not an
exhaustive list.

### Step 3: Collaborator or competitor
For each group, judge whether they are best seen as a potential collaborator
(complementary methods, possible data or reagent sharing) or as a group likely to
publish a similar result first. Frame this collaboratively by default: note who
the student would cite, who they might talk to, and only then who is far enough
ahead that the question may need reshaping.

### Step 4: Implication for the project
State plainly what the group map means for this project: is the space crowded or
open, is anyone clearly ahead, and does anything here change the question or its
timing? If a group appears to have the result already, hand back to
`mstack-frame-question` or `mstack-significance-gate`.

## After each step
STOP, summarise, give a recommendation, and let the student respond before
continuing. Do not batch.

## Finish
Write the group map (group, PI, institution, focus, methods, collaborator or
competitor, key references) into `$(~/.mstack/bin/mstack-brain path)/group-map.md`. Log the outcome:
`~/.mstack/bin/mstack-brain decide "map-groups: <N> groups mapped; space is <crowded/open>"`.
