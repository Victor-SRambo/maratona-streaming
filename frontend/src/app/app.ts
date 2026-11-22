import { Component, inject, signal } from '@angular/core';
import { RouterLink, RouterLinkActive, RouterOutlet } from '@angular/router';
import { PresentationMode } from './services/presentation-mode';

@Component({
  imports: [RouterOutlet, RouterLink, RouterLinkActive],
  selector: 'app-root',
  templateUrl: './app.html',
  host: {
    '(window:scroll)': 'onScroll()',
  },
})
export class App {
  protected readonly presentation = inject(PresentationMode);

  /** O topo é transparente sobre o destaque e fica sólido depois de rolar. */
  protected readonly scrolled = signal(false);

  protected onScroll(): void {
    this.scrolled.set(window.scrollY > 24);
  }
}
