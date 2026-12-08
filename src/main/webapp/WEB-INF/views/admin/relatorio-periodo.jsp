<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<fmt:setLocale value="${sessionScope.idioma}"/>
<fmt:setBundle basename="messages"/>
<!doctype html>
<html lang="${sessionScope.idioma}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><fmt:message key="relatorio.titulo"/></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/WEB-INF/views/includes/admin-header.jsp"/>
<main class="area-admin">
    <div class="container">
        <div class="titulo-pagina"><h1><fmt:message key="relatorio.titulo"/></h1></div>
        <c:if test="${not empty erro}"><div class="alert alert-danger"><fmt:message key="${erro}"/></div></c:if>

        <form method="get" action="${pageContext.request.contextPath}/admin/relatorio-periodo" class="card card-formulario-admin shadow-sm mb-4">
            <div class="card-body">
                <div class="row g-3 align-items-end">
                    <div class="col-md-4">
                        <label for="relatorio-ano" class="form-label"><fmt:message key="admin.periodos.ano"/></label>
                        <select id="relatorio-ano" name="ano" class="form-select" required>
                            <c:set var="ultimoAno" value=""/>
                            <c:forEach var="periodo" items="${periodos}">
                                <c:if test="${periodo.ano != ultimoAno}">
                                    <option value="${periodo.ano}" ${param.ano == periodo.ano ? 'selected' : ''}>${periodo.ano}</option>
                                    <c:set var="ultimoAno" value="${periodo.ano}"/>
                                </c:if>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="col-md-4">
                        <label for="relatorio-semestre" class="form-label"><fmt:message key="admin.periodos.semestre"/></label>
                        <select id="relatorio-semestre" name="semestre" class="form-select" required>
                            <option value="1" ${param.semestre == '1' ? 'selected' : ''}>1</option>
                            <option value="2" ${param.semestre == '2' ? 'selected' : ''}>2</option>
                        </select>
                    </div>
                    <div class="col-md-4"><button class="btn btn-ifms"><fmt:message key="relatorio.consultar"/></button></div>
                </div>
            </div>
        </form>

        <c:if test="${consultado and empty atividades}"><div class="alert alert-info"><fmt:message key="relatorio.semAtividades"/></div></c:if>
        <c:forEach var="atividade" items="${atividades}">
            <article class="card mb-4 shadow-sm">
                <div class="card-body p-4">
                    <h2 class="h4"><c:out value="${atividade.titulo}"/></h2>
                    <fmt:message key="atividade.status.${atividade.status}" var="statusTexto"/>
                    <p>
                        <fmt:message key="admin.atividades.situacao"/>:
                        <span title="${statusTexto}">${statusTexto}</span>
                        · <fmt:message key="admin.atividades.coordenador"/>: <c:out value="${atividade.nomeCoordenador}"/>
                    </p>
                    <h3 class="h6"><fmt:message key="detalhe.participantes"/></h3>
                    <c:choose>
                        <c:when test="${empty atividade.participacoes}"><p class="text-secondary"><fmt:message key="detalhe.semParticipantes"/></p></c:when>
                        <c:otherwise><ul><c:forEach var="participacao" items="${atividade.participacoes}"><li><c:out value="${participacao.nomeEstudante}"/> — <c:out value="${participacao.funcao}"/> — <c:out value="${participacao.descricaoContribuicao}"/></li></c:forEach></ul></c:otherwise>
                    </c:choose>
                    <h3 class="h6"><fmt:message key="conquistas.titulo"/></h3>
                    <c:choose>
                        <c:when test="${empty atividade.conquistas}"><p class="text-secondary"><fmt:message key="conquistas.vazio"/></p></c:when>
                        <c:otherwise><ul><c:forEach var="conquista" items="${atividade.conquistas}"><li><strong><c:out value="${conquista.titulo}"/></strong> <fmt:formatDate value="${conquista.data}" pattern="dd/MM/yyyy"/> — <c:out value="${conquista.descricao}"/></li></c:forEach></ul></c:otherwise>
                    </c:choose>
                </div>
            </article>
        </c:forEach>
    </div>
</main>
<jsp:include page="/WEB-INF/views/includes/footer.jsp"/>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
