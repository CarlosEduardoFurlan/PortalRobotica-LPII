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
    <title><fmt:message key="admin.coordenadores.titulo"/></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/WEB-INF/views/includes/admin-header.jsp"/>
<main class="area-admin">
    <div class="container">
        <div class="titulo-pagina"><h1><fmt:message key="admin.coordenadores.titulo"/></h1></div>
        <c:if test="${not empty erro}"><div class="alert alert-danger"><fmt:message key="${erro}"/></div></c:if>
        <c:if test="${not empty param.sucesso}"><div class="alert alert-success"><fmt:message key="admin.operacao.sucesso"/></div></c:if>

        <section class="card card-formulario-admin shadow-sm mb-4">
            <div class="card-body">
                <h2 class="h5 mb-4"><fmt:message key="admin.coordenadores.cadastrar"/></h2>
                <form method="post" enctype="multipart/form-data" action="${pageContext.request.contextPath}/admin/coordenadores" class="row g-3">
                    <div class="col-lg-3 col-md-6">
                        <label for="coordenador-nome" class="form-label"><fmt:message key="admin.coordenadores.nome"/></label>
                        <input id="coordenador-nome" name="nome" class="form-control" required>
                    </div>
                    <div class="col-lg-3 col-md-6">
                        <label for="coordenador-email" class="form-label"><fmt:message key="campo.email"/></label>
                        <input id="coordenador-email" name="email" type="email" class="form-control" required>
                    </div>
                    <div class="col-lg-3 col-md-6">
                        <label for="coordenador-senha" class="form-label"><fmt:message key="campo.senhaInicial"/></label>
                        <input id="coordenador-senha" name="senha" type="password" minlength="8" autocomplete="new-password" class="form-control" required>
                    </div>
                    <div class="col-lg-3 col-md-6">
                        <label for="coordenador-foto" class="form-label"><fmt:message key="admin.estudantes.foto"/></label>
                        <input id="coordenador-foto" name="foto" type="file" class="form-control admin-file-input" accept="image/png,image/jpeg,image/webp">
                    </div>
                    <div class="col-12">
                        <label for="coordenador-minibio" class="form-label"><fmt:message key="admin.estudantes.minibio"/></label>
                        <textarea id="coordenador-minibio" name="minibio" class="form-control admin-minibio" rows="3"></textarea>
                    </div>
                    <div class="col-12"><button class="btn btn-ifms"><fmt:message key="admin.cadastrar"/></button></div>
                </form>
            </div>
        </section>

        <section class="card card-listagem-admin shadow-sm">
            <div class="card-body">
                <h2 class="h5 mb-4"><fmt:message key="admin.coordenadores.lista"/></h2>
                <c:choose>
                    <c:when test="${empty coordenadores}"><div class="alert alert-light border mb-0"><fmt:message key="admin.coordenadores.vazio"/></div></c:when>
                    <c:otherwise>
                        <div class="table-responsive">
                            <table class="table tabela-admin admin-table-wide align-middle mb-0">
                                <thead><tr>
                                    <th><fmt:message key="admin.coordenadores.nome"/></th>
                                    <th><fmt:message key="campo.email"/></th>
                                    <th><fmt:message key="admin.estudantes.minibio"/></th>
                                    <th><fmt:message key="admin.estudantes.foto"/></th>
                                    <th class="text-center"><fmt:message key="campo.status"/></th>
                                    <th class="admin-actions-cell"><fmt:message key="admin.acoes"/></th>
                                </tr></thead>
                                <tbody>
                                <c:forEach var="coordenador" items="${coordenadores}">
                                    <fmt:message key="${coordenador.ativo ? 'status.ativo' : 'status.inativo'}" var="statusTexto"/>
                                    <tr>
                                        <td><input form="editar-coordenador-${coordenador.id}" name="nome" class="form-control" value="${fn:escapeXml(coordenador.nome)}" required></td>
                                        <td><input form="editar-coordenador-${coordenador.id}" name="email" type="email" class="form-control" value="${fn:escapeXml(coordenador.email)}" required></td>
                                        <td><textarea form="editar-coordenador-${coordenador.id}" name="minibio" class="form-control admin-expandable-text" rows="1"><c:out value="${coordenador.minibio}"/></textarea></td>
                                        <td><input form="editar-coordenador-${coordenador.id}" name="foto" type="file" class="form-control admin-file-input" accept="image/png,image/jpeg,image/webp"></td>
                                        <td class="text-center"><span class="badge admin-status ${coordenador.ativo ? 'text-bg-success' : 'text-bg-secondary'}" title="${statusTexto}">${statusTexto}</span></td>
                                        <td class="admin-actions-cell">
                                            <form id="editar-coordenador-${coordenador.id}" method="post" enctype="multipart/form-data" action="${pageContext.request.contextPath}/admin/coordenadores">
                                                <input type="hidden" name="acao" value="editar">
                                                <input type="hidden" name="id" value="${coordenador.id}">
                                            </form>
                                            <div class="admin-actions admin-actions-nowrap">
                                                <button form="editar-coordenador-${coordenador.id}" class="btn btn-outline-success btn-sm"><fmt:message key="admin.alterar"/></button>
                                                <form method="post" action="${pageContext.request.contextPath}/admin/coordenadores">
                                                    <input type="hidden" name="id" value="${coordenador.id}">
                                                    <input type="hidden" name="acao" value="${coordenador.ativo ? 'inativar' : 'reativar'}">
                                                    <button class="btn btn-outline-secondary btn-sm"><fmt:message key="${coordenador.ativo ? 'admin.inativar' : 'admin.reativar'}"/></button>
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
