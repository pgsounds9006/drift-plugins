# Drift for Codex and Claude Code

Use the [Drift file explorer](https://github.com/pgsounds9006/Drift/releases/latest) on Windows x64 with Codex or Claude Code. Update Drift to 0.4.0 or later before installing this plugin.

## Codex

```powershell
codex plugin marketplace add pgsounds9006/drift-plugins
codex plugin add drift@drift-plugins
```

## Claude Code

```powershell
claude plugin marketplace add pgsounds9006/drift-plugins
claude plugin install drift@drift-plugins
```

Open a new session, select two files in Drift and ask “Compare the selected files.” If you already registered the server manually, remove the duplicate registration.

## Drift: The File Explorer

Version 0.5.0 replaces `drift:use-drift` with [`drift:the-file-explorer`](plugins/drift/skills/the-file-explorer/SKILL.md). Update explicit skill references in your prompts. The installation name stays `drift@drift-plugins`.

- “Compare these two files with the ones in the next tab.” Each tab has its own selection.
- “Find the quote I saw yesterday.” Recent folders help narrow the search even if the file is years old.
- “Where did the tab close button go?” The answer depends on the tab count, active tab and preferences.

For a local installation, extract the marketplace ZIP from [Releases](https://github.com/pgsounds9006/drift-plugins/releases/latest) to a permanent folder. Run the same commands there using `./` as the marketplace address.

## Access

The bundled [Drift MCP server](https://github.com/pgsounds9006/Drift/tree/mcp-v0.4.0/crates/drift-mcp) exposes read-only resources for the last active Drift window.

| Resource | What it returns |
| --- | --- |
| `drift://current` | Active tab ID and URI, plus the settings or about page if open |
| `drift://tabs` | Ordered tab titles, IDs and URIs |
| `drift://tabs/{id}` | Committed location, search or recent view and selection for that tab |
| `drift://locations` | Saved sidebar folders |
| `drift://history` | Recent folders and visit times |
| `drift://settings` | Preferences and keyboard bindings. Append `/appearance`, `/tabs` or `/shortcuts` for one section. |
| `drift://about` | App and server versions |

Paths, search terms, history and preferences may be shared with your AI client and model. The server does not open file contents, modify files, activate tabs or return update addresses.

Drift verifies the executable signature. Another application in the same Windows login session can also run the signed server and request this information.
