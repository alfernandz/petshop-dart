import 'package:petshop/models/cliente.dart';

void main(){


  String? nombre = "Rafa";
  //si ponemos la ? podemos poner un valor nulo
  nombre= "Monica";

  var cliente5 = Cliente(8, "Fermin", "fermin@gmail.com", "+34692465183", null);

print(cliente5.direccion?.length); //hay que poner ? si el valor es nulo

print(cliente5.direccion ?? 'Sin dirección'); //si el valor es nulo devolverá Sin dirección
print(cliente5.telefono ?? 'Sin teléfono'); //si el valor es nulo devolverá Sin teléfono

List <String>? vacunas;

print(vacunas?.length);
}