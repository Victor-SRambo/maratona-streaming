import type { Production } from './production-model';

/** Produção retornada junto com os dados do ator (consulta 5). */
export interface ActorProduction extends Production {
  id_ator: number;
  nome: string;
  data_nascimento: string;
}

/** Produção retornada junto com os dados do diretor (consulta 8). */
export interface DirectorProduction extends Production {
  id_diretor: number;
  nome: string;
  data_nascimento: string;
}
