# VaultScout — Agent Guide

Obsidian vault indexing and search via the [obsidian-mcp-server](https://github.com/cyanheads/obsidian-mcp-server) MCP server.

For setup, configuration, and troubleshooting, see [README.md](./README.md).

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
Create a new note called "Meeting Notes 2026-08-22" with the following content... use obsidian
```

```
Search for "cosmos db" across my vault and explain the context of each match. use obsidian
```

## Behavioral instructions

When I ask about a topic, always start by searching my vault.

For non-search tasks (creating notes, editing code, organizing tags),
proceed directly without searching first.

When you find example code, output it in your response. Then:
1. If there is exactly one example, copy it to the clipboard automatically
   using the `$CLIPBOARD_CMD` command (defaults to `wl-copy`).
2. If there are multiple examples, ask which one I'd like copied — but only
   offer examples you've already displayed.

If the vault returns zero results, search the internet. Apply the same
example-code rules above. Then ask for permission to create a vault entry
with what you found.
