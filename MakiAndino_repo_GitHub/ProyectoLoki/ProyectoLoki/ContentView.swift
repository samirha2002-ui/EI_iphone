//
//  ContentView.swift
//  ProyectoLoki (Maki Andino)
//

import SwiftUI

struct ContentView: View {
    @Environment(AppRouter.self) private var router
    var body: some View {
        @Bindable var bindableRouter = router

        NavigationStack(path: $bindableRouter.path) {
            BienvenidaView().navigationDestination(for: AppRoute.self) { route in
                switch route {
                case .empezar:
                    EmpezarView()
                case .login:
                    LoginView()
                case .terminos:
                    TerminosView()
                case .dashboard:
                    DashboardView()
                case .tienda:
                    TiendaView()
                case .gestion:
                    GestionProductosView()
                case .productos(let categoria):
                    ProductosView(categoria: categoria)
                case .productodetalle(let producto):
                    ProductoDetalleView(producto: producto)
                }
            }
        }
    }
}

#Preview {
    ContentView()
        .environment(AppRouter())
}
