// Runs the web app's own feed functions on made-up data and prints the results
// as JSON, so the Dart tests can check that both apps agree. It only reads the
// web repo. See tool/web_fixtures/README.md.
import { normalizeBottleMlPresets } from "@/lib/child/bottle-presets";
import { feedDaySummary, latestTimed, sessionIntervals } from "@/lib/child/summary";
import type { FeedEntry, FeedKind, FeedSide } from "@/lib/child/types";

// A fixed seed, so running it again gives the same file.
let seed = 20260115;
function random(max: number): number {
  seed = (seed * 48271) % 2147483647;
  return seed % max;
}
function pick<T>(values: readonly T[]): T {
  return values[random(values.length)];
}
const pad = (value: number) => String(value).padStart(2, "0");

function randomFeed(index: number): FeedEntry {
  const kind = pick<FeedKind>(["breast", "bottle-breast", "formula"]);
  const entry: FeedEntry = {
    id: `feed-${index}`,
    date: `2026-01-${pad(1 + random(5))}`,
    time: `${pad(random(24))}:${pad(random(60))}`,
    kind,
  };
  // One in eight has no value, which the server allows.
  if (kind === "breast") {
    if (random(8) > 0) entry.side = pick<FeedSide>(["left", "right", "both"]);
    if (random(8) > 0) entry.durationMin = random(241);
  } else if (random(8) > 0) {
    entry.amountMl = 1 + random(300);
  }
  return entry;
}

const bottle = (id: string, date: string, time: string, amountMl?: number): FeedEntry => ({
  id,
  date,
  time,
  kind: "formula",
  ...(amountMl === undefined ? {} : { amountMl }),
});

const lists: [string, FeedEntry[]][] = [
  ["no feeds", []],
  ["one feed", [bottle("a", "2026-01-01", "08:00", 60)]],
  ["a bottle without an amount", [bottle("a", "2026-01-01", "08:00")]],
  [
    "two feeds in the same minute",
    [bottle("new", "2026-01-01", "08:00", 60), bottle("old", "2026-01-01", "08:00", 90)],
  ],
  [
    "an overnight gap",
    [bottle("b", "2026-01-02", "05:30", 60), bottle("a", "2026-01-01", "23:15", 90)],
  ],
  [
    "averages that end in a half",
    [
      bottle("c", "2026-01-01", "10:01", 61),
      bottle("b", "2026-01-01", "09:00", 60),
      bottle("a", "2026-01-01", "08:00"),
    ],
  ],
];
for (let index = 1; index <= 60; index += 1) {
  const feeds = Array.from({ length: 1 + random(12) }, (_, item) => randomFeed(item));
  lists.push([`random ${index}`, feeds]);
}

const presets: (number[] | null)[] = [
  null,
  [],
  [0, -5, 2001],
  [90, 60, 90, 30],
  [59.5, 60.4, 0.4, 0.5, 2000.4],
  Array.from({ length: 25 }, (_, index) => (index + 1) * 10),
];

console.log(
  JSON.stringify(
    {
      feeds: lists.map(([name, entries]) => ({
        name,
        entries,
        summary: feedDaySummary(entries),
        intervals: sessionIntervals(entries),
        latestId: latestTimed(entries)?.id ?? null,
      })),
      presets: presets.map((saved) => ({ saved, normalized: normalizeBottleMlPresets(saved) })),
    },
    null,
    1,
  ),
);
