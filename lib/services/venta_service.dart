
class VentaService {
double calcularIva(double precio){
  return precio *0.21;
}

double calcularPrecioFinal(double precio, double descuento){
  return precio-descuento;
}
}

/*

FUNCIONES EXTRA PARA PROFUNDIZAR
double calcularVenta({required double precio, required double descuento}){
  return precio-descuento;
}

double calcularVenta2({required double precio, double descuento=0}){
  return precio-descuento;
}

double calcularPrecioConIVA(double precio){
  return precio * 1.21;
}

double aplicarDescuento (double precio, double descuento) => precio - descuento;

double calcularVenta3 ({required double precio, double? descuento}){
  return precio- (descuento ?? 0.0);
}

double procesarPrecio (double precio, double Function(double)operacion){
  return operacion(precio);
}

var productoPrecioConIVA = procesarPrecio(200, (precio)=>precio*1.21);

var productoIVA = procesarPrecio(200, (precio)=>precio*0.21);

var productoOferta10 = procesarPrecio(200, (precio)=>precio*0.9);

var productoDescuento10 = procesarPrecio(200, (precio)=>precio-10);

*/
