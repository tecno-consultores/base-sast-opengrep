import { createHash } from 'node:crypto';
import { execFileSync } from 'node:child_process';

export function hashValue(input: string): string {
  return createHash('sha256').update(input).digest('hex');
}

export function renderSafe(el: HTMLElement, text: string): void {
  el.textContent = text;
}

export function listDir(dir: string): string {
  return execFileSync('ls', [dir], { encoding: 'utf8' });
}
