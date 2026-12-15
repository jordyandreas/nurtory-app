// Runs the web app's own pump functions on made-up data and prints the results
// as JSON, so the Dart tests can check that both apps agree. It only reads the
// web repo. See tool/web_fixtures/README.md.
import { latestTimed, pumpDaySummary, sessionIntervals } from "@/lib/child/summary";
import type { PumpEntry } from "@/lib/child/types";

// A fixed seed, so running it again gives the same file.
let seed = 20261215;
function random(max: number): number {
  seed = (seed * 48271) % 2147483647;
  return seed % max;
}
const pad = (value: number) => String(value).padStart(2, "0");

function randomPump(index: number): PumpEntry {
  return {
    id: `pump-${index}`,
    date: `2026-01-${pad(1 + random(5))}`,
    time: `${pad(random(24))}:${pad(random(60))}`,
    // One in six gave nothing, which the server allows.
    amountMl: random(6) === 0 ? 0 : 1 + random(400),
  };
}

const pump = (id: string, date: string, time: string, amountMl: number): PumpEntry => ({
  id,
  date,
  time,
  amountMl,
});

const lists: [string, PumpEntry[]][] = [
  ["no pumps", []],
  ["one pump", [pump("a", "2026-01-01", "08:00", 120)]],
  ["a pump that gave nothing", [pump("a", "2026-01-01", "08:00", 0)]],
  [
    "two pumps in the same minute",
    [pump("new", "2026-01-01", "08:00", 60), pump("old", "2026-01-01", "08:00", 90)],
  ],
  [
    "averages that end in a half",
    [pump("b", "2026-01-02", "05:30", 0), pump("a", "2026-01-01", "23:15", 91)],
  ],
];
for (let index = 1; index <= 60; index += 1) {
  const pumps = Array.from({ length: 1 + random(12) }, (_, item) => randomPump(item));
  lists.push([`random ${index}`, pumps]);
}

console.log(
  JSON.stringify(
    {
      pumps: lists.map(([name, entries]) => ({
        name,
        entries,
        summary: pumpDaySummary(entries),
        intervals: sessionIntervals(entries),
        latestId: latestTimed(entries)?.id ?? null,
      })),
    },
    null,
    1,
  ),
);
