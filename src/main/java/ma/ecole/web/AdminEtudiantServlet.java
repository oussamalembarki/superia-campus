
package ma.ecole.web;

import java.io.IOException;
import java.sql.SQLException;
import java.sql.SQLIntegrityConstraintViolationException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import ma.ecole.dao.EtudiantDAO;
import ma.ecole.model.Etudiant;
import ma.ecole.service.EtudiantService;

@WebServlet("/admin/etudiants")
public class AdminEtudiantServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // Afficher la liste des étudiants
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String edit = request.getParameter("edit");

        if ("modifier".equals(request.getParameter("action"))) {
            edit = request.getParameter("id");
        }

        afficher(request, response, edit);
    }

    // Ajouter, modifier ou supprimer un étudiant
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        EtudiantDAO dao = new EtudiantDAO();

        try {

            if ("supprimer".equals(action)) {

                int id = Integer.parseInt(request.getParameter("id"));

                dao.supprimer(id);

                response.sendRedirect(
                    request.getContextPath() +
                    "/admin/etudiants?ok=supprimer"
                );

                return;
            }

            String nom = request.getParameter("nom");
            String prenom = request.getParameter("prenom");
            String email = request.getParameter("email");
            String motDePasse = request.getParameter("motDePasse");

            if (vide(nom) || vide(prenom) || vide(email)
                    || (!"modifier".equals(action)
                        && !"ajouter".equals(action))
                    || ("ajouter".equals(action) && vide(motDePasse))) {

                request.setAttribute(
                    "erreur",
                    "Tous les champs obligatoires doivent être remplis."
                );

                afficher(
                    request,
                    response,
                    "modifier".equals(action) ? request.getParameter("id") : null
                );

                return;
            }

            if ("modifier".equals(action)) {

                int id = Integer.parseInt(request.getParameter("id"));

                dao.modifier(
                    id,
                    nom.trim(),
                    prenom.trim(),
                    email.trim()
                );

                response.sendRedirect(
                    request.getContextPath() +
                    "/admin/etudiants?ok=modifier"
                );

            } else {

                dao.ajouter(
                    nom.trim(),
                    prenom.trim(),
                    email.trim(),
                    motDePasse
                );

                response.sendRedirect(
                    request.getContextPath() +
                    "/admin/etudiants?ok=ajouter"
                );
            }

        } catch (SQLIntegrityConstraintViolationException ex) {

            request.setAttribute(
                "erreur",
                "Cet email existe déjà."
            );

            afficher(
                request,
                response,
                "modifier".equals(action) ? request.getParameter("id") : null
            );

        } catch (SQLException ex) {

            throw new ServletException(ex);

        } catch (NumberFormatException ex) {

            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Identifiant étudiant invalide."
            );
        }
    }

    // Préparer les données pour la page JSP
    private void afficher(HttpServletRequest request,
                          HttpServletResponse response,
                          String edit)
            throws ServletException, IOException {

        try {

            EtudiantDAO dao = new EtudiantDAO();

            List<Etudiant> liste = dao.findAll();

            Map<Integer, Object> moyennes = new HashMap<>();

            EtudiantService service = new EtudiantService();

            for (Etudiant e : liste) {
                moyennes.put(
                    e.getId(),
                    service.moyenne(e.getId())
                );
            }

            // Charger l'étudiant à modifier
            if (edit != null && !edit.isBlank()) {

                try {
                    Etudiant etudiant = dao.findById(Integer.parseInt(edit));

                    if (etudiant == null) {
                        request.setAttribute(
                            "erreur",
                            "Étudiant introuvable."
                        );
                    } else {
                        request.setAttribute("etudiant", etudiant);
                    }

                } catch (NumberFormatException ex) {
                    request.setAttribute(
                        "erreur",
                        "Identifiant étudiant invalide."
                    );
                }
            }

            request.setAttribute("etudiants", liste);
            request.setAttribute("moyennes", moyennes);

            request.getRequestDispatcher(
                "/WEB-INF/views/etudiants.jsp"
            ).forward(request, response);

        } catch (SQLException ex) {
            throw new ServletException(ex);
        }
    }

    // Vérifier si une valeur est vide
    private boolean vide(String s) {
        return s == null || s.isBlank();
    }
}
