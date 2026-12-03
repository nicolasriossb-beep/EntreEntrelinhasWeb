<%-- 
    Document   : dashboard
    Created on : 18 de jul. de 2026, 15:04:51
    Author     : Ryzen7RTX3050
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@page import="java.util.List"%>
<%@page import="model.Projeto"%>

<!DOCTYPE html>
<html>

    <head>
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Dashboard - EntreEntrelinhas</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/dashboard.css">
<style>
.mural-toolbar {
    --filtro-bg: #ffffff;
    --filtro-borda: #e2e8f0;
    --filtro-texto: #1e293b;
    --filtro-label: #475569;
    --filtro-placeholder: #94a3b8;
    --filtro-accent: #6366f1; /* Ajuste para a cor principal do seu site */
    --filtro-accent-ring: rgba(99, 102, 241, 0.16);

    display: flex;
    flex-wrap: wrap;
    align-items: flex-end;
    gap: 1rem;
    padding: 1.125rem 1.25rem;
    margin: 1.5rem 0 2rem;
    background-color: var(--filtro-bg);
    border: 1px solid var(--filtro-borda);
    border-radius: 12px;
    box-shadow: 0 2px 10px rgba(15, 23, 42, 0.04);
}

.campo-filtro {
    display: flex;
    flex-direction: column;
    gap: 0.4rem;
}

.campo-busca {
    flex: 2 1 260px;
}

.campo-tipo {
    flex: 1 1 200px;
}

.campo-filtro label {
    font-size: 0.8125rem;
    font-weight: 600;
    color: var(--filtro-label);
    letter-spacing: 0.01em;
}

.input-wrapper {
    position: relative;
    display: flex;
    align-items: center;
}

.input-icon {
    position: absolute;
    left: 0.85rem;
    font-size: 0.9rem;
    pointer-events: none;
    opacity: 0.7;
}

.input-wrapper input {
    width: 100%;
    height: 42px;
    padding: 0 0.9rem 0 2.4rem;
    font-size: 0.9375rem;
    color: var(--filtro-texto);
    background-color: #f8fafc;
    border: 1px solid var(--filtro-borda);
    border-radius: 8px;
    transition: border-color 0.2s ease, background-color 0.2s ease, box-shadow 0.2s ease;
}

.input-wrapper input::placeholder {
    color: var(--filtro-placeholder);
}

.input-wrapper input:hover {
    border-color: #cbd5e1;
    background-color: #ffffff;
}

.input-wrapper input:focus {
    outline: none;
    background-color: #ffffff;
    border-color: var(--filtro-accent);
    box-shadow: 0 0 0 3px var(--filtro-accent-ring);
}

.acoes-filtro {
    display: flex;
    align-items: center;
}

.btn-limpar {
    height: 42px;
    padding: 0 1.1rem;
    font-size: 0.875rem;
    font-weight: 600;
    color: var(--filtro-label);
    background-color: transparent;
    border: 1px solid var(--filtro-borda);
    border-radius: 8px;
    cursor: pointer;
    transition: background-color 0.2s ease, color 0.2s ease, border-color 0.2s ease;
}

.btn-limpar:hover {
    background-color: #f1f5f9;
    color: var(--filtro-texto);
    border-color: #cbd5e1;
}

.btn-limpar:active {
    transform: translateY(1px);
}

.vazio {
    --vazio-bg: #f8fafc;
    --vazio-borda: #cbd5e1;
    --vazio-texto: #475569;

    margin: 1.5rem 0 0;
    padding: 2rem 1.25rem;
    text-align: center;
    font-size: 0.9375rem;
    font-weight: 500;
    color: var(--vazio-texto);
    background-color: var(--vazio-bg);
    border: 1px dashed var(--vazio-borda);
    border-radius: 12px;
}

@media (max-width: 640px) {
    .acoes-filtro,
    .btn-limpar {
        width: 100%;
    }
}
</style>
    </head>

    <body data-contexto-app="${pageContext.request.contextPath}" data-avatar-salvo="${usuario.avatar != null ? usuario.avatar : ''}">

        <!-- Menu lateral(oculto) de perfil -->
        <aside class="sidebar" id="sidebar">

            <button class="fechar" onclick="fecharSidebar()">×</button>

            <div class="profile-photo-container">

                <img
                    id="imagem-perfil2"
                    src="${pageContext.request.contextPath}/img/anonimo 2.png"
                    alt="Avatar"
                    onclick="abrirOpcoes()"
                    >

                <button
                    id="botao-editarimagem"
                    onclick="abrirOpcoes()">
                    🖊
                </button>

                <div class="photo-options" id="photoOptions">

                    <button
                        id="botao-editarimagem"
                        onclick="abrirCarrossel()">
                        🖊
                    </button>

                </div>

            </div>

            <h2>${usuario.nomeUsuario}</h2>

            <a id="alterar-senha" href="#">
                Alterar Senha
            </a>

            <a id="excluir-conta" href="#">
                Excluir Conta
            </a>

            <a id="sair" href="${pageContext.request.contextPath}/index.html">
                Sair
            </a>

        </aside>

        <!-- Tela de escolha(oculta) dos avatares -->
        <div class="avatar-overlay" id="avatarOverlay">
            <div class="avatar-carrossel">
                <button class="avatar-fechar" onclick="fecharCarrossel()" aria-label="Fechar seletor de avatar">×</button>
                <button class="avatar-anterior" onclick="avatarAnterior()" aria-label="Avatar anterior">‹</button>
                <div class="avatar-area">
                    <img id="avatarSelecionado" src="${pageContext.request.contextPath}/img/anonimo 2.png" alt="Avatar selecionado">
                </div>
                <button class="avatar-confirmar" onclick="selecionarAvatar()">Usar este avatar</button>
                <button class="avatar-proximo" onclick="proximoAvatar()" aria-label="Próximo avatar">›</button>
                <div class="avatar-indicadores" id="avatarIndicadores"></div>
            </div>
        </div>

        <!-- Aviso de confirmação para sair -->
        <div class="perfil-modal-overlay" id="modalSair" aria-hidden="true">
            <section class="perfil-modal" role="dialog" aria-modal="true" aria-labelledby="tituloModalSair">
                <h2 id="tituloModalSair">Sair da conta?</h2>
                <p>Tem certeza de que deseja sair da sua conta?</p>
                <div class="perfil-modal-acoes">
                    <button type="button" class="modal-cancelar" onclick="fecharModalPerfil('modalSair')">Cancelar</button>
                    <button type="button" class="modal-confirmar" id="confirmarSair">Sim</button>
                </div>
            </section>
        </div>

        <!-- Aviso de confirmação para excluir conta -->
        <div class="perfil-modal-overlay" id="modalExcluirConta" aria-hidden="true">
            <section class="perfil-modal" role="dialog" aria-modal="true" aria-labelledby="tituloModalExcluir">
                <h2 id="tituloModalExcluir">Excluir conta?</h2>
                <p>Tem certeza de que deseja excluir sua conta? Essa ação não poderá ser desfeita.</p>
                <form action="${pageContext.request.contextPath}/ExcluirContaServlet" method="post">
                    <div class="perfil-modal-acoes">
                        <button type="button" class="modal-cancelar" onclick="fecharModalPerfil('modalExcluirConta')">Cancelar</button>
                        <button type="submit" class="modal-confirmar" id="confirmarExcluirConta">Sim</button>
                    </div>
                </form>
            </section>
        </div>

        <!-- Alteração de senha-->
        <div class="perfil-modal-overlay" id="modalAlterarSenha" aria-hidden="true">
            <section class="perfil-modal" role="dialog" aria-modal="true" aria-labelledby="tituloModalSenha">
                <h2 id="tituloModalSenha">Alterar senha</h2>

                <form action="${pageContext.request.contextPath}/AlterarSenhaServlet" method="post">
                    <label for="novaSenha">Digite sua nova senha</label>
                    <input type="password" id="novaSenha" name="novaSenha" placeholder="Nova senha" autocomplete="new-password">
                    <div class="perfil-modal-acoes">
                        <button type="button" class="modal-cancelar" onclick="fecharModalPerfil('modalAlterarSenha')">Cancelar</button>
                        <button type="submit" class="modal-confirmar" id="confirmarAlterarSenha">Alterar</button>
                    </div>
                </form>
            </section>
        </div>

        <!-- Cabeçario -->
        <header>

                <h1>📖 Entre Entrelinhas</h1>

                <nav>

                    <a href="${pageContext.request.contextPath}/BibliotecaServlet">
                        Biblioteca
                    </a>

                    <img
                        id="imagem-perfil"
                        src="${pageContext.request.contextPath}/img/anonimo 2.png"
                        onclick="abrirSidebar()"
                        alt="Perfil"
                        >

                </nav>

        </header>


        <main class="area-principal">

            <!-- Botões de navegação no carrossel -->
            <div class="seletor-paginas" role="tablist" aria-label="Seções principais">

                <button class="aba-pagina ativa" id="abaMenu" type="button" role="tab"
                        aria-selected="true" aria-controls="painelMenu" data-pagina="0">
                    Menu Principal
                </button>

                <button class="aba-pagina" id="abaMural" type="button" role="tab"
                        aria-selected="false" aria-controls="painelMural" data-pagina="1">
                    Mural
                </button>

                <span class="indicador-aba" aria-hidden="true"></span>

            </div>

            <!-- Contêiner englobando as duas páginas(dashboard e mural) -->
            <div class="carrossel-paginas" id="carrosselPaginas">

                <div class="trilho-paginas" id="trilhoPaginas">

                    <!-- Conteúdos do dashboard -->
                    <section class="painel-pagina" id="painelMenu" role="tabpanel" aria-labelledby="abaMenu">
                            
                        <section class="boasVindas">

                            <h2>
                                ${saudacao}, ${usuario.nomeUsuario}.
                            </h2>

                            <p>
                                Em qual história vamos mergulhar hoje?
                            </p>

                        </section>

                        <section class="novoProjeto">

                            <a href="${pageContext.request.contextPath}/pages/novoProjeto.jsp">
                                ＋ Criar Novo Projeto
                            </a>

                        </section>

                        <section class="carrossel">

                            <h2>
                                ✨ Inspiração
                            </h2>

                            <div class="card">

                                <p>
                                    "Toda grande história começou com uma página em branco."
                                </p>

                            </div>

                        </section>

                        <section class="avaliacao">

                            <h2>
                                💬 Avalie o Entre Entrelinhas
                            </h2>

                            <p>
                                Sua opinião é muito importante para nós.
                            </p>

                            <a href="https://docs.google.com/forms/d/e/1FAIpQLScHta-ZijKlCU9bVbe0vvlrWLWd1dJVmsW-LX09X9ijzAreVA/viewform?usp=publish-editor">
                                Avaliar Projeto
                            </a>

                        </section>

                        <section class="sobre">

                            <h2>
                                📚 Sobre o Entre Entrelinhas
                            </h2>

                            <p>
                                O Entre Entrelinhas foi desenvolvido para auxiliar escritores na organização de personagens, capítulos, cronologias, locais, conflitos e anotações gerais em um único ambiente.
                            </p>

                        </section>

            
                    </section>

                    <!-- Conteúdo do mural -->
                    <section class="painel-pagina painel-pagina-mural" id="painelMural" role="tabpanel" aria-labelledby="abaMural" aria-hidden="true">
                            
                        <section class="painel-mural" aria-labelledby="tituloMural">

                            <h2 class="titulo-mural" id="tituloMural">
                                🖼️ Mural da comunidade
                            </h2>

                            <p class="descricao-mural">
                                Compartilhe suas histórias com a comunidade e dê vida às suas ideias.
                            </p>

                            <div class="mural-toolbar" role="search" aria-label="Filtrar projetos da comunidade">
                                <div class="campo-filtro campo-busca">
                                    <label for="filtroNome">Nome do projeto</label>
                                    <div class="input-wrapper">
                                        <span class="input-icon" aria-hidden="true">🔍</span>
                                        <input
                                            type="text"
                                            id="filtroNome"
                                            placeholder="Buscar pelo título da história..."
                                            autocomplete="off"
                                        />
                                    </div>
                                </div>

                                <div class="campo-filtro campo-tipo">
                                    <label for="filtroTipo">Tipo do projeto</label>
                                    <div class="input-wrapper">
                                        <span class="input-icon" aria-hidden="true">🏷️</span>
                                        <input
                                            type="text"
                                            id="filtroTipo"
                                            placeholder="Ex.: Fantasia, Drama, Aventura"
                                            autocomplete="off"
                                        />
                                    </div>
                                </div>

                                <div class="acoes-filtro">
                                    <button type="button" id="btnLimparFiltro" class="btn-limpar" title="Limpar filtros">
                                        Limpar
                                    </button>
                                </div>
                            </div>

                            <div class="historias">

                                <%
                                    List<Projeto> projetos =
                                        (List<Projeto>) request.getAttribute("projetos");

                                    if (projetos != null && !projetos.isEmpty()) {

                                        for (Projeto projeto : projetos) {
                                %>

                                <article 
                                    class="historia"
                                    data-nome="<%= projeto.getNome() == null ? "" : projeto.getNome().replace("\"", "&quot;") %>"
                                    data-tipo="<%= projeto.getTipo() == null ? "" : projeto.getTipo().replace("\"", "&quot;") %>"
                                >
                                    <h3><%= projeto.getNome() %></h3>
                                    <p class="previa">
                                        <%= projeto.getDescricao() == null || projeto.getDescricao().isEmpty()
                                                ? "Projeto sem descrição"
                                                : projeto.getDescricao() %>
                                    </p>

                                    <a href="${pageContext.request.contextPath}/LerProjetoServlet?id=<%= projeto.getId()%>">
                                        Ler mais
                                    </a>
                                </article>

                                <%
                                        }
                                    }
                                %>

                                <p class="vazio" id="mensagemSemResultados" hidden>
                                    Nenhum projeto encontrado com os filtros informados.
                                </p>

                                <!--
                                <article class="historia">
                                    <h3>O Último Reino</h3>
                                    <p class="previa">Há muitos anos, o reino de Valmor enfrentava uma grande guerra. As cidades estavam sendo destruídas e ninguém sabia quanto tempo aquilo iria durar... <a href="#">LER MAIS</a></p>
                                    <span class="usuario">@Chavito</span>
                                </article>

                                <article class="historia">
                                    <h3>As Sombras da Floresta</h3>
                                    <p class="previa">A floresta sempre foi um lugar tranquilo, até que estranhas criaturas começaram a aparecer durante a noite. Os moradores decidiram investigar... <a href="#">LER MAIS</a></p>
                                    <span class="usuario">@Mr.dark_souls</span>
                                </article>

                                <article class="historia">
                                    <h3>O Viajante</h3>
                                    <p class="previa">Ninguém sabia de onde aquele homem tinha vindo. Ele apareceu na cidade carregando apenas uma velha mochila e um mapa que parecia indicar um lugar desconhecido... <a href="#">LER MAIS</a></p>
                                    <span class="usuario">@Maria</span>
                                </article>

                                <article class="historia">
                                    <h3>A Cidade Perdida</h3>
                                    <p class="previa">Depois de anos procurando pela cidade perdida, finalmente encontramos uma entrada escondida entre as montanhas. Mas havia algo estranho naquele lugar... <a href="#">LER MAIS</a></p>
                                    <span class="usuario">@ana</span>
                                </article>

                                <article class="historia">
                                    <h3>O Guardião das Estrelas</h3>
                                    <p class="previa">Desde criança, ele conseguia enxergar coisas que ninguém mais podia ver. Certa noite, uma estrela caiu do céu e mudou completamente sua vida... <a href="#">LER MAIS</a></p>
                                    <span class="usuario">@Cleitinho</span>
                                </article>

                                <article class="historia">
                                    <h3>Além do Horizonte</h3>
                                    <p class="previa">O navio partiu antes do nascer do sol, levando uma pequena tripulação em busca de terras que não apareciam em nenhum mapa conhecido... <a href="#">LER MAIS</a></p>
                                    <span class="usuario">@Sofia</span>
                                </article>
                                -->

                            </div>

                            <div class="paginacao" aria-label="Paginação do mural">

                                <button class="seta" type="button" aria-label="Página anterior" disabled>‹</button>
                                <button class="pagina-atual" type="button" aria-current="page">1</button>
                                <button class="seta" type="button" aria-label="Próxima página" disabled>›</button>

                            </div>

                        </section>

                    </section>

                </div>

            </div>

        </main>

        <script src="${pageContext.request.contextPath}/js/script.js" defer></script>
<script>
    (() => {
        const inputNome = document.getElementById("filtroNome");
        const inputTipo = document.getElementById("filtroTipo");
        const btnLimpar = document.getElementById("btnLimparFiltro");
        const cards = Array.from(document.querySelectorAll(".historias .historia"));
        const msgVazio = document.getElementById("mensagemSemResultados");

        if (!inputNome || !inputTipo || !btnLimpar) return;

        function normalizarTexto(valor) {
            return (valor || "")
                .toString()
                .toLowerCase()
                .normalize("NFD")
                .replace(/[\u0300-\u036f]/g, "")
                .trim();
        }

        function atualizarBotaoLimpar(temFiltro) {
            btnLimpar.disabled = !temFiltro;
            btnLimpar.style.opacity = temFiltro ? "1" : "0.45";
            btnLimpar.style.cursor = temFiltro ? "pointer" : "default";
        }

        function filtrarProjetos() {
            const termoNome = normalizarTexto(inputNome.value);
            const termoTipo = normalizarTexto(inputTipo.value);
            const temFiltro = Boolean(termoNome || termoTipo);

            let totalVisiveis = 0;

            cards.forEach((card) => {
                const nomeCard = normalizarTexto(card.dataset.nome);
                const tipoCard = normalizarTexto(card.dataset.tipo);

                const correspondeNome = !termoNome || nomeCard.includes(termoNome);
                const correspondeTipo = !termoTipo || tipoCard.includes(termoTipo);
                const visivel = correspondeNome && correspondeTipo;

                card.hidden = !visivel;
                if (visivel) totalVisiveis++;
            });

            if (msgVazio) {
                msgVazio.hidden = totalVisiveis > 0;
            }

            atualizarBotaoLimpar(temFiltro);
        }

        function limparFiltros() {
            inputNome.value = "";
            inputTipo.value = "";
            filtrarProjetos();
            inputNome.focus();
        }

        inputNome.addEventListener("input", filtrarProjetos);
        inputTipo.addEventListener("input", filtrarProjetos);

        [inputNome, inputTipo].forEach((campo) => {
            campo.addEventListener("keydown", (evento) => {
                if (evento.key === "Escape") {
                    limparFiltros();
                }
            });
        });

        btnLimpar.addEventListener("click", limparFiltros);

        filtrarProjetos();
    })();
</script>
    </body>
</html>
