// Runs the web app's own sleep functions on made-up data and prints the
// results as JSON, so the Dart tests can check that both apps agree. It only
// reads the web repo. See tool/web_fixtures/README.md.
//
// All dates are in January, when no common time zone moves its clock, so the
// results are the same in any zone. Summer time has its own Dart tests.
import {
  activeSleep,
  awakeMinutesInRange,
  ongoingAwakeMinutesOn,
  ongoingSleepMinutesOn,
  sleepDaySummary,
  sleepDurations,
  sleepElapsedMinutes,
  sleepMinutesByDay,
  sleepRowDurations,
  sleepSessionsInRange,
} from "@/lib/child/summary";
import type { SleepEntry } from "@/lib/child/types";

// A fixed seed, so running it again gives the same file.
let seed = 20261216;
function random(max: number): number {
  seed = (seed * 48271) % 2147483647;
  return seed % max;
}
const pad = (value: number) => String(value).padStart(2, "0");

function randomMoment(index: number): SleepEntry {
  return {
    id: `moment-${index}`,
    date: `2026-01-${pad(10 + random(4))}`,
    time: `${pad(random(24))}:${pad(random(60))}`,
    kind: random(2) === 0 ? "sleep" : "wake",
  };
}

const moment = (id: string, date: string, time: string, kind: SleepEntry["kind"]): SleepEntry => ({
  id,
  date,
  time,
  kind,
});

/** Lists are newest first, the way the app keeps them. */
const newestFirst = (entries: SleepEntry[]) =>
  [...entries].sort((a, b) => `${b.date}T${b.time}`.localeCompare(`${a.date}T${a.time}`));

const lists: [string, SleepEntry[]][] = [
  ["no moments", []],
  ["one sleep", [moment("s", "2026-01-11", "13:00", "sleep")]],
  ["a nap", [moment("w", "2026-01-11", "14:30", "wake"), moment("s", "2026-01-11", "13:00", "sleep")]],
  [
    "a night across midnight",
    [moment("w", "2026-01-12", "06:15", "wake"), moment("s", "2026-01-11", "20:45", "sleep")],
  ],
  [
    "a wake without a sleep",
    [moment("w2", "2026-01-11", "16:00", "wake"), moment("w1", "2026-01-11", "09:00", "wake")],
  ],
  [
    "two sleeps in a row pair the later one",
    [
      moment("w", "2026-01-11", "15:00", "wake"),
      moment("s2", "2026-01-11", "14:00", "sleep"),
      moment("s1", "2026-01-11", "12:00", "sleep"),
    ],
  ],
  [
    "exactly 24 hours still counts",
    [moment("w", "2026-01-12", "08:00", "wake"), moment("s", "2026-01-11", "08:00", "sleep")],
  ],
  [
    "a minute over 24 hours does not",
    [moment("w", "2026-01-12", "08:01", "wake"), moment("s", "2026-01-11", "08:00", "sleep")],
  ],
  [
    "a sleep and a wake in the same minute",
    [moment("w", "2026-01-11", "08:00", "wake"), moment("s", "2026-01-11", "08:00", "sleep")],
  ],
  [
    "a wake saved before a sleep in the same minute",
    [moment("s", "2026-01-11", "08:00", "sleep"), moment("w", "2026-01-11", "08:00", "wake")],
  ],
  [
    "a wake saved right after a sleep of the same minute",
    [
      moment("w", "2026-01-11", "08:00", "wake"),
      moment("s2", "2026-01-11", "08:00", "sleep"),
      moment("s1", "2026-01-11", "07:00", "sleep"),
    ],
  ],
  [
    "two midnights are always over 24 hours",
    [moment("w", "2026-01-13", "00:30", "wake"), moment("s", "2026-01-11", "23:30", "sleep")],
  ],
];
for (let index = 1; index <= 60; index += 1) {
  const entries = Array.from({ length: 1 + random(10) }, (_, item) => randomMoment(item));
  lists.push([`random ${index}`, newestFirst(entries)]);
}

// Seconds on purpose: the web rounds half minutes up.
const nows = ["2026-01-12T06:30:30", "2026-01-12T22:00:00", "2026-01-13T23:59:30"];
const ranges: [string, string][] = [
  ["2026-01-11", "2026-01-11"],
  ["2026-01-12", "2026-01-12"],
  ["2026-01-10", "2026-01-16"],
];
const days = ["2026-01-11", "2026-01-12", "2026-01-13"];

const asObject = (map: Map<string, number>) => Object.fromEntries([...map].sort());

console.log(
  JSON.stringify(
    {
      lists: lists.map(([name, entries]) => {
        const rows = sleepRowDurations(entries);
        const active = activeSleep(entries);
        return {
          name,
          entries,
          durations: asObject(sleepDurations(entries)),
          minutesByDay: asObject(sleepMinutesByDay(entries)),
          rows: {
            untilMidnight: asObject(rows.untilMidnight),
            onWakeDay: asObject(rows.onWakeDay),
            crossedMidnight: [...rows.crossedMidnight].sort(),
          },
          ranges: ranges.map(([from, to]) => {
            const sessions = sleepSessionsInRange(entries, from, to);
            return {
              from,
              to,
              sessions,
              summary: sleepDaySummary(sessions),
              awake: awakeMinutesInRange(entries, from, to),
            };
          }),
          activeId: active?.id ?? null,
          nows: nows.map((text) => {
            const now = new Date(text);
            return {
              now: text,
              elapsed: active ? sleepElapsedMinutes(active, now) : null,
              ongoingSleep: days.map((day) => ongoingSleepMinutesOn(entries, day, now)),
              ongoingAwake: days.map((day) => ongoingAwakeMinutesOn(entries, day, now)),
            };
          }),
        };
      }),
    },
    null,
    1,
  ),
);
