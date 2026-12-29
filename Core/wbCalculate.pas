{******************************************************************************

  This Source Code Form is subject to the terms of the Mozilla Public License,
  v. 2.0. If a copy of the MPL was not distributed with this file, You can obtain
  one at https://mozilla.org/MPL/2.0/.

*******************************************************************************}

unit wbCalculate;

{$I wbDefines.inc}

interface

/// <summary>A calculation typed where a number is wanted, such as "1000+100" or "10000 * 2 / 6 - (2 + 10)", as the text of its result; every other text as it is.
/// With aWhole the result is the nearest whole number.</summary>
function wbCalculated(const aText: string; aWhole: Boolean = False): string;

implementation

uses
  System.Math,
  System.SysUtils;

const
  cDeepest = 100;

type
  TwbCalculation = record
  private
    caText      : string;
    caAt        : Integer;
    caOperators : Integer;
    caDepth     : Integer;
    function Next: Char;
    function Number(out aValue: Extended): Boolean;
    function Factor(out aValue: Extended): Boolean;
    function Product(out aValue: Extended): Boolean;
    function Sum(out aValue: Extended): Boolean;
  public
    function Run(const aText: string; out aValue: Extended): Boolean;
  end;

function TwbCalculation.Next: Char;
begin
  while (caAt <= Length(caText)) and (caText[caAt] = ' ') do
    Inc(caAt);
  if caAt <= Length(caText) then
    Result := caText[caAt]
  else
    Result := #0;
end;

function TwbCalculation.Number(out aValue: Extended): Boolean;

  procedure Digits;
  begin
    while (caAt <= Length(caText)) and CharInSet(caText[caAt], ['0'..'9']) do
      Inc(caAt);
  end;

begin
  var lFrom := caAt;
  Digits;
  if (caAt <= Length(caText)) and (caText[caAt] = FormatSettings.DecimalSeparator) then begin
    Inc(caAt);
    Digits;
  end;
  if (caAt > lFrom) and (caAt <= Length(caText)) and CharInSet(caText[caAt], ['e', 'E']) then begin
    Inc(caAt);
    if (caAt <= Length(caText)) and CharInSet(caText[caAt], ['+', '-']) then
      Inc(caAt);
    Digits;
  end;
  Result := TryStrToFloat(Copy(caText, lFrom, caAt - lFrom), aValue);
end;

function TwbCalculation.Factor(out aValue: Extended): Boolean;
begin
  Inc(caDepth);
  if caDepth > cDeepest then
    Exit(False);
  case Next of
    '+': begin
      Inc(caAt);
      Result := Factor(aValue);
    end;
    '-': begin
      Inc(caAt);
      Result := Factor(aValue);
      if Result then
        aValue := -aValue;
    end;
    '(': begin
      Inc(caAt);
      Result := Sum(aValue) and (Next = ')');
      Inc(caAt);
    end;
  else
    Result := Number(aValue);
  end;
  Dec(caDepth);
end;

function TwbCalculation.Product(out aValue: Extended): Boolean;
var
  lFactor : Extended;
begin
  Result := Factor(aValue);
  while Result and CharInSet(Next, ['*', '/']) do begin
    var lTimes := Next = '*';
    Inc(caAt);
    Inc(caOperators);
    Result := Factor(lFactor) and (lTimes or (lFactor <> 0));
    if Result then
      if lTimes then
        aValue := aValue * lFactor
      else
        aValue := aValue / lFactor;
  end;
end;

function TwbCalculation.Sum(out aValue: Extended): Boolean;
var
  lProduct : Extended;
begin
  Result := Product(aValue);
  while Result and CharInSet(Next, ['+', '-']) do begin
    var lPlus := Next = '+';
    Inc(caAt);
    Inc(caOperators);
    Result := Product(lProduct);
    if Result then
      if lPlus then
        aValue := aValue + lProduct
      else
        aValue := aValue - lProduct;
  end;
end;

function TwbCalculation.Run(const aText: string; out aValue: Extended): Boolean;
begin
  caText := aText;
  caAt := 1;
  caOperators := 0;
  caDepth := 0;
  try
    Result := Sum(aValue) and (Next = #0) and (caAt > Length(caText)) and (caOperators > 0) and (Abs(aValue) <= MaxDouble);
  except
    on EMathError do
      Result := False;
  end;
end;

function wbCalculated(const aText: string; aWhole: Boolean): string;
const
  cMostWhole = Int64(1) shl 53;
var
  lCalculation : TwbCalculation;
  lValue       : Extended;
begin
  Result := aText;
  if LastDelimiter('+-*/', aText) < 2 then
    Exit;
  if not lCalculation.Run(aText, lValue) then
    Exit;
  if not aWhole then
    Result := FloatToStr(lValue)
  else if Abs(lValue) <= cMostWhole then
    Result := IntToStr(Trunc(SimpleRoundTo(lValue, 0)));
end;

end.
