//
//  ProductoDetalleView.swift
//  ProyectoLoki (Maki Andino)
//

import SwiftUI

struct ProductoDetalleView: View {
    let producto: Producto

    @State private var viewModel = ProductoDetalleViewModel()
    var body: some View {
        Group {
            switch viewModel.estado{
                case.loading:
                    ProgressView("Cargando producto...").scaleEffect(1.5)
                case .failed(let mensaje):
                    ContentUnavailableView {
                        Label("Error", systemImage: "exclamationmark.triangle")
                    } description: {
                        Text(mensaje)
                    }
                case .loaded(let productos):
                    ScrollView{
                        // Se busca el producto por id por si el servidor devolviera más de una fila
                        ProductoDetalleItemView(producto: productos.first(where: { $0.id == producto.id }) ?? producto)
                    }
                }
        }.navigationTitle(producto.nombre)
            .navigationBarTitleDisplayMode(.inline)
        .task{
            await viewModel.getProductoDetalle(idProducto: producto.id)
        }
    }
}
