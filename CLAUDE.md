# Claude Journal

A daily journaling practice powered by Claude Code. Each session builds on previous entries to find patterns and support reflection.

## How It Works
- Run `/journal` to start a daily session
- Claude reads your recent entries for context
- You have a guided conversation (4-6 exchanges)
- The session is saved as a dated markdown file in `entries/`

## Structure
- `entries/YYYY-MM/YYYY-MM-DD.md` — Individual journal entries
- `patterns.md` — Long-running themes and observations (auto-generated)
- `.claude/skills/journal/SKILL.md` — The journaling skill definition

## Principles
- Entries capture your voice, not Claude's
- Patterns emerge from the data, not from assumptions
- Each session is a conversation, not a form to fill out
- Previous context informs but doesn't constrain
