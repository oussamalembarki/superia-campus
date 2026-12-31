<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="ma.ecole.model.Utilisateur" %>
<%
    Utilisateur u = (Utilisateur) session.getAttribute("user");
    String role = u.getRole();
    String ctx = request.getContextPath();
    String actif = request.getParameter("actif");
    String lienEtudiants = role.equals("ADMIN") ? "/admin/etudiants" : "/students";
%>
<nav class="barre navbar navbar-expand-lg">
  <div class="container-xl">
    <a class="navbar-brand" href="<%= ctx %>/accueil.jsp">
      <img src="<%= ctx %>/images/logo-superia-nav.png" alt="Supéria">
    </a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#menu" aria-label="Ouvrir le menu">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="menu">
      <ul class="navbar-nav me-auto ms-lg-4 gap-lg-1">
        <li><a class="nav-link" href="<%= ctx %>/accueil.jsp" <%= "accueil".equals(actif) ? "aria-current='page'" : "" %>>Accueil</a></li>
        <% if (!role.equals("ETUDIANT")) { %>
          <li><a class="nav-link" href="<%= ctx %><%= lienEtudiants %>" <%= "etudiants".equals(actif) ? "aria-current='page'" : "" %>>Étudiants</a></li>
          <li><a class="nav-link" href="<%= ctx %>/recherche" <%= "recherche".equals(actif) ? "aria-current='page'" : "" %>>Recherche</a></li>
        <% } %>
        <% if (role.equals("ADMIN")) { %>
          <li><a class="nav-link" href="<%= ctx %>/admin/professeurs" <%= "professeurs".equals(actif) ? "aria-current='page'" : "" %>>Professeurs</a></li>
          <li><a class="nav-link" href="<%= ctx %>/admin/matieres" <%= "matieres".equals(actif) ? "aria-current='page'" : "" %>>Matières</a></li>
        <% } %>
        <% if (role.equals("PROFESSEUR")) { %>
          <li><a class="nav-link" href="<%= ctx %>/prof/matieres" <%= "mes-matieres".equals(actif) ? "aria-current='page'" : "" %>>Mes matières</a></li>
          <li><a class="nav-link" href="<%= ctx %>/prof/messages" <%= "messages".equals(actif) ? "aria-current='page'" : "" %>>Mes messages</a></li>
        <% } %>
        <% if (role.equals("ETUDIANT")) { %>
          <li><a class="nav-link" href="<%= ctx %>/etudiant/notes" <%= "notes".equals(actif) ? "aria-current='page'" : "" %>>Mes notes</a></li>
        <% } %>
      </ul>
      <a class="nav-link" href="<%= ctx %>/logout"><i class="bi bi-box-arrow-right me-2"></i>Déconnexion</a>
    </div>
  </div>
</nav>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>