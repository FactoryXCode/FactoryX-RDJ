# RDJ Pro GUI guide

This guide explains what the controls in RDJ Pro do. It avoids technical details and uses the names shown on screen.

> Tip: Move the mouse over a control. Many controls show a short hint.

## FxServe or Caddy

RDJ Pro can publish its browser broadcast through FxServe or Caddy. FxServe is
the smaller choice made for the RDJ web application and live fMP4 stream. Caddy
is useful when the server also hosts other websites or needs more proxy options.

The setup page keeps the existing **Caddy / json settings** name for
compatibility. The same fields accept FxServe paths. See
[RDJ Web Server Setup](../../../FxServe/RDJ-Web-Server-Setup.md) for the values.

## Main window

| Control | What it does |
|---|---|
| Clock | Shows the local time. |
| Setup | Opens the application settings. |
| Playlist | Opens the Playlist Editor. |
| Effects | Shows or hides the master effects window. |
| Broadcast | Opens or closes Media Server Control. |
| HEOS | Shows or hides HEOS Remote for Masterdeck streaming and receiver controls. |
| Notes | Shows or hides the notes area. |
| Minimize | Sends RDJ Pro to the taskbar. |
| Maximize/Restore | Switches between a full-size and normal window. |
| Close | Closes RDJ Pro. |
| Notes box | A place for temporary notes. It is not sent to listeners. |
| Clear Notes | Empties the notes box. |
| DJ Name | The name shown to listeners. |
| Showtitle | The current content or show name. |
| Event | A name for a live event or loopback source. |
| Title | A description of the current live activity. |
| Set DJ and Showtitle | Publishes the entered names, event information, and selected logo. |
| Logo | Shows the current broadcast image. Double-click it to choose another image. |

When a normal audio track is playing, its artist and title are shown to listeners. While any loopback deck is capturing, the operator-entered **Event** and **Title** always take priority. Artist/title metadata from a playlist or channel deck cannot overwrite the loopback capture content information; normal track metadata resumes after loopback capture stops.

## Setup

Use the three buttons on the left to switch between **General**, **Broadcast**, and **Audio Recorder** settings. Choose **OK** to save changes or **Cancel** to leave without saving.

### General

| Control | What it does |
|---|---|
| Channel decks | Chooses how many normal player decks RDJ Pro creates. |
| Loopback decks | Chooses how many live computer-audio decks RDJ Pro creates. |
| Audio buffer duration | Changes how much audio RDJ Pro keeps ready. A larger value is safer; a smaller value reacts faster. |
| Main output (MASTER) | Chooses the speakers or output used for the main mix. |
| Enable Headphones output (PFL/CUE) | Turns the separate headphone preview output on or off. |
| Cue output (PHONES) | Chooses the headphone or preview device. |
| Enable Microphone input | Shows and enables the microphone deck. |
| Microphone input | Chooses the microphone or input device. |
| Audio Recordings | Chooses where audio recordings are saved. |
| Database | Chooses where the RDJ Pro music database is stored. |
| Artwork | Shows the compatibility artwork location. "Artwork" is the public browser location. |
| Video Recordings | Chooses where video recordings are saved. |
| `...` (elips)buttons | Browse for the folder beside the button. |
| Override System Sleep | Keeps the computer awake while RDJ Pro is running, when for example a laptop lid is closed. |

### Broadcast

| Control | What it does |
|---|---|
| Root Path | Chooses the main Caddy website folder. |
| Config Path | Chooses the Caddy configuration file. |
| JSON Path | Chooses the `nowplaying.json` file used by the browser. |
| Caddy Command | Shows or sets the command used to run Caddy. |
| Artwork Path | Chooses where browser artwork is stored. |
| Camera | Chooses the camera used for video broadcasting. |
| Refresh Cameras | Searches again for connected cameras. |
| Video Path | Chooses where live video files are published. |
| Content Type URL | Sets the video type sent to the browser. This can stay unchanged. |
| MP4 Segment size | Changes the length of each small live-video part. This can stay unchanged. |
| Local network list | Shows this computer's available local IPv4 addresses. |
| Refresh | Searches again for local network addresses. |
| Use address | Adds the selected local address to the managed FxServe/Caddy configuration. |
| Remove LAN | Removes the managed local address from the FxServe/Caddy configuration. |

### Audio Recorder

| Control | What it does |
|---|---|
| Output format | Chooses the recording file format. |
| Enable stream switch detection | Lets the recorder react when Windows changes an audio device. |
| PCM audio output format | Uses the normal uncompressed Windows audio format. |
| Disable MMCSS | Disables Windows multimedia priority. Leave this off unless troubleshooting. |
| Don't overwrite existing files | Protects recordings that already have the same filename. |
| Latency | Changes the recorder response delay. The default is suitable for most users. |
| Capture buffer size | Changes how much incoming audio is kept ready for recording. |

## Master deck

| Control | What it does |
|---|---|
| Left and Right faders | Set the main output volume for each side and the level sent to HEOS. |
| Lock | Moves the left and right faders together. |
| Balance | Moves the sound towards the left or right speaker. Double-click to return to the centre. |
| PFL volume | Sets the headphone preview volume. |
| PFL Mute | Silences the headphone preview output. |
| Filename | Sets the name of a new audio recording. RDJ Pro adds the file extension. |
| Device | Chooses the source used by the endpoint recorder. |
| Pre-FX | Records the clean mix before master effects. |
| Post-FX | Records the mix after master effects. |
| Start | Starts or stops the audio recording. |
| Recording and time indicators | Show whether recording is active and how long it has run. |

## HEOS Remote

The main **HEOS** button opens or hides the separate receiver window. Select a
receiver in **Settings**, using **Find HEOS Device** if necessary, then return to
**Console** and click **Stream RDJ**. The checked button requests streaming;
the status and log show connection progress. Click it again to stop streaming.
Closing this window hides it while streaming continues. Exiting RDJ stops the
sender; stopping HEOS streaming leaves RDJ's local playback running.

The receiver hears the Masterdeck mix after Master FX, including RDJ Master
Left/Right volume and balance. PFL/cue is excluded. Select files and playlists
in RDJ's decks and Playlist Editor; the HEOS window has no separate file player,
playlist, seek or loop controls.

**RDJ Master Volume sets the level sent to HEOS; HEOS Remote volume sets the
receiver's listening level.** These sliders do not follow each other. With
centred balance, reducing both RDJ Master faders from 100 to 50 halves the
stream's audio amplitude. At zero the receiver receives silence, regardless of
its volume setting. The receiver's displayed `%` scale is not a linear audio
gain and should not be multiplied by RDJ's percentage. RDJ balance and receiver
balance also act in sequence. HEOS buffering delays audible RDJ fader changes.

The remote also provides zone power, mute, input, balance and bass/treble controls
where supported by the receiver. The elapsed label shows streaming time. HEOS
playback is delayed relative to local playback, so use the local PFL output for
cueing. See the [HEOS integration notes](../HEOS-INTEGRATION.md) for connection troubleshooting.

## Channel deck

Each channel deck plays an audio file or playlist.

| Control | What it does |
|---|---|
| Load | Selects an audio file. |
| Play/Pause | Starts playback or pauses it. |
| Stop | Stops playback and returns to the start. |
| Progress bar | Shows the playback position. Click or drag it to move within the track. |
| Volume | Sets this deck's level in the main mix. |
| Balance | Moves this deck towards the left or right speaker. |
| Pitch | Makes playback slower or faster. Double-click to return to normal speed. |
| Input Gain | Adjusts the level before the deck's effects and volume control. |
| PFL | Sends this deck to the headphone preview. |
| Mute | Silences this deck in the main mix. |
| Auto Cue | Starts playback automatically when the volume fader is moved up. |
| X Fade | Links this deck with one other selected deck. Raising one linked fader lowers the other. |
| Playlist | Opens the playlist choice and starts playlist mode. |
| Previous / Next | Moves to the previous or next playlist item. |
| Loop | Repeats playback. In playlist mode it repeats the playlist. |
| Shuffle | Plays playlist items in a mixed order. |
| EQ | Turns the deck's tone adjustment on or off. |
| EQ Gain | Raises or lowers the selected tone area. |
| EQ Frequency | Chooses the centre of the tone area. |
| EQ Q | Makes the adjusted tone area wider or narrower. |
| BPM and beat light | Show the detected tempo/beat. |
| Status, Played, and Duration | Show the loaded item and playback times. |

X Fade uses relative percentage movement across channel, microphone and loopback decks. If both faders are at zero, raising one leaves the other at zero rather than jumping it to full volume.

## Microphone deck

| Control | What it does |
|---|---|
| On / Off toggle | Green and checked starts the microphone; red and unchecked stops it. |
| Volume | Sets the microphone level in the main mix. |
| Balance | Moves the microphone towards the left or right speaker. |
| Input Gain | Adjusts the microphone level before effects and volume. |
| Mute | Silences the microphone in the main mix. |
| PFL | Sends the microphone to the headphone preview. |
| X Fade | Lets the microphone share linked fader movement with another selected deck. |
| PEQ Gain / Frequency / Q | Adjust the microphone tone area, its centre, and its width. |
| Noise Gate | Turns automatic background-noise reduction on or off. |
| Compressor | Turns automatic control of loud microphone peaks on or off. |
| Echo | Turns the microphone echo effect on or off. |
| Compressor / Echo / Noise Gate tabs | Open the controls for that effect. |
| Signal and clip lights | Show microphone activity and warn when the input is too loud. |

### Noise Gate controls

| Control | What it does |
|---|---|
| Threshold | Sets how loud the microphone must be before it opens. |
| Attack | Sets how quickly it opens. |
| Hold | Keeps it open briefly after speech. |
| Release | Sets how smoothly it closes. |
| Floor | Sets how quiet the microphone becomes while the gate is closed. |

### Compressor controls

| Control | What it does |
|---|---|
| Threshold | Sets when loud-sound control starts. |
| Ratio | Sets how strongly loud sound is reduced. |
| Attack | Sets how quickly the compressor reacts. |
| Release | Sets how quickly it lets go. |
| Makeup | Restores volume after compression. |
| Knee | Makes the start of compression harder or smoother. |

### Echo controls

| Control | What it does |
|---|---|
| Mix | Sets how much echo is heard. |
| Delay | Sets the time between the voice and its echo. |
| Feedback | Sets how many times the echo repeats. |
| Tone | Makes the echo darker or brighter. |
| Spring | Adds a spring-like echo character. |
| Wow Depth | Sets the amount of slow pitch movement. |
| Wow Rate | Sets the speed of that movement. |

## Loopback deck

A loopback deck captures sound from another application running on the same computer.

| Control | What it does |
|---|---|
| Source | Opens the process picker to choose the application to capture. |
| Process name and PID | Show the selected application and its process number. |
| Play/Stop | Starts or stops capturing the selected application. |
| Volume | Sets the captured sound level in the main mix. |
| Balance | Moves the captured sound towards the left or right speaker. |
| Pitch | Makes the captured sound slower or faster. |
| Input Gain | Adjusts the level before effects and volume. |
| PFL | Sends the captured sound to the headphone preview. |
| Mute | Silences the captured sound in the main mix. |
| X Fade | Lets this deck share linked fader movement with another selected deck. |
| PEQ Gain / Frequency / Q | Adjust the captured sound's tone. |
| BPM and beat light | Show the detected tempo and beat. |
| LIVE, format, played time, and status | Show whether capture is active and what it is doing. |

## Process picker

| Control | What it does |
|---|---|
| Search | Filters the application list by name. |
| Active only | Shows applications that are currently producing audio. |
| Audio only | Hides applications without an audio session. |
| System processes | Also shows Windows system processes. |
| Refresh | Updates the process list. |
| Main applications | Lists the main applications that can be captured. |
| Child processes / sessions | Lists separate parts or audio sessions of the selected application. |
| Whole app tree | Captures the selected application and its related processes. |
| Selected Only | Captures only the selected process or session. |
| OK | Uses the selected source. |
| Cancel | Closes the picker without changing the source. |

## Playlist Editor

| Control | What it does |
|---|---|
| Library list | Shows tracks stored in the RDJ Pro library. Double-click a track to add it. |
| Playlist list | Shows the tracks in the selected playlist. |
| Search | Finds library tracks using the entered text. |
| Clear | Removes the search filter. |
| Playlist choice | Chooses the playlist to view or edit. |
| New | Creates a playlist. |
| Delete | Deletes the selected playlist. |
| Add | Adds the selected library track to the playlist. |
| Remove | Removes the selected playlist entry. The audio file is not deleted. |
| Move Up / Move Down | Changes the selected track's place in the playlist. |
| File | Chooses one audio file to add. |
| Scan Folder | Adds supported audio files from a folder and it's sub-folders to the library. |
| Cancel Scan | Stops a folder scan. |
| Clear Library | Removes all entries from the library database. It does not delete audio files. |
| Clear Missing Tracks | Removes library entries whose files can no longer be found. |
| Tag editor | Opens the selected track's tag information. |
| Playlist Duration and Status | Show the total playing time and current action. |

Notes:
- Every change in a playlist will be automatically saved.
- When you need an update for the folders you did scan earlier, select Scan Folder again.  

## Tag Editor

Open **Tag editor** for the selected library track. The dialog reads the file's actual embedded metadata using Windows/Media Foundation and the format-specific tag reader. Artist/title shown here can differ from the library's filename-derived names. Normal library import continues to use its existing filename rules.

1. Check **Path** to confirm which file you are editing.
2. Change only the values you want to replace. Leaving a displayed value unchanged preserves that tag's original representation.
3. Click **OK**. Saving and verification run in the background, so the studio message loop continues to respond. Wait until saving finishes; Cancel and closing are temporarily disabled during this transaction.
4. On success the editor closes and only the library fields you edited are updated. Unrelated library values, track identity, ratings and cue points are preserved.
5. If saving fails, the editor stays open and shows the reason below the fields. Correct the input or file-access problem and retry. **Cancel** leaves unsaved edits and the library record unchanged.

| Control | What it does |
| --- | --- |
| Path | Shows the file being edited; the path is read-only. |
| Artist, Title, Album, Album/Artist, Genre, Composer | Edit the corresponding file metadata. Existing multiple artist/genre/composer values are displayed with semicolons. |
| Comment | Edits the primary file comment. Other ID3 comment descriptions/languages are retained. |
| Year | Whole number 0-9999. Zero or empty clears the year/date tag. Changing the year of an existing full date retains its remaining date/time suffix. |
| Track No, Disc No | Whole numbers 0-65535. Zero or empty clears the number. Existing track/disc totals are preserved where present. |
| BPM | Non-negative tempo. MP4-family files require a whole number 0-65535. Empty clears the value. |
| Key | Musical key, for example `Am`. |
| Gain dB | ReplayGain track gain. A numeric `0` is an explicit zero gain; an empty field removes the value. Album gain and peak tags are retained. |
| OK | Saves edited fields, verifies the result and then updates those library fields. With no edits, the file is not rewritten. |
| Cancel | Closes without applying unsaved edits or changing the library record. |
| Message below the fields | Shows read-only reasons, saving progress and errors. Hover to read a long message in full. |

Read-only fields remain selectable for copying. Windows metadata can be read from additional formats when a suitable handler is installed. Verified preserving writes currently cover ordinary MP3 ID3v1/ID3v2.3/ID3v2.4, native FLAC and non-fragmented M4A/M4B/MP4 files. Unsupported or unusual layouts are read-only, including ID3v2.2, flagged/unsynchronised ID3 layouts and fragmented MP4. Playback support does not by itself mean tags can be edited.

The editor first checks whether the Windows property handler can write every edited field. It works on a temporary copy and accepts that result only when preservation checks pass; otherwise it uses the preserving format writer. Embedded artwork, custom tags, other unedited metadata and media payloads are checked before the original is replaced. MP4 media chunk offsets are retained. Some fast-start MP4 files may grow by one movie-header block on their first edit; playback data is not re-encoded.

If Windows denies replacement because the file is playing or another application holds it open, the message explains the problem. RDJ Pro does not stop a playing deck automatically. Release the file when your broadcast permits, then retry. If another program changes or replaces the file after the editor opens, close and reopen the editor before editing again.

See [File metadata editing](TAG-METADATA.md) for format details, preservation behaviour and troubleshooting.

## Master Effects

Use **3-Band EQ**, **Compressor Limiter**, and **Flanger / Echo** to switch between effect pages.

### 3-Band EQ

| Control | What it does |
|---|---|
| Enable | Turns the master tone control on or off. |
| Low Gain | Changes bass. |
| Mid Gain | Changes middle tones. |
| High Gain | Changes treble. |
| EQ response graph | Shows the requested combined frequency response; bypass shows a flat line. |
| Ramp | Off, Fast (10 ms), Smooth (30 ms, default), or Manual gain transitions. |
| Ramp ms | Sets 0–5000 ms when Manual is selected. |

### Compressor and limiter

| Control | What it does |
|---|---|
| Compressor Enable | Turns automatic control of loud parts on or off. |
| Threshold | Sets when compression begins. |
| Ratio | Sets how strongly loud sound is reduced. |
| Attack / Release | Set how quickly compression starts and stops. |
| Makeup | Restores volume after compression. |
| Auto Makeup | Lets RDJ Pro set the restored volume. |
| Knee | Makes compression begin harder or smoother. |
| RMS Detector | Uses the average sound level instead of short peaks. |
| Limiter Enable | Stops the master output from becoming too loud. |
| Ceiling | Sets the highest allowed output level. |
| Lookahead | Lets the limiter prepare for a peak slightly early. |
| Limiter Release | Sets how quickly limiting stops after a peak. |
| True Peak Enable | Adds extra protection against hidden output peaks. |
| TP Ceiling | Sets the highest allowed true-peak level. |
| Oversample | Sets how carefully true peaks are checked. |

### Flanger / Echo

| Control | What it does |
|---|---|
| Enable | Turns the effect on or off. |
| Delay | Sets the basic delay time. |
| Depth | Sets the amount of movement in the delay. |
| Rate | Sets the speed of that movement. |
| Feedback | Sets how much affected sound is sent through the effect again. |
| Wet | Sets how much affected sound is mixed in. |
| Preset Echo | Loads ready-made echo settings. |
| Preset Flanger | Loads ready-made flanger settings. |
| Set Defaults | Returns the master effects to their standard settings. |

## Media Server Control

### Server page

| Control | What it does |
|---|---|
| Broadcast | Starts or stops the live browser broadcast. |
| Camera | Uses the camera selected in Setup. |
| Static Image | Uses a still image instead of the camera. |
| Preview | Shows the selected video source. |
| Log | Shows broadcast messages and errors. |
| ON AIR | Shows whether a live broadcast is running. |
| LOCKED / UNLOCKED | Shows whether another broadcaster owns the broadcast lock. |
| HEALTH | Shows the general broadcast condition. |
| Broadcast status | Shows whether the browser stream is online. |

### Recorder page

| Control | What it does |
|---|---|
| Filename | Sets the name of the MP4 recording. |
| Video Only | Records video without the loopback content audio. |
| Start | Starts or stops MP4 recording. |
| REC and recorded time | Show whether recording is active and how long it has run. |

### Cast

| Control | What it does |
|---|---|
| Cast device list | Chooses a discovered casting device. |
| Discover | Searches the local network for casting devices. |
| Cast live | Sends the live RDJ Pro stream to the selected device. |
| Stop | Stops casting. |
| Volume | Sets the casting device volume. |
| Mute | Silences the casting device. |
| Cast status | Shows the connection state. |

## Audio Device chooser

| Control | What it does |
|---|---|
| Device list | Shows the available Windows audio devices. |
| Refresh | Updates the device list. |
| OK | Uses the selected device. |
| Cancel | Closes without changing the device. |

## File browser

| Control | What it does |
|---|---|
| Location | Chooses a known local or network location. |
| IPv4 address | Shows the computer address for the selected local or network location. The text can be copied. |
| Path | Accepts a folder or network path. |
| Find | Opens the entered path. |
| File filter | Chooses which file types are shown. |
| Folder list | Shows folders. Double-click to open one. |
| File list | Shows files in the current folder. |
| Preview | Shows a preview when the selected file supports it. |
| Selected file and Duration | Show the current choice and its playing time. |
| OK | Uses the selected file. |
| Cancel | Closes without selecting a file. |

## Background AAC audio

The public broadcast automatically supplies a separate AAC stream for audio-only
listeners, with no extra controls. Browser/PWA playback continues using MP4
fragments. AAC follows broadcast start/stop and Master volume/balance, stays
independent of private HEOS output and retries failures without stopping MP4.
See [background AAC setup and technical notes](../AUDIO-RADIO.md).
