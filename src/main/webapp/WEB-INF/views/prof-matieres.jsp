<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, ma.ecole.model.MatiereInfo, ma.ecole.model.Utilisateur" %>
<%
    Utilisateur user = (Utilisateur) session.getAttribute("user");
    List<MatiereInfo> matieres = (List<MatiereInfo>) request.getAttribute("matieres");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Mes matières - Supéria Campus</title>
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
    <h1>Mes matières</h1>

    <div class="row g-3 mt-2">
        <div class="col-md-6">
            <div class="fiche">
                <dl class="mb-0"><dt>Rémunération brute par mois</dt>
                <dd class="fs-3 fw-bold mb-0"><%= String.format("%.2f", (Double) request.getAttribute("brut")) %> DH</dd></dl>
            </div>
        </div>
        <div class="col-md-6">
            <div class="fiche">
                <dl class="mb-0"><dt>Rémunération nette (retenue de 20 %)</dt>
                <dd class="fs-3 fw-bold mb-0"><%= String.format("%.2f", (Double) request.getAttribute("net")) %> DH</dd></dl>
            </div>
        </div>
    </div>

    <div class="registre table-responsive">
        <table class="table">
            <thead><tr><th>Matière</th><th class="num">Coef.</th><th class="num">Actions</th></tr></thead>
            <tbody>
            <% for (MatiereInfo m : matieres) {
                   if (m.getProfesseurId() != null && m.getProfesseurId() == user.getId()) { %>
                <tr>
                    <td class="fw-semibold"><%= m.getNom() %></td>
                    <td class="num"><%= m.getCoefficient() %></td>
                    <td class="num">
                        <a href="notes?matiere=<%= m.getId() %>" class="btn btn-sm btn-isga">Saisir les notes</a>
                    </td>
                </tr>
            <%     }
               } %>
            </tbody>
        </table>
    </div>

    <h2 class="mt-5">Toutes les matières</h2>
    <div class="registre table-responsive mt-3">
        <table class="table">
            <thead><tr><th>Matière</th><th class="num">Coef.</th><th>Professeur</th></tr></thead>
            <tbody>
            <% for (MatiereInfo m : matieres) { %>
                <tr>
                    <td class="fw-semibold"><%= m.getNom() %></td>
                    <td class="num"><%= m.getCoefficient() %></td>
                    <td><%= m.getProfesseurNom() == null ? "-" : m.getProfesseurNom() %></td>
                </tr>
            <% } %>
            </tbody>
        </table>
    </div>
</main>
</body>
</html>