// FactoryX
//
// Copyright: © FactoryX. All rights reserved.
//
// Project: FactoryX PWA Edit
// Project location: https://sourceforge.net/projects/MfPack
//                   https://github.com/FactoryXCode/MfPack
// Module: PwaEdit.Theme.pas
// Kind: Pascal / Delphi unit
// Release date: 12-11-2026
// Language: ENU
//
// Revision Version: 1.3.0
// Description: Visual theme editing for the FactoryX radio PWAs.
//
// Organisation: FactoryX
// Initiator(s): Tony (maXcomX), Peter (OzShips)
// Contributor(s): Tony Kalf (maXcomX)
//
//------------------------------------------------------------------------------
// CHANGE LOG
// Date       Person              Reason
// ---------- ------------------- ----------------------------------------------
// 15/11/2026 All                 Eels release  SDK 10.0.28000.2705 (Windows 11)
//------------------------------------------------------------------------------
//
// Remarks: -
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
//==============================================================================
// Source: factoryx.code
//
//==============================================================================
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
unit PwaEdit.Theme;

{$B-}

interface

uses
  {System}
  System.SysUtils,
  System.Classes,
  System.JSON,
  System.Generics.Collections;

type
  TPwaAssetKind = (paBanner, paArtwork, paLogo, paBackground, paIcon192, paIcon512);
  TPwaPreset = (ppNightWave, ppAmberStudio, ppSignalRed, ppDaylight);

  TPwaTheme = class
  public
    Name: string;
    FontName: string;
    Background: string;
    Panel: string;
    TextColor: string;
    Muted: string;
    Accent: string;
    Live: string;
    Radius: Integer;
    Spacing: Integer;
    Assets: array[TPwaAssetKind] of string;

    constructor Create();

    procedure Defaults();
    procedure Assign(Source: TPwaTheme);
    procedure ApplyPreset(Preset: TPwaPreset);
    function ReadabilityReport(): string;
    procedure Validate();
    procedure Load(const FileName: string);
    procedure Save(const FileName: string);
    function ToJson(): string;
  end;

  TPwaThemeHistory = class
  private
    FItems: TObjectList<TPwaTheme>;
    FPosition: Integer;
    FSaved: string;

    function GetCanUndo(): Boolean;
    function GetCanRedo(): Boolean;

  public
    constructor Create();
    destructor Destroy(); override;

    procedure Reset(Theme: TPwaTheme);
    procedure RecordChange(Theme: TPwaTheme);
    procedure MarkSaved(Theme: TPwaTheme);
    function Modified(Theme: TPwaTheme): Boolean;
    procedure Undo(Theme: TPwaTheme);
    procedure Redo(Theme: TPwaTheme);

    property CanUndo: Boolean read GetCanUndo;
    property CanRedo: Boolean read GetCanRedo;
  end;

  function ReadUtf8File(const FileName: string): string;
  function AssetCaption(Kind: TPwaAssetKind): string;
  function AssetFileName(Kind: TPwaAssetKind): string;
  function IsHtmlColor(const Value: string): Boolean;

  function ColourContrast(const Foreground: string;
                          const Background: string): Double;


implementation

uses
  System.IOUtils,
  System.StrUtils,
  System.Math;

function ColourContrast(const Foreground: string;
                        const Background: string): Double;

  function Luminance(const Colour: string): Double;
  var
    I: Integer;
    Channel: Double;
    Weight: Double;

  begin

    if not IsHtmlColor(Colour) then
      raise EArgumentException.Create('Contrast colours must use #RRGGBB.');

    Result := 0;

    for I := 0 to 2 do
      begin
        Channel := StrToInt('$' + Copy(Colour, 2 + I * 2, 2)) / 255.0;

        if (Channel <= 0.04045) then
          Channel := Channel / 12.92
        else
          Channel := Power((Channel + 0.055) / 1.055, 2.4);

        case I of
          0: Weight := 0.2126;
          1: Weight := 0.7152;
        else
          Weight := 0.0722;
        end;

        Result := Result + Channel * Weight;
      end;
  end;

var
  A: Double;
  B: Double;

begin

  A := Luminance(Foreground);
  B := Luminance(Background);

  Result := (Max(A, B) + 0.05) / (Min(A, B) + 0.05);
end;


function ReadUtf8File(const FileName: string): string;
var
  Bytes: TBytes;
  Offset: Integer;

begin

  Bytes := TFile.ReadAllBytes(FileName);
  Offset := 0;

  if (Length(Bytes) >= 3) and (Bytes[0] = $EF) and (Bytes[1] = $BB) and (Bytes[2] = $BF) then
    Offset := 3;
  Result := TEncoding.UTF8.GetString(Bytes, Offset, Length(Bytes) - Offset);
end;


function AssetCaption(Kind: TPwaAssetKind): string;
const
  Names: array[TPwaAssetKind] of string = ('Banner', 'Default artwork',
                                           'Station logo (where used)',
                                           'Page background', 'PWA icon 192', 'PWA icon 512');
begin

  Result := Names[Kind];
end;


function AssetFileName(Kind: TPwaAssetKind): string;
const
  Names: array[TPwaAssetKind] of string = ('banner', 'artwork', 'logo',
                                           'background', 'icon192', 'icon512');
begin

  Result := Names[Kind];
end;


function IsHtmlColor(const Value: string): Boolean;
var
  I: Integer;

  begin

  Result := (Length(Value) = 7) and (Value[1] = '#');

  if not Result then
    Exit;

  for I := 2 to 7 do
    if not CharInSet(Value[I], ['0'..'9', 'a'..'f', 'A'..'F']) then
      Exit(False);
end;


constructor TPwaTheme.Create();
begin

  inherited;

  Defaults();
end;


procedure TPwaTheme.Defaults();
var
  Kind: TPwaAssetKind;

begin

  Name := 'MyRadioStation';
  FontName := 'Arial';
  Background := '#02070D';
  Panel := '#04121C';
  TextColor := '#F5FBFF';
  Muted := '#9BB2BF';
  Accent := '#00E5FF';
  Live := '#46FF9A';
  Radius := 22;
  Spacing := 24;

  for Kind := Low(TPwaAssetKind) to High(TPwaAssetKind) do
    Assets[Kind] := '';
end;


procedure TPwaTheme.Validate();
var
  Kind: TPwaAssetKind;

begin

  if (Trim(Name) = '') or (Length(Name) > 80) then
    raise EArgumentException.Create('Enter an app name of 1 to 80 characters.');

  if not MatchText(FontName, ['Arial', 'Segoe UI', 'Tahoma', 'Verdana', 'Georgia']) then
    raise EArgumentException.Create('Choose one of the supported fonts.');

  if not IsHtmlColor(Background) or not IsHtmlColor(Panel) or
     not IsHtmlColor(TextColor) or not IsHtmlColor(Muted) or
     not IsHtmlColor(Accent) or not IsHtmlColor(Live) then
    raise EArgumentException.Create('Theme colours must use #RRGGBB.');

  if (Radius < 0) or (Radius > 60) or (Spacing < 0) or (Spacing > 48) then
    raise EArgumentException.Create('Corner radius or spacing is outside its allowed range.');

  for Kind := Low(TPwaAssetKind) to High(TPwaAssetKind) do
    if (Assets[Kind] <> '') and not FileExists(Assets[Kind]) then
      raise EFileNotFoundException.Create('Image file not found: ' + Assets[Kind]);
end;


procedure TPwaTheme.Assign(Source: TPwaTheme);
var
  Kind: TPwaAssetKind;

begin

  Name := Source.Name;
  FontName := Source.FontName;
  Background := Source.Background;
  Panel := Source.Panel;
  TextColor := Source.TextColor;
  Muted := Source.Muted;
  Accent := Source.Accent;
  Live := Source.Live;
  Radius := Source.Radius;
  Spacing := Source.Spacing;

  for Kind := Low(TPwaAssetKind) to High(TPwaAssetKind) do
    Assets[Kind] := Source.Assets[Kind];
end;


procedure TPwaTheme.ApplyPreset(Preset: TPwaPreset);
begin

  // Presets change appearance while retaining station identity and images.
  FontName := 'Segoe UI';
  Radius := 20;
  Spacing := 22;

  case Preset of
    ppNightWave:
      begin
        Background := '#06101C';
        Panel := '#102235';
        TextColor := '#F4FBFF';
        Muted := '#B0C7D6';
        Accent := '#4BDCF5';
        Live := '#73E6A2';
      end;
    ppAmberStudio:
      begin
        Background := '#140F08';
        Panel := '#261C10';
        TextColor := '#FFF5E6';
        Muted := '#D4C0A2';
        Accent := '#FFB84D';
        Live := '#73E6A2';
      end;
    ppSignalRed:
      begin
        Background := '#120A11';
        Panel := '#241222';
        TextColor := '#FFF5FA';
        Muted := '#D8BECD';
        Accent := '#FF6F9C';
        Live := '#79E7A8';
      end;
    ppDaylight:
      begin
        Background := '#EDF3F8';
        Panel := '#FFFFFF';
        TextColor := '#152333';
        Muted := '#4D6175';
        Accent := '#006B85';
        Live := '#137544';
      end;
  end;
end;


function TPwaTheme.ReadabilityReport(): string;

  function Review(const Caption: string;
                  const Foreground: string;
                  const Surface: string;
                  Minimum: Double): string;
  var
    Ratio: Double;
    Verdict: string;
  begin

    Ratio := ColourContrast(Foreground,
                            Surface);

    if (Ratio >= Minimum) then
      Verdict := 'OK'
    else
      Verdict := 'Review';

    Result := Format('%s: %.2f:1 - %s',
                     [Caption, Ratio, Verdict]);
  end;

begin

  Result := Review('Text / page', TextColor, Background, 4.5) + sLineBreak +
            Review('Text / panel', TextColor, Panel, 4.5) + sLineBreak +
            Review('Secondary text / panel', Muted, Panel, 4.5) + sLineBreak +
            Review('Accent text / panel', Accent, Panel, 4.5) + sLineBreak +
            Review('Live indicator / panel', Live, Panel, 3.0) + sLineBreak + sLineBreak +
            'Text reference: 4.5:1. Indicator reference: 3:1.' + sLineBreak +
            'Flat colours only. Check actual text, images and player states in the preview.';
end;


constructor TPwaThemeHistory.Create();
begin

  inherited;

  FItems := TObjectList<TPwaTheme>.Create(True);
  FPosition := -1;
end;


destructor TPwaThemeHistory.Destroy();
begin

  FItems.Free;

  inherited;
end;


procedure TPwaThemeHistory.Reset(Theme: TPwaTheme);
begin

  FItems.Clear;
  FPosition := -1;
  RecordChange(Theme);
  MarkSaved(Theme);
end;


procedure TPwaThemeHistory.RecordChange(Theme: TPwaTheme);
var
  Snapshot: TPwaTheme;

begin

  if (FPosition >= 0) and (FItems[FPosition].ToJson() = Theme.ToJson()) then
    Exit;

  while FItems.Count > FPosition + 1 do
    FItems.Delete(FItems.Count - 1);

  Snapshot := TPwaTheme.Create;
  Snapshot.Assign(Theme);
  FItems.Add(Snapshot);

  if (FItems.Count > 101) then
    FItems.Delete(0);

  FPosition := FItems.Count - 1;
end;


procedure TPwaThemeHistory.MarkSaved(Theme: TPwaTheme);
begin

  FSaved := Theme.ToJson();
end;


function TPwaThemeHistory.Modified(Theme: TPwaTheme): Boolean;
begin

  Result := Theme.ToJson() <> FSaved;
end;


function TPwaThemeHistory.GetCanUndo(): Boolean;
begin

  Result := FPosition > 0;
end;


function TPwaThemeHistory.GetCanRedo(): Boolean;
begin

  Result := (FPosition >= 0) and (FPosition < FItems.Count - 1);
end;


procedure TPwaThemeHistory.Undo(Theme: TPwaTheme);
begin

  if not CanUndo then
    Exit;

  Dec(FPosition);
  Theme.Assign(FItems[FPosition]);
end;


procedure TPwaThemeHistory.Redo(Theme: TPwaTheme);
begin

  if not CanRedo then
    Exit;

  Inc(FPosition);
  Theme.Assign(FItems[FPosition]);
end;


function TPwaTheme.ToJson(): string;
var
  Root: TJSONObject;
  Images: TJSONObject;
  Kind: TPwaAssetKind;

begin

  Root := TJSONObject.Create;

  try
    Root.AddPair('schema', TJSONNumber.Create(1));
    Root.AddPair('name', Name);
    Root.AddPair('font', FontName);
    Root.AddPair('background', Background);
    Root.AddPair('panel', Panel);
    Root.AddPair('text', TextColor);
    Root.AddPair('muted', Muted);
    Root.AddPair('accent', Accent);
    Root.AddPair('live', Live);
    Root.AddPair('radius', TJSONNumber.Create(Radius));
    Root.AddPair('spacing', TJSONNumber.Create(Spacing));
    Images := TJSONObject.Create;
    Root.AddPair('images', Images);

    for Kind := Low(TPwaAssetKind) to High(TPwaAssetKind) do
      Images.AddPair(AssetFileName(Kind), Assets[Kind]);

    Result := Root.ToJSON();

  finally
    Root.Free;
  end;
end;


procedure TPwaTheme.Save(const FileName: string);
var
  Backup: string;

begin

  Validate();
  if FileExists(FileName) then
    begin
      Backup := FileName + '.' + FormatDateTime('yyyymmdd-hhnnss-zzz',
                                                Now) + '.bak';
      TFile.Copy(FileName,
                 Backup,
                 False);
    end;

  TFile.WriteAllText(FileName,
                     ToJson(),
                     TEncoding.UTF8);
end;


procedure TPwaTheme.Load(const FileName: string);
var
  Value: TJSONValue;
  Root: TJSONObject;
  Images: TJSONValue;
  Candidate: TPwaTheme;
  Kind: TPwaAssetKind;

  function Text(const Key: string;
                const Fallback: string): string;
  var
    Item: TJSONValue;

  begin

    Item := Root.GetValue(Key);

    if Assigned(Item) then
      Result := Item.Value
    else
      Result := Fallback;
  end;

begin

  Value := TJSONObject.ParseJSONValue(ReadUtf8File(FileName));
  Candidate := TPwaTheme.Create;

  try
    if not (Value is TJSONObject) then
      raise EArgumentException.Create('This is not a valid PWA theme file.');

    Root := TJSONObject(Value);
    if Text('schema', '') <> '1' then
      raise EArgumentException.Create('This theme format is not supported.');

    Candidate.Name := Text('name',
                           Candidate.Name);

    Candidate.FontName := Text('font',
                               Candidate.FontName);

    Candidate.Background := Text('background',
                                 Candidate.Background);

    Candidate.Panel := Text('panel',
                            Candidate.Panel);

    Candidate.TextColor := Text('text',
                                Candidate.TextColor);

    Candidate.Muted := Text('muted',
                            Candidate.Muted);

    Candidate.Accent := Text('accent',
                             Candidate.Accent);

    Candidate.Live := Text('live',
                           Candidate.Live);

    Candidate.Radius := StrToInt(Text('radius', '22'));

    Candidate.Spacing := StrToInt(Text('spacing', '24'));

    Images := Root.GetValue('images');

    if Images is TJSONObject then
      for Kind := Low(TPwaAssetKind) to High(TPwaAssetKind) do
        if Assigned(TJSONObject(Images).GetValue(AssetFileName(Kind))) then
          begin
            Candidate.Assets[Kind] := TJSONObject(Images).GetValue(AssetFileName(Kind)).Value;

            if (Candidate.Assets[Kind] <> '') and TPath.IsRelativePath(Candidate.Assets[Kind]) then
              Candidate.Assets[Kind] := TPath.GetFullPath(TPath.Combine(ExtractFilePath(FileName),
                                                          Candidate.Assets[Kind]));
          end;

    Candidate.Validate();
    Name := Candidate.Name;
    FontName := Candidate.FontName;
    Background := Candidate.Background;
    Panel := Candidate.Panel;
    TextColor := Candidate.TextColor;
    Muted := Candidate.Muted;
    Accent := Candidate.Accent;
    Live := Candidate.Live;
    Radius := Candidate.Radius;
    Spacing := Candidate.Spacing;

    for Kind := Low(TPwaAssetKind) to High(TPwaAssetKind) do
      Assets[Kind] := Candidate.Assets[Kind];

  finally
    Candidate.Free;
    Value.Free;
  end;
end;

end.
