import 'dart:ffi';

import 'package:petshop/database/supabase_client.dart';
import 'package:petshop/extensions/precio_extension.dart';
import 'package:petshop/models/cliente.dart';
import 'package:petshop/models/gato.dart';
import 'package:petshop/models/mascota.dart';
import 'package:petshop/models/pedido.dart';
import 'package:petshop/models/perro.dart';
import 'package:petshop/models/pez.dart';
import 'package:petshop/services/venta_service.dart';

void main() async{

  var supabase = DatabaseConfig.client;

  final mascotas = await supabase.from('mascotas').select();

print(mascotas);


final mascota1 = Mascota(4, "Marcelo", "gato", 3, 5000.0, true, );
final mascota2 = Mascota(5, "Beca", "gato", 2, 7000.0, true);
mascota1.mostrarInformacion();
print (mascota1);

final cliente1 = Cliente(1, 'Juan', 'juan@gmail.com');

final pedido1 = Pedido(1, cliente1, mascota1, DateTime.now());

print(pedido1.toString());

pedido1.mostrarResumen();

final coco = Perro("Coco", 4, "labrador");

coco.mostrarFicha();
coco.emitirSonido();

List<Animal>animales= [
Perro("Lala", 2),
Ave("Piolin",20),
Pez("Burbuja", 1),
Gato("Tom", 15),
];

for (final animal in animales){
  animal.emitirSonido();
  animal.mostrarFicha();
}

if(animales[0] is Gato){
  print("Es un gato");
}else if (animales[0] is Perro){
  print("Es un perro");
}else if(animales[0] is Animal){
  print("Es Ave o Pez");
}

List<Mascota> catalogo = [
  Mascota(1, 'Toby', 'Perro', 2, 500, true),
  Mascota(2, 'Luna', 'Gato', 1, 300, true),
  Mascota(3, 'Nemo', 'Pez', 1, 25, true),
];


try{
var perrito1 = catalogo.firstWhere((m)=>m.nombre=="Toby");
print(perrito1);
}catch(e){
  print ("Error");

}

var perros = catalogo.where((m)=>m.nombre=="Toby").toList();

var nombres = catalogo.map((m) => m.nombre).toList();
var nombres2 = perros.map((m) => m.edad).toList();
var catalogoOrdenado = catalogo.sort(a,b) => a.edad.compareTo(b.edad);

print(catalogo);

Set<String>nombresCatalogo = {
  'Toby', 'Nemo', 'Piolin'
};

nombresCatalogo.add('Coco');
Set<String> conj2=('Tom', 'Billy');
nombresCatalogo.addAll(conj2);


//Cómo crear un mapa
Map<String, int> stock = {
  'Pienso': 50,
  'Juguete': 30,
  'Correa': 15,
};

print(stock.toString());
print(stock.keys.toString());
print(stock.values.toString());

stock['Pienso'] = 40;
stock.containsKey('Juguete');

catalogo.any((m)=>m.especie=="perro");
catalogo.every((m)=>m.disponible);

var total = catalogo.fold<double>(0, (acum, mascota)=> acum +mascota.precio);
print(total);

print(mascota1.precio.toEuro());

print("alex f.".capitalizar())


//practicar extensiones 
print(DateTime.now());
print(DateTime.now().formatoSimple());

print (mascota1.esCara());
print(mascota2.precio.aplicarDescuento(10));

var caja1 = Caja<Int>(1);
var caja2 = Caja<String>("Fermin");

print(caja2.obtener());

final mascotaR= Repository<Mascota>();
var mascota6=Mascota(6, "Blue", "Medusa", 3000.9, true, null);
mascotaRepository.add(mascota6);

print(mascotaRepository.getAll().toString());

var asignaturas= Par<String, double>('Fermin', 0.0)
print(asignaturas.toString());


/*
var calculo1 = calcularIva(100.0);

var calculo2 = calcularPrecioFinal(100, 5);

var calculo3 = calcularVenta(precio:100, descuento:5.5);

var calculo5 = calcularVenta2(precio: 50.0, descuento: 7.0);

Comprobación funcionamiento BBDD

var supabase = DatabaseConfig.client;
final mascotas = await supabase.from('mascotas').select();
print(mascotas);


*/
}

