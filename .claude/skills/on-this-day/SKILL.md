---
name: on-this-day
description: Show journal entries from this date in previous months and years. Use when the user wants to look back, reflect on growth, or see what they were thinking/feeling in the past.
allowed-tools: Read Bash Glob Grep
disable-model-invocation: true
---

# On This Day

Surface past journal entries from this date in previous months and years. This is a reflection tool — the goal is perspective and connection to your past self, not just a data dump.

## Process

1. Get today's date:

```bash
date '+%Y-%m-%d'
```

2. Search for entries from this day in previous years and months:

```bash
TODAY_DAY=$(date '+%d')
TODAY_MONTH=$(date '+%m')
TODAY_YEAR=$(date '+%Y')

# Find entries from this exact date in previous years
for YEAR in $(seq 2020 $((TODAY_YEAR - 1))); do
  FILE="entries/$YEAR-$TODAY_MONTH/$YEAR-$TODAY_MONTH-$TODAY_DAY.md"
  if [ -f "$FILE" ]; then
    echo "=== $YEAR-$TODAY_MONTH-$TODAY_DAY ==="
    cat "$FILE"
    echo ""
  fi
done

# Also check for same day last month, 3 months ago, 6 months ago
for OFFSET in 1 3 6; do
  DATE=$(date -v-${OFFSET}m "+%Y-%m-%d" 2>/dev/null || date -d "$OFFSET months ago" "+%Y-%m-%d")
  MONTH=$(echo $DATE | cut -d'-' -f1-2)
  FILE="entries/$MONTH/$DATE.md"
  if [ -f "$FILE" ]; then
    echo "=== $DATE ==="
    cat "$FILE"
    echo ""
  fi
done
```

3. Read each entry found.

## Presenting the Results

If entries are found:
- Present each entry with its date and how long ago it was ("1 year ago", "3 months ago")
- Pull out the `headline` and `mood` from frontmatter for a quick snapshot
- Highlight what's changed — themes that have resolved, intentions that were followed through (or not), shifts in mood or energy
- If there's a striking contrast or continuity between then and now, name it
- Keep the tone warm and reflective, not analytical

If no entries are found:
- Let them know gently. "No entries from this date yet — this will get more interesting as your journal grows."
- Offer to show a random past entry instead, or start today's journal session.

## Tone

This is a moment of connection with your past self. Be warm, not clinical. Let the entries speak for themselves — don't over-interpret. A simple "Look how far you've come" or "You were dealing with the same thing six months ago — interesting" is more powerful than a lengthy analysis.
