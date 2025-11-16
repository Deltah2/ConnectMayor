import React from 'react';
import { Card } from '@/components/ui/Card';

function StepIcon({ children }: { children: React.ReactNode }) {
  return (
    <div className="w-10 h-10 rounded-full bg-blue-50 text-blue-600 grid place-items-center font-semibold">{children}</div>
  );
}

export default function AprendizajePrimerosPasos() {
  return (
    <main className="max-w-6xl mx-auto px-6 py-10 space-y-6">
      <header>
        <h1 className="text-2xl md:text-3xl font-black mb-2">Primeros pasos</h1>
        <p className="text-sm text-slate-700">Sigue estos pasos para comenzar de forma segura y efectiva.</p>
      </header>

      <div className="grid md:grid-cols-3 gap-6">
        <Card className="p-4 flex items-start gap-3">
          <StepIcon>1</StepIcon>
          <div>
            <div className="font-semibold">Crear perfil</div>
            <div className="text-sm text-slate-600">Completa tu nombre, foto y una breve biografía.</div>
          </div>
        </Card>
        <Card className="p-4 flex items-start gap-3">
          <StepIcon>2</StepIcon>
          <div>
            <div className="font-semibold">Explorar lecciones</div>
            <div className="text-sm text-slate-600">Revisa las lecciones recomendadas por nivel.</div>
          </div>
        </Card>
        <Card className="p-4 flex items-start gap-3">
          <StepIcon>3</StepIcon>
          <div>
            <div className="font-semibold">Practicar</div>
            <div className="text-sm text-slate-600">Realiza ejercicios guiados y recibe retroalimentación.</div>
          </div>
        </Card>
      </div>

      <Card className="p-6">
        <h2 className="text-lg font-semibold mb-3">Recursos útiles</h2>
        <div className="grid md:grid-cols-2 gap-4">
          <a className="p-4 border rounded-lg hover:bg-slate-50" href="#">Guía rápida (PDF)</a>
          <a className="p-4 border rounded-lg hover:bg-slate-50" href="#">Video introductorio</a>
        </div>
      </Card>
    </main>
  );
}
