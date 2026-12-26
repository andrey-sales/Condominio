<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Queixas.aspx.cs" Inherits="Projeto1.Q" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml" lang="pt-br">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Queixas | A.J. Gestão de Condomínios</title>
    <link href="csss/Back.css" rel="stylesheet" />
    <link href="csss/back2.css" rel="stylesheet" />
    <link href="csss/QueixaCs.css" rel="stylesheet" />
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
            <asp:Button ID="BtHome" runat="server" Text="Home" OnClick="BtHome_Click" />
            <asp:Button ID="BtCadastro" runat="server" Text="Cadastro" OnClick="BtCadastro_Click" />
            <asp:Button ID="BtPainel" runat="server" Text="Painel de Avisos" OnClick="BtPainel_Click" />
            <asp:Button ID="BtMural" runat="server" CssClass="atual" OnClick="Button4_Click" Text="Mural de Queixas" Enabled="False" />
            <asp:Button ID="BtEntrada" runat="server" Text="Registro de Entrada e Saída" OnClick="BtEntrada_Click" />
            <asp:Button ID="BtConta" runat="server" Text="Contas e Recibos" OnClick="BtConta_Click" Enabled="False" />
            <asp:Button ID="BtLista" runat="server" Text="Lista de Cadastros" OnClick="BtLista_Click" />
            <asp:Button ID="logoff" runat="server" Text="Logoff" OnClick="logoff_Click1" />
        </div>
        <div id="fundo">
            <div class="conteudo">
                <h1><asp:Label ID="lb1" runat="server" Text="Queixas"></asp:Label></h1>
                <div class="ferramentas">
                    <asp:Button ID="btVer" runat="server" CssClass="botao claro" Text="Visualizar" OnClick="btVer_Click" />
                    <asp:Button ID="btCriar" runat="server" CssClass="botao claro" Text="Criar" OnClick="btCriar_Click" />
                    <asp:Button ID="btExcluir" runat="server" CssClass="botao claro" OnClick="btExcluir_Click" Text="Excluir" />
                </div>
                <div class="nova">
                    <asp:TextBox ID="txtQ" runat="server"></asp:TextBox>
                    <asp:Button ID="btEnviar" runat="server" CssClass="botao" Text="Enviar" OnClick="btEnviar_Click" />
                </div>
                <asp:Panel ID="pn1" runat="server"></asp:Panel>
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
