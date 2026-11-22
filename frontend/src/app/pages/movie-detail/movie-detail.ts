import { Component, computed, inject, input, numberAttribute } from '@angular/core';
import { rxResource } from '@angular/core/rxjs-interop';
import { RouterLink } from '@angular/router';
import { QuerySection } from '../../components/query-section/query-section';
import { CatalogService } from '../../services/catalog-service';
import { PresentationMode } from '../../services/presentation-mode';
import { artHue, formatMinutes, releaseYear, typeLabel } from '../../shared/format';
import { rowsOf, statusOf } from '../../shared/status';
import { productionFromState } from '../../shared/title-from-state';

@Component({
  selector: 'app-movie-detail',
  imports: [QuerySection, RouterLink],
  templateUrl: './movie-detail.html',
})
export class MovieDetail {
  private catalog = inject(CatalogService);
  protected readonly presentation = inject(PresentationMode);

  /** Vem da rota /filmes/:id. */
  readonly id = input.required({ transform: numberAttribute });

  protected readonly production = computed(() => productionFromState(this.id()));
  protected readonly hue = computed(() => artHue(this.id()));
  protected readonly title = computed(
    () => this.production()?.nome_producao ?? `Filme ${this.id()}`,
  );

  protected readonly content = rxResource({
    params: () => this.id(),
    stream: ({ params }) => this.catalog.getMovieContent(params),
  });

  protected readonly statusOf = statusOf;
  protected readonly rowsOf = rowsOf;
  protected readonly formatMinutes = formatMinutes;
  protected readonly releaseYear = releaseYear;
  protected readonly typeLabel = typeLabel;
}
