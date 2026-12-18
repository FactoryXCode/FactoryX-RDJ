// FactoryX
//
// Copyright: FactoryX. All rights reserved.
//
// Project: Media Foundation - MFPack - Samples
// Project location: https://sourceforge.net/projects/MFPack
//                   https://github.com/FactoryXCode/MfPack
// Module: RDJ.PlaylistPlannerPlayback.pas
// Kind: Pascal Unit
// Release date: 15-12-2026
// Language: ENU
//
// Revision Version: 4.1.0
// Description: Playlist plans, scheduled playback and show introductions.
//
// Company: FactoryX
// Intiator(s): Tony (maXcomX), Carmen (carmenh).
// Contributor(s): Tony Kalf (maXcomX), Carmen (carmenh).
//
//------------------------------------------------------------------------------
// CHANGE LOG
// Date       Person              Reason
// ---------- ------------------- ----------------------------------------------
// 15/11/2026 All                 Eels release  SDK 10.0.28000.2705 (Windows 11)
//------------------------------------------------------------------------------
//
// Remarks: Requires Windows 10 or higher.
//          Please, read documentation carefully!
//
// Related objects: -
// Related projects: MfPackX410
// Known Issues: -
//
// Compiler version: 23 up to 35
// SDK version: 10.0.28000.2705
//
// Todo: -
//
// =============================================================================
// Source: FactoryX.Code.
// =============================================================================
//
// LICENSE
//
// The contents of this file are subject to the Mozilla Public License
// Version 2.0 (the "License"); you may not use this file except in
// compliance with the License. You may obtain a copy of the License at
// https://www.mozilla.org/en-US/MPL/2.0/
//
// Software distributed under the License is distributed on an "AS IS"
// basis, WITHOUT WARRANTY OF ANY KIND, either express or implied. See the
// License for the specific language governing rights and limitations
// under the License.
//
// Non commercial users may distribute this sourcecode provided that this
// header is included in full at the top of the file.
// Commercial users are not allowed to distribute this sourcecode as part of
// their product.
//
//==============================================================================
unit RDJ.PlaylistPlannerPlayback;

interface

uses
  {System}
  System.SysUtils,
  System.Classes,
  {Vcl}
  Vcl.ExtCtrls,
  {Application}
  RDJ.PlaylistPlanner,
  frmChannelDeck;

type

  TRDJPlannerPlayback = class(TComponent)
  private
    FPlanner: TRDJPlanner;
    FTimer: TTimer;
    FDeck: TfrmChannelDeck;
    FChanging: Boolean;
    FInLiveShow: Boolean;
    FPreviousRepeat: Boolean;
    FMetadataIndex: Integer;
    FMetadataOccurrence: Integer;
    FError: string;

    function PlayItem(Sender: TObject;
                      const AItem: TRDJPlanItem;
                      const ABumper: Boolean): Boolean;

    procedure StopAudio(Sender: TObject);
    procedure SetGain(Sender: TObject;
                      const AGain: Double);

    procedure TimerTick(Sender: TObject);

    procedure PlaybackBoundary(Sender: TObject;
                               var AHandled: Boolean);

    procedure PlaylistFinished(Sender: TObject);
    procedure PlaybackFault(Sender: TObject);
    procedure ManualOverride(Sender: TObject);

    procedure HandleFailure(const AAction: string;
                            E: Exception);

    procedure LiveShowChanged(Sender: TObject;
                              const AItem: TRDJPlanItem;
                              const AStarting: Boolean;
                              const ANow: TDateTime);

    procedure PublishScheduleInfo();
    procedure ReleaseDeck();
    function GetStatus(): string;

  protected

    function PlannerTime(): TDateTime; virtual;
    procedure StopLiveSources; virtual;
    function ResolveDeck(const AIndex: Integer): TfrmChannelDeck; virtual;

    procedure Notification(AComponent: TComponent;
                           Operation: TOperation); override;

  public

    constructor Create(AOwner: TComponent); override;
    destructor Destroy(); override;

    function TryStartPlan(APlan: TRDJPlan;
                          const AScheduled: Boolean;
                          out AError: string;
                          const ARepeatWeekDays: Boolean = True;
                          const AStartToday: Boolean = False): Boolean;

    procedure StartPlan(APlan: TRDJPlan;
                        const AScheduled: Boolean);

    procedure SetDjBreakIn(const AActive: Boolean);
    procedure StopPlan();
    procedure SkipCurrent();

    property Planner: TRDJPlanner read FPlanner;
    property Status: string read GetStatus;
  end;


implementation

uses
  {WinApi}
  WinApi.Windows,
  {Application}
  frmMainMDI,
  RDJ.Log;


constructor TRDJPlannerPlayback.Create(AOwner: TComponent);
begin

  inherited Create(AOwner);

  FPlanner := TRDJPlanner.Create;
  FPlanner.OnLiveShow := LiveShowChanged;
  FPlanner.OnPlay := PlayItem;
  FPlanner.OnStop := StopAudio;
  FPlanner.OnGain := SetGain;
  FTimer := TTimer.Create(Self);
  FTimer.Enabled := False;
  FTimer.Interval := 100;
  FTimer.OnTimer := TimerTick;
end;


destructor TRDJPlannerPlayback.Destroy();
begin

  FTimer.Enabled := False;
  StopPlan;
  FTimer.Enabled := False;
  FPlanner.Free;

  inherited Destroy;
end;


procedure TRDJPlannerPlayback.Notification(AComponent: TComponent;
                                           Operation: TOperation);
begin

  inherited Notification(AComponent,
                         Operation);

  if (Operation = opRemove) and (AComponent = FDeck) then
    begin

      FDeck := nil;

      if Assigned(FPlanner) then
        FPlanner.Stop(False);

      if Assigned(FTimer) then
        FTimer.Enabled := False;
    end;
end;


function TRDJPlannerPlayback.GetStatus(): string;
begin

  Result := FError;

  if (Result = '') then
    Result := FPlanner.Status;
end;


function TRDJPlannerPlayback.ResolveDeck(const AIndex: Integer): TfrmChannelDeck;
begin

  Result := TMainMDIFrm(Owner).GetChannelDeck(AIndex);
end;


procedure TRDJPlannerPlayback.HandleFailure(const AAction: string;
                                            E: Exception);
begin

  FError := 'Planner error - ' + AAction + ': ' + E.Message;
  FTimer.Enabled := False;

  try
    FPlanner.Stop;

  except
    on StopError: Exception do
      FError := FError + ' | Stop failed: ' + StopError.Message;
  end;

  try
    ReleaseDeck();

  except
    on ReleaseError: Exception do
      FError := FError + ' | Release failed: ' + ReleaseError.Message;
  end;

  FPlanner.History.Add(FormatDateTime('hh:nn:ss', Now) + ' ' + FError);

  while FPlanner.History.Count > 500 do
    FPlanner.History.Delete(0);

  RDJLog('Planner',
         FError);

  PublishScheduleInfo();
end;

function TRDJPlannerPlayback.PlannerTime(): TDateTime;
begin

  Result := Now;
end;


procedure TRDJPlannerPlayback.StopLiveSources;
begin

  if Owner is TMainMDIFrm then
    TMainMDIFrm(Owner).StopPlannerLiveSources;
end;


procedure TRDJPlannerPlayback.LiveShowChanged(Sender: TObject;
                                              const AItem: TRDJPlanItem;
                                              const AStarting: Boolean;
                                              const ANow: TDateTime);
var
  Next: TRDJPlanItem;
  Start: TDateTime;

begin

  FChanging := True;

  try
    if AStarting then
      begin
        if not FInLiveShow and Assigned(FDeck) then
          begin
            FInLiveShow := True;
            FDeck.StopForPlanner;
            FDeck.SetPlannerGain(1.0);
            FDeck.chkRepeatPlay.Checked := FPreviousRepeat;
          end;

        if Owner is TMainMDIFrm then
          TMainMDIFrm(Owner).ApplyPlannerIdentity(AItem.ShowTitle,
                                                  AItem.DjTitle,
                                                  AItem.ArtworkFile);

        FMetadataIndex := FPlanner.ItemIndex;
        FMetadataOccurrence := FPlanner.OccurrenceNumber;
      end
    else
      begin

        // Consecutive live shows share the live input without cutting it.
        if not (FPlanner.NextItem(ANow,
                                  Next,
                                  Start) and (Next.Kind = pikLiveShow) and (Start <= ANow)) then
          begin
            StopLiveSources();
            FInLiveShow := False;
          end;
      end;

  finally
    FChanging := False;
  end;
end;


procedure TRDJPlannerPlayback.PublishScheduleInfo;
var
  Text: string;
  Seconds: Integer;
  LiveSeconds: Integer;

begin

  if not (Owner is TMainMDIFrm) then
    Exit;

  Text := FError;

  if (Text = '') or FPlanner.DjBreakInActive then
    Text := FPlanner.ScheduleInfo(PlannerTime());

  Seconds := FPlanner.TakeoverSeconds(PlannerTime());
  LiveSeconds := FPlanner.LiveStartSeconds(PlannerTime());

  TMainMDIFrm(Owner).UpdatePlannerScheduleInfo(Text,
                                               FPlanner.DjBreakInActive or
                                               ((Seconds >= 0) and
                                               (Seconds <= 300)) or
                                               ((LiveSeconds >= 0) and
                                               (LiveSeconds <= 300)));
end;


procedure TRDJPlannerPlayback.ReleaseDeck();
begin

  FInLiveShow := False;

  if not Assigned(FDeck) then
    Exit;

  FDeck.OnPlannerBoundary := nil;
  FDeck.OnPlannerPlaylistFinished := nil;
  FDeck.OnPlannerManualOverride := nil;
  FDeck.OnPlannerFault := nil;

  try
    FDeck.SetPlannerGain(1.0);

  finally
    FDeck.chkRepeatPlay.Checked := FPreviousRepeat;
    FDeck.RemoveFreeNotification(Self);
    FDeck := nil;
  end;
end;


function TRDJPlannerPlayback.TryStartPlan(APlan: TRDJPlan;
                                          const AScheduled: Boolean;
                                          out AError: string;
                                          const ARepeatWeekDays: Boolean;
                                          const AStartToday: Boolean): Boolean;
begin

  Result := False;
  AError := '';

  if FPlanner.DjBreakInActive then
    begin
      AError := 'Release DJ break-in before starting or arming a plan.';
      Exit;
    end;

  if FPlanner.Active then
    AError := 'Stop the running plan before starting another plan.'
  else
    if not Assigned(APlan) then
      AError := 'Select a plan first.'
    else
      AError := APlan.ValidationError(AScheduled);

  if (AError <> '') then
    Exit;

  try

    ReleaseDeck();
    FDeck := ResolveDeck(APlan.ChannelIndex);

    if not Assigned(FDeck) then
      begin
        AError := 'The selected channel is not available. Initialize RDJ Pro first.';
        Exit;
      end;

    FPreviousRepeat := FDeck.chkRepeatPlay.Checked;
    FDeck.FreeNotification(Self);
    FDeck.OnPlannerBoundary := PlaybackBoundary;
    FDeck.OnPlannerPlaylistFinished := PlaylistFinished;
    FDeck.OnPlannerManualOverride := ManualOverride;
    FDeck.OnPlannerFault := PlaybackFault;
    FMetadataIndex := -1;
    FMetadataOccurrence := -1;
    FError := '';
    FPlanner.Start(APlan, PlannerTime(), AScheduled, ARepeatWeekDays, AStartToday);
    FTimer.Enabled := FPlanner.Active;

    if not FPlanner.Active then
      ReleaseDeck;

    RDJLog('Planner', FPlanner.Status);
    PublishScheduleInfo();
    Result := True;

  except
    on E: Exception do
      begin
        HandleFailure('Start plan', E);
        AError := FError;
      end;
  end;
end;


procedure TRDJPlannerPlayback.StartPlan(APlan: TRDJPlan;
                                        const AScheduled: Boolean);
var
  Issue: string;

begin

  if not TryStartPlan(APlan,
                      AScheduled,
                      Issue) then
    raise Exception.Create(Issue);
end;


function TRDJPlannerPlayback.PlayItem(Sender: TObject;
                                      const AItem: TRDJPlanItem;
                                      const ABumper: Boolean): Boolean;
var
  Hr: HRESULT;

begin

  Result := False;

  if not Assigned(FDeck) then
    Exit;

  FChanging := True;

  try
    if (FMetadataIndex <> FPlanner.ItemIndex) or
       (FMetadataOccurrence <> FPlanner.OccurrenceNumber) then
      begin
        TMainMDIFrm(Owner).ApplyPlannerIdentity(AItem.ShowTitle,
                                                AItem.DjTitle,
                                                AItem.ArtworkFile);
        FMetadataIndex := FPlanner.ItemIndex;
        FMetadataOccurrence := FPlanner.OccurrenceNumber;
      end;

    FDeck.chkRepeatPlay.Checked := False;
    FDeck.StopForPlanner;

    if ABumper then
      Hr := FDeck.LoadSingleTrack(AItem.BumperFile,
                                  True)
    else
      Hr := FDeck.PlayPlaylistByID(AItem.PlaylistID);

    Result := Hr >= 0;
    if not Result then
      RDJLog('Planner', Format('Cannot play "%s": 0x%.8x',
                               [AItem.PlaylistName, Cardinal(Hr)]));

  finally
    FChanging := False;
  end;
end;


procedure TRDJPlannerPlayback.StopAudio(Sender: TObject);
begin

  if not Assigned(FDeck) then
    Exit;

  FChanging := True;

  try
    FDeck.StopForPlanner;

  finally
    FChanging := False;
  end;
end;


procedure TRDJPlannerPlayback.SetGain(Sender: TObject;
                                      const AGain: Double);
begin

  if Assigned(FDeck) then
    FDeck.SetPlannerGain(AGain);
end;


procedure TRDJPlannerPlayback.TimerTick(Sender: TObject);
begin

  try
    FPlanner.Tick(PlannerTime());

    if not FPlanner.Active and not FPlanner.DjBreakInActive then
      begin
        FTimer.Enabled := False;
        ReleaseDeck();
      end;

    PublishScheduleInfo;

  except
    on E: Exception do
      HandleFailure('Scheduled playback', E);
  end;
end;


procedure TRDJPlannerPlayback.PlaybackBoundary(Sender: TObject;
                                               var AHandled: Boolean);
begin

  try
    if FChanging or not (FPlanner.State in [psBumper, psPlaying, psFinishingTrack]) then
      Exit;

    FDeck.chkRepeatPlay.Checked := False;
    AHandled := FPlanner.TrackEnded(PlannerTime());

  except
    on E: Exception do
      begin
        AHandled := True;
        HandleFailure('Track transition', E);
      end;
  end;
end;


procedure TRDJPlannerPlayback.PlaylistFinished(Sender: TObject);
begin

  try
    if not FChanging and (FPlanner.State in [psPlaying, psFinishingTrack]) then
      FPlanner.PlaylistEnded(PlannerTime());

  except
    on E: Exception do
      HandleFailure('Playlist transition', E);
  end;
end;


procedure TRDJPlannerPlayback.PlaybackFault(Sender: TObject);
begin

  try
    if not FChanging and FPlanner.DjBreakInActive then
      begin
        FPlanner.DjBreakInTransportChanged;
        Exit;
      end;

    if not FChanging and (FPlanner.State in [psBumper, psPlaying, psFinishingTrack]) then
      FPlanner.SkipCurrent(PlannerTime());

  except

    on E: Exception do
      HandleFailure('Playback recovery', E);
  end;
end;


procedure TRDJPlannerPlayback.ManualOverride(Sender: TObject);
begin

  try
    if FChanging then
      Exit;

    if FPlanner.DjBreakInActive then
      begin
        FPlanner.DjBreakInTransportChanged;
        Exit;
      end;

    if FInLiveShow then
      Exit;

    FPlanner.Stop(False);
    FTimer.Enabled := False;
    ReleaseDeck;
    RDJLog('Planner',
           'Manual channel control stopped the plan.');
    PublishScheduleInfo();

  except
    on E: Exception do
      HandleFailure('Manual channel control',
                    E);
  end;
end;


procedure TRDJPlannerPlayback.SetDjBreakIn(const AActive: Boolean);
begin

  try
    if AActive then
      FPlanner.BeginDjBreakIn(PlannerTime())
    else
      FPlanner.EndDjBreakIn(PlannerTime());

    FTimer.Enabled := FPlanner.Active or FPlanner.DjBreakInActive;
    PublishScheduleInfo();

  except
    on E: Exception do
      HandleFailure('DJ break-in handover', E);
  end;
end;


procedure TRDJPlannerPlayback.StopPlan();
begin

  try
    FTimer.Enabled := False;
    FPlanner.Stop();
    ReleaseDeck();
    FTimer.Enabled := FPlanner.DjBreakInActive;
    PublishScheduleInfo();

  except
    on E: Exception do
      HandleFailure('Stop plan', E);
  end;
end;


procedure TRDJPlannerPlayback.SkipCurrent();
begin

  try
    FPlanner.SkipCurrent(PlannerTime());
    PublishScheduleInfo();

  except
    on E: Exception do
      HandleFailure('Skip entry',
                    E);
  end;
end;


end.
