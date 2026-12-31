<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, java.util.Map" %>
<%!
    // Affiche le texte tapé par l'étudiant sans l'exécuter comme du HTML
    String texte(Object valeur) {
        return String.valueOf(valeur).replace("&", "&amp;").replace("<", "&lt;")
                .replace(">", "&gt;").replace("\"", "&quot;");
    }
%>
<%
    List<Map<String, String>> messages = (List<Map<String, String>>) request.getAttribute("messages");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Mes messages - Supéria Campus</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Manrope:wght@400;600;700;800&display=swap" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/isga.css" rel="stylesheet">
</head>
<body>
<jsp:include page="/WEB-INF/views/navbar.jsp">
    <jsp:param name="actif" value="messages"/>
</jsp:include>
<main class="page">
    <h1>Mes messages</h1>
    <% if (messages.isEmpty()) { %>
        <p class="mt-4">Aucun message pour le moment.</p>
    <% } %>
    <% for (Map<String, String> m : messages) { %>
        <article class="card border-0 shadow-sm mt-3">
            <div class="card-body p-4">
                <div class="d-flex justify-content-between flex-wrap gap-2">
                    <strong><i class="bi bi-person-circle me-2"></i><%= texte(m.get("etudiant")) %></strong>
                    <small class="text-secondary"><%= texte(m.get("date")) %></small>
                </div>
                <small class="text-secondary"><%= texte(m.get("email")) %></small>
                <h2 class="h5 mt-3"><%= texte(m.get("sujet")) %></h2>
                <p class="mb-0" style="white-space:pre-wrap"><%= texte(m.get("contenu")) %></p>
            </div>
        </article>
    <% } %>
</main>
</body>
</html>