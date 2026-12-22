unit Common;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, synaser;


Const
    COLOR_DEFAULT = $9F9F9F;
    COLOR_PUSH    = $7F7FFF;
    COLOR_PUSH_DELAY = $7F7FDF;
    COLOR_DATA_SEND       = $0080FF;
    COLOR_DATA_NO_SEND    = $000000;
    COLOR_DATA_SEND_F     = $FF7F00;
    COLOR_DATA_NO_SEND_F  = $FFFFFF;

    COLOR_OK              = $80FF80;
    COLOR_WARN            = $00FFFF;
    COLOR_ALARM           = $1010FF;
    CONFIG_FILE_NAME_XML  = 'Cfg.xml';
    CONFIG_FILE_NAME_DUMP = 'CfgDump';

    TIMEOUT_HELP          = 10;

    VERSION_MLT          = 'TerminalMLT v1.044 (22.12.2026)';
    EMAIL_T              = 'Ivan160508@yandex.ru';
    DONAT_MLT            = 'MIR: 2200 0117 9913 3484 GazPromBank';

    LEN_CMD_STR          = 2048;
    LEN_MACROS_STR       = 1024;



const HexToIntTabl : array[0..255] of byte=(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
                                            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
                                            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
                                            0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 0, 0, 0, 0, 0, 0,
                                            0,10,11,12,13,14,15, 0, 0, 0, 0, 0, 0, 0, 0, 0,
                                            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
                                            0,10,11,12,13,14,15, 0, 0, 0, 0, 0, 0, 0, 0, 0,
                                            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
                                            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
                                            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
                                            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
                                            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
                                            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
                                            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
                                            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
                                            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

const ByteToAsciiTablNP : array[0..255] of string=('','','','','','','','','','','','','','','','',
                                                   '','','','','','','','','','','','','','','','',
                                                   ' '    ,'!'    ,'"'    ,'#'    ,'$'    ,'%'    ,'&'    ,''''   ,'(',')','*','+',',','-','.','/',
                                                   '0','1','2','3','4','5','6','7','8','9',':',';','<','=','>','?',
                                                   '@','A','B','C','D','E','F','G','H','I','J','K','L','M','N','O',
                                                   'P','Q','R','S','T','U','V','W','X','Y','Z','[','\',']','^','_',
                                                   '`','a','b','c','d','e','f','g','h','i','j','k','l','m','n','o',
                                                   'p','q','r','s','t','u','v','w','x','y','z','{','|','}','~','⌂',
                                                   '','','','','','','','','','','','','','','','',
                                                   '','','','','','','','','','','','','','','','',
                                                   '','','','','','','','','','','','','','','','',
                                                   '','','','','','','','','','','','','','','','',
                                                   '','','','','','','','','','','','','','','','',
                                                   '','','','','','','','','','','','','','','','',
                                                   '','','','','','','','','','','','','','','','',
                                                   '','','','','','','','','','','','','','','',''
                                                   );


const ByteToAsciiTabl : array[0..255] of string=('[$00]','[$01]','[$02]','[$03]','[$04]','[$05]','[$06]','[$07]','[$08]','[$09]','[$0A]','[$0B]','[$0C]','[$0D]','[$0E]','[$0F]',
                                                 '[$10]','[$11]','[$12]','[$13]','[$14]','[$15]','[$16]','[$17]','[$18]','[$19]','[$1A]','[$1B]','[$1C]','[$1D]','[$1E]','[$1F]',
                                                 ' '    ,'!'    ,'"'    ,'#'    ,'$'    ,'%'    ,'&'    ,''''   ,'(',')','*','+',',','-','.','/',
                                                 '0','1','2','3','4','5','6','7','8','9',':',';','<','=','>','?',
                                                 '@','A','B','C','D','E','F','G','H','I','J','K','L','M','N','O',
                                                 'P','Q','R','S','T','U','V','W','X','Y','Z','[','\',']','^','_',
                                                 '`','a','b','c','d','e','f','g','h','i','j','k','l','m','n','o',
                                                 'p','q','r','s','t','u','v','w','x','y','z','{','|','}','~','⌂',
                                                 '[$80]','[$81]','[$82]','[$83]','[$84]','[$85]','[$86]','[$87]','[$88]','[$89]','[$8A]','[$8B]','[$8C]','[$8D]','[$8E]','[$8F]',
                                                 '[$90]','[$91]','[$92]','[$93]','[$94]','[$95]','[$96]','[$97]','[$98]','[$99]','[$9A]','[$9B]','[$9C]','[$9D]','[$9E]','[$9F]',
                                                 '[$A0]','[$A1]','[$A2]','[$A3]','[$A4]','[$A5]','[$A6]','[$A7]','[$A8]','[$A9]','[$AA]','[$AB]','[$AC]','[$AD]','[$AE]','[$AF]',
                                                 '[$B0]','[$B1]','[$B2]','[$B3]','[$B4]','[$B5]','[$B6]','[$B7]','[$B8]','[$B9]','[$BA]','[$BB]','[$BC]','[$BD]','[$BE]','[$BF]',
                                                 '[$C0]','[$C1]','[$C2]','[$C3]','[$C4]','[$C5]','[$C6]','[$C7]','[$C8]','[$C9]','[$CA]','[$CB]','[$CC]','[$CD]','[$CE]','[$CF]',
                                                 '[$D0]','[$D1]','[$D2]','[$D3]','[$D4]','[$D5]','[$D6]','[$D7]','[$D8]','[$D9]','[$DA]','[$DB]','[$DC]','[$DD]','[$DE]','[$DF]',
                                                 '[$E0]','[$E1]','[$E2]','[$E3]','[$E4]','[$E5]','[$E6]','[$E7]','[$E8]','[$E9]','[$EA]','[$EB]','[$EC]','[$ED]','[$EE]','[$EF]',
                                                 '[$F0]','[$F1]','[$F2]','[$F3]','[$F4]','[$F5]','[$F6]','[$F7]','[$F8]','[$F9]','[$FA]','[$FB]','[$FC]','[$FD]','[$FE]','[$FF]'
                                                 );

type TItemDecodeCustom = record
  StrDecode : string[10];
end;

type TCmdStr = record
  Str             : array[0..LEN_CMD_STR - 1] of byte;
end;

type TMacrosNameStr = record
  Str : array[0..LEN_MACROS_STR - 1] of byte;
end;

type TMacrosHelpStr = record
  Str : array[0..LEN_MACROS_STR - 1] of byte;
end;

type TMacrosCmdStr = record
  Str : array[0..LEN_MACROS_STR - 1] of byte;
end;

type
  pTBlockSerial = ^TBlockSerial;
  pByte         = ^byte;
  pTItemDecodeCustom = ^TItemDecodeCustom;

type TFilterLog     = (FL_NoFilter = 0, FL_Out = 1, FL_NoOut = 2, FL_Capture = 3);
type TDecodeMode    = (TDUtf8 = 0, TDHex = 1, TDDec = 2);
type TOutMode       = (TOutManual = 0, TOutClickMacros = 1, TOutPeriod = 2, TOutAfterAns = 3, TOutByteToByte = 4);
type TReadMode      = (TReadAscii = 1, TReadHex = 2, TReadDec = 4, TReadCustom = 8, TReadUTF = 16, TReadLOG = 32);
type TOutLogMode    = (TOutLogTxt = 0, TOutLogRtf = 1);
type TShowHelpMode  = (TShowHelpMacros = 0, TShowStatPort = 1);
type TStrInLog      = (TStrRx = 0, TStrTx = 1, TStrEv = 2);

type TConnect       = (TConnCom = 0, TConnTcpClient = 1, TConnTcpServer = 2);



const
  BUF_SIZE_PORT     = $400000; //65536;
  SYMBOL_ANY        = $100;
  SYMBOL_EMPT       = $200;
  MAX_PARTSIZE_SEND = 1024;  //размер блока, отправляемого в течение 30 секунд на скорости 300 бит в секунду. Для более высоких скоростей блок можно увеличивать
  CNT_BYTE_SEP      = 8;     //число байт в последовательностях
  CNT_SEC_COND      = 4;     //число последовательностей обоих типов

type TRB_Read = record
  Buf  : array[0..BUF_SIZE_PORT - 1] of byte;
  DT   : array[0..BUF_SIZE_PORT - 1] of TDateTime;
  Head : LongInt;
  Tail : LongInt;
  Cnt  : LongInt;
  end;

type TRB_Write = record
  Buf  : array[0..BUF_SIZE_PORT - 1] of byte;
  Head : LongInt;
  Tail : LongInt;
  Cnt  : LongInt;
  end;


type TStopBits = (   {:stopbit value for 1 stopbit}
                     SB1 = 0,
                     {:stopbi'','','','','','','','','','','','','','','','',
                                                 t value for 1.5 stopbit}
                     SB1andHalf = 1,
                     {:stopbit value for 2 stopbits}
                     SB2 = 2
                 );

type TParity = (PNone = 'N' , POdd = 'O', Even = 'E', Mark = 'M', PSpace = 'S');


type TResRead = record
  Cnt : Cardinal;
  DT  : TDateTime;
  end;

type TCondOut = record
  isCntByte    : boolean;                                            //разделение по числу байт
  isTimeOut    : boolean;                                            //разделение по временному интервалу между байтами

  CntByte      : Cardinal;                                           //число байт в подпакете при разбиении
  TimeOut      : Cardinal;                                           //временной промежуток между байтами для разделения на подпакеты

  isAfter  : array[1..CNT_SEC_COND] of boolean;                      //флаг для разбиения на подпакеты после последовательности
  isBefore : array[1..CNT_SEC_COND] of boolean;                      //флаг для разбиения на подпакеты перед последовательностью

  CntA : array[1..CNT_SEC_COND] of byte;                             //число задействованных байтов в постпоследовательности
  CntB : array[1..CNT_SEC_COND] of byte;                             //число задействованных байтов в предпоследовательности

  buf_after  : array[1..CNT_SEC_COND, 0..CNT_BYTE_SEP - 1] of word;  //постпоследовательность
  buf_before : array[1..CNT_SEC_COND, 0..CNT_BYTE_SEP - 1] of word;  //предпоследовательность

end;

type pCondOut = ^TCondOut;



function CheckHexKey(Key : Char) : Char;
function StrToHex(str : string) : byte;
function SetFirstItemInListString(Item : string; sl: TStringList) : TStringList;
function BoolToString(const Value: Boolean): string;
function GetDateTimeStr(dt : TDateTime; isDateAdd :boolean) : string;
function GetDateTimeStrForNameFile(dt : TDateTime) : string;
function StringToUTF8Bytes(const Input: string; buf : pByte): cardinal;
function BytesToUTF8String(const Bytes: TBytes): string;


implementation



function StringToUTF8Bytes(const Input: string; buf : pByte): cardinal;
var
  Temp: UTF8String;
  res : cardinal;
begin
  // Приводим к UTF8String — это гарантирует кодировку UTF-8
  Temp := UTF8String(Input);

  // Копируем байты в TBytes
  res := Length(Temp);
  if res > 0 then
    Move(Temp[1], buf[0], res);
  result := res;
end;


function BytesToUTF8String(const Bytes: TBytes): string;
var
  Temp: UTF8String;
begin
  if Length(Bytes) = 0 then
  begin
    Result := '';
    Exit;
  end;

  SetLength(Temp, Length(Bytes));
  Move(Bytes[0], Temp[1], Length(Bytes));
  Result := string(Temp);
end;

function GetDateTimeStr(dt : TDateTime; isDateAdd : boolean) : string;
var
  res : string;
begin
  if isDateAdd then
    DateTimeToString(res, '[yyyy.mm.dd hh:nn:ss.zzz]', dt)
  else
    DateTimeToString(res, '[hh:nn:ss.zzz]', dt);
  result := res;
end;

function GetDateTimeStrForNameFile(dt : TDateTime) : string;
var
  res : string;
begin
  DateTimeToString(res, 'yyyy_mm_dd hh_nn_ss_zzz', dt);
  result := res;
end;


function BoolToString(const Value: Boolean): string;
begin
  if Value then
    Result := 'true'
  else
    Result := 'false';
end;

function CheckHexKey(Key : Char) : Char;
begin
  if not (Key in ['0'..'9', 'A'..'F', 'a'..'f', #8]) then
    Result := #0
  else
    Result := Key;
end;


function HexToInt(Hex: Char) : byte;
  begin
    result := HexToIntTabl[Ord(Hex)];
  end;

function StrToHex(str : string) : byte;
var
  S: string[3];
begin
  if length(str) = 2 then
    begin
      S := str;
      result:= HexToInt(S[1]) * 16 + HexToInt(S[2]);
    end
  else if length(str) = 1 then
    begin
      S := str;
      result:= HexToInt(S[1]);
    end
  else
    result := 0;
end;

function SetFirstItemInListString(Item : string; sl: TStringList) : TStringList;
  var
    res : TStringList;
    i   : integer;
  begin
    try
      res := TStringList.Create;
      res.Clear;
      for i := 0 to sl.Count - 1 do
        if Item = sl.Strings[i] then
          res.Add(Item);
      for i := 0 to sl.Count - 1 do
        if Item <> sl.Strings[i] then
          res.Add(sl.Strings[i]);

      sl.Clear;
      for i := 0 to res.Count - 1 do
        sl.Add(res.Strings[i]);
    finally
      res.Free;
    end;

    result := sl;
  end;

end.


