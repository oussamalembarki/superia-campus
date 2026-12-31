<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="ma.ecole.dao.EtudiantDAO, ma.ecole.model.Etudiant, ma.ecole.service.EtudiantService" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Étudiants - ISGA</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Manrope:wght@400;600;700;800&display=swap" rel="stylesheet">
    <style>
        body { font-family:"Manrope",sans-serif; background:#F7F7F7; color:#232322; }
        .barre { background:#fff; border-bottom:1px solid #E6E6E5; padding:12px 0; }
        .barre img { height:44px; }
        .page { max-width:1120px; margin:auto; padding:48px 20px; }
        h1 { display:flex; align-items:center; gap:16px; font-weight:700; letter-spacing:-.03em; margin:0; }
        h1::before { content:""; width:10px; height:1.1em; background:#D91F36; transform:skewX(-20deg); }
        .registre { background:#fff; border:1px solid #E6E6E5; border-radius:12px; overflow:hidden; margin-top:32px; }
        .registre table { margin:0; }
        .registre th { color:#5D5D5C; font-size:.8rem; background:#FCFCFC; padding:12px 18px; }
        .registre td { padding:12px 18px; border-color:#E6E6E5; }
        .registre tbody tr:last-child td { border:0; }
        .registre tbody tr:hover > * { --bs-table-bg-state:#FDF5F6; }
        .num { text-align:right; }
    </style>
</head>
<body>
    <header class="barre">
        <div class="container-xl">
            <img src="<%= request.getContextPath() %>/images/logo-isga.png" alt="ISGA">
        </div>
    </header>
    <main class="page">
        <h1>Liste des étudiants</h1>
        <div class="registre table-responsive">
            <table class="table">
                <thead>
                    <tr><th>ID</th><th>Nom</th><th>Prénom</th><th>Email</th><th class="num">Moyenne</th></tr>
                </thead>
                <tbody>
                <%
                    EtudiantService service = new EtudiantService();
                    for (Etudiant e : new EtudiantDAO().findAll()) {
                        Double moyenne = service.moyenne(e.getId());
                %>
                    <tr>
                        <td class="text-secondary"><%= e.getId() %></td>
                        <td class="fw-semibold"><%= e.getNom() %></td>
                        <td><%= e.getPrenom() %></td>
                        <td><%= e.getEmail() %></td>
                        <td class="num fw-semibold"><%= moyenne == null ? "-" : String.format("%.2f", moyenne) %></td>
                    </tr>
                <%
                    }
                %>
                </tbody>
            </table>
        </div>
    </main>
</body>
</html>