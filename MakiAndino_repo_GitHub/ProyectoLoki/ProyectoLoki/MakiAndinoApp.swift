//
//  MakiAndinoApp.swift
//  ProyectoLoki (Maki Andino)
//

import SwiftUI

@main
struct MakiAndinoApp: App {
    @State private var router = AppRouter.paraEvidencias()
    var body: some Scene {
        WindowGroup {
            ContentView()
                .font(AppTypography.body)
                .environment(router)
                .preferredColorScheme(.light) // la paleta crema/roja está pensada para modo claro
        }
    }
}
