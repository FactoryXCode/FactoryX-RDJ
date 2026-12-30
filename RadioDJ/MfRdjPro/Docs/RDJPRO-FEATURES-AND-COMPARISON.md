# RDJ Pro — Your studio. Your schedule. Your audience.

## Live radio, playlist automation and visual broadcasting in one workspace

Build your music library, prepare your shows, welcome a live presenter and take your programme to the web. **RDJ Pro brings playback, mixing, microphone processing, scheduling, recording and live audio/video broadcasting together in one Windows application.**

Run an ordered playlist sequence or a recurring weekly programme. Give each show its own introduction, presenter name and artwork. See the countdown before a live handover. When an urgent announcement cannot wait, use **DJ break-in** to put the microphone in charge while the music continues silently underneath.

Your audience can follow the broadcast through the companion browser/PWA experience. In the studio or listening room, send the mix to compatible Cast devices or a Denon/Marantz HEOS receiver.

**Prepare the show. Follow the clock. Take the microphone. Keep your audience connected.**

Feature review: **18 December 2026**. This guide describes the current Delphi and FPC Windows sources and the companion web deployment. Hardware, installed codecs, browser capabilities and server configuration determine which optional paths are available in a particular installation.

## RDJ Pro at a glance

| Capability | What it brings to your station |
| --- | --- |
| Up to **16 channel decks** | Space for music, prepared programmes, introductions and other playable audio. |
| Up to **4 loopback decks** | Bring selected applications' audio into the programme. |
| Dedicated microphone deck | Present live with input gain, monitoring and voice effects. |
| Separate master and PFL/cue output | Prepare and monitor sources through headphones. |
| Saved playlist plans | Arrange shows in the order you want. |
| Clock slots and selected weekdays | Build recurring daily and weekly programmes. |
| Live-show handovers | Prepare the presenter with five-minute countdowns in both directions. |
| **DJ break-in** | Give an urgent microphone announcement priority over programme audio. |
| Audio and video broadcasting | Share a camera or still image alongside your programme. |
| Browser/PWA presentation | Deliver your station identity, artwork, stream and listener count through the web deployment. |
| Independent background AAC output | Provide an audio-only listening address alongside the browser broadcast. |
| Chromecast and HEOS output | Reach compatible network receivers. |
| WAV, FLAC and MP4 recording paths | Preserve audio programmes and supported video sessions. |
| Delphi and FPC distributions | Maintain the Windows application with either supported source distribution. |

## 1. A working studio on your desktop

RDJ Pro's deck-based workspace keeps the main programme, microphone and captured application audio within reach.
Choose the deck count your workflow needs, then use individual source controls and a separate master section to shape the mix.

| Supported function | Details |
| --- | --- |
| Multiple channel decks | Configure between 1 and 16 file/playlist players. |
| Multiple loopback decks | Configure up to 4 application-audio capture decks. |
| Microphone input | Enable a dedicated microphone/input device in Setup. |
| Master device selection | Choose the Windows audio endpoint for the main stereo programme. |
| Separate headphone output | Enable PFL/cue and choose its output device. |
| Per-deck monitoring | Route supported decks to PFL without making cue audio part of the public programme. |
| Per-deck level and balance | Adjust sources independently. |
| Input gain | Set the level entering a deck's processing path. |
| Deck mute | Silence a source in the main mix. |
| Master left/right level and balance | Control the programme's final output level. |
| PFL level and mute | Set a comfortable preview level separately. |
| Linked crossfaders | Link supported channel, microphone and loopback deck faders for coordinated level changes. |
| Adjustable audio buffer | Balance responsiveness and buffering for the installed system. |
| Sleep override | Keep the computer awake while RDJ Pro is running when the option is enabled. |
| Modeless utility windows | Work with playlist, planner and receiver controls alongside the studio. The Tag Editor uses a modal dialog with background saving. |

The programme mixer is stereo. The presence of many decks does not imply a separate physical sound-card output for every deck.
Configure and test the master and cue routes you intend to use.

## 2. Playback that puts the presenter in control

| Supported function | Details |
| --- | --- |
| Load an individual file | Select a local or accessible network file for a channel. |
| Playlist playback | Load and play a saved database playlist on a selected channel. |
| Play, pause and stop | Operate the channel transport directly. |
| Position control | View elapsed/duration information and seek within supported files. |
| Previous and next | Navigate playlist entries. |
| Playlist loop | Repeat a playlist when Loop is enabled. |
| Shuffle | Vary playlist order using the channel's shuffle setting. |
| Pitch control | Adjust playback speed on supported decks. |
| Auto Cue | Start playback through the configured fader-start behaviour. |
| BPM and beat indication | Follow the engine's detected tempo and beat information. |
| Parametric tone adjustment | Adjust gain, frequency and Q on supported decks. |
| Automatic track progression | Move through playable playlist entries without treating automatic starts as manual planner overrides. |
| Failure skipping | Skip missing or unreadable entries and continue searching within bounded limits. |
| All-unusable playlist handling | Stop rather than endlessly cycling through failed entries. |

Supported decoding is established by Windows Media Foundation on the actual computer.
A recognised extension alone does not guarantee that its container and audio codec can be decoded.

## 3. Your music library, organised for everyday use

Prepare programmes from a searchable local database rather than repeatedly assembling files from folders.

| Supported function | Details |
| --- | --- |
| Local music database | Store tracks and playlists using SQLite. |
| Folder scanning | Add supported candidate files from a folder and its subfolders. |
| Scan cancellation | Stop a library scan from the editor. |
| Library search | Find tracks in the editor. |
| Playlist creation and deletion | Maintain named playlists independently of their media files. |
| Add and remove entries | Build playlists from library tracks or selected files. |
| Reorder entries | Move tracks up or down. |
| Playlist duration | Review the available duration information. |
| Channel integration | Send prepared content to a selected playback channel. |
| Automatic playlist saving | Retain normal editor changes through the database workflow. |
| Track details | Store available identity, technical and playlist-specific information. |
| File tag editing | Read actual file metadata through Windows/Media Foundation and native readers; edit supported MP3, FLAC and MP4-family tags with verified artwork and unedited-tag preservation. |
| Useful tag fields | Artist, title, album, album artist, genre, composer, comment, year, track/disc number and supported BPM/key/gain fields. |
| File and network browsing | Select local files and accessible network locations through the shared browser. |

The current library reader resolves normal artist/title information from filenames. Do not promise complete automatic embedded-tag import across every format. File tag editing and database metadata are separate operations, and individual tag fields depend on the target format.

## 4. Import playlists with confidence

Bring prepared track lists into RDJ Pro with UTF-8 M3U8 import and export.
Nested lists are expanded into ordinary playlist entries, giving you an editable programme in the database.

| Supported function | Details |
| --- | --- |
| M3U8 import | Create a database playlist from a local UTF-8 playlist file. |
| Append imported content | Expand a selected M3U8 into the current playlist through the loaded-file workflow. |
| Nested playlists | Expand child M3U8 files at their position in the parent. |
| Relative paths | Resolve each entry against the playlist file containing it. |
| Absolute and UNC paths | Accept accessible Windows and network-share paths. |
| Ordered duplicates | Preserve intentional repetitions and entry order. |
| Extended metadata | Use supported `#EXTINF` titles and durations when creating new library entries. |
| Circular-reference protection | Reject recursive parent/child loops. |
| Bounded import | Limit nesting, expanded track count and input size. |
| Transactional changes | Roll back failed database imports. |
| M3U8 export | Write the current ordered playlist as UTF-8 extended M3U8. |
| Safe file replacement | Finish an export before replacing an existing destination. |

**Check the audio before it reaches your audience.** The editor tests whether files contain decodable audio and marks their status visibly.

| Audio status | Meaning |
| --- | --- |
| Ready | A real audio sample was decoded on this computer. |
| Checking… | Background validation is running. |
| Missing file | The referenced file is unavailable. |
| No audio track | The container has no usable audio stream. |
| Unsupported / unreadable | The container, codec or first audio sample could not be decoded. |
| Not checked | No completed result is available yet. |

Opening a database playlist automatically starts background checks, allowing normal editing to continue. **Clean Playlist** removes entries already marked missing, without audio, or unsupported from the selected playlist. It preserves other playlists, shared library tracks and original media files.

Validation checks the first decodable sample; it is not a full-file corruption scan. Reopening the playlist refreshes results after files, connectivity or codecs change. See [M3U8 playlists](M3U8-PLAYLISTS.md) for precise import and validation rules.

## 5. Turn playlists into a programme schedule

RDJ Pro's Planner lets you organise programmes at the playlist level: choose the order, define the time slots and give each show its own identity.

| Supported function | Details |
| --- | --- |
| Saved plans | Create, save, reopen and delete named plans. |
| Editable sequence | Add, apply, remove and reorder entries. |
| Enable/disable entries | Keep an entry in the plan while excluding it from playback. |
| Reuse playlists | Schedule the same source playlist more than once. |
| Untimed sequences | Play enabled playlists in the chosen order. |
| Optional clock slots | Define local start and end times. |
| Start now | Join today's applicable slot in a timed plan; start at the first entry in an untimed plan. |
| Arm schedule | Wait for planned clock times and selected weekdays. |
| Selected weekdays | Repeat timed plans on any chosen combination of Monday through Sunday. |
| Overnight slots | Let a slot end on the following day. |
| Midnight recurrence | Restart a full-day plan at the next selected day's midnight. |
| Late starts | Skip expired slots and select the applicable current entry. |
| Per-entry end policy | Finish the current track or fade at the slot's scheduled end. |
| Fade duration | Set an end fade between 1 and 60 seconds. |
| Repeat to fill | Repeat a short playlist until its allotted slot ends. |
| Introduction bumper | Play a supplied audio introduction before a playlist. |
| Show identity | Publish the show title, presenter/DJ title and artwork for an entry. |
| Plan validation | Check required settings, references and relevant file availability. |
| Status and history | Follow planner activity and reported problems inside the application. |
| Independent running copy | Save plan edits without unexpectedly replacing the active plan's settings. |
| Modeless, topmost planner | Keep scheduling information accessible while using the studio. |

### A schedule that follows the real clock

Suppose your plan contains:

| Show | Start | End |
| --- | --- | --- |
| Early programme | 00:00 | 01:30 |
| Overnight mix | 01:30 | 03:00 |
| Day and evening selection | 03:00 | 00:00 next day |

Starting at **14:10** selects **Day and evening selection**. Its end remains midnight.
It starts the selected playlist's playable content from the beginning; it does not seek fourteen hours into a recording.
If the following weekday is selected, the next daily run begins according to that day's schedule.

The Planner works while RDJ Pro is running. Saved plans must be started or armed again after an application restart.
Clock transitions use the scheduling timer and should not be advertised as sample-accurate synchronisation. See the [complete Planner manual](PLAYLIST-PLANNER.md).

## 6. Make live handovers clear

An automated schedule should tell the presenter what happens next. RDJ Pro places that information in the main window's schedule memo.

| Supported function | Details |
| --- | --- |
| Live-show entries | Reserve a timed live slot without selecting a source playlist. |
| Five-minute start warning | Show **DJ TAKEOVER IN** before a live show begins. |
| Five-minute return warning | Show **PLANNER TAKEOVER IN** before automation resumes. |
| Next-show information | Display the upcoming entry's time and show/DJ identity when supplied. |
| Fixed live start | Stop the automated channel at the live appointment, even if an earlier playlist uses Finish current track. |
| Manual live operation | Let the DJ operate microphone, loopback and RDJ channels during the live slot. |
| Automatic return | Stop microphone capture, loopback capture and manually playing channels at the live deadline before resuming automation. |
| Continuous broadcast | Keep the master output and public broadcast running through the handover. |
| Consecutive live shows | Change show identity at the boundary without unnecessarily stopping shared live input. |
| Internal error reporting | Report handover failures in the schedule memo instead of placing routine planner errors in modal dialogs. |

The live-start warning prepares the DJ; it does not automatically open the microphone. The presenter starts the required live sources.
A failed live-source stop prevents automation from being started over that source.

## 7. DJ break-in: speak when the audience needs you

Traffic information, an urgent venue announcement or a short station message should be easy to deliver.

Click **DJ break-in** on the microphone deck or press **Ctrl+Shift+B** inside RDJ Pro:

1. Programme audio smoothly fades to complete silence.
2. The microphone is started and unmuted as required.
3. The playlist keeps progressing underneath the mute.
4. Automatic planner handovers wait while the announcement is active.
5. The main window shows **DJ BREAK-IN ACTIVE** with elapsed time.
6. Toggle again to restore normal operation.

The microphone's previous running state, mute setting and volume are restored on release.
Programme faders remain in place and PFL/cue is unaffected.
If the same slot still applies, the playlist continues at its current position; if the schedule has moved on, the planner catches up to the applicable entry.

This is a manual toggle with full programme muting, rather than a voice-triggered adjustable ducking system.
It also works without an armed plan. The shortcut is application-local, and break-in does not start the public broadcast by itself.

## 8. Shape your station sound

| Processing area | Supported controls |
| --- | --- |
| Channel and loopback tone | Parametric gain, centre frequency and Q controls. |
| Microphone tone | Parametric EQ controls. |
| Microphone noise gate | Threshold, attack, hold, release and floor. |
| Microphone compressor | Threshold, ratio, attack, release, makeup and knee. |
| Microphone echo | Mix, delay, feedback, tone, spring character and wow settings. |
| Microphone metering | Signal and clipping indicators. |
| Master EQ | Three-band low/mid/high adjustment with response display. |
| EQ transitions | Off, Fast, Smooth and adjustable Manual gain-ramp settings. |
| Master compression | Threshold, ratio, timing, makeup, knee and detector options. |
| Master limiting | Ceiling, lookahead and release settings. |
| True-peak options | True-peak ceiling and oversampling controls. |
| Creative master effects | Flanger/echo controls and presets. |

These are built-in processing controls.
Their availability does not imply a general VST/Winamp plug-in host, automatic loudness matching or a certified broadcast loudness workflow.

## 9. Take the studio to the web

**Let listeners hear the programme and see the studio.** 
RDJ Pro combines programme audio with a camera or static image and publishes a live fragmented-MP4 stream for the companion browser player.

| Supported function | Details |
| --- | --- |
| Live camera source | Select an available supported capture device. |
| Static-image source | Present a still image when a live camera is unnecessary. |
| Local preview | Check the selected source in Media Server Control. |
| H.264/AAC broadcast path | Encode the supported live audio/video path into fragmented MP4. |
| Browser playback | Deliver the supplied fMP4 player through Media Source Extensions. |
| Installable web experience | Use the companion site's manifest/service worker for PWA installation where supported. |
| Programme metadata | Publish show name, DJ name, artist/title and artwork. |
| Live-content metadata | Give operator-entered event/title information priority while loopback capture is active. |
| Listener display | Show the deployment's active-listener count near the website footer. |
| Broadcast ownership | Use the existing ownership/lock mechanisms for the public output. |
| Health and log display | Follow broadcast state, health and reported problems. |
| Remote web publication | Mirror generated files to the configured web-server location, including accessible UNC locations. |
| Web-server choice | Serve the deployment with FxServe or configure Caddy for a broader web setup. |
| HTTPS delivery | Use the configured web server's certificate and HTTPS facilities. |

**The supplied browser-broadcast route does not require Icecast.** RDJ Pro generates the media; FxServe or Caddy delivers the website and live files.
They are companion services and require their own installation and network configuration.

The supplied web assets use FactoryX branding; adapt station identity and public paths for your deployment.
PWA installation, autoplay, background playback and video support depend on the listener's browser/device.
The PWA still uses normal HTTP/HTTPS security rules. A cached application shell is not an offline copy of a live programme.

Listener figures depend on the configured statistics source.
FxServe's listener endpoint and the Caddy/log-based fallback are operational estimates; do not describe them as audited unique audience measurements or assume every receiver path is included.

## 10. Add audio-only listeners and network receivers

| Output | Support and practical benefit |
| --- | --- |
| Public background AAC | The normal public broadcast can automatically provide an additional AAC/ADTS stream. |
| Dedicated audio address | Default direct address: `http://<RDJ-PC-IP>:8098/radio/live.aac`; publish an HTTPS address through the configured server. |
| AAC quality | Current default is 192 kbps stereo, subject to the valid master format and available encoder. |
| Independent audio worker | AAC output has its own queue, encoder and recovery lifecycle alongside fMP4. |
| Private HEOS output | Send the post-FX master programme directly to a compatible Denon/Marantz HEOS receiver. |
| HEOS discovery and controls | Find a receiver and use supported power, input, mute, volume, balance and tone controls. |
| Dynamic EQ control | Toggle supported receiver Dynamic EQ settings; receiver capabilities and state determine tone-control availability. |
| Separate receiver volume | Adjust HEOS listening level independently of RDJ's master faders. |
| Cast discovery | Search for compatible Cast receivers. |
| Live casting | Send the supported RDJ live stream to a selected receiver. |
| Cast control | Stop casting and control supported receiver volume/mute functions. |

HEOS and the background AAC service follow the post-FX programme with RDJ master volume/balance applied.
PFL is excluded. HEOS buffering creates audible delay, so headphones/local cue remain the appropriate route for immediate monitoring.

The current direct AAC server limits simultaneous client connections to **32**. This is a connection limit for that endpoint, not a stated maximum audience for every RDJ Pro delivery route.
Network capacity, proxy behaviour and public deployment design still determine practical audience capacity.

The background AAC stream stops when public broadcasting stops, ownership is lost or video-only mode is selected.
Private HEOS listening remains a separate workflow. See [background AAC](AUDIO-RADIO.md) and [HEOS integration](HEOS-INTEGRATION.md).

## 11. Record the programme you create

| Recording function | Support |
| --- | --- |
| WAV audio | Record through the supported audio-recorder path. |
| FLAC audio | Record lossless compressed audio through the supported writer/encoder path. |
| Pre-FX or post-FX mix | Select the internal-mix recording tap where available. |
| Endpoint source selection | Use the recorder's supported device-source option. |
| Recording filename and folder | Set recording destinations in the application. |
| Overwrite protection | Enable protection for existing recording files. |
| Recording indicators | Follow recording state and elapsed time. |
| MP4 video recording | Use Media Server Control's local video-recorder path. |
| Video-only option | Record without programme audio when selected. |

Recording choices depend on the selected source, format and available Windows encoders. Audio-file recording and MP4 recording are separate application paths; check the selected source and output before a production session.

## 12. Format and platform support

| Area | Current support and boundaries |
| --- | --- |
| Desktop operating system | Windows; the project README specifies Windows 10 22H2 with updates or later. Check feature-specific device/Windows support on the target system. |
| Delphi distribution | Native Windows/VCL application. |
| FPC distribution | Separate Free Pascal/Lazarus Windows application with LFM forms. |
| Current rebuilt targets | 64-bit Windows executables are available for both distributions. |
| Audio foundation | MfPack, Windows Media Foundation, Core Audio and WASAPI. |
| Normal scanner candidates | MP3, WAV, FLAC, M4A, AAC, OGG, WMA, AIF and AIFF. Actual decoding remains codec-dependent. |
| Additional browser filter choices | The shared picker also lists Opus and several video-container extensions; being listed is not a decoder guarantee or proof of folder-scan inclusion. |
| Audio from video files | Play a container's decodable audio stream through an audio deck; flag/skip containers without usable audio. |
| Video playlist playback | Audio-deck support does not mean automatic playback of each playlist file's video picture. |
| Tag-writing targets | MP3, FLAC and supported MP4-family files: M4A, M4B and MP4. Unsafe layouts and other formats remain read-only. See [File metadata editing](TAG-METADATA.md). |
| Playlist interchange | UTF-8 M3U8 track lists; nested input expands to a flattened database playlist/export. |
| M3U8 boundaries | Local/UNC entries; HTTP/HTTPS media entries and HLS `#EXT-X-…` manifests are rejected by this importer. |
| Audio recording | WAV and FLAC through their supported recorder paths. |
| Video recording/broadcast | MP4/fMP4 using the supported H.264/AAC path. |
| Browser/PWA audience | Compatible browsers on desktop/mobile devices; no separate native mobile application is implied. |
| Private receivers | Compatible HEOS and Cast equipment with reachable local-network addresses. |
| Public web service | FxServe or a separately configured Caddy deployment. |
| Database | SQLite; this library workflow does not require a separate MySQL/MariaDB server. |

## 13. RDJ Pro alongside other radio applications

RDJ Pro is a separate application from **RadioDJ**. Similar names do not indicate shared development, compatibility or affiliation.

The following is a feature-positioning comparison, not a performance benchmark.
Competing products may provide additional capabilities through editions, plug-ins or integrations.
**Not listed** means the cited official page does not establish that capability; it does not mean the vendor cannot provide it.
Product links in the column headings identify the sources, reviewed on 18 December 2026.

| Area | RDJ Pro | [RadioDJ](https://www.radiodj.ro/radiodj-features) | [RadioBOSS](https://www.djsoft.net/enu/description_radioboss.htm) | [SAM Broadcaster Pro](https://spacial.com/sam-broadcaster-pro/) | [mAirList](https://www.mairlist.com/en/products/radio-automation/) |
| --- | --- | --- | --- | --- | --- |
| Core workflow | Deck mixing, playlist planning and visual broadcasting | Rotation-driven automation | Automation and programme generation | Internet-radio automation | Live assist and station automation |
| Library/database | Local SQLite | MySQL/MariaDB | Music Library | Categorised media library | mAirListDB; network options |
| Programme planning | Playlist sequences, clock slots, weekdays | Events and rotation | Scheduler and playlist generator | Automated playout | Events and hour/music templates |
| Presenter operation | Microphone, loopback, timed live slots | Manual/automatic advance | Microphone and line input | Dual decks | Configurable players and live assist |
| Prepared speech | Supplied bumper files; microphone recording paths | Voice tracking | Voice tracks | Voice tracking | Voice tracking, edition-dependent |
| Processing | Deck EQ, microphone FX, master dynamics | Processor plug-in | EQ, compressor, VST/Winamp | AGC and multiband processing | Plug-in processing options |
| Conventional stream-server output | Public fMP4/AAC deployment; direct SHOUTcast/Icecast encoding not established | Encoder plug-in | Integrated streaming | Integrated multi-format encoding | Built-in streaming encoder |
| Own browser audiovisual workflow | Camera/still image, fMP4 and companion PWA | Not listed | Not listed | Not listed | Not listed |
| Named HEOS/Cast workflow | Integrated receiver controls/output | Not listed | Not listed | Not listed | Not listed |
| Listener information | Deployment count and public footer display | Reporting listed; listener metric unspecified | Not specified on overview | Real-time listener statistics | Not specified on feature page |
| Advertising workflow | Arrange supplied spots in playlists/plans | Scheduled advertising events | Dedicated advertisement scheduler | Advertising capability mentioned | Advertising scheduler, edition-dependent |
| Studio expansion | Windows capture/mixing and source customisation | Plug-in features | API, user access and plug-ins | Configurable workspaces | Scripting, remote control and console integrations |

### Why choose RDJ Pro?

**Choose RDJ Pro when the combination matters:** playlist scheduling, live presenter handovers, a processed microphone, captured application audio, camera/still-image broadcasting, a supplied browser/PWA deployment and receiver output within the same project family. Its appeal is this connected workflow and the ability to inspect and customise the supplied source distributions.

**RadioDJ** emphasises rotation, scheduled events, database-backed automation and plug-in extensions. RDJ Pro offers a different emphasis through its integrated visual-broadcast and named receiver workflows. This is a fit decision rather than a claim that one has every capability of the other. [Official RadioDJ features](https://www.radiodj.ro/radiodj-features).

**RadioBOSS** presents broader ready-made programme generation, advertising scheduling, reporting and integration tools. RDJ Pro is attractive when the station prioritises live mixing, its handover/break-in workflow and the supplied audiovisual web path. [Official RadioBOSS overview](https://www.djsoft.net/enu/description_radioboss.htm).

**SAM Broadcaster Pro** emphasises internet-radio encoding, listener statistics, automated dual-deck playout and audio processing. RDJ Pro's proposition centres on its combined desktop production, playlist planner, visual web presentation and HEOS/Cast workflows. [Official SAM Broadcaster Pro overview](https://spacial.com/sam-broadcaster-pro/).

**mAirList** offers a substantial broadcast-studio ecosystem, including cue/mix editing, scheduling, scripting and professional console integration, depending on edition. RDJ Pro offers a focused alternative for its particular mix of presentation, playlist planning and browser video delivery. [Official mAirList features and editions](https://www.mairlist.com/en/products/radio-automation/).

### Capabilities to check before replacing an existing system

For stations whose daily operation depends on the following, RDJ Pro's reviewed feature set does not currently establish an equivalent complete workflow:

- Rule-based music rotation with artist/title separation and automatic hour-log generation.
- Advertising contracts, campaign delivery, billing or proof-of-play reporting.
- A dedicated instant-play cartwall.
- A dedicated voice-track recorder and waveform segue/mix editor.
- A general VST/Winamp effects host or direct ASIO routing.
- Direct multi-format SHOUTcast/Icecast source encoding comparable to the products above.
- A general remote-control API, multi-user permission system or professional console-protocol integration.
- A native macOS/Linux studio build or native iOS/Android presenter application.

Prepared advertising audio and spoken introductions can still be placed in RDJ Pro playlists/plans.
That is different from the dedicated production, scheduling or commercial-management systems described above.

## 14. Where RDJ Pro fits particularly well

### An online station with a visible presenter

Prepare playlists, schedule programmes, enable the microphone and show the studio camera or a station image. Publish the show identity and artwork to the companion website while listeners follow the live programme.

### A station combining automated hours and live shows

Let playlist plans cover the automated periods. Give presenters a visible countdown before they take over and before automation returns. Use selected weekdays to repeat the intended programme pattern.

### An event, venue or community broadcast

Mix prepared music with microphone announcements and selected application audio. Use DJ break-in for an urgent message without moving programme faders or pausing the underlying playlist.

### A studio with network listening zones

Keep PFL local for immediate monitoring and send the programme to a compatible HEOS or Cast receiver for a listening area. Account for receiver buffering when placing speakers near the studio.

### A developer-led media project

Use the separate Delphi or FPC distribution to study and adapt the application. Forms, media paths and planner behaviour are available in the source; redistribution and use remain governed by the supplied MfPack agreement.

## 15. Ready-to-use promotional copy

### Short description

**RDJ Pro brings your radio studio together: multi-deck playback, microphone processing, playlist planning, live-show countdowns,
urgent DJ break-in, recording and browser-based audio/video broadcasting.
Prepare your programme, take control live and share your station with listeners online or through compatible HEOS and Cast receivers.**

### Website introduction

**Give your station a programme, a presenter and a picture.**

With RDJ Pro, you can build playlists, arrange recurring shows and switch between automation and live presentation with clear handover information.
Add a camera or station image, publish your show title and artwork, and deliver the broadcast through the companion browser/PWA experience.

Need to speak now? DJ break-in smoothly silences the programme for your microphone while the playlist continues underneath.
Finish the announcement and let the programme return—or let the planner catch up with the current schedule.

From the first prepared playlist to a live show with network listening, **RDJ Pro keeps the main parts of your broadcast within reach.**

### Feature highlights for a brochure

- **Build your studio:** up to 16 channel decks, 4 loopback decks and a dedicated microphone.
- **Prepare the week:** saved plans, clock slots, overnight scheduling and selected weekdays.
- **Make handovers clear:** five-minute warnings before live shows and automation returns.
- **Speak immediately:** microphone break-in with Ctrl+Shift+B.
- **Check before playback:** visible audio validation and selected-playlist cleanup.
- **Bring the picture:** camera/still-image broadcasting and the supplied browser player.
- **Connect more listening paths:** background AAC, compatible HEOS and Cast output.
- **Keep your programme:** WAV/FLAC audio and supported MP4 video recording.

## Further reading and verification

For operating instructions, use the [GUI guide](<RDJPro User Manual.md>), [setup guide](<RDJPro Step-by-Step Setup.md>), [Planner manual](PLAYLIST-PLANNER.md), [M3U8 guide](M3U8-PLAYLISTS.md), [HEOS guide](HEOS-INTEGRATION.md) and [background AAC guide](AUDIO-RADIO.md).

Copyright (c) by FactoryX.

