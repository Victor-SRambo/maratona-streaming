
import { Injectable, inject } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';
import { Movie } from '../models/movie-model';

@Injectable({
  providedIn: 'root'
})
export class MovieService {
  private http = inject(HttpClient);

  getTop10Movies(): Observable<Movie[]> {
    return this.http.get<Movie[]>(
      '/movies/top-10'
    );
  }
}
