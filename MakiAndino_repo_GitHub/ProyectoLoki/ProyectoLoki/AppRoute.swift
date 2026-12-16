//
//  AppRoute.swift
//  ProyectoLoki (Maki Andino)
//

import SwiftUI

enum AppRoute: Hashable {
    case empezar
    case login
    case terminos
    case dashboard
    case tienda
    case gestion
    case productos(categoria: Categoria)
    case productodetalle(producto: Producto)
}

@Observable
final class AppRouter {
    public var path: NavigationPath = NavigationPath()
    public init() {}
    public func navigate(to route: AppRoute) {
        path.append(route)
    }
    public func pop() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }
    public func popToRoot() {
        path = NavigationPath()
    }
}
