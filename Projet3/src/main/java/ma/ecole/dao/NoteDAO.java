package ma.ecole.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import ma.ecole.model.Note;

public class NoteDAO {

    public List<Note> findByEtudiant(int etudiantId) throws SQLException {
        List<Note> notes = new ArrayList<>();
        String sql = "SELECT i.note, m.coefficient FROM inscription i "
                   + "JOIN matiere m ON m.id = i.matiere_id "
                   + "WHERE i.etudiant_id = ? AND i.note IS NOT NULL";

        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setInt(1, etudiantId); // remplace le ?

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    notes.add(new Note(rs.getDouble("note"), rs.getInt("coefficient")));
                }
            }
        }
        return notes;
    }
}