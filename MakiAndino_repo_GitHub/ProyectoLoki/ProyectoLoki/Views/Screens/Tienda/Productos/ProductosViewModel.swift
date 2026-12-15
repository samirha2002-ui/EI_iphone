//
//  ProductosViewModel.swift
//  ProyectoLoki (Maki Andino)
//

import Foundation
@Observable
class ProductosViewModel {
    private(set) var estado: LoadState<[Producto]> = .loading

    private let repository: TiendaRepository

    init(_repository: TiendaRepository = TiendaRepository()){
        self.repository = _repository
    }

    func getProductos(categoria: String) async {
        estado = .loading
        do{
            estado = .loaded(try await repository.fetchProductos(categoria: categoria))
        } catch {
            if Task.isCancelled { return }
            estado = .failed("Error al cargar los datos")
        }
    }
}
