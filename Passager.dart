import 'AgeInvalideException.dart';

class Passager {

  String id;
  String prenom;
  String nom;
  int age;
  String nationalite;

  Passager(this.id, this.prenom, this.nom, this.age, this.nationalite);

  int get agePassager{
    return this.age;
  }

  set agePassager(int age){
    if(age < 0){
      throw new AgeInvalideException("");
    }
  }

  @override
  bool operator ==(Object other) {
    return other is Passager &&
    other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => "id: $id, prenom: $prenom, nom: $nom, age: $age, nationalité: $nationalite";
}