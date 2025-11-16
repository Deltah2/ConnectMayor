-- Unseed: Respaldar y borrar Unidad 1.1 - El Explorador (El Puntero)
-- Este script crea tablas de respaldo y borra la unidad y sus lecciones (order_index 101-105).
-- Úsalo con precaución. Ideal ejecutar en entorno de pruebas primero.

begin;

-- Crear respaldos con nombre timestampado usando DO + EXECUTE
do $$
declare
  ts text := to_char(now(),'YYYYMMDD_HH24MISS');
  units_table text := format('backup_units_%s', ts);
  lessons_table text := format('backup_lessons_%s', ts);
begin
  execute format('create table if not exists %I as select * from public.units where false', units_table);
  execute format('create table if not exists %I as select * from public.lessons where false', lessons_table);
  execute format('insert into %I select * from public.units where title = %L', units_table, 'El Explorador (El Puntero)');
  execute format('insert into %I select * from public.lessons where order_index between 101 and 105', lessons_table);
end $$;

-- Borrar progreso relacionado (si existe) y luego las lecciones
delete from public.lesson_progress where lesson_id in (select id from public.lessons where order_index between 101 and 105);
delete from public.lessons where order_index between 101 and 105;

-- Borrar la unidad
delete from public.units where title = 'El Explorador (El Puntero)';

commit;

-- Nota: si prefieres crear respaldos con SELECT INTO manualmente, ejecuta:
-- SELECT * INTO backup_units_YYYYMMDD_HHMMSS FROM public.units WHERE title = 'El Explorador (El Puntero)';
-- SELECT * INTO backup_lessons_YYYYMMDD_HHMMSS FROM public.lessons WHERE order_index BETWEEN 101 AND 105;
