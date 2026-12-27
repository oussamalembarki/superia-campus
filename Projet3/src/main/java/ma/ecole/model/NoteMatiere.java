package ma.ecole.model;

import java.io.Serializable;

public class NoteMatiere implements Serializable {

    private static final long serialVersionUID = 1L;

    private String matiere;
    private int coefficient;
    private String professeur;
    private Double note;

    public NoteMatiere() {
    }

    public NoteMatiere(String matiere, int coefficient, String professeur, Double note) {
        this.matiere = matiere;
        this.coefficient = coefficient;
        this.professeur = professeur;
        this.note = note;
    }

    public String getMatiere() { return matiere; }
    public void setMatiere(String matiere) { this.matiere = matiere; }

    public int getCoefficient() { return coefficient; }
    public void setCoefficient(int coefficient) { this.coefficient = coefficient; }

    public String getProfesseur() { return professeur; }
    public void setProfesseur(String professeur) { this.professeur = professeur; }

    public Double getNote() { return note; }
    public void setNote(Double note) { this.note = note; }
}