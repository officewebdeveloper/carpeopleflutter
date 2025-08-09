class VerticalMargin {
  final double top;
  final double bottom;
  const VerticalMargin({
    this.top = 0,
    this.bottom = 0,
  });

  const VerticalMargin.symmetric({required double margin})
      : top = margin,
        bottom = margin;
}
