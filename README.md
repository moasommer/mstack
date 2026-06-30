# mstack

**A research-project design system for PhD students and postdocs.**

mstack is a set of skills for [Claude Code](https://code.claude.com) that walks a researcher through choosing, pressure-testing, and planning a research project to a high standard. It is the scientific counterpart to a software engineering workflow like gstack: instead of shipping code, it helps you arrive at a sharp question, confirm you know the literature, map the competing groups, design well-controlled experiments that fit your time, and write a full project plan.

It is grounded in Uri Alon's essay *How To Choose a Good Scientific Problem* (Molecular Cell, 2009): the feasibility-and-interest plane, the Pareto front, the three-month rule, career-stage calibration, and "the cloud".

mstack is mostly Markdown. The skills are plain instruction files you can read and edit; the only code is two small helper scripts (a project/memory manager and a literature search tool that uses free scholarly APIs).

---

## What it does

You work through a sequence of skills. Six of them are **hard gates** that stop and make you resolve a problem before moving on; the rest develop and assemble the plan. Every skill challenges you the way a demanding examiner would, and writes its conclusions to a per-project memory so the design history is preserved.

| Skill | Gate | What it does |
|---|:--:|---|
| `mstack-brainstorm` | | Generate several candidate projects at once |
| `mstack-compare` | | Rank candidates on Alon's axes and recommend one to commit to |
| `mstack-frame-question` | ● | Turn a topic into a sharp, falsifiable, open question |
| `mstack-significance-gate` | ● | The "so what?": who cares, the larger problem, magnitude, opportunity cost |
| `mstack-lit-landscape` | ● | A thorough literature survey, and confirm you actually know it |
| `mstack-map-groups` | | Map competing and collaborating groups from the citation graph |
| `mstack-define-project` | ● | Check the project is well defined and fits your time budget |
| `mstack-design-experiments` | | Detailed, well-controlled experiments with durations |
| `mstack-experiment-gate` | ● | Cut experiments that don't trace to the question or are open-ended |
| `mstack-communicate` | ● | Explain the project simply, ending with a public-facing version |
| `mstack-project-plan` | | Assemble the full plan from a lab template |
| `mstack-revise-plan` | | Re-ingest a plan you edited, for an updated discussion |

## How it works

- **Skills** live in `~/.claude/skills/`. Claude Code activates them when your request matches their description, so you just say what you want ("help me frame my research question").
- **The engine** lives in `~/.mstack/` — the shared preamble and gate rules every skill reads, plus the helper scripts `mstack-brain` (projects and memory) and `mstack-lit` (literature search across OpenAlex, Europe PMC, Semantic Scholar, and bioRxiv/medRxiv).
- **Your projects** live in one **personal folder** you choose at install (default `~/mstack`). Each project is a subfolder holding its brain (question, significance, literature map, group map, decisions, killed experiments, the plan). Because it is just files, you can read it, version it with git, or share it with a supervisor.

```
~/.claude/skills/mstack-*/         the skills
~/.mstack/                         the engine (shared/, bin/, config)
<personal folder>/
  projects/<slug>/                 one project: project.md, lit-map.md, ... , project-plan.md
  strategy/                        optional lab/centre strategy doc(s)
  portfolio.md                     the candidate ranking from mstack-compare
```

## Requirements

- [Claude Code](https://code.claude.com/docs) installed (`claude --version`).
- Python 3 and Bash (standard on macOS and Linux).
- Network access for the literature search.

## Install

```bash
git clone https://github.com/moasommer/mstack.git
cd mstack
./install.sh
```

The installer asks where to keep your projects (the personal folder) and sets everything up. Non-interactive: `./install.sh --home ~/research/mstack`.

To update after pulling new changes, run `./install.sh` again. To remove mstack but keep your projects, run `./uninstall.sh`.

## Use

Open Claude Code anywhere and talk to it in plain language:

```
claude
```

Then, for example:

- "Brainstorm a few project ideas in <area>" → `mstack-brainstorm`
- "Help me frame my research question" → `mstack-frame-question`
- continue through significance → literature → groups → scope → experiments → experiment gate → communicate
- "Write my full project plan" → `mstack-project-plan`
- "Compare my projects" → `mstack-compare`
- later, after editing the plan: "I updated my plan, revise it" → `mstack-revise-plan`

### Comparing several projects

You can work up more than one project and rank them. Two routes:

- **Compare early, then commit:** brainstorm several, run `mstack-compare` on the
  sketches, pick the most promising, and develop only that one in full. Cheaper,
  and the default recommendation.
- **Develop several, then compare fully:** run the full stack on each candidate
  (switch with `mstack-brain use <slug>`), then run `mstack-compare`. With
  developed projects it does a deep head-to-head across confirmed novelty,
  significance, feasibility and time-budget fit, risk, experimental rigour, and
  strategic fit, not just the two axes. Use `mstack-brain status` to see how far
  each project has progressed.

Candidates can be at different planning depths. `mstack-compare` keeps it fair by
ranking only on the dimensions defined for every candidate (equal grounds) and
stating which dimensions it excluded because not all candidates reach that depth.
Sketches are compared on what sketches share; full plans on everything; a mixed
set on whatever they have in common.

You can also manage projects directly:

```bash
mstack-brain new "Serotonin and gut microbiota"   # create + switch
mstack-brain list                                  # all projects (* = active)
mstack-brain status                                # gate progress per project
mstack-brain use <slug>                            # switch project
mstack-brain home                                  # where projects live
```

### Optional: align with a lab or centre strategy

Drop a strategy document (`.md` or `.txt` works best) into `<personal folder>/strategy/`. When present, the framing and significance gates check that the project aligns with the group's stated goals and flag divergence for discussion. It is entirely optional; with no document, this is skipped.

## Customising

Every skill is a Markdown file in `~/.claude/skills/mstack-*/SKILL.md`, and the shared behaviour is in `~/.mstack/shared/`. Tune the rubrics to your field by editing them — the system is meant to be adjusted to how your lab works. The project plan template is `~/.mstack/shared/project-plan-template.md`.

## Credit

System design inspired by gstack (github.com/garrytan/gstack). Scientific framing from Uri Alon, *How To Choose a Good Scientific Problem*, Molecular Cell 35, 2009, doi:10.1016/j.molcel.2009.09.013.

## Citation

If mstack is useful in your work, please cite it. GitHub's "Cite this repository"
button reads [CITATION.cff](CITATION.cff). For a permanent, citable DOI you can
archive a release on [Zenodo](https://zenodo.org) and add the DOI here.

## License

MIT — see [LICENSE](LICENSE). MIT requires keeping the copyright notice, so credit
travels with the code; academic credit is handled through the citation file above.
