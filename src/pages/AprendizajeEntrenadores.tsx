import React from 'react';
import { Card } from '@/components/ui/Card';

const TRAINERS = [
  { id: 't1', name: 'María González', title: 'Entrenadora sénior', bio: 'Especialista en alfabetización digital y videollamadas.', img: '/placeholders/trainer1.jpg' },
  { id: 't2', name: 'José Pérez', title: 'Entrenador', bio: 'Enfoque práctico en correo y redes sociales.', img: '/placeholders/trainer2.jpg' },
];

export default function AprendizajeEntrenadores() {
  return (
    <main className="max-w-6xl mx-auto px-6 py-10 space-y-6">
      <header>
        <h1 className="text-2xl md:text-3xl font-black mb-2">Entrenadores</h1>
        <p className="text-sm text-slate-700">Conoce a nuestros entrenadores y reserva sesiones personalizadas para avanzar con acompañamiento.</p>
      </header>

      <section className="grid md:grid-cols-2 gap-6">
        {TRAINERS.map(t => (
          <Card key={t.id} className="p-0 overflow-hidden">
            <div className="h-36 bg-slate-100">
              <img src={t.img} alt={t.name} className="w-full h-full object-cover" />
            </div>
            <div className="p-4">
              <div className="font-semibold text-lg">{t.name}</div>
              <div className="text-sm text-slate-500">{t.title}</div>
              <p className="text-sm text-slate-700 mt-2">{t.bio}</p>
              <div className="mt-3">
                <button className="px-3 py-2 rounded-full bg-blue-600 text-white text-sm">Contactar</button>
              </div>
            </div>
          </Card>
        ))}
      </section>

      <Card className="p-6">
        <h2 className="text-lg font-semibold mb-3">Modalidades</h2>
        <ul className="list-disc pl-5 text-sm text-slate-700 space-y-2">
          <li>Sesiones 1:1 (videollamada).</li>
          <li>Talleres grupales de 60-90 minutos.</li>
          <li>Planes de seguimiento por 4 semanas.</li>
        </ul>
      </Card>
    </main>
  );
}
