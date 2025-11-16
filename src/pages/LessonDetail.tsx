import { useParams } from 'react-router-dom';
import { useMutation } from '@tanstack/react-query';
import { completeLesson } from '@/lib/progress';
import { useEffect, useState } from 'react';
import { supabase } from '@/lib/supabaseClient';
import KeyboardExercise from '@/pages/lessons/KeyboardExercise';
import ClickTrainer from '@/pages/lessons/ClickTrainer';
import PointerMagnet from '@/pages/lessons/PointerMagnet';

export default function LessonDetail() {
  const { id } = useParams();
  const { mutate, isPending, isSuccess, error } = useMutation({
    mutationFn: async () => {
      if (!id) throw new Error('Sin id');
      return completeLesson(id);
    },
  });

  const [lessonTitle, setLessonTitle] = useState<string | null>(null);
  const [foundLessonId, setFoundLessonId] = useState<string | null>(null);

  useEffect(() => {
    if (!id) return;
    (async () => {
      const { data } = await supabase.from('lessons').select('title').eq('id', id).single();
      if (data?.title) {
        setLessonTitle(data.title as string);
        return;
      }
      // Fallback: buscar por titulo que contenga 'teclado' (en caso de rutas generadas con otro id)
      const { data: byTitle } = await supabase.from('lessons').select('id,title').ilike('title', '%teclado%').limit(1).single();
      if (byTitle?.id) {
        setLessonTitle(byTitle.title as string);
        setFoundLessonId(byTitle.id as string);
      }
    })();
  }, [id]);

  // If the lesson is the keyboard lesson, show the interactive exercise component
  const KEYBOARD_LESSON_ID = '1-1-0-keyboard';
  const CLICK_LESSON_ID = '1-1-0-click';
  const shouldShowKeyboard = (lessonTitle && lessonTitle.toLowerCase().includes('teclado')) || Boolean(foundLessonId) || id === KEYBOARD_LESSON_ID;
  const shouldShowClicker = (lessonTitle && (lessonTitle.toLowerCase().includes('clic') || lessonTitle.toLowerCase().includes('click'))) || id === CLICK_LESSON_ID;
  const POINTER_LESSON_ID = '1-1-0-pointer';
  const shouldShowPointer = (lessonTitle && lessonTitle.toLowerCase().includes('puntero')) || id === POINTER_LESSON_ID;
  if (shouldShowKeyboard) {
    return (
      <div className="p-6">
        <h1 className="text-2xl font-bold mb-2">{lessonTitle ?? 'Ejercicio de teclado'}</h1>
        { (id || foundLessonId) ? <KeyboardExercise lessonId={ (id ?? foundLessonId) as string } /> : <div>ID inválida</div> }
      </div>
    );
  }

  if (shouldShowClicker) {
    return (
      <div className="p-6">
        <h1 className="text-2xl font-bold mb-2">{lessonTitle ?? 'Click Trainer'}</h1>
        { id ? <ClickTrainer lessonId={id} /> : <div>ID inválida</div> }
      </div>
    );
  }

    if (shouldShowPointer) {
      return (
        <div className="p-6">
          <h1 className="text-2xl font-bold mb-2">{lessonTitle ?? 'Moviendo el Puntero'}</h1>
          { id ? <PointerMagnet lessonId={id} /> : <div>ID inválida</div> }
        </div>
      );
    }

  return (
    <div className="p-6">
      <h1 className="text-2xl font-bold mb-2">Detalle de la Lección</h1>
      <p className="mb-4">ID: {id}</p>
      {error && <div className="text-red-600 text-sm">{(error as any).message}</div>}
      {isSuccess ? (
        <div className="text-green-700">¡Completada! XP sumada.</div>
      ) : (
        <button onClick={()=>mutate()} disabled={isPending} className="bg-green-600 text-white px-4 py-2 rounded disabled:opacity-50">
          {isPending ? 'Guardando...' : 'Completar y ganar XP'}
        </button>
      )}
    </div>
  );
}
