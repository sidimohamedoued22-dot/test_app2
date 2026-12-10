import 'package:test_app2/models/enseignant.dart';
import 'package:test_app2/models/etudiant.dart';
import 'package:test_app2/services/api_services.dart';

Future<void> main() async {
  print("Salut le monde ");

  //Etudiant e = Etudiant("Sidi","ODG", 23754, 18);
  Etudiant e = Etudiant(prenom: "Sidi", nom: "ODG", matricule: 23754, note: 18);

  print(e.prenom);
  print(e.nom); 
  print(e.matricule);
  print(e.moyenne);

  print("_" * 100);

  print("${e.prenom} ${e.nom} ${e.matricule} ${e.moyenne}");

  const annee = 2026;
  print("L'année est : $annee");

  print("_" * 100);

  e.moyenne = 19;
  print(e.moyenne);

  print(e.toString());

  print("_" * 100);
  print(e);

  Map<String, dynamic> etudiant = {
    "prenom": "Sidi",
    "nom": "ODG",
    "matricule": 23754,
    "moyenne": 18,
    "note": 19.75,
  };

  print("_" * 100);
  print("Affichage des informations de l'étudiant à partir d'une Map");

  print(etudiant["prenom"]);
  print(etudiant["nom"]);
  print(etudiant["matricule"]);
  print(etudiant["moyenne"]);
  print(etudiant["note"]);

  Etudiant e2 = Etudiant(
    matricule: etudiant["matricule"],
    prenom: etudiant["prenom"],
    note: etudiant["note"],
    nom: etudiant["nom"],
    
  );

  print("|" * 100);
  print("la methode from Map");

  Etudiant e3 = Etudiant.fromMap(etudiant);
  e3.moyenne = 17;
  print(e3.toString());

  List<Map<String, dynamic>> etudiants = [
    {
      "prenom": "Sidi",
      "nom": "ODG",
      "matricule": 23754,
      "moyenne": 18,
      "note": 19.75,
    },
    {
      "prenom": "Jean",
      "nom": "Dupont",
      "matricule": 12345,
      "moyenne": 15,
      "note": 16.5,
    },
    {
      "prenom": "Marie",
      "nom": "Curie",
      "matricule": 67890,
      "moyenne": 19,
      "note": 18.25,
    }
  ];

  print("|" * 100);
  print("Utilisation de forEach");

  etudiants.forEach((e) {
    print(Etudiant.fromMap(e).toString());
  });

  print("|" * 100);
  print("Utilisation de for in");

  var resultat; 

  for (var e in etudiants) {
    print(Etudiant.fromMap(e).toString());
  }

  final result = await ApiServices.getData("https://jsonplaceholder.typicode.com/users");

  List<Map<String, dynamic>> value = List<Map<String, dynamic>>.from(result);

  print("|-" * 100);

  for (var e in value) {
    print("${e["name"]} ${e["username"]} ${e["email"]}");
  }

  Enseignant en = Enseignant(
    matiere: "IA",
    prenom: "Moustapha", 
    nom: "DER", 
    matricule: 2324, 
    );

    print("|-" * 100);
    print("${en.matricule} ${en.nom} ${en.prenom} ${en.matiere}");
}