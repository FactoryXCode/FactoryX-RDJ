# RDJ Pro project search paths
  
Open `MfRdjJ.dpr`, then - in the IDE - go to **Project > Options > Delphi Compiler > Search path**.  
Select **All configurations / All platforms** so the paths apply to Win32 and Win64, Debug and Release.  
  
Enter these absolute paths, one entry per line, in this order, for example:

```text
D:\PROJECTS\MfPack\src;
D:\PROJECTS\MfPack\Samples\MfComponents;
D:\PROJECTS\MfPack\Samples\MFRDJ Samples\Controls;
D:\PROJECTS\MfPack\Cast;
D:\PROJECTS\MfPack\Cast\Media;
D:\PROJECTS\MfPack\Proxy Servers\FxServe;
D:\PROJECTS\FactoryX-HEOS-CLI\Source;
D:\PROJECTS\FactoryX-HEOS-CLI\AVR\Source;
```
  
These provide the HEOS API, AVR API, MfPack units, Cast units and RDJ controls.  
Adjust the absolute paths if your checkouts are elsewhere.  
  
For the form designer, install these component packages once:
  
```text
E:\PROJECTS\RDJ\Controls\RDJControls.dpk
E:\PROJECTS\FactoryX-HEOS-CLI\AVR\Samples\HEOSRemote\Controls\HEOSControls.dpk
```
  
After changing dependencies or updating the API, use **Project > Build**.
