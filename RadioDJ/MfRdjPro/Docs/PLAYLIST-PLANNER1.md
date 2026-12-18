# RDJ Pro Playlist Planner — User Manual

This guide explains the **Playlist planner** window (`frmPlaylistPlanner`). For the main RDJ Pro controls, audio outputs and broadcasting settings, see the [RDJ Pro User Manual](:/0295bc050c3f479bb6d09e56eb065606).

The planner lets you arrange existing playlists and timed live shows into a sequence. You can start that sequence immediately, schedule it by the clock, or repeat it on selected weekdays. Each entry can have its own introduction recording, show title, DJ name and artwork.

## 1. Before you begin

Create and save the playlists you want to use in the Playlist Editor. Check that their audio files are available and playable. If you import an `.m3u8` file, import it into the playlist library first; the planner selects database playlists. See [M3U8 playlists](:/3e081cf748dc420cabaf1cf40537120d).

Set up the channel, sound output and volume in RDJ Pro as usual. The planner uses those settings. Starting a plan does not start a public broadcast or configure your audio devices.

The following terms are used throughout this guide:

| Term | Meaning |
| --- | --- |
| Playlist | A saved collection of tracks in the RDJ Pro library. |
| Plan | A saved, ordered list of playlists and their playback settings. |
| Entry | One row in a plan. The same playlist can appear in several entries. |
| Time slot | An entry's start and end times. |
| Live show | A timed entry that suspends automation and hands control back at its deadline. |
| Bumper | A recorded audio introduction played before an entry's playlist. |
| Armed | The planner is watching the clock and will start when the schedule requires it. |

A plan refers to your playlists; it does not make separate copies of their tracks. Removing an entry or deleting a plan does not delete the source playlists or media files.

## 2. Open the planner

1. Open the **Playlist Editor**.
2. Click the **Planner** toggle in the actions panel, directly below **Clean Playlist**.

The planner stays on top, and you can continue using the editor while it is open.

The window contains four main areas:

- **Top controls:** choose or name a plan, select its channel, save it and control playback.
- **Repeat on:** choose the weekdays for recurring schedules.
- **Sequence grid and entry settings:** review the order and edit the selected entry.
- **History and status:** see what the planner is actually doing.

**Close**, the title-bar **X**, Escape, or switching the **Planner** toggle off hides the window. **Hiding it does not stop playback or cancel a schedule. Use Stop plan for that.**

## 3. Your first plan: play two playlists in order

For this example, assume you already have playlists called `Warm-up` and `Main show`.

1. Click **New**. If prompted about unsaved changes, keep them by cancelling and saving first, or confirm that you want to discard them.
2. Replace `New plan` in the name box with a useful name, such as `Evening sequence`.
3. Choose the playback channel, for example **Channel 1**. Playlist playback uses this channel. Automatic takeover after a live slot also stops the live audio sources described in section 12.
4. In the entry settings, keep **Entry type** set to **Playlist** and select `Warm-up` from the playlist list.
5. Leave **Start** and **End** blank. Keep **Enabled** checked.
6. Leave the bumper, show title, DJ title and artwork blank for this first test.
7. Click **Add entry**. `Warm-up` appears in the grid.
8. Select `Main show` in the playlist list. Leave both times blank and click **Add entry** again.
9. Check that the grid shows `Warm-up` first and `Main show` second.
10. Click **Save**, then **Check plan**. Resolve any reported problems.
11. Click **Start now**.

The planner plays `Warm-up`, then `Main show`, then completes. With no time slots, **Repeat playlist to fill time slot** has no effect: each playlist finishes once before the planner moves on.

The channel's existing shuffle setting still applies. If you want tracks in playlist order, turn shuffle off on that channel before starting.

## 4. Add, change and arrange entries

Click a row in the grid to load its settings into the fields below it. Edit those fields rather than typing directly into the grid.

| Control | What it does |
| --- | --- |
| **Entry type** | Choose **Playlist** for automation or **Live show** for a timed live slot. |
| **Add entry** | Appends a new row using the current entry settings. It does not replace the selected row. |
| **Apply entry** | Updates the selected row with the settings you have edited. |
| **Remove entry** | Removes the selected row from this plan only. |
| **Move up / Move down** | Moves the selected entry one position in the sequence. |
| **Enabled** | Includes the entry in playback when checked. Uncheck it to keep the entry in the plan but skip it. |
| **Refresh playlists** | Reloads the available playlists from the library, useful after creating a playlist in the editor. Reselect the intended playlist afterwards. |

Selecting another row or saving also applies the selected row's pending field changes. Using **Apply entry** explicitly makes it easier to check your work in the grid.

To add a variation of an existing entry, select that row, change the settings and click **Add entry**. This creates another row with those settings. Use **Apply entry** instead when you mean to change the existing row.

The grid shows the playback order, enabled state, playlist, times, transition, bumper, show title, DJ title and artwork. The selected row is the row you are editing; it is not necessarily the entry currently playing. Use the status and history to follow playback.

### Save and reopen a plan

Click **Save** to store the plan. To reopen one, choose it from the saved-plan list at the top of the window. The separate name box names the plan you are editing.

**New** starts a fresh plan. Choosing another saved plan or starting a new one asks whether to discard unsaved changes when necessary.

**Delete** asks for confirmation and removes the selected saved plan. It preserves playlists and media files. Deleting a saved plan does not cancel an already running copy; stop playback separately with **Stop plan**.

## 5. Add an introduction and show information

Bumpers apply to **Playlist** entries. Live entries publish their show information when the live slot begins; their bumper field is disabled.

Select the entry you want to introduce, then fill in any of these fields:

| Field | How to use it |
| --- | --- |
| **Introduction bumper (optional audio file)** | Click its **Browse...** button and choose a playable audio recording. It plays before this entry's playlist. |
| **Show title (blank keeps current)** | Enter the name of the show to publish when this entry starts. |
| **DJ / host title (blank keeps current)** | Enter the DJ or host name. |
| **Artwork (blank keeps current)** | Click its **Browse...** button and select the show image. |

Click **Apply entry**, then **Save**.

For example, the `Main show` entry could use `Tonight's Mix` as its show title, `DJ Alex` as its host title and a recorded `Tonight's Mix intro` as its bumper.

Show information changes when the bumper starts, or when the playlist starts if there is no bumper. RDJ Pro publishes it through its existing broadcast metadata system, including the PWA when broadcasting is configured.

Blank title or artwork fields **keep the current values**. They do not clear them. If each show needs its own identity, fill in those fields on every relevant entry.

The text fields do not generate spoken announcements. Record or obtain an introduction audio file if you want listeners to hear one. These settings also do not edit the tags inside your music files.

## 6. Choose immediate playback or clock scheduling

| Choice | What happens |
| --- | --- |
| **Start now** | Timed plans join today's current slot and then repeat on selected weekdays. Untimed plans begin at the first enabled entry and run once. |
| **Arm schedule** | Uses the computer's local date and time. Waits for scheduled starts and repeats on selected weekdays, if any. |

Both buttons save the current plan and check its references before starting. You must stop an active plan before starting or arming another one.

### Entering times

Use the 24-hour format **HH:MM**, such as `01:00`, `09:30` or `23:45`. Include the leading zero. The equivalent `01.00` format is also accepted.

- Leave **both** time fields blank for an untimed entry.
- Enter **both** times for a timed entry.
- Start and end cannot be the same.
- An end time earlier than the start means the slot continues past midnight: `23:00` to `01:00` lasts two hours.

For a plan containing enabled time slots, the first enabled entry must have a time slot, including when using Start now. Give every entry a time slot when you need predictable clock-based changes. An untimed playlist entry normally finishes before the next playlist starts. A scheduled live-show appointment takes priority at its fixed start time.

### What time slots mean with Start now

For a plan with time slots, **Start now** follows today's local clock and joins the entry whose slot is currently active. It skips entries whose slots have ended. It does not restart the day from the first playlist or turn the clock times into new durations.

For example:

| Entry | Start | End |
| --- | --- | --- |
| First playlist | 00:00 | 01:30 |
| Second playlist | 01:30 | 03:00 |
| Third playlist | 03:00 | 00:00 (next day) |

Clicking **Start now** at **19:00** starts the **third playlist** and keeps its end at the coming midnight. It starts that playlist from the beginning of its playable content; it does not seek to an imagined position sixteen hours into the show. If the entry has a bumper, that introduction plays first.

If the next slot has not started yet, the planner waits for its start. With no weekdays selected, the plan completes after today's run. With weekdays selected, it stays active and waits for the next selected day after today's run. **Start now** starts today even when today is not checked; subsequent runs follow the checked weekdays. **Arm schedule** follows the weekday selection from the first run.

For a plan with no enabled time slots, **Start now** starts at the first enabled entry and plays the sequence in order. Leave both time fields blank on every entry when that is what you want.

The bumper belongs to its entry and counts against the remaining slot time. Starting late does not extend the entry's scheduled end.


### What time slots mean with Arm schedule

With **Arm schedule**, `01:00`–`02:00` means those actual local clock times. A later slot whose start rolls past midnight belongs to the following day.

With no weekdays selected, the first slot is anchored to **today** and the plan runs once. If all its slots have already ended, it completes rather than waiting until tomorrow. Select a weekday when you want a future recurring run.

Arming a future start leaves existing channel playback alone until the planned entry begins. A slot that has already ended is skipped. A slot that is still in progress can start late; missed earlier slots are not replayed.

Keep the rows in the intended chronological order. Overlapping time slots are rejected when starting a scheduled plan.

## 7. Decide how each time slot ends

Choose the end policy separately for each entry, then click **Apply entry**.

| Setting | Result |
| --- | --- |
| **Finish current track** | Lets the file playing at the slot's end finish, then advances. The next entry can start late. |
| **Fade at exact end time** | Fades during the final configured seconds, stops at the slot's end and advances. |
| **Fade seconds** | Sets the fade length, from 1 to 60 seconds. Keep a valid number here even when using the finish-track policy. |
| **Repeat playlist to fill time slot** | Restarts a playlist that ends before its slot ends. The bumper plays once per entry, not on each playlist repeat. |

The fade uses RDJ Pro's scheduling timer; do not treat it as sample-accurate synchronization. It affects the planned channel, leaving other channels' gains alone.

When **Repeat playlist to fill time slot** is unchecked, a short playlist ends early. The next scheduled entry still waits for its own start time, so the planned channel can be silent in between.

Later scheduled slots retain their original end times even if an earlier track runs over. A later slot may therefore be shorter, or be skipped completely if its end has passed. A bumper is also subject to its entry's end policy if it lasts through the slot boundary.

### Example: two one-hour shows


| Order | Playlist    | Start | End   | Suggested transition   | Live show                |
| ----- | ----------- | ----- | ----- | ---------------------- | ------------------------ |
| 1     | Night Mix   | 01:00 | 02:00 | Fade at exact end time | Optional Night Mix intro |
| 2     | Early Hours | 02:00 | 03:00 | Finish current track   | Early Hours intro        |




| Order | Playlist | Start | End | Suggested transition | Live show | A timed entry that suspends automation and hands control back at its deadline. |
| Bumper |
| --- | --- | --- | --- | --- | --- |
| 1 | Night Mix | 01:00 | 02:00 | Fade at exact end time | Optional Night Mix intro |
| 2 | Early Hours | 02:00 | 03:00 | Finish current track | Early Hours intro |

Enable **Repeat playlist to fill time slot** on both rows. Set each row's show details, apply the edits, save, then arm the schedule before 01:00.

At 02:00, Night Mix finishes its fade and the Early Hours bumper begins. That bumper is part of the second hour. At 03:00, Early Hours finishes its current track and the plan completes, unless weekday recurrence is enabled.

## 8. Repeat on selected weekdays

1. Create a timed plan and select its playback channel.
2. In **Repeat on**, check the required days: **Mon**, **Tue**, **Wed**, **Thu**, **Fri**, **Sat** and/or **Sun**.
3. Click **Save** and **Check plan**.
4. Click **Arm schedule** to follow the selected weekdays from the first run, or **Start now** to join today's slot and then repeat on the selected weekdays.
5. Read the status and history to confirm the next run.

For example, a plan starting at `09:00` with **Mon**, **Wed** and **Fri** selected runs on those days. After each run, the planner remains armed and waits for the next selected day.

### Midnight restart after Start now

Using the three-entry example above, suppose it is **Thursday at 19:00** and **Friday is checked** in **Repeat on**:

1. Click **Start now**. The planner starts playlist 3, whose slot is `03:00` to `00:00`.
2. Leave the plan running. You do not need to click **Arm schedule** afterwards.
3. At the coming midnight, Friday's plan starts again with playlist 1, whose slot is `00:00` to `01:30`.
4. It then follows the remaining entries and continues on subsequent selected weekdays.

**Start now** can start Thursday's run even if Thursday is not checked. The weekday checkboxes control the runs after today's run. **Arm schedule** respects the selected weekdays from the first run instead.

| Weekday selection | What happens when Thursday's run ends |
| --- | --- |
| Friday is checked | Friday's first entry starts at its scheduled time: midnight in this example. |
| Friday is not checked, but a later day is checked | The planned channel stops after the current run and waits for that selected day's first scheduled entry. |
| No weekdays are checked | The plan completes after today's run and does not restart automatically. |

A midnight restart requires the first entry to start at `00:00`. If it starts at `09:00`, the planner waits until `09:00` on the next selected day.

For a midnight cutoff, choose **Fade at exact end time** on the last entry. **Finish current track** lets the last track finish first, so playlist 1 may start after midnight. Later entries retain their original clock times.

Keep RDJ Pro running and the computer awake. Closing the Planner window leaves recurrence active; **Stop plan**, manual control of its channel outside live slots and DJ break-ins, or exiting RDJ Pro cancels it. After restarting RDJ Pro, start or arm the plan again.


The selected weekday is the day the plan **starts**. For a Monday `23:00`–`01:00` show, select **Mon**. Its continuation after midnight belongs to that Monday run; you do not need to select Tuesday for it.

Clear all weekdays for a single clock run anchored to today. For timed plans, both **Start now** and **Arm schedule** keep the selected weekday recurrence active. Untimed sequences started with **Start now** run once.

RDJ Pro and the computer must remain running and awake. Recurrence does not launch RDJ Pro or wake the computer. After restarting RDJ Pro, reopen the saved plan and click **Arm schedule** again.

If the computer misses a whole run, the planner skips it. If part of a run is still current, it can join the remaining schedule. Check the history after a late start or interruption.

## 9. Monitor, skip and stop playback

Read the status line and history for waits, bumper starts, playlist starts, skipped slots, errors and completion. During recurrence, they also show the next run. History is a recent in-memory activity list, not a permanent log of every show.

| Action | Effect |
| --- | --- |
| **Skip entry** | Advances to the next planned entry. A future timed entry still waits for its start. Between recurring runs, it skips the pending occurrence and waits for the following selected day. |
| **Stop plan** | Cancels future scheduled runs. During playlist playback it also stops the controlled channel; during a live show it leaves live audio under manual control. |
| **Close**, **X**, Escape or Planner toggle off | Hides the planner. Playback and armed schedules continue. |
| Use the planned channel's own transport or load another track/playlist there | During automation, releases planner control and cancels future runs. During a live slot the schedule stays active. During DJ break-in it stays armed and reloads the applicable playlist on release. |

Use the planner's controls to manage the planned sequence. During a live slot you can operate the audio sources manually, but automatic takeover stops those sources at the live deadline.

### Errors and status messages

Planner errors appear in the status area inside the Planner window, with the full message also kept in its recent history. Validation errors and **Check plan** results do not open a separate message box. The refresh timer keeps the latest message visible alongside the playback status until another action replaces it.

An invalid edit or failed save does not stop an already running plan. If an unexpected playback or transition failure prevents the planner from continuing safely, it stops that plan and cancels future runs, releases the channel and records the error. Correct the cause, then start or arm the plan again.

Delete and discard confirmations still ask for your choice. These dialogs belong to the Planner window so they remain above it.


### Editing a running plan

You can edit and save a plan while a copy is running, but those changes do not replace the active plan's settings. To use revised order, times, weekdays, bumper or show details, click **Stop plan**, then start or arm the revised plan again.

The plan refers to library playlists, whose contents are loaded when playback starts them. Editing a source playlist is therefore different from editing the plan. Prepare and check source playlists before an unattended run.

Save changes before leaving your editing session. Hiding the planner retains its draft while that editor instance remains open, but hiding is not a substitute for saving.

## 10. Check a plan and solve common problems

**Check plan** checks the plan settings, playlist references, whether referenced playlists contain entries, and whether specified bumper and artwork files exist. It does not save the plan. It also does not test-decode every track or verify your sound output. Scheduled overlaps are checked when the scheduled plan starts.

A successful check means the references are available. Use the Playlist Editor's audio checks and listen to a test run as well.

| Problem | What to check |
| --- | --- |
| A playlist is absent from the entry list | Save it in the Playlist Editor, click **Refresh playlists**, then select it. |
| The grid shows `Missing playlist #...` | The referenced playlist is unavailable. Select that row, choose an existing playlist, click **Apply entry** and save. |
| A time is rejected | Use `HH:MM`, enter both times or neither, and make sure they differ. |
| The plan will not start | Supply a name, select a valid channel and playlist, enable at least one entry, and resolve the displayed error. Stop an existing active plan first. |
| A schedule completes immediately | Check today's date, selected weekdays and slot times. A one-off schedule skips slots that have already ended. |
| The plan does not restart at midnight | Check the next weekday is selected, the first entry starts at `00:00`, and the plan is still active. Finish current track on the last entry can delay the restart. |
| The next show starts late | Check whether the previous entry uses **Finish current track**, or whether an untimed entry is still playing. |
| There is silence before the next show | A short playlist may have finished with repeat-to-fill off. Also check the channel volume, output and master controls. |
| The intro is not heard | Check that its file exists and plays in RDJ Pro. A bumper that cannot be opened is skipped and its playlist is attempted. |
| A playlist or track is skipped | Check its files and audio status in the Playlist Editor, and read the planner history. Unplayable content can be skipped during playback. |
| Show information remains from the previous show | Blank fields keep the previous values. Set the intended show title, host and artwork on the new entry. |
| A saved change does not affect playback | Stop and restart or rearm the plan to use the revised settings. |
| The planner stopped after using a deck button | Manual control of its selected channel cancels planner control. Start or arm the plan again when ready. |
| The schedule did not return after restarting RDJ Pro | Saved plans remain available, but you must arm the schedule again. |

## 11. Before leaving a plan unattended

1. Confirm the plan name, channel, enabled rows and playback order.
2. Check each timed row's start, end, end policy and repeat-to-fill setting.
3. Confirm weekdays and the computer's local date and time.
4. Check the source playlists' audio status and test the bumper files.
5. Apply entry edits, save and run **Check plan**.
6. Confirm normal audio routing and broadcasting settings in RDJ Pro.
7. Click **Arm schedule** and verify the status/history shows the expected wait or playback.
8. Keep RDJ Pro running and the computer awake. Use **Stop plan** when you want to cancel the schedule.

## 12. Live shows, both countdowns and automatic handover

Use a **Live show** entry to reserve a fixed period for a DJ. The planner stops its playlist automation for that slot while keeping the schedule active. The main window's **Planner schedule information** memo (`mmoPlannerScheduleInfo`) prepares the DJ for both changes: taking over from automation and handing back to automation.

### Set up a live show

1. Select **Live show** in **Entry type** above the entry settings.
2. Enter both **Start** and **End**, for example `19:00` and `20:00`.
3. Enter the **Show title**, **DJ / host title** and optional **Artwork**. The memo uses the title and DJ name to identify the upcoming show.
4. Click **Add entry** and put the row in the intended order.
5. Add a **Playlist** entry starting at `20:00` for the return to automation. Select its playlist and optional introduction bumper.
6. Click **Save** and **Check plan**, select repeat days if required, then click **Start now** or **Arm schedule**.

A live entry needs both times but no source playlist. Its playlist, bumper, repeat-to-fill and end-policy fields are disabled. The live slot has a fixed automatic end; a DJ confirmation is not required.

**Start now** joins today's current slot and then follows selected repeat days. **Arm schedule** follows the selected weekdays from the first run. See sections 6 and 8 for clock scheduling and midnight restarts.

### The two countdowns at a glance

| Memo message | When it appears | What the DJ should prepare for |
| --- | --- | --- |
| **DJ TAKEOVER IN 05:00** | During the five minutes before a live show starts. | Get the live sources ready to use at the displayed start time. |
| **PLANNER TAKEOVER IN 05:00** | During the final five minutes of a live slot followed by playlist automation. | Finish the live show before the fixed end time, when the planner stops live audio and starts the next scheduled entry. |

Both countdowns update each second and show the actual time remaining. If you start or arm the plan with only two minutes left, the warning starts near `02:00`. The warning is highlighted, and a hidden footer opens so the memo can be read. The warning clears when the relevant handover happens. It does not open a dialog or ask the DJ to approve.

### Before the live start: the DJ takes over

For a live slot starting at `19:00`, the memo shows this from `18:55`:

```text
DJ TAKEOVER IN 05:00
LIVE: Guest live show / Guest DJ
Starts: Fri 19:00
```

The warning also works while waiting for the first live entry, when a short playlist is scheduled before the live show, and before a live start on the next selected weekday. If another playlist comes first, its details can still appear as the immediate next item.

At `19:00`, the planner stops its automated channel and publishes the live show identity. A preceding track's **Finish current track** policy does not postpone the scheduled live start. The start warning clears.

The DJ starts and operates microphone, loopback and manual channel playback using the normal RDJ Pro controls. **The countdown does not open microphone or loopback capture automatically.** During the live slot, manual controls on the planner's channel leave the scheduled return to automation active.

### Before the live end: automation takes over

For the same live slot ending at `20:00`, the memo shows this from `19:55`:

```text
PLANNER TAKEOVER IN 05:00
LIVE: Guest live show / Guest DJ
Slot ends: Fri 20:00
Next: Fri 20:00 - Automation returns
```

Read **Next** to see the following entry and its scheduled time, with its show/DJ names when supplied.

At `20:00`, the planner stops **microphone capture, loopback capture and manually playing RDJ channels**. It then loads the next scheduled playlist from the beginning of its playable content, playing that entry's introduction bumper first if specified. The **master output and public broadcast stay running**.

This live deadline is automatic. It does not wait for a track to finish, and the live entry does not use **Finish current track** or a configurable fade policy. Once playlist automation resumes, manual control of its channel again releases planner control and cancels future runs as described in section 9.

### Consecutive live shows, gaps and the end of a plan

| What follows the live slot | Handover behavior |
| --- | --- |
| Another live show starting immediately | The memo shows **LIVE HANDOVER IN** and the next show. At the boundary, show identity changes and the shared live input keeps running. |
| A playlist starting immediately | **PLANNER TAKEOVER IN** counts down to stopping live sources and starting that playlist or its bumper. |
| An entry starting later | Live sources still stop at the live slot's end. The planner waits until the next entry's clock time; the memo shows what is next. |
| No further entry or recurring run | The memo shows **LIVE SLOT ENDS IN** and **Next: end of plan**. Live sources stop at the deadline and the plan completes. |

Weekday recurrence remains active after a handover. For a full-day plan whose first entry starts at `00:00`, a selected next weekday starts that day's first entry at midnight. An unselected next day waits for the next selected day.

### Keep or cancel the scheduled handover

- Keep RDJ Pro running and the computer awake for both countdowns and automatic handover.
- Closing or hiding the Planner window leaves the schedule and warnings active.
- **Stop plan** during a live show cancels the future takeover and leaves live audio under DJ control.
- **Skip entry** can end a live slot early. Leaving live for automation stops the live sources immediately, while a future timed entry still waits for its start.
- Saved edits apply when the plan is started or armed again; they do not replace the running schedule.
- After restarting RDJ Pro, start or arm the saved plan again.

If a live source cannot be stopped, the planner records the error in the MDI memo and stops the plan instead of starting automation over that source. Correct the reported problem before starting or arming again.

## 13. DJ break-in for an urgent announcement

Use **DJ break-in** for traffic information or another announcement that cannot wait for a scheduled live show. It is an immediate microphone override; you do not need to add an entry to the plan.

### Start and finish an announcement

1. Enable and configure the microphone deck in **Setup**, and check the microphone's input gain and normal audio routing.
2. Click **DJ break-in (Ctrl+Shift+B)** beside the microphone's On/Off button, or press **Ctrl+Shift+B** while working in RDJ Pro.
3. Wait for **BREAK-IN ACTIVE** on the toggle and **DJ BREAK-IN ACTIVE** in the MDI schedule memo, then speak.
4. Click the toggle again, or press **Ctrl+Shift+B** again, when the announcement is finished.

This is a toggle, not a hold-to-talk key. Holding the shortcut keys down does not repeatedly switch it on and off. The shortcut belongs to RDJ Pro; it does not operate the microphone while you are working in another application.

### What listeners hear

Programme music smoothly fades to **complete silence** while the microphone takes over. The current playlist keeps running underneath the mute; its transport is not paused. Programme channel faders are left in place, and the microphone is excluded from the programme mute. Cue/PFL audio is unaffected.

If the microphone was off, break-in starts it. If it was muted, break-in temporarily unmutes it. A zero microphone volume is temporarily raised to normal volume so the announcement can be heard. The normal microphone On/Off and Mute controls are disabled during break-in; use the break-in toggle or shortcut to finish the announcement.

On release, the microphone's previous running state, mute setting and volume are restored, and programme audio smoothly returns. A microphone that was already on before the announcement remains on, unless a due scheduled handover then stops live sources.

### What happens to the planner

The planner stays armed, but automatic schedule transitions wait while break-in is active. A scheduled live start or return to automation cannot cut off the announcement. The schedule clock keeps running; the plan's times are not moved forward by the length of the interruption.

- If the same playlist slot still applies, release restores the music at its current playback position.
- If the schedule has moved on, release skips expired slots and follows the current applicable slot. A newly selected playlist starts from the beginning of its playable content, including its bumper when configured.
- If a live slot ended during the announcement, release performs its usual handover: live sources stop and the next scheduled entry takes over.
- If you change the controlled channel's transport or load another source during break-in, the planner reloads its applicable playlist on release. Leave the playlist transport alone when you want its current position to continue.
- **Skip entry** does not advance the plan during break-in. Release the announcement first.
- **Stop plan** cancels the planned sequence and future recurrence, but leaves the announcement active. Release the break-in toggle to restore normal audio.

Break-in also works when no plan is armed: manual programme playback is muted for the microphone and restored on release. It does not start a new plan or start the public broadcast.

### Read the break-in status

The MDI memo gives the break-in priority over the normal five-minute handover warnings. It shows an elapsed time, for example:

```text
DJ BREAK-IN ACTIVE 00:25
Music muted; takeovers held. Ctrl+Shift+B to release.
```

Schedule information remains underneath. A hidden footer opens so the active announcement can be seen. The ordinary **DJ TAKEOVER** and **PLANNER TAKEOVER** notices return as appropriate after release.

Closing or hiding the Planner window does not end break-in. Closing the microphone deck releases the override. Break-in is temporary and is not restored after restarting RDJ Pro.

### If the microphone reports a problem

Problems appear inside the MDI memo; no error dialog interrupts the programme. If the microphone cannot start, the planner hold and programme mute are rolled back when microphone cleanup succeeds.

If the microphone cannot stop during release, break-in stays active and programme audio remains muted. Correct the reported problem and press the toggle or shortcut again to retry. The checked toggle and MDI message continue to indicate that the override is active.

