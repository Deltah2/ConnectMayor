# CONNECT (Vite + React + Tailwind + Supabase)

Plataforma base para probar la base de datos y el flujo de progreso con Supabase.

## Setup rápido

1. Copia `.env.example` a `.env` y rellena `VITE_SUPABASE_URL` y `VITE_SUPABASE_ANON_KEY`.
2. En Supabase Studio:
   - Ejecuta los archivos de migración en `db/` en orden: `schema.sql`, `policies.sql`, `migration_public_profile.sql`, `migration_friendships.sql`, `migration_community_posts.sql`, etc.
   - (Opcional) Ejecuta `db/seed.sql` y `db/seed_combined_final.sql` para datos de ejemplo.
3. Instala dependencias: `npm install`
4. Arranca el dev server: `npm run dev`

## Scripts

- `npm run dev` – desarrollo
- `npm run build` – build de producción
- `npm run preview` – vista previa

## Estructura

- `src/lib/supabaseClient.ts` – cliente Supabase
- `src/lib/progress.ts` – llamadas para progreso y XP
- `src/hooks/useAuth.tsx` – contexto de autenticación
- `src/pages/*` – páginas (Login, Profile, Community, etc.)
- `src/components/*` – componentes reutilizables
- `db/*` – migraciones y seeds de base de datos

## Features

- Autenticación con Supabase Auth
- Perfiles de usuario con amigos, posts, comentarios
- Comunidad con posts, likes, saves
- Ranking y progreso de lecciones
- Notificaciones en tiempo real

Seguridad
- Nunca publiques ni subas a repositorios tu clave anon real en README o issues. Usa `.env` local.
