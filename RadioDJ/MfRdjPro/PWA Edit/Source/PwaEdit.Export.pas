// FactoryX
//
// Copyright: © FactoryX. All rights reserved.
//
// Project: FactoryX PWA Edit
// Project location: https://sourceforge.net/projects/MfPack
//                   https://github.com/FactoryXCode/MfPack
// Module: PwaEdit.Export.pas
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
unit PwaEdit.Export;

{$B-}

interface

uses
  {System}
  System.SysUtils,
  {Application}
  PwaEdit.Theme;

type
  TPwaExporter = class
  public
    class function FindAsset(const Root: string;
                             Kind: TPwaAssetKind): string; static;

    class function Recognize(const Root: string): string; static;

    class procedure ExportCopy(const SourceRoot: string;
                               const TargetRoot: string;
                               Theme: TPwaTheme;
                               AppearancePreview: Boolean = False); static;

    class function SavePortableTheme(const TargetRoot: string;
                                     Theme: TPwaTheme;
                                     const SourceRoot: string = ''): string; static;

    class function PreviewPage(const SourceRoot: string;
                               const TargetRoot: string;
                               Theme: TPwaTheme): string; static;
  end;

implementation

uses
  {WinApi}
  WinApi.Windows,
  {System}
  System.Classes,
  System.IOUtils,
  System.StrUtils,
  System.RegularExpressions,
  System.JSON,
  System.Math,
  System.Types,
  {Vcl}
  Vcl.Graphics,
  Vcl.Imaging.pngimage,
  Vcl.Imaging.jpeg,
  Vcl.Imaging.GIFImg,
  {Application}
  PwaEdit.Preview;

function HtmlText(const Text: string): string;
begin

  Result := StringReplace(Text, '&', '&amp;', [rfReplaceAll]);
  Result := StringReplace(Result, '<', '&lt;', [rfReplaceAll]);
  Result := StringReplace(Result, '>', '&gt;', [rfReplaceAll]);
  Result := StringReplace(Result, '"', '&quot;', [rfReplaceAll]);
end;


function Within(const Path: string;
                const Root: string): Boolean;
begin

  Result := StartsText(IncludeTrailingPathDelimiter(TPath.GetFullPath(Root)),
                       IncludeTrailingPathDelimiter(TPath.GetFullPath(Path)));
end;


function ReparsePoint(const Path: string): Boolean;
var
  Attributes: DWORD;

  begin

  Attributes := GetFileAttributes(PChar(Path));
  Result := (Attributes <> INVALID_FILE_ATTRIBUTES) and ((Attributes and FILE_ATTRIBUTE_REPARSE_POINT) <> 0);
end;


procedure CheckFolderLinks(const Folder: string);
var
  Path: string;
  Parent: string;

  begin

  Path := ExcludeTrailingPathDelimiter(TPath.GetFullPath(Folder));

  while (Path <> '') do
    begin
      if ReparsePoint(Path) then
        raise EArgumentException.Create('Choose a folder path without directory links or junctions.');

      Parent := ExcludeTrailingPathDelimiter(ExtractFileDir(Path));

      if SameText(Parent,
                  Path) then
        Break;

      Path := Parent;
    end;
end;


procedure RequireEmptyFolder(const Folder: string);
begin

  CheckFolderLinks(Folder);

  if DirectoryExists(Folder) and ((Length(TDirectory.GetFiles(Folder)) > 0) or
      (Length(TDirectory.GetDirectories(Folder)) > 0)) then
    raise EArgumentException.Create('Choose a new empty folder. Existing files are preserved.');
end;


class function TPwaExporter.SavePortableTheme(const TargetRoot: string;
                                              Theme: TPwaTheme;
                                              const SourceRoot: string): string;
var
  Target, Relative: string;
  Kind: TPwaAssetKind;
  Portable: TPwaTheme;
  Picture: TPicture;

  begin

  Theme.Validate();
  Target := ExcludeTrailingPathDelimiter(TPath.GetFullPath(TargetRoot));
  RequireEmptyFolder(Target);

  if (SourceRoot <> '') and (Within(Target, SourceRoot) or Within(SourceRoot, Target)) then
    raise EArgumentException.Create('Save the portable theme outside the source website.');

  // Validate all replacement images before creating the portable folder.
  Picture := TPicture.Create;

  try
    for Kind := Low(TPwaAssetKind) to High(TPwaAssetKind) do
      if (Theme.Assets[Kind] <> '') then
        begin
          if not MatchText(ExtractFileExt(Theme.Assets[Kind]),
                           ['.png', '.jpg', '.jpeg', '.gif', '.bmp']) then
            raise EArgumentException.Create('Portable themes support PNG, JPEG, GIF and BMP images.');

          Picture.LoadFromFile(Theme.Assets[Kind]);

          if (Picture.Width < 1) or (Picture.Height < 1) or (Picture.Width > 8192) or (Picture.Height > 8192) then
            raise EArgumentException.Create('Choose an image no larger than 8192 x 8192 pixels.');
        end;

  finally
    Picture.Free;
  end;

  Portable := TPwaTheme.Create;

  try
    Portable.Assign(Theme);
    ForceDirectories(Target);

    for Kind := Low(TPwaAssetKind) to High(TPwaAssetKind) do
      if (Theme.Assets[Kind] <> '') then
        begin
          Relative := 'images/' + AssetFileName(Kind) + LowerCase(ExtractFileExt(Theme.Assets[Kind]));

          ForceDirectories(TPath.Combine(Target,
                           'images'));

          TFile.Copy(Theme.Assets[Kind],
                     TPath.Combine(Target,
                                   Relative),
                     False);

          Portable.Assets[Kind] := Relative;
        end;

    Result := TPath.Combine(Target,
                            'theme.fxpwa.json');

    TFile.WriteAllText(Result,
                       Portable.ToJson(),
                       TEncoding.UTF8);

  finally
    Portable.Free;
  end;
end;


class function TPwaExporter.PreviewPage(const SourceRoot: string;
                                        const TargetRoot: string;
                                        Theme: TPwaTheme): string;
var
  Page: string;

  begin

  ExportCopy(SourceRoot,
             TargetRoot,
             Theme,
             True);

  Page := BuildPreviewShell(Theme.Name);

  Result := TPath.Combine(TargetRoot,
                          'appearance-preview.html');

  TFile.WriteAllText(Result,
                     Page,
                     TEncoding.UTF8);
end;


class function TPwaExporter.Recognize(const Root: string): string;
var
  Html: string;

  begin

  if not FileExists(TPath.Combine(Root,
                                  'index.html')) then
    raise EArgumentException.Create('Select the website folder containing index.html.');

  Html := ReadUtf8File(TPath.Combine(Root,
                                     'index.html'));

  if ContainsText(Html,
                  'data-factoryx-preview="runtime"') then
    raise EArgumentException.Create('This is a demo preview. Open the original website or an exported PWA copy to edit or publish.');

  if not ContainsText(Html, '--cyan:') or not ContainsText(Html,
                                                           'heroImage') then
    raise EArgumentException.Create('This website is not a supported FactoryX RDJ/RDJ Pro PWA.');

  if ContainsText(Html,
                  'rdj_stream.html') or ContainsText(Html,
                                                     'rdjStreamFrame') then
    Result := 'RDJ Pro PWA'
  else
    Result := 'RDJ audio PWA';
end;


class function TPwaExporter.FindAsset(const Root: string;
                                      Kind: TPwaAssetKind): string;
var
  Base: string;
  Folder: string;
  Extension: string;
  Name: string;

  begin

  Result := '';

  if (Kind = paBackground) then
    Exit;

  if Kind in [paIcon192, paIcon512] then
    begin
      if (Kind = paIcon192) then
        Name := 'icons\icon-192.png'
      else
        Name := 'icons\icon-512.png';

      if FileExists(TPath.Combine(Root,
                                  Name)) then
        Result := TPath.Combine(Root,
                                Name);
      Exit;
    end;

  case Kind of
    paBanner:  Base := 'hero';
    paArtwork: Base := 'cover_default';
  else
    Base := 'factoryx-logo';
  end;

  for Folder in TArray<string>.Create('artwork',
                                      '') do
    for Extension in TArray<string>.Create('.jpg', '.png', '.jpeg', '.gif', '.bmp') do
      begin
        Name := TPath.Combine(Root,
                              TPath.Combine(Folder,
                                            Base + Extension));
        if FileExists(Name) then
          Exit(Name);
      end;

  if (Kind = paLogo) then
    for Extension in TArray<string>.Create('.jpg', '.png') do
      if FileExists(TPath.Combine(Root, 'logo' + Extension)) then
        Exit(TPath.Combine(Root, 'logo' + Extension));
end;


procedure SaveImage(const Source: string;
                    const Target: string;
                    Size: Integer;
                    Background: TColor);
var
  Picture: TPicture;
  Bitmap: TBitmap;
  Png: TPngImage;
  Jpeg: TJPEGImage;
  Scale: Double;
  W: Integer;
  H: Integer;
  R: TRect;

  begin

  Picture := TPicture.Create;
  Bitmap := TBitmap.Create;

  try
    Picture.LoadFromFile(Source);

    if not Assigned(Picture.Graphic) or (Picture.Width < 1) or (Picture.Height < 1) or
           (Picture.Width > 8192) or (Picture.Height > 8192) then
      raise EArgumentException.Create('Choose an image no larger than 8192 x 8192 pixels.');

    Bitmap.PixelFormat := pf24bit;

    if (Size > 0) then
      Bitmap.SetSize(Size,
                     Size)
    else
      Bitmap.SetSize(Picture.Width,
                     Picture.Height);

    Bitmap.Canvas.Brush.Color := Background;
    Bitmap.Canvas.FillRect(Rect(0,
                                0,
                                Bitmap.Width,
                                Bitmap.Height));

    Scale := Min(Bitmap.Width / Picture.Width, Bitmap.Height / Picture.Height);

    W := Max(1, Round(Picture.Width * Scale));
    H := Max(1, Round(Picture.Height * Scale));
    R := Rect((Bitmap.Width - W) div 2,
              (Bitmap.Height - H) div 2,
              (Bitmap.Width + W) div 2,
              (Bitmap.Height + H) div 2);

    SetStretchBltMode(Bitmap.Canvas.Handle,
                      HALFTONE);

    Bitmap.Canvas.StretchDraw(R,
                              Picture.Graphic);

    ForceDirectories(ExtractFilePath(Target));

    if MatchText(ExtractFileExt(Target), ['.jpg', '.jpeg']) then
      begin
        Jpeg := TJPEGImage.Create;

        try
          Jpeg.Assign(Bitmap);
          Jpeg.CompressionQuality := 92;
          Jpeg.SaveToFile(Target);

        finally
          Jpeg.Free;
        end;
      end
    else
      if SameText(ExtractFileExt(Target),
                  '.bmp') then
        Bitmap.SaveToFile(Target)
      else
        if SameText(ExtractFileExt(Target),
                    '.gif') then
          begin

            // Retain actual GIF encoding for existing GIF template paths.
            with TGIFImage.Create do
              try
                Assign(Bitmap);
                SaveToFile(Target);

              finally
                Free;
              end;
          end
        else
          begin
            Png := TPngImage.Create;

            try
              Png.Assign(Bitmap);
              Png.SaveToFile(Target);

            finally
              Png.Free;
            end;
          end;

  finally
    Bitmap.Free;
    Picture.Free;
  end;
end;


function CssText(Theme: TPwaTheme;
                 const BackgroundUrl: string): string;
begin

  Result := '/* FactoryX PWA Edit: visual overrides */' + sLineBreak +
            ':root{--bg:' + Theme.Background + ';--panel:' + Theme.Panel +
            ';--panel-2:' + Theme.Panel + ';--text:' + Theme.TextColor +
            ';--muted:' + Theme.Muted + ';--cyan:' + Theme.Accent +
            ';--green:' + Theme.Live + ';--radius:' + IntToStr(Theme.Radius) + 'px;}' + sLineBreak +
            'html,body{background:' + Theme.Background + ';color:var(--text);font-family:"' + Theme.FontName + '",sans-serif;}' + sLineBreak +
            '.shell,.card,.broadcast-card,.player-section,.audio-card{border-radius:var(--radius);}' + sLineBreak +
            '.card,.broadcast-card,.player-section,.audio-card{background:var(--panel);}' + sLineBreak +
            '.card,.broadcast-card{padding:' + IntToStr(Theme.Spacing) + 'px;}' + sLineBreak;

  if (BackgroundUrl <> '') then
    Result := Result + 'html,body{background-image:url("' + BackgroundUrl +
              '");background-size:cover;background-position:center;background-attachment:fixed;}' + sLineBreak;
end;


procedure SetJsonText(Obj: TJSONObject; const Key, Value: string);
var
  Pair: TJSONPair;

  begin

  Pair := Obj.RemovePair(Key);
  Pair.Free;
  Obj.AddPair(Key, Value);
end;


class procedure TPwaExporter.ExportCopy(const SourceRoot: string;
                                        const TargetRoot: string;
                                        Theme: TPwaTheme;
                                        AppearancePreview: Boolean = False);
var
  Source: string;
  Target: string;
  Kind: TPwaAssetKind;
  Asset: string;
  Destination: string;
  Html: string;
  FileName: string;
  Revision: string;
  BackgroundUrl: string;
  RootPrefix: string;
  ShellAssets: string;
  Size: Integer;
  Value: TJSONValue;
  Manifest: TJSONObject;
  Images: TJSONObject;
  ExportedAssets: array[TPwaAssetKind] of string;
  Guid: TGUID;


  procedure CopyStatic(const Folder: string);
  var
    Item: string;
    Relative: string;
    Base: string;

  begin

    for Item in TDirectory.GetDirectories(Folder) do
      if not ReparsePoint(Item) and not MatchText(ExtractFileName(Item),
                                                  ['.git', 'node_modules', 'logs', 'recordings', 'data', 'theme']) then
        CopyStatic(Item);

    for Item in TDirectory.GetFiles(Folder) do
      begin
        if ReparsePoint(Item) then
          Continue;

        Base := LowerCase(ExtractFileName(Item));

        if EndsText('.fxpwa.json',
                    Base) or MatchText(Base,
                                      ['nowplaying.json', 'live.json', 'status.json', 'listeners.json']) then
          Continue;

        if not MatchText(ExtractFileExt(Item),
                                        ['.html', '.css', '.js', '.json', '.webmanifest',
                                         '.png', '.jpg', '.jpeg', '.gif', '.bmp', '.ico', '.svg', '.woff', '.woff2', '.ttf', '.txt']) then
          Continue;

        Relative := Item.Substring(Length(IncludeTrailingPathDelimiter(Source)));
        Destination := TPath.Combine(Target,
                                     Relative);

        ForceDirectories(ExtractFilePath(Destination));

        TFile.Copy(Item,
                   Destination,
                   False);
      end;
  end;

begin

  Theme.Validate();

  for Kind := Low(TPwaAssetKind) to High(TPwaAssetKind) do
    ExportedAssets[Kind] := '';

  Source := ExcludeTrailingPathDelimiter(TPath.GetFullPath(SourceRoot));
  Target := ExcludeTrailingPathDelimiter(TPath.GetFullPath(TargetRoot));
  CheckFolderLinks(Source);
  CheckFolderLinks(Target);
  Recognize(Source);

  if Within(Target, Source) or Within(Source, Target) then
    raise EArgumentException.Create('Export to a separate empty folder outside the source website.');

  if ReparsePoint(Target) then
    raise EArgumentException.Create('Choose a normal export folder, not a directory link.');

  if DirectoryExists(Target) and ((Length(TDirectory.GetFiles(Target)) > 0) or (Length(TDirectory.GetDirectories(Target)) > 0)) then
    raise EArgumentException.Create('The export folder must be empty.');

  ForceDirectories(Target);
  CopyStatic(Source);
  ForceDirectories(TPath.Combine(Target,
                                 'theme\assets'));
  CreateGUID(Guid);

  Revision := StringReplace(StringReplace(GUIDToString(Guid),
                                          '{',
                                          '',
                                          []),
                                          '}',
                                          '',
                                          []);
  BackgroundUrl := '';

  for Kind := Low(TPwaAssetKind) to High(TPwaAssetKind) do
    if (Theme.Assets[Kind] <> '') then
      begin
        Asset := FindAsset(Source,
                           Kind);

        if Kind = paBackground then
          begin
            Destination := TPath.Combine(Target,
                                         'theme\assets\background-' + Revision + '.png');
            BackgroundUrl := 'assets/background-' + Revision + '.png';
          end
        else
          if (Asset <> '') then
            Destination := TPath.Combine(Target,
                                         Asset.Substring(Length(IncludeTrailingPathDelimiter(Source))))
          else
            raise EArgumentException.Create('This template has no image slot for: ' + AssetCaption(Kind));

        Size := 0;

        if (Kind = paIcon192) then
          Size := 192;

        if (Kind = paIcon512) then
          Size := 512;

        ExportedAssets[Kind] := StringReplace(ExtractRelativePath(TPath.Combine(Target,
                                                                                'theme\'),
                                                                  Destination),
                                              '\',
                                              '/',
                                              [rfReplaceAll]);

        SaveImage(Theme.Assets[Kind],
                  Destination,
                  Size,
                  TColor(RGB(StrToInt('$' + Copy(Theme.Background,
                                                 2,
                                                 2)),
                             StrToInt('$' + Copy(Theme.Background,
                                                 4,
                                                 2)),
                             StrToInt('$' + Copy(Theme.Background,
                                                 6,
                                                 2)))));
      end;

  TFile.WriteAllText(TPath.Combine(Target,
                                   'theme\theme.css'),
                     CssText(Theme,
                             BackgroundUrl),
                     TEncoding.UTF8);

  // Only public relative image paths belong in the exported website.
  Value := TJSONObject.ParseJSONValue(Theme.ToJson());

  try
    Manifest := TJSONObject(Value);
    Images := TJSONObject(Manifest.GetValue('images'));

    for Kind := Low(TPwaAssetKind) to High(TPwaAssetKind) do
      SetJsonText(Images, AssetFileName(Kind), ExportedAssets[Kind]);

    TFile.WriteAllText(TPath.Combine(Target,
                       'theme\theme.json'),
                       Manifest.ToJSON(),
                       TEncoding.UTF8);

  finally
    Value.Free;
  end;

  for FileName in TDirectory.GetFiles(Target,
                                      '*.html',
                                      TSearchOption.soAllDirectories) do
    begin
      if not AppearancePreview and not SameText(FileName,
                                                TPath.Combine(Target,
                                                              'index.html')) and not
          SameText(ExtractFileName(FileName), 'rdj_stream.html') then
        Continue;

      Html := ReadUtf8File(FileName);

      // Remove only this editor's earlier adapter, then append a versioned stylesheet.
      Html := TRegEx.Replace(Html,
                             '<!-- FactoryX PWA Edit begin -->.*?<!-- FactoryX PWA Edit end -->',
                             '',
                             [roIgnoreCase, roSingleLine]);

      if not ContainsText(Html,
                          '</head>') then
        Continue;

      Html := TRegEx.Replace(Html,
                             '</head>', '<!-- FactoryX PWA Edit begin -->' + sLineBreak +
                             '<link rel="stylesheet" href="/theme/theme.css?v=' + Revision + '">' + sLineBreak +
                             '<!-- FactoryX PWA Edit end -->' + sLineBreak + '</head>',
                             [roIgnoreCase]);

      Html := TRegEx.Replace(Html,
                             '<meta\s+name="theme-color"\s+content="[^"]*"\s*/?>',
                             '<meta name="theme-color" content="' + Theme.Background + '">',
                             [roIgnoreCase]);

      if SameText(FileName,
                  TPath.Combine(Target,
                                'index.html')) then
        Html := TRegEx.Replace(Html,
                               '<title>.*?</title>', '<title>' + StringReplace(HtmlText(Theme.Name),
                                                                               '$',
                                                                               '$$',
                                                                               [rfReplaceAll]) + '</title>',
                               [roIgnoreCase, roSingleLine]);

      if AppearancePreview then
        begin
          RootPrefix := StringReplace(ExtractRelativePath(IncludeTrailingPathDelimiter(ExtractFilePath(FileName)),
                                      IncludeTrailingPathDelimiter(Target)),
                                      '\',
                                      '/',
                                      [rfReplaceAll]);

          if (RootPrefix = '') then
            RootPrefix := './';

          Html := BuildPreviewHtml(Html,
                                   RootPrefix,
                                   Theme.Name);
        end;

      TFile.WriteAllText(FileName, Html, TEncoding.UTF8);
    end;

  for FileName in TDirectory.GetFiles(Target,
                                      '*',
                                      TSearchOption.soAllDirectories) do
    if SameText(ExtractFilePath(FileName),
                IncludeTrailingPathDelimiter(Target)) and MatchText(ExtractFileName(FileName),
                                                                    ['manifest.json',
                                                                    'manifest.webmanifest']) then
      begin
        Value := TJSONObject.ParseJSONValue(ReadUtf8File(FileName));

        try
          if Value is TJSONObject then
            begin
              Manifest := TJSONObject(Value);
              SetJsonText(Manifest,
                          'theme_color',
                          Theme.Background);

              SetJsonText(Manifest,
                          'background_color',
                          Theme.Background);

              SetJsonText(Manifest,
                          'name',
                          Theme.Name);

              SetJsonText(Manifest,
                         'short_name',
                         Copy(Theme.Name,
                              1,
                              20));

              TFile.WriteAllText(FileName,
                                 Manifest.ToJSON(),
                                 TEncoding.UTF8);
            end;

        finally
          Value.Free;
        end;
      end;

  FileName := TPath.Combine(Target,
                            'sw.js');

  if FileExists(FileName) then
    begin
      Html := ReadUtf8File(FileName);

      Html := TRegEx.Replace(Html,
                             '(const|let|var)\s+(CACHE_NAME|CACHE)\s*=\s*["''][^"'']*["'']',
                             '$1 $2 = "factoryx-pwa-theme-' + Revision + '"',
                             [roIgnoreCase]);

      Html := TRegEx.Replace(Html,
                             '/\* FactoryX PWA Edit assets begin \*/.*?/\* FactoryX PWA Edit assets end \*/',
                             '',
                             [roSingleLine]);

      ShellAssets := '/* FactoryX PWA Edit assets begin */' + sLineBreak + '  "/theme/theme.css?v=' + Revision + '",' + sLineBreak;

      if BackgroundUrl <> '' then
        ShellAssets := ShellAssets + '  "/theme/' + BackgroundUrl + '",' + sLineBreak;

      ShellAssets := ShellAssets + '/* FactoryX PWA Edit assets end */';

      Html := TRegEx.Replace(Html,
                             '(const\s+APP_SHELL\s*=\s*\[)', '$1' + sLineBreak + ShellAssets);

      TFile.WriteAllText(FileName,
                         Html,
                         TEncoding.UTF8);
    end;
end;

end.
