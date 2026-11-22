import type { ResourceRef } from '@angular/core';
import type { QueryStatus } from '../components/query-section/query-section';

/** Converte o estado de um rxResource no estado mostrado pela seção. */
export function statusOf(resource: ResourceRef<unknown[] | undefined>): QueryStatus {
  if (resource.error()) return 'error';
  if (resource.isLoading() && !resource.hasValue()) return 'loading';
  const value = resource.value();
  if (!value) return 'loading';
  return value.length ? 'ready' : 'empty';
}

/** Linhas do resultado, ou lista vazia enquanto carrega ou se deu erro. */
export function rowsOf<T>(resource: ResourceRef<T[] | undefined>): T[] {
  return resource.hasValue() ? (resource.value() ?? []) : [];
}
