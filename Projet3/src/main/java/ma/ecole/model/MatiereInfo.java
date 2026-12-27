package ma.ecole.model;

import java.io.Serializable;

public class MatiereInfo implements Serializable {

    private static final long serialVersionUID = 1L;

    private int id;
    private String nom;
    private int coefficient;
    private int volumeHoraire;
    private double tauxHoraire;
    private Integer professeurId;
    private String professeurNom;

    public MatiereInfo() {
    }

    public MatiereInfo(int id, String nom, int coefficient, int volumeHoraire,
            double tauxHoraire, Integer professeurId, String professeurNom) {
        this.id = id;
        this.nom = nom;
        this.coefficient = coefficient;
        this.volumeHoraire = volumeHoraire;
        this.tauxHoraire = tauxHoraire;
        this.professeurId = professeurId;
        this.professeurNom = professeurNom;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getNom() { return nom; }
    public void setNom(String nom) { this.nom = nom; }

    public int getCoefficient() { return coefficient; }
    public void setCoefficient(int coefficient) { this.coefficient = coefficient; }

    public int getVolumeHoraire() { return volumeHoraire; }
    public void setVolumeHoraire(int volumeHoraire) { this.volumeHoraire = volumeHoraire; }

    public double getTauxHoraire() { return tauxHoraire; }
    public void setTauxHoraire(double tauxHoraire) { this.tauxHoraire = tauxHoraire; }

    public Integer getProfesseurId() { return professeurId; }
    public void setProfesseurId(Integer professeurId) { this.professeurId = professeurId; }

    public String getProfesseurNom() { return professeurNom; }
    public void setProfesseurNom(String professeurNom) { this.professeurNom = professeurNom; }
}