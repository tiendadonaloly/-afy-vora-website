# AFYVORA STORE — estado del backend

Rama de trabajo: `afyvorastore/orders-admin-foundation`.
Repositorio: `tiendadonaloly/-afy-vora-website`.
La rama `main` y la página pública no se modifican.

## Catálogo y moneda
Moneda confirmada: USD.
Catálogo inicial:
1. Catálogos digitales para comercios.
2. Paquetes de publicidad para redes sociales.
3. Plantillas profesionales y administrativas para pequeños negocios.
Ampliaciones propuestas:
- Diseños editables para promociones y ofertas.
- Calendarios de publicaciones para redes sociales.
- Tarjetas de presentación digitales.
- Menús y listas de precios digitales.
- Packs de documentos y formularios para pequeños negocios.

## Propuesta de precios — pendiente de aprobación
| Producto | Contenido sugerido | Precio propuesto |
|---|---|---:|
| Catálogo digital para comercios | Catálogo editable básico | $4.99 |
| Pack de publicidad para redes | 10 diseños editables | $3.99 |
| Plantillas profesionales para negocios | Paquete administrativo editable | $3.99 |
| Diseños de promociones y ofertas | 10 diseños editables | $2.99 |
| Calendario de publicaciones | Calendario mensual editable | $1.99 |
| Tarjetas de presentación digitales | 3 modelos editables | $1.99 |
| Menús y listas de precios | 3 modelos editables | $2.99 |
| Pack de documentos y formularios | Formularios básicos editables | $4.99 |

Precios sugeridos, no definitivos. Los archivos finales y formatos deben prepararse antes de vender. No mostrar productos o precios ficticios como reales.

## Administrador
- Correo de administración confirmado por el usuario: `armandofloresyturriaga28@gmail.com`.
- Este correo queda designado como único administrador inicial previsto.
- La cuenta todavía NO ha sido invitada, creada ni verificada en Supabase Auth.
- No se han configurado contraseñas, sesiones ni roles; nunca solicitar ni almacenar la contraseña del usuario en el repositorio o en el chat.
- Antes de activar operaciones administrativas debe verificarse el correo y asignarse un rol confiable en servidor.

## Infraestructura Supabase
- Organización: AFYVORA STORE (plan Free).
- Proyecto: `afyvorastore`; ref `egiputaukfdxrvrqetgv`.
- URL: `https://egiputaukfdxrvrqetgv.supabase.co`.
- Región: `us-east-2`; estado comprobado: ACTIVE_HEALTHY.
- Cinco tablas: `products`, `orders`, `order_items`, `deliverables`, `admin_audit_log`.
- RLS activado en las cinco tablas.
- La lectura pública de productos activos es la única política de cliente añadida.
- Los roles anon/authenticated no tienen permisos directos sobre pedidos, artículos, archivos ni auditoría.
- Se revocó la ejecución pública de `public.rls_auto_enable()`.

## Auditoría técnica
- Las cinco tablas están vacías.
- No hay Edge Functions desplegadas.
- Supabase reporta cuatro hallazgos informativos de RLS activado sin políticas en `orders`, `order_items`, `deliverables` y `admin_audit_log`. Se mantienen cerradas por defecto.
- Hay dos avisos informativos de claves foráneas sin índice, optimizables posteriormente.
- No se detectaron hallazgos críticos en la revisión realizada.

## Flujo acordado
1. El cliente elige un producto y envía el pedido.
2. El servidor valida producto y precio.
3. El pedido queda en `pending_payment`.
4. El contacto de confianza confirma el pago fuera de la web.
5. El administrador inicia sesión y pulsa **ACEPTAR PAGO**.
6. El servidor verifica identidad/rol y estado, registra la aprobación y habilita la entrega.
7. El cliente recibe un enlace temporal a un archivo privado.
8. La aprobación debe ser idempotente y auditada.

## Pendiente antes de abrir la tienda
- Cargar productos reales, precios aprobados y archivos finales.
- Configurar e invitar al administrador en Supabase Auth.
- Crear bucket privado y cargar entregables.
- Desarrollar y desplegar funciones seguras de pedidos, aprobación y descarga.
- Conectar la web de pruebas con Supabase.
- Probar el flujo completo en móvil y escritorio.

## Seguridad obligatoria
- Claves secretas solo en el servidor; nunca en HTML/JavaScript público.
- RLS en tablas expuestas.
- El cliente no puede cambiar estados, aprobar pedidos ni leer entregables privados.
- Verificar rol administrativo en servidor para toda acción sensible.
- Archivos en bucket privado y enlaces firmados con caducidad.
- Validar catálogo, cantidades y precios en servidor.
- Limitar abuso y validar entradas.
- No recoger números completos de tarjetas ni credenciales de pago.

## Criterios de aceptación
- Un pedido nuevo queda pendiente y no permite descargar.
- Una sesión no administrativa no puede aprobar.
- Un administrador puede aprobar una sola vez.
- Solo tras aprobar se genera la entrega.
- Un enlace vencido deja de funcionar.
- Aprobación y entrega quedan auditadas.
- Flujo completo probado en móvil y escritorio.
