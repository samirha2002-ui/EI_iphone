//
//  GestionProductosRepository.swift
//  ProyectoLoki (Maki Andino)
//
//  CRUD de productos. El listado (Read) usa TiendaRepository.listProductos().
//

import Foundation

struct GestionProductosRepository {
    func listProductos() async throws -> [Producto] {
        try await ApiClient.get(Endpoint.productos)
    }

    // Parámetros reales de los servicios PHP (productosinsert / productosupdate / productosdelete)
    // INSERTAR: el idproducto es autonumérico, por eso NO se envía
    static func insertarProducto(nombre: String, descripcion: String, categoria: String,
                                 precio: Double) async throws {
        try await ApiClient.postForm(Endpoint.productoInsert, params: [
            "nombre": nombre,
            "descripcion": descripcion,
            "categoria": categoria,
            "precio": String(format: "%.2f", precio)
        ])
    }

    // ACTUALIZAR: se envía el idproducto para que el servidor sepa qué fila modificar
    static func actualizarProducto(id: Int, nombre: String, descripcion: String, categoria: String,
                                   precio: Double) async throws {
        try await ApiClient.postForm(Endpoint.productoUpdate, params: [
            "idproducto": "\(id)",
            "nombre": nombre,
            "descripcion": descripcion,
            "categoria": categoria,
            "precio": String(format: "%.2f", precio)
        ])
    }

    // ELIMINAR: solo necesita el idproducto
    static func eliminarProducto(id: Int) async throws {
        try await ApiClient.postForm(Endpoint.productoDelete, params: [
            "idproducto": "\(id)"
        ])
    }
}
