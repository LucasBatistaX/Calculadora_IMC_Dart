import 'dart:io';
import 'package:calculadora_imc/classes/usuario.dart';

void main(List<String> arguments) {
  print('**Calculadora IMC**');
  print("****************");

  print("Digite seu Nome: ");
  String? nome = stdin.readLineSync()?? "";

  print("Digite seu Peso: ");
  String? weight = stdin.readLineSync()?? "";
  double peso = double.parse(weight);

  print("Digite sua Altura: ");
  String? height = stdin.readLineSync()?? "";
  double altura = double.parse(height);


  var pessoa = Usuario(nome, peso, altura);

  double? imc = pessoa.calcularIMC(peso, altura);
  String imcFormatado = imc!.toStringAsFixed(2);

  switch (imc) {
    case < 18.5:
      print('Seu IMC é: $imcFormatado, você está com Baixo peso.');
      break;
    case > 18.5 && < 24.9:
      print('Seu IMC é: $imcFormatado, você está com Peso normal (Eutrófico).');
      break;
    case > 24.9 && < 29.9:
      print('Seu IMC é: $imcFormatado, você está com Sobrepeso.');
      break;
    case < 30.0 && < 34.9:
      print('Seu IMC é: $imcFormatado, você está com Obesidade Grau I.');
      break;
    case < 35.0 && < 39.9:
      print('Seu IMC é: $imcFormatado, você está com Obesidade Grau II (Mórbida).');
      break;
    case > 40.0:
      print('Seu IMC é: $imcFormatado, você está com Obesidade Grau III (Mórbida).');
      break;
    default: print ('Seu IMC é: $imcFormatado');
  }
  
}
