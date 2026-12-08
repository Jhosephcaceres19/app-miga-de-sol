# Miga de Sol

Aplicación Android Flutter con una bienvenida minimalista, solicitud de permiso de fotos, detección periódica de imágenes autorizadas y una cola SQLite privada y persistente.

## Estado de la integración

Actualmente la app solicita permiso de galería, recorre las imágenes autorizadas y registra cada elemento una sola vez en `photo_queue`. WorkManager programa un escaneo periódico con intervalo mínimo de 15 minutos; Android decide cuándo ejecutarlo. Si el escaneo falla, WorkManager puede reintentarlo. No existe una carga a Google Drive todavía: los elementos quedan pendientes en la cola local y no hay reintento de transferencias porque aún no hay transferencia.

La carga al Drive de una cuenta propietaria necesita un flujo OAuth con consentimiento de esa cuenta y un cliente OAuth configurado en Google Cloud. La app no contiene client secrets, contraseñas ni tokens privados. No se ha añadido una falsa integración ni se marcan elementos como subidos.

El alcance recomendado `drive.file` permite crear archivos de la aplicación y acceder a los que el usuario comparte con ella. Los alcances amplios de Drive requieren verificación de OAuth para aplicaciones públicas. Una cuenta de servicio no es propietaria de archivos en un Drive personal; la delegación de dominio aplica a Google Workspace y requiere configuración administrativa. Para esta aplicación, además, el inicio y consentimiento de Google no caben en la interfaz limitada a bienvenida y permiso de fotos. Por eso la integración remota permanece detenida.

Referencias oficiales:

- https://developers.google.com/workspace/drive/api/guides/api-specific-auth
- https://developers.google.com/identity/protocols/oauth2/production-readiness/sensitive-scope-verification
- https://developers.google.com/identity/protocols/oauth2/service-account

## Ejecución en segundo plano y límites

- No se ejecuta un proceso Flutter permanentemente abierto.
- El escaneo periódico no es instantáneo y Android puede posponerlo por batería, restricciones del fabricante o carga del sistema.
- La app elimina del manifiesto fusionado los permisos de notificación y foreground, y el componente foreground de WorkManager. El escaneo local usa trabajo de sistema normal y no muestra notificaciones. Si una futura carga prolongada obligara a Android a exigir servicio foreground y notificación, esa modalidad queda fuera de esta implementación.
- Android no garantiza trabajo después de que el usuario fuerce la detención de la aplicación. El trabajo puede reanudarse después de abrirla de nuevo.
- La cola deduplica por identificador de recurso de galería y conserva los originales.
- No hay historial ni estados visibles en la interfaz.

## Dependencias evaluadas

- `photo_manager`: acceso y permiso de fotos en Android, incluida selección limitada.
- `workmanager`: trabajo diferido compatible con el ciclo de vida Android.
- `sqflite`: cola local con clave única por identificador de foto.
- `path_provider` y `path`: ubicación de la base privada de la app.
- `permission_handler`: no se añadió porque `photo_manager` ya expone el permiso requerido para la galería.
- `connectivity_plus`: no se añadió porque el trabajo actual es un escaneo local; el worker remoto podrá declarar una restricción de red cuando exista OAuth y el envío esté autorizado.

## Estructura

`lib/` separa `core`, `models`, `services`, `repositories`, `database`, `background`, `screens` y `widgets`.
