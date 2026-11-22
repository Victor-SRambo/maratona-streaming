import { Component, computed, input } from '@angular/core';
import { RouterLink } from '@angular/router';
import type { Production } from '../../models/production-model';
import { artHue, detailLink, releaseYear, typeLabel } from '../../shared/format';

/**
 * Capa de uma produção. O banco não guarda imagens, então a arte é gerada:
 * cada produção ganha uma cor própria (derivada do id) e o título vira a capa.
 *
 * - landscape: miniatura 16:9 das fileiras comuns.
 * - portrait: capa vertical, usada no top 10 ao lado do número.
 */
@Component({
  selector: 'app-poster',
  imports: [RouterLink],
  templateUrl: './poster.html',
  host: { class: 'card-host' },
})
export class Poster {
  readonly production = input.required<Production>();
  readonly variant = input<'landscape' | 'portrait'>('landscape');
  readonly rank = input<number>();
  /** Linha abaixo da capa; por padrão, tipo e ano. */
  readonly caption = input<string>();

  protected readonly link = computed(() => detailLink(this.production()));
  protected readonly hue = computed(() => artHue(this.production().id_producao));
  protected readonly initial = computed(() => this.production().nome_producao.trim().charAt(0));
  protected readonly meta = computed(
    () => `${typeLabel[this.production().tipo_producao]}, ${releaseYear(this.production())}`,
  );
}
