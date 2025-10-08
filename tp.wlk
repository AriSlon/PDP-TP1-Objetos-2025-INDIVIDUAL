// TODO agregar todo lo necesario para completar la implementación del carrito
object carrito {

	const property listaDeProductos = []

	method agregar(producto) = listaDeProductos.add(producto)
	
	method estaVacio() = listaDeProductos.isEmpty()
	
	method cantidadDeProductos() = listaDeProductos.size()
	
	method totalAAbonar() = listaDeProductos.map({producto => producto.precio()}).sum()

	method productoMasCaro() {

		if(self.estaVacio())
			self.error("El carrito no tiene productos")
		else
			return listaDeProductos.max({producto => producto.precio()})

	}

	method detalleDeCompra() = listaDeProductos.map({ producto => producto.descripcion() }).asSet().sortedBy({descripcion, otraDescripcion  => descripcion < otraDescripcion})  
	
}

class ProductoUnitario {

	const property nombre
	const property precio

	method descripcion() = nombre

}

class ProductoPorPeso {

	const nombre
	const precioPorKilo
	const peso

	method precio() = precioPorKilo * peso

	method descripcion() = nombre + " x " + peso + " kg"
	
}

