//
//  GestionProductosView.swift
//  ProyectoLoki (Maki Andino)
//

import SwiftUI

struct GestionProductosView: View {
    @State private var viewModel = GestionProductosViewModel()
    @State private var mostrarFormulario: Bool = AppRouter.bandera("-formulario")   // true -> hoja de INSERTAR
    @State private var productoEditar: Producto?         // != nil -> hoja de ACTUALIZAR
    @State private var productoEliminar: Producto?       // != nil -> alerta de ELIMINAR
    var body: some View {

        contenidoPrincipal
            .navigationTitle("Gestión de productos")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar{
                ToolbarItem(placement: .topBarTrailing){
                    Button{
                        mostrarFormulario = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            // INSERTAR: formulario vacío (producto = nil)
            .sheet(isPresented: $mostrarFormulario) {
                ProductoFormView(viewModel: viewModel, producto: nil)
            }
            // SUSTENTACIÓN 2 (Actualizar, paso 3): al asignar productoEditar se abre el mismo formulario,
            // pero recibiendo el producto leído del backend para mostrarlo en pantalla
            .sheet(item: $productoEditar){ producto in
                ProductoFormView(viewModel: viewModel, producto: producto)
            }
            // ELIMINAR: alerta de confirmación
            .alert(
                "Eliminar producto",
                isPresented: Binding(
                    get: { productoEliminar != nil },
                    set: { if !$0 { productoEliminar = nil }}
                ),
                presenting: productoEliminar
            ){ producto in
                Button("Cancelar", role: .cancel){
                    productoEliminar = nil
                }
                Button("Eliminar", role: .destructive){
                    Task {
                        await viewModel.deleteProducto(id: producto.id)
                        productoEliminar = nil
                    }
                }
            } message: { producto in
                Text("¿Desea eliminar el producto \(producto.nombre)?")
            }
            .task{
                await viewModel.getProductos()
                // Solo evidencias (GitHub Actions): abre la edición del primer producto
                if AppRouter.bandera("-editar"), case .loaded(let productos) = viewModel.estado {
                    productoEditar = productos.first
                }
            }
    }

    @ViewBuilder
    private var contenidoPrincipal: some View{
        switch viewModel.estado{
        case.loading:
            ProgressView("Cargando productos...").scaleEffect(1.5)
        case .failed(let mensaje):
            ContentUnavailableView("Error", systemImage: "exclamationmark.triangle",
                                   description: Text(mensaje))
        case .loaded(let productos): listaProductos(productos: productos)
        }
    }

    private func listaProductos(productos: [Producto]) -> some View{
        List(productos) { producto in
            GestionProductoCardView(producto: producto)
                .listRowSeparator(.hidden)
                // Deslizar a la izquierda muestra Eliminar y Editar
                .swipeActions(edge: .trailing, allowsFullSwipe: false){
                    Button(role: .destructive) {
                        productoEliminar = producto
                    } label: {
                        Label("Eliminar", systemImage: "trash")
                    }
                    // SUSTENTACIÓN 2 (Actualizar, paso 2): el usuario toca Editar y se guarda el producto elegido
                    Button {
                        productoEditar = producto
                    } label: {
                        Label("Editar", systemImage: "pencil")
                    }
                    .tint(AppColors.AppSecondary)
                }
        }
        .listStyle(.plain)
        .refreshable { await viewModel.getProductos(mostrarCarga: false) }
    }
}
