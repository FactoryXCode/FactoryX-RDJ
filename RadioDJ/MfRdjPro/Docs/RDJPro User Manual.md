 RDJ Pro GUI guide

This guide explains how to use RDJ Pro and what its controls do. It uses the names shown on screen, with worked examples for playlist automation, weekly schedules, live shows and DJ announcements.

> Tip: Move the mouse over a control. Many controls show a short hint.

Start with the section you need:

- [Main window](#main-window) and [Setup](#setup).
- [Playlist Composer](#playlist-editor) for creating and checking playlists.
- [Playlist Planner](#playlist-planner) for sequences and scheduled programmes.
- [Live shows and handover](#scheduled-live-shows-and-handover).
- [DJ break-in](#dj-break-in-for-an-urgent-announcement) for an announcement during music.

## FxServe or Caddy

RDJ Pro can publish its browser broadcast through FxServe or Caddy. FxServe is
the smaller choice made for the RDJ web application and live fMP4 stream. Caddy
is useful when the server also hosts other websites or needs more proxy options.

The setup page keeps the existing **Caddy / json settings** name for
compatibility. The same fields accept FxServe paths. See
[RDJ Web Server Setup](RDJ-Web-Server-Setup.md) for the values.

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
| Planner schedule information | Shows the current programme, its slot end, what is next, live-show countdowns and DJ break-in status. Warnings open the footer when it is hidden. |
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
cueing. See the [HEOS integration notes](HEOS-INTEGRATION.md) for connection troubleshooting.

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
| DJ break-in (Ctrl+Shift+B) | Toggles an announcement: programme music becomes silent while its playlist keeps playing, the microphone takes over, and scheduled handovers wait until release. See [DJ break-in](#dj-break-in-for-an-urgent-announcement). |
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

The Playlist window is titled **Playlist Composer**. Use it to build saved playlists, inspect their tracks and open the Planner. Playlist contents are saved automatically; Planner entries have their own Apply entry and Save controls.

| Control | What it does |
| --- | --- |
| Library list | Shows tracks stored in the library. Double-click a track to add it to the selected playlist. |
| Playlist list | Shows the selected playlist's tracks and Audio Status. |
| Search / Clear | Searches the library or removes the search filter. |
| Playlist choice | Chooses the saved playlist to view or edit. |
| New / Delete | Creates a playlist or deletes the selected database playlist. Media files are preserved. |
| Add / Remove | Adds a library track or removes the selected playlist entry. Removing an entry does not delete its audio file. |
| Move Up / Move Down | Changes a track's place in the playlist. |
| Open File | Chooses a media file or local M3U8 playlist for the available add/load actions. |
| Scan Folder... | Adds supported media from a folder and its subfolders to the library. Scan again to update previously scanned folders. |
| Cancel Scan | Stops a folder scan. |
| Clear Library | Removes the library's database entries; it does not delete media files. |
| Clean Playlist | Removes entries marked missing, no audio or unsupported from the selected playlist only. Wait for audio checks to finish. Library tracks and media files are preserved. |
| Import from M3U8... | Imports a local/UNC UTF-8 track playlist into a new saved playlist. Nested playlists are expanded into ordinary track entries. |
| Export to M3U8... | Writes the current playlist to a UTF-8 M3U8 file. |
| Planner | Shows or hides the separate [Playlist Planner](#playlist-planner). Hiding it does not stop an active plan. |
| Tag Editor | Opens the selected track's tag information. |
| Playlist Duration and Status | Show total playing time, progress and current actions. |

Audio checks start automatically when a saved playlist is loaded and run in the background so the editor stays responsive. Entries may show **Checking...** while the work is in progress. Wait for completion before using Clean Playlist or relying on the result for an unattended show. A video file can be usable for audio playback if it contains audio that Windows can decode; a no-audio or unsupported file cannot supply programme audio.

Importing nested M3U8 files copies their expanded track list into the database; it does not retain live links to the original child playlists. Export again if you want your edits saved back to a file. This import is for local/UNC track lists, not HTTP/HLS streaming manifests. See [M3U8 playlists](M3U8-PLAYLISTS.md) for examples and supported limits.

## Playlist Planner

The **Playlist planner** arranges saved playlists and live shows into a running order. Use it for a simple sequence, a daily timetable, or a schedule that repeats on selected weekdays. Each entry can have its own show name, DJ name, artwork and recorded introduction.

A **playlist** contains tracks. A **plan** contains entries that use those playlists, or reserve time for a live DJ. The same playlist can appear more than once in a plan. Removing a plan entry does not delete the playlist or its music files.

For further examples, see the [separate Playlist Planner manual](PLAYLIST-PLANNER.md).

### Open, hide and stop the Planner

Open **Playlist** from the main window, then click **Planner** below **Clean Playlist** in the Playlist Composer's actions panel. The Planner is a separate window that stays on top. You can continue working in the Composer and the main window while it is open.

**Closing the Planner window does not stop the plan.** The close button, Escape and the Planner toggle hide the window while playback, countdowns and weekday scheduling continue. Open it again with the same toggle.

Use **Stop plan** to cancel automation and future scheduled runs. Closing RDJ Pro stops the planner; saved plans remain available, but you must start or arm one again after restarting the application.

### Prepare your playlists

Create the source playlists in the Playlist Composer before adding them to a plan. Imported `.m3u8` files must first become saved library playlists. Wait for the Composer's background audio checks and resolve missing, unsupported or no-audio entries before scheduling playback.

Choose your audio devices, channel volume and master output as usual. Starting a plan does not set up those devices or start the public broadcast. Test the microphone separately before scheduling a live show or using DJ break-in.

The planner uses the selected channel's shuffle setting. Turn shuffle off there when you want the playlist's saved track order.

### The top controls

| Control | How to use it |
| --- | --- |
| Plan list | Opens a saved plan for viewing or editing. |
| Name box beside the plan list | Names the plan being edited. Use a name you will recognise, such as `Weekday radio`. |
| New | Starts a new plan. Save a draft first if you want to keep it. |
| Save | Stores the plan, its entries, mixer channel and selected weekdays. |
| Delete | Deletes the saved plan after confirmation. Source playlists and media files remain. This does not cancel an already running copy. |
| Check plan | Checks the entry settings, playlist references and the presence of bumper/artwork files. Read the result in the status area. |
| Mixer Channel | Chooses the channel used for playlist automation and bumpers. |
| Start now | Joins today's current slot in a timed plan, or starts the first enabled entry in an untimed sequence. |
| Arm schedule | Watches the local clock and runs the plan at its scheduled times and on its selected weekdays. |
| Stop plan | Cancels the active plan and future runs. During automation it stops the planned channel. During a live slot it leaves live sources under the DJ's control. |
| Skip entry | Leaves the current entry and advances. A future timed entry still waits for its own start. Between recurring runs, it skips the pending run. |
| Refresh playlists | Reloads the saved playlist choices after you have created or changed playlists in the Composer. Reselect the intended playlist afterwards. |
| Repeat on: Mon–Sun | Selects which weekdays repeat a timed plan. These buttons do not repeat tracks within a playlist. |

**Check plan is not a full audio-playback test.** A successful result does not guarantee that every track can be decoded or that a network file will remain reachable. Check the source playlists' Audio Status and test the audio output as well.

The grid shows the plan's running order and settings. Select a row to edit it in the fields below; the selected row is not necessarily the entry currently playing. Read the status and history to follow playback.

### Entry settings

| Control | What to enter |
| --- | --- |
| Entry type | **Playlist** for recorded automation, or **Live show** for a reserved live period. |
| Saved library playlists | The playlist to use for a Playlist entry. A Live show does not need one. |
| Start / End | Both clock times, in 24-hour `HH:MM` format, or both blank for an untimed playlist. |
| End policy | **Finish current track** or **Fade at exact end time**, separately for each Playlist entry. |
| Fade seconds | A number from 1 to 60. Used by the fade policy; keep a valid value even with the finish-track policy. |
| Show title | The show name to publish when this entry begins. Blank keeps the existing name. |
| DJ / host title | The DJ or host name to publish. Blank keeps the existing name. |
| Introduction bumper | An optional recorded audio file played before this entry's playlist. Use its **Browse...** button. |
| Artwork | An optional show image. Use its **Browse...** button. Blank keeps the current artwork. |
| Enabled | Includes this entry in the plan. Turn it off to retain the row without playing it. |
| Fill | Repeats a playlist if it finishes before its timed slot ends. Its bumper plays once per entry. Fill has no effect on untimed playlists. |
| Add entry | Appends a new row using the current fields. It does not replace the selected row. |
| Apply entry | Updates the selected row with your edited fields. |
| Remove entry | Removes the selected row from this plan only. |
| Move up / Move down | Changes the row's position in the sequence. |

Use **Apply entry** after changing an existing row, then **Save** to store the plan. Selecting another row or saving also applies pending changes to the selected entry, but applying explicitly makes it easier to check the grid.

Show information changes when the bumper starts, or when the playlist starts if there is no bumper. It uses RDJ Pro's normal metadata publication, including the PWA when broadcasting is configured. These fields do not change music-file tags or generate spoken announcements: the bumper must be an actual audio recording.

### First example: play two playlists in order

1. Prepare saved playlists called `Warm-up` and `Main show` in the Composer.
2. Open the Planner, click **New**, and name the plan `Evening sequence`.
3. Select **Mixer Channel**, for example Channel 1.
4. Choose **Playlist** as the entry type and select `Warm-up`.
5. Leave Start and End blank. Keep **Enabled** on and click **Add entry**.
6. Select `Main show`, leave both times blank and click **Add entry** again.
7. Check the grid order. Use **Move up** or **Move down** if necessary.
8. Click **Save**, then **Check plan**. Correct any reported problem.
9. Click **Start now**.

The planner plays Warm-up once, then Main show once, then completes. No weekdays or times are needed for this example. **Fill** does not turn an untimed sequence into an endless loop.

### Time slots and the local clock

Use times such as `01:00`, `14:10` and `23:45`. The equivalent `01.00` format is accepted, but `HH:MM` is easiest to read consistently. Enter both Start and End, or leave both blank for an untimed Playlist entry. Equal start/end times are invalid; use several slots to cover a whole day.

An end earlier than the start means the next day. For example, `23:00`–`01:00` lasts two hours, and `03:00`–`00:00` ends at the coming midnight. Keep the rows in their intended chronological order. Overlapping timed entries are rejected when starting a timed plan.

For predictable clock scheduling, give every enabled entry a time slot. When a plan contains time slots, its first enabled entry must be timed. An untimed playlist otherwise finishes before the next entry begins; a scheduled live-show appointment still takes priority at its fixed start.

### Start now and Arm schedule

| Your intention | What to choose |
| --- | --- |
| Play an untimed sequence from its first entry | **Start now**, with both times blank on every enabled entry. |
| Join the current part of today's timetable immediately | **Start now**, with timed entries. |
| Follow the timetable and weekday selection from the first run | **Arm schedule**. |

Both buttons save and validate the current plan. Stop an active plan before starting or arming another one.

For a timed plan, **Start now follows today's clock**. It skips slots that have ended and joins the one currently in progress. The selected playlist starts from the beginning of its playable content, including its bumper if set; the planner does not seek to where a track might have been if the show had started earlier. Its scheduled end stays unchanged.

**Start now starts today's run even when today is not checked in Repeat on.** Any later daily runs follow the checked weekdays. **Arm schedule respects the weekday selection from the first run.** If the next entry is in the future, the planner waits; arming does not immediately replace existing channel playback while waiting for that first start.

With no weekdays selected, a timed plan is a single run anchored to today. If all its slots have already ended, it completes rather than automatically waiting until tomorrow.

### Daily schedule example: starting at 19:00

Create these entries in order:

| Order | Playlist | Start | End | Suggested settings |
| --- | --- | --- | --- | --- |
| 1 | Nightshow | 00:00 | 01:30 | Enabled, Fill, Fade at exact end time |
| 2 | Early mix | 01:30 | 03:00 | Enabled, Fill, Fade at exact end time |
| 3 | Underground | 03:00 | 00:00 | Enabled, Fill, Fade at exact end time |

Apply the entry settings, save the plan and run **Check plan**. At **19:00**, **Start now** starts Underground, not Nightshow. Underground's slot still ends at midnight.

To restart with Nightshow at the coming midnight, check the **next weekday** in Repeat on and leave the plan running. For example, if it is Thursday evening and **Fri** is checked, Friday's Nightshow starts at `00:00`. You do not need to click Arm schedule after Start now.

If Friday is unchecked but a later day is selected, the planner waits for that selected day's first slot. If no weekdays are selected, it completes after today's run. A plan whose first slot starts at `09:00` waits until `09:00`; selecting a day does not move that first slot to midnight.

### End policy, Fill and gaps

**Finish current track** allows the track playing at a slot's end to finish before advancing. The next entry can therefore begin late. Later entries retain their original clock times; an entry whose end has already passed may be skipped.

**Fade at exact end time** fades the planned channel during the configured final seconds, stops it at the slot's end and advances. Use it on the last entry when you need the midnight restart to occur at midnight. The transition follows the application timer rather than sample-accurate synchronisation.

**Fill** repeats a short playlist within its slot. It does not replay the bumper on each repeat and does not select future weekdays. Without Fill, a playlist may finish early; the planned channel can be silent until the next entry's start. A bumper counts against its own entry's slot, and starting late does not extend that slot.

The playlist end policy affects the planned channel. A scheduled live show's fixed start can interrupt it even when **Finish current track** is selected.

### Weekday recurrence and overnight shows

Select any combination of **Mon**, **Tue**, **Wed**, **Thu**, **Fri**, **Sat** and **Sun**, save, then start or arm the timed plan. After one run finishes, the planner waits for the next selected day.

The selected weekday is the day the run starts. A Monday `23:00`–`01:00` show belongs to Monday's run, including its continuation after midnight. Tuesday does not need to be selected just for that continuation.

Keep RDJ Pro running and the computer awake. Recurrence does not launch RDJ Pro, wake the computer, or restore an armed state after an application restart. After restarting, load the saved plan and start or arm it again.

### Scheduled live shows and handover

A **Live show** row reserves time for the DJ while leaving the schedule active. It needs both times, but no playlist. Its playlist, bumper, Fill and end-policy controls are disabled. The live slot always has a fixed deadline.

For example, arrange a playlist before `19:00`, a Live show from `19:00` to `20:00`, and a Playlist entry starting at `20:00`:

1. Choose **Live show**, enter `19:00` and `20:00`, and fill in the show name, DJ name and optional artwork.
2. Click **Add entry** and put it in the correct grid position.
3. Add the returning Playlist entry at `20:00`, with its desired end time, Fill and end policy. Give it a bumper if wanted.
4. Save, check, and start or arm the plan. Prepare the microphone or loopback source using the normal controls.

The main window's **Planner schedule information** box shows the current show, its end time and what is next. During a handover warning, the footer opens automatically if hidden. Read this box even when the Planner window is closed.

| Warning | What it means |
| --- | --- |
| DJ TAKEOVER IN 05:00 | A scheduled live show begins in five minutes. Prepare the live sources. |
| PLANNER TAKEOVER IN 05:00 | The live slot ends in five minutes and automation will take over. Finish the live show by the displayed deadline. |
| LIVE HANDOVER IN | Another live show follows immediately. Prepare for the next show's identity without cutting the shared live input. |
| LIVE SLOT ENDS IN | The live slot is ending with no following planned entry. |

The countdowns show minutes and seconds remaining and update as the deadline approaches. Starting the schedule with two minutes remaining shows approximately `02:00`, rather than a new five-minute grace period. They are information displays, not confirmation requests.

At **18:55**, the example warns **DJ TAKEOVER IN 05:00**. At **19:00**, the planner stops its automated channel and publishes the live show's information. The DJ then operates the microphone, loopback and manual channel playback. **The planner does not switch on those live inputs automatically.** A preceding track's finish-track policy does not postpone this live start.

At **19:55**, it warns **PLANNER TAKEOVER IN 05:00** and identifies the next programme. At **20:00**, it automatically stops microphone capture, loopback capture and manually playing RDJ channels, then starts the returning playlist or its bumper. This affects the live audio sources, not just the planned channel. The master output and public broadcast remain running.

If the next entry begins later, live sources still stop at the live deadline and the planner waits. If there is no next entry or recurring run, it stops those sources and completes. An immediately consecutive Live show changes the show identity while keeping the shared live input running.

During a live slot you may operate the planner's channel manually without cancelling its scheduled return. **Stop plan** during that slot cancels the future takeover and leaves live audio under DJ control. **Skip entry** can end the live slot early; leaving live for automation stops the live sources immediately, even when the next timed entry must wait.

If a live source cannot be stopped, the planner reports the problem and stops the plan rather than starting automation over it. Resolve the message before rearming.

### DJ break-in for an urgent announcement

Use **DJ break-in**, rather than stopping the plan, for traffic information or another short announcement during automation. The toggle is beside the microphone deck's On/Off control. The shortcut is **Ctrl+Shift+B** while working in RDJ Pro.

1. Configure and test the microphone in Setup first.
2. Click **DJ break-in (Ctrl+Shift+B)** or press the shortcut once.
3. Wait for **BREAK-IN ACTIVE** on the microphone deck and **DJ BREAK-IN ACTIVE** in the main schedule box, then speak.
4. Click or press it again to finish. It is a toggle, not a hold-to-talk key.

Programme music fades fully silent while the microphone takes over. The current playlist continues playing underneath the mute; it is not paused. Programme faders remain in place and cue/PFL is unaffected. On release, programme audio returns and the microphone's previous running, mute and volume settings are restored. An off or muted microphone is temporarily started or unmuted; a zero volume is temporarily raised so the announcement can be heard. Use the break-in toggle to end the announcement; normal microphone On/Off and Mute are disabled during it.

The plan remains armed, but automatic handovers wait until break-in is released. The schedule clock keeps running:

- If the same slot still applies, the playlist is heard at its current position.
- If a slot ended during the announcement, release follows the current applicable slot and skips expired ones. A newly selected playlist starts at its beginning, with its configured bumper.
- If a live deadline passed, release carries out the normal return to automation and stops live sources.
- Changing the planned channel's transport or loading another source during break-in makes the planner reload its applicable playlist on release. Leave those controls alone to keep its playback position.

**Skip entry** does not advance the plan during break-in; release the announcement first. **Stop plan** cancels the schedule but leaves the announcement active; release the break-in toggle separately to restore normal audio.

The main schedule box shows the announcement's elapsed time and gives it priority over handover warnings. Closing the Planner does not end break-in. Closing the microphone deck releases it. Break-in also works without an armed plan, and it does not start a public broadcast or create a schedule.

### Save changes, monitor playback and handle problems

The status line and recent history explain waits, playing entries, bumpers, skipped slots, completion and errors. The main window's schedule box is useful while the Planner is hidden. Validation and playback errors appear within the application rather than in a separate error dialog; delete/discard confirmations still ask for a decision.

A running plan uses a copy of the settings it started with. Editing and saving a plan does not change that active copy. To use revised entries, times, weekdays, titles or bumpers, stop the plan and start or arm the saved version again. Its source playlists are referenced separately and loaded as playback starts them, so prepare those before unattended use.

During playlist automation, using the planned channel's own transport or loading another source releases planner control and cancels future runs. For an announcement that should preserve the schedule, use DJ break-in instead. Live slots and active break-ins have the exceptions described above.

| Problem | What to check |
| --- | --- |
| A playlist is not in the list | Save it in the Composer, click Refresh playlists and select it again. |
| An entry will not save or start | Supply a plan name, mixer channel, enabled entries and valid times. Resolve the displayed error; stop another active plan first. |
| Starting at 19:00 skips earlier playlists | This is expected for a timed plan. It joins today's current slot. Use blank times for a sequence that must begin at row 1. |
| There is silence before the next slot | Check Fill, the playlist's playable content, its duration, and channel/master levels. A future slot waits for its start. |
| The next show begins late | Check Finish current track and untimed entries. A late start does not move later deadlines. |
| The first playlist does not return at midnight | Check the next weekday is selected, the first slot starts at 00:00 and the plan is still active. The last track may run over with Finish current track. |
| Old show names or artwork remain | Blank entry fields retain existing values. Set the intended identity on each relevant row. |
| A saved edit is not heard | Stop, then start or arm again to use the saved plan settings. |
| The plan stopped after a deck action | Manual control of its channel during automation cancels the plan. Start or arm it again when ready. |
| The schedule is inactive after restarting RDJ Pro | Saved plans are retained, but you must start or arm one again. |

Before leaving a plan unattended, check the enabled order, selected channel, slot boundaries, Fill, end policies, weekdays, file availability and audio status. Apply edits, save, run Check plan, test the output and broadcast, then read the status to confirm the intended entry or next start. Keep RDJ Pro running and the computer awake.


## Tag Editor

| Control | What it does |
|---|---|
| Path | Shows the audio file being edited. |
| Artist | Sets the performer name. |
| Title | Sets the track title. |
| Album | Sets the album name. |
| Album/Artist | Sets the main artist for the complete album. |
| Genre | Sets the music style. |
| Composer | Sets the composer name. |
| Comment | Stores a free-text note in the file tags. |
| Year | Sets the release year. |
| Track No | Sets the track number. |
| Disc No | Sets the disc number. |
| BPM | Sets the track tempo. |
| Key | Sets the musical key. |
| Gain dB | Stores a playback gain value. |
| OK | Saves the changed tags. |
| Cancel | Closes without saving changes. |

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
See [background AAC setup and technical notes](AUDIO-RADIO.md).
