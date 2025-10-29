import 'package:gestaousuario/database_config.dart';
import 'package:gestaousuario/database_connection.dart';
import 'package:gestaousuario/usuario_dao.dart';
import 'package:gestaousuario/menu.dart';

void main() async{
  final config = DatabaseConfig(
    host: 'localhost', 
    port: 3306, 
    user: 'root', 
    password: 'unifeob@123', 
    dbName: 'sistema'
  );
  final db = DatabaseConnection(config);
  bool conectado = await db.connect();
  if(conectado){
    final usuarioDao = UsuarioDao(db);
    final menu = Menu(usuarioDao);
    menu.exibir();
    //await db.close();
  }else{
    print('Encerrado a aplicação. Erro na conexão');
  }
}