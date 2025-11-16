-- Reassign: Mover las 3 lecciones a la Unidad 1 (El Explorador (El Puntero))
-- Uso idempotente: asegúrate de revisar en un entorno de prueba antes de ejecutar en producción.

BEGIN;

-- 1) Asegurar que la unidad 1 exista (crea si falta)
INSERT INTO public.units (title, description, order_index)
SELECT 'El Explorador (El Puntero)', 'Unidad inicial: enseñar el puntero, clic y teclado mediante ejercicios gamificados.', 100
WHERE NOT EXISTS (
  SELECT 1 FROM public.units WHERE title = 'El Explorador (El Puntero)'
);

-- 2) Obtener el id de la unidad destino
WITH dest AS (
  SELECT id FROM public.units WHERE title = 'El Explorador (El Puntero)' LIMIT 1
)
-- 3) Reasignar por título las lecciones que queremos en esta unidad
UPDATE public.lessons l
SET unit_id = (SELECT id FROM dest),
    order_index = CASE
      WHEN l.title ILIKE 'Uso básico del teclado' THEN 100
      WHEN l.title ILIKE 'Moviendo el Puntero%' THEN 101
      WHEN l.title ILIKE 'El Clic Izquierdo%' THEN 102
      ELSE l.order_index
    END,
    level = 'basico'
FROM dest
WHERE l.title ILIKE 'Uso básico del teclado'
   OR l.title ILIKE 'Moviendo el Puntero%'
   OR l.title ILIKE 'El Clic Izquierdo%';

-- 4) Asegurar que no haya otras lecciones apuntando a esta unidad fuera del rango 100..102
UPDATE public.lessons
SET unit_id = NULL, level = NULL
WHERE unit_id = (SELECT id FROM public.units WHERE title = 'El Explorador (El Puntero)')
  AND order_index NOT BETWEEN 100 AND 102;

COMMIT;

-- Verificaciones sugeridas:
-- SELECT id, title, order_index, unit_id, level FROM public.lessons WHERE order_index BETWEEN 100 AND 102 ORDER BY order_index;
-- SELECT id, title, order_index FROM public.units WHERE title = 'El Explorador (El Puntero)';
