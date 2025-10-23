
CONTRIBUTING
===========

Gracias por querer contribuir a Flutter Todos. Aquí tienes una guía rápida para colaborar eficazmente.

1. Fork + Branch
   - Haz fork del repositorio.
   - Crea una rama con nombre descriptivo: `feature/mi-cambio` o `fix/issue-123`.

2. Estándares de código
   - Sigue las reglas de lint configuradas en `analysis_options.yaml`.
   - Formatea el código con `dart format .` antes de crear pull requests.

3. Dependencias y generación
   - Ejecuta `flutter pub get` después de cambiar `pubspec.yaml`.
   - Si modificas modelos con json_serializable, ejecuta `dart run build_runner build --delete-conflicting-outputs`.

4. Tests
   - Añade tests unitarios/wdiget para nueva funcionalidad o bugs corregidos.
   - Ejecuta `flutter test` y verifica que pasen localmente.

5. Commits y Pull Requests
   - Escribe commits pequeños y descriptivos.
   - En el PR incluye una descripción del cambio, screenshots (si aplica) y pasos para reproducir.

6. CI
   - El repositorio tiene un workflow básico que ejecuta `flutter analyze` y `flutter test --coverage` en pushes y PRs.

Gracias por mejorar el proyecto. Si necesitas ayuda para configurar tu entorno, abre un issue.
