import { Component, computed, inject, input, numberAttribute } from '@angular/core';
import { rxResource } from '@angular/core/rxjs-interop';
import { RouterLink } from '@angular/router';
import { QuerySection } from '../../components/query-section/query-section';
import { CatalogService } from '../../services/catalog-service';
import { formatMinutes, releaseYear, typeLabel } from '../../shared/format';
import { rowsOf, statusOf } from '../../shared/status';
import { productionFromState } from '../../shared/title-from-state';

@Component({
  selector: 'app-movie-detail',
  imports: [QuerySection, RouterLink],
  templateUrl: './movie-detail.html',
})
export class MovieDetail {
  private catalog = inject(CatalogService);

  /** Vem da rota /filmes/:id. */
  readonly id = input.required({ transform: numberAttribute });

  protected readonly production = computed(() => productionFromState(this.id()));
  protected readonly hue = computed(() => (this.id() * 67) % 360);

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
