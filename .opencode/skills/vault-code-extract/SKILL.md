---
name: vault-code-extract
description: Use when the user asks to find and extract code snippets from the Obsidian vault. Handles search, formatting, display, and clipboard copy.
---

## What I do

Find code snippets in vault notes, display them, and copy to the clipboard:

- Search the vault for notes containing code blocks
- Extract and format matching code snippets with source attribution
- Display each snippet with its JD ID, note path, and language
- Copy a single snippet to the clipboard automatically
- Offer a choice when multiple snippets are found
- Log every search query and copied snippet to a history file

## When to use me

- When the user asks for example code on a topic
- When the user asks to find code snippets in the vault
- When the user wants to reuse code from their notes

## Workflow

1. Search the vault using `obsidian_search_notes` with the user's query
   - If the user mentions a JD ID or category (e.g. `12.` or `12.15`), use that
     as a search filter to narrow results
2. For each matching note, use `obsidian_get_note` to retrieve the full content
3. Extract fenced code blocks (` ``` `) that are relevant to the query
4. Format each snippet:
   ```
   // JD ID: NN.NN — Note Title
   // Source: Area-NN/Category NN/NN.NN Note.md
   <language>
   <code>
   ```
5. Present the snippet(s) in the response
6. Apply clipboard rules:
   - **One snippet**: copy to clipboard automatically using:
     ```sh
     printf '%s' "<code>" | $CLIPBOARD_CMD
     ```
   - **Multiple snippets**: ask which one to copy — only offer snippets already displayed
7. Log the entry to `.opencode/search-history.log` using the bundled script:
   ```sh
   printf '%s' "<code>" | .opencode/skills/vault-code-extract/log-history.sh "<query>" "<source_note_path>" "<language>"
   ```
   Run this after every successful copy (single or user-selected). The script
   appends a YAML-delimited entry with timestamp, query, source path, and the
   code snippet.
8. If no code is found in the vault, search the internet per the AGENTS.md fallback rules

## Clipboard

Use the `$CLIPBOARD_CMD` environment variable (defaults to `wl-copy`).
Do not ask before copying when there is exactly one result.

## Formatting rules

- Always include the JD ID and source note path for attribution
- Preserve the original language tag from the fenced block
- Strip irrelevant surrounding text — show only the code block and its source
