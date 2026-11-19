import { TestBed } from '@angular/core/testing';
import { provideHttpClient } from '@angular/common/http';
import { HttpTestingController, provideHttpClientTesting } from '@angular/common/http/testing';
import { Movie } from '../models/movie-model';
import { MovieService } from './movie-service';

describe('MovieService', () => {
  let service: MovieService;
  let http: HttpTestingController;

  beforeEach(() => {
    TestBed.configureTestingModule({
      providers: [provideHttpClient(), provideHttpClientTesting()],
    });
    service = TestBed.inject(MovieService);
    http = TestBed.inject(HttpTestingController);
  });

  afterEach(() => http.verify());

  it('requests the top 10 movies through the backend proxy', () => {
    const movies: Movie[] = [{
      id_producao: 101,
      nome_producao: 'Casa das Sombras',
      tipo_producao: 'Filme',
      data_lancamento: '2021-06-15',
      curtidas: 100,
      num_visualizacoes: 20,
    }];
    let result: Movie[] | undefined;
    service.getTop10Movies().subscribe((response) => result = response);

    const request = http.expectOne('/movies/top-10');
    expect(request.request.method).toBe('GET');
    request.flush(movies);

    expect(result).toEqual(movies);
  });
});
