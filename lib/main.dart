// Entrypoint por defecto que delega al entrypoint de desarrollo.
// Esto evita el error "Target file 'lib/main.dart' not found" y permite
// ejecutar `flutter run` sin flags adicionales.
import 'main_development.dart' as dev;

void main() => dev.main();
