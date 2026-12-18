// FactoryX
//
// Copyright: FactoryX. All rights reserved.
//
// Project: Media Foundation - MFPack - Samples
// Project location: https://sourceforge.net/projects/MFPack
//                   https://github.com/FactoryXCode/MfPack
// Module: RDJ.PlaylistPlanner.pas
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
unit RDJ.PlaylistPlanner;

interface

uses
  {System}
  System.SysUtils,
  System.Classes,
  System.Math,
  System.Generics.Collections,
  {Application}
  RDJ.PlaylistTypes;

type

  TRDJPlanItemKind = (pikPlaylist, pikLiveShow);
  TRDJPlanEndPolicy = (pepFinishTrack, pepFadeAtEnd);
  TRDJPlanWeekDay = (pwdMonday, pwdTuesday, pwdWednesday, pwdThursday,
                    pwdFriday, pwdSaturday, pwdSunday);
  TRDJPlanWeekDays = set of TRDJPlanWeekDay;
  TRDJPlannerState = (psStopped, psWaiting, psBumper, psPlaying,
                     psFinishingTrack, psComplete, psWaitingDay, psLiveShow);

  TRDJPlanItem = record
    Kind: TRDJPlanItemKind;
    PlaylistID: Integer;
    PlaylistName: string;
    Enabled: Boolean;
    StartMinute: Integer;
    EndMinute: Integer;
    EndPolicy: TRDJPlanEndPolicy;
    FadeSeconds: Integer;
    RepeatToFill: Boolean;
    BumperFile: string;
    ShowTitle: string;
    DjTitle: string;
    ArtworkFile: string;
  end;

  TRDJPlan = class
  public
    PlanID: Integer;
    Name: string;
    ChannelIndex: Integer;
    RepeatWeekDays: TRDJPlanWeekDays;
    Items: TList<TRDJPlanItem>;

    constructor Create();
    destructor Destroy(); override;

    function HasTimeSlots(): Boolean;
    function ValidationError(const AScheduled: Boolean = False): string;
    procedure Validate();
  end;

  // Events
  TRDJPlannerPlayEvent = function(Sender: TObject;
                                  const AItem: TRDJPlanItem;
                                  const ABumper: Boolean): Boolean of object;

  TRDJPlannerLiveEvent = procedure(Sender: TObject;
                                   const AItem: TRDJPlanItem;
                                   const AStarting: Boolean;
                                   const ANow: TDateTime) of object;

  TRDJPlannerGainEvent = procedure(Sender: TObject;
                                   const AGain: Double) of object;

  TRDJPlanner = class
  private
    FItems: TList<TRDJPlanItem>;
    FStarts: array of TDateTime;
    FEnds: array of TDateTime;
    FStartOffsets: array of TDateTime;
    FEndOffsets: array of TDateTime;
    FRepeatWeekDays: TRDJPlanWeekDays;
    FAnchorDay: TDateTime;
    FLastEndOffset: TDateTime;
    FOccurrenceNumber: Integer;
    FIndex: Integer;
    FState: TRDJPlannerState;
    FDjBreakInActive: Boolean;
    FDjBreakInStarted: TDateTime;
    FDjBreakInBumperEnded: Boolean;
    FDjBreakInPlaylistEnded: Boolean;
    FDjBreakInTransportChanged: Boolean;
    FScheduled: Boolean;
    FHasLiveShows: Boolean;
    FStatus: string;
    FLog: TStringList;
    FOnLiveShow: TRDJPlannerLiveEvent;
    FOnPlay: TRDJPlannerPlayEvent;
    FOnStop: TNotifyEvent;
    FOnGain: TRDJPlannerGainEvent;

    procedure LiveChanged(const AStarting: Boolean;
                          const ANow: TDateTime);

    function DjBreakInInfo(const ANow: TDateTime): string;
    procedure Log(const AMessage: string);
    procedure SetGain(const AGain: Double);
    procedure StopAudio();
    procedure Advance(const ANow: TDateTime);
    procedure BeginItem(const ANow: TDateTime);

    procedure ScheduleNext(const ANow: TDateTime;
                           const AAfterDay: TDateTime);

    procedure BeginOccurrence(const ANow: TDateTime);
    function Play(const ABumper: Boolean): Boolean;
    function GetActive(): Boolean;

  public
    constructor Create();
    destructor Destroy(); override;

    procedure Start(APlan: TRDJPlan;
                    const ANow: TDateTime;
                    const AScheduled: Boolean;
                    const ARepeatWeekDays: Boolean = True;
                    const AStartToday: Boolean = False);

    procedure Stop(const AStopAudio: Boolean = True);
    procedure Tick(const ANow: TDateTime);
    function TrackEnded(const ANow: TDateTime): Boolean;
    procedure PlaylistEnded(const ANow: TDateTime);
    procedure SkipCurrent(const ANow: TDateTime);

    function NextItem(const ANow: TDateTime;
                      out AItem: TRDJPlanItem;
                      out AStart: TDateTime): Boolean;

    function NextLiveShow(const ANow: TDateTime;
                          out AItem: TRDJPlanItem;
                          out AStart: TDateTime): Boolean;

    function LiveStartSeconds(const ANow: TDateTime): Integer;
    function TakeoverSeconds(const ANow: TDateTime): Integer;
    function ScheduleInfo(const ANow: TDateTime): string;

    procedure BeginDjBreakIn(const ANow: TDateTime);
    procedure EndDjBreakIn(const ANow: TDateTime);
    procedure DjBreakInTransportChanged;

    property OnLiveShow: TRDJPlannerLiveEvent read FOnLiveShow write FOnLiveShow;
    property DjBreakInActive: Boolean read FDjBreakInActive;
    property Active: Boolean read GetActive;
    property State: TRDJPlannerState read FState;
    property ItemIndex: Integer read FIndex;
    property OccurrenceNumber: Integer read FOccurrenceNumber;
    property Status: string read FStatus;
    property History: TStringList read FLog;
    property OnPlay: TRDJPlannerPlayEvent read FOnPlay write FOnPlay;
    property OnStop: TNotifyEvent read FOnStop write FOnStop;
    property OnGain: TRDJPlannerGainEvent read FOnGain write FOnGain;
  end;

  function RDJEmptyPlanItem(): TRDJPlanItem;
  function RDJPlanTimeText(const AMinute: Integer): string;

  function RDJTryParsePlanTime(const AText: string;
                               out AMinute: Integer;
                               out AError: string): Boolean;

  function RDJParsePlanTime(const AText: string): Integer;
  function RDJPlanWeekDaysMask(const ADays: TRDJPlanWeekDays): Integer;
  function RDJPlanWeekDaysFromMask(const AMask: Integer): TRDJPlanWeekDays;


implementation

function RDJPlanWeekDaysMask(const ADays: TRDJPlanWeekDays): Integer;
var
  Day: TRDJPlanWeekDay;

begin

  Result := 0;
  for Day := Low(TRDJPlanWeekDay) to High(TRDJPlanWeekDay) do
    if Day in ADays then
      Result := Result or (1 shl Ord(Day));
end;


function RDJPlanWeekDaysFromMask(const AMask: Integer): TRDJPlanWeekDays;
var
  Day: TRDJPlanWeekDay;

begin

  if (AMask < 0) or (AMask > 127) then
    raise Exception.Create('The saved plan has an invalid weekday setting.');

  Result := [];
  for Day := Low(TRDJPlanWeekDay) to High(TRDJPlanWeekDay) do
    if (AMask and (1 shl Ord(Day))) <> 0 then
      Include(Result, Day);
end;


function RDJPlanMinutesToDays(const AMinutes: Integer): TDateTime;
begin

  Result := AMinutes;
  Result := Result / 1440;
end;


function RDJEmptyPlanItem(): TRDJPlanItem;
begin

  Result := Default(TRDJPlanItem);
  Result.Enabled := True;
  Result.StartMinute := -1;
  Result.EndMinute := -1;
  Result.FadeSeconds := 3;
  Result.RepeatToFill := True;
end;


function RDJPlanTimeText(const AMinute: Integer): string;
begin

  Result := '';
  if (AMinute >= 0) then
    Result := Format('%.2d:%.2d',
                     [AMinute div 60, AMinute mod 60]);
end;


function RDJTryParsePlanTime(const AText: string;
                             out AMinute: Integer;
                             out AError: string): Boolean;
var
  S: string;
  Hour: Integer;
  Minute: Integer;

begin

  Result := False;
  AMinute := -1;
  AError := '';
  S := Trim(AText);

  if (S = '') then
    Exit(True);

  S := StringReplace(S,
                     '.',
                     ':',
                     [rfReplaceAll]);

  if (Length(S) <> 5) or (S[3] <> ':') then
    begin

      AError := 'Enter a time as HH:MM, or leave both times empty.';
      Exit;
    end;

  if not TryStrToInt(Copy(S, 1, 2), Hour) or not TryStrToInt(Copy(S, 4, 2), Minute) or
     (Hour < 0) or (Hour > 23) or (Minute < 0) or (Minute > 59) then
    begin
      AError := 'The playlist time must be between 00:00 and 23:59.';
      Exit;
    end;

  AMinute := Hour * 60 + Minute;
  Result := True;
end;


function RDJParsePlanTime(const AText: string): Integer;
var
  Issue: string;

begin

  if not RDJTryParsePlanTime(AText,
                             Result,
                             Issue) then
    raise Exception.Create(Issue);
end;


constructor TRDJPlan.Create();
begin

  inherited Create;

  Items := TList<TRDJPlanItem>.Create;
end;


destructor TRDJPlan.Destroy();
begin

  Items.Free;

  inherited Destroy;
end;


function TRDJPlan.HasTimeSlots(): Boolean;
var
  Item: TRDJPlanItem;

begin

  Result := False;

  for Item in Items do
    if Item.Enabled and (Item.StartMinute >= 0) then
      Exit(True);
end;


function TRDJPlan.ValidationError(const AScheduled: Boolean): string;
var
  Item: TRDJPlanItem;
  I, Count, DayOffset, PreviousMinute, PreviousEnd, Start, Duration: Integer;

begin

  Result := '';

  if (Trim(Name) = '') then
    Exit('Enter a name for the plan.');

  if (ChannelIndex < 0) then
    Exit('Select a channel for the plan.');

  if (Items.Count > 1000) then
    Exit('A plan can contain at most 1000 entries.');

  Count := 0;
  DayOffset := 0;
  PreviousMinute := -1;
  PreviousEnd := 0;

  for I := 0 to Items.Count - 1 do
    begin

      Item := Items[I];

      if not Item.Enabled then
        Continue;

      Inc(Count);

      if (Item.Kind = pikPlaylist) and (Item.PlaylistID <= 0) then
        Exit(Format('Select a playlist for entry %d.', [I + 1]));

      if (Item.Kind = pikLiveShow) and ((Item.StartMinute < 0) or (Item.EndMinute < 0)) then
        Exit(Format('Live show entry %d needs both start and end times.', [I + 1]));

      if (Item.StartMinute < -1) or (Item.StartMinute > 1439) or
         (Item.EndMinute < -1) or (Item.EndMinute > 1439) or
         ((Item.StartMinute < 0) <> (Item.EndMinute < 0)) then
        Exit(Format('Entry %d needs both start and end times, or neither.', [I + 1]));

      if (Item.StartMinute >= 0) and (Item.StartMinute = Item.EndMinute) then
        Exit(Format('Entry %d has identical start and end times.', [I + 1]));

      if (Item.Kind = pikPlaylist) and ((Item.FadeSeconds < 1) or (Item.FadeSeconds > 60)) then
        Exit(Format('Entry %d needs a fade duration from 1 to 60 seconds.', [I + 1]));

      if not AScheduled then
        Continue;

      if (Count = 1) and (Item.StartMinute < 0) then
        Exit('A scheduled plan needs a time frame on its first enabled entry.');

      if (Item.StartMinute < 0) then
        Continue;

      if (Item.StartMinute < PreviousMinute) then
        Inc(DayOffset);

      Start := DayOffset * 1440 + Item.StartMinute;
      Duration := Item.EndMinute - Item.StartMinute;

      if (Duration <= 0) then
        Inc(Duration, 1440);

      if (Start < PreviousEnd) then
        Exit(Format('The time frame for "%s" overlaps the previous time frame.',
                    [Item.PlaylistName]));

      PreviousMinute := Item.StartMinute;
      PreviousEnd := Start + Duration;
    end;

  if (Count = 0) then
    Result := 'Add at least one enabled playlist to the plan.';
end;


procedure TRDJPlan.Validate();
var
  Issue: string;

begin

  Issue := ValidationError();

  if (Issue <> '') then
    raise Exception.Create(Issue);
end;


constructor TRDJPlanner.Create();
begin

  inherited Create;

  FItems := TList<TRDJPlanItem>.Create;
  FLog := TStringList.Create;
  FIndex := -1;
  FState := psStopped;
  FStatus := 'Planner stopped.';
end;


destructor TRDJPlanner.Destroy();
begin

  FItems.Free;
  FLog.Free;
  inherited Destroy;
end;


procedure TRDJPlanner.LiveChanged(const AStarting: Boolean;
                                   const ANow: TDateTime);
begin

  if Assigned(FOnLiveShow) then
    FOnLiveShow(Self,
                FItems[FIndex],
                AStarting,
                ANow);
end;


function TRDJPlanner.NextItem(const ANow: TDateTime;
                              out AItem: TRDJPlanItem;
                              out AStart: TDateTime): Boolean;
var
  I: Integer;
  Attempt: Integer;
  Candidate: TDateTime;
  Day: TRDJPlanWeekDay;

begin

  Result := False;
  AItem := RDJEmptyPlanItem();
  AStart := 0;

  if not Active then
    Exit;

  if (FState = psWaitingDay) then
    begin
      AItem := FItems[0];
      AStart := FAnchorDay + FStartOffsets[0];
      Exit(True);
    end;

  if (FState = psWaiting) and (FIndex >= 0) and (FStarts[FIndex] > ANow) then
    begin
      AItem := FItems[FIndex];
      AStart := FStarts[FIndex];
      Exit(True);
    end;

  for I := FIndex + 1 to FItems.Count - 1 do
    if (FEnds[I] = 0) or (FEnds[I] > ANow) then
      begin
        AItem := FItems[I];
        AStart := FStarts[I];

        if (AStart <= 0) and (FIndex >= 0) then
          AStart := FEnds[FIndex];

        Exit(True);
      end;

  if (FRepeatWeekDays = []) then
    Exit;

  Candidate := FAnchorDay + 1;
  for Attempt := 0 to Trunc(FLastEndOffset) + 14 do
    begin
      Day := TRDJPlanWeekDay((DayOfWeek(Candidate) + 5) mod 7);

      if (Day in FRepeatWeekDays) and (Candidate + FLastEndOffset > ANow) then
        begin
          AItem := FItems[0];
          AStart := Candidate + FStartOffsets[0];
          Exit(True);
        end;

      Candidate := Candidate + 1;
    end;
end;


function TRDJPlanner.NextLiveShow(const ANow: TDateTime;
                                  out AItem: TRDJPlanItem;
                                  out AStart: TDateTime): Boolean;
var
  I: Integer;
  First: Integer;
  Attempt: Integer;
  Candidate: TDateTime;
  Start: TDateTime;
  Day: TRDJPlanWeekDay;

begin

  Result := False;
  AItem := RDJEmptyPlanItem();
  AStart := 0;

  if not Active or not FScheduled or not FHasLiveShows then
    Exit;

  First := FIndex;

  if (First < 0) then
    First := 0;

  for I := First to FItems.Count - 1 do
    if FItems[I].Kind = pikLiveShow then
      begin
        Start := FStarts[I];

        if (FState = psWaitingDay) then
          Start := FAnchorDay + FStartOffsets[I];

        if (Start > ANow) then
          begin

            AItem := FItems[I];
            AStart := Start;
            Exit(True);
          end;
      end;

  if FRepeatWeekDays = [] then
    Exit;

  Candidate := FAnchorDay + 1;

  if (Candidate + FLastEndOffset) <= ANow then
    Candidate := Trunc(ANow) - Trunc(FLastEndOffset);

  if (Candidate <= FAnchorDay) then
    Candidate := FAnchorDay + 1;

  for Attempt := 0 to Trunc(FLastEndOffset) + 14 do
    begin
      Day := TRDJPlanWeekDay((DayOfWeek(Candidate) + 5) mod 7);

      if Day in FRepeatWeekDays then
        for I := 0 to FItems.Count - 1 do
          if (FItems[I].Kind = pikLiveShow) and (Candidate + FStartOffsets[I] > ANow) then
            begin
              AItem := FItems[I];
              AStart := Candidate + FStartOffsets[I];
              Exit(True);
            end;

      Candidate := Candidate + 1;
    end;
end;


function TRDJPlanner.LiveStartSeconds(const ANow: TDateTime): Integer;
var
  Item: TRDJPlanItem;
  Start: TDateTime;

begin

  Result := -1;
  if NextLiveShow(ANow,
                  Item,
                  Start) then
    begin
      Result := Ceil((Start - ANow) * 86400.0 - 0.001);

      if (Result < 0) then
        Result := 0;
    end;
end;



function TRDJPlanner.TakeoverSeconds(const ANow: TDateTime): Integer;
begin

  Result := -1;

  if (FState = psLiveShow) and (FIndex >= 0) then
    begin
      Result := Ceil((FEnds[FIndex] - ANow) * 86400.0 - 0.001);

      if (Result < 0) then
        Result := 0;
    end;
end;


function TRDJPlanner.ScheduleInfo(const ANow: TDateTime): string;
var
  Item: TRDJPlanItem;
  Start: TDateTime;
  Seconds: Integer;
  Title, Countdown: string;
  HasNext, StartingLive: Boolean;
  LiveItem: TRDJPlanItem;
  LiveStart: TDateTime;
  LiveSeconds: Integer;

  // Helper
  function EntryTitle(const AItem: TRDJPlanItem): string;
  begin
    Result := AItem.ShowTitle;

    if (Result = '') then
      Result := AItem.PlaylistName;

    if (Result = '') then
      Result := 'Live show';

    if (AItem.DjTitle <> '') then
      Result := Result + ' / ' + AItem.DjTitle;

    if (AItem.Kind = pikLiveShow) then
      Result := 'LIVE: ' + Result;
  end;

begin

  if not Active then
    begin
      Result := FStatus;

      if FDjBreakInActive then
        Result := DjBreakInInfo(ANow) + sLineBreak + 'No planner schedule is armed.';
      Exit;
    end;

  Result := FStatus;

  if (FIndex >= 0) and (FIndex < FItems.Count) then
    begin

      Result := EntryTitle(FItems[FIndex]);

      if (FEnds[FIndex] > 0) then
        Result := Result + sLineBreak + 'Slot ends: ' + FormatDateTime('ddd hh:nn', FEnds[FIndex]);
    end;

  Seconds := TakeoverSeconds(ANow);
  HasNext := NextItem(ANow, Item, Start);

  if not FDjBreakInActive and (Seconds >= 0) and (Seconds <= 300) then
    begin
      Countdown := 'PLANNER TAKEOVER IN';

      if not HasNext then
        Countdown := 'LIVE SLOT ENDS IN'
      else
        if (Item.Kind = pikLiveShow) and (Start <= FEnds[FIndex]) then
          Countdown := 'LIVE HANDOVER IN';

      Result := Format('%s %.2d:%.2d',
                       [Countdown, Seconds div 60, Seconds mod 60]) + sLineBreak + Result;
    end;

  LiveSeconds := LiveStartSeconds(ANow);
  StartingLive := not FDjBreakInActive and (FState <> psLiveShow) and (LiveSeconds >= 0) and (LiveSeconds <= 300);

  if StartingLive and NextLiveShow(ANow,
                                   LiveItem,
                                   LiveStart) then
    begin
      Result := Format('DJ TAKEOVER IN %.2d:%.2d',
                       [LiveSeconds div 60, LiveSeconds mod 60]) + sLineBreak + EntryTitle(LiveItem) + sLineBreak + 'Starts: ' + FormatDateTime('ddd hh:nn', LiveStart);

      // The banner already identifies the next entry when it is this live show.
      if HasNext and (Item.Kind = pikLiveShow) and (Abs(Start - LiveStart) < 0.001 / 86400.0) then
        HasNext := False;
    end;

  if HasNext then
    begin
      Title := EntryTitle(Item);

      if (Start > 0) then
        Title := FormatDateTime('ddd hh:nn',
                                Start) + ' - ' + Title;

      Result := Result + sLineBreak + 'Next: ' + Title;
    end
  else
    if not StartingLive then
      Result := Result + sLineBreak + 'Next: end of plan';

  if FDjBreakInActive then
    Result := DjBreakInInfo(ANow) + sLineBreak + Result;
end;


procedure TRDJPlanner.BeginDjBreakIn(const ANow: TDateTime);
begin

  if FDjBreakInActive then
    Exit;

  FDjBreakInActive := True;
  FDjBreakInStarted := ANow;
  FDjBreakInBumperEnded := False;
  FDjBreakInPlaylistEnded := False;
  FDjBreakInTransportChanged := False;

  Log('DJ break-in started. Scheduled takeovers are held.');
end;


procedure TRDJPlanner.DjBreakInTransportChanged;
begin

  if FDjBreakInActive then
    FDjBreakInTransportChanged := True;
end;


function TRDJPlanner.DjBreakInInfo(const ANow: TDateTime): string;
var
  Seconds: Integer;

begin

  Seconds := Trunc((ANow - FDjBreakInStarted) * 86400.0 + 0.001);

  if (Seconds < 0) then
    Seconds := 0;

  Result := Format('DJ BREAK-IN ACTIVE %.2d:%.2d',
                   [Seconds div 60, Seconds mod 60]) + sLineBreak + 'Music muted; takeovers held. Ctrl+Shift+B to release.';
end;


procedure TRDJPlanner.EndDjBreakIn(const ANow: TDateTime);
var
  Index: Integer;
  Occurrence: Integer;
  BumperEnded: Boolean;
  PlaylistFinished: Boolean;
  Reload: Boolean;

begin

  if not FDjBreakInActive then
    Exit;

  BumperEnded := FDjBreakInBumperEnded;
  PlaylistFinished := FDjBreakInPlaylistEnded;
  Reload := FDjBreakInTransportChanged;
  FDjBreakInActive := False;
  FDjBreakInBumperEnded := False;
  FDjBreakInPlaylistEnded := False;
  FDjBreakInTransportChanged := False;

  if not Active then
    begin
      Log('DJ break-in ended. No active planner schedule.');
      Exit;
    end;

  Log('DJ break-in ended. Following the current clock slot.');
  Index := FIndex;
  Occurrence := FOccurrenceNumber;

  if (FState <> psWaitingDay) and (FIndex >= 0) and (FEnds[FIndex] > 0) and (ANow >= FEnds[FIndex]) then
    Advance(ANow);

  Tick(ANow);

  if not Active or (FIndex <> Index) or (FOccurrenceNumber <> Occurrence) or (FState = psLiveShow) then
    Exit;

  if Reload and (FState in [psBumper, psPlaying, psFinishingTrack]) then
    begin
      StopAudio;

      if Play(False) then
        begin
          FState := psPlaying;
          Log('Playing: ' + FItems[FIndex].PlaylistName);
        end
      else
        Advance(ANow);
    end
  else
    if BumperEnded and (FState = psBumper) then
      TrackEnded(ANow)
    else
      if PlaylistFinished and (FState in [psPlaying, psFinishingTrack]) then
        PlaylistEnded(ANow);
end;


procedure TRDJPlanner.Log(const AMessage: string);
begin

  FStatus := AMessage;
  FLog.Add(AMessage);

  if (FLog.Count > 500) then
    FLog.Delete(0);
end;


function TRDJPlanner.GetActive(): Boolean;
begin

  Result := FState in [psWaiting, psBumper, psPlaying, psFinishingTrack, psWaitingDay, psLiveShow];
end;


procedure TRDJPlanner.SetGain(const AGain: Double);
begin

  if Assigned(FOnGain) then
    FOnGain(Self,
            AGain);
end;


procedure TRDJPlanner.StopAudio();
begin

  if Assigned(FOnStop) then
    FOnStop(Self);

  SetGain(1.0);
end;


procedure TRDJPlanner.Stop(const AStopAudio: Boolean);
var
  WasLive: Boolean;

begin

  WasLive := FState = psLiveShow;
  FState := psStopped;
  FRepeatWeekDays := [];

  if AStopAudio and not WasLive then
    StopAudio
  else
    SetGain(1.0);

  Log('Planner stopped.');
end;


procedure TRDJPlanner.Start(APlan: TRDJPlan;
                            const ANow: TDateTime;
                            const AScheduled: Boolean;
                            const ARepeatWeekDays: Boolean;
                            const AStartToday: Boolean);
var
  I: Integer;
  DayOffset: Integer;
  PreviousMinute: Integer;
  Minutes: Integer;
  Item: TRDJPlanItem;
  PreviousEnd: TDateTime;
  BaseDay: TDateTime;

begin

  APlan.Validate;

  if Active then
    raise Exception.Create('Stop the running plan before starting another plan.');

  FItems.Clear;

  for I := 0 to APlan.Items.Count - 1 do
    if APlan.Items[I].Enabled then
      FItems.Add(APlan.Items[I]);

  FHasLiveShows := False;

  for I := 0 to FItems.Count - 1 do
    if FItems[I].Kind = pikLiveShow then
      begin
        FHasLiveShows := True;
        Break;
      end;

  if AScheduled and (FItems[0].StartMinute < 0) then
    raise Exception.Create('A scheduled plan needs a time frame on its first enabled entry.');

  FScheduled := AScheduled;
  FRepeatWeekDays := [];
  FOccurrenceNumber := 0;
  FLastEndOffset := 0;

  if AScheduled and ARepeatWeekDays then
    FRepeatWeekDays := APlan.RepeatWeekDays;


  SetLength(FStarts,
            FItems.Count);

  SetLength(FEnds,
            FItems.Count);

  SetLength(FStartOffsets,
            FItems.Count);

  SetLength(FEndOffsets,
            FItems.Count);

  DayOffset := 0;
  PreviousMinute := -1;
  PreviousEnd := 0;
  BaseDay := Trunc(ANow);

  for I := 0 to FItems.Count - 1 do
    begin
      FStarts[I] := 0;
      FEnds[I] := 0;
      FStartOffsets[I] := 0;
      FEndOffsets[I] := 0;
      Item := FItems[I];

      if Item.StartMinute < 0 then
        Continue;

      Minutes := Item.EndMinute - Item.StartMinute;

      if (Minutes <= 0) then
        Inc(Minutes,
            1440);

      if FScheduled then
        begin

          if (Item.StartMinute < PreviousMinute) then
            Inc(DayOffset);

          FStarts[I] := BaseDay + DayOffset + RDJPlanMinutesToDays(Item.StartMinute);
          FEnds[I] := FStarts[I] + RDJPlanMinutesToDays(Minutes);
          FStartOffsets[I] := FStarts[I] - BaseDay;
          FEndOffsets[I] := FEnds[I] - BaseDay;

          if (FEndOffsets[I] > FLastEndOffset) then
            FLastEndOffset := FEndOffsets[I];

          if (FStarts[I] + (0.001 / 86400.0) < PreviousEnd) then
            raise Exception.CreateFmt('The time frame for "%s" overlaps the previous time frame.', [Item.PlaylistName]);

          PreviousMinute := Item.StartMinute;
          PreviousEnd := FEnds[I];
        end;
    end;

  FIndex := -1;
  FLog.Clear();
  FState := psWaiting;
  Log('Started plan: ' + APlan.Name);

  if (FRepeatWeekDays <> []) then
    begin
      if AStartToday then
        begin

          // Start now joins today even when today is not a selected repeat day.
          FAnchorDay := BaseDay;
          BeginOccurrence(ANow);
        end
      else
        begin

          ScheduleNext(ANow,
                       0);
          Tick(ANow);
        end;
    end
  else
    begin

      FOccurrenceNumber := 1;
      Advance(ANow);
    end;
end;


procedure TRDJPlanner.ScheduleNext(const ANow: TDateTime;
                                   const AAfterDay: TDateTime);
var
  Candidate: TDateTime;
  Day: TRDJPlanWeekDay;
  I: Integer;
  SearchLimit: Integer;

begin

  // An overnight occurrence belongs to its start day. Look back far enough
  // to find a selected start day whose final time frame has not yet ended.
  Candidate := Trunc(ANow);
  Candidate := Candidate - Trunc(FLastEndOffset);

  if (Candidate <= AAfterDay) then
    Candidate := AAfterDay + 1;

  SearchLimit := Trunc(FLastEndOffset) + 14;

  for I := 0 to SearchLimit do
    begin

      // SysUtils numbers Sunday as 1; saved plan masks start with Monday.
      Day := TRDJPlanWeekDay((DayOfWeek(Candidate) + 5) mod 7);

      if (Day in FRepeatWeekDays) and (Candidate + FLastEndOffset > ANow) then
        begin
          FAnchorDay := Candidate;
          FState := psWaitingDay;
          FIndex := -1;

          Log('Next run: ' + FormatDateTime('dddd dd-mm-yyyy hh:nn',
                                             Candidate + FStartOffsets[0]));
          Exit;
        end;

      Candidate := Candidate + 1;
    end;

  //raise Exception.Create('Could not find the next selected weekday.');
  Log('Could not find the next selected weekday.');
end;


procedure TRDJPlanner.BeginOccurrence(const ANow: TDateTime);
var
  I: Integer;

begin

  for I := 0 to FItems.Count - 1 do
    begin
      FStarts[I] := 0;
      FEnds[I] := 0;

      if FItems[I].StartMinute >= 0 then
        begin
          FStarts[I] := FAnchorDay + FStartOffsets[I];
          FEnds[I] := FAnchorDay + FEndOffsets[I];
        end;
    end;

  Inc(FOccurrenceNumber);
  FIndex := -1;
  FState := psWaiting;
  Log('Running schedule for ' + FormatDateTime('dddd dd-mm-yyyy', FAnchorDay));
  Advance(ANow);
end;


function TRDJPlanner.Play(const ABumper: Boolean): Boolean;
begin

  Result := False;

  if not Assigned(FOnPlay) then
    Exit;

  try
    Result := FOnPlay(Self, FItems[FIndex], ABumper);

  except
    on E: Exception do
      Log('Playback failed: ' + E.Message);
  end;
end;


procedure TRDJPlanner.Advance(const ANow: TDateTime);
var
  Minutes: Integer;

begin

  if (FState = psLiveShow) then
    LiveChanged(False,
                ANow)
  else
    if FState in [psBumper, psPlaying, psFinishingTrack] then
      StopAudio();

  repeat

    Inc(FIndex);

    if (FIndex >= FItems.Count) then
      begin

        if (FRepeatWeekDays <> []) then
          ScheduleNext(ANow, FAnchorDay)
        else
          begin
            FState := psComplete;
            Log('Plan complete.');
          end;

        Exit;
      end;

    if FScheduled and (FEnds[FIndex] > 0) and (ANow >= FEnds[FIndex]) then
      begin
        Log('Skipped expired time frame: ' + FItems[FIndex].PlaylistName);
        Continue;
      end;

    if not FScheduled and (FItems[FIndex].StartMinute >= 0) then
      begin
        Minutes := FItems[FIndex].EndMinute - FItems[FIndex].StartMinute;

        if (Minutes <= 0) then
          Inc(Minutes, 1440);

        FEnds[FIndex] := ANow + RDJPlanMinutesToDays(Minutes);
      end;

    FState := psWaiting;

    if FScheduled and (FStarts[FIndex] > ANow) then
      begin
        Log('Waiting until ' + FormatDateTime('dd-mm hh:nn', FStarts[FIndex]) +
            ': ' + FItems[FIndex].PlaylistName);
        Exit;
      end;

    BeginItem(ANow);
    Exit;
  until False;
end;


procedure TRDJPlanner.BeginItem(const ANow: TDateTime);
begin

  SetGain(1.0);

  if (FItems[FIndex].Kind = pikLiveShow) then
    begin
      FState := psLiveShow;
      LiveChanged(True, ANow);
      Log('Live show: ' + FItems[FIndex].ShowTitle);
      Exit;
    end;

  if (FItems[FIndex].BumperFile <> '') and Play(True) then
    begin
      FState := psBumper;
      Log('Bumper: ' + FItems[FIndex].PlaylistName);
      Exit;
    end;

  if Play(False) then
    begin
      FState := psPlaying;
      Log('Playing: ' + FItems[FIndex].PlaylistName);
    end
  else
    begin
      Log('Skipped unplayable playlist: ' + FItems[FIndex].PlaylistName);

      // Tick advances failed entries, avoiding a recursive chain of failures.
      FState := psWaiting;
      FStarts[FIndex] := -1;
    end;
end;


procedure TRDJPlanner.Tick(const ANow: TDateTime);
var
  SecondsLeft: Double;
  Gain: Double;
  Item: TRDJPlanItem;
  I: Integer;

begin

  if FDjBreakInActive then
    Exit;

  if not Active then
    Exit;

  if (FState = psWaitingDay) then
    begin
      if (ANow >= FAnchorDay + FLastEndOffset) then
        begin
          Log('Skipped missed run: ' + FormatDateTime('dd-mm-yyyy', FAnchorDay));
          ScheduleNext(ANow, FAnchorDay);
        end
      else
        if (ANow >= FAnchorDay + FStartOffsets[0]) then
          BeginOccurrence(ANow);

      Exit;
    end;

  if (FState = psLiveShow) then
    begin
      if (ANow >= FEnds[FIndex]) then
        Advance(ANow);
      Exit;
    end;

  // A fixed live appointment takes priority over an earlier track's soft end.
  for I := FIndex + 1 to FItems.Count - 1 do
    if (FItems[I].Kind = pikLiveShow) and (ANow >= FStarts[I]) and (ANow < FEnds[I]) then
      begin
        if FState in [psBumper, psPlaying, psFinishingTrack] then
          StopAudio;

        FIndex := I;
        BeginItem(ANow);
        Exit;
      end;

  if (FState = psWaiting) then
    begin

      if (FStarts[FIndex] < 0) then
        Advance(ANow)
      else
        if (FEnds[FIndex] > 0) and (ANow >= FEnds[FIndex]) then
          Advance(ANow)
        else
          if (not FScheduled) or (ANow >= FStarts[FIndex]) then
            BeginItem(ANow);
      Exit;
    end;

  if (FEnds[FIndex] <= 0) then
    Exit;

  Item := FItems[FIndex];

  if (Item.EndPolicy = pepFadeAtEnd) then
    begin
      SecondsLeft := (FEnds[FIndex] - ANow) * 86400.0;
      Gain := SecondsLeft / Item.FadeSeconds;

      if (Gain < 0) then
        Gain := 0;

      if (Gain > 1) then
        Gain := 1;

      SetGain(Gain);

      if (ANow >= FEnds[FIndex]) then
        Advance(ANow);
    end
  else
    if (ANow >= FEnds[FIndex]) and (FState <> psFinishingTrack) then
      begin
        FState := psFinishingTrack;
        Log('Finishing current track: ' + Item.PlaylistName);
      end;
end;


function TRDJPlanner.TrackEnded(const ANow: TDateTime): Boolean;
begin

  Result := False;
  if FDjBreakInActive then
    begin
      if (FState = psBumper) then
        begin
          FDjBreakInBumperEnded := True;
          Result := True;
        end;
      Exit;
    end;

  if not (FState in [psBumper, psPlaying, psFinishingTrack]) then
    Exit;

  if (FState = psFinishingTrack) or ((FEnds[FIndex] > 0) and (ANow >= FEnds[FIndex])) then
    begin
      Advance(ANow);
      Result := True;
    end
  else
    if (FState = psBumper) then
      begin
        Result := True;

        if Play(False) then
          begin
            FState := psPlaying;
            Log('Playing: ' + FItems[FIndex].PlaylistName);
          end
        else
          begin
            FState := psWaiting;
            FStarts[FIndex] := -1;
          end;
      end;
end;


procedure TRDJPlanner.PlaylistEnded(const ANow: TDateTime);
begin

  if FDjBreakInActive then
    begin
      if (FState = psPlaying) and FItems[FIndex].RepeatToFill and (FEnds[FIndex] > ANow) and Play(False) then
        Exit;

      FDjBreakInPlaylistEnded := True;
      Exit;
    end;

  if not (FState in [psPlaying, psFinishingTrack]) then
    Exit;

  if (FState = psPlaying) and FItems[FIndex].RepeatToFill and (FEnds[FIndex] > ANow) then
    begin
      if Play(False) then
        Exit;
    end;

  Advance(ANow);
end;


procedure TRDJPlanner.SkipCurrent(const ANow: TDateTime);
begin

  if FDjBreakInActive then
    begin
      Log('Release DJ break-in before skipping an entry.');
      Exit;
    end;

  if Active then
    begin
      Log('Skipped current plan entry.');

      if (FState = psWaitingDay) then
        ScheduleNext(ANow,
                     FAnchorDay)
      else
        Advance(ANow);
    end;
end;

end.
