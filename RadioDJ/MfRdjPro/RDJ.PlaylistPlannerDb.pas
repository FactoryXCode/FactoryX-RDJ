// FactoryX
//
// Copyright: FactoryX. All rights reserved.
//
// Project: Media Foundation - MFPack - Samples
// Project location: https://sourceforge.net/projects/MFPack
//                   https://github.com/FactoryXCode/MfPack
// Module: RDJ.PlaylistPlannerDb.pas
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
unit RDJ.PlaylistPlannerDb;

interface

uses
  {System}
  System.SysUtils,
  System.Classes,
  System.Generics.Collections,
  {DB}
  FireDAC.Comp.Client,
  FireDAC.Stan.Param,
  FireDAC.DApt,
  {Application}
  RDJ.PlaylistDb,
  RDJ.PlaylistPlanner;

type

  TRDJPlanInfo = record
    PlanID: Integer;
    Name: string;
  end;

  TRDJPlannerDb = class
  private
    FDb: TRDJPlaylistDb;

    function NewQuery(const ASql: string): TFDQuery;
    procedure Exec(const ASql: string);
    procedure EnsureRepeatDaysColumn();
    procedure EnsureItemKindColumn();

  public
    constructor Create(ADb: TRDJPlaylistDb);

    function GetPlans(): TList<TRDJPlanInfo>;
    function LoadPlan(const APlanID: Integer): TRDJPlan;
    procedure SavePlan(APlan: TRDJPlan);
    procedure DeletePlan(const APlanID: Integer);
    function CheckPlan(APlan: TRDJPlan): string;
  end;


implementation

constructor TRDJPlannerDb.Create(ADb: TRDJPlaylistDb);
begin

  inherited Create;

  FDb := ADb;

  Exec('CREATE TABLE IF NOT EXISTS PlaylistPlans (' +
       'PlanID INTEGER PRIMARY KEY AUTOINCREMENT, ' +
       'Name TEXT NOT NULL, ChannelIndex INTEGER DEFAULT 0, ' +
       'RepeatDays INTEGER DEFAULT 0)');

  EnsureRepeatDaysColumn();

  Exec('CREATE TABLE IF NOT EXISTS PlaylistPlanItems (' +
       'PlanID INTEGER NOT NULL, SortOrder INTEGER NOT NULL, ' +
       'PlaylistID INTEGER NOT NULL, Enabled INTEGER DEFAULT 1, ' +
       'StartMinute INTEGER DEFAULT -1, EndMinute INTEGER DEFAULT -1, ' +
       'EndPolicy INTEGER DEFAULT 0, FadeSeconds INTEGER DEFAULT 3, ' +
       'RepeatToFill INTEGER DEFAULT 1, BumperFile TEXT, ' +
       'ShowTitle TEXT, DjTitle TEXT, ArtworkFile TEXT, ' +
       'PRIMARY KEY (PlanID, SortOrder))');

  EnsureItemKindColumn();
end;


procedure TRDJPlannerDb.EnsureRepeatDaysColumn();
var
  Query: TFDQuery;
  Found: Boolean;

begin

  Found := False;
  Query := NewQuery('PRAGMA table_info(PlaylistPlans)');

  try
    Query.Open;
    while not Query.Eof do
      begin
        if SameText(Query.FieldByName('name').AsWideString, 'RepeatDays') then
          Found := True;

        Query.Next;
      end;

  finally
    Query.Free;
  end;

  if not Found then
    Exec('ALTER TABLE PlaylistPlans ADD COLUMN RepeatDays INTEGER DEFAULT 0');
end;


procedure TRDJPlannerDb.EnsureItemKindColumn();
var
  Query: TFDQuery;
  Found: Boolean;

begin

  Found := False;
  Query := NewQuery('PRAGMA table_info(PlaylistPlanItems)');

  try
    Query.Open;

    while not Query.Eof do
      begin
        if SameText(Query.FieldByName('name').AsWideString, 'ItemKind') then
          Found := True;

        Query.Next;
      end;

  finally
    Query.Free;
  end;

  if not Found then
    Exec('ALTER TABLE PlaylistPlanItems ADD COLUMN ItemKind INTEGER DEFAULT 0');
end;


function TRDJPlannerDb.NewQuery(const ASql: string): TFDQuery;
begin

  Result := TFDQuery.Create(nil);
  Result.Connection := FDb.Connection;
  Result.SQL.Text := ASql;
end;


procedure TRDJPlannerDb.Exec(const ASql: string);
var
  Query: TFDQuery;

begin

  Query := NewQuery(ASql);

  try
    Query.ExecSQL();

  finally
    Query.Free;
  end;
end;


function TRDJPlannerDb.GetPlans(): TList<TRDJPlanInfo>;
var
  Query: TFDQuery;
  Info: TRDJPlanInfo;

begin

  Result := TList<TRDJPlanInfo>.Create;
  Query := NewQuery('SELECT PlanID, Name FROM PlaylistPlans ORDER BY Name, PlanID');

  try
    try
      Query.Open;

      while not Query.Eof do
        begin
          Info.PlanID := Query.FieldByName('PlanID').AsInteger;
          Info.Name := Query.FieldByName('Name').AsWideString;
          Result.Add(Info);
          Query.Next;
        end;

    except
      Result.Free;
      raise;
    end;

  finally
    Query.Free;
  end;
end;


function TRDJPlannerDb.LoadPlan(const APlanID: Integer): TRDJPlan;
var
  Query: TFDQuery;
  Item: TRDJPlanItem;
  Policy: Integer;

begin

  Result := TRDJPlan.Create;
  Query := NewQuery('SELECT PlanID, Name, ChannelIndex, RepeatDays FROM PlaylistPlans ' + 'WHERE PlanID = :ID');
  try
    try
      Query.ParamByName('ID').AsInteger := APlanID;
      Query.Open();

      if Query.Eof then
        raise Exception.Create('The selected plan no longer exists.');

      Result.PlanID := APlanID;
      Result.Name := Query.FieldByName('Name').AsWideString;
      Result.ChannelIndex := Query.FieldByName('ChannelIndex').AsInteger;
      Result.RepeatWeekDays := RDJPlanWeekDaysFromMask(Query.FieldByName('RepeatDays').AsInteger);
      Query.Close();

      Query.SQL.Text := 'SELECT i.*, p.Name AS PlaylistName FROM PlaylistPlanItems i ' +
                        'LEFT JOIN Playlists p ON p.PlaylistID = i.PlaylistID ' +
                        'WHERE i.PlanID = :ID ORDER BY i.SortOrder';

      Query.ParamByName('ID').AsInteger := APlanID;
      Query.Open();

      while not Query.Eof do
        begin
          Item := RDJEmptyPlanItem();
          Policy := Query.FieldByName('ItemKind').AsInteger;

          if (Policy < Ord(Low(TRDJPlanItemKind))) or (Policy > Ord(High(TRDJPlanItemKind))) then
            raise Exception.Create('The saved plan has an unknown entry type.');

          Item.Kind := TRDJPlanItemKind(Policy);
          Item.PlaylistID := Query.FieldByName('PlaylistID').AsInteger;
          Item.PlaylistName := Query.FieldByName('PlaylistName').AsWideString;
          Item.Enabled := Query.FieldByName('Enabled').AsInteger <> 0;
          Item.StartMinute := Query.FieldByName('StartMinute').AsInteger;
          Item.EndMinute := Query.FieldByName('EndMinute').AsInteger;
          Policy := Query.FieldByName('EndPolicy').AsInteger;

          if (Policy < Ord(Low(TRDJPlanEndPolicy))) or (Policy > Ord(High(TRDJPlanEndPolicy))) then
            raise Exception.Create('The saved plan has an unknown transition setting.');

          Item.EndPolicy := TRDJPlanEndPolicy(Policy);
          Item.FadeSeconds := Query.FieldByName('FadeSeconds').AsInteger;
          Item.RepeatToFill := Query.FieldByName('RepeatToFill').AsInteger <> 0;
          Item.BumperFile := Query.FieldByName('BumperFile').AsWideString;
          Item.ShowTitle := Query.FieldByName('ShowTitle').AsWideString;
          Item.DjTitle := Query.FieldByName('DjTitle').AsWideString;
          Item.ArtworkFile := Query.FieldByName('ArtworkFile').AsWideString;
          Result.Items.Add(Item);

          Query.Next();
        end;

    except
      Result.Free;
      raise;
    end;

  finally
    Query.Free;
  end;
end;


procedure TRDJPlannerDb.SavePlan(APlan: TRDJPlan);
var
  Query: TFDQuery;
  Item: TRDJPlanItem;
  I: Integer;
  SavedID: Integer;

begin

  APlan.Validate;
  SavedID := APlan.PlanID;
  Query := NewQuery('');

  try

    FDb.BeginTx;
    try

      if (SavedID = 0) then
        begin
          Query.SQL.Text := 'INSERT INTO PlaylistPlans (Name, ChannelIndex, RepeatDays) ' +
                            'VALUES (:Name, :Channel, :RepeatDays)';

          Query.ParamByName('Name').AsWideString := APlan.Name;
          Query.ParamByName('Channel').AsInteger := APlan.ChannelIndex;
          Query.ParamByName('RepeatDays').AsInteger := RDJPlanWeekDaysMask(APlan.RepeatWeekDays);
          Query.ExecSQL;
          Query.SQL.Text := 'SELECT last_insert_rowid() AS NewID';
          Query.Open;
          SavedID := Query.FieldByName('NewID').AsInteger;
          Query.Close();
        end
      else
        begin

          Query.SQL.Text := 'UPDATE PlaylistPlans SET Name = :Name, ' +
                            'ChannelIndex = :Channel, RepeatDays = :RepeatDays WHERE PlanID = :ID';

          Query.ParamByName('Name').AsWideString := APlan.Name;
          Query.ParamByName('Channel').AsInteger := APlan.ChannelIndex;
          Query.ParamByName('ID').AsInteger := SavedID;
          Query.ParamByName('RepeatDays').AsInteger := RDJPlanWeekDaysMask(APlan.RepeatWeekDays);
          Query.ExecSQL();
        end;

      Query.SQL.Text := 'DELETE FROM PlaylistPlanItems WHERE PlanID = :ID';
      Query.ParamByName('ID').AsInteger := SavedID;
      Query.ExecSQL();

      Query.SQL.Text := 'INSERT INTO PlaylistPlanItems ' +
                        '(PlanID, SortOrder, PlaylistID, Enabled, StartMinute, EndMinute, ' +
                        'EndPolicy, FadeSeconds, RepeatToFill, BumperFile, ShowTitle, DjTitle, ArtworkFile, ItemKind) ' +
                        'VALUES (:ID, :SortOrder, :PlaylistID, :Enabled, :StartMinute, :EndMinute, ' +
                        ':Policy, :Fade, :RepeatFill, :Bumper, :Show, :Dj, :Artwork, :ItemKind)';

      for I := 0 to APlan.Items.Count - 1 do
        begin

          Item := APlan.Items[I];
          Query.ParamByName('ID').AsInteger := SavedID;
          Query.ParamByName('SortOrder').AsInteger := I + 1;
          Query.ParamByName('ItemKind').AsInteger := Ord(Item.Kind);
          Query.ParamByName('PlaylistID').AsInteger := Item.PlaylistID;
          Query.ParamByName('Enabled').AsInteger := Ord(Item.Enabled);
          Query.ParamByName('StartMinute').AsInteger := Item.StartMinute;
          Query.ParamByName('EndMinute').AsInteger := Item.EndMinute;
          Query.ParamByName('Policy').AsInteger := Ord(Item.EndPolicy);
          Query.ParamByName('Fade').AsInteger := Item.FadeSeconds;
          Query.ParamByName('RepeatFill').AsInteger := Ord(Item.RepeatToFill);
          Query.ParamByName('Bumper').AsWideString := Item.BumperFile;
          Query.ParamByName('Show').AsWideString := Item.ShowTitle;
          Query.ParamByName('Dj').AsWideString := Item.DjTitle;
          Query.ParamByName('Artwork').AsWideString := Item.ArtworkFile;
          Query.ExecSQL();
        end;

      FDb.CommitTx;
      APlan.PlanID := SavedID;

    except
      FDb.RollbackTx;
      raise;
    end;

  finally
    Query.Free;
  end;
end;


procedure TRDJPlannerDb.DeletePlan(const APlanID: Integer);
var
  Query: TFDQuery;

begin

  Query := NewQuery('DELETE FROM PlaylistPlanItems WHERE PlanID = :ID');

  try
    FDb.BeginTx();
    try
      Query.ParamByName('ID').AsInteger := APlanID;
      Query.ExecSQL;
      Query.SQL.Text := 'DELETE FROM PlaylistPlans WHERE PlanID = :ID';
      Query.ParamByName('ID').AsInteger := APlanID;
      Query.ExecSQL();
      FDb.CommitTx();

    except
      FDb.RollbackTx();
      raise;
    end;

  finally
    Query.Free;
  end;
end;


function TRDJPlannerDb.CheckPlan(APlan: TRDJPlan): string;
var
  Query: TFDQuery;
  Item: TRDJPlanItem;
  I: Integer;

begin

  Result := APlan.ValidationError();

  if (Result <> '') then
    Exit;

  Query := NewQuery('SELECT COUNT(*) AS TrackCount FROM PlaylistItems WHERE PlaylistID = :ID');

  try
    for I := 0 to APlan.Items.Count - 1 do
      begin
        Item := APlan.Items[I];

        if not Item.Enabled then
          Continue;

        Query.Close();
        Query.ParamByName('ID').AsInteger := Item.PlaylistID;
        Query.Open();

        if (Item.Kind = pikPlaylist) and (Query.FieldByName('TrackCount').AsInteger = 0) then
          Result := Result + Format('Entry %d: playlist is empty or missing.', [I + 1]) + sLineBreak;

        if (Item.Kind = pikPlaylist) and (Item.BumperFile <> '') and not FileExists(Item.BumperFile) then
          Result := Result + Format('Entry %d: bumper file is missing.', [I + 1]) + sLineBreak;

        if (Item.ArtworkFile <> '') and not FileExists(Item.ArtworkFile) then
          Result := Result + Format('Entry %d: artwork file is missing.', [I + 1]) + sLineBreak;
      end;

  finally
    Query.Free;
  end;
end;

end.
