import { useMemo, useState } from 'react';
import { useQuery } from '@tanstack/react-query';
import { supabase } from '@/lib/supabaseClient';
import { Link } from 'react-router-dom';
import { Card, CardMeta } from '@/components/ui/Card';
import Button from '@/components/ui/Button';
import { getUserProgress } from '@/lib/progress';
import Skeleton from '@/components/ui/Skeleton';
import { ProgressBar } from '@/components/ui/ProgressBar';
import UNIDAD_1_1, { UnidadLesson } from '../data/unidad1_1';

interface Lesson { id: string; title: string; description: string | null; xp: number; level?: 'basico'|'medio'|'experto'|null; }

// New helper data shape for levels summary
interface LevelSummary {
  id: 'basico' | 'medio' | 'experto';
  title: string;
  description: string;
  topics: number;
  lessons: number;
  xpTotal: number;
  gradient: string; // tailwind gradient classes
  icon: string; // emoji placeholder
  completed: number;
  percent: number;
}

export default function Lessons() {
  const { data, isLoading, error } = useQuery({
    queryKey: ['lessons'],
    queryFn: async () => {
      const { data, error } = await supabase.from('lessons').select('id,title,description,xp,level').order('order_index');
      if (error) throw error;
      return data as Lesson[];
    },
  });
  const progressQuery = useQuery({
    queryKey: ['progress'],
    queryFn: () => getUserProgress(),
  });

  // Estado: niveles abiertos (acordeón multi-open)
  const [openLevels, setOpenLevels] = useState<Record<'basico'|'medio'|'experto', boolean>>({ basico: true, medio: false, experto: false });
  const toggleLevel = (lvl: 'basico'|'medio'|'experto') => setOpenLevels(o => ({ ...o, [lvl]: !o[lvl] }));

  // Progress helpers
  const completedSet = useMemo(() => new Set(progressQuery.data?.map(p => p.lesson_id) || []), [progressQuery.data]);

  // Agrupar lecciones por nivel (preserva orden original)
  const grouped = useMemo(() => {
    const base: Record<'basico'|'medio'|'experto', Lesson[]> = { basico: [], medio: [], experto: [] };
    data?.forEach(l => { if (l.level) base[l.level].push(l); });
    return base;
  }, [data]);

  // Calcular summary por nivel
  const levelSummaries: LevelSummary[] = useMemo(() => {
    const mk = (id: LevelSummary['id'], title: string, description: string, gradient: string, icon: string): LevelSummary => {
      const lessonsArr = grouped[id];
      const xpTotal = lessonsArr.reduce((a,b)=>a+b.xp,0);
      const completed = lessonsArr.filter(l => completedSet.has(l.id)).length;
      const percent = lessonsArr.length ? Math.round((completed / lessonsArr.length) * 100) : 0;
      return { id, title, description, topics: 0, lessons: lessonsArr.length, xpTotal, gradient, icon, completed, percent };
    };
    return [
      mk('basico','Nivel Básico','Fundamentos esenciales para usar una computadora','from-emerald-400 to-green-500','🌱'),
      mk('medio','Nivel Medio','Habilidades intermedias para ser más productivo','from-indigo-500 to-blue-500','🚀'),
      mk('experto','Nivel Avanzado','Dominio completo y técnicas avanzadas','from-pink-500 to-violet-500','🎯'),
    ];
  }, [grouped, completedSet]);

  // If there are not enough lessons in a level, generate demo lessons so units render for the demo
  function generateDemoLessons(level: 'basico'|'medio'|'experto', count = 9): Lesson[] {
    const baseTitle = level === 'basico' ? 'Básico' : level === 'medio' ? 'Intermedio' : 'Avanzado';
    return Array.from({ length: count }).map((_, i) => ({
      id: `demo-${level}-${i+1}`,
      title: `${baseTitle} — Lección ${i+1}: ${['Introducción','Navegación','Configuración','Comunicación','Seguridad','Archivos','Multimedia','Conectividad','Atajos','Revisión'][i % 10]}`,
      description: `Descripción breve de la lección ${i+1} para el nivel ${baseTitle}.`,
      xp: 10 + (i % 3) * 5,
      level
    }));
  }

  // NOTE: Unidad 1.1 lessons are provided from data module `UNIDAD_1_1` and will be used as the first unit

  const summary = useMemo(() => ({
    niveles: 3,
    temas: 12,
    lecciones: data?.length || 0,
    xp: data?.reduce((a,b)=>a+b.xp,0) || 0,
  }), [data]);

  const levelBadge = (lvl?: Lesson['level']) => {
    if (!lvl) return null;
    const map: Record<string,string> = { basico:'bg-emerald-100 text-emerald-800', medio:'bg-amber-100 text-amber-800', experto:'bg-rose-100 text-rose-800' };
    const label = lvl === 'basico' ? 'Básico' : lvl === 'medio' ? 'Medio' : 'Experto';
    return <span className={`text-[10px] px-2 py-1 rounded ${map[lvl]}`}>{label}</span>;
  };

  return (
    <div className="p-6 max-w-6xl mx-auto">
      {/* Header */}
      <header className="mb-10 text-center">
        <h1 className="text-3xl md:text-4xl font-black mb-3">🎓 Lecciones CONNECT Mayor</h1>
        <p className="text-slate-600 max-w-2xl mx-auto">Aprende tecnología paso a paso. Un programa estructurado desde conceptos básicos hasta habilidades avanzadas.</p>
      </header>

      {/* Stats Grid */}
      <div className="grid grid-cols-2 md:grid-cols-4 gap-4 mb-10">
        <Card className="relative overflow-hidden rounded-2xl py-6 text-center">
          <div className="text-3xl font-black">{summary.niveles}</div>
          <div className="text-xs uppercase tracking-wide text-slate-600">Niveles</div>
        </Card>
        <Card className="relative overflow-hidden rounded-2xl py-6 text-center">
          <div className="text-3xl font-black">{summary.temas}</div>
          <div className="text-xs uppercase tracking-wide text-slate-600">Temas</div>
        </Card>
        <Card className="relative overflow-hidden rounded-2xl py-6 text-center">
          <div className="text-3xl font-black text-violet-600">{summary.lecciones}</div>
          <div className="text-xs uppercase tracking-wide text-slate-600">Lecciones</div>
        </Card>
        <Card className="relative overflow-hidden rounded-2xl py-6 text-center">
          <div className="text-3xl font-black flex items-center justify-center gap-1"><span className="text-amber-500">⚡</span>{summary.xp}+</div>
          <div className="text-xs uppercase tracking-wide text-slate-600">XP Total</div>
        </Card>
      </div>

      <div className="space-y-6">
        {levelSummaries.map(lvl => {
          const isOpen = openLevels[lvl.id];
          return (
            <div key={lvl.id} className="rounded-2xl bg-white shadow-sm border overflow-hidden">
              {/* Header card clickable */}
              <button
                type="button"
                onClick={() => toggleLevel(lvl.id)}
                className="w-full relative text-left group"
                aria-expanded={isOpen}
              >
                <div className={`absolute inset-0 bg-gradient-to-r ${lvl.gradient} opacity-90`} />
                <div className="relative p-6 text-white flex flex-col gap-4">
                  <div className="flex items-start justify-between">
                    <div>
                      <h3 className="text-xl font-bold flex items-center gap-2">{lvl.icon} {lvl.title}</h3>
                      <p className="text-xs opacity-90 max-w-lg">{lvl.description}</p>
                    </div>
                    <div className="text-right text-xs font-medium">
                      <div className="text-lg font-semibold">{lvl.percent}%</div>
                      <div className="opacity-80">{lvl.completed}/{lvl.lessons} lecciones</div>
                    </div>
                  </div>
                  <ProgressBar value={lvl.percent} className="h-2 bg-white/30" />
                  <div className="flex items-center justify-between text-[11px]">
                    <span className="opacity-80">XP Total: {lvl.xpTotal}</span>
                    <span className="inline-flex items-center gap-1">{isOpen ? 'Ocultar' : 'Ver'} lecciones <span>{isOpen ? '▲' : '▼'}</span></span>
                  </div>
                </div>
              </button>
              {/* Panel de lecciones */}
              <div className={`transition-all duration-300 ${isOpen ? 'max-h-[4000px] opacity-100' : 'max-h-0 opacity-0 pointer-events-none'} bg-gradient-to-b from-slate-50 to-white`}> 
                <div className="p-6 space-y-6">
                  {/* Dividir en 3 unidades por nivel */}
                  {chunkIntoUnits((() => {
                    if (lvl.id === 'basico') {
                      // prefer DB lessons if present, otherwise use UNIDAD_1_1 fallback
                      const baseLessons: Lesson[] = grouped.basico.length ? grouped.basico : UNIDAD_1_1.map((u: UnidadLesson) => ({
                        id: u.id,
                        title: u.title,
                        description: (u.theory || u.exercise || '') as string,
                        xp: u.xp,
                        level: 'basico'
                      }));
                      // Move any lesson with 'teclado' in the title to the front
                      const tecladoIdx = baseLessons.findIndex(l => l.title && l.title.toLowerCase().includes('teclado'));
                      if (tecladoIdx > 0) {
                        const [tecladoLesson] = baseLessons.splice(tecladoIdx, 1);
                        baseLessons.unshift(tecladoLesson);
                      }
                      // Move clicker lesson (click/clic/clicker) to position 1 (right after teclado) if present
                      const clickIdx = baseLessons.findIndex(l => l.title && (l.title.toLowerCase().includes('click') || l.title.toLowerCase().includes('clic') || l.title.toLowerCase().includes('clicker')));
                      if (clickIdx > -1) {
                        const [clickLesson] = baseLessons.splice(clickIdx, 1);
                        baseLessons.splice(1, 0, clickLesson);
                      }
                      // append demo lessons so there is content for other units if fallback used
                      if (!grouped.basico.length) return [...baseLessons, ...generateDemoLessons('basico', 6)];
                      return baseLessons;
                    }
                    return (grouped[lvl.id].length ? grouped[lvl.id] : generateDemoLessons(lvl.id));
                  })(), 3).map((unit, ui) => (
                    <section key={ui} className="space-y-4">
                      <div className="flex items-center justify-between">
                        <div>
                          <h4 className="text-sm font-semibold text-slate-700">Unidad {ui + 1}</h4>
                          <div className="text-xs text-slate-500">Aprox. {unit.length} lecciones • ~{unit.length * 10} ejercicios</div>
                        </div>
                        <div className="text-xs text-slate-500">Nivel: {lvl.title}</div>
                      </div>
                      <div className="grid gap-4">
                        {unit.map(l => {
                            // if this lesson is a click trainer variant, show a friendly title
                            const isClicker = (l.title || '').toLowerCase().includes('click') || (l.title || '').toLowerCase().includes('clic') || (l.title || '').toLowerCase().includes('clicker');
                          const completed = completedSet.has(l.id);
                          const percent = completed ? 100 : 0;
                          return (
                            <article key={l.id} className="flex items-center gap-4 bg-white border rounded-2xl p-4 shadow-sm">
                              <div className="w-12 h-12 rounded-md bg-slate-100 grid place-items-center flex-shrink-0 text-xl text-slate-700">
                                {iconForLesson(l)}
                              </div>
                              <div className="flex-1">
                                <div className="flex items-start justify-between">
                                  <div>
                                    <h5 className="text-lg font-semibold text-blue-700">{isClicker ? 'Entrenador de click' : l.title}</h5>
                                    <div className="text-sm text-slate-600 mt-1">{l.description}</div>
                                  </div>
                                  <div className="text-right">
                                    <div className="text-xs text-slate-500">{l.xp} XP</div>
                                    <div className="text-xs mt-2">{percent}%</div>
                                  </div>
                                </div>
                                <div className="mt-3 flex items-center justify-between">
                                  <div className="text-[11px] text-slate-500">{completed ? 'Completada' : 'Pendiente'}</div>
                                  <Link to={`/lessons/${l.id}`}>
                                    <Button variant={completed ? 'ghost' : 'primary'} className="text-xs px-4 py-2">{completed ? 'Revisar' : 'Abrir'}</Button>
                                  </Link>
                                </div>
                              </div>
                            </article>
                          );
                        })}
                      </div>
                    </section>
                  ))}
                </div>
                
              </div>
            </div>
          );
        })}
      </div>
    </div>
  );
}

// Helper: dividir array en n unidades lo más equilibradas posible
function chunkIntoUnits<T>(arr: T[] = [], n = 3): T[][] {
  if (!arr || arr.length === 0) return Array.from({ length: n }, () => [] as T[]);
  const out: T[][] = Array.from({ length: n }, () => [] as T[]);
  const per = Math.ceil(arr.length / n);
  let idx = 0;
  for (let i = 0; i < n; i++) {
    const start = i * per;
    const slice = arr.slice(start, start + per);
    out[i] = slice;
    idx += slice.length;
    if (idx >= arr.length) break;
  }
  return out;
}

function iconForLesson(l: Lesson) {
  const key = (l.title || l.id || '').toLowerCase();
  if (key.includes('video') || key.includes('videollamada')) return <svg width="20" height="20" viewBox="0 0 24 24" fill="none"><path d="M5 3v18l15-9L5 3z" fill="currentColor"/></svg>;
  if (key.includes('correo') || key.includes('email')) return <svg width="20" height="20" viewBox="0 0 24 24" fill="none"><path d="M3 7.5v9A2.5 2.5 0 0 0 5.5 19h13a2.5 2.5 0 0 0 2.5-2.5v-9A2.5 2.5 0 0 0 18.5 5h-13A2.5 2.5 0 0 0 3 7.5z" stroke="currentColor" strokeWidth="1.2" strokeLinecap="round" strokeLinejoin="round"/></svg>;
  if (key.includes('foto') || key.includes('multimedia')) return <svg width="20" height="20" viewBox="0 0 24 24" fill="none"><rect x="3" y="5" width="18" height="14" rx="2" stroke="currentColor" strokeWidth="1.2"/><circle cx="8.5" cy="10.5" r="1.5" stroke="currentColor" strokeWidth="1.2"/></svg>;
  return <svg width="20" height="20" viewBox="0 0 24 24" fill="none"><path d="M4 19h16V5H4v14z" stroke="currentColor" strokeWidth="1.2"/><path d="M8 9h8" stroke="currentColor" strokeWidth="1.2" strokeLinecap="round"/></svg>;
}
