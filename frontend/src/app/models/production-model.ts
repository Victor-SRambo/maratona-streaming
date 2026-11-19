export interface Production {
  id_producao: number;
  nome_producao: string;
  tipo_producao: 'Serie' | 'Filme' | 'Especial' | 'MiniSerie';
  /** Data no formato YYYY-MM-DD, conforme retornada pela API. */
  data_lancamento: string;
  curtidas: number;
}
