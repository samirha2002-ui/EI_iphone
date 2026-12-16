//
//  Producto.swift
//  ProyectoLoki (Maki Andino)
//

struct Producto: Identifiable, Codable, Hashable {
    let id: Int                      // idproducto (autonumérico)
    let nombre: String
    let descripcion: String?         // texto en formato HTML (solo viene en el detalle)
    let categoria: String?           // Clásicos, Calientes, Especiales
    let precio: Double
    let imagenChica: String?         // miniatura para listas, ej. imagenes/maki1.jpg
    let imagenGrande: String?        // imagen grande del detalle
    let promedioEstrellas: Double?   // 0 a 5, puede traer decimales (4.5)
    let totalCalificaciones: Int?    // solo viene en el detalle

    enum CodingKeys: String, CodingKey {
        case id = "idproducto"
        case nombre, descripcion, categoria, precio
        case imagenChica = "imagenchica"
        case imagenGrande = "imagengrande"
        case promedioEstrellas = "promedioestrellas"
        case totalCalificaciones = "totalcalificaciones"
    }

    // Decodificación tolerante: números que llegan como texto desde PHP/MySQL
    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        guard let idLeido = c.flexibleInt(.id) else {
            throw DecodingError.dataCorruptedError(forKey: .id, in: c, debugDescription: "idproducto inválido")
        }
        id = idLeido
        nombre = try c.decode(String.self, forKey: .nombre)
        descripcion = try c.decodeIfPresent(String.self, forKey: .descripcion)
        categoria = try c.decodeIfPresent(String.self, forKey: .categoria)
        precio = c.flexibleDouble(.precio) ?? 0
        imagenChica = try c.decodeIfPresent(String.self, forKey: .imagenChica)
        imagenGrande = try c.decodeIfPresent(String.self, forKey: .imagenGrande)
        promedioEstrellas = c.flexibleDouble(.promedioEstrellas)
        totalCalificaciones = c.flexibleInt(.totalCalificaciones)
    }
}
