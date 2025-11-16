import React from 'react';
import { Card } from '@/components/ui/Card';

const POSTS = [
  { id: 'p1', title: 'Cómo empezar con el correo electrónico', excerpt: 'Guía paso a paso para gestionar tu correo.' , img: '/placeholders/article1.jpg'},
  { id: 'p2', title: 'Videollamadas: consejos prácticos', excerpt: 'Preparación y mejores prácticas antes de una llamada.', img: '/placeholders/article2.jpg' },
];

export default function EmpresaBlog() {
  return (
    <main className="max-w-6xl mx-auto px-6 py-10 space-y-6">
      <header>
        <h1 className="text-2xl md:text-3xl font-black mb-2">Blog</h1>
        <p className="text-sm text-slate-700">Artículos y recursos para mejorar tu experiencia de aprendizaje.</p>
      </header>

      <section className="grid md:grid-cols-2 gap-6">
        {POSTS.map(p => (
          <Card key={p.id} className="p-0 overflow-hidden">
            <div className="h-36 bg-slate-100"><img src={p.img} alt={p.title} className="w-full h-full object-cover" /></div>
            <div className="p-4">
              <h3 className="font-semibold">{p.title}</h3>
              <p className="text-sm text-slate-600 mt-2">{p.excerpt}</p>
            </div>
          </Card>
        ))}
      </section>
    </main>
  );
}
