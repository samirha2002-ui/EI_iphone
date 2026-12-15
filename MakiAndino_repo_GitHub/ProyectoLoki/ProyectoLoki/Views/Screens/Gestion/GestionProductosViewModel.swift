//
//  GestionProductosViewModel.swift
//  ProyectoLoki (Maki Andino)
//

import Foundation
@Observable
class GestionProductosViewModel {
    var estaGrabando = false
    var errorMessage: String?
    private let repository: GestionProductosRepository
    init(_repository: GestionProductosRepository = GestionProductosRepository()){
        self.repository = _repository
    }
    private(set) var estado: LoadState<[Producto]> = .loading

    // SUSTENTACIÓN 2 (Actualizar, paso 1): LEER del backend.
    // Descarga los productos de productos.php y los guarda en "estado"; la lista se redibuja sola
    // porque el ViewModel es @Observable. Tras insertar/actualizar/eliminar se vuelve a llamar aquí.
    func getProductos(mostrarCarga: Bool = true) async {
        if mostrarCarga { estado = .loading }
        do{
            estado = .loaded(try await repository.listProductos())
        } catch {
            if Task.isCancelled { return }
            estado = .failed("Error al cargar los datos")
        }
    }

    func insertProducto(nombre: String, descripcion: String, categoria: String,
                        precio: Double, stock: Int, foto: String) async -> Bool {
        estaGrabando = true
        defer { estaGrabando = false }
        do {
            try await GestionProductosRepository.insertarProducto(nombre: nombre, descripcion: descripcion,
                categoria: categoria, precio: precio, stock: stock, foto: foto)
            await getProductos(mostrarCarga: false)
            return true
        } catch {
            errorMessage = "No se pudo insertar el producto"
            return false
        }
    }

    // SUSTENTACIÓN 2 (Actualizar, paso 4): ejecuta el UPDATE en el servidor y, si salió bien,
    // vuelve a leer la lista para mostrar los datos ya modificados. Devuelve true/false al formulario.
    func updateProducto(id: Int, nombre: String, descripcion: String, categoria: String,
                        precio: Double, stock: Int, foto: String) async -> Bool {
        estaGrabando = true
        defer { estaGrabando = false }
        do {
            try await GestionProductosRepository.actualizarProducto(id: id, nombre: nombre, descripcion: descripcion,
                categoria: categoria, precio: precio, stock: stock, foto: foto)
            await getProductos(mostrarCarga: false)
            return true
        } catch {
            errorMessage = "No se pudo actualizar el producto"
            return false
        }
    }

    func deleteProducto(id: Int) async {
        do {
            try await GestionProductosRepository.eliminarProducto(id: id)
            await getProductos(mostrarCarga: false)
        } catch {
            errorMessage = "No se pudo eliminar el producto"
        }
    }
}
