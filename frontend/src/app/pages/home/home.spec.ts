import { ComponentFixture, TestBed } from '@angular/core/testing';
import { provideHttpClient } from '@angular/common/http';
import { HttpTestingController, provideHttpClientTesting } from '@angular/common/http/testing';
import { provideRouter } from '@angular/router';
import { Home } from './home';

const movie = {
  id_producao: 101,
  nome_producao: 'Casa das Sombras',
  tipo_producao: 'Filme',
  data_lancamento: '2021-06-15',
  curtidas: 100,
  num_visualizacoes: 20,
};

describe('Home', () => {
  let fixture: ComponentFixture<Home>;
  let http: HttpTestingController;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [Home],
      providers: [provideHttpClient(), provideHttpClientTesting(), provideRouter([])],
    }).compileComponents();

    fixture = TestBed.createComponent(Home);
    http = TestBed.inject(HttpTestingController);
    fixture.detectChanges();
    // Dispara as requisições; whenStable só resolve depois que elas forem respondidas.
    TestBed.tick();
  });

  afterEach(() => http.verify());

  it('calls every parameterless query and renders the results', async () => {
    http.expectOne('/movies/top-10').flush([movie]);
    http.expectOne('/series/binge-worthy').flush([]);
    http.expectOne('/series/short-episodes').flush([]);
    http.expectOne('/productions/actors-above-average-likes').flush([
      { ...movie, id_ator: 1, nome: 'Helena Prates', data_nascimento: '1985-02-01' },
      {
        ...movie,
        id_producao: 102,
        id_ator: 1,
        nome: 'Helena Prates',
        data_nascimento: '1985-02-01',
      },
    ]);
    http
      .expectOne('/producers/no-production-below-average-likes')
      .error(new ProgressEvent('error'));
    await fixture.whenStable();

    const element = fixture.nativeElement as HTMLElement;
    // O filme mais assistido vira o destaque do topo e abre o top 10.
    expect(element.querySelector('.hero__title')?.textContent).toContain('Casa das Sombras');
    expect(element.querySelector('.card__rank')?.textContent).toContain('1');
    expect(element.textContent).toContain('20 visualizações');
    // Duas linhas do mesmo ator viram uma única fileira.
    expect(element.querySelectorAll('.subrow__title').length).toBe(1);
    expect(element.textContent).toContain('Nenhuma série tem 2 temporadas e 10 episódios ainda.');
    expect(element.textContent).toContain('Não foi possível carregar esta fileira');
  });
});
