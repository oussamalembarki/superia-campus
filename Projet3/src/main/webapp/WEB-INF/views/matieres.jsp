<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, ma.ecole.model.MatiereInfo, ma.ecole.model.Professeur" %>
<% MatiereInfo mat = (MatiereInfo) request.getAttribute("matiere"); %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Matières</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-4">
    <a href="../accueil.jsp">Retour à l'accueil</a>
    <h1 class="my-3">Matières</h1>
    <% if (request.getAttribute("erreur") != null) { %>
        <div class="alert alert-danger"><%= request.getAttribute("erreur") %></div>
    <% } %>

    <form method="post" action="matieres" class="row g-2 mb-4">
        <input type="hidden" name="action" value="<%= mat == null ? "ajouter" : "modifier" %>">
        <input type="hidden" name="id" value="<%= mat == null ? "" : mat.getId() %>">
        <div class="col"><input name="nom" class="form-control" placeholder="Nom" required
             value="<%= mat == null ? "" : mat.getNom() %>"></div>
        <div class="col"><input type="number" min="1" name="coefficient" class="form-control"
             placeholder="Coefficient" required value="<%= mat == null ? "" : mat.getCoefficient() %>"></div>
        <div class="col"><input type="number" min="0" name="volume" class="form-control"
             placeholder="Heures/mois" required value="<%= mat == null ? "" : mat.getVolumeHoraire() %>"></div>
        <div class="col"><input type="number" min="0" step="0.01" name="taux" class="form-control"
             placeholder="DH/heure" required value="<%= mat == null ? "" : mat.getTauxHoraire() %>"></div>
        <div class="col">
            <select name="professeurId" class="form-select">
                <option value="">Aucun professeur</option>
                <% for (Professeur p : (List<Professeur>) request.getAttribute("professeurs")) { %>
                    <option value="<%= p.getId() %>"
                        <%= mat != null && mat.getProfesseurId() != null && mat.getProfesseurId() == p.getId() ? "selected" : "" %>>
                        <%= p.getPrenom() %> <%= p.getNom() %></option>
                <% } %>
            </select>
        </div>
        <div class="col-auto"><button class="btn btn-success"><%= mat == null ? "Ajouter" : "Enregistrer" %></button></div>
    </form>

    <table class="table table-striped table-bordered bg-white">
        <tr class="table-dark"><th>Nom</th><th>Coef.</th><th>Heures</th><th>DH/h</th><th>Professeur</th><th>Actions</th></tr>
        <% for (MatiereInfo m : (List<MatiereInfo>) request.getAttribute("matieres")) { %>
        <tr>
            <td><%= m.getNom() %></td>
            <td><%= m.getCoefficient() %></td>
            <td><%= m.getVolumeHoraire() %></td>
            <td><%= m.getTauxHoraire() %></td>
            <td><%= m.getProfesseurNom() == null ? "-" : m.getProfesseurNom() %></td>
            <td>
                <a href="matieres?edit=<%= m.getId() %>" class="btn btn-sm btn-warning">Modifier</a>
                <form method="post" action="matieres" class="d-inline"
                      onsubmit="return confirm('Supprimer cette matière et ses notes ?')">
                    <input type="hidden" name="action" value="supprimer">
                    <input type="hidden" name="id" value="<%= m.getId() %>">
                    <button class="btn btn-sm btn-danger">Supprimer</button>
                </form>
            </td>
        </tr>
        <% } %>
    </table>
</div>
</body>
</html>