-- Remove duplicate 'Uso básico del teclado' lessons, keep the oldest by id (or adapted rule)
-- Idempotente: safe to run multiple times.

BEGIN;

-- Find canonical id to keep (smallest id) among lessons with that title and order_index 100
WITH candidates AS (
  SELECT id
  FROM public.lessons
  WHERE title ILIKE 'Uso básico del teclado' AND order_index = 100
  ORDER BY id
)
, keep AS (
  SELECT id FROM candidates LIMIT 1
)
-- Delete others
DELETE FROM public.lessons
WHERE title ILIKE 'Uso básico del teclado'
  AND order_index = 100
  AND id NOT IN (SELECT id FROM keep);

COMMIT;

-- Verify:
-- SELECT id, title, order_index FROM public.lessons WHERE title ILIKE 'Uso básico del teclado' ORDER BY id;
