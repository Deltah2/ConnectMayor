import React from 'react';
import { Card } from '@/components/ui/Card';

const SAMPLE = [
  { name: 'Raúl', text: 'Gracias a Connect! Mayor recuperé la confianza para usar mi correo y videollamadas.' },
  { name: 'Carmen', text: 'Las lecciones son claras y se ajustan a mi ritmo.' },
];

export default function EmpresaTestimonials() {
  return (
    <main className="max-w-6xl mx-auto px-6 py-10 space-y-6">
      <header>
        <h1 className="text-2xl md:text-3xl font-black mb-2">Testimonios</h1>
        <p className="text-sm text-slate-700">Historias reales de usuarios que han mejorado sus habilidades con nuestras rutas y ejercicios.</p>
      </header>

      <section className="grid md:grid-cols-2 gap-4">
        {SAMPLE.map((s, idx) => (
          <Card key={idx} className="p-4 flex items-start gap-3">
            <div className="w-12 h-12 rounded-full bg-slate-100 grid place-items-center font-semibold">{s.name[0]}</div>
            <div>
              <div className="font-semibold">{s.name}</div>
              <div className="text-sm text-slate-600 mt-2">{s.text}</div>
            </div>
          </Card>
        ))}
      </section>
    </main>
  );
}
