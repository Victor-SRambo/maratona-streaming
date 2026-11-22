import { Component, ElementRef, inject, input, viewChild } from '@angular/core';
import { PresentationMode } from '../../services/presentation-mode';

export type QueryStatus = 'loading' | 'error' | 'empty' | 'ready';

/**
 * Uma fileira do catálogo, alimentada por uma consulta.
 * Com `rail`, o conteúdo vira uma faixa horizontal com setas de rolagem.
 * No modo apresentação, mostra a consulta da Parte 2 e o endpoint chamado.
 */
@Component({
  selector: 'app-query-section',
  templateUrl: './query-section.html',
})
export class QuerySection {
  protected readonly presentation = inject(PresentationMode);

  readonly heading = input.required<string>();
  readonly description = input<string>();
  readonly query = input<number>();
  readonly endpoint = input.required<string>();
  readonly status = input.required<QueryStatus>();
  readonly emptyText = input('A consulta não retornou nenhuma linha.');
  readonly rail = input(true);

  private readonly track = viewChild<ElementRef<HTMLElement>>('track');

  protected scroll(direction: 1 | -1): void {
    const element = this.track()?.nativeElement;
    if (!element) return;
    element.scrollBy({ left: direction * element.clientWidth * 0.85, behavior: 'smooth' });
  }
}
