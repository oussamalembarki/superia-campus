package ma.ecole.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public class MessageDAO {

    // Messages reçus par un professeur, du plus récent au plus ancien
    public List<Map<String, String>> findByProfesseur(int professeurId) throws SQLException {
        List<Map<String, String>> messages = new ArrayList<>();
        String sql = "SELECT CONCAT(e.prenom, ' ', e.nom) AS etudiant, e.email, m.sujet, m.contenu, "
                   + "DATE_FORMAT(m.date_envoi, '%d/%m/%Y %H:%i') AS date_envoi "
                   + "FROM message m JOIN etudiant e ON e.id = m.etudiant_id "
                   + "WHERE m.professeur_id = ? ORDER BY m.date_envoi DESC";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, professeurId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Map<String, String> message = new LinkedHashMap<>();
                    message.put("etudiant", rs.getString("etudiant"));
                    message.put("email", rs.getString("email"));
                    message.put("sujet", rs.getString("sujet"));
                    message.put("contenu", rs.getString("contenu"));
                    message.put("date", rs.getString("date_envoi"));
                    messages.add(message);
                }
            }
        }
        return messages;
    }
}