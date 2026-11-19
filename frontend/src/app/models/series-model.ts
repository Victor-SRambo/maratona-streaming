import type { Production } from './production-model';

export interface Series extends Production {
  tipo_producao: 'Serie' | 'MiniSerie';
  num_visualizacoes: number;
}
