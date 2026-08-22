# VaultScout

Obsidian vault indexing and search via the [obsidian-mcp-server](https://github.com/cyanheads/obsidian-mcp-server) MCP server.

## Prerequisites

### 1. Install the Obsidian Local REST API plugin

The MCP server communicates with Obsidian through the [Local REST API](https://github.com/coddingtonbear/obsidian-local-rest-api) community plugin.

1. Open Obsidian > Settings > Community plugins
2. Disable "Safe Mode" if needed, then click "Browse"
3. Search for "Local REST API" and install it
4. Enable the plugin
5. Go to the plugin settings and copy the **API key**
6. Make sure **"Non-encrypted (HTTP) Server"** is enabled (port 27123)

### 2. (Optional) Install Omnisearch for BM25-ranked search

For full-text ranked search, install the [Omnisearch](https://github.com/scambier/obsidian-omnisearch) community plugin:

1. Obsidian > Settings > Community plugins > Browse
2. Search for "Omnisearch" and install/enable it
3. Enable Omnisearch's HTTP server in its settings (port 51361)

When Omnisearch is reachable, the `obsidian_search_notes` tool gains an `omnisearch` mode with BM25 ranking, typo tolerance, and PDF/OCR coverage.

### 3. Set your API key

Export the Obsidian Local REST API key as an environment variable:

```sh
export OBSIDIAN_API_KEY="your-api-key-here"
```

Add this to your shell profile (`~/.bashrc`, `~/.zshrc`, etc.) for persistence.

## Configuration

The MCP server is configured in `opencode.jsonc`. Key environment variables:

| Variable | Description | Default |
|---|---|---|
| `OBSIDIAN_API_KEY` | **Required.** Bearer token for the Local REST API plugin. | — |
| `OBSIDIAN_BASE_URL` | Base URL of the Local REST API. Use `https://127.0.0.1:27124` for HTTPS. | `http://127.0.0.1:27123` |
| `OBSIDIAN_VERIFY_SSL` | Verify TLS certificate (the plugin uses a self-signed cert). | `false` |
| `OBSIDIAN_READ_PATHS` | Comma-separated folder allowlist for reads (prefix-based, recursive). Unset = full vault. | unset |
| `OBSIDIAN_WRITE_PATHS` | Comma-separated folder allowlist for writes. Unset = full vault. | unset |
| `OBSIDIAN_READ_ONLY` | When `true`, blocks all write operations. | `false` |
| `OBSIDIAN_ENABLE_COMMANDS` | Enable command-palette tools (`obsidian_list_commands` / `obsidian_execute_command`). | `false` |
| `OBSIDIAN_OMNISEARCH_URL` | Override URL for the Omnisearch plugin's HTTP server. | derived from base URL |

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

Prompt opencode with phrases like:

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

## Security

- The MCP server inherits the Local REST API plugin's authentication via `OBSIDIAN_API_KEY`.
- Use `OBSIDIAN_READ_PATHS` and `OBSIDIAN_WRITE_PATHS` to restrict which folders the AI can access.
- Set `OBSIDIAN_READ_ONLY=true` for a fully read-only deployment.
- `obsidian_delete_note` always requires human-in-the-loop confirmation before deleting.

## Troubleshooting

- **Connection refused**: Make sure Obsidian is running and the Local REST API plugin is enabled.
- **401 Unauthorized**: Check that `OBSIDIAN_API_KEY` matches the key in the plugin settings.
- **Omnisearch mode not available**: Ensure the Omnisearch plugin is installed and its HTTP server is running on port 51361.
- **npx not found**: Install Node.js (v24+) or use `bunx` instead of `npx`.



When i promt always start with searching my vault.

If there is example code out put it.
If there is only one example copy into my clipboard with out asking.
If there is more than one example ask which one i would like copied into my clip board but only with examples you have already output.
