//
//  String_html.swift
//  ProyectoLoki (Maki Andino)
//

import SwiftUI
import Foundation

extension String {
    // SUSTENTACIÓN 1 (HTML): la descripción llega de la BD como HTML (<p>, <b>, <ul>...).
    // Esta función lo convierte en AttributedString para que Text() lo muestre con formato.
    func htmlToAttributedString() -> AttributedString {
        // 1. Ajuste del HTML: agrega saltos de línea después de cada párrafo y antes de listas
        let adjustedHTML = self
            .replacingOccurrences(of: "</p>", with: "</p><br>")
            .replacingOccurrences(of: "<ul>", with: "<br><ul>")

        guard let data = adjustedHTML.data(using: .utf8) else {
            return AttributedString(self)
        }

        // 2. Le indicamos a NSAttributedString que el contenido es HTML en UTF-8
        let options: [NSAttributedString.DocumentReadingOptionKey: Any] = [
            .documentType: NSAttributedString.DocumentType.html,
            .characterEncoding: String.Encoding.utf8.rawValue
        ]

        do {
            // 3. NSAttributedString interpreta las etiquetas HTML
            let nsAttributedString = try NSAttributedString(data: data, options: options, documentAttributes: nil)

            // 4. Se pasa a AttributedString (el tipo que entiende SwiftUI)
            var attributedString = try AttributedString(nsAttributedString, including: \.uiKit)

            // 5. Se uniformiza fuente (Urbanist) y color con el resto de la app
            attributedString.font = AppTypography.body
            attributedString.foregroundColor = .primary

            return attributedString
        } catch {
            // Si el HTML falla, se muestra el texto tal cual
            return AttributedString(self)
        }
    }
}
