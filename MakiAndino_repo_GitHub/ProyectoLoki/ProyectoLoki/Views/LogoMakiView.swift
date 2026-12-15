//
//  LogoMakiView.swift
//  ProyectoLoki (Maki Andino)
//
//  Isotipo dibujado con SF Symbols. Para usar tu logo propio, agrega la imagen al
//  Assets y reemplaza el contenido de este body por Image("tu_logo").
//

import SwiftUI

struct LogoMakiView: View {
    var body: some View {
        ZStack {
            Circle().fill(AppColors.AppAccent)
            Circle().stroke(Color.white.opacity(0.6), lineWidth: 4).padding(14)
            Image(systemName: "fork.knife")
                .font(.system(size: 64, weight: .bold))
                .foregroundStyle(.white)
        }
    }
}

#Preview {
    LogoMakiView().frame(width: 180, height: 180)
}
