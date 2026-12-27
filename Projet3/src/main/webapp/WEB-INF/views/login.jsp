<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Connexion</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-5" style="max-width: 400px">
    <h1 class="mb-3">Connexion</h1>
    <% if (request.getAttribute("erreur") != null) { %>
        <div class="alert alert-danger"><%= request.getAttribute("erreur") %></div>
    <% } %>
    <form method="post" action="login">
        <select name="role" class="form-select mb-3">
            <option value="ADMIN">Administrateur</option>
            <option value="PROFESSEUR">Professeur</option>
            <option value="ETUDIANT">Étudiant</option>
        </select>
        <input type="email" name="email" class="form-control mb-3" placeholder="Email" required>
        <input type="password" name="motDePasse" class="form-control mb-3" placeholder="Mot de passe" required>
        <button class="btn btn-primary w-100">Se connecter</button>
    </form>
</div>
</body>
</html>