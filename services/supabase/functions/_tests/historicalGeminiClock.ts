/** Legacy transport fixtures retain elapsed time without changing production clocks. */
export function withHistoricalGeminiClock<T extends unknown[]>(
  run: (...args: T) => Promise<void>,
): (...args: T) => Promise<void> {
  return async (...args) => {
    const liveNow = Date.now;
    const offset = Date.parse("2026-11-29T12:00:00Z") - liveNow();
    Date.now = () => liveNow() + offset;
    try {
      await run(...args);
    } finally {
      Date.now = liveNow;
    }
  };
}

/** Register only explicitly historical transport tests; ordinary tests use Deno.test. */
export function historicalGeminiTest(
  name: string,
  run: (context: Deno.TestContext) => Promise<void>,
): void {
  Deno.test(name, withHistoricalGeminiClock(run));
}

export const legacy = { test: historicalGeminiTest };
