/// The numbers along the side of a chart whose highest value is [max]: zero,
/// the middle, and the top. Never more than three, so they stay readable on a
/// phone. The same as in the web app.
List<int> chartTicks(int max) {
  final top = max < 1 ? 1 : max;
  if (top <= 2) return [for (var tick = 0; tick <= top; tick++) tick];
  return {0, (top / 2).round(), top}.toList()..sort();
}

/// Which of [count] days get a date below the chart when there is no room for
/// all of them: at most five, spread evenly, always the first and the last.
List<int> chartAnchors(int count) {
  if (count <= 1) return const [0];
  final slots = count < 5 ? count : 5;
  return {
    for (var slot = 0; slot < slots; slot++)
      (slot * (count - 1) / (slots - 1)).round(),
  }.toList()..sort();
}

/// The day whose point is closest to [x], with [count] points spread from
/// [start] to [end]. Lets a tap anywhere near a
/// point choose it, which matters with 30 points on a phone.
int nearestPoint(
  double x, {
  required int count,
  required double start,
  required double end,
}) {
  if (count <= 1) return 0;
  final step = (end - start) / (count - 1);
  final index = ((x - start) / step).round();
  return index.clamp(0, count - 1);
}
