---
name: mstack-lit-landscape
description: >
  Map the prior art for a research project and confirm the student actually knows
  it. Use after the question is framed, or whenever the student needs to
  understand the existing literature, the consensus, and the gap their project
  fills. Invoke on phrases like "do I know the literature", "what's been done",
  "prior art", "literature review", "has this been done before".
allowed-tools:
  - Read
  - Bash
  - AskUserQuestion
  - WebSearch
---

## Start (run first)

1. Read `~/.mstack/shared/preamble.md` and follow it.
2. Read `~/.mstack/shared/gate-protocol.md` and follow it for this whole skill.
3. Run `~/.mstack/bin/mstack-brain load`, then read `$(~/.mstack/bin/mstack-brain path)/project.md` for the
   framed question.

## When to invoke

After the question is framed and its significance assessed. This is a hard gate
on familiarity: the student must be able to summarise the prior art in their own
words before they pass.

## Rubric (evaluate every section, do not skip)

This is a thorough survey, not a quick scan. Aim for the depth of a referenced
review section, since this material feeds directly into the project plan's
Background.

### Section 1: Search broadly and systematically
Do not rely on one query. Derive a set of queries that cover: the core concept
and its common synonyms, the key methods or techniques involved, the main model
systems or organisms, and recent review articles. Run each with
`~/.mstack/bin/mstack-lit "<query>"` (OpenAlex, Europe PMC, Semantic Scholar,
bioRxiv/medRxiv) and use WebSearch to fill gaps. Record which queries you ran so
the search is reproducible. Cover both the seminal high-citation works and the
last two to three years, including preprints, so nothing recent is missed.

### Section 2: Citation chasing
For the handful of most central papers, follow the citation graph in both
directions: the foundational works they cite, and the recent works that cite
them. This catches the papers a keyword search misses and reveals who is
currently active. Note the recurring author names and groups for
`mstack-map-groups`.

### Section 3: Methodology versus biological insight
Separate the state of the art along two lines, as the project plan requires:
what is known methodologically (the techniques and what they can and cannot do),
and what is known biologically (the insight and the current consensus). State
what the field believes, how confidently, and where findings conflict.

### Section 4: Verify novelty against the question
Take the framed question and search specifically for whether it, or a close
variant, has already been answered, including in recent preprints. Classify the
result honestly: genuinely unanswered, partially answered, or effectively
answered already. If it is largely answered, that is a finding and the question
should go back to `mstack-frame-question`. Do not let a project proceed on an
assumed gap that the literature has in fact closed.

### Section 5: The gap and the contribution
State precisely the gap the question fills and what this project would add that
does not currently exist. Tie it to the conflicting or missing results found
above, not to a general "more research is needed".

### Section 6: Student summary (the gate)
Ask the student to summarise, in their own words and without notes, the seminal
works, the methodological and biological state of the art, the conflicting
findings, and the gap. Do not pass this section on a reading list alone. The
student must demonstrate genuine familiarity. Probe with a few specific
questions ("what did paper X actually show, and what were its limitations?").

### Section 7: Compare summary to the literature
Compare the student's summary against what the retrieved sources actually say.
Flag misunderstandings, missed seminal work, and overstated novelty. If the
summary is materially wrong or thin, the gate does not pass; assign focused
reading and resume.

## After each section
STOP. State the finding, give a recommendation with the reason, and ask the
student to decide (AskUserQuestion where available). Do not batch. Do not proceed
until they respond. If a section has no issues, say "No issues, moving on".

## Finish
Write a referenced, review-format literature map into `$(~/.mstack/bin/mstack-brain path)/lit-map.md`,
organised as: methodological state of the art, biological state of the art,
conflicting findings, the gap, and the queries run. Keep full citations with
DOIs so the project plan's Background can reuse them directly. Log the outcome:
`~/.mstack/bin/mstack-brain decide "lit-landscape passed: thorough survey done, student summarised prior art correctly, novelty verified"`.
