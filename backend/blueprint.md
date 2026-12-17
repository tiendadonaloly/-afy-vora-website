# AFYVORA STORE — motor de pedidos y entrega

Este trabajo vive en la rama `afyvorastore/orders-admin-foundation`. No modifica la página publicada ni la rama `main`.

## Flujo acordado
1. El cliente elige un producto digital y envía el pedido.
2. El sistema registra el pedido como `pending_payment` y genera un código de referencia.
3. El administrador recibe aviso de que hay un pedido pendiente.
4. El contacto de confianza en Las Vegas confirma el pago por el canal externo acordado.
5. El administrador inicia sesión y pulsa **Aceptar pago**.
6. El backend verifica permisos y estado, registra quién aprobó y cuándo, y crea una entrega protegida.
7. El cliente recibe un enlace temporal de descarga. Nunca se entrega antes de la aprobación.

## Componentes que se implementarán
- Catálogo de productos digitales y archivos privados.
- Creación de pedidos sin procesar pagos dentro de la web.
- Panel privado con inicio de sesión y lista de pedidos.
- Acción de aprobación protegida en servidor (no basta con ocultar un botón en el navegador).
- Entrega con enlaces temporales y registro de auditoría.
- Avisos de pedidos nuevos y de entrega completada.

## Modelo de datos previsto
- `products`: nombre, descripción, precio mostrado, activo.
- `orders`: referencia pública aleatoria, datos mínimos del comprador, total, estado, fechas.
- `order_items`: producto, cantidad y precio acordado en el momento del pedido.
- `deliverables`: archivo privado asociado al producto/pedido.
- `admin_audit_log`: quién aprobó, acción y fecha.
- Estados: `pending_payment`, `paid_approved`, `delivered`, `cancelled`.

## Seguridad obligatoria
- No guardar claves secretas en HTML/JavaScript público.
- RLS en todas las tablas expuestas.
- Solo administradores autorizados pueden aprobar pedidos.
- La aprobación debe ser idempotente: dos pulsaciones no duplican la entrega.
- Archivos en almacenamiento privado; enlaces firmados con caducidad.
- Validar precio y productos en el servidor; no confiar en el total enviado por el navegador.
- No recoger números completos de tarjetas ni credenciales de pago.

## Pendiente antes de activar el backend
La rama no tiene conexión con una base de datos. Para habilitar pedidos reales hace falta crear un proyecto Supabase NUEVO y separado de La Vitrina y de El Súper del Barrio. Primero hay que comprobar y mostrar el coste, elegir la organización y obtener autorización explícita si hay algún cargo. No se ha creado ni modificado ningún proyecto Supabase.

## Pruebas de aceptación
- Un pedido nuevo queda pendiente y no permite descargar.
- Un usuario no administrador no puede aprobar.
- Un administrador puede aprobar una sola vez.
- Solo después de aprobar se emite la descarga.
- Un enlace vencido deja de funcionar.
- La aprobación y la entrega quedan auditadas.
