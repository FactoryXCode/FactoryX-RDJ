program MfRdjJ;

{$APPTYPE GUI}

// Direct compiler defaults. Project Options supplies these when using the DPROJ.
{$IFNDEF MF_PROJECT_OPTIONS}
  {$ALIGN 8}
  {$EXTENDEDSYNTAX ON}
  {$LONGSTRINGS ON}
  {$TYPEDADDRESS OFF}
  {$WRITEABLECONST OFF}
  {$RANGECHECKS OFF}
  {$OVERFLOWCHECKS OFF}
  {$IFDEF DEBUG}
    {$ASSERTIONS ON}
    {$DEBUGINFO ON}
    {$LOCALSYMBOLS ON}
    {$OPTIMIZATION OFF}
    {$STACKFRAMES ON}
  {$ELSE}
    {$ASSERTIONS ON}
    {$DEBUGINFO OFF}
    {$LOCALSYMBOLS OFF}
    {$OPTIMIZATION ON}
    {$STACKFRAMES OFF}
  {$ENDIF}
{$ENDIF}

uses

  WinApi.ActiveX.ObjBase,
  WinApi.ComBaseApi,
  System.Win.ComObj,
  System.Math,
  System.SysUtils,
  Vcl.Forms,
  Vcl.Themes,
  Vcl.Styles,

  frmMasterDeck in 'frmMasterDeck.pas' {MasterDeckFrm},
  frmSetup in 'frmSetup.pas' {frmSetup},
  RDJ.LibraryScanner in 'RDJ.LibraryScanner.pas',
  RDJ.Setup in 'RDJ.Setup.pas',
  RDJ.TagReader in 'RDJ.TagReader.pas',
  RDJ.TrackLibrary in 'RDJ.TrackLibrary.pas',
  RDJ.LibraryScanThread in 'RDJ.LibraryScanThread.pas',
  RDJ.InternalMixer in 'RDJ.InternalMixer.pas',
  MfWasApiRenderOutputEngine in 'MfWasApiRenderOutputEngine.pas',
  MfChannelDeckEngine in 'MfChannelDeckEngine.pas',
  frmMasterFxRack in 'frmMasterFxRack.pas' {frmMasterFxRack},
  frmTagEditor in 'frmTagEditor.pas' {frmTagEditor},
  RDJ.TagMetadata in 'RDJ.TagMetadata.pas',
  RDJ.TagWriter in 'RDJ.TagWriter.pas',
  MfLoopbackDeckEngine in 'MfLoopbackDeckEngine.pas',
  frmLoopbackDeck in 'frmLoopbackDeck.pas' {LoopbackDeckfrm},
  LoopBackCapture in 'LoopBackCapture.pas',
  frmChannelDeck in 'frmChannelDeck.pas' {ChannelDeckFrm},
  frmProcessPicker in 'frmProcessPicker.pas' {dlgProcessPicker},
  ProcessAudioPickerUtils in 'ProcessAudioPickerUtils.pas',
  MfAudioRecorder in 'MfAudioRecorder.pas',
  MfAudioFileWriter in 'MfAudioFileWriter.pas',
  RDJ_Common in 'RDJ_Common.pas',
  frmMainMDI in 'frmMainMDI.pas' {MainMDIFrm},
  MfMicrophoneFx in 'MfMicrophoneFx.pas',
  MfMicrophoneDeckEngine in 'MfMicrophoneDeckEngine.pas',
  MicrophoneDeckFrm in 'MicrophoneDeckFrm.pas' {MicrophoneDeckFrm},
  RDJ.JSon in 'RDJ.JSon.pas',
  RDJ.FilenameParser in 'RDJ.FilenameParser.pas',
  dlgMediaServer in 'dlgMediaServer.pas' {frmMediaServer},
  dlgHeosRemote in 'dlgHeosRemote.pas' {HeosRemoteFrm},
  Heos.Playback,
  AVR.Transport,
  Heos.Sockets,
  AVR.Discovery,
  RDJ.HeosOutput in 'RDJ.HeosOutput.pas',
  RDJ.HeosAudioServer in 'RDJ.HeosAudioServer.pas',
  RDJ.HeosAacEncoder in 'RDJ.HeosAacEncoder.pas',
  dlgAudioDevices in 'dlgAudioDevices.pas' {AudioDevicesDlg},
  RDJ.RdjPro.Compositor in 'RDJ.RdjPro.Compositor.pas',
  RDJ.RdjPro.AudioQueue in 'RDJ.RdjPro.AudioQueue.pas',
  RDJ.RdjPro.CaptureEngine in 'RDJ.RdjPro.CaptureEngine.pas',
  RDJ.RdjPro.SampleConverter in 'RDJ.RdjPro.SampleConverter.pas',
  RDJ.RdjPro.Mp4Recorder in 'RDJ.RdjPro.Mp4Recorder.pas',
  RDJ.RdjPro.BroadcastFmp4Recorder in 'RDJ.RdjPro.BroadcastFmp4Recorder.pas',
  RDJ.EqPlot in 'RDJ.EqPlot.pas',
  RDJ.Log in 'RDJ.Log.pas',
  RDJ.BackgroundAudio in 'RDJ.BackgroundAudio.pas',
  RDJ.RadioAudioServer in 'RDJ.RadioAudioServer.pas',
  RDJ.PlaylistTypes in 'RDJ.PlaylistTypes.pas',
  RDJ.AudioCheckThread in 'RDJ.AudioCheckThread.pas',
  frmPlaylistEditor in 'frmPlaylistEditor.pas' {frmPlaylistEditor},
  RDJ.AudioValidation in 'RDJ.AudioValidation.pas',
  RDJ.PlaylistDb in 'RDJ.PlaylistDb.pas',
  RDJ.M3u8 in 'RDJ.M3u8.pas',
  frmPlaylistPlanner in 'frmPlaylistPlanner.pas' {frmPlaylistPlanner},
  RDJ.PlaylistPlanner in 'RDJ.PlaylistPlanner.pas',
  RDJ.PlaylistPlannerDb in 'RDJ.PlaylistPlannerDb.pas',
  RDJ.PlaylistPlannerPlayback in 'RDJ.PlaylistPlannerPlayback.pas',
  RDJ.PlaylistManager in 'RDJ.PlaylistManager.pas',
  RDJ.RdjPro.CastFmp4Rebaser in 'RDJ.RdjPro.CastFmp4Rebaser.pas',
  RDJ.RdjPro.MirrorPlaylist in 'RDJ.RdjPro.MirrorPlaylist.pas',
  RDJ.BroadcastUiTiming in 'RDJ.BroadcastUiTiming.pas';

{$R *.res}

var
  SavedMask: TFPUExceptionMask;

begin

 try
   SavedMask:= GetExceptionMask;
   SetExceptionMask([exInvalidOp, exDenormalized, exZeroDivide, exOverflow, exUnderflow, exPrecision]);
   OleCheck(CoInitializeEx(nil,
                           COINIT_APARTMENTTHREADED));

 try
  RDJLogFmt('Application',
            'Process starting. Executable=%s Log=%s',
            [ParamStr(0), RDJLogFileName()]);

  try
    try
      Application.Initialize;
      Application.MainFormOnTaskbar := True;
      Application.Title := 'RDJ Pro';

      Application.CreateForm(frmMainMDI.TMainMDIFrm,
                             frmMainMDI.MainMDIFrm);

      // Autocreate the media server to reduce UI load during loopback rendering.
      Application.CreateForm(TfrmMediaServer, fMediaServer);

      RDJLog('Application',
             'Initialization complete; entering message loop.');

      if ParamStr(1)='--smoke' then
        Application.ProcessMessages
      else
        Application.Run;

      RDJLog('Application',
             'Message loop returned.');
    except
      on E: Exception do
        begin
          RDJLogFmt('Exception',
                    '%s: %s',
                    [E.ClassName,
                     E.Message]);
          raise;
        end;
    end;

  finally
    RDJLog('Application',
           'Process main routine ending.');
  end;

 finally
   FreeAndNil(fMediaServer);
   FreeAndNil(MainMDIFrm);
   CoUninitialize;
   ClearExceptions(False);
   SetExceptionMask(SavedMask);
 end;

 except on E:Exception do
   begin
     Writeln('FAIL: '+E.ClassName+': '+E.Message);Halt(1);
   end;
 end;

end.
