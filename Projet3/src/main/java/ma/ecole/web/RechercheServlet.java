package ma.ecole.web;

import java.io.IOException;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import ma.ecole.dao.EtudiantDAO;
import ma.ecole.model.Etudiant;
import ma.ecole.model.Utilisateur;
import ma.ecole.service.EtudiantService;

@WebServlet("/recherche")
public class RechercheServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Réservé à l'administrateur et au professeur
        Utilisateur user = (Utilisateur) request.getSession().getAttribute("user");
        if (user == null || user.getRole().equals("ETUDIANT")) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        String id = request.getParameter("id");
        if (id != null && !id.isEmpty()) {
            try {
                Etudiant e = new EtudiantDAO().findById(Integer.parseInt(id));
                if (e == null) {
                    request.setAttribute("erreur", "Aucun étudiant avec cet ID");
                } else {
                    request.setAttribute("etudiant", e);
                    request.setAttribute("moyenne", new EtudiantService().moyenne(e.getId()));
                }
            } catch (NumberFormatException ex) {
                request.setAttribute("erreur", "ID invalide");
            } catch (SQLException ex) {
                throw new ServletException(ex);
            }
        }
        request.getRequestDispatcher("/WEB-INF/views/recherche.jsp").forward(request, response);
    }
}