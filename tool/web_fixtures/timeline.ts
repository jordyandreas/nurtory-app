// Runs the web app's own Home timeline on made-up data and prints the order
// of its rows as JSON, so the Dart tests can check that both apps agree. It
// only reads the web repo. See tool/web_fixtures/README.md.
import { todayTimeline } from "@/lib/child/summary";
import { DEFAULT_CHILD_STORAGE, type FeedEntry, type PumpEntry, type SleepEntry } from "@/lib/child/types";

// A fixed seed, so running it again gives the same file.
let seed = 20261216;
function random(max: number): number {
  seed = (seed * 48271) % 2147483647;
  return seed % max;
}
const pad = (value: number) => String(value).padStart(2, "0");
const hex = (length: number) =>
  Array.from({ length }, () => "0123456789abcdef"[random(16)]).join("");
// Shaped like the server's ids, with hyphens.
const uuid = () => `${hex(8)}-${hex(4)}-${hex(4)}-${hex(4)}-${hex(12)}`;

// Few dates and times, so many logs share a minute.
const date = () => `2026-01-${pad(10 + random(2))}`;
const time = () => `${pad(8 + random(2))}:${pad(random(2) * 30)}`;

type Board = { feeds: FeedEntry[]; pumps: PumpEntry[]; sleeps: SleepEntry[] };

function randomBoard(): Board {
  const count = () => random(6);
  return {
    feeds: Array.from({ length: count() }, () => ({
      id: uuid(),
      date: date(),
      time: time(),
      kind: "formula" as const,
      amountMl: 90,
    })),
    pumps: Array.from({ length: count() }, () => ({ id: uuid(), date: date(), time: time(), amountMl: 60 })),
    sleeps: Array.from({ length: count() }, () => ({
      id: uuid(),
      date: date(),
      time: time(),
      kind: random(2) === 0 ? ("sleep" as const) : ("wake" as const),
    })),
  };
}

const at = (id: string, time: string) => ({ id, date: "2026-01-10", time });

const boards: [string, Board][] = [
  ["nothing", { feeds: [], pumps: [], sleeps: [] }],
  [
    "one of each in order",
    {
      feeds: [{ ...at("f", "08:00"), kind: "formula", amountMl: 90 }],
      pumps: [{ ...at("p", "09:00"), amountMl: 60 }],
      sleeps: [{ ...at("s", "10:00"), kind: "sleep" }],
    },
  ],
  [
    "the same id and minute in every kind",
    {
      feeds: [{ ...at("x", "08:00"), kind: "formula", amountMl: 90 }],
      pumps: [{ ...at("x", "08:00"), amountMl: 60 }],
      sleeps: [{ ...at("x", "08:00"), kind: "sleep" }],
    },
  ],
  [
    "ids that only differ after a hyphen",
    {
      feeds: [
        { ...at("a-b", "08:00"), kind: "formula", amountMl: 90 },
        { ...at("a", "08:00"), kind: "formula", amountMl: 90 },
        { ...at("a-", "08:00"), kind: "formula", amountMl: 90 },
        { ...at("a0", "08:00"), kind: "formula", amountMl: 90 },
      ],
      pumps: [],
      sleeps: [],
    },
  ],
];
for (let index = 0; index < 40; index += 1) boards.push([`random ${index + 1}`, randomBoard()]);

const t = (key: string) => key;

console.log(
  JSON.stringify(
    {
      timelines: boards.flatMap(([name, board]) =>
        ["2026-01-10", "2026-01-11"].map((day) => ({
          name: `${name} on ${day}`,
          date: day,
          ...board,
          ids: todayTimeline({ ...DEFAULT_CHILD_STORAGE, ...board }, day, t).map((item) => item.id),
        })),
      ),
    },
    null,
    1,
  ),
);
