import type { Production } from '../models/production-model';

/**
 * A API não tem um endpoint que devolve uma produção pelo id, então a página de
 * detalhe usa a produção que veio do pôster clicado (estado da navegação).
 */
export function productionFromState(id: number): Production | null {
  const state = history.state as { production?: Production } | null;
  const production = state?.production;
  return production && production.id_producao === id ? production : null;
}
