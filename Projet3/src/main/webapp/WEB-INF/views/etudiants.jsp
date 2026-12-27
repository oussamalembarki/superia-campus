<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, java.util.Map, ma.ecole.model.Etudiant" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Étudiants</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-4">
    <h1 class="mb-3">Liste des étudiants</h1>
    <table class="table table-striped table-bordered bg-white">
        <tr class="table-dark"><th>ID</th><th>Nom</th><th>Prénom</th><th>Email</th><th>Moyenne</th></tr>
        <%
            List<Etudiant> etudiants = (List<Etudiant>) request.getAttribute("etudiants");
            Map<Integer, Double> moyennes = (Map<Integer, Double>) request.getAttribute("moyennes");
            for (Etudiant e : etudiants) {
                Double m = moyennes.get(e.getId());
        %>
        <tr>
            <td><%= e.getId() %></td>
            <td><%= e.getNom() %></td>
            <td><%= e.getPrenom() %></td>
            <td><%= e.getEmail() %></td>
            <td><%= m == null ? "-" : String.format("%.2f", m) %></td>
        </tr>
        <% } %>
    </table>
</div>
</body>
</html>