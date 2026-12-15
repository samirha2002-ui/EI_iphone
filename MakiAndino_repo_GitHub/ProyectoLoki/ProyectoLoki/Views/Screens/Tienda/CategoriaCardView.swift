//
//  CategoriaCardView.swift
//  ProyectoLoki (Maki Andino)
//

import SwiftUI
import Kingfisher

struct CategoriaCardView: View {
    let categoria: Categoria
    var body: some View {
        GeometryReader { proxy in
            ZStack(alignment: .bottomLeading) {
                // Imagen de fondo con Kingfisher
                if let url = AppConfig.urlImagen(categoria.foto) {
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
                        .frame(width: proxy.size.width, height: proxy.size.height)
                        .clipped()
                }

                // Gradiente vertical para mejorar contraste del texto
                LinearGradient(
                    colors: [
                        .clear,
                        .black.opacity(0.3),
                        .black.opacity(0.85)
                    ],
                    startPoint: .center,
                    endPoint: .bottom
                )

                VStack(alignment: .leading, spacing: 6) {
                    Text(categoria.nombre)
                        .font(AppTypography.title)
                        .bold()
                        .foregroundColor(.white)

                    Text("\(categoria.total) productos")
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.85))
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 60)
            }
            .frame(width: proxy.size.width, height: proxy.size.height)
            .cornerRadius(10)
            .padding(.vertical, 8)
            .padding(.horizontal, 16)
        }
        .frame(height: 200)
    }
}
