# Claude Journal

A daily journaling practice powered by [Claude Code](https://claude.ai/code). Not a blank page. Not a form. A guided conversation that builds on your previous entries, finds patterns you can't see yourself, and helps you think more clearly over time.

Built on research from expressive writing, motivational interviewing, narrative therapy, ACT, and self-distancing psychology. The methodology is designed to produce genuine insight — not performative self-improvement.

## Why This Works

Most journaling apps give you a blank page or a list of prompts. Both fall short. A blank page invites rumination — circular, repetitive thinking that makes you feel worse. Generic prompts ("What are you grateful for?") become stale within a week and train you to perform positivity rather than process reality.

This journal is different. It's a conversation with an AI that has read your last seven entries, knows what you said you'd do, notices when your mood has shifted, and asks the kind of questions a good therapist or coach would ask — then gets out of the way.

### The Science Behind It

**Expressive writing produces measurable health benefits.** James Pennebaker's research (1986–present) demonstrated that writing about emotional experiences for 15–20 minutes across multiple sessions improves immune function, reduces stress hormones, and decreases anxiety. The mechanism isn't catharsis — it's *sense-making*. People who benefit most use causal language ("because," "I realise") rather than just venting. This journal actively guides you toward that kind of processing.

**Naming emotions precisely reduces their intensity.** UCLA neuroimaging research (Lieberman et al.) showed that putting a specific label on an emotion — "disappointed and somewhat ashamed" rather than just "bad" — reduces amygdala activation. The more granular the label, the stronger the regulatory effect. The journal pushes you beyond vague words toward precise emotional language.

**"What" questions beat "why" questions.** Organisational psychologist Tasha Eurich found that asking "why" during self-reflection triggers rationalisation — the brain invents plausible-sounding stories that feel true but often aren't. "What" questions keep reflection concrete and honest. *"What situations trigger that feeling?"* produces better insight than *"Why am I anxious?"* This journal never asks why.

**Self-distancing prevents rumination.** Research by Kross and Ayduk showed that reflecting from a first-person, immersed perspective often leads to destructive rumination — reliving pain without processing it. Techniques like third-person perspective, temporal distancing ("How will I see this in five years?"), and observer perspective create the psychological distance needed for productive reflection. The journal introduces these when you're stuck or spiralling.

**Reflection needs structure to avoid becoming harmful.** Unstructured self-reflection can increase depression and anxiety in people prone to rumination. Structured prompts — particularly those that guide toward meaning-making rather than emotional replay — produce significantly stronger therapeutic outcomes. But too much structure creates "performative journaling" where you write what you think you should rather than what's true. This journal balances both — light scaffolding with room to go wherever you need.

**Patterns compound over time.** A single journal entry is useful. Thirty entries with pattern recognition across them is transformational. The journal tracks themes, mood, energy, and recurring tensions across sessions, surfacing connections you'd never spot yourself — like noticing that every Monday you feel drained, or that a particular relationship comes up whenever you're avoiding something else.

### What Makes This Different

| Traditional journaling | Claude Journal |
|---|---|
| Blank page or static prompts | Adaptive conversation based on your recent entries |
| Write alone, review alone | Patterns surfaced for you across sessions |
| Same questions every day | Questioning style rotates (Socratic, narrative, solution-focused, values-based) |
| Easy to skip, hard to sustain | Streak tracking and contextual opening that meets you where you are |
| Entries exist in isolation | Each session builds on the last 7 days of context |
| No feedback loop | Coached toward cognitive processing, precise emotion labelling, and action |

## Installation

### Prerequisites

- [Claude Code](https://claude.ai/code) installed and authenticated
- Git

### Setup

```bash
# Clone the repo
git clone https://github.com/markdarling/claude-journal ~/journal

# Enter the directory
cd ~/journal

# Start Claude Code
claude
```

That's it. Type `/journal` to start your first session.

### Where Your Data Lives

Your journal entries are stored locally in the `entries/` folder. They are **gitignored** — they never leave your machine and are never pushed to the upstream repository. The only files tracked by git are the skill definition, project config, and this README.

```
~/journal/
├── .claude/
│   └── skills/
│       ├── journal/SKILL.md       # Daily journaling session
│       ├── mood/SKILL.md          # Quick mood check-in
│       ├── on-this-day/SKILL.md   # Past entry lookbacks
│       ├── patterns/SKILL.md      # Pattern analysis
│       ├── review/SKILL.md        # Period reviews
│       └── unresolved/SKILL.md    # Unresolved thread surfacing
├── CLAUDE.md                      # Project context (tracked by git)
├── entries/                       # YOUR DATA — local only, gitignored
│   └── 2026-04/
│       ├── 2026-04-07.md
│       └── 2026-04-08.md
├── patterns.md                    # Auto-generated themes (gitignored)
├── update.sh                      # Update script (tracked by git)
└── README.md
```

## Commands

| Command | Purpose | Time |
|---------|---------|------|
| `/journal` | Full guided journaling session | 10–20 min |
| `/mood` | Quick mood + energy check-in | 1 min |
| `/on-this-day` | Show entries from this date in previous months/years | — |
| `/patterns` | AI analysis of themes, mood trends, and behavioural patterns | — |
| `/review week` | Auto-generated weekly synthesis | — |
| `/review month` | Auto-generated monthly synthesis | — |
| `/unresolved` | Surface things you keep mentioning but never act on | — |

### `/journal` — Daily Session

The core experience. A guided conversation that builds on your recent entries.

```bash
cd ~/journal
claude
# type /journal
```

Claude reads your last 7 entries for context, creates today's file immediately (so nothing is lost if the session ends early), and opens with something specific — referencing yesterday's reflection, asking about an intention you set, or noting a pattern.

The conversation typically runs 4–6 exchanges. The journal adapts to your energy:

- **If you arrive with something burning** — it follows your lead and goes deep
- **If you arrive flat** — it meets the flatness without forcing energy
- **If you say "I have nothing"** — that's valid content, not a problem to solve

After every response you give, the entry file is updated live. If you close the terminal mid-session, everything captured so far is preserved.

### `/mood` — Quick Check-In

For days when a full session isn't happening. Three things: mood, energy, one line about what's on your mind. Under 2 minutes. No guilt, no pressure to do more.

Mood check-ins still feed into `/patterns` and `/review` — maintaining data continuity matters more than writing paragraphs every day.

### `/on-this-day` — Look Back

Shows journal entries from this date in previous months and years. Highlights what's changed, what's resolved, and what's still present. The single most loved feature across all journaling apps — and it gets more powerful the longer you journal.

### `/patterns` — Pattern Analysis

Deep analysis of your entries over a time period (default: last 30 days). Surfaces:

- **Emotional landscape** — mood trends, weekly cycles, emotional range
- **Recurring themes** — what keeps coming up, what's new, what's fading
- **The unspoken** — what's conspicuously absent from your entries
- **Intentions vs actions** — what you said you'd do vs what happened
- **Cognitive patterns** — are you processing or just venting?
- **Growth markers** — what's shifted, what problems have disappeared

Accepts a timeframe: `/patterns last month`, `/patterns all time`, `/patterns march`.

### `/review` — Period Review

Auto-generates a narrative synthesis of a week, month, or quarter. Not a list of events — the *story* of that period. Includes themes, wins, tensions, mood trends, and forward-looking questions.

Written to a file in your entries folder so it becomes part of the journal record. The review is a starting point — a draft you can reflect on, not a verdict.

Usage: `/review week`, `/review month`, `/review quarter`, `/review march`.

### `/unresolved` — The Accountability Mirror

Surfaces the things you keep mentioning but never resolve. Stated intentions that weren't followed through. Topics that appear in entry after entry without movement. Things mentioned once with energy then silently dropped.

Not to create guilt — to create awareness. Sometimes the right response is action. Sometimes it's consciously deciding to let something go. Both are valid.

## Entry Format

Each entry is a markdown file with YAML frontmatter:

```yaml
---
date: 2026-04-08
day: Tuesday
mood: restless but hopeful
energy: moderate
themes:
  - identity
  - momentum
  - letting go
headline: "Realised the restlessness isn't a problem — it's fuel"
streak: 12
---
```

The body contains your reflections (in your voice, not Claude's), key themes, patterns noticed across sessions, and any intentions you set. Quick mood check-ins have minimal body content but the same frontmatter structure — so all entries are queryable the same way.

### Pattern Tracking

Every 7 entries, a `patterns.md` file is updated with a synthesis of recurring themes, shifts, and observations across your entire journal history. This acts as long-term memory — so even as individual entries scroll into the past, the patterns they revealed are carried forward.

## Updating

When the skill is updated upstream (new questioning techniques, format improvements, bug fixes), you have two options:

### Option 1: Git pull (recommended)

```bash
cd ~/journal
git pull
```

Since your entries are gitignored, this updates the skill files cleanly with no conflicts. This is the simplest approach and also lets you see exactly what changed via the commit history.

### Option 2: Update script

```bash
cd ~/journal
./update.sh
```

This curls the latest `SKILL.md` and `CLAUDE.md` directly from GitHub. Useful if you've detached from the git remote or don't want to use git at all.

Both options leave your entries and patterns untouched.

## Customisation

Edit `.claude/skills/journal/SKILL.md` to change:

- **Tone and coaching style** — make it gentler, more direct, or match a specific voice
- **Questioning approaches** — add or remove techniques from the toolkit
- **Entry format** — change frontmatter fields, section structure, or what gets captured
- **Pattern frequency** — adjust how often `patterns.md` is synthesised
- **Session length** — change the target number of exchanges

Note: running `./update.sh` will overwrite your customisations. Fork the repo if you want to maintain your own version.

## Methodology

The journal draws from six evidence-based approaches, selected based on what you bring to each session:

- **Motivational Interviewing (OARS)** — reflective listening that shows you've been heard before asking the next question
- **Socratic Questioning** — probing assumptions and evidence when you're working through a belief or decision
- **Solution-Focused Brief Therapy** — finding exceptions and scaling progress when you're stuck or hopeless
- **Narrative Therapy** — externalising problems and re-authoring your story when identity is at play
- **ACT (Acceptance & Commitment Therapy)** — values clarification and committed action when you need direction
- **Self-Distancing (Kross & Ayduk)** — perspective shifts when emotions are high or you're caught in a loop

The approach rotates to prevent staleness. No two sessions feel the same.

## Philosophy

- Your entries capture **your voice**, not Claude's
- Patterns emerge from the data, not from assumptions
- Each session is a conversation, not an interrogation
- Honest reflection over performative productivity
- Difficulty is held, not fixed — not every problem needs a solution
- Resistance is respected, never bulldozed
- The goal is insight, not comfort

## License

MIT
