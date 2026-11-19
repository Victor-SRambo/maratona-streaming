import { ComponentFixture, TestBed } from '@angular/core/testing';
import { provideHttpClient } from '@angular/common/http';
import { HttpTestingController, provideHttpClientTesting } from '@angular/common/http/testing';
import { Home } from './home';

describe('Home', () => {
  let component: Home;
  let fixture: ComponentFixture<Home>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [Home],
      providers: [provideHttpClient(), provideHttpClientTesting()],
    }).compileComponents();

    fixture = TestBed.createComponent(Home);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  afterEach(() => TestBed.inject(HttpTestingController).verify());

  it('renders movies after the HTTP response arrives', async () => {
    const request = TestBed.inject(HttpTestingController).expectOne('/movies/top-10');
    request.flush([{
      id_producao: 101,
      nome_producao: 'Casa das Sombras',
      tipo_producao: 'Filme',
      data_lancamento: '2021-06-15',
      curtidas: 100,
      num_visualizacoes: 20,
    }]);
    await fixture.whenStable();

    const element = fixture.nativeElement as HTMLElement;
    expect(element.querySelector('h2')?.textContent).toContain('Casa das Sombras');
    expect(element.textContent).toContain('Visualizações: 20');
  });
});
