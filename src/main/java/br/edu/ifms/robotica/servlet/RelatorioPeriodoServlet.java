package br.edu.ifms.robotica.servlet;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import br.edu.ifms.robotica.dao.AtividadeDAO;
import br.edu.ifms.robotica.dao.ConquistaDAO;
import br.edu.ifms.robotica.dao.ParticipacaoDAO;
import br.edu.ifms.robotica.dao.PeriodoLetivoDAO;
import br.edu.ifms.robotica.model.Atividade;

@WebServlet("/admin/relatorio-periodo")
public class RelatorioPeriodoServlet extends HttpServlet {
    private final AtividadeDAO atividadeDAO = new AtividadeDAO();
    private final ParticipacaoDAO participacaoDAO = new ParticipacaoDAO();
    private final ConquistaDAO conquistaDAO = new ConquistaDAO();
    private final PeriodoLetivoDAO periodoLetivoDAO = new PeriodoLetivoDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String ano = request.getParameter("ano");
        String semestre = request.getParameter("semestre");

        try {
            request.setAttribute("periodos", periodoLetivoDAO.listar());

            if (ano != null && !ano.isBlank() && semestre != null && !semestre.isBlank()) {
                int anoSelecionado = Integer.parseInt(ano);
                int semestreSelecionado = Integer.parseInt(semestre);

                if (semestreSelecionado < 1 || semestreSelecionado > 2) {
                    throw new NumberFormatException();
                }

                List<Atividade> atividades = atividadeDAO.listarPorPeriodo(anoSelecionado, semestreSelecionado);
                for (Atividade atividade : atividades) {
                    atividade.setParticipacoes(participacaoDAO.listarPorAtividade(atividade.getId()));
                    atividade.setConquistas(conquistaDAO.listarPorAtividade(atividade.getId()));
                }

                request.setAttribute("atividades", atividades);
                request.setAttribute("consultado", true);
            }

            request.getRequestDispatcher("/WEB-INF/views/admin/relatorio-periodo.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            request.setAttribute("erro", "erro.periodo.invalido");
            request.getRequestDispatcher("/WEB-INF/views/admin/relatorio-periodo.jsp").forward(request, response);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}
