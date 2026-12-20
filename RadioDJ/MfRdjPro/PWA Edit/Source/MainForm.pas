// FactoryX
//
// Copyright: © FactoryX. All rights reserved.
//
// Project: FactoryX PWA Edit
// Project location: https://sourceforge.net/projects/MfPack
//                   https://github.com/FactoryXCode/MfPack
// Module: MainForm.pas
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
unit MainForm;

{$B-}

interface

uses
  {WinApi}
  WinApi.Windows,
  {System}
  System.SysUtils,
  System.Classes,
  {Vcl}
  Vcl.Forms,
  Vcl.Controls,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  Vcl.ComCtrls,
  Vcl.Grids,
  Vcl.Dialogs,
  Vcl.Samples.Spin,
  {Application}
  PwaEdit.Theme,
  PwaEdit.LivePreview,
  {Components}
  MfLWFileBrowser;

type
  TPwaEditForm = class(TForm)
    pnlToolbar: TPanel;
    btnOpenWebsite: TButton;
    btnLoadTheme: TButton;
    btnSaveTheme: TButton;
    btnDefaults: TButton;
    pnlSource: TPanel;
    lblSource: TLabel;
    edSource: TEdit;
    lblProfile: TLabel;
    pnlWorkspace: TPanel;
    Pages: TPageControl;
    tabStyle: TTabSheet;
    tabImages: TTabSheet;
    lblName: TLabel;
    edName: TEdit;
    lblFont: TLabel;
    cbFont: TComboBox;
    lblBackground: TLabel;
    cbBackground: TColorBox;
    lblPanel: TLabel;
    cbPanel: TColorBox;
    lblText: TLabel;
    cbText: TColorBox;
    lblMuted: TLabel;
    cbMuted: TColorBox;
    lblAccent: TLabel;
    cbAccent: TColorBox;
    lblLive: TLabel;
    cbLive: TColorBox;
    lblRadius: TLabel;
    seRadius: TSpinEdit;
    lblSpacing: TLabel;
    seSpacing: TSpinEdit;
    lblStyleHint: TLabel;
    grdImages: TStringGrid;
    pnlImageButtons: TPanel;
    btnChooseImage: TButton;
    btnKeepOriginal: TButton;
    lblImagesHint: TLabel;
    Splitter: TSplitter;
    grpPreview: TGroupBox;
    imgPreview: TImage;
    pnlImageInfo: TPanel;
    lblImageInfo: TLabel;
    pnlActions: TPanel;
    btnPreview: TButton;
    btnExport: TButton;
    lblExportHint: TLabel;
    Status: TStatusBar;
    WebsiteBrowser: TMfLWFileBrowser;
    ImageBrowser: TMfLWFileBrowser;
    ThemeBrowser: TMfLWFileBrowser;
    OutputBrowser: TMfLWFileBrowser;
    PreviewTimer: TTimer;
    SaveThemeDialog: TSaveDialog;

    btnUndo: TButton;
    btnRedo: TButton;
    btnHelp: TButton;
    tabTools: TTabSheet;
    grpPresets: TGroupBox;
    cbPreset: TComboBox;
    btnApplyPreset: TButton;
    lblPresetHint: TLabel;
    grpReadability: TGroupBox;
    mmoReadability: TMemo;
    grpPortable: TGroupBox;
    lblPortableHint: TLabel;
    btnPortable: TButton;

    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure OpenWebsiteClick(Sender: TObject);
    procedure LoadThemeClick(Sender: TObject);
    procedure SaveThemeClick(Sender: TObject);
    procedure DefaultsClick(Sender: TObject);
    procedure ThemeChange(Sender: TObject);
    procedure ChooseImageClick(Sender: TObject);
    procedure KeepOriginalClick(Sender: TObject);
    procedure ImageSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
    procedure ImageDoubleClick(Sender: TObject);
    procedure PreviewClick(Sender: TObject);
    procedure PreviewTimerTick(Sender: TObject);
    procedure ExportClick(Sender: TObject);
    procedure UndoClick(Sender: TObject);
    procedure RedoClick(Sender: TObject);
    procedure ApplyPresetClick(Sender: TObject);
    procedure PortableClick(Sender: TObject);
    procedure HelpClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);

  private
    FTheme: TPwaTheme;
    FHistory: TPwaThemeHistory;
    FSourceRoot: string;
    FThemeFile: string;
    FModified: Boolean;
    FUpdating: Boolean;
    FPreview: TPwaLivePreview;
    FPreviewOpenPending: Boolean;
    FPreviewLaunchAfter: Integer;

    procedure SchedulePreview(ForceReload: Boolean = False);
    function ChooseOutputFolder(const Title: string;
                                out Folder: string): Boolean;
    procedure OpenRoot(const Root: string);
    procedure ShowTheme();
    procedure ReadTheme();
    procedure RefreshImages();
    procedure ShowImage(Kind: TPwaAssetKind);
    procedure UpdateState();
    procedure CommitChange();
    procedure ReportError(const Text: string);
    function SaveThemeFile(): Boolean;
    function ConfirmDiscard(): Boolean;
    function CurrentAsset(): TPwaAssetKind;
    function GetPreviewAddress(): string;

  public
    procedure StartPreview(OpenBrowser: Boolean = True);

    property PreviewAddress: string read GetPreviewAddress;
  end;

var
  PwaEditForm: TPwaEditForm;


implementation

{$R *.dfm}

uses
  {WinApi}
  WinApi.ShellAPI,
  {System}
  System.IOUtils,
  System.UITypes,
  System.JSON,
  System.RegularExpressions,
  {Vcl}
  Vcl.Graphics,
  Vcl.Imaging.pngimage,
  Vcl.Imaging.jpeg,
  Vcl.Imaging.GIFImg,
  {Application}
  PwaEdit.Export;


function ColourHtml(Value: TColor): string;
var
  RGBValue: Longint;

begin

  RGBValue := ColorToRGB(Value);
  Result := Format('#%.2x%.2x%.2x',
                   [GetRValue(RGBValue), GetGValue(RGBValue), GetBValue(RGBValue)]);
end;


function HtmlColour(const Value: string): TColor;
begin

  Result := RGB(StrToInt('$' + Copy(Value, 2, 2)),
                StrToInt('$' + Copy(Value, 4, 2)),
                StrToInt('$' + Copy(Value, 6, 2)));
end;


procedure TPwaEditForm.FormCreate(Sender: TObject);
begin

  // Configure the extended API here so existing design packages can still stream the form.
  WebsiteBrowser.CustomFilter := 'Website entry (index.html)|index.html|All files (*.*)|*.*';
  WebsiteBrowser.SelectFolder := True;
  WebsiteBrowser.RequiredFile := 'index.html';
  WebsiteBrowser.FastNetworkBrowsing := True;
  ImageBrowser.CustomFilter := 'Images (*.png;*.jpg;*.jpeg;*.gif;*.bmp)|*.png;*.jpg;*.jpeg;*.gif;*.bmp';
  ImageBrowser.FastNetworkBrowsing := True;
  ThemeBrowser.CustomFilter := 'FactoryX themes (*.fxpwa.json)|*.fxpwa.json|JSON files (*.json)|*.json';
  ThemeBrowser.FastNetworkBrowsing := True;
  OutputBrowser.SelectFolder := True;
  OutputBrowser.AllowCreateFolder := True;
  OutputBrowser.FastNetworkBrowsing := True;
  OutputBrowser.CustomFilter := 'All files (*.*)|*.*';
  FTheme := TPwaTheme.Create;
  FHistory := TPwaThemeHistory.Create;
  FHistory.Reset(FTheme);
  grdImages.Cells[0, 0] := 'Image';
  grdImages.Cells[1, 0] := 'Current file / replacement';
  grdImages.ColWidths[0] := 174;
  grdImages.ColWidths[1] := 235;
  ShowTheme();

  if (ParamCount > 0) then
    try
      OpenRoot(ParamStr(1));
    except
      on E: Exception do
        ReportError(E.Message);
    end;
end;


procedure TPwaEditForm.FormDestroy(Sender: TObject);
begin

  PreviewTimer.Enabled := False;
  FreeAndNil(FPreview);
  FHistory.Free;
  FTheme.Free;
end;


procedure TPwaEditForm.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin

  CanClose := ConfirmDiscard();
end;


procedure TPwaEditForm.UpdateState();
begin

  Caption := 'FactoryX PWA Edit 1.3.0';

  if FModified then
    Caption := Caption + ' *';

  btnPreview.Enabled := FSourceRoot <> '';
  btnExport.Enabled := btnPreview.Enabled;
  btnChooseImage.Enabled := FSourceRoot <> '';
  btnKeepOriginal.Enabled := btnChooseImage.Enabled;
  btnUndo.Enabled := FHistory.CanUndo;
  btnRedo.Enabled := FHistory.CanRedo;
end;


procedure TPwaEditForm.ReportError(const Text: string);
begin

  Status.SimpleText := Text;
  MessageDlg(Text,
             mtError,
             [mbOK],
             0);
end;


procedure TPwaEditForm.ShowTheme();
begin

  FUpdating := True;

  try
    edName.Text := FTheme.Name;
    cbFont.ItemIndex := cbFont.Items.IndexOf(FTheme.FontName);

    if (cbFont.ItemIndex < 0) then
      cbFont.ItemIndex := 0;

    cbBackground.Selected := HtmlColour(FTheme.Background);
    cbPanel.Selected := HtmlColour(FTheme.Panel);
    cbText.Selected := HtmlColour(FTheme.TextColor);
    cbMuted.Selected := HtmlColour(FTheme.Muted);
    cbAccent.Selected := HtmlColour(FTheme.Accent);
    cbLive.Selected := HtmlColour(FTheme.Live);
    seRadius.Value := FTheme.Radius;
    seSpacing.Value := FTheme.Spacing;

  finally
    FUpdating := False;
  end;

  RefreshImages();
  mmoReadability.Lines.Text := FTheme.ReadabilityReport();
  UpdateState();
  SchedulePreview();
end;


procedure TPwaEditForm.ReadTheme();
begin

  FTheme.Name := Trim(edName.Text);
  FTheme.FontName := cbFont.Text;
  FTheme.Background := ColourHtml(cbBackground.Selected);
  FTheme.Panel := ColourHtml(cbPanel.Selected);
  FTheme.TextColor := ColourHtml(cbText.Selected);
  FTheme.Muted := ColourHtml(cbMuted.Selected);
  FTheme.Accent := ColourHtml(cbAccent.Selected);
  FTheme.Live := ColourHtml(cbLive.Selected);
  FTheme.Radius := seRadius.Value;
  FTheme.Spacing := seSpacing.Value;
end;


procedure TPwaEditForm.ThemeChange(Sender: TObject);
begin

  if FUpdating or not Assigned(FTheme) then
    Exit;

  ReadTheme();
  CommitChange();
end;


procedure TPwaEditForm.CommitChange();
begin

  FHistory.RecordChange(FTheme);
  FModified := FHistory.Modified(FTheme);
  mmoReadability.Lines.Text := FTheme.ReadabilityReport();
  UpdateState();
  SchedulePreview();
end;


procedure TPwaEditForm.UndoClick(Sender: TObject);
begin

  FHistory.Undo(FTheme);
  FModified := FHistory.Modified(FTheme);
  ShowTheme();
  Status.SimpleText := 'Undid the last theme change.';
end;


procedure TPwaEditForm.RedoClick(Sender: TObject);
begin

  FHistory.Redo(FTheme);
  FModified := FHistory.Modified(FTheme);
  ShowTheme();
  Status.SimpleText := 'Restored the next theme change.';
end;


procedure TPwaEditForm.ApplyPresetClick(Sender: TObject);
begin

  if cbPreset.ItemIndex < 0 then
    Exit;

  ReadTheme();
  FTheme.ApplyPreset(TPwaPreset(cbPreset.ItemIndex));
  CommitChange();
  ShowTheme();
  Status.SimpleText := cbPreset.Text + ' applied. Station name and selected images were kept.';
end;


function TPwaEditForm.ChooseOutputFolder(const Title: string; out Folder: string): Boolean;
begin

  Folder := '';
  OutputBrowser.Title := Title;
  if OutputBrowser.InitialDirectory = '' then
    OutputBrowser.InitialDirectory := ExtractFileDir(FSourceRoot);
  Result := OutputBrowser.Execute();

  if Result then
    Folder := OutputBrowser.SelectedDirectory;
end;


procedure TPwaEditForm.PortableClick(Sender: TObject);
var
  Folder: string;
  FileName: string;

begin

  if not ChooseOutputFolder('Save portable theme to a new empty folder',
                            Folder) then
    Exit;

  try
    ReadTheme();
    FileName := TPwaExporter.SavePortableTheme(Folder,
                                               FTheme,
                                               FSourceRoot);

    Status.SimpleText := 'Portable copy saved: ' + FileName + '. Copy the entire folder when sharing.';

  except
    on E: Exception do
      ReportError(E.Message);
  end;
end;


procedure TPwaEditForm.HelpClick(Sender: TObject);
var
  FileName: string;

  begin

  FileName := TPath.Combine(ExtractFilePath(Application.ExeName),
                                            'Docs\USER-MANUAL.md');

  if not FileExists(FileName) then
    FileName := TPath.GetFullPath(TPath.Combine(ExtractFilePath(Application.ExeName),
                                                '..\..\..\Docs\USER-MANUAL.md'));
  if not FileExists(FileName) then
    begin
      ReportError('The user manual was not found. Keep the Docs folder with the application.');
      Exit;
    end;

  if ShellExecute(Handle,
                  'open',
                  PChar(FileName),
                  nil,
                  nil,
                  SW_SHOWNORMAL) <= 32 then
    ReportError('Windows could not open the manual. Open Docs\USER-MANUAL.md with a Markdown viewer.');
end;


procedure TPwaEditForm.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin

  if Key = VK_F1 then
    begin
      HelpClick(Sender);
      Key := 0;
    end
  else
    if (ssCtrl in Shift) and not (ssAlt in Shift) then
      begin
        if (Key = Ord('Z')) and not (ssShift in Shift) and FHistory.CanUndo then
          begin
            UndoClick(Sender);
            Key := 0;
          end
        else
          if ((Key = Ord('Y')) or ((Key = Ord('Z')) and (ssShift in Shift))) and
              FHistory.CanRedo then
            begin
              RedoClick(Sender);
              Key := 0;
            end;
      end;
end;


function TPwaEditForm.CurrentAsset(): TPwaAssetKind;
begin

  if (grdImages.Row < 1) or (grdImages.Row > Ord(High(TPwaAssetKind)) + 1) then
    Result := paBanner
  else
    Result := TPwaAssetKind(grdImages.Row - 1);
end;


procedure TPwaEditForm.RefreshImages();
var
  Kind: TPwaAssetKind;
  Path: string;

  begin

  for Kind := Low(TPwaAssetKind) to High(TPwaAssetKind) do
    begin
      grdImages.Cells[0, Ord(Kind) + 1] := AssetCaption(Kind);
      Path := FTheme.Assets[Kind];

      if (Path = '') then
        begin
          if (FSourceRoot <> '') then
            Path := TPwaExporter.FindAsset(FSourceRoot,
                                           Kind);
          if (Path <> '') then
            Path := '(original) ' + Path
          else
            Path := '(no replacement)';
        end;

      grdImages.Cells[1, Ord(Kind) + 1] := Path;
    end;

  ShowImage(CurrentAsset());
end;


procedure TPwaEditForm.ShowImage(Kind: TPwaAssetKind);
var
  Path: string;

  begin

  imgPreview.Picture.Assign(nil);
  Path := FTheme.Assets[Kind];

  if (Path = '') and (FSourceRoot <> '') then
    Path := TPwaExporter.FindAsset(FSourceRoot, Kind);

  lblImageInfo.Caption := AssetCaption(Kind);

  if (Path = '') then
    Exit;
  try
    imgPreview.Picture.LoadFromFile(Path);
    lblImageInfo.Caption := Format('%s | %d x %d'#13#10'%s',
                                   [AssetCaption(Kind), imgPreview.Picture.Width, imgPreview.Picture.Height, Path]);

  except
    on E: Exception do
      lblImageInfo.Caption := 'Cannot preview image: ' + E.Message;
  end;
end;


procedure TPwaEditForm.OpenRoot(const Root: string);
var
  Profile: string;
  Html: string;
  Match: TMatch;
  Value: TJSONValue;
  Manifest: TJSONObject;


  procedure ReadColour(const VariableName: string;
                       var Colour: string);
  begin

    Match := TRegEx.Match(Html,
                          VariableName + '\s*:\s*(#[0-9a-fA-F]{6})\s*;');
    if Match.Success then
      Colour := Match.Groups[1].Value;
  end;

begin

  Profile := TPwaExporter.Recognize(Root);

  if not ConfirmDiscard() then
    Exit;

  FSourceRoot := ExcludeTrailingPathDelimiter(TPath.GetFullPath(Root));
  FThemeFile := '';
  FTheme.Defaults();

  if FileExists(TPath.Combine(FSourceRoot,
                              'theme\theme.json')) then
    FTheme.Load(TPath.Combine(FSourceRoot,
                              'theme\theme.json'))
  else
    begin
      Html := ReadUtf8File(TPath.Combine(FSourceRoot,
                                         'index.html'));
      ReadColour('--bg', FTheme.Background);
      ReadColour('--text', FTheme.TextColor);
      ReadColour('--muted', FTheme.Muted);
      ReadColour('--cyan', FTheme.Accent);
      ReadColour('--green', FTheme.Live);
      if FileExists(TPath.Combine(FSourceRoot,
                                  'manifest.json')) then
        begin
          Value := TJSONObject.ParseJSONValue(ReadUtf8File(TPath.Combine(FSourceRoot,
                                                           'manifest.json')));
          try
            if Value is TJSONObject then
              begin
                Manifest := TJSONObject(Value);
                if Assigned(Manifest.GetValue('name')) then
                  FTheme.Name := Manifest.GetValue('name').Value;
              end;
          finally
            Value.Free;
          end;
        end;
    end;

  edSource.Text := FSourceRoot;
  lblProfile.Caption := 'Template: ' + Profile;
  FHistory.Reset(FTheme);
  FModified := False;
  ShowTheme();
  Status.SimpleText := 'Website opened. Choose images or colours, preview, then export a themed copy.';
end;


procedure TPwaEditForm.OpenWebsiteClick(Sender: TObject);
begin

  WebsiteBrowser.InitialDirectory := FSourceRoot;

  if WebsiteBrowser.Execute() then
    try
      OpenRoot(WebsiteBrowser.SelectedDirectory);
    except
      on E: Exception do
        ReportError(E.Message);
    end;
end;


function TPwaEditForm.SaveThemeFile(): Boolean;
begin

  Result := False;
  SaveThemeDialog.FileName := FThemeFile;

  if not SaveThemeDialog.Execute then
    Exit;

  try
    ReadTheme();
    FTheme.Save(SaveThemeDialog.FileName);
    FThemeFile := SaveThemeDialog.FileName;
    FHistory.MarkSaved(FTheme);
    FModified := False;
    UpdateState();
    Status.SimpleText := 'Theme saved: ' + FThemeFile;
    Result := True;

  except
    on E: Exception do
      ReportError(E.Message);
  end;
end;


function TPwaEditForm.ConfirmDiscard(): Boolean;
var
  Choice: Integer;

  begin

  Result := True;

  if not FModified then
    Exit;

  Choice := MessageDlg('Save your theme changes first?', mtConfirmation, [mbYes, mbNo, mbCancel], 0);

  if (Choice = mrCancel) then
    Result := False
  else
    if (Choice = mrYes) then
      Result := SaveThemeFile();
end;


procedure TPwaEditForm.SaveThemeClick(Sender: TObject);
begin

  SaveThemeFile();
end;


procedure TPwaEditForm.LoadThemeClick(Sender: TObject);
begin

  if not ConfirmDiscard() or not ThemeBrowser.Execute() then
    Exit;

  try
    FTheme.Load(ThemeBrowser.FileURI);
    FThemeFile := ThemeBrowser.FileURI;
    FHistory.Reset(FTheme);
    FModified := False;
    ShowTheme();
    Status.SimpleText := 'Theme loaded: ' + FThemeFile;

  except
    on E: Exception do
      ReportError(E.Message);
  end;
end;


procedure TPwaEditForm.DefaultsClick(Sender: TObject);
begin

  ReadTheme();
  FTheme.Defaults();
  CommitChange();
  ShowTheme();
  Status.SimpleText := 'Default colours and original website images selected.';
end;


procedure TPwaEditForm.ImageSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
begin

  if Assigned(FTheme) and (ARow > 0) then
    ShowImage(TPwaAssetKind(ARow - 1));
end;


procedure TPwaEditForm.ImageDoubleClick(Sender: TObject);
begin

  if btnChooseImage.Enabled then
    ChooseImageClick(Sender);
end;


procedure TPwaEditForm.ChooseImageClick(Sender: TObject);
var
  Kind: TPwaAssetKind;
  Picture: TPicture;

  begin

  Kind := CurrentAsset();

  if (Kind <> paBackground) and (TPwaExporter.FindAsset(FSourceRoot, Kind) = '') then
    begin
      MessageDlg('This template has no image slot for ' + AssetCaption(Kind) + '.', mtInformation, [mbOK], 0);
      Exit;
    end;

  if (FTheme.Assets[Kind] <> '') then
    ImageBrowser.InitialDirectory := ExtractFilePath(FTheme.Assets[Kind])
  else
    if (ImageBrowser.InitialDirectory = '') then
      ImageBrowser.InitialDirectory := FSourceRoot;

  if not ImageBrowser.Execute() then
    Exit;

  Picture := TPicture.Create;

  try
    try
      Picture.LoadFromFile(ImageBrowser.FileURI);

      if (Picture.Width < 1) or (Picture.Height < 1) or (Picture.Width > 8192) or (Picture.Height > 8192) then
        raise EArgumentException.Create('Choose an image no larger than 8192 x 8192 pixels.');

      FTheme.Assets[Kind] := TPath.GetFullPath(ImageBrowser.FileURI);
      CommitChange();
      SchedulePreview(True);
      RefreshImages();
      UpdateState();

    except
      on E: Exception do
        ReportError(E.Message);
    end;

  finally
    Picture.Free;
  end;
end;


procedure TPwaEditForm.KeepOriginalClick(Sender: TObject);
begin

  FTheme.Assets[CurrentAsset()] := '';
  CommitChange();
  RefreshImages();
  UpdateState();
end;


procedure TPwaEditForm.SchedulePreview(ForceReload: Boolean);
begin

  if not Assigned(FPreview) or FUpdating then
    Exit;

  FPreview.Update(FSourceRoot,
                  FTheme,
                  ForceReload);

  PreviewTimer.Enabled := True;
end;


function TPwaEditForm.GetPreviewAddress(): string;
begin

  Result := '';

  if Assigned(FPreview) and (FPreview.Revision > 0) then
    Result := FPreview.Url;
end;


procedure TPwaEditForm.PreviewClick(Sender: TObject);
begin

  StartPreview(True);
end;


procedure TPwaEditForm.StartPreview(OpenBrowser: Boolean);
begin

  try
    ReadTheme();

    if not Assigned(FPreview) then
      FPreview := TPwaLivePreview.Create;

    FPreviewLaunchAfter := FPreview.Revision;
    FPreviewOpenPending := OpenBrowser;
    SchedulePreview(True);
    Status.SimpleText := 'Preparing automatic preview in the background...';

  except
    on E: Exception do
      Status.SimpleText := 'Preview unavailable: ' + E.Message;
  end;
end;


procedure TPwaEditForm.PreviewTimerTick(Sender: TObject);
begin

  if not Assigned(FPreview) then
    begin
      PreviewTimer.Enabled := False;
      Exit;
    end;

  if FPreviewOpenPending and (FPreview.Revision > FPreviewLaunchAfter) then
    begin
      FPreviewOpenPending := False;
      if ShellExecute(Handle,
                      'open',
                      PChar(FPreview.Url),
                      nil,
                      nil,
                      SW_SHOWNORMAL) <= 32 then
        Status.SimpleText := 'Could not open the preview browser. ' + FPreview.Url;
    end;

  if FPreview.Busy then
    Status.SimpleText := 'Updating full PWA preview in the background...'
  else
    if (FPreview.ErrorText <> '') then
      Status.SimpleText := 'Preview waiting: ' + FPreview.ErrorText
    else
      Status.SimpleText := 'Full PWA preview is up to date. Changes refresh the open browser automatically.';

  PreviewTimer.Enabled := FPreview.Busy or FPreviewOpenPending;
end;


procedure TPwaEditForm.ExportClick(Sender: TObject);
var
  Folder: string;
begin

  if not ChooseOutputFolder('Export themed PWA to an empty folder',
                            Folder) then
    Exit;

  Screen.Cursor := crHourGlass;

  try
    try
      ReadTheme();
      TPwaExporter.ExportCopy(FSourceRoot, Folder, FTheme);
      Status.SimpleText := 'Themed PWA exported to ' + Folder;
      MessageDlg('The themed PWA is ready in:' + sLineBreak + Folder + sLineBreak + sLineBreak +
                 'Review this copy before deploying it to your web server.',
                 mtInformation,
                 [mbOK],
                 0);

    except
      on E: Exception do
        ReportError(E.Message);
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

end.
