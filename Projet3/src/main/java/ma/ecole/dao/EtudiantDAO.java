package ma.ecole.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import ma.ecole.model.Etudiant;

public class EtudiantDAO {

    public List<Etudiant> findAll() throws SQLException {
        List<Etudiant> etudiants = new ArrayList<>();
        String sql = "SELECT id, nom, prenom, email FROM etudiant ORDER BY id";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                etudiants.add(new Etudiant(rs.getInt("id"), rs.getString("nom"),
                        rs.getString("prenom"), rs.getString("email")));
            }
        }
        return etudiants;
    }

    public Etudiant findById(int id) throws SQLException {
        String sql = "SELECT id, nom, prenom, email FROM etudiant WHERE id = ?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new Etudiant(rs.getInt("id"), rs.getString("nom"),
                            rs.getString("prenom"), rs.getString("email"));
                }
            }
        }
        return null; // aucun étudiant avec cet ID
    }
}