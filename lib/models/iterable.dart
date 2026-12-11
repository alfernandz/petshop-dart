//clase iterable: una clase que se puede recorrer cada elemento

import 'package:petshop/models/mascota.dart';

Iterable<int>numeros() sync*{
  yield 1; //Qué es yield?
  yield 2;
  yield 3;
}

Iterable<Mascota> generarCatalogo(List<Mascota>mascota)sync*{

  for(final m in mascota){
    yield m;
  }
}

Iterable <int>todos() sync*{
  yield 0;
  yield* numeros();
  yield 3;
}

Iterable<void> informePrecios (List<Mascota> mascotas) sync*{
  for (final mascota in mascotas) {
    yield '${mascota.nombre} - ${mascota.precio} €';
  }
}

//asincronía
Stream<String> eventos() async*{
  yield 'Inicio';

  await Future.delayed(Duration(seconds: 2));

  yield 'Inicio';
}

void main () async{
//esto es una lista que puedo iterar 
 for (final num in numeros()){
    print(num);
  }

//List<Mascota> catalogo = [
//  Mascota(1,'Toby', 'Perro', 2, 500, true, null),
//  Mascota(2,'Luna', 'Gato', 1, 300, true, null),
//  Mascota(3, 'Nemo', 'Pez', 3, 25, true, null),
//];
//  print(informePrecios(catalogo));

  await for(final evento in eventos()){
    print(evento);
  }

  


}