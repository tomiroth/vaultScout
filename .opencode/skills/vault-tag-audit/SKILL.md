---
name: vault-tag-audit
description: Use when the user asks to review, clean up, or organize tags in the Obsidian vault. Finds duplicates, orphans, and inconsistent hierarchy.
---

## What I do

Audit and clean up the vault's tag taxonomy:

- List all tags with usage counts
- Identify orphaned tags (used on only one note)
- Find near-duplicate tags that should be merged (e.g., `python` vs `py`)
- Detect inconsistent hierarchical naming (e.g., `dev/python` vs `python/dev`)
- Check for alignment with Johnny.Decimal categories
- Suggest consolidations and present a cleanup plan

## When to use me

- When the user asks to "clean up tags", "organize tags", or "tidy up the vault"
- When the user asks about tag hierarchy or taxonomy
- When preparing a vault for long-term maintenance

## Workflow

1. Call `obsidian_list_tags` to get the full tag inventory with counts
2. Call `obsidian_list_notes` to understand the JD area/category structure
3. Analyze the results:
   - Flag tags used on only 1 note as potential orphans
   - Detect case variants (e.g., `ML` vs `ml`)
   - Detect abbreviations vs full names (e.g., `py` vs `python`)
   - Detect inconsistent parent/child ordering
   - Check if tags duplicate JD category names unnecessarily (e.g., a `#travel`
     tag on every note in `15 Travel` may be redundant since the JD ID already
     conveys that)
4. Present findings in a table: tag, count, JD category (if applicable), recommendation
5. Ask the user which merges/removals to apply
6. For each approved change:
   - Use `obsidian_search_notes` (jsonlogic mode) to find notes with the old tag
   - Use `obsidian_manage_tags` to remove the old tag and add the replacement
7. Confirm changes with a summary

## Rules

- Never delete or merge tags without explicit user approval
- Present one merge at a time if the list is long, or batch them in a table
- Preserve hierarchical relationships when merging (e.g., merging `py` into `dev/python`)
- JD IDs already provide organizational context — flag tags that merely repeat
  the category name, but don't remove them without user consent
