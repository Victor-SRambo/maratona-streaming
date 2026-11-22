import { Component, computed, inject, input, linkedSignal, numberAttribute } from '@angular/core';
import { rxResource } from '@angular/core/rxjs-interop';
import { RouterLink } from '@angular/router';
import { CatalogService } from '../../services/catalog-service';
import { PresentationMode } from '../../services/presentation-mode';
import { artHue, formatMinutes, releaseYear, typeLabel } from '../../shared/format';
import { rowsOf, statusOf } from '../../shared/status';
import { productionFromState } from '../../shared/title-from-state';

@Component({
  selector: 'app-series-detail',
  imports: [RouterLink],
  templateUrl: './series-detail.html',
})
export class SeriesDetail {
  private catalog = inject(CatalogService);
  protected readonly presentation = inject(PresentationMode);

  /** Vem da rota /serie/:id. */
  readonly id = input.required({ transform: numberAttribute });

  protected readonly production = computed(() => productionFromState(this.id()));
  protected readonly hue = computed(() => artHue(this.id()));
  protected readonly title = computed(
    () => this.production()?.nome_producao ?? `Série ${this.id()}`,
  );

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
