// Jour 05 - Liste chaînée (LinkedList)
// Niveau L2 - Structures de données

public class ListeChainee {

    static class Noeud {
        int valeur;
        Noeud suivant;
        Noeud(int valeur) { this.valeur = valeur; this.suivant = null; }
    }

    Noeud tete = null;

    public void ajouterFin(int valeur) {
        Noeud nouveau = new Noeud(valeur);
        if (tete == null) { tete = nouveau; return; }
        Noeud courant = tete;
        while (courant.suivant != null) courant = courant.suivant;
        courant.suivant = nouveau;
    }

    public void supprimer(int valeur) {
        if (tete == null) return;
        if (tete.valeur == valeur) { tete = tete.suivant; return; }
        Noeud courant = tete;
        while (courant.suivant != null && courant.suivant.valeur != valeur)
            courant = courant.suivant;
        if (courant.suivant != null) courant.suivant = courant.suivant.suivant;
    }

    public void afficher() {
        Noeud courant = tete;
        while (courant != null) {
            System.out.print(courant.valeur + " -> ");
            courant = courant.suivant;
        }
        System.out.println("NULL");
    }

    public static void main(String[] args) {
        ListeChainee liste = new ListeChainee();
        liste.ajouterFin(10);
        liste.ajouterFin(20);
        liste.ajouterFin(30);
        liste.ajouterFin(40);
        liste.afficher(); // 10 -> 20 -> 30 -> 40 -> NULL
        liste.supprimer(20);
        liste.afficher(); // 10 -> 30 -> 40 -> NULL
    }
}