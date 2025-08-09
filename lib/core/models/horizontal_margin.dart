class HorizontalMargin {
  final double start;
  final double end;
  const HorizontalMargin({
    this.start = 0,
    this.end = 0,
  });

  const HorizontalMargin.symmetric({required double margin})
      : start = margin,
        end = margin;
}
