//
//  GestionProductoCardView.swift
//  ProyectoLoki (Maki Andino)
//

import SwiftUI

struct GestionProductoCardView: View {
    let producto: Producto
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(producto.nombre).font(AppTypography.headline)
                    .foregroundStyle(.primary)
                Spacer()
                // El ID autonumérico es el primer campo del registro
                Text("#\(producto.id)").font(.caption)
                    .foregroundStyle(.secondary)
            }

            Text("\(producto.categoria ?? "Sin categoría") · Stock: \(producto.stock ?? 0)")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Text(producto.precio.comoPrecio)
                .font(AppTypography.title3)
                .foregroundStyle(AppColors.AppAccent)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .shadow(color: .black.opacity(0.1), radius: 4, x: 0, y: 3)
    }
}
