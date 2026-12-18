# M3U8 playlists in RDJPro

The playlist editor can import UTF-8 `.m3u8` track playlists and export its current playlist as an `.m3u8` file. Delphi and FPC use the same behavior.

## Import a playlist

Click **Import M3U8...** in the playlist editor. Select a playlist file using the shared file browser.
A new database playlist is created using the file's base name, and its tracks appear in the editor.
Use the existing channel load/play commands to play it, and the existing remove/move controls to edit it.

Alternatively, use **Open file** to select an M3U8 file, then choose the loaded file's **Add to playlist** action.
This appends the expanded tracks to the currently selected playlist. 
The loaded-file channel load/play actions can also import an M3U8 as a new playlist and send it to the selected channel.

## Nested playlists

An entry pointing to another `.m3u8` file is expanded at that position.
Relative paths are resolved against the directory of the file that contains them, so each nested playlist can use its own relative paths.
Absolute Windows paths and UNC paths are also accepted.

For example:

```text
Music/intro.wav
Sets/evening.m3u8
Music/closing.flac
```

If `Sets/evening.m3u8` contains three tracks, the imported database playlist contains five ordinary track entries: the intro,
those three tracks and the closing track.
Nesting does not create ongoing links.
Changes to the original files after import do not change the imported database playlist.

Order and intentional duplicates are preserved.
Referencing the same child playlist twice repeats its tracks. 
Referencing an active parent produces a circular-reference error instead of infinite recursion.

## Import validation and metadata

- Imports accept UTF-8 with or without a BOM and optional `#EXTM3U` and
  `#EXTINF` metadata. Blank lines and other comments are ignored.
- `#EXTINF` supplies a display title and duration for newly added library
  tracks. Existing library track metadata is retained. Without metadata,
  new titles fall back to the filename and the duration remains unknown.
- Missing media files remain in the imported playlist, marked missing when
  first added to the library. The status reports how many imported paths are
  missing. A missing child playlist stops the import because its contents
  cannot be expanded.
- Circular references, nesting deeper than 32 files, more than 10000 resulting
  tracks and oversized input are rejected. Each input file is limited to 8 MiB,
  and total input read during one import is limited to 32 MiB.
- This feature handles local/UNC track playlists. HTTP/HTTPS entries and HLS
  streaming manifests (`#EXT-X-...`) are rejected; they are not flattened into
  media segments.

The nested tree is parsed before the database is changed.
Track additions and playlist updates then run in one transaction.
If a database write fails, the import rolls back and the original in-memory playlist remains available.

## Export a playlist

Select a nonempty playlist and click **Export M3U8...**. Choose a destination;
the save dialog asks before overwriting an existing file.

Export writes a UTF-8 extended M3U8 containing `#EXTM3U`, `#EXTINF` metadata and
ordinary track paths in the current order.
Fractional duration seconds are preserved when known.
Paths are relative to the exported file where possible; tracks on another drive or share retain their absolute paths.
Move the file with the matching media-directory layout if you want its relative paths to remain valid on another computer.

The output is flattened, even if the playlist originally came from nested files.
Export includes paths, titles and durations; RDJPro-specific cue points, notes, ratings and other database fields are not represented in this format.
The file is written to a temporary file and replaced only after writing finishes, preserving an existing destination when validation or writing fails.

## Remove tracks or delete a playlist

Use the existing editor controls to remove individual imported tracks or delete the selected database playlist.
These operations do not delete the source M3U8 files, child playlists or audio files.
Export again if you want an edited database playlist saved back to a file.

## Source and verification

- `RDJ.M3u8.pas`: bounded nested parser and UTF-8 export.
- `RDJ.PlaylistManager.pas`: transactional creation and append.
- `frmPlaylistEditor.pas` and its DFM/LFM: import/export and loaded-file actions.
- `Tests/RdjM3u8Tests.dpr`: Unicode paths, nested ordering and duplicates,
  duration round-tripping, invalid input, database rollback, safe export and
  preservation of original files when a database playlist is deleted.

## Audio status before playback

Import checks every distinct referenced media file through Windows Media Foundation before writing the playlist to the database.
It selects only audio, requests the deck's 48 kHz stereo floating-point output format, and tries to decode an actual audio sample.
Video is not rendered during this check.

The Audio status column appears beside the track number:

| Status | Meaning |
|---|---|
| Ready | An audio sample was decoded successfully on the importing computer. |
| Missing file | The referenced file could not be found. |
| No audio track | The container opened but has no selectable audio stream. |
| Unsupported / unreadable | The container, codec or first audio sample could not be read/decoded. |
| Not checked | An entry has not yet been imported or opened in the playlist editor. |

Every entry remains visible, including flagged files.
Select an unwanted row and use the existing Remove from playlist control to remove it before playback.
Hover over a row to see its full path and, for failed checks, the HRESULT error code.
The import summary reports missing and unusable-audio counts separately.

Statuses are stored with playlist entries in dedicated database columns, so saving, reopening, moving or
removing rows preserves the remaining check results and user notes.
Existing databases gain the columns automatically; existing entries start as Not checked until opened in the editor.
Existing library metadata is retained.

Opening a database playlist in the editor automatically rechecks every entry, including previously checked entries, on a background worker.
The playlist opens immediately with Checking... in the Audio status column.
A status-bar count reports progress; normal editing and playlist switching remain available.
When checking finishes, the editor refreshes the status cells without changing the current selection or scroll position.
Only changed status/error fields in that playlist are saved transactionally; row IDs, order, cue points, notes and
other playlists are preserved.
No entries are removed automatically. Offline drives can be marked Missing file, so review the marks before using Clean Playlist.

The check opens each unique file once per import or editor load, so large playlists and slow network paths take longer to check,
while the editor stays responsive.
Clean Playlist is disabled until successful completion; failed checks leave it disabled with an error in the status bar.
Switching playlists or hiding/closing the editor cancels the previous job and discards its results.
Cancellation stops between files; an already-running Windows file/decoder call finishes on the worker, without delaying the editor.
Each worker owns its COM and Media Foundation initialization and never uses GUI objects or database connections.
Completed results are saved on the main thread, matching current track IDs and paths so edits made while checking are preserved.
It is a check of the first decodable sample, not a full scan for corruption later in the file.
Results reflect the codecs and file availability at import or editor-load time; reopen the playlist to check again after repairing a file or changing codecs.
The runtime skip-on-failure protection remains active if a file later becomes unusable or is played on another computer.

Tests/RdjImportValidationTests.dpr generates real WAV, MP4/AAC and video-only MP4 fixtures and verifies their classifications,
a corrupt/missing file, legacy-schema migration, saved results, visible grid markers and removal of a
flagged row without deleting its original file.

## Unsupported media during playback

Import keeps the flattened track list; it does not decide codec support from filename extensions.
When loading an entry, the deck asks Windows Media Foundation for decodable audio.
An unsupported container/codec or a video without a usable audio stream is skipped and logged with its path and error code.
Missing files are skipped too. The deck continues to the next available entry.

Known failed entries are excluded from later navigation until the playlist is reloaded.
Forward/backward navigation and Loop/Shuffle use a bounded search; an entirely unusable playlist stops instead of retrying forever.
Loading a playlist without starting playback also skips unusable entries and leaves the next usable track loaded without starting it.

Tests/RdjUnsupportedPlaylistTests.dpr covers real invalid containers, simulated no-audio source-reader failures,
a valid WAV following failed entries, previous navigation, Loop/Shuffle termination, pending error messages and missing-file HRESULT handling.

## Clean the selected playlist

The existing btnClearMissingTracks control is now labelled **Clean Playlist**.
It removes all entries already marked Missing file, No audio track, or Unsupported / unreadable from the currently selected playlist in one operation,
including duplicate occurrences. Ready and Not checked entries are retained.

The action uses the saved Audio status marks displayed in the editor.
It does not run a new FileExists scan against the library, so temporarily offline paths are not newly classified as missing by this button.
Reopen the playlist to refresh check results if files or codecs have changed.

Other playlists, shared library tracks and original files are preserved.
The remaining entries keep their order, cue points, notes and check results.
The cleaned copy is saved transactionally before replacing the editor's current playlist; a failed save leaves the original editor contents in place.

The status bar reports how many entries were removed.
With no selected playlist or no flagged entries, no database changes are made.
Removing every entry leaves an empty playlist rather than deleting the playlist itself.


