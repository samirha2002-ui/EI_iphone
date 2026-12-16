//
//  TiendaViewModel.swift
//  ProyectoLoki (Maki Andino)
//

import Foundation
@Observable
class TiendaViewModel {
    private(set) var estado: LoadState<[Categoria]> = .loading

    private let repository: TiendaRepository

    init(_repository: TiendaRepository = TiendaRepository()){
        self.repository = _repository
    }

    func getCategorias() async {
        estado = .loading
        do{
            estado = .loaded(try await repository.listCategorias())
        } catch {
            if Task.isCancelled { return }
            estado = .failed("Error al cargar los datos")
        }
    }
}
