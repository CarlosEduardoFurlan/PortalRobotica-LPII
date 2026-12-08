package br.edu.ifms.robotica.filter;

import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import br.edu.ifms.robotica.dao.EstudanteDAO;
import br.edu.ifms.robotica.model.Estudante;

@WebFilter(urlPatterns={"/estudante","/estudante/*"})
public class EstudanteAutenticacaoFilter implements Filter {
    private final EstudanteDAO dao=new EstudanteDAO();

    @Override public void doFilter(ServletRequest req,ServletResponse res,FilterChain chain)throws IOException,ServletException{
        HttpServletRequest r=(HttpServletRequest)req;
        HttpServletResponse p=(HttpServletResponse)res;
        p.setHeader("Cache-Control","no-store, no-cache, must-revalidate");
        p.setHeader("Pragma","no-cache");
        HttpSession s=r.getSession(false);
        String tipo=s==null?null:(String)s.getAttribute("usuarioTipo");
        Long id=s==null?null:(Long)s.getAttribute("usuarioId");
        if("coordenador".equals(tipo)){p.sendRedirect(r.getContextPath()+"/admin/atividades");return;}
        try{
            Estudante e="estudante".equals(tipo)&&id!=null?dao.buscarPorId(id):null;
            if(e==null||!e.isAtivo()){
                if(s!=null)s.invalidate();
                p.sendRedirect(r.getContextPath()+"/login?erro=autenticacao");
                return;
            }
            chain.doFilter(req,res);
        }catch(SQLException e){throw new ServletException("Erro ao validar a sessão do estudante.",e);}
    }
}
