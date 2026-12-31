package ma.ecole.web;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import ma.ecole.dao.MatiereDAO;
import ma.ecole.dao.MessageDAO;
import ma.ecole.dao.SaisieNoteDAO;
import ma.ecole.model.MatiereInfo;
import ma.ecole.model.NoteEtudiant;
import ma.ecole.model.Utilisateur;
import ma.ecole.service.ProfesseurService;

@WebServlet({"/prof/matieres", "/prof/notes", "/prof/messages"})
public class ProfServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            if (request.getServletPath().equals("/prof/messages")) {
                Utilisateur user = (Utilisateur) request.getSession().getAttribute("user");
                request.setAttribute("messages", new MessageDAO().findByProfesseur(user.getId()));
                request.getRequestDispatcher("/WEB-INF/views/prof-messages.jsp").forward(request, response);
                return;
            }
            if (request.getServletPath().equals("/prof/matieres")) {
                Utilisateur user = (Utilisateur) request.getSession().getAttribute("user");
                ProfesseurService service = new ProfesseurService();
                request.setAttribute("brut", service.salaireBrut(user.getId()));
                request.setAttribute("net", service.salaireNet(user.getId()));
                request.setAttribute("matieres", new MatiereDAO().findAll());
                request.getRequestDispatcher("/WEB-INF/views/prof-matieres.jsp").forward(request, response);
                return;
            }
            MatiereInfo matiere = maMatiere(request);
            if (matiere == null) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN);
                return;
            }
            request.setAttribute("matiere", matiere);
            request.setAttribute("notes", new SaisieNoteDAO().findByMatiere(matiere.getId()));
            request.getRequestDispatcher("/WEB-INF/views/prof-notes.jsp").forward(request, response);
        } catch (SQLException ex) {
            throw new ServletException(ex);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            MatiereInfo matiere = maMatiere(request);
            if (matiere == null) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN);
                return;
            }
            SaisieNoteDAO dao = new SaisieNoteDAO();
            List<NoteEtudiant> notes = dao.findByMatiere(matiere.getId());
            for (NoteEtudiant n : notes) {
                String saisie = request.getParameter("note_" + n.getEtudiantId());
                if (saisie != null && !saisie.isEmpty()) {
                    double valeur = Double.parseDouble(saisie);
                    if (valeur >= 0 && valeur <= 20) {
                        dao.enregistrer(n.getEtudiantId(), matiere.getId(), valeur);
                    }
                }
            }
            response.sendRedirect(request.getContextPath() + "/prof/notes?matiere=" + matiere.getId() + "&ok=1");
        } catch (SQLException ex) {
            throw new ServletException(ex);
        }
    }

    // Retourne la matière seulement si elle appartient au professeur connecté
    private MatiereInfo maMatiere(HttpServletRequest request) throws SQLException {
        Utilisateur user = (Utilisateur) request.getSession().getAttribute("user");
        int id = Integer.parseInt(request.getParameter("matiere"));
        for (MatiereInfo m : new MatiereDAO().findAll()) {
            if (m.getId() == id && m.getProfesseurId() != null && m.getProfesseurId() == user.getId()) {
                return m;
            }
        }
        return null;
    }
}