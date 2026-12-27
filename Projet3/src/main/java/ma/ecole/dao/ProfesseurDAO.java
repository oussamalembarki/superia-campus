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
        List<Professeur> liste = new ArrayList<>();
        String sql = "SELECT id, nom, prenom, email FROM professeur ORDER BY id";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                liste.add(new Professeur(rs.getInt("id"), rs.getString("nom"),
                        rs.getString("prenom"), rs.getString("email")));
            }
        }
        return liste;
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

    public void ajouter(String nom, String prenom, String email, String motDePasse) throws SQLException {
        executer("INSERT INTO professeur (nom, prenom, email, mot_de_passe) VALUES (?, ?, ?, SHA2(?, 256))",
                nom, prenom, email, motDePasse);
    }

    public void modifier(int id, String nom, String prenom, String email) throws SQLException {
        executer("UPDATE professeur SET nom = ?, prenom = ?, email = ? WHERE id = ?",
                nom, prenom, email, id);
    }

    public void supprimer(int id) throws SQLException {
        executer("DELETE FROM professeur WHERE id = ?", id);
    }

    // Remplace chaque ? par une valeur, puis exécute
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