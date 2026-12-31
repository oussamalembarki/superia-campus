package ma.ecole.web;

import java.io.IOException;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import ma.ecole.dao.EspaceEtudiantDAO;
import ma.ecole.dao.ProfesseurDAO;
import ma.ecole.model.Utilisateur;
import ma.ecole.service.EtudiantService;

@WebServlet("/etudiant/notes")
public class EtudiantServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Utilisateur user = (Utilisateur) request.getSession().getAttribute("user");
        try {
            request.setAttribute("notes", new EspaceEtudiantDAO().findNotes(user.getId()));
            request.setAttribute("moyenne", new EtudiantService().moyenne(user.getId()));
            request.setAttribute("professeurs", new ProfesseurDAO().findAll());
            request.getRequestDispatcher("/WEB-INF/views/etudiant-notes.jsp").forward(request, response);
        } catch (SQLException ex) {
            throw new ServletException(ex);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        Utilisateur user = (Utilisateur) request.getSession().getAttribute("user");

        String sujet = request.getParameter("sujet");
        String contenu = request.getParameter("contenu");

        // Refuser un message dont le sujet ou le contenu est vide
        if (sujet == null || sujet.isBlank() || contenu == null || contenu.isBlank()) {
            response.sendRedirect(request.getContextPath() + "/etudiant/notes");
            return;
        }

        try {
            new EspaceEtudiantDAO().envoyerMessage(user.getId(),
                    Integer.parseInt(request.getParameter("professeurId")),
                    sujet,
                    contenu);
            response.sendRedirect(request.getContextPath() + "/etudiant/notes?ok=1");
        } catch (SQLException ex) {
            throw new ServletException(ex);
        }
    }
}