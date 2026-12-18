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
  System.SysUtils, System.Classes, System.Generics.Collections,
  RDJ.PlaylistTypes;

type

  TRDJPlanEndPolicy = (pepFinishTrack, pepFadeAtEnd);
  TRDJPlanWeekDay = (pwdMonday, pwdTuesday, pwdWednesday, pwdThursday,
                    pwdFriday, pwdSaturday, pwdSunday);
  TRDJPlanWeekDays = set of TRDJPlanWeekDay;
  TRDJPlannerState = (psStopped, psWaiting, psBumper, psPlaying,
                     psFinishingTrack, psComplete, psWaitingDay);

  TRDJPlanItem = record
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

    constructor Create;
    destructor Destroy; override;
    procedure Validate;
  end;

  TRDJPlannerPlayEvent = function(Sender: TObject;
                                  const AItem: TRDJPlanItem;
                                  const ABumper: Boolean): Boolean of object;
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
    FScheduled: Boolean;
    FStatus: string;
    FLog: TStringList;
    FOnPlay: TRDJPlannerPlayEvent;
    FOnStop: TNotifyEvent;
    FOnGain: TRDJPlannerGainEvent;

    procedure Log(const AMessage: string);
    procedure SetGain(const AGain: Double);
    procedure StopAudio;
    procedure Advance(const ANow: TDateTime);
    procedure BeginItem(const ANow: TDateTime);
    procedure ScheduleNext(const ANow,
                            AAfterDay: TDateTime);
    procedure BeginOccurrence(const ANow: TDateTime);
    function Play(const ABumper: Boolean): Boolean;
    function GetActive: Boolean;

  public
    constructor Create;
    destructor Destroy; override;

    procedure Start(APlan: TRDJPlan;
                     const ANow: TDateTime;
                     const AScheduled: Boolean);
    procedure Stop(const AStopAudio: Boolean = True);
    procedure Tick(const ANow: TDateTime);
    function TrackEnded(const ANow: TDateTime): Boolean;
    procedure PlaylistEnded(const ANow: TDateTime);
    procedure SkipCurrent(const ANow: TDateTime);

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
  if AMinute >= 0 then
    Result := Format('%.2d:%.2d', [AMinute div 60, AMinute mod 60]);
end;


function RDJParsePlanTime(const AText: string): Integer;
var
  S: string;
  Hour, Minute: Integer;

begin

  S := Trim(AText);
  Result := -1;
  if S = '' then
    Exit;

  S := StringReplace(S, '.', ':', [rfReplaceAll]);
  if (Length(S) <> 5) or (S[3] <> ':') then
    raise Exception.Create('Enter a time as HH:MM, or leave both times empty.');

  Hour := StrToInt(Copy(S, 1, 2));
  Minute := StrToInt(Copy(S, 4, 2));
  if (Hour < 0) or (Hour > 23) or (Minute < 0) or (Minute > 59) then
    raise Exception.Create('The playlist time must be between 00:00 and 23:59.');

  Result := Hour * 60 + Minute;
end;


constructor TRDJPlan.Create;
begin

  inherited Create;
  Items := TList<TRDJPlanItem>.Create;
end;


destructor TRDJPlan.Destroy;
begin

  Items.Free;
  inherited Destroy;
end;


procedure TRDJPlan.Validate;
var
  Item: TRDJPlanItem;
  I, Count: Integer;

begin

  if Trim(Name) = '' then
    raise Exception.Create('Enter a name for the plan.');
  if ChannelIndex < 0 then
    raise Exception.Create('Select a channel for the plan.');
  if Items.Count > 1000 then
    raise Exception.Create('A plan can contain at most 1000 entries.');

  Count := 0;
  for I := 0 to Items.Count - 1 do
    begin

      Item := Items[I];
      if not Item.Enabled then
        Continue;

      Inc(Count);
      if Item.PlaylistID <= 0 then
        raise Exception.CreateFmt('Select a playlist for entry %d.', [I + 1]);
      if (Item.StartMinute < -1) or (Item.StartMinute > 1439) or
         (Item.EndMinute < -1) or (Item.EndMinute > 1439) or
         ((Item.StartMinute < 0) <> (Item.EndMinute < 0)) then
        raise Exception.CreateFmt('Entry %d needs both start and end times, or neither.', [I + 1]);
      if (Item.StartMinute >= 0) and (Item.StartMinute = Item.EndMinute) then
        raise Exception.CreateFmt('Entry %d has identical start and end times.', [I + 1]);
      if (Item.FadeSeconds < 1) or (Item.FadeSeconds > 60) then
        raise Exception.CreateFmt('Entry %d needs a fade duration from 1 to 60 seconds.', [I + 1]);
    end;

  if Count = 0 then
    raise Exception.Create('Add at least one enabled playlist to the plan.');
end;


constructor TRDJPlanner.Create;
begin

  inherited Create;
  FItems := TList<TRDJPlanItem>.Create;
  FLog := TStringList.Create;
  FIndex := -1;
  FState := psStopped;
  FStatus := 'Planner stopped.';
end;


destructor TRDJPlanner.Destroy;
begin

  FItems.Free;
  FLog.Free;
  inherited Destroy;
end;


procedure TRDJPlanner.Log(const AMessage: string);
begin

  FStatus := AMessage;
  FLog.Add(AMessage);
  if FLog.Count > 500 then
    FLog.Delete(0);
end;


function TRDJPlanner.GetActive: Boolean;
begin

  Result := FState in [psWaiting, psBumper, psPlaying, psFinishingTrack, psWaitingDay];
end;


procedure TRDJPlanner.SetGain(const AGain: Double);
begin

  if Assigned(FOnGain) then
    FOnGain(Self, AGain);
end;


procedure TRDJPlanner.StopAudio;
begin

  if Assigned(FOnStop) then
    FOnStop(Self);
  SetGain(1.0);
end;


procedure TRDJPlanner.Stop(const AStopAudio: Boolean);
begin

  FState := psStopped;
  FRepeatWeekDays := [];
  if AStopAudio then
    StopAudio
  else
    SetGain(1.0);
  Log('Planner stopped.');
end;


procedure TRDJPlanner.Start(APlan: TRDJPlan;
                            const ANow: TDateTime;
                            const AScheduled: Boolean);
var
  I, DayOffset, PreviousMinute, Minutes: Integer;
  Item: TRDJPlanItem;
  PreviousEnd, BaseDay: TDateTime;

begin

  APlan.Validate;
  if Active then
    raise Exception.Create('Stop the running plan before starting another plan.');

  FItems.Clear;
  for I := 0 to APlan.Items.Count - 1 do
    if APlan.Items[I].Enabled then
      FItems.Add(APlan.Items[I]);

  if AScheduled and (FItems[0].StartMinute < 0) then
    raise Exception.Create('A scheduled plan needs a time frame on its first enabled entry.');

  FScheduled := AScheduled;
  FRepeatWeekDays := [];
  FOccurrenceNumber := 0;
  FLastEndOffset := 0;
  if AScheduled then
    FRepeatWeekDays := APlan.RepeatWeekDays;
  SetLength(FStarts, FItems.Count);
  SetLength(FEnds, FItems.Count);
  SetLength(FStartOffsets, FItems.Count);
  SetLength(FEndOffsets, FItems.Count);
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
      if Minutes <= 0 then
        Inc(Minutes, 1440);
      if FScheduled then
        begin

          if Item.StartMinute < PreviousMinute then
            Inc(DayOffset);
          FStarts[I] := BaseDay + DayOffset + RDJPlanMinutesToDays(Item.StartMinute);
          FEnds[I] := FStarts[I] + RDJPlanMinutesToDays(Minutes);
          FStartOffsets[I] := FStarts[I] - BaseDay;
          FEndOffsets[I] := FEnds[I] - BaseDay;
          if FEndOffsets[I] > FLastEndOffset then
            FLastEndOffset := FEndOffsets[I];
          if FStarts[I] + (0.001 / 86400.0) < PreviousEnd then
            raise Exception.CreateFmt('The time frame for "%s" overlaps the previous time frame.', [Item.PlaylistName]);

          PreviousMinute := Item.StartMinute;
          PreviousEnd := FEnds[I];
        end;
    end;

  FIndex := -1;
  FLog.Clear;
  FState := psWaiting;
  Log('Started plan: ' + APlan.Name);
  if FRepeatWeekDays <> [] then
    begin

      ScheduleNext(ANow, 0);
      Tick(ANow);
    end
  else
    begin

      FOccurrenceNumber := 1;
      Advance(ANow);
    end;
end;


procedure TRDJPlanner.ScheduleNext(const ANow,
                                    AAfterDay: TDateTime);
var
  Candidate: TDateTime;
  Day: TRDJPlanWeekDay;
  I, SearchLimit: Integer;

begin

  // An overnight occurrence belongs to its start day. Look back far enough
  // to find a selected start day whose final time frame has not yet ended.
  Candidate := Trunc(ANow);
  Candidate := Candidate - Trunc(FLastEndOffset);
  if Candidate <= AAfterDay then
    Candidate := AAfterDay + 1;

  SearchLimit := Trunc(FLastEndOffset) + 14;
  for I := 0 to SearchLimit do
    begin

      // SysUtils numbers Sunday as 1; saved plan masks start with Monday.
      Day := TRDJPlanWeekDay((DayOfWeek(Candidate) + 5) mod 7);
      if (Day in FRepeatWeekDays) and
         (Candidate + FLastEndOffset > ANow) then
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

  raise Exception.Create('Could not find the next selected weekday.');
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

  if FState in [psBumper, psPlaying, psFinishingTrack] then
    StopAudio;
  repeat

    Inc(FIndex);
    if FIndex >= FItems.Count then
      begin

        if FRepeatWeekDays <> [] then
          ScheduleNext(ANow, FAnchorDay)
        else
          begin

            FState := psComplete;
            Log('Plan complete.');
          end;
        Exit;
      end;

    if FScheduled and (FEnds[FIndex] > 0) and
       (ANow >= FEnds[FIndex]) then
      begin

        Log('Skipped expired time frame: ' + FItems[FIndex].PlaylistName);
        Continue;
      end;

    if not FScheduled and (FItems[FIndex].StartMinute >= 0) then
      begin

        Minutes := FItems[FIndex].EndMinute - FItems[FIndex].StartMinute;
        if Minutes <= 0 then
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
  SecondsLeft, Gain: Double;
  Item: TRDJPlanItem;

begin

  if not Active then
    Exit;

  if FState = psWaitingDay then
    begin

      if ANow >= FAnchorDay + FLastEndOffset then
        begin

          Log('Skipped missed run: ' + FormatDateTime('dd-mm-yyyy', FAnchorDay));
          ScheduleNext(ANow, FAnchorDay);
        end
      else
        if ANow >= FAnchorDay + FStartOffsets[0] then
          BeginOccurrence(ANow);
      Exit;
    end;

  if FState = psWaiting then
    begin

      if FStarts[FIndex] < 0 then
        Advance(ANow)
      else
        if (FEnds[FIndex] > 0) and (ANow >= FEnds[FIndex]) then
          Advance(ANow)
        else
          if (not FScheduled) or (ANow >= FStarts[FIndex]) then
            BeginItem(ANow);
      Exit;
    end;

  if FEnds[FIndex] <= 0 then
    Exit;
  Item := FItems[FIndex];
  if Item.EndPolicy = pepFadeAtEnd then
    begin

      SecondsLeft := (FEnds[FIndex] - ANow) * 86400.0;
      Gain := SecondsLeft / Item.FadeSeconds;
      if Gain < 0 then
        Gain := 0;
      if Gain > 1 then
        Gain := 1;
      SetGain(Gain);
      if ANow >= FEnds[FIndex] then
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
  if not (FState in [psBumper, psPlaying, psFinishingTrack]) then
    Exit;

  if (FState = psFinishingTrack) or
     ((FEnds[FIndex] > 0) and (ANow >= FEnds[FIndex])) then
    begin

      Advance(ANow);
      Result := True;
    end
  else
    if FState = psBumper then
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

  if not (FState in [psPlaying, psFinishingTrack]) then
    Exit;
  if (FState = psPlaying) and FItems[FIndex].RepeatToFill and
     (FEnds[FIndex] > ANow) then
    begin

      if Play(False) then
        Exit;
    end;

  Advance(ANow);
end;


procedure TRDJPlanner.SkipCurrent(const ANow: TDateTime);
begin

  if Active then
    begin

      Log('Skipped current plan entry.');
      if FState = psWaitingDay then
        ScheduleNext(ANow, FAnchorDay)
      else
        Advance(ANow);
    end;
end;

end.
