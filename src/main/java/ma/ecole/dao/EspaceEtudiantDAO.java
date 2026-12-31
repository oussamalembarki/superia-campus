package ma.ecole.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import ma.ecole.model.NoteMatiere;

public class EspaceEtudiantDAO {

    public List<NoteMatiere> findNotes(int etudiantId) throws SQLException {
        List<NoteMatiere> liste = new ArrayList<>();
        String sql = "SELECT m.nom, m.coefficient, CONCAT(p.prenom, ' ', p.nom) AS prof, i.note "
                   + "FROM inscription i JOIN matiere m ON m.id = i.matiere_id "
                   + "LEFT JOIN professeur p ON p.id = m.professeur_id "
                   + "WHERE i.etudiant_id = ? ORDER BY m.id";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, etudiantId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    double valeur = rs.getDouble("note");
                    Double note = rs.wasNull() ? null : valeur;
                    liste.add(new NoteMatiere(rs.getString("nom"), rs.getInt("coefficient"),
                            rs.getString("prof"), note));
                }
            }
        }
        return liste;
    }

    public void envoyerMessage(int etudiantId, int professeurId, String sujet, String contenu)
            throws SQLException {
        String sql = "INSERT INTO message (etudiant_id, professeur_id, sujet, contenu) VALUES (?, ?, ?, ?)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, etudiantId);
            ps.setInt(2, professeurId);
            ps.setString(3, sujet);
            ps.setString(4, contenu);
            ps.executeUpdate();
        }
    }
}