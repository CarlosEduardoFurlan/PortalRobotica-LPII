# Portal de Robótica IFMS - Campus Campo Grande

Projeto acadêmico da disciplina Linguagem de Programação II. A N2 evolui o portal da N1 para permitir manutenção protegida dos dados do Laboratório de Robótica do IFMS Campus Campo Grande.

Integrante: Carlos Eduardo Furlan

## Escopo da N2

- Autenticação e logout de coordenadores ativos, com filtro para as rotas administrativas.
- Cadastro, consulta, edição, inativação e reativação de estudantes e coordenadores.
- Cadastro, consulta, edição e exclusão de atividades; edição da atividade e dos períodos na mesma transação JDBC.
- Manutenção de participações e conquistas; conquistas também aparecem no detalhe público da atividade.
- Alteração de senha e recuperação por e-mail para estudantes e coordenadores.
- Relatório administrativo por período letivo, com atividades, coordenador, participantes e conquistas.
- Internacionalização em português, inglês, espanhol e francês.
- Pool PostgreSQL por JNDI, compatível com Apache Tomcat 9 e javax.servlet.

O projeto também oferece uma área de consulta autenticada para estudantes. Essa é uma extensão ao escopo obrigatório da N2. A administração continua exclusiva para coordenadores ativos.

## Tecnologias e estrutura

Java 17, Maven WAR, JSP, Servlets 4 (javax.servlet), JSTL, JDBC, DAO, PostgreSQL, Bootstrap e Apache Tomcat 9. A aplicação mantém a estrutura padrão Maven e os JSPs em src/main/webapp/WEB-INF/views.

~~~text
src/main/java
src/main/resources
src/main/webapp
  css/
  img/
  META-INF/context.xml
  WEB-INF/web.xml
  WEB-INF/views/
sql/portal_robotica.sql
sql/portal_robotica_n2_migracao.sql
Docs/CHECKLIST-TESTES-N2.md
~~~

## Executar pelo Eclipse

1. Abra o Eclipse e importe a pasta do projeto por File > Import > Existing Maven Projects.
2. Selecione o projeto e execute Maven > Update Project.
3. Inicie o PostgreSQL e crie o banco portal_robotica.
4. Para um banco novo, execute sql/portal_robotica.sql. Para atualizar o banco da N1, execute sql/portal_robotica_n2_migracao.sql. Faça backup antes de migrar um banco com dados importantes.
5. Configure Apache Tomcat 9 na aba Servers do Eclipse.
6. Abra a configuração de execução do Tomcat e, em Arguments > VM arguments, informe os valores locais:

~~~text
-Dportal.db.url=jdbc:postgresql://localhost:5432/portal_robotica
-Dportal.db.user=SEU_USUARIO
-Dportal.db.password=SUA_SENHA
~~~

7. Em Servers > Add and Remove..., adicione portal-robotica ao Tomcat.
8. Inicie o servidor e acesse http://localhost:8080/portal-robotica/.

O arquivo src/main/webapp/META-INF/context.xml declara o DataSource jdbc/PortalRoboticaDB; WEB-INF/web.xml declara o resource-ref e Conexao.java obtém a conexão por JNDI. A configuração fica associada ao projeto; não é necessário editar a instalação global do Tomcat nem versionar credenciais do banco. Se o Eclipse mantiver publicação antiga, use Servers > Clean, Maven > Update Project e publique novamente.

## Primeiro acesso e contas existentes

A migração preserva os registros antigos e não cria credenciais fictícias. Cadastros existentes precisam receber e-mail e hash bcrypt antes do login. Para gerar um hash, execute SenhaUtil.java no Eclipse com Run As > Java Application; em Run Configurations > Arguments > Program arguments, informe uma senha com pelo menos 8 caracteres. Use o hash gerado em um UPDATE para o ID correto da conta. Exemplo para o primeiro coordenador:

~~~sql
UPDATE coordenador
SET email = 'coordenador@exemplo.edu.br',
    senha_hash = 'HASH_BCRYPT_GERADO',
    ativo = TRUE
WHERE id = ID_DO_COORDENADOR;
~~~

Faça o mesmo para estudantes antigos que precisarem de acesso. Não coloque senhas reais ou hashes de contas reais no repositório.

## E-mail de teste para recuperação

A recuperação de senha precisa de uma conta SMTP de teste ou institucional. Copie src/main/resources/email.properties.example para src/main/resources/email.properties e preencha os dados localmente. O arquivo real é ignorado pelo Git. Também podem ser usadas as variáveis MAIL_HOST, MAIL_PORT, MAIL_USERNAME, MAIL_PASSWORD, MAIL_FROM, MAIL_STARTTLS e APP_BASE_URL.

A solicitação de recuperação sempre mostra uma resposta genérica. O banco armazena o hash SHA-256 do token; o link expira em 30 minutos e só pode ser usado uma vez. A atualização da senha e o consumo do token são atômicos.

## Regras de segurança e dados

- Senhas são armazenadas com bcrypt, custo 12; a sessão não guarda senha ou hash.
- O ID da sessão é renovado no login e o filtro revalida o status ativo do coordenador nas rotas administrativas.
- A área do estudante tem filtro próprio; estudantes não acessam /admin/*.
- Inativação preserva participações e atividades históricas.
- E-mails são normalizados e têm índice único dentro de cada tabela.
- Consultas usam PreparedStatement.
- Uploads de foto aceitam JPEG, PNG ou WebP até 5 MB e ficam fora do projeto.
- O projeto usa somente javax.servlet, adequado ao Tomcat 9; não usa Jakarta EE.

## Relatório e transações

O relatório fica em /admin/relatorio-periodo. Ele lista cada atividade uma vez e informa quando não há participantes ou conquistas.

A edição de uma atividade e de seus períodos usa a mesma conexão, com commit em caso de sucesso e rollback em caso de falha. Para demonstrar o rollback em uma base de teste, edite uma atividade e substitua no formulário um periodoId por um ID inexistente; confirme no banco que os valores anteriores permaneceram.

## Build e verificações

No terminal, a partir da pasta do projeto:

~~~text
mvn clean package
~~~

Na verificação de 1º de dezembro de 2026, o build concluiu com sucesso, compilou 43 classes Java, executou 3 testes automatizados de segurança sem falhas e gerou portal-robotica.war. Esse resultado não substitui os testes manuais de integração com PostgreSQL, SMTP e Tomcat. O andamento e as evidências estão em Docs/CHECKLIST-TESTES-N2.md.

## Rotas principais

- Públicas: /, /sobre, /estudantes, /atividades, /atividade?id=ID.
- Acesso: /login e /logout.
- Senhas: /alterar-senha, /esqueci-senha e /redefinir-senha?token=....
- Estudante: /estudante (extensão opcional da N2).
- Administração: /admin/estudantes, /admin/coordenadores, /admin/atividades, /admin/periodos, /admin/participacoes, /admin/conquistas e /admin/relatorio-periodo.

## GitHub

O projeto mantém .project, .classpath e as configurações existentes do Eclipse. Não inclua credenciais do banco ou do SMTP. A pasta target contém artefatos gerados pelo Maven e está listada em .gitignore; verifique o status do Git antes de preparar o envio.
