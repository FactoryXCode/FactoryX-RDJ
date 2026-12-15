// FactoryX
//
// Copyright: FactoryX. All rights reserved.
//
// Project: Media Foundation - MFPack - Samples
// Project location: https://sourceforge.net/projects/MFPack
//                   https://github.com/FactoryXCode/MfPack
// Module: RDJ.AudioValidation.pas
// Kind: Pascal Unit
// Release date: 24-01-2026
// Language: ENU
//
// Revision Version: 4.1.0
// Description: Checks that imported media can produce decodable audio.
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
unit RDJ.AudioValidation;

{$IFDEF FPC}
{$I MfPack.Fpc.inc}
{$ENDIF}

interface

uses
{$IFDEF FPC}
  Windows,
  SysUtils,
  Generics.Collections,
{$ELSE}
  Winapi.Windows,
  System.SysUtils,
  System.Generics.Collections,
{$ENDIF}
  RDJ.PlaylistTypes;

type
  TRdjAudioCheck = record
    Status: TRdjAudioStatus;
    ErrorCode: LongInt;
  end;

  TRdjPlaylistAudioCheck = record
    TrackID: Integer;
    FullPath: string;
    Status: TRdjAudioStatus;
    ErrorCode: LongInt;
  end;
  TRdjPlaylistAudioChecks = array of TRdjPlaylistAudioCheck;

  TRdjAudioValidator = class

  private
    FComInitialized: Boolean;
    FMfInitialized: Boolean;
    FCache: TDictionary<string, TRdjAudioCheck>;
    function Probe(const AFileName: string): TRdjAudioCheck;

  public
    constructor Create();
    destructor Destroy(); override;

    function Check(const AFileName: string): TRdjAudioCheck;
  end;

implementation

uses
  WinApi.WinError,
  WinApi.ActiveX.ObjBase,
  WinApi.ComBaseApi,
  WinApi.MediaFoundationApi.MfApi,
  WinApi.MediaFoundationApi.MfObjects,
  WinApi.MediaFoundationApi.MfReadWrite,
  WinApi.MediaFoundationApi.MfError;

constructor TRdjAudioValidator.Create();
var
  HR: HRESULT;

begin

  inherited Create;

  FCache := TDictionary<string, TRdjAudioCheck>.Create;
  HR := CoInitializeEx(nil,
                       COINIT_MULTITHREADED);
  FComInitialized := HR >= 0;

  // An existing STA apartment is also valid; only undo our own successful init.
  if (HR < 0) and (HR <> HRESULT($80010106)) then
    raise Exception.CreateFmt('Could not initialize audio checking (0x%.8x).', [Cardinal(HR)]);

  HR := MFStartup(MF_VERSION,
                  MFSTARTUP_FULL);

  if (HR < 0) then
    raise Exception.CreateFmt('Could not start Media Foundation for audio checking (0x%.8x).',
                              [Cardinal(HR)]);
  FMfInitialized := True;
end;


destructor TRdjAudioValidator.Destroy;
begin

  FCache.Free;

  if FMfInitialized then
    MFShutdown;

  if FComInitialized then
    CoUninitialize;

  inherited Destroy;
end;


function TRdjAudioValidator.Check(const AFileName: string): TRdjAudioCheck;
var
  Key: string;

begin

  Key := LowerCase(ExpandFileName(AFileName));

  if not FCache.TryGetValue(Key,
                            Result) then
    begin
      Result := Probe(AFileName);
      FCache.Add(Key,
                 Result);
    end;
end;


function TRdjAudioValidator.Probe(const AFileName: string): TRdjAudioCheck;
var
  Reader: IMFSourceReader;
  Attributes: IMFAttributes;
  NativeType, OutputType: IMFMediaType;
  Sample: IMFSample;
  Buffer: IMFMediaBuffer;
  Flags: DWORD;
  Length: DWORD;
  Attempt: Integer;
  ProbeHR: HRESULT;

  // Helper
  function Accept(HR: HRESULT): Boolean;
  begin
    Result := HR >= 0;

    if not Result then
      ProbeHR := HR;
  end;

begin
  Result := Default(TRdjAudioCheck);
  Result.Status := rasUnsupported;
  ProbeHR := E_FAIL;

  try
    if not FileExists(AFileName) then
      begin
        Result.Status := rasMissing;
        ProbeHR := HRESULT_FROM_WIN32(ERROR_FILE_NOT_FOUND);
        Exit;
      end;

    if not Accept(MFCreateAttributes(Attributes,
                                     2)) then
      Exit;

    if not Accept(Attributes.SetUINT32(MF_LOW_LATENCY,
                                       1)) then
      Exit;

    if not Accept(Attributes.SetUINT32(MF_READWRITE_DISABLE_CONVERTERS,
                                       0)) then
      Exit;

    if not Accept(MFCreateSourceReaderFromURL(PWideChar(AFileName),
                                              Attributes,
                                              Reader)) then
      Exit;

    ProbeHR := Reader.GetNativeMediaType(MF_SOURCE_READER_FIRST_AUDIO_STREAM,
                                         0,
                                         @NativeType);

    if (ProbeHR < 0) then
      begin
        if ProbeHR = HRESULT(MF_E_INVALIDSTREAMNUMBER) then
          Result.Status := rasNoAudio;
        Exit;

      end;

    if not Accept(Reader.SetStreamSelection(MF_SOURCE_READER_ALL_STREAMS,
                                            False)) then
      Exit;

    if not Accept(Reader.SetStreamSelection(MF_SOURCE_READER_FIRST_AUDIO_STREAM,
                                            True)) then
      Exit;

    if not Accept(MFCreateMediaType(OutputType)) then
      Exit;

    if not Accept(OutputType.SetGUID(MF_MT_MAJOR_TYPE,
                                     MFMediaType_Audio)) then
      Exit;

    if not Accept(OutputType.SetGUID(MF_MT_SUBTYPE,
                                     MFAudioFormat_Float)) then
      Exit;

    if not Accept(OutputType.SetUINT32(MF_MT_AUDIO_BITS_PER_SAMPLE,
                                       32)) then
      Exit;

    if not Accept(OutputType.SetUINT32(MF_MT_AUDIO_SAMPLES_PER_SECOND,
                                       48000)) then
      Exit;

    if not Accept(OutputType.SetUINT32(MF_MT_AUDIO_NUM_CHANNELS,
                                       2)) then
      Exit;

    if not Accept(OutputType.SetUINT32(MF_MT_AUDIO_BLOCK_ALIGNMENT,
                                       8)) then
      Exit;

    if not Accept(OutputType.SetUINT32(MF_MT_AUDIO_AVG_BYTES_PER_SECOND,
                                       384000)) then
      Exit;

    if not Accept(OutputType.SetUINT32(MF_MT_ALL_SAMPLES_INDEPENDENT,
                                       1)) then
      Exit;

    if not Accept(Reader.SetCurrentMediaType(MF_SOURCE_READER_FIRST_AUDIO_STREAM,
                                             nil,
                                             OutputType)) then
      Exit;

    // Verify that the decoder produces actual audio, not just a media-type match.
    // Skip a bounded number of stream-tick/type-change notifications.
    for Attempt := 1 to 16 do
      begin
        Sample := nil;
        Flags := 0;

        if not Accept(Reader.ReadSample(MF_SOURCE_READER_FIRST_AUDIO_STREAM,
                                        0,
                                        nil,
                                        @Flags,
                                        nil,
                                        @Sample)) then
          Exit;

        if Assigned(Sample) then
          begin
            if not Accept(Sample.ConvertToContiguousBuffer(@Buffer)) then
              Exit;

            if not Accept(Buffer.GetCurrentLength(Length)) then
              Exit;

            if (Length > 0) then
              begin
                Result.Status := rasReady;
                ProbeHR := S_OK;
                Exit;
              end;
          end;

      if ((Flags and MF_SOURCE_READERF_ENDOFSTREAM) <> 0) then
        Break;
    end;

    ProbeHR := E_FAIL;

  finally
    Result.ErrorCode := ProbeHR;
  end;
end;

end.
