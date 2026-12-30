// FactoryX
//
// Copyright: FactoryX. All rights reserved.
//
// Project: Media Foundation - MFPack - Samples
// Project location: https://sourceforge.net/projects/MFPack
//                   https://github.com/FactoryXCode/MfPack
// Module: frmTagEditor.pas
// Kind: Pascal Unit
// Release date: 24-01-2026
// Language: ENU
//
// Revision Version: 4.1.0
// Description: Preserving file metadata editor with background saving.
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
unit frmTagEditor;

interface

uses

  {WinApi}
  WinApi.Windows,
  WinApi.Messages,
  {System}
  System.SysUtils,
  System.Variants,
  System.Classes,
  {Vcl}
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.ExtCtrls,
  Vcl.StdCtrls,
  {Application}
  RDJ.PlaylistTypes,
  RDJ.TagMetadata,
  MPxpButton;


type

  TfrmTagEditor = class(TForm)
    pnlBottom: TPanel;
    tmSave: TTimer;
    lblStatus: TLabel;
    btnOk: TMPxpButton;
    btnCancel: TMPxpButton;
    lblPath: TLabel;
    edtPath: TEdit;
    lblArtist: TLabel;
    lblTitle: TLabel;
    lblAlbum: TLabel;
    lblAlbumArtist: TLabel;
    lblGenre: TLabel;
    lblComposer: TLabel;
    lblComment: TLabel;
    lblYear: TLabel;
    lblBPM: TLabel;
    lblTrackNo: TLabel;
    lblDiscNo: TLabel;
    lblKey: TLabel;
    lblGainDb: TLabel;
    edtArtist: TEdit;
    edtTitle: TEdit;
    edtAlbum: TEdit;
    edtAlbumArtist: TEdit;
    edtGenre: TEdit;
    edtComposer: TEdit;
    edtYear: TEdit;
    edtTrackNo: TEdit;
    edtDiscNo: TEdit;
    edtBPM: TEdit;
    edtKey: TEdit;
    edtGainDb: TEdit;
    memComment: TMemo;

    procedure SaveFinished(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnOkClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject;
                             var CanClose: Boolean);

  private

    FDocument: TRDJTagDocument;
    FLoadedValues: TRDJTagValues;
    FEditedFields: TRDJTagFields;
    FSaveThread: TThread;
    FClosing: Boolean;

    function EditForField(const AField: TRDJTagField): TEdit;
    function ReadGuiValues(): TRDJTagValues;
    procedure SetStatus(const AText: string);
    procedure SetSaving(const ASaving: Boolean);
    procedure LoadTrackToGui(const ATrack: TRDJTrack);
    procedure SaveGuiToTrack(var ATrack: TRDJTrack);

  public

    destructor Destroy(); override;
    class function Execute(var ATrack: TRDJTrack): Boolean;
  end;

//var
//  frmTagEditor: TfrmTagEditor;


implementation

uses
  {WinApi}
  WinApi.ComBaseApi,
  {ActiveX}
  WinApi.ActiveX.ObjBase;

{$R *.dfm}


type

  TTagSaveWorker = class(TThread)
  private

    FDocument: TRDJTagDocument;
    FValues: TRDJTagValues;

  protected

    procedure Execute(); override;

  public

    SaveSucceeded: Boolean;
    ErrorText: string;

    constructor Create(ADocument: TRDJTagDocument;
                       const AValues: TRDJTagValues);
  end;


constructor TTagSaveWorker.Create(ADocument: TRDJTagDocument;
                                  const AValues: TRDJTagValues);
begin

  inherited Create(True);

  FreeOnTerminate := False;
  FDocument := ADocument;
  FValues := AValues;
end;


procedure TTagSaveWorker.Execute();
var
  Initialized: HRESULT;

begin

  Initialized := CoInitializeEx(nil,
                                COINIT_APARTMENTTHREADED);

  try
    if FAILED(Initialized) then
      ErrorText := 'Windows could not initialize metadata saving on the background thread.'
    else
      SaveSucceeded := FDocument.Save(FValues, ErrorText);

  except
    on E: Exception do
      ErrorText := string(E.Message);
  end;

  if SUCCEEDED(Initialized) then
    CoUninitialize();
end;


destructor TfrmTagEditor.Destroy();
begin

  FClosing := True;

  if Assigned(tmSave) then
    tmSave.Enabled := False;

  if Assigned(FSaveThread) then
    begin
      FSaveThread.WaitFor();
      FreeAndNil(FSaveThread);
    end;

  FreeAndNil(FDocument);

  inherited Destroy();
end;


procedure TfrmTagEditor.SetStatus(const AText: string);
begin

  lblStatus.Caption := AText;
  lblStatus.Hint := AText;
end;


function TfrmTagEditor.EditForField(const AField: TRDJTagField): TEdit;
begin

  Result := nil;

  case AField of
    tfTitle:       Result := edtTitle;
    tfArtist:      Result := edtArtist;
    tfAlbum:       Result := edtAlbum;
    tfAlbumArtist: Result := edtAlbumArtist;
    tfGenre:       Result := edtGenre;
    tfComposer:    Result := edtComposer;
    tfYear:        Result := edtYear;
    tfTrack:       Result := edtTrackNo;
    tfDisc:        Result := edtDiscNo;
    tfBPM:         Result := edtBPM;
    tfKey:         Result := edtKey;
    tfGain:        Result := edtGainDb;
  end;
end;


function TfrmTagEditor.ReadGuiValues(): TRDJTagValues;
var
  F: TRDJTagField;

begin

  for F := Low(F) to High(F) do
    if (F = tfComment) then
      Result[F] := Trim(memComment.Text)
    else
      Result[F] := Trim(EditForField(F).Text);
end;


procedure TfrmTagEditor.SetSaving(const ASaving: Boolean);
var
  F: TRDJTagField;
  Writable: TRDJTagFields;

begin

  Writable := [];

  if Assigned(FDocument) then
    Writable := FDocument.WritableFields;

  for F := Low(F) to High(F) do
    if (F = tfComment) then
      begin
        memComment.Enabled := not ASaving;
        memComment.ReadOnly := not (F in Writable);
      end
    else
      begin
        EditForField(F).Enabled := not ASaving;
        EditForField(F).ReadOnly := not (F in Writable);
      end;

  edtPath.ReadOnly := True;
  btnOk.Enabled := Assigned(FDocument) and not ASaving;
  btnCancel.Enabled := not ASaving;
end;


procedure TfrmTagEditor.btnOkClick(Sender: TObject);
var
  F: TRDJTagField;
  Values: TRDJTagValues;
  Edited: TRDJTagValues;

begin

  if not Assigned(FDocument) or Assigned(FSaveThread) then
    Exit;

  Values := FDocument.Values;
  Edited := ReadGuiValues();
  FEditedFields := [];

  // Compare with what the controls actually displayed. Memo line endings,
  // whitespace and numeric presentation must not rewrite untouched tags.
  for F := Low(F) to High(F) do
    if (Edited[F] <> FLoadedValues[F]) then
      begin
        Values[F] := Edited[F];
        Include(FEditedFields, F);
      end;

  try
    FSaveThread := TTagSaveWorker.Create(FDocument, Values);
    SetSaving(True);
    SetStatus('Saving and verifying metadata. Please wait; playback continues.');
    tmSave.Enabled := True;
    FSaveThread.Start();

  except
    on E: Exception do
      begin
        tmSave.Enabled := False;
        FreeAndNil(FSaveThread);
        SetSaving(False);
        SetStatus('Could not start metadata saving: ' + string(E.Message));
      end;
  end;
end;


procedure TfrmTagEditor.SaveFinished(Sender: TObject);
var
  Worker: TTagSaveWorker;

begin

  if FClosing or not Assigned(FSaveThread) or not FSaveThread.Finished then
    Exit;

  tmSave.Enabled := False;
  Worker := TTagSaveWorker(FSaveThread);
  FSaveThread := nil;

  try
    if Worker.SaveSucceeded then
      begin
        SetStatus('Tags saved and verified.');
        ModalResult := mrOk;
      end
    else
      SetStatus(Worker.ErrorText);

  finally
    Worker.Free();
    SetSaving(False);
  end;
end;


class function TfrmTagEditor.Execute(var ATrack: TRDJTrack): Boolean;
var
  Frm: TfrmTagEditor;

begin

  Frm := TfrmTagEditor.Create(nil);

  try
    Frm.LoadTrackToGui(ATrack);
    Result := Frm.ShowModal() = mrOk;

    if Result then
      Frm.SaveGuiToTrack(ATrack);

  finally
    Frm.Free();
  end;
end;


procedure TfrmTagEditor.FormShow(Sender: TObject);
begin

  if Assigned(FDocument) and (tfTitle in FDocument.WritableFields) then
    ActiveControl := edtTitle
  else
    ActiveControl := btnCancel;
end;


procedure TfrmTagEditor.FormCloseQuery(Sender: TObject;
                                       var CanClose: Boolean);
begin

  CanClose := not Assigned(FSaveThread);

  if not CanClose then
    SetStatus('Saving and verifying metadata. Wait for saving to finish before closing.');
end;


procedure TfrmTagEditor.LoadTrackToGui(const ATrack: TRDJTrack);
var
  ErrorText: string;
  Values: TRDJTagValues;
  F: TRDJTagField;

begin

  edtPath.Text := ATrack.FullPath;
  FreeAndNil(FDocument);

  if RDJOpenTagDocument(ATrack.FullPath, FDocument, ErrorText) then
    begin
      Values := FDocument.Values;

      for F := Low(F) to High(F) do
        if (F = tfComment) then
          memComment.Text := Values[F]
        else
          EditForField(F).Text := Values[F];

      FLoadedValues := ReadGuiValues();
      SetStatus(FDocument.StatusText);
    end
  else
    SetStatus('Cannot read file tags: ' + ErrorText);

  SetSaving(False);
end;


procedure TfrmTagEditor.btnCancelClick(Sender: TObject);
begin

  if not Assigned(FSaveThread) then
    ModalResult := mrCancel;
end;


procedure TfrmTagEditor.SaveGuiToTrack(var ATrack: TRDJTrack);
begin

  // Called only after the save worker completed successfully.
  if Assigned(FDocument) then
    FDocument.ApplyToTrack(ATrack,
                           FEditedFields);
end;

end.
