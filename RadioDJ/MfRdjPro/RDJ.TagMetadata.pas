// FactoryX
//
// Copyright: FactoryX. All rights reserved.
//
// Project: Media Foundation - MFPack - Samples
// Project location: https://sourceforge.net/projects/MFPack
//                   https://github.com/FactoryXCode/MfPack
// Module: RDJ.TagMetadata.pas
// Kind: Pascal Unit
// Release date: 24-01-2026
// Language: ENU
//
// Revision Version: 4.1.0
// Description: Windows metadata access and verified preserving file-tag edits.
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
unit RDJ.TagMetadata;

{$B-}

interface

uses

  {WinApi}
  Winapi.Windows,
  WinApi.WinApiTypes,
  {ActiveX}
  WinApi.ActiveX.PropIdl,
  WinApi.ActiveX.PropSys,
  {System}
  System.SysUtils,
  System.Classes,
  {Application}
  RDJ.PlaylistTypes;

type

  TRDJTagField = (tfTitle,
                  tfArtist,
                  tfAlbum,
                  tfAlbumArtist,
                  tfGenre,
                  tfComposer,
                  tfComment,
                  tfYear,
                  tfTrack,
                  tfDisc,
                  tfBPM,
                  tfKey,
                  tfGain);

  TRDJTagFields = set of TRDJTagField;
  TRDJTagValues = array[TRDJTagField] of string;

  TRDJTagDocument = class
  private

    FData: TObject;
    FFileName: string;
    FValues: TRDJTagValues;
    FWritable: TRDJTagFields;
    FStatus: string;
    FSize: Int64;
    FWriteTime: TFileTime;
    FVolume: Cardinal;
    FIndexHigh: Cardinal;
    FIndexLow: Cardinal;

  public

    constructor Create(const AFileName: string);
    destructor Destroy(); override;

    function Save(const AValues: TRDJTagValues;
                  out AError: string): Boolean;

    procedure ApplyToTrack(var ATrack: TRDJTrack); overload;
    procedure ApplyToTrack(var ATrack: TRDJTrack;
                           const AFields: TRDJTagFields); overload;

    property Values: TRDJTagValues read FValues;
    property WritableFields: TRDJTagFields read FWritable;
    property StatusText: string read FStatus;
  end;


  function RDJOpenTagDocument(const AFileName: string;
                              out ADocument: TRDJTagDocument;
                              out AError: string): Boolean;

  function RDJTagFieldName(const AField: TRDJTagField): string;


  function ShellTagStore(pszPath: PWideChar;
                         pbc: Pointer;
                         flags: Cardinal;
                         const riid: TGUID;
                         out ppv): HRESULT; stdcall;

  function CoerceTagValue(const key: PROPERTYKEY;
                          var value: PROPVARIANT): HRESULT; stdcall;

  function ReplaceTagFile(const AOriginal: PWideChar;
                          const AReplacement: PWideChar;
                          const ABackup: PWideChar;
                          const AFlags: Cardinal;
                          AExclude: Pointer;
                          AReserved: Pointer): LongBool; stdcall;

  function FullTagPath(AName: PWideChar;
                       ACount: Cardinal;
                       ABuffer: PWideChar;
                       ALastPart: Pointer): Cardinal; stdcall;


implementation

uses

  {WinApi}
  WinApi.ComBaseApi,
  {System}
  System.Math,
  {ActiveX}
  WinApi.ActiveX.PropVarUtil,
  {MediaFoundationApi}
  WinApi.MediaFoundationApi.MfApi,
  WinApi.MediaFoundationApi.MfIdl,
  WinApi.MediaFoundationApi.MfMetLib;


const

  CAllTagFields: TRDJTagFields = [Low(TRDJTagField)..High(TRDJTagField)];
  CMetadataLimit = 128 * 1024 * 1024;

  ID3V1_GENRES: array[0..147] of string = (
    'Blues', 'Classic Rock', 'Country', 'Dance', 'Disco', 'Funk', 'Grunge', 'Hip-Hop',
    'Jazz', 'Metal', 'New Age', 'Oldies', 'Other', 'Pop', 'R&B', 'Rap',
    'Reggae', 'Rock', 'Techno', 'Industrial', 'Alternative', 'Ska', 'Death Metal', 'Pranks',
    'Soundtrack', 'Euro-Techno', 'Ambient', 'Trip-Hop', 'Vocal', 'Jazz+Funk', 'Fusion', 'Trance',
    'Classical', 'Instrumental', 'Acid', 'House', 'Game', 'Sound Clip', 'Gospel', 'Noise',
    'AlternRock', 'Bass', 'Soul', 'Punk', 'Space', 'Meditative', 'Instrumental Pop', 'Instrumental Rock',
    'Ethnic', 'Gothic', 'Darkwave', 'Techno-Industrial', 'Electronic', 'Pop-Folk', 'Eurodance', 'Dream',
    'Southern Rock', 'Comedy', 'Cult', 'Gangsta', 'Top 40', 'Christian Rap', 'Pop/Funk', 'Jungle',
    'Native American', 'Cabaret', 'New Wave', 'Psychadelic', 'Rave', 'Showtunes', 'Trailer', 'Lo-Fi',
    'Tribal', 'Acid Punk', 'Acid Jazz', 'Polka', 'Retro', 'Musical', 'Rock & Roll', 'Hard Rock',
    'Folk', 'Folk/Rock', 'National Folk', 'Swing', 'Fast Fusion', 'Bebob', 'Latin', 'Revival',
    'Celtic', 'Bluegrass', 'Avantgarde', 'Gothic Rock', 'Progressive Rock', 'Psychedelic Rock', 'Symphonic Rock', 'Slow Rock',
    'Big Band', 'Chorus', 'Easy Listening', 'Acoustic', 'Humour', 'Speech', 'Chanson', 'Opera',
    'Chamber Music', 'Sonata', 'Symphony', 'Booty Bass', 'Primus', 'Porn Groove', 'Satire', 'Slow Jam',
    'Club', 'Tango', 'Samba', 'Folklore', 'Ballad', 'Power Ballad', 'Rhythmic Soul', 'Freestyle',
    'Duet', 'Punk Rock', 'Drum Solo', 'Acapella', 'Euro-House', 'Dance Hall', 'Goa', 'Drum & Bass',
    'Club-House', 'Hardcore', 'Terror', 'Indie', 'BritPop', 'Negerpunk', 'Polsk Punk', 'Beat',
    'Christian Gangsta Rap', 'Heavy Metal', 'Black Metal', 'Crossover', 'Contemporary Christian', 'Christian Rock', 'Merengue', 'Salsa',
    'Thrash Metal', 'Anime', 'JPop', 'SynthPop'
  );

  CFieldNames: array[TRDJTagField] of string = (
    'Title', 'Artist', 'Album', 'Album artist', 'Genre', 'Composer',
    'Comment', 'Year', 'Track number', 'Disc number', 'BPM', 'Key', 'Gain dB');

  CPropertyNames: array[TRDJTagField] of string = (
    'System.Title', 'System.Music.Artist', 'System.Music.AlbumTitle',
    'System.Music.AlbumArtist', 'System.Music.Genre', 'System.Music.Composer',
    'System.Comment', 'System.Media.Year', 'System.Music.TrackNumber',
    'System.Music.DiscNumber', 'System.Music.BeatsPerMinute',
    'System.Music.InitialKey', '');

  CId3Keys: array[TRDJTagField] of AnsiString = (
    'TIT2', 'TPE1', 'TALB', 'TPE2', 'TCON', 'TCOM', 'COMM', 'TYER',
    'TRCK', 'TPOS', 'TBPM', 'TKEY', 'TXXX');

  CFlacKeys: array[TRDJTagField] of string = (
    'TITLE', 'ARTIST', 'ALBUM', 'ALBUMARTIST', 'GENRE', 'COMPOSER',
    'COMMENT', 'DATE', 'TRACKNUMBER', 'DISCNUMBER', 'BPM', 'INITIALKEY',
    'REPLAYGAIN_TRACK_GAIN');

  CMp4Keys: array[TRDJTagField] of AnsiString = (
    #$A9'nam', #$A9'ART', #$A9'alb', 'aART', #$A9'gen', #$A9'wrt',
    #$A9'cmt', #$A9'day', 'trkn', 'disk', 'tmpo', '----', '----');

type

  TTagFormat = (tagOther,
                tagMp3,
                tagFlac,
                tagMp4);

  TTagItem = record
    Raw: TBytes;
    Field: Integer;
    Value: string;
  end;

  TTagItems = array of TTagItem;
  TTagBlock = record
    Kind: Byte;
    Data: TBytes;
  end;

  TTagBlocks = array of TTagBlock;
  TTagRange = record
    Offset: Int64;
    Size: Int64;
  end;

  TTagRanges = array of TTagRange;
  TTagOpaque = array of TBytes;
  TTagFileStream = class(THandleStream)

  private

    FOwnedHandle: THandle;

  public

    constructor Create(const AFileName: string;
                       const AMode: Word);
    destructor Destroy(); override;
  end;

  TAtom = record
    Offset: Int64;
    Size: Int64;
    Header: Integer;
    Kind: AnsiString;
  end;

  TNativeTags = class
  public

    Format: TTagFormat;
    Editable: Boolean;
    Reason: string;
    Items: TTagItems;
    Values: TRDJTagValues;
    Present: TRDJTagFields;
    AudioOffset: Int64;
    AudioSize: Int64;
    Version: Byte;
    V1: TBytes;
    Blocks: TTagBlocks;
    Vendor: TBytes;
    Moov: TBytes;
    MoovOffset: Int64;
    MoovSize: Int64;
    FileName: string;
    Ranges: TTagRanges;
    Opaque: TTagOpaque;

    constructor Create(const AFileName: string);

    procedure ReadMp3(AStream: TStream);
    procedure ReadFlac(AStream: TStream);
    procedure ReadMp4(AStream: TStream);

    procedure WriteCopy(const AFileName: string;
                        const AValues: TRDJTagValues;
                        const AChanged: TRDJTagFields);

    function Preserved(const AOther: TNativeTags;
                       const AChanged: TRDJTagFields): Boolean;
  end;


procedure RequireTag(const ACondition: Boolean;
                     const AMessage: string);
begin

  if not ACondition then
    raise Exception.Create(AMessage);
end;


constructor TTagFileStream.Create(const AFileName: string;
                                  const AMode: Word);
var
  Access: Cardinal;
  Sharing: Cardinal;
  Creation: Cardinal;

begin

  FOwnedHandle := INVALID_HANDLE_VALUE;
  Access := GENERIC_READ;
  Sharing := FILE_SHARE_READ or FILE_SHARE_DELETE;
  Creation := OPEN_EXISTING;

  if (AMode = fmCreate) then
    begin
      Access := GENERIC_READ or GENERIC_WRITE;
      Creation := CREATE_ALWAYS;
    end
  else
    begin
      case AMode and 3 of
        fmOpenWrite: Access := GENERIC_WRITE;
        fmOpenReadWrite: Access := GENERIC_READ or GENERIC_WRITE;
      end;

      case AMode and $F0 of
        fmShareExclusive: Sharing := 0;
        $30: Sharing := FILE_SHARE_WRITE or FILE_SHARE_DELETE;
        fmShareDenyNone: Sharing := FILE_SHARE_READ or FILE_SHARE_WRITE or FILE_SHARE_DELETE;
      end;
    end;

  FOwnedHandle := CreateFileW(PWideChar(AFileName),
                              Access,
                              Sharing,
                              nil,
                              Creation,
                              FILE_ATTRIBUTE_NORMAL,
                              0);

  RequireTag(FOwnedHandle <> INVALID_HANDLE_VALUE,
             'Cannot open metadata file: ' + AFileName);

  inherited Create(FOwnedHandle);
end;


destructor TTagFileStream.Destroy();
begin

  if (FOwnedHandle <> INVALID_HANDLE_VALUE) then
    CloseHandle(FOwnedHandle);

  inherited Destroy();
end;


function TagExtension(const AFileName: string): string;
var
  I: Integer;

begin

  Result := '';

  for I := Length(AFileName) downto 1 do
    begin
      if (AFileName[I] = '.') then
        Exit(Copy(AFileName,
                  I,
                  MaxInt));

      if (AFileName[I] = '\') or (AFileName[I] = '/') or (AFileName[I] = ':') then
        Exit;
    end;
end;


function TagFullPath(const AFileName: string): string;
var
  N: Cardinal;

begin

  N := FullTagPath(PWideChar(AFileName),
                   0,
                   nil,
                   nil);

  RequireTag(N > 0,
             'Invalid metadata file path.');

  SetLength(Result,
            Integer(N));

  N := FullTagPath(PWideChar(AFileName),
                   N,
                   PWideChar(Result),
                   nil);

  RequireTag((N > 0) and (N < Cardinal(Length(Result))),
             'Cannot resolve metadata file path.');

  SetLength(Result,
            Integer(N));
end;


function TagFileExists(const AFileName: string): Boolean;
var
  Attributes: Cardinal;

begin

  Attributes := GetFileAttributesW(PWideChar(AFileName));
  Result := (Attributes <> INVALID_FILE_ATTRIBUTES) and ((Attributes and FILE_ATTRIBUTE_DIRECTORY) = 0);
end;


function TagReplace(const AText: string;
                    const AOld: string;
                    const ANew: string): string;
var
  I: Integer;

begin

  Result := '';
  I := 1;

  while (I <= Length(AText)) do
    if (AOld <> '') and (Copy(AText,
                              I,
                              Length(AOld)) = AOld) then
      begin
        Result := Result + ANew;
        Inc(I, Length(AOld));
      end
    else
      begin
        Result := Result + AText[I];
        Inc(I);
      end;
end;


function TagSameText(const A: string;
                     const B: string): Boolean;
var
  I: Integer;
  C: WideChar;
  D: WideChar;

begin

  Result := False;

  if (Length(A) <> Length(B)) then
    Exit;

  for I := 1 to Length(A) do
    begin
      C := A[I];
      D := B[I];

      if (C >= 'A') and (C <= 'Z') then
        C := WideChar(Ord(C) + 32);

      if (D >= 'A') and (D <= 'Z') then
        D := WideChar(Ord(D) + 32);

      if (C <> D) then
        Exit;
    end;

  Result := True;
end;


function BytesEqual(const A, B: TBytes): Boolean;
begin

  Result := Length(A) = Length(B);

  if Result and (Length(A) > 0) then
    Result := CompareMem(@A[0], @B[0], Length(A));
end;


function ReadBytes(AStream: TStream;
                    const ACount: Int64): TBytes;
begin

  RequireTag((ACount >= 0) and (ACount <= CMetadataLimit) and (ACount <= AStream.Size - AStream.Position),
             'Invalid or excessive metadata size.');

  SetLength(Result,
            Integer(ACount));

  if (ACount > 0) then
    AStream.ReadBuffer(Result[0], Integer(ACount));
end;


procedure PutBytes(AStream: TStream;
                    const AData: TBytes);
begin

  if (Length(AData) > 0) then
    AStream.WriteBuffer(AData[0],
                        Length(AData));
end;


function StreamBytes(AStream: TMemoryStream): TBytes;
begin

  AStream.Position := 0;
  Result := ReadBytes(AStream, AStream.Size);
end;


function NumberBE(const AData: TBytes;
                  const AOffset: Integer;
                  const ACount: Integer): UInt64;
var
  I: Integer;

begin

  RequireTag((AOffset >= 0) and (ACount > 0) and (ACount <= 8) and (AOffset <= Length(AData) - ACount),
             'Truncated metadata number.');
  Result := 0;

  for I := AOffset to AOffset + ACount - 1 do
    Result := (Result shl 8) or AData[I];
end;


function NumberLE(const AData: TBytes;
                    const AOffset: Integer): Cardinal;
begin

  RequireTag((AOffset >= 0) and (AOffset <= Length(AData) - 4),
             'Truncated FLAC metadata.');

  Result := Cardinal(AData[AOffset]) or (Cardinal(AData[AOffset + 1]) shl 8) or
            (Cardinal(AData[AOffset + 2]) shl 16) or (Cardinal(AData[AOffset + 3]) shl 24);
end;


procedure PutNumber(AStream: TStream;
                    const AValue: UInt64;
                    const ACount: Integer;
                    const ALittleEndian: Boolean = False);
var
  I: Integer;
  Shift: Integer;
  B: Byte;

begin

  for I := 0 to ACount - 1 do
    begin
      Shift := (ACount - 1 - I) * 8;

      if ALittleEndian then
        Shift := I * 8;

      B := Byte(AValue shr Shift);
      AStream.WriteBuffer(B, 1);
    end;
end;


function RawText(const AData: TBytes;
                 const AOffset: Integer;
                 const ACount: Integer): AnsiString;
begin

  RequireTag((AOffset >= 0) and (ACount >= 0) and (AOffset <= Length(AData) - ACount),
             'Truncated metadata text.');
  Result := '';

  if (ACount > 0) then
    SetString(Result,
              PAnsiChar(@AData[AOffset]),
              ACount);
end;


function Utf8Text(const AData: TBytes;
                  const AOffset: Integer;
                  const ACount: Integer): string;
begin

  Result := TEncoding.UTF8.GetString(Copy(AData,
                                          AOffset,
                                          ACount));
end;


function LatinText(const AData: TBytes;
                   const AOffset: Integer;
                   const ACount: Integer): string;
var
  I: Integer;

begin

  RequireTag((AOffset >= 0) and (ACount >= 0) and (AOffset <= Length(AData) - ACount),
             'Truncated ID3 text.');
  Result := '';

  for I := AOffset to AOffset + ACount - 1 do
    begin
      if (AData[I] = 0) then
        Break;

      Result := Result + WideChar(AData[I]);
    end;

  Result := Trim(Result);
end;


function CanonicalValue(const AField: TRDJTagField;
                        const AValue: string): string;
var
  P: Integer;
  N: Integer;
  Genre: string;

begin

  Result := Trim(TagReplace(AValue,
                            #0,
                            '; '));

  if (AField in [tfTrack, tfDisc]) then
    begin
      P := Pos('/',
               Result);

      if (P > 0) then
        Result := Copy(Result,
                       1,
                       P - 1);
    end;

  if (AField = tfYear) and (Length(Result) >= 4) then
    Result := Copy(Result,
                   1,
                   4);

  if (AField in [tfYear, tfTrack, tfDisc]) and TryStrToInt(Result, N) then
    begin
      Result := IntToStr(N);

      if (N = 0) then
        Result := '';
    end;

  if (AField = tfGenre) then
    begin
      Genre := Result;

      if (Length(Genre) > 2) and (Genre[1] = '(') and (Genre[Length(Genre)] = ')') then
        Genre := Copy(Genre,
                      2,
                      Length(Genre) - 2);

      if TryStrToInt(Genre, N) and (N >= 0) and (N <= High(ID3V1_GENRES)) then
        Result := ID3V1_GENRES[N];
    end;

  if (AField = tfGain) then
    Result := Trim(TagReplace(LowerCase(Result),
                              'db',
                              ''));
end;


procedure AddItem(ATags: TNativeTags;
                  const ARaw: TBytes;
                  const AField: Integer;
                  const AValue: string);
var
  I: Integer;
  F: TRDJTagField;

begin

  I := Length(ATags.Items);

  SetLength(ATags.Items,
            I + 1);

  ATags.Items[I].Raw := ARaw;
  ATags.Items[I].Field := AField;
  ATags.Items[I].Value := AValue;

  if (AField >= 0) then
    begin
      F := TRDJTagField(AField);

      if not (F in ATags.Present) then
        ATags.Values[F] := CanonicalValue(F, AValue)
      else
        if (F in [tfArtist, tfGenre, tfComposer]) then
          ATags.Values[F] := ATags.Values[F] + '; ' + CanonicalValue(F, AValue);

      Include(ATags.Present, F);
    end;
end;


function Id3Size(const AData: TBytes;
                 const AOffset: Integer): Integer;
var
  I: Integer;

begin

  RequireTag(AOffset <= Length(AData) - 4,
             'Truncated ID3 size.');
  Result := 0;

  for I := AOffset to AOffset + 3 do
    begin
      RequireTag(AData[I] < 128,
                 'Invalid ID3 sync-safe size.');
      Result := (Result shl 7) or AData[I];
    end;
end;


procedure PutId3Size(AStream: TStream;
                     const ASize: Integer);
var
  I: Integer;
  B: Byte;

begin

  RequireTag((ASize >= 0) and (ASize < $10000000), 'ID3 metadata is too large.');

  for I := 3 downto 0 do
    begin
      B := Byte((ASize shr (I * 7)) and $7F);
      AStream.WriteBuffer(B,
                          1);
    end;
end;


function Id3Text(const AData: TBytes;
                   const AEncoding: Byte): string;
var
  Data: TBytes;
  I: Integer;
  B: Byte;

begin

  Data := AData;

  case AEncoding of
    0: Result := LatinText(Data, 0, Length(Data));
    1, 2: begin
            if (Length(Data) >= 2) and (Data[0] = $FF) and (Data[1] = $FE) then
              Data := Copy(Data, 2, Length(Data) - 2)
            else
              if (AEncoding = 2) or ((Length(Data) >= 2) and (Data[0] = $FE) and (Data[1] = $FF)) then
                begin
                  if (AEncoding = 1) then
                    Data := Copy(Data, 2, Length(Data) - 2)
                  else
                    Data := Copy(Data, 0, Length(Data));

                  for I := 0 to Length(Data) div 2 - 1 do
                    begin
                      B := Data[I * 2];
                      Data[I * 2] := Data[I * 2 + 1];
                      Data[I * 2 + 1] := B;
                    end;
                 end;

            Result := TEncoding.Unicode.GetString(Data);
          end;
    3: Result := TEncoding.UTF8.GetString(Data);
  else
    Result := '';
  end;
end;


function Id3Terminator(const AData: TBytes;
                       const AStart: Integer;
                       const AEncoding: Byte): Integer;
var
  I: Integer;
  Step: Integer;

begin

  Step := 1;

  if (AEncoding in [1, 2]) then
    Step := 2;

  I := AStart;

  while (I + Step <= Length(AData)) do
    begin
      if (AData[I] = 0) and ((Step = 1) or (AData[I + 1] = 0)) then
        Exit(I);

      Inc(I, Step);
    end;

  Result := Length(AData);
end;


procedure TNativeTags.ReadMp3(AStream: TStream);
var
  Header: TBytes;
  Data: TBytes;
  Payload: TBytes;
  Key: AnsiString;
  Value: string;
  Description: string;
  F: TRDJTagField;
  FieldIndex: Integer;
  P: Integer;
  N: Integer;
  Z: Integer;
  Step: Integer;

begin

  Format := tagMp3;
  Version := 3;
  AStream.Position := 0;
  Header := ReadBytes(AStream, Min(Int64(10), AStream.Size));
  AudioOffset := 0;

  if (Length(Header) = 10) and (RawText(Header, 0, 3) = 'ID3') then
    begin
      Version := Header[3];
      AudioOffset := 10 + Id3Size(Header, 6);

      RequireTag(AudioOffset <= AStream.Size,
                 'Truncated ID3 tag.');

      RequireTag((Version in [3, 4]) and (Header[4] = 0) and (Header[5] = 0),
                 'This ID3 version or tag-header flags require a read-only editor to preserve all metadata.');

      Data := ReadBytes(AStream,
                        AudioOffset - 10);
      P := 0;

      while (P < Length(Data)) and (Data[P] <> 0) do
        begin
          RequireTag(P <= Length(Data) - 10,
                     'Truncated ID3 frame.');

          Key := RawText(Data,
                         P,
                         4);

          N := Integer(NumberBE(Data,
                                P + 4,
                                4));

          if (Version = 4) then
            N := Id3Size(Data, P + 4);

          RequireTag((N >= 0) and (N <= Length(Data) - P - 10),
                     'Invalid ID3 frame size.');

          RequireTag((Data[P + 8] = 0) and (Data[P + 9] = 0),
                     'Flagged ID3 frames are read-only to preserve their original representation.');

          Payload := Copy(Data, P + 10, N);
          FieldIndex := -1;
          Value := '';

          if (Data[P + 8] = 0) and (Data[P + 9] = 0) and (N > 0) then
            begin
              for F := Low(F) to High(F) do
                if (Key = CId3Keys[F]) and not (F in [tfComment, tfGain]) then
                  FieldIndex := Ord(F);

              if (Key = 'TDRC') then
                FieldIndex := Ord(tfYear);

              if (FieldIndex >= 0) then
                Value := Id3Text(Copy(Payload,
                                      1,
                                      N - 1),
                                 Payload[0]);

              if (Key = 'COMM') and (N >= 4) then
                begin
                  Z := Id3Terminator(Payload,
                                     4,
                                     Payload[0]);

                  Step := 1 + Ord(Payload[0] in [1, 2]);
                  Description := Id3Text(Copy(Payload,
                                              4,
                                              Z - 4),
                                         Payload[0]);

                  if (Description = '') and not (tfComment in Present) and (Z + Step <= N) then
                    begin
                      FieldIndex := Ord(tfComment);
                      Value := Id3Text(Copy(Payload,
                                            Z + Step,
                                            N - Z - Step),
                                       Payload[0]);
                    end;
                end;

              if (Key = 'TXXX') then
                begin
                  Z := Id3Terminator(Payload,
                                     1,
                                     Payload[0]);

                  Step := 1 + Ord(Payload[0] in [1, 2]);
                  Description := Id3Text(Copy(Payload,
                                              1,
                                              Z - 1),
                                         Payload[0]);

                  if TagSameText(Description, 'REPLAYGAIN_TRACK_GAIN') and (Z + Step <= N) then
                    begin
                      FieldIndex := Ord(tfGain);
                      Value := Id3Text(Copy(Payload,
                                            Z + Step,
                                            N - Z - Step),
                                       Payload[0]);
                    end;
                end;
            end;

          AddItem(Self,
                  Copy(Data,
                       P,
                       10 + N),
                  FieldIndex,
                  Value);

          Inc(P,
              10 + N);
        end;

      while (P < Length(Data)) do
        begin
          RequireTag(Data[P] = 0,
                     'Non-padding data follows the ID3 frames.');
          Inc(P);
        end;
    end;

  if (AStream.Size >= 128) then
    begin
      AStream.Position := AStream.Size - 128;
      Header := ReadBytes(AStream,
                          128);

      if (RawText(Header,
                  0,
                  3) = 'TAG') then
        begin
          V1 := Header;

          if not (tfGenre in Present) and (V1[127] <= High(ID3V1_GENRES)) then
            begin
              Values[tfGenre] := ID3V1_GENRES[V1[127]];
              Include(Present, tfGenre);
            end;

          for F := tfTitle to tfAlbum do
            if not (F in Present) then
              begin
                Values[F] := LatinText(V1,
                                       3 + Ord(F) * 30,
                                       30);

                Include(Present,
                        F);
              end;

          if not (tfYear in Present) then
            Values[tfYear] := LatinText(V1,
                                        93,
                                        4);

          if not (tfComment in Present) then
            Values[tfComment] := LatinText(V1,
                                           97,
                                           30 - 2 * Ord(V1[125] = 0));

          if not (tfTrack in Present) and (V1[125] = 0) and (V1[126] > 0) then
            Values[tfTrack] := IntToStr(V1[126]);

          Include(Present,
                  tfYear);

          Include(Present,
                  tfComment);

          if (V1[125] = 0) and (V1[126] > 0) then
            Include(Present,
                    tfTrack);
        end;
    end;

  AudioSize := AStream.Size - AudioOffset - Length(V1);
  RequireTag(AudioSize >= 0,
             'Invalid MP3 audio boundaries.');
end;


function FlacField(const AName: string): Integer;
var
  F: TRDJTagField;

begin

  Result := -1;

  for F := Low(F) to High(F) do
    if TagSameText(AName, CFlacKeys[F]) then
      Exit(Ord(F));

  if TagSameText(AName,
                 'DESCRIPTION') then
    Result := Ord(tfComment)
  else
    if TagSameText(AName,
                   'YEAR') then
      Result := Ord(tfYear)
    else
      if TagSameText(AName,
                     'KEY') then
        Result := Ord(tfKey);
end;


procedure TNativeTags.ReadFlac(AStream: TStream);
var
  Header: TBytes;
  Data: TBytes;
  Last: Boolean;
  I: Integer;
  P: Integer;
  N: Cardinal;
  Count: Cardinal;
  Seen: Boolean;
  Text: string;
  Eq: Integer;

begin

  Format := tagFlac;
  AStream.Position := 0;
  Header := ReadBytes(AStream,
                      4);
  RequireTag(RawText(Header,
                     0,
                     4) = 'fLaC',
             'Not a native FLAC file.');
  Seen := False;

  repeat
    Header := ReadBytes(AStream,
                        4);

    Last := (Header[0] and $80) <> 0;

    Data := ReadBytes(AStream,
                      NumberBE(Header, 1, 3));

    I := Length(Blocks);
    SetLength(Blocks,
              I + 1);
    Blocks[I].Kind := Header[0] and $7F;
    Blocks[I].Data := Data;

    if (Blocks[I].Kind = 4) then
      begin
        RequireTag(not Seen,
                   'Multiple FLAC comment blocks cannot be edited safely.');

        Seen := True;
        N := NumberLE(Data, 0);
        RequireTag(N <= Cardinal(Length(Data) - 4),
                   'Invalid FLAC vendor string.');

        Vendor := Copy(Data,
                       4,
                       Integer(N));

        P := 4 + Integer(N);
        Count := NumberLE(Data,
                          P);
        Inc(P,
            4);

        RequireTag(Count <= Cardinal((Length(Data) - P) div 4),
                   'Invalid FLAC comment count.');

        while (Count > 0) do
          begin
            N := NumberLE(Data,
                          P);
            Inc(P, 4);

            RequireTag(N <= Cardinal(Length(Data) - P),
                       'Invalid FLAC comment length.');

            Header := Copy(Data,
                           P,
                           Integer(N));

            Text := Utf8Text(Header,
                             0,
                             Length(Header));

            Eq := Pos('=',
                      Text);
            I := -1;

            if (Eq > 0) then
              I := FlacField(Copy(Text,
                                  1,
                                  Eq - 1));

            AddItem(Self,
                    Header,
                    I,
                    Copy(Text,
                         Eq + 1,
                         MaxInt));

            Inc(P,
                Integer(N));
            Dec(Count);
          end;

        RequireTag(P = Length(Data),
                   'Unexpected data after FLAC comments.');
      end;
  until Last;

  AudioOffset := AStream.Position;
  AudioSize := AStream.Size - AudioOffset;
end;


function ReadAtom(AStream: TStream;
                  const AOffset: Int64;
                  const AEnd: Int64): TAtom;
var
  Header: TBytes;
  N: UInt64;

begin

  RequireTag((AOffset >= 0) and (AOffset <= AEnd - 8),
             'Truncated MP4 atom header.');

  AStream.Position := AOffset;
  Header := ReadBytes(AStream,
                      8);
  Result.Offset := AOffset;
  Result.Header := 8;
  Result.Kind := RawText(Header,
                         4,
                         4);

  N := NumberBE(Header, 0, 4);

  if (N = 1) then
    begin
      Header := ReadBytes(AStream,
                          8);
      N := NumberBE(Header,
                    0,
                    8);

      Result.Header := 16;
    end;

  RequireTag((N >= UInt64(Result.Header)) and (N <= UInt64(AEnd - AOffset)),
             'Invalid or open-ended MP4 atom.');
  Result.Size := Int64(N);
end;


function AtomBytes(const AKind: AnsiString;
                   const AData: TBytes): TBytes;
var
  S: TMemoryStream;

begin

  RequireTag(Length(AKind) = 4,
             'Invalid MP4 atom name.');

  S := TMemoryStream.Create();
  try
    PutNumber(S,
              UInt64(Length(AData)) + 8,
              4);

    S.WriteBuffer(AKind[1],
                  4);

    PutBytes(S,
             AData);
    Result := StreamBytes(S);

  finally
    S.Free();
  end;
end;


procedure AddOpaque(ATags: TNativeTags;
                    const AData: TBytes);
var
  N: Integer;

begin

  N := Length(ATags.Opaque);
  SetLength(ATags.Opaque,
            N + 1);
  ATags.Opaque[N] := AData;
end;


procedure AddRange(ATags: TNativeTags;
                   const AOffset: Int64;
                   const ASize: Int64);
var
  N: Integer;

begin

  N := Length(ATags.Ranges);
  SetLength(ATags.Ranges,
            N + 1);

  ATags.Ranges[N].Offset := AOffset;
  ATags.Ranges[N].Size := ASize;
end;


function Mp4Data(const ARaw: TBytes;
                 out AMean: string;
                 out AName: string): TBytes;
var
  S: TMemoryStream;
  Root: TAtom;
  A: TAtom;
  P: Int64;
  Data: TBytes;

begin

  Result := nil;
  AMean := '';
  AName := '';

  S := TMemoryStream.Create();

  try
    PutBytes(S, ARaw);
    Root := ReadAtom(S, 0, S.Size);
    P := Root.Header;

    while (P < S.Size) do
      begin
        A := ReadAtom(S,
                      P,
                      S.Size);

        S.Position := P + A.Header;
        Data := ReadBytes(S,
                          A.Size - A.Header);

        if (A.Kind = 'data') and (Length(Result) = 0) then
          Result := Data
        else
          if (A.Kind = 'mean') or (A.Kind = 'name') then
            begin
              RequireTag(Length(Data) >= 4,
                         'Invalid MP4 free-form name.');

              // Older RDJ files used an eight-byte prefix for these names.
              P := 4;

              if (Length(Data) >= 8) and (NumberBE(Data, 4, 4) = 0) then
                P := 8;

              if (A.Kind = 'mean') then
                AMean := Utf8Text(Data,
                                  Integer(P),
                                  Length(Data) - Integer(P))
              else
                AName := Utf8Text(Data,
                                  Integer(P),
                                  Length(Data) - Integer(P));
            end;

        P := A.Offset + A.Size;
      end;

  finally
    S.Free();
  end;
end;


procedure ReadIlst(ATags: TNativeTags;
                   const AData: TBytes);
var
  S: TMemoryStream;
  A: TAtom;
  Raw: TBytes;
  Data: TBytes;
  P: Int64;
  FieldIndex: Integer;
  F: TRDJTagField;
  Mean: string;
  Name: string;
  Value: string;

begin

  RequireTag(Length(ATags.Items) = 0,
             'Multiple MP4 tag lists cannot be edited safely.');

  S := TMemoryStream.Create();

  try
    PutBytes(S,
             AData);
    P := 0;

    while (P < S.Size) do
      begin
        A := ReadAtom(S,
                      P,
                      S.Size);

        S.Position := P;
        Raw := ReadBytes(S,
                         A.Size);
        FieldIndex := -1;

        for F := Low(F) to High(F) do
          if (A.Kind = CMp4Keys[F]) and not (F in [tfKey, tfGain]) then
            FieldIndex := Ord(F);

        Data := Mp4Data(Raw,
                        Mean,
                        Name);

        if (A.Kind = '----') and TagSameText(Mean, 'com.apple.iTunes') then
          begin
            if TagSameText(Name,
                           'INITIALKEY') then
              FieldIndex := Ord(tfKey)
            else
              if TagSameText(Name,
                             'REPLAYGAIN_TRACK_GAIN') then
                FieldIndex := Ord(tfGain);
          end;

        Value := '';

        if (A.Kind = 'gnre') and (Length(Data) >= 10) and
           (NumberBE(Data,
                     8,
                     2) > 0) and (NumberBE(Data,
                                           8,
                                           2) <= UInt64(Length(ID3V1_GENRES))) then
          begin
            FieldIndex := Ord(tfGenre);
            Value := ID3V1_GENRES[Integer(NumberBE(Data,
                                                   8,
                                                   2)) - 1];
          end;

        if (FieldIndex >= 0) and (A.Kind <> 'gnre') then
          begin
            RequireTag(Length(Data) >= 8,
                       'Truncated MP4 tag data.');

            F := TRDJTagField(FieldIndex);

            if (F in [tfTrack,
                      tfDisc]) then
              begin
                RequireTag(Length(Data) >= 14,
                           'Truncated MP4 track/disc number.');

                Value := IntToStr(NumberBE(Data,
                                           10,
                                           2)) + '/' + IntToStr(NumberBE(Data,
                                                                        12,
                                                                        2));
              end
            else
              if (F = tfBPM) then
                begin
                  RequireTag(Length(Data) >= 10,
                             'Truncated MP4 BPM value.');

                  Value := IntToStr(NumberBE(Data,
                                    Length(Data) - 2,
                                    2));
                end
              else
                if (NumberBE(Data,
                             0,
                             4) = 1) then
                  Value := Utf8Text(Data,
                                    8,
                                    Length(Data) - 8)
                else
                  FieldIndex := -1;
          end;

        AddItem(ATags,
                Raw,
                FieldIndex,
                Value);

        Inc(P,
            A.Size);
      end;

  finally
    S.Free();
  end;
end;


procedure ReadMp4Container(ATags: TNativeTags;
                           const AData: TBytes;
                           const AKind: AnsiString);
var
  S: TMemoryStream;
  A: TAtom;
  Raw: TBytes;
  P: Int64;
  HaveMeta: Boolean;
  HaveUdta: Boolean;

begin

  S := TMemoryStream.Create();

  try
    PutBytes(S, AData);
    P := 0;
    HaveMeta := False;
    HaveUdta := False;

    if (AKind = 'meta') then
      begin
        RequireTag((Length(AData) >= 4) and (NumberBE(AData, 0, 4) = 0),
                   'Unsupported MP4 meta version.');
        P := 4;
      end;

    while (P < S.Size) do
      begin
        A := ReadAtom(S, P, S.Size);


        RequireTag(A.Kind <> 'mvex',
                   'Fragmented MP4 metadata is read-only.');
        S.Position := P;

        Raw := ReadBytes(S,
                         A.Size);

        if (AKind = 'moov') and (A.Kind = 'udta') then
          begin
            RequireTag(not HaveUdta,
                       'Multiple MP4 user-data containers are read-only.');

            HaveUdta := True;

            ReadMp4Container(ATags,
                             Copy(Raw,
                                  A.Header,
                                  Length(Raw) - A.Header),
                             'udta');
          end
        else
          if (AKind = 'udta') and (A.Kind = 'meta') then
            begin
              RequireTag(not HaveMeta,
                         'Multiple MP4 metadata containers are read-only.');
              HaveMeta := True;

              ReadMp4Container(ATags,
                               Copy(Raw,
                                    A.Header,
                                    Length(Raw) - A.Header),
                               'meta');
            end
          else
            if (AKind = 'meta') and (A.Kind = 'ilst') then
              ReadIlst(ATags,
                       Copy(Raw,
                            A.Header,
                            Length(Raw) - A.Header))
            else
              begin
                if (AKind = 'meta') and (A.Kind = 'hdlr') then
                  RequireTag((Length(Raw) >= A.Header + 12) and (RawText(Raw,
                                                                         A.Header + 8,
                                                                         4) = 'mdir'),
                             'This MP4 metadata handler is read-only.');

            AddOpaque(ATags,
                      Raw);
          end;

        Inc(P,
            A.Size);
      end;

  finally
    S.Free();
  end;
end;


procedure TNativeTags.ReadMp4(AStream: TStream);
var
  A: TAtom;
  P: Int64;
  HaveMoov: Boolean;

begin

  Format := tagMp4;
  P := 0;
  HaveMoov := False;

  while (P < AStream.Size) do
    begin
      A := ReadAtom(AStream, P, AStream.Size);

      RequireTag(not ((A.Kind = 'moof') or (A.Kind = 'sidx') or (A.Kind = 'mfra')),
                 'Fragmented or indexed MP4 metadata is read-only.');

      if (A.Kind = 'moov') then
        begin
          RequireTag(not HaveMoov,
                     'Multiple MP4 movie headers are read-only.');

          HaveMoov := True;
          MoovOffset := P;
          MoovSize := A.Size;

          AStream.Position := P + A.Header;
          Moov := ReadBytes(AStream,
                            A.Size - A.Header);

          ReadMp4Container(Self,
                           Moov,
                           'moov');
        end
      else
        if (A.Kind = 'mdat') then
          AddRange(Self,
                   P + A.Header,
                   A.Size - A.Header)
        else
          if not ((A.Kind = 'free') or (A.Kind = 'skip')) then
            begin
              AStream.Position := P;
              AddOpaque(Self,
                        ReadBytes(AStream,
                                  A.Size));
            end;

      Inc(P,
          A.Size);
    end;

  RequireTag(HaveMoov and (Length(Ranges) > 0),
             'MP4 movie header or media data is missing.');
end;


constructor TNativeTags.Create(const AFileName: string);
var
  S: TTagFileStream;
  Ext: string;
  I: Integer;

begin

  inherited Create();

  FileName := AFileName;
  Ext := LowerCase(TagExtension(AFileName));
  Format := tagOther;

  Reason := 'Windows metadata is available for reading; no verified preserving writer is available for this format.';

  if not ((Ext = '.mp3') or (Ext = '.flac') or (Ext = '.m4a') or (Ext = '.m4b') or (Ext = '.mp4')) then
    Exit;

  S := TTagFileStream.Create(AFileName,
                             fmOpenRead or fmShareDenyWrite);

  try
    try
      if (Ext = '.mp3') then
        ReadMp3(S)
      else
        if (Ext = '.flac') then
          ReadFlac(S)
        else
          ReadMp4(S);

      if (Format in [tagMp3, tagFlac]) then
        AddRange(Self, AudioOffset, AudioSize);

      if (Format = tagFlac) then
        begin
          AddOpaque(Self,
                    Vendor);

          for I := 0 to High(Blocks) do
            if (Blocks[I].Kind <> 4) then
              AddOpaque(Self,
                        Blocks[I].Data);
        end;

      Editable := True;
      Reason := 'File tags loaded. Only changed fields are written; artwork and other metadata are preserved.';

    except
      on E: Exception do
        begin
          Editable := False;
          Reason := E.Message;
        end;
    end;
  finally
    S.Free();
  end;
end;


procedure CopyRange(AInput: TStream;
                    AOutput: TStream;
                    const AOffset: Int64;
                    const ACount: Int64);
var
  Buffer: array[0..65535] of Byte;
  Remaining: Int64;
  N: Integer;

begin

  RequireTag((AOffset >= 0) and (ACount >= 0) and (AOffset <= AInput.Size - ACount),
             'Invalid media-data range.');

  AInput.Position := AOffset;
  Remaining := ACount;

  while (Remaining > 0) do
    begin
      N := Integer(Min(Remaining,
                   Int64(SizeOf(Buffer))));

      AInput.ReadBuffer(Buffer,
                        N);

      AOutput.WriteBuffer(Buffer,
                          N);

      Dec(Remaining,
          N);
    end;
end;


function OldValue(ATags: TNativeTags;
                  const AField: TRDJTagField): string;
var
  I: Integer;

begin

  Result := ATags.Values[AField];

  for I := 0 to High(ATags.Items) do
    if (ATags.Items[I].Field = Ord(AField)) then
      begin
        if (AField <> tfYear) then
          Exit(ATags.Items[I].Value);

        if (Length(ATags.Items[I].Value) > Length(Result)) then
          Result := ATags.Items[I].Value;
      end;
end;


function SuffixValue(ATags: TNativeTags;
                     const AField: TRDJTagField;
                     const AValue: string): string;
var
  Old: string;
  P: Integer;

begin

  Result := AValue;
  Old := OldValue(ATags, AField);

  if (AField in [tfTrack, tfDisc]) then
    begin
      P := Pos('/',
               Old);

      if (P > 0) then
        begin
          if (Result = '') then
            Result := '0';

          Result := Result + Copy(Old,
                                  P,
                                  MaxInt);
        end;
    end
  else if (AField = tfYear) and (AValue <> '') and (Length(Old) > 4) then
    begin
      while (Length(Result) < 4) do
        Result := '0' + Result;

      Result := Result + Copy(Old,
                              5,
                              MaxInt);
    end;
end;


function UnicodeId3(const AText: string): TBytes;
var
  S: TMemoryStream;
  Data: TBytes;

begin

  S := TMemoryStream.Create();

  try
    PutNumber(S,
              $FFFE,
              2);

    Data := TEncoding.Unicode.GetBytes(AText);
    PutBytes(S,
             Data);

    Result := StreamBytes(S);

  finally
    S.Free();
  end;
end;


function NewId3Item(ATags: TNativeTags;
                    const AField: TRDJTagField;
                    const AValue: string): TBytes;
var
  Body: TMemoryStream;
  Frame: TMemoryStream;
  Data: TBytes;
  Key: AnsiString;
  Lang: AnsiString;
  Text: string;
  I: Integer;

begin

  Result := nil;
  Text := SuffixValue(ATags,
                      AField,
                      AValue);

  if (Text = '') then
    Exit;

  Body := TMemoryStream.Create();
  Frame := TMemoryStream.Create();

  try
    PutNumber(Body,
              1,
              1);

    if (AField = tfComment) then
      begin
        Lang := 'eng';

        for I := 0 to High(ATags.Items) do
          if (ATags.Items[I].Field = Ord(tfComment)) then
            begin
              Lang := RawText(ATags.Items[I].Raw,
                              11,
                              3);
              Break;
            end;

        Body.WriteBuffer(Lang[1],
                         3);

        PutBytes(Body,
                 UnicodeId3(''));
        PutNumber(Body,
                  0,
                  2);
      end
    else
      if (AField = tfGain) then
        begin
          PutBytes(Body,
                   UnicodeId3('REPLAYGAIN_TRACK_GAIN'));

          PutNumber(Body,
                    0,
                    2);

          Text := Text + ' dB';
        end;

    PutBytes(Body, UnicodeId3(Text));
    Data := StreamBytes(Body);
    Key := CId3Keys[AField];

    if (AField = tfYear) and (ATags.Version = 4) then
      Key := 'TDRC';

    Frame.WriteBuffer(Key[1], 4);

    if (ATags.Version = 4) then
      PutId3Size(Frame,
                 Length(Data))
    else
      PutNumber(Frame,
                Length(Data),
                4);

    PutNumber(Frame,
              0,
              2);

    PutBytes(Frame,
             Data);

    Result := StreamBytes(Frame);

  finally
    Frame.Free();
    Body.Free();
  end;
end;


function NewFlacItem(ATags: TNativeTags;
                     const AField: TRDJTagField;
                     const AValue: string): TBytes;
var
  Text: string;

begin

  Result := nil;
  Text := SuffixValue(ATags,
                      AField,
                      AValue);

  if (Text = '') then
    Exit;

  if (AField = tfGain) then
    Text := Text + ' dB';

  Result := TEncoding.UTF8.GetBytes(CFlacKeys[AField] + '=' + Text);
end;


function NewMp4Item(ATags: TNativeTags;
                    const AField: TRDJTagField;
                    const AValue: string): TBytes;
var
  Data: TBytes;
  Existing: TBytes;
  Children: TMemoryStream;
  Body: TMemoryStream;
  S: TMemoryStream;
  Root: TAtom;
  A: TAtom;
  I: Integer;
  N: Integer;
  P: Int64;
  Mean: string;
  Name: string;
  Text: string;

begin

  Result := nil;
  Existing := nil;

  for I := 0 to High(ATags.Items) do
    if (ATags.Items[I].Field = Ord(AField)) then
      begin
        Existing := ATags.Items[I].Raw;
        Break;
      end;

  Data := nil;

  if (AField in [tfTrack, tfDisc]) then
    begin
      if (Length(Existing) > 0) then
        Data := Mp4Data(Existing,
                        Mean,
                        Name);

      if (Length(Data) < 14) then
        SetLength(Data,
                  16)
      else
        Data := Copy(Data,
                     0,
                     Length(Data));

      N := StrToIntDef(AValue,
                       0);

      Data[10] := Byte(N shr 8);
      Data[11] := Byte(N);

      if (AValue = '') and (NumberBE(Data,
                                     12,
                                     2) = 0) then
        Exit;
    end
  else
    begin
      if (AValue = '') then
        Exit;

      // Create a memorystream
      Body := TMemoryStream.Create();

      try
        if (AField = tfBPM) then
          begin
            PutNumber(Body,
                      21,
                      4);

            PutNumber(Body,
                      0,
                      4);

            PutNumber(Body,
                      StrToInt(AValue),
                      2);
          end
        else
          begin
            PutNumber(Body,
                      1,
                      4);

            PutNumber(Body,
                      0,
                      4);

            Text := SuffixValue(ATags,
                                AField,
                                AValue);

            if (AField = tfGain) then
              Text := Text + ' dB';

            PutBytes(Body,
                     TEncoding.UTF8.GetBytes(Text));
          end;

        Data := StreamBytes(Body);

      finally
        Body.Free();
      end;
    end;

  Children := TMemoryStream.Create();
  S := TMemoryStream.Create();

  try
    if (Length(Existing) > 0) then
      begin
        PutBytes(S,
                 Existing);

        Root := ReadAtom(S,
                         0,
                         S.Size);

        P := Root.Header;

        while (P < S.Size) do
          begin
            A := ReadAtom(S,
                          P,
                          S.Size);

            if (A.Kind <> 'data') then
              CopyRange(S,
                        Children,
                        P,
                        A.Size);

            Inc(P,
                A.Size);
          end;
      end
    else
      if (AField in [tfKey, tfGain]) then
        begin
          Body := TMemoryStream.Create();

          try
            PutNumber(Body,
                      0,
                      4);

            PutBytes(Body,
                     TEncoding.UTF8.GetBytes('com.apple.iTunes'));

            PutBytes(Children,
                     AtomBytes('mean',
                               StreamBytes(Body)));
            Body.Clear();

            PutNumber(Body,
                      0,
                      4);

          Text := 'INITIALKEY';

          if (AField = tfGain) then
            Text := 'REPLAYGAIN_TRACK_GAIN';

          PutBytes(Body,
                   TEncoding.UTF8.GetBytes(Text));

          PutBytes(Children,
                   AtomBytes('name',
                             StreamBytes(Body)));

        finally
          Body.Free();
        end;

      end;

    PutBytes(Children,
             AtomBytes('data',
                       Data));

    Result := AtomBytes(CMp4Keys[AField],
                        StreamBytes(Children));

  finally
    S.Free();
    Children.Free();
  end;
end;


function ChangedItem(ATags: TNativeTags;
                     const AField: TRDJTagField;
                     const AValues: TRDJTagValues): TBytes;
begin

  case ATags.Format of
    tagMp3: Result := NewId3Item(ATags,
                                 AField,
                                 AValues[AField]);

    tagFlac: Result := NewFlacItem(ATags,
                                   AField,
                                   AValues[AField]);

    tagMp4: Result := NewMp4Item(ATags,
                                 AField,
                                 AValues[AField]);
  else
    Result := nil;
  end;
end;


function MergedItems(ATags: TNativeTags;
                     const AValues: TRDJTagValues;
                     const AChanged: TRDJTagFields): TTagItems;
var
  Done: TRDJTagFields;
  F: TRDJTagField;
  I: Integer;
  N: Integer;
  Raw: TBytes;
  Item: TTagItem;

begin

  Result := nil;
  Done := [];

  for I := 0 to High(ATags.Items) do
    begin
      Item := ATags.Items[I];

      if (Item.Field >= 0) and (TRDJTagField(Item.Field) in AChanged) then
        begin
          F := TRDJTagField(Item.Field);

          if (F in Done) then
            Continue;

          Include(Done,
                  F);

          Item.Raw := ChangedItem(ATags,
                                  F,
                                  AValues);
        end;

      if (Length(Item.Raw) > 0) then
        begin
          N := Length(Result);

          SetLength(Result,
                    N + 1);
          Result[N] := Item;
        end;
    end;

  for F := Low(F) to High(F) do
    if (F in AChanged) and not (F in Done) then
      begin
        Raw := ChangedItem(ATags,
                           F,
                           AValues);

        if (Length(Raw) > 0) then
          begin
            N := Length(Result);

            SetLength(Result,
                      N + 1);

            Result[N].Raw := Raw;
            Result[N].Field := Ord(F);
          end;
      end;
end;


function RebuildContainer(const AData: TBytes;
                          const AKind: AnsiString;
                          const AIlst: TBytes): TBytes;
var
  S: TMemoryStream;
  Output: TMemoryStream;
  A: TAtom;
  P: Int64;
  Found: Boolean;
  ChildKind: AnsiString;
  Raw: TBytes;
  Flags: TBytes;
  Handler: TMemoryStream;

begin

  S := TMemoryStream.Create();
  Output := TMemoryStream.Create();

  try
    PutBytes(S, AData);
    P := 0;
    Found := False;
    ChildKind := 'udta';

    if (AKind = 'udta') then
      ChildKind := 'meta'
    else
      if (AKind = 'meta') then
        begin
          ChildKind := 'ilst';

          SetLength(Flags,
                    4);

          if (S.Size > 0) then
            begin
              S.Position := 0;
              Flags := ReadBytes(S,
                                 4);
            end;

          PutBytes(Output,
                   Flags);

          P := Min(Int64(4),
                   S.Size);

          if (S.Size = 0) then
            begin
              Handler := TMemoryStream.Create();

              try
                PutNumber(Handler,
                          0,
                          8);  // 8!

                Raw := TEncoding.ASCII.GetBytes('mdir');

                PutBytes(Handler,
                         Raw);

                PutNumber(Handler,
                          0,
                          8);

                PutNumber(Handler,
                          0,
                          4);

                PutNumber(Handler,
                          0,
                          1);

                PutBytes(Output,
                         AtomBytes('hdlr',
                                   StreamBytes(Handler)));

              finally
                Handler.Free();
              end;
            end;
      end;

    while (P < S.Size) do
      begin
        A := ReadAtom(S,
                      P,
                      S.Size);

        if (A.Kind = ChildKind) then
          begin
            RequireTag(not Found,
                       'Duplicate MP4 metadata containers.');
            Found := True;

            if (ChildKind = 'ilst') then
              Raw := AIlst
            else
              begin
                S.Position := P + A.Header;

                Raw := ReadBytes(S,
                                 A.Size - A.Header);

                Raw := RebuildContainer(Raw,
                                        ChildKind,
                                        AIlst);
              end;

            PutBytes(Output,
                     AtomBytes(ChildKind,
                               Raw));
          end
        else
          CopyRange(S,
                    Output,
                    P,
                    A.Size);

        Inc(P,
            A.Size);
      end;

    if not Found then
      begin
        if (ChildKind = 'ilst') then
          Raw := AIlst
        else
          Raw := RebuildContainer(nil,
                                  ChildKind,
                                  AIlst);

        PutBytes(Output,
                 AtomBytes(ChildKind,
                           Raw));
      end;

    Result := StreamBytes(Output);

  finally
    Output.Free();
    S.Free();
  end;
end;


procedure PatchV1(var AData: TBytes;
                  const AValues: TRDJTagValues;
                  const AChanged: TRDJTagFields);
var
  F: TRDJTagField;
  I: Integer;
  Offset: Integer;
  Count: Integer;
  Text: string;
  C: WideChar;
  GenreIndex: Integer;

begin

  if (Length(AData) = 0) then
    Exit;

  AData := Copy(AData,
                0,
                Length(AData));

  for F := Low(F) to High(F) do
    if (F in AChanged) then
      begin
        Offset := -1;
        Count := 0;

        case F of
          tfTitle, tfArtist, tfAlbum: begin
                                        Offset := 3 + Ord(F) * 30;
                                        Count := 30;
                                      end;

          tfYear: begin
                    Offset := 93;
                    Count := 4;
                  end;

          tfComment: begin
                       Offset := 97;
                       Count := 30 - 2 * Ord(AData[125] = 0);
                     end;

          tfTrack: if (AData[125] = 0) then
                     begin
                       Offset := 126;
                       Count := 1;
                     end;
        end;  // case

        if (F = tfGenre) then
          begin
            AData[127] := 255;

            for GenreIndex := Low(ID3V1_GENRES) to High(ID3V1_GENRES) do
              if TagSameText(AValues[F],
                             ID3V1_GENRES[GenreIndex]) then
                begin
                  AData[127] := Byte(GenreIndex);
                  Break;
                end;
          end;

        if (Offset >= 0) then
          begin
            Text := AValues[F];

            for I := 0 to Count - 1 do
              begin
                AData[Offset + I] := 0;

                if (I < Length(Text)) then
                  begin
                    C := Text[I + 1];

                    if (Ord(C) <= 255) then
                      AData[Offset + I] := Byte(Ord(C));
                  end;
              end;

            if (F = tfTrack) then
              begin
                AData[126] := 0;

                if (StrToIntDef(Text, 0) <= 255) then
                  AData[126] := Byte(StrToIntDef(Text, 0));
              end;
          end;
      end;
end;


procedure TNativeTags.WriteCopy(const AFileName: string;
                                const AValues: TRDJTagValues;
                                const AChanged: TRDJTagFields);
var
  Source: TTagFileStream;
  Output: TTagFileStream;
  Body: TMemoryStream;
  Comments: TMemoryStream;
  Merged: TTagItems;
  Changed: TRDJTagFields;
  Seed: TRDJTagValues;
  Data: TBytes;
  Trailer: TBytes;
  VendorData: TBytes;
  I: Integer;
  F: TRDJTagField;
  Inserted: Boolean;
  HeaderByte: Byte;

begin

  RequireTag(Editable, Reason);
  Changed := AChanged;
  Seed := AValues;

  if (Format = tagMp3) and (AudioOffset = 0) then
    for F := Low(F) to High(F) do
      if (F in Present) and not (F in Changed) then
        begin
          Include(Changed,
                  F);

          Seed[F] := Values[F];
        end;

  Merged := MergedItems(Self,
                        Seed,
                        Changed);

  Source := TTagFileStream.Create(FileName,
                                  fmOpenRead or fmShareDenyWrite);

  try

    Output := TTagFileStream.Create(AFileName,
                                    fmCreate);

    try
      Body := TMemoryStream.Create();

      try
        case Format of
          tagMp3: begin
                   for I := 0 to High(Merged) do
                     PutBytes(Body,
                              Merged[I].Raw);

                     Data := TEncoding.ASCII.GetBytes('ID3');
                     PutBytes(Output,
                              Data);

                     PutNumber(Output,
                               Version,
                               1);

                     PutNumber(Output,
                               0,
                               2);

                     PutId3Size(Output,
                                Integer(Body.Size));

                     PutBytes(Output,
                              StreamBytes(Body));

                     CopyRange(Source,
                               Output,
                               AudioOffset,
                               AudioSize);

                     Trailer := V1;

                     PatchV1(Trailer,
                             AValues,
                             AChanged);
                     PutBytes(Output,
                              Trailer);
                   end;

          tagFlac: begin
                     VendorData := Vendor;

                     if (Length(Blocks) = 0) then
                       VendorData := TEncoding.UTF8.GetBytes('RDJ Pro');

                     Comments := TMemoryStream.Create();

                     try
                       PutNumber(Comments,
                                 Length(VendorData),
                                 4,
                                 True);

                       PutBytes(Comments,
                                VendorData);

                       PutNumber(Comments,
                                 Length(Merged),
                                 4,
                                 True);

                       for I := 0 to High(Merged) do
                         begin
                           PutNumber(Comments,
                                     Length(Merged[I].Raw),
                                     4,
                                     True);

                           PutBytes(Comments,
                                    Merged[I].Raw);
                         end;

                       Data := StreamBytes(Comments);
                     finally
                       Comments.Free();
                     end;

                     RequireTag(Length(Data) <= $FFFFFF,
                                'FLAC comments exceed the format limit.');

                     PutBytes(Output,
                              TEncoding.ASCII.GetBytes('fLaC'));

                     Inserted := False;

                     for I := 0 to High(Blocks) do
                      begin
                         HeaderByte := Blocks[I].Kind;

                         if (HeaderByte = 4) then
                           begin
                             PutNumber(Output,
                                       4 or ($80 * Ord(I = High(Blocks))),
                                       1);

                             PutNumber(Output,
                                       Length(Data),
                                       3);

                             PutBytes(Output,
                                      Data);
                             Inserted := True;
                           end
                         else
                           begin
                             if (I = High(Blocks)) and Inserted then
                               HeaderByte := HeaderByte or $80;

                             PutNumber(Output,
                                       HeaderByte,
                                       1);

                             PutNumber(Output,
                                       Length(Blocks[I].Data),
                                       3);

                             PutBytes(Output,
                                      Blocks[I].Data);
                           end;
                       end;

                     if not Inserted then
                       begin
                         PutNumber(Output,
                                   $84,
                                   1);

                         PutNumber(Output,
                                   Length(Data),
                                   3);

                         PutBytes(Output,
                                  Data);
                      end;

                     CopyRange(Source, Output, AudioOffset, AudioSize);
                   end;

          tagMp4: begin
                    for I := 0 to High(Merged) do
                      PutBytes(Body, Merged[I].Raw);

                    Data := AtomBytes('moov',
                                      RebuildContainer(Moov,
                                                       'moov',
                                                       StreamBytes(Body)));

                    if (MoovOffset + MoovSize = Source.Size) then
                      begin
                        CopyRange(Source,
                                  Output,
                                  0,
                                  MoovOffset);

                        PutBytes(Output,
                                 Data);
                      end
                    else
                      begin

                        // Media chunk offsets remain valid: keep every original byte
                        // position and append the replacement movie header.
                        CopyRange(Source,
                                  Output,
                                  0,
                                  Source.Size);

                        Output.Position := MoovOffset + 4;

                        PutBytes(Output,
                                 TEncoding.ASCII.GetBytes('free'));

                        Output.Position := Output.Size;

                        PutBytes(Output, Data);
                      end;
                  end;
        end;  //case

      finally
        Body.Free();
      end;

    finally
      Output.Free();
    end;

  finally
    Source.Free();
  end;
end;


function TNativeTags.Preserved(const AOther: TNativeTags;
                               const AChanged: TRDJTagFields): Boolean;
var
  I: Integer;
  J: Integer;
  Found: Boolean;
  Used: array of Boolean;
  F: TRDJTagField;

begin

  Result := False;

  if not AOther.Editable or (Format <> AOther.Format) then
    Exit;

  for F := Low(F) to High(F) do
    if not (F in AChanged) and (Values[F] <> AOther.Values[F]) then
      Exit;

  SetLength(Used,
            Length(AOther.Items));

  for I := 0 to High(Items) do
    if (Items[I].Field < 0) or not (TRDJTagField(Items[I].Field) in AChanged) then
      begin
        Found := False;

        for J := 0 to High(AOther.Items) do
          if not Used[J] and BytesEqual(Items[I].Raw,
                                        AOther.Items[J].Raw) then
            begin
              Used[J] := True;
              Found := True;
              Break;
            end;

        if not Found then
          Exit;
      end;

  SetLength(Used,
            0);

  SetLength(Used,
            Length(AOther.Opaque));

  for I := 0 to High(Opaque) do
    begin
      Found := False;

      for J := 0 to High(AOther.Opaque) do
        if not Used[J] and BytesEqual(Opaque[I],
                                      AOther.Opaque[J]) then
          begin
            Used[J] := True;
            Found := True;
            Break;
          end;

      if not Found then
        Exit;
    end;

  Result := True;
end;


function PropertyValue(AStore: IPropertyStore;
                       const AName: string): string;
var
  Key: PROPERTYKEY;
  Value: PROPVARIANT;
  Text: PWideChar;

begin

  Result := '';

  if (AName = '') or not Assigned(AStore) then
    Exit;

  if FAILED(PSGetPropertyKeyFromName(PWideChar(AName),
                                     Key)) then
    Exit;

  FillChar(Value,
           SizeOf(Value),
           0);

  Text := nil;

  try
    if SUCCEEDED(AStore.GetValue(Key, Value)) and (Value.vt <> 0) and
       SUCCEEDED(PropVariantToStringAlloc(Value, Text)) then
      Result := string(Text);

  finally
    CoTaskMemFree(Text);

    WinApi.ActiveX.PropIdl.PropVariantClear(Value);
  end;
end;


procedure ReadWindowsValues(const AFileName: string;
                            var AValues: TRDJTagValues);
var
  Source: IMFMediaSource;
  Store: IPropertyStore;
  F: TRDJTagField;
  Text: string;

begin

  Source := nil;
  Store := nil;
  try
    if SUCCEEDED(CreateObjectFromUrl(WideString(AFileName),
                                     Source)) then
      MFGetService(Source,
                   MF_PROPERTY_HANDLER_SERVICE,
                   IPropertyStore,
                   Pointer(Store));

    for F := Low(F) to High(F) do
      begin
        Text := PropertyValue(Store,
                              CPropertyNames[F]);

        if (Text <> '') then
          AValues[F] := CanonicalValue(F,
                                       Text);
      end;

  finally
    Store := nil;

    if Assigned(Source) then
      Source.Shutdown();

    Source := nil;
  end;

  if SUCCEEDED(ShellTagStore(PWideChar(AFileName),
                             nil,
                             $1,
                             IPropertyStore,
                             Store)) then
    for F := Low(F) to High(F) do
      if (AValues[F] = '') then
        begin
          Text := PropertyValue(Store,
                                CPropertyNames[F]);

          if (Text <> '') then
            AValues[F] := CanonicalValue(F,
                                         Text);
        end;
end;


function TryWindowsWrite(const AFileName: string;
                         const AValues: TRDJTagValues;
                         const AChanged: TRDJTagFields): Boolean;
var
  hr: HRESULT;
  Store: IPropertyStore;
  Caps: IPropertyStoreCapabilities;
  Key: PROPERTYKEY;
  Value: PROPVARIANT;
  F: TRDJTagField;

begin

  Result := False;

  hr := ShellTagStore(PWideChar(AFileName),
                      nil,
                      $3,
                      IPropertyStore,
                      Store);
 if Failed(hr) or not Supports(Store,
                               IPropertyStoreCapabilities,
                               Caps) then

    Exit;

  // Probe every changed field before setting any value on the temporary file.
  for F := Low(F) to High(F) do
    if (F in AChanged) then
      begin
        hr := PSGetPropertyKeyFromName(PWideChar(CPropertyNames[F]),
                                       Key);

        if (CPropertyNames[F] = '') or Failed(hr) or (Caps.IsPropertyWritable(Key) <> S_OK) then
          Exit;
      end;


  for F := Low(F) to High(F) do
    if (F in AChanged) then
      begin

        hr := PSGetPropertyKeyFromName(PWideChar(CPropertyNames[F]),
                                           Key);
        if Failed(hr) then
          Exit;

        FillChar(Value,
                 SizeOf(Value),
                 0);

        try
          if (AValues[F] <> '') then
            begin
              hr := InitPropVariantFromString(PWideChar(AValues[F]),
                                              Value);
              if Failed(hr) then
                Exit;

              hr := CoerceTagValue(Key,
                                   Value);
              if Failed(hr) then
                Exit;
            end;

          hr := Store.SetValue(Key,
                               Value);
          if Failed(hr) then
            Exit;


        finally
          WinApi.ActiveX.PropIdl.PropVariantClear(Value);
        end;
      end;

  Result := Store.Commit() = S_OK;
end;


function OpenIdentity(const AFileName: string;
                      out AInfo: TByHandleFileInformation): THandle;
begin

  FillChar(AInfo,
           SizeOf(AInfo),
           0);

  Result := CreateFileW(PWideChar(AFileName),
                        GENERIC_READ,
                        FILE_SHARE_READ or FILE_SHARE_DELETE,
                        nil,
                        OPEN_EXISTING,
                        FILE_ATTRIBUTE_NORMAL,
                        0);

  if (Result <> INVALID_HANDLE_VALUE) and not GetFileInformationByHandle(Result,
                                                                         AInfo) then
    begin
      CloseHandle(Result);
      Result := INVALID_HANDLE_VALUE;
    end;
end;


function EqualMedia(const AFile1: string;
                    const AFile2: string;
                    ABefore: TNativeTags;
                    AAfter: TNativeTags): Boolean;
var
  A: TTagFileStream;
  B: TTagFileStream;
  Buffer1: array[0..65535] of Byte;
  Buffer2: array[0..65535] of Byte;
  I: Integer;
  N: Integer;
  Remaining: Int64;

begin

  Result := False;

  if (Length(ABefore.Ranges) <> Length(AAfter.Ranges)) then
    Exit;

  A := TTagFileStream.Create(AFile1,
                             fmOpenRead or fmShareDenyWrite);

  try
    B := TTagFileStream.Create(AFile2, fmOpenRead or fmShareDenyWrite);
    try
      for I := 0 to High(ABefore.Ranges) do
        begin
          if (ABefore.Ranges[I].Size <> AAfter.Ranges[I].Size) then
            Exit;

          A.Position := ABefore.Ranges[I].Offset;
          B.Position := AAfter.Ranges[I].Offset;
          Remaining := ABefore.Ranges[I].Size;

          while (Remaining > 0) do
            begin
              N := Integer(Min(Remaining,
                               Int64(SizeOf(Buffer1))));

              A.ReadBuffer(Buffer1,
                           N);

              B.ReadBuffer(Buffer2,
                           N);

              if not CompareMem(@Buffer1[0],
                                @Buffer2[0],
                                N) then
                Exit;

              Dec(Remaining,
                  N);
            end;
        end;

      Result := True;

    finally
      B.Free();
    end;

  finally
    A.Free();
  end;
end;


function VerifyCopy(const AOriginal: string;
                    const ACopy: string;
                    ABefore: TNativeTags;
                    const AValues: TRDJTagValues;
                    const AChanged: TRDJTagFields;
                    out AAfter: TNativeTags): Boolean;
var
  F: TRDJTagField;

begin

  Result := False;
  AAfter := TNativeTags.Create(ACopy);

  if not ABefore.Preserved(AAfter,
                           AChanged) then
    Exit;

  for F := Low(F) to High(F) do
    if (F in AChanged) and (CanonicalValue(F,
                                           AValues[F]) <> CanonicalValue(F,
                                                                         AAfter.Values[F])) then
      Exit;

  Result := EqualMedia(AOriginal,
                       ACopy,
                       ABefore,
                       AAfter);
end;


function ValidChanges(const AFormat: TTagFormat;
                      const AValues: TRDJTagValues;
                      const AChanged: TRDJTagFields;
                      out AError: string): Boolean;
var
  F: TRDJTagField;
  N: Int64;
  V: Double;
  Settings: TFormatSettings;
  Text: string;

begin

  Result := False;
  Settings := TFormatSettings.Create();
  Settings.DecimalSeparator := '.';
  Settings.ThousandSeparator := #0;

  for F := Low(F) to High(F) do
    if (F in AChanged) and (AValues[F] <> '') then
      begin
        if (F in [tfYear, tfTrack, tfDisc]) then
          begin
            if not TryStrToInt64(AValues[F],
                                 N) or (N < 0) or ((F = tfYear) and (N > 9999)) or
                                                  ((F <> tfYear) and (N > 65535)) then
              begin
                AError := CFieldNames[F] + ': enter a whole number from 0 to 65535 (year: 0 to 9999), or leave it empty.';
                Exit;
              end;
          end
        else
          if (F in [tfBPM,
                    tfGain]) then
            begin
              Text := TagReplace(AValues[F],
                                 ',',
                                 '.');

            if not TryStrToFloat(Text,
                                 V, Settings) or IsNan(V) or IsInfinite(V) or ((F = tfBPM) and (V < 0)) then
              begin
                AError := CFieldNames[F] + ': enter a valid number, or leave it empty.';
                Exit;
              end;

            if (F = tfBPM) and (AFormat = tagMp4) and ((V > 65535) or (Frac(V) <> 0)) then
              begin
                AError := 'MP4 BPM must be a whole number from 0 to 65535.';
                Exit;
              end;
          end;
      end;

  AError := '';
  Result := True;
end;


constructor TRDJTagDocument.Create(const AFileName: string);
var
  Native: TNativeTags;
  F: TRDJTagField;
  Info: TByHandleFileInformation;
  Handle: THandle;

begin

  inherited Create();

  FFileName := TagFullPath(AFileName);
  Handle := OpenIdentity(FFileName, Info);
  RequireTag(Handle <> INVALID_HANDLE_VALUE,
             'Cannot open the file for metadata reading.');

  try
    FSize := (Int64(Info.nFileSizeHigh) shl 32) or Info.nFileSizeLow;
    FWriteTime := Info.ftLastWriteTime;
    FVolume := Info.dwVolumeSerialNumber;
    FIndexHigh := Info.nFileIndexHigh;
    FIndexLow := Info.nFileIndexLow;

    ReadWindowsValues(FFileName,
                      FValues);

    Native := TNativeTags.Create(FFileName);
    FData := Native;

    for F := Low(F) to High(F) do
      if (F in Native.Present) then
        FValues[F] := Native.Values[F];

    FStatus := Native.Reason;
    FWritable := [];

    if Native.Editable and ((Info.dwFileAttributes and FILE_ATTRIBUTE_READONLY) = 0) then
      FWritable := CAllTagFields
    else
      if ((Info.dwFileAttributes and FILE_ATTRIBUTE_READONLY) <> 0) then
        FStatus := 'Read-only file. Its file attributes prevent metadata saving.'
      else
        FStatus := 'Read-only: ' + FStatus;

  finally
    CloseHandle(Handle);
  end;
end;


destructor TRDJTagDocument.Destroy();
begin

  FData.Free();

  inherited Destroy();
end;


function TRDJTagDocument.Save(const AValues: TRDJTagValues;
                              out AError: string): Boolean;
var
  Changed: TRDJTagFields;
  Values: TRDJTagValues;
  F: TRDJTagField;
  Native: TNativeTags;
  After: TNativeTags;
  Info: TByHandleFileInformation;
  Current: TByHandleFileInformation;
  Guard: THandle;
  Probe: THandle;
  Id: TGUID;
  Temp: string;
  Backup: string;
  Verified: Boolean;
  TempOwned: Boolean;
  Number: Int64;

begin

  Result := False;
  AError := '';
  Changed := [];
  Values := AValues;
  Temp := '';
  Backup := '';
  After := nil;
  Guard := INVALID_HANDLE_VALUE;
  TempOwned := False;
  Native := TNativeTags(FData);

  for F := Low(F) to High(F) do
    begin
      if (Values[F] <> FValues[F]) then
        begin
          if (F in [tfYear, tfTrack, tfDisc]) then
            begin
              Values[F] := Trim(Values[F]);

              if TryStrToInt64(Values[F],
                               Number) then
                begin
                  Values[F] := IntToStr(Number);

                  if (Number = 0) then
                    Values[F] := '';
                end;
            end;

          if (F in [tfBPM, tfGain]) then
            Values[F] := TagReplace(Values[F],
                                    ',',
                                    '.');

          if (Values[F] <> FValues[F]) then
            Include(Changed,
                    F);
        end;
    end;

  if (Changed - FWritable <> []) then
    begin
      AError := 'One or more changed fields are read-only for this file.';
      Exit;
    end;

  if not ValidChanges(Native.Format,
                      Values,
                      Changed,
                      AError) then
    Exit;

  try
    try
      Guard := OpenIdentity(FFileName, Info);
      RequireTag(Guard <> INVALID_HANDLE_VALUE, 'Cannot lock the file for a safe metadata update.');

      RequireTag((Info.dwVolumeSerialNumber = FVolume) and
                 (Info.nFileIndexHigh = FIndexHigh) and (Info.nFileIndexLow = FIndexLow) and
                 (((Int64(Info.nFileSizeHigh) shl 32) or Info.nFileSizeLow) = FSize) and
                 CompareMem(@Info.ftLastWriteTime,
                            @FWriteTime, SizeOf(FWriteTime)),
                 'The file changed after the editor opened. Close and reopen the editor.');

      if (Changed = []) then
        Exit(True);

      RequireTag(CreateGUID(Id) = S_OK,
                 'Cannot create a unique metadata transaction.');

      Temp := Copy(FFileName,
                   1,
                   Length(FFileName) - Length(TagExtension(FFileName))) + '.rdj-tag-' + Copy(GUIDToString(Id),
                                                                                             2,
                                                                                             36) + TagExtension(FFileName);

      Backup := Temp + '.original';

      RequireTag(not TagFileExists(Backup),
                 'A transaction backup already exists. Retry saving.');

      RequireTag(CopyFileW(PWideChar(FFileName),
                           PWideChar(Temp),
                           True),
                 'Cannot create the temporary metadata copy.');

      TempOwned := True;
      Verified := False;

      if TryWindowsWrite(Temp,
                         Values,
                         Changed) then
        Verified := VerifyCopy(FFileName,
                               Temp,
                               Native,
                               Values,
                               Changed,
                               After);

      if not Verified then
        begin
          FreeAndNil(After);

          Native.WriteCopy(Temp,
                           Values,
                           Changed);

          Verified := VerifyCopy(FFileName,
                                 Temp,
                                 Native,
                                 Values,
                                 Changed,
                                 After);
        end;

      RequireTag(Verified,
                 'Metadata verification failed. The original file was not changed.');

      Probe := OpenIdentity(FFileName,
                            Current);
      RequireTag(Probe <> INVALID_HANDLE_VALUE,
                 'The original file is no longer available.');

      try
        RequireTag((Current.dwVolumeSerialNumber = Info.dwVolumeSerialNumber) and
                   (Current.nFileIndexHigh = Info.nFileIndexHigh) and
                   (Current.nFileIndexLow = Info.nFileIndexLow),
                   'The original file was replaced while saving. Reopen the editor.');

      finally
        CloseHandle(Probe);
      end;

      if not ReplaceTagFile(PWideChar(FFileName),
                            PWideChar(Temp),
                            PWideChar(Backup),
                            0,
                            nil,
                            nil) then
        begin
          AError := 'Cannot replace the file: ' + SysErrorMessage(GetLastError()) +
                    '. The file may be in use by a playing deck or another application.';

          if TagFileExists(Backup) then
            begin

              // Some ReplaceFile errors can occur after the old file moved.
              // Keep a recoverable original even if Windows cannot roll back.
              if MoveFileExW(PWideChar(Backup),
                             PWideChar(FFileName),
                             MOVEFILE_REPLACE_EXISTING or $8) then
                AError := AError + ' The original file was restored.'
              else
                AError := AError + ' The original is retained at: ' + Backup;
            end;

          Exit;
        end;

      Temp := '';
      FData.Free();
      FData := After;
      After := nil;
      TNativeTags(FData).FileName := FFileName;

      for F := Low(F) to High(F) do
        if (F in Changed) then
          FValues[F] := TNativeTags(FData).Values[F];

      Probe := OpenIdentity(FFileName,
                            Current);

      if (Probe <> INVALID_HANDLE_VALUE) then
        begin
          FSize := (Int64(Current.nFileSizeHigh) shl 32) or Current.nFileSizeLow;
          FWriteTime := Current.ftLastWriteTime;
          FVolume := Current.dwVolumeSerialNumber;
          FIndexHigh := Current.nFileIndexHigh;
          FIndexLow := Current.nFileIndexLow;
          CloseHandle(Probe);
        end;

      Result := True;

    except
      on E: Exception do
        AError := E.Message;
    end;

  finally
    After.Free();

    if (Guard <> INVALID_HANDLE_VALUE) then
      CloseHandle(Guard);

    if TempOwned and (Temp <> '') and TagFileExists(Temp) then
      DeleteFileW(PWideChar(Temp));

    if Result and (Backup <> '') and TagFileExists(Backup) then
      DeleteFileW(PWideChar(Backup));
  end;
end;


procedure TRDJTagDocument.ApplyToTrack(var ATrack: TRDJTrack);
begin

  ApplyToTrack(ATrack,
               CAllTagFields);
end;


procedure TRDJTagDocument.ApplyToTrack(var ATrack: TRDJTrack;
                                       const AFields: TRDJTagFields);
var
  Settings: TFormatSettings;
  F: TRDJTagField;

begin

  Settings := TFormatSettings.Create();
  Settings.DecimalSeparator := '.';
  Settings.ThousandSeparator := #0;

  for F := Low(F) to High(F) do
    if (F in AFields) then
      case F of
        tfTitle: ATrack.Title := FValues[F];
        tfArtist: ATrack.Artist := FValues[F];
        tfAlbum: ATrack.Album := FValues[F];
        tfAlbumArtist: ATrack.AlbumArtist := FValues[F];
        tfGenre: ATrack.Genre := FValues[F];
        tfComposer: ATrack.Composer := FValues[F];
        tfComment: ATrack.Comment := FValues[F];

        tfYear: ATrack.Year := StrToIntDef(FValues[F],
                                           0);
        tfTrack: ATrack.TrackNumber := StrToIntDef(FValues[F],
                                                   0);

        tfDisc: ATrack.DiscNumber := StrToIntDef(FValues[F],
                                                 0);

        tfBPM: ATrack.BPM := StrToFloatDef(TagReplace(FValues[F],
                                                      ',',
                                                      '.'),
                                                      0,
                                                      Settings);
        tfKey: ATrack.MusicalKey := FValues[F];

        tfGain: ATrack.GainDb := StrToFloatDef(TagReplace(FValues[F],
                                                          ',',
                                                          '.'),
                                                          0,
                                                          Settings);
      end;
end;


function RDJOpenTagDocument(const AFileName: string;
                            out ADocument: TRDJTagDocument;
                            out AError: string): Boolean;
begin

  ADocument := nil;
  AError := '';

  try
    ADocument := TRDJTagDocument.Create(AFileName);

  except
    on E: Exception do
      AError := E.Message;
  end;

  Result := Assigned(ADocument);
end;


function RDJTagFieldName(const AField: TRDJTagField): string;
begin

  Result := CFieldNames[AField];
end;

//--------------------- External definitions -----------------------------------


const
  Shell32Lib = 'shell32.dll';
  PropSysLib = 'propsys.dll';
  Kernel32Lib = 'kernel32.dll';

{$WARN SYMBOL_PLATFORM OFF}

  function ShellTagStore;  external Shell32Lib name 'SHGetPropertyStoreFromParsingName' {$IF COMPILERVERSION > 20.0} delayed {$ENDIF};
  function CoerceTagValue; external PropSysLib name 'PSCoerceToCanonicalValue' {$IF COMPILERVERSION > 20.0} delayed {$ENDIF};
  function ReplaceTagFile; external Kernel32Lib name 'ReplaceFileW' {$IF COMPILERVERSION > 20.0} delayed {$ENDIF};
  function FullTagPath;    external Kernel32Lib name 'GetFullPathNameW' {$IF COMPILERVERSION > 20.0} delayed {$ENDIF};

{$WARN SYMBOL_PLATFORM ON}

end.
