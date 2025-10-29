//import 'package:mysql1/mysql1.dart';
import 'package:gestaousuario/usuario.dart';
import 'package:gestaousuario/database_connection.dart';

class UsuarioDao {
  final DatabaseConnection db;

  UsuarioDao(this.db);

  Future<void> inserirUsuario(Usuario usuario) async{
    try {
      final conn = db.connection;
      if(conn != null){
        await conn.query(
          'INSERT INTO usuarios (nome, email, idade) VALUES (?, ?, ?)',
          [usuario.nome, usuario.email, usuario.idade]
        );
        print('Usuario inserido com sucesso!!!');
      } else {
        print('Conexão com banco não está ativa!!!');
      }
    } catch (e) {
      print('Erro ao inserir o usuario: $e');
    }
  }

  Future<void> listarUsuarios() async{
    try {
      final conn = db.connection;

      if(conn == null){
        print('conexão com banco não está ativa');
        return;
      }

      var result = await conn.query('SELECT id, nome, email, idade from usuarios');

      if(result.isEmpty){
        print('Nenhum usuario encontrado');
        return;
      }

      print('\n Lista de Usuarios');
      for(var row in result){
        if(row.length >= 4){
          print('Id: ${row[0]}, Nome: ${row[1]}, E-mail: ${row[2]}, Idade: ${row[3]}');
        }else{
          print('Linha inválida ou incompleta: $row');
        }
      }

    } catch (e) {
      print('Erro ao listar os usuarios');
    }
  }

}