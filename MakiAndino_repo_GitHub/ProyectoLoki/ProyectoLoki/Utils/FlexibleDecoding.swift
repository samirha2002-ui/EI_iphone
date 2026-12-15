//
//  FlexibleDecoding.swift
//  ProyectoLoki (Maki Andino)
//
//  PHP + MySQL a veces devuelve los números como texto ("25.50" en vez de 25.50).
//  Estos métodos aceptan ambas formas para que el JSON nunca rompa la decodificación.
//

import Foundation

extension KeyedDecodingContainer {
    func flexibleDouble(_ key: Key) -> Double? {
        if let valor = try? decodeIfPresent(Double.self, forKey: key) { return valor }
        if let texto = try? decodeIfPresent(String.self, forKey: key) {
            let limpio = texto.trimmingCharacters(in: .whitespaces).replacingOccurrences(of: ",", with: ".")
            return Double(limpio)
        }
        return nil
    }

    func flexibleInt(_ key: Key) -> Int? {
        if let valor = try? decodeIfPresent(Int.self, forKey: key) { return valor }
        if let decimal = flexibleDouble(key) { return Int(decimal.rounded()) }
        return nil
    }
}
