<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="NServicos.aspx.cs" Inherits="Projeto1.NServicos" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml" lang="pt-br">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Nossos Serviços | A.J. Gestão de Condomínios</title>
    <link href="csss/Back.css" rel="stylesheet" />
    <link href="csss/back2.css" rel="stylesheet" />
    <link href="csss/SemLog.css" rel="stylesheet" />
    <link href="csss/Servs.css" rel="stylesheet" />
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
            <div class="acesso">
                <asp:Label ID="lbEn" runat="server" Text="Entrar no Sistema" ValidateRequestMode="Disabled"></asp:Label>
                <div class="campo">
                    <asp:Label ID="lb1" runat="server" AssociatedControlID="Login" Text="Login:"></asp:Label>
                    <asp:TextBox ID="Login" runat="server"></asp:TextBox>
                </div>
                <div class="campo">
                    <asp:Label ID="lb2" runat="server" AssociatedControlID="Senha" Text="Senha:"></asp:Label>
                    <asp:TextBox ID="Senha" runat="server" TextMode="Password"></asp:TextBox>
                </div>
                <asp:Button ID="btEnter" runat="server" CssClass="botao" Text="Entrar" OnClick="btEnter_Click" />
                <asp:Label ID="lbMs" runat="server" Text="Nome de Usuário ou Senha Incorretos"></asp:Label>
            </div>
        </div>
        <div class="menu">
            <asp:Button ID="BtHome" runat="server" Text="Home" OnClick="BtHome_Click" />
            <asp:Button ID="BtSobre" runat="server" Text="Sobre Nós" OnClick="BtSobre_Click" />
            <asp:Button ID="btServicos" runat="server" CssClass="atual" Text="Nossos Serviços" OnClick="BtServicos_Click" />
            <asp:Button ID="BtContato" runat="server" Text="Contato" OnClick="BtContato_Click" />
        </div>
        <div id="fundo">
            <div class="conteudo">
                <div class="servicos">
                    <div class="texto">
                        <h1><asp:Label ID="lk1" runat="server" Text="Nossos Serviços"></asp:Label></h1>
                        <p><asp:Label ID="lk2" runat="server" Text="Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum."></asp:Label></p>
                    </div>
                    <div class="cartoes">
                        <div class="cartao"><div id="Tecno"></div><asp:Label ID="lk3" runat="server" Text="Segurança"></asp:Label></div>
                        <div class="cartao"><div id="controle"></div><asp:Label ID="lk4" runat="server" Text="Controle"></asp:Label></div>
                        <div class="cartao"><div id="facilidade"></div><asp:Label ID="lk5" runat="server" Text="Facilidade"></asp:Label></div>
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
