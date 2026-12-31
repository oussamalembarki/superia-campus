package ma.ecole.web;

import java.io.IOException;
import java.sql.SQLException;
import java.sql.SQLIntegrityConstraintViolationException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import ma.ecole.dao.ProfesseurDAO;
import ma.ecole.model.Professeur;

@WebServlet("/admin/professeurs")
public class AdminProfesseurServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            List<Professeur> liste = new ProfesseurDAO().findAll();
            String edit = request.getParameter("edit");
            if (edit != null) {
                for (Professeur p : liste) {
                	if (p.getId() == Integer.parseInt(edit)) {
                        request.setAttribute("prof", p);
                    }
                }
            }
            request.setAttribute("professeurs", liste);
            request.getRequestDispatcher("/WEB-INF/views/professeurs.jsp").forward(request, response);
        } catch (SQLException ex) {
            throw new ServletException(ex);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        ProfesseurDAO dao = new ProfesseurDAO();
        String action = request.getParameter("action");
        String nom = request.getParameter("nom");
        String prenom = request.getParameter("prenom");
        String email = request.getParameter("email");

        try {
            if ("ajouter".equals(action)) {
                dao.ajouter(nom, prenom, email, request.getParameter("motDePasse"));
            } else if ("modifier".equals(action)) {
                dao.modifier(Integer.parseInt(request.getParameter("id")), nom, prenom, email);
            } else if ("supprimer".equals(action)) {
                dao.supprimer(Integer.parseInt(request.getParameter("id")));
            }
            response.sendRedirect(request.getContextPath() + "/admin/professeurs");
        } catch (SQLIntegrityConstraintViolationException ex) {
            request.setAttribute("erreur", "Cet email existe déjà");
            doGet(request, response);
        } catch (SQLException ex) {
            throw new ServletException(ex);
        }
    }
}