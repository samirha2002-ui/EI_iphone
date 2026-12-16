//
//  ProductoDetalleViewModel.swift
//  ProyectoLoki (Maki Andino)
//

import Foundation
@Observable
class ProductoDetalleViewModel {
    private(set) var estado: LoadState<[Producto]> = .loading

    private let repository: TiendaRepository

    init(_repository: TiendaRepository = TiendaRepository()){
        self.repository = _repository
    }

    func getProductoDetalle(idProducto: Int) async {
        estado = .loading
        do{
            estado = .loaded(try await repository.fetchProductodetalle(idProducto: idProducto))
        } catch {
            if Task.isCancelled { return }
            estado = .failed("Error al cargar los datos")
        }
    }
}
