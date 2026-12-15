//
//  Producto.swift
//  ProyectoLoki (Maki Andino)
//

struct Producto: Identifiable, Codable, Hashable {
    let id: Int                      // idproducto (autonumérico)
    let nombre: String
    let descripcion: String?         // texto en formato HTML
    let categoria: String?           // Clásicos, Calientes, Especiales
    let precio: Double
    let stock: Int?
    let foto: String?                // ruta relativa, ej. imagenes/maki1.jpg
    let promedioEstrellas: Int?      // 0 a 5
    let totalCalificaciones: Int?

    enum CodingKeys: String, CodingKey {
        case id = "idproducto"
        case nombre, descripcion, categoria, precio, stock, foto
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
        stock = c.flexibleInt(.stock)
        foto = try c.decodeIfPresent(String.self, forKey: .foto)
        promedioEstrellas = c.flexibleInt(.promedioEstrellas)
        totalCalificaciones = c.flexibleInt(.totalCalificaciones)
    }
}
