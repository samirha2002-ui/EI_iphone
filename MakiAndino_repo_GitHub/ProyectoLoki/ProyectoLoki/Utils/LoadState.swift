//
//  LoadState.swift
//  ProyectoLoki
//
//  Created by David Abel Chura Olazabal on 30/09/26.
//

import Foundation

enum LoadState<Value> {//A veces lo nombran ViewState 
    case loading
    case loaded(Value)
    case failed(String)
}
