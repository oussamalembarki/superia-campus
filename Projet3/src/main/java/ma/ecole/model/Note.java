package ma.ecole.model;

import java.io.Serializable;

public class Note implements Serializable {

    private static final long serialVersionUID = 1L;

    private double valeur;
    private int coefficient;

    public Note() {
    }

    public Note(double valeur, int coefficient) {
        this.valeur = valeur;
        this.coefficient = coefficient;
    }

    public double getValeur() { return valeur; }
    public void setValeur(double valeur) { this.valeur = valeur; }

    public int getCoefficient() { return coefficient; }
    public void setCoefficient(int coefficient) { this.coefficient = coefficient; }
}