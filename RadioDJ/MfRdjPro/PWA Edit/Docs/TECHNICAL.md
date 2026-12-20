# FactoryX PWA Edit 1.3.0

## Structure

- `FactoryXPwaEdit.dproj`: Delphi XE7 Win32/Win64 VCL project.
- `Source/MainForm.pas` / `.dfm`: editor, image selection, dirty-state prompts and browser preview.
- `Source/PwaEdit.Theme.pas`: schema-1 theme settings, validation and save/load backups.
- `Source/PwaEdit.Export.pas`: template detection, isolated export, image conversion and theme adapter.
- `Tests/PwaEditTests.dpr` / `Run-Tests.py`: native exporter/model regressions.

Code follows the MfPack Pascal indentation style. The app links the matching MfLWFileBrowser source. The design package is needed to edit those components in the designer; no runtime BPL is needed. Its UI uses VCL form resources; no runtime
control creation builds the application layout.

## Supported templates

The initial adapters support the FactoryX RDJ audio PWA and RDJ Pro/FxServe PWA
with `heroImage` and the `--cyan` colour variable. An unsupported page is rejected
rather than being treated as a generic editable website. Root-relative links
assume the existing website is served at its web root, as in the source templates.

Banner/default artwork/logo paths are detected at the root or under `artwork`.
The existing filenames and actual image encodings are retained in exported copies,
so live metadata referring to these paths continues to work. Only selected image
replacements are re-encoded. Default/current track artwork remains controlled by
the PWA's live metadata; the editor changes its fallback image. Animated GIF
replacements are exported as a static graphic. Custom fonts, SVG editing, free-form
page design and playback behavior editing are outside version 1.2.

## Export

The source folder is read only. Export requires a separate empty directory, with
no overlap in either direction. Folder ancestry through junctions/symlinks is
rejected; linked child files/directories are skipped. Static web assets are copied;
recording/data/log folders, live media extensions, now-playing/status/manifests of
the running stream, and private `.fxpwa.json` project files are excluded.

The adapter writes `theme/theme.css` and public `theme/theme.json`, then adds one
marked/versioned CSS link to the root page and stream player page. It changes
only the root PWA manifest's app name/colours; utility-app manifests are preserved.
Public theme metadata uses relative image paths, without the desktop user's
absolute paths. Reopening the exported website restores the theme and its images.
Saved private theme project files refer to the user's source images and are not
self-contained archives.

The existing service worker's CACHE/CACHE_NAME identifier is retained while its
value is versioned. Existing APP_SHELL lists receive the versioned stylesheet and
new background assets. Templates without that pre-cache mechanism retain their
existing network behavior. No live-stream caching rules or playback functions
are changed. Browsers can take time to update installed PWA icons/name after the
new files and service worker are deployed.

A failed export can leave an incomplete output directory. Use a new empty folder
for the next export; the editor does not delete an arbitrary user-selected folder.
No deployment, service restart or live-site patch is performed by the editor.

## Preview and settings

Full GUI previews are separate copies below the Windows temporary folder's
`FactoryX-PWA-Edit` directory. Original scripts and event handlers are
removed, and root-relative asset links are adapted for the local file preview.
Local demo media and sample metadata exercise the full GUI. Live broadcast playback remains a deployment check. Live preview sessions clean up their owned temporary folders on shutdown.

Forms use OldCreateOrder=False, PrintScale=poNone and Scaled=False. There is no
embedded Internet Explorer/WebView dependency: the default browser opens previews.
No editor setting is written to the registry, and no PWA is opened automatically
unless its directory is supplied as the first command-line argument.

## Original verification — 4 November 2026

Both optimized Win32/Win64 Release builds and the Win32 Debug MSBuild/IDE path
compiled successfully with Delphi XE7. The main DFM loaded in the running VCL
application and its controls were inspected visually.

Native tests cover theme roundtrip/backup/validation, nonempty/overlapping export
rejection, source preservation, playback script preservation, image encoding,
192/512 icon sizing, cache variable preservation, relative public image paths,
preview stripping and repeated export without duplicate adapters. Additional
checks exported the real RDJ Caddy deployment template and RDJ Pro/FxServe website
on both architectures, verified original source hashes and compared all inline
playback scripts. Those live source websites were not changed.

Run from this folder's project root, with Python available:

```text
python Tests/Run-Tests.py
```

The runner uses fresh fixture directories under `Build/Tests` and never writes to
a live website. Hardware playback, service operation and installed-PWA acceptance
after deployment remain the normal deployment checks for the chosen server.

## Editing tools added in 1.1

Presets set colours/font/radius/spacing while retaining identity and selected
assets. `TPwaThemeHistory` owns up to 101 deep snapshots (100 undo steps), discards
redo branches after a new edit, and compares canonical theme JSON against a
saved-state marker. In-progress invalid text is restorable without validation;
save/preview/export still validate. Opening a website or loading a theme resets
history; saving preserves history. MainForm guards event recursion with
`FUpdating` and refreshes controls/contrast after history navigation.

Contrast uses sRGB relative luminance and `(lighter + 0.05)/(darker + 0.05)`.
Four text pairs use 4.5:1 and the live indicator uses 3:1. Verdicts compare
unrounded values, independently of locale-aware two-decimal display. The tool
does not evaluate complete WCAG conformance or rendered text over images.

`SavePortableTheme` separately writes an empty output folder containing a schema-1
`theme.fxpwa.json` and byte-for-byte copies of selected replacement images under
`images/`. Its relative image paths are resolved by the normal loader against the
JSON file's directory. It preserves the live model/save path and does not mark the
current document saved. Images are validated before output creation; existing
output content and overlapping source/output paths are rejected. This packages
replacement assets, not the original website template or runtime data.

New controls are declared in MainForm.dfm. `Tests/PwaEditUiTests.dpr` loads the DFM
and exercises the editing workflow and shortcuts. `Tests/Run-Tests.ps1` runs both
native suites for Win32/Win64 without Python. See [current verification](VERIFICATION.md).
The illustrated [user manual](USER-MANUAL.md) is available through Help/F1.
Build.ps1 copies Docs beside each executable so the help remains available when
that build folder is moved to another computer.
## Full GUI preview in 1.2

PwaEdit.Preview.pas sanitizes the preview copy and embeds the local demo runtime.
Resources/Preview/page.js and shell.html are compiled through Resources/PwaPreview.rc
into Source/PwaEdit.Preview.res. The new unit is registered in the project source.
Build and native test scripts rebuild the preview resources; the compiled resource
is included for IDE builds. Production export never invokes the preview adapter.

Original scripts/handlers, media source URLs and source/track elements are removed.
The RDJ stream frame is retained as a local themed player; other embedded content
gets a placeholder. Each page resolves root-relative images, styles and player
paths against the preview root, including ../ links from nested stream pages.
A restrictive CSP allows the generated nonce-marked runtime and local assets/blob
media while restricting connections to the preview origin and denying forms and objects. Frames retain scripts
and their local origin so file-based artwork and the nested player render correctly.
No original website scripts or service workers run in the preview.

The runtime fills known template text IDs, creates a canvas MediaStream for demo
video and a generated silent WAV Blob for audio controls, and forwards validated
sample state to the nested player through source-checked postMessage events.
MediaStream tracks/object URLs are released on pagehide. Connection modes and
mute/play controls affect local demo state. External navigation is suppressed.
The wrapper controls 390/768/1280/fit widths, accepts page-height reports, and carries
sample values into the full-page link. Preview folders are rejected as source
websites to prevent accidental publication of the demo.
## Automatic full preview and MfLWFileBrowser in 1.3

PwaEdit.LivePreview.pas owns a readonly HTTP server bound to 127.0.0.1 on an
available port. A 450 ms debounce and worker thread export cloned theme snapshots;
remote copying and image conversion stay off the UI thread. Superseded jobs are
not published. Invalid edits retain the last successful revision and show status.

The website and replacement images are cached locally. An explicit Preview action
or image selection forces a reread. Immutable versioned assets and atomic
publication prevent mixed revisions; three recent revision folders are retained.
The wrapper and standalone page poll state, retain sample data and refresh after
publication. CSP permits same-origin polling. Original website scripts and service
workers remain excluded; production exports retain their normal runtime.

GET/HEAD only, an exact loopback Host check, confined routes and no-store responses
limit the server to preview content. Only owned Live-{GUID} temporary roots may
be recursively cleaned. Form destruction closes the listener and cancels pending
synchronous worker I/O. The project waits for worker shutdown after freeing the
main form and before image/RTL unit finalization.

WebsiteBrowser, ImageBrowser, ThemeBrowser, OutputBrowser and PreviewTimer are
DFM/LFM-owned. Extended options are configured in FormCreate so existing design
packages can stream the PWA form without unknown-property errors. Rebuilding the
matching MfComponents package exposes these properties in Object Inspector.
The Delphi and FPC implementations remain separate.

MfLWFileBrowser adds CustomFilter, SelectFolder, RequiredFile, AllowCreateFolder
and FastNetworkBrowsing, with defaults preserving existing callers.
SelectedDirectory returns the accepted directory. The PWA enables fast mode and
runs automatic discovery in the background: known UNC shares open directly, remote ancestor siblings
are not preloaded, address lookup is skipped and shell icons use file attributes.
RequiredFile shows index.html availability and controls folder acceptance. Output
mode exposes the designer-owned New folder button. Save theme retains the normal
Save dialog for new filenames and overwrite prompts.

Build and native test scripts accept -MfPackRoot and -ComponentRoot overrides.
The matching MfPack source tree is required; no runtime BPL or embedded browser
is required. Install its design package to edit the nonvisual browser components.
See VERIFICATION.md for native, real-browser and remote-folder coverage.

