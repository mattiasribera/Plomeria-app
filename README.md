# Plomería — Órdenes de Trabajo

Aplicación web para registrar órdenes de trabajo de plomería, con ítems de mano de obra y materiales, fotos y exportación a Excel.

![Pantalla de inicio de sesión](docs/screenshots/login.png)

## Demo en vivo

**https://plomeria-demo.vercel.app** — en el inicio de sesión, "Demo: entra con un clic" abre la cuenta de administradora o la de un plomero. Los datos son inventados; ver [`supabase/demo/`](./supabase/demo/README.md).

## Qué hace

- **Autenticación** con Supabase Auth: registro, inicio de sesión y recuperación de contraseña por correo (`src/components/AuthForm.tsx`).
- **Roles** `worker` y `admin` guardados en la tabla `profiles`. El middleware redirige a `/auth/login` a los usuarios sin sesión y a `/dashboard` a quien no es administrador e intenta entrar a `/admin`.
- **Órdenes de trabajo**: el trabajador crea órdenes con ubicación, fechas, solicitante, número de remito y descripción. El panel agrupa las órdenes por estado (`pending`, `in_progress`, `completed`).
- **Ítems** de mano de obra y de materiales con cantidad, unidad y precio unitario (montos en Bs.).
- **Fotos** de cada orden, subidas a Supabase Storage (bucket `work-photos`).
- **Panel de administración** (`/admin`): lista todas las órdenes; el administrador completa cada orden cargando sus ítems con precios, y al guardar se calculan los totales y la orden pasa a `completed`.
- **Exportación a Excel** (`/api/export/[id]`): genera un `.xlsx` con ExcelJS siguiendo una planilla fija. El endpoint verifica que el usuario sea dueño de la orden o administrador.

## Stack

- Next.js 16 (App Router, Server Components, `cacheComponents`) y React 19
- TypeScript
- Supabase: PostgreSQL con Row Level Security, Auth y Storage (`@supabase/ssr`)
- Tailwind CSS 4
- ExcelJS

## Ejecutar localmente

Requisitos: Node.js 20 o superior y un proyecto de Supabase.

1. Crear las tablas, políticas y funciones ejecutando `supabase/schema.sql` en el editor SQL de Supabase. En una base creada antes del 29/11/2026, ejecutar además `supabase/migrations/20261129_protect_roles_and_order_owner.sql`.
2. Crear en Supabase Storage un bucket llamado `work-photos` (las políticas sugeridas están comentadas al final de `schema.sql`).
3. Configurar las variables de entorno:

   ```bash
   cp .env.example .env.local
   # completar NEXT_PUBLIC_SUPABASE_URL y NEXT_PUBLIC_SUPABASE_ANON_KEY
   ```

4. Instalar dependencias e iniciar el servidor de desarrollo:

   ```bash
   npm ci
   npm run dev
   ```

5. Abrir <http://localhost:3000>. Para usar el panel de administración, cambiar a `admin` el campo `role` del perfil desde Supabase.

Otros comandos: `npm run build` (compilación de producción), `npm start` y `npm run lint`.

Si se accede al servidor de desarrollo desde otra máquina, agregar su dirección a `server.allowedHosts` en `next.config.ts`. El dominio de imágenes permitido en `images.remotePatterns` debe coincidir con el proyecto de Supabase usado.

## Estructura

```
src/
├── app/
│   ├── auth/            # login y registro
│   ├── dashboard/       # órdenes del usuario agrupadas por estado
│   ├── work-orders/     # nueva orden y detalle
│   ├── admin/           # panel de administración
│   └── api/export/[id]/ # descarga de la orden en Excel
├── components/          # formularios, fotos, selector de fecha, navegación
├── lib/
│   ├── supabase/        # clientes de navegador/servidor y middleware de sesión
│   ├── actions/         # Server Actions
│   └── export-excel.ts  # generación de la planilla
└── middleware.ts
supabase/schema.sql      # esquema, políticas RLS, triggers y función RPC
supabase/migrations/     # cambios para bases ya creadas
```

## Estado

MVP en desarrollo.

- No hay pruebas automatizadas.
- `supabase/schema.sql` solo define políticas RLS para que cada usuario acceda a sus propias órdenes; el panel de administración necesita políticas adicionales para que un `admin` lea y complete órdenes de otros usuarios, y esas políticas no están en el archivo.
- `schema.sql` incluye la función `create_work_order_transaction`, pero la aplicación ya no la usa: crea las órdenes con un `insert` directo.
- El bucket `work-photos` es público: cualquier persona con la URL de una foto puede verla.

## Licencia

Código bajo licencia MIT: ver [`LICENSE`](./LICENSE).
