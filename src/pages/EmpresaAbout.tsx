import React from 'react';
import { Card } from '@/components/ui/Card';

const TEAM = [
  { name: 'Ana', role: 'Directora pedagógica' },
  { name: 'Luis', role: 'Desarrollo' },
];

export default function EmpresaAbout() {
  return (
    <main className="max-w-6xl mx-auto px-6 py-10 space-y-6">
      <section>
        <h1 className="text-2xl md:text-3xl font-black mb-2">Quiénes somos</h1>
        <p className="text-sm text-slate-700">Connect! Mayor facilita el aprendizaje de tecnología a personas mayores y principiantes mediante rutas guiadas, ejercicios prácticos y apoyo humano.</p>
      </section>

      <section className="grid md:grid-cols-2 gap-6">
        <Card className="p-6">
          <h2 className="text-lg font-semibold mb-2">Nuestra misión</h2>
          <p className="text-sm text-slate-700">Crear rutas didácticas accesibles que fomenten la autonomía y confianza en el uso de tecnología.</p>
        </Card>
        <Card className="p-6">
          <h2 className="text-lg font-semibold mb-2">Nuestro equipo</h2>
          <ul className="text-sm text-slate-700 space-y-2">
            {TEAM.map((m, i) => <li key={i}><strong>{m.name}</strong> — {m.role}</li>)}
          </ul>
        </Card>
      </section>
    </main>
  );
}
