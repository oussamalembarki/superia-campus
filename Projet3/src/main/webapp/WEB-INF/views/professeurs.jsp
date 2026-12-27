<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, ma.ecole.model.Professeur" %>
<% Professeur prof = (Professeur) request.getAttribute("prof"); %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Professeurs</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-4">
    <a href="../accueil.jsp">Retour à l'accueil</a>
    <h1 class="my-3">Professeurs</h1>
    <% if (request.getAttribute("erreur") != null) { %>
        <div class="alert alert-danger"><%= request.getAttribute("erreur") %></div>
    <% } %>

    <form method="post" action="professeurs" class="row g-2 mb-4">
        <input type="hidden" name="action" value="<%= prof == null ? "ajouter" : "modifier" %>">
        <input type="hidden" name="id" value="<%= prof == null ? "" : prof.getId() %>">
        <div class="col"><input name="nom" class="form-control" placeholder="Nom" required
             value="<%= prof == null ? "" : prof.getNom() %>"></div>
        <div class="col"><input name="prenom" class="form-control" placeholder="Prénom" required
             value="<%= prof == null ? "" : prof.getPrenom() %>"></div>
        <div class="col"><input type="email" name="email" class="form-control" placeholder="Email" required
             value="<%= prof == null ? "" : prof.getEmail() %>"></div>
        <% if (prof == null) { %>
            <div class="col"><input type="password" name="motDePasse" class="form-control"
                 placeholder="Mot de passe" required></div>
        <% } %>
        <div class="col-auto"><button class="btn btn-success"><%= prof == null ? "Ajouter" : "Enregistrer" %></button></div>
    </form>

    <table class="table table-striped table-bordered bg-white">
        <tr class="table-dark"><th>ID</th><th>Nom</th><th>Prénom</th><th>Email</th><th>Actions</th></tr>
        <% for (Professeur p : (List<Professeur>) request.getAttribute("professeurs")) { %>
        <tr>
            <td><%= p.getId() %></td>
            <td><%= p.getNom() %></td>
            <td><%= p.getPrenom() %></td>
            <td><%= p.getEmail() %></td>
            <td>
                <a href="professeurs?edit=<%= p.getId() %>" class="btn btn-sm btn-warning">Modifier</a>
                <form method="post" action="professeurs" class="d-inline"
                      onsubmit="return confirm('Supprimer ce professeur ?')">
                    <input type="hidden" name="action" value="supprimer">
                    <input type="hidden" name="id" value="<%= p.getId() %>">
                    <button class="btn btn-sm btn-danger">Supprimer</button>
                </form>
            </td>
        </tr>
        <% } %>
    </table>
</div>
</body>
</html>