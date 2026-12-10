class Etudiant {
  //late String prenom;
  //late String nom;
  //late int matricule;
  //late double _moyenne; // variable private

  //final String prenom;
  //final String nom;
  //final int matricule;
  //double _moyenne = 0;

  String prenom;
  String nom;
  int matricule;
  double _moyenne = 0;
  double note;

  // constructeur d'etudiant
  //Etudiant(this.prenom, this.nom, this.matricule, this._moyenne);

  // constructeur d'etudiant argument nommé
  Etudiant({
    required this.prenom,
    required this.nom,
    required this.matricule,
    required this.note,
  });

  // double get moyenne

  double get moyenne {
  return _moyenne;
  }

  set moyenne(double x) {
    if (x >= 0 && x <= 20) {
      _moyenne = x;
    } else {
      print("La moyenne doit être entre 0 et 20");
    }
  }
  @override
  String toString() {
    return "matricule: $matricule, prenom: $prenom, nom: $nom, moyenne: $_moyenne";
  }

  static Etudiant fromMap(Map<String, dynamic> et) {
    return Etudiant(
      prenom: et["prenom"],
      nom: et["nom"],
      matricule: et["matricule"],
      note: et["note"],
    );
  }

}