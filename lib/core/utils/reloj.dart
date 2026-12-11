/// Devuelve el instante actual en milisegundos UTC desde epoch.
/// Se inyecta en los repositorios para poder fijar el tiempo en las pruebas.
typedef Reloj = int Function();

int relojSistema() => DateTime.now().millisecondsSinceEpoch;
