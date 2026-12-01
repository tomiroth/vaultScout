# VaultScout — Agent Guide

Obsidian vault indexing and search via the [obsidian-mcp-server](https://github.com/cyanheads/obsidian-mcp-server) MCP server.

For setup, configuration, and troubleshooting, see [README.md](./README.md).

## Vault organization — Johnny.Decimal

This vault uses the [Johnny.Decimal](https://johnnydecimal.com/) system for
organization. Every note and folder has a structured ID. Understand this
hierarchy before searching or creating notes.

### Structure

| Level | Format | Example | Description |
|---|---|---|---|
| **Area** | `NN–NN` | `10-19 Life admin` | Top-level group; up to 10 per vault. |
| **Category** | `NN` | `15 Travel` | Sub-group within an area; up to 10 per area. Categories start at `11`. |
| **ID** | `NN.NN` | `15.22 Travel insurance` | Individual note/folder; up to 100 per category. IDs start at `.01`. |
| **Header** | `NN.10` | `15.10 ■ Bookings 📋` | Optional grouping label ending in `.0`; never stores content. |

```
10-19 Life admin/
├─ 11 Me/
├─ 12 Home/
├─ 13 Money/
├─ 14 Online/
└─ 15 Travel/
   ├─ 15.22 Travel insurance.md
   ├─ 15.23 Loyalty programs.md
   └─ 15.24 Checklists.md
```

### JDex (index)

The vault itself *is* the JDex — one note per ID. Notes may contain:

- **Description** — what this ID is about
- **Location** — where related files live (filesystem, email, etc.)
- **Relates to** — links to other IDs (Obsidian wikilinks)
- **Keywords** — extra searchable terms

### Working with JD IDs

- **Searching by category**: search for `NN.` (e.g. `15.`) to filter to one
  category. Combine with keywords for precision.
- **Finding the next ID**: list notes in the target category, find the highest
  existing ID number, increment by 1.
- **Never re-use an ID** — always check the JDex (the vault) before assigning
  a new one.
- **Headers** (IDs ending in `.0`) are containers only; never store content
  in them.

## Available tools

The MCP server exposes 14 tools. Use them by adding `use obsidian` to your prompts.

### Reading

| Tool | Description |
|---|---|
| `obsidian_get_note` | Read a note as raw content, full structured form, document map, or a single section. |
| `obsidian_list_notes` | List notes and subdirectories under a vault path (recursive, with filters). |
| `obsidian_list_tags` | List all tags across the vault with usage counts. |
| `obsidian_search_notes` | Search by text, JSONLogic, or BM25-ranked Omnisearch. Cursor-paginated. |

### Writing

| Tool | Description |
|---|---|
| `obsidian_write_note` | Create a note or replace a section. Refuses to clobber existing files by default. |
| `obsidian_append_to_note` | Append content to a note or create it if missing. |
| `obsidian_patch_note` | Surgical append/prepend/replace against a heading, block, or frontmatter field. |
| `obsidian_replace_in_note` | Body-wide search-replace (literal or regex, with capture groups). |
| `obsidian_delete_note` | Delete a note (requires human confirmation). |

### Managing

| Tool | Description |
|---|---|
| `obsidian_manage_frontmatter` | Atomic get/set/delete on a single frontmatter key. |
| `obsidian_manage_tags` | Add, remove, or list tags (frontmatter, inline, or both). |

### Interaction

| Tool | Description |
|---|---|
| `obsidian_open_in_ui` | Open a file in the Obsidian app. |
| `obsidian_list_commands` | List Obsidian command-palette commands (opt-in). |
| `obsidian_execute_command` | Execute a command-palette command by ID (opt-in). |

## Usage examples

```
Search my vault for notes about machine learning. use obsidian
```

```
Get the contents of my daily note and summarize it. use obsidian
```

```
Find all notes tagged with #research and list their titles. use obsidian
```

```
Create a new note in category 15 for my upcoming trip to Japan. use obsidian
```

```
Search for "cosmos db" across my vault and explain the context of each match. use obsidian
```

```
Show me everything in the 13 Money category. use obsidian
```

## Behavioral instructions

When I ask about a topic, always start by searching my vault. If I mention
a JD category (e.g. "show me my travel notes"), search for the category
prefix (e.g. `15.`) to filter results.

For non-search tasks (creating notes, editing code, organizing tags),
proceed directly without searching first.

### `--v` flag — skip vault search

If my prompt contains `--v`, do **not** search the vault. Go straight to
the internet search (see "Vault miss → internet fallback" below) and apply
the same example-code rules. Ignore the `--v` token itself when you build
the search query.

### Creating notes

When creating a note, assign a JD ID following the Johnny.Decimal system:

1. Determine which **category** the note belongs to (ask the user if unclear).
2. Search the vault for that category prefix (e.g. `15.`) to list existing IDs.
3. Find the highest existing ID number and increment by 1 for the new ID.
4. Never re-use an ID — always verify against the JDex first.
5. Name the note as `NN.NN Title` (e.g. `15.25 Trip to Japan`).
6. Place the note in the appropriate area/category folder.

### Example code

When you find example code, output it in your response. Then:
1. If there is exactly one example, copy it to the clipboard automatically
   using the `$CLIPBOARD_CMD` command (defaults to `wl-copy`).
2. If there are multiple examples, ask which one I'd like copied — but only
   offer examples you've already displayed.
3. After copying, log the entry by piping the snippet to the history script:
   ```sh
   printf '%s' "<code>" | .opencode/skills/vault-code-extract/log-history.sh "<query>" "<source_note_path>" "<language>"
   ```
   This appends a timestamped record (query + snippet + source) to
   `.opencode/search-history.log`.

### Vault miss → internet fallback

If the vault returns zero results, search the internet. Apply the same
example-code rules above. Then ask for permission to create a vault entry
with what you found.
