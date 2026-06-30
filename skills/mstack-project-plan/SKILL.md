---
name: mstack-project-plan
description: >
  Assemble a full research project plan from everything the project has decided,
  following the Sommer Lab project plan template. Use as the capstone once the
  gates are passed, or whenever the student needs a complete written plan
  covering background, motivation, competing groups, specific aims, detailed
  experiments, timeline and stop-go points, and communication. Invoke on phrases
  like "write my project plan", "put it all together", "generate the full plan",
  "make the project document".
allowed-tools:
  - Read
  - Bash
  - Write
  - AskUserQuestion
---

## Start (run first)

1. Read `~/.mstack/shared/preamble.md` and follow it.
2. Run `~/.mstack/bin/mstack-brain load`, then read the whole brain:
   `$(~/.mstack/bin/mstack-brain path)/project.md`, `$(~/.mstack/bin/mstack-brain path)/lit-map.md`, `$(~/.mstack/bin/mstack-brain path)/group-map.md`.
3. Read the template at `~/.mstack/shared/project-plan-template.md`.

## When to invoke

As the capstone, after the gates and experiment design are done. It is an
assembly and review step, not a new gate, but it must not paper over gaps.

## Prerequisite check

Confirm the brain contains: a framed question, the significance answers, a
literature map, a group map, and a designed set of experiments. For anything
missing, tell the student which skill to run first (`mstack-frame-question`,
`mstack-significance-gate`, `mstack-lit-landscape`, `mstack-map-groups`,
`mstack-define-project`, `mstack-design-experiments`, `mstack-experiment-gate`,
`mstack-communicate`). Do not invent content to fill a gap. If the student wants
a draft anyway, mark each missing section clearly as "TO DO — run <skill>".

## Method

Fill every placeholder in the template from the brain:

- **Name, collaborators, project name** — ask the student if not recorded.
- **Abstract** — a 10-20 line summary, written last, once the other sections exist.
- **Background** — from `lit-map.md`, in review format, separated into
  methodological and biological state of the art, heavily referenced with DOIs.
- **Motivation** — from the Significance section: why it matters, who cares, the
  larger problem, the magnitude, and what is lost if it is not done. This is the
  reasons to do the project.
- **Competing and related groups** — from `group-map.md`: collaborators and
  likely first-publishers, and what their presence means for scope and timing.
- **Specific Aims** — the list from the Experiments section.
- **Research Plan** — per aim, the detailed experiments: hypothesis or open
  question, methodology, controls with rationale and pitfalls, replication, pilot
  step, and where it builds on existing lab data.
- **Timeline and stop-go points** — the sequence of work, built from the rough
  schedule and per-experiment durations in the Experiments section and the time
  budget in the brain. State the assumed budget (duration, commitment fraction,
  days per week, weekend availability), show that the plan fits it with slack for
  failures, mark what runs in parallel, and define what each stop-go point
  decides. Include the open-ended analysis planned for the data.
- **Communication** — the three framings from the Communication section.
- **References** — full citations with DOIs from `lit-map.md`.

Keep the experiment-design principles at the top of the template in view: open
questions over engineering targets, hard thinking about controls, pilots before
big experiments, building on existing data, and open-ended analysis.

## Review with the student

Before finalising, walk the assembled plan section by section. For each, state the
single weakest point you see and let the student strengthen or accept it. Pay
particular attention to whether the Motivation honestly reflects the significance
work and whether every experiment still traces to the question.

## Finish

Let `P=$(~/.mstack/bin/mstack-brain path)`. Write the completed plan to
`$P/project-plan.md`. Offer to also produce a Word version: if `pandoc` is
available, convert with `pandoc "$P/project-plan.md" -o "$P/project-plan.docx"`;
otherwise tell the student the Markdown can be pasted into the lab's Word template.
Log the outcome:
`~/.mstack/bin/mstack-brain decide "project-plan assembled: <N> aims, full plan written"`.

Tell the student they can edit `project-plan.md` (or the Word version) freely and
later run `mstack-revise-plan` to bring the edits back for an updated discussion,
so the plan and the project brain stay in step.
