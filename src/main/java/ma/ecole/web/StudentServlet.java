package ma.ecole.web;

import java.io.IOException;
import java.sql.SQLException;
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

@WebServlet("/students")
public class StudentServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            List<Etudiant> etudiants = new EtudiantDAO().findAll();
            EtudiantService service = new EtudiantService();
            Map<Integer, Double> moyennes = new HashMap<>();
            for (Etudiant e : etudiants) {
                moyennes.put(e.getId(), service.moyenne(e.getId()));
            }
            request.setAttribute("etudiants", etudiants);
            request.setAttribute("moyennes", moyennes);
            request.getRequestDispatcher("/WEB-INF/views/etudiants.jsp")
                   .forward(request, response);
        } catch (SQLException ex) {
            throw new ServletException(ex);
        }
    }
}