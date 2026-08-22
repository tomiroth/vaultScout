---
name: vault-daily-digest
description: Use when the user asks to summarize or review their daily, weekly, or monthly Obsidian notes. Creates a digest with action items and highlights.
---

## What I do

Read periodic notes and produce a structured digest:

- Retrieve daily, weekly, or monthly notes via `obsidian_get_note`
- Summarize key points, decisions, and action items
- Optionally create a digest entry in the vault as a JD-formatted note

## When to use me

- When the user asks to "summarize my day" or "review this week"
- When the user asks for a digest or recap of periodic notes
- When preparing for a weekly review or end-of-day wrap-up

## Workflow

1. Determine the period (daily, weekly, monthly) from the user's request
2. Use `obsidian_get_note` with the appropriate periodic target to retrieve the note(s)
3. For weekly/monthly digests, fetch all daily notes in the range:
   - Use `obsidian_list_notes` to enumerate notes under the daily notes folder
   - Filter by date range based on the requested period
4. Analyze the content and extract:
   - **Highlights**: key events, accomplishments, or decisions
   - **Action items**: todos, follow-ups, or open questions
   - **Themes**: recurring topics or patterns across multiple notes
5. Present the digest in the response
6. Ask the user if they'd like a digest note created in the vault
7. If yes, use the `vault-note-creator` skill conventions:
   - Assign a JD ID in the user's chosen category
   - Name it `NN.NN Digest YYYY-MM-DD` (or range: `NN.NN Digest 2026-W34`)
   - Include JDex metadata and frontmatter per the note-creator skill

## Digest format

```markdown
## Highlights
- <bullet points>

## Action Items
- [ ] <actionable items>

## Themes
- <recurring topics, if applicable>
```

## Rules

- Keep summaries concise — highlight what matters, don't reproduce full notes
- Distinguish between completed and open action items
- If a periodic note doesn't exist, inform the user rather than creating an empty one
- When creating a digest note, always follow JD ID assignment rules (search first, never re-use)
