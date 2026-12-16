export function renderUnsafe(el: HTMLElement, userInput: string): void {
  el.innerHTML = userInput;
}
