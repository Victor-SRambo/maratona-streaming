import { Component, computed, effect, inject, signal, untracked } from '@angular/core';
import { rxResource } from '@angular/core/rxjs-interop';
import { Poster } from '../../components/poster/poster';
import { QuerySection } from '../../components/query-section/query-section';
import { CatalogService } from '../../services/catalog-service';
import { PresentationMode } from '../../services/presentation-mode';
import { artHue, formatCount, formatMinutes, groupBy } from '../../shared/format';
import { rowsOf, statusOf } from '../../shared/status';

/**
 * Consultas com parâmetro: o id do usuário e o id do perfil vêm do formulário
 * e são enviados à API, que os passa ao banco como bind parameters.
 */
@Component({
  selector: 'app-for-you',
  imports: [Poster, QuerySection],
  templateUrl: './for-you.html',
})
export class ForYou {
  private catalog = inject(CatalogService);
  protected readonly presentation = inject(PresentationMode);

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

  /** Nome do perfil ativo, para os títulos das fileiras. */
  protected readonly activeName = computed(
    () =>
      rowsOf(this.profileStats).find((p) => p.id_perfil === this.profileId())?.nome_perfil ??
      `o perfil ${this.profileId()}`,
  );

  /** Ao trocar de conta, o perfil ativo passa a ser o primeiro perfil dela. */
  protected apply(userValue: string): void {
    const user = Number(userValue);
    if (!Number.isInteger(user) || user <= 0 || user === this.userId()) return;
    this.userId.set(user);
    this.pickFirstProfile = true;
  }

  private pickFirstProfile = false;

  constructor() {
    effect(() => {
      const first = rowsOf(this.profileStats)[0];
      if (this.pickFirstProfile && first) {
        this.pickFirstProfile = false;
        untracked(() => this.profileId.set(first.id_perfil));
      }
    });
  }

  protected readonly statusOf = statusOf;
  protected readonly rowsOf = rowsOf;
  protected readonly formatCount = formatCount;
  protected readonly formatMinutes = formatMinutes;
  protected readonly artHue = artHue;
}
