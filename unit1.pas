unit Unit1;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls, ExtCtrls,
  DBGrids, Grids, TAGraph, TASeries, TASources, TATools, Unit2, Unit3,
  Types, TAChartUtils, FileUtil, LCLType, Menus, IniFiles;

type

  { TForm1 }

  TForm1 = class(TForm)
    chPoints: TChart;
    chPointsLineSeries1: TLineSeries;
    chPointsLineSeries2: TLineSeries;
    ctPoints: TChartToolset;
    ctPointsDataPointDragTool1: TDataPointDragTool;
    ctPointsDataPointDragTool2: TDataPointDragTool;
    Label1: TLabel;
    Label2: TLabel;
    ListBox1: TListBox;
    Memo1: TMemo;
    MenuItem1: TMenuItem;
    MenuItem10: TMenuItem;
    MenuItem11: TMenuItem;
    MenuItem12: TMenuItem;
    MenuItem13: TMenuItem;
    MenuItem14: TMenuItem;
    MenuItem15: TMenuItem;
    MenuItem16: TMenuItem;
    MenuItem17: TMenuItem;
    MenuItem18: TMenuItem;
    MenuItem19: TMenuItem;
    MenuItem2: TMenuItem;
    MenuItem20: TMenuItem;
    MenuItem21: TMenuItem;
    MenuItem22: TMenuItem;
    MenuItem23: TMenuItem;
    MenuItem24: TMenuItem;
    MenuItem28: TMenuItem;
    Source2Menu: TPopupMenu;
    Source1_SaveAs: TMenuItem;
    MenuItem4: TMenuItem;
    MenuItem5: TMenuItem;
    MenuItem6: TMenuItem;
    MenuItem7: TMenuItem;
    SaveAsSource1: TMenuItem;
    SaveAsSource2: TMenuItem;
    ParameterList: TPopupMenu;
    ChartMenu: TPopupMenu;
    Source1Menu: TPopupMenu;
    Separator1: TMenuItem;
    Separator2: TMenuItem;
    Separator3: TMenuItem;
    Source2_SaveAs: TMenuItem;
    StringGrid1: TStringGrid;
    StringGrid2: TStringGrid;
    procedure ctPointsDataPointDragTool1AfterMouseUp(ATool: TChartTool;
      APoint: TPoint);
    procedure FormCreate(Sender: TObject);
    procedure MenuItem11Click(Sender: TObject);
    procedure MenuItem12Click(Sender: TObject);
    procedure MenuItem13Click(Sender: TObject);
    procedure MenuItem14Click(Sender: TObject);
    procedure MenuItem15Click(Sender: TObject);
    procedure MenuItem19Click(Sender: TObject);
    procedure MenuItem1Click(Sender: TObject);
    procedure MenuItem20Click(Sender: TObject);
    procedure MenuItem21Click(Sender: TObject);
    procedure MenuItem22Click(Sender: TObject);
    procedure MenuItem23Click(Sender: TObject);
    procedure MenuItem24Click(Sender: TObject);
    procedure MenuItem2Click(Sender: TObject);
    procedure MenuItem4Click(Sender: TObject);
    procedure MenuItem6Click(Sender: TObject);
    procedure MenuItem7Click(Sender: TObject);
    procedure SaveAsSource1Click(Sender: TObject);
    procedure SaveAsSource2Click(Sender: TObject);
    procedure Source1_SaveAsClick(Sender: TObject);
    procedure Source2_SaveAsClick(Sender: TObject);
    procedure StringGrid1EditingDone(Sender: TObject);
    procedure StringGrid2EditingDone(Sender: TObject);
  private

  public
    function StrIntToStr(Sender: string): string;
    function StrFloatToStr(Sender: string): string;
    Function CheckDirectory(C_DNAME: string;Debug_:TMemo):boolean; //True=Error
  end;

var
  Form1: TForm1;
  XY01: array[0..9, 0..1] of double;
  XY02: array[0..9, 0..1] of double;

implementation

{$R *.lfm}

{ TForm1 }

function TForm1.StrIntToStr(Sender: string): string;
var
  i:integer;
begin
  i:=0;
  Try
    i:=StrToInt(Sender);
  except
    On E : EConvertError do
      i:=0;
  end;
  result:= IntToStr(i);
end;

function TForm1.StrFloatToStr(Sender: string): string;
var
  i:double;
begin
  i:=0;
  Try
    i:=StrToFloat(Sender);
  except
    On E : EConvertError do
      i:=0;
  end;
  result:= FloatToStr(i);
end;

Function TForm1.CheckDirectory(C_DNAME: string;Debug_:TMemo):boolean; //True=Error
begin

  result:= false;

  if(C_DNAME<>'')then
  if Not DirectoryExists(C_DNAME) Then
  begin
    {$I-}
    //{$I-} or {$IOCHECKS OFF}
    //{$I-} rewrite (f); {$I+}
    //if IOResult<>0 then begin Writeln ('Error opening file: "file.txt"'); exit; end;
    mkdir(C_DNAME);
    {$I+}
    if IOResult<>0 then
    begin
      Debug_.Append('Directory '+C_DNAME+' error occurred. Details: '+ EInOutError.ClassName);
      ShowMessage('Cannot create '+C_DNAME+' directory. Details: '+ EInOutError.ClassName);
      result:= true;
    end;
  end;

end;

procedure TForm1.FormCreate(Sender: TObject);
var
  i:integer;
  FileList: TStringList;
  P_: Integer;
begin
  //Rename:='';
  if CheckDirectory('Parameter',Memo1) then begin Showmessage('Folder Parameter Error'); Application.Terminate; end;

  ListBox1.Clear;

  FileList := FindAllFiles(GetCurrentDir+'\Parameter', '*', True);
  try
    //ShowMessage('Found ' + IntToStr(FileList.Count) + ' files.');
    if FileList.Count > 0 then
    begin
      for i := 0 to FileList.Count-1 do
      begin
        //P_ := Pos('.Parameter', FileList.Strings[i]);
        P_:=pos('.parameter',LowerCase(FileList.Strings[i]));
        if (P_ >=1) then ListBox1.Items.Add(ExtractFileName(FileList.Strings[i]));
      end;
    end;
  finally
    FileList.Free;
  end;

  ListBox1.ItemIndex:=-1;

  //Label1.Caption:='# X:Y';
  RandSeed := 675402;
  chPointsLineSeries1.Clear;
  for i := 1 to 10 do
  begin
    P_:=i-1;
    //chPointsLineSeries1.AddXY(i, Random(20) - 10);
    chPointsLineSeries1.AddXY(P_, (i*i)-(2*P_));
    XY01[P_,0]:=chPointsLineSeries1.GetXValue(P_);
    XY01[P_,1]:=chPointsLineSeries1.GetYValue(P_);

    chPointsLineSeries2.AddXY(P_, P_*10);
    XY02[P_,0]:=chPointsLineSeries2.GetXValue(i-1);
    XY02[P_,1]:=chPointsLineSeries2.GetYValue(i-1);
    //Label1.Caption:=Label1.Caption+chr(13)+i.ToString + ' ' + FormatFloat('0.00',chPointsLineSeries1.GetXValue(P_)) + ':' + FormatFloat('0.00',chPointsLineSeries1.GetYValue(P_));
  end;

  StringGrid1.Cells[2,10]:='33';
  StringGrid1.ColWidths[0]:=20;
  StringGrid1.ColWidths[1]:=56;
  StringGrid1.ColWidths[2]:=56;
  //StringGrid1.RowCount:=11;
  //StringGrid1.ColCount:=3;

  StringGrid1.Cells[1,0]:='X';
  StringGrid1.Cells[2,0]:='Y';

  StringGrid2.Cells[2,10]:='33';
  StringGrid2.ColWidths[0]:=20;
  StringGrid2.ColWidths[1]:=56;
  StringGrid2.ColWidths[2]:=56;
  //StringGrid2.RowCount:=11;
  //StringGrid2.ColCount:=3;

  StringGrid2.Cells[1,0]:='X';
  StringGrid2.Cells[2,0]:='Y';
  for i := 1 to 10 do
  begin
    StringGrid1.Cells[0,i]:=i.ToString;
    StringGrid1.Cells[1,i]:=  FormatFloat('0.00',XY01[i-1,0]);
    StringGrid1.Cells[2,i]:=  FormatFloat('0.00',XY01[i-1,1]);

    StringGrid2.Cells[0,i]:=i.ToString;
    StringGrid2.Cells[1,i]:=  FormatFloat('0.00',XY02[i-1,0]);
    StringGrid2.Cells[2,i]:=  FormatFloat('0.00',XY02[i-1,1]);
  end;

  //StringGrid1.Refresh;
  //StringGrid1.Repaint;
end;


procedure TForm1.MenuItem11Click(Sender: TObject);
var
  i: Integer;
  P_:integer;
begin
  //Label1.Caption:='# X:Y';
  chPointsLineSeries1.Clear;
  for i := 1 to 10 do
  begin
    P_:=i-1;
    chPointsLineSeries1.AddXY(P_, P_*10);
    XY01[P_,0]:=chPointsLineSeries1.GetXValue(i-1);
    XY01[P_,1]:=chPointsLineSeries1.GetYValue(i-1);
    StringGrid1.Cells[1,i]:=  FormatFloat('0.00',XY01[P_,0]);
    StringGrid1.Cells[2,i]:=  FormatFloat('0.00',XY01[P_,1]);
    //Label1.Caption:=Label1.Caption+chr(13)+i.ToString + ' ' + FormatFloat('0.00',chPointsLineSeries1.GetXValue(P_)) + ':' + FormatFloat('0.00',chPointsLineSeries1.GetYValue(P_));
  end;
  //edit41.Caption:=XY[0,0].ToString;
  //edit51.Caption:=XY[0,0].ToString;
end;

procedure TForm1.MenuItem12Click(Sender: TObject);
var
  i: Integer;
  P_:integer;
begin
  //Label1.Caption:='# X:Y';
  chPointsLineSeries1.Clear;
  for i := 1 to 10 do
  begin
    P_:=i-1;
    chPointsLineSeries1.AddXY(P_, (10-P_)*10);
    XY01[P_,0]:=chPointsLineSeries1.GetXValue(i-1);
    XY01[P_,1]:=chPointsLineSeries1.GetYValue(i-1);
    StringGrid1.Cells[1,i]:=  FormatFloat('0.00',XY01[P_,0]);
    StringGrid1.Cells[2,i]:=  FormatFloat('0.00',XY01[P_,1]);
    //Label1.Caption:=Label1.Caption+chr(13)+i.ToString + ' ' + FormatFloat('0.00',chPointsLineSeries1.GetXValue(P_)) + ':' + FormatFloat('0.00',chPointsLineSeries1.GetYValue(P_));
  end;
end;

procedure TForm1.MenuItem13Click(Sender: TObject);
var
  i: Integer;
  P_:integer;
begin
  //Label1.Caption:='# X:Y';
  chPointsLineSeries1.Clear;
  for i := 1 to 10 do
  begin
    P_:=i-1;
    chPointsLineSeries1.AddXY(P_, (i*i)-(2*P_));
    XY01[P_,0]:=chPointsLineSeries1.GetXValue(i-1);
    XY01[P_,1]:=chPointsLineSeries1.GetYValue(i-1);
    StringGrid1.Cells[1,i]:=  FormatFloat('0.00',XY01[P_,0]);
    StringGrid1.Cells[2,i]:=  FormatFloat('0.00',XY01[P_,1]);
    //Label1.Caption:=Label1.Caption+chr(13)+i.ToString + ' ' + FormatFloat('0.00',chPointsLineSeries1.GetXValue(P_)) + ':' + FormatFloat('0.00',chPointsLineSeries1.GetYValue(P_));
  end;
end;

procedure TForm1.MenuItem14Click(Sender: TObject);
var
  i: Integer;
  P_:integer;
begin
  //Label1.Caption:='# X:Y';
  chPointsLineSeries1.Clear;
  for i := 1 to 10 do
  begin
    P_:=i-1;
    chPointsLineSeries1.AddXY(P_, 100-(i*i));
    XY01[P_,0]:=chPointsLineSeries1.GetXValue(i-1);
    XY01[P_,1]:=chPointsLineSeries1.GetYValue(i-1);
    StringGrid1.Cells[1,i]:=  FormatFloat('0.00',XY01[P_,0]);
    StringGrid1.Cells[2,i]:=  FormatFloat('0.00',XY01[P_,1]);
    //Label1.Caption:=Label1.Caption+chr(13)+i.ToString + ' ' + FormatFloat('0.00',chPointsLineSeries1.GetXValue(P_)) + ':' + FormatFloat('0.00',chPointsLineSeries1.GetYValue(P_));
  end;
end;

procedure TForm1.MenuItem15Click(Sender: TObject);
var
  i: Integer;
  P_:integer;
begin
  //Label1.Caption:='# X:Y';
  chPointsLineSeries1.Clear;
  for i := 1 to 10 do
  begin
    P_:=i-1;
    chPointsLineSeries1.AddXY(P_, 100/(i*1.01));
    XY01[P_,0]:=chPointsLineSeries1.GetXValue(i-1);
    XY01[P_,1]:=chPointsLineSeries1.GetYValue(i-1);
    StringGrid1.Cells[1,i]:=  FormatFloat('0.00',XY01[P_,0]);
    StringGrid1.Cells[2,i]:=  FormatFloat('0.00',XY01[P_,1]);
    //Label1.Caption:=Label1.Caption+chr(13)+i.ToString + ' ' + FormatFloat('0.00',chPointsLineSeries1.GetXValue(P_)) + ':' + FormatFloat('0.00',chPointsLineSeries1.GetYValue(P_));
  end;
end;

procedure TForm1.MenuItem19Click(Sender: TObject);
var
  i: Integer;
  P_:integer;
begin
  //Label1.Caption:='# X:Y';
  chPointsLineSeries2.Clear;
  for i := 1 to 10 do
  begin
    P_:=i-1;
    chPointsLineSeries2.AddXY(P_, (i*i)-(2*P_));
    XY02[P_,0]:=chPointsLineSeries2.GetXValue(i-1);
    XY02[P_,1]:=chPointsLineSeries2.GetYValue(i-1);
    StringGrid2.Cells[1,i]:=  FormatFloat('0.00',XY02[P_,0]);
    StringGrid2.Cells[2,i]:=  FormatFloat('0.00',XY02[P_,1]);
    //Label1.Caption:=Label1.Caption+chr(13)+i.ToString + ' ' + FormatFloat('0.00',chPointsLineSeries2.GetXValue(P_)) + ':' + FormatFloat('0.00',chPointsLineSeries2.GetYValue(P_));
  end;
end;

procedure TForm1.MenuItem1Click(Sender: TObject);
var
  i:integer;
  s: string;
  MyIni: TIniFile;
  //User: string;
  //Attempts: Integer;
  //IsActive: Boolean;
begin
  if (ListBox1.ItemIndex<0) then exit;
  if CheckDirectory('Parameter',Memo1) then begin Showmessage('Folder Parameter Error'); exit; end;

  s:= GetCurrentDir+'\Parameter\'+ ListBox1.Items[ListBox1.ItemIndex];
  Label1.Caption:=ListBox1.Items[ListBox1.ItemIndex];

  if FileExists(s) then
  begin
    MyIni := TIniFile.Create(s);
    try
      //MyIni.WriteString('User-Settings', 'Username', 'gfgg');
      //MyIni.WriteInteger('DB-INFO', 'MaxAttempts', 255522);
      //MyIni.WriteBool('Settings', 'AutoLogin', true);
      //User := MyIni.ReadString('User-Settings', 'Username', 'Guest');
      //Attempts := MyIni.ReadInteger('DB-INFO', 'MaxAttempts', 3);
      //IsActive := MyIni.ReadBool('Settings', 'AutoLogin', False);

      chPointsLineSeries1.Clear;
      for i:=1 to 10 do
      begin
        StringGrid1.Cells[1,i] := FormatFloat('0.00',StrToFloat(StrFloatToStr(MyIni.ReadString('XY', 'X'+i.ToString, '0.00'))));
        StringGrid1.Cells[2,i] := FormatFloat('0.00',StrToFloat(StrFloatToStr(MyIni.ReadString('XY', 'Y'+i.ToString, '0.00'))));

        chPointsLineSeries1.AddXY(StrToFloat(StringGrid1.Cells[1,i]),StrToFloat(StringGrid1.Cells[2,i]));
        XY01[i-1,0]:=chPointsLineSeries1.GetXValue(i-1);
        XY01[i-1,1]:=chPointsLineSeries1.GetYValue(i-1);
      end;
    finally
      // Always free the object
      MyIni.Free;
    end;
  end
  else
  begin
    Showmessage('File not found');
  end;
end;

procedure TForm1.MenuItem20Click(Sender: TObject);
var
  i: Integer;
  P_:integer;
begin
  //Label1.Caption:='# X:Y';
  chPointsLineSeries2.Clear;
  for i := 1 to 10 do
  begin
    P_:=i-1;
    chPointsLineSeries2.AddXY(P_, 100-(i*i));
    XY02[P_,0]:=chPointsLineSeries2.GetXValue(i-1);
    XY02[P_,1]:=chPointsLineSeries2.GetYValue(i-1);
    StringGrid2.Cells[1,i]:=  FormatFloat('0.00',XY02[P_,0]);
    StringGrid2.Cells[2,i]:=  FormatFloat('0.00',XY02[P_,1]);
    //Label1.Caption:=Label1.Caption+chr(13)+i.ToString + ' ' + FormatFloat('0.00',chPointsLineSeries2.GetXValue(P_)) + ':' + FormatFloat('0.00',chPointsLineSeries2.GetYValue(P_));
  end;
end;

procedure TForm1.MenuItem21Click(Sender: TObject);
var
  i: Integer;
  P_:integer;
begin
  //Label1.Caption:='# X:Y';
  chPointsLineSeries2.Clear;
  for i := 1 to 10 do
  begin
    P_:=i-1;
    chPointsLineSeries2.AddXY(P_, 100/(i*1.01));
    XY02[P_,0]:=chPointsLineSeries2.GetXValue(i-1);
    XY02[P_,1]:=chPointsLineSeries2.GetYValue(i-1);
    StringGrid2.Cells[1,i]:=  FormatFloat('0.00',XY02[P_,0]);
    StringGrid2.Cells[2,i]:=  FormatFloat('0.00',XY02[P_,1]);
    //Label1.Caption:=Label1.Caption+chr(13)+i.ToString + ' ' + FormatFloat('0.00',chPointsLineSeries2.GetXValue(P_)) + ':' + FormatFloat('0.00',chPointsLineSeries2.GetYValue(P_));
  end;
end;

procedure TForm1.MenuItem22Click(Sender: TObject);
begin
  ctPointsDataPointDragTool1.Enabled:=True;
  ctPointsDataPointDragTool2.Enabled:=false;
  chPointsLineSeries1.Active:=True;
  chPointsLineSeries2.Active:=False;
end;

procedure TForm1.MenuItem23Click(Sender: TObject);
begin
  ctPointsDataPointDragTool1.Enabled:=False;
  ctPointsDataPointDragTool2.Enabled:=True;
  chPointsLineSeries1.Active:=False;
  chPointsLineSeries2.Active:=True;
end;

procedure TForm1.MenuItem24Click(Sender: TObject);
begin
  ctPointsDataPointDragTool1.Enabled:=False;
  ctPointsDataPointDragTool2.Enabled:=False;
  chPointsLineSeries1.Active:=True;
  chPointsLineSeries2.Active:=True;
end;

procedure TForm1.MenuItem2Click(Sender: TObject);
var
  i:integer;
  s: string;
  MyIni: TIniFile;
  //User: string;
  //Attempts: Integer;
  //IsActive: Boolean;
begin
  if (ListBox1.ItemIndex<0) then exit;
  if CheckDirectory('Parameter',Memo1) then begin Showmessage('Folder Parameter Error'); exit; end;

  s:= GetCurrentDir+'\Parameter\'+ ListBox1.Items[ListBox1.ItemIndex];
  Label2.Caption:=ListBox1.Items[ListBox1.ItemIndex];

  if FileExists(s) then
  begin
    MyIni := TIniFile.Create(s);
    try
      //MyIni.WriteString('User-Settings', 'Username', 'gfgg');
      //MyIni.WriteInteger('DB-INFO', 'MaxAttempts', 255522);
      //MyIni.WriteBool('Settings', 'AutoLogin', true);
      //User := MyIni.ReadString('User-Settings', 'Username', 'Guest');
      //Attempts := MyIni.ReadInteger('DB-INFO', 'MaxAttempts', 3);
      //IsActive := MyIni.ReadBool('Settings', 'AutoLogin', False);

      chPointsLineSeries2.Clear;
      for i:=1 to 10 do
      begin
        StringGrid2.Cells[1,i] := FormatFloat('0.00',StrToFloat(StrFloatToStr(MyIni.ReadString('XY', 'X'+i.ToString, '0.00'))));
        StringGrid2.Cells[2,i] := FormatFloat('0.00',StrToFloat(StrFloatToStr(MyIni.ReadString('XY', 'Y'+i.ToString, '0.00'))));

        chPointsLineSeries2.AddXY(StrToFloat(StringGrid2.Cells[1,i]),StrToFloat(StringGrid2.Cells[2,i]));
        XY02[i-1,0]:=chPointsLineSeries2.GetXValue(i-1);
        XY02[i-1,1]:=chPointsLineSeries2.GetYValue(i-1);
      end;
    finally
      // Always free the object
      MyIni.Free;
    end;
  end
  else
  begin
    Showmessage('File not found');
  end;
end;

procedure TForm1.MenuItem4Click(Sender: TObject);
var
  s_Source:string;
  s_Modify:string;
  i:integer;
  p_:integer;
  ResultCode:integer;
begin
  if (ListBox1.ItemIndex<0) then begin Showmessage('No file select'); exit;  end;
  Unit3.Rename:=ListBox1.Items[ListBox1.ItemIndex];
  //showmessage(Unit3.Rename);
  Form2 := TForm2.Create(Nil);
  //if Form2.ShowModal = mrNone then
  //begin

  //end;

  try
    Form2.ShowModal; // Use Show() if you want it to be non-modal
  finally
    Form2.Free;
  end;

  if ( not Unit3.Rename_Ok) then exit;
  //showmessage(Unit3.Rename);

  if (Unit3.Rename=ListBox1.Items[ListBox1.ItemIndex]) then exit;

  if (trim(Unit3.Rename) ='') then begin Showmessage('No file to save'); exit; end;
  //if (trim(Unit3.Rename) ='') then begin Unit3.Rename:=FormatDateTime('DD',  Now)+'_'+FormatDateTime('MM',  Now)+'_'+FormatDateTime('YYYY',  Now)+'_'+FormatDateTime('hh',  Now)+'_'+FormatDateTime('nn',  Now)+'_'+FormatDateTime('ss',  Now) end;
    p_:=pos('.',LowerCase(Unit3.Rename));
    if (p_=1) then begin Showmessage('error file name'); exit; end;
    p_:=pos('<',LowerCase(Unit3.Rename));
    if (p_>0) then begin Showmessage('error file name'); exit; end;
    p_:=pos('>',LowerCase(Unit3.Rename));
    if (p_>0) then begin Showmessage('error file name'); exit; end;
    p_:=pos('?',LowerCase(Unit3.Rename));
    if (p_>0) then begin Showmessage('error file name'); exit; end;
    p_:=pos(':',LowerCase(Unit3.Rename));
    if (p_>0) then begin Showmessage('error file name'); exit; end;
    p_:=pos('/',LowerCase(Unit3.Rename));
    if (p_>0) then begin Showmessage('error file name'); exit; end;
    p_:=pos('\',LowerCase(Unit3.Rename));
    if (p_>0) then begin Showmessage('error file name'); exit; end;

    p_:=pos('.parameter',LowerCase(Unit3.Rename));
    if (p_>1) then
      Unit3.Rename := Unit3.Rename
    else
      Unit3.Rename := Unit3.Rename+'.Parameter';

    s_Source:= GetCurrentDir+'\Parameter\'+ ListBox1.Items[ListBox1.ItemIndex];
    s_Modify:= GetCurrentDir+'\Parameter\'+ Unit3.Rename;

    if not FileExists(s_Source) then
    begin
      Showmessage('File not exists');
    end
    else
    begin

      ResultCode := Application.MessageBox('Rename parameter' + sLineBreak + '!!!', 'Confirm',MB_ICONQUESTION + MB_YESNO);
      if (ResultCode = IDYES) then
      begin  end
      else
      begin exit; end;

      if RenameFile(PChar(s_Source),PChar(s_Modify)) then
      begin
        Showmessage('File renamed successfully');
      end
      else
        Showmessage('Error: Unable to renamed file');
    end;

    ListBox1.ItemIndex:=-1;
    MenuItem6Click(Sender);
    if FileExists(s_Modify) then
    for i:=0 to ListBox1.Count-1 do
    begin
      if (ListBox1.Items[i] = Unit3.Rename) then  begin ListBox1.ItemIndex:=i; Break; end;
    end;
  end;

procedure TForm1.MenuItem6Click(Sender: TObject);
var
  i:integer;
  FileList: TStringList;
  P_: Integer;
  s:string;
begin

  if CheckDirectory('Parameter',Memo1) then begin Showmessage('Folder Parameter Error'); ListBox1.Clear; exit; end;

  if (ListBox1.ItemIndex>=0) then
    s:=ListBox1.Items[ListBox1.ItemIndex]
  else
    s:='';

  ListBox1.Clear;

  FileList := FindAllFiles(GetCurrentDir+'\Parameter', '*', True);
  try
    //ShowMessage('Found ' + IntToStr(FileList.Count) + ' files.');
    if FileList.Count > 0 then
    begin
      for i := 0 to FileList.Count-1 do
      begin
        //P_ := Pos('.Parameter', FileList.Strings[i]);
        P_:=pos('.parameter',LowerCase(FileList.Strings[i]));
        if (P_ >=1) then ListBox1.Items.Add(ExtractFileName(FileList.Strings[i]));
      end;
    end;
  finally
    FileList.Free;
  end;

  ListBox1.ItemIndex:=-1;

  for i:=0 to  ListBox1.Count-1 do
  begin
    if (ListBox1.Items[i]=s) then  begin ListBox1.ItemIndex:=i; Break; end;
  end;

end;

procedure TForm1.MenuItem7Click(Sender: TObject);
var
  s:string;
  ResultCode:integer;
begin
  if (ListBox1.ItemIndex<0) then begin Showmessage('No file select'); exit;  end;

  s:= GetCurrentDir+'\Parameter\'+ ListBox1.Items[ListBox1.ItemIndex];

  if not FileExists(s) then
  begin
    Showmessage('File not exists');
  end
  else
  begin

    ResultCode := Application.MessageBox('Delete parameter' + sLineBreak + '!!!', 'Confirm',MB_ICONQUESTION + MB_YESNO);
    if (ResultCode = IDYES) then
    begin  end
    else
    begin exit; end;

    if DeleteFile(PChar(s)) then
      Showmessage('File deleted successfully')
    else
      Showmessage('Error: Unable to delete file');
  end;
  ListBox1.ItemIndex:=-1;
  MenuItem6Click(Sender);
end;

procedure TForm1.SaveAsSource1Click(Sender: TObject);
var
  i:integer;
  s: string;
  p_:integer;
  MyIni: TIniFile;
  //User: string;
  //Attempts: Integer;
  //IsActive: Boolean;
  ResultCode: Integer;
  DirPath: string;
begin
  with TSaveDialog.Create(Self) do
        begin
          InitialDir:=GetCurrentDir+'\Parameter';
          Filename := 'Source1_'+FormatDateTime('DD',  Now)+'_'+FormatDateTime('MM',  Now)+'_'+FormatDateTime('YYYY',  Now)+'_'+FormatDateTime('hh',  Now)+'_'+FormatDateTime('nn',  Now)+'_'+FormatDateTime('ss',  Now)+'.Parameter';
          if Execute then
            s := FileName
          else
          begin
            Free; exit;
          end;
          Free;
        end;

  p_:=pos('.parameter',LowerCase(s));
  if (p_>1) then
    s:= s
  else
    s:= s+'.Parameter';

  DirPath := ExtractFilePath(s);
  if not DirectoryExists(DirPath) then begin Showmessage('Directory Not Exists'); exit; end;

  if FileExists(s) then
  begin
    ResultCode := Application.MessageBox('Over write file?' + sLineBreak + '!!!', 'Confirm',MB_ICONQUESTION + MB_YESNO);
    if (ResultCode = IDYES) then
      begin  end
    else
      begin exit; end;
  end;

  //if FileExists(s) then
  //begin
    MyIni := TIniFile.Create(s);
    try
      //MyIni.WriteString('User-Settings', 'Username', 'gfgg');
      //MyIni.WriteInteger('DB-INFO', 'MaxAttempts', 255522);
      //MyIni.WriteBool('Settings', 'AutoLogin', true);
      //User := MyIni.ReadString('User-Settings', 'Username', 'Guest');
      //Attempts := MyIni.ReadInteger('DB-INFO', 'MaxAttempts', 3);
      //IsActive := MyIni.ReadBool('Settings', 'AutoLogin', False);

      for i:=1 to 10 do
      begin
        MyIni.WriteString('XY', 'X'+i.ToString, StrFloatToStr(StringGrid1.Cells[1,i]));
        MyIni.WriteString('XY', 'Y'+i.ToString, StrFloatToStr(StringGrid1.Cells[2,i]));

      end;


    finally
      // Always free the object
      MyIni.Free;
    end;
  //end
  //else
  if not FileExists(s) then
  begin
    Showmessage('Can not save file');
    exit;
  end
  else
    MenuItem6Click(Sender);

  if ListBox1.Count <= 0 then exit;
  s:=ExtractFileName(s);
  ListBox1.ItemIndex:=-1;
  Label1.Caption:='';
  for i:=0 to ListBox1.Count-1 do
  begin
    if ListBox1.Items[i]=s then begin ListBox1.ItemIndex:=i; Label1.Caption:=s; break; end;
  end;

end;

procedure TForm1.SaveAsSource2Click(Sender: TObject);
var
  i:integer;
  s: string;
  p_:integer;
  MyIni: TIniFile;
  //User: string;
  //Attempts: Integer;
  //IsActive: Boolean;
  ResultCode: Integer;
  DirPath: string;
begin
  with TSaveDialog.Create(Self) do
        begin
          InitialDir:=GetCurrentDir+'\Parameter';
          Filename := 'Source2_'+FormatDateTime('DD',  Now)+'_'+FormatDateTime('MM',  Now)+'_'+FormatDateTime('YYYY',  Now)+'_'+FormatDateTime('hh',  Now)+'_'+FormatDateTime('nn',  Now)+'_'+FormatDateTime('ss',  Now)+'.Parameter';
          if Execute then
            s := FileName
          else
          begin
            Free; exit;
          end;
          Free;
        end;

  p_:=pos('.parameter',LowerCase(s));
  if (p_>1) then
    s:= s
  else
    s:= s+'.Parameter';

  DirPath := ExtractFilePath(s);
  if not DirectoryExists(DirPath) then begin Showmessage('Directory Not Exists'); exit; end;

  if FileExists(s) then
  begin
    ResultCode := Application.MessageBox('Over write file?' + sLineBreak + '!!!', 'Confirm',MB_ICONQUESTION + MB_YESNO);
    if (ResultCode = IDYES) then
      begin  end
    else
      begin exit; end;
  end;

  //if FileExists(s) then
  //begin
    MyIni := TIniFile.Create(s);
    try
      //MyIni.WriteString('User-Settings', 'Username', 'gfgg');
      //MyIni.WriteInteger('DB-INFO', 'MaxAttempts', 255522);
      //MyIni.WriteBool('Settings', 'AutoLogin', true);
      //User := MyIni.ReadString('User-Settings', 'Username', 'Guest');
      //Attempts := MyIni.ReadInteger('DB-INFO', 'MaxAttempts', 3);
      //IsActive := MyIni.ReadBool('Settings', 'AutoLogin', False);

      for i:=1 to 10 do
      begin
        MyIni.WriteString('XY', 'X'+i.ToString, StrFloatToStr(StringGrid2.Cells[1,i]));
        MyIni.WriteString('XY', 'Y'+i.ToString, StrFloatToStr(StringGrid2.Cells[2,i]));

      end;


    finally
      // Always free the object
      MyIni.Free;
    end;
  //end
  //else
  if not FileExists(s) then
  begin
    Showmessage('Can not save file');
    exit;
  end
  else
    MenuItem6Click(Sender);

  if ListBox1.Count <= 0 then exit;
  s:=ExtractFileName(s);
  ListBox1.ItemIndex:=-1;
  Label2.Caption:='';
  for i:=0 to ListBox1.Count-1 do
  begin
    if ListBox1.Items[i]=s then begin ListBox1.ItemIndex:=i; Label2.Caption:=s; break; end;
  end;

end;

procedure TForm1.Source1_SaveAsClick(Sender: TObject);
begin
  SaveAsSource1Click(Sender);
end;

procedure TForm1.Source2_SaveAsClick(Sender: TObject);
begin
  SaveAsSource2Click(Sender);
end;

procedure TForm1.StringGrid1EditingDone(Sender: TObject);
var
  i:integer;
  P_:integer;
  Check_:boolean;
begin
  chPointsLineSeries1.Clear;
      for i:=1 to 10 do
      begin
        StringGrid1.Cells[1,i] := FormatFloat('0.00',StrToFloat(StrFloatToStr(StringGrid1.Cells[1,i])));
        StringGrid1.Cells[2,i] := FormatFloat('0.00',StrToFloat(StrFloatToStr(StringGrid1.Cells[2,i])));

        chPointsLineSeries1.AddXY(StrToFloat(StringGrid1.Cells[1,i]),StrToFloat(StringGrid1.Cells[2,i]));
        //XY[i-1,0]:=chPointsLineSeries1.GetXValue(i-1);
        //XY[i-1,1]:=chPointsLineSeries1.GetYValue(i-1);
      end;

  for i := 0 to 9 do
  begin
    Check_:=false;
    if (chPointsLineSeries1.GetXValue(i)>10) then  chPointsLineSeries1.SetXValue(i,10);
    if (chPointsLineSeries1.GetXValue(i)<0) then  chPointsLineSeries1.SetXValue(i,0);
    if (chPointsLineSeries1.GetYValue(i)>100) then  chPointsLineSeries1.SetYValue(i,100);
    if (chPointsLineSeries1.GetYValue(i)<0) then  chPointsLineSeries1.SetYValue(i,0);
    if (XY01[i,0]<>chPointsLineSeries1.GetXValue(i)) then  Check_:=true;
    if (XY01[i,1]<>chPointsLineSeries1.GetYValue(i)) then  Check_:=true;

    P_:=i+1;


    if ((i>=0) and (i<=8) and Check_) then
    begin
      if (chPointsLineSeries1.GetXValue(i)>chPointsLineSeries1.GetXValue(i+1)) then
      begin
        chPointsLineSeries1.SetXValue(i,chPointsLineSeries1.GetXValue(i+1)-0.1);
        //Label1.Caption:=Label1.Caption+chr(13)+P_.ToString + '>>';
      end;
    end;
    if ((i>=1) and (i<=9) and Check_) then
    begin
      if (chPointsLineSeries1.GetXValue(i)<chPointsLineSeries1.GetXValue(i-1)) then
      begin
        chPointsLineSeries1.SetXValue(i,chPointsLineSeries1.GetXValue(i-1)+0.1);
        //Label1.Caption:=Label1.Caption+chr(13)+P_.ToString + '<<';
      end;
    end;

    //Label1.Caption:=Label1.Caption+chr(13)+P_.ToString + ' ' + FormatFloat('0.00',chPointsLineSeries1.GetXValue(i)) + ':' + FormatFloat('0.00',chPointsLineSeries1.GetYValue(i));
    XY01[i,0]:=chPointsLineSeries1.GetXValue(i);
    XY01[i,1]:=chPointsLineSeries1.GetYValue(i);
    StringGrid1.Cells[1,P_]:=  FormatFloat('0.00',XY01[i,0]);
    StringGrid1.Cells[2,P_]:=  FormatFloat('0.00',XY01[i,1]);
  end;
end;

procedure TForm1.StringGrid2EditingDone(Sender: TObject);
var
  i:integer;
  P_:integer;
  Check_:boolean;
begin
  chPointsLineSeries2.Clear;
      for i:=1 to 10 do
      begin
        StringGrid2.Cells[1,i] := FormatFloat('0.00',StrToFloat(StrFloatToStr(StringGrid2.Cells[1,i])));
        StringGrid2.Cells[2,i] := FormatFloat('0.00',StrToFloat(StrFloatToStr(StringGrid2.Cells[2,i])));

        chPointsLineSeries2.AddXY(StrToFloat(StringGrid2.Cells[1,i]),StrToFloat(StringGrid2.Cells[2,i]));
        //XY[i-1,0]:=chPointsLineSeries1.GetXValue(i-1);
        //XY[i-1,1]:=chPointsLineSeries1.GetYValue(i-1);
      end;

  for i := 0 to 9 do
  begin
    Check_:=false;
    if (chPointsLineSeries2.GetXValue(i)>10) then  chPointsLineSeries2.SetXValue(i,10);
    if (chPointsLineSeries2.GetXValue(i)<0) then  chPointsLineSeries2.SetXValue(i,0);
    if (chPointsLineSeries2.GetYValue(i)>100) then  chPointsLineSeries2.SetYValue(i,100);
    if (chPointsLineSeries2.GetYValue(i)<0) then  chPointsLineSeries2.SetYValue(i,0);
    if (XY02[i,0]<>chPointsLineSeries2.GetXValue(i)) then  Check_:=true;
    if (XY02[i,1]<>chPointsLineSeries2.GetYValue(i)) then  Check_:=true;

    P_:=i+1;


    if ((i>=0) and (i<=8) and Check_) then
    begin
      if (chPointsLineSeries2.GetXValue(i)>chPointsLineSeries2.GetXValue(i+1)) then
      begin
        chPointsLineSeries2.SetXValue(i,chPointsLineSeries2.GetXValue(i+1)-0.1);
        //Label1.Caption:=Label1.Caption+chr(13)+P_.ToString + '>>';
      end;
    end;
    if ((i>=1) and (i<=9) and Check_) then
    begin
      if (chPointsLineSeries2.GetXValue(i)<chPointsLineSeries2.GetXValue(i-1)) then
      begin
        chPointsLineSeries2.SetXValue(i,chPointsLineSeries2.GetXValue(i-1)+0.1);
        //Label1.Caption:=Label1.Caption+chr(13)+P_.ToString + '<<';
      end;
    end;

    //Label1.Caption:=Label1.Caption+chr(13)+P_.ToString + ' ' + FormatFloat('0.00',chPointsLineSeries1.GetXValue(i)) + ':' + FormatFloat('0.00',chPointsLineSeries1.GetYValue(i));
    XY02[i,0]:=chPointsLineSeries2.GetXValue(i);
    XY02[i,1]:=chPointsLineSeries2.GetYValue(i);
    StringGrid2.Cells[1,P_]:=  FormatFloat('0.00',XY02[i,0]);
    StringGrid2.Cells[2,P_]:=  FormatFloat('0.00',XY02[i,1]);
  end;
end;

procedure TForm1.ctPointsDataPointDragTool1AfterMouseUp(ATool: TChartTool; APoint: TPoint);
var
  i: Integer;
  P_:integer;
  Check_:boolean;
begin
  //Label1.Caption:='# X:Y';
  for i := 0 to 9 do
  begin
    Check_:=false;
    chPointsLineSeries1.SetXValue(i,StrToFloat(FormatFloat('0.00',chPointsLineSeries1.GetXValue(i))));
    chPointsLineSeries1.SetYValue(i,StrToFloat(FormatFloat('0.00',chPointsLineSeries1.GetYValue(i))));

    if (chPointsLineSeries1.GetXValue(i)>10) then  chPointsLineSeries1.SetXValue(i,10);
    if (chPointsLineSeries1.GetXValue(i)<0) then  chPointsLineSeries1.SetXValue(i,0);
    if (chPointsLineSeries1.GetYValue(i)>100) then  chPointsLineSeries1.SetYValue(i,100);
    if (chPointsLineSeries1.GetYValue(i)<0) then  chPointsLineSeries1.SetYValue(i,0);
    if (XY01[i,0]<>chPointsLineSeries1.GetXValue(i)) then  Check_:=true;
    if (XY01[i,1]<>chPointsLineSeries1.GetYValue(i)) then  Check_:=true;

    P_:=i+1;


    if ((i>=0) and (i<=8) and Check_) then
    begin
      if (chPointsLineSeries1.GetXValue(i)>chPointsLineSeries1.GetXValue(i+1)) then
      begin
        chPointsLineSeries1.SetXValue(i,chPointsLineSeries1.GetXValue(i+1)-0.1);
        //Label1.Caption:=Label1.Caption+chr(13)+P_.ToString + '>>';
      end;
    end;
    if ((i>=1) and (i<=9) and Check_) then
    begin
      if (chPointsLineSeries1.GetXValue(i)<chPointsLineSeries1.GetXValue(i-1)) then
      begin
        chPointsLineSeries1.SetXValue(i,chPointsLineSeries1.GetXValue(i-1)+0.1);
        //Label1.Caption:=Label1.Caption+chr(13)+P_.ToString + '<<';
      end;
    end;

    //Label1.Caption:=Label1.Caption+chr(13)+P_.ToString + ' ' + FormatFloat('0.00',chPointsLineSeries1.GetXValue(i)) + ':' + FormatFloat('0.00',chPointsLineSeries1.GetYValue(i));
    XY01[i,0]:=chPointsLineSeries1.GetXValue(i);
    XY01[i,1]:=chPointsLineSeries1.GetYValue(i);
    StringGrid1.Cells[1,P_]:=  FormatFloat('0.00',XY01[i,0]);
    StringGrid1.Cells[2,P_]:=  FormatFloat('0.00',XY01[i,1]);
  end;
end;

end.

