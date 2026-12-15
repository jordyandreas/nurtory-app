/// Midnight at the start of [value]'s day.
DateTime dayOf(DateTime value) => DateTime(value.year, value.month, value.day);

/// [count] days later. Adding 24 hours would be wrong on days when the clock
/// changes for daylight saving time.
DateTime addDays(DateTime day, int count) =>
    DateTime(day.year, day.month, day.day + count);

/// How many calendar days [to] is after [from], whatever the time of day.
int daysBetween(DateTime from, DateTime to) => DateTime.utc(
  to.year,
  to.month,
  to.day,
).difference(DateTime.utc(from.year, from.month, from.day)).inDays;
