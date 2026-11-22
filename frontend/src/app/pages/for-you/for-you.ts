import { Component, computed, inject, signal } from '@angular/core';
import { rxResource } from '@angular/core/rxjs-interop';
import { RouterLink } from '@angular/router';
import { Poster } from '../../components/poster/poster';
import { QuerySection } from '../../components/query-section/query-section';
import { CatalogService } from '../../services/catalog-service';
import { detailLink, formatCount, formatMinutes, groupBy, releaseYear } from '../../shared/format';
import { rowsOf, statusOf } from '../../shared/status';

/**
 * Consultas com parâmetro: o id do usuário e o id do perfil vêm do formulário
 * e são enviados à API, que os passa ao banco como bind parameters.
 */
@Component({
  selector: 'app-for-you',
  imports: [Poster, QuerySection, RouterLink],
  templateUrl: './for-you.html',
})
export class ForYou {
  private catalog = inject(CatalogService);

  protected readonly userId = signal(1);
  protected readonly profileId = signal(1);

  protected readonly profileStats = rxResource({
    params: () => this.userId(),
    stream: ({ params }) => this.catalog.getProfileStats(params),
  });
  protected readonly unseen = rxResource({
    params: () => this.userId(),
    stream: ({ params }) => this.catalog.getMostWatchedUnseen(params),
  });
  protected readonly favoriteGenre = rxResource({
    params: () => this.profileId(),
    stream: ({ params }) => this.catalog.getFavoriteGenreProductions(params),
  });
  protected readonly directorCredits = rxResource({
    params: () => this.profileId(),
    stream: ({ params }) => this.catalog.getProductionsByDirectorsWatched(params),
  });

  protected readonly directors = computed(() =>
    groupBy(rowsOf(this.directorCredits), (row) => row.id_diretor).map((group) => ({
      id: group.key,
      name: group.rows[0].nome,
      productions: group.rows,
    })),
  );

  /** Maior tempo assistido entre os perfis, para a barra proporcional. */
  protected readonly maxMinutes = computed(() =>
    Math.max(1, ...rowsOf(this.profileStats).map((p) => p.tempo_total_assistido)),
  );

  protected apply(userValue: string, profileValue: string): void {
    const user = Number(userValue);
    const profile = Number(profileValue);
    if (Number.isInteger(user) && user > 0) this.userId.set(user);
    if (Number.isInteger(profile) && profile > 0) this.profileId.set(profile);
  }

  protected readonly statusOf = statusOf;
  protected readonly rowsOf = rowsOf;
  protected readonly formatCount = formatCount;
  protected readonly formatMinutes = formatMinutes;
  protected readonly releaseYear = releaseYear;
  protected readonly detailLink = detailLink;
}
