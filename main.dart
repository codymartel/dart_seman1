// 1. DECLARAMOS LA FUNCIÓN PROCESADORA (La máquina)
void procesarOrden({
  required String producto, 
  required double precio, 
  required int cantidad,
  String? nombreCliente, // Puede ser null
  String? nombreentregador,
  required double propina
 
}) {
  // Rescate: Si no hay cliente, asignamos un valor por defecto
  String clienteDefinitivo = nombreCliente ?? "Cliente Anónimo";
  String nombreentregadorfinal =nombreentregador ??"el entregos va ser el que esta mas cerca de us psion querdio cleinte";
  
  // Operación matemática dentro de llaves usando interpolación
  double totalAPagar = precio * cantidad;
  double totalpropina = totalAPagar + (propina * totalAPagar);

  print("--- NUEVA ORDEN EN YAPAVENTA ---");
  print("Cliente: $clienteDefinitivo");
  print("su entrgador sera $nombreentregadorfinal");
  print("Producto: $producto (x$cantidad)");
  print("Total a transferir: S/.${totalAPagar}");
  print("total con propina seroi $totalpropina");
  print("--------------------------------\n");
}

// 2. EL INTERRUPTOR DE ENCENDIDO (El jefe)
void main() {
  // Caso 1: Orden completa con cliente registrado
  procesarOrden(
    producto: "Celular ZTE", 
    precio: 450.0, 
    cantidad: 1, 
    nombreCliente: "Sebastian",
    nombreentregador:null,
     propina:0.15
  );

  
}

// si es null o usa?? no es dneceairo llamrlo entendido
