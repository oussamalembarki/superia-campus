package ma.ecole.service;

import java.sql.SQLException;

import ma.ecole.dao.ProfesseurDAO;
import ma.ecole.model.Matiere;
import ma.ecole.model.Professeur;

public class ProfesseurService {

    private static final double RETENUE = 0.20;

    public double salaireBrut(int professeurId) throws SQLException {
        double brut = 0;
        for (Matiere m : new ProfesseurDAO().findMatieres(professeurId)) {
            brut += m.getVolumeHoraire() * m.getTauxHoraire();
        }
        return brut;
    }

    public double salaireNet(int professeurId) throws SQLException {
        return salaireBrut(professeurId) * (1 - RETENUE);
    }

    // Seulement pour tester
    public static void main(String[] args) throws SQLException {
        ProfesseurService service = new ProfesseurService();
        for (Professeur p : new ProfesseurDAO().findAll()) {
            System.out.printf("%s : brut %.2f, net %.2f%n",
                    p.getPrenom(), service.salaireBrut(p.getId()), service.salaireNet(p.getId()));
        }
    }
}