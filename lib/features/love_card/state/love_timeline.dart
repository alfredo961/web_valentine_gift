class LoveTimeline {
  static const int totalSeconds = 16;

  // Normalizado 0..1 (para controller.value)
  static const double groundStart = 0.00;
  static const double groundEnd = 0.12;

  static const double grassStart = 0.08;
  static const double grassEnd = 0.22;

  static const double trunkStart = 0.15;
  static const double trunkEnd = 0.55;

  static const double canopyStart = 0.35;
  static const double canopyEnd = 0.75;

  // primero alinear árbol a la derecha
  static const double alignRightStart = 0.70;
  static const double alignRightEnd = 0.82;

  // y después entran muñequitos
  static const double charsInStart = 0.82;
  static const double charsInEnd = 0.90;

  static const double typewriterStart = 0.86;
  static const double typewriterEnd = 1.00;

  static double segment(double p, double start, double end) {
    if (p <= start) {
      return 0;
    }
    if (p >= end) {
      return 1;
    }
    double t = (p - start) / (end - start);
    if (t < 0) {
      return 0;
    }
    if (t > 1) {
      return 1;
    }
    return t;
  }
}
