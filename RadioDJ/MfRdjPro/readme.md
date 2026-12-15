MfRdj Pro
  
Version: 4.1.0
  
Description:  
Requires Windows 10 22H2 with latest updates or later.  
  
NOTES:  
This release is updated for compiler version 34 (Delphi 10.4 Sydney).  
The minimum compiler version is Delphi XE7.  
SDK version 10.0.28000.2705 (Win 11)  
Minimum supported MfPack version: 4.1.0  
  
A dj mixer app based on MfPack's Media foundation, core audio APIs and streaming APIs.  
  
Rdj Pro is the extended MfRdjJ application that features audio and video streaming.  
This version does not need Icecast. FxServe or Caddy can serve the browser broadcast.  
  
What it offers:  
Rdj Pro uses MDI adding channeldecks, loopbackdecks, a microphonedeck,  
effectsdeck (mft's) and enddeck (pa \& pfl, recorder (saves to WAV or FLAC) and browser broadcasting support),  
playlisteditor and a tag editor (currently mp3 only).  
The Cast and HEOS APIs are used for streaming to Chromecast and HEOS (Denon and Marantz) devices on local networks. 
  
The aim of this project is: Combine all kinds of MfPack (Media Foundation and coreAudio - like WASAPI - ) challenges in a single project.  
Now, the project has become pretty large for a sample but usefull for audio/video/DJ knights..  
A compiled release version is available known as DJSuite, which can be downloaded [HERE](https://github.com/FactoryXCode/FactoryX-RDJ/releases/download/DJSuite/FactoryX-DJSuite-4.0.0.6-Setup.exe)
  
  
## GUI refresh scheduling  
  
The main clock, audio recovery checks and listener refresh scheduling now use MfPack's shared threaded GUI refresh component.  
It avoids missed `WM_TIMER` refreshes when the message queue stays busy and collapses pending updates.  
See [implementation and component notes](Docs/GUI-REFRESH-SCHEDULER.md).  
  
## HEOS receiver output  
  
Use the **HEOS** button to open the separate HEOS Remote window, find your
Denon/Marantz HEOS receiver or device and toggle **Stream RDJ** on or off.  
It sends the Masterdeck mix after Master FX as live AAC audio.  
RDJ manages file and playlist playback; the remote provides receiver controls.  
Closing the remote window keeps streaming; exiting RDJ stops the sender.  
HEOS playback has a buffering delay.  
  
RDJ Master Volume and balance affect the audio sent to HEOS.  
The HEOS Remote volume slider independently controls the receiver's listening level.  
Both affect what you hear: lowering RDJ Master Volume lowers the stream, and setting it to zero sends silence even if receiver volume is raised.  
The sliders do not follow each other.  
  
See the [HEOS integration notes](<Docs/HEOS-INTEGRATION.md>) and [technical handout](<Docs/RDJPro TechStuff.md>) for signal flow and volume details.
  
## Web server choice  
  
**FxServe** is the normal choice for a lightweight RDJ Pro server.  
It serves the web application, artwork, metadata, and live fMP4 stream without needing Icecast.  
  
**Caddy** remains available when the server hosts more websites or needs extra routing and
proxy features.  

**Note:** Both Caddy and FxServe are provided with Admin tools for setup and control.
  
For setup paths, router settings, and switching instructions, see [RDJ Web Server Setup](<Docs/RDJ-Web-Server-Setup.md>).

    
NOTES:  
  
* The code is not suitable for starters and knowledge of audio manipulation/algo's is also required.
* Before opening the project, install the MfRdjJ controls (..\\MfPack\\Samples\\MfRdjPro\\Controls\\RDJControls.dpk)
and MfPack MfComponents (..\\MfPack\\Samples\\MfComponents\\MfComponents.dpk)
Add "..\\MfPack\\Samples\\MfComponents", "..\\MfPack\\Samples\\MfRdjPro\\Controls" and "..\\MfPack\\src" to the RDJ Pro project search path.

For the HEOS window, also install `HEOSRemote\Controls\HEOSControls.dpk` before opening its form in the designer.  
The project includes the embedded HEOS unit and control search paths.  
Keep FactoryX-HEOS-CLI available at the location specified by the `HeosCliRoot` project property (see the [setup guide](<Docs/RDJPro Step-by-Step Setup.md>)).
  
  
## Background AAC audio  
  
The public broadcast automatically supplies a separate AAC stream for audio-only listeners, with no extra controls.  
Browser/PWA playback continues using MP4 fragments.  
AAC follows broadcast start/stop and Master volume/balance, stays independent of private HEOS output and retries failures without stopping MP4.  
See [background AAC setup and technical notes](<Docs/AUDIO-RADIO.md>).  
  
### Automatic receiver wake-up  
  
All applications, using the shared TMfCast controller, try the normal Cast connection first.  
After a retryable connection failure, a known receiver MAC address enables native Wake-on-LAN recovery,
followed by bounded Cast connection retries.  
Receivers that connect immediately, including always-available speakers, use the normal path without sending wake packets.  
  
The MAC address is learned from the Windows IPv4 neighbor table during discovery and after a successful connection.  
Discover or connect once while the receiver is awake.  
The per-receiver cache is shared by these applications for the current Windows user at `%LOCALAPPDATA%\MfPack\Cast\WakeTargets.ini`.  
It is keyed by the Cast device identity, not just an IP address.  
The current local interface and subnet broadcast address are selected again for each attempt.  
A missing or unusable MAC skips wake-up and retains ordinary retries.  
  
Wake-on-LAN uses three bursts of standard 102-byte magic packets over UDP port 9,
addressed to the receiver's MAC via subnet broadcast and unicast.  
The receiver must support network wake-up. HDMI-CEC can also turn connected equipment on.  
This is native Delphi/Windows code; Python and remote-control pairing are not required.  
Logs distinguish wake packets sent, wake-up skipped, and connection retry results.  
File, URL, desktop, and RDJ live-stream casting share this behavior.  

---
  
Project: MFPack - Samples - MfRdjPro  
Project location: https://github.com/FactoryXCode/MfPack  
https://sourceforge.net/projects/MFPack  
  
First release date: 05-02-2026  
Final release date: 12/12/2026  

  
  
Copyright (c) FactoryX. All rights reserved.  

