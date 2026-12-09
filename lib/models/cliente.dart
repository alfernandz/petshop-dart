
import 'package:petshop/models/entidad.dart';

class Cliente extends Entidad{

  int id;
  String nombre;
  String email;
  String? telefono;
  String? direccion;

  Cliente (
    super.id,
    this.nombre,
    this.email,
    this.telefono,
    this.direccion
  );

@override
  String toString(){
    return '$nombre ($email) - ${telefono ?? "No disponible"} - ${direccion ?? "Direccion no indicada"} ';
  }
  
}