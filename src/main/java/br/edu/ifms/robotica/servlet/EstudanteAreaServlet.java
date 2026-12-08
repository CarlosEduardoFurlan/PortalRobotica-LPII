package br.edu.ifms.robotica.servlet;

import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import br.edu.ifms.robotica.dao.EstudanteDAO;
import br.edu.ifms.robotica.dao.ParticipacaoDAO;

@WebServlet("/estudante")
public class EstudanteAreaServlet extends HttpServlet {
    private static final long serialVersionUID=1L;
    private final EstudanteDAO estudanteDAO=new EstudanteDAO();
    private final ParticipacaoDAO participacaoDAO=new ParticipacaoDAO();

    @Override protected void doGet(HttpServletRequest r,HttpServletResponse p)throws ServletException,IOException{
        p.setHeader("Cache-Control","no-store");
        HttpSession s=r.getSession(false);
        Long id=(Long)s.getAttribute("usuarioId");
        try{
            r.setAttribute("estudante",estudanteDAO.buscarPorId(id));
            r.setAttribute("atividades",participacaoDAO.listarPorEstudante(id));
            r.getRequestDispatcher("/WEB-INF/views/estudante/minha-area.jsp").forward(r,p);
        }catch(SQLException e){throw new ServletException("Erro ao carregar a área do estudante.",e);}
    }
}
