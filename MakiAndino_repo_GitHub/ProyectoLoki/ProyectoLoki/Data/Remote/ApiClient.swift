//
//  ApiClient.swift
//  ProyectoLoki (Maki Andino)
//

import Foundation

enum ApiClient {
    // GET: descarga el JSON y lo convierte a [T]
    static func get<T: Decodable>(_ recurso: String) async throws -> [T] {
        guard let url = URL(string: AppConfig.API_URL + recurso) else { throw URLError(.badURL) }
        let (data, _) = try await URLSession.shared.data(from: url)
        return try JSONDecoder().decode([T].self, from: data)
    }

    // Caracteres que NO se codifican en un valor de formulario.
    // (urlQueryAllowed deja pasar "&", "+" y "=", que romperían textos HTML.)
    private static let permitidos = CharacterSet.alphanumerics.union(CharacterSet(charactersIn: "-._~"))

    // POST con parámetros tipo formulario (insertar, actualizar, eliminar)
    static func postForm(_ recurso: String, params: [String: String]) async throws {
        guard let url = URL(string: AppConfig.API_URL + recurso) else { throw URLError(.badURL) }
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")

        request.httpBody = params.map {
            "\($0.key)=\($0.value.addingPercentEncoding(withAllowedCharacters: permitidos) ?? "")"
        }.joined(separator: "&").data(using: .utf8)

        let (_, response) = try await URLSession.shared.data(for: request)
        // Si el servidor responde con error (404, 500...) se informa al ViewModel
        if let http = response as? HTTPURLResponse, !(200..<300).contains(http.statusCode) {
            throw URLError(.badServerResponse)
        }
    }
}
