import { Component, computed, inject } from '@angular/core';
import { rxResource } from '@angular/core/rxjs-interop';
import { RouterLink } from '@angular/router';
import { Poster } from '../../components/poster/poster';
import { QuerySection } from '../../components/query-section/query-section';
import { CatalogService } from '../../services/catalog-service';
import { PresentationMode } from '../../services/presentation-mode';
import {
  artHue,
  detailLink,
  formatCount,
  groupBy,
  releaseYear,
  typeLabel,
} from '../../shared/format';
import { rowsOf, statusOf } from '../../shared/status';

/** Página inicial: destaque no topo e as cinco consultas sem parâmetro em fileiras. */
@Component({
  selector: 'app-home',
  imports: [Poster, QuerySection, RouterLink],
  templateUrl: './home.html',
})
export class Home {
  private catalog = inject(CatalogService);
  protected readonly presentation = inject(PresentationMode);

  protected readonly topMovies = rxResource({ stream: () => this.catalog.getTop10Movies() });
  protected readonly bingeSeries = rxResource({
    stream: () => this.catalog.getBingeWorthySeries(),
  });
  protected readonly shortSeries = rxResource({
    stream: () => this.catalog.getSeriesWithShortEpisodes(),
  });
  protected readonly actorCredits = rxResource({
    stream: () => this.catalog.getProductionsByActorsAboveAverageLikes(),
  });
  protected readonly producers = rxResource({
    stream: () => this.catalog.getProducersWithoutProductionsBelowAverage(),
  });

  /** O filme mais assistido vira o destaque do topo. */
  protected readonly featured = computed(() => rowsOf(this.topMovies)[0] ?? null);

  protected readonly actors = computed(() =>
    groupBy(rowsOf(this.actorCredits), (row) => row.id_ator).map((group) => ({
      id: group.key,
      name: group.rows[0].nome,
      productions: group.rows,
    })),
  );

  protected readonly statusOf = statusOf;
  protected readonly rowsOf = rowsOf;
  protected readonly formatCount = formatCount;
  protected readonly releaseYear = releaseYear;
  protected readonly detailLink = detailLink;
  protected readonly typeLabel = typeLabel;
  protected readonly artHue = artHue;
}
