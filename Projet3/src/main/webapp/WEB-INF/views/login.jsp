<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Connexion - ISGA</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Manrope:wght@400;600;700;800&display=swap" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/isga.css" rel="stylesheet">
</head>
<body>
<div class="cx">
    <div class="cx-g"><h1>Institut supérieur d’ingénierie et des affaires</h1></div>
    <main class="cx-d">
        <div style="max-width:380px;width:100%">
            <img src="${pageContext.request.contextPath}/images/logo-isga.png" alt="ISGA" class="logo-cx mb-4">
            <h2 class="mb-4">Connexion</h2>
            <% if (request.getAttribute("erreur") != null) { %>
                <div class="erreur mb-4" role="alert"><%= request.getAttribute("erreur") %></div>
            <% } %>
            <form method="post" action="login">
                <fieldset class="mb-3">
                    <legend class="form-label">Rôle</legend>
                    <div class="btn-group w-100 roles">
                        <input type="radio" class="btn-check" name="role" id="r1" value="ADMIN"
                               ${empty param.role || param.role == 'ADMIN' ? 'checked' : ''}>
                        <label class="btn" for="r1">Administrateur</label>
                        <input type="radio" class="btn-check" name="role" id="r2" value="PROFESSEUR"
                               ${param.role == 'PROFESSEUR' ? 'checked' : ''}>
                        <label class="btn" for="r2">Professeur</label>
                        <input type="radio" class="btn-check" name="role" id="r3" value="ETUDIANT"
                               ${param.role == 'ETUDIANT' ? 'checked' : ''}>
                        <label class="btn" for="r3">Étudiant</label>
                    </div>
                </fieldset>
                <label class="form-label" for="email">Email</label>
                <input class="form-control mb-3" type="email" id="email" name="email" required>
                <label class="form-label" for="mdp">Mot de passe</label>
                <input class="form-control mb-4" type="password" id="mdp" name="motDePasse" required>
                <button class="btn btn-isga w-100">Se connecter</button>
            </form>
        </div>
    </main>
</div>
</body>
</html>