import { Component, computed, inject } from '@angular/core';
import { rxResource } from '@angular/core/rxjs-interop';
import { RouterLink } from '@angular/router';
import { Poster } from '../../components/poster/poster';
import { QuerySection } from '../../components/query-section/query-section';
import { CatalogService } from '../../services/catalog-service';
import { detailLink, formatCount, groupBy, releaseYear } from '../../shared/format';
import { rowsOf, statusOf } from '../../shared/status';

/** Página inicial: as cinco consultas sem parâmetro. */
@Component({
  selector: 'app-home',
  imports: [Poster, QuerySection, RouterLink],
  templateUrl: './home.html',
})
export class Home {
  private catalog = inject(CatalogService);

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
}
