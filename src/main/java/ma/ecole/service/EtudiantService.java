package ma.ecole.service;

import java.sql.SQLException;

import ma.ecole.dao.EtudiantDAO;
import ma.ecole.dao.NoteDAO;
import ma.ecole.model.Etudiant;
import ma.ecole.model.Note;

public class EtudiantService {

    public Double moyenne(int etudiantId) throws SQLException {
        double total = 0;
        int coefficients = 0;

        for (Note n : new NoteDAO().findByEtudiant(etudiantId)) {
            total += n.getValeur() * n.getCoefficient();
            coefficients += n.getCoefficient();
        }

        if (coefficients == 0) {
            return null; // aucune note
        }
        return total / coefficients;
    }

    // Seulement pour tester
    public static void main(String[] args) throws SQLException {
        EtudiantService service = new EtudiantService();
        for (Etudiant e : new EtudiantDAO().findAll()) {
            System.out.printf("%s : %.2f%n", e.getPrenom(), service.moyenne(e.getId()));
        }
    }
}