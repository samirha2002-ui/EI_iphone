//
//  Constants.swift
//  ProyectoLoki (Maki Andino)
//

import Foundation

enum AppConfig {
    // Backend publicado en Alwaysdata. Termina en "/" porque ApiClient concatena el recurso.
    static let API_URL = "https://samirha.alwaysdata.net/pa4/"
    static let moneda = "S/"

    // Arma la URL de una imagen guardada en la BD (ej. "imagenes/maki1.jpg").
    // Si no hay foto usa "imagenes/nofoto.jpg", igual que en clase.
    static func urlImagen(_ ruta: String?) -> URL? {
        let relativa = (ruta?.isEmpty == false) ? ruta! : "imagenes/nofoto.jpg"
        if relativa.hasPrefix("http") { return URL(string: relativa) }
        return URL(string: API_URL + relativa)
    }
}

// Nombres de los servicios web (todos viven en un solo lugar para ajustarlos fácil).
enum Endpoint {
    static let productos = "productos.php"
    static let productoInsert = "productosinsert.php"
    static let productoUpdate = "productosupdate.php"
    static let productoDelete = "productosdelete.php"
}
