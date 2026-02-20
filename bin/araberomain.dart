import 'dart:io';
import 'package:ansicolor/ansicolor.dart';
import 'package:araberomain/araberomain.dart';
void main() {

  // Test de la fonction arabe -> romain
  int nombreArabe = 1994;
  String romain = arabeRomain(nombreArabe);
  final penVert = AnsiPen()..green();
  final penBleu = AnsiPen()..blue();
  final  penJaune=AnsiPen()..yellow();



  // Test de la fonction romain -> arabe
  String chiffreRomain = 'MCMXCIV';
  int arabe = romainArabe(chiffreRomain);

  print(penJaune('=== LA CONVERSSION DES CHIFFRES ARABES ET ROMAINS ==='));

  // Test interactif
  stdout.write(penBleu('Faites entrer votre  nombre arabe à convertir: '));
  String? inputArabe = stdin.readLineSync();
  if (inputArabe != null) {
    int? n = int.tryParse(inputArabe);
    if (n != null) {
      print(penBleu(' le chiffre arabe $n en romain donne: ${penVert('${arabeRomain(n)}')}'));
    }
  }

  print(penJaune('=== LA CONVERSSION DES CHIFFRES ROMAINS EN ARBES ==='));
  stdout.write(penBleu('Faites entrer votre chiffre romain à  convertir: '));
  String? inputRomain = stdin.readLineSync();
  if (inputRomain != null) {
    try {
      print(penBleu(' le chiffre romain  $inputRomain en arabe donne: ${penVert('${romainArabe(inputRomain.toUpperCase())}')}'));
    } catch (e) {
      print('Erreur : ${e}');
    }
  }
  print(penJaune("Fin du programme."));
}