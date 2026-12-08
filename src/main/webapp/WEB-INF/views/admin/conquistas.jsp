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
    <title><fmt:message key="conquistas.titulo"/></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/WEB-INF/views/includes/admin-header.jsp"/>
<main class="area-admin">
    <div class="container">
        <div class="titulo-pagina"><h1><fmt:message key="conquistas.titulo"/></h1></div>
        <c:if test="${not empty erro}"><div class="alert alert-danger"><fmt:message key="${erro}"/></div></c:if>
        <c:if test="${not empty param.sucesso}"><div class="alert alert-success"><fmt:message key="admin.operacao.sucesso"/></div></c:if>

        <section class="card card-formulario-admin shadow-sm mb-4">
            <div class="card-body">
                <h2 class="h5 mb-4"><fmt:message key="admin.cadastrar"/> — <fmt:message key="conquistas.titulo"/></h2>
                <form method="post" action="${pageContext.request.contextPath}/admin/conquistas" class="row g-3 align-items-end">
                    <div class="col-lg-3 col-md-6">
                        <label for="conquista-atividade" class="form-label"><fmt:message key="conquistas.atividade"/></label>
                        <select id="conquista-atividade" name="atividadeId" class="form-select" required>
                            <option value=""><fmt:message key="admin.selecione"/></option>
                            <c:forEach var="a" items="${atividades}"><option value="${a.id}"><c:out value="${a.titulo}"/></option></c:forEach>
                        </select>
                    </div>
                    <div class="col-lg-3 col-md-6">
                        <label for="conquista-titulo" class="form-label"><fmt:message key="conquistas.nome"/></label>
                        <input id="conquista-titulo" name="titulo" class="form-control" required>
                    </div>
                    <div class="col-lg-2 col-md-4">
                        <label for="conquista-data" class="form-label"><fmt:message key="conquistas.data"/></label>
                        <input id="conquista-data" name="data" type="date" class="form-control admin-date-input">
                    </div>
                    <div class="col-lg-3 col-md-8">
                        <label for="conquista-descricao" class="form-label"><fmt:message key="conquistas.descricao"/></label>
                        <input id="conquista-descricao" name="descricao" class="form-control">
                    </div>
                    <div class="col-lg-1"><button class="btn btn-ifms"><fmt:message key="admin.cadastrar"/></button></div>
                </form>
            </div>
        </section>

        <section class="card card-listagem-admin shadow-sm">
            <div class="card-body">
                <h2 class="h5 mb-4"><fmt:message key="conquistas.titulo"/></h2>
                <c:choose>
                    <c:when test="${empty conquistas}"><div class="alert alert-light border mb-0"><fmt:message key="conquistas.vazio"/></div></c:when>
                    <c:otherwise>
                        <div class="table-responsive">
                            <table class="table tabela-admin admin-table-wide align-middle mb-0">
                                <thead><tr>
                                    <th><fmt:message key="conquistas.atividade"/></th>
                                    <th><fmt:message key="conquistas.nome"/></th>
                                    <th><fmt:message key="conquistas.data"/></th>
                                    <th><fmt:message key="conquistas.descricao"/></th>
                                    <th><fmt:message key="admin.acoes"/></th>
                                </tr></thead>
                                <tbody>
                                <c:forEach var="conquista" items="${conquistas}">
                                    <tr>
                                        <td>
                                            <select form="editar-conquista-${conquista.id}" name="atividadeId" class="form-select">
                                                <c:forEach var="a" items="${atividades}"><option value="${a.id}" ${a.id == conquista.atividadeId ? 'selected' : ''}><c:out value="${a.titulo}"/></option></c:forEach>
                                            </select>
                                        </td>
                                        <td><input form="editar-conquista-${conquista.id}" name="titulo" value="${fn:escapeXml(conquista.titulo)}" class="form-control" required></td>
                                        <td><input form="editar-conquista-${conquista.id}" name="data" type="date" value="${conquista.data}" class="form-control admin-date-input"></td>
                                        <td><input form="editar-conquista-${conquista.id}" name="descricao" value="${fn:escapeXml(conquista.descricao)}" class="form-control"></td>
                                        <td>
                                            <form id="editar-conquista-${conquista.id}" method="post" action="${pageContext.request.contextPath}/admin/conquistas">
                                                <input type="hidden" name="acao" value="editar">
                                                <input type="hidden" name="id" value="${conquista.id}">
                                            </form>
                                            <div class="admin-actions">
                                                <button form="editar-conquista-${conquista.id}" class="btn btn-outline-success btn-sm"><fmt:message key="admin.alterar"/></button>
                                                <form method="post" action="${pageContext.request.contextPath}/admin/conquistas">
                                                    <input type="hidden" name="acao" value="excluir">
                                                    <input type="hidden" name="id" value="${conquista.id}">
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
