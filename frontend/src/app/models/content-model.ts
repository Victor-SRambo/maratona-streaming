export interface Content {
  id_conteudo: number;
  id_producao: number | null;
  id_temporada: number | null;
  numero_episodio: number | null;
  nome_conteudo: string;
  duracao_minutos: number;
  path_video: string;
}
