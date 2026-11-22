import { Component, input } from '@angular/core';

export type QueryStatus = 'loading' | 'error' | 'empty' | 'ready';

/**
 * Seção de uma consulta: título, número da consulta da Parte 2 e o endpoint chamado.
 * O conteúdo só aparece quando a resposta chegou e não veio vazia.
 */
@Component({
  selector: 'app-query-section',
  templateUrl: './query-section.html',
})
export class QuerySection {
  readonly heading = input.required<string>();
  readonly description = input<string>();
  readonly query = input<number>();
  readonly endpoint = input.required<string>();
  readonly status = input.required<QueryStatus>();
  readonly emptyText = input('A consulta não retornou nenhuma linha.');
  readonly large = input(false);
}
