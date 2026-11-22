import type { Production } from '../models/production-model';

export function releaseYear(production: Production): string {
  return production.data_lancamento.slice(0, 4);
}

export const typeLabel: Record<Production['tipo_producao'], string> = {
  Filme: 'Filme',
  Especial: 'Especial',
  Serie: 'Série',
  MiniSerie: 'Minissérie',
};

export function isSeries(production: Production): boolean {
  return production.tipo_producao === 'Serie' || production.tipo_producao === 'MiniSerie';
}

/**
 * Link da página de detalhe: séries mostram temporadas, filmes mostram o conteúdo.
 * A rota é /serie (singular) porque /series/** é encaminhado para a API pelo proxy.
 */
export function detailLink(production: Production): (string | number)[] {
  return [isSeries(production) ? '/serie' : '/filmes', production.id_producao];
}

/** Matiz da arte gerada de uma produção (ou perfil): estável para o mesmo id. */
export function artHue(id: number): number {
  return (id * 67) % 360;
}

export function formatMinutes(total: number): string {
  if (total < 60) return `${total} min`;
  const hours = Math.floor(total / 60);
  const minutes = total % 60;
  return minutes ? `${hours} h ${minutes} min` : `${hours} h`;
}

export function formatCount(value: number | null | undefined): string {
  return (value ?? 0).toLocaleString('pt-BR');
}

/** Agrupa linhas que repetem a mesma pessoa (ator ou diretor) com produções diferentes. */
export function groupBy<T, K>(rows: T[], key: (row: T) => K): { key: K; rows: T[] }[] {
  const groups = new Map<K, T[]>();
  for (const row of rows) {
    const k = key(row);
    const list = groups.get(k);
    if (list) list.push(row);
    else groups.set(k, [row]);
  }
  return [...groups].map(([key, rows]) => ({ key, rows }));
}
