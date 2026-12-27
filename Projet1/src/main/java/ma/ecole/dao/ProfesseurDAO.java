package ma.ecole.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import ma.ecole.model.Matiere;
import ma.ecole.model.Professeur;

public class ProfesseurDAO {

    public List<Professeur> findAll() throws SQLException {
        List<Professeur> professeurs = new ArrayList<>();
        String sql = "SELECT id, nom, prenom FROM professeur ORDER BY id";

        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                professeurs.add(new Professeur(
                        rs.getInt("id"), rs.getString("nom"), rs.getString("prenom")));
            }
        }
        return professeurs;
    }

    public List<Matiere> findMatieres(int professeurId) throws SQLException {
        List<Matiere> matieres = new ArrayList<>();
        String sql = "SELECT nom, volume_horaire, taux_horaire FROM matiere WHERE professeur_id = ?";

        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setInt(1, professeurId);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    matieres.add(new Matiere(rs.getString("nom"),
                            rs.getInt("volume_horaire"), rs.getDouble("taux_horaire")));
                }
            }
        }
        return matieres;
    }
}