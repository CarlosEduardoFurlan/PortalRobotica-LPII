<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<fmt:setLocale value="${sessionScope.idioma}"/>
<fmt:setBundle basename="messages"/>
<!doctype html>
<html lang="${sessionScope.idioma}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width,initial-scale=1">
    <title><fmt:message key="senha.alterar"/></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<c:choose>
    <c:when test="${sessionScope.usuarioTipo == 'coordenador'}">
        <jsp:include page="/WEB-INF/views/includes/admin-header.jsp"/>
    </c:when>
    <c:otherwise>
        <jsp:include page="/WEB-INF/views/includes/header.jsp"/>
    </c:otherwise>
</c:choose>

<main class="py-5">
    <div class="container" style="max-width:650px">
        <h1><fmt:message key="senha.alterar"/></h1>

        <c:if test="${not empty erro}">
            <div class="alert alert-danger"><fmt:message key="${erro}"/></div>
        </c:if>
        <c:if test="${param.sucesso == 'alteracao'}">
            <div class="alert alert-success"><fmt:message key="senha.alterada"/></div>
        </c:if>

        <form method="post" class="card card-body shadow-sm">
            <c:choose>
                <c:when test="${usuarioLogado}">
                    <div class="mb-3">
                        <span class="form-label d-block"><fmt:message key="campo.tipo"/></span>
                        <div class="form-control bg-light">
                            <fmt:message key="tipo.${tipoSelecionado}"/>
                        </div>
                    </div>
                    <div class="mb-3">
                        <span class="form-label d-block"><fmt:message key="campo.email"/></span>
                        <div class="form-control bg-light"><c:out value="${emailConta}"/></div>
                    </div>
                </c:when>
                <c:otherwise>
                    <label for="tipo" class="form-label"><fmt:message key="campo.tipo"/></label>
                    <select id="tipo" name="tipo" class="form-select mb-3" required>
                        <option value="estudante" ${tipoSelecionado == 'estudante' ? 'selected' : ''}><fmt:message key="tipo.estudante"/></option>
                        <option value="coordenador" ${tipoSelecionado == 'coordenador' ? 'selected' : ''}><fmt:message key="tipo.coordenador"/></option>
                    </select>

                    <label for="email" class="form-label"><fmt:message key="campo.email"/></label>
                    <input id="email" name="email" type="email" class="form-control mb-3" value="<c:out value='${emailInformado}'/>" required>
                </c:otherwise>
            </c:choose>

            <label for="senhaAtual" class="form-label"><fmt:message key="senha.atual"/></label>
            <input id="senhaAtual" name="senhaAtual" type="password" autocomplete="current-password" class="form-control mb-3" required>

            <label for="novaSenha" class="form-label"><fmt:message key="senha.nova"/></label>
            <input id="novaSenha" name="novaSenha" type="password" minlength="8" autocomplete="new-password" class="form-control mb-3" required>

            <label for="confirmacao" class="form-label"><fmt:message key="senha.confirmacao"/></label>
            <input id="confirmacao" name="confirmacao" type="password" minlength="8" autocomplete="new-password" class="form-control mb-3" required>

            <button class="btn btn-ifms"><fmt:message key="senha.alterar"/></button>
        </form>
    </div>
</main>

<jsp:include page="/WEB-INF/views/includes/footer.jsp"/>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
