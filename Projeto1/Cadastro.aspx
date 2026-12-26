<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Cadastro.aspx.cs" Inherits="Projeto1.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml" lang="pt-br">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Cadastro | A.J. Gestão de Condomínios</title>
    <link href="csss/Back.css" rel="stylesheet" />
    <link href="csss/back2.css" rel="stylesheet" />
    <link href="csss/cdcss.css" rel="stylesheet" />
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
            <asp:Button ID="BtCadastro" runat="server" CssClass="atual" Text="Cadastro" OnClick="BtCadastro_Click" Enabled="False" />
            <asp:Button ID="BtPainel" runat="server" Text="Painel de Avisos" OnClick="BtPainel_Click" />
            <asp:Button ID="BtMural" runat="server" OnClick="Button4_Click" Text="Mural de Queixas" />
            <asp:Button ID="BtEntrada" runat="server" Text="Registro de Entrada e Saída" OnClick="BtEntrada_Click" />
            <asp:Button ID="BtConta" runat="server" Text="Contas e Recibos" Enabled="False" />
            <asp:Button ID="BtLista" runat="server" Text="Lista de Cadastros" OnClick="BtLista_Click" />
            <asp:Button ID="logoff" runat="server" Text="Logoff" OnClick="logoff_Click1" />
        </div>
        <div id="fundo">
            <div class="conteudo">
                <h1><asp:Label ID="Label1" runat="server" Text="Cadastro"></asp:Label></h1>
                <div class="quadro formulario">
                    <div class="campo">
                        <asp:Label ID="Label2" runat="server" AssociatedControlID="txtNome" Text="Nome:"></asp:Label>
                        <asp:TextBox ID="txtNome" runat="server"></asp:TextBox>
                    </div>
                    <div class="campo">
                        <asp:Label ID="Label3" runat="server" AssociatedControlID="txtData" Text="Data de Nascimento :"></asp:Label>
                        <asp:TextBox ID="txtData" runat="server" TextMode="Date"></asp:TextBox>
                    </div>
                    <div class="campo">
                        <asp:Label ID="Label4" runat="server" AssociatedControlID="dp1" Text="Sexo:"></asp:Label>
                        <asp:DropDownList ID="dp1" runat="server">
                            <asp:ListItem>Masculino</asp:ListItem>
                            <asp:ListItem>Feminino</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="campo">
                        <asp:Label ID="Label5" runat="server" AssociatedControlID="txtCPF" Text="CPF:"></asp:Label>
                        <asp:TextBox ID="txtCPF" runat="server"></asp:TextBox>
                    </div>
                    <div class="campo">
                        <asp:Label ID="Label6" runat="server" AssociatedControlID="dp2" Text="Tipo:"></asp:Label>
                        <asp:DropDownList ID="dp2" runat="server">
                            <asp:ListItem>Morador</asp:ListItem>
                            <asp:ListItem>Funcionario</asp:ListItem>
                            <asp:ListItem>Sindico</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="campo">
                        <asp:Label ID="Label7" runat="server" AssociatedControlID="txtAp" Text="Apartamento:"></asp:Label>
                        <asp:TextBox ID="txtAp" runat="server"></asp:TextBox>
                    </div>
                    <div class="acoes">
                        <asp:Button ID="BtCd" runat="server" CssClass="botao" OnClick="BtCd_Click" Text="Cadastrar" />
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
