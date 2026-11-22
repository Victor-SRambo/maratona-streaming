import type { Production } from './production-model';

export interface ProductionViews extends Production {
  num_visualizacoes: number;
}
