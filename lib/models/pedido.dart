
import 'package:petshop/models/mascota.dart';
import 'cliente.dart';

class Pedido {

int _id;
Cliente _cliente;
Mascota _mascota;
DateTime _fecha;

Pedido (
  this._id, this._cliente, this._mascota, this._fecha,
);

int get id => id;
Cliente get cliente => _cliente;
Mascota get mascota => _mascota;
DateTime get fecha => _fecha;

set id(int valor) {if (valor >0) _id = valor;}
set cliente (Cliente valor) {_cliente = valor;}
set mascota (Mascota valor) {_mascota = valor;}
set fecha (DateTime valor) {_fecha = valor;}

@override
  String toString() {
    
    String c= cliente.toString();
    String m= mascota.toString();

    return "$c compra $m";
  }

  void mostrarResumen(){
    print( " 
    = = = PEDIDO = = =\n
      Cliente: $cliente\n
      Mascota: $mascota\n
      Precio: ${mascota.precio} €\n
      Fecha: $fecha ");
      
  }      
}

