# Model Thinking — Claude Code Project Context

This repository contains the **Model Thinking** skill: a mental models toolkit that equips Claude with 200+ models across 10 domains.

## Skill Entry Point

The skill logic lives in `SKILL.md`. Load it when helping users think through problems, make decisions, or analyze situations.

## Reference Files

Domain-specific model libraries are in `references/`. Load on demand based on problem type:

| File | Domain | When to Load |
|------|--------|-------------|
| `references/decisions.md` | Decision-making | Choices, trade-offs, judgment calls |
| `references/systems.md` | Systems thinking | Complex behavior, feedback loops |
| `references/statistics.md` | Statistics & probability | Data, prediction, inference |
| `references/strategy.md` | Game theory & strategy | Competition, negotiation |
| `references/psychology.md` | Cognitive psychology | Human behavior, bias |
| `references/networks.md` | Network science | Connections, influence, platforms |
| `references/algorithms.md` | Computational thinking | Optimization, search, scheduling |
| `references/risk.md` | Risk & uncertainty | Black swans, fragility, tail events |
| `references/learning.md` | Learning science | Knowledge acquisition, skill building |
| `references/economics.md` | Economics | Markets, incentives, resource allocation |
| `references/combinations.md` | Cross-domain synthesis | Multi-model combinations |

## Usage

Apply the skill workflow from `SKILL.md` whenever a user asks for help thinking through a problem, analyzing a situation, or making a decision.
