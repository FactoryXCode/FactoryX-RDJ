# FactoryX PWA Edit 1.3.0

A Delphi XE7 VCL application for editing the appearance of the FactoryX RDJ
and RDJ Pro radio PWAs without manually editing HTML, CSS or JavaScript.

Choose banners, default artwork, backgrounds and PWA icons; change colours,
font, corner radius and card spacing; save themes and preview their appearance.
The editor exports a separate themed website copy for review and deployment.

New in 1.1: four coordinated presets, 100-step Undo/Redo, live colour-contrast
feedback, portable theme folders with replacement images, and browser previews
with Phone, Tablet, Desktop and Fit window widths. All controls remain editable
in the Delphi form designer.

Read the illustrated [user manual](Docs/USER-MANUAL.md), or click **User manual**
in the editor (F1). The build script copies the manual and its illustrations
beside each executable in a `Docs` folder.

## Full PWA preview in 1.2

Preview the complete GUI, including the embedded player and footer. Edit sample
DJ/show/track/listener information, try connection states and local silent demo
controls, choose responsive widths, or open the PWA as a full page. Sample values
stay out of production exports. No live stream/server is contacted by the preview.
The preview runtime is compiled into the executable; no extra browser files need
to be installed. Use **Preview full PWA** in the editor.

## Automatic preview and browsing in 1.3

### Automatic refresh while you edit

Open the preview once and leave its browser tab open. Colours, images, app name,
layout, presets, Defaults, loading themes and Undo/Redo refresh it automatically
shortly after you pause editing. Your selected width and sample information stay
selected. A separately opened **Open full page** tab updates too.

The first preview copies the website in the background. Later colour and layout
changes reuse a local cached copy, avoiding repeated reads from a remote server.
Replacement images are cached as well. If you change website files or pictures
outside the editor, click **Preview full PWA** again to reread them. Choosing an
image also reloads its contents, even when you choose the same filename.

The browser and editor status lines show update progress. An unfinished invalid
edit, such as an empty app name, leaves the last good preview visible. Correct
the setting and automatic updates continue. Closing the editor ends the session;
the browser reports that the editor is disconnected. Open a new preview after
restarting the editor.

## Browse website folders and images

**Open website**, **Choose image**, **Load theme**, **Save portable theme** and
**Export PWA copy** use MfLWFileBrowser. Select a folder in the tree or enter its
path. For a known server folder, enter its complete UNC path, for example
`\\PCHP001\FxServe\www`, rather than searching the whole network.

The website chooser lists `index.html` when present. Its status confirms
**index.html found**, and **Select folder** is available only for a folder
containing that file. A server name alone is not a website folder: select its
share and the folder containing the website.

Network discovery starts automatically in the background. Use Scan network to refresh it; automatic address lookup stays disabled.
Known UNC folders open directly, and remote branches expand as needed. Use the
manual network scan if you need to discover a server. An inaccessible or offline
share can still take time to respond through Windows networking.

For export or a portable theme, choose an empty folder. **New folder** creates a
child folder without leaving the dialog. **Save theme** uses the normal Windows
Save dialog so you can enter a new filename and confirm overwriting.

## Start

Run `Bin\Win32\Release\FactoryXPwaEdit.exe` (or the Win64 version).

1. Click **Open website** and select the folder containing the PWA's `index.html`.
   Use an extracted website folder, not its ZIP archive or the RDJ program folder.
2. Change **Colours and layout**. On **Images**, select a row and choose a replacement.
3. Use **Preview full PWA** to open a local visual preview in your browser.
4. **Save theme** stores your settings in a `.fxpwa.json` file. Keep its referenced
   image files available; existing theme files receive timestamped backups.
5. **Export PWA copy** writes to an empty folder outside the source website.
   Review and back up your deployed site before publishing this copy normally.

The preview shows the full GUI with generated local demo media and sample data. The exported
PWA retains playback scripts and live-media URLs. Runtime broadcasts, recordings
and now-playing data are excluded from the copy. No server is changed automatically.

The separate logo slot applies only where the template uses that image; use the
banner slot to replace logos incorporated into a banner. Icons are fitted to
192 x 192 and 512 x 512. PNG, JPEG, GIF and BMP inputs are supported.

## Build

Open **FactoryXPwaEdit.dproj** in Delphi XE7. All visual controls and dialogs are
VCL controls and MfLWFileBrowser components in `Source\MainForm.dfm`. The build links component source from the sibling MfPack distribution; no runtime BPL, Indy or embedded browser is needed.

Double-click **Build.cmd**, or run `Build.ps1 -Platform Win32` / `Win64`.
The resource file is included; the script can rebuild it with XE7's `brcc32`.

See [technical notes](Docs/TECHNICAL.md) for export behavior and verification.

Copyright (c) FactoryX. All rights reserved.

Run the native model/export and DFM integration tests with Delphi XE7 installed:

```powershell
.\Tests\Run-Tests.ps1 -Platform All
```

No Python installation is needed for this runner.
Use -MfPackRoot and optionally -ComponentRoot with the build and native test scripts for another source layout. Install the matching MfComponents design package to edit its nonvisual components in the designer.

