// FactoryX
//
// Copyright: FactoryX. All rights reserved.
//
// Project: Media Foundation - MFPack - Samples
// Project location: https://sourceforge.net/projects/MFPack
//                   https://github.com/FactoryXCode/MfPack
// Module: RDJ.M3u8.pas
// Kind: Pascal Unit
// Release date: 24-01-2026
// Language: ENU
//
// Revision Version: 4.1.0
// Description: UTF-8 M3U8 import, nested playlist expansion and portable export.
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
unit RDJ.M3u8;

{$IFDEF FPC}
{$I MfPack.Fpc.inc}
{$ENDIF}

interface

uses
{$IFDEF FPC}
  Windows,
  SysUtils,
  Classes,
  Generics.Collections,
{$ELSE}
  WinApi.Windows,
  System.SysUtils,
  System.Classes,
  System.Generics.Collections,
{$ENDIF}
  RDJ.PlaylistTypes;

type
  ERdjM3u8Error = class(Exception);

  TRdjM3u8Entry = record
    FullPath: string;
    DisplayTitle: string;
    DurationMs: Int64;
  end;

  function ReadRdjM3u8(const AFileName: string): TList<TRdjM3u8Entry>;
  procedure WriteRdjM3u8(const AFileName: string;
                         APlaylist: TRDJPlaylist);
  function IsRdjM3u8(const AFileName: string): Boolean;


implementation

const
  MaximumDepth = 32;
  ExportWriteThrough = $00000008; // MOVEFILE_WRITE_THROUGH; absent from some FPC Windows units.
  MaximumEntries = 10000;
  MaximumFileBytes = 8 * 1024 * 1024;
  MaximumTotalBytes = 32 * 1024 * 1024;


function IsRdjM3u8(const AFileName: string): Boolean;
begin

  Result := SameText(ExtractFileExt(AFileName), '.m3u8');
end;


function ReadRdjM3u8(const AFileName: string): TList<TRdjM3u8Entry>;
var
  ActiveFiles: TStringList;
  TotalBytes: Int64;
  Entries: TList<TRdjM3u8Entry>;

  procedure ReadFile(const APath: string;
                     const ADepth: Integer);
  var
    Path: string;
    Line: string;
    EntryPath: string;
    DisplayTitle: string;
    DurationText: string;
    Stream: TFileStream;
    Bytes: TBytes;
    Lines: TStringList;
    I: Integer;
    Comma: Integer;
    DurationMs: Int64;
    Seconds: Double;
    FormatSettings: TFormatSettings;
    Entry: TRdjM3u8Entry;

  begin

    Path := ExpandFileName(APath);

    if (ADepth > MaximumDepth) then
      raise ERdjM3u8Error.Create('Nested playlist depth exceeds 32: ' + Path);

    if (ActiveFiles.IndexOf(Path) >= 0) then
      raise ERdjM3u8Error.Create('Circular playlist reference: ' + Path);

    if not FileExists(Path) then
      raise ERdjM3u8Error.Create('Playlist file not found: ' + Path);

    ActiveFiles.Add(Path);
    Lines := TStringList.Create;

    try
      Stream := TFileStream.Create(Path,
                                   fmOpenRead or fmShareDenyWrite);
      try
        Inc(TotalBytes, Stream.Size);

        if (Stream.Size > MaximumFileBytes) or (TotalBytes > MaximumTotalBytes) then
          raise ERdjM3u8Error.Create('Playlist import exceeds the size limit.');

        SetLength(Bytes,
                  Integer(Stream.Size));

        if (Length(Bytes) > 0) then
          Stream.ReadBuffer(Bytes[0],
                            Length(Bytes));

      finally
        Stream.Free();
      end;

      Lines.Text := TEncoding.UTF8.GetString(Bytes);

      if (Lines.Count > 0) and (Copy(Lines[0], 1, 1) = WideChar($FEFF)) then
        Lines[0] := Copy(Lines[0],
                         2,
                         MaxInt);

      DisplayTitle := '';
      DurationMs := 0;

{$IFDEF FPC}
      FormatSettings := DefaultFormatSettings;
{$ELSE}
      FormatSettings := TFormatSettings.Create;
{$ENDIF}

      FormatSettings.DecimalSeparator := '.';

      for I := 0 to Lines.Count - 1 do
      begin
        Line := Trim(Lines[I]);

        if (Line = '') then
          Continue;

        if SameText(Copy(Line,
                    1,
                    7), '#EXT-X-') then
          raise ERdjM3u8Error.Create('HLS streaming manifests cannot be imported as track playlists: ' + Path);

        if SameText(Copy(Line,
                    1,
                    8), '#EXTINF:') then
        begin
          Comma := Pos(',',
                       Line);

          DisplayTitle := '';
          DurationMs := 0;

          if (Comma > 0) then
            begin
              DisplayTitle := Trim(Copy(Line, Comma + 1, MaxInt));
              DurationText := Trim(Copy(Line, 9, Comma - 9));

              if TryStrToFloat(DurationText,
                               Seconds,
                               FormatSettings) and (Seconds >= 0) and (Seconds < 1000000000) then
              DurationMs := Round(Seconds * 1000);
            end;

          Continue;
        end;

        if (Line[1] = '#') then
          Continue;

        if (Length(Line) >= 2) and (Line[1] = '"') and (Line[Length(Line)] = '"') then
          Line := Copy(Line, 2, Length(Line) - 2);

        if (Pos('://', Line) > 0) or SameText(Copy(Line, 1, 5), 'file:') then
          raise ERdjM3u8Error.Create('Import supports local and UNC file paths, not URLs: ' + Line);

        Line := StringReplace(Line, '/', '\', [rfReplaceAll]);

        if (Line = '') then
          raise ERdjM3u8Error.Create('Empty playlist entry in ' + Path);

        if (ExtractFileDrive(Line) <> '') then
          EntryPath := ExpandFileName(Line)
        else
          if (Line[1] = '\') then
            EntryPath := ExpandFileName(ExtractFileDrive(Path) + Line)
          else
            EntryPath := ExpandFileName(ExtractFilePath(Path) + Line);

        if IsRdjM3u8(EntryPath) then
          ReadFile(EntryPath,
                   ADepth + 1)
        else
          begin
            if (Entries.Count >= MaximumEntries) then
              raise ERdjM3u8Error.Create('Playlist import exceeds 10000 tracks.');

            Entry.FullPath := EntryPath;
            Entry.DisplayTitle := DisplayTitle;
            Entry.DurationMs := DurationMs;
            Entries.Add(Entry);
          end;

        DisplayTitle := '';
        DurationMs := 0;
      end;

    finally
      Lines.Free();
      ActiveFiles.Delete(ActiveFiles.Count - 1);
    end;
  end;

begin
  Result := nil;
  Entries := TList<TRdjM3u8Entry>.Create;
  ActiveFiles := TStringList.Create;

  try
    ActiveFiles.CaseSensitive := False;
    TotalBytes := 0;
    ReadFile(AFileName,
             1);

    if (Entries.Count = 0) then
      raise ERdjM3u8Error.Create('The playlist contains no tracks.');

    Result := Entries;
    Entries := nil;

  finally
    ActiveFiles.Free();
    Entries.Free();
  end;
end;


procedure WriteRdjM3u8(const AFileName: string;
                       APlaylist: TRDJPlaylist);
var
  Lines: TStringList;
  Entry: TRDJPlaylistEntry;
  I: Integer;
  Target: string;
  Temporary: string;
  Path: string;
  Title: string;
  Duration: string;
  Bytes: TBytes;
  Stream: TFileStream;
  Token: TGUID;

  function SingleLine(const Value: string): string;
  begin

    Result := StringReplace(StringReplace(Value,
                                          #13,
                                          ' ',
                                          [rfReplaceAll]),
                            #10,
                            ' ',
                            [rfReplaceAll]);
  end;

begin

  if (APlaylist = nil) or (APlaylist.Count = 0) then
    raise ERdjM3u8Error.Create('There are no tracks to export.');

  Target := ExpandFileName(AFileName);

  if not IsRdjM3u8(Target) then
    raise ERdjM3u8Error.Create('Save the playlist with the .m3u8 extension.');

  Temporary := '';
  Lines := TStringList.Create;

  try
    Lines.Add('#EXTM3U');

    for I := 0 to APlaylist.Count - 1 do
      begin
        Entry := APlaylist[I];

        if (Trim(Entry.Track.FullPath) = '') or (Pos(#10, Entry.Track.FullPath) > 0) or
           (Pos(#13, Entry.Track.FullPath) > 0) or IsRdjM3u8(Entry.Track.FullPath) then
          raise ERdjM3u8Error.Create('The playlist contains an invalid track path.');

      Path := ExpandFileName(Entry.Track.FullPath);

      // Avoid replacing a track with a playlist if an invalid destination was chosen.
      if SameText(Target,
                  Path) then
        raise ERdjM3u8Error.Create('The export file cannot replace a track.');

      Path := ExtractRelativePath(Target,
                                  Path);

      if (Path <> '') and (Path[1] = '#') then
        Path := '.\' + Path;

      Title := Entry.Track.Title;

      if (Entry.Track.Artist <> '') then
        Title := Entry.Track.Artist + ' - ' + Title;

      if (Title = '') then
        Title := ChangeFileExt(Entry.Track.FileName,
                               '');

      if (Entry.Track.DurationMs > 0) then
        begin
          Duration := IntToStr(Entry.Track.DurationMs div 1000);

          if (Entry.Track.DurationMs mod 1000) <> 0 then
            Duration := Duration + '.' + Format('%.3d',
                                                [Entry.Track.DurationMs mod 1000]);
        end
      else
        Duration := '-1';

      Lines.Add('#EXTINF:' + Duration + ',' + SingleLine(Title));
      Lines.Add(Path);
    end;

    Bytes := TEncoding.UTF8.GetBytes(Lines.Text);
    CreateGUID(Token);
    Temporary := Target + '.tmp-' + GUIDToString(Token);
    Stream := TFileStream.Create(Temporary,
                                 fmCreate);

    try
      if (Length(Bytes) > 0) then
        Stream.WriteBuffer(Bytes[0],
                           Length(Bytes));
    finally
      Stream.Free();
    end;

    if not MoveFileExW(PWideChar(Temporary),
                       PWideChar(Target),
                       MOVEFILE_REPLACE_EXISTING or ExportWriteThrough) then
      RaiseLastOSError();

    Temporary := '';

  finally
    if (Temporary <> '') then
      DeleteFile(Temporary);

    Lines.Free();
  end;
end;

end.
