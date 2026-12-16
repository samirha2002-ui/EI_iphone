//
//  TerminosView.swift
//  ProyectoLoki (Maki Andino)
//

import SwiftUI

struct TerminosView: View {
    @Environment(\.dismiss) var dismiss
    var body: some View {
        ScrollView {
            VStack(spacing: 16){
                Text("Términos del servicio").font(AppTypography.largeTitle)
                Text("""
                    Maki Andino es una aplicación académica que muestra una carta de makis y permite gestionar su inventario.

                    Los precios, imágenes y descripciones provienen de un servicio web propio y pueden cambiar sin previo aviso.

                    Al usar la aplicación aceptas que los datos ingresados en la gestión de productos se almacenan en el servidor del proyecto.
                    """)
                Button("Cerrar"){
                    dismiss()
                }.buttonStyle(.borderedProminent)
                    .padding(.horizontal,32)
            }.padding()
        }
    }
}

#Preview {
    TerminosView()
}
