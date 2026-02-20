

//La conversin d'un nombre arabe en chiffre romain
//la fonction arabeRomain 
String arabeRomain(int nombre) {
  List<int> valeurs = [1000, 900, 500, 400, 100, 90, 50, 40, 10, 9, 5, 4, 1];

  //la fonction romainRomain
  List<String> symboles = ['M','CM','D','CD','C','XC','L','XL','X','IX','V','IV','I'];

  String resultat = '';
  int reste = nombre;

  for (int i = 0; i < valeurs.length; i++) {
    while (reste >= valeurs[i]) {
      resultat += symboles[i];
      reste -= valeurs[i];
    }
  }

  return resultat;
}

//la conversion d'un chiffre romain en nombre arabe
int romainArabe(String romain) {
  Map<String, int> map = {'I': 1,'V': 5,'X': 10,'L': 50,'C': 100,'D': 500,'M':1000};

  for (int i = 0; i < romain.length; i++) {
    if (!map.containsKey(romain[i])) {
      throw FormatException('Caractère invalide : ${romain[i]}');
    }
  }

  int total = 0;
  int prevValue = 0;

  for (int i = romain.length - 1; i >= 0; i--) {
    int currentValue = map[romain[i]]!;
    if (currentValue < prevValue) {
      total -= currentValue;
    } else {
      total += currentValue;
    }
    prevValue = currentValue;
  }

  // Vérification de la validité du chiffre romain
  if (romain != arabeRomain(total)) {
    throw FormatException('Le chiffre romain n\'est pas valide (ordre incorrect).');
  }

  return total;
}