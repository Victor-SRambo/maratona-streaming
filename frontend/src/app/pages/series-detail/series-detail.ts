import { Component, computed, inject, input, linkedSignal, numberAttribute } from '@angular/core';
import { rxResource } from '@angular/core/rxjs-interop';
import { RouterLink } from '@angular/router';
import { QuerySection } from '../../components/query-section/query-section';
import { CatalogService } from '../../services/catalog-service';
import { formatMinutes, releaseYear, typeLabel } from '../../shared/format';
import { rowsOf, statusOf } from '../../shared/status';
import { productionFromState } from '../../shared/title-from-state';

@Component({
  selector: 'app-series-detail',
  imports: [QuerySection, RouterLink],
  templateUrl: './series-detail.html',
})
export class SeriesDetail {
  private catalog = inject(CatalogService);

  /** Vem da rota /series/:id. */
  readonly id = input.required({ transform: numberAttribute });

  protected readonly production = computed(() => productionFromState(this.id()));
  protected readonly hue = computed(() => (this.id() * 67) % 360);

  protected readonly seasons = rxResource({
    params: () => this.id(),
    stream: ({ params }) => this.catalog.getSeasons(params),
  });

  /** Temporada aberta: a primeira, até o usuário escolher outra. */
  protected readonly season = linkedSignal<number | null>(
    () => rowsOf(this.seasons)[0]?.numero_temporada ?? null,
  );

  protected readonly episodes = rxResource({
    params: () => {
      const season = this.season();
      return season === null ? undefined : { id: this.id(), season };
    },
    stream: ({ params }) => this.catalog.getSeasonEpisodes(params.id, params.season),
  });

  protected readonly statusOf = statusOf;
  protected readonly rowsOf = rowsOf;
  protected readonly formatMinutes = formatMinutes;
  protected readonly releaseYear = releaseYear;
  protected readonly typeLabel = typeLabel;
}
