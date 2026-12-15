//
//  ProductosView.swift
//  ProyectoLoki (Maki Andino)
//

import SwiftUI

struct ProductosView: View {
    let categoria: Categoria
    @State private var viewModel = ProductosViewModel()
    var body: some View {
        Group {
            switch viewModel.estado{
                case.loading:
                    ProgressView("Cargando productos...").scaleEffect(1.5)
                case .failed(let mensaje):
                    ContentUnavailableView {
                        Label("Error", systemImage: "exclamationmark.triangle")
                    } description: {
                        Text(mensaje)
                    }
                case .loaded(let productos):
                    ScrollView{
                        LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 2), spacing: 16){
                            ForEach(productos) { producto in
                                NavigationLink(destination: ProductoDetalleView(producto: producto)) {
                                    ProductoCardView(producto: producto)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                }
        }.navigationTitle(categoria.nombre)
            .navigationBarTitleDisplayMode(.inline)
        .task{
            await viewModel.getProductos(categoria: categoria.nombre)
        }
    }
}
