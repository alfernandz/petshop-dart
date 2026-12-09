

import 'package:petshop/models/entidad.dart';

class Mascota extends Entidad {

  
  final String _nombre;
  final String _especie;
  final int _edad;
  final double _precio;
  final bool _disponible;
  String? observaciones;

  Mascota(
    super.id,
    this._nombre,
    this._especie,
    this._edad,
    this._precio,
    this._disponible,
    this._observaciones,
  );

  Mascota.vacia(super.id):  _nombre="", _especie="", _edad=0, _precio=0.0, _disponible=false, _observaciones=null;

  //final mascota => Mascota.vacia();
  int get id => super.id;
  String get nombre => _nombre;
  String get especie => _especie;
  int get edad => _edad;
  double get precio => _precio;
  bool get disponible => _disponible;
  String? get observaciones => _observaciones;

  set id(int value) => id = value;
  set nombre (String valor) {
     if(valor.isNotEmpty) nombre = valor;
  }
  set especie (String value) => especie = value;
  set edad (int value) => edad = value;
  set precio (double value) => precio = value;
  set disponible (bool value) => disponible = value;
  set observaciones (String? valor){
    _observaciones = valor;
  }



  void mostrarInformacion (){
    print(
      '$nombre ($especie) - $edad años - $precio € $observaciones ?? "Sin observaciones"';
    );
  }

}