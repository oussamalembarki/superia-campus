<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, ma.ecole.model.MatiereInfo, ma.ecole.model.NoteEtudiant" %>
<% MatiereInfo matiere = (MatiereInfo) request.getAttribute("matiere"); %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Saisie des notes - Supéria Campus</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Manrope:wght@400;600;700;800&display=swap" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/isga.css" rel="stylesheet">
</head>
<body>
<jsp:include page="/WEB-INF/views/navbar.jsp">
    <jsp:param name="actif" value="mes-matieres"/>
</jsp:include>
<main class="page">
    <h1>Saisie des notes</h1>
    <p class="mt-2 mb-0">Matière : <strong><%= matiere.getNom() %></strong></p>
    <% if (request.getParameter("ok") != null) { %>
        <div class="alert alert-success mt-3 mb-0" role="status">Notes enregistrées</div>
    <% } %>
    <form method="post" action="notes">
        <input type="hidden" name="matiere" value="<%= matiere.getId() %>">
        <div class="registre table-responsive">
            <table class="table">
                <thead><tr><th>Étudiant</th><th class="num">Note sur 20</th></tr></thead>
                <tbody>
                <% for (NoteEtudiant n : (List<NoteEtudiant>) request.getAttribute("notes")) { %>
                    <tr>
                        <td class="fw-semibold"><%= n.getPrenom() %> <%= n.getNom() %></td>
                        <td class="num">
                            <input type="number" min="0" max="20" step="0.01" class="form-control d-inline-block w-auto"
                                   name="note_<%= n.getEtudiantId() %>" value="<%= n.getNote() == null ? "" : n.getNote() %>"
                                   aria-label="Note de <%= n.getPrenom() %> <%= n.getNom() %>">
                        </td>
                    </tr>
                <% } %>
                </tbody>
            </table>
        </div>
        <div class="d-flex justify-content-between mt-3">
            <a href="matieres" class="btn btn-mod">Retour</a>
            <button class="btn btn-isga">Enregistrer</button>
        </div>
    </form>
</main>
</body>
</html>