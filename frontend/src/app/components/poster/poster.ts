import { Component, computed, input } from '@angular/core';
import { RouterLink } from '@angular/router';
import type { Production } from '../../models/production-model';
import { detailLink, releaseYear, typeLabel } from '../../shared/format';

/**
 * Pôster tipográfico: o banco não guarda imagens, então cada produção ganha
 * uma cor própria (derivada do id) e o título vira a arte.
 */
@Component({
  selector: 'app-poster',
  imports: [RouterLink],
  templateUrl: './poster.html',
})
export class Poster {
  readonly production = input.required<Production>();
  readonly rank = input<number>();
  /** Linha extra abaixo do pôster, por exemplo "12 visualizações". */
  readonly caption = input<string>();

  protected readonly link = computed(() => detailLink(this.production()));
  protected readonly year = computed(() => releaseYear(this.production()));
  protected readonly type = computed(() => typeLabel[this.production().tipo_producao]);
  protected readonly hue = computed(() => (this.production().id_producao * 67) % 360);
  protected readonly longTitle = computed(() => this.production().nome_producao.length > 22);
}
