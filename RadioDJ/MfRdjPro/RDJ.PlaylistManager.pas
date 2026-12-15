// FactoryX
//
// Copyright: FactoryX. All rights reserved.
//
// Project: Media Foundation - MFPack - Samples
// Project location: https://sourceforge.net/projects/MFPack
//                   https://github.com/FactoryXCode/MfPack
// Module: RDJ.PlaylistManager.pas
// Kind: Pascal Unit
// Release date: 24-01-2026
// Language: ENU
//
// Revision Version: 4.1.0
// Description: Creates playlists, load/save playlists, manage playlist list.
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
unit RDJ.PlaylistManager;

interface

uses

  {System}
  System.SysUtils,
  System.Classes,
  System.Generics.Collections,
  {FireDAC}
  FireDAC.Stan.Factory,
  FireDAC.DApt,
  FireDAC.Comp.Client,
  FireDAC.Stan.Param,
  {Application}
  RDJ.PlaylistTypes,
  RDJ.AudioValidation,
  RDJ.PlaylistDb,
  RDJ.TrackLibrary;

type

  TRDJPlaylistManager = class
  private

    FDb: TRDJPlaylistDb;
    FLibrary: TRDJTrackLibrary;

    function QueryPlaylistInfo(const Q: TFDQuery): TRDJPlaylistInfo;
    function QueryPlaylistEntry(const Q: TFDQuery): TRDJPlaylistEntry;

  public

    constructor Create(ADb: TRDJPlaylistDb;
                       ALibrary: TRDJTrackLibrary);

    function CreateNewPlaylist(const AName: string;
                               const ANotes: string = ''): Integer;

    function GetAllPlaylists: TList<TRDJPlaylistInfo>;
    function LoadPlaylist(const APlaylistID: Integer): TRDJPlaylist;
    function SavePlaylist(APlaylist: TRDJPlaylist): Boolean;
    procedure CheckPlaylistAudio(APlaylist: TRDJPlaylist);

    procedure ApplyPlaylistAudioChecks(APlaylist: TRDJPlaylist;
                                       const AChecks: TRdjPlaylistAudioChecks);
    function ImportM3u8(const AFileName: string;
                         ATarget: TRDJPlaylist = nil): TRDJPlaylist;

    procedure RenamePlaylist(const APlaylistID: Integer;
                             const ANewName: string);

    procedure DeletePlaylist(const APlaylistID: Integer);

    function AddTrackToPlaylist(APlaylist: TRDJPlaylist;
                                const ATrackID: Integer): Integer;

    procedure RemovePlaylistItem(APlaylist: TRDJPlaylist;
                                 const AIndex: Integer);

    procedure MovePlaylistItem(APlaylist: TRDJPlaylist;
                               const AFromIndex,
                               AToIndex: Integer);

    property Db: TRDJPlaylistDb read FDb;
    property LibraryRef: TRDJTrackLibrary read FLibrary;
  end;


implementation

uses
  RDJ.M3u8;


constructor TRDJPlaylistManager.Create(ADb: TRDJPlaylistDb;
                                       ALibrary: TRDJTrackLibrary);
begin

  inherited Create;

  FDb := ADb;
  FLibrary := ALibrary;
end;


function TRDJPlaylistManager.QueryPlaylistInfo(const Q: TFDQuery): TRDJPlaylistInfo;
begin

  Result := RDJEmptyPlaylistInfo;

  Result.PlaylistID := Q.FieldByName('PlaylistID').AsInteger;
  Result.Name := Q.FieldByName('Name').AsWideString;
  Result.Notes := Q.FieldByName('Notes').AsWideString;

  if Trim(Q.FieldByName('CreatedUtc').AsWideString) <> '' then
    Result.CreatedUtc := StrToDateTimeDef(Q.FieldByName('CreatedUtc').AsWideString, 0);

  if Trim(Q.FieldByName('ModifiedUtc').AsWideString) <> '' then
    Result.ModifiedUtc := StrToDateTimeDef(Q.FieldByName('ModifiedUtc').AsWideString, 0);
end;


function TRDJPlaylistManager.QueryPlaylistEntry(const Q: TFDQuery): TRDJPlaylistEntry;
begin

  Result := RDJEmptyPlaylistEntry;

  Result.PlaylistItemID := Q.FieldByName('PlaylistItemID').AsInteger;
  Result.PlaylistID := Q.FieldByName('PlaylistID').AsInteger;
  Result.TrackID := Q.FieldByName('TrackID').AsInteger;
  Result.SortOrder := Q.FieldByName('SortOrder').AsInteger;

  Result.CueInMs := Q.FieldByName('CueInMs').AsLargeInt;
  Result.CueOutMs := Q.FieldByName('CueOutMs').AsLargeInt;
  Result.UserNote := Q.FieldByName('UserNote').AsWideString;
  if (Q.FieldByName('AudioStatus').AsInteger >= Ord(Low(TRdjAudioStatus))) and
     (Q.FieldByName('AudioStatus').AsInteger <= Ord(High(TRdjAudioStatus))) then
    Result.AudioStatus := TRdjAudioStatus(Q.FieldByName('AudioStatus').AsInteger);
  Result.AudioCheckResult := Q.FieldByName('AudioCheckResult').AsInteger;

  Result.Track.TrackID := Q.FieldByName('TrackID').AsInteger;
  Result.Track.FullPath := Q.FieldByName('FullPath').AsWideString;
  Result.Track.FileName := Q.FieldByName('FileName').AsWideString;
  Result.Track.FileExt := Q.FieldByName('FileExt').AsWideString;

  Result.Track.Title := Q.FieldByName('Title').AsWideString;
  Result.Track.Artist := Q.FieldByName('Artist').AsWideString;
  Result.Track.Album := Q.FieldByName('Album').AsWideString;
  Result.Track.AlbumArtist := Q.FieldByName('AlbumArtist').AsWideString;
  Result.Track.Genre := Q.FieldByName('Genre').AsWideString;
  Result.Track.Comment := Q.FieldByName('Comment').AsWideString;
  Result.Track.Composer := Q.FieldByName('Composer').AsWideString;

  Result.Track.Year := Q.FieldByName('Year').AsInteger;
  Result.Track.TrackNumber := Q.FieldByName('TrackNumber').AsInteger;
  Result.Track.DiscNumber := Q.FieldByName('DiscNumber').AsInteger;

  Result.Track.DurationMs := Q.FieldByName('DurationMs').AsLargeInt;
  Result.Track.BitRate := Q.FieldByName('BitRate').AsInteger;
  Result.Track.SampleRate := Q.FieldByName('SampleRate').AsInteger;
  Result.Track.Channels := Q.FieldByName('Channels').AsInteger;

  Result.Track.BPM := Q.FieldByName('BPM').AsFloat;
  Result.Track.MusicalKey := Q.FieldByName('MusicalKey').AsWideString;
  Result.Track.GainDb := Q.FieldByName('GainDb').AsFloat;

  Result.Track.FileSize := Q.FieldByName('FileSize').AsLargeInt;

  if Trim(Q.FieldByName('FileModifiedUtc').AsWideString) <> '' then
    Result.Track.FileModifiedUtc := StrToDateTimeDef(Q.FieldByName('FileModifiedUtc').AsWideString, 0);

  if Trim(Q.FieldByName('DateAddedUtc').AsWideString) <> '' then
    Result.Track.DateAddedUtc := StrToDateTimeDef(Q.FieldByName('DateAddedUtc').AsWideString, 0);

  if Trim(Q.FieldByName('LastScanUtc').AsWideString) <> '' then
    Result.Track.LastScanUtc := StrToDateTimeDef(Q.FieldByName('LastScanUtc').AsWideString, 0);

  Result.Track.Rating := Q.FieldByName('Rating').AsInteger;
  Result.Track.ColorTag := Q.FieldByName('ColorTag').AsInteger;

  Result.Track.CueInMs := Q.FieldByName('TrackCueInMs').AsLargeInt;
  Result.Track.CueOutMs := Q.FieldByName('TrackCueOutMs').AsLargeInt;

  Result.Track.IsMissing := (Q.FieldByName('IsMissing').AsInteger <> 0);
end;


function TRDJPlaylistManager.CreateNewPlaylist(const AName: string;
                                               const ANotes: string = ''): Integer;
begin

  Result := FDb.CreatePlaylist(AName,
                               ANotes);
end;


function TRDJPlaylistManager.GetAllPlaylists: TList<TRDJPlaylistInfo>;
var
  Q: TFDQuery;

begin

  Result := TList<TRDJPlaylistInfo>.Create;

  Q := TFDQuery.Create(nil);

  try

    Q.Connection := FDb.Connection;
    Q.SQL.Text := 'SELECT PlaylistID, Name, Notes, CreatedUtc, ModifiedUtc ' +
                  'FROM Playlists ' +
                  'ORDER BY Name';

    Q.Open;

    while not Q.Eof do
      begin

        Result.Add(QueryPlaylistInfo(Q));
        Q.Next;
      end;
  finally

    Q.Free;
  end;
end;


function TRDJPlaylistManager.LoadPlaylist(const APlaylistID: Integer): TRDJPlaylist;
var
  Q: TFDQuery;
  Info: TRDJPlaylistInfo;

begin

  Result := TRDJPlaylist.Create;

  Q := TFDQuery.Create(nil);

  try

    Q.Connection := FDb.Connection;

    Q.SQL.Text := 'SELECT PlaylistID, Name, Notes, CreatedUtc, ModifiedUtc ' +
                  'FROM Playlists ' +
                  'WHERE PlaylistID = :PlaylistID';

    Q.ParamByName('PlaylistID').AsInteger := APlaylistID;
    Q.Open;

    if not Q.Eof then
      begin

        Info := QueryPlaylistInfo(Q);
        Result.Info := Info;
      end;

    Q.Close;
    Q.SQL.Text := 'SELECT ' +
                  '  pi.PlaylistItemID, pi.PlaylistID, pi.TrackID, pi.SortOrder, ' +
                  '  pi.CueInMs, pi.CueOutMs, pi.UserNote, pi.AudioStatus, pi.AudioCheckResult, ' +
                  '  t.TrackID, t.FullPath, t.FileName, t.FileExt, ' +
                  '  t.Title, t.Artist, t.Album, t.AlbumArtist, t.Genre, t.Comment, t.Composer, ' +
                  '  t.Year, t.TrackNumber, t.DiscNumber, t.DurationMs, t.BitRate, t.SampleRate, t.Channels, ' +
                  '  t.BPM, t.MusicalKey, t.GainDb, t.FileSize, t.FileModifiedUtc, t.DateAddedUtc, t.LastScanUtc, ' +
                  '  t.Rating, t.ColorTag, t.CueInMs AS TrackCueInMs, t.CueOutMs AS TrackCueOutMs, t.IsMissing ' +
                  'FROM PlaylistItems pi ' +
                  'INNER JOIN Tracks t ON t.TrackID = pi.TrackID ' +
                  'WHERE pi.PlaylistID = :PlaylistID ' +
                  'ORDER BY pi.SortOrder';

    Q.ParamByName('PlaylistID').AsInteger := APlaylistID;
    Q.Open;

    while not Q.Eof do
      begin
        Result.Add(QueryPlaylistEntry(Q));
        Q.Next;
      end;

    Result.Modified := False;
  finally

    Q.Free;
  end;
end;


procedure TRDJPlaylistManager.CheckPlaylistAudio(APlaylist: TRDJPlaylist);
var
  Validator: TRdjAudioValidator;
  Checks: TRdjPlaylistAudioChecks;
  Check: TRdjAudioCheck;
  I: Integer;
begin
  if (APlaylist = nil) or (APlaylist.Count = 0) then
    Exit;
  SetLength(Checks, APlaylist.Count);
  Validator := TRdjAudioValidator.Create;
  try
    for I := 0 to APlaylist.Count - 1 do
    begin
      Checks[I].TrackID := APlaylist[I].TrackID;
      Checks[I].FullPath := APlaylist[I].Track.FullPath;
      Check := Validator.Check(Checks[I].FullPath);
      Checks[I].Status := Check.Status;
      Checks[I].ErrorCode := Check.ErrorCode;
    end;
  finally
    Validator.Free;
  end;
  ApplyPlaylistAudioChecks(APlaylist, Checks);
end;


procedure TRDJPlaylistManager.ApplyPlaylistAudioChecks(APlaylist: TRDJPlaylist;
  const AChecks: TRdjPlaylistAudioChecks);
var
  Lookup: TDictionary<Integer, Integer>;
  Updated: array of TRDJPlaylistEntry;
  Changed: array of Boolean;
  Query: TFDQuery;
  I, CheckIndex, ChangedCount: Integer;
  WasModified: Boolean;
begin
  if (APlaylist = nil) or (Length(AChecks) = 0) then
    Exit;

  Lookup := TDictionary<Integer, Integer>.Create;
  try
    for I := 0 to Length(AChecks) - 1 do
      Lookup.AddOrSetValue(AChecks[I].TrackID, I);
    SetLength(Updated, APlaylist.Count);
    SetLength(Changed, APlaylist.Count);
    ChangedCount := 0;
    for I := 0 to APlaylist.Count - 1 do
    begin
      Updated[I] := APlaylist[I];
      if not Lookup.TryGetValue(Updated[I].TrackID, CheckIndex) then
        Continue;
      if not SameText(Updated[I].Track.FullPath, AChecks[CheckIndex].FullPath) then
        Continue;
      Changed[I] := (Updated[I].AudioStatus <> AChecks[CheckIndex].Status) or
        (Updated[I].AudioCheckResult <> AChecks[CheckIndex].ErrorCode);
      if not Changed[I] then
        Continue;
      Updated[I].AudioStatus := AChecks[CheckIndex].Status;
      Updated[I].AudioCheckResult := AChecks[CheckIndex].ErrorCode;
      Inc(ChangedCount);
    end;
    if ChangedCount = 0 then
      Exit;

    Query := TFDQuery.Create(nil);
    try
      Query.Connection := FDb.Connection;
      Query.SQL.Text := 'UPDATE PlaylistItems SET AudioStatus = :Status, ' +
        'AudioCheckResult = :Result WHERE PlaylistID = :PlaylistID ' +
        'AND PlaylistItemID = :ItemID AND TrackID = :TrackID';
      FDb.BeginTx;
      try
        // Use the current row IDs: editing or reordering may have replaced them
        // since the worker took its snapshot. Removed tracks are never restored.
        for I := 0 to APlaylist.Count - 1 do
          if Changed[I] then
          begin
            Query.ParamByName('Status').AsInteger := Ord(Updated[I].AudioStatus);
            Query.ParamByName('Result').AsInteger := Updated[I].AudioCheckResult;
            Query.ParamByName('PlaylistID').AsInteger := APlaylist.Info.PlaylistID;
            Query.ParamByName('ItemID').AsInteger := Updated[I].PlaylistItemID;
            Query.ParamByName('TrackID').AsInteger := Updated[I].TrackID;
            Query.ExecSQL;
          end;
        FDb.CommitTx;
      except
        FDb.RollbackTx;
        raise;
      end;
    finally
      Query.Free;
    end;

    WasModified := APlaylist.Modified;
    for I := 0 to APlaylist.Count - 1 do
      if Changed[I] then
        APlaylist[I] := Updated[I];
    APlaylist.Modified := WasModified;
  finally
    Lookup.Free;
  end;
end;



function TRDJPlaylistManager.SavePlaylist(APlaylist: TRDJPlaylist): Boolean;
var
  i: Integer;
  E: TRDJPlaylistEntry;

begin

  Result := False;

  if (APlaylist = nil) then
    Exit;

  if (APlaylist.Info.PlaylistID = 0) then
    Exit;

  FDb.BeginTx;

  try

    FDb.RenamePlaylist(APlaylist.Info.PlaylistID,
                       APlaylist.Info.Name);

    FDb.ClearPlaylistItems(APlaylist.Info.PlaylistID);

    APlaylist.RebuildSortOrder;

    for i := 0 to APlaylist.Count - 1 do
      begin

        E := APlaylist[i];

        E.PlaylistID := APlaylist.Info.PlaylistID;
        E.PlaylistItemID := FDb.AddPlaylistItem(APlaylist.Info.PlaylistID,
                                                E.TrackID,
                                                E.SortOrder,
                                                E.CueInMs,
                                                E.CueOutMs,
                                                E.UserNote,
                                                E.AudioStatus,
                                                E.AudioCheckResult);
        APlaylist[i] := E;
      end;

    FDb.CommitTx;
    APlaylist.Modified := False;
    Result := True;
  except

    FDb.RollbackTx;
    raise;
  end;
end;


procedure TRDJPlaylistManager.RenamePlaylist(const APlaylistID: Integer;
                                             const ANewName: string);
begin

  FDb.RenamePlaylist(APlaylistID,
                     ANewName);
end;


procedure TRDJPlaylistManager.DeletePlaylist(const APlaylistID: Integer);
begin

  FDb.DeletePlaylist(APlaylistID);
end;


function TRDJPlaylistManager.AddTrackToPlaylist(APlaylist: TRDJPlaylist;
                                                const ATrackID: Integer): Integer;
var
  E: TRDJPlaylistEntry;
  T: TRDJTrack;

begin

  Result := -1;

  if (APlaylist = nil) then
    Exit;

  if not FLibrary.FindTrackByID(ATrackID,
                                T) then
    Exit;

  E := RDJEmptyPlaylistEntry;
  E.PlaylistItemID := 0;
  E.PlaylistID := APlaylist.Info.PlaylistID;
  E.TrackID := ATrackID;
  E.SortOrder := APlaylist.Count + 1;
  E.CueInMs := 0;
  E.CueOutMs := 0;
  E.UserNote := '';
  E.Track := T;

  APlaylist.Add(E);
  APlaylist.RebuildSortOrder;

  Result := APlaylist.Count - 1;
end;


procedure TRDJPlaylistManager.RemovePlaylistItem(APlaylist: TRDJPlaylist;
                                                 const AIndex: Integer);
begin

  if (APlaylist = nil) then
    Exit;

  APlaylist.Delete(AIndex);
end;


procedure TRDJPlaylistManager.MovePlaylistItem(APlaylist: TRDJPlaylist;
                                               const AFromIndex,
                                               AToIndex: Integer);
begin

  if (APlaylist = nil) then
    Exit;

  APlaylist.MoveItem(AFromIndex,
                     AToIndex);
end;

function TRDJPlaylistManager.ImportM3u8(const AFileName: string;
                                       ATarget: TRDJPlaylist): TRDJPlaylist;
var
  Items: TList<TRdjM3u8Entry>;
  Item: TRdjM3u8Entry;
  Candidate: TRDJPlaylist;
  Info: TRDJPlaylistInfo;
  Entry: TRDJPlaylistEntry;
  Track: TRDJTrack;
  TrackID, I, Separator: Integer;
  Validator: TRdjAudioValidator;
  AudioCheck: TRdjAudioCheck;
begin
  Result := nil;
  // Resolve and validate the entire nested tree before changing the database.
  Items := ReadRdjM3u8(AFileName);
  Candidate := TRDJPlaylist.Create;
  Validator := nil;
  try
    if Assigned(ATarget) then
    begin
      if ATarget.Info.PlaylistID <= 0 then
        raise ERdjM3u8Error.Create('Select a saved destination playlist.');
      Info := ATarget.Info;
      for I := 0 to ATarget.Count - 1 do
        Candidate.Add(ATarget[I]);
    end
    else
    begin
      Info := RDJEmptyPlaylistInfo;
      Info.Name := ChangeFileExt(ExtractFileName(AFileName), '');
      Info.Notes := 'Imported from ' + ExpandFileName(AFileName);
      Info.CreatedUtc := Now;
      Info.ModifiedUtc := Info.CreatedUtc;
    end;
    if Candidate.Count + Items.Count > 10000 then
      raise ERdjM3u8Error.Create('The resulting playlist exceeds 10000 tracks.');

    // Probe once per distinct file, before opening the database transaction.
    Validator := TRdjAudioValidator.Create;
    for Item in Items do
      Validator.Check(Item.FullPath);

    FDb.BeginTx();
    try
      if not Assigned(ATarget) then
        Info.PlaylistID := FDb.CreatePlaylist(Info.Name, Info.Notes);
      Candidate.Info := Info;

      for Item in Items do
      begin
        AudioCheck := Validator.Check(Item.FullPath);
        TrackID := FDb.FindTrackByPath(Item.FullPath);
        if (TrackID = 0) or not FLibrary.FindTrackByID(TrackID, Track) then
        begin
          Track := RDJEmptyTrack;
          Track.FullPath := Item.FullPath;
          Track.FileName := ExtractFileName(Item.FullPath);
          Track.FileExt := LowerCase(ExtractFileExt(Item.FullPath));
          Track.Title := Item.DisplayTitle;
          Separator := Pos(' - ', Track.Title);
          if Separator > 0 then
          begin
            Track.Artist := Copy(Track.Title, 1, Separator - 1);
            Track.Title := Copy(Track.Title, Separator + 3, MaxInt);
          end;
          if Track.Title = '' then
            Track.Title := ChangeFileExt(Track.FileName, '');
          Track.DurationMs := Item.DurationMs;
          Track.IsMissing := not FileExists(Item.FullPath);
          Track.DateAddedUtc := Now;
          TrackID := FLibrary.AddOrUpdateTrack(Track);
          Track.TrackID := TrackID;
        end;
        if TrackID <= 0 then
          raise ERdjM3u8Error.Create('Could not import track: ' + Item.FullPath);
        Entry := RDJEmptyPlaylistEntry;
        Entry.AudioStatus := AudioCheck.Status;
        Entry.AudioCheckResult := AudioCheck.ErrorCode;
        Entry.TrackID := TrackID;
        Entry.Track := Track;
        Candidate.Add(Entry);
      end;

      Candidate.RebuildSortOrder();
      FDb.ClearPlaylistItems(Info.PlaylistID);
      for I := 0 to Candidate.Count - 1 do
      begin
        Entry := Candidate[I];
        Entry.PlaylistID := Info.PlaylistID;
        Entry.PlaylistItemID := FDb.AddPlaylistItem(Info.PlaylistID,
                                                   Entry.TrackID,
                                                   Entry.SortOrder,
                                                   Entry.CueInMs,
                                                   Entry.CueOutMs,
                                                   Entry.UserNote,
                                                Entry.AudioStatus,
                                                Entry.AudioCheckResult);
        Candidate[I] := Entry;
      end;
      FDb.CommitTx();
      Candidate.Modified := False;
    except
      FDb.RollbackTx();
      raise;
    end;
    Result := Candidate;
    Candidate := nil;
  finally
    Validator.Free();
    Candidate.Free();
    Items.Free();
  end;
end;



end.
