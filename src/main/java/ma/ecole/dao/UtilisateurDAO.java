package ma.ecole.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import ma.ecole.model.Utilisateur;

public class UtilisateurDAO {

    public Utilisateur connecter(String role, String email, String motDePasse) throws SQLException {
        String sql = switch (role) {
            case "ADMIN" -> "SELECT id, email AS nom FROM admin WHERE email = ? AND mot_de_passe = SHA2(?, 256)";
            case "PROFESSEUR" -> "SELECT id, CONCAT(prenom, ' ', nom) AS nom FROM professeur WHERE email = ? AND mot_de_passe = SHA2(?, 256)";
            case "ETUDIANT" -> "SELECT id, CONCAT(prenom, ' ', nom) AS nom FROM etudiant WHERE email = ? AND mot_de_passe = SHA2(?, 256)";
            default -> null;
        };
        if (sql == null) {
            return null;
        }
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, email);
            ps.setString(2, motDePasse);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? new Utilisateur(rs.getInt("id"), rs.getString("nom"), role) : null;
            }
        }
    }
}