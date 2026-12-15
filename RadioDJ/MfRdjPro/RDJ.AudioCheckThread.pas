// FactoryX
//
// Copyright: FactoryX. All rights reserved.
//
// Project: Media Foundation - MFPack - Samples
// Project location: https://sourceforge.net/projects/MFPack
//                   https://github.com/FactoryXCode/MfPack
// Module: RDJ.AudioCheckThread.pas
// Kind: Pascal Unit
// Release date: 24-01-2026
// Language: ENU
//
// Revision Version: 4.1.0
// Description: Checks playlist audio on a worker without UI callbacks.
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
unit RDJ.AudioCheckThread;

{$IFDEF FPC}
{$I MfPack.Fpc.inc}
{$ENDIF}

interface

uses
{$IFDEF FPC}
  SysUtils,
  Classes,
  SyncObjs,
{$ELSE}
  System.SysUtils,
  System.Classes,
  System.SyncObjs,
{$ENDIF}
  RDJ.PlaylistTypes,
  RDJ.AudioValidation;

type

  // The form owns only this reference-counted state, never the running thread.
  // No worker callback, queued method or database connection refers to the form.
  IRdjAudioCheckJob = interface
    ['{DC01448C-8E1C-4391-9B9C-FA065E30C274}']
    procedure Cancel();
    function IsCancelled(): Boolean;
    procedure PublishProgress(const ACompleted: Integer);

    procedure Finish(const AChecks: TRdjPlaylistAudioChecks;
                     const AError: string);

    procedure Poll(out ACompleted: Integer;
                   out ATotal: Integer;
                   out ADone: Boolean;
                   out AChecks: TRdjPlaylistAudioChecks;
                   out AError: string);
  end;

  function StartRdjPlaylistAudioCheck(APlaylist: TRDJPlaylist): IRdjAudioCheckJob;


implementation

type

  TRdjAudioCheckJob = class(TInterfacedObject, IRdjAudioCheckJob)
  private
    FLock: TCriticalSection;
    FCancelled: Boolean;
    FCompleted: Integer;
    FTotal: Integer;
    FDone: Boolean;
    FChecks: TRdjPlaylistAudioChecks;
    FError: string;

  public
    constructor Create(const ATotal: Integer);
    destructor Destroy(); override;

    procedure Cancel();
    function IsCancelled(): Boolean;
    procedure PublishProgress(const ACompleted: Integer);

    procedure Finish(const AChecks: TRdjPlaylistAudioChecks;
                     const AError: string);

    procedure Poll(out ACompleted: Integer;
                   out ATotal: Integer;
                   out ADone: Boolean;
                   out AChecks: TRdjPlaylistAudioChecks;
                   out AError: string);
  end;


  TRdjAudioCheckThread = class(TThread)
  private
    FJob: IRdjAudioCheckJob;
    FChecks: TRdjPlaylistAudioChecks;

  protected
    procedure Execute; override;

  public
    constructor Create(const AJob: IRdjAudioCheckJob;
                       const AChecks: TRdjPlaylistAudioChecks);
  end;


constructor TRdjAudioCheckJob.Create(const ATotal: Integer);
begin

  inherited Create;

  FLock := TCriticalSection.Create;
  FTotal := ATotal;
end;


destructor TRdjAudioCheckJob.Destroy;
begin

  FLock.Free;

  inherited Destroy;
end;


procedure TRdjAudioCheckJob.Cancel();
begin

  FLock.Acquire;

  try
    FCancelled := True;
  finally
    FLock.Release;
  end;
end;


function TRdjAudioCheckJob.IsCancelled(): Boolean;
begin

  FLock.Acquire;

  try
    Result := FCancelled;
  finally
    FLock.Release;
  end;
end;


procedure TRdjAudioCheckJob.PublishProgress(const ACompleted: Integer);
begin

  FLock.Acquire;

  try
    FCompleted := ACompleted;
  finally
    FLock.Release;
  end;
end;


procedure TRdjAudioCheckJob.Finish(const AChecks: TRdjPlaylistAudioChecks;
                                   const AError: string);
begin

  FLock.Acquire;

  try
    if not FCancelled then
      begin
        FChecks := AChecks;
        FError := AError;
      end;

    FDone := True;

  finally
    FLock.Release;
  end;
end;


procedure TRdjAudioCheckJob.Poll(out ACompleted: Integer;
                                 out ATotal: Integer;
                                 out ADone: Boolean;
                                 out AChecks: TRdjPlaylistAudioChecks;
                                 out AError: string);
begin

  FLock.Acquire;

  try
    ACompleted := FCompleted;
    ATotal := FTotal;
    ADone := FDone;
    AChecks := FChecks;
    AError := FError;

  finally
    FLock.Release;
  end;
end;


constructor TRdjAudioCheckThread.Create(const AJob: IRdjAudioCheckJob;
                                        const AChecks: TRdjPlaylistAudioChecks);
begin

  inherited Create(True);

  FreeOnTerminate := True;
  FJob := AJob;
  FChecks := AChecks;
end;


procedure TRdjAudioCheckThread.Execute();
var
  Validator: TRdjAudioValidator;
  Check: TRdjAudioCheck;
  I: Integer;
  ErrorText: string;

begin

  ErrorText := '';

  try
    if FJob.IsCancelled then
      begin
        FJob.Finish(nil,
                    '');
        Exit;
      end;

    // COM and Media Foundation belong to this worker's apartment.
    Validator := TRdjAudioValidator.Create;

    try
      for I := 0 to Length(FChecks) - 1 do
        begin
          if FJob.IsCancelled then
            Break;

          Check := Validator.Check(FChecks[I].FullPath);
          if FJob.IsCancelled then
            Break;

          FChecks[I].Status := Check.Status;
          FChecks[I].ErrorCode := Check.ErrorCode;
          FJob.PublishProgress(I + 1);
        end;

    finally
      Validator.Free;
    end;

  except
    on E: Exception do
      ErrorText := E.Message;
  end;
  FJob.Finish(FChecks, ErrorText);
end;


function StartRdjPlaylistAudioCheck(APlaylist: TRDJPlaylist): IRdjAudioCheckJob;
var
  Checks: TRdjPlaylistAudioChecks;
  Worker: TRdjAudioCheckThread;
  I: Integer;

begin

  SetLength(Checks,
            APlaylist.Count);

  for I := 0 to APlaylist.Count - 1 do
    begin
      Checks[I].TrackID := APlaylist[I].TrackID;
      Checks[I].FullPath := APlaylist[I].Track.FullPath;
    end;

  Result := TRdjAudioCheckJob.Create(Length(Checks));
  Worker := TRdjAudioCheckThread.Create(Result,
                                        Checks);
  Worker.Start;
end;

end.
