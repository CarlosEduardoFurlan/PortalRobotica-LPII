package br.edu.ifms.robotica.filter;

import java.io.IOException;
import java.util.Set;

import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;

/**
 * Mantem a troca de idioma consistente em todas as paginas do portal.
 */
@WebFilter("/*")
public class IdiomaFilter implements Filter {

    private static final Set<String> IDIOMAS_SUPORTADOS =
            Set.of("pt_BR", "en_US", "es_ES", "fr_FR");

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        String idioma = httpRequest.getParameter("lang");

        if (idioma != null && IDIOMAS_SUPORTADOS.contains(idioma)) {
            httpRequest.getSession(true).setAttribute("idioma", idioma);
        }

        chain.doFilter(request, response);
    }
}
