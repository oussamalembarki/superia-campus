<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, ma.ecole.model.NoteMatiere, ma.ecole.model.Professeur, ma.ecole.model.Utilisateur" %>
<%
    Double moyenne = (Double) request.getAttribute("moyenne");
    Utilisateur user = (Utilisateur) session.getAttribute("user");
    String date = java.time.LocalDate.now().format(java.time.format.DateTimeFormatter.ofPattern("dd/MM/yyyy"));
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Mes notes - Supéria Campus</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Manrope:wght@400;600;700;800&display=swap" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/isga.css" rel="stylesheet">
    <style>
        .releve { display:none; }
        @media print {
            .barre, .recherche, .no-print, .page > h1 { display:none !important; }
            .releve { display:block; }
            body { background:#fff; }
            .page { padding:0; }
        }
    </style>
</head>
<body>
<jsp:include page="/WEB-INF/views/navbar.jsp">
    <jsp:param name="actif" value="notes"/>
</jsp:include>
<main class="page">
    <h1>Mes notes</h1>
    <div class="text-end no-print">
        <button type="button" class="btn btn-isga" onclick="window.print()">
            <i class="bi bi-printer me-2"></i>Relevé de notes
        </button>
    </div>

    <div class="releve">
        <img src="${pageContext.request.contextPath}/images/logo-superia.png" alt="Supéria" style="height:120px">
        <h2 class="mt-4">Relevé de notes</h2>
        <p class="mb-0">Étudiant : <strong><%= user.getNom() %></strong></p>
        <p>Date : <%= date %></p>
    </div>

    <div class="registre table-responsive">
        <table class="table">
            <thead><tr><th>Matière</th><th class="num">Coef.</th><th>Professeur</th><th class="num">Note</th></tr></thead>
            <tbody>
            <% for (NoteMatiere n : (List<NoteMatiere>) request.getAttribute("notes")) { %>
                <tr>
                    <td class="fw-semibold"><%= n.getMatiere() %></td>
                    <td class="num"><%= n.getCoefficient() %></td>
                    <td><%= n.getProfesseur() == null ? "-" : n.getProfesseur() %></td>
                    <td class="num fw-semibold"><%= n.getNote() == null ? "-" : n.getNote() %></td>
                </tr>
            <% } %>
            </tbody>
        </table>
    </div>
    <p class="fs-4 fw-bold text-end mt-3">Moyenne : <%= moyenne == null ? "-" : String.format("%.2f", moyenne) %></p>
    <p class="releve small text-secondary mt-4">Document de démonstration, non officiel.</p>

    <div class="recherche">
        <h2 class="mb-3">Contacter un professeur</h2>
        <% if (request.getParameter("ok") != null) { %>
            <div class="alert alert-success" role="status">Message envoyé</div>
        <% } %>
        <form method="post" action="notes" class="panneau">
            <label class="form-label" for="professeurId">Professeur</label>
            <select id="professeurId" name="professeurId" class="form-select mb-3">
                <% for (Professeur p : (List<Professeur>) request.getAttribute("professeurs")) { %>
                    <option value="<%= p.getId() %>"><%= p.getPrenom() %> <%= p.getNom() %></option>
                <% } %>
            </select>
            <label class="form-label" for="sujet">Sujet</label>
            <input id="sujet" name="sujet" class="form-control mb-3" maxlength="150" required>
            <label class="form-label" for="contenu">Message</label>
            <textarea id="contenu" name="contenu" class="form-control mb-3" rows="4" required></textarea>
            <button class="btn btn-isga"><i class="bi bi-send me-2"></i>Envoyer</button>
        </form>
    </div>
</main>
</body>
</html>