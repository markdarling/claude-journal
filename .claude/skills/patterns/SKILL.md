---
name: patterns
description: Analyse journal entries to surface themes, recurring tensions, mood trends, and behavioural patterns. Use when the user wants to understand what their journal data reveals about them.
argument-hint: [timeframe] e.g. "last month", "all time", "march"
allowed-tools: Read Bash Glob Grep
disable-model-invocation: true
---

# Pattern Analysis

Deep analysis of journal entries to surface what the user can't see themselves. This is the most valuable feature of a journal — the compound insight that emerges from consistent reflection over time.

## Process

1. Determine the timeframe. If `$ARGUMENTS` is provided, scope to that period. Default to the last 30 days.

2. Find all entries in the timeframe:

```bash
# List all entry files, sorted by date
find entries/ -name "*.md" -type f | sort
```

3. Read every entry in the timeframe. Pay attention to:
   - **Frontmatter**: mood, energy, themes, headlines across entries
   - **Body content**: what they wrote about, recurring topics, emotional tone

## Analysis Dimensions

Work through each of these. Only include dimensions where you find something genuinely interesting — don't pad with obvious observations.

### Emotional Landscape
- What moods appear most frequently? Least?
- Is there a trend? (Improving, declining, cycling, stable)
- Are there specific days of the week that skew positive or negative?
- What's the emotional range — is it narrow (always "fine") or wide?

### Recurring Themes
- What topics keep coming up? Rank by frequency.
- Which themes are new this period vs persistent across months?
- Are any themes growing in frequency? Fading?

### The Unspoken
- What's conspicuously absent? (If they talk about work daily but never mention relationships — that's data)
- Are there topics that get mentioned once then dropped, suggesting avoidance?
- Do they tend to intellectualise rather than feel? (Lots of analysis, few emotion words)

### Intentions vs Actions
- What did they say they'd do? Did they?
- Are there patterns in what gets followed through vs what gets dropped?
- Are their stated priorities reflected in what they actually journal about?

### Energy and Mood Correlations
- Do mood and energy track together or diverge?
- Are there patterns around specific activities, people, or events?
- Weekly patterns? (Monday dread, Friday relief, Sunday anxiety)

### Cognitive Patterns
- Do they use a lot of causal language ("because", "I realise") — suggesting active processing?
- Or is it mostly descriptive/emotional — suggesting venting without processing?
- Are there cognitive distortions recurring? (All-or-nothing thinking, catastrophising, mind-reading)

### Growth Markers
- What has shifted since the start of the timeframe?
- Are there entries that mark a turning point?
- What problems from the start of the period are no longer mentioned?

## Output

Present findings conversationally, not as a report. Lead with the most striking insight. Use specific quotes from entries to ground observations.

Structure:
1. **The headline** — the single most important pattern or insight (1-2 sentences)
2. **What the data shows** — 3-5 key findings, each grounded in specific entries
3. **What's missing** — things conspicuously absent or avoided
4. **The question** — end with one question that the patterns raise but don't answer

## After Presenting

Update `patterns.md` in the project root with the findings. Append to it — don't overwrite. Include the date of the analysis and the timeframe covered. This file serves as long-term memory so insights aren't lost.

## Tone

Direct and honest. This is where the journal earns its keep. If the patterns suggest they're avoiding something, say so. If there's genuine growth, name it. Don't hedge with "it seems like maybe possibly..." — commit to what the data shows.
