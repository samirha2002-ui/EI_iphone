//
//  Double_precio.swift
//  ProyectoLoki (Maki Andino)
//

import Foundation

extension Double {
    // 28.5 -> "S/ 28.50"
    var comoPrecio: String {
        AppConfig.moneda + " " + String(format: "%.2f", self)
    }
}
