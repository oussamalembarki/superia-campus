
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, java.util.Map, java.util.Locale, ma.ecole.model.Etudiant, ma.ecole.model.Utilisateur" %>

<%!
    private String propre(String s) {
        if (s == null) return "";

        return s.replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;")
                .replace("'", "&#39;");
    }
%>

<%
    Utilisateur utilisateur = (Utilisateur) session.getAttribute("user");

    boolean admin = utilisateur != null
            && "ADMIN".equals(utilisateur.getRole());

    Etudiant edit = (Etudiant) request.getAttribute("etudiant");

    Map<?, ?> moyennes = (Map<?, ?>) request.getAttribute("moyennes");

    List<Etudiant> etudiants =
            (List<Etudiant>) request.getAttribute("etudiants");

    String ok = request.getParameter("ok");
%>

<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Étudiants - Supéria Campus</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
          rel="stylesheet">

    <link href="https://fonts.googleapis.com/css2?family=Manrope:wght@400;600;700;800&display=swap"
          rel="stylesheet">

    <link href="${pageContext.request.contextPath}/css/isga.css"
          rel="stylesheet">
</head>

<body>

<jsp:include page="/WEB-INF/views/navbar.jsp">
    <jsp:param name="actif" value="etudiants"/>
</jsp:include>

<main class="page">

    <h1>Liste des étudiants</h1>

    <!-- Messages de retour -->

    <% if (request.getAttribute("erreur") != null) { %>

        <div class="avis mt-4" role="alert">
            <%= propre(String.valueOf(request.getAttribute("erreur"))) %>
        </div>

    <% } else if (admin && ok != null) { %>

        <div class="alert alert-success mt-4" role="status">

            <% if ("ajouter".equals(ok)) { %>
                Étudiant ajouté avec succès.
            <% } else if ("modifier".equals(ok)) { %>
                Étudiant modifié avec succès.
            <% } else if ("supprimer".equals(ok)) { %>
                Étudiant supprimé avec succès.
            <% } %>

        </div>

    <% } %>


    <div class="<%= admin ? "duo" : "" %>">

        <!-- Formulaire administrateur -->

        <% if (admin) { %>

        <form method="post"
              action="${pageContext.request.contextPath}/admin/etudiants"
              class="panneau">

            <h2 class="mb-3">
                <%= edit == null ? "Ajouter un étudiant" : "Modifier l'étudiant" %>
            </h2>

            <input type="hidden"
                   name="action"
                   value="<%= edit == null ? "ajouter" : "modifier" %>">

            <input type="hidden"
                   name="id"
                   value="<%= edit == null ? "" : edit.getId() %>">


            <!-- Nom -->

            <label class="form-label" for="nom">Nom</label>

            <input type="text"
                   id="nom"
                   name="nom"
                   class="form-control mb-3"
                   maxlength="50"
                   required
                   value="<%= edit == null ? "" : propre(edit.getNom()) %>">


            <!-- Prénom -->

            <label class="form-label" for="prenom">Prénom</label>

            <input type="text"
                   id="prenom"
                   name="prenom"
                   class="form-control mb-3"
                   maxlength="50"
                   required
                   value="<%= edit == null ? "" : propre(edit.getPrenom()) %>">


            <!-- Email -->

            <label class="form-label" for="email">Email</label>

            <input type="email"
                   id="email"
                   name="email"
                   class="form-control mb-3"
                   maxlength="100"
                   required
                   value="<%= edit == null ? "" : propre(edit.getEmail()) %>">


            <!-- Mot de passe : uniquement lors de l'ajout -->

            <% if (edit == null) { %>

                <label class="form-label" for="mdp">Mot de passe</label>

                <input type="password"
                       id="mdp"
                       name="motDePasse"
                       class="form-control mb-3"
                       required>

            <% } %>


            <!-- Bouton principal -->

            <button type="submit" class="btn btn-isga w-100">
                <%= edit == null ? "Ajouter" : "Enregistrer les modifications" %>
            </button>


            <!-- Annuler la modification -->

            <% if (edit != null) { %>

                <a href="${pageContext.request.contextPath}/admin/etudiants"
                   class="btn btn-mod w-100 mt-2">
                    Annuler
                </a>

            <% } %>

        </form>

        <% } %>


        <!-- Tableau des étudiants -->

        <div class="registre table-responsive">

            <table class="table">

                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Nom</th>
                        <th>Prénom</th>
                        <th>Email</th>
                        <th class="num">Moyenne</th>

                        <% if (admin) { %>
                            <th class="num">Actions</th>
                        <% } %>
                    </tr>
                </thead>

                <tbody>

                <%
                    if (etudiants != null) {

                        for (Etudiant e : etudiants) {

                            Object m = moyennes == null
                                    ? null
                                    : moyennes.get(e.getId());
                %>

                    <tr>

                        <td class="text-secondary">
                            <%= e.getId() %>
                        </td>

                        <td class="fw-semibold">
                            <%= propre(e.getNom()) %>
                        </td>

                        <td>
                            <%= propre(e.getPrenom()) %>
                        </td>

                        <td>
                            <%= propre(e.getEmail()) %>
                        </td>

                        <td class="num fw-semibold">
                            <%= m instanceof Number
                                    ? String.format(Locale.US, "%.2f",
                                        ((Number) m).doubleValue())
                                    : "-" %>
                        </td>


                        <!-- Actions administrateur -->

                        <% if (admin) { %>

                        <td class="num text-nowrap">

                            <!-- Modifier -->

                            <a href="${pageContext.request.contextPath}/admin/etudiants?edit=<%= e.getId() %>"
                               class="btn btn-sm btn-mod"
                               title="Modifier"
                               aria-label="Modifier">

                                <i class="bi bi-pencil"></i>

                            </a>


                            <!-- Supprimer -->

                            <form method="post"
                                  action="${pageContext.request.contextPath}/admin/etudiants"
                                  class="d-inline"
                                  onsubmit="return confirm('Voulez-vous vraiment supprimer cet étudiant ? Cette action est irréversible.');">

                                <input type="hidden"
                                       name="action"
                                       value="supprimer">

                                <input type="hidden"
                                       name="id"
                                       value="<%= e.getId() %>">

                                <button type="submit"
                                        class="btn btn-sm btn-suppr"
                                        title="Supprimer"
                                        aria-label="Supprimer">

                                    <i class="bi bi-trash"></i>

                                </button>

                            </form>

                        </td>

                        <% } %>

                    </tr>

                <%
                        }
                    }
                %>

                </tbody>

            </table>

        </div>

    </div>

</main>

</body>
</html>
