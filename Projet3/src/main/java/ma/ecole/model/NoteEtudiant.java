package ma.ecole.model;

import java.io.Serializable;

public class NoteEtudiant implements Serializable {

    private static final long serialVersionUID = 1L;

    private int etudiantId;
    private String nom;
    private String prenom;
    private Double note;

    public NoteEtudiant() {
    }

    public NoteEtudiant(int etudiantId, String nom, String prenom, Double note) {
        this.etudiantId = etudiantId;
        this.nom = nom;
        this.prenom = prenom;
        this.note = note;
    }

    public int getEtudiantId() { return etudiantId; }
    public void setEtudiantId(int etudiantId) { this.etudiantId = etudiantId; }

    public String getNom() { return nom; }
    public void setNom(String nom) { this.nom = nom; }

    public String getPrenom() { return prenom; }
    public void setPrenom(String prenom) { this.prenom = prenom; }

    public Double getNote() { return note; }
    public void setNote(Double note) { this.note = note; }
}