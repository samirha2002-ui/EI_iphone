//
//  EmpezarView.swift
//  ProyectoLoki (Maki Andino)
//

import SwiftUI
import Kingfisher

struct EmpezarView: View {
    var body: some View {
        VStack(spacing: 16){
            ZStack{
                GeometryReader{ proxy in
                    if let url = AppConfig.urlImagen("imagenes/maki1.jpg") {
                        KFImage(url)
                            .placeholder { Color.gray.opacity(0.3) }
                            .fade(duration: 0.25)
                            .resizable()
                            .scaledToFill()
                            .frame(width: proxy.size.width, height: proxy.size.height)
                            .clipped()
                    }
                    Color.black.opacity(0.4)
                    Text("Primeros pasos").font(AppTypography.largeTitle).foregroundStyle(Color.white)
                        .padding(AppDimens.Spacing.medium)
                        .frame(maxWidth: .infinity,
                               maxHeight: .infinity,
                               alignment: .bottomTrailing)
                }
            }.frame(height: 560)
            VStack{
                Text("Descubre nuestra carta de makis, consulta el detalle de cada producto y administra el inventario desde tu iPhone.")
                Spacer()
                HStack {
                    NavigationLink("Términos", value: AppRoute.terminos).buttonStyle(.bordered)
                        .controlSize(.large)
                    Spacer()
                    NavigationLink("Inicio", value: AppRoute.login).buttonStyle(.borderedProminent)
                        .controlSize(.large)
                }
            }.padding(AppDimens.Spacing.large)
        }
        .ignoresSafeArea()
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Empezar")
                    .font(AppTypography.title)
                    .foregroundStyle(Color.white)
            }
        }
    }
}

#Preview {
    NavigationStack { EmpezarView() }
}
