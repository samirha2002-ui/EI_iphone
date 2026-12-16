//
//  ProductoCardView.swift
//  ProyectoLoki (Maki Andino)
//

import SwiftUI
import Kingfisher

struct ProductoCardView: View {
    let producto: Producto
    var body: some View {
        VStack(alignment: .center, spacing: 6) {
            if let url = AppConfig.urlImagen(producto.imagenChica) {
                KFImage(url)
                    .placeholder {
                        Color.gray.opacity(0.3)
                            .overlay {
                                ProgressView()
                            }
                    }
                    .fade(duration: 0.25)
                    .resizable()
                    .scaledToFill()
                    .frame(maxWidth: .infinity)
                    .frame(height: 130)
                    .clipped()
            }

            Text(producto.nombre)
                .font(AppTypography.title3)
                .foregroundStyle(.black)
                .multilineTextAlignment(.center)

            Text(producto.precio.comoPrecio)
                .foregroundStyle(AppColors.AppAccent)
                .padding(.bottom, 8)
        }
        .background(Color.white)
        .cornerRadius(10)
        .padding(.vertical, 8)
        .padding(.horizontal, 16)
        .shadow(color: Color.black.opacity(0.1), radius: 6, x: 0, y: 3)
    }
}
