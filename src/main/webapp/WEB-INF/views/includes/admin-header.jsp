<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>

<%@ taglib prefix="c"
           uri="http://java.sun.com/jsp/jstl/core" %>

<%@ taglib prefix="fmt"
           uri="http://java.sun.com/jsp/jstl/fmt" %>

<%@ taglib prefix="fn"
           uri="http://java.sun.com/jsp/jstl/functions" %>

<fmt:setLocale value="${sessionScope.idioma}" />
<fmt:setBundle basename="messages" />

<c:set var="uriAdminAtual"
       value="${not empty requestScope['javax.servlet.forward.request_uri'] ? requestScope['javax.servlet.forward.request_uri'] : pageContext.request.requestURI}" />
<c:set var="rotaAdminAtual"
       value="${fn:substringAfter(uriAdminAtual, pageContext.request.contextPath)}" />

<header class="cabecalho-admin">

    <div class="barra-superior">
        <div class="container">

            <span>
                <fmt:message key="admin.header.instituto" />
            </span>

            <div class="idiomas">

                <span>
                    <fmt:message key="admin.idioma" />:
                </span>

                <a href="?lang=pt_BR">PT</a>
                <a href="?lang=en_US">EN</a>
                <a href="?lang=es_ES">ES</a>
                <a href="?lang=fr_FR">FR</a>

            </div>

        </div>
    </div>


    <div class="container cabecalho-principal">

        <div class="identidade-site">

            <div class="marca-ifms">

                <a href="${pageContext.request.contextPath}/">

                    <img
                        src="${pageContext.request.contextPath}/img/logo/ifms-campus-campo-grande.png"
                        alt="IFMS - Campus Campo Grande"
                        class="logo-ifms">

                </a>

            </div>

            <div class="titulo-site">

                <span>
                    <fmt:message key="admin.header.laboratorio" />
                </span>

                <strong>
                    <fmt:message key="admin.header.administracao" />
                </strong>

            </div>

        </div>

    </div>


    <nav class="navbar navbar-expand-lg navegacao-admin">

        <div class="container">

            <button
                class="navbar-toggler"
                type="button"
                data-bs-toggle="collapse"
                data-bs-target="#menuAdmin"
                aria-controls="menuAdmin"
                aria-expanded="false">

                <span class="navbar-toggler-icon"></span>

            </button>


            <div
                class="collapse navbar-collapse"
                id="menuAdmin">

                <ul class="navbar-nav w-100 align-items-lg-center">

                    <li class="nav-item">
                        <a
                            class="nav-link ${rotaAdminAtual == '/admin/estudantes' ? 'active' : ''}"
                            aria-current="${rotaAdminAtual == '/admin/estudantes' ? 'page' : ''}"
                            href="${pageContext.request.contextPath}/admin/estudantes">

                            <fmt:message key="menu.estudantes" />

                        </a>
                    </li>

                    <li class="nav-item">
                        <a
                            class="nav-link ${rotaAdminAtual == '/admin/coordenadores' ? 'active' : ''}"
                            aria-current="${rotaAdminAtual == '/admin/coordenadores' ? 'page' : ''}"
                            href="${pageContext.request.contextPath}/admin/coordenadores">

                            <fmt:message key="admin.header.coordenadores" />

                        </a>
                    </li>


                    <li class="nav-item">
                        <a
                            class="nav-link ${(rotaAdminAtual == '/admin/atividades' || rotaAdminAtual == '/admin/atividade-periodo') ? 'active' : ''}"
                            aria-current="${(rotaAdminAtual == '/admin/atividades' || rotaAdminAtual == '/admin/atividade-periodo') ? 'page' : ''}"
                            href="${pageContext.request.contextPath}/admin/atividades">

                            <fmt:message key="menu.atividades" />

                        </a>
                    </li>


                    <li class="nav-item">
                        <a
                            class="nav-link ${rotaAdminAtual == '/admin/periodos' ? 'active' : ''}"
                            aria-current="${rotaAdminAtual == '/admin/periodos' ? 'page' : ''}"
                            href="${pageContext.request.contextPath}/admin/periodos">

                            <fmt:message key="admin.header.periodos" />

                        </a>
                    </li>


                    <li class="nav-item">
                        <a
                            class="nav-link ${rotaAdminAtual == '/admin/participacoes' ? 'active' : ''}"
                            aria-current="${rotaAdminAtual == '/admin/participacoes' ? 'page' : ''}"
                            href="${pageContext.request.contextPath}/admin/participacoes">

                            <fmt:message key="admin.header.participacoes" />

                        </a>
                    </li>

                    <li class="nav-item"><a class="nav-link ${rotaAdminAtual == '/admin/conquistas' ? 'active' : ''}" aria-current="${rotaAdminAtual == '/admin/conquistas' ? 'page' : ''}" href="${pageContext.request.contextPath}/admin/conquistas"><fmt:message key="admin.header.conquistas" /></a></li>
                    <li class="nav-item"><a class="nav-link ${rotaAdminAtual == '/admin/relatorio-periodo' ? 'active' : ''}" aria-current="${rotaAdminAtual == '/admin/relatorio-periodo' ? 'page' : ''}" href="${pageContext.request.contextPath}/admin/relatorio-periodo"><fmt:message key="admin.header.relatorio" /></a></li>

                    <li class="nav-item dropdown usuario-menu ms-lg-auto">
                        <button class="nav-link dropdown-toggle border-0 ${rotaAdminAtual == '/alterar-senha' ? 'active' : ''}"
                                type="button"
                                data-bs-toggle="dropdown"
                                aria-expanded="false"
                                aria-current="${rotaAdminAtual == '/alterar-senha' ? 'page' : ''}">
                            <c:out value="${sessionScope.usuarioNome}" />
                        </button>
                        <ul class="dropdown-menu dropdown-menu-end">
                            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/"><fmt:message key="admin.header.verPortal" /></a></li>
                            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/alterar-senha"><fmt:message key="usuario.alterarSenha" /></a></li>
                            <li><hr class="dropdown-divider"></li>
                            <li>
                                <form method="post" action="${pageContext.request.contextPath}/logout">
                                    <button class="dropdown-item" type="submit"><fmt:message key="usuario.sair" /></button>
                                </form>
                            </li>
                        </ul>
                    </li>

                </ul>

            </div>

        </div>

    </nav>

</header>
