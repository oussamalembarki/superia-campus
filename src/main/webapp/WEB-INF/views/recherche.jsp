<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="ma.ecole.model.Etudiant" %>
<%
    Etudiant e = (Etudiant) request.getAttribute("etudiant");
    Double moyenne = (Double) request.getAttribute("moyenne");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Recherche - Supéria Campus</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Manrope:wght@400;600;700;800&display=swap" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/isga.css" rel="stylesheet">
</head>
<body>
<jsp:include page="/WEB-INF/views/navbar.jsp">
    <jsp:param name="actif" value="recherche"/>
</jsp:include>
<main class="page">
    <h1>Rechercher un étudiant</h1>
    <div class="recherche">
        <form method="get" action="recherche" class="mb-4">
            <label class="form-label" for="id">ID de l’étudiant</label>
            <div class="d-flex gap-2">
                <input type="number" min="1" id="id" name="id" class="form-control" placeholder="Ex. 1" required>
                <button class="btn btn-isga"><i class="bi bi-search me-2"></i>Rechercher</button>
            </div>
        </form>

        <% if (request.getAttribute("erreur") != null) { %>
            <div class="avis" role="alert"><%= request.getAttribute("erreur") %></div>
        <% } %>

        <% if (e != null) { %>
            <div class="fiche">
                <h2 class="mb-3"><%= e.getPrenom() %> <%= e.getNom() %></h2>
                <dl class="mb-0">
                    <dt>ID</dt><dd><%= e.getId() %></dd>
                    <dt>Email</dt><dd><%= e.getEmail() %></dd>
                    <dt>Moyenne</dt>
                    <dd class="fs-3 fw-bold mb-0"><%= moyenne == null ? "-" : String.format("%.2f", moyenne) %></dd>
                </dl>
            </div>
        <% } %>
    </div>
</main>
</body>
</html>