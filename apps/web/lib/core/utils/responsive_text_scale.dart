double responsiveTextScale(double width, double height) {
  final widthScale = (width / 1280).clamp(0.92, 1.08);
  final heightScale = (height / 900).clamp(0.92, 1.08);
  return ((widthScale + heightScale) / 2).toDouble();
}
