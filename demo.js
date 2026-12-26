(function () {
    const pagina = document.documentElement.dataset.pagina;
    const publicas = ["Home", "Contatos", "NServicos", "SobreNos"];
    const publica = publicas.includes(pagina);
    const el = id => document.getElementById(id);
    const ler = (chave, padrao) => JSON.parse(sessionStorage.getItem("condominio." + chave)) ?? padrao;
    const gravar = (chave, valor) => sessionStorage.setItem("condominio." + chave, JSON.stringify(valor));
    const ir = destino => location.assign(destino + ".html");
    const agora = () => new Date().toLocaleString("pt-BR").replace(",", "");

    if (!publica && !ler("logado", false)) {
        location.replace("index.html");
        return;
    }

    function criar(marca, propriedades, pai) {
        const novo = Object.assign(document.createElement(marca), propriedades);
        if (pai) pai.append(novo);
        return novo;
    }

    function etiqueta(texto, estilo, pai) {
        const span = criar("span", { textContent: texto }, pai);
        Object.assign(span.style, estilo);
        return span;
    }

    const acoes = {
        BtHome: () => ir(publica ? "index" : "Home2"),
        BtSobre: () => ir("SobreNos"),
        btServicos: () => ir("NServicos"),
        BtContato: () => ir("Contatos"),
        BtCadastro: () => ir("Cadastro"),
        BtPainel: () => ir("Mural"),
        BtMural: () => ir("Queixas"),
        BtEntrada: () => ir("Entrada"),
        BtLista: () => ir("ListaCadastro"),
        logoff: () => {
            gravar("logado", false);
            ir("index");
        },
        btEnter: () => {
            if (el("Login").value === "ADM" && el("Senha").value === "ADM") {
                gravar("logado", true);
                ir("Home2");
                return;
            }
            el("Senha").value = "";
            if (!el("lbMs")) {
                criar("span", { id: "lbMs", textContent: "Nome de Usuário ou Senha Incorretos" }, document.querySelector(".acesso"));
            }
        },
        btOK: () => {
            gravar("novidades", true);
            esconderNovidades();
        }
    };

    function esconderNovidades() {
        if (ler("novidades", false)) document.querySelector(".novidades").replaceChildren();
    }

    function avisar(texto) {
        if (document.body.firstChild.nodeType === Node.TEXT_NODE) document.body.firstChild.remove();
        document.body.prepend(texto);
        scrollTo(0, 0);
    }

    const telas = {
        Cadastro() {
            acoes.BtCd = () => {
                const valores = ["txtNome", "txtData", "dp1", "txtCPF", "dp2", "txtAp"].map(id => el(id).value);
                const [nome, data, , cpf, tipo, apartamento] = valores;
                if (!nome || !data || !cpf) return avisar("Faltam informações nos campos acima");
                if (tipo !== "Funcionario" && !apartamento) return avisar("faltam Apartamento");
                gravar("cadastros", [...ler("cadastros", []), valores]);
                ir("ListaCadastro");
            };
        },
        ListaCadastro() {
            for (const valores of ler("cadastros", [])) {
                const linha = el("ttb").insertRow();
                for (const valor of valores) {
                    const celula = linha.insertCell();
                    celula.textContent = valor;
                    celula.style.backgroundColor = "White";
                }
            }
        },
        Entrada() {
            const mostrar = () => {
                el("pn122").replaceChildren();
                [["entradas", "20px"], ["saidas", "240px"]].forEach(([chave, left]) =>
                    ler(chave, []).forEach((texto, i) =>
                        etiqueta(texto, { position: "absolute", top: 300 + i * 100 + "px", left }, el("pn122"))));
            };
            acoes.registrar = () => {
                const nome = el("txtNoome").value;
                if (!nome) return;
                const entrada = el("dp12").value === "Entrada";
                const chave = entrada ? "entradas" : "saidas";
                const texto = nome + (entrada ? " entrou em " : " saiu em ") + agora() + ". Tipo de visita: " + el("dp13").value;
                gravar(chave, [...ler(chave, []), texto].slice(-3));
                mostrar();
            };
            mostrar();
            calendario();
        },
        Queixas() {
            const conteudo = document.querySelector(".conteudo");
            const nova = document.querySelector(".nova");
            const ferramentas = document.querySelector(".ferramentas");
            const limpar = () => {
                nova.replaceChildren();
                el("pn1")?.remove();
                el("btExcluir")?.remove();
            };
            const verificar = () => el("btCriar").disabled = ler("queixas", []).length >= 3;
            acoes.btVer = () => {
                limpar();
                verificar();
                const queixas = ler("queixas", []);
                if (queixas.length) criar("input", { type: "submit", id: "btExcluir", value: "Excluir", className: "botao claro" }, ferramentas);
                const painel = criar("div", { id: "pn1" }, conteudo);
                for (const queixa of queixas) {
                    etiqueta(queixa.texto, { color: "Black", backgroundColor: "White" }, painel);
                    etiqueta("Publicado em " + queixa.data, { color: "White" }, painel);
                }
            };
            acoes.btCriar = () => {
                limpar();
                criar("input", { type: "text", id: "txtQ", ariaLabel: "Queixa" }, nova).focus();
                criar("input", { type: "submit", id: "btEnviar", value: "Enviar", className: "botao" }, nova);
            };
            acoes.btEnviar = () => {
                const texto = el("txtQ").value;
                if (texto) gravar("queixas", [...ler("queixas", []), { texto, data: agora() }]);
                limpar();
                verificar();
            };
            acoes.btExcluir = () => {
                gravar("queixas", []);
                limpar();
                verificar();
            };
        }
    };

    function calendario() {
        const hoje = new Date();
        let mes = new Date(hoje.getFullYear(), hoje.getMonth(), 1);
        let escolhido = "";
        const tabela = el("clda");
        const ligacao = (texto, rotulo, acao, pai) => {
            const a = criar("a", { href: "#", textContent: texto, title: rotulo }, pai);
            a.style.color = "Black";
            a.addEventListener("click", evento => {
                evento.preventDefault();
                acao();
                desenhar();
            });
        };
        const mudar = passo => () => mes = new Date(mes.getFullYear(), mes.getMonth() + passo, 1);
        function desenhar() {
            tabela.replaceChildren();
            const corpo = criar("tbody", {}, tabela);
            const topo = criar("td", { colSpan: 7 }, criar("tr", {}, corpo));
            topo.style.backgroundColor = "Silver";
            const linhaTopo = criar("tr", {}, criar("tbody", {}, criar("table", {}, topo)));
            const nome = mes.toLocaleDateString("pt-BR", { month: "long", year: "numeric" });
            ligacao("<", "Mês anterior", mudar(-1), criar("td", {}, linhaTopo));
            criar("td", { textContent: nome, align: "center" }, linhaTopo).style.width = "70%";
            ligacao(">", "Próximo mês", mudar(1), criar("td", { align: "right" }, linhaTopo));
            const dias = criar("tr", {}, corpo);
            ["dom", "seg", "ter", "qua", "qui", "sex", "sáb"].forEach(dia => criar("th", { textContent: dia, align: "center", scope: "col" }, dias));
            const inicio = 1 - (mes.getDay() || 7);
            for (let semana = 0; semana < 6; semana++) {
                const linha = criar("tr", {}, corpo);
                for (let dia = 0; dia < 7; dia++) {
                    const data = new Date(mes.getFullYear(), mes.getMonth(), inicio + semana * 7 + dia);
                    const celula = criar("td", { align: "center" }, linha);
                    if (data.toDateString() === escolhido) celula.style.backgroundColor = "Silver";
                    ligacao(data.getDate(), data.toLocaleDateString("pt-BR", { day: "numeric", month: "long" }), () => {
                        escolhido = data.toDateString();
                        mes = new Date(data.getFullYear(), data.getMonth(), 1);
                    }, celula);
                }
            }
        }
        desenhar();
    }

    telas[pagina]?.();
    esconderNovidades();
    el("form1").addEventListener("submit", evento => {
        evento.preventDefault();
        acoes[evento.submitter?.id]?.();
    });
})();
