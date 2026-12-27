<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, ma.ecole.model.MatiereInfo, ma.ecole.model.Utilisateur" %>
<%
    Utilisateur user = (Utilisateur) session.getAttribute("user");
    List<MatiereInfo> matieres = (List<MatiereInfo>) request.getAttribute("matieres");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Mes matières</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-4">
    <a href="../accueil.jsp">Retour à l'accueil</a>
    <h1 class="my-3">Mes matières</h1>
    <ul class="list-group mb-4">
        <% for (MatiereInfo m : matieres) {
               if (m.getProfesseurId() != null && m.getProfesseurId() == user.getId()) { %>
            <li class="list-group-item d-flex justify-content-between">
                <%= m.getNom() %>
                <a href="notes?matiere=<%= m.getId() %>" class="btn btn-sm btn-primary">Saisir les notes</a>
            </li>
        <%     }
           } %>
    </ul>
    <h2>Toutes les matières</h2>
    <table class="table table-bordered bg-white">
        <tr class="table-dark"><th>Matière</th><th>Coefficient</th><th>Professeur</th></tr>
        <% for (MatiereInfo m : matieres) { %>
        <tr>
            <td><%= m.getNom() %></td>
            <td><%= m.getCoefficient() %></td>
            <td><%= m.getProfesseurNom() == null ? "-" : m.getProfesseurNom() %></td>
        </tr>
        <% } %>
    </table>
</div>
</body>
</html>