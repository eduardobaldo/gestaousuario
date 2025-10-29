import 'package:gestaousuario/funcionario.dart';

class Gerente extends Funcionario {
  Gerente(super.nome, super.salario);
  
  @override
  void exibirDados(){
    print('Gerente: $nome - Salario: $salario');
  }

  @override
  double calcularBonus() => salario * 0.2;

}