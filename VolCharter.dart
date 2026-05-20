import 'Vol.dart';

class VolCharter extends Vol{

  String organisateur;
  double _supplement;

  VolCharter(this.organisateur, this._supplement, int numero, String destination, String origine, double prixBillet, int _capaciteMax):
  super(numero, destination, origine, prixBillet, _capaciteMax);

  double get prixTotal{
    return prixBillet + _supplement;
  }

  @override
  String toString() => "organisateur: $organisateur, supplement: $_supplement";
}