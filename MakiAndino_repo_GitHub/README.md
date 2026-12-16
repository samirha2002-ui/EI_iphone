# Maki Andino – Evaluación Integral iPhone (2026-20)

Proyecto SwiftUI basado en ProyectoLoki (arquitectura: Views / ViewModels `@Observable` / Repositories / ApiClient / Kingfisher).
Abrir `ProyectoLoki/ProyectoLoki.xcodeproj` en Xcode, elegir tu Team en *Signing & Capabilities* y ejecutar.
Kingfisher se descarga solo por Swift Package Manager (File ▸ Packages ▸ Resolve Package Versions si hace falta).

## Servicios web (https://samirha.alwaysdata.net/pa4/)
| Operación | Método | Recurso | Parámetros |
|---|---|---|---|
| Listar | GET | `productos.php` | – |
| Detalle | GET | `productos.php?idproducto=N` | idproducto |
| Insertar | POST (form) | `productosinsert.php` | nombre, precio, categoria, descripcion |
| Actualizar | POST (form) | `productosupdate.php` | idproducto, nombre, precio, categoria, descripcion |
| Eliminar | POST (form) | `productosdelete.php` | idproducto |
| Ordenar / paginar / buscar | GET | `productos_listar.php` | pagina, limite, columna_orden (idproducto, nombre, precio, categoria, promedioestrellas), tipo_orden (asc/desc), texto_buscar |

Ejemplo: `productos_listar.php?pagina=1&limite=3&columna_orden=precio&tipo_orden=desc&texto_buscar=maki`

## Dónde está cada punto de la sustentación (busca `SUSTENTACIÓN`)
1. Estrellas / HTML / filaDato → `Views/Screens/Tienda/ProductoDetalle/ProductoDetalleItemView.swift` y `Utils/String_html.swift`
2. Actualizar → `GestionProductosView.swift` (leer/tocar Editar) → `ProductoFormView.swift` (mostrar/guardar) → `GestionProductosViewModel.swift` → `GestionProductosRepository.swift` → `ApiClient.postForm`
3. Animaciones → `Views/BienvenidaView.swift` y `Views/DashboardView.swift`

## Evidencias con GitHub Actions
Pestaña **Actions ▸ iOS - Compilar y capturas de evidencia ▸ Run workflow**. Al terminar, descarga el artefacto **evidencias-ios**
(capturas `.png` + `build.log`). Los argumentos `-ruta`, `-formulario` y `-editar` (archivo `Utils/EvidenciaLaunch.swift`)
solo existen en Debug y sirven para abrir cada pantalla sin tocar el simulador.
