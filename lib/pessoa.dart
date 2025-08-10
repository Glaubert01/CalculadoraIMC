import 'dart:io';

class Pessoa {
  String? nome;
  double peso = 0;
  double altura = 0;

  Pessoa() {
    print("Digite seu nome: ");
    nome = stdin.readLineSync();

    print("Digite sua altura (m): ");
    altura = double.tryParse(stdin.readLineSync() ?? "0") ?? 0;

    print("Digite seu peso (kg): ");
    peso = double.tryParse(stdin.readLineSync() ?? "0") ?? 0;
  }

  double calculaIMC() {
    if (altura > 0 && peso > 0) {
      return peso / (altura * altura);
    } else {
      print("Altura inválida para cálculo do IMC.");
      return 0;
    }
  }

  void tabela() {
    double imc = calculaIMC(); // Agora a variável existe aqui

    if (imc < 16) {
      print(
        "$nome tem $peso seu IMC e de ${imc.toStringAsFixed(2)} que indica: Magreza grave",
      );
    } else if (imc >= 16 && imc < 17) {
      print(
        "$nome tem $peso seu IMC e de ${imc.toStringAsFixed(2)} que indica: Magreza moderada",
      );
    } else if (imc >= 17 && imc < 18.5) {
      print(
        "$nome tem $peso seu IMC e de ${imc.toStringAsFixed(2)} que indica: Magreza leve",
      );
    } else if (imc >= 18.5 && imc < 25) {
      print(
        "$nome tem $peso seu IMC e de ${imc.toStringAsFixed(2)} que indica: Saudável",
      );
    } else if (imc >= 25 && imc < 30) {
      print(
        "$nome tem $peso seu IMC e de ${imc.toStringAsFixed(2)} que indica: Sobrepeso",
      );
    } else if (imc >= 30 && imc < 35) {
      print(
        "$nome tem $peso seu IMC e de ${imc.toStringAsFixed(2)} que indica: Obesidade Grau I",
      );
    } else if (imc >= 35 && imc < 40) {
      print(
        "$nome tem $peso seu IMC e de ${imc.toStringAsFixed(2)} que indica: Obesidade Grau II",
      );
    } else {
      print(
        "$nome tem $peso seu IMC e de ${imc.toStringAsFixed(2)} que indica: Obesidade Grau III",
      );
    }
  }
}
