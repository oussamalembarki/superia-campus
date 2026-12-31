<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="ma.ecole.model.Utilisateur" %>
<% Utilisateur user = (Utilisateur) session.getAttribute("user"); %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Accueil - Supéria Campus</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Manrope:wght@400;600;700;800&display=swap" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/isga.css" rel="stylesheet">
</head>
<body>
<jsp:include page="/WEB-INF/views/navbar.jsp">
    <jsp:param name="actif" value="accueil"/>
</jsp:include>
<main class="page">
    <h1><%= user.getRole().equals("ADMIN") ? "Administration"
            : user.getRole().equals("PROFESSEUR") ? "Espace professeur" : "Espace étudiant" %></h1>
    <p class="mt-2 text-secondary">Connecté en tant que <%= user.getNom() %></p>

    <div class="sommaire">
        <% if (!user.getRole().equals("ETUDIANT")) { %>
            <a class="carte c-liste" href="<%= user.getRole().equals("ADMIN") ? "admin/etudiants" : "students" %>">
                <i class="bi bi-people fs-2"></i>
                <div><h2>Liste des étudiants</h2>Identité, email et moyenne de chaque inscrit.</div>
            </a>
            <a class="carte c-rech" href="recherche">
                <i class="bi bi-search fs-2"></i>
                <div><h2>Recherche</h2>Trouver un étudiant par son identifiant.</div>
            </a>
        <% } %>
        <% if (user.getRole().equals("ADMIN")) { %>
            <div class="pan">
                <div class="bloc"><i class="bi bi-person-badge"></i></div>
                <div><h2>Professeurs</h2><p>Comptes des enseignants.</p>
                    <a class="btn btn-mod btn-sm" href="admin/professeurs">Ouvrir</a></div>
            </div>
            <div class="pan rouge">
                <div class="bloc"><i class="bi bi-journal-bookmark"></i></div>
                <div><h2>Matières</h2><p>Coefficients, heures et affectations.</p>
                    <a class="btn btn-mod btn-sm" href="admin/matieres">Ouvrir</a></div>
            </div>
        <% } %>
        <% if (user.getRole().equals("PROFESSEUR")) { %>
            <div class="pan">
                <div class="bloc"><i class="bi bi-journal-bookmark"></i></div>
                <div><h2>Mes matières</h2><p>Consulter mes matières et saisir les notes.</p>
                    <a class="btn btn-mod btn-sm" href="prof/matieres">Ouvrir</a></div>
            </div>
            <div class="pan rouge">
                <div class="bloc"><i class="bi bi-envelope"></i></div>
                <div><h2>Mes messages</h2><p>Lire les messages des étudiants.</p>
                    <a class="btn btn-mod btn-sm" href="prof/messages">Ouvrir</a></div>
            </div>
        <% } %>
        <% if (user.getRole().equals("ETUDIANT")) { %>
            <div class="pan rouge large">
                <div class="bloc"><i class="bi bi-journal-check"></i></div>
                <div><h2>Mes notes</h2><p>Consulter mes notes et contacter un professeur.</p>
                    <a class="btn btn-mod btn-sm" href="etudiant/notes">Ouvrir</a></div>
            </div>
        <% } %>
    </div>
</main>
</body>
</html>