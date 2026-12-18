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
  System.SysUtils, System.Classes, Vcl.ExtCtrls,
  RDJ.PlaylistPlanner, frmChannelDeck;

type

  TRDJPlannerPlayback = class(TComponent)
  private
    FPlanner: TRDJPlanner;
    FTimer: TTimer;
    FDeck: TfrmChannelDeck;
    FChanging: Boolean;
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
    procedure ReleaseDeck;
    function GetStatus(): string;

  protected
    function ResolveDeck(const AIndex: Integer): TfrmChannelDeck; virtual;
    procedure Notification(AComponent: TComponent;
                            Operation: TOperation); override;

  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;

    procedure StartPlan(APlan: TRDJPlan;
                         const AScheduled: Boolean);
    procedure StopPlan;
    procedure SkipCurrent;

    property Planner: TRDJPlanner read FPlanner;
    property Status: string read GetStatus;
  end;

implementation

uses
  Winapi.Windows,
  frmMainMDI, RDJ.Log;


constructor TRDJPlannerPlayback.Create(AOwner: TComponent);
begin

  inherited Create(AOwner);
  FPlanner := TRDJPlanner.Create;
  FPlanner.OnPlay := PlayItem;
  FPlanner.OnStop := StopAudio;
  FPlanner.OnGain := SetGain;
  FTimer := TTimer.Create(Self);
  FTimer.Enabled := False;
  FTimer.Interval := 100;
  FTimer.OnTimer := TimerTick;
end;


destructor TRDJPlannerPlayback.Destroy;
begin

  FTimer.Enabled := False;
  StopPlan;
  FPlanner.Free;
  inherited Destroy;
end;


procedure TRDJPlannerPlayback.Notification(AComponent: TComponent;
                                           Operation: TOperation);
begin

  inherited Notification(AComponent, Operation);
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
  if Result = '' then
    Result := FPlanner.Status;
end;


function TRDJPlannerPlayback.ResolveDeck(const AIndex: Integer): TfrmChannelDeck;
begin

  Result := TMainMDIFrm(Owner).GetChannelDeck(AIndex);
end;


procedure TRDJPlannerPlayback.ReleaseDeck;
begin

  if not Assigned(FDeck) then
    Exit;

  FDeck.OnPlannerBoundary := nil;
  FDeck.OnPlannerPlaylistFinished := nil;
  FDeck.OnPlannerManualOverride := nil;
  FDeck.OnPlannerFault := nil;
  FDeck.SetPlannerGain(1.0);
  FDeck.chkRepeatPlay.Checked := FPreviousRepeat;
  FDeck.RemoveFreeNotification(Self);
  FDeck := nil;
end;


procedure TRDJPlannerPlayback.StartPlan(APlan: TRDJPlan;
                                        const AScheduled: Boolean);
begin

  if FPlanner.Active then
    raise Exception.Create('Stop the running plan before starting another plan.');

  APlan.Validate;
  ReleaseDeck;
  FDeck := ResolveDeck(APlan.ChannelIndex);
  if not Assigned(FDeck) then
    raise Exception.Create('The selected channel is not available. Initialize RDJ Pro first.');

  FPreviousRepeat := FDeck.chkRepeatPlay.Checked;
  FDeck.FreeNotification(Self);
  FDeck.OnPlannerBoundary := PlaybackBoundary;
  FDeck.OnPlannerPlaylistFinished := PlaylistFinished;
  FDeck.OnPlannerManualOverride := ManualOverride;
  FDeck.OnPlannerFault := PlaybackFault;
  FMetadataIndex := -1;
  FMetadataOccurrence := -1;
  FError := '';
  try

    FPlanner.Start(APlan, Now, AScheduled);
    FTimer.Enabled := FPlanner.Active;
    if not FPlanner.Active then
      ReleaseDeck;
    RDJLog('Planner', FPlanner.Status);
  except

    FPlanner.Stop(False);
    ReleaseDeck;
    raise;
  end;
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
    FDeck.StopPlaylistMode();
    FDeck.btnStopClick(nil);
    if ABumper then
      Hr := FDeck.LoadSingleTrack(AItem.BumperFile, True)
    else
      Hr := FDeck.PlayPlaylistByID(AItem.PlaylistID);

    Result := Hr >= 0;
    if not Result then
      RDJLog('Planner', Format('Cannot play "%s": 0x%.8x', [AItem.PlaylistName, Cardinal(Hr)]));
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

    FDeck.StopPlaylistMode();
    FDeck.btnStopClick(nil);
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

    FPlanner.Tick(Now);
  except

    on E: Exception do
      begin

        FError := 'Planner stopped: ' + E.Message;
        RDJLog('Planner', FError);
        FPlanner.Stop;
      end;
  end;

  if not FPlanner.Active then
    begin

      FTimer.Enabled := False;
      ReleaseDeck;
    end;
end;


procedure TRDJPlannerPlayback.PlaybackBoundary(Sender: TObject;
                                               var AHandled: Boolean);
begin

  if FChanging or not (FPlanner.State in [psBumper, psPlaying, psFinishingTrack]) then
    Exit;

  FDeck.chkRepeatPlay.Checked := False;
  AHandled := FPlanner.TrackEnded(Now);
end;


procedure TRDJPlannerPlayback.PlaylistFinished(Sender: TObject);
begin

  if not FChanging and (FPlanner.State in [psPlaying, psFinishingTrack]) then
    FPlanner.PlaylistEnded(Now);
end;


procedure TRDJPlannerPlayback.PlaybackFault(Sender: TObject);
begin

  if not FChanging and (FPlanner.State in [psBumper, psPlaying, psFinishingTrack]) then
    FPlanner.SkipCurrent(Now);
end;


procedure TRDJPlannerPlayback.ManualOverride(Sender: TObject);
begin

  if FChanging then
    Exit;

  FPlanner.Stop(False);
  FTimer.Enabled := False;
  ReleaseDeck;
  RDJLog('Planner', 'Manual channel control stopped the plan.');
end;


procedure TRDJPlannerPlayback.StopPlan;
begin

  FTimer.Enabled := False;
  FPlanner.Stop;
  ReleaseDeck;
end;


procedure TRDJPlannerPlayback.SkipCurrent;
begin

  FPlanner.SkipCurrent(Now);
end;

end.
