//
//  TiendaView.swift
//  ProyectoLoki (Maki Andino)
//

import SwiftUI

struct TiendaView: View {
    @State private var viewModel = TiendaViewModel()
    var body: some View {
        Group {
            switch viewModel.estado{
                case.loading:
                    ProgressView("Cargando carta...").scaleEffect(1.5)
                case .failed(let mensaje):
                    ContentUnavailableView {
                        Label("Error", systemImage: "exclamationmark.triangle")
                    } description: {
                        Text(mensaje)
                    }
                case .loaded(let categorias):
                    ScrollView{
                        LazyVStack(spacing: AppDimens.Spacing.medium){
                            ForEach(categorias) { categoria in
                                NavigationLink(destination: ProductosView(categoria: categoria)) {
                                    CategoriaCardView(categoria: categoria)
                                }
                            }
                        }
                    }
                }
        }.navigationTitle("Carta")
            .navigationBarTitleDisplayMode(.inline)
        .task{
            await viewModel.getCategorias()
        }
    }
}
