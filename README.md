
# App de Tareas Flutter

Bienvenido a tu propia app de tareas desarrollada en Flutter. Este proyecto es una base moderna para crear, gestionar y visualizar tareas, con soporte para múltiples plataformas y ambientes.

## Características principales
- Gestión de tareas: crea, edita, elimina y marca tareas como completadas.
- Estadísticas: visualiza el progreso y el estado de tus tareas.
- Internacionalización: soporte para varios idiomas.
- Flavors: ejecuta la app en modo desarrollo, pruebas o producción.
- Pruebas unitarias y de widgets.
- Compatible con Android, iOS, Web y Windows.

## ¿Cómo empezar?
1. Clona el repositorio y entra en la carpeta del proyecto.
2. Instala las dependencias con `flutter pub get`.
3. Ejecuta la app con el flavor que prefieras:
   - Desarrollo: `flutter run --flavor development --target lib/main_development.dart`
   - Pruebas: `flutter run --flavor staging --target lib/main_staging.dart`
   - Producción: `flutter run --flavor production --target lib/main_production.dart`

## Ejecutar pruebas
Para correr los tests:
```powershell
flutter test
```

## Personalización
Puedes cambiar el ícono, los colores y el idioma editando los archivos en `assets/`, `lib/l10n/` y el código fuente.

## Contribuir
Si quieres mejorar la app, crea un fork y envía tu PR. ¡Toda contribución es bienvenida!

---

Este README es original y adaptado para tu nuevo repositorio. Si tienes dudas o quieres agregar más secciones, ¡solo pídelo!
## Flavors y múltiples ambientes
