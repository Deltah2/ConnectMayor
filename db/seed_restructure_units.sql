-- seed_restructure_units.sql
-- Reestructuración de Unidades y Lecciones (idempotente)
-- Crea/asegura Unidades 1..4 y sus lecciones según especificación del product owner.
-- Recomendación: ejecutar en entorno de prueba y revisar SELECTs al final.

BEGIN;

-- Ensure slug column exists and unique index placeholder
ALTER TABLE public.lessons ADD COLUMN IF NOT EXISTS slug text;
DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_class c JOIN pg_namespace n ON n.oid = c.relnamespace WHERE c.relname = 'lessons_slug_idx'
  ) THEN
    BEGIN
      -- attempt to create index; if duplicates exist, the DO block will catch it
      CREATE UNIQUE INDEX lessons_slug_idx ON public.lessons(slug);
    EXCEPTION WHEN others THEN
      RAISE NOTICE 'lessons_slug_idx could not be created (duplicates?) - OK to ignore for now.';
    END;
  END IF;
END$$;

-- ---------------------------
-- Unidad 1: Interacción básica
-- ---------------------------
INSERT INTO public.units (title, description, order_index)
SELECT 'Unidad 1: Interacción Básica', 'Uso básico del teclado, movimientos del puntero y clicks.', 100
WHERE NOT EXISTS (SELECT 1 FROM public.units WHERE title = 'Unidad 1: Interacción Básica');

-- Lessons for Unit 1 (order_index 100..102)
INSERT INTO public.lessons (title, description, xp, order_index)
SELECT 'Uso básico del teclado', 'Aprender a escribir y borrar usando el teclado. Ejercicio práctico de 8 palabras en 60 segundos.', 50, 100
WHERE NOT EXISTS (SELECT 1 FROM public.lessons WHERE order_index = 100);

INSERT INTO public.lessons (title, description, xp, order_index)
SELECT 'Moviendo el Puntero (El Imán)', 'Teoría: Esta es la flecha (puntero). Ejercicio: Sigue el círculo y mantén el puntero encima durante 10 segundos.', 10, 101
WHERE NOT EXISTS (SELECT 1 FROM public.lessons WHERE order_index = 101);

INSERT INTO public.lessons (title, description, xp, order_index)
SELECT 'Entrenador de click', 'Entrenador de clicks: alterna entre click izquierdo y derecho. Ejercicio gamificado con 30s y 15 objetivos.', 50, 102
WHERE NOT EXISTS (SELECT 1 FROM public.lessons WHERE order_index = 102);

-- Assign unit_id and level for Unit 1 lessons
UPDATE public.lessons
SET unit_id = (SELECT id FROM public.units WHERE title = 'Unidad 1: Interacción Básica'),
    level = 'basico'
WHERE order_index BETWEEN 100 AND 102;

-- ---------------------------
-- Unidad 2: Introducción y Primeros Pasos
-- ---------------------------
INSERT INTO public.units (title, description, order_index)
SELECT 'Unidad 2: Introducción a CONNECT', 'Inicio, registro, perfil, configuración, progreso y comunidad.', 200
WHERE NOT EXISTS (SELECT 1 FROM public.units WHERE title = 'Unidad 2: Introducción a CONNECT');

-- Lessons for Unit 2 (order_index 200..204)
INSERT INTO public.lessons (title, description, xp, order_index)
SELECT 'Introducción a CONNECT (Inicio y Registro)', 'Bienvenida y cómo usar la plataforma. Registro e inicio de sesión.', 30, 200
WHERE NOT EXISTS (SELECT 1 FROM public.lessons WHERE order_index = 200);

INSERT INTO public.lessons (title, description, xp, order_index)
SELECT 'Perfil y Configuración', 'Cómo editar perfil, avatar, banner y ajustar preferencias.', 20, 201
WHERE NOT EXISTS (SELECT 1 FROM public.lessons WHERE order_index = 201);

INSERT INTO public.lessons (title, description, xp, order_index)
SELECT 'Ranking y Progreso', 'Cómo revisar tu progreso, medallas y ranking global.', 30, 202
WHERE NOT EXISTS (SELECT 1 FROM public.lessons WHERE order_index = 202);

INSERT INTO public.lessons (title, description, xp, order_index)
SELECT 'Comunidad, Amigos y Publicaciones', 'Usar la comunidad: buscar perfiles, enviar amistad, chatear y publicar.', 25, 203
WHERE NOT EXISTS (SELECT 1 FROM public.lessons WHERE order_index = 203);

-- Assign unit_id and level for Unit 2 lessons
UPDATE public.lessons
SET unit_id = (SELECT id FROM public.units WHERE title = 'Unidad 2: Introducción a CONNECT'),
    level = 'basico'
WHERE order_index BETWEEN 200 AND 203;

-- ---------------------------
-- Unidad 3: Movimientos del Mouse (explorador, doble clic, scroll, drag-drop)
-- ---------------------------
INSERT INTO public.units (title, description, order_index)
SELECT 'Unidad 3: Movimientos del Mouse', 'Lecciones sobre puntero, doble clic, scroll y arrastrar-soltar.', 300
WHERE NOT EXISTS (SELECT 1 FROM public.units WHERE title = 'Unidad 3: Movimientos del Mouse');

-- Lessons for Unit 3 (order_index 300..303)
INSERT INTO public.lessons (title, description, xp, order_index)
SELECT 'El Puntero Explorador', 'Lección 1: Sigue y maneja el puntero. Práctica de precisión y seguimiento.', 10, 300
WHERE NOT EXISTS (SELECT 1 FROM public.lessons WHERE order_index = 300);

INSERT INTO public.lessons (title, description, xp, order_index)
SELECT 'El Doble Clic (La Llave Maestra)', 'Lección 2: Aprende a seleccionar y abrir con doble clic.', 10, 301
WHERE NOT EXISTS (SELECT 1 FROM public.lessons WHERE order_index = 301);

INSERT INTO public.lessons (title, description, xp, order_index)
SELECT 'La Rueda Mágica (Scroll)', 'Lección 3: Usar la rueda para navegar contenidos largos.', 10, 302
WHERE NOT EXISTS (SELECT 1 FROM public.lessons WHERE order_index = 302);

INSERT INTO public.lessons (title, description, xp, order_index)
SELECT 'Arrastrar y Soltar', 'Lección 4: Practica arrastrar elementos y soltarlos en objetivos.', 15, 303
WHERE NOT EXISTS (SELECT 1 FROM public.lessons WHERE order_index = 303);

-- Assign unit_id and level for Unit 3 lessons
UPDATE public.lessons
SET unit_id = (SELECT id FROM public.units WHERE title = 'Unidad 3: Movimientos del Mouse'),
    level = 'basico'
WHERE order_index BETWEEN 300 AND 303;

-- ---------------------------
-- Unidad 4: Explorador de Teclas (profundización en teclado)
-- ---------------------------
INSERT INTO public.units (title, description, order_index)
SELECT 'Unidad 4: Explorador de Teclas', 'Profundización en comportamientos y teclas: letras, borrar, espacio, enter, shift, comandos.', 400
WHERE NOT EXISTS (SELECT 1 FROM public.units WHERE title = 'Unidad 4: Explorador de Teclas');

-- Lessons for Unit 4 (order_index 400..407)
INSERT INTO public.lessons (title, description, xp, order_index)
SELECT 'Encontrar letras individuales', 'Concepto: Encontrar letras individuales. Teoría: "El teclado es como una máquina de escribir. Cada tecla tiene una letra, número o símbolo. ¡Vamos a encontrar algunas letras!" Ejercicio: identifica letras individuales mostradas en pantalla.', 10, 400
WHERE NOT EXISTS (SELECT 1 FROM public.lessons WHERE order_index = 400);

INSERT INTO public.lessons (title, description, xp, order_index)
SELECT 'La Goma de Borrar (Backspace)', 'Concepto: La tecla Borrar (Backspace). Teoría: "¿Te equivocaste? ¡No hay problema! La tecla \"Borrar\" (Backspace) es tu goma de borrar mágica. Borra lo que está antes." Ejercicio: corrige palabras usando Backspace.', 5, 401
WHERE NOT EXISTS (SELECT 1 FROM public.lessons WHERE order_index = 401);

INSERT INTO public.lessons (title, description, xp, order_index)
SELECT 'La Barra Espaciadora', 'Concepto: La tecla Espacio. Teoría: "La tecla más larga de abajo se llama \"Espacio\". Es muy importante, sirve para separar las palabras." Ejercicio: completa frases colocando espacios correctamente.', 5, 402
WHERE NOT EXISTS (SELECT 1 FROM public.lessons WHERE order_index = 402);

INSERT INTO public.lessons (title, description, xp, order_index)
SELECT 'El Botón de Acción (Enter)', 'Concepto: La tecla Enter. Teoría: "La tecla \"Enter\" o \"Intro\" es como decir \"¡Listo!\". Se usa para confirmar acciones o para bajar a una nueva línea." Ejercicio: enviar formularios simples y dividir líneas.', 5, 403
WHERE NOT EXISTS (SELECT 1 FROM public.lessons WHERE order_index = 403);

INSERT INTO public.lessons (title, description, xp, order_index)
SELECT 'Las Mayúsculas (Shift)', 'Concepto: Las Mayúsculas usando Shift. Teoría: "Para escribir una letra mayúscula, mantén presionada la tecla \"Shift\" y presiona la letra." Ejercicio: escribir nombres y oraciones con mayúsculas correctas.', 5, 404
WHERE NOT EXISTS (SELECT 1 FROM public.lessons WHERE order_index = 404);

INSERT INTO public.lessons (title, description, xp, order_index)
SELECT 'Escribiendo Nombres (Ejercicio Gamificado)', 'Ejercicio gamificado: "Escribiendo Nombres". Usa Shift y Espacio para escribir nombres en un tiempo límite y gana puntos por precisión.', 15, 405
WHERE NOT EXISTS (SELECT 1 FROM public.lessons WHERE order_index = 405);

INSERT INTO public.lessons (title, description, xp, order_index)
SELECT 'Caracteres Especiales', 'Concepto: caracteres especiales y acentos. Teoría: "Cómo escribir acentos y signos de puntuación (á, é, ¿, ¡)." Ejercicio: insertar caracteres especiales correctamente.', 10, 406
WHERE NOT EXISTS (SELECT 1 FROM public.lessons WHERE order_index = 406);

INSERT INTO public.lessons (title, description, xp, order_index)
SELECT 'Comandos: Copiar / Cortar / Pegar', 'Lección sobre atajos y comandos básicos. Teoría: usar Ctrl/Cmd+C, X, V y atajos relacionados. Ejercicio: practica copiar, cortar y pegar texto en un editor simple.', 15, 407
WHERE NOT EXISTS (SELECT 1 FROM public.lessons WHERE order_index = 407);

-- Assign unit_id and level for Unit 4 lessons
UPDATE public.lessons
SET unit_id = (SELECT id FROM public.units WHERE title = 'Unidad 4: Explorador de Teclas'),
    level = 'intermedio'
WHERE order_index BETWEEN 400 AND 407;

-- ---------------------------
-- Assign canonical slugs for the new lessons (idempotent)
-- ---------------------------
UPDATE public.lessons SET slug = '1-1-0-keyboard' WHERE order_index = 100 AND (slug IS NULL OR slug <> '1-1-0-keyboard');
UPDATE public.lessons SET slug = '1-1-0-pointer' WHERE order_index = 101 AND (slug IS NULL OR slug <> '1-1-0-pointer');
UPDATE public.lessons SET slug = '1-1-0-clicker' WHERE order_index = 102 AND (slug IS NULL OR slug <> '1-1-0-clicker');

UPDATE public.lessons SET slug = '2-0-0-intro' WHERE order_index = 200 AND (slug IS NULL OR slug <> '2-0-0-intro');
UPDATE public.lessons SET slug = '2-0-1-profile' WHERE order_index = 201 AND (slug IS NULL OR slug <> '2-0-1-profile');
UPDATE public.lessons SET slug = '2-0-2-ranking' WHERE order_index = 202 AND (slug IS NULL OR slug <> '2-0-2-ranking');
UPDATE public.lessons SET slug = '2-0-3-community' WHERE order_index = 203 AND (slug IS NULL OR slug <> '2-0-3-community');

UPDATE public.lessons SET slug = '3-0-0-pointer-explorer' WHERE order_index = 300 AND (slug IS NULL OR slug <> '3-0-0-pointer-explorer');
UPDATE public.lessons SET slug = '3-0-1-double-click' WHERE order_index = 301 AND (slug IS NULL OR slug <> '3-0-1-double-click');
UPDATE public.lessons SET slug = '3-0-2-scroll' WHERE order_index = 302 AND (slug IS NULL OR slug <> '3-0-2-scroll');
UPDATE public.lessons SET slug = '3-0-3-drag-drop' WHERE order_index = 303 AND (slug IS NULL OR slug <> '3-0-3-drag-drop');

UPDATE public.lessons SET slug = '4-0-0-letters' WHERE order_index = 400 AND (slug IS NULL OR slug <> '4-0-0-letters');
UPDATE public.lessons SET slug = '4-0-1-backspace' WHERE order_index = 401 AND (slug IS NULL OR slug <> '4-0-1-backspace');
UPDATE public.lessons SET slug = '4-0-2-spacebar' WHERE order_index = 402 AND (slug IS NULL OR slug <> '4-0-2-spacebar');
UPDATE public.lessons SET slug = '4-0-3-enter' WHERE order_index = 403 AND (slug IS NULL OR slug <> '4-0-3-enter');
UPDATE public.lessons SET slug = '4-0-4-shift' WHERE order_index = 404 AND (slug IS NULL OR slug <> '4-0-4-shift');
UPDATE public.lessons SET slug = '4-0-5-writing-names' WHERE order_index = 405 AND (slug IS NULL OR slug <> '4-0-5-writing-names');
UPDATE public.lessons SET slug = '4-0-6-special-chars' WHERE order_index = 406 AND (slug IS NULL OR slug <> '4-0-6-special-chars');
UPDATE public.lessons SET slug = '4-0-7-commands' WHERE order_index = 407 AND (slug IS NULL OR slug <> '4-0-7-commands');

-- ---------------------------
-- Cleanup: ensure lessons outside desired ranges are not assigned to these units
-- (set unit_id NULL if they point to the same unit title but are outside the intended order ranges)
UPDATE public.lessons SET unit_id = NULL, level = NULL
WHERE unit_id = (SELECT id FROM public.units WHERE title = 'Unidad 1: Interacción Básica') AND order_index NOT BETWEEN 100 AND 102;
UPDATE public.lessons SET unit_id = NULL, level = NULL
WHERE unit_id = (SELECT id FROM public.units WHERE title = 'Unidad 2: Introducción a CONNECT') AND order_index NOT BETWEEN 200 AND 203;
UPDATE public.lessons SET unit_id = NULL, level = NULL
WHERE unit_id = (SELECT id FROM public.units WHERE title = 'Unidad 3: Movimientos del Mouse') AND order_index NOT BETWEEN 300 AND 303;
UPDATE public.lessons SET unit_id = NULL, level = NULL
WHERE unit_id = (SELECT id FROM public.units WHERE title = 'Unidad 4: Explorador de Teclas') AND order_index NOT BETWEEN 400 AND 407;

COMMIT;

-- Suggested verification queries (run after executing this script):
-- SELECT id, title, order_index, slug, xp, unit_id FROM public.lessons WHERE order_index BETWEEN 100 AND 102 ORDER BY order_index;
-- SELECT id, title, order_index, slug FROM public.lessons WHERE order_index BETWEEN 200 AND 203 ORDER BY order_index;
-- SELECT id, title, order_index, slug FROM public.lessons WHERE order_index BETWEEN 300 AND 303 ORDER BY order_index;
-- SELECT id, title, order_index, slug FROM public.lessons WHERE order_index BETWEEN 400 AND 407 ORDER BY order_index;
