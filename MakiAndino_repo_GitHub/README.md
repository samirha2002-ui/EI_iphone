# Maki Andino – Evaluación Integral iPhone (2026-20)

Proyecto SwiftUI basado en ProyectoLoki (arquitectura: Views / ViewModels `@Observable` / Repositories / ApiClient / Kingfisher).
Abrir `ProyectoLoki/ProyectoLoki.xcodeproj` en Xcode, elegir tu Team en *Signing & Capabilities* y ejecutar.
Kingfisher se descarga solo por Swift Package Manager (File ▸ Packages ▸ Resolve Package Versions si hace falta).

## Contrato del backend (https://samirha.alwaysdata.net/pa4/)
Todo se centraliza en `Utils/Constants.swift` (enum `Endpoint`) y en los modelos/repositorios.

| Operación | Método | Recurso | Parámetros |
|---|---|---|---|
| Listar | GET | `productos.php` | – |
| Detalle | GET | `productos.php?idproducto=N` | idproducto |
| Insertar | POST (form) | `productosinsert.php` | nombre, descripcion, categoria, precio, stock, foto |
| Actualizar | POST (form) | `productosupdate.php` | idproducto, nombre, descripcion, categoria, precio, stock, foto |
| Eliminar | POST (form) | `productosdelete.php` | idproducto |

JSON esperado por producto: `idproducto, nombre, descripcion (HTML), categoria, precio, stock, foto, promedioestrellas, totalcalificaciones`.

## Dónde está cada punto de la sustentación (busca `SUSTENTACIÓN`)
1. Estrellas / HTML / filaDato → `Views/Screens/Tienda/ProductoDetalle/ProductoDetalleItemView.swift` y `Utils/String_html.swift`
2. Actualizar → `GestionProductosView.swift` (leer/tocar Editar) → `ProductoFormView.swift` (mostrar/guardar) → `GestionProductosViewModel.swift` → `GestionProductosRepository.swift` → `ApiClient.postForm`
3. Animaciones → `Views/BienvenidaView.swift` y `Views/DashboardView.swift`

## Evidencias con GitHub Actions
Pestaña **Actions ▸ iOS - Compilar y capturas de evidencia ▸ Run workflow**. Al terminar, descarga el artefacto **evidencias-ios**
(capturas `.png` + `build.log`). Los argumentos `-ruta`, `-formulario` y `-editar` (archivo `Utils/EvidenciaLaunch.swift`)
solo existen en Debug y sirven para abrir cada pantalla sin tocar el simulador.
