// FactoryX
//
// Copyright: © FactoryX. All rights reserved.
//
// Project: FactoryX PWA Edit
// Project location: https://sourceforge.net/projects/MfPack
//                   https://github.com/FactoryXCode/MfPack
// Module: PwaEdit.LivePreview.pas
// Kind: Pascal / Delphi unit
// Release date: 12-11-2026
// Language: ENU
//
// Revision Version: 1.3.0
// Description: Background, debounced preview publishing and loopback HTTP service.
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
unit PwaEdit.LivePreview;

{$B-}

interface

uses
  {WinApi}
  WinApi.Windows,
  {System}
  System.SysUtils,
  {Application}
  PwaEdit.Theme;

type

  TPwaSocket = NativeUInt;

  TPwaSocketAddress = record
    Family: Word;
    Port: Word;
    Address: Cardinal;
    Padding: array[0..7] of Byte;
  end;

  TPwaLivePreview = class

  private

    FShared: IInterface;
    FWorkerHandle: NativeUInt;

    function GetUrl(): string;
    function GetBusy(): Boolean;
    function GetRevision(): Integer;
    function GetError(): string;

  public

    constructor Create();
    destructor Destroy(); override;

    procedure Update(const SourceRoot: string;
                     Theme: TPwaTheme;
                     ForceReload: Boolean = False);

    property Url: string read GetUrl;
    property Busy: Boolean read GetBusy;
    property Revision: Integer read GetRevision;
    property ErrorText: string read GetError;
  end;

  procedure WaitForPwaPreviewShutdown();

  function WsaStart(Version: Word;
                    Data: Pointer): Integer; stdcall;

  function WsaStop(): Integer; stdcall;

  function SocketOpen(Family: Integer;
                      Kind: Integer;
                      Protocol: Integer): TPwaSocket; stdcall;

  function SocketBind(Socket: TPwaSocket;
                      const Address: TPwaSocketAddress;
                      Size: Integer): Integer; stdcall;

  function SocketListen(Socket: TPwaSocket;
                        Backlog: Integer): Integer; stdcall;

  function SocketName(Socket: TPwaSocket;
                      var Address: TPwaSocketAddress;
                      var Size: Integer): Integer; stdcall;

  function SocketAccept(Socket: TPwaSocket;
                        Address: Pointer;
                        Size: Pointer): TPwaSocket; stdcall;

  function SocketClose(Socket: TPwaSocket): Integer; stdcall;

  function SocketShutdown(Socket: TPwaSocket;
                          How: Integer): Integer; stdcall;

  function SocketRead(Socket: TPwaSocket;
                      var Buffer;
                      Size: Integer;
                      Flags: Integer): Integer; stdcall;

  function SocketWrite(Socket: TPwaSocket;
                          const Buffer;
                          Size: Integer;
                          Flags: Integer): Integer; stdcall;

  function SocketOption(Socket: TPwaSocket;
                        Level: Integer;
                        Option: Integer;
                        Value: Pointer;
                        Size: Integer): Integer; stdcall;

  function CancelThreadIo(Thread: THandle): BOOL; stdcall;


implementation

uses
  {System}
  System.Classes,
  System.SyncObjs,
  System.IOUtils,
  System.StrUtils,
  System.AnsiStrings,
  {Application}
  PwaEdit.Export;

const

  CInvalidSocket = TPwaSocket(-1);

type

  TPwaPreviewShared = class;

  IPwaPreviewShared = interface
    ['{703EDEBC-3DCB-490A-8A40-D7A786672F59}']
    function Data(): TPwaPreviewShared;
  end;

  TPwaPreviewShared = class(TInterfacedObject, IPwaPreviewShared)

  public

    Lock: TCriticalSection;
    Wake: TEvent;
    Root: string;
    Source: string;
    Fingerprint: string;
    Pending: TPwaTheme;
    Requested: Integer;
    PublishedRevision: Integer;
    ReloadSerial: Integer;
    Port: Word;
    Listener: TPwaSocket;
    LastError: string;
    Station: string;
    Working: Boolean;
    Closed: Boolean;
    Networking: Boolean;

    constructor Create();
    destructor Destroy(); override;
    function Data(): TPwaPreviewShared;
    procedure Stop();
    function JsonState(): string;
  end;

  TPwaPreviewWorker = class(TThread)
  private
    FShared: IInterface;
  protected
    procedure Execute(); override;
  public
    constructor Create(const Shared: IInterface);
  end;

  TPwaPreviewServer = class(TThread)
  private
    FShared: IInterface;

    procedure Respond(Client: TPwaSocket);
  protected
    procedure Execute(); override;


  public
    constructor Create(const Shared: IInterface);
  end;

var
  PreviewThreads: TList;
  PreviewThreadsLock: TCriticalSection;


function StartPreviewThread(Thread: TThread): THandle;
begin

  Result := 0;

  if DuplicateHandle(GetCurrentProcess(),
                     Thread.Handle,
                     GetCurrentProcess(),
                     @Result,
                     0,
                     False,
                     DUPLICATE_SAME_ACCESS) then
    begin

      PreviewThreadsLock.Acquire;

      try
        PreviewThreads.Add(Pointer(NativeUInt(Result)));

      finally
        PreviewThreadsLock.Release;
      end;
    end;

  Thread.Start;
end;


procedure WaitForPwaPreviewShutdown();
var
  Handle: THandle;

begin

  // Called after the editor window is released, before RTL/image codecs finalize.
  while True do
    begin
      PreviewThreadsLock.Acquire;

      try
        if (PreviewThreads.Count = 0) then
          Exit;

        Handle := THandle(NativeUInt(PreviewThreads[PreviewThreads.Count - 1]));
        PreviewThreads.Delete(PreviewThreads.Count - 1);

      finally
        PreviewThreadsLock.Release;
      end;

      while WaitForSingleObject(Handle,
                                100) = WAIT_TIMEOUT do
        CancelThreadIo(Handle);

      CloseHandle(Handle);
    end;
end;


function WidePath(const Path: string): UnicodeString;
begin

  Result := Path;
end;


procedure RemoveOwnedTree(const Folder,
                             Root: string);
var
  Item: TSearchRec;
  Path: string;

begin

  if (Root = '') or (Folder = '') or
     not StartsText('Live-{',
                       ExtractFileName(ExcludeTrailingPathDelimiter(Root))) then
    Exit;

  if not StartsText(IncludeTrailingPathDelimiter(ExpandFileName(Root)),
                    IncludeTrailingPathDelimiter(ExpandFileName(Folder))) then
    Exit;

  if FindFirst(IncludeTrailingPathDelimiter(Folder) + '*',
               faAnyFile,
               Item) = 0 then
    try
      repeat
        if (Item.Name = '.') or (Item.Name = '..') then
          Continue;

        Path := IncludeTrailingPathDelimiter(Folder) + Item.Name;

        if (Item.Attr and faDirectory) <> 0 then
          begin
            if (GetFileAttributesW(PWideChar(WidePath(Path))) and FILE_ATTRIBUTE_REPARSE_POINT) = 0 then
              RemoveOwnedTree(Path,
                              Root);
          end
        else
          DeleteFileW(PWideChar(WidePath(Path)));
      until FindNext(Item) <> 0;

    finally
      System.SysUtils.FindClose(Item);
    end;

  RemoveDirectoryW(PWideChar(WidePath(Folder)));
end;


function JsonText(const Text: string): string;
var
  C: Char;

begin

  Result := '"';

  for C in Text do
    case C of
      '"':
        Result := Result + '\"';
      '\':
        Result := Result + '\\';
    else
      if (Ord(C) < 32) then
        Result := Result + '\u' + IntToHex(Ord(C),
                                           4)
      else
        Result := Result + C;
    end;

  Result := Result + '"';
end;


constructor TPwaPreviewShared.Create();
var
  Guid: TGUID;
  Wsa: array[0..511] of Byte;
  Address: TPwaSocketAddress;
  Size: Integer;

begin

  inherited;

  Listener := CInvalidSocket;
  Lock := TCriticalSection.Create;

  Wake := TEvent.Create(nil,
                        False,
                        False,
                        '');
  CreateGUID(Guid);

  Root := TPath.Combine(TPath.GetTempPath(),
                        'FactoryX-PWA-Edit\Live-' + GUIDToString(Guid));

  ForceDirectories(TPath.Combine(Root,
                                 'r'));
  if WsaStart($0202,
              @Wsa[0]) <> 0 then
    raise Exception.Create('Cannot start the local preview service.');

  Networking := True;
  Listener := SocketOpen(2,
                         1,
                         6);

  Address := Default(TPwaSocketAddress);
  Address.Family := 2;
  Address.Address := $0100007F;
  Size := SizeOf(Address);

  if (Listener = CInvalidSocket) or
     (SocketBind(Listener,
                 Address,
                 Size) <> 0) or
     (SocketListen(Listener,
                   16) <> 0) or
     (SocketName(Listener,
                 Address,
                 Size) <> 0) then
    raise Exception.Create('Cannot listen on the local preview address.');

  Port := (Address.Port shr 8) or (Address.Port shl 8);
end;


destructor TPwaPreviewShared.Destroy();
begin

  Stop();
  Pending.Free;
  RemoveOwnedTree(Root,
                  Root);
  Wake.Free;
  Lock.Free;

  if Networking then
    WsaStop();

  inherited;
end;


function TPwaPreviewShared.Data(): TPwaPreviewShared;
begin

  Result := Self;
end;


procedure TPwaPreviewShared.Stop();
var
  Socket: TPwaSocket;

begin

  if not Assigned(Lock) then
    Exit;

  Lock.Acquire;

  try
    Closed := True;
    Socket := Listener;
    Listener := CInvalidSocket;

  finally
    Lock.Release;
  end;

  if (Socket <> CInvalidSocket) then
    begin
      SocketShutdown(Socket,
                     2);

      SocketClose(Socket);
    end;

  if Assigned(Wake) then
    Wake.SetEvent;
end;


function TPwaPreviewShared.JsonState(): string;
begin

  Lock.Acquire;

  try
    Result := '{"revision":' + IntToStr(PublishedRevision) +
              ',"page":"r/' + IntToStr(PublishedRevision) + '/index.html","station":' + JsonText(Station) +
              ',"busy":' + LowerCase(BoolToStr(Working,
                                               True)) + ',"error":' + JsonText(LastError) + '}';

  finally
    Lock.Release;
  end;
end;


constructor TPwaPreviewWorker.Create(const Shared: IInterface);
begin

  inherited Create(True);

  FreeOnTerminate := True;
  FShared := Shared;
end;


procedure TPwaPreviewWorker.Execute();
var
  State: TPwaPreviewShared;
  Theme: TPwaTheme;
  Base: TPwaTheme;
  Source: string;
  CachedSource: string;
  Cache: string;
  NextCache: string;
  Folder: string;
  Shell: string;
  Serial: Integer;
  Reload: Integer;
  CachedReload: Integer;
  OldIndex: Integer;
  Kind: TPwaAssetKind;
  OriginalAssets: array[TPwaAssetKind] of string;
  CachedAssets: array[TPwaAssetKind] of string;
  Folders: TStringList;

begin

  State := (FShared as IPwaPreviewShared).Data;
  CachedReload := -1;
  CachedSource := '';

  for Kind := Low(TPwaAssetKind) to High(TPwaAssetKind) do
    OriginalAssets[Kind] := '';

  Folders := TStringList.Create;

  try
    while True do
      begin
        State.Wake.WaitFor(INFINITE);
        State.Lock.Acquire;

        try
          if State.Closed then
            Exit;

        finally
          State.Lock.Release;
        end;

        // Restart the debounce interval while edits continue to arrive.
        while State.Wake.WaitFor(450) = wrSignaled do
          begin
            State.Lock.Acquire;

            try
              if State.Closed then
                Exit;

            finally
              State.Lock.Release;
            end;
          end;

        Theme := TPwaTheme.Create;

        try
          State.Lock.Acquire;

          try
            if State.Closed then
              Exit;

            Theme.Assign(State.Pending);
            Source := State.Source;
            Serial := State.Requested;
            Reload := State.ReloadSerial;

         finally
            State.Lock.Release;
          end;

          Folder := TPath.Combine(State.Root,
                                  'r\' + IntToStr(Serial));
          try

            if not SameText(Source,
                               CachedSource) or (Reload <> CachedReload) then
              begin
                NextCache := TPath.Combine(State.Root,
                                           'cache-' + IntToStr(Serial));
                Base := TPwaTheme.Create();

                try
                  Base.Assign(Theme);

                  for Kind := Low(TPwaAssetKind) to High(TPwaAssetKind) do
                    Base.Assets[Kind] := '';

                  TPwaExporter.ExportCopy(Source,
                                          NextCache,
                                          Base);
                finally
                  Base.Free;
                end;

                if (Cache <> '') then
                  RemoveOwnedTree(Cache,
                                  State.Root);

                Cache := NextCache;
                CachedSource := Source;
                CachedReload := Reload;

                for Kind := Low(TPwaAssetKind) to High(TPwaAssetKind) do
                  OriginalAssets[Kind] := '';
              end;

            for Kind := Low(TPwaAssetKind) to High(TPwaAssetKind) do
              if (Theme.Assets[Kind] <> '') then
                begin
                  if not SameText(OriginalAssets[Kind],
                                  Theme.Assets[Kind]) then
                    begin
                      CachedAssets[Kind] := TPath.Combine(State.Root,
                                                          'asset-' + IntToStr(Serial) + '-' +
                                                          IntToStr(Ord(Kind)) + ExtractFileExt(Theme.Assets[Kind]));

                      TFile.Copy(Theme.Assets[Kind],
                                 CachedAssets[Kind],
                                 False);

                      OriginalAssets[Kind] := Theme.Assets[Kind];
                    end;
                  Theme.Assets[Kind] := CachedAssets[Kind];
                end;

            Theme.Validate();
            Shell := TPwaExporter.PreviewPage(Cache,
                                              Folder,
                                              Theme);

            // The stable browser URL loads a versioned frame and local assets.
            TFile.WriteAllText(Shell,
                               StringReplace(ReadUtf8File(Shell),
                                             'src="index.html"',
                                             'src="r/' + IntToStr(Serial) + '/index.html"',
                                             []),
                                  TEncoding.UTF8);
            State.Lock.Acquire;

            try
              if State.Closed then
                Exit;

              if Serial = State.Requested then
                begin
                  State.PublishedRevision := Serial;
                  State.Station := Theme.Name;
                  State.LastError := '';
                  State.Working := False;
                end;

            finally
              State.Lock.Release;
            end;

            Folders.Add(Folder);

            while Folders.Count > 3 do
              begin
                OldIndex := 0;

                if SameText(Folders[0],
                            TPath.Combine(State.Root,
                                          'r\' + IntToStr(State.PublishedRevision))) then
                  OldIndex := 1;

                RemoveOwnedTree(Folders[OldIndex],
                                State.Root);

                Folders.Delete(OldIndex);
              end;

          except
            on E: Exception do
              begin
                State.Lock.Acquire;

                try
                  if Serial = State.Requested then
                    begin
                      State.LastError := E.Message;
                      State.Working := False;
                    end;

                finally
                  State.Lock.Release;
                end;

                RemoveOwnedTree(Folder,
                                State.Root);
              end;
          end;

        finally
          Theme.Free;
        end;
      end;

  finally
    Folders.Free;
  end;
end;


function DecodePath(const Path: AnsiString): string;
var
  Bytes: UTF8String;
  I: Integer;
  Value: Integer;
  Count: Integer;

begin

  SetLength(Bytes,
            Length(Path));

  Count := 0;
  I := 1;

  while I <= Length(Path) do
    begin

      if Path[I] = '%' then
        begin

          if (I + 2 > Length(Path)) or not TryStrToInt('$' + string(Copy(Path,
                                                                         I + 1,
                                                                         2)),
                                                        Value) then
            raise EArgumentException.Create('Invalid URL.');

          Inc(Count);
          Bytes[Count] := AnsiChar(Value);

          Inc(I,
              3);
        end
      else
        begin

          Inc(Count);
          Bytes[Count] := Path[I];
          Inc(I);
        end;
    end;

  SetLength(Bytes,
            Count);

  Result := UTF8ToString(Bytes);
end;


function MimeType(const Path: string): AnsiString;
var
  Ext: string;

begin

  Ext := LowerCase(ExtractFileExt(Path));
  if Ext = '.html' then
    Result := 'text/html; charset=utf-8'
  else
    if Ext = '.css' then
      Result := 'text/css; charset=utf-8'
    else
      if Ext = '.js' then
        Result := 'text/javascript; charset=utf-8'
      else
        if (Ext = '.json') or (Ext = '.webmanifest') then
          Result := 'application/json; charset=utf-8'
        else
          if Ext = '.png' then
            Result := 'image/png'
          else
            if (Ext = '.jpg') or (Ext = '.jpeg') then
              Result := 'image/jpeg'
            else
              if Ext = '.gif' then
                Result := 'image/gif'
              else
                if Ext = '.svg' then
                  Result := 'image/svg+xml'
                else
                  if Ext = '.ico' then
                    Result := 'image/x-icon'
                  else
                    if Ext = '.woff2' then
                      Result := 'font/woff2'
                    else
                      if Ext = '.woff' then
                        Result := 'font/woff'
                      else
                        Result := 'application/octet-stream';
end;


procedure SendBytes(Client: TPwaSocket;
                       const Bytes: AnsiString);
var
  Offset: Integer;
  Count: Integer;

begin

  Offset := 1;

  while (Offset <= Length(Bytes)) do
    begin
      Count := SocketWrite(Client,
                           Bytes[Offset],
                           Length(Bytes) - Offset + 1,
                           0);
      if (Count <= 0) then
        Exit;

      Inc(Offset,
          Count);
    end;
end;


constructor TPwaPreviewServer.Create(const Shared: IInterface);
begin

  inherited Create(True);

  FreeOnTerminate := True;
  FShared := Shared;
end;


procedure TPwaPreviewServer.Respond(Client: TPwaSocket);
var
  Request: AnsiString;
  Buffer: array[0..8191] of AnsiChar;
  Count: Integer;
  P: Integer;
  Path: string;
  FileName: string;
  Body: AnsiString;
  Header: AnsiString;
  Method: AnsiString;
  Status: AnsiString;
  ContentType: AnsiString;
  Stream: TFileStream;
  LengthValue: Int64;
  State: TPwaPreviewShared;
  Headers: TStringList;

begin

  State := (FShared as IPwaPreviewShared).Data;
  Request := '';

  repeat
    Count := SocketRead(Client,
                        Buffer[0],
                        SizeOf(Buffer),
                        0);
    if (Count <= 0) then
      Exit;

    SetString(Body,
              PAnsiChar(@Buffer[0]),
              Count);

    Request := Request + Body;

    if (Length(Request) > 32768) then
      Exit;
  until System.AnsiStrings.PosEx(#13#10#13#10,
                                    Request) > 0;

  Headers := TStringList.Create;

  try
    Headers.NameValueSeparator := ':';
    Headers.Text := string(Request);

    if Trim(Headers.Values['Host']) <> '127.0.0.1:' + IntToStr(State.Port) then
      begin

        SendBytes(Client,
                  'HTTP/1.1 400 Bad Request'#13#10'Content-Length: 0'#13#10'Connection: close'#13#10#13#10);
        Exit;
      end;

  finally
    Headers.Free;
  end;

  Body := '';
  Stream := nil;
  Status := '404 Not Found';
  ContentType := 'text/plain; charset=utf-8';
  LengthValue := 0;

  P := System.AnsiStrings.PosEx(' ',
                                   Request);

  Method := Copy(Request,
                 1,
                 P - 1);

  Delete(Request,
         1,
         P);

  P := System.AnsiStrings.PosEx(' ',
                                   Request);

  Request := Copy(Request,
                  1,
                  P - 1);

  P := System.AnsiStrings.PosEx('?',
                                   Request);

  if (P > 0) then
    SetLength(Request,
              P - 1);

  try
    if (Method <> 'GET') and (Method <> 'HEAD') then
      Status := '405 Method Not Allowed'
    else
      begin

        Path := DecodePath(Request);

        if (Pos(':',
                   Path) > 0) or (Pos(#0,
                                      Path) > 0) then
          raise EArgumentException.Create('Invalid local preview path.');

        if Path = '/state' then
          begin

            Body := UTF8Encode(State.JsonState());
            ContentType := 'application/json; charset=utf-8';
            Status := '200 OK';
            LengthValue := Length(Body);
          end
        else
          begin

            State.Lock.Acquire;

            try
              if Path = '/appearance-preview.html' then
                FileName := TPath.Combine(State.Root,
                                          'r\' + IntToStr(State.PublishedRevision) + '\appearance-preview.html')
              else
                if StartsText('/r/',
                              Path) then
                  FileName := ExpandFileName(TPath.Combine(State.Root,
                                                           StringReplace(Copy(Path,
                                                                              2,
                                                                              MaxInt),
                                                                             '/',
                                                                             '\',
                                             [rfReplaceAll])))
              else
                FileName := '';

            finally
              State.Lock.Release;
            end;

            if (FileName <> '') and
               StartsText(IncludeTrailingPathDelimiter(State.Root) + 'r\',
                                                       FileName) and
                         (Pos(#0,
                          FileName) = 0) and FileExists(FileName) then
              begin

                Stream := TFileStream.Create(FileName,
                                                fmOpenRead or fmShareDenyNone);
                LengthValue := Stream.Size;
                ContentType := MimeType(FileName);
                Status := '200 OK';
              end;
          end;
      end;

  except
    FreeAndNil(Stream);
    Status := '404 Not Found';
    Body := '';
    LengthValue := 0;
  end;

  Header := 'HTTP/1.1 ' + Status + #13#10 + 'Content-Type: ' + ContentType + #13#10 +
            'Content-Length: ' + AnsiString(IntToStr(LengthValue)) + #13#10 +
            'Cache-Control: no-store'#13#10'Connection: close'#13#10 +
            'X-Content-Type-Options: nosniff'#13#10'Cross-Origin-Resource-Policy: same-origin'#13#10#13#10;

  try
    SendBytes(Client,
              Header);

    if (Method = 'HEAD') then
      Exit;

    if Assigned(Stream) then
      repeat
        Count := Stream.Read(Buffer[0],
                             SizeOf(Buffer));

        SetString(Body,
                  PAnsiChar(@Buffer[0]),
                  Count);

        SendBytes(Client,
                  Body);
      until Count = 0
    else
      SendBytes(Client,
                Body);

  finally
    Stream.Free;
  end;
end;


procedure TPwaPreviewServer.Execute();
var
  State: TPwaPreviewShared;
  Client: TPwaSocket;
  Listener: TPwaSocket;
  Timeout: Integer;

begin

  State := (FShared as IPwaPreviewShared).Data;
  Timeout := 2000;

  while True do
    begin

      State.Lock.Acquire;

      try
        if State.Closed then
          Exit;

        Listener := State.Listener;

      finally
        State.Lock.Release;
      end;

      Client := SocketAccept(Listener,
                             nil,
                             nil);

      if (Client = CInvalidSocket) then
        Exit;

      try
        SocketOption(Client,
                     $FFFF,
                     $1006,
                     @Timeout,
                     SizeOf(Timeout));

        SocketOption(Client,
                     $FFFF,
                     $1005,
                     @Timeout,
                     SizeOf(Timeout));

        try
          Respond(Client);
        except
          // A closed browser connection must not escape the service thread.
        end;

      finally
        SocketClose(Client);
      end;
    end;
end;


constructor TPwaLivePreview.Create();
begin

  inherited;

  FShared := TPwaPreviewShared.Create;
  StartPreviewThread(TPwaPreviewServer.Create(FShared));
  FWorkerHandle := StartPreviewThread(TPwaPreviewWorker.Create(FShared));
end;


destructor TPwaLivePreview.Destroy();
begin

  // Threads retain their shared state until outstanding filesystem calls finish.
  // Closing the editor never waits for a remote filesystem or browser request.
  if FShared <> nil then
    (FShared as IPwaPreviewShared).Data.Stop();

  if FWorkerHandle <> 0 then
    CancelThreadIo(FWorkerHandle);

  FShared := nil;

  inherited;
end;


procedure TPwaLivePreview.Update(const SourceRoot: string;
                                    Theme: TPwaTheme;
                                    ForceReload: Boolean);
var
  State: TPwaPreviewShared;
  Fingerprint: string;

begin

  State := (FShared as IPwaPreviewShared).Data;
  Fingerprint := SourceRoot + #10 + Theme.ToJson();
  State.Lock.Acquire;

  try
    if not ForceReload and (State.Fingerprint = Fingerprint) then
      Exit;
    State.Fingerprint := Fingerprint;
    FreeAndNil(State.Pending);
    State.Pending := TPwaTheme.Create;
    State.Pending.Assign(Theme);
    State.Source := SourceRoot;
    Inc(State.Requested);

    if ForceReload then
      Inc(State.ReloadSerial);

    State.Working := True;
    State.Wake.SetEvent;

  finally
    State.Lock.Release;
  end;
end;


function TPwaLivePreview.GetUrl(): string;
begin

  Result := 'http://127.0.0.1:' + IntToStr((FShared as IPwaPreviewShared).Data.Port) + '/appearance-preview.html?live=1';
end;


function TPwaLivePreview.GetBusy(): Boolean;
begin

  (FShared as IPwaPreviewShared).Data.Lock.Acquire;

  try
    Result := (FShared as IPwaPreviewShared).Data.Working;
  finally
    (FShared as IPwaPreviewShared).Data.Lock.Release;
  end;
end;


function TPwaLivePreview.GetRevision(): Integer;
begin

  (FShared as IPwaPreviewShared).Data.Lock.Acquire;

  try
    Result := (FShared as IPwaPreviewShared).Data.PublishedRevision;
  finally
    (FShared as IPwaPreviewShared).Data.Lock.Release;
  end;
end;


function TPwaLivePreview.GetError(): string;
begin

  (FShared as IPwaPreviewShared).Data.Lock.Acquire;

  try
    Result := (FShared as IPwaPreviewShared).Data.LastError;
  finally
    (FShared as IPwaPreviewShared).Data.Lock.Release;
  end;
end;

// External declarations  ------------------------------------------------------

const

  ws2_32Lib = 'ws2_32.dll';
  kernel32Lib = 'kernel32.dll';

{$WARN SYMBOL_PLATFORM OFF}

function WsaStart;       external ws2_32Lib name 'WSAStartup' {$IF COMPILERVERSION > 20.0} delayed {$ENDIF};
function WsaStop;        external ws2_32Lib name 'WSACleanup' {$IF COMPILERVERSION > 20.0} delayed {$ENDIF};
function SocketOpen;     external ws2_32Lib name 'socket' {$IF COMPILERVERSION > 20.0} delayed {$ENDIF};
function SocketBind;     external ws2_32Lib name 'bind' {$IF COMPILERVERSION > 20.0} delayed {$ENDIF};
function SocketListen;   external ws2_32Lib name 'listen' {$IF COMPILERVERSION > 20.0} delayed {$ENDIF};
function SocketName;     external ws2_32Lib name 'getsockname' {$IF COMPILERVERSION > 20.0} delayed {$ENDIF};
function SocketAccept;   external ws2_32Lib name 'accept' {$IF COMPILERVERSION > 20.0} delayed {$ENDIF};
function SocketClose;    external ws2_32Lib name 'closesocket' {$IF COMPILERVERSION > 20.0} delayed {$ENDIF};
function SocketShutdown; external ws2_32Lib name 'shutdown' {$IF COMPILERVERSION > 20.0} delayed {$ENDIF};
function SocketRead;     external ws2_32Lib name 'recv' {$IF COMPILERVERSION > 20.0} delayed {$ENDIF};
function SocketWrite;    external ws2_32Lib name 'send' {$IF COMPILERVERSION > 20.0} delayed {$ENDIF};
function SocketOption;   external ws2_32Lib name 'setsockopt' {$IF COMPILERVERSION > 20.0} delayed {$ENDIF};
function CancelThreadIo; external kernel32Lib name 'CancelSynchronousIo' {$IF COMPILERVERSION > 20.0} delayed {$ENDIF};

{$WARN SYMBOL_PLATFORM ON}


initialization

  PreviewThreadsLock := TCriticalSection.Create;
  PreviewThreads := TList.Create;

finalization

  WaitForPwaPreviewShutdown();
  PreviewThreads.Free;
  PreviewThreadsLock.Free;
end.
