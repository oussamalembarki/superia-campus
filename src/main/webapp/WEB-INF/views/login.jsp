<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Connexion - Supéria Campus</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Manrope:wght@400;600;700;800&display=swap" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/isga.css" rel="stylesheet">
    <style>
        .lg { display:grid; grid-template-columns:minmax(380px,42%) 1fr; min-height:100vh; }
        .lg-form { display:flex; align-items:center; justify-content:center; padding:40px 24px; background:#fff; }
        .lg-boite { width:100%; max-width:400px; animation:monter .6s ease both; }
        .lg .lg-boite .logo-cx { display:block; margin:0 auto 24px; filter:brightness(1.03); }

        .lg-alerte { background:#FEF2F2; border:1px solid #FECACA; color:#991B1B; border-radius:10px; padding:12px 16px; margin-bottom:20px; }

        .lg .roles { display:flex; gap:4px; padding:4px; background:#F3F4F6; border:0; border-radius:12px; }
        .lg .roles .btn { flex:1; border:0; border-radius:9px; background:transparent; color:#5D5D5C; box-shadow:none; transition:all .2s; }
        .lg .roles .btn-check:checked + .btn { background:#fff; color:#D91F36; font-weight:700; box-shadow:0 1px 3px rgba(0,0,0,.1); }
        .lg .roles .btn-check:focus-visible + .btn { outline:2px solid #D91F36; }

        .lg .form-control { background:#fff; border:1px solid #D1D5DB; }
        .lg .form-control:focus { border-color:#D91F36; box-shadow:0 0 0 4px rgba(217,31,54,.15); }
        .lg-champ { position:relative; }
        .lg .lg-champ .form-control { padding-right:52px; }
        .lg-oeil { position:absolute; right:6px; top:50%; transform:translateY(-50%); border:0; background:none; padding:8px; color:#5D5D5C; line-height:0; }
        .lg-oeil .ferme, .lg-oeil.actif .ouvert { display:none; }
        .lg-oeil.actif .ferme { display:inline; }

        .lg .lg-btn { transition:background-color .2s, border-color .2s; }
        .lg .lg-btn:hover { background:#B5172B; border-color:#B5172B; }
        .lg-btn span { display:inline-block; margin-left:8px; transition:transform .2s; }
        .lg-btn:hover span { transform:translateX(6px); }

        .lg-visuel { position:relative; overflow:hidden; display:flex; align-items:center; padding:8%; color:#fff;
                     background:radial-gradient(circle at 25% 35%, #3a3a39, #232322 55%, #161615); }
        .lg-bande { position:absolute; top:-10%; height:120%; transform:skewX(-20deg); animation:glisser .9s ease both; }
        .b1 { right:14%; width:110px; background:#D91F36; }
        .b2 { right:6%; width:40px; background:#B5172B; animation-delay:.15s; }
        .b3 { right:2%; width:8px; background:#fff; animation-delay:.3s; }
        .lg-texte { position:relative; max-width:560px; animation:monter .8s .2s ease both; }
        .lg-titre { color:#fff; font-size:clamp(2.2rem,4vw,4.2rem); font-weight:800; line-height:1.1; margin:0; }
        .lg-titre::before { content:none; }
        .lg-titre span { color:#FF4D63; }
        .lg-texte p { margin:24px 0 0; font-size:1.15rem; color:#d6d6d5; }
        .lg-annee { position:absolute; left:8%; bottom:24px; font-size:.95rem; color:#a3a3a2; }

        @keyframes monter { from { opacity:0; transform:translateY(20px); } }
        @keyframes glisser { from { opacity:0; transform:translateX(120px) skewX(-20deg); } }
        @media (max-width:900px) {
            .lg { grid-template-columns:1fr; }
            .lg-visuel { display:none; }
        }
        @media (prefers-reduced-motion:reduce) {
            .lg-boite, .lg-texte, .lg-bande { animation:none; }
        }
    </style>
</head>
<body>
<div class="lg">
    <main class="lg-form">
        <div class="lg-boite">
            <img src="${pageContext.request.contextPath}/images/logo-superia.png" alt="Supéria" class="logo-cx">
            <h2 class="mb-4 text-center">Connexion</h2>
            <% if (request.getAttribute("erreur") != null) { %>
                <div class="lg-alerte" role="alert"><%= request.getAttribute("erreur") %></div>
            <% } %>
            <form method="post" action="login">
                <fieldset class="mb-3">
                    <legend class="form-label">Rôle</legend>
                    <div class="roles">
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
                <input class="form-control mb-3" type="email" id="email" name="email" placeholder="prenom.nom@ecole.ma" required>
                <label class="form-label" for="mdp">Mot de passe</label>
                <div class="lg-champ mb-4">
                    <input class="form-control" type="password" id="mdp" name="motDePasse" placeholder="••••••••" required>
                    <button type="button" class="lg-oeil" id="oeil" aria-label="Afficher le mot de passe">
                        <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round">
                            <path d="M2 12s3.5-7 10-7 10 7 10 7-3.5 7-10 7S2 12 2 12z"/>
                            <circle cx="12" cy="12" r="3"/>
                            <path class="ferme" d="M4 4l16 16"/>
                        </svg>
                    </button>
                </div>
                <button class="btn btn-isga w-100 lg-btn">Se connecter <span>→</span></button>
            </form>
        </div>
    </main>
    <section class="lg-visuel">
        <div class="lg-bande b1"></div>
        <div class="lg-bande b2"></div>
        <div class="lg-bande b3"></div>
        <div class="lg-texte">
            <h1 class="lg-titre">Institut d’<span>ingénierie</span> et de <span>management</span></h1>
            <p>Votre espace étudiants, professeurs et administration.</p>
        </div>
        <small class="lg-annee">2026/2027</small>
    </section>
</div>
<script>
    document.getElementById("oeil").addEventListener("click", function () {
        var champ = document.getElementById("mdp");
        var visible = champ.type === "password";
        champ.type = visible ? "text" : "password";
        this.classList.toggle("actif", visible);
        this.setAttribute("aria-label", visible ? "Masquer le mot de passe" : "Afficher le mot de passe");
    });
</script>
</body>
</html>