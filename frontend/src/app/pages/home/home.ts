import { Component, inject, OnInit, signal } from '@angular/core';
import { Movie } from '../../models/movie-model';
import { HttpErrorResponse } from '@angular/common/http';
import { MovieService } from '../../services/movie-service';

@Component({
  imports: [],
  selector: 'app-home',
  styleUrl: './home.scss',
  templateUrl: './home.html',
})
export class Home implements OnInit {
  private movieService = inject(MovieService);

  readonly top10Movies = signal<Movie[]>([]);

  ngOnInit(): void {
    this.movieService.getTop10Movies().subscribe({
      next: (movies: Movie[]) => {
        this.top10Movies.set(movies);
      },
      error: (error: HttpErrorResponse) => {
        console.error('Erro ao buscar filmes:', error);
      }
    });
  }
}
