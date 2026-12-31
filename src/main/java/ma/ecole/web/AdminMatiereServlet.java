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
import ma.ecole.dao.MatiereDAO;
import ma.ecole.dao.ProfesseurDAO;
import ma.ecole.model.MatiereInfo;

@WebServlet("/admin/matieres")
public class AdminMatiereServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            List<MatiereInfo> liste = new MatiereDAO().findAll();
            String edit = request.getParameter("edit");
            if (edit != null) {
                for (MatiereInfo m : liste) {
                    if (m.getId() == Integer.parseInt(edit)) {
                        request.setAttribute("matiere", m);
                    }
                }
            }
            request.setAttribute("matieres", liste);
            request.setAttribute("professeurs", new ProfesseurDAO().findAll());
            request.getRequestDispatcher("/WEB-INF/views/matieres.jsp").forward(request, response);
        } catch (SQLException ex) {
            throw new ServletException(ex);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        MatiereDAO dao = new MatiereDAO();
        String action = request.getParameter("action");

        try {
            if ("supprimer".equals(action)) {
                dao.supprimer(Integer.parseInt(request.getParameter("id")));
            } else {
                String nom = request.getParameter("nom");
                int coef = Integer.parseInt(request.getParameter("coefficient"));
                int volume = Integer.parseInt(request.getParameter("volume"));
                double taux = Double.parseDouble(request.getParameter("taux"));
                String p = request.getParameter("professeurId");
                Integer profId = p.isEmpty() ? null : Integer.valueOf(p);

                if ("ajouter".equals(action)) {
                    dao.ajouter(nom, coef, volume, taux, profId);
                } else if ("modifier".equals(action)) {
                    dao.modifier(Integer.parseInt(request.getParameter("id")), nom, coef, volume, taux, profId);
                }
            }
            response.sendRedirect(request.getContextPath() + "/admin/matieres");
        } catch (SQLIntegrityConstraintViolationException ex) {
            request.setAttribute("erreur", "Cette matière existe déjà");
            doGet(request, response);
        } catch (SQLException ex) {
            throw new ServletException(ex);
        }
    }
}