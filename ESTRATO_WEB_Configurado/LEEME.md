# ESTRATO WEB — instalación

## 1. Supabase
1. En https://supabase.com/dashboard crea un proyecto (o usa uno dedicado a ESTRATO).
2. Abre SQL Editor > New query, pega todo `supabase.sql` y ejecuta Run. Verifica que no existan errores.
3. En Authentication > Users crea tu usuario con correo y contraseña (confirma el usuario desde el panel si corresponde). Desactiva el registro público de nuevos usuarios en la configuración de Authentication; esta app no ofrece registro público.
4. En Connect o Settings > API Keys copia Project URL y la clave publishable (o la antigua anon pública). El archivo `public/config.js` ya contiene los valores públicos del proyecto ESTRATO; no necesitas modificarlos. No uses service_role, secret, ni contraseñas de base de datos en el repositorio. La clave pública no sustituye la autenticación; las políticas RLS restringen las filas al usuario autenticado.

## 2. GitHub y Render
1. Crea un repositorio `estrato-3d` en GitHub. Sube el contenido de esta carpeta, conservando `public/index.html`, `public/config.js`, `supabase.sql` y `render.yaml` en sus ubicaciones.
2. En https://dashboard.render.com/ elige New > Static Site y conecta el repositorio. Nombre: `estrato-3d` (o uno disponible); Branch: main; Build Command: `echo ESTRATO`; Publish Directory: `public`. Root Directory vacío. No uses Web Service.
3. Pulsa Deploy Static Site y abre la URL que Render te asigne. También puedes usar el Blueprint incluido en lugar de la configuración manual.
4. Entra con el correo y contraseña creados en Supabase. Desde otro dispositivo entra con el mismo usuario. Para comprobar aislamiento, crea un segundo usuario de prueba y verifica que no vea los datos del primero; luego elimínalo si no lo necesitas.

## 3. Migración de tus datos
En la versión local, Ajustes > Descargar respaldo JSON. En la versión web, inicia sesión, Ajustes > Restaurar respaldo. Importar reemplaza el taller actual. Conserva el archivo original. No se migran automáticamente datos de archivos HTML locales.

## 4. Prueba y operación
- Crea una impresión de prueba con 46,41 g y 3 h 53 min; con $22/kg, material = $1,02. Los costos adicionales dependen de la configuración.
- Espera el indicador Sincronizado, abre otro dispositivo, pulsa actualizar (↻) y verifica el registro. El taller se actualiza también al volver a una pestaña en Granja/Historial sin edición abierta.
- Si guardas desde dos dispositivos con la misma revisión, se detecta el conflicto; descarga los cambios pendientes y luego carga la versión de la nube. No se fusionan los cambios automáticamente. El JSON pendiente representa el taller completo: no lo restaures encima de datos nuevos sin revisar y reconciliar los cambios.
- Si falla la conexión, la app conserva los cambios pendientes en memoria y bloquea nuevas ediciones hasta confirmar guardado o descartar. Reintenta o exporta el JSON antes de cerrar; no hay modo offline persistente. Haz copias periódicas.
- Si olvidaste la contraseña, administra el usuario desde Supabase Auth (no hay recuperación autónoma en esta versión).
- No se conecta físicamente con la impresora; el registro es manual como en la versión anterior.
- Se usa una fila JSON por usuario con revisión optimista para preservar compatibilidad con los respaldos existentes. Es una arquitectura inicial para un taller pequeño; no es una base normalizada ni una herramienta multiusuario compartida. El servicio real requiere configurar y comprobar Supabase y Render.

Documentación: https://render.com/docs/static-sites ; https://supabase.com/docs/guides/getting-started/api-keys ; https://supabase.com/docs/guides/database/postgres/row-level-security
