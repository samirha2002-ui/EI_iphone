//
//  ProductoDetalleItemView.swift
//  ProyectoLoki (Maki Andino)
//

import SwiftUI
import Kingfisher

struct ProductoDetalleItemView: View {
    let producto: Producto
    var body: some View {
        VStack(alignment: .center, spacing: 12) {

            if let url = AppConfig.urlImagen(producto.imagenGrande ?? producto.imagenChica) {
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
                    .frame(height: 320)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            }

            Text(producto.nombre)
                .font(AppTypography.title)
                .multilineTextAlignment(.center)

            Text(producto.precio.comoPrecio)
                .font(AppTypography.title2)
                .foregroundStyle(AppColors.AppAccent)

            
            Grid(alignment: .leading, horizontalSpacing: 10, verticalSpacing: 5) {
                filaDato(etiqueta: "Código", valor: "#\(producto.id)")
                filaDato(etiqueta: "Categoría", valor: producto.categoria)

                GridRow {
                    Text("Calificación")
                        .foregroundColor(.secondary)
                        .gridColumnAlignment(.leading)
                    let estrellas = producto.promedioEstrellas ?? 0.0
                    StarRatingView(rating: estrellas, totalCalificaciones: producto.totalCalificaciones ?? 0)
                }
                Divider().gridCellColumns(2)
            }

            Text("Descripción").font(AppTypography.headline)

            Text(producto.descripcion?.htmlToAttributedString() ?? "")
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.vertical, 16)
        .padding(.horizontal, 24)
    }
}


struct filaDato: View {
    let etiqueta: String
    let valor: String?
    var body: some View {
       
        if let valor = valor, !valor.isEmpty {
            GridRow {
                Text(etiqueta)
                    .foregroundColor(.secondary)
                    .gridColumnAlignment(.leading)
                Text(valor)
                    .foregroundColor(.primary)
                    .fontWeight(.medium)
            }
            Divider().gridCellColumns(2)
        }
    }
}


struct StarRatingView: View {
    let rating: Double
    let maxStars: Int = 5
    let totalCalificaciones: Int
    var body: some View {

        let valor = max(0, min(rating, Double(maxStars)))
        return HStack(spacing: 2) {
           
            ForEach(1...maxStars, id: \.self) { index in
                Image(systemName: nombreEstrella(posicion: index, valor: valor))
                    .foregroundColor(valor >= Double(index) - 0.5 ? .yellow : .gray)
                    .font(.caption)
            }
          
            Text(String(format: "%.1f", valor) + " (\(totalCalificaciones))")
        }
    }

  
    private func nombreEstrella(posicion: Int, valor: Double) -> String {
        if valor >= Double(posicion) { return "star.fill" }
        if valor >= Double(posicion) - 0.5 { return "star.leadinghalf.filled" }
        return "star"
    }
}
