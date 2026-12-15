//
//  DashboardView.swift
//  ProyectoLoki (Maki Andino)
//

import SwiftUI
import Kingfisher

struct MenuItem: Identifiable, Hashable {
    let id:String
    let nombre:String
    let descripcion:String
    let icono: String
    let ruta: AppRoute?
    public init(
        nombre:String,
        descripcion:String,
        icono: String,
        ruta: AppRoute? = nil
    ){
        self.id = nombre
        self.nombre = nombre
        self.descripcion = descripcion
        self.icono = icono
        self.ruta = ruta
    }
}

extension MenuItem {
    public static let dashboardItems: [MenuItem] = [
        MenuItem(nombre: "Carta", descripcion: "Explora nuestros makis", icono: "fork.knife",
                 ruta: .tienda),
        MenuItem(nombre: "Gestión", descripcion: "Administra los productos", icono: "square.and.pencil",
                 ruta: .gestion),
        MenuItem(nombre: "Términos", descripcion: "Condiciones del servicio", icono: "doc.text",
                 ruta: .terminos)
    ]
}

struct DashboardView: View {
    @Environment(AppRouter.self) private var router

    // SUSTENTACIÓN 3 (Animación pantalla 2 - Dashboard):
    @State private var cabeceraVisible = false   // zoom de la imagen de cabecera
    @State private var tarjetasVisibles = false  // entrada escalonada de las tarjetas

    var body: some View {
        let menuItems = MenuItem.dashboardItems
        let columnas = [
            GridItem(.flexible(), spacing: 14),
            GridItem(.flexible(), spacing: 14)
        ]
        VStack{
            ZStack(alignment: .bottomLeading){
                if let url = AppConfig.urlImagen("imagenes/maki2.jpg") {
                    KFImage(url)
                        .placeholder { Color.gray.opacity(0.3) }
                        .fade(duration: 0.25)
                        .resizable()
                        .scaledToFill()
                        .frame(maxWidth: .infinity)
                        .frame(height: 300)
                        // Animación A: la foto empieza ampliada (115%) y se asienta en 100%
                        .scaleEffect(cabeceraVisible ? 1 : 1.15)
                        .clipped()
                }
                Color.black.opacity(0.4)
                Text("Menú principal").font(AppTypography.largeTitle).foregroundStyle(Color.white)
                    .padding(AppDimens.Spacing.medium)
            }
            .frame(height: 300)
            .clipped()

            LazyVGrid(columns: columnas,
                      alignment: .center,
                      spacing: 14){
                // enumerated() da el índice de cada tarjeta para calcular su retraso
                ForEach(Array(menuItems.enumerated()), id: \.element.id){ indice, item in
                    Button{
                        seleccionarOpcion(for: item)
                    } label: {
                        MenuCardView(item: item)
                    }
                    // Animación C: al presionar la tarjeta se reduce un poco (ver PressScaleButtonStyle)
                    .buttonStyle(PressScaleButtonStyle())
                    // Animación B: cada tarjeta sube 50 pt y aparece; delay = indice * 0.15 s
                    // crea el efecto "una tras otra" (escalonado)
                    .opacity(tarjetasVisibles ? 1 : 0)
                    .offset(y: tarjetasVisibles ? 0 : 50)
                    .animation(.spring(response: 0.6, dampingFraction: 0.75).delay(Double(indice) * 0.15),
                               value: tarjetasVisibles)
                }
            }//LazyVGrid
            .padding(.horizontal, 16)
            .padding(.top, 8)

            Spacer()
        }
        .ignoresSafeArea(edges: .top)
        .onAppear {
            // Al aparecer la pantalla se cambian los estados y SwiftUI dispara las animaciones
            withAnimation(.easeOut(duration: 1.2)) {
                cabeceraVisible = true
            }
            tarjetasVisibles = true   // lo anima el .animation(value:) de cada tarjeta
        }
    }

    private func seleccionarOpcion(for item: MenuItem) {
        if let destino = item.ruta {
            router.navigate(to: destino)
        }
    }
}

// Animación C: efecto "botón presionado" (escala 95% mientras el dedo está sobre la tarjeta)
struct PressScaleButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .animation(.easeOut(duration: 0.15), value: configuration.isPressed)
    }
}

struct MenuCardView: View {
    let item: MenuItem
     var body: some View {
         VStack(alignment: .leading){
             ZStack {
                 Circle().fill(.appSecondary.opacity(0.10))
                     .frame(width: 58, height: 58)
                 Image(systemName: item.icono)
                     .font(.system(size: 25, weight: .regular))
                     .foregroundStyle(.appSecondary)

             }
             Text(item.nombre).font(AppTypography.title3).foregroundStyle(.appAccent).minimumScaleFactor(0.8)
             Text(item.descripcion).font(.subheadline).foregroundStyle(.gray)
         }
         .frame(maxWidth: .infinity, minHeight: 150, alignment: .topLeading)
         .padding(18)
         .background(
            RoundedRectangle(cornerRadius: 10)
                .fill(.white)
                .shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: 5)
         )
    }
}

#Preview {
    NavigationStack { DashboardView().environment(AppRouter()) }
}
