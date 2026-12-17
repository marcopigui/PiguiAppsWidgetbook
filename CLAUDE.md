# CLAUDE.md — PiguiAppsWidgetbook

## 1. Descripción del proyecto

PiguiAppsWidgetbook es una biblioteca Flutter de componentes y pantallas reutilizables, basada principalmente en las implementaciones visuales existentes de Pigui Rewards.

Su objetivo es extraer, adaptar y organizar componentes existentes para utilizarlos como base visual compartida en:

- Pigui Rewards.
- Pigui Business.
- Pigui Scan.

Pigui Rewards es la aplicación de referencia principal.

El propósito no es crear diseños nuevos desde cero, sino conservar la estructura, los estilos y los comportamientos visuales de las implementaciones originales y convertirlos en elementos reutilizables.

La biblioteca deberá permitir visualizar los componentes con las identidades visuales de los tres productos.

## 2. Aplicaciones de referencia

Los repositorios originales son exclusivamente fuentes de consulta.

| Aplicación | Ruta | Color principal |
|---|---|---|
| Rewards | `/Users/tonyrios/Pigui/app-pigui-b2c` | `#F05A28` |
| Business | `/Users/tonyrios/Pigui/business-web-vacio` | `#1C2B4C` |
| Scan | `/Users/tonyrios/Pigui/app-pigui-scanapp` | `#3FA7A8` |

### Reglas

- Pigui Rewards es la referencia principal para extraer componentes y pantallas.
- Pigui Scan y Pigui Business se utilizarán para validar las identidades visuales.
- Nunca modificar los repositorios originales.
- Todo el trabajo de implementación debe realizarse dentro de PiguiAppsWidgetbook.

## 3. Principios fundamentales

1. Reutilizar las implementaciones existentes de Rewards como referencia principal.
2. Conservar los layouts, espacios, animaciones y comportamientos visuales originales cuando corresponda.
3. Mantener una única implementación compartida por componente.
4. Utilizar temas configurables para representar los diferentes productos.
5. Mantener la lógica de negocio fuera de la biblioteca.
6. Priorizar implementaciones simples y mantenibles.
7. Evitar componentes duplicados por producto.
8. Mantener los ejemplos de Widgetbook separados de los componentes de producción.
9. No agregar dependencias sin justificar su necesidad.
10. Trabajar de forma incremental y esperar aprobación entre etapas.

## 4. Identidad visual y temas

La biblioteca debe soportar tres identidades visuales.

### Colores principales

- Rewards: naranja `#F05A28` (color de marca).
- Business: navy `#1C2B4C`.
- Scan: teal `#3FA7A8`.

Estos valores representan los colores principales, no la totalidad de las paletas.

### Tema Rewards (decisión aprobada)

- Base visual: flujo de entrada v63 de Rewards (`AuthTones` y `AuthText` en `pigui_auth_layout.dart`).
- Tipografía: Poppins (400, 500, 600, 700). Licencia OFL incluida en `assets/fonts/`.
- Acción principal (botones, foco de campos): `#ED6A1A`.
- `#F05A28` se conserva como color de marca, no como acción.

### Tonos de Scan y Business

- Scan: acción y color de marca teal `#3FA7A8`, con sus variantes (decisión del usuario). El repositorio de Scan está obsoleto y no se consulta más; sus tonos neutros se tomaron antes de esa decisión.

Algunos tonos de Scan y Business se derivaron de su familia de color y no aparecen en el código fuente. Están marcados como DERIVADO en `lib/brands/` y deben revisarse en pantalla antes de aprobar esos temas.

Cada tema podrá definir:

- Colores principales y secundarios.
- Fondos.
- Colores de texto.
- Bordes.
- Tipografía.
- Formas y radios.
- Estados de los componentes.

Los componentes deben consumir los valores del tema activo.

No deben incluir colores específicos de una marca directamente en su implementación.

Widgetbook debe permitir cambiar entre los tres temas sin duplicar componentes ni pantallas.

## 5. Orden obligatorio de implementación

El desarrollo debe respetar estrictamente las siguientes etapas.

### Etapa 0 — Fundamentos del proyecto

- Definir y mantener este CLAUDE.md.
- Establecer las convenciones del proyecto.
- Definir la arquitectura.
- Establecer las responsabilidades de los componentes y de Widgetbook.

### Etapa 1 — Componentes fundamentales

Implementar en este orden:

1. Temas y colores.
2. Tipografía.
3. TextFields.
4. Botones.

Estos componentes serán la base de las pantallas posteriores.

Antes de implementar cada elemento, revisar su correspondiente implementación en Pigui Rewards.

### Etapa 2 — Pantalla de permisos

Extraer la pantalla de permisos de Pigui Rewards.

Conservar:

- Estructura visual.
- Distribución.
- Colores.
- Iconografía.
- Animaciones.
- Estados visuales.
- Transiciones.

Las solicitudes reales de permisos del sistema operativo deben permanecer fuera de la biblioteca.

Widgetbook podrá utilizar estados simulados para visualizar y probar la pantalla.

### Etapa 3 — Login

Extraer la estructura de Login de Pigui Rewards.

Conservar su organización visual y utilizar los componentes fundamentales desarrollados previamente.

El tema activo debe permitir cambiar la identidad visual de la pantalla sin duplicar su implementación.

La autenticación y las llamadas a servicios deben permanecer fuera de la biblioteca.

### Etapa 4 — Registro

Extraer la estructura de Registro de Pigui Rewards.

Conservar:

- Imagen.
- Título.
- Indicador de progreso.
- Distribución del contenido.
- Estructura de los pasos.
- Acciones.
- Navegación visual.

El contenido de cada paso debe poder personalizarse.

Las aplicaciones consumidoras podrán proporcionar sus propios campos, widgets, validaciones y acciones.

Business tiene particularidades en su proceso de registro, incluida una verificación de seguridad adicional. Esta lógica debe permanecer en Business, pero la estructura compartida debe permitir representar contenido personalizado.

PiguiAppsWidgetbook no debe contener servicios, autenticación ni llamadas al backend.

### Etapa 5 — Splash Screen

Extraer el Splash Screen de Pigui Rewards.

Conservar:

- Estructura visual.
- Video original.
- Animaciones.
- Transiciones.
- Tiempos de ejecución.
- Comportamiento visual.

Se permite utilizar `video_player` para reproducir el video original.

Antes de implementar, revisar qué elementos visuales pueden configurarse y cuáles están integrados directamente en el recurso audiovisual.

Decisiones aprobadas para esta etapa:

- Ancho del logo: 184 dp.
- Widgetbook muestra solo el caso "default" y la comparación entre marcas. Se eliminan los casos "intro slot" y "reduced motion".
- Subtítulo de Scan (etiqueta bajo el logo del splash): "Scan App". Se añadirá a la configuración de marca de Scan al implementar la Etapa 5.

No trasladar la inicialización de servicios, autenticación, navegación ni lógica de arranque de las aplicaciones a la biblioteca.

## 6. Arquitectura y responsabilidades

### Componentes y Design System

Contiene:

- Componentes reutilizables.
- Temas.
- Colores y tokens.
- Tipografía.
- Layouts compartidos.
- Animaciones visuales reutilizables.

### Widgetbook

Contiene:

- Casos de uso de componentes.
- Ejemplos de pantallas.
- Datos ficticios.
- Selector de temas.
- Configuración de viewports.
- Escenarios de revisión visual.

Widgetbook no debe ser una dependencia de los componentes de producción.

### Aplicaciones consumidoras

Son responsables de:

- Backend y API.
- Servicios.
- Autenticación.
- Navegación.
- Estados de negocio.
- Validaciones.
- Solicitudes reales de permisos.
- Procesos particulares de cada producto.
- Datos reales.

## 7. Reglas para construir componentes

Los componentes deben:

- Utilizar la implementación de Rewards como referencia.
- Conservar su estructura visual cuando corresponda.
- Consumir los valores del tema activo.
- Permitir configurar su contenido cuando sea necesario.
- Exponer callbacks para las interacciones.
- Permitir contenido personalizado mediante slots o builders cuando exista un caso real.
- Mantenerse independientes de los servicios y procesos de las aplicaciones.

Utilizar parámetros para valores sencillos y callbacks para eventos.

Utilizar slots o builders cuando la aplicación consumidora necesite proporcionar una sección completa de interfaz.

No crear abstracciones genéricas sin un caso concreto de reutilización.

## 8. Widgetbook

Widgetbook debe permitir:

- Seleccionar el tema Rewards.
- Seleccionar el tema Business.
- Seleccionar el tema Scan.
- Navegar entre componentes y pantallas.
- Revisar variantes y estados.
- Mostrar ejemplos de uso.
- Visualizar tamaños de dispositivos móviles.
- Visualizar tamaños de navegadores Web.
- Comparar la misma implementación con los diferentes temas.

El selector de producto debe actualizar el tema activo.

Los datos de demostración deben permanecer dentro de los casos de uso de Widgetbook.

No implementar soporte para plataformas nativas macOS, Windows o Linux.

Los tamaños de navegador deben representarse como viewports Web, no como plataformas nativas de escritorio.

## 9. Convenciones de código

- Utilizar inglés para clases, métodos, variables, identificadores y nombres de archivos.
- Utilizar inglés como idioma predeterminado para los textos de interfaz.
- Seguir las convenciones oficiales de Dart y Flutter.
- Preferir código claro y mantenible.
- Evitar dependencias innecesarias.
- Evitar implementaciones duplicadas.
- Mantener separados los componentes de producción y los ejemplos de demostración.

## 10. Pruebas y validación

Después de cada etapa aprobada:

1. Ejecutar `flutter analyze`.
2. Ejecutar `flutter test`.
3. Agregar o actualizar las pruebas correspondientes.
4. Revisar visualmente los componentes en Widgetbook.
5. Verificar los tres temas cuando corresponda.
6. Informar cualquier limitación o error encontrado.

No considerar terminada una etapa únicamente porque el código compila.

La fidelidad visual respecto a la implementación de referencia también debe verificarse.

## 11. Control de cambios

El desarrollo debe realizarse una etapa a la vez.

Antes de implementar una etapa:

1. Revisar la implementación original de Rewards.
2. Identificar los archivos involucrados.
3. Explicar la estructura que se conservará.
4. Identificar los elementos configurables.
5. Presentar los cambios propuestos.

Esperar aprobación explícita antes de modificar código.

Después de recibir aprobación, modificar únicamente los archivos necesarios para la etapa autorizada.

No avanzar automáticamente a la siguiente etapa.

No reconstruir el proyecto desde cero sin autorización.

No modificar los repositorios originales.

Este documento solo debe actualizarse cuando exista una decisión permanente aprobada sobre la arquitectura, las convenciones o el proceso de desarrollo. No modificarlo automáticamente después de cada tarea.

## 12. Estado actual del proyecto

Actualizar esta sección únicamente cuando una etapa haya sido revisada y aprobada.

- Etapa 0 — Fundamentos del proyecto: Aprobada.
- Etapa 1 — Componentes fundamentales: Aprobada por el usuario. Incluye tema y colores, tipografía, `PiguiLabeledTextField` y `PiguiButton` con sus cinco variantes. Los tres temas (Rewards, Business, Scan) están en `lib/brands/`.
- Etapa 2 — Pantalla de permisos: Aprobada por el usuario. `PiguiPermissionsScreen` solo dibuja; la app calcula el estado de cada fila y maneja las solicitudes reales.
- Etapa 3 — Login: Aprobada por el usuario. `PiguiLoginForm` solo muestra y reporta acciones; la validación y el backend son de la app. Incluye el bloque legal opcional `PiguiLegalConsent`.
- Etapa 4 — Registro: Aprobada por el usuario. `PiguiRegistrationPage` solo dibuja cada paso; la app guarda el paso actual, define el número de pasos, las reglas de contraseña y la verificación de seguridad de Business.
- Etapa 5 — Splash Screen: Aprobada por el usuario. `PiguiSplashScreen` solo dibuja la entrada, el logo y la etiqueta, y avisa con `onFinished`; la app decide a dónde ir y espera su propio arranque.

Decisiones aprobadas durante la Etapa 1:

- Escalado por densidad: eliminado. Los valores son píxeles lógicos tal como Rewards los muestra en web.
- `PiguiLabeledTextField` es el único campo extraído. `PiguiTextField` de Rewards queda fuera hasta que una pantalla lo necesite.
- `PiguiButton` conserva las cinco variantes de Rewards: primary, secondary, ghost, danger y dangerGhost.
- Dependencia `widgetbook` añadida para revisar los componentes visualmente. Versión fijada: 3.25.0.

- Subtítulo de Scan: "Scan App". Teal `#3FA7A8` y sus variantes para Scan.

Decisiones aprobadas durante la Etapa 2:

- La mascota es un slot (`illustration`). Widgetbook usa una copia de `assets/entry/pigui_permissions.png` en `widgetbook/assets/illustrations/`.
- `PiguiColors` incluye colores de estado (éxito, advertencia, superficies, track, borde suave, icono y deshabilitado). Business y Scan tienen valores derivados marcados en `lib/brands/`.
- El conteo de negativas y el mapeo a estado quedan en la app. La biblioteca solo muestra lo visual.
- No se añaden animaciones: la pantalla original no tiene ninguna.

El título usa `PiguiBalancedText`, portado de `BalancedText` de Rewards, para repartir las palabras entre líneas.

Decisiones aprobadas durante la Etapa 3:

- El bloque legal (`PiguiLegalConsent`) es opcional: si la app no lo pasa, no se muestra. Con `onAcceptedChanged` aparece la casilla; sin él, solo texto con enlaces. Está basado en `_TermsRow` de Rewards (registro, paso dos).
- Los enlaces "Forgot password?" y "Create an account" se ocultan pasando `null`, no con banderas booleanas. Lo mismo para el botón Back y el bloque legal.
- Layout y encabezado compartidos: `PiguiEntryScaffold`, `PiguiEntryMetrics` y `PiguiAuthHeader` los usan el login y la pantalla de permisos, sin cambio visual en esta última.
- Textos por defecto en inglés, copiados de Rewards (`assets/i18n/en.json`).

Diferencias menores con Rewards: el ojo de la contraseña usa `mutedText` (en Rewards `#8793A6`); el texto del bloque legal usa `secondaryText` (en Rewards `#64738C`); el fondo al pulsar Back es un naranja translúcido, no el durazno exacto.

Decisiones aprobadas durante la Etapa 4:

- La app guarda el paso actual y define cuántos pasos hay. La biblioteca solo dibuja cada página (`PiguiRegistrationPage`).
- El selector de país lo abre la app. `PiguiPhoneField` solo muestra el botón con bandera y código.
- La fuerza de contraseña y las reglas las calcula la app y las pasa a `PiguiPasswordField`.
- La verificación de seguridad de Business (modal con Turnstile) se queda en Business. La biblioteca no ofrece un slot específico: el contenido de cada paso acepta cualquier widget.
- Animaciones: solo las que ya existían en Rewards (barra de progreso 200 ms, casillas del código 140 ms, panel de requisitos y campo 160 ms). No se añadieron más.

Diferencias menores con Rewards: el panel de requisitos usa tonos neutros fijos (`#E4E8EF`, `#D3DCE5`, `#78B799`, `#E8F5EE` y la sombra) porque no son colores de marca; el texto de un requisito no cumplido usa `label` (`#52617A`), no `#64738C`.

Decisiones aprobadas durante la Etapa 5:

- Logo de 184 dp. Widgetbook muestra solo "Default" y "Brand comparison"; no se muestran intro slot ni movimiento reducido.
- Etiquetas bajo el logo: "Rewards APP", "Business App" y "Scan App". Cada una vive en la configuración de su marca (`splashLabel`).
- Color del logo por marca (`logoColor`): Rewards `#ED6A1A`, Business `#1C2B4C` y Scan `#3FA7A8`. El video se reteñe con un mapa de tono que deja el blanco del cerdito en blanco. Business y Scan están marcados como DERIVADO y deben validarse en pantalla.
- Los videos del splash son de cada app, no de la biblioteca. `PiguiSplashScreen` recibe `PiguiSplashAssets` (video móvil, video web e imagen fija) con `tint: false`. Widgetbook usa `rewardsSplashPreview` (`widgetbook/lib/splash_preview_assets.dart`): los assets de Rewards copiados a `widgetbook/assets/splash/`, teñidos al `logoColor` de cada marca. Es solo una vista previa. Dependencia `video_player` ^2.14.0, la misma de Rewards.
- Tiempos de Rewards: entrada de 650 ms, 350 ms después del video, 2.2 s con imagen fija y tope de 4.5 s.
- La app decide la navegación y espera su propio arranque; la biblioteca solo llama `onFinished`.

Diferencia con Rewards: en web, el video reproduciéndose no pasa por el filtro (es un elemento HTML y el filtro lo oculta), igual que en Rewards. En la vista previa de Widgetbook, el video web queda naranja para las tres marcas.

Pendiente: la barra de estado (`AnnotatedRegion`) no está en el componente, igual que en la Etapa 2. El texto "Business App" es la corrección del texto que escribiste como "Bussines App".

Decisiones aprobadas para la publicación:

- Estructura: `lib/` es la biblioteca y expone un único punto de entrada, `lib/pigui_apps_widgetbook.dart`. Widgetbook vive en `widgetbook/`, con su propio `pubspec.yaml`, y depende de la biblioteca por ruta. La biblioteca no depende de Widgetbook.
- Assets: la biblioteca solo incluye las fuentes Poppins. Las ilustraciones y los videos de preview están en `widgetbook/assets/`.
- Distribución: dependencia git con etiquetas (`v0.2.0`). Repositorio en la organización `Pigui-AI`, privado. Guía para las apps en `docs/MIGRATION.md`.
- Web: Widgetbook se publica en Firebase Hosting, en un proyecto nuevo y exclusivo. La URL es pública pero solo la conoce el equipo.
- Orden de migración: Business primero. Rewards y Scan solo con autorización explícita para cada cambio.

Decisiones aprobadas para el escalado (0.2.0):

- Escalado por densidad igual que Rewards: `factor = devicePixelRatio / 2.6` en Android e iOS, y `1.0` en web. Dimensiones con `value / factor` (iOS: `value / sqrt(factor)`); fuentes con `size / min(factor, 1.4)` en todas las plataformas. Fórmula en `lib/design_system/theme/pigui_scaled_metrics.dart`.
- Un único sistema de métricas para las tres marcas. Las apps no lo configuran: `PiguiTheme.of(context)` lo resuelve.
- `TextScaler` lo aplica Flutter una sola vez; la biblioteca no lo lee ni lo multiplica.
- Mínimo táctil de 48 en alturas de control, como Rewards.
- Tamaños fijos sin equivalente escalado en Rewards (splash, título de error de permisos, enlaces de registro) se conservan hasta revisar si son decisiones de diseño.

Trabajo actualmente autorizado: despliegue de Widgetbook en Firebase Hosting y creación del repositorio remoto. Pendiente de acción del usuario: permiso para crear repositorios en `Pigui-AI` y reautenticación de Firebase.