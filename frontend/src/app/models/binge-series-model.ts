import type { Production } from './production-model';

export interface BingeSeries extends Production {
  tipo_producao: 'Serie';
  num_temporadas: number;
  num_episodios: number;
}
