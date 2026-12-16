//
//  ProductoFormView.swift
//  ProyectoLoki (Maki Andino)
//

import SwiftUI

struct ProductoFormView: View {
    @Environment(\.dismiss) private var dismiss
    let viewModel: GestionProductosViewModel
    let producto: Producto?          
   
    @State private var nombre: String
    @State private var categoria: String
    @State private var precio: String
    @State private var descripcion: String
    @State private var listoParaGuardar: Bool   
    @State private var errorLocal: String?

    
    init(viewModel: GestionProductosViewModel, producto: Producto?) {
        self.viewModel = viewModel
        self.producto = producto
        _nombre = State(initialValue: producto?.nombre ?? "")
        _categoria = State(initialValue: producto?.categoria ?? "")
        _precio = State(initialValue: producto.map { String(format: "%.2f", $0.precio) } ?? "")
        _descripcion = State(initialValue: producto?.descripcion ?? "")
        _listoParaGuardar = State(initialValue: producto == nil)
    }

    private var esEdicion: Bool { producto != nil }

    var body: some View {
        NavigationStack {
            Form {
                Section("Datos del producto") {
                  
                    LabeledContent("ID", value: producto.map { "#\($0.id)" } ?? "Autonumérico")
                    
                    TextField("Nombre", text: $nombre)
                    TextField("Categoría (Clásicos, Calientes, Especiales)", text: $categoria)
                    TextField("Precio", text: $precio).keyboardType(.decimalPad)
                }
                Section("Descripción (admite HTML)") {
                    TextEditor(text: $descripcion).frame(minHeight: 110)
                }
            }
            .scrollContentBackground(.hidden)
            .background(AppColors.AppBackground)
            .navigationTitle(esEdicion ? "Editar producto" : "Nuevo producto")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancelar") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    if viewModel.estaGrabando || (esEdicion && !listoParaGuardar && errorLocal == nil) {
                        ProgressView()
                    } else {
                        Button("Guardar") { Task { await guardar() } }
                            .disabled(!listoParaGuardar || nombre.trimmingCharacters(in: .whitespaces).isEmpty)
                    }
                }
            }
            .alert("Error", isPresented: Binding(
                get: { errorLocal != nil },
                set: { if !$0 { errorLocal = nil } }
            )) {
                Button("Aceptar", role: .cancel) { errorLocal = nil }
            } message: {
                Text(errorLocal ?? "")
            }
            .task { await cargarDetalle() }
        }
    }

   
    private func cargarDetalle() async {
        guard let producto, !listoParaGuardar else { return }
        do {
            let lista = try await TiendaRepository.shared.fetchProductodetalle(idProducto: producto.id)
            if let actual = lista.first(where: { $0.id == producto.id }) {
                nombre = actual.nombre
                categoria = actual.categoria ?? ""
                precio = String(format: "%.2f", actual.precio)
                descripcion = actual.descripcion ?? ""
                listoParaGuardar = true
            } else {
                errorLocal = "No se encontró el producto en el servidor"
            }
        } catch {
            errorLocal = "No se pudo leer el producto del servidor"
        }
    }


    private func guardar() async {

        guard let precioValor = Double(precio.replacingOccurrences(of: ",", with: ".")) else {
            errorLocal = "Ingresa un precio válido"
            return
        }
        let ok: Bool
        if let producto {
          
            ok = await viewModel.updateProducto(id: producto.id, nombre: nombre, descripcion: descripcion,
                categoria: categoria, precio: precioValor)
        } else {
      
            ok = await viewModel.insertProducto(nombre: nombre, descripcion: descripcion,
                categoria: categoria, precio: precioValor)
        }
        if ok {
            dismiss()      
        } else {
            errorLocal = viewModel.errorMessage ?? "Ocurrió un error"
        }
    }
}
