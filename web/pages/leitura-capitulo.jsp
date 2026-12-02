<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Capitulo"%>
<%@page import="model.Projeto"%>
<%@page import="util.HtmlUtil"%>
<%@page import="java.util.List"%>
<%
    Capitulo c = (Capitulo) request.getAttribute("capitulo");
    Projeto projeto = (Projeto) request.getAttribute("projeto");
    boolean curtiu = (boolean) request.getAttribute("curtiu");
    List<String> nomesUsuariosQueCurtiram = (List<String>) request.getAttribute("nomesUsuariosQueCurtiram");

    if (c == null || projeto == null) {
        response.sendError(500);
        return;
    }

    String ctx = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title> Leitura - <%= HtmlUtil.escapar(projeto.getNome()) %> - Capítulo <%= c.getNumero()%> - <%=HtmlUtil.escapar(c.getTitulo())%> | EntreEntrelinhas</title>
    <link rel="stylesheet" href="<%=ctx%>/css/capitulo.css">
    <link rel="stylesheet" href="<%=ctx%>/css/leitor.css">
    <style>
    .curtidas-box {
        margin-top: 25px;
        padding: 22px 28px;
        border-radius: 15px;
        background: white;
        box-shadow: 0 8px 20px rgba(0, 0, 0, 0.06);
    }

    .curtidas-contador {
        color: #6d4c41;
        font-size: 16px;
        font-weight: bold;
    }

    .curtidas-titulo {
        margin-top: 14px;
        margin-bottom: 10px;
        color: #6d4c41;
        font-size: 14px;
    }

    .curtidas-lista {
        display: flex;
        flex-wrap: wrap;
        gap: 10px;
        list-style: none;
        margin: 0;
        padding: 0;
    }

    .curtidas-lista li {
        padding: 7px 14px;
        border-radius: 20px;
        background: #eee5db;
        color: #6d4c41;
        font-size: 14px;
        overflow-wrap: anywhere;
    }
    </style>
</head>
<body>
<header>
    <h1>📖 Leitura - <%= HtmlUtil.escapar(projeto.getNome()) %> </h1>
    <a href="<%=ctx%>/LerProjetoServlet?id=<%=projeto.getId()%>">
        ← Capítulos
    </a>
</header>

<main class="leitura">
    <section class="metadados">
        <span><%=c.getQuantidadePalavras() == null
            ? 0 : c.getQuantidadePalavras()%> palavras</span>
    </section>

    <h2 class="titulo-leitura">
        Capítulo <%=c.getNumero()%> - <%=HtmlUtil.escapar(c.getTitulo())%>
    </h2>

    <article class="leitura-capitulo">
        <%=c.getHtml()%>
    </article>

    <div class="acoes">
        <% if (!curtiu) {%>
            <form
                method="post"
                action="<%=ctx%>/AdicionarCurtidaServlet"
            >
                <input type="hidden" name="capituloId" value="<%=c.getId()%>">
                <input type="hidden" name="projetoId" value="<%=projeto.getId()%>">
                <button type="submit" class="botao">Adicionar curtida</button>
            </form>
        <% } else { %>
            <form
                method="post"
                action="<%=ctx%>/RemoverCurtidaServlet"
            >
                <input type="hidden" name="capituloId" value="<%=c.getId()%>">
                <input type="hidden" name="projetoId" value="<%=projeto.getId()%>">
                <button type="submit" class="botao">Remover curtida</button>
            </form>
        <% } %>
    </div>
    <div class="curtidas-box">
        <div class="curtidas-contador">Curtidas: <%=c.getQtdCurtidas()%></div>
        <% if (c.getQtdCurtidas() > 0) { %>
            <p class="curtidas-titulo">Curtiram esse capítulo:</p>
            <ul class="curtidas-lista">
            <% for (String nome : nomesUsuariosQueCurtiram) { %>
                <li><%=nome%></li>
            <% }%>
            </ul>
        <% } %>
    </div>
</main>
</body>
</html>
