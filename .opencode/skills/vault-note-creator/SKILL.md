---
name: vault-note-creator
description: Use when creating a new note in the Obsidian vault. Ensures consistent frontmatter, naming, tags, and folder placement.
---

## What I do

Create well-structured vault entries that follow the Johnny.Decimal system:

- YAML frontmatter (JD ID, created date, source URL if applicable, tags)
- JD-formatted filenames: `NN.NN Title` (e.g. `15.25 Trip to Japan`)
- Correct placement in the area/category folder hierarchy
- Inline tags where useful for discoverability
- JDex metadata fields (Description, Location, Relates to, Keywords)

## When to use me

- When the user asks to create a new note
- When internet research results need to be saved to the vault
- When converting a conversation or code snippet into a permanent entry

## Frontmatter template

```yaml
---
jd_id: "NN.NN"
created: YYYY-MM-DD
tags: []
---
```

If the note is sourced from the internet, add:

```yaml
---
jd_id: "NN.NN"
created: YYYY-MM-DD
source: "https://example.com/article"
tags: []
---
```

## JDex note body template

Below the frontmatter, include JDex metadata as a blockquote:

```markdown
> **Description:** What this ID is about.
>
> **Location:** Where related files live (filesystem, email, etc.)
>
> **Relates to:** [[NN.NN Other ID]]
>
> **Keywords:** extra, searchable, terms

---

<note content here>
```

- **Description** — always include; helps future searches find this note.
- **Location** — include if there are related files outside the vault.
- **Relates to** — include if this ID links to others (use wikilinks).
- **Keywords** — include extra terms that might not appear in the title or body.

## Naming conventions

- Filenames follow Johnny.Decimal format: `NN.NN Title` (e.g. `15.25 Trip to Japan`)
- The `NN.NN` ID is always two digits, a dot, two digits
- Use Title Case for the title portion
- Date-based notes use ISO format within the title: `15.25 Trip to Japan 2026-08-22`
- File extension is always `.md`
- Place notes in the appropriate area/category folder (e.g. `10-19 Life admin/15 Travel/`)

## Workflow

1. Determine which **category** the note belongs to (ask the user if unclear)
2. Search the vault for that category prefix (e.g. `15.`) to list existing IDs
3. Find the highest existing ID number and increment by 1 — never re-use an ID
4. Compose the filename: `NN.NN Title`
5. Determine the folder path from the area/category hierarchy
6. Generate frontmatter with the JD ID, today's date, and relevant tags
7. Write the JDex metadata block (Description, Location, Relates to, Keywords)
8. Write the note body using Obsidian-flavored Markdown
9. Use `obsidian_write_note` to create the note
10. Confirm creation with the user, including the vault-relative path

## Tags

- Start with 2-3 broad tags; the user can refine later
- Use hierarchical tags when appropriate (e.g., `dev/python`, `research/ml`)
- Prefer existing vault tags over inventing new ones — search first
