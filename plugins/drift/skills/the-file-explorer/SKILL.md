---
name: the-file-explorer
description: Use the Drift file explorer to search for local files, show a collection, compare folder sizes or interpret a selection, tab, recent folder or setting. Examples include “compare the selected files” and “find the quote I saw yesterday.”
---

# Drift: The File Explorer

Read Drift’s MCP resources for the last active window. Use a tool when the user wants a visible search, a collection or a disk usage analysis. These tools create or update tabs. Use separate file tools if the task requires reading a file’s contents.

Discover the available resources from the running app. If the list is empty, check that both Drift and the plugin are up to date, open a Drift window and refresh the list. After a window change or restart, read `drift://current` again. Never substitute a matching tab number from another window for a stale URI.

## Find files or show results

Call each tool once and wait for its execution result. The client handles progress and cancellation. Do not poll a tab or repeat a call to check completion. After a timeout or disconnection, check existing tabs before deciding whether to retry.

Use `set_search` with a query such as `{"query":"ext:mp3"}`. The user sees the search in Drift. Reuse the returned `id` for follow-up searches in the same task. A `ready` result includes the match count in `total`. Only read the exact `itemsUri` if you need the matches. Follow `nextUri` for more items. A failed, stopped, superseded or stale result does not establish zero matches.

Use `set_collection` to present a handpicked list. Supply a concise title and existing absolute drive paths from verified sources such as `items[].path.text`. These tools leave the original files unchanged.

Use the sizes already in the selection or list for comparisons. Use `set_usage_analysis` when the user needs a fresh measurement or a breakdown. Supply `paths` with existing folders only. A scan may visit the entire subtree. Once the call finishes, read `itemsUri` for per-target measurements. A stopped or failed scan can still contain completed measurements. Check each status before reporting sizes. Partial totals may be incomplete, and overlapping folders can double-count files.

Omit `id` for a new tab. To revise a tab, pass its exact returned URI as `id` and the entire new query, collection or list of analysis targets. Never retry a failed update as a new tab without user intent. Collections are temporary. Search tabs follow normal session restoration. Analysis tabs restore their targets without starting a scan.

## “Compare these two”

An attachment or an editor selection may already identify both files. For files selected in Drift, `drift://current` links to the active tab through `uri`. The tab keeps its selection even when a settings page covers it.

Two tabs on the same folder can have different selections. `drift://tabs` gives their display order, the active tab and a URI for each tab.

A resolved selection with no items means nothing is selected. For `pending` or `stale`, a second read of the same tab may resolve the selection. If it remains unavailable or the count differs, ask which files the user meant.

Use `selection.items` directly for selected rows. “Everything shown here” can be a filtered list. Read the tab’s `itemsUri` for the current list. Multiple pages may change while you read them.

Both can include `name`, `modifiedAtMs` (Unix milliseconds) and `sizeBytes`. Folder sizes may include `sizeObservedAtMs`. Flag partial totals (`sizePartial`) and later changes (`changedSinceMeasurement`). A missing or null size is unknown. Drive roots can include `totalBytes`, `usedBytes` and `freeBytes` on the tab’s `target` and in `drift://locations`. Use these values without an extra read or scan to report what Drift shows.

## “Find the quote I saw yesterday”

The quote could be years old. Yesterday’s folder visits give a starting point. For a quote **edited** yesterday, the relevant date is the file’s modification time. For one **issued** yesterday, it’s the date inside the document.

`drift://history` lists each folder’s latest visit, newest first. Visit times (`visitedAtMs`) are Unix milliseconds. “Yesterday” follows the user’s local time. A later visit can replace an earlier one. The history doesn’t say which files were opened.

For “the folder I saved in the sidebar,” read `drift://locations`. Read the flat `items` array in order. Match each `parentId` to the preceding section or group with that `id`. Top-level items omit `parentId`. Include entries in collapsed branches. Preserve separate IDs for repeated registrations of the same path. Use `kind: "folder"` for user registrations. Drives, sync roots and the Recycle Bin are built in. Group names describe the sidebar layout and do not form part of a folder path.

## “Where did the tab close button go?”

A lone tab has no close button. With several tabs open and `alwaysShowCloseButtons` off, an inactive tab shows its button on hover. `drift://tabs` and `drift://settings/tabs` together distinguish these cases.

The `tab_3` entry in `drift://settings/shortcuts` gives the keys for switching to the third tab. If the shortcut fails, the tab count and whether focus is in the address field or file list both matter.

`drift://settings` covers general preferences. For example, `showSize` tells whether the size column is visible. The current sort order needs separate evidence. `drift://about` gives the app and server versions.
