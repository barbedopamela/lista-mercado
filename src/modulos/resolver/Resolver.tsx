import { useState } from 'react'
import type { TipoPendencia } from '../../lib/types'
import Lista from './Lista'

/** Aba "A resolver": pendências da casa e tarefas domésticas, lado a lado. */
export default function Resolver() {
  const [sub, setSub] = useState<TipoPendencia>('pendencia')

  const seletor = (
    <div className="flex gap-2 rounded-full bg-brand-50 p-1">
      {(
        [
          ['pendencia', 'Pendências'],
          ['tarefa', 'Tarefas'],
        ] as [TipoPendencia, string][]
      ).map(([chave, nome]) => (
        <button
          key={chave}
          onClick={() => setSub(chave)}
          className={`flex-1 rounded-full py-2 text-sm font-semibold transition ${
            sub === chave ? 'bg-white text-brand-600 shadow-soft' : 'text-brand-500'
          }`}
        >
          {nome}
        </button>
      ))}
    </div>
  )

  return <Lista key={sub} tipo={sub} seletor={seletor} />
}
