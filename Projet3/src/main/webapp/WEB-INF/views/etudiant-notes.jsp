<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, ma.ecole.model.NoteMatiere, ma.ecole.model.Professeur" %>
<% Double moyenne = (Double) request.getAttribute("moyenne"); %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Mes notes</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-4">
    <a href="../accueil.jsp">Retour à l'accueil</a>
    <h1 class="my-3">Mes matières et mes notes</h1>
    <table class="table table-bordered bg-white">
        <tr class="table-dark"><th>Matière</th><th>Coefficient</th><th>Professeur</th><th>Note</th></tr>
        <% for (NoteMatiere n : (List<NoteMatiere>) request.getAttribute("notes")) { %>
        <tr>
            <td><%= n.getMatiere() %></td>
            <td><%= n.getCoefficient() %></td>
            <td><%= n.getProfesseur() == null ? "-" : n.getProfesseur() %></td>
            <td><%= n.getNote() == null ? "-" : n.getNote() %></td>
        </tr>
        <% } %>
    </table>
    <p><strong>Moyenne : <%= moyenne == null ? "-" : String.format("%.2f", moyenne) %></strong></p>

    <h2>Contacter un professeur</h2>
    <% if (request.getParameter("ok") != null) { %>
        <div class="alert alert-success">Message envoyé</div>
    <% } %>
    <form method="post" action="notes">
        <select name="professeurId" class="form-select mb-2">
            <% for (Professeur p : (List<Professeur>) request.getAttribute("professeurs")) { %>
                <option value="<%= p.getId() %>"><%= p.getPrenom() %> <%= p.getNom() %></option>
            <% } %>
        </select>
        <input name="sujet" class="form-control mb-2" placeholder="Sujet" maxlength="150" required>
        <textarea name="contenu" class="form-control mb-2" rows="4" placeholder="Message" required></textarea>
        <button class="btn btn-primary">Envoyer</button>
    </form>
</div>
</body>
</html>