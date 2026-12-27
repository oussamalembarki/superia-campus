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
                etudiants.add(new Etudiant(
                        rs.getInt("id"),
                        rs.getString("nom"),
                        rs.getString("prenom"),
                        rs.getString("email")));
            }
        }
        return etudiants;
    }

    // Seulement pour tester
    public static void main(String[] args) throws SQLException {
        for (Etudiant e : new EtudiantDAO().findAll()) {
            System.out.println(e.getId() + " - " + e.getPrenom() + " " + e.getNom());
        }
    }
}