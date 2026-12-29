---
name: the-file-explorer
description: Drift is a file explorer. Its tabs, selections, recent folders and settings help with requests like “compare the selected files” or “find the quote I saw yesterday.”
---

# Drift: The File Explorer

Drift’s read-only MCP resources describe the last active Drift window. File tools can search the folders and read the files identified there.

Discover the available resources from the running app. If the list is empty, check that a Drift window is open and refresh the list. After a window change or restart, read `drift://current` again. Never substitute a matching tab number from another window for a stale URI.

## “Compare these two”

An attachment or an editor selection may already identify both files. For files selected in Drift, `drift://current` links to the active tab through `uri`. The tab keeps its selection even when a settings page covers it.

Two tabs on the same folder can have different selections. `drift://tabs` gives their display order, the active tab and a URI for each tab.

A resolved selection with no items means nothing is selected. For `pending` or `stale`, a second read of the same tab may resolve the selection. If it remains unavailable or the count differs, ask which files the user meant.

“Everything shown here” can be a filtered list. A search query alone may be insufficient to reproduce it. Selecting the results gives an exact list.

## “Find the quote I saw yesterday”

The quote could be years old. Yesterday’s folder visits give a starting point. For a quote **edited** yesterday, the relevant date is the file’s modification time. For one **issued** yesterday, it’s the date inside the document.

`drift://history` lists each folder’s latest visit, newest first. Visit times (`visitedAtMs`) are Unix milliseconds. “Yesterday” follows the user’s local time. A later visit can replace an earlier one. The history doesn’t say which files were opened.

For “the folder I saved in the sidebar,” `drift://locations` lists saved folders in display order.

## “Where did the tab close button go?”

A lone tab has no close button. With several tabs open and `alwaysShowCloseButtons` off, an inactive tab shows its button on hover. `drift://tabs` and `drift://settings/tabs` together distinguish these cases.

The `tab_3` entry in `drift://settings/shortcuts` gives the keys for switching to the third tab. If the shortcut fails, the tab count and whether focus is in the address field or file list both matter.

`drift://settings` covers general preferences. For example, `showSize` tells whether the size column is visible. The current sort order needs separate evidence. `drift://about` gives the app and server versions.
