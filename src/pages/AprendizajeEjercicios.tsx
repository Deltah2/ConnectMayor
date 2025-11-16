import React from 'react';
import { Card } from '@/components/ui/Card';

const EXAMPLES = [
  { id: 'ex1', title: 'Enviar un correo', level: 'Principiante', time: '10 min', img: '/placeholders/email.png' },
  { id: 'ex2', title: 'Hacer una videollamada', level: 'Intermedio', time: '20 min', img: '/placeholders/video.png' },
  { id: 'ex3', title: 'Compartir fotos', level: 'Avanzado', time: '25 min', img: '/placeholders/photos.png' },
];

export default function AprendizajeEjercicios() {
  return (
    <main className="max-w-6xl mx-auto px-6 py-10 space-y-6">
      <header>
        <h1 className="text-2xl md:text-3xl font-black mb-2">Ejercicios guiados</h1>
        <p className="text-sm text-slate-700">Ejercicios paso a paso con instrucciones, tiempo estimado y recursos visuales para aprender haciendo.</p>
      </header>

      <section className="grid md:grid-cols-3 gap-6">
        {EXAMPLES.map(e => (
          <Card key={e.id} className="p-0 overflow-hidden">
            <div className="h-32 bg-slate-100">
              <img src={e.img} alt={e.title} className="w-full h-full object-cover" />
            </div>
            <div className="p-4">
              <div className="flex items-center justify-between">
                <h3 className="font-semibold">{e.title}</h3>
                <span className="text-xs text-slate-500">{e.time}</span>
              </div>
              <div className="text-xs text-slate-600 mt-2">Nivel: <strong className="text-slate-700">{e.level}</strong></div>
            </div>
          </Card>
        ))}
      </section>

      <Card className="p-6">
        <h2 className="text-lg font-semibold mb-3">Recursos</h2>
        <ul className="list-disc pl-5 text-sm text-slate-700 space-y-2">
          <li>Guías descargables en PDF.</li>
          <li>Videos cortos de demostración.</li>
          <li>Atajos y consejos prácticos.</li>
        </ul>
      </Card>
    </main>
  );
}
