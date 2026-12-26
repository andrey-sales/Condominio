<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Home2.aspx.cs" Inherits="Projeto1.Home2" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml" lang="pt-br">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Início | A.J. Gestão de Condomínios</title>
    <link href="csss/Back.css" rel="stylesheet" />
    <link href="csss/back2.css" rel="stylesheet" />
    <link href="csss/SobreNos.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="topo">
            <div id="Logo"></div>
            <div class="redes">
                <div id="FACE"></div>
                <div id="GMAIL"></div>
                <div id="TWITTER"></div>
                <div id="WHATS"></div>
            </div>
        </div>
        <div class="menu">
            <asp:Button ID="BtHome" runat="server" CssClass="atual" Text="Home" OnClick="BtHome_Click" Enabled="False" />
            <asp:Button ID="BtCadastro" runat="server" Text="Cadastro" OnClick="BtCadastro_Click" />
            <asp:Button ID="BtPainel" runat="server" Text="Painel de Avisos" OnClick="BtPainel_Click" />
            <asp:Button ID="BtMural" runat="server" OnClick="Button4_Click" Text="Mural de Queixas" />
            <asp:Button ID="BtEntrada" runat="server" Text="Registro de Entrada e Saída" OnClick="BtEntrada_Click" />
            <asp:Button ID="BtConta" runat="server" Text="Contas e Recibos" OnClick="BtConta_Click" Enabled="False" />
            <asp:Button ID="BtLista" runat="server" Text="Lista de Cadastros" OnClick="BtLista_Click1" />
            <asp:Button ID="logoff" runat="server" Text="Logoff" OnClick="logoff_Click1" />
        </div>
        <div id="fundo">
            <div class="conteudo">
                <h1><asp:Label ID="lbTi" runat="server" Text="Agora você tem uma nova opção no controle de condomínios !"></asp:Label></h1>
                <div class="apresentacao">
                    <div class="texto">
                        <p class="chamada"><asp:Label ID="lbsub" runat="server" Text="Cadastre-se e adquira seu primeiro mês gratuitamente!"></asp:Label></p>
                        <p><asp:Label ID="lbCorpo" runat="server" Text="Com o objetivo de deixar o controle de condomínios muito mais fácil e prático, a A.J. Gestão Condomínios pensou nos mais variavéis problemas enfrentados nessa gestão, e o resultado não poderia ser  melhor. Estabelecer uma comunicação para a resolução de problemas envolvendo interação de vizinhos, estabelecer  um aviso geral de reuniões para moradores e funcionários e auxiliar o síndico nos processos de administração."></asp:Label></p>
                    </div>
                    <asp:Image ID="ImSer" runat="server" ImageUrl="Imagem/servidor.jpg" AlternateText="" />
                    <div class="recursos">
                        <ul>
                            <li><asp:Label ID="lbfr" runat="server" Text="Cadastro de moradores, funcionários e síndico.Visando quem está utilizando e fazendo postagem no sistema."></asp:Label></li>
                            <li><asp:Label ID="lbfr2" runat="server" Text="Quadro de avisos online"></asp:Label></li>
                            <li><asp:Label ID="lbfr3" runat="server" Text="Registro de entrada e saída da portaria"></asp:Label></li>
                        </ul>
                        <p class="chamada"><asp:Label ID="lbfr4" runat="server" Text="E muito mais!"></asp:Label></p>
                    </div>
                </div>
            </div>
        </div>
        <div id="Complemento">
            <div class="novidades">
                <h2><asp:Label ID="lbNew" runat="server" Text="NewsLetter"></asp:Label></h2>
                <asp:Label ID="lbsubL" runat="server" AssociatedControlID="txtLetter" Text="Receba novidades no seu e-mail:"></asp:Label>
                <div class="envio">
                    <asp:TextBox ID="txtLetter" runat="server"></asp:TextBox>
                    <asp:Button ID="btOK" runat="server" CssClass="botao" Text="ok" OnClick="btOK_Click" />
                </div>
            </div>
            <div class="localizacao">
                <div><asp:Image ID="ImTel" runat="server" ImageUrl="Imagem/fone.png" AlternateText="Telefone" /><asp:Label ID="lbNu" runat="server" Text="(41)3232-3232"></asp:Label></div>
                <div><asp:Image ID="ImMaps" runat="server" ImageUrl="Imagem/maps.png" AlternateText="Mapa" /><asp:Label ID="lbEnd" runat="server" Text="R.Lorem Ipsum, s/n,Prado Velho,Curitiba-Paraná"></asp:Label></div>
            </div>
            <p class="direitos"><asp:Label ID="lbD" runat="server" Text="2019 © A.J. Gestão de Condomínios. Todos os Direitos Reservados."></asp:Label></p>
        </div>
    </form>
</body>
</html>
