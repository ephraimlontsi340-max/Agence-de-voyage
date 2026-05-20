import 'Passager.dart';
import 'PassagerDejaExistantException.dart';
import 'Vol.dart';
import 'VolCompletException.dart';
import 'VolIntrouvableException.dart';
import 'dart:io';

class AgenceVoyage{
  Map<int, Set<Passager>> _vols = {};
  List<Vol> _catalogue = [];

  void ajouterVol(Vol v){
    if(_catalogue.contains(v)){
    throw new Exception("Ce vol existe deja");
    }
      _catalogue.add(v);
      _vols[v.numero] = {};
      print("Le vol ${v.numero} ajouté avec succès");
  }

  void ajouterPassager(int numVol, Passager p){

    if(!_vols.containsKey(numVol)){
      throw new VolIntrouvableException("Le vol $numVol est introuvable");
    }

    bool dejaExistant = _vols[numVol]!.any((pass) => pass.id == p.id);

    if(dejaExistant){
      throw new PassagerDejaExistantException("Le passager ${p.id} deja existant");
    }
    Vol vol = _catalogue.firstWhere((v) => v.numero == numVol);
    if(_vols[numVol]!.length > vol.capaciteMax){
      throw new VolCompletException("Le vol $numVol est deja complet");
    }

    _vols[numVol]!.add(p);
    print("Le passager ${p.id} a ete ajoute");

  }

  void supprimerPassager(int numVol, String idPassager){
    if(!_vols.containsKey(numVol)){
      throw new VolIntrouvableException("Le vol $numVol introuvable");
    }

    _vols[numVol]!.removeWhere((p) => p.id == idPassager);
    print("Passager $idPassager supprimé avec succès");
  }

  void afficherToutLesVols(){
    if(_vols.isEmpty){
      print("Aucun vol enregistres");
    }else{
      _vols.forEach((numVol, Set<Passager> passagers) { print("Vol: $numVol");
      passagers.forEach((p) => print("Passager: $p"));});
    }

  }

  void rechercherPassager(int numVol, String idPassager){
    if(_vols.containsKey(numVol)){
      throw new VolIntrouvableException("Le vol $numVol est introuvable");
    }
  try{
    Passager p = _vols[numVol]!.firstWhere((p) => p.id == idPassager);
    print("Passager p trouve: ${p.id}");
  }catch(e){
    print("Passager $idPassager introuvable");
  }
  }

  void nombrePassagerParNationalite(String nationalite){
    int total = 0;
    _vols.forEach((numVol, passagers){
      total += passagers.where((p) => p.nationalite.toLowerCase() == nationalite.toLowerCase()).length;
    });

    print("Le nombre total de passagers de natioalite $nationalite est: $total");
  }

  void volLePlusCharge(){
    if(_vols.isEmpty){
      throw new Exception("Aucun vol enregistre");
    }

    int numVolMax = _vols.keys.first;
    int maxPassagers = _vols.values.first.length;

    _vols.forEach((numVol, passagers) {
      if(passagers.length > maxPassagers){
        maxPassagers = passagers.length;
        numVolMax = numVol;
      }
    });
    print("Le vol le plus charge est: $numVolMax");
  }

  void passagerLePlusVoyageur(){
    if(_vols.isEmpty){
      throw new Exception("Aucun vol enregistres");
    }

    Map<Passager, int> compteur = {};
    _vols.forEach((numVol, passagers){
      for(var p in passagers){
        compteur[p] = compteur[p]?? 0 + 1;
      }
    });

    if(compteur.isEmpty){
      print("Aucun passager");

    }
    Passager? plusVoyageur;
    int maxVols = 0;

  compteur.forEach((passager, nbvols){
    if(nbvols> maxVols){
      maxVols = nbvols;
      plusVoyageur = passager;
    }
  });

  print("Le passager le plus voyageur est: $plusVoyageur");
  }

  void calculerRevenuTotal2(){
    double total = 0;
    for(var vol in _catalogue){
      Set<Passager> passagers = _vols[vol.numero]?? {};
      total += vol.calculerRevenuTotal(passagers);
    }

    print("Revenu total: $total");
  }

  int affichermenu(){
    print("---///Application de gestion d'agence de voyage///---");
    print("1. Ajouter un vol");
    print("2. Ajouter un passager a un vol");
    print("3. Supprimmer un passager");
    print("4. Afficher les passagers");
    print("5. Rechercher un passager par id sur un vol");
    print("6. Nombre de passager par nationalite");
    print("7. Afficher le vol le plus charge");
    print("8. Afficher le passager le plus voyageur");
    print("9. Calculer le revenu total de l'agence");
    print("10. Quitter");
    print("Veuillez entrer un choix");
  int choix = int.parse(stdin.readLineSync()!);
  return choix;
  }
}
