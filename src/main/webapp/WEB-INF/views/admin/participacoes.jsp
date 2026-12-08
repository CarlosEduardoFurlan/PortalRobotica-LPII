<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<c:if test="${empty sessionScope.idioma}"><c:set var="idioma" value="pt_BR" scope="session"/></c:if>
<c:if test="${not empty param.lang}"><c:set var="idioma" value="${param.lang}" scope="session"/></c:if>
<fmt:setLocale value="${sessionScope.idioma}"/>
<fmt:setBundle basename="messages"/>
<!doctype html>
<html lang="${sessionScope.idioma}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><fmt:message key="admin.participacoes.titulo"/></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/WEB-INF/views/includes/admin-header.jsp"/>
<main class="area-admin">
    <div class="container">
        <div class="titulo-pagina"><h1><fmt:message key="admin.participacoes.titulo"/></h1></div>
        <c:if test="${not empty erro}"><div class="alert alert-danger"><fmt:message key="${erro}"/></div></c:if>
        <c:if test="${not empty param.sucesso}"><div class="alert alert-success"><fmt:message key="admin.operacao.sucesso"/></div></c:if>

        <section class="card card-formulario-admin shadow-sm mb-4">
            <div class="card-body">
                <h2 class="h5 mb-4"><fmt:message key="admin.participacoes.cadastrar"/></h2>
                <form method="post" action="${pageContext.request.contextPath}/admin/participacoes" class="row g-3 align-items-end">
                    <div class="col-lg-3 col-md-6">
                        <label for="participacao-estudante" class="form-label"><fmt:message key="admin.participacoes.estudante"/></label>
                        <select id="participacao-estudante" name="estudanteId" class="form-select" required>
                            <option value=""><fmt:message key="admin.selecione"/></option>
                            <c:forEach var="e" items="${estudantes}"><option value="${e.id}"><c:out value="${e.nome}"/></option></c:forEach>
                        </select>
                    </div>
                    <div class="col-lg-3 col-md-6">
                        <label for="participacao-atividade" class="form-label"><fmt:message key="admin.participacoes.atividade"/></label>
                        <select id="participacao-atividade" name="atividadeId" class="form-select" required>
                            <option value=""><fmt:message key="admin.selecione"/></option>
                            <c:forEach var="a" items="${atividades}"><option value="${a.id}"><c:out value="${a.titulo}"/></option></c:forEach>
                        </select>
                    </div>
                    <div class="col-lg-2 col-md-5">
                        <label for="participacao-funcao" class="form-label"><fmt:message key="admin.participacoes.funcao"/></label>
                        <input id="participacao-funcao" name="funcao" class="form-control">
                    </div>
                    <div class="col-lg-3 col-md-7">
                        <label for="participacao-contribuicao" class="form-label"><fmt:message key="admin.participacoes.contribuicao"/></label>
                        <textarea id="participacao-contribuicao" name="descricaoContribuicao" class="form-control admin-expandable-text" rows="1"></textarea>
                    </div>
                    <div class="col-lg-1"><button class="btn btn-ifms"><fmt:message key="admin.cadastrar"/></button></div>
                </form>
            </div>
        </section>

        <section class="card card-listagem-admin shadow-sm">
            <div class="card-body">
                <h2 class="h5 mb-4"><fmt:message key="admin.participacoes.lista"/></h2>
                <c:choose>
                    <c:when test="${empty participacoes}"><div class="alert alert-light border mb-0"><fmt:message key="admin.participacoes.vazio"/></div></c:when>
                    <c:otherwise>
                        <div class="table-responsive">
                            <table class="table tabela-admin admin-table-wide align-middle mb-0">
                                <thead><tr>
                                    <th><fmt:message key="admin.participacoes.estudante"/></th>
                                    <th><fmt:message key="admin.participacoes.atividade"/></th>
                                    <th><fmt:message key="admin.participacoes.funcao"/></th>
                                    <th><fmt:message key="admin.participacoes.contribuicao"/></th>
                                    <th><fmt:message key="admin.acoes"/></th>
                                </tr></thead>
                                <tbody>
                                <c:forEach var="participacao" items="${participacoes}">
                                    <tr>
                                        <td><strong><c:out value="${participacao.nomeEstudante}"/></strong></td>
                                        <td><c:out value="${participacao.tituloAtividade}"/></td>
                                        <td><input form="editar-participacao-${participacao.estudanteId}-${participacao.atividadeId}" name="funcao" value="${fn:escapeXml(participacao.funcao)}" class="form-control"></td>
                                        <td><textarea form="editar-participacao-${participacao.estudanteId}-${participacao.atividadeId}" name="descricaoContribuicao" class="form-control admin-expandable-text" rows="1"><c:out value="${participacao.descricaoContribuicao}"/></textarea></td>
                                        <td>
                                            <form id="editar-participacao-${participacao.estudanteId}-${participacao.atividadeId}" method="post" action="${pageContext.request.contextPath}/admin/participacoes">
                                                <input type="hidden" name="acao" value="editar">
                                                <input type="hidden" name="estudanteId" value="${participacao.estudanteId}">
                                                <input type="hidden" name="atividadeId" value="${participacao.atividadeId}">
                                            </form>
                                            <div class="admin-actions">
                                                <button form="editar-participacao-${participacao.estudanteId}-${participacao.atividadeId}" class="btn btn-outline-success btn-sm"><fmt:message key="admin.alterar"/></button>
                                                <form method="post" action="${pageContext.request.contextPath}/admin/participacoes">
                                                    <input type="hidden" name="acao" value="excluir">
                                                    <input type="hidden" name="estudanteId" value="${participacao.estudanteId}">
                                                    <input type="hidden" name="atividadeId" value="${participacao.atividadeId}">
                                                    <button class="btn btn-outline-danger btn-sm"><fmt:message key="admin.excluir"/></button>
                                                </form>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </section>
    </div>
</main>
<jsp:include page="/WEB-INF/views/includes/footer.jsp"/>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
