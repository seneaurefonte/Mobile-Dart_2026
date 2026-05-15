enum Appreciation {
  excellent,
  tresBien,
  bien,
  assezBien,
  passable,
  insuffisant
}

extension AppreciationExtension on Appreciation {
  String get description {
    switch (this) {
      case Appreciation.excellent:
        return 'Excellent';
      case Appreciation.tresBien:
        return 'Très Bien';
      case Appreciation.bien:
        return 'Bien';
      case Appreciation.assezBien:
        return 'Assez Bien';
      case Appreciation.passable:
        return 'Passable';
      case Appreciation.insuffisant:
        return 'Insuffisant';
    }
  }
}

Appreciation getAppreciation(double note) {
  if (note >= 18) return Appreciation.excellent;
  if (note >= 16) return Appreciation.tresBien;
  if (note >= 14) return Appreciation.bien;
  if (note >= 12) return Appreciation.assezBien;
  if (note >= 10) return Appreciation.passable;
  return Appreciation.insuffisant;
}
