import 'AgeInvalideException.dart';
import 'AgenceVoyage.dart';
import 'Passager.dart';
import 'PassagerDejaExistantException.dart';
import 'Vol.dart';
import 'VolCharter.dart';
import 'VolCompletException.dart';
import 'VolIntrouvableException.dart';
import 'dart:io';

void main(){
  AgenceVoyage nsimalen = AgenceVoyage();
  int choix = 0;
  Map<int, Set<Passager>> passager = {};
  List<Vol> catalogue = [];

  do{
    choix = nsimalen.affichermenu();
    switch(choix){
      case 1:
     try{
      nsimalen.ajouterVol(Vol(1, "Paris", "Yaounde", 450.000 , 200));
      nsimalen.ajouterVol(Vol(2, "New-York", "Yaounde", 750.000 , 350));
     }catch(e){
      print(e.toString());
     } 

      break;

      case 2:
      try{
        nsimalen.ajouterPassager(1, Passager("abc123", "Ephraim", "Lontsi", 18, "camerounaise"));
        nsimalen.ajouterPassager(1, Passager("efg456", "Dieudonne", "Tatkeu", 18, "camerounaise"));
      }catch(e){
        print(e.toString());
      }

      break;

      case 3:
    try{
      nsimalen.supprimerPassager(1, "efg456");
    }catch(e){
      print(e.toString());
    }
    break;

      case 4:
      nsimalen.afficherToutLesVols();
      break;

      case 5:
      try{
      nsimalen.rechercherPassager(1, "abc123");
       nsimalen.rechercherPassager(1, "efg456");
      }catch(e){
        print(e.toString());
      }

      break;

      case 6:
  nsimalen.nombrePassagerParNationalite("camerounaise");
  break;

    case 7:

    try{
      nsimalen.volLePlusCharge();
    }catch(e){
      print(e.toString());
    }

    break;
  case 8:
  try{
    nsimalen.passagerLePlusVoyageur();
  }catch(e){
    print(e.toString());
  }

  case 9: 
  nsimalen.calculerRevenuTotal2();
  break;

  case 10:
  print("Merci et aurevoir");
  break;

  default:
  print("Veuillez entrer une valeur entre 1 et 10");
    }
  }while(choix != 10);
}