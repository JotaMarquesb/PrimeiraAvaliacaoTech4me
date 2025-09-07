program PrimeiraAvaliacao;

uses
  Vcl.Forms,
  unitCalculadoraMedia in 'unitCalculadoraMedia.pas' {frmCalculadoraMediaEscolar};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfrmCalculadoraMediaEscolar, frmCalculadoraMediaEscolar);
  Application.Run;
end.
