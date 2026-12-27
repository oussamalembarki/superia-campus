package ma.ecole.web;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import ma.ecole.dao.EtudiantDAO;
import ma.ecole.model.Etudiant;

@WebServlet("/students")
public class StudentServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        try {
            out.println("<h1>Liste des étudiants</h1>");
            out.println("<table border='1'>");
            out.println("<tr><th>ID</th><th>Nom</th><th>Prénom</th><th>Email</th></tr>");

            for (Etudiant e : new EtudiantDAO().findAll()) {
                out.println("<tr><td>" + e.getId() + "</td><td>" + e.getNom()
                        + "</td><td>" + e.getPrenom() + "</td><td>" + e.getEmail() + "</td></tr>");
            }

            out.println("</table>");
        } catch (SQLException ex) {
            throw new ServletException(ex);
        }
    }
}