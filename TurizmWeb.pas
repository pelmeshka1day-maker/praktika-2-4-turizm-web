unit TurizmWeb;

interface

uses
  System.SysUtils, System.Classes, Web.HTTPApp, Data.DB, Data.Win.ADODB;

type
  TWebModule1 = class(TWebModule)
    procedure WebModule1DefaultHandlerAction(Sender: TObject;
      Request: TWebRequest; Response: TWebResponse; var Handled: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  WebModuleClass: TComponentClass = TWebModule1;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

const
  SQL_TEXT =
    'SELECT k.fio, o.nazvanie AS otel, t.nazvanie AS tip, b.cena ' +
    'FROM bronirovaniya b ' +
    'JOIN klienty k ON b.id_klienta = k.id_klienta ' +
    'JOIN oteli o ON b.id_otelya = o.id_otelya ' +
    'JOIN tipy_turov t ON b.id_tipa = t.id_tipa';

procedure TWebModule1.WebModule1DefaultHandlerAction(Sender: TObject;
  Request: TWebRequest; Response: TWebResponse; var Handled: Boolean);
var
  S: string;
  Conn: TADOConnection;
  Q: TADOQuery;
begin
  Response.ContentType := 'text/html; charset=utf-8';

  S :=
    '<html><head><meta charset="utf-8">' +
    '<title>Turizm - bronirovaniya</title></head><body>' +
    '<h1>Bronirovaniya turov</h1>';

  Conn := TADOConnection.Create(nil);
  Q := nil;
  try
    Q := TADOQuery.Create(nil);
    try
      Conn.LoginPrompt := False;
      Conn.KeepConnection := False;
      Conn.ConnectionString :=
        'Provider=MSDASQL.1;' +
        'Driver={ODBC Driver 18 for SQL Server};' +
        'Server=localhost\SQLEXPRESS;' +
        'Database=turizm;' +
        'Uid=turizm_app;' +
        'Pwd=TurizmApp2026;' +
        'Encrypt=optional;' +
        'TrustServerCertificate=Yes;';

      Q.Connection := Conn;
      Q.SQL.Text := SQL_TEXT;

      S := S +
        '<table border="1" cellpadding="5">' +
        '<tr><th>Klient</th><th>Otel</th><th>Tip</th><th>Cena</th></tr>';

      Conn.Connected := True;
      Q.Open;
      try
        while not Q.Eof do
        begin
          S := S + Format(
            '<tr><td>%s</td><td>%s</td><td>%s</td><td>%s</td></tr>',
            [Q.FieldByName('fio').AsString,
             Q.FieldByName('otel').AsString,
             Q.FieldByName('tip').AsString,
             Q.FieldByName('cena').AsString]);
          Q.Next;
        end;
      finally
        Q.Close;
        Conn.Connected := False;
      end;

      S := S + '</table>';
    except
      on E: Exception do
        S := S + '<p style="color:red"><b>Oshibka:</b> ' + E.Message + '</p>';
    end;
    Q.Free;
  finally
    Conn.Free;
  end;

  Response.Content := S + '</body></html>';
end;

end.
