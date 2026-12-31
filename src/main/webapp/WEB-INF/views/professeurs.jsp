<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, ma.ecole.model.Professeur" %>
<% Professeur prof = (Professeur) request.getAttribute("prof"); %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Professeurs - Supéria Campus</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Manrope:wght@400;600;700;800&display=swap" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/isga.css" rel="stylesheet">
</head>
<body>
<jsp:include page="/WEB-INF/views/navbar.jsp">
    <jsp:param name="actif" value="professeurs"/>
</jsp:include>
<main class="page">
    <h1>Professeurs</h1>
    <% if (request.getAttribute("erreur") != null) { %>
        <div class="avis mt-4" role="alert"><%= request.getAttribute("erreur") %></div>
    <% } %>
    <div class="duo">
        <form method="post" action="professeurs" class="panneau">
            <h2 class="mb-3"><%= prof == null ? "Ajouter" : "Modifier" %></h2>
            <input type="hidden" name="action" value="<%= prof == null ? "ajouter" : "modifier" %>">
            <input type="hidden" name="id" value="<%= prof == null ? "" : prof.getId() %>">
            <label class="form-label" for="nom">Nom</label>
            <input id="nom" name="nom" class="form-control mb-3" required value="<%= prof == null ? "" : prof.getNom() %>">
            <label class="form-label" for="prenom">Prénom</label>
            <input id="prenom" name="prenom" class="form-control mb-3" required value="<%= prof == null ? "" : prof.getPrenom() %>">
            <label class="form-label" for="email">Email</label>
            <input type="email" id="email" name="email" class="form-control mb-3" required value="<%= prof == null ? "" : prof.getEmail() %>">
            <% if (prof == null) { %>
                <label class="form-label" for="mdp">Mot de passe</label>
                <input type="password" id="mdp" name="motDePasse" class="form-control mb-3" required>
            <% } %>
            <button class="btn btn-isga w-100"><%= prof == null ? "Ajouter" : "Enregistrer" %></button>
            <% if (prof != null) { %>
                <a href="professeurs" class="btn btn-mod w-100 mt-2">Annuler</a>
            <% } %>
        </form>
        <div class="registre table-responsive">
            <table class="table">
                <thead><tr><th>ID</th><th>Nom</th><th>Prénom</th><th>Email</th><th class="num">Actions</th></tr></thead>
                <tbody>
                <% for (Professeur p : (List<Professeur>) request.getAttribute("professeurs")) { %>
                    <tr>
                        <td class="text-secondary"><%= p.getId() %></td>
                        <td class="fw-semibold"><%= p.getNom() %></td>
                        <td><%= p.getPrenom() %></td>
                        <td><%= p.getEmail() %></td>
                        <td class="num text-nowrap">
                            <a href="professeurs?edit=<%= p.getId() %>" class="btn btn-sm btn-mod" title="Modifier" aria-label="Modifier"><i class="bi bi-pencil"></i></a>
                            <form method="post" action="professeurs" class="d-inline" onsubmit="return confirm('Supprimer ce professeur ?')">
                                <input type="hidden" name="action" value="supprimer">
                                <input type="hidden" name="id" value="<%= p.getId() %>">
                                <button class="btn btn-sm btn-suppr" title="Supprimer" aria-label="Supprimer"><i class="bi bi-trash"></i></button>
                            </form>
                        </td>
                    </tr>
                <% } %>
                </tbody>
            </table>
        </div>
    </div>
</main>
</body>
</html>