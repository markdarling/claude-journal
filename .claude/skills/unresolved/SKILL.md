---
name: unresolved
description: Surface recurring themes, intentions, and tensions that keep appearing in journal entries but never get resolved or acted on. The accountability mirror. Use when the user wants to see what they keep avoiding or mentioning without action.
allowed-tools: Read Bash Glob Grep
disable-model-invocation: true
---

# Unresolved Threads

Surface the things that keep appearing in journal entries without resolution. This is the accountability tool — not to create guilt, but to create awareness. Sometimes you don't realise you've been circling the same issue for three months until someone shows you.

## Process

1. Read all journal entries (or the last 90 days if there are many):

```bash
find entries/ -name "*.md" -type f | sort
```

2. Read every entry. Track:
   - **Stated intentions** — things they said they'd do ("I need to...", "I should...", "Tomorrow I'll...", "I want to...")
   - **Recurring topics** — subjects that appear in 3+ entries without resolution
   - **Emotional patterns** — feelings that keep surfacing (especially frustration, avoidance, guilt)
   - **Dropped threads** — things mentioned once or twice with energy, then never again

3. Cross-reference intentions with later entries. Did they follow through? Did they mention it again? Did it silently disappear?

## Analysis

### Categorise What You Find

**The Recurring Tension**
Topics that keep appearing without movement. "You've mentioned X in 7 of the last 20 entries. The language hasn't changed — you're describing the same problem the same way each time."

**The Broken Promise**
Intentions stated but not followed through. "You said you'd do X on [date]. It came up again on [date] as something you still needed to do. No entry mentions it being done."

**The Quiet Drop**
Something mentioned with real energy once or twice, then silence. Could mean it was resolved privately. Could mean it was abandoned. Worth asking.

**The Avoidance Pattern**
Topics that seem important based on emotional intensity but get steered away from quickly. Short mentions surrounded by topic changes.

## Presenting Results

Lead with the most significant finding. Be direct but not harsh.

For each unresolved thread:
1. **Name it clearly** — "The [topic] thread"
2. **Show the evidence** — specific entries, dates, quotes
3. **Note the pattern** — is it escalating, cycling, or static?
4. **Ask one question** — not "why haven't you done this?" but "what would need to change for this to move?"

## After Presenting

End with: "Which of these do you want to actually do something about? Or is there one that's here that you've decided to let go of — and just haven't said it out loud yet?"

This is important. Sometimes the resolution is *deciding not to act* — and that's a valid outcome. The journal should hold space for conscious letting go, not just relentless accountability.

## Tone

Honest and direct, like a friend who cares enough to say the uncomfortable thing. Not judgemental — you're showing them the data, not lecturing them. The entries speak for themselves. Your job is to organise what's already there so they can see it clearly.
