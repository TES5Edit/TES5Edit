{******************************************************************************

  This Source Code Form is subject to the terms of the Mozilla Public License,
  v. 2.0. If a copy of the MPL was not distributed with this file, You can obtain
  one at https://mozilla.org/MPL/2.0/.

*******************************************************************************}

unit wbResourceElements;

{$I wbDefines.inc}

interface

uses
  wbInterface;

function wbCreateResourceElement(aContext: TwbGameContext; const aResource: IwbResource; const aName, aOrigin: string): IwbElement;

implementation

uses
  Winapi.Windows,

  System.SysUtils,

  wbDataFormat,
  wbDataFormatMaterial,
  wbDataFormatMisc,
  wbDataFormatNif,
  wbHash,
  wbImplementation;

const
  cLongList  = 100;
  cLongText  = 5000;
  cTooLarge  = 256 * 1024 * 1024;
  cTextTypes : array[0..13] of string = ('.txt', '.ini', '.json', '.xml', '.psc', '.pas', '.csv', '.log', '.cfg', '.toml', '.yaml', '.md', '.html', '.htm');

type
  TwbFactSource = class(TwbElementSource)
  private
    fsName       : string;
    fsValue      : string;
    fsIsCompared : Boolean;
  public
    constructor Create(const aName, aValue: string; aIsCompared: Boolean = True);
    function Name: string; override; final;
    function Value: string; override; final;
    function SortKey(aExtended: Boolean): string; override; final;
    function ElementType: TwbElementType; override; final;
  end;

  TwbFormatSource = class(TwbElementSource)
  private
    fsFormat  : TdfElement;
    fsName    : string;
    fsSummary : string;
    function IsLongList: Boolean;
    function IsLongData: Boolean;
    function IsValue: Boolean;
    function Summary: string;
  public
    constructor Create(aFormat: TdfElement; const aName: string = '');
    function Name: string; override; final;
    function Value: string; override; final;
    function SortKey(aExtended: Boolean): string; override; final;
    function RawData: string; override; final;
    function ElementType: TwbElementType; override; final;
    function IsAlignable: Boolean; override; final;
    function IsShown: Boolean; override; final;
    function Members: TArray<TwbElementSource>; override; final;
  end;

  TwbResourceSource = class(TwbElementSource)
  private
    rsName       : string;
    rsOrigin     : string;
    rsSize       : string;
    rsStoredSize : string;
    rsDate       : string;
    rsChecksum   : string;
    rsFormat     : TdfElement;
    rsLines      : TArray<string>;
    rsLongText   : string;
    rsError      : string;
  public
    constructor Create(aContext: TwbGameContext; const aResource: IwbResource; const aName, aOrigin: string);
    destructor Destroy; override; final;
    function Name: string; override; final;
    function ElementType: TwbElementType; override; final;
    function Members: TArray<TwbElementSource>; override; final;
  end;

  TwbTextSource = class(TwbElementSource)
  private
    tsLines : TArray<string>;
  public
    constructor Create(const aLines: TArray<string>);
    function Name: string; override; final;
    function ElementType: TwbElementType; override; final;
    function IsAlignable: Boolean; override; final;
    function Members: TArray<TwbElementSource>; override; final;
  end;

function wbCreateResourceElement(aContext: TwbGameContext; const aResource: IwbResource; const aName, aOrigin: string): IwbElement;
begin
  Result := wbCreateSourcedElement(aContext, TwbResourceSource.Create(aContext, aResource, aName, aOrigin));
end;

function CreateFormat(const aName: string): TdfElement;
begin
  Result := nil;
  var lExt := ExtractFileExt(aName).ToLowerInvariant;
  if (lExt = '.nif') or (lExt = '.kf') or (lExt = '.btr') or (lExt = '.bto') then begin
    var lNif := TwbNifFile.Create;
    lNif.LaterGames := True;
    Result := lNif;
  end
  else if lExt = '.dds' then
    Result := TwbDDSFile.Create
  else if lExt = '.bgsm' then
    Result := TwbBGSMFile.Create
  else if lExt = '.bgem' then
    Result := TwbBGEMFile.Create
  else if lExt = '.fuz' then
    Result := TwbFUZFile.Create
  else if (lExt = '.lod') and aName.StartsWith('distantlod\', True) then
    Result := TwbDistantLODFile.Create
  else if lExt = '.lod' then
    Result := TwbLODSettingsTES5File.Create
  else if lExt = '.dlodsettings' then
    Result := TwbLODSettingsFO3File.Create
  else if lExt = '.lst' then
    Result := TwbLODTreeLSTFile.Create
  else if (lExt = '.btt') or (lExt = '.dtl') then
    Result := TwbLODTreeBTTFile.Create;
end;

function IsTextFile(const aName: string): Boolean;
begin
  var lExt := ExtractFileExt(aName).ToLowerInvariant;
  for var lType in cTextTypes do
    if lType = lExt then
      Exit(True);
  Result := False;
end;

{ no byte stops this: one the code page does not know becomes a character that says so }
function TextInCodePage(const aData: TBytes; aCodePage: Integer): string;
begin
  if aCodePage = CP_UTF8 then
    aCodePage := 1252;
  var lEncoding := TMBCSEncoding.Create(aCodePage, 0, 0);
  try
    Result := lEncoding.GetString(aData);
  finally
    lEncoding.Free;
  end;
end;

function TextLines(const aData: TBytes; aEncoding: TEncoding): TArray<string>;
var
  lEncoding : TEncoding;
  lText     : string;
begin
  lEncoding := nil;
  var lStart := TEncoding.GetBufferEncoding(aData, lEncoding, TEncoding.UTF8);
  try
    lText := lEncoding.GetString(aData, lStart, Length(aData) - lStart);
  except
    on EEncodingError do
      lText := TextInCodePage(aData, aEncoding.CodePage);
  end;
  Result := lText.Replace(#13#10, #10).Replace(#13, #10).Split([#10]);
end;

function SizeText(aSize: Int64): string;
begin
  Result := Format('%.0n bytes', [1.0 * aSize]);
end;

{ TwbFactSource }

constructor TwbFactSource.Create(const aName, aValue: string; aIsCompared: Boolean);
begin
  inherited Create;
  fsName := aName;
  fsValue := aValue;
  fsIsCompared := aIsCompared;
end;

function TwbFactSource.Name: string;
begin
  Result := fsName;
end;

function TwbFactSource.Value: string;
begin
  Result := fsValue;
end;

function TwbFactSource.SortKey(aExtended: Boolean): string;
begin
  if fsIsCompared then
    Result := fsValue
  else
    Result := fsName;
end;

function TwbFactSource.ElementType: TwbElementType;
begin
  Result := etValue;
end;

{ a damaged file can parse and still hold a number that names no text }
function TextOf(aElement: TdfElement): string;
begin
  if not Assigned(aElement) then
    Exit('');
  try
    Result := aElement.EditValue;
  except
    on E: Exception do
      Result := '<Error: ' + E.Message + '>';
  end;
end;

{ all digits of a number; asking the element for its bytes would let it correct the sizes and counts of the file, as a save does }
function RawText(aElement: TdfElement): string;
begin
  try
    if aElement.DataType in [dtFloat16, dtFloat32] then
      Exit(FloatToStrF(aElement.NativeValue, ffExponent, 9, 2));
  except
    Exit(TextOf(aElement));
  end;
  if aElement.Count = 0 then
    Exit(TextOf(aElement));
  Result := '';
  for var i := 0 to Pred(aElement.Count) do
    Result := Result + RawText(aElement[i]) + ' ';
end;

{ what a block is known by in every version, whatever its number }
function BlockKey(aBlock: TdfElement): string;
begin
  Result := TwbNifBlock(aBlock).BlockType + '|' + TextOf(aBlock.Elements['Name']);
end;

{ TwbFormatSource }

constructor TwbFormatSource.Create(aFormat: TdfElement; const aName: string);
begin
  inherited Create;
  fsFormat := aFormat;
  fsName := aName;
end;

function TwbFormatSource.IsLongList: Boolean;
begin
  Result := (fsFormat is TdfArray) and ((fsSummary <> '') or (fsFormat.Count > cLongList));
end;

function TwbFormatSource.IsLongData: Boolean;
begin
  Result := (fsFormat is TdfBytes) and (fsFormat.DataSize > cLongList);
end;

function TwbFormatSource.IsValue: Boolean;
begin
  Result := fsFormat.Def is TdfValueDef;
end;

function TwbFormatSource.Summary: string;
var
  lData : TBytes;
begin
  if fsSummary = '' then begin
    if IsLongList then
      fsSummary := Format('%d entries, checksum ', [fsFormat.Count])
    else
      fsSummary := SizeText(fsFormat.DataSize) + ', checksum ';
    try
      fsFormat.SaveToData(lData);
      fsSummary := fsSummary + TwbHash.CRC32(lData).ToString;
    except
      on E: Exception do
        fsSummary := fsSummary + '<Error: ' + E.Message + '>';
    end;
  end;
  Result := fsSummary;
end;

function TwbFormatSource.Name: string;
begin
  Result := fsName;
  if Result = '' then
    Result := fsFormat.Name;
end;

function TwbFormatSource.Value: string;
begin
  Result := '';
  if IsLongList or IsLongData then
    Result := Summary
  else if IsValue then
    Result := TextOf(fsFormat)
  else if fsFormat is TwbNifBlock then
    Result := TextOf(fsFormat.Elements['Name']);
end;

function TwbFormatSource.SortKey(aExtended: Boolean): string;
begin
  Result := '';
  if not IsShown then
    Exit;
  if fsFormat is TwbNifBlock then begin
    if not aExtended then
      Result := BlockKey(fsFormat);
  end else if fsFormat is TwbNiRef then begin
    var lTarget := fsFormat.LinksTo;
    if lTarget is TwbNifBlock then
      Result := BlockKey(lTarget)
    else
      Result := Value;
  end else
    Result := Value;
end;

function TwbFormatSource.RawData: string;
begin
  Result := '';
  if IsLongList or IsLongData then
    Result := Summary
  else if IsValue then
    Result := RawText(fsFormat)
  else if fsFormat is TwbNifBlock then
    Result := BlockKey(fsFormat);
end;

function TwbFormatSource.ElementType: TwbElementType;
begin
  if IsAlignable then
    Result := etArray
  else if IsValue then
    Result := etValue
  else
    Result := etStruct;
end;

function TwbFormatSource.IsAlignable: Boolean;
begin
  Result := (fsFormat is TdfArray) or (fsFormat is TwbNifFile);
end;

function TwbFormatSource.IsShown: Boolean;
begin
  Result := fsFormat.Enabled;
end;

function TwbFormatSource.Members: TArray<TwbElementSource>;
begin
  Result := nil;
  if IsLongList then
    Exit;
  SetLength(Result, fsFormat.Count);
  for var i := Low(Result) to High(Result) do
    Result[i] := TwbFormatSource.Create(fsFormat[i]);
end;

{ TwbResourceSource }

constructor TwbResourceSource.Create(aContext: TwbGameContext; const aResource: IwbResource; const aName, aOrigin: string);
begin
  inherited Create;
  rsName := aName;
  rsOrigin := aOrigin;
  rsFormat := CreateFormat(aName);
  try
    if aResource.Modified <> 0 then
      rsDate := DateTimeToStr(aResource.Modified);
    var lStoredSize := aResource.StoredSize;
    if lStoredSize > cTooLarge then
      raise Exception.CreateFmt('Too large to be read: %s', [SizeText(lStoredSize)]);
    var lData := aResource.GetData;
    rsStoredSize := SizeText(lStoredSize);
    rsSize := SizeText(Length(lData));
    rsChecksum := TwbHash.CRC32(lData).ToString;
    if Assigned(rsFormat) then begin
      if not Assigned(lData) then
        raise Exception.Create('The file is empty');
      rsFormat.LoadFromData(lData);
    end else if IsTextFile(aName) then begin
      rsLines := TextLines(lData, aContext.Settings.Encoding);
      if Length(rsLines) > cLongText then begin
        rsLongText := Format('%d lines, checksum %s', [Length(rsLines), IntToHex(Int64(TwbHash.LookupHash(string.Join(#10, rsLines))), 16)]);
        rsLines := nil;
      end;
    end;
  except
    on E: Exception do begin
      rsError := E.Message;
      FreeAndNil(rsFormat);
    end;
  end;
end;

destructor TwbResourceSource.Destroy;
begin
  rsFormat.Free;
  inherited;
end;

function TwbResourceSource.Name: string;
begin
  Result := rsName;
end;

function TwbResourceSource.ElementType: TwbElementType;
begin
  Result := etStruct;
end;

function TwbResourceSource.Members: TArray<TwbElementSource>;
begin
  Result := [
    TwbFactSource.Create('Found in', rsOrigin, False),
    TwbFactSource.Create('Size', rsSize),
    TwbFactSource.Create('Size in the archive', rsStoredSize, False),
    TwbFactSource.Create('Date', rsDate, False),
    TwbFactSource.Create('Checksum', rsChecksum)];
  if rsError <> '' then
    Result := Result + [TwbFactSource.Create('Content', rsError)]
  else if Assigned(rsFormat) then
    Result := Result + [TwbFormatSource.Create(rsFormat, 'Content')]
  else if rsLongText <> '' then
    Result := Result + [TwbFactSource.Create('Content', rsLongText)]
  else if IsTextFile(rsName) then
    Result := Result + [TwbTextSource.Create(rsLines)];
end;

{ TwbTextSource }

constructor TwbTextSource.Create(const aLines: TArray<string>);
begin
  inherited Create;
  tsLines := aLines;
end;

function TwbTextSource.Name: string;
begin
  Result := 'Content';
end;

function TwbTextSource.ElementType: TwbElementType;
begin
  Result := etArray;
end;

function TwbTextSource.IsAlignable: Boolean;
begin
  Result := True;
end;

function TwbTextSource.Members: TArray<TwbElementSource>;
begin
  SetLength(Result, Length(tsLines));
  for var i := Low(Result) to High(Result) do
    Result[i] := TwbFactSource.Create('Line ' + Succ(i).ToString, tsLines[i]);
end;

end.
