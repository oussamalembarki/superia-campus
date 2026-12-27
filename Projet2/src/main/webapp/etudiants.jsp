<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="ma.ecole.dao.EtudiantDAO, ma.ecole.model.Etudiant, ma.ecole.service.EtudiantService" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Étudiants</title>
</head>
<body>
    <h1>Liste des étudiants</h1>
    <table border="1">
        <tr><th>ID</th><th>Nom</th><th>Prénom</th><th>Email</th><th>Moyenne</th></tr>
        <%
            EtudiantService service = new EtudiantService();
            for (Etudiant e : new EtudiantDAO().findAll()) {
                Double moyenne = service.moyenne(e.getId());
        %>
        <tr>
            <td><%= e.getId() %></td>
            <td><%= e.getNom() %></td>
            <td><%= e.getPrenom() %></td>
            <td><%= e.getEmail() %></td>
            <td><%= moyenne == null ? "-" : String.format("%.2f", moyenne) %></td>
        </tr>
        <%
            }
        %>
    </table>
</body>
</html>