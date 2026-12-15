//
//  LoginView.swift
//  ProyectoLoki (Maki Andino)
//

import SwiftUI

struct LoginView: View {
    var body: some View {
        VStack(spacing: AppDimens.Spacing.medium) {
            LogoMakiView()
                .frame(width: AppDimens.Size.logoMedium, height: AppDimens.Size.logoMedium)
            Text("Inicio de sesión").font(AppTypography.largeTitle)
            NavigationLink("Ingresar como visitante", value: AppRoute.dashboard)
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
        }
    }
}

#Preview {
    NavigationStack { LoginView() }
}
