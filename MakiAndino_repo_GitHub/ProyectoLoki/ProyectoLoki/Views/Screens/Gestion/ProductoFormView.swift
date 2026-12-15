//
//  ProductoFormView.swift
//  ProyectoLoki (Maki Andino)
//
//  Un solo formulario para INSERTAR (producto == nil) y ACTUALIZAR (producto != nil).
//

import SwiftUI

struct ProductoFormView: View {
    @Environment(\.dismiss) private var dismiss
    let viewModel: GestionProductosViewModel
    let producto: Producto?          // nil = insertar, con valor = actualizar

    // Campos del formulario (se escriben como texto y se convierten al guardar)
    @State private var nombre: String
    @State private var categoria: String
    @State private var precio: String
    @State private var stock: String
    @State private var descripcion: String
    @State private var errorLocal: String?

    // SUSTENTACIÓN 2 (Actualizar, paso 3): si llega un producto, los campos se inicializan
    // con sus valores; así el formulario MUESTRA lo que se leyó del backend antes de modificarlo
    init(viewModel: GestionProductosViewModel, producto: Producto?) {
        self.viewModel = viewModel
        self.producto = producto
        _nombre = State(initialValue: producto?.nombre ?? "")
        _categoria = State(initialValue: producto?.categoria ?? "")
        _precio = State(initialValue: producto.map { String(format: "%.2f", $0.precio) } ?? "")
        _stock = State(initialValue: producto?.stock.map { String($0) } ?? "")
        _descripcion = State(initialValue: producto?.descripcion ?? "")
    }

    private var esEdicion: Bool { producto != nil }

    var body: some View {
        NavigationStack {
            Form {
                Section("Datos del producto") {
                    // Campo 1: ID autonumérico (solo lectura; lo genera la base de datos)
                    LabeledContent("ID", value: producto.map { "#\($0.id)" } ?? "Autonumérico")
                    // Campos 2 a 5
                    TextField("Nombre", text: $nombre)
                    TextField("Categoría (Clásicos, Calientes, Especiales)", text: $categoria)
                    TextField("Precio", text: $precio).keyboardType(.decimalPad)
                    TextField("Stock", text: $stock).keyboardType(.numberPad)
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
                    if viewModel.estaGrabando {
                        ProgressView()
                    } else {
                        Button("Guardar") { Task { await guardar() } }
                            .disabled(nombre.trimmingCharacters(in: .whitespaces).isEmpty)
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
        }
    }

    // SUSTENTACIÓN 2 (Actualizar, pasos 3 y 4): valida los campos y, según el modo,
    // llama a insertProducto o a updateProducto del ViewModel (que hace el POST al servidor)
    private func guardar() async {
        // Los textos se convierten a número; si no son válidos se avisa y no se envía nada
        guard let precioValor = Double(precio.replacingOccurrences(of: ",", with: ".")),
              let stockValor = Int(stock) else {
            errorLocal = "Ingresa un precio y un stock válidos"
            return
        }
        let ok: Bool
        if let producto {
            // ACTUALIZAR: se envía el id original + los valores editados (la foto no cambia)
            ok = await viewModel.updateProducto(id: producto.id, nombre: nombre, descripcion: descripcion,
                categoria: categoria, precio: precioValor, stock: stockValor,
                foto: producto.foto ?? "imagenes/nofoto.jpg")
        } else {
            // INSERTAR: sin id, la BD lo genera (autonumérico)
            ok = await viewModel.insertProducto(nombre: nombre, descripcion: descripcion,
                categoria: categoria, precio: precioValor, stock: stockValor,
                foto: "imagenes/nofoto.jpg")
        }
        if ok {
            dismiss()      // cierra el formulario; la lista ya se recargó con los cambios
        } else {
            errorLocal = viewModel.errorMessage ?? "Ocurrió un error"
        }
    }
}
