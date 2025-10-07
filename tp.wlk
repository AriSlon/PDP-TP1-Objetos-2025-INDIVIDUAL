// TODO agregar todo lo necesario para completar la implementación del carrito
object carrito {


const property listaDeProductos = []

	method agregar(producto) {
		listaDeProductos.add(producto)
	}

	method estaVacio() {
		if(listaDeProductos.isEmpty())
			return true
		
		else
			return false
	}
	
	method cantidadDeProductos() {
		return 	listaDeProductos.size()

	}
	
	method totalAAbonar() {
		return 	listaDeProductos.map({producto => producto.precio()}).sum()

	}
	
	method productoMasCaro() {
		self.error("Falta implementar")
		 // TODO CAMBIAME: Debería retornar un producto en base al modelo que plantees
		return "cambiame por el objeto que corresponda"
	}
	
	method detalleDeCompra() {
		self.error("Falta implementar")
		 // TODO CAMBIAME: Debería retornar una lista de strings
		return []
	}
}

// TODO modelar a los productos como creas conveniente


class ProductoUnitario {

	const nombre
	const precioUnitario

}

class ProductoPorPeso {

	const nombre
	const precioPorKilo
	const peso
	const precio = precioPorKilo * peso

}