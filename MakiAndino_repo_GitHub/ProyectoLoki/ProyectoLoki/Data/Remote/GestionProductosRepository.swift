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

    // INSERTAR: el idproducto es autonumérico, por eso NO se envía
    static func insertarProducto(nombre: String, descripcion: String, categoria: String,
                                 precio: Double, stock: Int, foto: String) async throws {
        try await ApiClient.postForm(Endpoint.productoInsert, params: [
            "nombre": nombre,
            "descripcion": descripcion,
            "categoria": categoria,
            "precio": String(format: "%.2f", precio),
            "stock": "\(stock)",
            "foto": foto
        ])
    }

    // ACTUALIZAR: se envía el idproducto para que el servidor sepa qué fila modificar
    static func actualizarProducto(id: Int, nombre: String, descripcion: String, categoria: String,
                                   precio: Double, stock: Int, foto: String) async throws {
        try await ApiClient.postForm(Endpoint.productoUpdate, params: [
            "idproducto": "\(id)",
            "nombre": nombre,
            "descripcion": descripcion,
            "categoria": categoria,
            "precio": String(format: "%.2f", precio),
            "stock": "\(stock)",
            "foto": foto
        ])
    }

    // ELIMINAR: solo necesita el idproducto
    static func eliminarProducto(id: Int) async throws {
        try await ApiClient.postForm(Endpoint.productoDelete, params: [
            "idproducto": "\(id)"
        ])
    }
}
