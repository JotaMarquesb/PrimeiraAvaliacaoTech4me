unit unitCalculadoraMedia;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.ImageList, Vcl.ImgList,
  Vcl.VirtualImageList, Vcl.BaseImageCollection, Vcl.ImageCollection,
  Vcl.StdCtrls;

type
  TfrmCalculadoraMediaEscolar = class(TForm)
    edtPrimeiraNota: TEdit;
    edtSegundaNota: TEdit;
    edtTerceiraNota: TEdit;
    lblPrimeiraNota: TLabel;
    lblSegundaNota: TLabel;
    lblTerceiraNota: TLabel;
    btnCalcularMedia: TButton;
    icColecaoIcones: TImageCollection;
    vilIcones: TVirtualImageList;
    procedure btnCalcularMediaClick(Sender: TObject);
    procedure edtNotaKeyPress(Sender: TObject; var Key: Char);
  private
    function VerificaNotaDigitada(Edit: TEdit; out Nota: Double): Boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCalculadoraMediaEscolar: TfrmCalculadoraMediaEscolar;

implementation

{$R *.dfm}

function TfrmCalculadoraMediaEscolar.VerificaNotaDigitada(Edit: TEdit; out Nota: Double): Boolean;
begin
  Result := False;

  if not TryStrToFloat(Edit.Text, Nota) then
    Exit;

  if (Nota < 0) or (Nota > 10) then
    Exit;

  Result := True;
end;

procedure TfrmCalculadoraMediaEscolar.edtNotaKeyPress(Sender: TObject; var Key: Char);
begin
  if not (Key in ['0'..'9', ',', #8]) then
  begin
    Key := #0;
  end;
end;


procedure TfrmCalculadoraMediaEscolar.btnCalcularMediaClick(Sender: TObject);
var
  PrimeiraNota, SegundaNota, TerceiraNota, media: double;
  Mensagem: string;

begin
  if not VerificaNotaDigitada(edtPrimeiraNota, PrimeiraNota) or
     not VerificaNotaDigitada(edtSegundaNota, SegundaNota) or
     not VerificaNotaDigitada(edtTerceiraNota, TerceiraNota) then
  begin
    ShowMessage('A nota da avaliação precisa ser entre 0 e 10. Verifique!');
    Exit;
  end;

  media := (PrimeiraNota + SegundaNota + TerceiraNota)/3;

    if media >= 7.0 then
      Mensagem := 'Aluno aprovado!'
    else if (media < 7.0) and (media >= 5.0) then
      Mensagem := 'Aluno em recuperação!'
    else
      Mensagem := 'Aluno reprovado!';

  ShowMessage ('A média do aluno foi ' + FormatFloat('0.0#', Media) + '. ' + Mensagem);
  end;

end.
