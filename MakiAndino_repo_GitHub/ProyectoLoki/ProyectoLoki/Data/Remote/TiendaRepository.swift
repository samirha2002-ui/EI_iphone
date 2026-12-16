//
//  TiendaRepository.swift
//  ProyectoLoki (Maki Andino)
//
import Foundation

struct TiendaRepository {
    static let shared = TiendaRepository()

    func listProductos() async throws -> [Producto] {
        try await ApiClient.get(Endpoint.productos)
    }

    // Agrupa los productos por su campo "categoria" respetando el orden en que aparecen
    func listCategorias() async throws -> [Categoria] {
        let productos = try await listProductos()
        var orden: [String] = []
        for producto in productos {
            let nombre = producto.categoria ?? "Otros"
            if !orden.contains(nombre) { orden.append(nombre) }
        }
        return orden.map { nombre in
            let delGrupo = productos.filter { ($0.categoria ?? "Otros") == nombre }
            return Categoria(nombre: nombre, total: delGrupo.count, foto: delGrupo.first?.imagenChica)
        }
    }

    func fetchProductos(categoria: String) async throws -> [Producto] {
        try await listProductos().filter { ($0.categoria ?? "Otros") == categoria }
    }

    // productos.php?idproducto=N
    func fetchProductodetalle(idProducto: Int) async throws -> [Producto] {
        var components = URLComponents(string: Endpoint.productos)
        components?.queryItems = [
            URLQueryItem(name: "idproducto", value: String(idProducto))
        ]
        guard let path = components?.string else {
            throw URLError(.badURL)
        }
        return try await ApiClient.get(path)
    }
}
