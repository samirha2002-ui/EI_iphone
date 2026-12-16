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
    @State private var descripcion: String
    @State private var listoParaGuardar: Bool   // en actualizar, true cuando ya se leyó el detalle del backend
    @State private var errorLocal: String?

    // SUSTENTACIÓN 2 (Actualizar, paso 3a): si llega un producto, los campos se inicializan
    // con los datos que trae la lista (leída del backend)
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
                    // Campo 1: ID autonumérico (solo lectura; lo genera la base de datos)
                    LabeledContent("ID", value: producto.map { "#\($0.id)" } ?? "Autonumérico")
                    // Campos 2 a 4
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

    // SUSTENTACIÓN 2 (Actualizar, paso 3b): al abrir el formulario se LEE de nuevo el producto
    // desde el backend (productos.php?idproducto=N) para traer la descripción HTML completa
    // y mostrar en pantalla los datos reales antes de modificarlos.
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

    // SUSTENTACIÓN 2 (Actualizar, paso 4): valida los campos y, según el modo,
    // llama a insertProducto o a updateProducto del ViewModel (que hace el POST al servidor)
    private func guardar() async {
        // El texto del precio se convierte a número; si no es válido se avisa y no se envía nada
        guard let precioValor = Double(precio.replacingOccurrences(of: ",", with: ".")) else {
            errorLocal = "Ingresa un precio válido"
            return
        }
        let ok: Bool
        if let producto {
            // ACTUALIZAR: se envía el id original + los valores editados
            ok = await viewModel.updateProducto(id: producto.id, nombre: nombre, descripcion: descripcion,
                categoria: categoria, precio: precioValor)
        } else {
            // INSERTAR: sin id, la BD lo genera (autonumérico)
            ok = await viewModel.insertProducto(nombre: nombre, descripcion: descripcion,
                categoria: categoria, precio: precioValor)
        }
        if ok {
            dismiss()      // cierra el formulario; la lista ya se recargó con los cambios
        } else {
            errorLocal = viewModel.errorMessage ?? "Ocurrió un error"
        }
    }
}
