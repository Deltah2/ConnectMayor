
-- Crear unidad si no existe (uso SELECT ... WHERE NOT EXISTS para evitar depender de constraint)
INSERT INTO public.units (title, description, order_index)
SELECT 'El Explorador (El Puntero)', 'Unidad inicial: enseñar el puntero, clic, doble clic y scroll mediante ejercicios gamificados.', 100
WHERE NOT EXISTS (
  SELECT 1 FROM public.units WHERE title = 'El Explorador (El Puntero)'
);

-- Insertar cada lección solo si no existe una con el mismo order_index (rango 100-106)
INSERT INTO public.lessons (title, description, xp, order_index)
SELECT 'Uso básico del teclado', 'Aprender a escribir y borrar usando el teclado. Ejercicio práctico de 8 palabras en 60 segundos.', 50, 100
WHERE NOT EXISTS (SELECT 1 FROM public.lessons WHERE order_index = 100);

INSERT INTO public.lessons (title, description, xp, order_index)
SELECT 'Moviendo el Puntero (El Imán)', 'Teoría: Esta es la flecha (puntero). Se mueve cuando mueves el ratón. Ejercicio: Sigue el círculo y mantén el puntero encima durante 10 segundos.', 10, 101
WHERE NOT EXISTS (SELECT 1 FROM public.lessons WHERE order_index = 101);

INSERT INTO public.lessons (title, description, xp, order_index)
SELECT 'El Clic Izquierdo (El Botón)', 'Teoría: El botón izquierdo es para accionar cosas. Ejercicio: Revienta las burbujas — aparecen 10 burbujas; haz clic para reventarlas.', 10, 102
WHERE NOT EXISTS (SELECT 1 FROM public.lessons WHERE order_index = 102);

-- Asignar unit_id y level a las lecciones recién insertadas (si la unidad existe)
-- En esta unidad solo queremos las lecciones 100..102 (Teclado, Puntero, Clicker)
UPDATE public.lessons
SET unit_id = (SELECT id FROM public.units WHERE title='El Explorador (El Puntero)'), level='basico'
WHERE order_index BETWEEN 100 AND 102;

-- Limpiar unit_id/level de lecciones antiguas que no deben pertenecer a esta unidad
UPDATE public.lessons
SET unit_id = NULL, level = NULL
WHERE order_index NOT BETWEEN 100 AND 102
  AND unit_id = (SELECT id FROM public.units WHERE title='El Explorador (El Puntero)');

-- Añadir columna slug para identificar lecciones por un identificador legible (idempotente)
ALTER TABLE public.lessons
  ADD COLUMN IF NOT EXISTS slug text;

CREATE UNIQUE INDEX IF NOT EXISTS lessons_slug_idx ON public.lessons(slug);

-- Assign slug to lessons we know should have one (pointer lesson included)
UPDATE public.lessons
SET slug = '1-1-0-pointer'
WHERE order_index = 101
  AND (slug IS NULL OR slug <> '1-1-0-pointer');

-- Idempotent ensure for pointer lesson: insert if missing and ensure fields
INSERT INTO public.lessons (title, description, xp, order_index)
SELECT
  'Moviendo el Puntero (El Imán)',
  'Teoría: Esta es la flecha (puntero). Se mueve cuando mueves el ratón. Ejercicio: Sigue el círculo y mantén el puntero encima durante 10 segundos.',
  10,
  101
WHERE NOT EXISTS (SELECT 1 FROM public.lessons WHERE order_index = 101);

UPDATE public.lessons
SET title = 'Moviendo el Puntero (El Imán)',
    description = 'Teoría: Esta es la flecha (puntero). Se mueve cuando mueves el ratón. Ejercicio: Sigue el círculo y mantén el puntero encima durante 10 segundos.',
    xp = 10
WHERE order_index = 101
  AND (title IS DISTINCT FROM 'Moviendo el Puntero (El Imán)' OR description IS DISTINCT FROM 'Teoría: Esta es la flecha (puntero). Se mueve cuando mueves el ratón. Ejercicio: Sigue el círculo y mantén el puntero encima durante 10 segundos.' OR xp IS DISTINCT FROM 10);

-- Assign unit_id and level for the pointer lesson explicitly
UPDATE public.lessons
SET unit_id = (SELECT id FROM public.units WHERE title = 'El Explorador (El Puntero)'),
    level = 'basico'
WHERE order_index = 101
  AND (unit_id IS NULL OR level IS NULL OR level <> 'basico');

-- Ensure slug again (safe no-op if already set)
UPDATE public.lessons
SET slug = '1-1-0-pointer'
WHERE order_index = 101
  AND (slug IS NULL OR slug <> '1-1-0-pointer');

-- Quick verify
-- SELECT id, title, slug, order_index, xp FROM public.lessons WHERE order_index = 101;
