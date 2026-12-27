package ma.ecole.model;

import java.io.Serializable;

public class Matiere implements Serializable {

    private static final long serialVersionUID = 1L;

    private String nom;
    private int volumeHoraire;
    private double tauxHoraire;

    public Matiere() {
    }

    public Matiere(String nom, int volumeHoraire, double tauxHoraire) {
        this.nom = nom;
        this.volumeHoraire = volumeHoraire;
        this.tauxHoraire = tauxHoraire;
    }

    public String getNom() { return nom; }
    public void setNom(String nom) { this.nom = nom; }

    public int getVolumeHoraire() { return volumeHoraire; }
    public void setVolumeHoraire(int volumeHoraire) { this.volumeHoraire = volumeHoraire; }

    public double getTauxHoraire() { return tauxHoraire; }
    public void setTauxHoraire(double tauxHoraire) { this.tauxHoraire = tauxHoraire; }
}