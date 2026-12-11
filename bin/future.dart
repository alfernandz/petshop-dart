

import 'dart:isolate';

import 'package:petshop/repositories/mascotas_repository.dart';

import 'basededatos.dart';

Future<String>holamundo() async{
  return "Hola Mundo";
}

Future<void>isol() async{
  final suma = await Isolate.run((){
    return 2+2;
  });
}



void main() async{

  final inicio = DateTime.now();

  final resultados = await Future.wait([

  MascotasRepository.obtenerMascota(10),
  
]);

  

  final fin = DateTime.now();

  print(fin.difference(inicio));

  print(isol());

  print( await holamundo());
}