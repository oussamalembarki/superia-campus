<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="ma.ecole.model.Etudiant" %>
<%
    Etudiant e = (Etudiant) request.getAttribute("etudiant");
    Double moyenne = (Double) request.getAttribute("moyenne");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Recherche</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-4" style="max-width: 600px">
    <a href="accueil.jsp">Retour à l'accueil</a>
    <h1 class="my-3">Rechercher un étudiant</h1>
    <form method="get" action="recherche" class="d-flex gap-2 mb-3">
        <input type="number" min="1" name="id" class="form-control" placeholder="ID de l'étudiant" required>
        <button class="btn btn-primary">Rechercher</button>
    </form>
    <% if (request.getAttribute("erreur") != null) { %>
        <div class="alert alert-warning"><%= request.getAttribute("erreur") %></div>
    <% } %>
    <% if (e != null) { %>
        <div class="card"><div class="card-body">
            <h5 class="card-title"><%= e.getPrenom() %> <%= e.getNom() %></h5>
            <p class="card-text">
                ID : <%= e.getId() %><br>
                Email : <%= e.getEmail() %><br>
                Moyenne : <%= moyenne == null ? "-" : String.format("%.2f", moyenne) %>
            </p>
        </div></div>
    <% } %>
</div>
</body>
</html>