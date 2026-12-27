package ma.ecole.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import ma.ecole.model.NoteEtudiant;

public class SaisieNoteDAO {

    public List<NoteEtudiant> findByMatiere(int matiereId) throws SQLException {
        List<NoteEtudiant> liste = new ArrayList<>();
        String sql = "SELECT e.id, e.nom, e.prenom, i.note FROM etudiant e "
                   + "LEFT JOIN inscription i ON i.etudiant_id = e.id AND i.matiere_id = ? "
                   + "ORDER BY e.id";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, matiereId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    double valeur = rs.getDouble("note");
                    Double note = rs.wasNull() ? null : valeur;
                    liste.add(new NoteEtudiant(rs.getInt("id"), rs.getString("nom"),
                            rs.getString("prenom"), note));
                }
            }
        }
        return liste;
    }

    // Ajoute la note, ou la modifie si elle existe déjà
    public void enregistrer(int etudiantId, int matiereId, double note) throws SQLException {
        String sql = "INSERT INTO inscription (etudiant_id, matiere_id, note) VALUES (?, ?, ?) AS nouveau "
                   + "ON DUPLICATE KEY UPDATE note = nouveau.note";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, etudiantId);
            ps.setInt(2, matiereId);
            ps.setDouble(3, note);
            ps.executeUpdate();
        }
    }
}