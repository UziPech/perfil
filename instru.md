````markdown
# Guía experta (Flutter) — Construir una tarjeta de perfil paso a paso

Este tutorial asume un proyecto Flutter ya creado (por ejemplo, creado con `flutter create perfil`). Te guiaré como un desarrollador Flutter experimentado: instrucciones precisas, correcciones a rutas comunes, ejemplos listos para pegar y comandos para PowerShell en Windows.

## Requisitos previos
- Flutter SDK instalado y en PATH
- Editor (VS Code, Android Studio o IntelliJ)
- Un proyecto Flutter básico (estructura con `lib/`, `android/`, `pubspec.yaml`)

## 1) Estructura de archivos recomendada

Dentro de `lib/` crea una estructura enfocada en la capa de presentación:

```
lib/
├─ src/
│  └─ features/
│     └─ profile/
│        ├─ presentation/
│        │  ├─ screens/
│        │  │  └─ profile_screen.dart
│        │  └─ widgets/
└─ main.dart
```

Sugerencia: puedes crear estos directorios desde PowerShell con:

```powershell
New-Item -ItemType Directory -Path .\lib\src\features\profile\presentation\screens -Force
New-Item -ItemType Directory -Path .\lib\src\features\profile\presentation\widgets -Force
```

## 2) Código del archivo `main.dart`

Reemplaza el contenido de `lib/main.dart` con lo siguiente (nota la ruta correcta al import):

```dart
import 'package:flutter/material.dart';
import 'src/features/profile/presentation/screens/profile_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Perfil Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: const ProfileScreen(),
    );
  }
}
```

## 3) Código del archivo `profile_screen.dart`

Crea `lib/src/features/profile/presentation/screens/profile_screen.dart` con este código completo, listo para usar. Implementa una tarjeta responsiva, manejo de assets y componentes claros.

```dart
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final cardMaxWidth = 500.0;
    final cardWidth = (size.width * 0.9).clamp(0, cardMaxWidth);

    return Scaffold(
      backgroundColor: Colors.blueGrey[50],
      appBar: AppBar(
        title: const Text('Perfil'),
        centerTitle: true,
      ),
      body: Center(
        child: Container(
          width: cardWidth,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Colors.white, Color(0xFFF7F9FC)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Avatar + verification badge using Stack
              Stack(
                alignment: Alignment.center,
                children: [
                  const CircleAvatar(
                    radius: 60,
                    backgroundImage: AssetImage('assets/images/profile_pic.jpg'),
                  ),
                  Positioned(
                    bottom: 6,
                    right: 40,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: const Icon(Icons.check, size: 16, color: Colors.white),
                    ),
                  )
                ],
              ),
              const SizedBox(height: 16),
              const Text(
                'Jane Doe',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text('@janedoe', style: TextStyle(fontSize: 14, color: Colors.grey[600])),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _statColumn('Publicaciones', '536'),
                  _statColumn('Seguidores', '5.7k'),
                  _statColumn('Seguidos', '10'),
                ],
              ),
              const SizedBox(height: 24),
              // CTA: Follow button
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.person_add),
                label: const Text('Seguir'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _statColumn(String label, String value) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 14, color: Colors.grey)),
        const SizedBox(height: 6),
        Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      ],
    );
  }
}
```

## 4) Agregar assets (imagen de perfil)

- Crea la carpeta `assets/images/` en la raíz del proyecto y coloca tu imagen `profile_pic.jpg` allí.

PowerShell:

```powershell
New-Item -ItemType Directory -Path .\assets\images -Force
# Copia tu imagen manualmente a assets\images\profile_pic.jpg o usa Copy-Item si viene de otra ruta
```

## 5) Actualizar `pubspec.yaml` para declarar el asset

Abre `pubspec.yaml` y bajo la sección `flutter:` añade:

```yaml
flutter:
  uses-material-design: true
  assets:
    - assets/images/profile_pic.jpg
```

Observación: la indentación en YAML es crucial. Asegúrate que `assets:` está alineado con `uses-material-design:` y que la entrada del asset está indentada correctamente.

## 6) Ejecutar la app (PowerShell)

Comandos para Windows PowerShell desde la raíz del proyecto:

```powershell
flutter pub get;
flutter run -d emulator-5554
```

Si no tienes un emulador corriendo, ejecuta `flutter devices` para ver dispositivos disponibles o usa `flutter run` y selecciona uno.

## Explicación rápida de la implementación
- Responsividad: calculamos `cardWidth` con `MediaQuery` y `clamp` para aplicar un ancho máximo.
- Assets: usamos `AssetImage` para el `CircleAvatar`.
- Visual: añadí un gradiente suave, esquinas redondeadas y sombra.
- Depth/Overlay: el badge de verificado usa `Stack` y `Positioned` para introducir el eje Z.

## Desafíos y mejoras sugeridas (avanzado)
- Desafío 1 — Responsividad: reemplaza valores fijos por `LayoutBuilder` y `FractionallySizedBox` cuando necesites mayor control, y añade tests de golden para distintos tamaños.
- Desafío 2 — Gradientes y Z: extrae el avatar con badge a un widget reutilizable (`ProfileAvatar`) y usa `ClipRRect` para máscaras avanzadas.
- Desafío 3 — Componentización y Theming: crea un archivo `lib/src/core/styles.dart` donde centralices `TextStyles`, `AppColors` y constantes de espaciado.
- Desafío 4 — Icono y splash: usa `flutter_launcher_icons` y configura `flutter_native_splash` para generar los recursos y splash screens automáticamente.

### Ejemplo rápido: añadir `flutter_launcher_icons` y `flutter_native_splash` (opcional)

1. En `pubspec.yaml` añade en `dev_dependencies`:

```yaml
dev_dependencies:
  flutter_launcher_icons: ^0.9.2
  flutter_native_splash: ^2.2.10
```

2. Configura sus secciones y ejecuta:

```powershell
flutter pub get;
flutter pub run flutter_launcher_icons:main;
flutter pub run flutter_native_splash:create;
```

## Notas finales y comprobaciones rápidas
- Verifica error de imports: en el tutorial original había una importación errónea `src/features/auth/...`; debe apuntar a `profile`.
- Si aparece un error de asset no encontrado, revisa la ruta exacta y que `flutter pub get` se haya ejecutado.

---

Con esto termino la guía experta. Si quieres, puedo:

- Generar archivos `widgets/profile_avatar.dart` y `core/styles.dart` automáticamente.
- Añadir tests unitarios/widgets básicos.
- Crear scripts de PowerShell para automatizar la generación de assets y ejecución.

Dime qué prefieres que haga a continuación.
````3. **Establecer una Estructura de Proyecto:** Una buena organización es clave para construir aplicaciones mantenibles. Usaremos una versión simplificada de un patrón de arquitectura popular llamado **Arquitectura Limpia (Clean Architecture)**. Este patrón ayuda a separar tu código en capas lógicas. Por ahora, solo nos centraremos en la capa de **presentación**, que se trata de la UI.
    
    Dentro de la carpeta `lib`, crea la siguiente estructura de directorios:
    
    `lib/
    ├── src/
    │   └── features/
    │       └── profile/
    │           └── presentation/
    │               ├── screens/
    │               │   └── profile_screen.dart
    │               └── widgets/
    └── main.dart`
    
    > **Pro Tip AI:** Solicita ayuda a tu asistente de AI preferido para que cree la estructura de carpetas en una sola instrucción.
    >
    4. **Crear el Archivo de la Pantalla Principal:** Dentro de `lib/src/features/profile/presentation/screens/`, crea el archivo `profile_screen.dart`.   Y agrega el siguiente código base para una pantalla básica:
    
    ```dart
    import 'package:flutter/material.dart';
    
    class ProfileScreen extends StatelessWidget {
      const ProfileScreen({super.key});
    
      @override
      Widget build(BuildContext context) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Profile'),
          ),
          body: const Center(
            child: Text('This is the Profile Screen!'),
          ),
        );
      }
    }
    ```
    
5. **Actualizar `main.dart`.**Reemplaza todo el contenido de `lib/main.dart` para ejecutar tu nueva `ProfileScreen`. El widget `Scaffold` que usaste en `profile_screen.dart` proporciona la estructura de diseño visual básica para una aplicación de Material Design, dándote elementos comunes como un `appBar` (la barra superior) y un `body` (el área de contenido principal).
import 'package:flutter/material.dart';
import 'src/features/auth/presentation/screens/profile_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: const LoginScreen(),
    );
  }
}

Ejecutar la App: Ejecuta tu aplicación. Deberías ver una pantalla con una barra de aplicación azul titulada "Profile" y el texto "This is the Profile Screen!" centrado en el cuerpo.
Paso 2: Construyendo la Base de la Tarjeta
Ahora, reemplacemos el texto que utilizamos como marcador de posición para la tarjeta real. Usaremos un widget Container, que es una caja versátil que nos permite establecer los diseños usando propiedades como padding, márgenes, bordes y colores.
Establecer un Color de Fondo: En profile_screen.dart, modifica el Scaffold para que tenga un color de fondo. Esto hará que nuestra tarjeta de perfil blanca se destaque.
// In ProfileScreen's build method
return Scaffold(
  backgroundColor: Colors.blueGrey, // Add this line
  appBar: AppBar(
    title: const Text('Profile'),
    centerTitle: true,
  ),
  body: Center( // Keep the Center to center our card
    // We will build the card here
  ),
);

Crear el Contenedor de la Tarjeta: Reemplaza el widget Text dentro del Center con un Container. Este Container será nuestra tarjeta.
// In ProfileScreen's body
body: Center(
  child: Container(
    width: 300,
    height: 450,
    padding: const EdgeInsets.all(16.0),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15.0),
      boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(51),
                spreadRadius: 5,
                blurRadius: 7,
                offset: const Offset(0, 3), // changes position of shadow
              ),
            ],
    ),
    child: const Text('Card Content Goes Here'), // Placeholder
  ),
),

**¿Qué está pasando aquí?**

- `width` y `height`: Le damos a la tarjeta un tamaño fijo.
- `padding`: Esto crea espacio *dentro* del contenedor, alejando su contenido de los bordes.
- `decoration`: Esta poderosa propiedad nos permite estilizar la caja. Estamos usando un `BoxDecoration` para establecer el `color` de fondo, redondear las esquinas con `borderRadius` y agregar una sutil `boxShadow` para que "flote" sobre el fondo.

---

### Paso 3: Agregando la Foto de Perfil y la Información del Usuario

Los diseños en Flutter se construyen componiendo widgets dentro de otros widgets. Usaremos un`Column` para apilar los elementos del perfil verticalmente.

1. **Agregar Assets:**
    - En el directorio raíz de tu proyecto (al mismo nivel que `lib`), crea una nueva carpeta llamada `assets`.
    - Dentro de `assets`, crea otra carpeta llamada `images`.
    - Usa una foto de perfil cuadrada tuya (o usa alguna de las fotos que se te proporcionan [aquí](https://drive.google.com/drive/folders/1I4_qxFgwpNOa8f_66lJG9Mzig4XbATr8?usp=share_link)) y guárdala como `profile_pic.jpg` dentro de `assets/images/`.
    - Ahora, debes informar a Flutter sobre este nuevo asset. Abre el archivo `pubspec.yaml` y encuentra la sección `flutter:`. Descomenta o agrega la parte `assets:` de esta manera:

    flutter:
  uses-material-design: true
  assets:
    - assets/images/


    Paso 3: Agregando la Foto de Perfil y la Información del Usuario
Los diseños en Flutter se construyen componiendo widgets dentro de otros widgets. Usaremos unColumn para apilar los elementos del perfil verticalmente.
Agregar Assets:
En el directorio raíz de tu proyecto (al mismo nivel que lib), crea una nueva carpeta llamada assets.
Dentro de assets, crea otra carpeta llamada images.
Usa una foto de perfil cuadrada tuya (o usa alguna de las fotos que se te proporcionan aquí) y guárdala como profile_pic.jpg dentro de assets/images/.
Ahora, debes informar a Flutter sobre este nuevo asset. Abre el archivo pubspec.yaml y encuentra la sección flutter:. Descomenta o agrega la parte assets: de esta manera:
flutter:
  uses-material-design: true
  assets:
    - assets/images/
​
IMPORTANTE: La indentación en pubspec.yaml es muy estricta. assets: debe estar alineado con uses-material-design:. La línea assets/images/ debe estar indentada debajo de assets:.
Usar un Column: En profile_screen.dart, reemplaza el Text de marcador de posición dentro del Container de tu tarjeta con un widget Column. Un Column organiza sus children en una lista vertical.
// Inside t

// Inside the Container
child: Column(
  mainAxisAlignment: MainAxisAlignment.center, // Center children vertically
  children: <Widget>[],
),

3. **Agregar el `CircleAvatar`:** El widget `CircleAvatar` es perfecto para mostrar fotos de perfil. Agrégalo como el primer hijo del `Column`.
    
    ```dart
    // Inside the Column's children list
    const CircleAvatar(
      radius: 60,
      backgroundImage: AssetImage('assets/images/profile_pic.jpg'),
    ),
    ```
    
4. **Agregar Espaciado:** Para agregar algo de espacio entre el avatar y el texto que seguirá, podemos usar un `SizedBox`. Es un widget simple que solo ocupa espacio.
    
    ```dart
    // After the CircleAvatar
    const SizedBox(height: 16),
    ```
    
5. **Agregar `Text` de Información del Usuario:** Agrega widgets `Text` para el nombre y el handle del usuario. Usaremos la propiedad `style` para personalizar su apariencia.

// After the SizedBox
const Text(
  'Jane Doe',
  style: TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
  ),
),
const SizedBox(height: 4),
Text(
  '@janedoe',
  style: TextStyle(
    fontSize: 16,
    color: Colors.grey,
  ),
),

### Paso 4: Creando la Fila de Estadísticas

La parte final de nuestra tarjeta de perfil es la fila de estadísticas. Este es un gran ejemplo de anidación de diseños: colocaremos una `Row` de `Column`s.

1. **Agregar una `Row`:** Debajo de la información del usuario, agrega más espaciado y luego un widget `Row`. Una `Row`organiza a sus hijos horizontalmente. Usaremos `mainAxisAlignment` para distribuir a los hijos de manera uniforme en el espacio disponible.
    
    ```dart
    // After the user handle Text widget
    const SizedBox(height: 24),
    const Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: <Widget>[],
    ),
    ```
    
2. **Crear las `Column`s de Estadísticas:** Cada estadística (Publicaciones, Seguidores, Seguidos) será su propia `Column`conteniendo dos widgets `Text`: el número y la etiqueta. Este enfoque compositivo —construir UIs complejas a partir de widgets simples y anidados— es fundamental en Flutter. Al construirlo de esta manera, estás aprendiendo el enfoque profesional. Agrega los tres widgets `Column` dentro de la lista `children` de la `Row`.
}
// Inside the Row's children list
Column(
  children: <Widget>[
    Text(
      'Publicaciones',
      style: TextStyle(fontSize: 14, color: Colors.grey),
    ),
    SizedBox(height: 5),
    Text(
      '536',
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    ),
  ],
),
Column(
  children: <Widget>[
    Text(
      'Seguidores',
      style: TextStyle(fontSize: 14, color: Colors.grey),
    ),
    SizedBox(height: 5),
    Text(
      '5790',
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    ),
  ],
),
Column(
  children: <Widget>[
    Text(
      'Seguidos',
      style: TextStyle(fontSize: 14, color: Colors.grey),
    ),
    SizedBox(height: 5),
    Text(
      '10',
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    ),
  ],
),
                    
Revisión Final: Ejecuta la aplicación de nuevo. Ahora deberías tener una tarjeta de perfil completa y estilizada. ¡Felicidades por construir tu primer componente de UI en Flutter!

### [Desafío 1](https://drive.google.com/file/d/1LYjOILmAb2V1-gkUQyMPno4qnPLespPE/view?usp=share_link): Rompiendo la Barrera del Tamaño Fijo

**Objetivo:** Refactorizar la tarjeta de perfil para que sea completamente responsiva. Debe ocupar un porcentaje razonable del ancho de la pantalla en dispositivos móviles y tener un ancho máximo en pantallas más grandes (tableta/escritorio) para evitar que se extienda excesivamente.

### [Desafío 2](https://drive.google.com/file/d/1Rg4oY2VL1iUuOONawBmyd0exqLx6WVXW/view?usp=share_link): Elevando el Atractivo Visual - Gradientes y Layouts en el Eje Z

**Objetivo:** Mejorar el atractivo visual de la tarjeta reemplazando el fondo blanco sólido por un gradiente sutil. Además, se añadirá una insignia de "verificado" que se superponga a la foto de perfil, introduciendo el concepto de layout en el eje Z (profundidad).

### [Desafío 3](https://drive.google.com/file/d/1SWrl2TY8H9kuoJ0AmppaszzKcMHEl6pQ/view?usp=share_link): Componentización y Theming de Grado Profesional

**Objetivo:** Refactorizar el archivo `profile_screen.dart`. Descomponer el único y monolítico widget de la pantalla en componentes más pequeños, reutilizables y con un propósito específico. Centralizar todas las constantes de estilo (colores, estilos de texto, espaciado) para garantizar la consistencia y facilitar el mantenimiento futuro.

### Desafio 4: Personaliza la aplicación

Objetivo:  Crear un icono adecuado para e launcher de tu aplicación, también debes implementar un splash adecuado que nos permita generar la identidad de una aplicación.