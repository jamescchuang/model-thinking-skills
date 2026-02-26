# Model Thinking Skills

A mental models toolkit that equips Claude with **253 thinking frameworks** across 10 knowledge domains. Compatible with **Claude Code (CLI & Web)** and **Claude.ai (Web & App)**.

> **Original source**: Forked from [kcchien/model-thinking](https://github.com/kcchien/model-thinking). This repository extends the original with Claude.ai web/app compatibility, a SessionStart hook for Claude Code on the web, and project-level instructions.

---

## Features

- **253 mental models** organized into 10 domains — decisions, systems, statistics, strategy, psychology, networks, algorithms, risk, learning, and economics
- **Three auto-selected response modes** — Guided (diagnostic questions for ambiguous problems), Direct (structured multi-model analysis), and Teaching (learn a specific model with examples)
- **Cross-domain synthesis** — applies 2-3 models from different domains to triangulate on a single problem; agreement means confidence, disagreement means hidden complexity
- **Progressive disclosure** — only loads the reference files relevant to the current problem, keeping the context window clean
- **Multi-platform support** — works in Claude Code CLI, Claude Code on the web, and Claude.ai Projects (web/mobile app)

---

## Installation

### Option 1: Claude Code (CLI or Web)

```bash
npx skills add kcchien/model-thinking
```

The skill activates automatically when you ask Claude to analyze problems, make decisions, or learn about mental models.

### Option 2: Claude.ai Projects (Web / Mobile App)

1. Create a new **Project** at [claude.ai](https://claude.ai) → "Projects" → "New Project"
2. Upload all `.md` files from the [`references/`](references/) folder to the project
3. Copy the instructions block from [`claude-project-instructions.md`](claude-project-instructions.md) and paste it into the project's **Custom Instructions** field
4. Start chatting — describe your problem and Claude will apply the mental models workflow

---

## Usage

Talk to Claude naturally. No special syntax needed.

| You say | What happens |
|---------|-------------|
| *"Company A offers $150K but requires relocation; B offers $120K remote. How to decide?"* | Cross-analyzes with Reversibility, Opportunity Cost, and 10/10/10 Rule |
| *"Our support tickets double every quarter — hiring more agents isn't helping"* | Diagnoses with system archetypes (Shifting the Burden + Limits to Growth) |
| *"Should we be first to enter the Vietnam semiconductor water market?"* | Triangulates First Mover Advantage, Network Effects, and Fat Tail Risk |
| *"Teach me second-order thinking using product pricing"* | Teaching mode: concept → worked example → common pitfalls → practice prompt |
| *"Run a Pre-Mortem on our Q3 product launch"* | Applies Pre-Mortem: "It failed — why?" risk inventory |
| *"Team has 5 opinions on tech stack — how to converge?"* | Guided mode: clarifies reversibility, then applies Weighted Decision Matrix + Six Thinking Hats |

Bilingual triggers are supported (English and Chinese).

### Response Modes

| Mode | When it activates | What you get |
|------|-------------------|-------------|
| **Guided** | Problem is ambiguous or complex | 2-3 diagnostic questions → model recommendations → structured analysis |
| **Direct** | Problem is clear or a specific model is requested | Immediate 2-3 model application with cross-validation |
| **Teaching** | You want to learn a model | One-liner → concrete example → common pitfall → practice prompt |

You don't need to know which model applies — describe the problem and Claude selects automatically.

---

## Ten Knowledge Domains

Each domain is a separate reference file, loaded on demand.

| Domain | Models | Topics |
|--------|--------|--------|
| **Decisions** | 25 | Inversion, Second-Order Thinking, Pre-Mortem, Six Thinking Hats, WRAP Framework |
| **Systems** | 24 | Stocks & Flows, Feedback Loops, Leverage Points, Limits to Growth, Path Dependence |
| **Statistics** | 25 | Bayes' Theorem, Base Rates, Regression to Mean, Survivorship Bias, Simpson's Paradox |
| **Strategy** | 26 | Nash Equilibrium, Prisoner's Dilemma, BATNA, Moats, Blue Ocean Strategy |
| **Psychology** | 27 | Confirmation Bias, Loss Aversion, Dunning-Kruger, Social Proof, Framing Effects |
| **Networks** | 25 | Network Effects, Metcalfe's Law, Weak Ties, Tipping Points, Two-Sided Markets |
| **Algorithms** | 25 | Explore/Exploit, Optimal Stopping, Simulated Annealing, Greedy, Caching |
| **Risk** | 25 | Fat Tails, Antifragile, Margin of Safety, Barbell Strategy, Black Swans |
| **Learning** | 25 | Spaced Repetition, Deliberate Practice, Feynman Technique, Chunking, Zone of Proximal Development |
| **Economics** | 26 | Opportunity Cost, Supply & Demand, Comparative Advantage, Incentives, Tragedy of the Commons |

A dedicated [`combinations.md`](references/combinations.md) reference covers cross-domain pairing strategies with 5 detailed scenario walkthroughs.

---

## How It Works

Progressive disclosure architecture — Claude loads only what it needs:

| Stage | What loads | Context cost |
|-------|-----------|-------------|
| Standby | Skill name + trigger description | ~100 words |
| Activation | `SKILL.md` core workflow | ~800 words |
| Analysis | 1-2 domain reference files | ~3,000 words each |
| Synthesis | `combinations.md` (on demand) | ~2,000 words |

---

## Repository Structure

```
model-thinking-skills/
├── SKILL.md                           # Skill entry point (workflow + templates + routing)
├── claude-project-instructions.md     # Standalone instructions for Claude.ai Projects
├── references/
│   ├── decisions.md                   # Decision models (25)
│   ├── systems.md                     # Systems models (24)
│   ├── statistics.md                  # Statistics models (25)
│   ├── strategy.md                    # Strategy models (26)
│   ├── psychology.md                  # Psychology models (27)
│   ├── networks.md                    # Network models (25)
│   ├── algorithms.md                  # Algorithm models (25)
│   ├── risk.md                        # Risk models (25)
│   ├── learning.md                    # Learning models (25)
│   ├── economics.md                   # Economics models (26)
│   └── combinations.md               # Cross-domain combination strategies (5 scenarios)
└── .claude/
    ├── CLAUDE.md                      # Project-level instructions for Claude Code
    ├── settings.json                  # SessionStart hook registration
    └── hooks/
        └── session-start.sh           # Validates skill files on Claude Code web sessions
```

---

## Compatible Platforms

| Platform | Setup |
|----------|-------|
| Claude Code CLI | `npx skills add kcchien/model-thinking` |
| Claude Code Web | Same as CLI; includes a SessionStart hook that verifies reference files |
| Claude.ai Projects (Web / App) | Upload reference files + paste [`claude-project-instructions.md`](claude-project-instructions.md) |
| Other agents | Any agent that can read `SKILL.md` as instructions |

---

## Requirements

- A Claude-powered AI assistant (Claude Code or Claude.ai)
- **Zero additional dependencies** — no Python, no API keys, no packages

## License

[MIT](LICENSE)

## Credits

Original skill created by [kcchien/model-thinking](https://github.com/kcchien/model-thinking).
