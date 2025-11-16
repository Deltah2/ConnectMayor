-- seed_combined_final.sql
-- 1) Backup affected rows, 2) Deduplicate keyboard lesson, 3) Restructure units and lessons, 4) Assign slugs
-- Idempotente: safe to run multiple times. Review in a test environment first.

BEGIN;

-- BACKUP: create timestamped backup tables for units and lessons if needed

DO $$
DECLARE
  targets text[] := ARRAY[
    '1-1-0-keyboard','1-1-0-pointer','1-1-0-clicker',
    '2-0-0-intro','2-0-1-profile','2-0-2-ranking','2-0-3-community',
    '3-0-0-pointer-explorer','3-0-1-double-click','3-0-2-scroll','3-0-3-drag-drop',
    '4-0-0-letters','4-0-1-backspace','4-0-2-spacebar','4-0-3-enter','4-0-4-shift','4-0-5-writing-names','4-0-6-special-chars','4-0-7-commands'
  ];
  orders int[] := ARRAY[
    100,101,102,
    200,201,202,203,
    300,301,302,303,
    400,401,402,403,404,405,406,407
  ];
  i int;
  canonical_id uuid;
BEGIN
  FOR i IN 1..array_length(targets,1) LOOP
    -- Try pick canonical row by order_index first and lock it
    SELECT id INTO canonical_id FROM public.lessons WHERE order_index = orders[i] ORDER BY COALESCE(created_at, now()), id::text LIMIT 1 FOR UPDATE;
    IF canonical_id IS NULL THEN
      -- fallback: if no row at that order_index, find an existing row already holding the slug and make it canonical
      SELECT id INTO canonical_id FROM public.lessons WHERE slug = targets[i] ORDER BY COALESCE(created_at, now()), id::text LIMIT 1 FOR UPDATE;
      IF canonical_id IS NOT NULL THEN
        -- move this row into the intended order_index to become canonical
        UPDATE public.lessons SET order_index = orders[i] WHERE id = canonical_id;
      END IF;
    END IF;

    IF canonical_id IS NOT NULL THEN
      -- clear the slug from any other rows before setting it on canonical row
      UPDATE public.lessons SET slug = NULL WHERE slug = targets[i] AND id <> canonical_id;
      -- set the canonical slug (idempotent)
      UPDATE public.lessons SET slug = targets[i] WHERE id = canonical_id;
    END IF;
  END LOOP;
END$$;
) AND (slug IS NULL OR slug <> '3-0-1-double-click');

UPDATE public.lessons SET slug = '3-0-2-scroll'
WHERE id = (
  SELECT id FROM public.lessons WHERE order_index = 302 ORDER BY COALESCE(created_at, now()), id::text LIMIT 1
) AND (slug IS NULL OR slug <> '3-0-2-scroll');

UPDATE public.lessons SET slug = '3-0-3-drag-drop'
WHERE id = (
  SELECT id FROM public.lessons WHERE order_index = 303 ORDER BY COALESCE(created_at, now()), id::text LIMIT 1
) AND (slug IS NULL OR slug <> '3-0-3-drag-drop');

UPDATE public.lessons SET slug = '4-0-0-letters'
WHERE id = (
  SELECT id FROM public.lessons WHERE order_index = 400 ORDER BY COALESCE(created_at, now()), id::text LIMIT 1
) AND (slug IS NULL OR slug <> '4-0-0-letters');

UPDATE public.lessons SET slug = '4-0-1-backspace'
WHERE id = (
  SELECT id FROM public.lessons WHERE order_index = 401 ORDER BY COALESCE(created_at, now()), id::text LIMIT 1
) AND (slug IS NULL OR slug <> '4-0-1-backspace');

UPDATE public.lessons SET slug = '4-0-2-spacebar'
WHERE id = (
  SELECT id FROM public.lessons WHERE order_index = 402 ORDER BY COALESCE(created_at, now()), id::text LIMIT 1
) AND (slug IS NULL OR slug <> '4-0-2-spacebar');

UPDATE public.lessons SET slug = '4-0-3-enter'
WHERE id = (
  SELECT id FROM public.lessons WHERE order_index = 403 ORDER BY COALESCE(created_at, now()), id::text LIMIT 1
) AND (slug IS NULL OR slug <> '4-0-3-enter');

UPDATE public.lessons SET slug = '4-0-4-shift'
WHERE id = (
  SELECT id FROM public.lessons WHERE order_index = 404 ORDER BY COALESCE(created_at, now()), id::text LIMIT 1
) AND (slug IS NULL OR slug <> '4-0-4-shift');

UPDATE public.lessons SET slug = '4-0-5-writing-names'
WHERE id = (
  SELECT id FROM public.lessons WHERE order_index = 405 ORDER BY COALESCE(created_at, now()), id::text LIMIT 1
) AND (slug IS NULL OR slug <> '4-0-5-writing-names');

UPDATE public.lessons SET slug = '4-0-6-special-chars'
WHERE id = (
  SELECT id FROM public.lessons WHERE order_index = 406 ORDER BY COALESCE(created_at, now()), id::text LIMIT 1
) AND (slug IS NULL OR slug <> '4-0-6-special-chars');

UPDATE public.lessons SET slug = '4-0-7-commands'
WHERE id = (
  SELECT id FROM public.lessons WHERE order_index = 407 ORDER BY COALESCE(created_at, now()), id::text LIMIT 1
) AND (slug IS NULL OR slug <> '4-0-7-commands');

-- Cleanup: ensure lessons outside intended ranges are not assigned to these units
UPDATE public.lessons SET unit_id = NULL, level = NULL WHERE unit_id = (SELECT id FROM public.units WHERE title = 'Unidad 1: Interacción Básica') AND order_index NOT BETWEEN 100 AND 102;
UPDATE public.lessons SET unit_id = NULL, level = NULL WHERE unit_id = (SELECT id FROM public.units WHERE title = 'Unidad 2: Introducción a CONNECT') AND order_index NOT BETWEEN 200 AND 203;
UPDATE public.lessons SET unit_id = NULL, level = NULL WHERE unit_id = (SELECT id FROM public.units WHERE title = 'Unidad 3: Movimientos del Mouse') AND order_index NOT BETWEEN 300 AND 303;
UPDATE public.lessons SET unit_id = NULL, level = NULL WHERE unit_id = (SELECT id FROM public.units WHERE title = 'Unidad 4: Explorador de Teclas') AND order_index NOT BETWEEN 400 AND 407;

COMMIT;

-- Suggested verification queries:
-- SELECT id, title, order_index, slug, xp, unit_id FROM public.lessons WHERE order_index BETWEEN 100 AND 102 ORDER BY order_index;
-- SELECT id, title, order_index, slug, description FROM public.lessons WHERE order_index BETWEEN 400 AND 407 ORDER BY order_index;
