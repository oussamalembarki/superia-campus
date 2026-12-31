<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, ma.ecole.model.MatiereInfo, ma.ecole.model.Professeur" %>
<% MatiereInfo mat = (MatiereInfo) request.getAttribute("matiere"); %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Matières - Supéria Campus</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Manrope:wght@400;600;700;800&display=swap" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/isga.css" rel="stylesheet">
</head>
<body>
<jsp:include page="/WEB-INF/views/navbar.jsp">
    <jsp:param name="actif" value="matieres"/>
</jsp:include>
<main class="page">
    <h1>Matières</h1>
    <% if (request.getAttribute("erreur") != null) { %>
        <div class="avis mt-4" role="alert"><%= request.getAttribute("erreur") %></div>
    <% } %>
    <div class="duo">
        <form method="post" action="matieres" class="panneau">
            <h2 class="mb-3"><%= mat == null ? "Ajouter" : "Modifier" %></h2>
            <input type="hidden" name="action" value="<%= mat == null ? "ajouter" : "modifier" %>">
            <input type="hidden" name="id" value="<%= mat == null ? "" : mat.getId() %>">
            <label class="form-label" for="nom">Nom</label>
            <input id="nom" name="nom" class="form-control mb-3" required value="<%= mat == null ? "" : mat.getNom() %>">
            <label class="form-label" for="coef">Coefficient</label>
            <input type="number" min="1" id="coef" name="coefficient" class="form-control mb-3" required value="<%= mat == null ? "" : mat.getCoefficient() %>">
            <label class="form-label" for="volume">Heures par mois</label>
            <input type="number" min="0" id="volume" name="volume" class="form-control mb-3" required value="<%= mat == null ? "" : mat.getVolumeHoraire() %>">
            <label class="form-label" for="taux">DH par heure</label>
            <input type="number" min="0" step="0.01" id="taux" name="taux" class="form-control mb-3" required value="<%= mat == null ? "" : mat.getTauxHoraire() %>">
            <label class="form-label" for="professeurId">Professeur</label>
            <select id="professeurId" name="professeurId" class="form-select mb-3">
                <option value="">Aucun professeur</option>
                <% for (Professeur p : (List<Professeur>) request.getAttribute("professeurs")) { %>
                    <option value="<%= p.getId() %>"
                        <%= mat != null && mat.getProfesseurId() != null && mat.getProfesseurId() == p.getId() ? "selected" : "" %>>
                        <%= p.getPrenom() %> <%= p.getNom() %></option>
                <% } %>
            </select>
            <button class="btn btn-isga w-100"><%= mat == null ? "Ajouter" : "Enregistrer" %></button>
            <% if (mat != null) { %>
                <a href="matieres" class="btn btn-mod w-100 mt-2">Annuler</a>
            <% } %>
        </form>
        <div class="registre table-responsive">
            <table class="table">
                <thead><tr><th>Nom</th><th class="num">Coef.</th><th class="num">Heures</th><th class="num">DH/h</th><th>Professeur</th><th class="num">Actions</th></tr></thead>
                <tbody>
                <% for (MatiereInfo m : (List<MatiereInfo>) request.getAttribute("matieres")) { %>
                    <tr>
                        <td class="fw-semibold"><%= m.getNom() %></td>
                        <td class="num"><%= m.getCoefficient() %></td>
                        <td class="num"><%= m.getVolumeHoraire() %></td>
                        <td class="num"><%= m.getTauxHoraire() %></td>
                        <td><%= m.getProfesseurNom() == null ? "-" : m.getProfesseurNom() %></td>
                        <td class="num text-nowrap">
                            <a href="matieres?edit=<%= m.getId() %>" class="btn btn-sm btn-mod" title="Modifier" aria-label="Modifier"><i class="bi bi-pencil"></i></a>
                            <form method="post" action="matieres" class="d-inline" onsubmit="return confirm('Supprimer cette matière et ses notes ?')">
                                <input type="hidden" name="action" value="supprimer">
                                <input type="hidden" name="id" value="<%= m.getId() %>">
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