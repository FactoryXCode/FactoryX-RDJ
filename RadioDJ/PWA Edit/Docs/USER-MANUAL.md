# FactoryX PWA Edit

## Make your radio station look like your radio station

**User manual · Version 1.3.0**

PWA Edit lets you change the appearance of the RDJ and RDJ Pro radio websites.
Choose your colours, add station artwork, and prepare the icons listeners see when they install your radio PWA.
You do not need to edit HTML, CSS or JavaScript.

A **PWA** is a website that listeners can install like an app.
This editor works with a local copy of that website.
When you finish, it creates a separate themed website folder for you to review and publish.

![The editor with a website open and the Colours and layout tab selected](Images/editor-overview.jpg)

*The main window: editing tools on the left, the selected image on the right, and preview/export buttons at the bottom.*

### In this guide

1. [Your first theme](#your-first-theme)
2. [Find your way around](#find-your-way-around)
3. [Choose a preset](#choose-a-preset)
4. [Adjust colours and layout](#adjust-colours-and-layout)
5. [Replace images and app icons](#replace-images-and-app-icons)
6. [Check colour readability](#check-colour-readability)
7. [Preview on different screen sizes](#preview-on-different-screen-sizes)
8. [Save, share and reopen themes](#save-share-and-reopen-themes)
9. [Undo, redo and defaults](#undo-redo-and-defaults)
10. [Export and publish your website](#export-and-publish-your-website)
11. [Keyboard shortcuts](#keyboard-shortcuts)
12. [When something does not work](#when-something-does-not-work)

## Your first theme example

Allow a few minutes for your first attempt.
You need the extracted files of a supported FactoryX radio website and any pictures you want to use.
These files are included [here](https://github.com/FactoryXCode/FactoryX-RDJ/tree/main/RadioDJ/PWA%20Edit/Docs/Sample%20Artwork)

1. **Start the editor.** Open `FactoryXPwaEdit.exe`. The project includes both Win32 and Win64 Release builds. On a 64-bit Windows computer, use the Win64 build.
2. **Open your website.** Click **Open website...** and select the folder containing its main `index.html`. For an FxServe project this may be its `www` folder. Choose the extracted folder rather than a ZIP archive or the folder containing the RDJ Pro executable. The editor displays the detected template below the source path.
3. **Choose a starting look.** Open **Presets and checks**, select **Night Wave**, **Amber Studio**, **Signal Red** or **Daylight**, and click **Apply preset**.
4. **Make it yours.** In **Colours and layout**, enter the app name and adjust colours. In **Images**, select **Banner**, click **Choose image...**, and select your station banner.
5. **See the result.** Click **Preview full PWA**. Your browser opens the complete PWA with local demo player controls and sample information. Try **Phone**, **Tablet** and **Desktop** at the top. Keep the browser tab open: colours, images and layout refresh automatically after you pause editing.
6. **Keep your work.** Click **Save theme...** and choose a file name, for example `My-station.fxpwa.json`. Keep the selected image files in their current locations.
7. **Prepare the website.** Click **Export PWA copy...** and choose a new empty folder outside the source website. Review the exported copy before publishing it through your usual server procedure.

> **A useful habit:** save your theme before exporting. A theme is the editable settings you can reopen; an exported PWA is the website you publish.

## Find your way around

The top toolbar contains **Open website**, **Load theme**, **Save theme**, **Defaults**, **Undo**, **Redo** and **User manual**.

Under the toolbar, **Source website** shows the folder you opened. The template description confirms whether it is the RDJ audio or RDJ Pro PWA.

The left side has three tabs:

| Tab | What you do here |
| --- | --- |
| Colours and layout | Set the app name, font, colours, corner radius and card spacing. |
| Images | Choose replacements for the banner, fallback artwork, logo, background and app icons. |
| Presets and checks | Apply a coordinated look, review colour contrast and save a portable theme. |

**Selected image** on the right shows the image selected in the Images tab, its dimensions and its file path. It is an image viewer rather than a preview of the entire website. Use **Preview full PWA** for the complete page.

The status bar at the bottom reports completed actions and problems. Hover over buttons and settings to see their hints. An asterisk `*` in the window title means the current theme differs from the last saved or opened theme.

## Browse website folders and images

**Open website**, **Choose image**, **Load theme**, **Save portable theme** and
**Export PWA copy** use MfLWFileBrowser. Select a folder in the tree or enter its
path. For a known server folder, enter its complete UNC path, for example
`\\PCHP001\FxServe\www`, rather than searching the whole network.

The website chooser lists `index.html` when present. Its status confirms
**index.html found**, and **Select folder** is available only for a folder
containing that file. A server name alone is not a website folder: select its
share and the folder containing the website.

Network discovery starts automatically in the background when a browsing dialog opens. The progress line shows the scan and its results; open Location to choose a discovered computer. Use **Scan network** above Location to refresh the list. Known UNC folders still open directly, remote branches expand as needed, and automatic address lookup stays disabled. An inaccessible or offline share can still take time to respond through Windows networking.

For export or a portable theme, choose an empty folder. **New folder** creates a
child folder without leaving the dialog. **Save theme** uses the normal Windows
Save dialog so you can enter a new filename and confirm overwriting.

### Opening a remote server or folder

Shares, folders and file lists load in the background. You can keep using the
browser, choose another location, or cancel while the status line shows loading.
Wait for the folder to finish loading before selecting it; the button remains
disabled until the folder and any required index.html have been checked. An
unavailable share is reported in the status line. Changing the file filter uses
the cached file list without rereading the server.

## Choose a preset

Presets give you a coordinated starting point. Open **Presets and checks**, select a name, then click **Apply preset**.

| Preset | Appearance |
| --- | --- |
| Night Wave | Deep blue panels with a bright cyan accent. |
| Amber Studio | Warm dark panels with an amber accent. |
| Signal Red | Dark plum panels with a vivid pink-red accent. |
| Daylight | Light background and white panels with a blue-green accent. |

Applying a preset changes the six colours, font, corner radius and card spacing. It keeps your app name and selected replacement images. All four presets use Segoe UI, a corner radius of 20 pixels and card spacing of 22 pixels.

You can change any setting afterwards. If you prefer your previous look, click **Undo** once.

![The Presets and checks tab with the preset selector, contrast results and portable theme button](Images/presets-and-checks.jpg)

*Choose a starting look, check the colour combinations, and package your theme for another computer.*

## Adjust colours and layout

Open **Colours and layout** and change the settings you need.

| Setting | What it changes |
| --- | --- |
| App name | The main page's browser title and the root PWA manifest's app name. Installed app names may take time to update. It does not rename a live show or DJ supplied by RDJ Pro. |
| Font | The website's preferred text font. A listener's browser uses a fallback if that font is unavailable. The editor does not package or install font files. |
| Page background | The base colour behind the page. A selected background image can cover it. |
| Panel | The background colour of supported cards and player panels. |
| Text | The main text colour. |
| Secondary text | The quieter text colour used for supporting information. |
| Accent | The main highlight colour used by the template. |
| Live indicator | The template's green/live highlight colour. |
| Corner radius | How rounded supported cards and panels look, from 0 to 60 pixels. Zero gives square corners. |
| Card spacing | Internal padding in supported cards, from 0 to 48 pixels. Larger values leave more room around their contents. |

Open a colour list to select a colour. Choose **Custom...** to use the Windows colour picker for a specific shade. Check the contrast results after changing colours.

The exact elements affected depend on the supported template. Preview the actual page, particularly if your source website has its own custom styling.

## Replace images and app icons

Open **Images**, click the row you want to change, then click **Choose image...**. You can also double-click a row to choose its replacement. The right-hand viewer shows the selected picture.

![The Images tab with the six editable image slots](Images/image-workflow.jpg)

| Image slot | Purpose |
| --- | --- |
| Banner | The wide station picture near the top of the website. A logo drawn into this picture is part of the banner. |
| Default artwork | The fallback cover image when live track artwork is unavailable. RDJ Pro still supplies live artwork normally. |
| Station logo (where used) | A separate logo image, only where the template already references that image. It does not remove a logo embedded in the banner. |
| Page background | An optional image behind the website, scaled to cover the page. |
| PWA icon 192 | The smaller installable app icon, exported at 192 × 192 pixels. |
| PWA icon 512 | The larger installable app icon, exported at 512 × 512 pixels. |

Supported replacement formats are **PNG, JPEG, GIF and BMP**. Images must be no larger than **8192 × 8192 pixels**. GIF replacements are exported as a static picture. SVG is not a replacement-image format in this version.

For icons, choose a clear square logo with room around important details. The editor fits the image into the required square while preserving its proportions and fills unused space with the page background colour. Replacement images are rendered on that background during conversion, so do not depend on transparent areas staying transparent in the exported image. You may select the same source picture for both icon sizes.

Other replacements use the template's existing image slot and file format. A square picture in a wide banner slot can therefore look different from a properly prepared wide banner. Use the existing banner's dimensions, shown below the viewer, as a guide.

Click **Use original image** to clear the replacement for the selected row. The original source-website picture is used again. For Page background, this removes your additional background picture.

Some templates have no separate slot for a particular image. The editor reports this when you try to select a replacement. A logo or banner slot is not added automatically to a template that does not use it.

## Check colour readability

The **Colour contrast - live feedback** panel on **Presets and checks** updates as you edit. It compares:

- Main text against the page background.
- Main text against the panel background.
- Secondary text against the panel background.
- Accent text against the panel background.
- The live indicator against the panel background.

Each line shows a ratio, such as `9.20:1`, and **OK** or **Review**. A higher ratio means a stronger difference between the two colours. The display follows your Windows decimal separator.

The editor uses **4.5:1** as its text reference and **3:1** as its indicator reference. These are useful starting points drawn from [W3C's text contrast guidance](https://www.w3.org/WAI/WCAG22/Understanding/contrast-minimum.html) and [non-text contrast guidance](https://www.w3.org/WAI/WCAG22/Understanding/non-text-contrast.html).

If a line says **Review**, try making the foreground lighter and the background darker, or the reverse. Preview the result and check that less prominent labels remain comfortable to read.

The label uses the full calculated ratio; the displayed number is rounded to two decimals. A value just below the threshold can display `4.50:1` and still say **Review**.

> This panel compares flat colours. It does not evaluate text over photographs, transparency, font size, focus states or every element of the website. An **OK** result is a useful colour check, not a complete accessibility assessment.

## Preview on different screen sizes

Click **Preview full PWA** to open the complete radio interface in your browser.
It includes the station banner, fallback artwork, DJ/show information, track
information, player controls, listener count and footer used by your template.
The embedded RDJ Pro player is displayed in its normal position.

![Complete PWA preview with sample metadata, embedded player and footer](Images/full-pwa-preview.png)

*The complete page uses your theme. The controls above it let you try different
screen widths, sample text and connection states.*

### Try the complete interface

The preview creates local demonstration media: a moving display for the video
player and a short silent loop for audio-only players. Try the player controls,
pause/resume and the PWA's audio toggle. These actions change the demo interface;
no broadcast sound is played and no radio server is contacted.

Expand **Sample show and playback state** to edit the show title, DJ name, artist,
track title and listener count. Try long names to see whether they wrap neatly.
Choose **On air**, **Connecting** or **Offline** to inspect sample player states.
The embedded player receives the same sample information and audio-toggle state.

Sample values belong to the preview. They are not written into your theme or
exported website. The published PWA continues to receive normal live information
and playback from RDJ/RDJ Pro.

### Check screen widths

| Button | Page width |
| --- | --- |
| Phone | 390 CSS pixels |
| Tablet | 768 CSS pixels |
| Desktop | 1280 CSS pixels; selected initially |
| Fit window | The available width of the browser window |

The preview frame adjusts its height to show the full page, including its footer.
On a smaller browser window, fixed desktop widths can require horizontal scrolling.
These widths help review responsive layout; they do not simulate phone hardware.

Click **Open full page** to view the PWA in a separate tab without the editor's
preview toolbar. The sample values you entered are carried into that tab. Resize
that browser window to inspect the layout directly.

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

The source website's scripts are replaced by the editor's local demo runtime.
Production stream connections, service workers, installation prompts and external
navigation are inactive in this preview. Non-player external embedded content has
a placeholder. Check live playback, PWA installation and external services after
publishing through your normal server procedure.

Temporary preview files are stored below `%TEMP%\FactoryX-PWA-Edit` and cleaned up when the session ends. To edit or publish, open the original website or
an exported PWA copy; the editor rejects a demo preview as a source website.

## Save, share and reopen themes

There are three different outputs. Choose the one that matches what you want to do.

| Output | Contains | Use it for |
| --- | --- | --- |
| Save theme | A `.fxpwa.json` settings file referring to your image files. | Continuing your work on the same computer. |
| Save portable theme | A folder containing `theme.fxpwa.json` and copies of selected replacement images. | Moving your theme to another computer or archiving it with its images. |
| Export PWA copy | A complete themed static website copy, excluding live runtime files. | Reviewing and publishing the website. |

### Save your editable settings

Click **Save theme...**, choose a location, and enter a descriptive name. The editor remembers that file for subsequent saves during the session. Saving over an existing theme creates a timestamped backup of that theme file.

A normal theme file refers to your selected images. It does not contain them or back them up. Moving or deleting those images can prevent the theme from reopening. Keep them in a stable project folder.

To reopen your work, first open a compatible website, then click **Load theme...** and select the `.fxpwa.json` file. Opening a website or loading another theme starts a new Undo/Redo history. If you have unsaved changes, the editor asks whether to save them first.

### Make a portable theme

1. Open **Presets and checks**.
2. Click **Save portable theme...**.
3. Choose a new empty folder outside the source website.
4. Copy or archive that **entire folder**, including its `images` subfolder.

On the other computer, open a compatible FactoryX PWA template in the editor. Click **Load theme...** and select `theme.fxpwa.json` inside the portable folder. Its image paths are relative to that folder, so they continue to work after moving the whole folder.

Only selected replacement images are included. Original website images and the website template itself are not packaged. An image slot with no replacement continues to use the destination template's original picture.

Saving a portable copy does not change your current theme's save location or clear its unsaved-change marker. Use **Save theme** as well if you want to save the current editing session. Alternatively, load the portable file to continue editing that copy.

## Undo, redo and defaults

Click **Undo** to step back through theme changes, including image choices, presets and Defaults. **Redo** restores an undone change.
The editor keeps up to **100 undo steps**. Individual text edits may each create a step.

Making a new change after Undo discards the old Redo branch. Opening a different website or loading a theme starts a new history.
Saving a theme keeps the current history and marks the saved state; Undo or Redo back to that state removes the asterisk from the title.

**Defaults** resets the app name, colours, font and layout to the editor's defaults and clears selected replacement images.
It does not restore an earlier custom theme. Use **Undo** if you clicked Defaults by mistake.

History is held only while the editor is open. Save a theme to preserve your work between sessions.

## Export and publish your website

When you are happy with the preview:

1. Save your editable theme.
2. Click **Export PWA copy...**.
3. Select a new empty folder separate from the source website. A folder inside the source, or one containing the source, is rejected.
4. Wait for the completion message and note the output folder.
5. Back up your currently deployed website.
6. Publish the exported files using your normal FxServe or other server procedure. Preserve or reconnect the live files your server generates according to that procedure.
7. Open the deployed site in a browser. Check playback, live track information, artwork, buttons and mobile layout. Then check an installed PWA as well.

The editor copies static website assets, applies your theme and versions the existing service-worker cache.
Production playback scripts and live-media URLs are retained.
Broadcast media, recordings, runtime now-playing/status/listener data, log/data folders and private `.fxpwa.json` project files are excluded from the copy.

The source website is left unchanged. The editor does not upload files, update a running server or restart FxServe.
A failed operation can leave a partly written output folder; choose another empty folder for your next attempt.

Existing installed PWAs and browser tabs may take time to receive new cached files, names or icons.
Close and reopen the PWA and check its normal update cycle.
Appearance editing does not configure HTTPS or certificates; those remain part of your server configuration.

## Keyboard shortcuts

| Shortcut | Action |
| --- | --- |
| Ctrl+Z | Undo a theme change. |
| Ctrl+Y | Redo a theme change. |
| Ctrl+Shift+Z | Redo a theme change. |
| F1 | Open this manual. |

The Undo/Redo buttons are disabled when no corresponding theme-history step is available.
You can also click **User manual** on the toolbar. Windows opens the Markdown file in the application associated with `.md` files.

## When something does not work

| What you see | What to check |
| --- | --- |
| The website is not recognised | Select the folder containing the supported FactoryX PWA's main `index.html`. This editor is not a general website designer. |
| Preview and Export are unavailable | Open a supported website first. |
| An image file cannot be found | Restore it to the recorded location, choose a new image, or load a complete portable theme folder. |
| An image cannot be loaded | Use a valid PNG, JPEG, GIF or BMP no larger than 8192 × 8192 pixels. Renaming a file extension does not convert it. |
| A logo did not change | It may be drawn into the banner or supplied by live metadata. Replace the appropriate banner/fallback image; the separate logo slot affects only existing template references. |
| Text is hard to read | Check Presets and checks, adjust colours, and inspect text over any background image in the browser preview. |
| My preview has no broadcast audio | The player uses local silent demo media and editable sample information. Test live playback on the deployed website. |
| The browser shows my older theme | Keep the editor open, check its status and correct invalid settings. Click Preview full PWA to reread external file changes. For deployed PWAs, allow the normal service-worker update cycle and check published files. |
| The output folder is rejected | Choose an empty normal folder outside the source website. Directory links/junctions are not accepted as output paths. |
| The app name is empty | Enter a name before saving, previewing or exporting. Undo can restore the previous name. |
| F1 cannot open the manual | Keep the `Docs` folder beside the executable and open `Docs/USER-MANUAL.md` manually in a Markdown viewer or text editor. Check the Windows `.md` file association. |

For implementation details and test coverage, see [Technical notes](TECHNICAL.md) and [Verification](VERIFICATION.md).

---

Copyright © FactoryX. All rights reserved.

