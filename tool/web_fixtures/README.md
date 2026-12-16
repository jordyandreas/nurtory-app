# Web fixtures

The app must calculate the same numbers as the web app. These scripts run the web app's own TypeScript functions on made-up data and save the results in `test/fixtures/`. The Dart tests compare against those files.

Run a script again after the rules change in the web app. It needs the web repo next to this one, with its packages installed. The script only reads the web repo, and CI uses the saved files.

```bash
WEB=../monitoring-baby-dashboard
"$WEB/node_modules/.bin/tsx" --tsconfig "$WEB/tsconfig.json" tool/web_fixtures/feed.ts > test/fixtures/feed.json
"$WEB/node_modules/.bin/tsx" --tsconfig "$WEB/tsconfig.json" tool/web_fixtures/pump.ts > test/fixtures/pump.json
TZ=UTC "$WEB/node_modules/.bin/tsx" --tsconfig "$WEB/tsconfig.json" tool/web_fixtures/sleep.ts > test/fixtures/sleep.json
"$WEB/node_modules/.bin/tsx" --tsconfig "$WEB/tsconfig.json" tool/web_fixtures/timeline.ts > test/fixtures/timeline.json
```

The sleep rules use the phone's time zone. `sleep.ts` only uses dates in January, when no common zone moves its clock, so its results are the same everywhere. The nights when the clock moves have their own tests in `test/features/sleep/sleep_timeline_test.dart`, which CI runs again with `TZ=America/New_York`.

`timeline.ts` only records the order of the Home timeline. Logs of the same minute are ordered by kind and id, so its made-up logs share a few minutes on purpose.
