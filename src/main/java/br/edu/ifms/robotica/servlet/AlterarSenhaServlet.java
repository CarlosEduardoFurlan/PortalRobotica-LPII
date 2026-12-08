package br.edu.ifms.robotica.servlet;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import br.edu.ifms.robotica.dao.CoordenadorDAO;
import br.edu.ifms.robotica.dao.EstudanteDAO;
import br.edu.ifms.robotica.model.Coordenador;
import br.edu.ifms.robotica.model.Estudante;
import br.edu.ifms.robotica.seguranca.SenhaUtil;

@WebServlet("/alterar-senha")
public class AlterarSenhaServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final EstudanteDAO estudanteDAO = new EstudanteDAO();
    private final CoordenadorDAO coordenadorDAO = new CoordenadorDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setHeader("Cache-Control", "no-store");

        try {
            prepararContaDaSessao(request);
            request.getRequestDispatcher("/WEB-INF/views/public/alterar-senha.jsp")
                    .forward(request, response);
        } catch (SQLException e) {
            throw new ServletException("Erro ao identificar a conta autenticada.", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String senhaAtual = request.getParameter("senhaAtual");
        String novaSenha = request.getParameter("novaSenha");
        String confirmacao = request.getParameter("confirmacao");

        try {
            if (novaSenha == null || !novaSenha.equals(confirmacao)) {
                throw new IllegalArgumentException("erro.senha.confirmacao");
            }
            SenhaUtil.validarNovaSenha(novaSenha);

            HttpSession sessao = request.getSession(false);
            String tipoSessao = sessao == null ? null : (String) sessao.getAttribute("usuarioTipo");
            Long idSessao = sessao == null ? null : (Long) sessao.getAttribute("usuarioId");

            if (idSessao != null && ("estudante".equals(tipoSessao) || "coordenador".equals(tipoSessao))) {
                alterarSenhaDaSessao(tipoSessao, idSessao, senhaAtual, novaSenha);
            } else {
                alterarSenhaSemSessao(
                        request.getParameter("tipo"),
                        request.getParameter("email"),
                        senhaAtual,
                        novaSenha);
            }

            response.sendRedirect(request.getContextPath() + "/alterar-senha?sucesso=alteracao");
        } catch (IllegalArgumentException e) {
            request.setAttribute("erro", e.getMessage());
            request.setAttribute("tipoSelecionado", request.getParameter("tipo"));
            request.setAttribute("emailInformado", request.getParameter("email"));
            doGet(request, response);
        } catch (SQLException e) {
            throw new ServletException("Erro ao alterar a senha.", e);
        }
    }

    private void prepararContaDaSessao(HttpServletRequest request) throws SQLException {
        HttpSession sessao = request.getSession(false);
        if (sessao == null) {
            return;
        }

        String tipo = (String) sessao.getAttribute("usuarioTipo");
        Long id = (Long) sessao.getAttribute("usuarioId");
        if (id == null) {
            return;
        }

        if ("estudante".equals(tipo)) {
            Estudante estudante = estudanteDAO.buscarPorId(id);
            if (estudante != null && estudante.isAtivo()) {
                request.setAttribute("usuarioLogado", true);
                request.setAttribute("tipoSelecionado", tipo);
                request.setAttribute("emailConta", estudante.getEmail());
            }
        } else if ("coordenador".equals(tipo)) {
            Coordenador coordenador = coordenadorDAO.buscarPorId(id);
            if (coordenador != null && coordenador.isAtivo()) {
                request.setAttribute("usuarioLogado", true);
                request.setAttribute("tipoSelecionado", tipo);
                request.setAttribute("emailConta", coordenador.getEmail());
            }
        }
    }

    private void alterarSenhaDaSessao(String tipo, Long id, String senhaAtual, String novaSenha)
            throws SQLException {
        if ("estudante".equals(tipo)) {
            Estudante estudante = estudanteDAO.buscarPorId(id);
            validarConta(estudante != null && estudante.isAtivo(),
                    estudante == null ? null : estudante.getSenhaHash(), senhaAtual);
            estudanteDAO.atualizarSenha(id, SenhaUtil.gerarHash(novaSenha));
            return;
        }

        Coordenador coordenador = coordenadorDAO.buscarPorId(id);
        validarConta(coordenador != null && coordenador.isAtivo(),
                coordenador == null ? null : coordenador.getSenhaHash(), senhaAtual);
        coordenadorDAO.atualizarSenha(id, SenhaUtil.gerarHash(novaSenha));
    }

    private void alterarSenhaSemSessao(String tipo, String email, String senhaAtual, String novaSenha)
            throws SQLException {
        if ("estudante".equals(tipo)) {
            Estudante estudante = estudanteDAO.buscarPorEmail(email);
            validarConta(estudante != null && estudante.isAtivo(),
                    estudante == null ? null : estudante.getSenhaHash(), senhaAtual);
            estudanteDAO.atualizarSenha(estudante.getId(), SenhaUtil.gerarHash(novaSenha));
        } else if ("coordenador".equals(tipo)) {
            Coordenador coordenador = coordenadorDAO.buscarPorEmail(email);
            validarConta(coordenador != null && coordenador.isAtivo(),
                    coordenador == null ? null : coordenador.getSenhaHash(), senhaAtual);
            coordenadorDAO.atualizarSenha(coordenador.getId(), SenhaUtil.gerarHash(novaSenha));
        } else {
            throw new IllegalArgumentException("erro.tipo.invalido");
        }
    }

    private void validarConta(boolean contaAtiva, String senhaHash, String senhaAtual) {
        if (!contaAtiva || !SenhaUtil.verificar(senhaAtual, senhaHash)) {
            throw new IllegalArgumentException("erro.senha.atual");
        }
    }
}
