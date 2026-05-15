mixin Calculable {
  double calculerMoyenne(List<double> valeurs) {
    if (valeurs.isEmpty) return 0.0;
    double somme = valeurs.reduce((a, b) => a + b);
    return somme / valeurs.length;
  }
}
