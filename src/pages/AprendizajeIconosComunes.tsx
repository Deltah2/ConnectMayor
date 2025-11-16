import React from 'react';
import { Card } from '@/components/ui/Card';

const ICONS = [
  { id: 'play', label: 'Reproducir', desc: 'Inicia una lección o contenido multimedia.' },
  { id: 'check', label: 'Completado', desc: 'Marca una tarea o lección como completada.' },
  { id: 'info', label: 'Información', desc: 'Proporciona detalles o ayuda adicional.' },
];

function IconThumb({ id }: { id: string }) {
  if (id === 'play') return <svg width="28" height="28" viewBox="0 0 24 24" fill="none"><path d="M5 3v18l15-9L5 3z" fill="currentColor" /></svg>;
  if (id === 'check') return <svg width="28" height="28" viewBox="0 0 24 24" fill="none"><path d="M20 6L9 17l-5-5" stroke="currentColor" strokeWidth="1.6" strokeLinecap="round" strokeLinejoin="round" /></svg>;
  return <svg width="28" height="28" viewBox="0 0 24 24" fill="none"><circle cx="12" cy="12" r="10" stroke="currentColor" strokeWidth="1.6" /><path d="M12 8v4" stroke="currentColor" strokeWidth="1.6" strokeLinecap="round" /><path d="M12 16h.01" stroke="currentColor" strokeWidth="1.6" strokeLinecap="round" /></svg>;
}

export default function AprendizajeIconosComunes() {
  return (
    <main className="max-w-6xl mx-auto px-6 py-10 space-y-6">
      <header>
        <h1 className="text-2xl md:text-3xl font-black mb-2">Iconos comunes</h1>
        <p className="text-sm text-slate-700">Listado visual de los iconos y su significado para que te familiarices con ellos.</p>
      </header>

      <div className="grid md:grid-cols-3 gap-4">
        {ICONS.map(i => (
          <Card key={i.id} className="p-4 flex items-start gap-3">
            <div className="w-12 h-12 rounded-md bg-slate-100 grid place-items-center"><IconThumb id={i.id} /></div>
            <div>
              <div className="font-semibold">{i.label}</div>
              <div className="text-sm text-slate-600 mt-1">{i.desc}</div>
            </div>
          </Card>
        ))}
      </div>
    </main>
  );
}
