import 'package:gestaousuario/funcionario.dart';

class Desenvolvedor extends Funcionario{

  Desenvolvedor(super.nome, super.salario);

  @override
  void exibirDados(){
    print('Desenvolvedor: $nome - Salário: $salario');
  }

  @override
  double calcularBonus() => salario * 0.15;

}