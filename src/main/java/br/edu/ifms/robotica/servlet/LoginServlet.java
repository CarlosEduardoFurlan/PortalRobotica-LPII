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

@WebServlet("/login")
public class LoginServlet extends HttpServlet{
    private final CoordenadorDAO coordenadorDAO=new CoordenadorDAO();
    private final EstudanteDAO estudanteDAO=new EstudanteDAO();
    @Override protected void doGet(HttpServletRequest r,HttpServletResponse p)throws ServletException,IOException{p.setHeader("Cache-Control","no-store");r.getRequestDispatcher("/WEB-INF/views/public/login.jsp").forward(r,p);}
    @Override protected void doPost(HttpServletRequest r,HttpServletResponse p)throws ServletException,IOException{
        r.setCharacterEncoding("UTF-8");
        String tipo=r.getParameter("tipo");
        String email=r.getParameter("email");
        String senha=r.getParameter("senha");
        r.setAttribute("tipoSelecionado",tipo);
        r.setAttribute("emailInformado",email);
        try{
            Long id=null;
            String nome=null;
            String destino=null;
            if("coordenador".equals(tipo)){
                Coordenador c=coordenadorDAO.buscarPorEmail(email);
                if(c!=null&&c.isAtivo()&&SenhaUtil.verificar(senha,c.getSenhaHash())){id=c.getId();nome=c.getNome();destino="/admin/atividades";}
            }else if("estudante".equals(tipo)){
                Estudante e=estudanteDAO.buscarPorEmail(email);
                if(e!=null&&e.isAtivo()&&SenhaUtil.verificar(senha,e.getSenhaHash())){id=e.getId();nome=e.getNome();destino="/estudante";}
            }
            if(id==null){r.setAttribute("erro","erro.login.invalido");doGet(r,p);return;}
            HttpSession antiga=r.getSession(false);
            Object idioma=antiga==null?null:antiga.getAttribute("idioma");
            if(antiga!=null)antiga.invalidate();
            HttpSession s=r.getSession(true);
            r.changeSessionId();
            if(idioma!=null)s.setAttribute("idioma",idioma);
            s.setAttribute("usuarioTipo",tipo);
            s.setAttribute("usuarioId",id);
            s.setAttribute("usuarioNome",nome);
            p.sendRedirect(r.getContextPath()+destino);
        }catch(SQLException e){throw new ServletException("Erro ao autenticar.",e);}
    }
}
