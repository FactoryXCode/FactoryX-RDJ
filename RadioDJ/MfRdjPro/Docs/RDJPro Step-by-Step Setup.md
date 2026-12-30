# RDJ Pro Step-by-Step Setup

This guide explains how to set up the RDJ Pro example from a clean Delphi environment.

Important: install the required Delphi components before opening the RDJPro project in Delphi. If you open the project first, the IDE may report missing controls/forms.

## 1. Requirements

- Windows 10 22H2 or later.
- Delphi XE7 or later.
- [MfPack](https://github.com/FactoryXCode/MfPack) source tree available locally.
- Media Foundation available on the system.
- FxServe (MfPack) or Caddy, if you want to use the browser broadcast page.
- [Denon and Marantz HEOS-CLI API](https://github.com/FactoryXCode/FactoryX-Denon-HEOS)

FxServe is the normal choice for a small RDJ Pro server. Caddy is also supported.
See [RDJ Web Server Setup](RDJ-Web-Server-Setup.md) for a short comparison and the current server paths.

## 2. Install Required Delphi Packages First
  
Before opening `MfRdjJ.dproj`, install these packages in Delphi:
  
1. Open Delphi.
2. Open and build/install:
  
```text
..\MfPack\Samples\MfComponents\MfComponents.dpk
```
  
3. Open and build/install:
  
```text
..\RDJ\RDJ Pro\Controls\RDJControls.dpk
```
  
4. Close Delphi after installing the packages.
5. Start Delphi again so the installed controls are loaded cleanly.
  
## 3. Install FireDAC and Understand SQLite
  
RDJ Pro uses FireDAC and SQLite for its music library and playlists.  
FireDAC is part of the Delphi installation; it is not one of the RDJ Pro component packages and does not need to be installed on the Tool Palette.

If Delphi cannot find units such as `FireDAC.Comp.Client` or `FireDAC.Phys.SQLite`, close Delphi and add FireDAC using the Delphi installer or feature manager.  
Do not copy FireDAC DCU files from another Delphi version.  
Note that Delphi XE7 and above, supports FireDac. Other versions need the SQLite libraries.
The current sample uses FireDAC's built-in SQLite support, so no external `sqlite3.dll` is normally needed. RDJ Pro automatically creates its schema in:
  
```text
<folder containing MfRdjJ.exe>\Data\RDJLibrary.db
```
  
For the recommended first build, that is normally:
  
```text
..\MfRdjPro\Win32\Debug\Data\RDJLibrary.db
```
  
After the first run, open **Playlist Composer** and choose **Scan Folder** to fill the library.  
Use **Scan Folder** again after copying new music into that folder; existing playlists remain intact.
Scan Folder will itterate through the whole folderstructure to find playable audio files and determinate and extract the filename's Artist and Title.
This is a more practical way than reading its meta data, that in many cases do not contain usefull metadata (tags). 
  
Do not use **Clear Library** as a refresh command because it removes the library tracks and their playlist entries.
  
The common redistribution folder also contains SQLite 3.53.0 DLL packages for a build that is deliberately configured to use an external SQLite library:
  
```text
..\Redist\sqlite-dll-win-x86-3530000.zip   Win32
..\Redist\sqlite-dll-win-x64-3530000.zip   Win64
```
  
For such a dynamic build, extract the matching `sqlite3.dll` beside `MfRdjJ.exe` and configure the FireDAC SQLite driver's `VendorLib` before the
database connection opens.  
The `.def` file is not required at runtime.  
Merely copying `sqlite3.dll` does not make the current sample use it.  
  
Do not mix architectures: RDJ Pro is currently configured for Win32, so a dynamic build would use the x86 archive.  
Use the x64 archive only after enabling and compiling the complete project and all its dependencies for Win64.  
  
RDJ Pro uses SQLite WAL mode.  
Files named `RDJLibrary.db-wal` and `RDJLibrary.db-shm` can therefore exist while RDJ Pro is running.  
Close RDJ Pro before copying or restoring the database, back up the complete `Data` folder,
and do not allow two application instances to write to the same database.  
  
## 4. Open The RDJ Pro Project
  
Open:

```text
..\RDJ\RDJ Pro\MfRdjJ.dproj
```
  
## 5. Set The Delphi Search Paths
  
In the RDJPro project options, add these paths to the Delphi search path:
  
```text
..\..\src
..\MfComponents
.\Controls
```
  
If your folder layout is different, use the equivalent absolute paths, for example:
  
```text
D:\PROJECTS\MfPack\src
D:\PROJECTS\MfPack\Samples\MfComponents
D:\PROJECTS\RDJ\RDJ Pro\Controls
```
  
For the integrated HEOS sender, the project also includes:
  
```text
HeosCliRoot\Source
HeosCliRoot\AVR\Source
HeosCliRoot\AVR\Samples\HEOSRemote\Controls
```
## Read [Project Search Paths](https://github.com/FactoryXCode/FactoryX-RDJ/blob/main/RadioDJ/MfRdjPro/Docs/PROJECT-SEARCH-PATHS.md) for detailed instructions.  
  
This project uses the API source from that repository.  
Change the project property only if you move the API checkout.  
Keep the paths in the project so both Win32 and Win64 find the matching source; do not copy DCUs between platforms.  
  
## 6. Check The Recommended Project Settings
  
Before building, check the RDJ Pro project options and make sure they follow the recommended settings from `readme.txt`.
  
In Project Options, set:
  
```text
Output directory: .\$(Platform)\$(Config)
Unit output directory: .\$(Platform)\$(Config)
```
  
These settings keep the executable and generated DCU files in the matching platform/configuration folder, for example `.\Win32\Debug`.
  
## 7. Build RDJPro
  
Build the project for Win32 first.
  
Recommended first build:
  
```text
Platform: Win32
Configuration: Debug
```
  
The project should build without errors. Fix missing package/search-path issues before continuing.
  
## 8. First Run
  
Run RDJPro.
  
On first start, RDJ Pro creates its setup `.ini` file and opens the setup dialog.
  
## 9. Configure General Audio
  
In the General setup page:
  
1. Select the main output device. This is the master/PA output.
2. Enable headphone/PFL output if needed. PFL means Pre Fader Listening.
3. Select the headphone output device.
4. Choose the number of channel decks, maximum 16.
5. Choose the number of loopback decks, maximum 4.
6. Set the capture buffer size. This depends on latency and device capabillities. If you don't know, leave it at default and change later if you have issues with sound distortions.
7. Enable and select the microphone input if needed.
  
### Optional: Stream the Masterdeck to HEOS.
  
1. Put the PC and HEOS receiver on a network where they can reach each other.
2. Open **HEOS** from RDJ's main window. In **Settings**, use **Find HEOS Device**
   and select the receiver, or enter its IPv4 address.
3. Leave **PC IP** blank for automatic routing, or enter the PC's reachable LAN
   address. The default HTTP port is 8890; allow RDJ through the private-network
   firewall so the receiver can fetch the audio.
4. Ensure the receiver's main zone is on. Start audio through RDJ's decks and
   set RDJ Master Left/Right volume above zero.
5. Return to **Console** and click **Stream RDJ**. Check the status/log and HTTP
   request count, and allow time for the receiver to buffer the stream.
6. Adjust the HEOS Remote volume for listening level. RDJ Master Volume and
   balance already affect the encoded stream; receiver volume and balance act
   afterwards. The two volume sliders are independent. RDJ Master at zero sends
   silence even with receiver volume raised.
7. Click **Stream RDJ** again to stop streaming. Closing the window keeps it
   running; exiting RDJ stops the sender.
  
This is direct audio streaming from the Masterdeck.  
FxServe, Caddy and the browser broadcast setup below are not required.  
Receiver commands use TCP ports 1255 (HEOS) and 23 (AVR); the receiver must remain network-accessible for those controls to work. See [HEOS integration notes](HEOS-INTEGRATION.md).
  
## 10. Configure Recording
  
In the recorder settings:
  
1. Select the recorder output folder.
2. Choose the required recording format.
3. Set capture buffer size and latency.
4. Enable stream-switch detection if needed.
5. Enable the option to avoid overwriting active files if desired.
  
## 11. Install FxServe or Caddy For Browser Broadcast
  
If you want browser broadcasting, install FxServe or Caddy.  
The next sections describe the older Caddy layout.  
For FxServe, use this server folder:
  
```text
C:\FxServe
```
  
Set the RDJ Pro web paths to:
  
```text
Root path:              \\ServerName\FxServe\www
Config file:            \\ServerName\FxServe\FxServe.ini
NowPlaying JSON file:   \\ServerName\FxServe\www\nowplaying.json
Artwork path:           \\ServerName\FxServe\www\Artwork
Video/stream path:      \\ServerName\FxServe\www\Stream
```
  
Run `Install-FxServe.cmd`, then use FxServeAdmin to start FxServe and stop the alternative proxy.  
Continue with the Caddy steps below only when Caddy is your chosen web server.
  
1. Unpack the Caddy package.
2. Copy the Caddy web files to a folder such as:
  
```text
C:\Caddy
```
  
3. Make sure the folder contains at least:
  
```text
caddy.exe
caddy.cff
index.html
nowplaying.json
artwork\
stream\
```
  
## 12. Configure Caddy in RDJ Pro
  
Open the RDJ Pro setup dialog and configure the Caddy paths.
  
For a local Caddy setup:
  
```text
Caddy path:              C:\Caddy
Caddy config file:       C:\Caddy\caddy.cff
NowPlaying JSON file:    C:\Caddy\nowplaying.json
Artwork path:            C:\Caddy\artwork
Video/stream path:       C:\Caddy\stream
Caddy command:           caddy.exe run --config "C:\Caddy\caddy.cff" --adapter caddyfile
Log file:                Caddy.log
```
  
For a Caddy server on another machine, use UNC paths, for example:
  
```text
\\ServerName\Caddy
\\ServerName\Caddy\nowplaying.json
\\ServerName\Caddy\artwork
\\ServerName\Caddy\stream
```
  
## 13. Enable Caddy Access Logging
  
Listener count depends on the Caddy access log. The Caddy config should contain:
  
```caddyfile
log {
    output file C:\Caddy\Caddy.log
    format json
}
```
  
Restart Caddy after changing the config.
  
## 14. Start Caddy
  
Start Caddy with the configured command, for example:
  
```text
caddy.exe run --config "C:\Caddy\caddy.cff" --adapter caddyfile
```
  
If Caddy runs on another machine, start it on that machine.  
Note that a Caddy Admin (CaddyAdmin.dpr) project is included, using this tool makes installing Caddy a lot easier, see the [readme](RadioDJ/Proxy%20Servers/Caddy/CaddyAdmin/README.md)
  
## 15. Router And HTTPS Setup
  
For public internet access:

1. Forward HTTP port 80 to the web-server machine.
2. Forward HTTPS port 443 to the web-server machine.
3. Configure your DNS or DDNS hostname.
4. Let Caddy manage its certificate, or run `Install-Renewal.cmd` once for FxServe.
  
For local testing, this step is not required.
  
## 16. Start Broadcasting
  
In RDJ Pro:
  
1. Load or start your decks.
2. Open the media/broadcast server dialog.
3. Select the camera or static video source if video is required.
4. Enable broadcast.
5. Open the FxServe or Caddy web page in a browser.
6. Confirm that audio/video plays and now-playing metadata updates.
  
## 17. Verify The Browser Files
  
During broadcast, the selected stream folder should update with files like:
  
```text
init.mp4
live.json
patched_frag_000001.m4s
patched_frag_000002.m4s
```
  
The selected web root should update:
  
```text
nowplaying.json
```
  
## 18. Recommended Long-Run Settings
  
For long broadcasts:
  
1. Disable Windows sleep or enable the RDJ Pro sleep override option.
2. When RDJ Pro sleep override option is enabled closing a laptop lid when RDJ pro is running on a laptop, will not affect the system settings. Actually, it will overide any attempt of Windows going to sleep or shutdown.
3. Keep FxServe or Caddy running.
4. Make sure the selected stream folder is writable.
5. Watch RDJPro debug/memory heartbeat messages during testing.
  
## 19. Common Problems
  
Missing controls in Delphi:
  
Install `MfComponents.dpk` and `RDJControls.dpk` before opening the project.
  
Project does not compile:
  
Check the Delphi search paths.
  
FireDAC units cannot be found:
  
Add FireDAC using the installer for the same Delphi version used to build RDJ Pro.
  
FireDAC cannot load `sqlite3.dll`, or Windows reports a bad image:
    
For a dynamic SQLite build, place the DLL beside the executable and make sure its architecture matches the application: x86 for Win32, x64 for Win64.  
The standard sample uses Delphi's built-in SQLite and normally does not need this DLL.  
  
Playlist Composer opens an empty database unexpectedly:
  
Check the `Data` folder beside the executable you actually started.  
Debug and Release output folders each have their own database unless you copy or redirect the data deliberately.

Browser shows no metadata:
  
Check the `nowplaying.json` path.  
  
Browser does not play video/audio:
  
Check that `live.json`, `init.mp4`, and `patched_frag_*.m4s` are being written to the selected stream folder.  
  
Listener count stays at zero:
  
Check that Caddy JSON access logging is enabled and that RDJPro points to the correct Caddy log file.  
  
Broadcast stops after sleep:
  
Check Windows power settings and the RDJ Pro sleep override setting.  


