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

            // IMAGEN GRANDE (Kingfisher): KFImage descarga y guarda en caché la foto de la BD
            if let url = AppConfig.urlImagen(producto.foto) {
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

            // SUSTENTACIÓN 1 (filaDato): cada filaDato es una fila etiqueta + valor dentro de un Grid.
            // Si el valor es nil o vacío, la fila (y su Divider) no se dibuja.
            Grid(alignment: .leading, horizontalSpacing: 10, verticalSpacing: 5) {
                filaDato(etiqueta: "Código", valor: "#\(producto.id)")
                filaDato(etiqueta: "Categoría", valor: producto.categoria)
                filaDato(etiqueta: "Stock", valor: producto.stock.map { String($0) })

                // SUSTENTACIÓN 1 (estrellas): se le pasa el promedio (0 a 5) a StarRatingView
                GridRow {
                    Text("Calificación")
                        .foregroundColor(.secondary)
                        .gridColumnAlignment(.leading)
                    let estrellas = producto.promedioEstrellas ?? 0
                    StarRatingView(rating: estrellas, totalCalificaciones: producto.totalCalificaciones ?? 0)
                }
                Divider().gridCellColumns(2)
            }

            Text("Descripción").font(AppTypography.headline)

            // SUSTENTACIÓN 1 (HTML): descripcion viene de la BD con etiquetas HTML;
            // htmlToAttributedString() (Utils/String_html.swift) la convierte en texto con formato
            Text(producto.descripcion?.htmlToAttributedString() ?? "")
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.vertical, 16)
        .padding(.horizontal, 24)
    }
}

// Fila reutilizable "etiqueta | valor" del detalle
struct filaDato: View {
    let etiqueta: String
    let valor: String?
    var body: some View {
        // Solo se dibuja si hay valor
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

// SUSTENTACIÓN 1 (estrellas): dibuja 5 estrellas; las primeras "rating" van llenas y amarillas
struct StarRatingView: View {
    let rating: Int
    let maxStars: Int = 5
    let totalCalificaciones: Int
    var body: some View {
        // Se limita el rating entre 0 y 5 para que un dato raro de la BD no rompa la vista
        let pintadas = max(0, min(rating, maxStars))
        return HStack(spacing: 2) {
            // Se recorren las posiciones 1...5
            ForEach(1...maxStars, id: \.self) { index in
                // Si la posición es menor o igual al promedio: estrella llena amarilla; si no: vacía gris
                Image(systemName: index <= pintadas ? "star.fill" : "star")
                    .foregroundColor(index <= pintadas ? .yellow : .gray)
                    .font(.caption)
            }
            // Al lado se muestra cuántas calificaciones recibió
            Text(String(totalCalificaciones))
        }
    }
}
