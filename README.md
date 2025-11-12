# Lab 13 - Flutter Application

Aplicación Flutter que demuestra el uso de ListViews, ListTiles, Listas y Mapas, Rutas, Tema Global, Cards y Widgets Cupertino.

## Tecnologías Implementadas

### ListViews
- `ListView.builder` en MenuScreen y ListViewScreen
- Renderizado eficiente con lazy loading

### ListTiles
- Elementos de lista con estructura estándar (leading, title, subtitle, trailing)
- Usado en menú, productos registrados y productos predefinidos

### Listas y Mapas
- `menuItems`: Lista de mapas para opciones del menú
- `items`: Lista de productos predefinidos (Laptop, Smartphone, Tablet, Monitor)
- `itemDetails`: Mapa con descripciones y colores de productos
- `productos`: Lista compartida en ProductosManager

### Rutas
- `/`: LoginScreen
- `/menu`: MenuScreen
- `/listview`: ListViewScreen
- `/productos`: ProductRegistrationScreen

### Tema Global
- `ThemeData` con ColorScheme azul
- `CardThemeData` con elevación 4 y bordes redondeados
- `AppBarTheme` con título centrado
- Material Design 3 habilitado

### Cards
- Contenedores elevados con bordes redondeados
- Mismo estilo para productos registrados y predefinidos

### Widgets Cupertino
- `CupertinoTextField`: Campos de texto en Login y Registro
- `CupertinoButton`: Botones con estilo iOS
- `CupertinoAlertDialog`: Diálogos para detalles, validaciones y confirmaciones
- `CupertinoPageScaffold`: Scaffold iOS en Registro de Productos
- `CupertinoNavigationBar`: Barra de navegación iOS
- `CupertinoScrollbar`: Barra de desplazamiento iOS

### ProductosManager
- Clase singleton para compartir productos entre pantallas
- Lista compartida accesible desde cualquier pantalla

## Estructura

1. **LoginScreen**: Autenticación con CupertinoTextField y CupertinoButton
2. **MenuScreen**: Menú con opciones (Home, Productos, Settings, Logout)
3. **ListViewScreen**: 
   - Productos registrados (con diálogo de detalles al tocar)
   - Productos predefinidos (Laptop, Smartphone, Tablet, Monitor)
   - Botón flotante para registrar productos
4. **ProductRegistrationScreen**: Formulario con widgets Cupertino completos

## Flujo

1. Login → Menú
2. Menú → Productos (ListViewScreen)
3. ListViewScreen → Botón flotante → Registro de Productos
4. Al guardar producto → Regresa a ListViewScreen automáticamente
5. Tocar producto → Muestra diálogo con detalles (nombre, precio, fecha, hora)

## Productos Predefinidos

- **Laptop**: Computadora portátil de alto rendimiento (azul)
- **Smartphone**: Teléfono inteligente con última tecnología (verde)
- **Tablet**: Tablet ideal para trabajo y entretenimiento (naranja)
- **Monitor**: Monitor de alta resolución para gaming (morado)

## Instalación

```bash
flutter pub get
flutter run
```

## Características

- Gestión de productos con singleton
- Interfaz híbrida Material/Cupertino
- Validación de formularios
- Diálogos de confirmación
- Diseño consistente con Cards uniformes
- Navegación con actualización automática
