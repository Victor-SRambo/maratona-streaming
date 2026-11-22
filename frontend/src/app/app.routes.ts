import { Routes } from '@angular/router';
import { Home } from './pages/home/home';

export const routes: Routes = [
  { path: '', component: Home, title: 'Catálogo | Maratona' },
  {
    path: 'para-voce',
    loadComponent: () => import('./pages/for-you/for-you').then((m) => m.ForYou),
    title: 'Para você | Maratona',
  },
  {
    path: 'series/:id',
    loadComponent: () => import('./pages/series-detail/series-detail').then((m) => m.SeriesDetail),
    title: 'Série | Maratona',
  },
  {
    path: 'filmes/:id',
    loadComponent: () => import('./pages/movie-detail/movie-detail').then((m) => m.MovieDetail),
    title: 'Filme | Maratona',
  },
  { path: '**', redirectTo: '' },
];
