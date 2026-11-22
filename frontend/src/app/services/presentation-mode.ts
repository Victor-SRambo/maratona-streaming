import { Injectable, effect, signal } from '@angular/core';

const STORAGE_KEY = 'maratona.presentation';

function readStored(): boolean {
  try {
    return localStorage.getItem(STORAGE_KEY) === '1';
  } catch {
    return false;
  }
}

/**
 * Modo apresentação: mostra em cada fileira qual consulta da Parte 2 e qual
 * endpoint geraram aquele conteúdo. Útil para gravar o vídeo do trabalho.
 */
@Injectable({ providedIn: 'root' })
export class PresentationMode {
  readonly enabled = signal(readStored());

  constructor() {
    effect(() => {
      const value = this.enabled() ? '1' : '0';
      try {
        localStorage.setItem(STORAGE_KEY, value);
      } catch {
        // Sem armazenamento (aba privada): o modo só vale até recarregar.
      }
    });
  }

  toggle(): void {
    this.enabled.update((value) => !value);
  }
}
