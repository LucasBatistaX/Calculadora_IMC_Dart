class Usuario{

  String? _nome;
  double? _peso;
  double? _altura;

  //Construtor
  Usuario(this._nome, this._peso, this._altura);

  //get e set nome;
  String? get nome => _nome;
  set nome(String value){
    if(value.isNotEmpty){
      _nome = value;
    }
  }
  //get e set Peso;
  double? get peso => _peso;
  set peso(double value){
    if(value > 0){
      _peso = value;
    }else{
      print("Digite uma peso valido");
    }
  }

  //get e set Altura;
  double? get altura => _altura;
  set altura(double value){
    if(value > 0){
    _altura = value;
    }else{
    print('Digite uma altura valida');
    }
  }

  dynamic calcularIMC(double peso, double altura) {
    double imc = peso / (altura * altura);
    return imc;
  }

  dynamic parseDouble(String string ){
    return double.parse(string);
  }
}