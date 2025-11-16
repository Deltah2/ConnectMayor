-- Assign canonical slugs for the three lessons in Unidad 1.1
-- Idempotent updates: set slugs only when missing or different

BEGIN;

-- Ensure slug column exists
ALTER TABLE public.lessons ADD COLUMN IF NOT EXISTS slug text;

-- Assign slugs
UPDATE public.lessons
SET slug = '1-1-0-keyboard'
WHERE title ILIKE 'Uso básico del teclado'
  AND (slug IS NULL OR slug <> '1-1-0-keyboard');

UPDATE public.lessons
SET slug = '1-1-0-pointer'
WHERE title ILIKE 'Moviendo el Puntero%'
  AND (slug IS NULL OR slug <> '1-1-0-pointer');

UPDATE public.lessons
SET slug = '1-1-0-clicker'
WHERE title ILIKE 'El Clic Izquierdo%'
  AND (slug IS NULL OR slug <> '1-1-0-clicker');

-- Optional: create unique index if not exists (may fail if duplicates exist)
DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_class c JOIN pg_namespace n ON n.oid = c.relnamespace WHERE c.relname = 'lessons_slug_idx'
  ) THEN
    BEGIN
      CREATE UNIQUE INDEX lessons_slug_idx ON public.lessons(slug);
    EXCEPTION WHEN others THEN
      RAISE NOTICE 'Could not create unique index lessons_slug_idx (duplicates?).';
    END;
  END IF;
END$$;

COMMIT;

-- Verify:
-- SELECT id, title, slug FROM public.lessons WHERE order_index BETWEEN 100 AND 102 ORDER BY order_index;
