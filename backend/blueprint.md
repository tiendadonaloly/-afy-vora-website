# AFYVORA STORE — estado del backend

Rama de trabajo: `afyvorastore/orders-admin-foundation`.
Repositorio: `tiendadonaloly/-afy-vora-website`.
La rama `main` y la página pública no se modifican.

## Catálogo inicial confirmado
1. Catálogos digitales para comercios.
2. Paquetes de publicidad para redes sociales.
3. Plantillas profesionales y administrativas para pequeños negocios.

## Ampliaciones propuestas
- Diseños editables para promociones y ofertas.
- Calendarios de publicaciones para redes sociales.
- Tarjetas de presentación digitales.
- Menús y listas de precios digitales.
- Packs de documentos y formularios para pequeños negocios.

## Moneda y propuesta de precios
- Moneda confirmada: dólar estadounidense (USD).
- Propuesta de lanzamiento, pendiente de aprobación y de crear los archivos reales:

| Producto | Contenido sugerido | Precio propuesto |
|---|---|---:|
| Catálogo digital para comercios | Catálogo editable básico | $4.99 |
| Pack de publicidad para redes | 10 diseños editables | $3.99 |
| Plantillas profesionales para negocios | Paquete básico administrativo editable | $3.99 |
| Diseños de promociones y ofertas | 10 diseños editables | $2.99 |
| Calendario de publicaciones | Calendario mensual editable | $1.99 |
| Tarjetas de presentación digitales | 3 modelos editables | $1.99 |
| Menús y listas de precios | 3 modelos editables | $2.99 |
| Pack de documentos y formularios | Formularios básicos editables | $4.99 |

Los precios son propuestas, no precios definitivos ni productos disponibles. Antes de vender cada artículo hay que preparar y revisar su archivo, especificar el formato incluido y comprobar que el contenido sea original. No publicar precios ni archivos de demostración como productos reales. Los importes actuales de la web son demostrativos.

## Infraestructura creada
- Organización Supabase: AFYVORA STORE (plan Free).
- Proyecto: `afyvorastore`; ref `egiputaukfdxrvrqetgv`.
- URL: `https://egiputaukfdxrvrqetgv.supabase.co`.
- Región: `us-east-2`; estado comprobado: ACTIVE_HEALTHY.
- Cinco tablas creadas: `products`, `orders`, `order_items`, `deliverables`, `admin_audit_log`.
- RLS activado en las cinco tablas.
- La lectura pública de productos activos es la única política de cliente añadida.
- Los roles anon/authenticated no tienen permisos directos sobre pedidos, artículos, archivos ni auditoría.
- Se revocó la ejecución pública de `public.rls_auto_enable()`.

## Auditoría técnica reciente
- Se inspeccionaron las cinco tablas, columnas, relaciones y estado de RLS.
- Las cinco tablas están vacías; todavía no hay productos ni pedidos.
- No hay Edge Functions desplegadas.
- El chequeo de Supabase reporta cuatro hallazgos informativos de RLS activado sin políticas en `orders`, `order_items`, `deliverables` y `admin_audit_log`. Esto mantiene esas tablas cerradas por defecto; no abrirlas al público para eliminar el aviso.
- También aparecen dos avisos informativos de claves foráneas sin índice. Se pueden optimizar después, sin afectar la apertura inicial.
- No se detectaron hallazgos críticos ni advertencias en esta revisión; los avisos informativos anteriores siguen visibles.

## Flujo de negocio acordado
1. El cliente elige un producto y envía el pedido.
2. El servidor valida el producto y el precio; nunca confía en importes enviados por el navegador.
3. El pedido queda en `pending_payment`.
4. El contacto de confianza confirma el pago fuera de la web.
5. El administrador inicia sesión y pulsa **ACEPTAR PAGO**.
6. El servidor verifica la identidad/rol y el estado del pedido, registra la aprobación y permite la entrega.
7. El cliente recibe un enlace temporal a un archivo de almacenamiento privado.
8. La aprobación debe ser idempotente y quedar auditada.

## Lo que todavía NO está activado
- No se han cargado productos reales, precios aprobados ni archivos finales.
- No existe el proceso seguro de creación de pedidos desde la web.
- No se ha configurado el administrador autenticado.
- No se ha creado el bucket privado ni cargado entregables.
- No se han desplegado ni probado Edge Functions de creación/aprobación/descarga.
- La web pública todavía no está conectada a Supabase.
- No se han realizado pedidos de prueba de extremo a extremo.

## Seguridad obligatoria antes de abrir pedidos
- Mantener claves secretas únicamente en el entorno servidor; nunca en HTML/JavaScript público.
- RLS en todas las tablas expuestas.
- El cliente no puede cambiar estado, aprobar pedidos ni leer entregables privados.
- Verificar rol administrativo en servidor en cada acción sensible.
- Archivos en bucket privado y enlaces firmados con caducidad.
- Validar catálogo, cantidad y precio en servidor.
- Limitar abuso de creación de pedidos y validar entradas.
- No recoger números completos de tarjetas ni credenciales de pago.

## Criterios de aceptación antes de publicar
- Un pedido nuevo queda pendiente y no permite descargar.
- Una sesión no administrativa no puede aprobar.
- Un administrador puede aprobar una sola vez.
- Solo tras aprobar se genera la entrega.
- Un enlace vencido deja de funcionar.
- La aprobación y entrega quedan auditadas.
- El flujo completo se prueba en móvil y escritorio.
