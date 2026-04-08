---
name: review
description: Generate an auto-synthesised review of a time period — week, month, or quarter. Summarises themes, mood, energy, wins, tensions, and growth. Use when the user wants a review or summary of a period.
argument-hint: [period] e.g. "week", "month", "quarter", "march", "q1"
allowed-tools: Read Write Bash Glob Grep
disable-model-invocation: true
---

# Period Review

Auto-generate a review of a time period by synthesising journal entries. The review is a starting point for reflection — drafted by AI, owned by the user.

## Process

1. Determine the period from `$ARGUMENTS`. Default to the current week if not specified.
   - "week" → last 7 days
   - "month" → current calendar month (or named month)
   - "quarter" → current quarter (Q1 = Jan-Mar, etc.)
   - Specific dates like "march" or "q1" → that period

2. Find and read all entries in the period.

3. Also read `patterns.md` if it exists, for long-running context.

## Review Structure

Write the review to a file:
- Weekly → `entries/YYYY-MM/week-of-YYYY-MM-DD.md`
- Monthly → `entries/YYYY-MM/month-review.md`
- Quarterly → `entries/quarter-YYYY-QN.md`

### Frontmatter

```yaml
---
type: review
period: week|month|quarter
start: YYYY-MM-DD
end: YYYY-MM-DD
entries-count: N
---
```

### Content Structure

```markdown
# [Period] Review — [Date Range]

## The Story
A 3-5 sentence narrative arc of the period. Not a list of events — the *story*.
What was the emotional journey? Where did it start, where did it end?

## Themes
The 3-5 dominant themes, ranked by how much space they occupied.
Each with a one-line description and which entries they appeared in.

## Wins
Things that went well, progress made, intentions followed through.
Be specific — quote entries where possible.

## Tensions
Unresolved difficulties, recurring frustrations, things left open.
Not to create guilt — to create awareness.

## Mood & Energy
A summary of the emotional and physical landscape.
Trends, highs, lows, and what seemed to influence them.
Include data from frontmatter (mood, energy fields) if available.

## Patterns
Connections to longer-running themes from patterns.md.
Is this period consistent with recent months, or a departure?

## Looking Forward
Based on the period's themes and tensions, what questions or intentions
naturally emerge? Not prescriptive — suggestive.
```

## After Writing

1. Present a brief summary to the user — the story and the most striking finding
2. Let them know where the review file was saved
3. Ask if anything in the review surprised them or feels off — the review is a draft, not a verdict

## Tone

Narrative, not clinical. The review should feel like reading a letter from a perceptive friend who's been watching your month unfold. Ground everything in their actual words — quote entries, reference specific days. Avoid generic observations.
