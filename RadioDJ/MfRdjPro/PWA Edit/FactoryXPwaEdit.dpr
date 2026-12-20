// FactoryX
//
// Project: FactoryX PWA Edit
// Module: FactoryXPwaEdit.dpr
// Kind: Delphi XE7 VCL application
// Release date: 04-11-2026
// Language: ENU
// Version: 1.3.0
// Description: Visual theme editing for the FactoryX radio PWAs.
//
// Copyright (c) FactoryX. All rights reserved.
//==============================================================================

program FactoryXPwaEdit;

uses
  Vcl.Forms,
  MainForm in 'Source\MainForm.pas' {PwaEditForm},
  PwaEdit.Theme in 'Source\PwaEdit.Theme.pas',
  PwaEdit.Export in 'Source\PwaEdit.Export.pas',
  PwaEdit.Preview in 'Source\PwaEdit.Preview.pas',
  PwaEdit.LivePreview in 'Source\PwaEdit.LivePreview.pas';

{$R 'Resources\FactoryXPwaEdit.res'}

begin

  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'FactoryX PWA Edit';
  Application.CreateForm(TPwaEditForm, PwaEditForm);
  Application.Run;
  Application.MainForm.Free;
  PwaEditForm := nil;
  WaitForPwaPreviewShutdown();
end.
