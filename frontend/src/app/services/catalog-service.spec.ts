import { TestBed } from '@angular/core/testing';
import { provideHttpClient } from '@angular/common/http';
import { HttpTestingController, provideHttpClientTesting } from '@angular/common/http/testing';
import { CatalogService } from './catalog-service';

describe('CatalogService', () => {
  let service: CatalogService;
  let http: HttpTestingController;

  beforeEach(() => {
    TestBed.configureTestingModule({
      providers: [provideHttpClient(), provideHttpClientTesting()],
    });
    service = TestBed.inject(CatalogService);
    http = TestBed.inject(HttpTestingController);
  });

  afterEach(() => http.verify());

  it('requests the top 10 movies through the backend proxy', () => {
    service.getTop10Movies().subscribe();
    const request = http.expectOne('/movies/top-10');
    expect(request.request.method).toBe('GET');
    request.flush([]);
  });

  it('puts the parameters in the endpoint paths', () => {
    service.getProfileStats(3).subscribe();
    service.getFavoriteGenreProductions(7).subscribe();
    service.getSeasonEpisodes(201, 2).subscribe();
    http.expectOne('/users/3/profile-stats').flush([]);
    http.expectOne('/productions/favorite-genre/7').flush([]);
    http.expectOne('/series/201/2/contents').flush([]);
  });
});
