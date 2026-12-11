# git-loopy skills

Agent skills for git-loopy: an engineering workflow from idea to ship.

Every skill is a directory under [`skills/`](skills) containing a `SKILL.md`. They install into any
agent supported by the [`skills` CLI](https://www.skills.sh) — GitHub Copilot CLI, Claude Code,
Codex, Cursor, and others.

The engineering workflow here is primarily inspired by
[mattpocock/skills](https://github.com/mattpocock/skills), adapted and extended for this toolchain.
These skills are in turn sourced into and used by
[git-loopy](https://github.com/bradcstevens/git-loopy) — see [Provenance](#provenance).

## Install

```bash
# every skill in this repo
npx skills add bradcstevens/git-loopy-skills

# a single skill
npx skills add bradcstevens/git-loopy-skills --skill=next

# see what's here without installing anything
npx skills add bradcstevens/git-loopy-skills --list
```

Installs land in the current project by default (`.agents/skills/` for GitHub Copilot, Codex and
Cursor; `.claude/skills/` for Claude Code). Add `-g` to install globally for your user, and
`-a <agent>` to target one agent:

```bash
npx skills add bradcstevens/git-loopy-skills --skill=next -g -a github-copilot -y
```

To pull down later changes:

```bash
npx skills update
```

## Agent profiles

[`profiles/`](profiles) carries git-loopy's seven Task-type profiles beside the
Skills. They are role definitions, not Skills or interactive `.github/agents`
personas: `npx skills add` installs Skills, not these profiles. Their frontmatter
declares Required Skills, Permitted Skills and access; model selection stays with
git-loopy's Routing.

Profile changes follow the paired-change order: publish this repository's commit,
prove its clean checkout with `python -m git_loopy.skill_candidate` from git-loopy,
and only then advance the downstream pin in a separate change. Publishing profiles
here does not activate them in a Run. See
[PRD: Agent profiles](https://github.com/bradcstevens/git-loopy/issues/821).

## Start here

Two skills are worth installing first:

- **[`next`](docs/next.md)** — the router. It reads the live state of your work and names the one
  action to take now, the skill that performs it, and the exact invocation. Model-invoked, so the
  agent reaches for it on its own; you can also ask for `/next` directly.
- **[`/setup-git-loopy-skills`](docs/setup-git-loopy-skills.md)** — run once per repo, before the first use
  of any other engineering skill. It records where your issues live, what your triage labels are
  called, and where domain docs sit; the rest of the skills read that config.

The main flow runs idea → ship: `/grill-with-docs` → `/to-spec` → decomposition → `/implement` →
`/code-review`. Decomposition is a fresh `git-loopy plan <spec>` when the repository has
`docs/agents/issue-tracker.md`, `.github/hooks/git-loopy-chain.json`, and `git-loopy` on `PATH`;
elsewhere it remains `/to-tickets` in the current conversation. The Planner reads the published
spec, not the preceding conversation. Everything else is either an on-ramp onto that flow or a standalone you reach for on
its own. [**Skill connections**](docs/skill-connections.md) maps the whole set — which skills route
to which, which nest inside another's session, and the sequence diagrams for each workflow.

## Skills

Skills marked `automatic` are model-invoked — the agent reaches for them on its own when the
situation matches. The rest you invoke by name.

<!-- skills:start -->

| Skill | Invoke | What it does |
| --- | --- | --- |
| ask | `/ask` | Ask which skill or flow fits your situation. |
| [chief-of-staff](docs/chief-of-staff.md) | `/chief-of-staff` | Pursue a long-running goal in a single session by co-ordinating subagents. |
| [code-review](docs/code-review.md) | automatic | Review the changes since a fixed point (commit, branch, tag, or merge-base) along two axes: Standards (does the code follow this repo's documented coding standards?) and Spec (does the code match what the originating issue/spec asked for?). |
| [codebase-audit](docs/codebase-audit.md) | automatic | Deep audit before GitHub push: removes junk files, dead code, security holes, and optimization issues. |
| [codebase-design](docs/codebase-design.md) | automatic | Shared vocabulary for designing deep modules. |
| [create-readme](docs/create-readme.md) | automatic | Create a README.md file for the project |
| [design-control-loop](docs/design-control-loop.md) | automatic | interview the user to design an agentic control loop (sensor, controller, actuator under disturbances) tailored to their codebase, then build it as locally-runnable components plus a scheduled GitHub Copilot CLI workflow |
| [diagnosing-bugs](docs/diagnosing-bugs.md) | automatic | Diagnosis loop for hard bugs and performance regressions. |
| [domain-modeling](docs/domain-modeling.md) | automatic | Build and sharpen a project's domain model. |
| git-workflow-and-versioning | automatic | Structures git workflow practices. |
| [grill-me](docs/grill-me.md) | `/grill-me` | A relentless interview to sharpen a plan or design. |
| [grill-with-docs](docs/grill-with-docs.md) | `/grill-with-docs` | A relentless interview to sharpen a plan or design, which also creates docs (ADR's and glossary) as we go. |
| [grilling](docs/grilling.md) | automatic | Grill the user relentlessly about a plan, decision, or idea. |
| [handoff](docs/handoff.md) | `/handoff` | Compact the current conversation into a handoff document for another agent to pick up. |
| [implement](docs/implement.md) | automatic | Implement a piece of work based on a spec or set of tickets. |
| [implement-spec](docs/implement-spec.md) | `/implement-spec` | Implement the result of /to-spec and /to-tickets in code. |
| [improve-codebase-architecture](docs/improve-codebase-architecture.md) | `/improve-codebase-architecture` | Scan a codebase for deepening opportunities, present them as a visual HTML report, then grill through whichever one you pick. |
| jev-ultrafast | automatic | Run fast goal-driven browser automation with Jev Ultrafast for navigating, searching, and interacting with visible web pages. |
| [loop-me](docs/loop-me.md) | `/loop-me` | Grill me about specs for the workflows I want to build, within this workspace. |
| mermaid-diagrams | automatic | Comprehensive guide for creating software diagrams using Mermaid syntax. |
| microsoft-code-reference | automatic | Look up Microsoft API references, find working code samples, and verify SDK code is correct. |
| microsoft-docs | automatic | Understand Microsoft technologies by querying official documentation. |
| microsoft-foundry | automatic | Deploy, evaluate, and manage Foundry agents end-to-end: Docker build, ACR push, hosted/prompt agent create, container start, batch eval, continuous eval, prompt optimizer workflows, agent.yaml, dataset curation from traces. |
| [model-scorecard](docs/model-scorecard.md) | `/model-scorecard` | Score Copilot models 1–100 for every SDLC task type, Copilot built-in subagent and git-loopy task type from the live Artificial Analysis leaderboard, and rewrite the scorecard reference. |
| [narrow-react-prop-types](docs/narrow-react-prop-types.md) | automatic | narrow React component prop types to match live code paths |
| [next](docs/next.md) | `/next` | Route the engineering workflow or choose a skill for the current situation. |
| playwright-cli | automatic | Automates browser interactions for web testing, form filling, screenshots, and data extraction. |
| [pr](docs/pr.md) | automatic | Use when writing a PR body. |
| [prototype](docs/prototype.md) | automatic | Build a throwaway prototype to answer a design question. |
| [push](docs/push.md) | automatic | Publish current work by staging intended changes, committing, pushing, and opening a pull request when needed. |
| [release](docs/release.md) | `/release` | Release completed work at the next patch version, or the version you specify. |
| release-assessment | `/release-assessment` | Read an advisory release assessment in Copilot App and ask follow-up questions about its review packet. |
| [research](docs/research.md) | automatic | Investigate a question against high-trust primary sources and capture the findings as a Markdown file in the repo. |
| [retro](docs/retro.md) | `/retro` | Conduct a retrospective on a coding session. |
| [set-task-models](docs/set-task-models.md) | `/set-task-models` | Set the model, effort, and context of every Copilot built-in subagent and git-loopy task type from fresh model research, and enforce them. |
| [setup-git-loopy-skills](docs/setup-git-loopy-skills.md) | `/setup-git-loopy-skills` | Configure this repo for the engineering skills: set up its issue tracker, triage label vocabulary, and domain doc layout. |
| [show-me](docs/show-me.md) | automatic | Help the user understand the current topic visually with concise diagrams, code-shape sketches, and focused HTML artifacts. |
| [sync-branches](docs/sync-branches.md) | `/sync-branches` | Two-way sync every local branch with its GitHub upstream: fast-forward, push, rebase clean divergence, and prune merged branches. |
| [sync-model-roster](docs/sync-model-roster.md) | `/sync-model-roster` | Reconcile git-loopy's pinned model roster and one config.toml scope with authenticated harness evidence. |
| [tdd](docs/tdd.md) | automatic | Test-driven development. |
| [teach](docs/teach.md) | `/teach` | Teach the user a new skill or concept, within this workspace. |
| [to-handoff](docs/to-handoff.md) | `/to-handoff` | Compact the current conversation into a handoff document for another agent to pick up. |
| [to-questionnaire](docs/to-questionnaire.md) | `/to-questionnaire` | Turn a decision you can't fully answer into a questionnaire for someone else to fill in. |
| [to-spec](docs/to-spec.md) | automatic | Turn the current conversation into a spec and publish it to the project issue tracker: no interview, just synthesis of what you've already discussed. |
| [to-tickets](docs/to-tickets.md) | `/to-tickets` | Break a plan, spec, or the current conversation into a set of tracer-bullet tickets, each declaring its blocking edges, published to the configured tracker (edges as text in one file per ticket locally, or native blocking links on a real tracker). |
| [triage](docs/triage.md) | `/triage` | Move issues and external PRs through a state machine of triage roles, categorise, verify, grill if needed, and write agent-ready briefs. |
| [wait-what](docs/wait-what.md) | automatic | Stop. |
| [wayfinder](docs/wayfinder.md) | `/wayfinder` | Plan a huge chunk of work (more than one agent session can hold) as a shared map of decision tickets on your issue tracker, and resolve them one at a time until the way to the destination is clear. |
| [wizard](docs/wizard.md) | automatic | Generate an interactive bash wizard that walks a human through steps only they can perform. |
| [writing-for-agents](docs/writing-for-agents.md) | automatic | Writing documents for agents. |

<!-- skills:end -->

## Repo layout

```
skills/<name>/SKILL.md    the skill itself — this is what `npx skills add` installs
skills/<name>/agents/     per-agent interface and policy overrides
profiles/                 role profiles (bugfix, chore, docs, implementation, planning, review, test)
docs/<name>.md            the long-form write-up: what it does, when to reach for it, where it fits
docs/adr/                 architecture decision records for the chain and the next loop
docs/agents/              repo config the skills read: issue tracker, triage labels, domain docs
GLOSSARY.md               the project's vocabulary (single context)
scripts/                  maintainer tooling and test suites (see Development)
.github/agents/           one generated custom agent per skill, plus the `*-agent` chain carriers
.github/hooks/            the chain hooks: git-loopy-chain.json/.sh, the agent-stop hook, the hook log
.github/skills/           repo-local skills; `upstream-sync` drives the upstream-sync loop
.github/agent-prompts/    prompts for the loop's agent actuator
.github/agent-memory/     durable memory the upstream-sync agent distils between runs
.github/upstream-sync.json  scope gate and settings for the upstream-sync loop
.github/workflows/        CI: skill validation and the upstream-sync workflows
```

## Development

The offline checks use Git, Ruby with its bundled Psych YAML parser, Python 3 and Node.js.
They do not install packages.

```bash
ruby scripts/lint-skills.rb   # lint skills without running the script suites
scripts/validate-skills.sh    # lint skills, check docs links, then run the script suites
node scripts/build-readme.mjs # regenerate the skill index above
scripts/list-skills.sh        # list every SKILL.md path
scripts/link-skills.sh        # symlink all skills into ~/.copilot/skills for local testing
```

Skill lint reads tracked and non-ignored untracked skills under `skills/`, including nested skills.
It checks Agent Skills metadata, this repo's Copilot fields, and explicit local Markdown links and
images in `SKILL.md`. Link targets must be present in the skill after resolving symlinks. Document
intentional repo-only links by source and target in
[`scripts/skill-link-exceptions.json`](scripts/skill-link-exceptions.json); the target must still
exist in the repo. Code examples and remote URLs are not checked. A static pass does not prove a
skill will install, be selected, or run correctly on a host.

Findings identify the file, line, profile, and rule. Body length is advisory. The linter exits `0`
for a clean run or warnings only, `1` for rule violations, and `2` if it cannot complete.

`scripts/validate-skills.sh` also runs the script test suites, fail-fast per suite:
`test-lint-skills.py`, `test-chain.sh`, `test-chain-entry.py`, `test-link-skills.sh`, `test-chain-hook.sh`,
`test-hook-log.sh`, `test-review-clean-record.sh`, `test-handoff.sh`, `test-next-runtime.py`,
`test-plan-handoff.py`, `test-set-task-models.py`, `test-model-scorecard.py`,
`test-profile-roles.py`, `test-next-sessions.py`, `test-upstream-sync.py` and
`test-load-guidance.py`, alongside the validators `validate-chain-hook.py` and
`validate-profile-roles.py`. Run a single suite directly, for example
`python3 scripts/test-upstream-sync.py`.

Other entry points under `scripts/`: `generate-shell-env.sh` (see Shell wrappers),
`agent-iteration.py` (the shared `/iterate` helper for agent-opened PRs),
`review-clean-record.py` (creates and matches the review-clean evidence record), and
`upstream-sync.py` (the upstream-sync loop). Test inputs live in `scripts/fixtures/`.

### Upstream-sync loop

A scheduled loop keeps this repo synced with mattpocock/skills releases. Its design and steering are in
[docs/upstream-sync-loop.md](docs/upstream-sync-loop.md). Run it locally, read-only until `apply`:

```bash
python3 scripts/upstream-sync.py sense --out /tmp/sensor.json   # measure
python3 scripts/upstream-sync.py control /tmp/sensor.json       # decide
python3 scripts/upstream-sync.py shepherd --dry-run             # both, plus what apply would do
```

`scripts/link-skills.sh` is a maintainer convenience for working on skills in place — it symlinks
this repo's skills into `~/.copilot/skills` and `~/.config/git-loopy/skills`, and its custom agent
profiles into `~/.copilot/agents`, so a `git pull` is enough to pick up changes. It replaces
same-name real agent files and prunes links to retired profiles from this checkout, leaving
unrelated files and links alone. Run it from the primary checkout, not a temporary worktree.
It is not a supported installer; use `npx skills add` for skills.

## Shell wrappers

Some skills are worth a shell function so they can be launched straight from a prompt with model,
effort and context pinned. `scripts/generate-shell-env.sh` writes `git-loopy.env` at the repo
root — a sourceable file that exports the pinned defaults and defines one function per wrapper.
It touches nothing outside this repository: no rc files, no `$HOME`. The generated file is
git-ignored, so it belongs to a working copy rather than to the repo.

```bash
scripts/generate-shell-env.sh          # write ./git-loopy.env
scripts/generate-shell-env.sh --print  # write to stdout instead
source git-loopy.env                   # load the wrappers into the current shell
```

Then, for the rest of that shell session:

```bash
wayfinder                       # open a session on the /wayfinder skill
wayfinder <loose idea>          # chart a new map
wayfinder <map> [ticket]        # work through an existing map
to-spec                         # synthesize the conversation into a spec
```

The `to-tickets` persona and shell wrapper are retired. In a configured repository,
run `git-loopy plan <spec>` for a fresh interactive Planner session. The `/to-tickets`
Skill remains available as its procedure and as the fallback elsewhere.

The wrappers call `co` when it is defined and fall back to the `copilot` binary otherwise, so the
file loads in both zsh and bash. `GIT_LOOPY_MODEL`, `GIT_LOOPY_EFFORT` and `GIT_LOOPY_CONTEXT` are
exported with the pinned defaults (`gpt-6.1-sol`, `xhigh`, `long_context`) and can be overridden
before sourcing or per invocation; `GIT_LOOPY_CLI` overrides which CLI is launched.

## Provenance

**Upstream inspiration — [mattpocock/skills](https://github.com/mattpocock/skills).** The
engineering set here (the idea → ship flow, the grill/spec/tickets/implement/review chain, and the
deep-module and domain vocabulary that runs underneath it) is primarily inspired by that repo, which
is MIT licensed. Skills have been renamed, rewritten, and extended for this toolchain — most
visibly, its `/ask` router is replaced by the state-reading [`next`](docs/next.md), and its
`/setup-agent-skills` by [`setup-git-loopy-skills`](docs/setup-git-loopy-skills.md). Anything Azure,
Microsoft, or Copilot-CLI specific originates here rather than upstream.

**Downstream consumer — [git-loopy](https://github.com/bradcstevens/git-loopy).** This repo is the
source of record for the skills; git-loopy — the Ralph AFK coding loop starter kit for the GitHub
Copilot CLI — sources them in and drives them from its autonomous implementation runners. Changes
land here first and flow to git-loopy from there.

Skills that finish a piece of work leave a durable note behind — an evidence comment on the
issue or ticket they acted on, naming what changed and what comes next — so the following
session reads a record of what happened rather than reconstructing one. Each also names the
skill that naturally succeeds it, which is how one session routes into the next. That habit
needs no git-loopy distribution installed: every skill stands on its own.

## License

[MIT](LICENSE). Portions are derived from
[mattpocock/skills](https://github.com/mattpocock/skills), also MIT licensed; its copyright notice
is retained in [LICENSE](LICENSE).
