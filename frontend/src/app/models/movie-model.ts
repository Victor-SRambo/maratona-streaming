import type { Production } from './production-model';

export interface Movie extends Production {
  tipo_producao: 'Filme' | 'Especial';
  num_visualizacoes: number;
}
