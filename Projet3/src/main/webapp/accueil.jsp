<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="ma.ecole.model.Utilisateur" %>
<% Utilisateur user = (Utilisateur) session.getAttribute("user"); %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Accueil</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-4">
    <h1>Bienvenue <%= user.getNom() %></h1>
    <p>Rôle : <%= user.getRole() %></p>
    <% if (!user.getRole().equals("ETUDIANT")) { %>
        <a href="students" class="btn btn-primary">Liste des étudiants</a>
        <a href="recherche" class="btn btn-primary">Rechercher un étudiant</a>
    <% } %>
    <% if (user.getRole().equals("ADMIN")) { %>
        <a href="admin/professeurs" class="btn btn-secondary">Gérer les professeurs</a>
        <a href="admin/matieres" class="btn btn-secondary">Gérer les matières</a>
    <% } %>
    <% if (user.getRole().equals("PROFESSEUR")) { %>
        <a href="prof/matieres" class="btn btn-secondary">Mes matières</a>
    <% } %>
    <% if (user.getRole().equals("ETUDIANT")) { %>
        <a href="etudiant/notes" class="btn btn-secondary">Mes notes</a>
    <% } %>
    <a href="logout" class="btn btn-outline-danger">Déconnexion</a>
</div>
</body>
</html>