// FactoryX
//
// Copyright: FactoryX. All rights reserved.
//
// Project: Media Foundation - MFPack - Samples
// Project location: https://sourceforge.net/projects/MFPack
//                   https://github.com/FactoryXCode/MfPack
// Module: RDJ.TagWriter.pas
// Kind: Pascal Unit
// Release date: 24-01-2026
// Language: ENU
//
// Revision Version: 4.1.0
// Description: Compatibility entry point for verified preserving tag edits.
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
unit RDJ.TagWriter;

interface

uses

  {Application}
  RDJ.PlaylistTypes;

function RDJWriteTrackTags(const AFileName: string;
                           const ATrack: TRDJTrack;
                           out AError: string): Boolean;

implementation

uses

  {System}
  System.SysUtils,
  {Application}
  RDJ.TagMetadata;


function RDJWriteTrackTags(const AFileName: string;
                           const ATrack: TRDJTrack;
                           out AError: string): Boolean;
var
  Document: TRDJTagDocument;
  Values: TRDJTagValues;
  Settings: TFormatSettings;

begin

  Result := RDJOpenTagDocument(AFileName, Document, AError);

  if not Result then
    Exit;

  try
    Settings := TFormatSettings.Create();
    Settings.DecimalSeparator := '.';
    Settings.ThousandSeparator := #0;
    Values[tfTitle] := ATrack.Title;
    Values[tfArtist] := ATrack.Artist;
    Values[tfAlbum] := ATrack.Album;
    Values[tfAlbumArtist] := ATrack.AlbumArtist;
    Values[tfGenre] := ATrack.Genre;
    Values[tfComposer] := ATrack.Composer;
    Values[tfComment] := ATrack.Comment;
    Values[tfKey] := ATrack.MusicalKey;
    Values[tfYear] := '';
    Values[tfTrack] := '';
    Values[tfDisc] := '';
    Values[tfBPM] := '';
    Values[tfGain] := '';

    if (ATrack.Year <> 0) then
      Values[tfYear] := IntToStr(ATrack.Year);

    if (ATrack.TrackNumber <> 0) then
      Values[tfTrack] := IntToStr(ATrack.TrackNumber);

    if (ATrack.DiscNumber <> 0) then
      Values[tfDisc] := IntToStr(ATrack.DiscNumber);

    if (ATrack.BPM <> 0) then
      Values[tfBPM] := FloatToStr(ATrack.BPM, Settings);

    if (ATrack.GainDb <> 0) then
      Values[tfGain] := FloatToStr(ATrack.GainDb, Settings);

    Result := Document.Save(Values, AError);
  finally
    Document.Free();
  end;
end;

end.
