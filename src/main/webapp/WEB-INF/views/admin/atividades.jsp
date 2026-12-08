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
    <title><fmt:message key="admin.atividades.titulo"/></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/WEB-INF/views/includes/admin-header.jsp"/>
<main class="area-admin">
    <div class="container">
        <div class="titulo-pagina"><h1><fmt:message key="admin.atividades.titulo"/></h1></div>
        <c:if test="${not empty erro}"><div class="alert alert-danger"><fmt:message key="${erro}"/></div></c:if>
        <c:if test="${not empty param.sucesso}"><div class="alert alert-success"><fmt:message key="admin.operacao.sucesso"/></div></c:if>

        <section class="card card-formulario-admin shadow-sm mb-4">
            <div class="card-body">
                <h2 class="h5 mb-4"><fmt:message key="admin.atividades.cadastrar"/></h2>
                <form method="post" action="${pageContext.request.contextPath}/admin/atividades" class="row g-3">
                    <div class="col-lg-4 col-md-6">
                        <label for="atividade-titulo" class="form-label"><fmt:message key="admin.atividades.tituloCampo"/></label>
                        <input id="atividade-titulo" name="titulo" class="form-control" required>
                    </div>
                    <div class="col-lg-2 col-md-6">
                        <label for="atividade-tipo" class="form-label"><fmt:message key="admin.atividades.tipo"/></label>
                        <select id="atividade-tipo" name="tipo" class="form-select" required>
                            <c:forEach items="${fn:split('projeto,estagio,tarefa,oficina,palestra,evento,competicao,visita', ',')}" var="tipo">
                                <option value="${tipo}"><fmt:message key="atividade.tipo.${tipo}"/></option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="col-lg-3 col-md-6">
                        <label for="atividade-coordenador" class="form-label"><fmt:message key="admin.atividades.coordenador"/></label>
                        <select id="atividade-coordenador" name="coordenadorId" class="form-select" required>
                            <c:forEach var="coordenador" items="${coordenadores}"><option value="${coordenador.id}"><c:out value="${coordenador.nome}"/></option></c:forEach>
                        </select>
                    </div>
                    <div class="col-lg-3 col-md-6">
                        <label for="atividade-situacao" class="form-label"><fmt:message key="admin.atividades.situacao"/></label>
                        <select id="atividade-situacao" name="status" class="form-select">
                            <option value="planejada"><fmt:message key="atividade.status.planejada"/></option>
                            <option value="em_andamento"><fmt:message key="atividade.status.em_andamento"/></option>
                            <option value="concluida"><fmt:message key="atividade.status.concluida"/></option>
                        </select>
                    </div>
                    <div class="col-lg-3 col-md-6">
                        <label for="atividade-inicio" class="form-label"><fmt:message key="admin.atividades.dataInicio"/></label>
                        <input id="atividade-inicio" name="dataInicio" type="date" class="form-control admin-date-input" required>
                    </div>
                    <div class="col-lg-3 col-md-6">
                        <label for="atividade-fim" class="form-label"><fmt:message key="admin.atividades.dataFim"/></label>
                        <input id="atividade-fim" name="dataFim" type="date" class="form-control admin-date-input">
                    </div>
                    <div class="col-lg-6">
                        <label for="atividade-descricao" class="form-label"><fmt:message key="admin.atividades.descricao"/></label>
                        <textarea id="atividade-descricao" name="descricao" class="form-control admin-minibio" rows="3" required></textarea>
                    </div>
                    <div class="col-12">
                        <span class="admin-field-label"><fmt:message key="admin.atividades.periodos"/></span>
                        <div class="admin-periodos">
                            <c:forEach var="periodo" items="${periodos}">
                                <div class="form-check">
                                    <input id="novo-periodo-${periodo.id}" class="form-check-input" type="checkbox" name="periodoId" value="${periodo.id}">
                                    <label for="novo-periodo-${periodo.id}" class="form-check-label">${periodo.ano}/${periodo.semestre}</label>
                                </div>
                            </c:forEach>
                        </div>
                    </div>
                    <div class="col-12"><button class="btn btn-ifms"><fmt:message key="admin.cadastrar"/></button></div>
                </form>
            </div>
        </section>

        <h2 class="h5 mb-3"><fmt:message key="admin.atividades.lista"/></h2>
        <c:choose>
            <c:when test="${empty atividades}"><div class="alert alert-light border"><fmt:message key="admin.atividades.vazio"/></div></c:when>
            <c:otherwise>
                <c:forEach var="atividade" items="${atividades}">
                    <fmt:message key="atividade.status.${atividade.status}" var="statusTexto"/>
                    <article class="card admin-record-card shadow-sm mb-3">
                        <div class="card-body">
                            <form id="editar-atividade-${atividade.id}" method="post" action="${pageContext.request.contextPath}/admin/atividades">
                                <input type="hidden" name="acao" value="editar">
                                <input type="hidden" name="id" value="${atividade.id}">
                            </form>
                            <div class="row g-3">
                                <div class="col-xl-3 col-md-6">
                                    <label for="atividade-titulo-${atividade.id}" class="form-label"><fmt:message key="admin.atividades.tituloCampo"/></label>
                                    <input id="atividade-titulo-${atividade.id}" form="editar-atividade-${atividade.id}" name="titulo" class="form-control" value="${fn:escapeXml(atividade.titulo)}" required>
                                </div>
                                <div class="col-xl-2 col-md-6">
                                    <label for="atividade-tipo-${atividade.id}" class="form-label"><fmt:message key="admin.atividades.tipo"/></label>
                                    <select id="atividade-tipo-${atividade.id}" form="editar-atividade-${atividade.id}" name="tipo" class="form-select">
                                        <c:forEach items="${fn:split('projeto,estagio,tarefa,oficina,palestra,evento,competicao,visita', ',')}" var="tipo">
                                            <option value="${tipo}" ${atividade.tipo == tipo ? 'selected' : ''}><fmt:message key="atividade.tipo.${tipo}"/></option>
                                        </c:forEach>
                                    </select>
                                </div>
                                <div class="col-xl-3 col-md-6">
                                    <label for="atividade-coordenador-${atividade.id}" class="form-label"><fmt:message key="admin.atividades.coordenador"/></label>
                                    <select id="atividade-coordenador-${atividade.id}" form="editar-atividade-${atividade.id}" name="coordenadorId" class="form-select">
                                        <c:forEach var="coordenador" items="${coordenadores}">
                                            <option value="${coordenador.id}" ${atividade.coordenadorId == coordenador.id ? 'selected' : ''}><c:out value="${coordenador.nome}"/></option>
                                        </c:forEach>
                                    </select>
                                </div>
                                <div class="col-xl-2 col-md-6">
                                    <label for="atividade-status-${atividade.id}" class="form-label"><fmt:message key="admin.atividades.situacao"/></label>
                                    <select id="atividade-status-${atividade.id}" form="editar-atividade-${atividade.id}" name="status" class="form-select" title="${statusTexto}">
                                        <option value="planejada" ${atividade.status == 'planejada' ? 'selected' : ''}><fmt:message key="atividade.status.planejada"/></option>
                                        <option value="em_andamento" ${atividade.status == 'em_andamento' ? 'selected' : ''}><fmt:message key="atividade.status.em_andamento"/></option>
                                        <option value="concluida" ${atividade.status == 'concluida' ? 'selected' : ''}><fmt:message key="atividade.status.concluida"/></option>
                                    </select>
                                </div>
                                <div class="col-xl-2 col-md-6">
                                    <label for="atividade-inicio-${atividade.id}" class="form-label"><fmt:message key="admin.atividades.dataInicio"/></label>
                                    <input id="atividade-inicio-${atividade.id}" form="editar-atividade-${atividade.id}" name="dataInicio" type="date" class="form-control admin-date-input" value="${atividade.dataInicio}" required>
                                </div>
                                <div class="col-xl-3 col-md-6">
                                    <label for="atividade-fim-${atividade.id}" class="form-label"><fmt:message key="admin.atividades.dataFim"/></label>
                                    <input id="atividade-fim-${atividade.id}" form="editar-atividade-${atividade.id}" name="dataFim" type="date" class="form-control admin-date-input" value="${atividade.dataFim}">
                                </div>
                                <div class="col-xl-9">
                                    <label for="atividade-descricao-${atividade.id}" class="form-label"><fmt:message key="admin.atividades.descricao"/></label>
                                    <textarea id="atividade-descricao-${atividade.id}" form="editar-atividade-${atividade.id}" name="descricao" class="form-control admin-minibio" rows="3" required><c:out value="${atividade.descricao}"/></textarea>
                                </div>
                                <div class="col-lg-9">
                                    <span class="admin-field-label"><fmt:message key="admin.atividades.periodos"/></span>
                                    <div class="admin-periodos">
                                        <c:forEach var="periodo" items="${periodos}">
                                            <c:set var="marcado" value="false"/>
                                            <c:forEach var="atividadePeriodo" items="${atividade.periodos}">
                                                <c:if test="${atividadePeriodo.id == periodo.id}"><c:set var="marcado" value="true"/></c:if>
                                            </c:forEach>
                                            <div class="form-check">
                                                <input id="atividade-${atividade.id}-periodo-${periodo.id}" form="editar-atividade-${atividade.id}" class="form-check-input" type="checkbox" name="periodoId" value="${periodo.id}" ${marcado ? 'checked' : ''}>
                                                <label for="atividade-${atividade.id}-periodo-${periodo.id}" class="form-check-label">${periodo.ano}/${periodo.semestre}</label>
                                            </div>
                                        </c:forEach>
                                    </div>
                                </div>
                                <div class="col-lg-3">
                                    <span class="admin-field-label"><fmt:message key="admin.acoes"/></span>
                                    <div class="admin-actions">
                                        <button form="editar-atividade-${atividade.id}" class="btn btn-outline-success btn-sm"><fmt:message key="admin.alterar"/></button>
                                        <form method="post" action="${pageContext.request.contextPath}/admin/atividades">
                                            <input type="hidden" name="acao" value="excluir">
                                            <input type="hidden" name="id" value="${atividade.id}">
                                            <button class="btn btn-outline-danger btn-sm"><fmt:message key="admin.excluir"/></button>
                                        </form>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </article>
                </c:forEach>
            </c:otherwise>
        </c:choose>
    </div>
</main>
<jsp:include page="/WEB-INF/views/includes/footer.jsp"/>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
