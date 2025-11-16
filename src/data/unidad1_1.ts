export type UnidadLesson = {
  id: string
  level: string
  unit: string
  order: number
  title: string
  theory: string
  exercise: string
  rewardKey: string
  xp: number
}
export const UNIDAD_1_1: UnidadLesson[] = [
  {
    id: '1-1-0-keyboard',
    level: 'Básico',
    unit: '1',
    order: 0,
    title: 'Uso básico del teclado',
    theory: 'Aprender a escribir y borrar usando el teclado. Practicaremos con palabras sencillas y sin caracteres especiales.',
    exercise: 'Ejercicio: Escribe 8 palabras que el sistema mostrará. Tendrás 60 segundos para completarlas.',
    rewardKey: 'kb-00000000-0000-0000-0000-000000000000',
    xp: 50,
  },
  {
    id: '1-1-0-pointer',
    level: 'Básico',
    unit: '1',
    order: 1,
    title: 'Moviendo el Puntero (El Imán)',
    theory: 'Esta es la flecha (puntero). Se mueve cuando mueves el ratón. Intenta seguirla.',
    exercise: 'Sigue el círculo: el objetivo se moverá por el área. Mantén el puntero encima durante 10 segundos para completarlo.',
    rewardKey: '54879c60-0000-0000-0000-000000000001',
    xp: 10,
  },
  {
    id: '1-1-0-clicker',
    level: 'Básico',
    unit: '1',
    order: 2,
    title: 'El Clic Izquierdo (El Botón)',
    theory: "El botón izquierdo es para 'accionar' cosas. Es como tocar algo con el dedo.",
    exercise: 'Revienta las burbujas: aparecen 10 burbujas en pantalla. Haz clic en ellas para reventarlas.',
    rewardKey: 'a1b2c3d4-0000-0000-0000-000000000002',
    xp: 10,
  },
]

export default UNIDAD_1_1
