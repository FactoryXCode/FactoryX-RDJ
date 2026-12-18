// FactoryX
//
// Copyright: FactoryX. All rights reserved.
//
// Project: Media Foundation - MFPack - Samples
// Project location: https://sourceforge.net/projects/MFPack
//                   https://github.com/FactoryXCode/MfPack
// Module: RDJ.RdjPro.MirrorPlaylist.pas
// Kind: Pascal Unit
// Release date: 15-12-2026
// Language: ENU
//
// Revision Version: 4.1.0
// Description: Mirror playlist.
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
unit RDJ.RdjPro.MirrorPlaylist;

interface

  // Publish HLS entries only inside the successfully mirrored contiguous run.
  function RdjSafeMirrorPlaylist(const AText: string;
                                 const AFirst: Integer;
                                 const ALast: Integer): string;


implementation

uses
  {System}
  System.SysUtils,
  System.Classes;

function RdjSafeMirrorPlaylist(const AText: string;
                               const AFirst: Integer;
                               const ALast: Integer): string;
var
  Lines: TStringList;
  Header: TStringList;
  Body: TStringList;
  Entry: TStringList;
  I: Integer;
  Seq: Integer;
  FirstSelected: Integer;
  P: Integer;
  Line: string;

begin

  Result := '';

  if (AFirst <= 0) or (ALast < AFirst) then
    Exit;

  Lines := TStringList.Create;
  Header := TStringList.Create;
  Body := TStringList.Create;
  Entry := TStringList.Create;

  try
    Lines.Text := AText;
    FirstSelected := 0;

    for I := 0 to Lines.Count - 1 do
      begin
        Line := Trim(Lines[I]);

        if Pos('#EXT-X-MEDIA-SEQUENCE:',
               Line) = 1 then
          Continue;

        if (Pos('#EXTINF:',
                Line) = 1) or (Pos('#EXT-X-PROGRAM-DATE-TIME:',
                                   Line) = 1) then
          Entry.Add(Line)
        else
          if Pos('patched_frag_',
                 Line) = 1 then
            begin
              P := Pos('.m4s',
                       Line);
              Seq := StrToIntDef(Copy(Line,
                                      Length('patched_frag_') + 1,
              P - Length('patched_frag_') - 1),
                         0);
              if (Seq >= AFirst) and (Seq <= ALast) then
                begin
                  if (FirstSelected = 0) then
                    FirstSelected := Seq;

                  Body.AddStrings(Entry);
                  Body.Add(Line);
                end;
              Entry.Clear;
            end
          else
            if (Line <> '') and (Line <> '#EXT-X-ENDLIST') then
              Header.Add(Line);
      end;

    if (FirstSelected = 0) then
      Exit;

    Header.Add('#EXT-X-MEDIA-SEQUENCE:' + IntToStr(FirstSelected));
    Result := Header.Text + Body.Text;

  finally
    Entry.Free;
    Body.Free;
    Header.Free;
    Lines.Free;
  end;
end;

end.
