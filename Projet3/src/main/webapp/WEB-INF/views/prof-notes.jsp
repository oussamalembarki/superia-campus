<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, ma.ecole.model.MatiereInfo, ma.ecole.model.NoteEtudiant" %>
<% MatiereInfo matiere = (MatiereInfo) request.getAttribute("matiere"); %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Notes</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-4">
    <a href="matieres">Retour à mes matières</a>
    <h1 class="my-3">Notes : <%= matiere.getNom() %></h1>
    <% if (request.getParameter("ok") != null) { %>
        <div class="alert alert-success">Notes enregistrées</div>
    <% } %>
    <form method="post" action="notes">
        <input type="hidden" name="matiere" value="<%= matiere.getId() %>">
        <table class="table table-bordered bg-white">
            <tr class="table-dark"><th>Étudiant</th><th>Note sur 20</th></tr>
            <% for (NoteEtudiant n : (List<NoteEtudiant>) request.getAttribute("notes")) { %>
            <tr>
                <td><%= n.getPrenom() %> <%= n.getNom() %></td>
                <td><input type="number" min="0" max="20" step="0.01" class="form-control"
                     name="note_<%= n.getEtudiantId() %>" value="<%= n.getNote() == null ? "" : n.getNote() %>"></td>
            </tr>
            <% } %>
        </table>
        <button class="btn btn-success">Enregistrer</button>
    </form>
</div>
</body>
</html>