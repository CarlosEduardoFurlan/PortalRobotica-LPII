# Checklist de testes manuais da N2

Atualizado em 1º de dezembro de 2026. Marque [x] somente quando o cenário tiver sido executado e observado. [ ] significa pendente. Testes automatizados não substituem os fluxos manuais com banco, SMTP e navegador.

## Evidências desta rodada

- [x] mvn clean package: BUILD SUCCESS; compilou 43 classes, executou 3 testes (0 falhas/erros) e gerou portal-robotica.war.
- [x] Tomcat v9.0 Server at localhost apareceu como Started, Synchronized na aba Servers do Eclipse.
- [x] A rota /portal-robotica/estudante estava renderizada no Chrome, com dados da conta e atividades associadas.
- [x] Testes automatizados de segurança: BCrypt verifica a senha correta e rejeita senha incorreta; senha curta é rejeitada; tokens gerados são distintos e armazenados como hash.
- [ ] Não foi possível confirmar conexão nova a PostgreSQL/HTTP nesta sessão de terminal (portas 5432 e 8080 inacessíveis ao processo de verificação). A página já renderizada no Chrome foi registrada acima, mas não prova um novo acesso ao servidor.
- [ ] SMTP de teste não está configurado neste ambiente; recuperação por e-mail não foi exercitada.

## Autenticação

- [ ] Login válido de coordenador redireciona para a administração.
- [ ] Senha inválida e e-mail inexistente apresentam a mesma mensagem genérica.
- [ ] Coordenador inativo não autentica.
- [ ] Acesso direto à administração sem sessão redireciona ao login.
- [ ] Logout, sessão expirada e botão voltar não reabrem páginas protegidas.
- [ ] Inativar o coordenador em outra sessão encerra seu próximo acesso.

## Estudantes e coordenadores

- [ ] Cadastrar estudante com dados, foto, e-mail e senha inicial.
- [ ] Rejeitar e-mail vazio/duplicado.
- [x] Senha inicial menor que 8 caracteres é rejeitada pela validação de SenhaUtil (teste automatizado); validação pelo formulário ainda pendente.
- [ ] Alterar dados sem exibir nem alterar a senha.
- [ ] Inativar e reativar estudante, preservando participações.
- [ ] Somente estudantes ativos aparecem na área pública e em novos vínculos.
- [ ] Cadastrar, alterar, inativar e reativar coordenador.
- [ ] Atividades permanecem ligadas ao coordenador inativo.

## Atividades e transações

- [ ] Cadastrar atividade com um e com dois períodos.
- [ ] Alterar todos os campos e períodos.
- [ ] Rejeitar tipo/situação inválidos, data inválida e períodos repetidos.
- [ ] Excluir atividade e conferir os vínculos em cascata.
- [ ] Commit normal altera atividade e períodos.
- [ ] Rollback: em base de teste, enviar um periodoId inexistente; confirmar no banco que atividade e períodos antigos não mudaram.

## Participações e conquistas

- [ ] Criar, editar e remover participação.
- [ ] Impedir chave estudante/atividade duplicada.
- [ ] Manter estudante e atividade somente para leitura durante a edição.
- [ ] Criar, alterar e excluir conquista.
- [ ] Rejeitar atividade inexistente e mostrar conquistas no detalhe público.

## Senhas e recuperação

- [ ] Alterar senha de estudante e coordenador com senha atual correta.
- [ ] Rejeitar senha atual incorreta, conta inativa e confirmação diferente.
- [ ] Confirmar bcrypt no banco sem texto puro (o teste automatizado confirmou que o hash não contém a senha em claro; inspeção do banco pendente).
- [ ] Solicitar recuperação para e-mail existente e inexistente; a resposta deve ser idêntica.
- [ ] Usar token válido recebido no SMTP de teste.
- [ ] Rejeitar token inválido, expirado e já usado.
- [ ] Confirmar no banco que a senha e usado_em mudam juntos na transação.

## Relatório, idiomas e build

- [ ] Consultar período com atividades e período vazio.
- [ ] Conferir atividade sem estudantes, sem conquistas e com ambos.
- [ ] Conferir que cada atividade aparece exatamente uma vez.
- [ ] Testar novos fluxos nos idiomas PT, EN, ES e FR.
- [ ] Eclipse: Maven > Update Project sem erros e aba Problems limpa.
- [x] mvn clean package gera o WAR (resultado desta rodada acima).
- [ ] Tomcat 9 em Servers inicia e abre o portal após nova publicação (estado Started/Synchronized observado; abertura em solicitação nova ainda pendente).
