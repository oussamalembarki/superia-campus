<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, java.util.Map, ma.ecole.model.Etudiant" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Étudiants - ISGA</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Manrope:wght@400;600;700;800&display=swap" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/isga.css" rel="stylesheet">
</head>
<body>
<jsp:include page="/WEB-INF/views/navbar.jsp">
    <jsp:param name="actif" value="etudiants"/>
</jsp:include>
<main class="page">
    <h1>Liste des étudiants</h1>
    <div class="registre table-responsive">
        <table class="table">
            <thead>
                <tr><th>ID</th><th>Nom</th><th>Prénom</th><th>Email</th><th class="num">Moyenne</th></tr>
            </thead>
            <tbody>
            <%
                List<Etudiant> etudiants = (List<Etudiant>) request.getAttribute("etudiants");
                Map<Integer, Double> moyennes = (Map<Integer, Double>) request.getAttribute("moyennes");
                for (Etudiant e : etudiants) {
                    Double m = moyennes.get(e.getId());
            %>
                <tr>
                    <td class="text-secondary"><%= e.getId() %></td>
                    <td class="fw-semibold"><%= e.getNom() %></td>
                    <td><%= e.getPrenom() %></td>
                    <td><%= e.getEmail() %></td>
                    <td class="num fw-semibold"><%= m == null ? "-" : String.format("%.2f", m) %></td>
                </tr>
            <% } %>
            </tbody>
        </table>
    </div>
</main>
</body>
</html>