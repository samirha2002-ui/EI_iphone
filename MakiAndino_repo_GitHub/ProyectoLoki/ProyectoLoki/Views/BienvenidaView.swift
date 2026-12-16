//
//  BienvenidaView.swift
//  ProyectoLoki (Maki Andino)
//

import SwiftUI

struct BienvenidaView: View {
    // SUSTENTACIÓN 3 (Animación pantalla 1 - Bienvenida):
    // tres estados @State que arrancan en "false" y se cambian con withAnimation;
    // SwiftUI interpola (anima) la diferencia entre el valor inicial y el final.
    @State private var logoVisible = false   // entrada del logo (zoom + giro + aparición)
    @State private var textoVisible = false  // entrada de los textos (deslizan + aparecen)
    @State private var latido = false        // el logo "late" en bucle infinito

    var body: some View {
        VStack {
            VStack(spacing: 4) {
                Text("Bienvenido a Maki Andino")
                    .font(AppTypography.title2)
                    .fontWeight(.semibold)
                Text("Sabores de Japón con alma andina")
                    .foregroundStyle(.secondary)
            }
            // Los textos bajan desde arriba mientras aparecen
            .opacity(textoVisible ? 1 : 0)
            .offset(y: textoVisible ? 0 : -30)

            Spacer()

            LogoMakiView()
                .frame(width: AppDimens.Size.logoLarge, height: AppDimens.Size.logoLarge)
                // Animación A: el logo crece de 30% a 100%, gira desde -30° y aparece
                .scaleEffect(logoVisible ? 1 : 0.3)
                .rotationEffect(.degrees(logoVisible ? 0 : -30))
                .opacity(logoVisible ? 1 : 0)
                // Animación B: pulso continuo entre 100% y 106%
                .scaleEffect(latido ? 1.06 : 1.0)

            Text("Hola").font(AppTypography.largeDisplay).tracking(-3)
                .foregroundStyle(AppColors.AppAccent)
                .opacity(textoVisible ? 1 : 0)
                .offset(y: textoVisible ? 0 : 40)

            NavigationLink(value: AppRoute.empezar) {
                Text("Empezar").frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .padding(.horizontal, AppDimens.Spacing.large)
            .opacity(textoVisible ? 1 : 0)
            .offset(y: textoVisible ? 0 : 40)

            Spacer()
            Text("© 2026 Maki Andino")
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
        .padding()
        .task {
            // Animación A: resorte (spring) para el logo; "dampingFraction" bajo = rebota más
            withAnimation(.spring(response: 0.9, dampingFraction: 0.55)) {
                logoVisible = true
            }
            // Textos: easeOut con 0.5 s de retraso para que entren después del logo
            withAnimation(.easeOut(duration: 0.8).delay(0.5)) {
                textoVisible = true
            }
            // Animación B: tras 1.2 s empieza el pulso; repeatForever + autoreverses = ida y vuelta infinito
            try? await Task.sleep(for: .seconds(1.2))
            guard !Task.isCancelled else { return }
            withAnimation(.easeInOut(duration: 1.0).repeatForever(autoreverses: true)) {
                latido = true
            }
        }
    }
}

#Preview {
    NavigationStack { BienvenidaView() }
}
