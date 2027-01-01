{******************************************************************************

  This Source Code Form is subject to the terms of the Mozilla Public License,
  v. 2.0. If a copy of the MPL was not distributed with this file, You can obtain
  one at https://mozilla.org/MPL/2.0/.

*******************************************************************************}

unit xeCells;

{$I xeDefines.inc}

interface

uses
  System.Classes,
  System.SysUtils,

  Vcl.Graphics,

  VirtualTrees.BaseTree,

  wbInterface;

type
  TxeCells = class
  private
    ceString : string;
    ceColors : TArray<TColor>;
  public
    ShowFlagEnumValue : Boolean;
    function Name(const aElement: IwbElement; const aName: string): string;
    function Value(const aElement: IwbElement; const aValue: string): string;
    function EditInfo(const aElement: IwbElement): TArray<string>;
    function CommitText(const aElement: IwbElement; const aText: string): string;
    procedure Commit(const aElement: IwbElement; const aText: string);
    function Calculated(const aElement: IwbElement; const aText: string): string;
    function FindColors(const s: string; out aColors: TArray<TColor>): Boolean;
    procedure CreateEditor(const aElement: IwbElement; out EditLink: IVTEditLink);
  end;

implementation

uses
  System.Generics.Collections,
  System.Math,
  System.StrUtils,
  System.Types,

  Vcl.StdCtrls,

  Winapi.Messages,
  Winapi.Windows,

{$IFNDEF LiteVersion}
  cxVTEditors,
{$ENDIF}

  VTEditors,

  wbCalculate,
  wbHelpers;

type
  TwbComboEditLink = class(TComboEditLink)
  private
    FCachedIndex: Integer;
    FIndexMap: TDictionary<string, Integer>;
    procedure ComboEnter(Sender: TObject);
  protected
    procedure PrepareEditControl; override; final;
    procedure SetEditText(const Value: WideString); override; final;
  public
    constructor Create(AOwner: TPersistent); override; final;
    destructor Destroy; override; final;
    procedure SetBounds(R: TRect); override; final;
  end;

  TwbCheckComboEditLink = class(TcheckComboEditLink)
  end;

  {WARNING: This is correct for Delphi 10.2 Tokyo. Might need to be adjusted for other Delphi versions. Still valid like this up to Delphi 13}
  TStringListPrivateHacker = class(TStrings)
  protected
    FList: TStringItemList;
    FCount: Integer;
    FCapacity: Integer;
    FSorted: Boolean;
  end;

{ TxeCells }

function TxeCells.Name(const aElement: IwbElement; const aName: string): string;
begin
  if ShowFlagEnumValue then
    Result := TwbFlagEnumValues.Name(aElement, aName)
  else
    Result := aName;
end;

function TxeCells.Value(const aElement: IwbElement; const aValue: string): string;
begin
  if ShowFlagEnumValue then
    Result := TwbFlagEnumValues.Value(aElement, aValue)
  else
    Result := aValue;
end;

function TxeCells.EditInfo(const aElement: IwbElement): TArray<string>;
begin
  Result := aElement.EditInfo;
  if ShowFlagEnumValue then
    Result := TwbFlagEnumValues.EditInfo(aElement, Result);
end;

function TxeCells.CommitText(const aElement: IwbElement; const aText: string): string;
begin
  if ShowFlagEnumValue then
    Result := TwbFlagEnumValues.Strip(aElement, aText)
  else
    Result := aText;
  Result := Calculated(aElement, Result);
end;

function RefusalOf(const aElement: IwbElement; const aText: string): string;
var
  lDef   : IwbSubRecordDef;
  lWhole : IwbDataContainer;
  lField : IwbDataContainer;
  lValue : Extended;
begin
  Result := '';
  var lSubRecord := aElement.ContainingSubRecord;
  if not Assigned(lSubRecord) or lSubRecord.Equals(aElement) or not Supports(lSubRecord.Def, IwbSubRecordDef, lDef) or not Assigned(lDef.Codec) then
    Exit;
  if not Supports(aElement.ResolvedValueDef, IwbFloatDef) then
    Exit;
  // what the field takes beside numbers: nothing for 0, and names of values no landscape has
  if aText.Trim = '' then
    lValue := 0
  else if MatchText(aText.Trim, ['NaN', 'Inf', '+Inf', '-Inf', 'Default', 'Max', 'Min']) then
    lValue := NaN
  else if not TryStrToFloat(aText.Trim, lValue) then
    Exit
  else if Abs(lValue) < 1.0E9 then
    lValue := RoundTo(lValue, -6);
  if not Supports(lSubRecord, IwbDataContainer, lWhole) or not Supports(aElement, IwbDataContainer, lField) then
    Exit;
  var lStart: PByte := lWhole.DataBasePtr;
  var lOffset := PByte(lField.DataBasePtr) - lStart;
  var lBytes: TBytes;
  SetLength(lBytes, lWhole.DataSize);
  if not InRange(lOffset, 0, Pred(Length(lBytes))) then
    Exit;
  Move(lStart^, lBytes[0], Length(lBytes));
  Result := lDef.Codec.RefusalOfEdit(lBytes, lOffset, lValue);
end;

procedure TxeCells.Commit(const aElement: IwbElement; const aText: string);
begin
  var lText := CommitText(aElement, aText);
  var lRefusal := RefusalOf(aElement, lText);
  if lRefusal <> '' then
    raise Exception.Create(lRefusal);
  aElement.EditValue := lText;
end;

function TxeCells.Calculated(const aElement: IwbElement; const aText: string): string;
var
  lIntegerDef : IwbIntegerDef;
  lNumber     : Extended;
begin
  var lDef := aElement.ResolvedValueDef;
  if Supports(lDef, IwbFloatDef) then
    Exit(wbCalculated(aText));
  if not Supports(lDef, IwbIntegerDef, lIntegerDef) then
    Exit(aText);

  // of the fields that show their number in another way only those that divide it take a calculation; they are the ones that show decimals
  var lFormatted := Assigned(lIntegerDef.Formater[aElement]);
  if lFormatted then begin
    var lShown := aElement.EditValue;
    if not lShown.Contains(FormatSettings.DecimalSeparator) or not TryStrToFloat(lShown, lNumber) then
      Exit(aText);
  end;
  Result := wbCalculated(aText, not lFormatted);
end;

function TxeCells.FindColors(const s: string; out aColors: TArray<TColor>): Boolean;
type
  TColorBytes = array[0..2] of Integer;
begin
  if ceString = s then
    aColors := ceColors
  else begin
    aColors := nil;
    var i := Pos('RGB', s);
    while i > 0 do begin
      Inc(i, 3);
      var j := Pos('(', s, i);
      if j > 0 then begin
        if (j = i) or ((j = Succ(i)) and (s[i] = 'A')) then begin
          i := Pos(')', s, j);
          if i > 0 then begin
            var Elements := Copy(s, Succ(j), Pred(i - j)).Split([',']).ForEach(Trim);
            if Length(Elements) in [3, 4] then begin
              var Valid: Boolean;
              var ColorBytes: TColorBytes;
              for var k := 0 to 2 do begin
                Valid := TryStrToInt(Elements[k], ColorBytes[k]) and InRange(ColorBytes[k], 0, 255);
                if not Valid then
                  Break;
              end;
              if Valid then begin
                SetLength(aColors, Succ(Length(aColors)));
                aColors[High(aColors)] := RGB(ColorBytes[0], ColorBytes[1], ColorBytes[2]);
              end;
            end;
          end;
        end;
        i := Pos('RGB', s, i);
      end else
        i := 0;
    end;
    ceString := s;
    ceColors := aColors;
  end;
  Result := Length(aColors) > 0;
end;

procedure TxeCells.CreateEditor(const aElement: IwbElement; out EditLink: IVTEditLink);
var
  lEditInfo                   : TArray<string>;
  {$IFNDEF LiteVersion}
  i                           : Integer;
  TextLink                    : TcxTextEditLink;
  ComboLink                   : TcxComboEditLink;
  CheckComboLink              : TcxCheckComboEditLink;
  {$ELSE}
  ComboLink                   : TwbComboEditLink;
  CheckComboLink              : TwbCheckComboEditLink;
  {$ENDIF}
begin
  case aElement.EditType of
  {$IFNDEF LiteVersion}
    etDefault: begin
      TextLink := TcxTextEditLink.Create;
      EditLink := TextLink;
    end;
    etComboBox: begin
      ComboLink := TcxComboEditLink.Create;
      EditLink := ComboLink;
      lEditInfo := EditInfo(aElement);
      with ComboLink.Properties do begin
        with Items do begin
          BeginUpdate;
          try
            Clear;
            AddStrings(lEditInfo);
          finally
            EndUpdate;
          end;
        end;
        if LookupItems.Count > 1000 then
          {FormID and NAME lists of this size arrive sorted}
          TStringListPrivateHacker(LookupItems).FSorted := True
        else
          Sorted := True;
        DropDownRows := 16;
      end;
    end;
    etCheckComboBox: begin
      CheckComboLink := TcxCheckComboEditLink.Create;
      EditLink := CheckComboLink;
      lEditInfo := EditInfo(aElement);

      with CheckComboLink.Properties do begin
        with Items do begin
          Clear;
          for i := Low(lEditInfo) to High(lEditInfo) do
            AddCheckItem(lEditInfo[i]);
        end;
        DropDownRows := Length(lEditInfo);
        if DropDownRows > 32 then
          DropDownRows := 32;
        Delimiter := ', ';
        ShowEmptyText := False;
        DropDownAutoWidth := True;
      end;
    end;
    {$ELSE}
    etComboBox: begin
      ComboLink := TwbComboEditLink.Create;
      EditLink := ComboLink;
      lEditInfo := EditInfo(aElement);
      with ComboLink.PickList do begin
        BeginUpdate;
        try
          Clear;
          AddStrings(lEditInfo);
        finally
          EndUpdate;
        end;
      end;
    end;
    etCheckComboBox: begin
      CheckComboLink := TwbCheckComboEditLink.Create;
      EditLink := CheckComboLink;
      lEditInfo := EditInfo(aElement);
      with CheckComboLink.PickList do begin
        BeginUpdate;
        try
          Clear;
          AddStrings(lEditInfo);
        finally
          EndUpdate;
        end;
      end;
    end;
  {$ENDIF}
  end;
end;

{ TwbComboEditLink }

procedure TwbComboEditLink.ComboEnter(Sender: TObject);
begin
  var lCombo := TComboBox(Sender);
  if (FCachedIndex >= 0) and (FCachedIndex < lCombo.Items.Count) then begin
    lCombo.ItemIndex := FCachedIndex;
    lCombo.Perform(CB_SETCURSEL, FCachedIndex, 0);
  end;
end;

constructor TwbComboEditLink.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner);
  FCachedIndex := -1;
  FIndexMap := TDictionary<string, Integer>.Create;
end;

destructor TwbComboEditLink.Destroy;
begin
  FIndexMap.Free;
  inherited;
end;

procedure TwbComboEditLink.PrepareEditControl;
begin
  inherited;

  with TComboBox(EditControl) do begin
    Items.BeginUpdate;
    try
      FIndexMap.Clear;
      for var lIdx := 0 to Pred(Items.Count) do
        FIndexMap.AddOrSetValue(Items[lIdx], lIdx);
    finally
      Items.EndUpdate;
    end;

    OnEnter := ComboEnter;
  end;
end;

procedure TwbComboEditLink.SetBounds(R: TRect);
begin  // Let's show from 1 to 32 lines to pick from
  var H := PickList.Count;
  if H > 32 then
    H := 32
  else if H < 1 then
     H := 1;

  H := H * TComboBox(EditControl).Font.Height ;
  R.Bottom := R.Bottom + Abs(H);

  inherited;
end;

procedure TwbComboEditLink.SetEditText(const Value: WideString);
begin
  inherited;

  var lCombo := TComboBox(EditControl);
  if lCombo.Style <> csDropDownList then begin
    if FIndexMap.TryGetValue(Value, FCachedIndex) then begin
      lCombo.ItemIndex := FCachedIndex;
      lCombo.Perform(CB_SETCURSEL, FCachedIndex, 0);
    end else begin
      FCachedIndex := -1;
      lCombo.Text := Value;
    end;
  end else
    lCombo.Text := Value;
end;
end.
