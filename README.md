# Drift for Codex and Claude Code

Use the [Drift file explorer](https://github.com/pgsounds9006/Drift/releases/latest) on Windows x64 with Codex or Claude Code. **Update both Drift and the plugin.** Drift 0.21.0 and `drift@drift-plugins` 0.7.0 introduce a new connection protocol. Older versions cannot connect to the updated counterpart.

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

Open a new session, select two files in Drift and ask “Compare the selected files.” If you already registered the server manually, remove the duplicate registration. No port or server address is needed.

## Drift: The File Explorer

Use [`drift:the-file-explorer`](plugins/drift/skills/the-file-explorer/SKILL.md) if your prompts still refer to `drift:use-drift`. The installation name stays `drift@drift-plugins`.

- “Compare these two files with the ones in the next tab.” Each tab has its own selection.
- “Find the quote I saw yesterday.” Recent folders help narrow the search even if the file is years old.
- “Where did the tab close button go?” The answer depends on the tab count, active tab and preferences.

For a local installation, extract the marketplace ZIP from [Releases](https://github.com/pgsounds9006/drift-plugins/releases/latest) to a permanent folder. Run the same commands there using `./` as the marketplace address.

## Access

The bundled [stdio bridge](https://github.com/pgsounds9006/Drift/tree/mcp-v0.6.0/crates/drift-mcp) asks the most recently active visible Drift window for its tools and resources. Available tools depend on the running app. An app update can add definitions without replacing the bridge.

With Drift closed or only in the tray, the lists are empty. Open a window and refresh the lists if your client does not process change notifications. If your client cached an earlier startup failure, reconnect the plugin. After a restart, use the new tab URIs from `drift://current` or `drift://tabs`.

| Tool | What it does |
| --- | --- |
| `set_search` | Open an editable search with `query`. Waits for the first page and returns the tab ID, status, match count and `itemsUri`. |
| `set_collection` | Display a temporary named list with `title` and `paths` (1–512 existing absolute drive paths). |
| `set_usage_analysis` | Compare disk usage for folders in `paths`. Waits for the scan to finish. Read `itemsUri` for per-folder measurements. |

Call a tool once and wait for the result. Clients that request progress can show scan updates. Cancelling an in-flight call stops its search or scan and leaves the tab open. Other requests can run while it finishes. Client time limits may end a call before the bridge's 30-minute limit.

All three `set_` tools open a tab and return its URI as `id`. Pass that ID to replace the same kind of tab in the same window without switching tabs. A collection replacement supplies the entire list. Collections last until the tab or window closes.

| Resource | What it returns |
| --- | --- |
| `drift://current` | Active tab ID and URI, plus the settings or about page if open |
| `drift://tabs` | Ordered tab titles, IDs and URIs |
| `drift://tabs/{id}` | Committed location, search, collection, usage analysis or recent view and selection for that tab |
| `drift://tabs/{id}/items` | Folder, search or collection items, or usage analysis target summaries. Follow the exact `itemsUri` and `nextUri` returned by Drift. |
| `drift://locations` | Flat `items` in sidebar order, from drives and sync roots through saved folders, sections and groups to the Recycle Bin. Each child refers to its section or group by `parentId`, even when collapsed. |
| `drift://history` | Recent folders and visit times |
| `drift://settings` | Preferences and keyboard bindings. Append `/appearance`, `/interaction`, `/tabs` or `/shortcuts` for one section. |
| `drift://about` | App and server versions |

Selections and lists can include displayed names, modification times and sizes. Folder sizes can include a measurement time and flags for partial totals or later changes. Drive roots in Locations and tab details can include total, used and free space. Drift uses values it already has for these fields.

This metadata, paths, drive labels, section and group names, search terms, history and preferences may be shared with your AI client and model. The server does not open file contents, modify files or return update addresses.

Drift verifies the executable signature. Other applications in the same Windows login session can run the signed server, request this information and create or update search, collection and disk usage tabs. A disk usage scan can traverse an entire folder tree.
