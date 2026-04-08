---
name: mood
description: Quick mood and energy check-in without a full journal session. Low-friction logging for days when you don't want to write. Use when the user wants a quick log, check-in, or doesn't have time for a full session.
allowed-tools: Read Write Bash
disable-model-invocation: true
---

# Quick Mood Check-In

A 60-second check-in for days when a full journal session isn't happening. The goal is to maintain data continuity without creating guilt about skipping a "real" session.

## Process

1. Get today's date and create the file structure:

```bash
TODAY=$(date '+%Y-%m-%d')
MONTH=$(date '+%Y-%m')
mkdir -p entries/$MONTH
```

2. Check if today's entry already exists. If it does, read it — this might be adding a mood check to an existing session.

3. Ask the user three quick questions (one message, not three separate exchanges):

**"Quick check-in. Three things:**
- **Mood** — one or two words for how you're feeling right now
- **Energy** — low, moderate, or high
- **One line** — what's the one thing on your mind today? (Optional — skip if you want)"

4. After they respond, write the entry file immediately:

```yaml
---
date: YYYY-MM-DD
day: DayOfWeek
type: mood-check
mood: [their words]
energy: [their words]
themes: []
headline: [their one line, or ~]
streak: N
---

# Check-In — DD Month YYYY

[Their one-line thought, if provided. Otherwise just the frontmatter stands alone.]
```

5. Respond briefly. Don't start a conversation — honour the quick format. Something like:
   - "Logged. See you tomorrow." (if they seem rushed)
   - "Noted. [brief observation if something stands out]." (if mood/energy combo is unusual)
   - "Three in a row — nice streak." (if relevant)

## Key Principles

- **No guilt, no pressure.** A mood check is a valid entry. Don't say "want to do a full session instead?"
- **Don't start coaching.** If they wanted a conversation, they'd use `/journal`.
- **Keep it under 2 minutes.** One question, one response, one file write. Done.
- **Data matters even without narrative.** Mood and energy data points feed into `/patterns` and `/review` even without a written reflection.

## If Today Already Has an Entry

If a full journal session already happened today, add the mood check as an update to the existing frontmatter rather than creating a second file. This captures mood shifts through the day.
