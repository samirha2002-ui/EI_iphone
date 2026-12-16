//
//  EvidenciaLaunch.swift
//  ProyectoLoki (Maki Andino)
//
//  Solo para GitHub Actions: permite abrir la app directamente en una pantalla
//  usando argumentos de lanzamiento (ej. -ruta dashboard) y así tomar capturas
//  del simulador sin tocar la pantalla. Solo funciona en compilaciones DEBUG.
//

import Foundation

extension AppRouter {
    static func argumento(_ nombre: String) -> String? {
        #if DEBUG
        let args = ProcessInfo.processInfo.arguments
        guard let i = args.firstIndex(of: nombre), i + 1 < args.count else { return nil }
        return args[i + 1]
        #else
        return nil
        #endif
    }

    static func bandera(_ nombre: String) -> Bool {
        #if DEBUG
        return ProcessInfo.processInfo.arguments.contains(nombre)
        #else
        return false
        #endif
    }

    // Router inicial: sin argumentos arranca normal en Bienvenida
    static func paraEvidencias() -> AppRouter {
        let router = AppRouter()
        guard let ruta = argumento("-ruta") else { return router }

        let categoria = Categoria(nombre: "Clásicos", total: 0, foto: nil)
        let json = Data(#"{"idproducto":1,"nombre":"Producto"}"#.utf8)
        let ejemplo = try? JSONDecoder().decode(Producto.self, from: json)

        let pasos: [AppRoute]
        switch ruta {
        case "empezar":   pasos = [.empezar]
        case "login":     pasos = [.empezar, .login]
        case "dashboard": pasos = [.empezar, .login, .dashboard]
        case "tienda":    pasos = [.empezar, .login, .dashboard, .tienda]
        case "productos": pasos = [.empezar, .login, .dashboard, .tienda, .productos(categoria: categoria)]
        case "detalle":
            pasos = [.empezar, .login, .dashboard, .tienda, .productos(categoria: categoria)]
                + (ejemplo.map { [AppRoute.productodetalle(producto: $0)] } ?? [])
        case "gestion":   pasos = [.empezar, .login, .dashboard, .gestion]
        default:          pasos = []
        }
        pasos.forEach { router.navigate(to: $0) }
        return router
    }
}
