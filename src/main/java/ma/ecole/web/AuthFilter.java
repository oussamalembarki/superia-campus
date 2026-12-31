package ma.ecole.web;

import java.io.IOException;

import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import ma.ecole.model.Utilisateur;

@WebFilter(urlPatterns = {"/accueil.jsp", "/students", "/admin/*", "/prof/*", "/etudiant/*"})
public class AuthFilter extends HttpFilter {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doFilter(HttpServletRequest request, HttpServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        Utilisateur user = (Utilisateur) request.getSession().getAttribute("user");
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        String page = request.getServletPath();
        String role = user.getRole();
        boolean interdit = (page.startsWith("/admin/") && !role.equals("ADMIN"))
                || (page.startsWith("/prof/") && !role.equals("PROFESSEUR"))
                || (page.startsWith("/etudiant/") && !role.equals("ETUDIANT"))
                || (page.equals("/students") && role.equals("ETUDIANT"));
        if (interdit) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }
        chain.doFilter(request, response);
    }
}