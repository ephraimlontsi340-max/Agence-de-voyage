import 'Passager.dart';

class Vol{
  int numero;
  String destination;
  String origine;
  double prixBillet;
  int _capaciteMax;

  Vol(this.numero, this.destination, this.origine, this.prixBillet, this._capaciteMax);

  int get capaciteMax{
    return this._capaciteMax;
  }

  set capaciteMax(int _capaciteMax){
    if(capaciteMax<1){
      throw new Exception("Capacite maximale atteinte");
    }
  }

  double calculerRevenuTotal(Set<Passager> passager){
    return prixBillet*passager.length;
  }

  @override
  bool operator ==(Object other) {
   return other is Vol && other.numero == numero;
  }

  @override
  int get hashCode => numero.hashCode;

  @override
  String toString() => "numero de vol: $numero, destination: $destination, origine: $origine, prix du billet: $prixBillet, capacite maximale: $_capaciteMax";
}