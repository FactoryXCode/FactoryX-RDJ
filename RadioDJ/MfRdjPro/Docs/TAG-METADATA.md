# File metadata editing in RDJ Pro

The Tag Editor reads the selected file's embedded tags.
Windows Media Foundation supplies its metadata property store where available, with Windows Shell properties and format-specific readers providing additional values.
The library scanner still derives normal artist/title names from filenames.
Opening this editor does not change that import policy.

## Edit a track

1. Select the track in the library and open **Tag editor**.
2. Check **Path**. Values shown in the editor belong to that file and can differ from the library display.
3. Edit the fields you want to change. Leave everything else as displayed. An empty field removes that value when you deliberately clear it.
4. Click **OK** and wait for saving and verification. RDJ Pro continues processing studio messages while this work runs on a background thread. Cancel and closing are temporarily disabled during the save.
5. A successful save closes the editor. Only the library fields you edited are updated. An unsuccessful save keeps the editor open with an explanation below the fields; hover over the message to read long text.

**Cancel** discards unsaved edits. Opening and cancelling never updates the library. Pressing OK without edits does not rewrite the file or replace unrelated library values.

## Format support

| File/layout | Read | Verified preserving write |
| --- | --- | --- |
| MP3, ID3v1-only or ordinary ID3v2.3/v2.4 | Native tags plus available Windows properties | Yes. ID3v1-only files receive ID3v2 tags for Unicode values. Legacy fields are kept consistent when edited. |
| Native FLAC | Vorbis comments plus available Windows properties | Yes. Vendor data, pictures, unrelated comments and other metadata blocks are retained. |
| M4A, M4B and MP4, ordinary non-fragmented layout | iTunes-style metadata plus available Windows properties | Yes. Artwork, custom/freeform items, unrelated metadata and media chunk offsets are retained. |
| ID3v2.2, flagged/unsynchronised ID3 tags or frames, fragmented/indexed MP4 and other unsafe layouts | Available Windows properties and any safely readable native values | Read-only. The message explains the restriction. |
| WMA, WAV, AAC, OGG, AIFF and other formats | Values depend on installed Windows handlers | Read-only in this implementation. Playback support does not imply editable tags. |

Read-only fields remain selectable for copying. File read-only attributes also prevent saving. The editor does not convert an unsupported container into another format.

## Field rules

| Field | Editing behaviour |
| --- | --- |
| Artist, Title, Album, Album Artist, Genre, Composer | Unicode text. Existing multiple artist/genre/composer values are displayed with semicolons. Unchanged multiple-value tags retain their original storage; editing replaces that field with the entered text. |
| Comment | Primary comment only. Other ID3 comment descriptions/languages are retained. |
| Year | Whole number 0–9999. Zero or empty clears the date/year. Changing an existing full date's year retains its date/time suffix; check the resulting date when changing a leap year. |
| Track/Disc number | Whole number 0–65535. Existing totals are retained, including when clearing the current number. Zero or empty clears the current number. |
| BPM | Non-negative number. MP4 requires an integer from 0 to 65535. Empty removes the value. |
| Key | Text such as `Am`. No musical-key conversion is applied. |
| Gain dB | ReplayGain track gain. Explicit `0` stores zero gain; empty removes it. Unedited album gain and peak values are retained. |

Numeric validation errors appear inside the editor. Existing numeric presentation and memo line endings do not cause untouched tags to be rewritten.

## How preservation works

Only edited fields are considered for replacement. The editor holds the original open against competing writes, makes a unique temporary copy in the same folder and checks whether the Windows property handler can write every requested field. Media Foundation's metadata property store itself is read-only; the Windows Shell writable property store is a separate interface.

The Windows result is accepted only if it passes preservation checks. Otherwise a format-specific writer rebuilds the edited metadata from the original, copying untouched raw items. Verification reopens the temporary file, compares requested field values, checks unedited raw metadata/artwork/custom data, and compares media payloads byte for byte. Audio is not decoded or re-encoded during editing.

MP4 media chunk offsets stay unchanged. When the original movie header precedes media data, the first edit may replace that header with a free block and append the new movie header. The file can grow by one original movie-header block. Later edits of a trailing movie header do not continually accumulate these blocks.

After verification, Windows atomically replaces the original. A transaction backup protects the replacement operation and is removed after success. If Windows cannot restore an original following a failed replacement, the message identifies the retained recovery file. Do not delete that recovery file before inspecting it.

## Troubleshooting

| Message/situation | What to do |
| --- | --- |
| File changed after the editor opened | Close and reopen the editor to reload the latest tags. The competing edit is not overwritten. |
| Cannot create temporary copy | Check write access and free space in the file's folder. The original stays unchanged. |
| Cannot replace file / file in use | A playing deck, another program or a network server may hold the file open. Release it when your broadcast permits, then retry. RDJ Pro does not stop decks automatically. |
| Verification failed | The replacement is refused. Keep the original and investigate the file layout or handler. |
| Read-only format/layout | Copy values if useful. This editor deliberately refuses writes it cannot verify. |
| No useful embedded values | The file may have no tags or no suitable Windows reader. Filename-derived library names are independent. |

Artwork is preserved, but this dialog does not add, replace or preview cover art. Permanent archival backups remain useful for any media library.

## Developer notes

`RDJ.TagMetadata.pas` implements reading, writable-field discovery, validation and the verified save transaction. 
`RDJ.TagWriter.pas` keeps its legacy entry point and delegates to that service.
`frmTagEditor` captures a display baseline and sends only deliberately edited values, then applies only those fields to the caller's `TRDJTrack` after a successful save.

The save worker owns no GUI controls.
A designer-owned timer polls for completion on the GUI thread.
Errors are returned as text rather than shown in system exception dialogs.
Delphi and FPC use separate units/resources, following their respective distribution conventions.

Regression fixtures and tests are in `Tests/TagMetadata`.
They exercise ID3v1, ID3v2.3, ID3v2.4, FLAC and both leading/trailing MP4 movie headers; independently verify retained metadata and media payloads; drive the actual editor form through cancel/error/retry/save; and generate one second of silent AAC to verify decoding before and after a real M4A tag edit. The structural fixtures intentionally contain opaque synthetic media bytes and are not playback samples.

Copy