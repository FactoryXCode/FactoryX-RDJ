// FactoryX
//
// Copyright: FactoryX. All rights reserved.
//
// Project: Media Foundation - MFPack - Samples
// Project location: https://sourceforge.net/projects/MFPack
//                   https://github.com/FactoryXCode/MfPack
// Module: RDJ.BroadcastUiTiming.pas
// Kind: Pascal Unit
// Release date: 15-12-2026
// Language: ENU
//
// Revision Version: 4.1.0
// Description: Keep broadcast UI timings in memory; write them only after broadcasting stops.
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
unit RDJ.BroadcastUiTiming;

interface

uses
  {System}
  System.Classes;

type

  TRdjBroadcastUiTiming = class
  private
    FLines: TStringList;
    FFileName: string;
    FLastTimerTick: UInt64;
    FLastError: string;

    procedure Add(const AStage: string;
                  const AElapsedMs: UInt64);
  public

    constructor Create(const AFileName: string);
    destructor Destroy(); override;

    procedure TimerEntered(const AActive: Boolean);

    procedure Finished(const AStage: string;
                         const AStartedTick: UInt64);

    procedure Flush();

    property FileName: string read FFileName;
    property LastError: string read FLastError;
  end;

  function BroadcastUiTimingFileName(): string;

  function GetTickCount64(): UInt64; stdcall;


implementation

uses
  {WinApi}
  WinApi.Windows,
  {System}
  System.SysUtils,
  System.IOUtils;


function BroadcastUiTimingFileName(): string;
var
  AppDir: string;
  SearchDir: string;
  ParentDir: string;

begin

  AppDir := ExcludeTrailingPathDelimiter(ExtractFilePath(ParamStr(0)));
  SearchDir := AppDir;

  // Development builds belong to the application root, above Win32/Win64.
  // Installed copies keep their log beside the executable.
  while (SearchDir <> '') do
    begin
      if FileExists(TPath.Combine(SearchDir,
                                  'MfRdjJ.dproj')) then
        begin
          AppDir := SearchDir;
          Break;
        end;

      ParentDir := ExtractFileDir(SearchDir);

      if SameText(ParentDir,
                  SearchDir) then
        Break;

      SearchDir := ParentDir;
    end;

  Result := TPath.Combine(AppDir,
                          'BroadcastUiTiming-' + IntToStr(GetCurrentProcessId()) + '.log');
end;


constructor TRdjBroadcastUiTiming.Create(const AFileName: string);
begin

  inherited Create();

  FFileName := AFileName;
  FLines := TStringList.Create();

  FLines.Add(FormatDateTime('yyyy-mm-dd hh:nn:ss.zzz',
                            Now()) +
               Format(' | trace started PID=%d pointerBits=%d; slowStageMs=20 timerGapMs=50',
                        [GetCurrentProcessId(), SizeOf(Pointer) * 8]));
end;


destructor TRdjBroadcastUiTiming.Destroy();
begin

  Flush();
  FLines.Free();

  inherited;
end;


procedure TRdjBroadcastUiTiming.Add(const AStage: string;
                                    const AElapsedMs: UInt64);
begin

  // All callers are on the form's UI thread. No disk I/O or locks here.
  if (FLines.Count >= 512) then
    FLines.Delete(0);

  FLines.Add(FormatDateTime('yyyy-mm-dd hh:nn:ss.zzz', Now()) +
               Format(' | thread=%d stage=%s elapsedMs=%d',
                        [GetCurrentThreadId(), AStage, AElapsedMs]));
end;


procedure TRdjBroadcastUiTiming.TimerEntered(const AActive: Boolean);
var
  Tick: UInt64;

begin

  if not AActive then
    begin
      FLastTimerTick := 0;
      Exit;
    end;

  Tick := GetTickCount64();

  if (FLastTimerTick <> 0) and (Tick - FLastTimerTick >= 50) then
    Add('broadcast.timer-gap',
        Tick - FLastTimerTick);

  FLastTimerTick := Tick;
end;


procedure TRdjBroadcastUiTiming.Finished(const AStage: string;
                                         const AStartedTick: UInt64);
var
  Elapsed: UInt64;

begin

  Elapsed := GetTickCount64() - AStartedTick;

  if (Elapsed >= 20) then
    Add(AStage,
          Elapsed);
end;


procedure TRdjBroadcastUiTiming.Flush();
var
  Stream: TFileStream;
  Bytes: TBytes;

begin

  if (FLines.Count = 0) then
    Exit;

  try
    ForceDirectories(ExtractFilePath(FFileName));

    if FileExists(FFileName) then
      Stream := TFileStream.Create(FFileName,
                                   fmOpenReadWrite or fmShareDenyWrite)
    else
      Stream := TFileStream.Create(FFileName,
                                   fmCreate or fmShareDenyWrite);
    try
      Stream.Position := Stream.Size;
      Bytes := TEncoding.UTF8.GetBytes(FLines.Text);
      Stream.WriteBuffer(Bytes[0],
                         Length(Bytes));
      FLines.Clear();
      FLastError := '';

    finally
      Stream.Free();
    end;

  except
    on E: Exception do
      FLastError := E.ClassName + ': ' + E.Message;
  end;
end;

//--------------------- External definitions -----------------------------------

const
  kernel32Lib = 'kernel32.dll';

{$WARN SYMBOL_PLATFORM OFF}

  function GetTickCount64; external kernel32Lib name 'GetTickCount64' {$IF COMPILERVERSION > 20.0} delayed {$ENDIF};

{$WARN SYMBOL_PLATFORM ON}
end.
