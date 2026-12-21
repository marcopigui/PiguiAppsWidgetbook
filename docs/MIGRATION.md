# Cómo usar PiguiAppsWidgetbook en una app

Guía para integrar la biblioteca en Pigui Rewards, Business o Scan. Cada app se migra por separado y con su propia aprobación.

Los ejemplos canónicos viven en `widgetbook/lib/use_cases/`. Cada caso de uso compila y se prueba en cada cambio, así que son la referencia correcta para firmas y parámetros.

## 1. Añadir la dependencia

En el `pubspec.yaml` de la app, fija una versión con su etiqueta:

```yaml
dependencies:
  pigui_apps_widgetbook:
    git:
      url: https://github.com/marcopigui/PiguiAppsWidgetbook.git
      ref: v0.2.0
```

Después ejecuta `flutter pub get`. La biblioteca trae sus propias fuentes (Poppins) y `video_player`; no hace falta declararlas en la app.

Para actualizar, cambia `ref` a la nueva etiqueta y lee `CHANGELOG.md`.

La biblioteca requiere Dart `^3.13.1`. Si la app tiene un `environment.sdk` menor, súbelo antes de añadirla.

## 2. Importar solo el punto de entrada

```dart
import 'package:pigui_apps_widgetbook/pigui_apps_widgetbook.dart';
```

No importes archivos internos de `lib/design_system/` directamente.

## 3. Aplicar la marca

Cada app usa la marca que le corresponde: `rewardsBrand`, `businessBrand` o `scanBrand`.

```dart
MaterialApp(
  theme: buildPiguiTheme(businessBrand),
  // ...
);
```

Los colores, la tipografía, los radios, la etiqueta del splash y el color del nombre de producto en el menú lateral (`wordmarkColor`) vienen de la marca. No copies colores a los widgets de la app.

Cada marca define `wordmarkColor`. Hoy: Rewards `#ED6A1A`, Business `#1C2B4C` y Scan `#3FA7A8`.

Los colores de Business y Scan son derivados y están marcados como tales en `lib/brands/`. Revísalos en pantalla antes de publicarlos en la app.

## 4. Qué aporta la app y qué aporta la biblioteca

| Pieza | La biblioteca dibuja | La app aporta |
|---|---|---|
| Botones y campos | Estilo, estados, foco, error | Textos, validación, acciones |
| Permisos | Filas, botón Continuar, carga, error con reintento | Estado de cada permiso, solicitud real del sistema, conteo de negativas |
| Login | Campos, botón, enlaces opcionales, bloque legal | Validación, llamada al backend, navegación |
| Registro | Página de paso, progreso, teléfono, contraseña, código | Número de pasos, paso actual, reglas de contraseña, selector de país, verificación de seguridad de Business |
| Splash | Entrada, logo, etiqueta, tiempos | Videos e imagen de su marca, a dónde ir cuando llega `onFinished`, arranque de servicios |
| Navegación | Barra inferior en móvil, menú lateral en web, encabezado de marca, saludo | Destinos y sus iconos, pestaña activa, contadores, bloqueo de destinos (invitado), contenido de cada pestaña, perfil |

Regla general: si algo es backend, estado, validación o navegación, se queda en la app.

## 5. Splash: los assets son de la app

`PiguiSplashScreen` recibe `assets`, obligatorio. Cada app copia sus propios videos e imagen a su carpeta de assets y los declara en su `pubspec.yaml`:

```yaml
flutter:
  assets:
    - assets/splash/logo.mp4          # video móvil
    - assets/splash/logo_web.mp4      # video web
    - assets/splash/logo.webp         # imagen fija
```

Luego los pasa con `tint: false` (el valor por defecto), porque ya traen su color:

```dart
PiguiSplashScreen(
  assets: const PiguiSplashAssets(
    mobileVideo: 'assets/splash/logo.mp4',
    webVideo: 'assets/splash/logo_web.mp4',
    still: 'assets/splash/logo.webp',
  ),
  onFinished: () {
    // La app decide a dónde ir y espera su propio arranque.
  },
);
```

`widgetbook/lib/splash_preview_assets.dart` muestra el caso de referencia.

## 6. Orden recomendado

1. **Business primero.** Es la app que ya tiene la marca validada en la biblioteca. Migra una pantalla a la vez: primero el login, después permisos y registro.
2. **Rewards** solo con autorización explícita para cada cambio en ese repositorio (es de solo lectura según `CLAUDE.md`).
3. **Scan** cuando se retome esa app. Su repositorio está obsoleto y no se toca hasta entonces.

## 7. Lista de verificación por pantalla

- [ ] La pantalla usa componentes de la biblioteca y no duplica su estilo.
- [ ] La pantalla se ve igual que en Widgetbook con la misma marca.
- [ ] Los textos, validaciones y llamadas al backend siguen en la app.
- [ ] `flutter analyze` sin errores.
- [ ] `flutter test` pasa.
- [ ] Se probó en móvil y en web.

## 8. Cambios en la biblioteca

Si una pantalla necesita algo que la biblioteca no ofrece:

1. No lo implementes en la app con colores fijos.
2. Abre una propuesta en este repositorio, con la etapa correspondiente y su aprobación.
3. Publica una etiqueta nueva y actualiza el `ref` de la app.

## 9. Versión 0.2.0: escalado por densidad

La 0.2.0 hace que la biblioteca escale igual que Pigui Rewards. Para la app no hay cambios de código: la API pública es la misma.

Qué cambia visualmente:

- En móviles con densidad alta (por ejemplo, Android de 3.0 o más), los textos, espacios, radios y alturas de las pantallas de entrada quedan más pequeños que en 0.1.0. Ahora coinciden con Rewards.
- En iOS con densidad distinta de 2.6 hay cambios de tamaño; las fuentes escalan de forma distinta a las dimensiones, como en Rewards.
- En web y con densidad 2.6 no cambia nada.
- El tamaño de texto de accesibilidad del sistema se sigue aplicando, una sola vez.

Qué debe revisar la app al actualizar:

1. Cambia `ref` a `v0.2.0` y ejecuta `flutter pub get`.
2. Si la app lee valores de la marca directamente (por ejemplo `brand.controlHeight` o `brand.fieldRadius`) para dibujar algo propio, usa `PiguiTheme.of(context).controlHeight`, `.buttonRadius` o `.fieldRadius`. Así el valor queda escalado como en la biblioteca.
3. Compara la pantalla con Rewards en el mismo dispositivo. Si la diferencia persiste, revisa primero si la pantalla tiene tamaños escritos a mano fuera de la biblioteca.

## 10. Navegación principal

Disponible desde la próxima etiqueta. Es el menú de Rewards: barra inferior en móvil y menú lateral en web, con el mismo componente para las tres apps.

### Uso mínimo

```dart
PiguiNavigationShell(
  destinations: [
    PiguiNavDestination(
      label: 'Home',
      iconBuilder: (color, size) => Icon(Icons.home_rounded, color: color, size: size),
    ),
    PiguiNavDestination(
      label: 'Map',
      iconBuilder: (color, size) => Icon(Icons.map, color: color, size: size),
      elevated: true, // botón central elevado (solo barra inferior)
    ),
    PiguiNavDestination(
      label: 'Favorites',
      iconBuilder: (color, size) => Icon(Icons.favorite, color: color, size: size),
      locked: isGuest, // la biblioteca solo lo muestra; la app decide qué pasa al tocarlo
      lockedHint: 'Sign in required',
    ),
  ],
  selectedIndex: _index, // null cuando la pantalla no es una pestaña
  onSelected: (index) => setState(() => _index = index),
  body: _currentTabBody, // header, contenido y estado los pone la app
  sideLogo: Image.asset('assets/brand/logo.png'), // se muestra a 36 px
  sideProductName: 'Rewards',
  sideGreetingImage: Image.asset('assets/brand/greeting.png'), // null oculta el saludo
  sideGreetingText: 'Good things come back', // null oculta solo el texto
  sideFooter: const ProfileCard(), // tarjeta de perfil de la app
);
```

### Qué elige la biblioteca y qué elige la app

- **Layout:** la biblioteca usa la barra inferior bajo 760 px de ancho, y el menú lateral desde 760 px. El menú se expande desde 1150 px. Se decide por el ancho disponible, no por la plataforma.
- **Encabezado de marca:** aparece solo en el menú lateral (web). Con `expanded` muestra logo, "pigui" y el nombre del producto en mayúsculas, con el color `wordmarkColor` de la marca. Compacto, muestra solo el logo.
- **Saludo:** solo aparece en el menú expandido. Pasar `sideGreetingImage: null` lo oculta; con `sideGreetingText: null` queda solo la imagen.
- **Pantallas fuera de las pestañas** (como la ficha de una tienda): usa el mismo shell con `selectedIndex: null`. Con `showBottomBar: false` se oculta la barra inferior en móvil; en web el menú lateral se mantiene.
- **Destinos bloqueados:** la app calcula `locked` (por ejemplo, invitado) y decide si al tocar abre un aviso de inicio de sesión. La biblioteca no navega.
- **Contadores:** `badgeCount` lo calcula la app; 0 oculta la insignia y por encima de 99 se muestra "99+".

### Logo y saludo por producto

El logo y la imagen del saludo son assets de cada app. Cópialos a `assets/brand/` de la app y decláralos en su `pubspec.yaml`. La biblioteca no incluye logos de marca.

En Business, el logo es un SVG. Para usarlo en la app añade `flutter_svg` a su `pubspec.yaml`, o usa una versión PNG del mismo logo.

### Referencia

El caso `Navigation > Main navigation` de Widgetbook muestra cada estado (con y sin saludo, con y sin texto, compacto y expandido) y compara las tres marcas. Los casos compilan y se prueban en cada cambio.

### Pendiente antes de migrar

Business debe validar en pantalla su `logoColor` y su `wordmarkColor` (ambos marcados como derivados en `lib/brands/`).

