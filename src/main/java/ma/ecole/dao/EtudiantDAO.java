
package ma.ecole.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import ma.ecole.model.Etudiant;

public class EtudiantDAO {

    // Récupérer tous les étudiants
    public List<Etudiant> findAll() throws SQLException {

        List<Etudiant> etudiants = new ArrayList<>();

        String sql = "SELECT id, nom, prenom, email FROM etudiant ORDER BY id";

        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                etudiants.add(new Etudiant(
                    rs.getInt("id"),
                    rs.getString("nom"),
                    rs.getString("prenom"),
                    rs.getString("email")
                ));
            }
        }

        return etudiants;
    }

    // Récupérer un étudiant par son ID
    public Etudiant findById(int id) throws SQLException {

        String sql = "SELECT id, nom, prenom, email FROM etudiant WHERE id = ?";

        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    return new Etudiant(
                        rs.getInt("id"),
                        rs.getString("nom"),
                        rs.getString("prenom"),
                        rs.getString("email")
                    );
                }
            }
        }

        return null;
    }

    // Ajouter un étudiant et l'inscrire à toutes les matières
    public void ajouter(String nom, String prenom, String email,
                        String motDePasse) throws SQLException {

        String sqlEtudiant =
            "INSERT INTO etudiant (nom, prenom, email, mot_de_passe) " +
            "VALUES (?, ?, ?, SHA2(?, 256))";

        String sqlInscription =
            "INSERT INTO inscription (etudiant_id, matiere_id) " +
            "SELECT ?, id FROM matiere";

        try (Connection c = DBConnection.getConnection()) {

            c.setAutoCommit(false);

            try (PreparedStatement ps = c.prepareStatement(
                        sqlEtudiant, Statement.RETURN_GENERATED_KEYS);
                 PreparedStatement pi = c.prepareStatement(sqlInscription)) {

                ps.setString(1, nom);
                ps.setString(2, prenom);
                ps.setString(3, email);
                ps.setString(4, motDePasse);

                ps.executeUpdate();

                try (ResultSet cles = ps.getGeneratedKeys()) {

                    if (!cles.next()) {
                        throw new SQLException(
                            "Impossible de récupérer l'ID du nouvel étudiant."
                        );
                    }

                    pi.setInt(1, cles.getInt(1));
                }

                pi.executeUpdate();

                c.commit();

            } catch (SQLException ex) {
                c.rollback();
                throw ex;
            }
        }
    }

    // Modifier les informations d'un étudiant
    public void modifier(int id, String nom, String prenom,
                         String email) throws SQLException {

        String sql =
            "UPDATE etudiant SET nom = ?, prenom = ?, email = ? WHERE id = ?";

        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setString(1, nom);
            ps.setString(2, prenom);
            ps.setString(3, email);
            ps.setInt(4, id);

            ps.executeUpdate();
        }
    }

    // Supprimer un étudiant et ses données associées
    public void supprimer(int id) throws SQLException {

        String[] requetes = {
            "DELETE FROM message WHERE etudiant_id = ?",
            "DELETE FROM inscription WHERE etudiant_id = ?",
            "DELETE FROM etudiant WHERE id = ?"
        };

        try (Connection c = DBConnection.getConnection()) {

            c.setAutoCommit(false);

            try {

                for (String sql : requetes) {

                    try (PreparedStatement ps = c.prepareStatement(sql)) {
                        ps.setInt(1, id);
                        ps.executeUpdate();
                    }
                }

                c.commit();

            } catch (SQLException ex) {
                c.rollback();
                throw ex;
            }
        }
    }
}
