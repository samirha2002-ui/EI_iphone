//
//  String_html.swift
//  ProyectoLoki (Maki Andino)
//

import SwiftUI
import UIKit
import Foundation

extension String {
  
    func htmlToAttributedString() -> AttributedString {
        
        let adjustedHTML = self
            .replacingOccurrences(of: "</p>", with: "</p><br>")
            .replacingOccurrences(of: "<ul>", with: "<br><ul>")
            .replacingOccurrences(of: "<li>", with: "<li>• ")   

        guard let data = adjustedHTML.data(using: .utf8) else {
            return AttributedString(self)
        }

     
        let options: [NSAttributedString.DocumentReadingOptionKey: Any] = [
            .documentType: NSAttributedString.DocumentType.html,
            .characterEncoding: String.Encoding.utf8.rawValue
        ]

        do {
           
            let nsAttributedString = try NSAttributedString(data: data, options: options, documentAttributes: nil)

 
            var attributedString = try AttributedString(nsAttributedString, including: \.uiKit)

          
            let tramos = attributedString.runs.map { ($0.range, $0.uiKit.font) }
            for (rango, fuenteOriginal) in tramos {
                var fuente = AppTypography.body
                if let rasgos = fuenteOriginal?.fontDescriptor.symbolicTraits {
                    if rasgos.contains(.traitBold) { fuente = fuente.bold() }
                    if rasgos.contains(.traitItalic) { fuente = fuente.italic() }
                }
                attributedString[rango].font = fuente
            }
            attributedString.foregroundColor = .primary

            return attributedString
        } catch {
            return AttributedString(self)
        }
    }
}
