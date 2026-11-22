import { Injectable, inject } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';
import type { BingeSeries } from '../models/binge-series-model';
import type { Content } from '../models/content-model';
import type { ActorProduction, DirectorProduction } from '../models/credit-model';
import type { Movie } from '../models/movie-model';
import type { Producer } from '../models/producer-model';
import type { Production } from '../models/production-model';
import type { ProductionViews } from '../models/production-views-model';
import type { ProfileStats } from '../models/profile-stats-model';
import type { Season } from '../models/season-model';

/** Uma chamada por endpoint da API (cada endpoint executa uma consulta SQL). */
@Injectable({ providedIn: 'root' })
export class CatalogService {
  private http = inject(HttpClient);

  // Consultas sem parâmetro
  getTop10Movies(): Observable<Movie[]> {
    return this.http.get<Movie[]>('/movies/top-10');
  }

  getBingeWorthySeries(): Observable<BingeSeries[]> {
    return this.http.get<BingeSeries[]>('/series/binge-worthy');
  }

  getSeriesWithShortEpisodes(): Observable<Production[]> {
    return this.http.get<Production[]>('/series/short-episodes');
  }

  getProductionsByActorsAboveAverageLikes(): Observable<ActorProduction[]> {
    return this.http.get<ActorProduction[]>('/productions/actors-above-average-likes');
  }

  getProducersWithoutProductionsBelowAverage(): Observable<Producer[]> {
    return this.http.get<Producer[]>('/producers/no-production-below-average-likes');
  }

  // Consultas com parâmetro
  getProfileStats(userId: number): Observable<ProfileStats[]> {
    return this.http.get<ProfileStats[]>(`/users/${userId}/profile-stats`);
  }

  getMostWatchedUnseen(userId: number): Observable<ProductionViews[]> {
    return this.http.get<ProductionViews[]>(`/users/${userId}/most-watched-unseen`);
  }

  getFavoriteGenreProductions(profileId: number): Observable<Production[]> {
    return this.http.get<Production[]>(`/productions/favorite-genre/${profileId}`);
  }

  getProductionsByDirectorsWatched(profileId: number): Observable<DirectorProduction[]> {
    return this.http.get<DirectorProduction[]>(
      `/productions/directors-watched-by-profile/${profileId}`,
    );
  }

  getMovieContent(productionId: number): Observable<Content[]> {
    return this.http.get<Content[]>(`/movies/${productionId}/content`);
  }

  getSeasons(productionId: number): Observable<Season[]> {
    return this.http.get<Season[]>(`/series/${productionId}/seasons`);
  }

  getSeasonEpisodes(productionId: number, seasonNumber: number): Observable<Content[]> {
    return this.http.get<Content[]>(`/series/${productionId}/${seasonNumber}/contents`);
  }
}
