//
//  Categoria.swift
//  ProyectoLoki (Maki Andino)
//
//  La BD guarda la categoría como texto dentro de cada producto,
//  por eso las categorías se arman agrupando los productos (ver TiendaRepository).
//

struct Categoria: Identifiable, Hashable {
    let nombre: String
    let total: Int
    let foto: String?
    var id: String { nombre }
}
