package ma.ecole.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import ma.ecole.model.MatiereInfo;

public class MatiereDAO {

    public List<MatiereInfo> findAll() throws SQLException {
        List<MatiereInfo> liste = new ArrayList<>();
        String sql = "SELECT m.*, CONCAT(p.prenom, ' ', p.nom) AS prof FROM matiere m "
                   + "LEFT JOIN professeur p ON p.id = m.professeur_id ORDER BY m.id";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                liste.add(new MatiereInfo(rs.getInt("id"), rs.getString("nom"),
                        rs.getInt("coefficient"), rs.getInt("volume_horaire"),
                        rs.getDouble("taux_horaire"),
                        (Integer) rs.getObject("professeur_id"), rs.getString("prof")));
            }
        }
        return liste;
    }

    public void ajouter(String nom, int coef, int volume, double taux, Integer profId) throws SQLException {
        executer("INSERT INTO matiere (nom, coefficient, volume_horaire, taux_horaire, professeur_id) "
                + "VALUES (?, ?, ?, ?, ?)", nom, coef, volume, taux, profId);
    }

    public void modifier(int id, String nom, int coef, int volume, double taux, Integer profId)
            throws SQLException {
        executer("UPDATE matiere SET nom = ?, coefficient = ?, volume_horaire = ?, taux_horaire = ?, "
                + "professeur_id = ? WHERE id = ?", nom, coef, volume, taux, profId, id);
    }

    public void supprimer(int id) throws SQLException {
        executer("DELETE FROM matiere WHERE id = ?", id);
    }

    private void executer(String sql, Object... valeurs) throws SQLException {
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            for (int i = 0; i < valeurs.length; i++) {
                ps.setObject(i + 1, valeurs[i]);
            }
            ps.executeUpdate();
        }
    }
}