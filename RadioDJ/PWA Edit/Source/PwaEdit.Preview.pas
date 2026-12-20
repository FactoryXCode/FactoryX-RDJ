// FactoryX
//
// Project: FactoryX PWA Edit
// Module: PwaEdit.Preview.pas
// Kind: Delphi XE7 VCL application
// Version: 1.3.0
// Description: Complete local PWA GUI preview with isolated demo behaviour.
//
// Copyright (c) FactoryX. All rights reserved.
//==============================================================================

unit PwaEdit.Preview;

{$B-}

interface

function BuildPreviewHtml(const Input, RootPrefix, Station: string): string;
function BuildPreviewShell(const Station: string): string;

implementation

{$R PwaEdit.Preview.res}

uses
  Winapi.Windows,
  System.SysUtils,
  System.Classes,
  System.StrUtils,
  System.RegularExpressions;

function ResourceText(const Name: string): string;
var
  Stream: TResourceStream;
  Bytes: TBytes;
begin

  Stream := TResourceStream.Create(HInstance, Name, RT_RCDATA);
  try
    SetLength(Bytes, Stream.Size);
    if Length(Bytes) > 0 then
      Stream.ReadBuffer(Bytes[0], Length(Bytes));
    Result := TEncoding.UTF8.GetString(Bytes);
  finally
    Stream.Free;
  end;
end;

function AttributeText(const Text: string): string;
begin

  Result := StringReplace(Text, '&', '&amp;', [rfReplaceAll]);
  Result := StringReplace(Result, '<', '&lt;', [rfReplaceAll]);
  Result := StringReplace(Result, '>', '&gt;', [rfReplaceAll]);
  Result := StringReplace(Result, '"', '&quot;', [rfReplaceAll]);
end;

function PreviewFrames(const Input: string): string;
var
  Remaining: string;
  Match: TMatch;
  Position: Integer;
begin

  Result := '';
  Remaining := Input;
  while True do
    begin
      Match := TRegEx.Match(Remaining, '<iframe\b[^>]*>.*?</iframe\s*>', [roIgnoreCase, roSingleLine]);
      if not Match.Success then
        Break;
      Position := Pos(Match.Value, Remaining);
      Result := Result + Copy(Remaining, 1, Position - 1);
      if ContainsText(Match.Value, 'rdj_stream.html') then
        Result := Result + '<iframe id="rdjStreamFrame" title="Demo stream player" ' +
          'src="/stream/rdj_stream.html?embed=1" sandbox="allow-scripts allow-same-origin"></iframe>'
      else
        Result := Result + '<div class="preview-embedded-content">Embedded content (local preview)</div>';
      Delete(Remaining, 1, Position + Length(Match.Value) - 1);
    end;
  Result := Result + Remaining;
end;

function PreviewMedia(const Input: string): string;
var
  Remaining: string;
  Match: TMatch;
  Tag: string;
  Position: Integer;
begin

  Result := '';
  Remaining := Input;
  while True do
    begin
      Match := TRegEx.Match(Remaining, '<(?:audio|video)\b[^>]*>', [roIgnoreCase]);
      if not Match.Success then
        Break;
      Position := Pos(Match.Value, Remaining);
      Tag := TRegEx.Replace(Match.Value, '\s+(?:src|autoplay)\b(?:\s*=\s*("[^"]*"|''[^'']*''|[^\s>]+))?', '', [roIgnoreCase]);
      Result := Result + Copy(Remaining, 1, Position - 1) + Tag;
      Delete(Remaining, 1, Position + Length(Match.Value) - 1);
    end;
  Result := Result + Remaining;
end;

function BuildPreviewHtml(const Input, RootPrefix, Station: string): string;
var
  Html: string;
  Policy: string;
  Runtime: string;
begin

  Html := TRegEx.Replace(Input, '<script\b[^>]*>.*?</script\s*>', '', [roIgnoreCase, roSingleLine]);
  Html := TRegEx.Replace(Html, '\s+on[a-z]+\s*=\s*("[^"]*"|''[^'']*''|[^\s>]+)', '', [roIgnoreCase]);
  Html := TRegEx.Replace(Html, '<base\b[^>]*>', '', [roIgnoreCase]);
  Html := TRegEx.Replace(Html, '<source\b[^>]*>|<track\b[^>]*>|<embed\b[^>]*>', '', [roIgnoreCase]);
  Html := TRegEx.Replace(Html, '<object\b[^>]*>.*?</object\s*>', '', [roIgnoreCase, roSingleLine]);
  Html := PreviewMedia(PreviewFrames(Html));
  // Resolve root-relative assets from each page, including the nested stream player.
  Html := TRegEx.Replace(Html, '((?:src|href|poster)\s*=\s*["''])/',
                           '$1' + RootPrefix, [roIgnoreCase]);
  Html := TRegEx.Replace(Html, '(url\(\s*["'']?)/', '$1' + RootPrefix, [roIgnoreCase]);
  Html := TRegEx.Replace(Html, '<html\b', '<html data-fx-preview-root="' + AttributeText(RootPrefix) +
    '" data-fx-preview-station="' + StringReplace(AttributeText(Station), '$', '$$', [rfReplaceAll]) + '"', [roIgnoreCase]);
  Policy := '<meta http-equiv="Content-Security-Policy" content="default-src ''none''; ' +
    'img-src ''self'' file: data: blob:; style-src ''self'' file: ''unsafe-inline''; font-src ''self'' file: data:; ' +
    'script-src ''nonce-factoryxpreviewruntime''; media-src blob:; frame-src ''self'' file:; ' +
    'connect-src ''self''; object-src ''none''; base-uri ''none''; form-action ''none''">';
  Html := TRegEx.Replace(Html, '<head\b[^>]*>', '$0' + Policy, [roIgnoreCase]);
  Runtime := '<script nonce="factoryxpreviewruntime" data-factoryx-preview="runtime">' +
             ResourceText('PWA_PREVIEW_PAGE_JS') + '</script>';
  if ContainsText(Html, '</body>') then
    Html := TRegEx.Replace(Html, '</body>', StringReplace(Runtime, '$', '$$', [rfReplaceAll]) + '</body>', [roIgnoreCase])
  else
    Html := Html + Runtime;
  Result := Html;
end;

function BuildPreviewShell(const Station: string): string;
begin

  Result := StringReplace(ResourceText('PWA_PREVIEW_SHELL'), '{{STATION}}',
                            AttributeText(Station), [rfReplaceAll]);
end;

end.

